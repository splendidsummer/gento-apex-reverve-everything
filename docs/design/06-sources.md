# 设计落在 `src` 的哪里

日期：2026-11-12。`src/` 收了七个包。读设计时按这张表打开文件。目录总览在 [`src/README.md`](../../src/README.md)，按“要读哪一个函数”检索时用 [SOURCE_GUIDE.md](../REVERSE_ENGINEERING/SOURCE_GUIDE.md)。

七个包分两类：

- **重建源码**能编译，接口和话题与交付包对齐，但带有安全修正和一部分推断公式。读交付行为时以架构说明为准，差异见 [不能挪的边界](05-invariants.md) 第 6 节。
- **解包原树**是 deb / APK / SDK 包拆出来的文件，Python、JS、launch、yaml、头文件可以直接当交付内容读。

`apex_backend` 不在 `src/`。后端入口在 [`packages/kernelmind/apex/releases/1.1.7.4/install/apex_backend/`](../../packages/kernelmind/apex/releases/1.1.7.4/install/apex_backend/lib/python3.10/site-packages/apex_backend/backend.py)。运动控制器固件也不在这个仓库里。

## 1. 七个目录

| 目录 | 形态 | 设计里的角色 | 先打开 |
|---|---|---|---|
| [`src/teleop/`](../../src/teleop) | 重建 | 头显收包、重定向、两级选择、QP | [`src/teleop/README.md`](../../src/teleop/README.md) |
| [`src/ros/`](../../src/ros) | 重建 | 关节指令进 SDK 的唯一进程 | [`src/ros/README.md`](../../src/ros/README.md) |
| [`src/sdk/`](../../src/sdk) | 解包 | SDK 4.7.1 头文件和 `libGentoSDK.so` | [`L1Robot.h`](../../src/sdk/root/usr/local/include/gentosdk/L1Robot/L1Robot.h) |
| [`src/tool/`](../../src/tool) | 两边都有 | 末端旁路：原包运行时，加上 DM/ZY 的重建驱动 | [`tool.launch.py`](../../src/tool/apex_tool/install/share/apex_tool/launch/tool.launch.py) |
| [`src/camera/`](../../src/camera) | 解包 | 采集、拼接、WebRTC、模块配置 | [`provider.py`](../../src/camera/module_config/provider.py) |
| [`src/ui/`](../../src/ui) | 解包 | 操作员界面 | [`electron/main.js`](../../src/ui/electron/main.js) |
| [`src/vr/`](../../src/vr) | 解包 | 头显跟踪、按键、会话 | [`dump_assembly_csharp.cs`](../../src/vr/1.1.0.3/dump_assembly_csharp.cs) |

## 2. `src/teleop`：控制链的前五站

可编译源码在 `src/teleop/src/`。反编译原文在 `_re/teleop/`，`src/teleop/re` 是指向那里的符号链接。

| 设计角色 | 文件 |
|---|---|
| 头显报文收成 ROS 消息，节点名 `VR_reader` | [`controller_udp_node.cpp`](../../src/teleop/src/marvin_teleop/src/controller_udp_node.cpp) |
| `PICO9` 按键帧 | [`rtudp_receiver.cpp`](../../src/teleop/src/marvin_teleop/src/rtudp_receiver.cpp) |
| 500 Hz 重定向、挂接、正运动学，类 `Pilot_arm_node` | [`IK_node.cpp`](../../src/teleop/src/marvin_teleop/src/IK_node.cpp) |
| 机型参数怎样注入（绝对挂接、可动关节表） | [`launch_config.py`](../../src/teleop/src/marvin_teleop/marvin_teleop/launch_config.py) |
| 任务空间选源 | [`ik_request_mux_node.cpp`](../../src/teleop/src/marvin_qp_controller/src/ik_request_mux_node.cpp) |
| QP 求解核心，不依赖 ROS | [`qp_controller_core.cpp`](../../src/teleop/src/marvin_qp_controller/src/qp_controller_core.cpp)、[`qp_controller_core.hpp`](../../src/teleop/src/marvin_qp_controller/include/marvin_qp_controller/qp_controller_core.hpp) |
| QP 的门控、`go_home`、`teleop_mode` | [`qp_controller_ros2_wrapper.cpp`](../../src/teleop/src/marvin_qp_controller/src/qp_controller_ros2_wrapper.cpp) |
| QP 进程入口 | [`qp_controller_main.cpp`](../../src/teleop/src/marvin_qp_controller/src/qp_controller_main.cpp) |
| 关节空间选源和 2 秒混合 | [`joint_cmd_mux_node.cpp`](../../src/teleop/src/marvin_qp_controller/src/joint_cmd_mux_node.cpp) |
| 骨盆 / 足支撑原点 | [`ik_request_base_offset.cpp`](../../src/teleop/src/marvin_qp_controller/src/ik_request_base_offset.cpp) |
| daqp，交付求解器 | [`third_party/daqp/`](../../src/teleop/src/marvin_qp_controller/third_party/daqp) |
| 任务、碰撞、速度限幅 | [`config/`](../../src/teleop/src/marvin_qp_controller/config) 下各机型目录，例如 [`luna_v3_680/ik_tasks.yaml`](../../src/teleop/src/marvin_qp_controller/config/luna_v3_680/ik_tasks.yaml) |
| 遥操图。驱动的 include 不在 `LaunchDescription` 里 | [`launch/`](../../src/teleop/src/marvin_teleop/launch)，Luna V3 680 用 [`teleop_luna_v3_680.launch.py`](../../src/teleop/src/marvin_teleop/launch/teleop_luna_v3_680.launch.py) |
| 底盘模式的消息定义 | [`src/move/`](../../src/teleop/src/move)（`State.msg`、`SetControlMode.srv`、`SetParkingMode.srv`） |

