# teleop 层逆向（Apex 1.1.7.4）

本目录是对 teleop 数据链五个节点的逆向记录，目标是让你能照着复现这一层：每个节点的参数、话题、服务、内部状态机和求解算法都尽量落到函数级。

可信度标记沿用主文档约定：**观察** = launch/yaml/头文件可读源码、反编译伪代码、符号表或字符串直接可见；**推断** = 多处观察的合理推论；**未知** = 还没确认。

证据材料在 [`_re/teleop/`](../../_re/teleop)（本目录的 `re/` 是指向那里的符号链接）：

- `re/decompiled/<节点>/0x*.c`：REA + Ghidra 伪代码，文件名是 Ghidra 地址（= `nm` 地址 + 0x100000）。
- `re/rodata_strings.txt`：五个二进制的字符串表（已过滤）。

原始源码路径在二进制里有残留（观察）：`/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_qp_controller/src/{ik_request_mux_node.cpp, joint_cmd_mux_node.cpp}`，其余节点同理在该仓库的 `marvin_teleop` / `marvin_qp_controller` 下。五个二进制都是 aarch64、未 strip 符号，所以类名和函数名可信。

## 1. 总体数据流（以 Luna V3 680 launch 为准）

```mermaid
flowchart LR
  PICO["Pico 头显"] -->|"UDP/TCP（见主文档 §7）"| CU["controller_udp<br/>VR_reader"]
  CU -->|"control/vr_body, target_poseL/R,<br/>enableL/R, vr_joy, gripper…"| TM["teleop_manager_v2<br/>motion_node / Pilot_arm_node"]
  TM -->|"control/ik_request/vr (IKRequest)"| MUX1["ik_request_mux<br/>idle/teleop/vla/replay"]
  MUX1 -->|"control/ik_request"| QP["qp_controller<br/>QPControllerNode + QpControllerCore"]
  QP -->|"control/qp_controller/joint_cmd_*"| MUX2["joint_cmd_mux<br/>teleop/planner/user/replay"]
  MUX2 -->|"control/joint_cmd_*"| MRN["marvin_robot_node（ros/README.md）"]
  FB["info/joint_feedback / robot_state"] --> QP
  FB --> MUX2
  TM -->|"info/teleop_eef_left/right"| CU
  CU -->|"EEF 反馈 UDP 回头显"| PICO
```

启动拓扑（`teleop_luna_v3_680.launch.py`，观察）：命名空间 `tj`（环境变量 `APEX_ROS_NAMESPACE`）；节点有 `motion_node`、`ik_request_mux`、`qp_controller`、`joint_cmd_mux`、`VR_reader` 和一个静态 TF `base_link → tracking_base_link`（Luna V3 为 x=0.0573, z=0.05；Skye 为 0）。注意 `bringup_control` 的 include 在 launch 里建了对象但**没有加入** `LaunchDescription`，机器人驱动要另行启动。

launch 参数：`teleop_mode`（0 全身 / 1 仅双臂，躯干+头冻结 / 2 双臂+头，躯干冻结 / 3 双臂+躯干，头冻结，运行时用 `control/set_teleop_motion_mode` 服务切换）、`glove_mode`（手套模式时 `controller_udp` 的使能信号改走 `control/footkey`）、`use_incremental_hand_targets`（从 teleop 的 yaml 读默认值）。

## 2. controller_udp（节点名 `VR_reader`，类 `ControllerUdpNode`）

职责：头显协议的机器人侧终点（协议细节见主文档 §7，这里只讲 ROS 侧）。

