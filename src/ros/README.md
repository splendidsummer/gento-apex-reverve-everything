# `marvin_robot_node` 逆向重建（Apex 1.1.7.4 / Gento SDK 4.7.1）

本目录是对 `packages/kernelmind/apex/releases/1.1.7.4/install/marvin_ros_control` 里 `marvin_robot_node`（aarch64，未 strip 符号）的源码级重建，以及它依赖的 `marvin_msgs` 接口包。目标是让你能自己编译出一个**行为等价**的 SDK 桥接节点。

可信度标记沿用 `docs/REVERSE_ENGINEERING/REVERSE_ENGINEERING.md` 的约定：

- **观察**：反编译伪代码、反汇编、`.rodata` 字符串、符号表或 `.data` 常量直接可见。
- **推断**：由多处观察合理推出，但二进制里没有直接证据。
- **未知**：暂时无法确定。

除特别标注外，下文内容都是**观察**。

## 1. 目录结构

```
ros/
├── README.md                       本文
├── src/                            colcon 工作区源码
│   ├── marvin_msgs/                14 个 msg + 8 个 srv（原样拷贝自 install/share）
│   └── marvin_ros_control/
│       ├── include/marvin_ros_control/
│       │   ├── marvin_robot.hpp        SDK 封装类 MarvinRobot
│       │   └── marvin_robot_node.hpp   ROS 节点类 MarvinRobotNode
│       ├── src/
│       │   ├── marvin_robot.cpp
│       │   └── marvin_robot_node.cpp   含 main
│       ├── config/   launch/   scripts/robot_jog_gui.py   （原样拷贝）
│       ├── CMakeLists.txt  package.xml
├── tools/                          带 COLCON_IGNORE，不参与工作区构建
│   └── gento_sdk_stub/             x86 上用的假 libGentoSDK.so
└── re/                             逆向原始材料（符号链接，实体在 `_re/ros`）
    ├── decompiled/MarvinRobot/functions/0x*.c       Ghidra 伪代码
    ├── decompiled/MarvinRobotNode/functions/0x*.c
    └── rodata_strings.txt
```

`re/decompiled` 下的文件名就是 Ghidra 地址。**Ghidra 地址 = `nm` 地址 + 0x100000**。

## 2. 构建与运行

### 2.1 真机（Orin，aarch64）

```bash
sudo dpkg -i gento-sdk_4.7.1_arm64_ubuntu22.04.deb      # 装到 /usr/local
cd ros && source /opt/ros/humble/setup.bash
colcon build --base-paths src            # 默认 -DGENTO_SDK_ROOT=/usr/local
source install/setup.bash
ros2 launch marvin_ros_control bringup_control_gento_skye_v2_920.launch.py
```

bringup launch 会 include `marvin_description` 的 `description_only_*.launch.py`。这个包不在本次重建范围内，需要从原 install 拷贝或自行提供。

### 2.2 x86 主机（用假 SDK）

原 SDK 只有 aarch64 的 `.so`，所以在 x86 上编译测试时，用 `tools/gento_sdk_stub` 生成一个同名的假库。它使用真实的 4.7.1 头文件；所有调用都返回成功，反馈值直接回显上一次的位置指令。

```bash
dpkg-deb -x gento-sdk_4.7.1_arm64_ubuntu22.04.deb /tmp/gento
cmake -S ros/tools/gento_sdk_stub -B /tmp/gsdk_build \
      -DGENTO_SDK_HEADERS=/tmp/gento/usr/local/include/gentosdk -DCMAKE_INSTALL_PREFIX=/tmp/gsdk
cmake --build /tmp/gsdk_build && cmake --install /tmp/gsdk_build
cd ros && source /opt/ros/humble/setup.bash
colcon build --base-paths src --cmake-args -DGENTO_SDK_ROOT=/tmp/gsdk
```

