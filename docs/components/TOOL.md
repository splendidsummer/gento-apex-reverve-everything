# 末端工具设计

日期：2026-11-12。驱动和容器参数见 [TOOL.md](../REVERSE_ENGINEERING/TOOL.md)，帧格式见 [逆向报告第 11 节](../REVERSE_ENGINEERING/REVERSE_ENGINEERING.md)。

Tool 2.0.1 是关节控制链旁边的一条执行链。扳机值从 `controller_udp` 进 ROS，驱动在自己的容器里把这个标量变成 CAN、RS485 或 USB 上的末端指令。运动控制器的末端透传口不在这条路径上。

## 1. 和手臂链的分界

```text
controller_udp
    ├─ target_pose / vr_body  → 遥操 → QP → marvin_robot_node → SDK → 控制器
    └─ gripperValueL/R        → Tool 节点 → SocketCAN / 串口 / USB
```

分界是话题，不是“末端装在哪条手臂上”。工具进程不调用 `FX_L1_Terminal_*`，也不打开 UDP 3723/3724。`apex_can_bridge_node` 使用 `PF_CAN` 原始套接字，动态符号里没有 `FX_`。

SDK 仍提供左右末端透传和左右灵巧手通道。1.1.7.4 的 Tool 选择不占用它们。如果以后有驱动改走控制器透传，它会变成 `marvin_robot_node` 的职责，而不是再开一个直接写 CAN 的进程。

`marvin_robot_node` 自己也会尝试打开 `vcan0/1`，失败只记日志。Tool 的 direct 模式用的是物理口 `can0/can1`。两边的接口名不同，不要当成同一个桥。

## 2. 一种配置，多套驱动

`tool_type` 决定启动哪一个节点。除 `none`、`dm`、`zy` 外，传输只能是 `direct`。`dm` 和 `zy` 还可以选 `bridge`：经过 `vcan0`（左）和 `vcan1`（右），话题是 `/apex_can/send_leftend` 这一组 `can_msgs/Frame`。

| 类型 | 节点 | 线上是什么 | 是否使用统一夹爪话题 |
|---|---|---|---|
| `dm` | `dm_gripper_motor_node`（二进制 `dm_motor_test`） | 达妙 MIT，进程内 SocketCAN | 是 |
| `zy` | `omni_gripper_motor_node`（`zy_gripper_node`） | 8 字节 CAN 帧，位置 0 为闭合 | 是 |
| `zy_rs485` | 同名节点，二进制 `zy_rs485_node` | 天准载板串口，12 字节帧，115200 8N1 | 是 |
| `xhand` | `xhand_left` / `xhand_right` | USB-RS485，3 Mbaud | 只订阅 `gripperValue`；反馈话题不同 |
| `wuji2` | Python `wuji2_driver.py` | 以太网，厂商 SDK，每手 20 关节 | 否。模式来自 `control/footkey2` |
| `wuji` / `wujihand` | `wujihand_driver_node` | USB，`libwujihandcpp.so` | 否。订阅 20 关节 `JointState` |
| `none` | 无容器 | 无 | 无 |

统一夹爪口是：

| 话题或服务 | 类型 | 含义 |
|---|---|---|
| `control/gripperValueL/R` | `Float32` | 0 松开，1 按下，来自扳机 |
| `info/gripper_feedback_L/R` | `Float32MultiArray` | 各驱动字段不同 |
| `info/gripper_feedback_L/R_err` | `Int32MultiArray` | 错误码 |
| `control/reset_grippers` | `Trigger` | 复位或张开 |

ZY 的反馈位置和指令位置方向相反：反馈里 0 是闭合、1 是张开。上层若把反馈直接当成下一次指令，夹爪会反向。

一代 Wuji 和二代 Wuji 不实现这张表。它们需要关节级命令或单独的使能服务。Core 只从 `runtime.env` 知道“这个工具要不要手套”，不知道关节映射。手套标志只有一代 Wuji 置位。

## 3. 运行时把硬件访问收成一次声明