- 线程/回调（符号，观察）：`listen_udp_arm`（左右手套/手柄 UDP）、`listen_udp_body`（全身 UDP）、`listen_discovery`（8888 发现）、`poll_udp`、`tcp_session_loop`（TCP 会话与心跳）、`maintain_rtudp_link`（9870/9871 的 RTUDP 按钮链路，`RtudpReceiver` 带 CRC16-Modbus 校验、超时检测）。
- 参数（构造函数字符串，观察）：`robot_ip`、`tcp_port`、`tcp_heartbeat_timeout`、`enable_tcp`（launch 设 true）、`udp_port_left/right/body`、`udp_feedback_port_left/right`、`eef_feedback_topic_left/right`（launch 设为 `info/teleop_eef_left/right`）、`eef_feedback_rate_hz`、`visual_debug_rate_hz`、`robot_height`、`body_retarget_mode`（yaml 为 `per_segment`）、`human_scale_table`（yaml 里按身体段给缩放系数，如手 1.2672、肘 1.4898）、`glove_mode`、`teleop_mux_source`（launch 设 1）。
- 发布（观察）：`control/vr_body`（VrBody）、`control/target_poseL/R`、`control/Elbow_left/right`、`control/vr_joy_L/R`、`control/gripperValueL/R`、`control/button{A,B,X,Y}`、`control/enableL/R`、`control/footkey`、`info/vr_connected`、`info/eef_left/right`（可视化调试）、`control/vr_body_markers`。
- 订阅（观察）：`info/teleop_eef_left/right`（teleop_manager 的 FK 结果，按 `eef_feedback_rate_hz` 经 UDP 回传头显做末端反馈）、`info/ik_request_mux/active_source`、`control/footkey`（glove 模式）。
- 行为要点（日志字符串，观察）：TCP 断开时打印 `Headset disconnected - JSON pose UDP suspended; RTUDP XYAB remains active`，即位姿流停发但按钮链路保持；`publish_vr_connected` 周期发布连接状态，这个话题是下游两处门控（teleop_manager 与 qp_controller 的 `require_vr_connected_for_teleop`）的输入。

## 3. teleop_manager_v2（节点名 `motion_node`，类 `Pilot_arm_node`，原文件 `IK_node.cpp`）

职责：把 VR 的人体/手柄位姿重定向成 `IKRequest`，并用 Pinocchio 做 FK 给头显回末端位姿。

- 模型（`pin_init` 0x1a5f60，观察）：用 Pinocchio 加载 MJCF（参数 `mjcf_file`，经 `marvin_description` 包的 `/mjcf/` 路径解析；日志 `MJCF: %s`、`model.nq/nv`），校验末端 frame（`eef_name_left/right`，Luna 为 `left_tool/right_tool`）、肘 frame、左右 base；`torso_frame_name` 与机器人头部 frame 不存在时 neck 模式无法标定（有明确 ERROR 日志）。`pin_tick` 做 FK 并发布 `info/eef_left/right` 与 `info/teleop_eef_left/right`。
- 主循环 `process_ik_request`（0x1c0930，观察）：日志自述 `IK loop: 500 Hz`。输入是 `control/vr_body`、双臂目标位姿、enable 信号、机器人 `info/joint_feedback`；输出 `IKRequest` 到参数 `ik_request_topic`（launch 覆盖为 `control/ik_request/vr`）。IKRequest 的 11 个槽位（双手、双肘、躯干、头、骨盆、双足、双膝）按数据新鲜度和 `teleop_mode` 填 `available[]`；头/躯干位姿超时会打 `head_pose or skeleton torso_pose timed out`。
- 手部目标两种模式（参数 `use_incremental_hand_targets`，观察）：
  - 增量（clutch）模式：以抓取（squeeze）边沿为钩子，钩住期间手部位姿取相对增量；`tcp_hook_thres`（Luna yaml 为 0.35）是触发阈值；`update_teleop_hook_state`（0x1bac90）维护钩子状态，双手都钩住时打 `Teleoperation hooked by both hands`。
  - 绝对模式：手部目标直接映射；launch 的 `absolute_hand_hook_parameters()` 会读 QP 的 `ik_tasks.yaml`，当左右手任务是相对躯干的 `relative_frame` 时，给本节点生成 `absolute_hand_hook_relative_to_torso=[true,true]` 和 `torso_frame_name`，使绝对目标先表达在躯干系下（与 QP 的相对任务定义对齐）。
  - 1.1.7.4 里各机型 yaml 的该参数均为 false，即默认走绝对模式（Skye V1 由 true 改 false 是版本差异点）。