如果装了 Anaconda，需要先把 `/usr/bin` 放到 `PATH` 最前面，否则 rosidl 会因为找不到 `em` 模块而失败。

已在本机（x86_64、Humble）验证过：编译零警告；用 `robot_param_skye_v2_920.yaml` 启动后，`info/joint_feedback` 发布频率为 500 Hz（`pd_cmd_cycle_time_ms: 2`）。依次调用 `set_ready`、`set_mode 3`、`get_faults` 的结果与下文描述一致；`control/joint_cmd_A` 发出的指令能从 `info/controller_cmd_pos_A` 回读到。

### 2.3 与原版的差异

构建相关：

- 原包 `package.xml` 声明了 `pinocchio`、`hpp-fcl`、`rclpy`，但原二进制的 `DT_NEEDED` 里没有这些库，所以重建版去掉了这几项构建依赖。原二进制的 `RUNPATH` 是 `/usr/local/lib`，重建版的 `BUILD_RPATH` 和 `INSTALL_RPATH` 都设成 `${GENTO_SDK_ROOT}/lib`（原版只有安装后的 RUNPATH，从 build 目录直接跑需要另设 `LD_LIBRARY_PATH`，这是重建版的修正）。
- `main` 的异常处理（`Marvin Robot Node startup failed: %s`）是**推断**：字符串和 `main::__rcutils_logging_location` 都存在，但没有逐条核对 landing pad 的反汇编。

安全与行为修正（2026-11-10 按 `REVIEW.md` 的审查结论逐项修掉，均已用假 SDK 验证）：

| # | 修正 | 原版行为 |
|---|---|---|
| 1 | 指令回调先做 `isfinite` 检查（非有限值整包拒绝），再按 `*_cmd_min/max` 参数钳制（各机型限位已从对应 URDF / `.MvKDCfg` 写进 8 个 yaml），最后在控制周期内按 `*_cmd_max_vel_rad_s` / `lift_cmd_max_vel_m_s` 做斜坡限速（目标值与下发值分离）。`PosCmd` 内再做一次有限值检查作为第二道防线 | 无任何校验，任意数值直达 SDK |
| 2 | `ReadRobotState` 改为返回 bool；反馈失败时本周期不下发，连续失败 5 个周期后自动清除 `ready/mode_ok` 并停止下发 | 反馈失败只打日志，仍用旧目标继续下发 |
| 3 | `main` 在 spin 退出后调用 `Shutdown()`（清故障→下伺服→清故障→断链），且执行器改为 `MultiThreadedExecutor`（控制与服务分属两个回调组，所有 SDK 调用用递归互斥锁串行化） | `Shutdown()` 是死代码；单线程 executor，切模式最坏阻塞约 10 s，未连接时定时器里睡 5 s 冻结全部回调 |
| 4 | 构造阶段检查 `SetModeTargets/SetMode(0)/SetKDA/B/L/set_speed_*` 的返回值，失败抛异常并说明原因；`ClearFault` 失败打 ERROR 后继续 | 全部忽略返回值，参数配错也能"启动成功"并默默用默认值 |
| 5 | `mode_ok` 增加右臂和头部检查（新增参数 `head_supported_control_modes`，默认 [1]） | 只检查左臂、躯干、升降 |
| 6 | 时间戳为 0 的指令视为"无时间戳"而接受（节流 WARN 提示）；未来时间戳超过 0.1 s 的指令拒绝 | 时间戳为 0 的指令被静默丢弃；未来时间戳不检查 |
| 7 | `info/robot_cmd_state` 现在每 5 个周期实际发布 commanded 状态（未 ready 时 -1） | 发布者创建了但从不发布 |
| 8 | IMU 姿态改为单位四元数 (0,0,0,1)，保留 `orientation_covariance[0] = -1` | 四元数全 0（非法姿态） |
| 9 | CAN 转发线程在 `poll` 遇 `EINTR` 时重试 | 线程永久退出且无人知道 |
| 10 | `set_mode` 失败路径改用轻量的状态缓存刷新，不再调会顺带发布话题的 `ReadRobotState` | 调 `ReadRobotState`（会发布、改指令目标） |
| 11 | Luna v3_615/680/750 三个 yaml 的 `robot_type` 改为各自机型名 | 三个文件都是 `Gento_Luna_v2` |
| 12 | `robot_jog_gui.py` 改订阅始终发布的 `info/controller_cmd_pos_*`（双臂）和 `info/joint_feedback`（躯干/升降/头部），升降行用米制步长，新增 `launch/robot_jog_gui.launch.py` 和只启动节点的 `launch/bringup_node_only.launch.py`（无 `marvin_description` 时用） | GUI 订阅的 `info/cmd_pos_*` 在默认配置下根本不存在，面板永远显示 0；且没有 launch 启动它 |
| 13 | 假 SDK 反馈改为双缓冲原子交换，消除数据竞争；新增故障注入环境变量 `GENTO_STUB_FAIL_RT/MODE/POSCMD=1`，可测反馈缺失、切模式失败、指令失败路径 | 单缓冲全局结构，与节点读取存在数据竞争；所有调用恒成功 |

