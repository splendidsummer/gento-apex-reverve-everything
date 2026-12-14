# `ros/` 代码审查报告

> 处理状态（2026-11-10）：本报告中的发现已按用户要求逐项修掉，差异登记在 `README.md` §2.3 的表格里。验证：colcon 编译零警告；假 SDK 冒烟测试覆盖斜坡限速、NaN 拒绝、零时间戳接受、反馈故障注入（`GENTO_STUB_FAIL_RT`）、切模式失败注入（`GENTO_STUB_FAIL_MODE`，现在会以明确错误启动失败）、退出下伺服。下文保留审查时的原始描述与行号（行号已因修改而漂移，仅供对照）。

审查日期：2026-11-10
审查对象：`ros/` 下全部自有代码与配置（`src/`、`tools/`、`README.md`），逆向材料 `re/` 只作证据核对，不作代码质量评价。
审查方式：逐文件人工阅读 + `cppcheck --enable=warning,style,performance,portability` + Python `py_compile` + 既有 colcon 编译/冒烟测试结果复核。

## 结论

**有条件可用，但不建议直接上真机做无人值守运行。**

- 作为"逆向复现"目标，本代码合格：接口、参数默认值、单位换算、状态码、调用顺序和时序都与二进制证据对齐，且用假 SDK 实测过 500 Hz 发布、`set_ready → set_mode 3 → get_faults` 和指令回读。
- 作为"你自己要长期维护和上真机"的代码，还差三类东西：**指令安全校验、失联/反馈失败时的停发逻辑、退出下伺服**。这三类在原版里就是缺失或死代码（见下文每条的"来源"标注），复现时被原样保留了。你需要决定是继续 1:1 复刻原版，还是顺手修掉——建议修掉，并在 `README.md` 的"与原版的差异"里登记。
- 没有发现会立即导致崩溃的内存错误（下标越界、空指针）。`cppcheck` 只有风格类提示，无 warning 级别问题；Python 文件语法检查通过。

来源标注：**[原版继承]** 表示该行为在二进制里就是如此，复现是忠实的；**[重建引入]** 表示重建代码自己写出来的问题；**[重建不确定]** 表示该处与原版是否一致还没有证据。

---

## P0 / P1：上真机前应处理

### 1. 关节指令零校验：无 NaN/Inf 检查、无关节限位、无速度限幅 [原版继承]

- `src/marvin_ros_control/src/marvin_robot_node.cpp:668-727`：四个指令回调只做时间戳和 `mode_ok` 两项检查，就把 `positions` 写进指令目标。
- `src/marvin_ros_control/src/marvin_robot.cpp:626-668` `PosCmd`：只做弧度→度换算，直接调用 `FX_L1_Runtime_SetJointPosCmd/SetJointPosPDCmd`。
- 后果：任何能向 `control/joint_cmd_*` 发布消息的进程，都可以发送任意大的位置、NaN 或 Inf，节点会原样下发给控制器。ROS 2 默认无认证，这是整个系统的运动安全边界，目前完全靠上游节点自觉。
- 建议：在回调或 `PosCmd` 前加 `std::isfinite` 检查和每关节的 min/max 钳制（限位值需要从 SDK 配置或 `.MvKDCfg` 里确认，属"未知"，不要猜）。

### 2. 反馈读取失败时，仍会继续下发上一次的指令 [原版继承，可能更严重]

- `marvin_robot_node.cpp:359-363`：`ReadRobotState` 在任一部件反馈失败时打节流 WARN 后直接返回。
- `marvin_robot_node.cpp:326-337`：`timer_ctrl_callback` 不检查 `ReadRobotState` 是否成功，只要 `mode_ok_ && ready_` 仍为 true（它们是上一个成功周期留下的旧值），就继续调用 `PosCmd` 用旧目标下发。
- 后果：控制器反馈中断、SDK 返回空指针这类故障下，节点不会停发，机器人保持最后一条 PD/位置指令。
- 建议：`ReadRobotState` 返回 bool，失败时本周期不下发，并连续失败 N 次后自动 `ready_ = false`。

### 3. 单线程 executor 被长时间阻塞，控制回路会断粮 [原版继承]