- neck/head（观察）：`neck_mode_default`（yaml false）；使能后 `calibrate_neck_head_to_torso` 把人头位姿与骨骼躯干姿态相对机器人当前躯干/头位姿清零标定（日志 `Neck mode calibrated %.3f s after enable…`），`update_neck_head_sample` 带一阶滤波（`kNeckFilterAlpha`，.data 常量），`neck_torso_target/neck_robot_head_target` 产出躯干与头部目标。
- 服务/话题（观察）：`control/set_teleop_motion_mode`（Int 服务，切 0-3 并发布 `info/teleop_motion_mode`）、`control/set_body_pose_mode` + `info/body_pose_mode`；订阅 `info/ik_request_mux/active_source`、`info/vr_connected`。
- 门控参数（launch 覆盖，观察）：`respect_ik_request_mux=False`、`require_ik_request_mux=True`、`teleop_ik_source_index=1`、`teleop_joint_cmd_source=0`、`idle_joint_cmd_source=0`、`require_vr_connected_for_teleop=True`。即 mux 不在 teleop 源时本节点不发请求（由 require 保证），VR 未连接时也不发。
- 关节名参数同时接受整组（`left_joints`）和逐个（`left_joint1..7`）两种形式（构造函数字符串里两者都在）。

## 4. ik_request_mux（类 `IkRequestMuxNode`，源文件 `ik_request_mux_node.cpp`）

- 参数（构造函数 0x15ed60，观察）：`source_names=[idle, teleop, vla, replay]`、`source_topics=['', control/ik_request/vr, control/ik_request/vla, control/ik_request/replay]`（idle 无输入话题）、`output_topic=control/ik_request`、`switch_service=control/ik_request_mux/select`（Int 服务）、`set_ik_input_service=control/set_ik_input`（第二个切换入口）、`active_source`（launch 设 1=teleop；非法值回退 1 并打日志）、`publish_disable_on_switch=True`、`publish_cached_on_switch=False`、`clear_target_cache_on_switch=True`。
- 切换语义（`handle_switch_request` 0x162190、`publish_active_source` 0x150d90，观察）：切换时向输出话题发一帧"禁用"IKRequest（`publish_disable_on_switch`），清目标缓存；状态经 `info/ik_request_mux/active_source` 与 `info/ik_request_mux/selection` 发布。每次切换都打 `[control_trace] event=ik_switch_request / ik_switch_result …` 的结构化日志（带 writer_guid、request_seq）。
- 会话机制（`handle_session` 0x163660，观察，接口是 `JsonCommand` 服务）：支持带 owner/epoch/revision 的会话租约，错误文本有 `Invalid session owner or source`、`Expired request or input source session already owned`、`Session superseded; current selection preserved`。这是给 VLA/replay 这类程序化来源抢占 teleop 用的（推断用途，机制本身是观察）。

## 5. qp_controller（节点名 `qp_controller`）

分两层：ROS 包装 `QPControllerNode` 和与 ROS 无关的求解核心 `QpControllerCore`（头文件 `qp_controller_core.hpp` 随包安装，接口可读；实现在 `libqp_controller_core.a` 里，已在二进制中反编译关键函数）。

### 5.1 求解核心 QpControllerCore（观察，头文件 + 反编译）

