# 源码在哪里

日期：2026-11-12。本文只回答“要读代码时打开哪个目录”。行为、协议和风险在各专题文档里，总索引是 [REVERSE_ENGINEERING.md](REVERSE_ENGINEERING.md)。

仓库里和“逆向”有关的文件分成三层。读逻辑时用第 1 层；核对某条结论的原始反编译时用第 2 层；后端、UI、Tool 脚本本来就是源码，用第 3 层。

| 层 | 是什么 | 能不能当工程编译 |
|---|---|---|
| 1. 重建源码 | 按二进制恢复出来的 C++ / Python，有包名、`CMakeLists.txt`、launch | 能。手臂、遥操、夹爪在 x86 Humble（假 SDK）和机器人 Orin aarch64（真 SDK，产物在 `build/orin/`）上都编过 |
| 2. 反编译原文 | 每个函数一个 `.c`，文件名是地址 | 不能。没有构建系统，不能把这些文件编成节点 |
| 3. 解包原文件 | deb / APK 拆出来的原树。Python、JS、launch、yaml 可直接读 | 这是原包内容，不是本仓库新写的工程 |

快照解压在 [`packages/kernelmind/`](../../packages/kernelmind)。`packages/kernelmind/apex/current` 和 `packages/kernelmind/apex/install` 是机器人上的绝对路径链接，在这台电脑上打不开。Core 的可读副本在 `packages/kernelmind/apex/releases/1.1.7.4/`。

七个包的代码都在 [`src/`](../../src)：

| 包 | 目录 | 里面是什么 |
|---|---|---|
| ros | [`src/ros/`](../../src/ros) | 重建的 `marvin_robot_node` 工作区。反编译原文在 [`_re/ros/`](../../_re/ros)，`src/ros/re` 是符号链接 |
| teleop | [`src/teleop/`](../../src/teleop) | 重建的遥操工作区。反编译原文在 [`_re/teleop/`](../../_re/teleop)，`src/teleop/re` 是符号链接 |
| tool | [`src/tool/grippers/`](../../src/tool/grippers)、[`src/tool/apex_tool/`](../../src/tool/apex_tool) | 夹爪重建源码，以及 Tool 包解包树 |
| ui | [`src/ui/`](../../src/ui) | Electron 主进程、打包后的前端、`node_modules` |
| camera | [`src/camera/`](../../src/camera) | Camera 包（launch、python、compose） |
| vr | [`src/vr/1.1.0.3/`](../../src/vr/1.1.0.3) | 当前 APK 的 IL2CPP 导出和反汇编。`1.1.0.3-apk` 是安装包拆包，`1.0.8.2` 是旧版 |
| sdk | [`src/sdk/`](../../src/sdk) | Gento SDK 4.7.1。头文件在 `root/usr/local/include/gentosdk/`，库是 `root/usr/local/lib/libGentoSDK.so`。`_re/sdk` 是符号链接 |

仓库根上的 `ros`、`teleop`，以及 `packages/kernelmind/apex_tool`、`packages/kernelmind/apex_camera`、`_re/sdk`、`_re/vr`、`_re/ui/.../app`、`docs/fixes/tool/grippers` 现在是指向上面这些目录的符号链接，旧文档里的路径还能打开。

---

## 1. 重建源码

手臂、遥操、夹爪三份重建互不包含，都在 `src/` 下面。

### 1.1 手臂节点

原二进制是 Core 里的 `marvin_robot_node`。它是整个 `install` 里唯一链接 `libGentoSDK.so` 的程序。

| 原二进制里的角色 | 重建文件 |
|---|---|
| ROS 节点 `MarvinRobotNode`，含 `main` | [`src/ros/src/marvin_ros_control/src/marvin_robot_node.cpp`](../../src/ros/src/marvin_ros_control/src/marvin_robot_node.cpp)（887 行） |
| SDK 封装 `MarvinRobot` | [`src/ros/src/marvin_ros_control/src/marvin_robot.cpp`](../../src/ros/src/marvin_ros_control/src/marvin_robot.cpp)（975 行） |
| 类声明 | [`include/marvin_ros_control/`](../../src/ros/src/marvin_ros_control/include/marvin_ros_control) |
| 接口包 `marvin_msgs` | [`src/ros/src/marvin_msgs/`](../../src/ros/src/marvin_msgs)（从原包拷贝） |
| 假 SDK，供 x86 测试 | [`src/ros/tools/gento_sdk_stub/`](../../src/ros/tools/gento_sdk_stub) |

说明写在 [`src/ros/README.md`](../../src/ros/README.md)。架构和修改记录写在 [ROS.md](ROS.md)。