保留未改的原版行为：`set_mode` 成功时 `error_code == -1`、左臂回调 WARN 的 `postion` 拼写、`speed_ratio` 只作用于躯干/升降（§8）。原版的死代码符号（`GetJointHome_A/B`、`emptyCmd`、`sdk_write_canA/B`、单参数 `GetState`）保留并在头文件中标注了"接口对齐用"，方便与二进制符号表对照。

## 3. 架构

```mermaid
flowchart LR
  subgraph Node["MarvinRobotNode (rclcpp::Node, 名称 marvin_robot_node)"]
    T1["ctrl 定时器<br/>pd_cmd_cycle_time_ms"] --> RRS["ReadRobotState()"]
    T1 --> PC["PosCmd(目标)"]
    SUB["control/joint_cmd_*"] --> TGT["指令目标缓存<br/>A/B/head/body/lift"]
    TGT --> PC
    SRV["set_ready / set_mode / clear_fault / get_faults"]
  end
  RRS --> MR["MarvinRobot (SDK 封装)"]
  PC --> MR
  SRV --> MR
  MR -->|"FX_L1_*"| SDK["libGentoSDK.so"]
  MR <-->|"SocketCAN 桥: vcan0↔ARM0, vcan1↔ARM1"| CAN["vcan0 / vcan1"]
```

原版整个节点只有一个单线程 executor（`rclcpp::spin`）。定时器、订阅和服务回调都在同一线程里执行，所以 `set_mode` 里的 `usleep`（最长约 0.7 s）会暂停控制回路。（观察：`main` 只调用 `rclcpp::spin`。）重建版已改为 2 线程 `MultiThreadedExecutor`，见 §2.3 第 3 条。

## 4. 节点接口（默认命名空间 `tj`）

### 4.1 发布

| 话题 | 类型 | QoS | 频率 / 条件 |
|---|---|---|---|
| `joint_states` | `sensor_msgs/JointState` | 10 | 控制周期 ÷ 5 |
| `info/joint_feedback` | `marvin_msgs/Jointfeedback` | SensorData | 每个控制周期 |
| `info/imu0` | `sensor_msgs/Imu` | SensorData | 每个控制周期 |
| `info/controller_cmd_pos_A` / `_B` | `JointcmdArm` | SensorData | 每个控制周期 |
| `info/cmd_pos_A` / `_B` / `_body` / `_head` | `JointcmdArm/Body/Head` | SensorData | 仅当 `publish_cmd_pos_debug: true` |
| `info/robot_state` | `std_msgs/Int16MultiArray` | 10 | 控制周期 ÷ 5 |
| `info/robot_cmd_state` | `std_msgs/Int16MultiArray` | 10 | **创建了但从不发布** |
| `info/joint_temperatures` | `marvin_msgs/JointTemperatures` | SensorData（推断） | 1 Hz |
| `robot_info_topic`（默认 `info/robot_info`） | `marvin_msgs/RobotInfo` | 10 | `max(robot_info_publish_period_s, 0.1)` 秒 |

