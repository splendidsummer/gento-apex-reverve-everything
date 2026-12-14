# 附录：控制面的四档速率

日期：2026-11-12。频率本身见 [系统总览第 3、5 节](../SYSTEM.md)。各层怎么跑见 [头显](../HEADSET.md)、[遥操](../TELEOP.md)、[控制链](../CONTROL_PATH.md)、[SDK 与控制器](../SDK_AND_CONTROLLER.md)。正运动学跟哪一帧走见 [正运动学](FK.md)。

控制面上的四档是：头显约 90 Hz；IK 请求 500 Hz；QP 按机型 250 或 500 Hz；SDK 与控制器 1 kHz。监督面和视频面不在本附录里。

未标注的句子是观察。标了**推断**的句子是从这些观察推出来的，二进制里没有对应的设计注释。

## 1. 四档各有自己的时钟

不同层不共享一个时钟。每一档更新的是不同的量，而且跑在不同的时钟源上。下游要的是“当前目标还在不在”，要的不是“这一帧是在哪一台机器的哪个时刻采的”。四档对得上的是各自的节拍，对不上一个公共时间轴。

500 Hz 和 1 kHz 都是这只定时器多久醒一次。它们不是新测量的个数，也不是两层约好的同一个节拍。

| 层 | 这个数怎么定义 | 这一拍实际更新什么 |
|---|---|---|
| 头显约 90 Hz | Unity 渲染帧。场景值 `displayFrequency = 90` 盖掉构造函数里的 100，掉帧就变慢 | 一帧新的人体或手柄位姿，Wi-Fi 上的 best-effort JSON |
| IK 500 Hz | `teleop_manager_v2` 自己的 wall timer，周期 2 ms。日志把这只循环叫做 `IK loop: 500 Hz`。500 Hz = 1 / 0.002 s | 读回调留下的最近一次位姿，发出一帧 `IKRequest` |
| QP 250 / 500 Hz | 另一只 wall timer。`qp_controller` 按机型 yaml 的 `control_frequency_hz` 创建，Luna 写 500，Skye 写 250 | 一次完整的加权最小二乘 |
| 控制器 1 kHz | `FX_L1_System_Link` 打开 3721–3727 之后，`libGentoSDK.so` 内部的周期定时器，周期 1 ms。1 kHz = 1 / 0.001 s。头文件把 `ROBOT_RT` 标成 1000 Hz。它不读 `control_frequency_hz`，也不跟着 `pd_cmd_cycle_time_ms` 变 | 每拍依次 `DoBeat`、`DoSend`、`DoRecv`。队列里没有新目标时，3721 上发出的仍是上一帧 |

头显的 90 Hz 跟着面板刷新走，不整除 500 Hz，也不整除 1 kHz。控制器在另一台机器上，不跑 ROS。QP 的频率按机型变，Luna 500 Hz、Skye 250 Hz，控制器的交换周期始终是 1 ms。没有一个可以拿来锁相的公共节拍。对接因此只有两种动作，见第 7 节。

主机侧能嵌进同一段 2 ms 的，是数值上碰巧相同的几只定时器：IK 的 wall timer、Luna 的 QP、以及示例里的 `pd_cmd_cycle_time_ms`。它们各自 `create_wall_timer`，不共用一个句柄。控制器的交换周期仍是 1 ms。

## 2. 定时器怎么建

主机上的 500 Hz 和 SDK 里的 1 kHz 是两套定时器。各自创建，各自唤醒。

主机用 ROS 的 wall timer。节点在构造时调用 `create_wall_timer(周期, 回调)`，然后 `rclcpp::spin` 在本进程的执行器线程里按墙上时间到期调用回调。这个钟是进程自己的 steady clock，不看消息里的 `header.stamp`，也不看控制器。回调如果超过一个周期，下一拍就晚到。它不是硬件中断。

三只主机定时器各调各的函数：