- 模型：Pinocchio 从 MJCF 场景文件加载（Options.scene_file），带碰撞几何（coal/hpp-fcl）。任务从 `ik_tasks.yaml` 加载：每项是 frame 任务（`frame` 世界系 / `relative_frame` 相对某 root / `com` 质心），带 position/orientation cost、lm_damping 和 offset_se3。Luna V3 680 的任务表：双手（相对 torso_link，位置权重 8.5/姿态 3.0）、双肘（仅姿态 0.5 的软引导）、torso（30.5/10.5）、pelvis（Leg_J6_Link，位置 5.0）、head（eyes_link，仅姿态 2.0）、com（cost [1,1,0]，目标 [-0.05, 0, 0.5]）。Skye 的权重明显更低且没有肘部任务（diff 观察）。
- `step()`（0x24e710）：先 `solve_qp` 求关节速度 v，成功后 `q = pinocchio::integrate(model, q, v*dt)`（dt 默认 0.004）；失败则清零上一帧速度与 CoM 速度状态，返回 `ok=false`。
- QP 构成（头文件私有方法，观察）：各 frame 任务以加权最小二乘进目标（误差用 SE3 对数映射，relative 任务先把世界目标重表达在 root 当前位姿下）；另有 posture、damping、kinetic（惯量加权）成本和"与上一帧速度差"的平滑成本（`acceleration_smoothing_costs` 按关节从 velocity_limits.json 读）；约束包括关节速度限幅（`velocity_limits.json`，如 Luna 手臂 3.1416、Leg_J1 0.75 rad/s）、碰撞对约束（`collision_pairs.json` + 最小距离 0.005 / 检测距离 0.15）、CoM 支撑多边形约束（`com_constraint`：多边形 + margin + recovery_speed，mode=com 时只约束 CoM 投影，mode=zmp 时再用 cart-table 模型约束 ZMP）。求解器由 `qp_solver` 参数选，launch 传 `daqp`（`solve_qp_daqp` 0x242b00）。
- 运行时可调接口（头文件，观察，也是复现时最容易漏的）：`anchor_tasks_to_configuration`（把任务目标锚到当前位姿）、`set_named_task_target(name, world_target, apply_offset)`、`set_named_task_relative_target`（相对任务直接给 root 系目标，不经当前 root FK 重投影）、`sync_configuration_from_positions`（用反馈重种子 q）、`set_locked_velocity_range(begin,end)`（把一段 DoF 速度锁零；注释写明 Gento 模型 DoF 顺序是"躯干→头→双臂"，所以 teleop_mode 的冻结范围是一段连续区间）、`set_velocity_limit_range_scale`（解冻时把限幅斜坡打开）、`set_joint_hold_mask`（独立关节保持）、`set_mechanical_energy_prefix_scale`。

### 5.2 ROS 包装 QPControllerNode

- 参数（`declare_parameters` 0x1a6b60，约 100 个，观察）：核心的有 `control_frequency_hz`（yaml 500.0）、`joint_cmd_output_prefix`（launch 覆盖为 `control/qp_controller`）、`ik_request_topic/result_topic`、`publish_ik_result`（launch false）、`joint_cmd_output_ramp_duration`（2.0 s，输出斜坡）、`teleop_full_body_transition_duration`（0.35 s）、`ik_request_timeout`、`teleop_hold_disarm_delay`、`go_home_joint_speed`（0.3）/`go_home_min_duration`（1.0）/`require_go_home_on_startup`（yaml true）、门控组 `require_robot_movable_for_ik_request`、`require_vr_connected_for_teleop`、`require_joint_cmd_mux` 及从 ros_control yaml 注入的 `robot_body/lift_active`、`robot_body/lift_movable_modes`（由 launch 的 `robot_motion_gate_parameters()` 生成）、`sync_from_robot_feedback_on_startup`、`sync_from_latest_joint_cmd_on_startup`、`sync_on_qp_mux_switch`、`body_height_only`（Skye 专用）、base_closure 一组（底盘闭环，见下）、support_frame 一组。
- 主循环 `ik_step`（0x20d560，观察）：每个周期大致是①检查门控（IK 流是否活跃/超时、机器人反馈是否新鲜、robot_state 是否在可动模式、teleop 源时 VR 是否连接，不满足就打 `control authority or robot feedback unavailable` 等日志并跳过输出）；②需要时做接管同步（切回 teleop 或重启时把 core 的 q 从机器人反馈 / mux 的 latest_joint_cmd / switch seed 重新锚定，并 `anchor_tasks`，日志 `IK source takeover`、`QP authority restored`、`teleop takeover hold`）；③按 `teleop_mode` 更新锁定速度区间与关节保持、解冻斜坡（`update_teleop_engagement_limits_locked`、`begin_motion_unlock_transition`，全身体过渡 0.35 s）；④把 IKRequest 各槽位写成 core 的任务目标（relative 手部任务用 `set_named_task_relative_target`，其余用 `set_named_task_target`）；⑤ support_frame 偏移（把骨盆/足中点的运动原点从所有目标里减掉，源由 `support_frame_source` 选 pelvis/foot_midpoint/none）；⑥ base_closure 时用 `/info/base_local_odom` 对目标做闭环修正（fade 0.5 s、半径钳 0.25 m、yaw 钳 90°、跳变剔除）；⑦ `core.step()`，失败打 `%s core step failed`；⑧把 q 拆成 `joint_cmd_A/B/body/head` 从 output_prefix 发布（body 话题里 lift 在前，与 marvin_robot_node 的约定一致），并按需发布 ik_result/可视化（20 Hz 节流）。
- go_home（`go_home_step` 0x205960，观察）：`require_go_home_on_startup=true` 时，上电先等 `control/go_home` 服务调用，以 `go_home_joint_speed` 把 q 拉回 MJCF home 关键帧（最短 `go_home_min_duration`），完成打 `control/go_home: completed, QP output enabled, waiting for IK stream`；且完成后要求一次新的 disarm/re-arm 才能进 teleop（`Go home completed: teleop requires a fresh disarm/re-arm sequence`）。
- 底盘闭环 base_closure（观察）：订阅本机里程计 `/info/base_local_odom`，把底盘漂移折算成对 IK 目标的反向修正，经 `info/base_closure_error` 发布误差；Luna 的 yaml 默认开启。这是"人站着不动、机器人底盘动了"时保持末端世界位姿的补偿（推断用途，机制为观察）。

