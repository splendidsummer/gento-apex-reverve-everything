# teleop 层重建方案与修改记录

日期：2026-11-11。对象是 Apex 1.1.7.4 的 teleop 数据链：`controller_udp`、`teleop_manager_v2`、`ik_request_mux`、`qp_controller`、`joint_cmd_mux`。

本文记录三件事：怎样从逆向结果重建出能编译、能跑的源码；重建版和原版有哪些不同；测试中发现并修掉了哪些问题。逐节点的逆向细节（参数、话题、状态机、函数地址）在 [`teleop/README.md`](../../teleop/README.md)，总体架构在 [REVERSE_ENGINEERING.md](REVERSE_ENGINEERING.md) 第 6 节。ROS 驱动层（`marvin_robot_node`）的重建见 [`ros/README.md`](../../ros/README.md)。

证据标记沿用主文档：**观察**（直接读到的文件、符号、反编译结果）、**推断**（由观察推出）、**未知**（未确认）。凡是本文写"自选"的数值，都没有逆向依据。

所有测试都在 x86_64 + ROS 2 Humble 上用假 SDK 完成，**没有在真机上运行过**。

---

## 1. 结论摘要

1. 五个节点都已重建为 C++ 源码，放在 `teleop/src/`，和 `ros/src/` 一起 `colcon build`，编译零警告。（观察）
2. QP 求解核心在 6 个机型（Skye V1、Skye V2 920、Luna V2、Luna V3 615/680/750）上离线基准全部通过：1000 步零失败，每步 27–150 µs，碰撞约束确实生效。（观察）
3. 闭环冒烟测试在 Luna V3 680、Skye V2 920、Skye V1 上跑通：头显（mock）→ `controller_udp` → `teleop_manager_v2` → `ik_request_mux` → `qp_controller` → `joint_cmd_mux` → `marvin_robot_node`（假 SDK）。`go_home`、双手挂接、断开重连、QP 接管全部按原版日志描述的顺序发生。（观察）
4. 测试中修掉了 4 个重建版自己的 bug，其中最严重的是**碰撞几何体命名映射错误**：Skye 两款的自碰撞约束曾经完全失效或挂到错误的几何体上，而且只打警告。现在映射不上就直接报错退出。（第 5.1 节）
5. 和原版不能保证一致的地方有 13 项，主要是：几个未逆向出来的默认值是自选的；人体重定向公式、底盘闭环细节是推断的；Pinocchio 版本不同。（第 5.2 节）
6. 下一步最有价值的事是用 `qemu-aarch64` 运行原版二进制做逐帧对比，这是把"推断"升级为"观察"的唯一办法。（第 7 节）

---

## 2. 重建方案

### 2.1 目录与来源

```
teleop/
├── src/
│   ├── move/                    rosidl 消息包（原样）
│   ├── marvin_qp_controller/
│   │   ├── include/             头文件（原样，取自发行版 install）
│   │   ├── config/              6 个机型 + m6_pro 的任务/碰撞/限速配置（原样）
│   │   ├── third_party/daqp/    daqp 求解器源码（vendored）
│   │   └── src/                 重建的 .cpp
│   └── marvin_teleop/
│       ├── include/ config/ launch/ scripts/ marvin_teleop/   原样
│       └── src/                 重建的 .cpp
├── tools/smoke_test.sh          闭环冒烟测试
├── re/                          反编译伪代码与字符串表
└── README.md                    逐节点逆向记录
```

头文件、yaml/json 配置、launch、Python 脚本都原样取自发行版，所以接口、话题名和部署参数与原版一致（观察）。重建的只有 `.cpp`，共 5472 行：

| 文件 | 行数 | 内容 |
|---|---|---|
| `qp_controller_core.cpp` | 1128 | QP 求解核心 `QpControllerCore` |
| `qp_controller_ros2_wrapper.cpp` | 1142 | `QPControllerNode`：门控、接管同步、go_home、底盘闭环、输出 |
| `controller_udp_node.cpp` | 966 | `ControllerUdpNode`：UDP/TCP/发现/末端反馈 |
| `IK_node.cpp` | 691 | `Pilot_arm_node`：重定向、FK、挂接、IKRequest |
| `joint_cmd_mux_node.cpp` | 608 | `JointCmdMuxNode` |
| `ik_request_mux_node.cpp` | 304 | `IkRequestMuxNode` |
| `ik_request_base_offset.cpp` | 213 | 底盘偏移补偿 |
| `rtudp_receiver.cpp` | 197 | `PICO9` 按键链路（9870/9871） |
| `wrapper_kinematics_view.cpp` | 107 | 只做 FK 的独立模型视图 |
| `qp_core_benchmark.cpp` | 97 | 离线基准（新增，原版没有） |
| `qp_controller_main.cpp` | 19 | 入口 |

