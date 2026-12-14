# 运动

日期：2026-11-12。节点顺序和门控见 [控制链](../architectures/CONTROL_PATH.md)，话题与服务见 [ROS 图](../architectures/ROS.md)，单位换算见 [ROS 桥](../architectures/ROS_BRIDGE.md)。实现落在 [`src/teleop`](../../src/teleop)、[`src/ros`](../../src/ros)、[`src/sdk`](../../src/sdk)。

运动设计要解决的问题是：头显给出的是人体和手柄的位姿，控制器要的是各部件的关节目标，中间还要允许遥操、规划、回放、外部用户轮流提供目标，而且切换时机器人不能跳变。

## 1. 求解放在主机，闭环放在控制器

头显大约每 11 ms 送来一帧新位姿。`teleop_manager_v2` 以 500 Hz 用最近一帧做重定向和挂接判断，发布 `IKRequest`，并用 Pinocchio 做正运动学。正运动学的结果送回头显做显示，不是控制器测到的末端位姿。

`qp_controller` 读 MJCF，按任务文件做加权最小二乘，约束来自速度限幅、碰撞对和质心支撑多边形，用 daqp 求关节速度，再积分成关节位置。Luna 的发布频率是 500 Hz，Skye 是 250 Hz。失败时清掉上一帧速度，不把上一次的速度继续积下去。

SDK 在 `Link` 之后以 1 ms 为节拍和控制器交换实时帧。控制器自己把位置或 PD 目标写进 EtherCAT 的过程数据。主机不组从站帧。

**推断：** 这四档速率分开，是因为每一档更新的量不同。头显提供新的人体测量；500 Hz 是主机上稳定的任务流，其中多数拍只是重发缓存位姿；QP 的频率是 Orin 上一次完整求解的预算；1 kHz 保住的是关节闭环和 100 ms 断链判定。各层不共享时钟，对接时取最新一帧，或超时后丢弃。展开见 [四档速率](../architectures/appendix/RATES.md)。

## 2. 两级选择，因为有两种目标

系统里同时存在两种“让机器人动”的输入。

- **任务空间。** 遥操、VLA、任务级回放送来的是手、肘、躯干、头这些目标位姿。`ik_request_mux` 从 idle / teleop / vla / replay 里选一路，输出给 QP。切换时发一帧禁用请求并清缓存，避免 QP 沿用上一个源的目标。程序化来源还可以用带 owner 和 epoch 的租约抢占，避免两个客户端同时认为自己持有遥操。
- **关节空间。** QP、规划器、外部用户、关节级回放送来的已经是关节目标。`joint_cmd_mux` 从中选一路，交给 `marvin_robot_node`。切换时做 2 秒混合，避免关节目标阶跃。QP 接管时用 mux 以 50 Hz 发布的“当前正在执行的指令”对齐自己的积分状态，而不是对齐到模型 home。

因此回放有两种进法：在任务空间替换目标，仍由 QP 求解；或在关节空间替换 QP 的输出。两条路的门不同，设计上是两个入口。

```mermaid
flowchart TD
  VR["头显位姿"] --> TM["teleop_manager_v2"]
  VLA["VLA"] --> IKM["ik_request_mux"]
  RIK["任务级回放"] --> IKM
  TM --> IKM
  IKM --> QP["qp_controller"]
  QP --> JCM["joint_cmd_mux"]
  PLAN["规划器"] --> JCM
  USER["外部用户"] --> JCM
  RQ["关节级回放"] --> JCM
  JCM --> MRN["marvin_robot_node"]
```

## 3. 五道闸

下面五件事同时成立，关节指令才会到达电机。任何一道断开，上游话题可以继续发，机器人不动。它们是五道分开的闸。

