# Apex 1.1.7.4 架构说明

日期：2026-11-12。对象是 Gento Apex **1.1.7.4**（SDK 4.7.1、Camera 1.3.3、Tool 2.0.1、UI 1.1.7.3、Pico APK 1.1.0.3）。

这组文档从 [逆向报告](../REVERSE_ENGINEERING/REVERSE_ENGINEERING.md) 里抽出**结构**：机器怎么分、数据归谁、各层做什么、层与层之间用什么契约对接。字节布局、函数地址、包哈希和逐字段表仍以逆向报告为准，这里不重复。想先理解整份设计为什么是这个形状，从 [设计说明](../design/README.md) 读起。

结论都来自静态分析，没有在机器人、头显或网络上运行或抓包。文中沿用三种标记：

- **观察**：文件、符号、反编译或源码里直接读到。
- **推断**：由观察推出，没有直接证据。
- **未知**：还没确认。

未特别标注的结构描述都是观察。重建源码相对原二进制的改动单独标出，不写进“交付系统”的行为里。

## 阅读顺序

1. [系统总览](system/SYSTEM.md)：四台设备、三条数据面、谁有权让关节动。
2. [运行时与配置](system/RUNTIME.md)：包、容器、模块生命周期、配置所有权。
3. [控制链](system/CONTROL_PATH.md)：从头显位姿到关节指令的两级仲裁和门控。
4. [ROS 图](../components/ROS.md)：节点、话题、服务，以及谁调用哪一个控制入口。
5. 按要改的层打开对应设计：
   - [遥操](../components/TELEOP.md)
   - [QP 控制器](../components/QP_CONTROLLER.md)：求解核心与 ROS 包装
   - [ROS 桥](../components/ROS_BRIDGE.md)：只写 `marvin_robot_node` 如何进入 SDK
   - [SDK 与控制器](../components/SDK_AND_CONTROLLER.md)
   - [头显](../components/HEADSET.md)
   - [操作员界面与后端](../components/OPERATOR.md)
   - [相机](../components/CAMERA.md)
   - [末端工具](../components/TOOL.md)

源码该打开哪个目录，见 [SOURCE_GUIDE.md](../REVERSE_ENGINEERING/SOURCE_GUIDE.md)。

## 和逆向报告的分工

| 要回答的问题 | 打开 |
|---|---|
| 整份设计为什么是这个形状，一次操作怎样走完 | [设计说明](../design/README.md) |
| 设计落在 `src/` 的哪个文件 | [源码地图](../design/06-sources.md) |
| 系统分成哪几层、边界在哪 | [system/](system/SYSTEM.md) |
| 控制面为什么是 90 Hz / 500 Hz / 250 或 500 Hz / 1 kHz | [附录：四档速率](appendix/RATES.md) |
| 重定向、11 个槽、正运动学、QP 怎么接成一条链 | [附录](appendix/README.md) |
| 某一层内部怎么组织、和邻居的契约是什么 | 阅读顺序第 5 步 |
| ROS 节点、话题、控制服务 | [ROS.md](../components/ROS.md) |
| 端口、帧、字段、指令码 | [COMM_PROTOCOL.md](../REVERSE_ENGINEERING/COMM_PROTOCOL.md)、[CONTROLLER.md](../REVERSE_ENGINEERING/CONTROLLER.md) |
| 某条结论的函数地址和证据 | [REVERSE_ENGINEERING.md](../REVERSE_ENGINEERING/REVERSE_ENGINEERING.md) 及各专题 |
| 重建源码和原版差在哪、测过什么 | [ROS.md](../REVERSE_ENGINEERING/ROS.md)、[TELEOP.md](../REVERSE_ENGINEERING/TELEOP.md)、[fixes/README.md](../fixes/README.md) |