### 4.2 订阅

QoS 都是 `KeepLast(1)`、best_effort、volatile。

| 话题 | 类型 | 写入的目标 |
|---|---|---|
| `control/joint_cmd_A` | `JointcmdArm` | 左臂 7 维 |
| `control/joint_cmd_B` | `JointcmdArm` | 右臂 7 维 |
| `control/joint_cmd_body` | `JointcmdBody` | `positions[0..lift_n)` 写升降，`positions[lift_n..lift_n+body_n)` 写躯干 |
| `control/joint_cmd_head` | `JointcmdHead` | 前 `head_n` 维，其余补 0 |

所有回调执行同样的检查：

1. 当 `check_cmd_timestamp` 为 true，且 `now - header.stamp > 0.1 s` 时，**静默丢弃**这条消息。时间按 `RCL_ROS_TIME` 构造。
2. 当 `mode_ok` 为 false 时，打 WARN 并丢弃：`Robot not in position or impedance mode.`。左臂回调里的拼写是 `postion`，原样保留。
3. 否则只更新目标缓存，不直接下发；由控制定时器统一调用 `PosCmd` 下发。

### 4.3 服务

| 服务 | 类型 | 行为 |
|---|---|---|
| `control/set_ready` | `std_srvs/Trigger` | 把指令目标同步成当前反馈，然后 `ready = true`。见 §6.3 |
| `control/set_mode` | `marvin_msgs/Int` | 0 = 空闲，1 = 位置模式，3 = 阻抗/PD 模式（取决于 `mode3_targets`）。见 §6.4 |
| `control/clear_fault` | `std_srvs/Trigger` | 对每个启用的部件调用 `ResetError`，每次调用后等待 100 ms |
| `control/get_faults` | `marvin_msgs/GetRobotFaults` | 逐部件返回 `StateCtr` 和伺服错误码，外加 SDK 系统消息 |

## 5. 参数

声明顺序和默认值都与原版一致。

| 参数 | 类型 | 默认值 | 说明 |
|---|---|---|---|
| `left_joints` / `right_joints` | string[] | 空 | 都**必须**是 7 个，否则构造函数抛异常（无条件检查） |
| `head_joints` / `body_joints` / `lift_joints` | string[] | 空 | 上限分别为 3、6、2，且 lift + body ≤ 6；列表为空表示该部件不启用 |
| `left_pd.k` / `left_pd.d` | double[] | [2,2,2,1.6,1,1,1] / [0.6,0.6,0.6,0.4,0.2,0.2,0.2] | 只存进对象，`set_mode 3` 时才调 `SetJointKD` 下发 |
| `right_pd.k` / `right_pd.d` | double[] | 同左臂 | |
| `body_pd.k` / `body_pd.d` | double[] | [12,12,12,8,6,4] / [4,4,4,3,2,1] | 只要躯干或升降启用，就立即调 `SetPD(1, BODY)` |
| `robot_ip` | string | `192.168.1.190` | 所有 yaml 都配置成 `6.6.7.190` |
| `left_tool` / `right_tool` | double[] | **无默认值** | 必须各 10 个值，`[0]` 是质量；调 `SetToolD` |
| `speed_ratio` / `accel_ratio` | int | 50 / 50 | **只作用于躯干和升降**；双臂和头部硬编码 100/100 |
| `pd_cmd_cycle_time_ms` | int | 10 | 小于 1 时退回 10；同时是控制定时器周期和 `Config_SetPDCmdCycleTime` 的参数 |
| `robot_type` | string | `unknown` | 原样填进 RobotInfo |
| `robot_info_topic` | string | `info/robot_info` | |
| `robot_info_publish_period_s` | double | 5.0 | 下限 0.1 |
| `publish_cmd_pos_debug` | bool | false | |
| `check_cmd_timestamp` | bool | true | |
| `mode1_targets` / `mode3_targets` | int[] | [1,1,1,1] / [3,1,1,1] | 顺序是 **[arm, head, body, lift]**；取值见 §6.2 |
| `arm_supported_control_modes` | int[] | [2,3] | 用来计算 `mode_ok`，按原始 RT 状态码比较 |
| `body_supported_control_modes` | int[] | [1,2] | |
| `lift_supported_control_modes` | int[] | [1] | |