| 谁 | 周期怎么写 | 到期调用 |
|---|---|---|
| `teleop_manager_v2` | 重建源码写死 `2ms`。交付二进制的日志字符串是 `IK loop: 500 Hz` | `process_ik_request` |
| `qp_controller` | `1e9 / control_frequency_hz` 纳秒。Luna 的 500 得到 2 ms，Skye 的 250 得到 4 ms | `ik_step` |
| `marvin_robot_node` | 参数 `pd_cmd_cycle_time_ms`，小于 1 时退回 10；示例 yaml 是 2 | `timer_ctrl_callback`：`ReadRobotState`，然后 `PosCmd` 把关节目标放进 SDK 的发送队列 |

原版 `marvin_robot_node` 是单线程执行器。`set_mode` 里的等待会把这只控制定时器一起停住。这只定时器不负责每毫秒发 UDP。

1 kHz 在 `libGentoSDK.so` 内部。`FX_L1_System_Link` 打开 3721–3727 之后，`RobotCtrl::Link` 启动周期定时器，回调是 `CallBackFunc`。Linux 上这个对象是 POSIX 的 `timer_t robot_timer`。同一份头文件在 Windows 上用多媒体定时器 `m_TimeEventID`；交付的主机是 Linux。每 1 ms 依次执行 `DoBeat`、`DoSend`、`DoRecv`：从 8 个队列里取出待发子指令，在 3721 上组一帧发出去，并收一帧 `ROBOT_RT`。队列里这一毫秒没有新目标，发出的仍是上一帧。

因此 ROS 定时器按自己的周期往队列里放目标，SDK 定时器按 1 ms 把队列里已有的内容发出去。两边都不去锁对方的相位。

## 3. 头显约 90 Hz

位姿在 Unity 的 `LateUpdate` 里按渲染帧发送。场景序列化值 `displayFrequency = 90` 覆盖构造函数里的 100。掉帧时实际发送频率跟着下降。头显只出人体和手柄位姿，不算逆解，也不发关节角。报文是 Wi-Fi 上的 best-effort JSON。

**推断：** 90 Hz 是头显面板和 inside-out 跟踪的节拍。人体运动的有效带宽低于渲染帧率，这一层提供任务源，不承担关节闭环。

## 4. IK 请求 500 Hz

IK 的 500 Hz 只属于 `teleop_manager_v2` 里的 `process_ik_request`。500 Hz 就是 1 / 0.002 s。订阅回调先把 `control/vr_body` 和双手目标写进缓存；定时器每一拍用这份缓存做重定向和挂接判断，组一帧 `IKRequest` 发到 `control/ik_request/vr`。冒烟测试里这条话题稳定在 500 Hz。

**推断：** 头显大约每 11 ms 才来一次新位姿，所以多数拍发的是同一份缓存。重发让 QP 的新鲜度判断看到稳定的主机侧流。2 ms 与示例里的 `pd_cmd_cycle_time_ms: 2` 数值相同，定时器不是同一只。

正运动学不在这只定时器里。它是同一节点的 `pin_tick`。重建源码在 `info/joint_feedback` 到达时才调用它，不在 `process_ik_request` 里调用 `forwardKinematics`。反馈由 `marvin_robot_node` 按 `pd_cmd_cycle_time_ms` 发布，示例也是 2 ms，所以末端显示常常也接近 500 Hz，那是驱动节点的另一只定时器。回给头显的末端位姿是这个 FK 的结果，经 `controller_udp` 从 UDP 9002/9003 送出，不是控制器测到的末端。

## 5. QP 按机型 250 或 500 Hz

QP 的频率是第三只定时器。`control_frequency_hz` 在机型 yaml 里：Luna 为 500，Skye 为 250。每一拍读 MJCF，按 `ik_tasks.yaml` 做加权最小二乘，约束来自速度限幅、碰撞对和质心支撑多边形，求解器是 daqp，再用 `pinocchio::integrate` 推进 `q`。输出是关节位置目标。

求解核心里 `dt` 的默认值是 0.004 s，与 Skye 的 250 Hz 一致。反编译记录的是这个默认值，没有写明 Luna 的 500 Hz 定时器在调用时是否改写它。重建代码把 `dt` 设为 `1 / control_frequency_hz`，使积分步长和发布周期相同；这是重建选择，不是已证实的原版行为。

