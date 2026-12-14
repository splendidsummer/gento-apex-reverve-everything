# 控制链

日期：2026-11-12。证据来自 [逆向报告第 5、6 节](../REVERSE_ENGINEERING/REVERSE_ENGINEERING.md)、[TELEOP.md](../REVERSE_ENGINEERING/TELEOP.md)、[ROS.md](../REVERSE_ENGINEERING/ROS.md)。

控制链把头显上的位姿变成控制器能执行的关节指令。中间没有一个“遥操控制器”单体。选择权拆在两个 mux 上，求解权在 QP，执行权在 `marvin_robot_node`。

## 1. 主路径

以 Luna V3 680 的 launch 为准：

```text
Pico
  UDP JSON 9000/9001/9004     位姿
  TCP 9010                   会话（连上才处理位姿）
  UDP 9870                   只提供 X/Y/A/B
        │
        ▼
controller_udp                 发布 vr_body、target_pose、enable、按键、gripperValue
        │                      订阅 FK，经 9002/9003 把末端位姿送回头显
        ▼
teleop_manager_v2              500 Hz：重定向、挂接、FK，发布 IKRequest
        │  control/ik_request/vr
        ▼
ik_request_mux                 选 idle / teleop / vla / replay
        │  control/ik_request
        ▼
qp_controller                  加权最小二乘，输出关节速度积分后的 q
        │  control/qp_controller/*
        ▼
joint_cmd_mux                  选 teleop / planner / user / replay，切换时混合 2 s
        │  control/joint_cmd_*
        ▼
marvin_robot_node              弧度→度，按部件和模式调用 SDK
        │
        ▼
控制器 1 kHz
```

扳机不进这条链。`controller_udp` 把 `triggerValue` 发到 `control/gripperValueL/R`，Tool 节点另接。见 [末端工具](TOOL.md)。

原版 teleop launch 创建了 `bringup_control`，但没有把它放进 `LaunchDescription`。机器人驱动要单独启动，不随遥操图一起起来。

## 2. 两级仲裁

两级 mux 切的不是同一类量。

`ik_request_mux` 工作在任务空间。输入源是 idle、teleop、vla、replay。输出一种东西：`control/ik_request`。切换时发一帧禁用请求并清缓存。程序化来源还可以用带 owner 和 epoch 的租约（`JsonCommand`）抢占，避免两个客户端同时认为自己持有遥操。

`joint_cmd_mux` 工作在关节空间。输入源是 teleop（也就是 QP 的输出）、planner、user、replay，服务参数 `-1` 表示 idle。输出 `control/joint_cmd_*`。切换时做 2 秒平滑混合，避免关节目标阶跃。它另以 50 Hz 发布合并后的指令 `info/joint_cmd_mux/latest_joint_cmd`，QP 接管时用这一帧把自己的积分状态对齐到正在执行的指令，而不是对齐到模型 home。

因此一条回放可以有两种进法：在 IK 级替换目标，仍由 QP 求解；或在关节级替换 QP 的输出。两条路的门不同，不能当成同一个“replay 模式”。

```mermaid
flowchart TD
  VR["头显位姿"] --> TM["teleop_manager_v2"]
  VLA["VLA"] --> IKM["ik_request_mux"]
  REPLAY_IK["回放 IK"] --> IKM
  TM --> IKM
  IKM --> QP["qp_controller"]
  QP --> JCM["joint_cmd_mux"]
  PLAN["planner"] --> JCM
  USER["user"] --> JCM
  REPLAY_Q["回放关节指令"] --> JCM
  JCM --> MRN["marvin_robot_node"]
```

## 3. 从静止到跟随

冒烟测试按原版日志顺序走通的步骤是：

1. 启动 `marvin_robot_node`，再启动遥操图。
2. `control/set_ready`，然后 `control/set_mode`，参数 `{data: 1}`（位置模式）。ready 把指令目标对齐到当前反馈，避免第一帧跳变。
3. 头显建立 TCP 会话。没有会话时，机器人不处理位姿 UDP。
4. `control/go_home`。QP 默认 `require_go_home_on_startup: true`，在此之前不输出跟随指令。go_home 用 smoothstep 回到 MJCF home。
5. 断开再重连。go_home 完成后要求一次新的 disarm / re-arm，遥操才允许接管。
6. 双手进入 `tcp_hook_thres`（0.35 m）后挂接。1.1.7.4 各机型默认绝对挂接，不是增量离合器。挂接之后 QP 才跟随。

