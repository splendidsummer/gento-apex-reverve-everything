# ROS 图

日期：2026-11-12。话题和服务来自各节点的逆向记录和重建源码里的发布、订阅声明。桥内部的周期和单位换算见 [ROS 桥](ROS_BRIDGE.md)。头显报文本身见 [头显](HEADSET.md)。

下面的名字都在命名空间 `tj` 下。图和表里省略前缀，线上的全名是 `/tj/control/...`、`/tj/info/...`。`apex_backend` 推给 UI 之前会去掉这个前缀。

这些节点都在机器人主机的 ROS 2 图里。`controller_udp` 的 controller 是头显手柄，不是运动控制器 `6.6.7.190`。唯一加载 `libGentoSDK.so` 的进程是 `marvin_robot_node`。

## 1. 节点

| 可执行文件 | ROS 节点名 | 类 | 做什么 |
|---|---|---|---|
| `controller_udp` | `VR_reader` | `ControllerUdpNode` | 头显 UDP/TCP 收成 ROS 消息，并把末端位姿送回头显 |
| `teleop_manager_v2` | `motion_node` | `Pilot_arm_node` | 500 Hz 重定向，发布 `IKRequest`，用 Pinocchio 做 FK |
| `ik_request_mux` | `ik_request_mux` | `IkRequestMuxNode` | 在 idle / teleop / vla / replay 里选一个任务空间源 |
| `qp_controller` | `qp_controller` | `QPControllerNode` | 把 `IKRequest` 解成关节指令，并执行 go_home |
| `joint_cmd_mux` | `joint_cmd_mux` | `JointCmdMuxNode` | 在 teleop / planner / user / replay 里选一个关节源，切换时混合 2 秒 |
| `marvin_robot_node` | `marvin_robot_node` | `MarvinRobotNode` | 关节指令进 SDK |
| Tool 的驱动 | 随 `tool_type` 变化 | — | 只吃扳机或手部关节指令，不进 SDK |
| `apex_backend` | 后端进程内的 rclpy 节点 | — | 把 UI、头显的 HTTP / WebSocket 转成上面的服务和少量话题 |

原版 teleop launch 创建了机器人驱动，但没有把它放进 `LaunchDescription`。`marvin_robot_node` 要单独启动。

## 2. 图

实线是会让机器人或夹爪动起来的数据。虚线是显示、门控和接管对齐。左右成对的话题画成一个节点，名字按正文并在一起。四路关节指令也画成一个节点，后缀是 `joint_cmd_A`、`joint_cmd_B`、`joint_cmd_body`、`joint_cmd_head`。服务不在这张图里，见第 7 节。`info/robot_cmd_state` 的发布者被创建了，但原版从不发布，所以没有边。

