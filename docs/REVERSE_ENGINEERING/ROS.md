# ROS 层重建方案与修改记录（`marvin_robot_node`）

日期：2026-11-11。对象是 Apex 1.1.7.4 的 `marvin_ros_control/marvin_robot_node`（aarch64，未 strip 符号）和它依赖的接口包 `marvin_msgs`。

本文记录：重建方案、节点架构、复现时最容易出错的要点、相对原版的修改，以及测试结果。逐函数的逆向细节（参数表、启动时序、内存布局、函数地址）在 [`ros/README.md`](../../ros/README.md)，代码审查原文在 [`ros/REVIEW.md`](../../ros/REVIEW.md)，SDK 与控制器协议见 [SDK.md](SDK.md)、[CONTROLLER.md](CONTROLLER.md)，上层遥操作见 [TELEOP.md](TELEOP.md)。

证据标记沿用主文档：**观察**（反编译、反汇编、`.rodata` 字符串、符号表、`.data` 常量直接可见）、**推断**（由观察推出）、**未知**（未确认）。未特别标注的描述都是观察。

所有测试都在 x86_64 + ROS 2 Humble 上用**假 SDK** 完成，**没有连接过真实控制器**。

---

## 1. 结论摘要

1. `marvin_robot_node` 是整个 Core 里**唯一**链接 `libGentoSDK.so` 的二进制（主文档第 1 节第 2 条），所以它就是 ROS 与机器人控制器之间的唯一桥梁：上游（teleop、planner、replay）只发 ROS 话题，由它调 SDK。
2. 已重建为可编译源码 `ros/src/`：`MarvinRobot`（SDK 封装，988 行）和 `MarvinRobotNode`（ROS 节点，1121 行），外加 `marvin_msgs`（14 个 msg、8 个 srv，原样拷贝）。编译零警告。
3. 接口、参数默认值、单位换算、状态码、SDK 调用顺序和时序都对齐到二进制证据。原版有 13 处安全或正确性问题，已按审查结论修掉，并逐条登记为"与原版的差异"（第 5 节）。最重要的三项是：
   - 关节指令加了有限值检查、限位钳制和速度斜坡；
   - 反馈读取失败时停发；
   - 进程退出时下伺服。
4. 为了在 x86 上测试，写了一个假 SDK（`ros/tools/gento_sdk_stub`）。它使用真实的 4.7.1 头文件，支持故障注入。teleop 层的闭环测试也跑在它上面。
5. 剩余风险：SDK 的线程安全性未知（重建版用全局锁规避）；IMU 线加速度单位未知；从未上过真机。

---

## 2. 重建方案

### 2.1 目录与来源

```
ros/
├── src/
│   ├── marvin_msgs/                 14 msg + 8 srv（原样，取自 install/share）
│   └── marvin_ros_control/
│       ├── include/marvin_ros_control/
│       │   ├── marvin_robot.hpp         SDK 封装类 MarvinRobot（重建）
│       │   └── marvin_robot_node.hpp    ROS 节点类 MarvinRobotNode（重建）
│       ├── src/marvin_robot.cpp         988 行（重建）
│       ├── src/marvin_robot_node.cpp    1121 行，含 main（重建）
│       ├── config/                      8 个机型 yaml + MvKDCfg + srdf（原样，另加了限位参数）
│       ├── launch/                      8 个 bringup_control + jog（原样）+ 2 个新增
│       └── scripts/robot_jog_gui.py     （原样，改了订阅的话题）
├── tools/gento_sdk_stub/            x86 用的假 libGentoSDK.so（214 行，带 COLCON_IGNORE）
├── re/                              Ghidra 伪代码与字符串表（符号链接，实体在 `_re/ros`）
├── README.md                        逐函数逆向记录
└── REVIEW.md                        代码审查报告
```

`re/decompiled/` 下的文件名是 Ghidra 地址，**Ghidra 地址 = `nm` 地址 + 0x100000**。

### 2.2 重建方法

- 类名、方法名、成员布局来自符号表和反编译（二进制没有 strip）。对象大小：`MarvinRobot` 0x738，`MarvinRobotNode` 0xc58；各偏移的含义见 `ros/README.md` 第 7 节。
- 每个参数的名字、类型、默认值和声明顺序都按构造函数反编译结果还原。
- 日志字符串、服务应答文本原样保留，包括原版的拼写错误 `postion`。这样可以直接用日志和原版对照。
- 原版的死代码符号（`GetJointHome_A/B`、`emptyCmd`、`sdk_write_canA/B`、单参数 `GetState`）保留在头文件中并标注"接口对齐用"，方便和二进制符号表逐个对照。
- 构建依赖按原二进制的 `DT_NEEDED` 精简：原 `package.xml` 声明的 `pinocchio`、`hpp-fcl`、`rclpy` 并没有被链接，重建版去掉了。

