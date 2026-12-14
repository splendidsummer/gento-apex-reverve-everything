# 附录：从 IKRequest 到关节角

日期：2026-11-12。正文见 [ROS 图 4.2](../ROS.md) 和 [4.4](../ROS.md)。这里把 `teleop_manager_v2` 组装 `IKRequest` 和 `qp_controller` 求解写成同一条流程。

```mermaid
flowchart LR
  body["vr_body 与手柄"]
  req["IKRequest"]
  mux["ik_request_mux"]
  qp["求速度 v"]
  q["integrate 得到 q"]
  cmd["joint_cmd"]
  body --> req --> mux --> qp --> q --> cmd
```

消息字段、`tcp_hook_thres: 0.35`、`ik_tasks.yaml` 和 `velocity_limits.json` 在 1.1.7.4 安装包里。组装顺序来自重建的 `IK_node.cpp`，求解来自重建的 `qp_controller_core.cpp`。两个 aarch64 进程都没有跑起来。`H`、`g` 的逐项没有逐行对过原二进制。反编译里看到的积分步长是 `0.004`。

## 1. 两条时钟

| 节点 | 周期 | 这一拍做什么 |
|---|---|---|
| `teleop_manager_v2` | 2 ms，日志写 500 Hz | 挂接，把一帧 11 槽的 `IKRequest` 发到 `control/ik_request/vr` |
| `qp_controller` | `control_frequency_hz` | 读 mux 选出的 `control/ik_request`，求 `v`，积分出 `q` |

500 Hz 是填写的节拍，不是槽的个数。2 ms 定时器每一拍都发出一整帧 `marvin_msgs/IKRequest`。这一帧里的位姿个数是消息定义固定的 11，旁边一条等长的 `bool[11] available`。下标和字段绑在一起，见第 2.3 节。

重建步长是 `1 / control_frequency_hz`。安装包里这一档是 250 Hz 或 500 Hz。250 Hz 时步长是 0.004，与反编译看到的积分步长相同。

缩放不在这条链上。身体点在 `controller_udp` 收到全身包时已经写成 `control/vr_body`，手柄在 `control/target_poseL` / `control/target_poseR`。正运动学跟 `info/joint_feedback` 走，挂接只读上一拍末端。见 [正运动学](FK.md)。

## 2. 组装 IKRequest

`Pilot_arm_node` 的 2 ms 定时器调用 `process_ik_request`。`header.frame_id` 用 `ik_request_frame`，默认 `tracking_base_link`。`available` 先全部写成假，下面的条件再改成真。

### 2.1 进组装之前的门

| 门 | 条件 |
|---|---|
| 关节反馈 | 距上一帧 `info/joint_feedback` 不超过 0.5 s |
| 头显 | `require_vr_connected_for_teleop` 为真时，`info/vr_connected` 仍为真。重建默认这项为假，launch 把它写成真 |
| mux | `require_ik_request_mux` 为真时，`info/ik_request_mux/active_source` 等于 teleop 源，默认下标 1。重建默认这项为假，launch 把它写成真 |

任一不满足：两只手的挂接拆掉。上一拍曾经发出过「至少一只手挂上」的请求时，再发一帧 11 个 `available` 都是假的消息。0.5 s 是重建源码里的常数。

### 2.2 挂接

一只手要同时满足：对应的 `control/enableL` 或 `control/enableR` 为真，而且这只手的目标在 0.3 s 内到过。0.3 s 是重建源码里的常数。已经挂上的手不再量距离，直到使能关掉、目标超时，或上面的门失败。

1.1.7.4 的 yaml 把 `use_incremental_hand_targets` 写成 false。绝对模式下，距离是请求系里的机器人末端和手柄位置之差：

```text
p_robot = T_track⁻¹ · p_eef
d = ‖p_robot − p_hand‖
```

`d < tcp_hook_thres` 才挂上。安装包里的阈值是 0.35 m。`absolute_hand_hook_relative_to_torso` 不在这些 yaml 里，重建默认左右都是 false。该项为真、躯干帧在、全身包还新鲜且躯干槽可用时，两边都先变到躯干系再取这个距离。

绝对模式下，写进手槽的就是当时的手柄位姿。增量模式不是默认值。挂上的那一刻记下人的手柄和机器人末端，之后：

```text
p' = p_robot_anchor + (p_hand − p_vr_anchor)
R' = R_hand · R_vr_anchor⁻¹ · R_robot_anchor
```

### 2.3 11 个槽

11 来自 `IKRequest.msg`：11 个位姿字段，加一条 `bool[11] available`。每一拍 11 个位置都在。`available` 先全部写成假，没挂上的手、全身包里缺的段，以及「仅双臂」模式下的身体槽，对应下标保持假。位姿字段仍占着那个位置，求解时看 `available` 才决定用不用。