```mermaid
flowchart TB
  subgraph ext["图外的发布者"]
    VLA["VLA"]
    RIK["IK 级回放"]
    PLAN["planner"]
    USER["外部用户"]
    RQ["关节级回放"]
    ODOM["底盘里程计<br/>发布者本文未点名"]
    UI["UI<br/>经 WebSocket，不是 ROS 节点"]
  end

  subgraph entry["头显入口"]
    CU["controller_udp<br/>VR_reader"]
  end

  subgraph task["任务空间"]
    TM["teleop_manager_v2<br/>motion_node"]
    IKM["ik_request_mux"]
    QP["qp_controller"]
  end

  subgraph joint["关节空间与驱动"]
    JCM["joint_cmd_mux"]
    MRN["marvin_robot_node"]
  end

  subgraph side["旁路"]
    BE["apex_backend<br/>rclpy"]
    TOOL["Tool 节点<br/>随 tool_type 变化"]
  end

  CU --> BODY["control/vr_body"]
  CU --> POSE["control/target_poseL / R"]
  CU --> EN["control/enableL / R"]
  BODY --> TM
  POSE --> TM
  EN -.-> TM

  CU --> ELB["control/Elbow_left / right"]
  CU --> JOY["control/vr_joy_L / R"]
  CU --> BTN["control/buttonX / Y / A / B"]
  CU --> MARK["control/vr_body_markers"]

  CU --> GRI["control/gripperValueL / R"]
  GRI --> TOOL

  CU -.-> VRC["info/vr_connected"]
  VRC -.-> TM
  VRC -.-> QP
  VRC -.-> BE

  BE -.-> FOOT["control/footkey"]
  FOOT -.-> CU

  TM --> IKV["control/ik_request/vr"]
  VLA --> IKA["control/ik_request/vla"]
  RIK --> IKR["control/ik_request/replay"]
  IKV --> IKM
  IKA --> IKM
  IKR --> IKM
  IKM --> IK["control/ik_request"]
  IK --> QP

  IKM -.-> IAS["info/ik_request_mux/active_source"]
  IAS -.-> CU
  IAS -.-> TM
  IKM -.-> ISEL["info/ik_request_mux/selection"]

  TM -.-> MODE["info/teleop_motion_mode"]
  TM -.-> BMODE["info/body_pose_mode"]
  CU -.-> EEF["info/eef_left / right"]
  TM -.-> EEF
  TM -.-> TEEF["info/teleop_eef_left / right"]
  TEEF -.-> CU

  QP --> QPC["control/qp_controller/<br/>joint_cmd_A B body head"]
  PLAN --> PLN["control/plan/<br/>joint_cmd_A B body head"]
  USER --> USR["control/user/<br/>joint_cmd_A B body head"]
  RQ --> RQC["control/replay/<br/>joint_cmd_A B body head"]
  QPC --> JCM
  PLN --> JCM
  USR --> JCM
  RQC --> JCM
  JCM --> JC["control/<br/>joint_cmd_A B body head"]
  JC --> MRN

  JCM -.-> LAT["info/joint_cmd_mux/latest_joint_cmd"]
  JCM -.-> SEED["info/joint_cmd_mux/switch_seed_joint_cmd"]
  JCM -.-> JAS["info/joint_cmd_mux/active_source"]
  LAT -.-> QP
  SEED -.-> QP

  ODOM -.-> ODT["info/base_local_odom"]
  ODT -.-> QP
  QP -.-> BCE["info/base_closure_error"]

  MRN -.-> JF["info/joint_feedback"]
  JF -.-> TM
  JF -.-> QP
  JF -.-> JCM
  MRN -.-> RS["info/robot_state"]
  RS -.-> QP
  RS -.-> BE
  MRN -.-> JS["joint_states"]
  JS -.-> BE
  BE -.-> UI

  MRN -.-> IMU["info/imu0"]
  MRN -.-> CCP["info/controller_cmd_pos_A / B"]
  MRN -.-> TEMP["info/joint_temperatures"]
  MRN -.-> RINFO["info/robot_info"]
  MRN -.-> CPOS["info/cmd_pos_A / B / body / head<br/>仅调试开关"]

  TOOL -.-> GFB["info/gripper_feedback_L / R"]
  TOOL -.-> GERR["info/gripper_feedback_L_err / R_err"]
  TOOL -.-> GST["info/gripper_state_L / R<br/>只有 ZY"]
  FK2["control/footkey2<br/>发布者本文未点名"] -.-> TOOL
```

关节指令在进 `marvin_robot_node` 之前经过两级选择。`ik_request_mux` 选的是笛卡尔目标，`joint_cmd_mux` 选的是已经算好的关节目标。回放可以走其中任何一级，两条路的门不一样。idle 没有输入话题。每一路关节源都要凑齐四条 `joint_cmd_*`，mux 才认为这个源完整。

`Elbow_*`、摇杆、四个按键、`vr_body_markers`、mux 的 `selection`、两个 mode 话题、`imu0`、温度、`robot_info`、调试用的 `cmd_pos_*`、以及夹爪反馈，图上有发布者，本文没有记下另一个订阅它们的节点。`apex_backend` 默认白名单转给 UI 的只有 `joint_states`、`info/robot_state`、`info/vr_connected`。二代 Wuji 的使能是服务 `hand_left2/set_enabled`，不在这张话题图上。

## 3. 从头显进来的话题

发布者是 `controller_udp`，除非另注。