`src/teleop/tools/` 是冒烟脚本，不是交付节点。

## 3. `src/ros`：唯一加载 SDK 的进程

| 设计角色 | 文件 |
|---|---|
| 订阅、服务、控制定时器，含 `main` | [`marvin_robot_node.cpp`](../../src/ros/src/marvin_ros_control/src/marvin_robot_node.cpp) |
| `Link`、`PosCmd`、反馈 | [`marvin_robot.cpp`](../../src/ros/src/marvin_ros_control/src/marvin_robot.cpp) |
| 类声明 | [`include/marvin_ros_control/`](../../src/ros/src/marvin_ros_control/include/marvin_ros_control) |
| 机型：控制器 IP、部件、PD 周期 | [`config/`](../../src/ros/src/marvin_ros_control/config)，示例 [`robot_param_luna_v3_680.yaml`](../../src/ros/src/marvin_ros_control/config/robot_param_luna_v3_680.yaml) |
| 驱动单独启动 | [`launch/`](../../src/ros/src/marvin_ros_control/launch) |
| 话题和服务的类型 | [`marvin_msgs/`](../../src/ros/src/marvin_msgs) |
| x86 上的假 SDK | [`tools/gento_sdk_stub/`](../../src/ros/tools/gento_sdk_stub)。它不出现在交付设计里 |

反编译原文在 `_re/ros/`，`src/ros/re` 是符号链接。和原二进制的差别写在 [`src/ros/README.md`](../../src/ros/README.md) 第 2.3 节和 [`src/ros/REVIEW.md`](../../src/ros/REVIEW.md)。

## 4. `src/sdk`：库和头文件，没有调用者

| 路径 | 内容 |
|---|---|
| [`root/usr/local/lib/libGentoSDK.so`](../../src/sdk/root/usr/local/lib/libGentoSDK.so) | 与 Core release 里那份逐字节相同的库 |
| [`L1Robot/L1Robot.h`](../../src/sdk/root/usr/local/include/gentosdk/L1Robot/L1Robot.h) | `FX_L1_*`：连接、状态、位置 / PD、反馈 |
| [`L0Control/`](../../src/sdk/root/usr/local/include/gentosdk/L0Control) | UDP 端口、实时帧布局 |
| [`Kinematics/`](../../src/sdk/root/usr/local/include/gentosdk/Kinematics) | 本地运动学。遥操链不调用 |
| [`FileClient/`](../../src/sdk/root/usr/local/include/gentosdk/FileClient) | 到控制器 TCP 10240 的文件传输。Apex 不调用 |
| [`control/`](../../src/sdk/control) | 独立 deb 的安装脚本，不是运动控制器 |

运行时加载的副本在 Core release 的 `sdk/`，不在这个解包树的 `/usr/local/lib`。`marvin_robot.cpp` 是仓库里唯一调用这些头文件的源码。

## 5. `src/tool`：原包加上两份重建驱动

[`apex_tool/`](../../src/tool/apex_tool) 是 Tool 2.0.1 解包树。

| 设计角色 | 文件 |
|---|---|
| 容器参数、设备白名单、启动前拒绝条件 | [`tool_runtime.py`](../../src/tool/apex_tool/libexec/tool_runtime.py) |
| 配置事务，遥操在跑时返回 423 | [`tool_config_provider.py`](../../src/tool/apex_tool/libexec/tool_config_provider.py) |
| 允许的 `tool_type` 和 `runtime.env` 合同 | [`tool_config_contract.py`](../../src/tool/apex_tool/libexec/tool_config_contract.py) |
| 按类型启动节点 | [`tool.launch.py`](../../src/tool/apex_tool/install/share/apex_tool/launch/tool.launch.py) |
| CAN 接口只配置、不发帧 | [`prepare-direct-can.py`](../../src/tool/apex_tool/libexec/prepare-direct-can.py) |
| DM / ZY / XHAND / 两代 Wuji 的 launch | [`launch/`](../../src/tool/apex_tool/install/share/apex_tool/launch) |
| 二代 Wuji 驱动 | [`wuji2_driver.py`](../../src/tool/apex_tool/install/lib/python3.10/site-packages/apex_tool/wuji2_driver.py) |
| 一代 Wuji 二进制和厂商库 | [`install/lib/wujihand_driver/`](../../src/tool/apex_tool/install/lib/wujihand_driver)、[`libwujihandcpp.so`](../../src/tool/apex_tool/install/lib/libwujihandcpp.so) |