各配置文件的差异：

- Luna：`mode3 = [2,1,2,0]`，`arm_sup = [1,2]`，没有升降。
- Skye：头部 2 个关节，`lift = [waist_joint_1]`，`body = [waist_joint_2, waist_joint_3]`，`mode3 = [2,1,1,1]`，`body_sup = [1]`。
- m3 / m6：只有双臂；yaml 里还有一些节点从不读取的键，如 `left_base_name`。

## 6. 行为细节

### 6.1 启动流程（`MarvinRobotNode::MarvinRobotNode`，0x1984e0）

1. 读取关节名，校验数量，然后打印 `Arm/Head/Body/Lift active: 1/0`（cout，以 0/1 显示）。
2. 拼接 `all_joint_names`，顺序为 **L(7)、R(7)、lift、body、head**。
3. 调用 `MarvinRobot::init(ip, pd)`：
   - 检查 SDK 版本必须正好是 `0x040701`。
   - 调用 `Link`，失败时节点打 FATAL 并抛异常。
   - 对双臂调用 `SetJointKD`，这里用的是 **MarvinRobot 内部默认值** K = [5,3,2,3,2,1,1]、D = [0.4,0.3,0.2,0.3,0.2,0.1,0.1]，不是 ROS 参数。
   - 调用 `Config_SetPDCmdCycleTime`，等待 5 ms，然后打开 vcan0/vcan1 并启动 2 个 CAN 转发线程。
4. 版本校验：如果 `((sdk ^ ctrl) & 0xffff00) != 0`，打 FATAL 并抛异常。也就是说主、次版本号必须一致，补丁号可以不同。
5. 依次调用 `SetActiveComponents`、`ClearFault`（每个部件之后等待 100 ms）、`SetModeTargets(1/3)`、`SetMode(0)`（全部切到空闲）。
6. 调用 `SetKDA`、`SetKDB`（只存值），按需调用 `SetKDL`，然后调用 `set_speed_*`、`init_tool_dyna`。
7. 创建 3 个定时器、发布者、订阅和服务。

### 6.2 SDK 状态码：两套编码（之前标为未知，已由头文件确认）

`FXCommon.h` 里定义了两套状态编码：

- **API 层** `FXStateType`：`FX_L1_Fbk_CurrentState` 返回这一套。其中 0 = 空闲，1 = 位置，2 = 关节阻抗，10 = 释放，**11 = PD**，100 = 错误，101 = 过渡中。
- **RT 原始层** `ArmState`/`BodyState`/`HeadState`/`LiftState`：`ROBOT_RT.m_*_State.m_CurState` 存的是这一套。其中 0 = 空闲，1 = 位置，**2 = 力矩（PD/阻抗）**，3 = 协作释放，4 = MIT，50 = 过渡标记，100 = 错误，101–109 = 正在切换到某状态。

节点里的用法：

- `PosCmd` 用 `Fbk_CurrentState(obj) == 11` 来判断走 PD 接口还是普通位置接口。
- `mode_ok`、`info/robot_state`、`get_faults` 用的都是 **RT 原始码**。所以 `arm_supported_control_modes: [2,3]` 的意思是“力矩/PD 模式或协作释放模式”。

`mode1_targets`/`mode3_targets` 的取值由 `switch_obj_to_target` 解释：

