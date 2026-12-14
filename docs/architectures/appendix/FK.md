# 附录：正运动学

日期：2026-11-12。正文见 [ROS 图 4.3](../ROS.md)。这里只记 `teleop_manager_v2` 怎么从关节反馈算出末端，并送到头显。

正运动学跟关节反馈走。Pinocchio 算出 `T_world_eef`，再变到 tracking 系发给头显。这是显示，不是关节指令。

模型、末端帧和关节个数来自 1.1.7.4 的 yaml 与 MJCF。调用顺序来自重建的 `IK_node.cpp`：`joint_feedback_callback` 和 `pin_tick`。这个 aarch64 进程没有跑起来。

## 1. 跟哪一帧走

`process_ik_request` 那条 2 ms 定时器不调用 `forwardKinematics`。`info/joint_feedback` 每到一帧，`joint_feedback_callback` 改写 `q`，然后调用 `pin_tick`。

反馈由 `marvin_robot_node` 发出。它的控制定时器先 `ReadState_arm`、`ReadState_body`、`ReadState_lift`、`ReadState_head`，再发布 `info/joint_feedback`。这些数是控制器读回来的关节角。定时器周期是 `pd_cmd_cycle_time_ms`，正运动学跟着这一帧算。

启动时 `pin_init` 用 Pinocchio 的中性 `q` 先算一次，只为填好模型，不发布。

## 2. `q` 怎么拼

`pinocchio::mjcf::buildModel` 读 `mjcf_file`。`q` 的长度必须等于 `body_joint_num + head_joint_num + 14`，否则节点起不来。这两个个数来自该机型的 yaml。

回调按这个顺序覆盖整段 `q`：

| 段 | 来源 |
|---|---|
| 身体 | `body_positions` 的前 `body_joint_num` 个 |
| 头 | `head_positions` 的前 `head_joint_num` 个 |
| 左臂 | `arm_positions[0..6]` |
| 右臂 | `arm_positions[7..13]` |

`Jointfeedback` 的 `body_positions` 在机器人节点里先放升降、再放躯干，一共最多 6 个。头数组长度是 3，这里只取前 `head_joint_num` 个。这个顺序要和 MJCF 里关节出现的顺序一致：身体、头、左臂、右臂。

## 3. 两次 Pinocchio 调用

`pin_tick` 只调用这两个函数，然后读末端帧：

```text
pinocchio::forwardKinematics(model, data, q)
pinocchio::updateFramePlacements(model, data)
T_world_eef = data.oMf[eef_id]
```

`forwardKinematics` 按运动链把每个关节在模型世界系里的位姿写进 `data.oMi`。子关节等于父关节乘上该关节在当前 `q` 下的相对位姿。`updateFramePlacements` 再把每个操作帧写成 `data.oMf`：帧所在关节的 `oMi` 乘上帧相对该关节的固定位姿。

末端帧由 `eef_name_left`、`eef_name_right` 指定，默认是 `left_tool`、`right_tool`。发布出去的是这两个帧的 `oMf`，包含 MJCF 里该帧相对所在连杆的固定位姿。

`info/eef_left`、`info/eef_right` 的 `frame_id` 写成 `base_name`，默认 `base_link`，位姿就是模型世界系里的 `T_world_eef`。

位置和姿态从 `SE3` 拆开。四元数写成 `geometry_msgs` 的 `x, y, z, w`。

## 4. 变到 tracking 系

tracking 系是模型里的帧 `ik_request_frame`，默认 `tracking_base_link`。它在模型里就有这个帧时：

```text
T_world_track = data.oMf[tracking_base_link]
T_track_eef   = T_world_track⁻¹ · T_world_eef
```

展开成位置和旋转：

```text
p_track = R_trackᵀ · (p_eef − p_track)
R_track_eef = R_trackᵀ · R_eef
```

代码里这一步是 `tracking.actInv(T_world_eef)`。模型里没有这个帧时，`T_world_track` 取单位阵，两套位姿相同。

这一步读的是 Pinocchio 里的帧，不读 tf。`T_world_track` 就是该帧在模型里的 `oMf`。帧放在模型原点时，`T_track_eef` 与 `T_world_eef` 相同。

`info/teleop_eef_left`、`info/teleop_eef_right` 的 `frame_id` 是 `tracking_base_link`，位姿是 `T_track_eef`。

```mermaid
flowchart LR
  q["关节反馈 q"]
  pin["forwardKinematics"]
  world["T_world_eef"]
  track["T_track_eef"]
  q --> pin --> world --> track
```

## 5. 发给头显

1.1.7.4 的 launch 把 `controller_udp` 的 `eef_feedback_topic_left/right` 设成 `info/teleop_eef_left/right`。收到后先存下来。发送定时器的周期是 `eef_feedback_rate_hz`，重建默认 30 Hz。样本超过 500 ms 就丢掉。`enable_tcp` 为真时，还要 TCP 会话还在，并且已经知道头显 IP。

发出去的是 UDP JSON，左 9002、右 9003。字段是这份 tracking 位姿的 `px py pz qx qy qz qw`，加上 `vibration = 0`，以及 `info/base_local_state` 里的 `base_x`、`base_y`、`base_yaw`。重建的 `send_eef_feedback` 把订到的位姿原样写入这些字段。

`info/eef_left/right` 留在 `base_link`，不进这条 UDP。

## 6. 这不是关节指令

`pin_tick` 只发布末端位姿。关节指令走另一条路：`qp_controller` 写出 `control/qp_controller/joint_cmd_*`，经 `joint_cmd_mux` 进入 `marvin_robot_node`，再由 `PosCmd` 发给控制器。正运动学读的是这条回路返回来的实测角，不把 `q` 写回去。