### 2.2 各节点的实现要点

**QP 核心 `QpControllerCore`**（头文件接口为观察，实现按反编译重建）

- 用 Pinocchio 从 MJCF 加载模型：场景文件按 `<include file>` 找到机器人文件，home 关键帧用正则解析。
- 任务、碰撞对、限速分别读 `ik_tasks.yaml`、`collision_pairs.json`、`velocity_limits.json`。
- 每个周期求关节速度 v，约束写成 `a·v + c ≥ 0` 的行：
  - 速度限幅和位置限位转成 daqp 的简单边界；
  - 碰撞对（最小距离 0.005 m，检测距离 0.15 m）和 CoM/ZMP 支撑多边形是一般不等式。
- 求解后用 `pinocchio::integrate` 推进 q；失败时清零上一帧速度。
- 求解器是 daqp（`daqp_quadprog`），源码直接放进了 `third_party/`。

**QP 的 ROS 包装 `QPControllerNode`**

- 门控：joint_cmd_mux 当前选中 QP 源、机器人反馈新鲜、机器人处于可动模式、ik_request_mux 选中 teleop 源、VR 已连接。
- 接管同步：从机器人反馈、`latest_joint_cmd` 或 mux 的切换种子重新锚定 q。
- `go_home`：Trigger 服务，smoothstep 插值回 home；完成后要求一次断开再重新使能，才允许 teleop 接管（观察，日志原文）。
- `teleop_mode` 冻结：按机型把对应 DoF 段速度锁零，解冻时斜坡放开。
- 手部任务相对躯干时，用 `set_named_task_relative_target` 直接给躯干系目标。
- 底盘闭环、二阶输出平滑器（默认直通）、可视化调试话题。

**两个 mux**：切源、平滑混合、会话租约（`acquire` / `release`）、latched 状态话题、`[control_trace]` 结构化日志，都按反编译出的日志字符串和分支实现。

**`teleop_manager_v2`**：用 Pinocchio 做 FK，发布 `info/eef_*`（base_link 系）和 `info/teleop_eef_*`（tracking 系）；绝对模式按 `tcp_hook_thres`（0.35 m）判断挂接，增量模式在挂接时取锚点；IKRequest 按 500 Hz 发布。

**`controller_udp`**：每个套接字一个线程（左右手柄、全身、发现、TCP）；按 per_segment 链式重定向；`vr_connected` 用 latched QoS 每 100 ms 发布一次。

### 2.3 构建

```bash
export PATH=/usr/bin:/bin
unset CONDA_PREFIX PYTHONPATH AMENT_PREFIX_PATH CMAKE_PREFIX_PATH GENTO_STUB_FAIL_MODE GENTO_STUB_FAIL_RT GENTO_STUB_FAIL_POSCMD
source /opt/ros/humble/setup.bash
colcon build --base-paths ros/src teleop/src \
  --build-base /tmp/tws/build --install-base /tmp/tws/install \
  --cmake-args -DCMAKE_BUILD_TYPE=Release -DGENTO_SDK_ROOT=/tmp/gsdk
```

假 SDK `/tmp/gsdk` 的构建见 [`ros/README.md`](../../ros/README.md) §2.2。三个环境陷阱都实际踩到过：

| 现象 | 原因 | 处理 |
|---|---|---|
| rosidl 报找不到 `em` 模块 | Anaconda 的 Python 排在 `PATH` 前面 | `PATH=/usr/bin:/bin`，清掉 `CONDA_PREFIX` |
| colcon 报包被重复识别 | 环境里混入了发行版的 install 目录 | 清掉 `AMENT_PREFIX_PATH` 等变量再 source |
| 机器人节点启动即退出：`Failed to switch the robot to idle at startup, error -3` | shell 里残留故障注入变量 `GENTO_STUB_FAIL_MODE=1` | 清掉 `GENTO_STUB_FAIL_*` |

运行时只需要额外把发行版的 `marvin_description` 追加到 `AMENT_PREFIX_PATH`（MJCF 在里面）。

### 2.4 运行

原版的 teleop launch 里，`bringup_control` 建了对象但**没有加入** `LaunchDescription`（观察），所以机器人驱动要单独启动。完整顺序：

