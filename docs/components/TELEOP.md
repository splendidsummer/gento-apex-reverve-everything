# 遥操层设计

日期：2026-11-12。节点级参数和函数地址见 [TELEOP.md](../REVERSE_ENGINEERING/TELEOP.md) 与 [`src/teleop/README.md`](../../src/teleop/README.md)。链路上的顺序见 [控制链](CONTROL_PATH.md)。

遥操层是 Core 里的五个 ROS 节点。它们都在命名空间 `tj` 下，都不链接 SDK。每个节点只拥有一种变换。

| 节点 | 进程内的类 | 拥有的变换 |
|---|---|---|
| `controller_udp` | `ControllerUdpNode`，ROS 名 `VR_reader` | 头显报文 ↔ ROS 消息 |
| `teleop_manager_v2` | `Pilot_arm_node`，ROS 名 `motion_node` | 人体/手柄位姿 → `IKRequest`，以及 FK |
| `ik_request_mux` | `IkRequestMuxNode` | 任务空间源选择 |
| `qp_controller` | `QPControllerNode` + `QpControllerCore` | `IKRequest` → 关节目标 |
| `joint_cmd_mux` | `JointCmdMuxNode` | 关节空间源选择与切换混合 |

构建机路径从日志字符串里可见：`/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/`。`teleop_manager_v2` 对应源文件名 `IK_node.cpp`。

## 1. `controller_udp`：协议终点，不是跟踪器

这个节点是头显协议在机器人侧的唯一终点。它按链路拆线程：左手柄、右手柄、全身、发现、TCP 各自一个套接字线程。它不做逆解。

三条输入的职责是分开的：

| 链路 | 端口 | 节点拿它做什么 |
|---|---|---|
| UDP JSON | 9000 / 9001 / 9004 | 手柄与全身位姿，发布 `control/target_poseL/R`、`control/vr_body`、使能和扳机 |
| TCP | 9010 | 会话。断开时只停位姿流，日志写明按键链路保持 |
| `PICO9` | 9870 / 9871 | 只取 X/Y/A/B 四个按键。帧里的 9 个点位和 8 个模拟量在机器人侧不用 |

位置全为零时关闭遥操使能。位置超出阈值会被夹紧。`vr_connected` 用 latched QoS，每 100 ms 发布一次，QP 的门控订阅它。

末端回传是显示闭环：订阅 `teleop_manager_v2` 的 FK（`info/teleop_eef_left/right`），按 `eef_feedback_rate_hz` 限速，从 `tracking_base_link` 变到 `base_link` 后发给头显。

发现线程听的是 UDP 8888 广播，不是头显实际使用的组播。见 [头显](HEADSET.md)。

## 2. `teleop_manager_v2`：重定向与挂接

500 Hz 循环 `process_ik_request` 做三件事：

1. 用 Pinocchio 加载 MJCF，做 FK，发布两套末端：`info/eef_*` 在 `base_link`，`info/teleop_eef_*` 在 tracking 系。
2. 把人体或手柄位姿重定向成机器人目标。重建实现按 per_segment 链式缩放，以骨盆为根。这条公式是推断，不是逐行还原。
3. 判断手是否挂接。绝对模式用 `tcp_hook_thres`（0.35 m）；增量模式在挂接时取锚点。1.1.7.4 各机型默认绝对模式。挂接之后才把目标写进发往 `control/ik_request/vr` 的 `IKRequest`。

机型差异从 launch 注入，不写死在节点里。`launch_config.absolute_hand_hook_parameters()` 根据 QP 任务文件决定手目标是否相对躯干。`launch_config.robot_motion_gate_parameters()` 把驱动层的可动关节和模式抄给 QP 和关节 mux。

## 3. QP：一个周期里的结构

`QpControllerCore` 是这个进程里的求解器，`QPControllerNode` 是包在外面的 ROS 包装。核心给定模型和目标就能离线 `step()`，不订阅话题，也不连接机器人。包装决定这一拍叫不叫 `step()`，并把 `q` 拆成关节指令。周期、门控、离线基准和源码落点见 [QP 控制器](QP_CONTROLLER.md)。

## 4. 两个 mux 的会话

两者都提供：

- 一个 select 服务，用于显式切源
- latched 状态话题，让后来的订阅者知道当前源
- `[control_trace]` 结构化日志

`ik_request_mux` 额外有租约：`acquire` / `release` 带 owner 和 epoch。抢占成功才改变有效源。切换动作本身会发一帧禁用 IK，让 QP 不要沿用上一个源的目标。

`joint_cmd_mux` 的切换动作是 2 秒混合。混合期间输出既不是旧源也不是新源。QP 若在混合结束后接管，用 50 Hz 的 `latest_joint_cmd` 作为种子，避免从混合结束前的内部 `q` 跳回去。

## 5. 机型怎么进入这层

同一套节点，靠 yaml、MJCF 和 launch 区分机型。遥操侧已核对的规模：

| 机型 | 广义坐标维度 | QP 频率 | 结构要点 |
|---|---|---|---|
| Luna V2 / V3 615、680、750 | 22 | 500 Hz | 双臂 + 头 2 + 躯干 6，无升降。Luna V3 的 tracking 系相对 `base_link` 有平移 |
| Skye V1 / V2 920 | 19 | 250 Hz | 升降 1 + 腰 2 + 头 2 + 双臂 14。tracking 系与 `base_link` 重合。手/肘缩放不同（V1 为 1.4/1.4，V2 920 为 1.6/1.9） |

Skye V1 的遥操管理节点仍引用 m6 的 `MvKDCfg` 和 URDF 文件名；Skye V2 920 使用自己的文件。QP 场景则各自有 MJCF。读“这台机器人长什么样”时，以 QP 的 MJCF 和 ros_control yaml 为准，不要只看 teleop 管理节点的 URDF 参数。

`teleop_mode` 能冻结的部位取决于 DoF 是连续段。Gento 模型的顺序是躯干、头、双臂，所以锁一个区间就等于锁一个部位。若以后改 DoF 顺序，冻结逻辑不能只改枚举名。

## 6. 和驱动层的合同

遥操层发到 `marvin_robot_node` 的是弧度（升降为米），话题为 `control/joint_cmd_A/B`、`control/joint_cmd_body`、`control/joint_cmd_head`。body 数组升降在前。订阅方的 QoS 是 `KeepLast(1)`、best_effort、volatile，发布方必须与之兼容。

遥操层不调用 `FX_L1_*`，也不打开 3720。它通过服务请驱动层切模式：`set_ready`、`set_mode`、`go_home`、清故障。这些服务的时序属于驱动层，见 [ROS 桥](ROS_BRIDGE.md)。