`VrBody` 只有肘、躯干、头、骨盆、脚、膝这 9 个槽，没有手。手槽只看挂接。身体段要三条一起才抄：至少一只手已经挂上，`teleop_mode` 不是 1（仅双臂），`control/vr_body` 在 0.5 s 内到过。位姿从 `vr_body` 原样抄来。

后面的 `qp_controller` 用任务名对上这 11 个名字。`ik_tasks.yaml` 里没有同名任务的槽，即使 `available` 为真也不进入求解。

| 下标 | 字段 | `available` 改为真 | 求解任务名 |
|---|---|---|---|
| 0 | `left_hand_pose` | 左手已挂上 | `left_hand` |
| 1 | `right_hand_pose` | 右手已挂上 | `right_hand` |
| 2 | `left_elbow_pose` | 身体段条件成立，左手仍挂着，且 `vr_body.available[0]` | `left_elbow` |
| 3 | `right_elbow_pose` | 身体段条件成立，右手仍挂着，且 `vr_body.available[1]` | `right_elbow` |
| 4 | `torso_pose` | 身体段条件成立，且 `vr_body.available[2]` | `torso` |
| 5 | `head_pose` | 身体段条件成立，且 `vr_body.available[3]` | `head` |
| 6 | `pelvis_pose` | 身体段条件成立，且 `vr_body.available[4]` | `pelvis` |
| 7 | `left_foot_pose` | 身体段条件成立，且 `vr_body.available[5]` | `left_foot` |
| 8 | `right_foot_pose` | 身体段条件成立，且 `vr_body.available[6]` | `right_foot` |
| 9 | `left_knee_pose` | 身体段条件成立，且 `vr_body.available[7]` | `left_knee` |
| 10 | `right_knee_pose` | 身体段条件成立，且 `vr_body.available[8]` | `right_knee` |

左手没挂上时，下标 0 和 2 保持假。右手没挂上时，下标 1 和 3 保持假。`teleop_mode = 1` 时，下标 2 到 10 保持假，双手槽仍按挂接写。全身包里某个槽为假，请求里同一个身体槽也保持假。

`teleop_mode`：0 全身、1 仅双臂、2 双臂加头、3 双臂加躯干。组装这一拍里，2 和 3 仍会把身体槽写成真。模式 1 和 2 在求解时不用躯干、骨盆、脚、膝；模式 1 和 3 不用头。同时，模式 1 和 2 把身体关节速度锁成 0，模式 1 和 3 把头的速度锁成 0。

### 2.4 颈模式，以及请求里的关节角

`body_pose_mode = 1` 时，身体段填完后再改下标 4 和 5。使能后的第一帧新鲜全身包记下人头、人躯干、机器人头、机器人躯干。之后：

```text
R_head' = R_human_head · R_human_head_cal⁻¹ · R_robot_head_cal
p_head' = p_robot_head_cal
T_torso' = T_robot_torso_cal
```

标定没完成时，下标 4 和 5 改回假。两只手都松开时，这次零点作废。

请求末尾的 `joint_state` 写入当前反馈的 `q`，顺序是躯干、头、双臂。`qp_controller` 不读这个字段。求解器自己的 `q` 来自 `info/joint_feedback` 的同步，以及下面每一拍的积分。

## 3. 选出一路请求

`control/ik_request/vr`、`control/ik_request/vla`、`control/ik_request/replay` 分别进 mux 的 teleop、vla、replay。mux 把当前选中的那一路发到 `control/ik_request`。`info/ik_request_mux/active_source` 里 0 是 idle，1 是 teleop，2 是 vla，3 是 replay。idle 没有输入话题。

`qp_controller` 在自己的定时器里读 mux 的输出。源是 teleop、vla 或 replay，请求还新鲜，反馈新鲜，机器人可动，并且上电后的 `go_home` 已经完成，才调用 `QpControllerCore::step`。头显连接、`go_home` 之后的重新使能、以及手进入 0.35 m，只在 teleop 这一路上作为额外条件。第 2.1 节里「mux 源必须是 teleop」关的是 `teleop_manager_v2` 自己的组装，vla 和 replay 仍从各自的话题进 mux。重建里请求超时的参数默认是 0.2 s。这个数没有从二进制里抬出来。重建的 `ik_source_selected` 目前只放行下标 1。

求解失败时上一拍速度清零，`q` 不推进，关节指令保持上一拍。松开之后，各任务的目标锚回当前帧的位姿。

## 4. 槽怎么变成任务

任务名对上 `ik_tasks.yaml`。yaml 里没有同名任务的槽不进入求解。帧、根连杆、位置代价和姿态代价都读这份 yaml。yaml 里若有 `com` 任务，它不占这 11 个槽，代价和目标也在 yaml 里。

相对躯干的手和肘，目标写成 `T_torso⁻¹ · T_world`。其余帧任务用世界系目标。`body_height_only` 为真时，躯干和骨盆只采用目标的高度，姿态留在使能时刻。

## 5. 目标先平移到支撑原点