| 闸 | 谁握住 | 打开的含义 |
|---|---|---|
| SDK 控制权 | `marvin_robot_node` 对控制器 `Link` | 这条链路是控制器当前唯一的客户端 |
| 驱动就绪与模式 | `set_ready` 然后 `set_mode` | 指令目标已经对齐到当前反馈，部件处于可下发的模式 |
| 任务源与关节源 | 两个 mux | 这一拍选中的是遥操，而不是 idle、规划或回放 |
| QP 接管 | `qp_controller` | 反馈新鲜、机器人可动、头显连着、上电后的 `go_home` 已完成并重新使能 |
| 实时心跳 | SDK 看 3721 上的 `ROBOT_RT` | 100 ms 内收到合法实时帧。200 ms 一次的 `FXBEAT` 是另一条心跳，不断链判定 |

UI 上的“启动机器人”通常只推动其中一道。头显上的使能、QP 的接管、mux 的选源、SDK 的控制权各自独立。

## 4. 从静止到跟随

冒烟测试按原版日志顺序走通的步骤是一条设计好的顺序，不是同一次点击的副作用。

1. 先启动 `marvin_robot_node`，再启动遥操图。原版遥操 launch 创建了驱动，但没有把它放进启动描述，驱动要单独起来。
2. `control/set_ready`，然后 `control/set_mode` 且参数为位置模式。ready 把指令目标对齐到当前反馈，避免第一帧跳变。没有服务把 ready 置回 false。
3. 头显建立 TCP 会话。没有会话时，机器人不处理位姿 UDP。按键链路在会话断开后仍然保持。
4. `control/go_home`。这个服务在 `qp_controller` 上，把求解器里的关节位置拉回 MJCF home。它不在驱动节点上。完成之前，QP 不输出跟随指令。
5. 断开再重连。go_home 完成后要求一次新的解除使能和重新使能，遥操才允许接管。
6. 双手进入 0.35 m 后挂接。1.1.7.4 各机型默认绝对挂接。挂接之后，这一只手的目标才进入有效的 `IKRequest`。

第 2 步改变驱动层模式，第 4、5 步改变 QP 的接管状态，第 6 步改变手部目标是否有效。

`teleop_mode` 是另一道部位闸：0 全身、1 仅双臂、2 双臂加头、3 双臂加躯干。QP 把对应自由度段的速度锁成零。能这样锁，是因为模型的自由度顺序是连续的一段躯干、一段头、然后双臂。改这个顺序，冻结逻辑要跟着改。

## 5. 进入 SDK 之前的合同

遥操层发给 `marvin_robot_node` 的是弧度，升降是米。话题是左右臂、躯干、头四路。躯干数组里升降在前。订阅方的 QoS 是保留最后一条、best effort、volatile。上游若改成 reliable，指令到不了驱动，而且没有应用层报错。

节点内部再做三件只有它知道的事：

- 关节角乘 `57.29577951308232` 变成度。升降乘 1000 后下发（**推断**为米到毫米）。换算在节点里，不在 SDK 里。
- 头部下发和读回都交换前两轴，顺序是 `[h1, h0, h2]`。
- 双臂和躯干先问 API 状态。返回 11（API 层的 PD）时走 PD 接口，否则走位置接口。升降和头总是走位置接口。

发布给遥操和界面的 `info/robot_state` 用的是实时帧里的另一套编码：0 空闲、1 位置、2 力矩/PD、3 协作释放。两套数不能并排当成同一个枚举。yaml 里“可动模式包含 2”指的是实时帧的力矩/PD，不是 API 层的 11。

100 ms 收不到合法实时帧，SDK 判定断链。交付版节点在反馈失败时仍可能按上一周期的目标下发；停发是重建版加的，不属于 1.1.7.4 的交付行为。

## 6. 机型是数据

同一套节点服务 Luna 和 Skye。差别写在 yaml、MJCF 和 launch 里：广义坐标维度、QP 频率、有没有升降、手和肘的缩放、哪些部件允许哪种模式。读“这台机器人长什么样”时，以 QP 的 MJCF 和 ros_control yaml 为准。

