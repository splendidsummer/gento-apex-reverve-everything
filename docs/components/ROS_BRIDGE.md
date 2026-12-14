# ROS 桥设计

日期：2026-11-12。整张 ROS 图、话题和控制服务见 [ROS.md](ROS.md)。周期、参数和内存布局见 [逆向记录](../REVERSE_ENGINEERING/ROS.md)。SDK 调用见 [SDK 与控制器](SDK_AND_CONTROLLER.md)。

`marvin_robot_node` 是 ROS 图和运动控制器之间的唯一进程。上游把关节目标放进话题；这个节点决定本周期发不发、用位置接口还是 PD 接口、以及单位如何换算。

## 1. 在图里的位置

```mermaid
flowchart LR
  JCM["joint_cmd_mux"] -->|"joint_cmd_A/B/body/head"| N["marvin_robot_node"]
  N -->|"joint_feedback, robot_state, joint_states, imu0"| UP["QP、后端、UI"]
  N -->|"23 个 FX_L1_*"| SDK["libGentoSDK.so"]
  SDK -->|"UDP 3720–3727"| C["控制器"]
```

节点内部是两个对象：

- `MarvinRobot` 封装 SDK：连接、模式、读反馈、`PosCmd`。`System_Link` 只从 `init` 进来，`SetJointPosCmd` 只从 `PosCmd` 进来。
- `MarvinRobotNode` 拥有订阅、服务和控制定时器。定时器周期由参数 `pd_cmd_cycle_time_ms` 决定。

原版是单线程 executor。定时器、订阅和服务在同一线程。`set_mode` 里的等待加上 SDK 的切换超时，最坏会让控制回路停发约 10 秒；未连接时定时器里还有一次 5 秒睡眠。重建版改成两个回调组和一把递归锁，见文末。

## 2. 一个控制周期

原版 `timer_ctrl_callback` 的顺序是：

1. 未连接时打一条警告，然后 `usleep(5 s)`。节点是单线程 executor，这 5 秒里服务也不执行。
2. `ReadRobotState`。某个启用部件读失败就打节流警告并从这个函数返回；定时器不看返回值。
3. `mode_ok && ready` 时调用 `PosCmd`。反馈失败不会清掉这两个标志，所以仍会用上一周期的目标下发。

`ReadRobotState` 在读成功时还做：

- 发布 `info/imu0`。姿态四元数填 0，协方差第一项为 −1，表示没有姿态。角速度从度每秒换成弧度每秒。线加速度原样发布，单位未知。
- 未 ready 时，每个周期把指令目标写成当前反馈，避免进入 ready 后第一帧跳变。
- 发布 `info/joint_feedback`，以及控制器实际执行的指令 `info/controller_cmd_pos_A/B`。
- 每 5 个周期发布 `joint_states` 和 `info/robot_state`，并重算 `mode_ok`。

`mode_ok` 只检查左臂、躯干、升降是否落在 yaml 的可动模式里，不检查右臂和头。`info/robot_state` 的 6 个数顺序是左臂、右臂、头、躯干、升降、保留。未 ready 时 6 个数都是 −1。

`PosCmd` 的规则：

- 关节角从弧度换成度。升降乘 1000 后下发。
- 左臂、右臂、头、躯干、升降按对象内的启用标志分别下发。某一部位未启用就不会出现在 UDP 指令里。
- 双臂和躯干先问 `FX_L1_Fbk_CurrentState`。返回 `0xb`（API 层的 PD）时走 `SetJointPosPDCmd`，否则走 `SetJointPosCmd`。
- 升降和头总是走 `SetJointPosCmd`。头的下发顺序是 `[h1, h0, h2]`，读回时同样交换。

原版不对指令做有限值检查，yaml 里即使写了限位键，节点也不声明它们。任意数值会进 SDK。

## 3. 两套状态，两种用途

| | API 层 | 实时帧 |
|---|---|---|
| 来源 | `FX_L1_Fbk_CurrentState` | `ROBOT_RT` 里的 `m_CurState` |
| 类型 | `FXStateType` | `ArmState` / `BodyState` |
| PD / 力矩 | 11 | 2 |
| 谁用 | `PosCmd` 选择下发接口 | `mode_ok`、`info/robot_state`、`get_faults` |

yaml 里 `arm_supported_control_modes: [2, 3]` 的意思是实时码“力矩/PD 或协作释放”，不是 API 码里的 2（关节阻抗）。遥操层只看发布出来的实时码。

`info/robot_state` 的顺序是左臂、右臂、头、躯干、升降、保留。未 ready 时全是 −1。QP 用下标 3 和 4 判断躯干和升降是否可动。驱动层自己的 `mode_ok` 用下标 0、3、4，不看右臂和头。