| 值 | SDK 调用 |
|---|---|
| 0 | `SwitchToIdle(obj, 2000)` |
| 1 | `SwitchToPositionMode(obj, 2000, vel, acc)` |
| 2 | `SwitchToPDMode(obj, 2000, vel, acc, K, D)` |
| 3 | `SwitchToCollaborativeRelease(obj, 2000)` |
| 其他 | 打印 `[ERROR] marvin_robot: unsupported target state N`，错误码 −5 |

### 6.3 控制回路（`timer_ctrl_callback` 0x1a08e0、`ReadRobotState` 0x19db60）

```
timer_ctrl_callback:
  若未连接: WARN "Robot not connected. Skipping state retrieval." 然后 usleep(5 s)（会阻塞 executor）
  ReadRobotState()
  若 mode_ok && ready: PosCmd(A, B, head, body, lift)
```

`ReadRobotState` 依次执行：

1. 读取每个启用部件的反馈。任何一个失败就打 1 s 节流的 WARN 并返回。节流间隔来自 `.data` 中的 `__rcutils_logging_duration = 1e9 ns`。
2. 读取 IMU 并发布 `info/imu0`，`frame_id` 为 `device_base_imu`：
   - `orientation` 全 0，`orientation_covariance[0] = -1`，表示没有姿态数据。
   - 角速度取 `IMU[3..5]`，单位从 deg/s 转成 rad/s。
   - 线加速度取 `IMU[0..2]`，原样输出，单位是 SDK 原始单位（**未知**，可能是 g 或 m/s²）。
3. 组装 `JointState`：顺序为双臂、升降、躯干、头。头部的速度和力矩填 0；升降的速度和力矩也是 0。
4. 组装 `Jointfeedback`：`body_*` 前面放升降值，后面放躯干值，总共不超过 6 个。
5. **在 ready 为 false 时，每个周期都把指令目标设成当前反馈**，这样一旦进入 ready，第一帧下发的就是当前位置，不会跳变。
6. 发布 `joint_feedback`。如果开启了调试，再发布 `cmd_pos_*`。然后发布 `controller_cmd_pos_A/B`，数据来自 `ARM_OUT.m_ARM_FBK_Joint_Cmd`，即控制器实际执行的指令。
7. 每 5 个周期执行一次：
   - 发布 `joint_states`。
   - 用 `GetState(cur, cmd, err)` 取状态（顺序为 arm0、arm1、head、body、lift、0），计算：
     `mode_ok = (!arm || cur[0] ∈ arm_sup) && (!body || cur[3] ∈ body_sup) && (!lift || cur[4] ∈ lift_sup)`。
     这里**只检查左臂**，不检查右臂和头。
   - 发布 `robot_state.data = cur[0..5]`。未 ready 时 6 个值全是 −1。

`PosCmd`（0x1a8560）的单位换算：

- 弧度乘 57.29577951308232 转成度；升降值乘 1000，即米转毫米。
- 头部下发顺序是 **[h1, h0, h2]**，ROS 和 SDK 的头部前两维互换，读取时同样互换。
- 双臂和躯干：若 `CurrentState == 11` 则用 `SetJointPosPDCmd`，否则用 `SetJointPosCmd`。
- 升降和头部：总是用 `SetJointPosCmd`。
- 返回值是所有部件调用都返回 0。

### 6.4 `set_mode`（0x19fba0）

```
resp = {error_code: -1, success: false, message: ""}
若未连接         → error_code = -27，WARN（不设 message）
否则若未 ready    → error_code = -6，"Robot not ready. Cannot set mode."
否则若 mode ∉ {0,1,3} → error_code = -5，"Invalid mode requested. Valid modes are 0, 1, or 3. 2 is not used"
否则:
  若 mode ≠ 0:
    sync_command_targets_to_feedback 失败 → ready = false，error_code = -6
    PosCmd(目标) 失败 → ready = false，error_code = -1
  SetMode(mode, err):
    成功 → success = true，error_code 仍然是 -1（原版行为，不要依赖 error_code 判断成功）
    失败 → 调 ReadRobotState，再取 GetState；
           error_code = errs[0] 或 errs[1] 或 SetMode 的 err；
           message 为 "Failed to set mode to M; current=[...], commanded=[...], errors=[...]"
```