`support_frame_source` 为 `pelvis` 且骨盆槽可用时，取骨盆的水平位置，z 写成 0，再用 `support_frame_filter_alpha` 平滑，得到原点。来源是双脚中点时，用两脚位置的平均；`support_frame_use_z` 为假时 z 仍写成 0。双脚都可用且 `support_frame_use_yaw` 为真时，再取两脚偏航的中间值。来源是 `none` 或这项关掉时，不减原点。

每个目标先减去这个原点。偏航相对起步时刻有差值时，再绕竖直轴转过这个差值的相反数。底盘闭环生效时，还要再变到实测底盘系：`T' = T_base⁻¹ · T`。闭环用的是 `info/base_local_odom` 相对起步样本的位移，平移不超过 `base_closure_max_radius`，偏航不超过 `base_closure_max_yaw`。

## 6. 求速度

`step` 里先做正运动学、关节雅可比、帧位姿和质心。每个帧任务把位姿误差换成这一拍希望的速度：

```text
v_p = (p_target − p_current) / dt
ω   = R_current · rotvec(R_current⁻¹ R_target) / dt
```

`rotvec` 由误差四元数的转角和虚部得到。转角小于 `1e-9` 时角速度写成 0。雅可比用 Pinocchio 的 `LOCAL_WORLD_ALIGNED`。相对任务再减去根帧的雅可比：`J = J_frame − J_root`。当前位姿对相对任务是根帧下的 `T_root⁻¹ · T_frame`。

权重是 yaml 代价的平方：

```text
W = diag(c_p², c_p², c_p², c_o², c_o², c_o²)
```

质心任务只有位置。某一轴的代价是 0 时，这一轴不进代价。

求解的是：

```text
minimize  ½ vᵀ H v + gᵀ v
H += Jᵀ W J
g -= Jᵀ W v_desired
```

同一条 `H` 上还有这些对角项。前四项和动能的数是重建参数的默认值。`lm_damping` 和按关节的平滑代价来自该机型的 yaml。

| 项 | 写入 | 默认 |
|---|---|---|
| 数值阻尼 | `H` 一开始是 `qp_damping · I` | `1e-6` |
| 速度阻尼 | 对角再加 `damping_cost²` | `0.2²` |
| 贴向标称姿态 | `H` 对角加 `posture_cost²`，`g -= posture_cost² · (q_posture − q) / dt` | `0.5²` |
| 贴近上一拍速度 | 对角加 `c²`，`g -= c² · v_prev`。`c` 来自 `velocity_limits.json` 的平滑代价 | 按关节 |
| 动能 | `H += (kinetic_cost / dt²) · M`。`M` 是 CRBA 质量矩阵 | `1e-4` |
| 任务误差阻尼 | 对角再加 `lm_damping · ‖√W · e‖²`。`e` 是这一拍的位姿误差 | 该任务的 `lm_damping` |

标称姿态是上次从外部关节角同步进来的 `q`。模型里每个关节都是一维，也就是 `nq = nv` 时，才加这项。

## 7. 约束

约束写成 `a · v + c ≥ 0`，交给 daqp。单关节那几行被收成每个速度的上下界。

| 约束 | 这一拍的界 |
|---|---|
| 关节速度 | `velocity_limits.json` 里的值。冻结或按住的关节上下界都是 0 |
| 位置限位 | 上界再收成 `(q_upper − q) / dt`，下界抬成 `(q_lower − q) / dt` |
| 碰撞 | 距离小于 `collision_detection_distance`（默认 0.15 m）的碰撞对。沿最近点法向，要求下一拍距离仍不小于 `collision_minimum_distance`（默认 0.005 m） |
| 质心支撑 | 质心的水平投影留在 `com_constraint` 的多边形内。模式由 yaml 的 `mode` 决定 |

已经在多边形外时，拉回速度不超过 yaml 里的 `recovery_speed`。模式写成 `zmp` 时，再用相邻两拍质心速度差做车—桌模型，把零力矩点也留在同一多边形里。

daqp 返回失败，或速度里有非有限数时，这一拍作废。

## 8. 积分并发出关节角

成功时：

```text
q ← pinocchio::integrate(q, v · dt)
```

`nq = nv` 时，这一步就是 `q + v · dt`。发布前再夹进 MJCF 的位置限位。`joint_smoother_w` 默认 0，积分结果直接作为输出。

拆开发到 `control/qp_controller/`：

| 话题 | `q` 里的段 |
|---|---|
| `joint_cmd_body` | 前 `body_joint_num` 个 |
| `joint_cmd_head` | 紧接着的 `head_joint_count` 个 |
| `joint_cmd_A` | 再往后 7 个，左臂 |
| `joint_cmd_B` | 最后 7 个，右臂 |

这四路还要等 `joint_cmd_mux` 选中 teleop 源，才会进 `marvin_robot_node`，由 `PosCmd` 发给控制器。