## 6. joint_cmd_mux（类 `JointCmdMuxNode`，源文件 `joint_cmd_mux_node.cpp`）

- 参数（构造函数 0x1b3e60，观察）：`source_names=[teleop, planner, user, replay]`、`source_prefixes=[control/qp_controller, control/plan, control/user, control/replay]`、`output_prefix=control`、`active_source`（launch 0=teleop；非法回退 -1 idle）、`transition_duration`（2.0）、`transition_rate_hz`、`latest_joint_cmd_rate_hz`（launch 50.0）、`smooth_on_switch/smooth_initial_output`、`require_robot_movable` + body/head 关节数与可动模式（launch 注入）、`feedback_timeout`。
- 每个源订阅四路 `joint_cmd_A/B/body/head`；只有四路齐全才算该源"完整"（日志 `Waiting for complete joint command from source %d…`）。输出到 `control/joint_cmd_*`。
- 切换（服务 `control/joint_cmd_mux/select`，Int，-1=idle 或 0..3；兼容接口 `control/set_input` 服务 + `control/input_mode` 话题，launch 注释说明 devel 编号比原生大 1）：切换时以当前反馈/上一条输出为起点、目标源指令为终点做 2 秒平滑混合（`transition_timer_callback` 0x1a33e0，日志 `Blending joint command mux output for %.3f s`、`Finished joint command mux blend`）；没有反馈也没有旧指令时等待或直接播种（`publish_switch_seed_joint_cmd_q` 0x1ae6e0 把种子发到 `info/joint_cmd_mux/switch_seed_joint_cmd`，这个话题正是 qp_controller 接管同步的输入之一）。`info/joint_cmd_mux/latest_joint_cmd` 以 50 Hz 发布合并后的完整关节指令（`make_latest_joint_cmd_q_msg`），供 qp_controller 重启/接管时对齐。每次切换同样打 `[control_trace] event=joint_switch_request/result …` 日志。

## 7. 复现计划审查

原计划的顺序是：两个 mux → controller_udp → teleop_manager → qp_controller，并且认为 daqp 可以换成其它求解器。按这个计划实际做了一遍（结果见 §8），审查意见如下：