---

## 3. 架构

### 3.1 在系统中的位置

```mermaid
flowchart LR
  UP["joint_cmd_mux<br/>（teleop / planner / user / replay）"] -->|"control/joint_cmd_A/B/body/head"| N["marvin_robot_node"]
  N -->|"info/joint_feedback, info/robot_state,<br/>joint_states, info/imu0 …"| UP
  N -->|"FX_L1_*（23 个符号）"| SDK["libGentoSDK.so 4.7.1"]
  SDK -->|"UDP 3720–3727"| C["机器人控制器 6.6.7.190"]
  N <-->|"SocketCAN 桥"| CAN["vcan0 / vcan1<br/>（末端工具驱动，推断）"]
```

### 3.2 节点内部（重建版）

```mermaid
flowchart LR
  subgraph Node["MarvinRobotNode（命名空间 tj）"]
    subgraph G1["回调组 ctrl"]
      T1["控制定时器<br/>pd_cmd_cycle_time_ms"]
      SUB["指令订阅 ×4"]
    end
    subgraph G2["回调组 service"]
      SRV["set_ready / set_mode /<br/>clear_fault / get_faults"]
    end
    T1 --> RRS["ReadRobotState()"]
    SUB -->|"有限值检查 → 限位钳制"| TGT["目标缓存"]
    TGT -->|"速度斜坡"| PC["PosCmd()"]
    T1 --> PC
  end
  RRS & PC & SRV -->|"递归互斥锁串行化"| MR["MarvinRobot"]
  MR --> SDK["libGentoSDK.so"]
```

- **原版**只有一个单线程 executor，定时器、订阅和服务都在同一线程里执行。`set_mode` 里的 `usleep` 加上 SDK 的 2 s 切换超时，最坏会让控制回路停发约 10 s；未连接时控制定时器里还直接 `usleep(5 s)`。
- **重建版**改为 2 线程的 `MultiThreadedExecutor`，控制和服务各占一个互斥回调组；所有 SDK 调用由一把递归互斥锁串行化，因为 SDK 是否线程安全**未知**。未连接时改为节流告警后直接返回。

### 3.3 一个控制周期做什么

1. 读取每个启用部件的反馈。任一部件失败，本周期不下发；连续失败 5 个周期，自动清掉 `ready` 和 `mode_ok`。
2. 发布 `info/joint_feedback`、`info/imu0`、`info/controller_cmd_pos_A/B`（控制器实际执行的指令）。
3. 未 ready 时，把指令目标设成当前反馈，保证进入 ready 后第一帧不跳变。
4. 每 5 个周期：发布 `joint_states`，用 RT 原始状态码计算 `mode_ok`，发布 `info/robot_state` 和 `info/robot_cmd_state`。
5. `mode_ok && ready` 时，按速度斜坡把下发值推向目标，再调用 `PosCmd`。

### 3.4 接口一览

| 类别 | 名称 | 说明 |
|---|---|---|
| 订阅 | `control/joint_cmd_A` / `_B` | 左右臂各 7 维 |
| 订阅 | `control/joint_cmd_body` | 前 `lift_n` 维是升降，后面是躯干，合计 ≤ 6 |
| 订阅 | `control/joint_cmd_head` | 前 `head_n` 维 |
| 发布 | `info/joint_feedback` | 每周期；SensorData QoS |
| 发布 | `info/robot_state` | 每 5 周期；6 个 RT 原始状态码，未 ready 时全为 −1 |
| 发布 | `joint_states`、`info/imu0`、`info/controller_cmd_pos_A/B`、`info/joint_temperatures`、`info/robot_info` | 见 `ros/README.md` §4.1 |
| 服务 | `control/set_ready` | 把目标同步成当前反馈，`ready = true` |
| 服务 | `control/set_mode` | 0 空闲、1 位置、3 阻抗/PD |
| 服务 | `control/clear_fault`、`control/get_faults` | 清故障、查故障 |

订阅 QoS 是 `KeepLast(1)`、best_effort、volatile。上游发布时必须兼容这个 QoS。

---

## 4. 复现要点

下面这些是逆向时最容易弄错、弄错了机器人会动错的地方。

**单位与顺序**