`apex-tool-overlay.service` 执行 `tool_runtime.py`。启动前按顺序拒绝：

1. 栈环境不是 Humble、镜像 ID 不是 `sha256:`、运行用户是 root。
2. Core 配置缺 revision、DDS、平台或机型，或 schema 低于 3。
3. Core release 的 ABI 不是 `humble-r2` / `arm64` / Python 3.10。
4. Tool 自己的 apply 停在一半（`current` 和 `state.json` 不一致）且无法修好。
5. 工具不是 `none` 时，Core 的 `sdk/` 载荷哈希或结构不对。这里只校验。

容器参数是只读根文件系统、非 root、`no-new-privileges`、丢掉全部 capabilities、主机网络。按类型追加设备：XHAND 要串口，一代 Wuji 要 USB 总线，RS485 只允许配置里那一侧且路径必须落在 `ttysWK1/3` 或 USB 串口上。`dm` / `zy` 的 direct 模式不加 `--device`，靠主机网络直接使用已经 up 的 CAN 接口。

CAN 接口由 root 在容器启动前用 `prepare-direct-can.py` 配置。脚本不发 CAN 帧。它要求 `can0` 和 `can1` 当前是 DOWN，避免抢走别人的接口；仲裁段波特率只允许 500 k 或 1 M。`restart-ms 0` 表示 bus-off 后不自动恢复。停止时把这次 up 的接口再 down 掉。

健康检查不读反馈。`READY=1` 和 `tool-health` 只表示容器进程还在。`Restart=no`，容器退出后服务失败，不会自己再开。

## 4. 配置如何影响到遥操

Tool 的配置树在 `~/.tj_config/apex-tool/`。apply 生成一个版本目录，`current` 指向它，并写出四行 `runtime.env`。Core 的 `teleop_guard` 只读这四行。

因此：

- 改夹爪行程、CAN 波特率、Wuji 的 kp，只重启 Tool 容器。
- 改“要不要手套”，会改变下一次遥操允许怎样启动。
- 遥操容器正在跑时，Tool 拒绝 apply（423）。失败的 apply 会回到上一版本并停掉 Tool。

安装时如果环境变量给了 `APEX_TOOL_PROFILE` 和 `APEX_TOOL_TRANSPORT`，`configure_tool.py` 可以非交互地预选。没有 TTY 又没有这些变量时，安装脚本不会替用户猜一个工具。

## 5. 交付二进制里和安全有关的结构

这些是 2.0.1 二进制里观察到的行为，不是重建源码的行为。

- DM 和 ZY 的 CAN 驱动没有反馈超时。总线静默时节点仍保持上一次的控制循环。
- 这两个驱动对 NaN 指令的钳位不正确。
- ZY CAN 节点启动后大约 0.2 秒发的是闭合指令。
- ZY RS485 任一侧超时或故障码非 0，整个 launch 退出，不重试。
- XHAND 厂家库里有外网地址字符串。常规调用链不触发那段代码；容器仍是主机网络，所以库一旦执行到，就出得去。
- 一代 Wuji 收到的 20 个关节目标，驱动不按限位钳位。

`src/tool/grippers/` 里的 DM、ZY 重建加了超时和 NaN 过滤，并把 ZY 的启动帧改成张开。XHAND 有一份把外网域名指回本机的补丁。这些都还没在设备上验证。架构上它们仍是同一个节点名、同一组话题，用来替换容器里的可执行文件，不另起一种工具类型。

## 6. 选择工具时要一起改的层

只改 `tool_type` 不够的情况：

| 若换成 | 遥操侧还要满足 |
|---|---|
| 一代 Wuji | `runtime.env` 要求手套；命令来自 20 关节话题和脚踏，不是 `gripperValue` |
| 二代 Wuji | 使能服务和 `footkey2` 的模式（0 待机、1 遥操、2 回 home、3 用户、4 回放）要有发布者 |
| XHAND | 反馈不在统一话题上，UI 默认也收不到夹爪反馈 |
| `none` | 守卫放行遥操；扳机话题没有订阅者 |