`MarvinRobot::SetMode`（0x1a8e20）的时序：

- **mode 0**：按 双臂 → 躯干 → 升降 → 头 的顺序调 `SwitchToIdle`。
- **mode 1**：
  1. 双臂按 `target[arm]` 切换，vel = acc = 10。
  2. 等待 500 ms。
  3. 躯干、升降、头依次按各自 target 切换。
- **mode 3**：
  1. 先对双臂调 `SetJointKD`，用的是 ROS 参数 `left_pd`/`right_pd`。
  2. 等待 100 ms。
  3. 双臂切换，vel = acc = 100。
  4. 等待 500 ms。
  5. 躯干、升降、头依次切换。
- 所有合法模式最后都再等待 100 ms。躯干、升降、头切到 PD 时用的 K/D 都是 body_pd。

### 6.5 `set_ready` / `get_faults` / `clear_fault`

- `set_ready`：
  - 未连接时：success = false，message 为 `Robot not connected. Cannot set ready state.`。
  - 同步失败时：`ready = false`，message 为 `Robot feedback unavailable. Cannot set ready state safely.`。
  - 成功时：`ready = true`，message 为 `Robot is ready.`。
  - **没有服务能把 ready 置回 false**。只有 `set_mode` 失败时才会清掉 ready。
- `get_faults`：
  - 部件顺序为 left_arm、right_arm、head、body、lift（只包含启用的部件）。
  - `has_fault = state_error_code != 0 || 任一伺服错误码 != 0`。
  - `message` 是 `GetSystemMsg` 的内容；为空时填 `Robot fault status queried successfully.` 或 `Failed to query robot fault status.`。这两句**不打日志**。
- `clear_fault`：对启用部件按 双臂 → 躯干 → 升降 → 头 的顺序调 `ResetError(obj, 1000)`，每次之后等待 100 ms。

### 6.6 CAN 桥（`init_can`、`forward_to_sdk` 0x1a7c40、`forward_to_sockets` 0x1a9f70）

`MarvinRobot::init` 会打开 SocketCAN `vcan0` 和 `vcan1`，并启动两个线程。用途推断是让末端工具（夹爪、灵巧手）的驱动通过虚拟 CAN 访问手臂末端的 CANFD 通道（**推断**）。

- **vcan 到 SDK 方向**：用 `poll` 等待两个 fd，超时 1 ms。读到 `can_frame` 后组装 `buf = [can_id(4B LE)] + data[dlc]`，调 `Terminal_SetData(ARM0/1, FX_CHN_CANFD, 0, buf, dlc+4)`。
- **SDK 到 vcan 方向**：轮询 `Terminal_GetData(ARM0/1, 0, …)`。返回值大于 4 时，前 4 字节是 `can_id`，`dlc = min(n-4, 8)`，然后写到对应的 vcan。两边都没有数据时 `nanosleep` 1 ms。
- 打开失败只用 `CAN` logger 打 ERROR，**不影响节点启动**。冒烟测试里出现的 `No such interface: vcan0` 就是这种情况。
- 节点里的 `0xbb8` 标志（"Tool communication channel"）在 1.1.7.4 中从未被置为 true。

### 6.7 关闭

`MarvinRobotNode::Shutdown()`（0x13dc10）会依次执行 ClearFault、servo_off、ClearFault、disconnect，但**没有任何调用者**。析构函数只销毁 `MarvinRobot`，后者在 `disconnect` 中 join 线程并调用 `Unlink`。所以原版 Ctrl-C 退出时**伺服保持在当前模式**，不会切到空闲。重建版已在 spin 退出后调用 `Shutdown()`，见 §2.3 第 3 条。