| 话题 | 类型 | 谁用 | 内容 |
|---|---|---|---|
| `control/vr_body` | `marvin_msgs/VrBody` | `teleop_manager_v2` | 全身骨架 |
| `control/target_poseL` / `R` | `geometry_msgs/PoseStamped` | `teleop_manager_v2` | 左右手柄位姿 |
| `control/Elbow_left` / `right` | `geometry_msgs/PoseStamped` | 重定向 | 左右肘 |
| `control/enableL` / `R` | `std_msgs/Bool` | `teleop_manager_v2` | 该手是否参与遥操。位置全零时关掉 |
| `control/gripperValueL` / `R` | `std_msgs/Float32` | Tool | 扳机。0 松开，1 按下。不进关节链 |
| `control/vr_joy_L` / `R` | `sensor_msgs/Joy` | — | 摇杆 |
| `control/buttonX` / `Y` / `A` / `B` | `std_msgs/Bool` | — | `PICO9` 里只取这四个键 |
| `control/vr_body_markers` | `visualization_msgs/MarkerArray` | 调试显示 | 骨架可视化 |
| `info/vr_connected` | `std_msgs/Bool`，latched，约 100 ms | `teleop_manager_v2`、`qp_controller` | TCP 会话还在不在 |
| `info/eef_left` / `right` | `geometry_msgs/PoseStamped` | 调试 | `controller_udp` 自己的可视化副本 |

手套模式打开时，使能不看来自手柄的握持，改看 `control/footkey`（`std_msgs/Bool`）。这个话题由 `controller_udp` 订阅。后端的软件脚踏也发同一个话题，连接断开时后端补一帧 `false`。

`info/vr_connected` 断了以后，位姿话题停，四个按键话题还在。按键链路自己的超时是 500 ms，超时后四个键都变成松开。

`info/eef_left` / `right` 这个名字上有两个发布者：`controller_udp` 把它当调试输出，`teleop_manager_v2` 把它当 `base_link` 下的 FK。送回头显的那路是另一个话题，`info/teleop_eef_left` / `right`。

## 4. 任务空间

`teleop_manager_v2` 是主机上的 ROS 节点，节点名 `motion_node`，类名 `Pilot_arm_node`。它接在 `controller_udp` 后面，把人的动作换成机器人要跟踪的目标，自己不算关节角，也不加载 SDK。

这三步不在同一个函数里。缩放在 `controller_udp` 收包时做完；500 Hz 循环只做挂接和组装；正运动学跟关节反馈走，不跟这 500 Hz 走。关节角是 `qp_controller` 解出来的。

### 4.1 重定向

对照对象是 1.1.7.4 `controller_udp` 的 `retarget_per_segment` 和 `listen_udp_arm`。逐帧数字和两张图见 [附录：per_segment 逐帧对照](appendix/retarget_PER_SEGMENT.md)。公式从指令里抬出来，再拿 64 帧合成骨架和重建代码对过。这个 aarch64 进程没有跑起来。`human_scale_table` 仍是按段给的比例（Luna 的 yaml 里手约 1.27、肘约 1.49）。只缩放位置。

没有骨盆就整段返回空。骨盆缺比例时用 1：

```text
p_robot(pelvis) = scale(pelvis) · p_human(pelvis)
```

其余段查一张静态表，表值是一串可回退的父段，用第一个「人体点和机器人点都已经有」的父段：

```text
p_robot(child) = p_robot(ref) + scale(child) · (p_human(child) − p_human(ref))
```

| 段 | 回退顺序 |
| --- | --- |
| 躯干 | 骨盆 |
| 头 | 躯干，骨盆 |
| 肩 | 躯干，骨盆 |
| 肘 | 肩，躯干，骨盆 |
| 髋 | 骨盆 |
| 膝 | 髋，骨盆 |
| 脚 | 膝 |

左右各一条。手不在这张表里，身体图上的手是 `p_robot(hand) = scale(hand) · p_human(hand)`。父段都在时，除了手，和重建的单父段公式逐帧一致，64 帧最大误差是 0。父段缺失时二进制改用下一层，重建是跳过该段。

手柄在 `listen_udp_arm`。参考点不是手，是这只手一侧第一个两边都有的：肘、肩、躯干、骨盆。

```text
p' = p_robot(ref) + scale(hand) · (p − p_human(ref))
```