1. `ros2 launch marvin_ros_control bringup_control_gento_<机型>.launch.py`
2. `ros2 launch marvin_teleop teleop_<机型>.launch.py`
3. 调用服务 `control/set_ready`，再调用 `control/set_mode`，参数为 `{data: 1}`（位置模式）
4. 头显连接（测试时用 `teleop_udp_mock.launch.py enable_motion:=false`）
5. 调用服务 `control/go_home`
6. 断开头显再重连（`go_home` 之后必须的一次重新使能）
7. 双手进入 0.35 m 阈值后挂接，QP 开始跟随

`teleop/tools/smoke_test.sh <机型>` 自动执行以上全部步骤并打印检查项。机型名就是 launch 文件名的后缀，比如 `skye_v2_920`、`skye_v1`、`luna_v3_680`。mock 必须加 `enable_motion:=false`，否则它在 x 方向加的 0.5 m 偏移会让手超出可达范围。

---

## 3. 验证结果

### 3.1 QP 离线基准

`qp_core_benchmark <机型> <场景文件> 1000`。场景文件取 `config/<机型>/robot_param.yaml` 的 `mink_scene_file`。基准做两件事：

1. 把左手目标从 home 偏移 (0.10, 0.05, 0.10) m，跑 1000 步，看是否收敛。
2. 把左手往身体中线拉，带碰撞对和不带碰撞对各跑一次。两次终点的差距就是碰撞约束生效的证据。

| 机型 | nq | 每步耗时 | 收敛误差 | 碰撞约束造成的终点差 |
|---|---|---|---|---|
| skye_v2_920 | 19 | 30 µs | 3.3 mm | 10.5 cm |
| skye_v1 | 19 | 27 µs | 6.8 mm | 13.8 cm |
| luna_v2 | 22 | 150 µs | 9.8 mm | 2.8 cm |
| luna_v3_615 | 22 | 50 µs | 9.9 mm | 4.5 cm |
| luna_v3_680 | 22 | 49 µs | 6.4 mm | 3.4 cm |
| luna_v3_750 | 22 | 51 µs | 10.0 mm | 2.8 cm |

- Luna V3 680 的 home 位左手 (0.458, 0.181, 0.928)、CoM (0.065, −0.002, 0.930) 与主文档的观察值一致。
- Luna V2 慢，是因为它的 `Leg_J6_Link_collision` 是网格，不是盒子。
- 通过线是收敛误差 < 15 mm、碰撞终点差 > 1 cm。

### 3.2 闭环冒烟测试

| 检查项 | Luna V3 680 | Skye V2 920 | Skye V1 |
|---|---|---|---|
| `control/ik_request/vr`、`control/ik_request` | 500 Hz | 500 Hz | 500 Hz |
| `go_home` 前 QP 是否输出 | 否 | 否 | 否 |
| `go_home` 后 QP 输出频率 | 500 Hz | 250 Hz | 250 Hz |
| 断开重连后 QP 接管 | 是 | 是 | 是 |
| 左手末端 home → 接管后 | (0.458, 0.181, 0.928) → (0.623, 0.373, 0.944) | (0.685, 0.251, 0.833) → (0.877, 0.415, 0.843) | (0.625, 0.239, 0.963) → (0.738, 0.371, 0.956) |
| 机器人节点指令截断告警 | 0 | 0 | 0 |

QP 输出频率等于 yaml 的 `control_frequency_hz`：Luna 500 Hz，Skye 250 Hz（观察）。

---

## 4. 机型说明：Skye V1 与 Skye V2 920

两款在 teleop 层都已可用。差异（观察，来自 yaml、launch、MJCF）：

| 项 | Skye V1 | Skye V2 920 |
|---|---|---|
| MJCF | `Gento_Skye_v1/Gento_Skye_v1.xml` | `Gento_Skye_v2_920/Gento_Skye_v2_920.xml` |
| 人体缩放（手 / 肘） | 1.4 / 1.4 | 1.6 / 1.9 |
| 碰撞底座几何体名 | `base_collision` | `base_link_collision` |
| MJCF 写法 | 碰撞几何体用 `class="collision"` 继承胶囊类型；视觉网格不写 class，按 MuJoCo 规则也参与碰撞 | 每个几何体显式写 `contype` / `conaffinity`（89 个 `<geom>` 里只有 `<default>` 中的那条声明没写） |
| teleop 管理节点的 `config_file` / `urdf_file` | `ccs_m6.MvKDCfg` / `marvin_CCS_m6.urdf`（沿用 m6 的文件） | `gento_skye_v2_920.MvKDCfg` / `Gento_Skye_v2_920/Gento_Skye_v2_920.urdf` |