## 7. 内存布局速查

只列复现时可能用得到的字段。

`MarvinRobot`（对象大小 0x738）：

| 偏移 | 含义 |
|---|---|
| 0x000 | CAN 调试打印开关（默认 0） |
| 0x350 | connected |
| 0x354 / 0x358 | vcan0 / vcan1 的 fd |
| 0x35c | CAN 线程停止标志 |
| 0x360 / 0x368 | 两个 `std::thread` |
| 0x370 / 0x3b0 | 左右臂 home 位姿（度）：[±73.599, −63.546, ∓21.671, −48.365, 0.024, 0.005, 0.008] |
| 0x3f0–0x4c8 | 左右臂 K/D |
| 0x4d0–0x528 | body K/D |
| 0x530–0x608 | 4 组 7 维数组，K 全为 1、D 与臂相同；**未使用** |
| 0x610 / 0x620 | mode1 / mode3 targets，int[4]，顺序 [arm, head, body, lift] |
| 0x630–0x633 | 启用标志，顺序 arm、head、body、lift |
| 0x634 / 0x648 / 0x65c | err / cur / cmd 状态，int[5]，顺序 arm0、arm1、head、body、lift |
| 0x670 | 双臂低速标志 |

`MarvinRobotNode`（对象大小 0xc58）：

| 偏移 | 含义 |
|---|---|
| 0x380–0x410 | 关节名 vector，顺序 L、R、(0x3b0 未知)、head、body、lift、all |
| 0x428 | `unique_ptr<MarvinRobot>` |
| 0x688 / 0x6c0 / 0x6f8 / 0x710 / 0x728 | 指令目标 A / B / head / body / lift |
| 0x740 / 0x758 / 0x770 | 三组 supported modes |
| 0x788 | ready |
| 0x789 | mode_ok |
| 0x78a–0x78d | 启用标志，顺序 arm、head、body、lift |
| 0x790 | 周期计数 |
| 0xbb8 | 工具通道标志 |
| 0xbda | publish_cmd_pos_debug |
| 0xbdb | check_cmd_timestamp |
| 0xbd9 | 初值为 1，**用途未知** |
| 0xc00 / 0xc28 | SDK / 控制器版本号 |
| 0xc50 | `atomic<bool>`，在 set_mode 开头置 false、结尾置 true，没有读者 |

## 8. 已知怪异行为（原版如此；标注了处理状态，未特别说明的仍保留）

1. `set_mode` 成功时 `error_code == -1`。
2. 左臂回调的 WARN 拼写为 `postion`。
3. `info/robot_cmd_state` 创建了但从不发布。
4. `speed_ratio` / `accel_ratio` 只作用于躯干和升降。
5. `mode_ok` 只检查左臂状态。
6. 未连接时控制定时器里 `usleep(5 s)`，会阻塞所有回调。
7. 退出时不下伺服（`Shutdown` 是死代码）。
8. `MarvinRobot::init` 用内部默认 K/D 初始化双臂；ROS 参数 `left_pd`/`right_pd` 要到 `set_mode 3` 时才生效。
9. `SetKDL` 中 Ghidra 把错误串解析成了 “7 elements”，而函数实际检查的是 6 个元素；`.rodata` 里也有 “6 elements” 版本，重建版使用 6（**推断**）。

## 9. 仍然未知

- IMU 线加速度的单位。
- `0xbd9`、`0x3b0` 处 vector 的用途（可能是早期版本的残留）。
- `JointTemperatures` 发布者的 QoS 是否为 SensorData（**推断**为是，因为与其他 `info/*` 话题的构造模式相同）。
- 虚拟 CAN 桥在整套系统里由谁使用（**推断**为 Tool 包中的末端执行器驱动；见主文档 §11）。