- `marvin_robot_node.cpp:874-887`：`main` 只用 `rclcpp::spin` 单线程执行器。
- `marvin_robot.cpp:476-568` `SetMode`：内部有多处 `usleep(100~500 ms)`，加上每个 `SwitchTo*(…, 2000)` 最长 2 s 超时，一次 `set_mode` 服务最坏可阻塞约 10 s；`ClearFault` 同理（每部件 100 ms + SDK 调用）。
- `marvin_robot_node.cpp:330`：未连接时控制定时器里 `usleep(5000000)`，直接冻结全部回调 5 s。
- 后果：切模式、清故障期间控制定时器不跑，`PosCmd` 断发；这段时间机器人靠控制器自身保持。
- 建议：至少把控制定时器放进独立的 `MutuallyExclusive` 回调组 + `MultiThreadedExecutor`，或把模式切换做成异步状态机。改线程模型前要先确认 SDK 的 `FX_L1_*` 是否线程安全（未知）。

### 4. 进程退出不下伺服 [原版继承]

- `marvin_robot_node.cpp:307-320` `Shutdown()` 实现了"清故障→下伺服→清故障→断链"，但没有任何调用者；`main`（874-887 行）退出时只 `rclcpp::shutdown()`。
- 析构链只走到 `MarvinRobot::~MarvinRobot → disconnect()`（`marvin_robot.cpp:113-116`），只断 SDK 链路，伺服保持在当前模式。
- 后果：Ctrl-C 或 launch 关闭后，机器人可能仍处于位置/PD 模式并保持最后指令。
- 建议：在 `main` 的 spin 返回后调用 `node->Shutdown()`，并在 `README.md` 登记这是与原版的差异。

### 5. `robot_jog_gui.py` 与节点的默认配置对不上，按默认流程打开就是"瞎子点动" [重建引入的集成问题；GUI 与节点均为原样拷贝，但组合关系如此]

- GUI 订阅 `info/cmd_pos_A/B/body/head` 作为面板反馈（`scripts/robot_jog_gui.py:104-107`）。
- 节点只有当 `publish_cmd_pos_debug: true` 时才创建这四个发布者（`marvin_robot_node.cpp:261-270`），而全部 8 个 yaml 里该参数都是 `false`。
- 同时，没有任何 launch 文件启动 `robot_jog_gui.py`；`launch/jog.launch.py` 启动的是 `joint_state_publisher_gui`，重映射到 `/control/jog_cmd`，与本节点的指令话题完全无关。
- 后果：按现有 launch/config 启动后，GUI 面板永远显示 0，点动就是从 0 位置附近发阶跃指令；且 GUI 不显示也不管 `ready/mode_ok` 状态，节点丢弃指令时用户看不到原因。
- 建议：给 GUI 单独写一个 launch，并让它启动时带 `publish_cmd_pos_debug: true`（或让 GUI 改订阅 `info/controller_cmd_pos_*` + `info/joint_feedback`）；点动前应检查 `info/robot_state`。

### 6. 构造阶段大部分 SDK 配置调用的返回值被忽略，配错了也能"启动成功" [原版继承]

- `marvin_robot_node.cpp:194-223`：`SetActiveComponents`、`ClearFault`、`SetModeTargets`、`SetMode(0)`、`SetKDA/B/L`、`set_speed_*` 的返回值全部未检查。
- `marvin_robot.cpp:386-407`：`SetKDA/SetKDB` 在 K/D 数组尺寸不对时只向 cout 打一行字，节点继续用内部默认值运行。
- 后果：yaml 里 PD 增益写错长度、模式目标写错个数、切空闲失败等，节点都会正常进入 spin，现场很难排查。
- 建议：构造阶段逐项检查返回值，失败时抛异常并明确指出是哪个参数。

### 7. CAN 桥：线程可在信号中断后永久退出，且任意本地进程可注入 CAN 帧 [部分原版继承]

- `marvin_robot.cpp:274-279`：`forward_to_sdk` 在 `poll` 返回 <0 时（包括 `EINTR`）打 `perror` 后直接 `return`，该转发方向永久停止且无人知道。
- `marvin_robot.cpp:159`：`init` 忽略了 `init_can` 的返回值；`init_can`（255-263 行）即使两个 socket 都打开失败也照样启动两个线程。
- 安全面：`forward_to_sdk` 把 vcan 上收到的任意帧原样转发到手臂末端 CANFD 通道（83-91 行），本机任何进程只要能打开 vcan0/vcan1 就能给末端设备发帧。
- 建议：`poll` 错误时仅 `EINTR` 应重试；转发失败计数并打日志；明确 vcan 的访问权限由系统层（接口权限）控制。