- 弧度 × 57.29577951308232 转成度下发给 SDK；升降值 × 1000，从米转成毫米。
- **头部前两维在 ROS 和 SDK 之间互换**：下发顺序是 `[h1, h0, h2]`，读取时同样互换。
- `JointcmdBody` 和 `Jointfeedback` 的 body 数组里**升降在前、躯干在后**。teleop 的 QP 输出也遵守这个约定。
- `joint_states` 的关节顺序是：左臂 7、右臂 7、升降、躯干、头。

**两套状态码**（`FXCommon.h`）

| 层 | 来源 | 编码 |
|---|---|---|
| API 层 `FXStateType` | `FX_L1_Fbk_CurrentState` | 0 空闲、1 位置、2 关节阻抗、10 释放、**11 PD**、100 错误、101 过渡 |
| RT 原始层 `ArmState` 等 | `ROBOT_RT.m_*_State.m_CurState` | 0 空闲、1 位置、**2 力矩（PD/阻抗）**、3 协作释放、4 MIT、100 错误、101–109 正在切换 |

- `PosCmd` 用 API 层的 11 判断走 PD 接口还是位置接口。
- `mode_ok`、`info/robot_state`、`get_faults` 用的都是 RT 原始码。所以 yaml 里 `arm_supported_control_modes: [2,3]` 的意思是"力矩/PD 或协作释放"，不是"阻抗或某某"。
- teleop 层按 `info/robot_state` 的下标 3（躯干）和 4（升降）判断机器人是否可动。

**模式目标**：`mode1_targets` / `mode3_targets` 的数组顺序是 **[arm, head, body, lift]**，取值 0 空闲、1 位置、2 PD、3 协作释放。`set_mode` 的服务参数（0/1/3）和这里的取值是两回事。

**`set_mode` 时序**：mode 1 时先切双臂（vel = acc = 10），等 500 ms，再切躯干、升降、头；mode 3 时先给双臂下 `SetJointKD`（用 ROS 参数 `left_pd` / `right_pd`），等 100 ms，切双臂（vel = acc = 100），等 500 ms，再切其余部件；最后统一再等 100 ms。

**几个反直觉但保留的原版行为**

- `set_mode` 成功时 `error_code` 仍是 −1，要用 `success` 判断。
- `speed_ratio` / `accel_ratio` 只作用于躯干和升降；双臂和头硬编码 100。
- 构造时双臂的 K/D 用的是 `MarvinRobot` 内部默认值，ROS 参数 `left_pd` / `right_pd` 要到 `set_mode 3` 时才生效。
- 没有服务能把 `ready` 置回 false。
- 版本校验：SDK 必须正好是 `0x040701`；SDK 与控制器版本的主、次版本号必须一致，补丁号可以不同。
- CAN 桥打开 `vcan0` / `vcan1` 失败只打 ERROR，不影响启动。

**各机型配置差异**

| 机型 | 关节 | 关键配置 |
|---|---|---|
| Luna V2 / V3 615 / 680 / 750 | 双臂 + 头 2 + 躯干 6，无升降 | `mode3 = [2,1,2,0]`，`arm_sup = [1,2]` |
| Skye V1 / V2 920 | 双臂 + 头 2 + 升降 1（`waist_joint_1`）+ 躯干 2（`waist_joint_2/3`） | `mode3 = [2,1,1,1]`，`body_sup = [1]` |
| m3 / m6 | 只有双臂 | yaml 里有节点从不读取的键（如 `left_base_name`） |

---

## 5. 修改记录

### 5.1 相对原版的修正

2026-11-10 按 `ros/REVIEW.md` 的审查结论逐项修掉，全部用假 SDK 验证过。