没有参考点时 `p' = scale(hand) · p`，缺比例则取 1。全身齐全、参考点落到肘上时，这个结果和「先按肘把手链式缩放，再贴到手上」代数相同，发出去的 `target_pose` 一致。`hand_reference` 里没有 500 ms 比较；重建代码里的超时不在这条路径上。模式不是 `per_segment` 时，整具骨架改用 `robot_height / user_height` 一个比例。

挂接不是缩放。它在 `teleop_manager_v2` 里，判断这只手的目标能不能写进请求。1.1.7.4 默认绝对模式：机器人末端和手柄位置的距离小于 `tcp_hook_thres`（0.35 m）才挂上。手任务相对躯干时，两边都先变到躯干系再量这个距离。增量模式不是默认值；挂上的那一刻记下人的手柄和机器人末端，之后目标平移是 `p_robot_anchor + (p_hand − p_vr_anchor)`，姿态是 `R_hand · R_vr_anchor⁻¹ · R_robot_anchor`。

### 4.2 组装 IKRequest

槽的填写条件和后面的求解见 [附录：从 IKRequest 到关节角](appendix/IKRequest_QP.md)。`process_ik_request` 由 2 ms 定时器调用，日志写的是 500 Hz。消息类型 `marvin_msgs/IKRequest` 有 11 个位姿和同样长度的 `available`。下标依次是左手、右手、左肘、右肘、躯干、头、骨盆、左脚、右脚、左膝、右膝。`header.frame_id` 是 tracking 系。

先过门：关节反馈还新鲜、需要时头显仍连接、IK mux 的当前源是 teleop。任一不满足就拆掉挂接，并发一帧全空的请求。

通过之后：

1. 左手挂上则写入 `left_hand_pose`，`available[0] = true`。右手用下标 1。没挂上的手保持假。绝对模式下，写进去的就是缩放后的手柄位姿。
2. 至少一只手挂上，且 `teleop_mode` 不是「仅双臂」，且全身包还新鲜：把 `vr_body` 里已经缩放过的肘、躯干、头、骨盆、脚、膝抄进对应槽。肘槽还要求这只手仍然挂着。`teleop_mode` 为 1 时这些槽一律不填，躯干和头因此不会跟着人动。
3. `joint_state` 填当前反馈的 `q`，顺序是模型里的关节名。这是种子，不是求解结果。

颈模式（`body_pose_mode = 1`）会改写头和躯干两槽：使能后把当时的人头、人躯干、机器人头、机器人躯干记成零点，之后头的目标只保留相对那次零点的旋转。标定没完成时这两个槽的 `available` 清掉。

### 4.3 正运动学

调用顺序和 tracking 变换见 [附录：正运动学](appendix/FK.md)。这是显示，不是逆解。`info/joint_feedback` 一到，就把 `q` 按躯干、头、双臂拼好，调用 Pinocchio 的 `forwardKinematics` 和 `updateFramePlacements`。末端在世界系里的位姿就是模型里该 frame 的 `oMf`：

```text
T_world_eef = FK(q)
T_track_eef = T_world_track⁻¹ · T_world_eef
```

`info/eef_left/right` 发 `T_world_eef`，坐标系 `base_link`。`info/teleop_eef_left/right` 发 `T_track_eef`。`controller_udp` 订阅后者，按 `eef_feedback_rate_hz` 经 UDP 9002/9003 画在头显上。电机真正的关节角不从这里来，而从 `marvin_robot_node` 读控制器的实时帧。

### 4.4 `qp_controller` 怎么算出关节角

求解的二次型、约束和积分见 [附录：从 IKRequest 到关节角](appendix/IKRequest_QP.md)。mux 选出的 `control/ik_request` 进 `qp_controller`。每个 `available` 为真、而且当前 `teleop_mode` 允许的槽，对上 `ik_tasks.yaml` 里的同名任务。手任务若相对躯干，目标写成躯干系下的 `T_torso⁻¹ · T_world`；其余任务用世界系目标。Skye 的 `body_height_only` 只采用躯干和骨盆目标的高度，姿态留在使能时刻。

求解核心每个周期求关节速度 `v`，再积分。反编译看到的积分是 `pinocchio::integrate(q, v · dt)`，`dt = 0.004`。失败则把上一拍速度清零，不推进 `q`。下面把误差写成二次型的方式来自重建：头文件和 `step` 的结构是观察，`H`、`g` 的逐项拼装没有逐行对上原二进制。