### 8. `mode_ok` 的门控范围与直觉不符 [原版继承]

- `marvin_robot_node.cpp:462-464`：只检查左臂（`cur[0]`）、躯干、升降是否处于允许状态，不检查右臂和头部。
- 后果：右臂处于错误/过渡状态时，指令仍会被下发到右臂。
- 建议：确认这是原厂有意为之还是 bug；至少补上右臂检查，并在差异表里说明。

### 9. 时间戳检查会静默丢掉"没填时间戳"的指令 [原版继承]

- `marvin_robot_node.cpp:663-666`：`check_cmd_timestamp` 为 true 时，`header.stamp` 为 0 的消息会被判定为过期（相差极大）而静默丢弃，没有任何日志。
- 后果：上游节点如果不填 stamp（很常见），表现是"机器人完全不动"且无报错。
- 建议：stamp 为 0 时跳过检查或打一次 WARN；对未来时间戳目前不做检查，可一并加上限。

---

## P2：正确性与一致性

### 10. 配置数据错误：Luna v3 三个 yaml 的 `robot_type` 都写成了 `Gento_Luna_v2` [原样拷贝自原包]

- `config/robot_param_luna_v3_615.yaml`、`robot_param_luna_v3_680.yaml`、`robot_param_luna_v3_750.yaml` 的 `robot_type` 都是 `Gento_Luna_v2`。这会原样进入 `info/robot_info` 和启动日志，机型判读方会读到错误机型。612/680/750 三个文件除此之外完全相同，差异化配置实际不存在。
- m3/m6 的 yaml 里有节点从不读取的键（`left_base_name`、`elbow_ref_dir` 等），容易让维护者误以为在生效。

### 11. `set_mode` 失败路径里调用 `ReadRobotState()` 有副作用 [重建不确定]

- `marvin_robot_node.cpp:809`：失败时调 `ReadRobotState()` 读取状态用于拼错误信息，但该函数同时会发布 `joint_feedback`、更新指令目标（未 ready 时）、递增周期计数并可能顺带发布一帧 `robot_state`。作为"查询"用它名不副实。
- 建议：失败路径改为只调 `MarvinRobot::ReadState_*` 或直接 `GetState`，不要走发布流程。

### 12. IMU 消息的姿态四元数是非法值 [原版继承]

- `marvin_robot_node.cpp:537-542`：`orientation` 填 (0,0,0,0)，模长为 0，不是合法四元数；仅靠 `orientation_covariance[0] = -1` 表示无姿态。部分下游（如 robot_localization）对非法四元数会直接报错。
- 建议：填单位四元数 (0,0,0,1) 并保留 covariance[0] = -1 语义，差异登记。

### 13. 死代码较多，容易误导维护者 [原版继承 + 重建保留]

- 节点：`info/robot_cmd_state` 发布者创建了从不发布（`marvin_robot_node.cpp:272-273`）；`tool_channel_open_`、`mode_switch_done_` 只写不读（头文件 124、135 行）；`Shutdown()` 见第 4 条。
- `MarvinRobot`：`GetJointHome_A/B`、`emptyCmd`、`sdk_write_canA/B`（且恒返回 true，忽略 SDK 返回值，`marvin_robot.cpp:341-351`）、单参数 `GetState` 均无调用者；反馈缓存 `arm_a_pos_` 等（头文件 108-111 行）、`robot_ip_`、`arm_low_speed_flag_` 只写不读。
- 建议：要么删掉并在差异表登记，要么在头文件注明"对应二进制符号 XXX，未被调用，保留为复刻占位"。

### 14. 假 SDK（stub）本身有数据竞争，且会给出偏乐观的测试结论 [重建引入]

- `tools/gento_sdk_stub/gento_sdk_stub.cpp:12-13, 103-106`：`FX_L1_Fbk_GetRT/GetSG` 把全局结构指针直接交出去，节点的读取与 stub 内部 `set_pos` 的加锁写并发进行，是数据竞争（严格意义上的 UB），高频下可能读到撕裂的 float。
- stub 所有调用都成功、反馈即指令回显，因此"同步到反馈""指令回读"这类测试近乎同义反复；测不出 SDK 报错、超时、反馈缺帧等路径。
- 建议：至少给 stub 加一个"故障注入"开关（环境变量控制返回错误码/空 RT），并把 README 中"冒烟测试通过"的覆盖范围写清楚（目前已写了部分）。