[`grippers/`](../../src/tool/grippers) 是 DM 和 ZY 的重建，用来替换原二进制，不另起一种 `tool_type`。

| 原可执行文件 | 重建 |
|---|---|
| `dm_motor_test` | [`dm_gripper_node.cpp`](../../src/tool/grippers/src/dm_gripper_py/src/dm_gripper_node.cpp)、[`dm_protocol.hpp`](../../src/tool/grippers/src/dm_gripper_py/include/dm_gripper_py/dm_protocol.hpp) |
| `zy_gripper_node` | [`zy_gripper_node.cpp`](../../src/tool/grippers/src/zy_gripper_py/src/zy_gripper_node.cpp)、[`zy_protocol.hpp`](../../src/tool/grippers/src/zy_gripper_py/include/zy_gripper_py/zy_protocol.hpp) |

原包里的同名二进制仍在 `apex_tool/install/`。XHAND、一代 Wuji、ZY RS485 没有重建成新工程，行为以 `apex_tool` 里的 launch 和二进制为准。

## 6. `src/camera`：一条拼接流

| 设计角色 | 文件 |
|---|---|
| 四路槽位、分辨率、同步 | [`quad_quickview.yaml`](../../src/camera/install/gmsl_quadcam/share/gmsl_quadcam/config/quad_quickview.yaml) |
| 采集组件的 launch，并拉起信令服务器 | [`quad_csi_quickview.launch.py`](../../src/camera/install/gmsl_quadcam/share/gmsl_quadcam/launch/quad_csi_quickview.launch.py) |
| 房间 10 / 11 / 12 的信令 | [`webrtc_signal_server.py`](../../src/camera/install/gmsl_quadcam/lib/gmsl_quadcam/webrtc_signal_server.py) |
| 向 Core 注册的配置门面 | [`module_config/provider.py`](../../src/camera/module_config/provider.py) |
| 容器与宿主机两种运行方式 | [`config/camera.docker.yaml`](../../src/camera/config/camera.docker.yaml)、[`config/camera.host.yaml`](../../src/camera/config/camera.host.yaml)、[`compose/camera-compose.yaml`](../../src/camera/compose/camera-compose.yaml) |

`src/camera/install/marvin_msgs` 是相机包自己固定提交的一份接口，不替换 Core 的 `marvin_msgs`。采集实现在 `libquad_csi_quickview_component.so` 一类组件库里，仓库里的可执行文件是加载器。

## 7. `src/ui`：操作员进程

| 路径 | 内容 |
|---|---|
| [`electron/main.js`](../../src/ui/electron/main.js) | 窗口、本机 IP 和快捷键文件。不访问 ROS |
| [`electron/preload.cjs`](../../src/ui/electron/preload.cjs) | 渲染进程能调用的四项 IPC |
| [`dist/`](../../src/ui/dist) | 打包后的 React 前端：8080、8012、8554 的调用都在这里 |
| [`node_modules/`](../../src/ui/node_modules) | 依赖。设计不从这里读 |

前端没有单独的工程源码树，读界面行为时打开 `dist/` 里的打包结果。

## 8. `src/vr`：头显

当前设计对应 [`1.1.0.3/`](../../src/vr/1.1.0.3)。没有恢复成可编译的 C# 工程。

| 路径 | 内容 |
|---|---|
| [`dump_assembly_csharp.cs`](../../src/vr/1.1.0.3/dump_assembly_csharp.cs) | IL2CPP 导出的逻辑：位姿、会话、房间号、本地 8556 |
| [`interaction_bindings.txt`](../../src/vr/1.1.0.3/interaction_bindings.txt) | 场景里的手势到功能 |
| [`assets/PlayerPrefsConfig.json`](../../src/vr/1.1.0.3/assets/PlayerPrefsConfig.json) | 默认机器人地址等本机配置 |
| [`1.1.0.3-apk/`](../../src/vr/1.1.0.3-apk) | 同一 APK 的拆包 |
| [`1.0.8.2/`](../../src/vr/1.0.8.2) | 旧版，只作对照，不是 1.1.7.4 的头显 |

## 9. 一条设计该打开哪些目录

| 设计章节 | 目录 |
|---|---|
| [系统形状](01-shape.md) | 七个目录都看一眼本节第 1 表 |
| [运动](02-motion.md) | `src/teleop`、`src/ros`、`src/sdk` |
| [人、画面与末端](03-operator.md) | `src/vr`、`src/ui`、`src/camera`、`src/tool`，外加 `src/teleop` 里的 `controller_udp` |
| [所有权](04-ownership.md) | `src/tool/apex_tool/libexec`、`src/camera/module_config`、`src/sdk`；后端在 `packages/kernelmind` |
| [不能挪的边界](05-invariants.md) | 改动落在上表对应文件；重建差异只存在于 `src/ros`、`src/teleop`、`src/tool/grippers` |