1. **顺序应改为"QP 核心先行"**。mux 虽然最简单，但单独复现出来没法验证：它们的行为要等上下游都在才看得出来。QP 核心反而可以完全离线验证：加载模型，对照 FK 和质心数值，跑 1000 步看收敛和耗时（`qp_core_benchmark`）。它也是风险最大的一块，应该最先暴露问题。建议的顺序是：QP 核心 + 基准 → 两个 mux → qp_controller 的 ROS 包装 → teleop_manager → controller_udp → 闭环冒烟测试。
2. **不要换掉 daqp**。原版把速度限幅当作 daqp 的简单边界，碰撞和 CoM 行是一般不等式，而且失败时有"清零上一帧速度"的语义。换求解器后，这些约束的处理方式和失败行为都会变，无法和原版对照。重建版直接把 daqp 源码放进了 `third_party/`。
3. **计划缺少测试环境这一项**，实际上这里耗时最多。需要准备：x86 上用的假 SDK（`ros/tools/gento_sdk_stub`）、单独启动机器人节点（原 launch 里的 bringup 没有加入 `LaunchDescription`，这是观察到的事实）、`set_ready` 和 `set_mode 1`、UDP mock、`go_home`，以及一次断开/重连。现已整理成 `teleop/tools/smoke_test.sh <机型>`。
4. **计划缺少版本差异的说明**。本机是 Pinocchio 3.8 + hpp-fcl，原版是 Pinocchio 4 + coal（推断，依据符号名）。两者的 `crba` 对 armature 的处理不同，见 §8.3。
5. **验收标准太弱**。冒烟测试只能证明"能跑、方向对"，证明不了"和原版一致"。原二进制是 aarch64 且没有 strip 符号，建议下一步用 `qemu-aarch64` 在同一台 x86 上运行原版 `qp_controller`，喂入相同的 IKRequest 和反馈，逐帧比较 `joint_cmd_*`。这是唯一能把"推断"升级为"观察"的办法（**未做**）。
6. **必须覆盖运行时分支**。冒烟测试里发现了一个编译期查不出来的 bug：`rclcpp::Time` 默认构造用的是 `RCL_SYSTEM_TIME`，跟 `now()`（`RCL_ROS_TIME`）相减会直接抛异常。它只会在"底盘闭环未激活 + teleop 刚接管"这条路径上出现。真机测试前，`base_closure`、`teleop_mode` 切换、`ik_request_mux` 切源、`joint_cmd_mux` 切源这几条路径都至少要各跑一次。

仍然未知/未深入：

- 各节点构造函数的参数默认值逐个核对未完成；本文的数值主要来自 launch 覆盖与 yaml（即实际部署值），比默认值更重要。
- `process_ik_request` 里人体段到机器人 frame 的具体坐标变换、`human_scale_table` 的标定公式，只确认了数据流和参数，未逐行还原变换矩阵。
- QP 的 H/g 具体拼装（`add_frame_task`、`build_constraints`）只读了头文件与 `step/solve_qp_daqp`，未逐行反编译 `add_collision_constraints/add_com_constraints` 的模板实例。
- 只对比了 Luna V3 680 与 Skye V1/V2 的 launch 和 ik_tasks 差异；Luna V2、m3/m6 的 teleop 配置未展开（m3/m6 在 qp_controller 里走 `robot_param_m3/m6.yaml` + `m6_pro` 任务目录）。

## 8. 重建源码（`teleop/src/`）

### 8.1 内容

| 包 | 内容 |
|---|---|
| `move` | rosidl 消息包（`State.msg`、`SetControlMode.srv`、`SetParkingMode.srv`），原样取自发行版 |
| `marvin_qp_controller` | 静态库 `qp_controller_core`（`qp_controller_core.cpp`、`ik_request_base_offset.cpp`、`wrapper_kinematics_view.cpp`），以及可执行文件 `qp_controller`、`ik_request_mux`、`joint_cmd_mux`、`qp_core_benchmark`；daqp 源码在 `third_party/daqp` |
| `marvin_teleop` | 可执行文件 `controller_udp`（`controller_udp_node.cpp` + `rtudp_receiver.cpp`）和 `teleop_manager_v2`（`IK_node.cpp`） |