### 15. 实时性：控制回路里每周期都有堆分配 [重建引入/继承各半]

- `marvin_robot.cpp:680-789`：`ReadState_*` 每周期构造 3~9 个 `std::vector` 并逐个 `push_back`（无 `reserve`）；`ReadRobotState` 还要组装完整的 `JointState/Jointfeedback`。2 ms 周期下这会带来可观测的抖动，原版伪代码里同样是 vector 出参，所以部分是继承的。
- 建议：反馈数组改成固定大小的 `std::array` 出参或复用成员缓冲。

---

## P3：构建、文档与可维护性

### 16. 构建系统

- `src/marvin_ros_control/CMakeLists.txt:21`：`find_library(... NO_DEFAULT_PATH)` 只找 `${GENTO_SDK_ROOT}/lib`，SDK 若装到 `lib/aarch64-linux-gnu` 或用相对前缀安装会直接失败；报错信息够明确，可接受。
- `CMakeLists.txt:51-53`：只设了 `INSTALL_RPATH`，从 build 目录直接跑可执行文件找不到 `libGentoSDK.so`，需要手设 `LD_LIBRARY_PATH`。
- `CMakeLists.txt:26`：用 `GLOB_RECURSE` 把 SDK 的全部头文件目录都加进 include 路径，头文件更新后要重跑 cmake 才生效；且 `Common`、`Interf` 这类通用目录名有和其它库同名头文件冲突的长期风险。这是 SDK 头文件互相裸名 include 逼出来的办法，建议在注释里写明原因（已部分写明）。
- `package.xml` 里 `exec_depend` 了 `marvin_description`，但该包不在本仓库内，单独 `rosdep install` 本工作区会失败；README 已说明需另行拷贝，建议同时在 launch 层面临时提供一个只含 `marvin_robot_node` 的最小 launch，免得新机器上第一步就卡住。
- 全仓库没有任何测试和 lint 配置（`marvin_msgs` 包里接口多且杂：14 msg + 8 srv，其中大半与本节点无关，是从上游整包搬来的）。建议至少加：msg/srv 编译冒烟（已有，靠 colcon）、节点对 stub 的启动测试、yaml 参数与 srdf 的一致性检查（如 `config/marvin_robot.srdf` 在本仓库里没有任何代码读取它，属于随包附带文件，建议在 README 注明用途）。

### 17. 文档

- `README.md` 的接口表、参数表、时序和内存布局质量较好，且标注了观察/推断/未知；但"已知怪异行为"一节与实际代码的对应关系建议再对一遍版本号，避免后续改码后文档过期。
- `robot_param_*.yaml` 中 `mode1_targets` 的注释 `#arm head body lift` 是维护时唯一的人类可读顺序提示，建议在 README 参数表里再次强调这个顺序与 `SetModeTargets` 的数组顺序一致（已写入 README，此处确认无误）。

### 18. `cppcheck` 结果（供参考）

- 仅 5 条 style/performance 提示：`marvin_robot.cpp:646` 变量作用域、`marvin_robot.cpp:764` 可用 `std::transform`、`marvin_robot_node.cpp:56-64` 参数成员可在初始化列表赋值（但 `declare_parameter` 必须在基类构造之后调用，实际改不了，属误报）。
- 无内存、安全类告警。Python 文件 `py_compile` 通过，launch 文件均可正常生成 `LaunchDescription`（build 时已验证）。

---

## 建议的修复优先级

| 顺序 | 事项 | 条目 |
|---|---|---|
| 1 | 上真机联调前：指令有限性/限位检查、反馈失败停发、退出下伺服 | 1、2、4 |
| 2 | 首次真机运行前：构造期返回值检查、右臂门控确认、时间戳为 0 的处理 | 6、8、9 |
| 3 | 交付前：jog GUI 的 launch 与话题打通、Luna yaml 机型改正、executor 阻塞治理方案评估 | 5、10、3 |
| 4 | 持续维护：死代码标注/删除、stub 故障注入、补测试与 lint、实时性优化 | 13、14、16、15 |