| # | 修正 | 原版行为 |
|---|---|---|
| 1 | 指令三道检查：非有限值整包拒绝 → 按 `*_cmd_min/max` 钳制 → 控制周期内按 `*_cmd_max_vel_rad_s`（默认 3.1416）/ `lift_cmd_max_vel_m_s`（默认 0.5）做速度斜坡。`PosCmd` 内再做一次有限值检查 | 不做任何校验，任意数值直达 SDK |
| 2 | 反馈失败本周期不下发；连续失败 5 个周期清掉 `ready` / `mode_ok` | 反馈失败只打日志，继续用旧目标下发 |
| 3 | 2 线程 `MultiThreadedExecutor` + 两个回调组 + SDK 全局递归锁；spin 退出后调用 `Shutdown()`（清故障 → 下伺服 → 清故障 → 断链） | 单线程 executor，切模式最坏停发约 10 s；`Shutdown()` 是死代码，Ctrl-C 后伺服保持当前模式 |
| 4 | 构造阶段检查 `SetModeTargets`、`SetMode(0)`、`SetKDA/B/L`、`set_speed_*` 的返回值，失败抛异常并说明原因 | 忽略全部返回值，配错也能"启动成功" |
| 5 | `mode_ok` 增加右臂和头部检查（新参数 `head_supported_control_modes`，默认 [1]） | 只检查左臂、躯干、升降 |
| 6 | 时间戳为 0 的指令视为"无时间戳"并接受（节流告警）；未来超过 0.1 s 的拒绝 | 时间戳为 0 的指令被静默丢弃，表现为"机器人不动且无报错" |
| 7 | `info/robot_cmd_state` 每 5 个周期实际发布 | 发布者创建了但从不发布 |
| 8 | IMU 姿态填单位四元数 (0,0,0,1)，保留 `orientation_covariance[0] = -1` | 四元数全 0，是非法姿态 |
| 9 | CAN 转发线程在 `poll` 遇 `EINTR` 时重试 | 线程永久退出，且没有任何提示 |
| 10 | `set_mode` 失败时只刷新状态缓存 | 调用会顺带发布话题、修改指令目标的 `ReadRobotState` |
| 11 | Luna V3 三个 yaml 的 `robot_type` 改为各自机型名 | 三个文件都写成 `Gento_Luna_v2` |
| 12 | `robot_jog_gui.py` 改订阅 `info/controller_cmd_pos_*` 和 `info/joint_feedback`；新增 `robot_jog_gui.launch.py` 和只启动节点的 `bringup_node_only.launch.py` | GUI 订阅的话题在默认配置下不存在，面板永远显示 0 |
| 13 | 未连接时节流告警后返回 | 控制定时器里 `usleep(5 s)`，冻结全部回调 |

限位参数（`arm/head/body/lift_cmd_min/max`）是重建版新增的，各机型的值从对应 URDF 和 `.MvKDCfg` 取出写进了 8 个 yaml。参数留空表示不钳制；填写时长度必须和关节数一致，否则节点拒绝启动。

### 5.2 构建相关的修改

- `BUILD_RPATH` 和 `INSTALL_RPATH` 都设为 `${GENTO_SDK_ROOT}/lib`。原版只有安装后的 `RUNPATH /usr/local/lib`，从 build 目录直接运行找不到库。
- 去掉没有被链接的构建依赖 `pinocchio`、`hpp-fcl`、`rclpy`。
- `main` 的异常处理（`Marvin Robot Node startup failed: %s`）是**推断**：字符串和日志位置符号都存在，但没有逐条核对 landing pad 的反汇编。

### 5.3 假 SDK（`ros/tools/gento_sdk_stub`）

- 用真实的 SDK 4.7.1 头文件编译出同名的 `libGentoSDK.so`。所有调用默认返回成功，反馈直接回显上一次的位置指令，状态码按 RT 原始层编码维护。
- 反馈数据用双缓冲原子交换，避免和节点的读取发生数据竞争（早期版本是单缓冲，有竞争）。
- 故障注入环境变量（值为 `1` 时生效）：

  | 变量 | 效果 |
  |---|---|
  | `GENTO_STUB_FAIL_RT` | `FX_L1_Fbk_GetRT` / `GetSG` 返回空指针，测反馈缺失和停发 |
  | `GENTO_STUB_FAIL_MODE` | 所有 `SwitchTo*` 返回 −3，测切模式失败 |
  | `GENTO_STUB_FAIL_POSCMD` | `SetJointPosCmd` / `SetJointPosPDCmd` 返回 −4，测指令下发失败 |

  **注意**：测完要把这些变量清掉。teleop 测试时曾因 shell 里残留 `GENTO_STUB_FAIL_MODE=1`，导致节点启动时报 `Failed to switch the robot to idle at startup, error -3` 退出，看起来像代码 bug。

### 5.4 teleop 联调中的发现

- 机器人节点的限位检查是精确比较。Skye 的 `waist_joint_2` 在 home 位正好处于上限 0，teleop 的 QP 输出了 `1.6e-18` 这样的浮点零头，每个周期都触发截断告警。已在 QP 输出端钳到限位内解决，机器人节点这边不变。详见 [TELEOP.md](TELEOP.md) 第 5.1 节第 3 条。
- 原版 teleop launch 里的 `bringup_control` 没有加入 `LaunchDescription`，所以机器人节点总要单独启动，并手动调用 `set_ready` 和 `set_mode 1`。