头文件、`config/`、`launch/`、Python 脚本和 `marvin_teleop` Python 模块都原样取自发行版 install（观察）。所有 `.cpp` 都是重建的，约 5400 行。

### 8.2 构建与测试

```bash
export PATH=/usr/bin:/bin; unset CONDA_PREFIX PYTHONPATH AMENT_PREFIX_PATH CMAKE_PREFIX_PATH
source /opt/ros/humble/setup.bash
colcon build --base-paths ros/src teleop/src \
  --build-base /tmp/tws/build --install-base /tmp/tws/install \
  --cmake-args -DCMAKE_BUILD_TYPE=Release -DGENTO_SDK_ROOT=/tmp/gsdk   # 假 SDK 的构建见 ros/README.md §2.2
/tmp/tws/build/marvin_qp_controller/qp_core_benchmark skye_v2_920 Gento_Skye_v2_920/scene_teleop_skye_v2_920.xml
                                                  # 离线 QP 基准；场景取 config/<机型>/robot_param.yaml 的 mink_scene_file
teleop/tools/smoke_test.sh skye_v2_920            # 闭环冒烟测试；机型名同 launch 文件后缀
```

在机器人 Orin（aarch64、Humble、Pinocchio 4.0 + coal 3.0）上直接链接 `/usr/local` 的真 SDK，产物放在 `build/orin/`，与 x86 的 `build/x86/` 分开：

```bash
env -i HOME=$HOME PATH=/usr/bin:/bin bash -c 'source /opt/ros/humble/setup.bash && \
  colcon --log-base build/orin/log build --base-paths src/ros/src src/teleop/src \
    --build-base build/orin/build --install-base build/orin/install \
    --cmake-args -DCMAKE_BUILD_TYPE=Release -DGENTO_SDK_ROOT=/usr/local'
```

注意：当前 shell 里不能混入发行版的 install 目录（会导致包被重复识别），也不能残留 `GENTO_STUB_FAIL_*` 变量（会让假 SDK 故意切模式失败）。脚本里已经把这些变量都清掉了。运行时只需要把发行版的 `marvin_description` 追加到 `AMENT_PREFIX_PATH`。

已验证（x86_64、Humble、Pinocchio 3.8）：

- 5 个包编译零警告。
- `qp_core_benchmark`：6 个机型全部通过，没有任何警告。基准做两件事：一是把左手目标偏移 (0.10, 0.05, 0.10) m，跑 1000 步看收敛；二是把左手往身体中线拉，带碰撞对和不带碰撞对各跑一次，两次终点的差距就是碰撞约束生效的证据。Luna V3 680 的 home 位左手 (0.458, 0.181, 0.928)、CoM (0.065, −0.002, 0.930) 与主文档的观察值一致。

  | 机型 | 每步耗时 | 收敛误差 | 碰撞约束造成的终点差 |
  |---|---|---|---|
  | skye_v2_920 | 30 µs | 3.3 mm | 10.5 cm |
  | skye_v1 | 27 µs | 6.8 mm | 13.8 cm |
  | luna_v2 | 150 µs | 9.8 mm | 2.8 cm |
  | luna_v3_615 | 50 µs | 9.9 mm | 4.5 cm |
  | luna_v3_680 | 49 µs | 6.4 mm | 3.4 cm |
  | luna_v3_750 | 51 µs | 10.0 mm | 2.8 cm |

  Luna V2 比较慢，因为它的 `Leg_J6_Link_collision` 是网格而不是盒子。
- 闭环冒烟测试（luna_v3_680、skye_v2_920、skye_v1）：
  - IK 请求在两级 mux 上都稳定在 500 Hz；`go_home` 之前 QP 不输出任何指令。
  - `go_home` 之后 `joint_cmd_mux` 用 2 s 平滑接管，QP 输出频率等于 yaml 的 `control_frequency_hz`（Luna 500 Hz，Skye 250 Hz）；双手在 0.35 m 阈值内挂接。
  - 头显断开再重连后，QP 打印 `teleop takeover: left/right arm engaged`，左手末端离开 home 位朝目标移动；机器人节点的指令截断告警为 0。
  - 有一次（skye_v2_920，未复现）`teleop_manager_v2` 的循环卡了约 200 ms，导致 QP 报 `IK stream timed out` 后立即重新挂接。0.2 s 的 `ik_request_timeout` 是自选值，原版默认值未知。
  - `ros2 topic hz info/vr_connected` 偶尔测不到，这是命令行工具在 4 s 内没完成发现；同一次运行里 IK 请求一直在发，说明 `vr_connected` 的门控是通的。