这六步是遥操源从静止到跟随的顺序。第 2 步改变的是驱动层模式，第 4 步改变的是 QP 的接管状态，第 5、6 步只约束 teleop：头显重新使能，双手进入 0.35 m 后挂接。vla 和 IK 级 replay 走同一扇 QP 门里的共同条件（反馈、可动模式、`go_home`、请求还新鲜），不看头显挂接。关节级 replay 替换的是 QP 的输出，不经过这六步。UI 上的一次点击通常只覆盖其中一步。

## 4. 门控各自看什么

| 位置 | 放行条件 | 不放行时 |
|---|---|---|
| `controller_udp` | TCP 会话在 | 位姿 UDP 停；`PICO9` 按键链路继续 |
| `teleop_manager_v2` | 手部目标越过挂接阈值 | 不把该手的目标送进有效 IK |
| `ik_request_mux` | 当前源被选中，或租约持有者匹配 | 输出禁用请求 |
| `qp_controller` | 反馈新鲜；机器人可动；`go_home` 已完成；mux 源是 teleop、vla 或 replay，且该路请求还新鲜。teleop 还要 `vr_connected` 和重新使能 | 不发布跟随用的关节指令 |
| `joint_cmd_mux` | 当前源被选中 | 保持混合结果或 idle |
| `marvin_robot_node` | 已 ready，且 RT 状态码表明模式可用 | 原版仍可能按旧目标下发。重建版在反馈失败时停发，连续失败 5 个周期清除 ready |

“机器人可动”不是 QP 自己定义的。launch 从 ros_control 的 yaml 读出躯干和升降的关节数、可动模式，注入 QP 和 `joint_cmd_mux`。遥操层和驱动层因此用同一份表。QP 看 `info/robot_state` 的下标 3（躯干）和 4（升降）。

`teleop_mode` 是另一道闸，管的是哪些部位允许出速度：0 全身、1 仅双臂、2 双臂加头、3 双臂加躯干。运行时服务是 `control/set_teleop_motion_mode`。QP 用 `set_locked_velocity_range` 把对应 DoF 段锁成零速。解冻时用速度斜坡，并给 0.35 s 过渡。Skye 另有 `body_height_only`：腰只跟高度，姿态停在使能时刻。

## 5. 求解在链上的位置

逆运动学不在 SDK 里做，也不在头显里做。`teleop_manager_v2` 只用 Pinocchio 做正运动学，把末端位姿发布出去供头显显示。逆解在 `qp_controller`：读 MJCF，按 `ik_tasks.yaml` 的 frame / CoM 任务做加权最小二乘，约束来自速度限幅、碰撞对和 CoM 支撑多边形，用 daqp 求关节速度，再以 `pinocchio::integrate` 推进 `q`。反编译记录的积分步长是 dt = 0.004 s。ROS 侧输出频率另由机型 yaml 的 `control_frequency_hz` 决定：Luna 500 Hz，Skye 250 Hz。失败时清掉上一帧速度。

SDK 库里有一整套 `FX_L1_Kinematics_*` 和干涉检测。Core 与 Tool 的二进制都没有导入这些符号。Apex 的运动学模型是仓库里的 MJCF / Pinocchio，不是控制器里的那一套。

绝对手部目标要和 QP 的任务定义一致。launch 查看 `ik_tasks.yaml`：若手部任务是相对躯干的 `relative_frame`，就把 `absolute_hand_hook_relative_to_torso` 和 `torso_frame_name` 传给 `teleop_manager_v2`。手部目标因此在进 QP 之前就表达在躯干系里。

## 6. 反馈回路

反馈有两条，用途不同。

- **关节反馈** `info/joint_feedback`、`info/robot_state`：`marvin_robot_node` 从 SDK 的 1 kHz 实时帧读出，给 QP 做门控和接管对齐，也给 UI 的 3D 模型（经后端白名单转发 `joint_states`）。
- **末端反馈** `info/teleop_eef_left/right`：`teleop_manager_v2` 的 FK 结果，经 `controller_udp` 变成 UDP 9002/9003 的 JSON。这是显示用的跟踪位姿，不是控制器的实测末端。1.1.7.4 起这两路话题名由参数 `eef_feedback_topic_left/right` 指定。

控制器里的实测关节角回到主机要经过 SDK。UI 看不到 3721 的原始帧。

## 7. 这条链上还没还原的部分

人体段到机器人 frame 的具体变换、QP 目标函数的逐行拼装、底盘闭环的细节，重建时是推断或自选默认值。用这套源码对照原版行为时，以 [TELEOP.md 第 5.2 节](../REVERSE_ENGINEERING/TELEOP.md) 的差异表为准。交付二进制的数据流拓扑不受这些未还原公式影响：节点顺序、话题名和门控条件是观察。