模式服务的参数和内部目标数组也不是同一套数。`set_mode` 的 `data` 用 0 空闲、1 位置、3 阻抗/PD。`mode1_targets` / `mode3_targets` 的顺序是 `[arm, head, body, lift]`，取值 0 空闲、1 位置、2 PD、3 协作释放。

## 4. 模式切换的时序是节点的一部分

`set_mode` 不是一次 SDK 调用。

- 位置模式：先切双臂（速度比和加速度比都是 10），等 500 ms，再切躯干、升降、头，最后再等 100 ms。
- PD 模式：先给双臂下 `SetJointKD`（这时才读 ROS 参数 `left_pd` / `right_pd`），等 100 ms，切双臂（速度比和加速度比都是 100），等 500 ms，再切其余部件，最后再等 100 ms。

构造阶段双臂 K/D 用的是 `MarvinRobot` 内部默认值。只改 yaml 而不调用 `set_mode 3`，PD 增益不会更新。`speed_ratio` / `accel_ratio` 只作用在躯干和升降上；双臂和头在切换时写死。

服务成功时 `error_code` 仍是 −1，调用方要看 `success`。没有服务把 `ready` 置回 false。

版本在 `init` 时检查：SDK 必须正好是 `0x040701`；SDK 与控制器的主版本、次版本必须一致，补丁号可以不同。机型名来自控制器参数 `R.BASIC.Name`，不在这个节点里识别；识别发生在 SDK 的 `Link` 里。

## 5. 话题与服务

全部在命名空间 `tj` 下。

| 类别 | 名称 | 合同 |
|---|---|---|
| 订阅 | `control/joint_cmd_A`、`control/joint_cmd_B` | 左右臂各 7 维，弧度 |
| 订阅 | `control/joint_cmd_body` | 前 `lift_n` 维是升降（米），后面是躯干，合计不超过 6 |
| 订阅 | `control/joint_cmd_head` | 前 `head_n` 维；进 SDK 前交换前两轴 |
| 发布 | `info/joint_feedback` | 每周期，SensorData QoS |
| 发布 | `info/robot_state` | 每 5 周期，6 个实时状态码 |
| 发布 | `joint_states` | 顺序：左臂 7、右臂 7、升降、躯干、头 |
| 发布 | `info/imu0`、`info/joint_temperatures`、`info/robot_info`、`info/controller_cmd_pos_*` | 反馈与控制器实际执行的指令 |
| 服务 | `control/set_ready` | 目标对齐到反馈，`ready = true` |
| 服务 | `control/set_mode` | 0 / 1 / 3 |
| 服务 | `control/clear_fault`、`control/get_faults` | 清故障、读伺服错误 |

订阅 QoS 是 `KeepLast(1)`、best_effort、volatile。上游若用 reliable，这条指令链会不通，而且没有应用层报错说明是 QoS。

`joint_states` 是给 UI 和可视化的；控制门控用的是 `info/robot_state` 和 `info/joint_feedback`。两边的关节顺序不一样，不能用同一个下标去读。

## 6. 机型是一份 yaml，不是分支代码

节点按参数决定启用哪些部件。已核对的配置：

| 机型 | 关节 | `mode3` 目标 `[arm, head, body, lift]` |
|---|---|---|
| Luna V2 / V3 | 双臂 + 头 2 + 躯干 6，无升降 | `[2, 1, 2, 0]`，臂的可动模式 `[1, 2]` |
| Skye V1 / V2 920 | 双臂 + 头 2 + 升降 1 + 躯干 2 | `[2, 1, 1, 1]`，躯干可动模式 `[1]` |
| m3 / m6 | 只有双臂 | yaml 里有节点从不读取的键 |

控制器 IP、PD 周期、各部件增益都在这份 yaml 里。示例 `robot_param_luna_v3_680.yaml` 写的是 `6.6.7.190` 和 2 ms。

节点还会尝试打开 `vcan0` / `vcan1`。失败只打错误日志，不阻止启动。末端工具的实际路径在 Tool 包里，不依赖这次打开是否成功。见 [末端工具](TOOL.md)。

## 7. 退出

原版的 `Shutdown()`（清故障、下伺服、再清故障、断链）是死代码。Ctrl-C 之后伺服保持进入进程时的模式。重建版在 `spin` 返回后调用它。这是行为差异，不是交付包的行为。

## 8. 重建版改变了节点结构的地方

下面几条只存在于 `src/ros/`，不要当成 1.1.7.4 二进制的结构：

- 指令先做有限值检查和限位钳制，再按速度斜坡逼近目标。
- 任一启用部件反馈失败，本周期不下发；连续失败 5 个周期清除 `ready` 和 `mode_ok`。
- 两个回调组加递归互斥锁。锁是因为 SDK 是否线程安全还未知。
- 未连接时不再睡眠 5 秒，改为节流告警后返回。
- 进程退出时下伺服。

接口名、单位、状态码、`set_mode` 的等待顺序和“成功时 error_code 仍为 −1”与原版对齐。