帧任务先把位姿误差换成这一拍希望的速度。位置是目标点减当前点再除以 `dt`。姿态取 `R_current⁻¹ R_target` 的旋转向量，变到世界系后再除以 `dt`。雅可比 `J` 用 Pinocchio 的 `LOCAL_WORLD_ALIGNED`；相对任务再减去根帧的雅可比。权重 `W` 是 yaml 里位置代价、姿态代价的平方，做成对角阵：

```text
minimize  ½ vᵀ H v + gᵀ v
H += Jᵀ W J
g -= Jᵀ W v_desired
```

同一条 `H` 上还有阻尼、贴向标称姿态、以及让 `v` 接近上一拍的平滑项。动能项会再加一份质量矩阵。约束写成 `a·v + c ≥ 0`，交给 daqp：

| 约束 | 来源 |
|---|---|
| 关节速度上下限 | `velocity_limits.json`。`teleop_mode` 把冻结那段的上下限都写成 0 |
| 位置限位 | `(q_limit − q) / dt`，避免这一拍就走出 MJCF 限位 |
| 碰撞 | 距离小于 0.15 m 的碰撞对。沿最近点法向，要求下一拍距离仍不小于 0.005 m |
| 质心支撑多边形 | 质心在水平面的投影留在多边形内。`zmp` 模式再用车—桌模型约束零力矩点 |

解出 `v` 之后积分得到的 `q`，拆成 `control/qp_controller/joint_cmd_A/B/body/head`。`joint_cmd_body` 里升降在前。这四路还要等 `joint_cmd_mux` 选中 teleop 源，才会进 `marvin_robot_node`。

服务 `control/set_teleop_motion_mode` 的入口在 `teleop_manager_v2`：0 全身、1 仅双臂、2 双臂加头、3 双臂加躯干。它决定第 4.2 节哪些槽会填上。把对应关节速度锁成 0 的是本节的速度约束，不是这个服务自己。

| 话题 | 类型 | 发布 | 订阅 | 内容 |
|---|---|---|---|---|
| `control/ik_request/vr` | `marvin_msgs/IKRequest` | `teleop_manager_v2`，500 Hz | `ik_request_mux` 的 teleop 源 | 11 个槽：双手、双肘、躯干、头、骨盆、双足、双膝。没数据的槽 `available` 为假 |
| `control/ik_request/vla` | `marvin_msgs/IKRequest` | 外部 VLA | mux 的 vla 源 | 与上同型 |
| `control/ik_request/replay` | `marvin_msgs/IKRequest` | 回放 | mux 的 replay 源 | 与上同型 |
| `control/ik_request` | `marvin_msgs/IKRequest` | `ik_request_mux` | `qp_controller` | 当前选中的那一路 |
| `info/ik_request_mux/active_source` | `std_msgs/Int32` | mux | `controller_udp`、`teleop_manager_v2` | 0 idle，1 teleop，2 vla，3 replay |
| `info/ik_request_mux/selection` | — | mux | — | 同一次选择的另一路状态 |

正运动学的两路输出：

| 话题 | 类型 | 坐标系 |
|---|---|---|
| `info/eef_left` / `right` | `geometry_msgs/PoseStamped` | `base_link` |
| `info/teleop_eef_left` / `right` | `geometry_msgs/PoseStamped` | tracking 系。`controller_udp` 订阅后，经 UDP 9002/9003 发给头显 |

`info/teleop_motion_mode`、`info/body_pose_mode` 由 `teleop_manager_v2` 以 latched 的 `std_msgs/Int32` 发布，对应下面两档服务的当前值。

## 5. 关节空间

四路话题的后缀固定，前缀表示源。

| 后缀 | 类型 | 内容 |
|---|---|---|
| `joint_cmd_A` | `marvin_msgs/JointcmdArm` | 左臂 7 维，弧度 |
| `joint_cmd_B` | `marvin_msgs/JointcmdArm` | 右臂 7 维，弧度 |
| `joint_cmd_body` | `marvin_msgs/JointcmdBody` | 前 `lift_n` 维是升降（米），后面是躯干 |
| `joint_cmd_head` | `marvin_msgs/JointcmdHead` | 前 `head_n` 维。进 SDK 前交换前两轴 |