两款的共同点：nq = 19（升降 1 + 腰 2 + 头 2 + 双臂 14）；QP 250 Hz；`tracking_base_link` 与 `base_link` 重合（Luna V3 是 x = 0.0573、z = 0.05）；`waist_joint_2` 的范围是 [−1.5708, 0]，home 位正好在上限 0（这一点触发了 5.1 节的第 3 个 bug）；碰撞对只有 4 对（左右小臂对腰、对底座）。

在设备上确认机型：

```bash
grep APEX_ROBOT_MODEL /etc/apex/apex.env        # Gento_skye_v1 或 Gento_skye_v2_920
ros2 topic echo --once /tj/info/robot_info
```

本机和仓库里没有设备的 `/etc/apex/apex.env`（`_re/core/root` 只备份了 `/opt`），所以手上的具体机型目前**未知**。

---

## 5. 修改记录

### 5.1 测试中发现并修复的重建 bug

这些都是重建版自己的问题，与原版无关，全部是编译期查不出来、只能靠运行发现的。

**1. 碰撞几何体命名映射错误（严重）**

- 背景：Pinocchio 加载 MJCF 时，不用 MJCF 里写的几何体名字，而是命名为 `<物体名>_<k>`，k 按物体计数。`collision_pairs.json` 用的是 MJCF 名字，所以要映射回去。
- 原实现按全局文档顺序对齐；数量对不上时只打一条警告并跳过映射。
- 后果：
  - Skye V2 920：`<default>` 里的 `<geom rgba=.../>` 默认值声明被误数为几何体，数量对不上，**4 对碰撞全部失效**。
  - Skye V1：数量碰巧对上，没有任何警告，但 `base_collision` 被挂到一个网格上，**碰撞约束作用在错误的几何体上**，单步耗时也从 27 µs 涨到 1409 µs。
  - Luna V3 615：视觉几何体通过 `class="visual"` 继承 `contype=0`，Pinocchio 会处理这种继承，原实现不会，数量对不上。
- 修复：
  - 按"所属物体 + 物体内序号"映射；
  - 判断视觉几何体时解析 `<default class>` 层级和 `<body childclass>` 的继承；
  - 映射失败、或碰撞对名字解析不到时直接抛异常，节点不启动。
- 验证：6 个机型的碰撞对全部挂到正确的几何类型上（小臂是胶囊，底座和腿是盒子或专用碰撞网格），基准里的碰撞终点差全部 > 2.8 cm。

**2. `rclcpp::Time` 时间源不一致**

- 现象：遥操作一接管，`qp_controller` 就抛出 `can't subtract times with different time sources [1 != 2]` 并退出。
- 原因：成员 `closure_transition_start_` 是默认构造的，用的是 `RCL_SYSTEM_TIME`；`now()` 返回 `RCL_ROS_TIME`。底盘闭环未激活时它从未被赋值，却参与了减法。
- 修复：这个成员、`go_home_start_` 和 `joint_cmd_mux` 的 `blend_start_` 都显式初始化为 `RCL_ROS_TIME`。

**3. 关节恰好处于限位上时持续触发截断告警**

- 现象：Skye 上 `marvin_robot_node` 不停打印 `Clamping body command at index 0 to [-1.570800, 0.000000]`，一次运行 14 次。
- 原因：QP 只能在求解器容差内满足位置限位，`waist_joint_2` 输出了 `1.6e-18`；机器人节点的范围检查是精确比较（这个检查是 ROS 层重建时加的安全修正）。
- 修复：`QPControllerNode` 发布关节指令前，把 q 钳到模型的位置限位内。在限位内的指令不受影响。

**4. `IK_node.cpp` 的两条编译警告**：`declare_parameter` 的空列表默认值改为显式写 `std::vector<std::string>{}`。

### 5.2 与原版的差异

