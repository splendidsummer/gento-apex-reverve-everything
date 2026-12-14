# Gento Apex v1.1.7.4g 逆向分析报告

日期：2026-11-10（2026-11-11 第五轮：新增 [UI.md](UI.md)、[TOOL.md](TOOL.md)，[SDK.md](SDK.md) 增加独立 SDK 包一节；第四轮更新：快照按 release [v1.1.7.4gento](https://github.com/Gento-Teleoperation-Apex/KernelMind_Apex_Deb/releases/tag/v1.1.7.4gento) 重新生成，全文统一按 1.1.7.4 描述；同日补充：`libGentoSDK.so` 的链接范围按动态链接表重核，并补充 SDK 的运行时加载方式与控制器职责）。组件版本、安装位置和快照组成见 [VERSION_CONTROL.md](../../VERSION_CONTROL.md)。分析对象包括 `packages/` 下的交付安装包、Pico VR APK、快照 `apex-kermind.tar`（解压在 `packages/kernelmind/`），以及 SDK 包 `gento-sdk_4.7.1_arm64_ubuntu22.04.deb`（从机器人上的 1.1.7.4 交付包复制而来，下文“独立 SDK 包”均指它）。工具为 REA 6.8.0（Ghidra 12.1.4 提供原生反编译，IL2CPP 元数据读取由 REA 内置）以及常规命令行工具。

本文所有结论都来自**静态分析**：没有在机器人、头显或网络上实际运行或抓包。每条结论标注证据类型：

- **观察**：直接读到的文件内容、符号、反编译结果。
- **推断**：由观察合理推出，但没有直接证据。
- **未知**：还没确认。

---

## 1. 结论摘要

1. 系统分层与描述一致：**SDK → ROS 2 包 → teleop → UI**，另有 Pico 头显程序直接和 teleop 层通信。（观察）
2. 整个 Core 的 `install` 里，动态链接表写了 `libGentoSDK.so` 的二进制**只有 `marvin_robot_node`**。`controller_udp`、`teleop_manager_v2`、`qp_controller`、`joint_cmd_mux` 都不加载这个库，它们把关节指令发到 ROS 话题，由 `marvin_robot_node` 调 SDK。（观察）
3. 交付的 SDK 是 **4.7.1**（ABI `4.7`）。独立 SDK 包带有 4.7.1 的**完整头文件**，覆盖全部 136 个 `FX_L1_*` 函数，库文件与 Core 内置的逐字节相同。（观察）
4. SDK 与机器人控制器之间走 **UDP 3720–3727** 共 8 个端口（本地端口与远端端口相同）：3720 握手与心跳（`FXASK` / `FXACK` / `FXBEAT`），3721 是 1 kHz 实时状态与指令，3722 慢速状态，3723/3724 左右臂末端 CANFD/485 透传，3725 控制器系统消息，3726/3727 左右灵巧手。每个端口的包长都与头文件里的结构体大小对上。（观察）
5. Pico 头显与机器人之间的协议已从**两端**对上：UDP 收发 JSON 位姿；TCP 二进制帧头**分方向**，头显发 `0x3F`、机器人发 `0xCF`，帧尾都是 `0xA5`；另有 745 字节的 `PICO9` 原始帧，布局已从头显组帧代码逐字节确认，机器人只取其中 X/Y/A/B 四个按键。机器人端所有端口默认值已在二进制里核实。设备发现是例外：机器人用 UDP 8888 广播，头显用组播 224.0.0.225:7447，两端报文格式也不同，按静态代码看互相发现不了（7.7）。头显 APK 的逆向记录见 [PICO_APK.md](PICO_APK.md)。（观察 + 推断）
6. UI 是 Electron + React，主要调用机器人主机上 `apex_backend`（FastAPI，端口 8080）的 REST/WebSocket 接口；ROS 话题也经后端 `/ws/v1/topics` 转发，不连 rosbridge（9090 只是未使用的旧配置）。详见 [UI.md](UI.md)。（观察）
7. 视频走 Camera 包内的 WebRTC 信令服务器（WebSocket 8554），四路相机拼成一路 2×2 H.264，发布到 3 个房间 `10/11/12`。三个房间内容相同，区别只是每个房间限一个观看者：头显用 10，UI 优先用 11。（观察；12 的用途为推断）
8. Tool 2.0.1 的驱动全部在 `teleoperation-apex-runtime` 容器内以非 root、只读方式运行。DM、ZY 夹爪在进程内直接走 SocketCAN，**都没有反馈超时**；XHAND 走 USB-RS485；一代 Wuji 不用统一夹爪接口，收 20 关节指令。详见 [TOOL.md](TOOL.md)。（观察；风险后果为推断）
9. 独立 SDK 包还提供本地运动学、干涉检测和 TCP 10240 文件传输接口，Apex 都没有使用（[SDK.md](SDK.md) 第 6 节）。（观察）

---

## 2. 分析对象

配套版本、安装位置、快照 `apex-kermind.tar` 的组成和校验值在 [VERSION_CONTROL.md](../../VERSION_CONTROL.md)。`packages/` 下的安装包从机器人主机的交付目录拷来；`_re/` 是用 `dpkg-deb` 拆出来的文件树，只用于分析，不能直接拿去安装。`packages/kernelmind/apex/current` 和 `install` 是机器人上的绝对路径链接，在本机打不开。

重建源码、反编译原文和解包原文件分别在哪、该打开哪个文件，见 [SOURCE_GUIDE.md](SOURCE_GUIDE.md)。

### 2.1 文件清单

| 组件 | 来源 | 包内名称 / 版本 | 位置 |
|---|---|---|---|
| Core | `Gento-Teleoperation-Apex_v1.1.7.4o_humble_arm64.deb` | `gento-apex` 1.1.7.4，arm64 | `_re/core/root/opt/kernelmind/apex/releases/1.1.7.4/`，快照中为 `packages/kernelmind/apex/releases/1.1.7.4/` |
| SDK | `gento-sdk_4.7.1_arm64_ubuntu22.04.deb` | `gento-sdk` 4.7.1，头文件 + 库 + `gento-sdk-version` | 安装到 `/usr/local/{include/gentosdk,lib,bin}` |
| Tool | `gento-apex-tool_2.0.1o_humble_arm64.deb` | `gento-apex-tool` 2.0.1 | `_re/tool/root/`，快照中为 `packages/kernelmind/apex_tool/` |
| Camera | `Apex-cam_v1.3.3o_humble_arm64.zip` 内的 deb | `kernelmind-apex-camera-orin` 1.3.3 | `_re/cam/root/`（`dpkg-deb` 拆出的文件树），快照中为 `packages/kernelmind/apex_camera/` |
| UI | `Apex-UI_v1.1.7.3_amd64.deb` | `apexteleop` 1.1.7.3，amd64 | `_re/ui/root/opt/ApexTeleop/` |
| Pico VR | `Apex-VR_v1.1.0.3_pxr.apk` | `com.KernalMind.Apex_Teleop` `1.1.0.3_pxr` | `_re/vr/`（仅关键文件） |
| Pico VR（旧） | `Apex_Teleop_1.0.8.2_pxr.apk` | `1.0.8.2_pxr` | 仅读了 `PlayerPrefsConfig.json` |

几个仓库目录（`KernelMind_Apex_Deb`、`KernelMind_Apex_Web_Deb`、`Apex-tool-deb`、`Apex_Camera_Deb`）基本只有说明文档，**真正的软件都在安装包里**。本报告里的 SDK 接口只按 4.7.1 交付包描述。

---

## 3. 总体架构

```mermaid
flowchart TD
  PICO["Pico 头显 Apex-VR 1.1.0.3"] -->|"UDP JSON 9000/9001/9004"| CU["controller_udp"]
  CU -->|"UDP JSON 9002/9003 末端反馈"| PICO
  PICO <-->|"TCP 9010 二进制帧"| CU
  PICO <-->|"PICO9 帧 9870/9871"| CU
  CU -.->|"UDP 8888 发现广播（头显不接收，见 7.7）"| PICO
  PICO -->|"HTTP 8080"| BE
  PICO <-->|"WebSocket 8554 信令 + WebRTC"| CAM["Camera: quad_csi_quickview"]
  UI["Apex UI (Electron)"] -->|"REST /api/v1, WS /ws/v1 :8080"| BE["apex_backend (FastAPI + rclpy)"]
  UI <-->|"WebSocket 8554 信令 + WebRTC"| CAM
  UI -->|"HTTP 8012"| GR["gento_replay_ui_node"]
  BE -->|"/ws/v1/topics 转发"| ROS(("ROS 2 话题/服务"))
  CU -->|"control/vr_body 等"| TM["teleop_manager_v2"]
  TM -->|"control/ik_request/vr"| IKM["ik_request_mux"]
  IKM -->|"control/ik_request"| QP["qp_controller (daqp)"]
  QP -->|"control/qp_controller/*"| JCM["joint_cmd_mux"]
  JCM -->|"control/joint_cmd_*"| MRN["marvin_robot_node"]
  MRN -->|"FX_L1_* 调用"| SDK["libGentoSDK.so 4.7.1"]
  SDK <-->|"UDP 3720–3727, 1 kHz"| CTRL["机器人控制器 6.6.7.190"]
  CU -->|"control/gripperValueL/R"| TOOL["Tool 节点 (DM / ZY / Wuji / XHAND)"]
```

所有遥操节点运行在 ROS 命名空间 `tj` 下（来自 `APEX_ROS_NAMESPACE`，默认 `tj`）。Core 本体运行在 Docker 镜像 `teleoperation-apex-runtime:1.0.4`（ABI `humble-r2`）里。

构建机路径从二进制的日志字符串中泄露（观察）：`/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/`，源文件包括 `marvin_teleop/src/controller_udp_node.cpp`、`marvin_teleop/src/IK_node.cpp`（即 `teleop_manager_v2`）、`marvin_qp_controller/src/qp_controller_ros2_wrapper.cpp`。

---

## 4. SDK 层

全文在 [SDK.md](SDK.md)。下面只留结论，连接步骤、端口表和指令分段以那份为准。

**文件**：`libGentoSDK.so`，arm64，未 strip。`sdk-manifest.json` 声明版本 `4.7.1`、ABI `4.7`、SHA-256 `3a60f8f8…aad256`。（观察）

| 场景 | 路径 |
|---|---|
| 机器人主机 | `/opt/kernelmind/apex/releases/1.1.7.4/sdk/lib/libGentoSDK.so` |
| 本仓库快照 | `packages/kernelmind/apex/releases/1.1.7.4/sdk/lib/libGentoSDK.so` |
| 本仓库拆包 | `_re/core/root/opt/kernelmind/apex/releases/1.1.7.4/sdk/lib/libGentoSDK.so` |
| 容器内 | `/opt/kernelmind/apex/sdk/lib/libGentoSDK.so` |

**作用**：它是 Gento 机器人的底层 SDK 库，版本 4.7.1。它提供 `FX_L1_*` 系列接口，通过 UDP 3720–3727 与机器人控制器 `6.6.7.190` 通信，下发关节指令并读回 1 kHz 的实时状态。整个 Core 里只有 `marvin_robot_node` 加载它，其他节点只发 ROS 话题（第 5 节）。Camera 和 Tool 的二进制都不链接它。（观察）

**机器人控制器 `6.6.7.190`**：机器人本体上的实时运动控制器，与运行 Core 的主机是两台设备。从 SDK 的接口和数据结构看，它负责（观察）：

- 接收关节位置 / PD / 力矩 / MIT 指令，在本地闭环驱动左右臂、头、躯干、升降的电机；
- 以 1 kHz 回报实时状态（关节反馈、IMU、帧序号），慢速组回报温度、参数和轨迹状态；
- 管理部件状态（空闲、位置、PD、协作释放、急停）、伺服错误码、软限位、抱闸；
- 通过 EtherCAT 管理伺服从站（SDO 读写），并透传末端 CANFD / RS485 和灵巧手数据；
- 保存机型参数（`R.BASIC.Name`、各部件自由度），处理固件升级、重启、IP、SN 等运维操作；
- 同一时刻只允许一个客户端取得控制权（3720 握手，被占用时返回 `-22`）。

各条链路的端口、帧格式和时序见 [COMM_PROTOCOL.md](COMM_PROTOCOL.md)。端口、指令码、实时信号和运维操作码的明细表见 [CONTROLLER.md](CONTROLLER.md)。连接流程、8 个端口和指令分段见 [SDK.md](SDK.md)。

**运行时加载**（观察，来自 `install/apex_backend/share/apex_backend/docker/` 下的脚本）：

1. Runtime 1.0.4 镜像本身不带 SDK。`build_runtime_image.sh` 在 SDK-free 模式下会检查镜像中不存在 `/usr/local/lib/libGentoSDK.so`。
2. `install_stack.sh` 启动容器时，把发布目录里的 `sdk/` 以只读方式挂载到容器内的 `/opt/kernelmind/apex/sdk`：`--mount "type=bind,source=${RELEASE_DIR}/sdk,target=/opt/kernelmind/apex/sdk,readonly"`。
3. `runtime-entrypoint.sh` 调 `sdk_payload.py` 校验：manifest 的版本 / ABI / 归属为 `4.7.1` / `4.7` / `core`；`sdk/` 下只有库和 manifest 两个文件；库的 SHA-256 与 manifest 一致；用 `ctypes` 加载后 `FX_L1_System_GetSDKVersion()` 返回 `0x40701`，且 `FX_L1_System_Link`、`FX_L1_Runtime_SetJointPosCmd`、`FX_L1_Config_SetInterferenceEnable/Disable` 存在。任一项不满足就拒绝启动。
4. 校验通过后设置 `GENTO_SDK_ROOT=/opt/kernelmind/apex/sdk` 和 `LD_LIBRARY_PATH=/opt/kernelmind/apex/sdk/lib:...`。`marvin_robot_node` 的 RUNPATH 是 `/usr/local/lib`，但容器里该位置没有 SDK，实际靠 `LD_LIBRARY_PATH` 找到发布目录这一份。

因此 SDK 跟随 Core release：`current` 指向哪个 release，容器挂载的就是哪个 release 的 SDK。Tool 的 `libexec/tool_runtime.py` 对同一个 `release/sdk` 做相同的完整性检查，但不加载它。独立 SDK 包装到主机 `/usr/local/lib`，并附带头文件，不参与 1.1.7.4 的运行时加载（推断：用于开发编译）。

版本与头文件、连接步骤、8 个端口和指令分段见 [SDK.md](SDK.md)。

---

## 5. ROS 层：SDK 桥接 `marvin_robot_node`

控制器、SDK 和 ROS 是三层。SDK 不直接连到整个 ROS 图，中间只有 `marvin_robot_node`。指令从 ROS 经这个节点进入 SDK，再发到控制器；状态沿原路返回。（观察）该节点已重建为可编译源码（`ros/src/`），重建方案、架构、复现要点和修改记录见 [ROS.md](ROS.md)。

```mermaid
flowchart TD
  CTRL["机器人控制器 6.6.7.190"] <-->|"UDP 3720–3727"| SDK["libGentoSDK.so 4.7.1"]
  SDK <-->|"FX_L1_*"| MRN["marvin_robot_node"]
  MRN <-->|"ROS 话题 / 服务，命名空间 tj"| NODES["其余遥操节点"]
```

**依据**：对 `packages/kernelmind/apex/releases/1.1.7.4/install` 下全部可执行文件和 `.so` 执行 `readelf -d`，只查动态链接表里的 `DT_NEEDED`；另用 REA + Ghidra 反编译 `install/marvin_ros_control/lib/marvin_ros_control/marvin_robot_node`（`MarvinRobot::PosCmd` 伪代码，以及 `SetJointPosCmd`、`System_Link` 的调用者分析）。

“链接”指 ELF 的 `DT_NEEDED` 记录，也就是运行时要加载这个 `.so`。它不表示某个源文件里出现过 SDK 的名字。按这个标准，整个 Core `install` 里只有 `marvin_robot_node` 加载 `libGentoSDK.so`。`controller_udp`、`teleop_manager_v2`、`qp_controller`、`joint_cmd_mux` 的链接表里都没有它：它们只发布或转发 ROS 话题，关节指令到 `control/joint_cmd_*` 之后，才由 `marvin_robot_node` 调 SDK。（观察）

`marvin_robot_node` 导入的 23 个 SDK 符号（观察）：

`FX_L1_System_Link`、`FX_L1_System_Unlink`、`FX_L1_System_GetSDKVersion`、`FX_L1_System_GetControllerVersion`、`FX_L1_Config_SetPDCmdCycleTime`、`FX_L1_Runtime_SetJointPosCmd`、`FX_L1_Runtime_SetJointPosPDCmd`、`FX_L1_Runtime_SetJointKD`、`FX_L1_Runtime_SetPD`、`FX_L1_Runtime_SetSpeedRatio`、`FX_L1_Runtime_SetToolD`、`FX_L1_State_SwitchToIdle`、`FX_L1_State_SwitchToPositionMode`、`FX_L1_State_SwitchToPDMode`、`FX_L1_State_SwitchToCollaborativeRelease`、`FX_L1_State_ResetError`、`FX_L1_State_GetServoErrorCode`、`FX_L1_Fbk_GetRT`、`FX_L1_Fbk_GetSG`、`FX_L1_Fbk_CurrentState`、`FX_L1_Fbk_GetSystemMsg`、`FX_L1_Terminal_GetData`、`FX_L1_Terminal_SetData`。

- 内部 `MarvinRobot` 类封装 SDK：`SetJointPosCmd` 只被 `MarvinRobot::PosCmd` 调用，`System_Link` 只被 `MarvinRobot::init` 调用。（观察）
- ROS 侧入口是 `MarvinRobotNode::timer_ctrl_callback` 和 `set_mode_callback`，它们调用 `PosCmd`。（观察）

`MarvinRobot::PosCmd` 的下发逻辑（观察）：

1. 关节角从弧度转成度（乘 57.2958）；升降值乘 1000（推断为米转毫米）。
2. 左臂、右臂、头、躯干、升降按部件分别下发，由对象内的启用标志控制是否下发。
3. 双臂和躯干先查 `FX_L1_Fbk_CurrentState`：状态码为 `0xb`（`FX_STATE_PD`）时用 PD 接口 `SetJointPosPDCmd`，否则用 `SetJointPosCmd`。升降和头部总是用 `SetJointPosCmd`。头部下发顺序为 `[h1, h0, h2]`。

节点接口（观察）：

- 订阅：`control/joint_cmd_body`、`control/joint_cmd_head`、左右臂关节指令
- 服务：`control/set_mode`、`control/set_ready`、`control/clear_fault`、`control/get_faults`
- 发布：`info/joint_feedback`、`info/robot_state`、`info/robot_info`、`info/imu0`、`info/joint_temperatures`、`info/cmd_pos_*`

配置示例 `robot_param_luna_v3_680.yaml`：控制器 IP `6.6.7.190`、PD 周期 2 ms、各部件 PD 增益、模式目标映射。

完整的源码级重建（可编译的 `marvin_msgs` + `marvin_ros_control`、x86 用的假 SDK、全部话题/服务/参数/时序和内存布局）见 [`ros/README.md`](../../ros/README.md)。其中一个此前的未知项已确认：`ROBOT_RT` 中的 `m_CurState` 使用 `ArmState`/`BodyState` 原始编码（2 = 力矩/PD），而 `FX_L1_Fbk_CurrentState` 返回 `FXStateType`（11 = PD），两者不是同一套编码。（观察，`FXCommon.h`）

---

## 6. teleop 层

**依据**：`marvin_teleop` / `marvin_qp_controller` 的 launch 与 yaml（源码可读）、随包安装的 `qp_controller_core.hpp` 等头文件，以及用 REA + Ghidra 对五个未 strip 符号的 aarch64 二进制（`controller_udp`、`teleop_manager_v2`、`qp_controller`、`ik_request_mux`、`joint_cmd_mux`）反编译关键函数。完整的逐节点记录（参数、话题、状态机、函数地址）见 [`teleop/README.md`](../../teleop/README.md)，伪代码在 [`_re/teleop/decompiled/`](../../_re/teleop/decompiled)。五个节点已重建为可编译源码（`teleop/src/`），重建方案、与原版的差异和测试结果见 [TELEOP.md](TELEOP.md)。

数据流（观察，以 Luna V3 680 的 launch 为准）：

1. **`controller_udp`**（节点名 `VR_reader`，类 `ControllerUdpNode`）：头显协议的机器人侧终点。位姿走 UDP、会话走 TCP、按钮走 RTUDP（9870/9871，CRC16-Modbus）；发布 `control/vr_body`、`control/target_poseL/R`、`control/enableL/R`、`info/vr_connected` 等，并把 `teleop_manager_v2` 的 FK 结果（`info/teleop_eef_left/right`）经 UDP 回传头显。TCP 断开时只停位姿流，按钮链路保持（日志原文）。
2. **`teleop_manager_v2`**（节点名 `motion_node`，类 `Pilot_arm_node`）：500 Hz 主循环 `process_ik_request`，把人体/手柄位姿重定向成 `IKRequest` 发到 `control/ik_request/vr`；同时用 Pinocchio 加载 MJCF 做 FK 发布末端位姿。手部目标分增量（clutch，阈值 `tcp_hook_thres`）和绝对两种模式，1.1.7.4 各机型默认绝对模式。
3. **`ik_request_mux`**：在 `idle / teleop / vla / replay` 间切换（服务 `control/ik_request_mux/select`），输出 `control/ik_request`；切换时发一帧禁用请求并清缓存，另有带 owner/epoch 的会话租约接口（`JsonCommand`）给程序化来源抢占。
4. **`qp_controller`**：`QpControllerCore`（Pinocchio + daqp）按 `ik_tasks.yaml` 的 frame/CoM 任务做加权最小二乘 QP，带速度限幅、碰撞约束和 CoM 支撑多边形约束，`q` 用 `pinocchio::integrate` 以 dt=0.004 推进；ROS 层负责门控（反馈新鲜度、机器人可动模式、VR 连接）、接管同步、go_home 和底盘闭环补偿，输出到 `control/qp_controller/joint_cmd_*`。
5. **`joint_cmd_mux`**：在 `teleop / planner / user / replay` 间切换（服务 `control/joint_cmd_mux/select`，-1 为 idle），切换时做 2 s 平滑混合，输出 `control/joint_cmd_*` 给 `marvin_robot_node`；另以 50 Hz 发布合并指令 `info/joint_cmd_mux/latest_joint_cmd` 供 QP 接管对齐。

遥操动作范围参数 `teleop_mode`：0 全身、1 仅双臂（躯干+头冻结）、2 双臂加头（躯干冻结）、3 双臂加躯干（头冻结），运行时可通过 `control/set_teleop_motion_mode` 切换。QP 侧靠 `set_locked_velocity_range` 把对应 DoF 段速度锁零实现（Gento 模型 DoF 顺序为躯干→头→双臂，恰好是连续区间），解冻时用速度限幅斜坡和 0.35 s 过渡放开。（观察）

1.1.7.4 中几项值得注意的参数和接口（观察）：

- `launch_config.absolute_hand_hook_parameters()`：从 QP 的 `ik_tasks_file` 判断左右手任务是否为相对躯干的 `relative_frame`，生成参数 `absolute_hand_hook_relative_to_torso`（`[left, right]`）和 `torso_frame_name` 传给 `teleop_manager_v2`，使绝对手部目标与 QP 的相对任务定义对齐。
- `launch_config.robot_motion_gate_parameters()`：从 ros_control 的 yaml 读躯干/升降的关节数和可动模式，注入 qp_controller 与 joint_cmd_mux 做运动门控——teleop 层与驱动层的"可动"定义由此保持一致。
- `controller_udp` 新增参数 `eef_feedback_topic_left/right`，launch 中设为 `info/teleop_eef_left/right`，由 `teleop_manager_v2` 发布。
- `qp_controller_core.hpp` 的运行时接口比旧记录更全：除 `set_named_task_target(name, target, apply_offset = true)` 外，还有 `set_named_task_relative_target`（相对任务直接给 root 系目标）、`anchor_tasks_to_configuration`、`set_joint_hold_mask` 等，QP 的接管/冻结/解冻都靠这组接口。
- qp_controller 上电默认 `require_go_home_on_startup: true`：先等 `control/go_home` 服务把关节拉回 MJCF home，完成后要求一次新的 disarm/re-arm 才允许 teleop 接管。
- Skye V1：`use_incremental_hand_targets` 由 `true` 改为 `false`；MJCF `home` 关键帧升降值由 0.66 改为 0.5（原记录保留）。Skye 另有 `body_height_only` 模式（腰部只跟高度、姿态保持使能时刻）。

**未知**：人体段到机器人 frame 的具体坐标变换公式、QP 目标函数的逐行拼装未完全还原；其余机型（Luna V2、m3/m6）的 teleop 配置只做了 diff 级对比。细节见 `teleop/README.md` §7。

---

## 7. Pico 头显 ↔ 机器人 协议

**依据**：

- 机器人端：REA + Ghidra 反编译 `install/marvin_teleop/lib/marvin_teleop/controller_udp`（1.1.7.4，SHA-256 `ac8a5674…26b1`）。函数地址按 Ghidra 计（PIE 基址 `0x100000`，减去它即为 `nm` 地址）：

  | 函数 | 地址 |
  |---|---|
  | `RtudpReceiver::valid_frame` | `0x1c11e4` |
  | `RtudpReceiver::poll` | `0x1c0bd0` |
  | `handle_tcp_packet` | `0x169be0` |
  | `send_tcp_packet` | `0x1694c0` |
  | `send_eef_feedback` | `0x1aba30` |
  | `listen_discovery` | `0x1ad690` |
  | `send_broadcast` | `0x181fa0` |
  | `refresh_discovery_table` | `0x17eec0` |
  | `listen_udp_body` | `0x1ae340` |
  | `listen_udp_arm` | `0x1afbc0` |
  | `tcp_session_loop` | `0x17fa80` |

- 头显端：REA 读取 `_re/vr/` 中的 IL2CPP 元数据（v31，未加密；16052 个类型、128219 个方法；业务代码在 `Assembly-CSharp`，镜像索引 12）。证据 ID：`ev_e75c8ac52496099421c1a81f0c81cfc720caadc8f52688abbb50dfcaa8aba58b`（带方法地址的重跑结果是 `ev_3f2bde08c59989f75f210aebc1fd74f94ea258e12a2bd17616ab87d95ea915cd`，见 [PICO_APK.md](PICO_APK.md)）。
- C# `const` 常量的值不在 `libil2cpp.so` 里，而在 `global-metadata.dat` 的字段默认值表（`fieldDefaultValues` + `fieldAndParameterDefaultValueData`）中。本轮用脚本按字段索引直接读出：`byte` 常量是 1 字节原值，`int` 常量是 IL2CPP 压缩编码（变长整数 + zigzag）。字段索引：`NetCMD` 42946–42953，`OpPicoProtocol` 43806–43811，`OpPicoJoint` 43787–43805。

两端的字段名、命令名、帧结构逐项对得上。

### 7.1 端口

| 通道 | 端口 | 方向 | 格式 | 机器人端 ROS 参数 |
|---|---|---|---|---|
| 左手柄 | UDP 9000 | 头显 → 机器人 | JSON | `udp_port_left` |
| 右手柄 | UDP 9001 | 头显 → 机器人 | JSON | `udp_port_right` |
| 左末端反馈 | UDP 9002 | 机器人 → 头显 | JSON | `udp_feedback_port_left` |
| 右末端反馈 | UDP 9003 | 机器人 → 头显 | JSON | `udp_feedback_port_right` |
| 全身骨架 | UDP 9004 | 头显 → 机器人 | JSON | `udp_port_body` |
| 控制会话 | TCP 9010 | 双向 | 二进制帧 | `tcp_port` |
| 设备发现（机器人） | UDP 8888 | 广播 | JSON | `discovery_port` |
| 设备发现（头显） | 组播 224.0.0.225:7447 | 组播 | Zenoh 风格 JSON | 无（与 8888 不互通，见 7.7） |
| `PICO9` 原始帧 | 9870（控制口 9871） | 双向 | 定长二进制 | 写死在日志字符串中 |
| 视频信令 | WebSocket 8554 | 双向 | JSON | Camera 包 `signal_port` |
| 后端 | HTTP 8080 | 头显 → 机器人 | REST | |
| 头显画面推流信令 | HTTP 8556（头显本机） | 浏览器 ↔ 头显 | JSON 长轮询 | 无（见 7.9） |

来源（观察）：

- 头显端值来自 APK 内置的 `assets/PlayerPrefsConfig.json`。旧版 1.0.8.2 的端口与 1.1.0.3 完全相同，只是没有 `teleopModes` 预设，默认 `teleopMode` 为 2。
- 机器人端默认值来自 `declare_parameter` 调用处的 ARM64 立即数：在参数名字符串的引用点后第 8 条指令处，有 `movz w2, #默认值`（引用点：`tcp_port` `0x1b4078`、`udp_port_left` `0x1b4180`、`udp_feedback_port_left` `0x1b4230`、`udp_feedback_port_right` `0x1b4288`、`udp_port_body` `0x1b44cc`、`discovery_port` `0x1b4524`）。两端数值一致。
- 9870/9871 来自日志字符串 `RTUDP XYAB receiver listening on %s:9870 (PICO control port 9871)`。

### 7.2 手柄消息（UDP 9000 / 9001）

头显端类型 `Apex.UDP.PoseTriggerMessageL` / `PoseTriggerMessageR`：

| 字段 | 含义 |
|---|---|
| `px` `py` `pz` | 位置 |
| `qx` `qy` `qz` `qw` | 四元数姿态（`qw` 缺省为 1） |
| `grip` | 握持键（布尔） |
| `triggerValue` | 扳机值 |
| `buttonX` `buttonY` | 按键 |
| `joystickX` `joystickY` `joystickClick` | 摇杆 |

机器人端行为（观察）：

- 位置超出阈值时打印 `target_pose position recovered` 并夹紧到限位。
- 位置全为零时打印 `target_pose position is all zero; disabling teleop enable`，主动关闭遥操使能。
- 发布手柄位姿（`PoseStamped`）、使能（`Bool`）、扳机值（`Float32`）、摇杆（`sensor_msgs/Joy`）。扳机值同时作为 `control/gripperValueL/R` 驱动 Tool 层夹爪（见第 11 节）。

### 7.3 全身消息（UDP 9004）

头显端类型 `Apex.UDP.MultiPoseMessage`，每个关节都是一个 `BodyPoseMessage`（`px..qw`）：

`head`、`torso`、`pelvis`、`left_elbow`、`right_elbow`、`left_knee`、`right_knee`、`left_foot`、`right_foot`，以及 `user_height`。

机器人端把它发布为 `marvin_msgs/VrBody`，并发布可视化 marker。（观察）

### 7.4 末端反馈（UDP 9002 / 9003）

机器人端 `send_eef_feedback` 组装 JSON，头显端类型 `Apex.UDP.PoseTriggerMessageRec`：

`px py pz qx qy qz qw`、`vibration`、`base_x`、`base_y`、`base_yaw`。

位姿是在 `tracking_base_link` → `base_link` 变换后的末端位姿，发送频率受 `eef_feedback_rate_hz` 限制。1.1.7.4 起数据来源话题可由 `eef_feedback_topic_left/right` 配置。（观察）

### 7.5 TCP 控制帧（9010）

帧头按方向区分。机器人发出的帧由 `send_tcp_packet` 还原，机器人收帧的解析在 `tcp_session_loop`（`0x17fa80`）里（观察）：

```text
机器人 → 头显：0xCF | cmd (1B) | len (u32 小端) | body | 时间戳 ms (8B 小端) | 0xA5
头显 → 机器人：0x3F | cmd (1B) | len (u32 小端) | body | [时间戳 8B，可省略] | 0xA5
```

头显端 `Apex.Network.NetCMD` 的常量值（从元数据读出）与此一致：`SEND_PACKET_HEAD = 0x3F`（`'?'`）、`RECEIVE_PACKET_HEAD = 0xCF`、`PACKET_END = 0xA5`。

机器人收帧的规则：

- 在缓冲区中查找 `'?'`；`len` 超过 1 MiB 视为错位，丢掉 1 字节重新同步。
- 帧尾 `0xA5` 位于 `6 + len`（不带时间戳）或 `14 + len`（带时间戳）处都接受，两种位置都是 `0xA5` 时优先按带时间戳处理。
- 连接后距上一次收到数据超过心跳超时参数时，打印 `[TCP] Heartbeat timeout (%.1fs)` 并断开；监听队列长度为 1，同一时间只接受一个头显。

| cmd | 名称 | 说明 |
|---|---|---|
| `0x19` | `CMD_CONNECT` | 连接，body 为字符串 |
| `0x23` `'#'` | `CMD_HEARTBEAT` | 心跳，body 为 8 字节大端 double 时间戳；机器人据此计算 RTT 并回发心跳 |
| `0x6c` `'l'` | `CMD_SEND_VERSION` | 版本信息，body 为字符串 |
| `0x6d` `'m'` | `CMD_FUNCTION_TO_PC` | 机器人端 `handle_tcp_packet` 不处理。头显在传输协议为 `Reliable` 时用它经 TCP 发位姿（UEP JSON），所以该模式下机器人收不到位姿（[PICO_APK.md](PICO_APK.md) 7.1） |
| `0x5f` `'_'` | `CMD_FUNCTION_FROM_PC` | 同上 |

TCP 断开后，机器人端暂停 JSON 位姿 UDP，但 `PICO9` 接收保持活动（日志 `[TCP] Headset disconnected - JSON pose UDP suspended; RTUDP XYAB remains active`）。（观察）

### 7.6 `PICO9` 原始帧（9870 / 9871）

**依据**：机器人端 `RtudpReceiver::valid_frame` 和 `poll` 的反编译；头显端 `OpPicoProtocol` 的常量值和 `OpPicoJoint` 的字段表（元数据）。

头显端常量：`OP_PICO_FRAME_LEN = 745`、`OP_PICO_CRC_LEN = 2`、`OP_PICO_POINT_COUNT = 9`、`OP_PICO_BTN_COUNT = 10`、`OP_PICO_ANALOG_COUNT = 8`。`OP_PICO_MAGIC` 没有编译期默认值（推断为静态只读数组，在静态构造函数里赋值）。`OpPicoJoint` 有 19 个字段：位置 `px py pz`、四元数 `qx qy qz qw`、线速度 `vx vy vz`、角速度 `avx avy avz`、线加速度 `ax ay az`、角加速度 `aax aay aaz`。（观察）

帧布局（头显组帧函数 `RTUDPSender::AssemblePico9PacketInPlace` 已反汇编，全部为观察；逐字段来源见 [PICO_APK.md](PICO_APK.md) 第 3 节）：

| 偏移 | 长度 | 内容 |
|---|---|---|
| 0 | 5 | 魔数 `PICO9`（ASCII） |
| 5 | 4 | 帧序号 `u32` 小端 |
| 9 | 8 | Unix 毫秒时间戳 `u64` 小端 |
| 17 | 684 | 9 个 `OpPicoJoint`（头、左手柄、右手柄、6 个身体关节），每个 19 个 float |
| 701 | 10 | 10 个按键，每个 1 字节；前 4 个是 X、Y、A、B，后 6 个恒为 0 |
| 711 | 32 | 8 个 float：左摇杆 x/y、右摇杆 x/y、左右扳机、左右握持 |
| 743 | 2 | CRC16-Modbus（小端），覆盖前 743 字节；头显端算法已核对 |

头显发送频率是 90 Hz（场景序列化值覆盖了构造函数里的 100）；发布场景中 `useRosCoordinateSystem = true`，点位按 ROS 坐标系输出。（观察）

机器人端行为（观察）：

- 只接受长度正好 745 字节、且来源 IP 等于当前头显 IP 的包；每次 `poll` 把套接字里的包读空，只处理最新一包。
- 校验通过后只取偏移 701–704 的 4 个字节（非 0 即按下），回调参数类型为 `std::array<bool,4>`，发布到 `control/buttonX`、`control/buttonY`、`control/buttonA`、`control/buttonB`。
- 超过 500 ms 没有合法帧时，回调一次“全部松开”。
- 其余 9 个点位和 8 个模拟量机器人端**不使用**（遥操位姿走的是 UDP JSON）。

### 7.7 设备发现（UDP 8888）

由 `send_broadcast` 和 `listen_discovery` 反编译还原（观察）：

- 机器人广播一段 JSON 到“子网前缀 + `255`”（例如 `6.6.7.255`），端口为 `discovery_port`（默认 8888）：

  ```json
  {"name":"ApexHost","model":"Orin_agx","app_version":"251223"}
  ```

- 机器人在发现套接字上接收 JSON 应答，把 `name` 和 `model` 转成小写；任一字段包含 `headset`，或 `name` 等于 `apexheadset`，就记为头显。
- 按来源 IP 记入发现表（含端口、应答 JSON 和时间戳），打印 `[Discovery] Found VR headsets:`；名字与配置的目标头显一致时调用 `update_vr_ip` 自动切换头显 IP。

头显端 `Apex.NetworkHelper.LANDiscoveryManager` 用的是**另一套协议**（观察，详见 [PICO_APK.md](PICO_APK.md) 第 5 节）：

- 加入组播 `224.0.0.225:7447`，每 2 s 发一次 `scout`。
- 收到 `scout` 回复 `hello`，报文为 `{msg_type, zid, whatami, locators, metadata{name:"ApexHeadset", model, app_version}}`。
- 只接受带 `msg_type` 的报文。设备名取 `metadata.name`，IP 取第一个 `tcp/` locator。
- 头显不监听 8888。

机器人端不加入组播组（`controller_udp` 里只有 `SOL_SOCKET` 级别的 `setsockopt`）。因此按静态代码看，两端互相发现不了。头显目标 IP 实际来自手动输入或 `PlayerPrefsConfig.json`；机器人端的头显 IP 在 TCP 9010 连接时更新。（推断；未抓包验证）

### 7.8 头显端其他模块

| 命名空间 / 类 | 作用 |
|---|---|
| `Apex.Network.TcpManager`、`NetPacket`、`TeleopManager`、`TeleopPoseProcessor` | TCP 会话与遥操位姿处理 |
| `Apex.Network.Http.FastAPIClient` 等 | 调用后端：录制、复位、`set_input`、`teleop_motion_mode`、底盘模式、`backend_connect` |
| `Apex.Network.Video`、`Apex.VideoSender` | WebRTC 视频（含信令服务器、立体视频、手腕视频） |
| `Apex.BodyTracking` | Pico 身体追踪、Effortless IK |
| `Apex.Network.TcpExtensions`（`Uep*`） | 扩展数据：全身 SMPL、上半身、设备位置、电池、底盘里程计 |

遥操追踪方式 `TeleopTrackingType`：`DualArms`、`PicoBodyTracking`、`EffortlessFullbody`。传输协议 `TransportProtocol`：`Reliable`、`BestEffort`。

v1.1.0.3 内置 6 个遥操模式预设：`Fullbody Pico Controller`、`Fullbody Pico UDCAP`、`Fullbody Pico Wuji`、`Fullbody Pico Manus`、`Arms Pico Controller`、`Exp. Effortless Fullbody`，默认 `teleopMode: 0`。其中 UDCAP 和 Manus 预设带有手部位置/姿态偏置（例如 Manus 左手 `(0.054, -0.104, -0.047)`，欧拉角 `(-26, 0, -90)`）。

### 7.9 头显调用的 HTTP 路由

从元数据字符串常量中提取头显的路由，逐个到机器人端源码中查找（观察）：

| 路由 | 机器人端实现 |
|---|---|
| `/api/v1/backend_connect` | `apex_backend/backend.py`（8080） |
| `/api/v1/control/set_input`、`set_ik_input`、`teleop_motion_mode`、`base_mode` | 同上 |
| `/api/v1/record/start`、`stop`、`status` | 同上 |
| `/api/v1/robot/go_home`、`reset`、`reset/status` | 同上 |
| `:8012/api/gento_replay` | `gento_replay_ui_node.py`（端口参数 `ui_port`，默认 8012；路由有 `/status`、`/bags`、`/bags/latest`、`/record`、`/playback`）。头显里另有单独的 `/bags/latest`、`/record`、`/status` 字符串，推断是拼在这个前缀后面用的 |
| `/api/connect`、`/api/info`、`/api/msg`、`/api/get-msg` | 不在机器人端。服务端是**头显自己**：`Apex.VideoSender.SignalingServer` 在 8556 端口提供 WebRTC 长轮询信令，把头显画面推给浏览器（[PICO_APK.md](PICO_APK.md) 第 4 节） |

头显用到的 11 个 `/api/v1/*` 路由全部在后端存在。（观察）

---

## 8. UI 层（Apex UI 1.1.7.3）

**依据**：`resources/app/package.json`、`electron/main.js`（358 行）、`preload.cjs`，以及前端打包文件 `dist/assets/index-DbzXo5CB.js`（约 1.6 MB）中各调用点的上下文提取，并与后端源码对照。

- 技术栈：Electron 28.3.3 + React 19 + three.js + `axios` + WebRTC，运行在操作员 PC（amd64）。（观察）
- 实际只连 3 个服务：后端 `8080`（REST + `topics`、`teleop/control`、`events`、`modules`、`logs` 五个 WebSocket）、录制回放 `8012`（`/api/gento_replay`）、信令 `8554`。打包文件里的 `9090`、`8081`、`8082`、`8000`、`8001` 是未使用的旧配置，`roslib` 没有被实例化。（观察）
- ROS 话题经后端 `/ws/v1/topics` 转发。UI 订阅的 `/info/gripper_feedback_L/R` 不在后端默认白名单里，推断默认部署下夹爪反馈不显示。（观察 + 推断）白名单补丁见 [`docs/fixes/README.md`](../fixes/README.md)。
- 默认主机 IP `192.168.20.123`。

详细的接口清单、WebSocket 消息、快捷键和机型表见 [UI.md](UI.md)。

---

## 9. 后端 `apex_backend`

**依据**：Python 源码（`apex_backend/lib/python3.10/site-packages/apex_backend/`），直接可读。1.1.7.4 的包本体约 7600 行，加上 `share/apex_backend/` 下的 launch、scripts、docker 脚本共约 8750 行。

- FastAPI + uvicorn + rclpy，监听 8080。（观察）
- 约 60 个接口，主要分组：
  - 系统：`/api/v1/system/health`、`errors`、`permissions`、`services`
  - 配置：`/config`、`validate`、`apply`、`rollback`、`history`、`schema`、`apply-readiness`
  - 模块：`/api/v1/modules/{id}/start|stop|restart|status|health|logs`，以及模块配置
  - 机器人：`/api/v1/robot/mode`、`ready`、`go_home`、`reset`、`clear_fault`、`speed`、`faults`、`status`
  - 遥操输入：`/api/v1/control/set_input`、`set_ik_input`、`teleop_motion_mode`、`base_mode`
  - 录制与回放：`/api/v1/record/*`、`/api/v1/replay/*`、`/api/v1/storage/*`
  - WebSocket：`/ws/v1/events`、`/ws/v1/topics`、`/ws/v1/modules`、`/ws/v1/logs/{id}`、`/ws/v1/teleop/control`

模块配置接口（`module_config_routes.py`，对应 release 说明里的“Camera、Tool 独立配置管理”）（观察）：

| 方法 | 路径 |
|---|---|
| GET | `/api/v1/module-configs` |
| GET | `/api/v1/modules/{module}/config` |
| GET | `/api/v1/modules/{module}/config/{operation}` |
| PATCH | `/api/v1/modules/{module}/config` |
| POST | `/api/v1/modules/{module}/config/{operation}` |

1.1.7.4 的 `teleop_guard` 在启动遥操前调用 `tool_context.tool_glove_mode()`，读取 Tool 写入的 `/etc/apex/tool/generated/current/runtime.env`（可用 `APEX_TOOL_RUNTIME_FILE` 覆盖）。文件不存在时按 `tool=none`、无需手套处理；文件存在但缺少 `APEX_TOOL_CONTEXT_VERSION=1` 或 `APEX_TOOL_REQUIRES_GLOVE` 时拒绝启动。手套模式在 `APEX_GLOVE_MODE=true`、`APEX_TELEOP_MODE=dexhand` 或 Tool 声明需要手套时开启。（观察）

---

## 10. Camera 1.3.3（Orin）

**依据**：Camera 1.3.3 安装包（750 个文件，即快照中的 `packages/kernelmind/apex_camera/`）。Python 部分为源码；`quad_csi_quickview`、`csi_camera`、`shared_argus_camera` 是 55 KB 的 ROS 组件加载器，真正实现在 `lib/libquad_csi_quickview_component.so` 等组件库里。

- 包名 `kernelmind-apex-camera-orin`，源码提交 `783bfb4`，CUDA 架构 sm_87，L4T 36.4，CUDA 12。（观察）
- Docker 执行器：镜像 `teleoperation-apex-camera:1.0.0-orin-cuda12`，`runtime: nvidia`、`network_mode: host`、`ipc: host`，`cap_drop: ALL`，挂载 `/dev`、`/tmp/argus_socket`、`/dev/bus/usb`，健康检查 `camera-health`。另有宿主机直跑模式（`camera.host.yaml`，`apex-camera.service`）。（观察）
- 自带一份 `marvin_msgs`，固定提交 `5dd309c`；内置 `websockets 10.4`、`jsonschema`、`attrs` 等 Python 依赖。（观察）

### 10.1 相机与编码（`config/quad_quickview.yaml`）

| 槽位 | 型号 profile | 来源 | 输出 |
|---|---|---|---|
| `head_left` | `sh5` | `csi://0` | H.264 1280×720 |
| `head_right` | `sh5` | `csi://1` | H.264 1280×720 |
| `wrist_left` | `d405` | `/dev/rgbd_cam/left/color`（深度 `.../depth`） | H.264 1280×720 |
| `wrist_right` | `d405` | `/dev/rgbd_cam/right/color` | H.264 1280×720 |

- 支持的 profile：`s56`、`sh5`、`sh3`、`d405`、`zedx_mini`、`zedx_one_s_fisheye`。
- 四路以 30 fps 拼成 3840×2160 的 2×2 NV12 画面（`master_slot: 0`，`sync_policy: latest`）。
- WebRTC：1920×1488、码率 8.24 Mbps（2–12 Mbps 自适应）、GOP 60，信令 `ws://127.0.0.1:8554`，房间 `10`、`11`、`12`。
- 录制：1920×1080、20 Mbps，单个 bag 文件最大 2 GiB 或 600 s。
- 故障恢复：容器最多重启 3 次（5 s 起退避，倍数 2，最长 30 s），之后可 `sudo -n systemctl restart nvargus-daemon.service`。

`libquickview_link.so`（25 MB）静态链接了 Google libwebrtc（STUN/TURN、Opus、SRTP 等符号）。（观察）

### 10.2 WebRTC 信令协议（WebSocket 8554）

**依据**：`lib/gmsl_quadcam/webrtc_signal_server.py`（300 行，注释说明是 `signal-server_npm/signal-server/server.js` 的 Python 移植）。（观察）

所有消息都是带 `message_id` 的 JSON：

| 方向 | `message_id` | 名称 | 关键字段 |
|---|---|---|---|
| 客户端 → 服务器 | 212 | LOGIN | `peer_name` |
| 客户端 → 服务器 | 216 | PUBLISH | `channel_id`（房间号） |
| 客户端 → 服务器 | 217 | SUBSCRIBE | `channel_id` |
| 客户端 → 服务器 | 215 | MESSAGE | `type`：0 为 SDP（`body` 是字符串），1 为 ICE（`body` 含 `candidate`、`mid`、`mLineIndex`） |
| 服务器 → 客户端 | 318 | LOGIN 应答 | `code` |
| 服务器 → 客户端 | 320 | PUBLISH 应答 | `code`、`stream_id` |
| 服务器 → 客户端 | 321 | SUBSCRIBE 应答 | `code`、`stream_id` |
| 服务器 → 客户端 | 319 | 转发的 MESSAGE | 原样转发 |
| 服务器 → 客户端 | 322 | 订阅者断开 | `stream_id` |

`code`：0 成功、1 就绪、-1 错误（带 `reason`）。每个房间一个发布者、一个订阅者；新订阅者会以关闭码 4000 踢掉旧订阅者。订阅成功后服务器给发布者发 `320 / code=1`，由发布者发起 SDP offer。

### 10.3 房间 10 / 11 / 12

三个房间**内容相同**，都是同一路 2×2 拼接码流（`docs/master_sync_validation_20261023.md`：“The three WebRTC rooms share one encoded mosaic”）。因为每个房间只允许一个订阅者，开多个房间是为了让几个客户端同时观看。（观察）

| 房间 | 使用方 | 依据 |
|---|---|---|
| 10 | Pico 头显 | 头显字符串常量 `{0} {1}:{2} Room 10`（另有通用格式 `Room {3}`），观察 |
| 11 | Apex UI | 前端从模块配置的 `streams` 中优先选 `room_id == "11"`，没有就取第一个，观察 |
| 12 | 第三个观看端 | 推断；验证文档提到压测时板上同时开了 3 个浏览器接收端 |

模块配置接口为每个房间生成一条流描述：`id: mosaic-<room>`、`label: Camera <room>`、`room_id`，以及 WebRTC 输出宽高（`module_config/provider.py`）。（观察）

---

## 11. Tool

### 11.1 Tool 2.0.1 的组成

**依据**：`packages/kernelmind/apex_tool/tool-manifest.json`、`install/share/apex_tool/launch/tool.launch.py`、deb 内的 `/etc` 文件。（观察）

| 项 | 内容 |
|---|---|
| ROS 包 | `apex_can_bridge`、`apex_tool`、`dm_gripper_py`、`zy_gripper_py`、`wujihand_driver`、`wujihand_msgs`、`xhand_driver`（含 `vendor/libxhand_control.so`）、`can_msgs`（2.0.0-4） |
| 运行时 | `teleoperation-apex-runtime:1.0.3`，ABI `humble` 2，模块 API ABI 1 |
| systemd | `apex-tool-overlay.service`；另装 `/etc/apex/modules.d/tool.yaml`、`/etc/apex/tool-selection.yaml` 和 udev 规则 |
| 配置 | `libexec/` 下的 `configure_tool.py`、`tool_config_provider.py`、`tool_config_contract.py`、`tool_runtime.py`、`prepare-direct-can.py`，供 Core 的模块配置接口调用 |
| 文档 | `COMMON_RUNTIME.md`、`TOOL_CAPABILITIES_NAMESPACE.md`、`TOOL_CONFIG_CLOSURE.md`、`TOOL_CONFIG_DECOUPLING.md`、`WUJI2.md`、`XHAND.md`、`ZY_RS485.md` |

`tool.launch.py` 接受的 `tool_type`：`dm`、`zy`、`zy_rs485`、`wuji`/`wujihand`、`wuji2`、`xhand`、`none`，其他值直接报错。工具类型由 Tool 配置页管理，不再用 Core 的 `deployment.tool_type`。（观察）

### 11.2 夹爪统一接口

各夹爪节点对 teleop 暴露同一套接口（观察）：

| 名称 | 类型 | 说明 |
|---|---|---|
| `/tj/control/gripperValueL/R` | `std_msgs/Float32` | 0 松开、1 按下（来自手柄扳机） |
| `/tj/info/gripper_feedback_L/R` | `std_msgs/Float32MultiArray` | 各驱动字段不同 |
| `/tj/info/gripper_feedback_L/R_err` | `std_msgs/Int32MultiArray` | 错误码 |
| `/tj/control/reset_grippers` | `std_srvs/Trigger` | 复位/张开 |

末端 CAN 由 `apex_can_bridge` 桥接到 `vcan0`（左末端，话题 `/apex_can/send_leftend`、`get_leftend`）和 `vcan1`（右末端）；DM 夹爪默认就用这两个口。（观察，来自 `apex_can_bridge/README.md`、`dm_gripper.yaml`）

### 11.3 ZY（智元 OmniPicker）RS485 直连

**依据**：`ZY_RS485.md`（文档自述对应 ApexTool 1.0.7.88）。（观察）

- 天准载板原生串口：左 `/dev/ttysWK1`（RS485-0，ID 8），右 `/dev/ttysWK3`（RS485-1，ID 9），115200 8N1，夹爪需预设为“RS485 自定义协议”，不支持 Modbus。
- 参数文件 `zy_gripper_rs485.yaml`：控制上限 200 Hz、应答超时 50 ms、指令超时 0.5 s、`speed_force_byte` 32（厂家文档对速度/力度字节顺序描述矛盾，因此两字段绑定为同值）。
- 反馈 5 项 `[位置, 速度, 力度, 0, 0]`（位置 0 闭合、1 张开，与控制方向相反），另发布 `/tj/info/gripper_state_L/R`。
- 任一侧超时或故障码非 0 时整个 launch 退出，不自动重试。

#### 帧格式

**依据**：反编译 `zy_rs485_node`（2.0.1，SHA-256 `151ea72c…0abb`，未 strip）中的 `zy_rs485::command`（`0x144320`，Ghidra 输出为空，改用 `llvm-objdump` 读汇编）、`zy_rs485::decode`（`0x1443d4`）和 `zy_rs485::Parser::next`（`0x144770`）。（观察）

两个方向都是 12 字节定长帧，以 `'A' 'A'`（`0x41 0x41`）开头，最后 1 字节是第 2–10 字节之和**按位取反**后的低 8 位。

指令帧（`command(id, a, sf, b, c)`）：

| 字节 | 内容 |
|---|---|
| 0–1 | `0x41 0x41` |
| 2 | 设备 ID（左 8、右 9） |
| 3 | `0x00` |
| 4 | 参数 `a` |
| 5 | 参数 `sf` |
| 6 | 参数 `sf`（与字节 5 同值） |
| 7 | 参数 `b` |
| 8 | 参数 `c` |
| 9–10 | `0x00` |
| 11 | 校验 |

应答帧：

| 字节 | 内容 |
|---|---|
| 0–1 | `0x41 0x41` |
| 2 | 设备 ID，必须与请求一致 |
| 3 | 小于 5，否则丢弃 |
| 4 | 小于 4，否则丢弃 |
| 5–7 | 3 个字节，原样交给上层 |
| 8–10 | 参与校验，不使用 |
| 11 | 校验 |

`Parser` 在接收流中滑动查找 `AA`，校验失败就丢 1 字节重新同步。

字段含义（推断，依据是代码里的取值范围和 `ZY_RS485.md` 的参数说明）：

- 指令帧字节 3–8 推断为 `0x00`、目标位置、速度、力、加速度、减速度。文档说 `speed_force_byte` 把速度和力度绑成同一个值，与字节 5、6 写同一个参数相符。
- 应答帧字节 3–7 推断为故障码、状态（0 到位、1 运动、2 堵转、3 掉落，正好小于 4）、位置、速度、力。这与文档里 5 项反馈 `[位置, 速度, 力度, 0, 0]` 相符。

### 11.4 Wuji 二代灵巧手

**依据**：`WUJI2.md`（文档自述对应 ApexTool 1.0.7.86dex）和 `install/lib/python3.10/site-packages/apex_tool/wuji2_driver.py`（738 行）。（观察）

- 以太网直连，使用厂商 `wuji-sdk 2026.8.3`（MIT 许可；Python 包内含原生扩展 `wuji_sdk.cpython-310-aarch64-linux-gnu.so`），由 `wuji2_runtime/install_runtime.sh` 在机器人上建独立 venv `/opt/kernelmind/apex_tool/wuji2_venv`（可用 `WUJI2_VENV_PATH` 覆盖），wheel 带哈希离线安装；这个 venv 是安装时生成的，不在快照里。
- 每只手 20 关节（拇指、食指、中指、无名指、小指各 4 个），单位 rad；可选触觉（每指 `[fx, fy, fz, temperature, contacts, max_force]`）。
- 模式由 `/tj/control/footkey2`（`Int32`）切换：0 待机、1 遥操、2 回 Home、3 用户、4 回放。使能需单独调用 `/tj/hand_left2/set_enabled`。
- 默认 MIT 参数 `kp=5.0`、`kd=0.15`，`effort_limit=1.5`，目标 EMA 0.35，指令/反馈超时 0.5 s。现场曾用 IP 左 `192.168.10.110`、右 `192.168.10.111`。

一代 Wuji（`wujihand_driver`，C++，依赖 `libwujihandcpp.so` 1.5.1）走 USB，不实现 11.2 的统一接口，见 [TOOL.md 4.5](TOOL.md)。

### 11.5 C++ 驱动与运行时

已反编译，详见 [TOOL.md](TOOL.md)。要点（观察，风险部分为推断）：

- `apex_can_bridge_node` 是纯 SocketCAN ↔ `can_msgs/Frame` 话题桥，不走 SDK 的 3723/3724 透传。
- DM（`dm_motor_test`）和 ZY（`zy_gripper_node`）都在进程内直接打开 SocketCAN，不经过上面的桥。DM 用达妙 MIT 协议（指令 ID 1/2，反馈 0x11/0x12）；ZY 用 8 字节帧 `[0, 位置, 速度, 力, 加速度, 减速度, 0, 0]`，位置字节 0 为闭合。
- 两个 CAN 夹爪都**没有反馈超时**，NaN 输入不被正确钳位；ZY 启动时先发约 0.2 s 的“闭合”指令。
- XHAND 走 USB-RS485 3 Mbaud，厂家帧 `55 AA ... CRC16/XMODEM`；厂家库含 `ifconfig.me`、`roboteraapi.com` 联网代码，常规调用链不触发，容器是 host 网络。
- 以上三项都已在 [`docs/fixes/`](../fixes/README.md) 给出修复：DM、ZY 驱动源码重建，XHAND 用 `--add-host` 补丁。均未上机。
- 一代 Wuji 收 `/hand_<side>/joint_commands`（20 关节 `JointState`），由脚踏门控，驱动不按关节限位钳位。
- 运行时：`tool_runtime.py` 校验 Core 契约后以只读、`--cap-drop ALL`、非 root 容器运行；健康检查只看容器，不看硬件；直连 CAN 由 `prepare-direct-can.py` 配置 `can0/can1`（`restart-ms 0`）。

---

## 12. v1.1.7.4g 的版本要点与安装顺序

发布页全文和配套表在 [VERSION_CONTROL.md](../../VERSION_CONTROL.md)。下面是该页列出的更新与包内实现的对应（观察）：

| release 说明 | 包内对应 |
|---|---|
| Camera、Tool 独立配置管理 | Core 里没有相机配置和相机服务；`apex_backend` 的模块配置接口（第 9 节）调用 Tool 的 `libexec/tool_config_provider.py` 和 Camera 的 `module_config/provider.py` |
| 统一录制路径 | `apex_backend` 自带 API 更新文档“录制存储上下文”（2026-11-05）；Camera 不再单独配置录像根目录 |
| 模块状态与错误提示 | `/api/v1/modules/{id}/status|health|logs` 和 `/ws/v1/modules`、`/ws/v1/logs/{id}` |
| 升级配置保护 | `apex_backend` 的 `share/` 下有配置迁移和事务脚本；Core `postinst` 在失败时回滚 `current` / `install` 链接 |
| 控制改进：头部标定不再重复叠加偏移；重新标定时同步更新躯干、头部目标及平滑状态；保留双臂独立接管、松开保持和分组平滑恢复 | 落在 `teleop_manager_v2`、`qp_controller` 二进制里，未反编译（第 6 节） |

安装顺序（观察，来自安装说明）：先装 Common Runtime 1.0.4 和 Core，在 UI 里**应用**系统配置（要求 schema 3），再装 Camera 和 Tool。Tool 2.0.1 安装前要求 Core 已部署、运行配置已应用、Teleop 已停止。

Tool 未装或未配置时（推断）：Tool 写的 `/etc/apex/tool/generated/current/runtime.env` 不存在，按第 9 节的逻辑，`teleop_guard` 按 `tool=none` 放行，不会拦截遥操启动，但模块配置接口里看不到实际的 Tool 选择。

---

## 13. 复核记录

| 项 | 结果 |
|---|---|
| 机器人侧 teleop yaml 是否写了端口 | 没有，只有 `enable_tcp: true` |
| `controller_udp` 端口参数默认值 | 已在 ARM64 指令中核实（7.1），与头显配置一致 |
| 头显端字段与机器人端 JSON 键 | 逐项一致（7.2–7.4） |
| `libGentoSDK.so` 的链接范围 | 对 1.1.7.4 `install` 下全部 ELF 跑 `readelf -d`，`DT_NEEDED` 含该库的只有 `marvin_robot_node`，导入 23 个 `FX_L1_*` 符号 |
| SDK 运行时来源 | `install_stack.sh` 只读挂载 `release/sdk` 到 `/opt/kernelmind/apex/sdk`，`runtime-entrypoint.sh` 校验后写入 `LD_LIBRARY_PATH`；Camera、Tool 目录下没有 ELF 链接该库（第 4 节） |
| 后端 Python 代码量 | 包本体约 7600 行，含 `share/` 下脚本约 8750 行；两种口径都写明 |
| Core 内置与独立 SDK 包的 `libGentoSDK.so` | 哈希相同 |
| UI 是否连 rosbridge | 上一轮写“少量状态走 rosbridge 9090”，**有误**。逐个调用点核对后确认 UI 没有实例化 `ROSLIB.Ros`，话题全部经后端 `/ws/v1/topics`；第 1、3、8 节已改 |
| 子代理反编译结论抽查 | XHAND 联网字符串、一代 Wuji 无统一接口字符串、DM 的 NaN / 无超时代码路径，均已复核 |
| SDK 头文件与导出 | 136 个函数一一对应；`FX_L1_MUTEX` 只在导出表中 |
| 快照与配套版本 | 已移到 [VERSION_CONTROL.md](../../VERSION_CONTROL.md)。Core deb SHA-256 与 release digest 一致，Camera ZIP 的 `SHA256SUMS` 校验通过 |
| 证据 ID | 只有 IL2CPP 元数据的 ID 能完整找回；反编译结果用函数地址定位 |
| TCP 帧头尾 | 上一轮写成“`0xCF` 对应头显的 `SEND_PACKET_HEAD`”，**有误**。读出常量后确认：`SEND_PACKET_HEAD = 0x3F`（头显发），`RECEIVE_PACKET_HEAD = 0xCF`（头显收），机器人收帧代码查找的也是 `'?'`；7.5 已改 |
| SDK 端口数 | 上一轮写 7 个端口 3721–3727，**漏了握手端口 3720**，现为 8 个；端口被占用时的报错文本只写了 3721–3724，以代码为准 |
| SDK 包长与结构体 | `ROBOT_RT` 1108 + 2 = 1110、`ROBOT_SG` 952 + 2 = 954、`HAND_OUT` 516 + 2 = 518、`HAND_IN` 512 + 2 = 514、`DDSS` 272，均与 `DoRecv` / `SetData` 中的长度常量一致 |
| 夹爪重建与补丁（`docs/fixes/`） | x86 Humble 编译无警告；协议单元测试 11 项通过；vcan + 模拟电机端到端检查 DM、ZY 各 7 项通过；原版 3 份 YAML 都能加载；动态库依赖与原版一致。两个补丁在 deb 原文件上 dry-run 通过；`--add-host` 在 `--network host --read-only` 下生效。**均未在 Orin 或真机上测试** |
| UI 白名单的覆盖方式 | 上一轮写“在后端环境里设置 `APEX_TOPIC_WHITELIST`”，不可行：`service.env` 由 `apexctl` 生成，会覆盖手工改动。改为源码补丁；[UI.md](UI.md) 第 6 节已改 |
| IL2CPP 常量 | `OP_PICO_FRAME_LEN` 解码为 745，与机器人端 `recvfrom` 要求的 `0x2e9` 一致；CMD 值 `0x19`、`0x23`、`0x6c` 与机器人端一致 |

---

## 14. 未完成事项

按优先级排列：

本轮已完成：`NetCMD` 与 `OpPicoProtocol` 常量、`PICO9` 帧布局（7.5、7.6）；SDK 8 个端口分工与包格式（[SDK.md](SDK.md) 第 4 节）；WebRTC 房间（10.3）；头显路由对照（7.9）；ZY RS485 帧（11.3）。

仍未完成，按优先级排列：

1. ~~读头显组装 `PICO9` 帧的代码。~~ 已完成，布局全部为观察（7.6，[PICO_APK.md](PICO_APK.md) 第 3 节）。
2. ~~查明 `/api/connect` 等 4 个路由的服务端。~~ 已查明是头显自带的 8556 信令服务（7.9）。另发现两端设备发现协议不一致（7.7），需要真机抓包确认。
3. ~~反编译 `teleop_manager_v2`、`qp_controller` 的核心算法。~~ 已按反编译重建为源码并在假 SDK 上闭环测试（[TELEOP.md](TELEOP.md)）；剩余工作是用 `qemu-aarch64` 与原版二进制逐帧对比，以及找回自选的默认值（TELEOP.md 第 7 节）。
4. ~~补全 UI 调用图。~~ 已按调用点提取全部 REST / WebSocket 接口并与后端对照（[UI.md](UI.md)）。新发现：UI 订阅的夹爪反馈不在后端话题白名单内。已给出白名单补丁（[`docs/fixes/README.md`](../fixes/README.md) 第 2 节），待上机确认。
5. ~~反编译其余 Tool C++ 驱动。~~ 已完成（[TOOL.md](TOOL.md) 第 4 节）。已给出修复，均未上机：
   - DM、ZY 驱动已按反编译结果重建为源码，加了反馈超时和 NaN 过滤；ZY 启动帧改为张开。
   - XHAND 容器把两个外网域名解析到本机。

   见 [`docs/fixes/README.md`](../fixes/README.md)。待上机确认：重建驱动在真实夹爪上的行为；ZY 原版启动时是否真的闭合；XHAND 厂家库是否联网。
6. `ROBOT_RT` 前面 2 字节包头的含义；3720 心跳除 `FXBEAT` 外，控制器是否回包；SDK 文件传输（TCP 10240，[SDK.md](SDK.md) 6.4）的 CRC 算法。
7. 在真机上抓包，验证以上静态结论。