| 前缀 | 谁发布 | 谁订阅 |
|---|---|---|
| `control/qp_controller` | `qp_controller` | `joint_cmd_mux` 的 teleop 源 |
| `control/plan` | planner | mux 的 planner 源 |
| `control/user` | 外部用户 | mux 的 user 源 |
| `control/replay` | 关节级回放 | mux 的 replay 源 |
| `control` | `joint_cmd_mux` | `marvin_robot_node` |

`marvin_robot_node` 的订阅 QoS 是 `KeepLast(1)`、best_effort、volatile。mux 若用 reliable，指令到不了驱动，而且没有应用层报错。时间戳比现在早 0.1 秒以上的指令会被静默丢掉（`check_cmd_timestamp` 默认为真）。`mode_ok` 为假时也丢掉。

mux 另发三路供 QP 对齐，不进驱动：

| 话题 | 类型 | 频率 | 用途 |
|---|---|---|---|
| `info/joint_cmd_mux/latest_joint_cmd` | `sensor_msgs/JointState` | 50 Hz | QP 接管时把内部 `q` 对齐到正在执行的指令 |
| `info/joint_cmd_mux/switch_seed_joint_cmd` | `sensor_msgs/JointState` | 切换时 | 没有旧指令时的种子 |
| `info/joint_cmd_mux/active_source` | `std_msgs/Int32`，latched | 变化时 | 当前关节源 |

QP 还订阅 `info/base_local_odom`（Luna 默认开底盘闭环），误差发到 `info/base_closure_error`。

## 6. 从驱动返回的话题

发布者是 `marvin_robot_node`。控制周期由 `pd_cmd_cycle_time_ms` 决定，示例配置是 2 ms。

| 话题 | 类型 | 节奏 | 谁用 |
|---|---|---|---|
| `info/joint_feedback` | `marvin_msgs/Jointfeedback`，SensorData | 每周期 | `teleop_manager_v2`、`qp_controller`、mux 的混合 |
| `info/robot_state` | `std_msgs/Int16MultiArray` | 每 5 周期 | QP 的可动门控，以及 UI |
| `joint_states` | `sensor_msgs/JointState` | 每 5 周期 | UI 的 3D 模型 |
| `info/imu0` | `sensor_msgs/Imu`，SensorData | 每周期 | 角速度已换成弧度每秒；线加速度单位未知；姿态四元数填 0 |
| `info/controller_cmd_pos_A` / `_B` | `marvin_msgs/JointcmdArm`，SensorData | 每周期 | 控制器实际在执行的指令，不是上游刚发的目标 |
| `info/joint_temperatures` | `marvin_msgs/JointTemperatures` | 1 Hz | 温度 |
| `info/robot_info` | `marvin_msgs/RobotInfo` | 默认 5 秒 | 机型字符串 |
| `info/cmd_pos_A` / `_B` / `_body` / `_head` | 与关节指令同型 | 仅调试开关打开 | 节点自己的目标缓存 |
| `info/robot_cmd_state` | `std_msgs/Int16MultiArray` | 原版创建了发布者但从不发布 | — |

`info/robot_state` 的 6 个数是左臂、右臂、头、躯干、升降、保留。未 ready 时全是 −1。编码是实时帧的原始码：0 空闲、1 位置、2 力矩/PD、3 协作释放。QP 用下标 3 和 4 看躯干和升降。驱动自己的 `mode_ok` 只检查左臂、躯干、升降，不检查右臂和头。

`joint_states` 的顺序是左臂 7、右臂 7、升降、躯干、头。和 `info/robot_state` 的下标不是同一套。

UI 经后端白名单实际能看到的，默认只有 `joint_states`、`info/robot_state`、`info/vr_connected`。`info/gripper_feedback_L/R` 不在默认白名单里。

## 7. 控制服务

这些服务改的是不同一层的状态。调用一个不会自动完成后面的步骤。