**推断：** 这一档是 Orin 上一次完整求解的预算，不是与控制器约定的协议字段。二进制里没有注释说明为什么 Skye 低于 Luna。不能从任务规模推出这个差异：Luna 的任务更多（含肘部），权重也更高，运行频率反而更高。定时器若按 500 Hz 跑、积分仍用 0.004 s，任务误差会按 4 ms 换算成速度，积分步长仍是 4 ms。两边使用同一个周期，这条换算才和发布节拍一致。

## 6. SDK 与控制器 1 kHz

控制器的 1 kHz 只属于 `libGentoSDK.so` 的 `CallBackFunc`。`FX_L1_System_Link` 打开 3721–3727 之后启动它，周期 1 ms，每拍依次 `DoBeat`、`DoSend`、`DoRecv`。1 kHz 就是 1 / 0.001 s。头文件把实时帧 `ROBOT_RT` 标成 1000 Hz。3721 每毫秒交换一帧实时指令和 `ROBOT_RT`。断链计数用同一节拍：收到一帧合法实时包置为 100，每毫秒减 1，减到 0 即断开，也就是 100 ms。EtherCAT 主站在控制器里，主机不组从站帧。

这只定时器不读 `control_frequency_hz`，也不跟着 `pd_cmd_cycle_time_ms` 变。主机侧示例每 2 ms 才往队列放一次新的关节目标；空着的那一毫秒，3721 仍按这只 1 ms 定时器发上一帧。示例配置下 `info/joint_feedback` 为 500 Hz，那是 `marvin_robot_node` 的 wall timer 在读 SDK 缓存之后发布的频率，不是 3721 的交换频率。

**推断：** 1 kHz 保住的是关节闭环和 100 ms 断链判定。Pinocchio 求解和 JSON 解析不在这 1 ms 里。

## 7. 对接：最新一帧、超时、时间戳

**取最新一帧。** 快的一层不等慢的一层。`controller_udp` 的回调留下最近一次位姿，500 Hz 循环用这份缓存组包。`marvin_robot_node` 的订阅是 `KeepLast(1)`，回调只改目标缓存，由自己的定时器调用 `PosCmd`。示例里这个定时器是 2 ms，SDK 仍每 1 ms 在 3721 上发一帧；空着的那一毫秒，线上还是上一帧关节目标。

**超时后丢掉。** 一直拿着上一帧，源停止后就会继续跟一个已经不再更新的目标，所以每一层自己定义“还活着”。这些超时互不换算：TCP 心跳超时由 `controller_udp` 的参数决定，断了只停位姿 UDP（重建版默认 3 s，该默认值是自选，不是逆向结果）；按键 500 ms 无合法帧就当成全部松开；QP 看 IK 请求和关节反馈是否新鲜（重建版里 IK 请求超时默认 0.2 s，同样是自选）；SDK 断链看的是 3721 上 100 ms 内有没有合法 `ROBOT_RT`，不看 3720 上 200 ms 一次的 `FXBEAT`。含监督面在内的断连表在 [系统总览第 5 节](../SYSTEM.md)。

线上的时间戳停在产生它的那一跳，下一跳不拿它做对齐。头显链路上用来算 RTT 的是 TCP 心跳 body 里那 8 字节大端 double；帧尾还可以带一个可省略的小端毫秒时间戳，用来判定帧边界。重建源码里，位姿进 ROS 时 `controller_udp` 写的是自己的 `now()`，`IKRequest` 再盖一次 `now()`；这两处覆盖没有从交付二进制里单独核对。`marvin_robot_node` 在 `check_cmd_timestamp` 为真时（默认真），会把比现在早 0.1 s 以上的关节指令静默丢掉。这只回答“这条 ROS 消息是不是太旧”，用的是主机上的 ROS 时间，不携带头显的采集时刻，也不进 3721 的帧格式。

**推断：** 四档分开，是因为头显提供新的人体测量，500 Hz 把缓存位姿重发成主机侧稳定的任务流，QP 的频率是 Orin 上一次完整求解的预算，1 kHz 保住关节闭环和 100 ms 断链判定。