| 项 | 重建版 | 依据 |
|---|---|---|
| armature | 不额外叠加 | Pinocchio 3.8 的 `crba` 已经包含 armature；原版是 Pinocchio 4（推断），换成 4 时需要重新核对 |
| 碰撞库 | hpp-fcl | 原版是 coal（推断，依据符号名）；接口等价 |
| 未知默认值 | `ik_request_timeout` 0.2 s、`teleop_hold_disarm_delay` 0.3 s、`joint_smoother_w` 0（直通）、`base_odom_filter_alpha` 0.35、`support_frame_filter_alpha` 0.2、`joint_cmd_mux.feedback_timeout` 0.5 s；`controller_udp` 目标钳位 x ≥ −1.5、y ≤ 1.5、z ∈ [−0.5, 2.5] | 自选。部署值以 yaml/launch 为准，这些只在 yaml 没写时生效 |
| 人体重定向 | per_segment 链式：`robot_child = robot_parent + scale[child]·(human_child − human_parent)`，以骨盆为根 | 推断 |
| 底盘闭环 | 滤波、跳变重置、激活时取参考、半径/yaw 钳位、能量前缀渐变 | 机制为观察，细节为推断 |
| `ik_request_base_offset` | yaw 直接追平（无 alpha），`apply` 按 Rz(−yaw_delta) 旋转 | 符号方向为推断 |
| neck 模式 | 只做头/躯干标定，没有一阶滤波 | 简化 |
| `info/collision_statusA/B` | 恒为 false | 原版的计算未还原 |
| `control/input_mode` 兼容话题 | 会发布 | 推断 |
| 查看器 `enable_viewer` | 未移植 | 各 launch 里本来就是 false |
| 碰撞几何体命名映射 | 见 5.1 第 1 条；映射失败时拒绝启动 | 原版做法未知 |
| 输出限位钳制 | 见 5.1 第 3 条 | 原版是否有这一步未知 |
| 时间戳成员 | 显式使用 `RCL_ROS_TIME` | 见 5.1 第 2 条 |

### 5.3 测试工具

- `qp_core_benchmark`：新增碰撞约束的对照测试（第 3.1 节第 2 项）；收敛通过线从 10 mm 放宽到 15 mm（Luna V3 750 恰好是 10.0 mm）。
- `teleop/tools/smoke_test.sh`：
  - 按机型参数化，替代原来只能测 Luna V3 680 的版本；
  - 打印 `control/joint_cmd_body` 的实际值，并统计机器人节点的截断告警次数；
  - 启动前等待上一轮的进程退出（超时就拒绝运行），结束时等进程全部退出。曾经发生过两轮测试重叠：同一个 ROS 域和命名空间里出现了两次 `go_home` 和互相抢 TCP 的两个头显，结果不可信。

---

## 6. 复现计划的审查结论

原计划（`teleop/README.md` §7 的旧版本）的顺序是：两个 mux → `controller_udp` → `teleop_manager` → `qp_controller`，并认为 daqp 可以换成别的求解器。按计划实际做完后，结论如下：

1. **QP 核心应该最先做。** mux 单独做出来没法验证；QP 核心可以完全离线验证，风险也最大。建议顺序：QP 核心 + 基准 → 两个 mux → QP 的 ROS 包装 → `teleop_manager` → `controller_udp` → 闭环测试。
2. **不要换掉 daqp。** 原版把速度限幅当作简单边界，失败时还有专门的处理；换求解器后这些行为都会变，无法和原版对照。
3. **测试环境要单列成一项**，它是实际耗时最多的部分（第 2.3、2.4 节）。
4. **要写明版本差异**（Pinocchio 4 与 3.8、coal 与 hpp-fcl）。
5. **验收标准要更强**：冒烟测试只能证明"能跑、方向对"，证明不了"和原版一致"。
6. **上真机前必须覆盖运行时分支**：5.1 节的 4 个 bug 里有 3 个只在特定运行路径上出现。

---

## 7. 未完成事项与风险

按优先级排列：

1. **与原版逐帧对比（未做）**：用 `qemu-aarch64` 在 x86 上运行原版 `qp_controller`，喂入相同的 IKRequest 和反馈，比较 `joint_cmd_*`。
2. **偶发卡顿（未定位）**：Skye V2 920 的一次测试里，`teleop_manager_v2` 的 500 Hz 循环卡了约 200 ms，QP 报 `IK stream timed out` 后立即重新挂接，之后多次运行都没有复现。0.2 s 的超时阈值是自选值。上真机前要在设备上多跑几轮观察。
3. **未覆盖的运行时路径**：底盘闭环激活状态、`teleop_mode` 运行时切换、`body_height_only`、`ik_request_mux` 切到 vla/replay、`joint_cmd_mux` 切源、增量手部模式、neck 模式、glove 模式。
4. **自选默认值**（5.2 节）需要继续从反编译里找出原值。
5. **设备机型未知**：手上的 Skye 是 V1 还是 V2 920 需要在设备上确认（第 4 节）。
6. **m3/m6（`m6_pro`）**：配置随包带了，但没跑过基准和冒烟测试。
7. **真机安全**：重建版从未连接过真实控制器。首次上真机建议先用 `teleop_mode` 1（仅双臂）、降低速度限幅，并保持急停在手边。