| 服务 | 类型 | 在哪个节点 | 取值 | 作用 |
|---|---|---|---|---|
| `control/set_ready` | `std_srvs/Trigger` | `marvin_robot_node` | 无 | 把关节目标对齐到当前反馈，`ready = true`。没有服务能把它置回 false |
| `control/set_mode` | `marvin_msgs/Int` | `marvin_robot_node` | 0 空闲，1 位置，3 PD。2 不使用 | 按部件切换控制器状态。成功时 `error_code` 仍是 −1，要看 `success` |
| `control/clear_fault` | `std_srvs/Trigger` | `marvin_robot_node` | 无 | 对每个启用部件清错，每部等待 100 ms |
| `control/get_faults` | `marvin_msgs/GetRobotFaults` | `marvin_robot_node` | 无 | 读部件状态和伺服错误码 |
| `control/go_home` | `std_srvs/Trigger` | `qp_controller` | 无 | 把 QP 的 `q` 拉回 MJCF home。不是驱动节点上的服务 |
| `control/set_teleop_motion_mode` | `marvin_msgs/Int` | `teleop_manager_v2` | 0 全身，1 仅双臂，2 双臂加头，3 双臂加躯干 | QP 把对应 DoF 段的速度锁零 |
| `control/set_body_pose_mode` | `marvin_msgs/Int` | `teleop_manager_v2` | 见 `info/body_pose_mode` | 躯干位姿模式 |
| `control/ik_request_mux/select` | `marvin_msgs/Int` | `ik_request_mux` | 0 idle，1 teleop，2 vla，3 replay | 切换任务源。切换时发一帧禁用请求并清缓存 |
| `control/set_ik_input` | `marvin_msgs/Int` | `ik_request_mux` | 与 select 相同 | 同一件事的第二个入口 |
| `control/ik_request_mux/session` | `marvin_msgs/JsonCommand` | `ik_request_mux` | JSON，带 owner 和 epoch | 程序化来源抢占、释放租约 |
| `control/joint_cmd_mux/select` | `marvin_msgs/Int` | `joint_cmd_mux` | −1 idle，0 teleop，1 planner，2 user，3 replay | 切换关节源，混合 2 秒 |
| `control/set_input` | `marvin_msgs/Int` | `joint_cmd_mux` | 比 select 的编号大 1 | 兼容入口。launch 注释写明 devel 编号比原生大 1 |
| `control/reset_grippers` | `std_srvs/Trigger` | 统一夹爪节点 | 无 | 复位或张开。一代、二代 Wuji 不实现这组接口 |

从静止到跟随，服务顺序是：`set_ready`，然后 `set_mode` 且 `data = 1`，头显连上，再 `go_home`，然后断开再重连一次，双手进入 0.35 m 后才挂接。这是 teleop 源。`go_home` 完成之前 QP 不输出跟随指令；完成后 teleop 还要求一次新的断开和重新使能。vla 和 IK 级 replay 用同一路 `control/ik_request` 进 QP，不经过头显挂接。关节级 replay 走 `control/replay`，不经过 QP。

UI 不直接调用这些服务。它打 `apex_backend` 的 HTTP，或在 `/ws/v1/teleop/control` 上发字符串模式（`full_body`、`arms_only`、`arms_head`、`arms_body`）。后端再转成上表里的服务。HTTP 里的整数和 ROS 服务的整数不要并排当成同一个编号。

## 8. 夹爪旁路

统一夹爪口只有 DM、ZY、ZY RS485 完整实现。XHAND 只订阅 `gripperValue`，反馈用别的话题。一代 Wuji 收 20 关节 `JointState`，不收 `gripperValue`。

| 话题或服务 | 类型 | 方向 |
|---|---|---|
| `control/gripperValueL` / `R` | `std_msgs/Float32` | `controller_udp` → 夹爪节点 |
| `info/gripper_feedback_L` / `R` | `std_msgs/Float32MultiArray` | 夹爪节点 → 显示。字段随驱动变化 |
| `info/gripper_feedback_L_err` / `R_err` | `std_msgs/Int32MultiArray` | 错误码 |
| `info/gripper_state_L` / `R` | — | 只有 ZY 额外发布 |
| `control/reset_grippers` | `std_srvs/Trigger` | 复位 |

二代 Wuji 用 `control/footkey2`（`std_msgs/Int32`）选模式：0 待机、1 遥操、2 回 home、3 用户、4 回放。使能是单独的服务 `hand_left2/set_enabled`，不是 `set_ready`。