| 机型 | 广义坐标 | QP 频率 | 结构要点 |
|---|---|---|---|
| Luna V2 / V3 | 22 | 500 Hz | 双臂 + 头 2 + 躯干 6，无升降 |
| Skye V1 / V2 920 | 19 | 250 Hz | 升降 1 + 腰 2 + 头 2 + 双臂 14 |

人体段到机器人 frame 的具体变换、QP 目标函数的逐行拼装、底盘闭环的系数，重建时带有推断。交付系统的数据流不受这些未还原公式影响：节点顺序、话题名和门控条件是从二进制里读到的。

## 7. 这一章对应的源码

重建源码可以编译，门控和单位换算与上面的合同对齐。标了重建差异的行为以 [边界第 6 节](05-invariants.md) 为准，不以 `.cpp` 里多出来的检查为准。

| 这一拍做什么 | 打开 |
|---|---|
| 收头显、发布位姿和扳机 | [`controller_udp_node.cpp`](../../src/teleop/src/marvin_teleop/src/controller_udp_node.cpp)、[`rtudp_receiver.cpp`](../../src/teleop/src/marvin_teleop/src/rtudp_receiver.cpp) |
| 重定向、挂接、FK、`IKRequest` | [`IK_node.cpp`](../../src/teleop/src/marvin_teleop/src/IK_node.cpp) |
| 机型把绝对挂接和可动关节表注入节点 | [`launch_config.py`](../../src/teleop/src/marvin_teleop/marvin_teleop/launch_config.py)、[`teleop_luna_v3_680.launch.py`](../../src/teleop/src/marvin_teleop/launch/teleop_luna_v3_680.launch.py) |
| 任务空间四选一 | [`ik_request_mux_node.cpp`](../../src/teleop/src/marvin_qp_controller/src/ik_request_mux_node.cpp) |
| 加权最小二乘 | [`qp_controller_core.cpp`](../../src/teleop/src/marvin_qp_controller/src/qp_controller_core.cpp)、[`third_party/daqp`](../../src/teleop/src/marvin_qp_controller/third_party/daqp) |
| `go_home`、接管、部位冻结 | [`qp_controller_ros2_wrapper.cpp`](../../src/teleop/src/marvin_qp_controller/src/qp_controller_ros2_wrapper.cpp) |
| 任务定义和 QP 频率 | [`config/luna_v3_680/`](../../src/teleop/src/marvin_qp_controller/config/luna_v3_680)、[`config/skye_v2_920/`](../../src/teleop/src/marvin_qp_controller/config/skye_v2_920) |
| 关节空间四选一 | [`joint_cmd_mux_node.cpp`](../../src/teleop/src/marvin_qp_controller/src/joint_cmd_mux_node.cpp) |
| 弧度换度、调用 SDK | [`marvin_robot_node.cpp`](../../src/ros/src/marvin_ros_control/src/marvin_robot_node.cpp)、[`marvin_robot.cpp`](../../src/ros/src/marvin_ros_control/src/marvin_robot.cpp) |
| 控制器 IP 和部件启用 | [`robot_param_luna_v3_680.yaml`](../../src/ros/src/marvin_ros_control/config/robot_param_luna_v3_680.yaml) |
| `FX_L1_*` 声明和实时帧 | [`L1Robot.h`](../../src/sdk/root/usr/local/include/gentosdk/L1Robot/L1Robot.h)、[`L0Control/`](../../src/sdk/root/usr/local/include/gentosdk/L0Control) |

底盘模式的服务定义在 [`src/teleop/src/move/`](../../src/teleop/src/move)，闭环补偿写在 QP 的 ROS 包装里。SDK 的运动学头文件在 [`src/sdk/.../Kinematics/`](../../src/sdk/root/usr/local/include/gentosdk/Kinematics)，这条链不包含它们。