读的时候以 `.cpp` 为准。[ROS.md](ROS.md) 第 1 节和 [`src/ros/README.md`](../../src/ros/README.md) 第 2.3 节写了 13 项安全修正已经进源码并用假 SDK 验证。2026-11-11 对过当前文件：`marvin_robot_node.cpp` 仍是 887 行，`main` 仍只调用 `rclcpp::spin`，关节指令没有有限值检查，yaml 里的 `arm_cmd_min` / `arm_cmd_max` 节点没有声明。已经进树的是 Luna v3 的 `robot_type`，以及点动 GUI 的订阅和 [`robot_jog_gui.launch.py`](../../src/ros/src/marvin_ros_control/launch/robot_jog_gui.launch.py)。

### 1.2 遥操

原二进制在 Core 的 `install` 里，重建工程在 `src/teleop/src/`。

| 原节点 | 重建文件 |
|---|---|
| `teleop_manager_v2`（类 `Pilot_arm_node`） | [`src/teleop/src/marvin_teleop/src/IK_node.cpp`](../../src/teleop/src/marvin_teleop/src/IK_node.cpp) |
| `controller_udp`（节点名 `VR_reader`） | [`src/teleop/src/marvin_teleop/src/controller_udp_node.cpp`](../../src/teleop/src/marvin_teleop/src/controller_udp_node.cpp) |
| UDP 收包 | [`src/teleop/src/marvin_teleop/src/rtudp_receiver.cpp`](../../src/teleop/src/marvin_teleop/src/rtudp_receiver.cpp) |
| `qp_controller` 的求解核心 | [`src/teleop/src/marvin_qp_controller/src/qp_controller_core.cpp`](../../src/teleop/src/marvin_qp_controller/src/qp_controller_core.cpp) |
| `qp_controller` 的 ROS 包装 | [`qp_controller_ros2_wrapper.cpp`](../../src/teleop/src/marvin_qp_controller/src/qp_controller_ros2_wrapper.cpp)、[`qp_controller_main.cpp`](../../src/teleop/src/marvin_qp_controller/src/qp_controller_main.cpp) |
| `ik_request_mux` | [`ik_request_mux_node.cpp`](../../src/teleop/src/marvin_qp_controller/src/ik_request_mux_node.cpp) |
| `joint_cmd_mux` | [`joint_cmd_mux_node.cpp`](../../src/teleop/src/marvin_qp_controller/src/joint_cmd_mux_node.cpp) |

说明写在 [`src/teleop/README.md`](../../src/teleop/README.md)，协议和数据流写在 [TELEOP.md](TELEOP.md)。第 8.3 节列出了和原版的差异，其中包括一批自选默认值。

### 1.3 夹爪

原二进制在 Tool 包里。这里的重建加了反馈超时和 NaN 过滤，ZY 的启动帧也改成张开。包名、可执行文件名、节点名、话题与原版一致，用来替换原二进制，不是再打一个 deb。

| 原可执行文件 | 原节点名 | 重建文件 |
|---|---|---|
| `dm_motor_test` | `dm_gripper_motor_node` | [`src/tool/grippers/src/dm_gripper_py/src/dm_gripper_node.cpp`](../../src/tool/grippers/src/dm_gripper_py/src/dm_gripper_node.cpp) |
| `zy_gripper_node` | `omni_gripper_motor_node` | [`src/tool/grippers/src/zy_gripper_py/src/zy_gripper_node.cpp`](../../src/tool/grippers/src/zy_gripper_py/src/zy_gripper_node.cpp) |

协议编解码在各自的 `include/` 下：[`dm_protocol.hpp`](../../src/tool/grippers/src/dm_gripper_py/include/dm_gripper_py/dm_protocol.hpp)、[`zy_protocol.hpp`](../../src/tool/grippers/src/zy_gripper_py/include/zy_gripper_py/zy_protocol.hpp)。部署、和原版的差别、x86 上做过的测试写在 [`docs/fixes/README.md`](../fixes/README.md)。

XHAND 和后端白名单不是新源码，是打在原文件上的补丁：

- [`docs/fixes/core/topic_bridge-gripper_feedback.patch`](../fixes/core/topic_bridge-gripper_feedback.patch)
- [`docs/fixes/tool/tool_runtime-xhand_offline.patch`](../fixes/tool/tool_runtime-xhand_offline.patch)

---

## 2. 反编译原文

这些是反编译器按函数导出的 C。文件在 `functions/0x地址.c`。要查某次结论对应的原函数时，用文档里写的地址去对文件名。不要把这个目录加进 `colcon`。

每个类目录里有 `functions/`、`decompile-index.json`。

**手臂**

| 类 | 目录 | `.c` 文件数 |
|---|---|---|
| `MarvinRobot` | [`_re/ros/decompiled/MarvinRobot`](../../_re/ros/decompiled/MarvinRobot) | 48 |
| `MarvinRobotNode` | [`_re/ros/decompiled/MarvinRobotNode`](../../_re/ros/decompiled/MarvinRobotNode) | 22 |