已验证（Jetson AGX Orin、aarch64、Humble、Pinocchio 4.0.0 + coal 3.0.3、真 SDK 4.7.1，2026-11-13）：

- 5 个包编译零警告；`marvin_robot_node` 链接 `/usr/local/lib/libGentoSDK.so`。
- `qp_core_benchmark`：6 个机型全部通过，收敛误差和碰撞约束终点差与上表逐项一致，所以 armature 的处理在 Pinocchio 4 上没有造成差异。每步耗时 Skye 约 35 µs，Luna V3 约 50 µs，Luna V2 约 220 µs。
- 闭环冒烟测试未在 Orin 上跑：它会启动手臂节点并连真机控制器，需要先停掉 Apex 栈。

### 8.3 与原版的差异（复现时需要知道）

| 项 | 重建版 | 依据 |
|---|---|---|
| armature | 不额外叠加 | Pinocchio 3.8 的 `crba` 已经包含 armature；原版是 Pinocchio 4（推断），在 4 上需要重新核对 |
| 碰撞库 | hpp-fcl | 原版是 coal（推断）；接口等价 |
| 未知默认值 | `ik_request_timeout` 0.2、`teleop_hold_disarm_delay` 0.3、`joint_smoother_w` 0（即直通）、`base_odom_filter_alpha` 0.35、`support_frame_filter_alpha` 0.2、`joint_cmd_mux.feedback_timeout` 0.5；`controller_udp` 目标钳位 x ≥ −1.5、y ≤ 1.5、z ∈ [−0.5, 2.5] | 未知，自选；部署值以 yaml/launch 为准 |
| 人体重定向 | per_segment 链式：`robot_child = robot_parent + scale[child]·(human_child − human_parent)`，以骨盆为根 | 推断 |
| 底盘闭环 | 滤波、跳变重置、激活时取参考、半径/yaw 钳位、能量前缀渐变 | 机制为观察，细节为推断 |
| `ik_request_base_offset` | yaw 直接追平（无 alpha），`apply` 按 Rz(−yaw_delta) 旋转 | 符号方向为推断 |
| neck 模式 | 只做头/躯干标定，没有复现一阶滤波常量 | 简化 |
| `info/collision_statusA/B` | 恒为 false | 原版的计算未还原 |
| `control/input_mode` 兼容话题 | 会发布 | 推断 |
| 查看器 `enable_viewer` | 未移植 | launch 里本来就是 false |
| 时间戳成员 | 显式使用 `RCL_ROS_TIME` | 修正了冒烟测试中发现的重建 bug，与原版无关 |
| 碰撞几何体命名 | Pinocchio 3 把碰撞几何体命名为 `<body>_<k>`（k 按物体计数）；Pinocchio 4 保留 MJCF 原名，没名字的叫 `<body>Geom_<n>`，两种都接受。重建版按"所属物体 + 物体内序号"映射回 MJCF 名字，判断视觉几何体时会解析 `<default class>` 和 `childclass` 的继承；映射不上或碰撞对名字解析不到时直接报错退出 | 原版的做法未知。早期重建版按全局文档顺序映射：Skye 两款的碰撞对全部失效（V2 920）或挂到错误的几何体上（V1），Luna V3 615 的视觉几何体被误算 |
| 输出限位 | 发布关节指令前把 q 钳到模型的位置限位内 | 原版未知。QP 只能在求解器容差内满足限位，Skye 的 `waist_joint_2` 在 home 位正好处于上限 0，会持续触发机器人节点的截断告警 |