---

## 6. 构建与运行

**真机（Orin，aarch64）**

```bash
sudo dpkg -i gento-sdk_4.7.1_arm64_ubuntu22.04.deb          # 装到 /usr/local
source /opt/ros/humble/setup.bash
colcon build --base-paths ros/src                            # 默认 -DGENTO_SDK_ROOT=/usr/local
source install/setup.bash
ros2 launch marvin_ros_control bringup_control_gento_skye_v2_920.launch.py
```

**x86 主机（假 SDK）**

```bash
dpkg-deb -x gento-sdk_4.7.1_arm64_ubuntu22.04.deb /tmp/gento
cmake -S ros/tools/gento_sdk_stub -B /tmp/gsdk_build \
      -DGENTO_SDK_HEADERS=/tmp/gento/usr/local/include/gentosdk -DCMAKE_INSTALL_PREFIX=/tmp/gsdk
cmake --build /tmp/gsdk_build && cmake --install /tmp/gsdk_build
export PATH=/usr/bin:/bin; unset CONDA_PREFIX PYTHONPATH GENTO_STUB_FAIL_RT GENTO_STUB_FAIL_MODE GENTO_STUB_FAIL_POSCMD
source /opt/ros/humble/setup.bash
colcon build --base-paths ros/src --cmake-args -DGENTO_SDK_ROOT=/tmp/gsdk
```

Anaconda 的 Python 排在 `PATH` 前面时，rosidl 会因为找不到 `em` 模块而失败，所以要先把 `PATH` 换成系统路径。

bringup launch 会 include `marvin_description` 的 `description_only_*.launch.py`。这个包不在重建范围内，需要把发行版的 `marvin_description` 追加到 `AMENT_PREFIX_PATH`；没有它时用 `bringup_node_only.launch.py`。

**启动后的使用顺序**

```bash
ros2 service call /tj/control/set_ready std_srvs/srv/Trigger
ros2 service call /tj/control/set_mode marvin_msgs/srv/Int "{data: 1}"   # 1 位置模式，3 阻抗/PD
ros2 service call /tj/control/get_faults marvin_msgs/srv/GetRobotFaults
```

---

## 7. 验证结果

| 项 | 结果 |
|---|---|
| 编译 | 零警告 |
| `cppcheck` | 只有 5 条风格提示，没有内存或安全类告警 |
| `info/joint_feedback` 频率 | 500 Hz（`pd_cmd_cycle_time_ms: 2`） |
| `set_ready` → `set_mode 3` → `get_faults` | 应答与逆向描述一致 |
| 指令回读 | `control/joint_cmd_A` 发出的指令能从 `info/controller_cmd_pos_A` 读回 |
| 安全修正 | 斜坡限速、NaN 拒绝、零时间戳接受、反馈故障注入后停发、切模式失败时明确报错退出、Ctrl-C 后下伺服，均已验证 |
| teleop 闭环 | Luna V3 680、Skye V2 920、Skye V1 三个机型上，teleop 全链路的关节指令经本节点下发，截断告警为 0（[TELEOP.md](TELEOP.md) 第 3.2 节） |

覆盖范围的限制：假 SDK 的反馈就是指令回显，所以"同步到反馈""指令回读"这类测试接近同义反复；SDK 超时、控制器断链、伺服报错这些路径只能靠故障注入粗略模拟。

---

## 8. 未知与风险

1. **SDK 的线程安全性未知**。重建版用全局递归锁串行化所有 `FX_L1_*` 调用，安全但会让切模式期间的控制周期等锁。
2. **IMU 线加速度的单位未知**（g 或 m/s²），目前原样输出。
3. `MarvinRobotNode` 偏移 0xbd9 和 0x3b0 处成员的用途未知（可能是早期版本的残留）。
4. `info/joint_temperatures` 的 QoS 是 SensorData 是**推断**。
5. CAN 桥的使用者**推断**为 Tool 包里的末端执行器驱动；它把 vcan 上的任意帧转发到手臂末端 CANFD 通道，本机任何能打开 vcan 的进程都能给末端设备发帧，访问控制要靠系统层。
6. 控制回路里每个周期仍有若干次堆分配（部分继承自原版），2 ms 周期下可能带来抖动。
7. **从未连接过真实控制器**。首次上真机建议：先只启用双臂，`speed_ratio` 调低，确认 `get_faults` 无故障后再 `set_mode 1`，并保持急停在手边。