字符串表：[`_re/ros/rodata_strings.txt`](../../_re/ros/rodata_strings.txt)。`src/ros/re` 是指向这里的符号链接。

**遥操**，都在 [`_re/teleop/decompiled/`](../../_re/teleop/decompiled)：

| 目录 | 对应重建 | `.c` 文件数 |
|---|---|---|
| `PilotArmNode` | `IK_node.cpp` | 9 |
| `ControllerUdp` | `controller_udp_node.cpp` | 10 |
| `QpCore` | `qp_controller_core.cpp` | 17 |
| `QPControllerNode` | ROS 包装 | 6 |
| `IkRequestMux` | `ik_request_mux_node.cpp` | 7 |
| `JointCmdMux` | `joint_cmd_mux_node.cpp` | 9 |
| `BaseOffset` | [`ik_request_base_offset.cpp`](../../src/teleop/src/marvin_qp_controller/src/ik_request_base_offset.cpp) | 17 |

字符串表：[`_re/teleop/rodata_strings.txt`](../../_re/teleop/rodata_strings.txt)。`src/teleop/re` 是指向这里的符号链接。

夹爪没有这种逐函数 `.c` 目录。协议是从二进制记下来的，笔记在 [`_re/tool/notes/can_bridge_dm.md`](../../_re/tool/notes/can_bridge_dm.md) 和 [`_re/tool/notes/zy_xhand.md`](../../_re/tool/notes/zy_xhand.md)。

---

## 3. 解包后就能读的原文件

这些没有重写成新工程。

| 要看的东西 | 打开 |
|---|---|
| 后端入口 | [`backend.py`](../../packages/kernelmind/apex/releases/1.1.7.4/install/apex_backend/lib/python3.10/site-packages/apex_backend/backend.py) |
| 话题白名单 | [`topic_bridge.py`](../../packages/kernelmind/apex/releases/1.1.7.4/install/apex_backend/lib/python3.10/site-packages/apex_backend/topic_bridge.py) |
| 后端目录 | [`apex_backend/`](../../packages/kernelmind/apex/releases/1.1.7.4/install/apex_backend/lib/python3.10/site-packages/apex_backend) |
| Tool 如何起容器 | [`tool_runtime.py`](../../src/tool/apex_tool/libexec/tool_runtime.py) |
| UI 主进程 | [`electron/main.js`](../../src/ui/electron/main.js) |
| UI 前端打包结果 | [`src/ui/dist/`](../../src/ui/dist) |
| UI 包 | [`src/ui/`](../../src/ui) |

同一份 Core 树也在 `_re/core/root/opt/kernelmind/apex/releases/1.1.7.4/`。`packages/kernelmind/` 是快照，`_re/core` 是 deb 再拆的一份。读后端时用上面的 `packages/kernelmind` 路径即可。

---

## 4. 没有恢复成可编译源码的部分

| 组件 | 现在有什么 | 文档 |
|---|---|---|
| `libGentoSDK.so` | 原库和头文件在 [`src/sdk/`](../../src/sdk)（`_re/sdk` 是符号链接）。Apex 侧只重建了调用它的 `MarvinRobot`，没有重建 SDK 本体 | [SDK.md](SDK.md) |
| Pico APK | 当前版本的可读材料在 [`src/vr/1.1.0.3/`](../../src/vr/1.1.0.3)（含 `dump_assembly_csharp.cs`）。没有恢复成 C# 工程 | [PICO_APK.md](PICO_APK.md) |
| XHAND、一代 Wuji、ZY RS485 | 行为写在笔记和 [TOOL.md](TOOL.md) 里。XHAND 只有上面的 `--add-host` 补丁 | [TOOL.md](TOOL.md) |
| Camera | 包在 [`src/camera/`](../../src/camera)。`_re/cam/` 仍是 deb 再拆的一份 | [REVERSE_ENGINEERING.md](REVERSE_ENGINEERING.md) 第 10 节 |

---

## 5. 建议的阅读顺序

1. [REVERSE_ENGINEERING.md](REVERSE_ENGINEERING.md) 第 1 节和第 3 节，先看数据从哪流到哪。
2. 手臂：[`marvin_robot_node.cpp`](../../src/ros/src/marvin_ros_control/src/marvin_robot_node.cpp)，再按地址回 [`_re/ros/decompiled/MarvinRobotNode/functions/`](../../_re/ros/decompiled/MarvinRobotNode/functions)。
3. 遥操：[`src/teleop/README.md`](../../src/teleop/README.md) 第 1 节的数据流，然后按上表打开对应 `.cpp`。
4. 夹爪：[`docs/fixes/README.md`](../fixes/README.md)，再读两个 `*_gripper_node.cpp`。
5. 后端和 UI：`backend.py`、`topic_bridge.py`、`electron/main.js`。专题结论在 [UI.md](UI.md)。
