# Wuji 一代灵巧手（C++ `wujihand_driver_node` + `libwujihandcpp.so` 1.5.1）静态逆向笔记

范围：仅一代 USB 直连路径（`tool_type=wuji/wujihand`）。二代 `wuji2_driver.py`（以太网）不在本文。
方法：纯静态（`llvm-objdump-14`、`nm -C`、`readelf`、`strings -t x`、python 脚本解析 adrp+add / R_AARCH64_RELATIVE vtable）。未运行二进制。

标记：**观察** = 直接从反汇编/字符串/文件读出；**推断** = 由观察推理得出；**未知** = 未能确定。

路径前缀 `$I = _re/tool/root/opt/kernelmind/apex_tool/install`。

---

## 0. 结论速览

- 观察：节点名 `wujihand_driver`（launch 覆盖为 `wujihand_driver_<serial>`，命名空间 `/tj`）。
- 观察：**不实现** Apex 通用夹爪接口：二进制中没有 `gripperValueL/R`、`gripper_feedback_*`、`_err`、`reset_grippers`、`footkey2`、`Float32`、`Trigger` 等字符串。输入是 `sensor_msgs/JointState`（20 个关节位置，弧度），面向手套重定向（Tool 声明 `requires_glove=1`）。
- 观察：手部话题是**全局** `/hand_<left|right>/...`（不在 `/tj` 下）；脚踏/回放/回零状态话题默认 `<ns 或 /tj>/control/footkey` 等。
- 观察：USB VID `0x0483`、PID 不限（-1），按 `serial_number` 选设备；launch 侧筛选 `0483:2000`。
- 观察：控制模式为 SDK 的 realtime PDO 位置控制（`Hand::realtime_controller<true>(filter::LowPass)`），一阶低通截止频率 = `filter_cutoff_freq`（默认 10 Hz），固件支持时下发到固件滤波，否则主机侧 `FilteredController`。
- 观察：驱动本身**不对命令做关节限位钳位**；`joint_upper_limits/lower_limits` 只是连接后写回的只读信息参数（硬编码值）。

---

## 1. 启动与部署上下文

| 项 | 内容 | 标记 |
|---|---|---|
| launch | `$I/share/apex_tool/launch/tool.launch.py`：`tool_type in {"wuji","wujihand"}` → include `tool_wuji.launch.py`；Wuji 必须 `transport=direct` | 观察 |
| 设备发现 | `tool_wuji.launch.py` 扫描 `/sys/bus/usb/devices/*`，`idVendor==0483 && idProduct==2000`，要求有唯一 `serial`，最多 2 台，排序后每台起一个节点 | 观察 |
| 节点 | `package=wujihand_driver, executable=wujihand_driver_node, name=wujihand_driver_<safe_serial>, namespace=ros_namespace()`（默认 `tj`，`APEX_ROS_NAMESPACE` 可改） | 观察 |
| 参数 | `[wuji.yaml, {footkey_topic, playback_key_topic, go_home_status_topic（经 wuji_control_parameters 规范为 /tj/...）, serial_number}]` | 观察 |
| 退出 | `OnProcessExit` → `Shutdown(reason="Wuji driver exited")`：任一手驱动退出即整个 launch 关闭，不自动重启 | 观察 |
| 配置 | `$I/share/apex_tool/config/wuji.yaml`：`publish_rate 1000.0`、`diagnostics_rate 10.0`、`filter_cutoff_freq 10.0`、`home_duration_sec 2.0`、左右各 20 个 home 位置（弧度） | 观察 |
| 依赖 | `package.xml` 1.0.1：rclcpp、std_msgs、sensor_msgs、wujihand_msgs、jsoncpp、wujihandcpp | 观察 |
| 源文件 | `/src/Apex_Tools/native_ws/src/wujihand_driver/src/wujihand_driver_node.cpp`、`main.cpp`（日志宏字符串） | 观察 |

`main` @ `0x20a80`（观察）：`rclcpp::init` → `make_shared<WujiHandDriverNode>` → `rclcpp::spin`（单线程执行器）→ `shutdown`；构造异常被捕获后以 logger `wujihand_driver` 打印 `"Exception: %s"`（`main.cpp:24`）并 shutdown。

---

## 2. 节点接口（`WujiHandDriverNode::WujiHandDriverNode()` @ `0x287c0`）

### 2.1 参数（declare_parameter 调用点）

| 参数 | 类型 | 默认值 | 调用点 | 说明 | 标记 |
|---|---|---|---|---|---|
| `serial_number` | string | `""` | `0x289c8`（`declare_parameter<char[1]>`） | 传给 `Hand(serial,…)` | 观察 |
| `publish_rate` | double | `1000.0`（`0x408F4…`） | `0x28a58` | 状态发布定时器频率 Hz | 观察 |
| `filter_cutoff_freq` | double | `10.0` | `0x28ab0` | LowPass 截止频率（Hz，推断） | 观察 |
| `diagnostics_rate` | double | `10.0` | `0x28b00` | 诊断定时器频率 Hz | 观察 |
| `footkey_topic` | string | `<ns>/control/footkey` | `0x28bb4` | `<ns>`=`get_namespace()`，若为 `/` 则用 `/tj`（`0x28b4c`–`0x28b70`、`0x296c8`） | 观察 |
| `playback_key_topic` | string | `<ns>/playback_key` | `0x28c50` | 同上 | 观察 |
| `go_home_status_topic` | string | `<ns>/info/go_home_status` | `0x28cec` | 同上 | 观察 |
| `home_duration_sec` | double | `2.0` | `0x28d88` | 回零插值时长 | 观察 |
| `left_home_positions` | double[] | 20×`0.0` | `0x28dd8` | 读取经 `read_position_array_parameter` @ `0x23d44`：必须恰好 20 个、全部有限，否则抛 `" must contain exactly 20 values"` / `" contains a non-finite value"` | 观察 |
| `right_home_positions` | double[] | 20×`0.0` | `0x28ea4` | 同上 | 观察 |
| `handedness` | string | `""` | `0x2932c` | 连接后 `set_parameter` 为 `left/right` | 观察 |
| `firmware_version` | string | `""` | `0x293ec` | 连接后写 `FullSystemFirmwareVersion::to_string()` | 观察 |
| `joint_upper_limits` | double[] | 20×`0.0` | `0x29484` | 连接后写硬编码上限（见 §3.4） | 观察 |
| `joint_lower_limits` | double[] | 20×`0.0` | `0x29548` | 连接后写硬编码下限 | 观察 |

- 观察：`publish_rate`、`diagnostics_rate`、`home_duration_sec`、`filter_cutoff_freq` 须有限且 >0，否则抛 `std::invalid_argument("publish_rate, diagnostics_rate, and home_duration_sec must be positive")`（`0x292b0`–`0x29314` → `0x2b0cc`）。
- 推断：`handedness/firmware_version/joint_*_limits` 是信息性参数（ParameterDescriptor 构造 `0x22b70` 未细查是否 read_only → read_only 属性 **未知**）。
- 观察：成员偏移：`+1248 publish_rate`、`+1256 filter_cutoff_freq`、`+1264 diagnostics_rate`、`+1272 home_duration_sec`、`+1280 left_home[20]`、`+1440 right_home[20]`、`+1088 serial c_str`。

### 2.2 话题 / 服务 / 定时器

基名 `B = "/hand_" + handedness`（`0x296d4`，handedness 来自硬件读取，成员 `+2592`）——**绝对路径，不受命名空间影响**（观察；与 `ros_names.py` 注释 "vendor /hand_* interfaces stay global"、README 一致）。

| 方向 | 名称 | 类型 | QoS | 回调/频率 | 标记 |
|---|---|---|---|---|---|
| Pub | `B/joint_states` | `sensor_msgs/JointState` | `SensorDataQoS` | 由 `publish_state` 定时器发布 | 观察 |
| Pub | `B/hand_diagnostics` | `wujihand_msgs/HandDiagnostics` | `QoS(10)` | 由诊断线程发布 | 观察 |
| Sub | `B/joint_commands` | `sensor_msgs/JointState` | `SensorDataQoS` | `command_callback` @ `0x2c2c0` → `process_joint_command(msg,false)` | 观察 |
| Sub | `B/joint_commands_playback` | `sensor_msgs/JointState` | `SensorDataQoS` | `playback_command_callback` @ `0x2c440` → `process_joint_command(msg,true)` | 观察 |
| Sub | `footkey_topic` | `std_msgs/Bool` | `QoS(10)` | `footkey_callback` @ `0x22754` | 观察 |
| Sub | `playback_key_topic` | `std_msgs/Bool` | `QoS(1).reliable().transient_local()` | `playback_key_callback` @ `0x22740` | 观察 |
| Sub | `go_home_status_topic` | `std_msgs/String`（JSON） | `QoS(1).reliable().transient_local()` | `go_home_status_callback` @ `0x2d480` | 观察 |
| Srv | `B/set_enabled` | `wujihand_msgs/srv/SetEnabled` | 默认 | `set_enabled_callback` @ `0x23390` | 观察 |
| Srv | `B/reset_error` | `wujihand_msgs/srv/ResetError` | 默认 | `reset_error_callback` @ `0x238a4` | 观察 |
| Timer | wall timer，周期 `1e9/publish_rate` ns（默认 1 ms） | — | — | `publish_state` @ `0x2b180`（`0x2a640`–`0x2a688`） | 观察 |
| Timer | wall timer，周期 `1e9/diagnostics_rate` ns（默认 100 ms） | — | — | `publish_diagnostics` @ `0x21130`（`0x2a6c4`–`0x2a70c`） | 观察 |

启动日志：`"WujiHand %s started (serial=%s, state=%.1f Hz, diagnostics=%.1f Hz)"`（`0x2a924`）。观察。

### 2.3 关节命名与顺序

- 观察：`JOINT_NAMES` @ `.bss 0xbf4e8`（静态初始化 `0x20720`）：`finger1_joint1 … finger5_joint4`（20 个，字符串 `0x83cb8`–`0x83de8`）。
- 观察：`to_flat_index(f,j)` @ `0x219a0` = `f*4 + j`。
- 推断（结合 `HandDiagnostics.msg` 注释）：finger1..5 = thumb/index/middle/ring/little，joint1..4 = mcp_abd/mcp_flex/pip/dip。
- 推断：`JointState.name` 用 `JOINT_NAMES`，`position/effort` 在构造中 `_M_fill_insert(20)`（`0x2a8e4`、`0x2a94c`）；`velocity` 未填（为空）——velocity 为空为推断。

---

## 3. 与 libwujihandcpp 的交互

### 3.1 使用的 SDK API（观察，均为 PLT 导入或头文件内联模板）

- `wujihandcpp::device::Hand::Hand(const char* serial, int usb_pid, uint16_t usb_vid, uint32_t mask)` @ `0x69930`（内联模板，弱符号）
- `Hand::realtime_controller<true>(const filter::LowPass&)` @ `0x5aa50` → `std::unique_ptr<IController>`
- `Hand::check_firmware_version()` @ `0x5c9a0`、`Hand::finger(int)` @ `0x45700`、`Finger::joint(int)` @ `0x45670`
- `IController` vtable（通过 `R_AARCH64_RELATIVE` 解析，`FilteredControllerOperator<LowPass,true>` vtable @ `0xb9f68`，`CompatibleControllerOperator` @ `0xb9af8`）：
  - vptr+16 `get_joint_actual_position()`
  - vptr+24 `get_joint_actual_effort()`
  - vptr+32 `set_joint_target_position(const double (&)[5][4])`
- `protocol::Handler`（库导出）：`read_async(int idx, long timeout_ns, cb, Buffer8)`、`write_async(Buffer8 v, int idx, long timeout_ns, cb, Buffer8)`、`get(int idx)`、`disable_thread_safe_check()`、`attach_realtime_controller(IRealtimeController*, bool)`、`init_storage_info`、`start_transmit_receive`、`~Handler`
- `device::Latch::count_up()/wait()/try_wait_internal()`；异常类型 `device::TimeoutError`
- `data::FirmwareVersionData::to_string()` @ `0x5a610`
- 所有 SDO 读写超时：`0x1dcd6500` ns = **500 ms**（观察）。

### 3.2 连接流程 `connect_hardware()` @ `0x279a0`

1. 观察：`new Hand(serial_c_str_or_nullptr, -1, 0x0483 /*1155*/, 0)`（`0x27a00`–`0x27a08`）。即 **VID=0x0483（ST），PID=任意**；serial 为空时传 `nullptr`（`0x279d4`–`0x279e8`）。
2. 观察：`realtime_controller<true>(LowPass{filter_cutoff_freq})`（`0x27a34`–`0x27a44`），存于成员 `+904`；Hand 存于 `+896`。
3. 观察：`Handler::disable_thread_safe_check()`（定时器线程 + 诊断线程并发访问，故关闭 SDK 线程检查；诊断与服务用 `pthread_mutex` 互斥）。
4. 观察：读 `hand::Handedness`（storage idx 0）→ `0`=`"right"`、`1`=`"left"`，其它 → 抛 `"Invalid hardware handedness"`（`0x27ad0`–`0x27ae0`、`0x281c0`、`0x284e8`）。
5. 观察：单侧互斥锁文件 `open("/tmp/apex_wuji_<side>.lock", O_RDWR|O_CREAT|O_CLOEXEC, 0600)` + `flock(LOCK_EX|LOCK_NB)`；失败抛 `"Another Wuji driver already owns side <side>"`（`0x27b0c`–`0x27b6c`、`0x28610`）。
6. 观察：读 `FullSystemFirmwareVersion`（idx 3）→ `to_string()` → 成员 `+2624`。
7. 观察：对 20 个关节 `read_async<joint::ActualPosition>`（idx `33+64f+16j`），结果写入 `+1600`（最近目标）、`+1784`（最近实测）、局部数组，并 `set_joint_target_position(实测)` —— 即**以当前位置作为初始目标**（`0x27c54`–`0x27d6c`）。
8. 观察：对 20 个关节 `write_async<joint::Enabled>(1)`（idx `32+64f+16j`）（`0x27d84`–`0x27dd4`），并把 `enabled[20]`（`+1760`）置 1。
9. 观察：`set_parameter(handedness / firmware_version / joint_upper_limits / joint_lower_limits)`；`connected=true`（`+2584`）；日志 `"Connected to WujiHand (%s)"`。
10. 观察：任意异常 → `"Failed to connect: %s"` → `disconnect_hardware()` → 返回 false；构造函数据此打印 `"Failed to connect to WujiHand hardware"` 并抛 `runtime_error("Hardware connection failed")`，进程退出（→ launch 整体关闭）。

### 3.3 断开 `disconnect_hardware()` @ `0x22cb4`（析构 `0x230e0` 调用）

观察：若已连接，对 20 关节 `write_async<Enabled>(0)` 并等待 → 销毁 controller（vtable 析构）→ `~Handler()` → `connected=false` → `close(lock_fd)` → `join` 诊断线程 → `"Disconnected from WujiHand"`；异常打印 `"Error during disconnect: %s"`。

### 3.4 关节限位（信息参数）

观察（`0x27bfc`–`0x27cac`，常量 `0x905b0` = `{1.57, 1.57}`）：
- 每指 joint1（index 0/4/8/12/16，推断为 mcp_abd）：`[-0.5, +0.5]` rad
- 其余关节：`[0.0, 1.57]` rad
- 存于成员 `+2264`（upper[20]）/`+2424`（lower[20]），连接后写入 `joint_upper_limits/joint_lower_limits` 参数。
- 观察：`process_joint_command` / `send_target_positions` / `update_home` 中**未引用**这两个数组 → 驱动不做钳位。是否由固件钳位：**未知**。

### 3.5 命令路径：`process_joint_command(msg, is_playback)` @ `0x2b620`

观察：
1. 校验：`position` 非空且 `≤20` 项；所有值有限（与 `DBL_MAX` 比较 `fabs`）；若 `name` 非空则 `name.size()==position.size()`。否则 WARN `"Rejected malformed joint command"`（`0x2b8d4`）。
2. 未连接 → WARN 限频 `"Cannot send command: hardware not connected"`。
3. `control_enabled`（`+2658`）为假 → DEBUG 限频 1 s `"Ignoring joint command: footkey/playback control disabled"`。
4. 模式隔离：`playback_active`（`+2657`）与 `is_playback` 不一致时丢弃：`"Ignoring live joint command during playback"` / `"Ignoring playback joint command while playback is inactive"`（DEBUG 限频 1 s）。
5. 以上一次目标（`+1600`）为底：
   - `name` 为空：按顺序覆盖前 `min(n,20)` 个关节；
   - `name` 非空：对每个 name 与 `JOINT_NAMES[k]` 或 `handedness + "_" + JOINT_NAMES[k]`（如 `left_finger1_joint1`）匹配，匹配者覆盖；未匹配名**静默忽略**。
6. 调用 `controller->set_joint_target_position(double[5][4])`，并更新 `+1600`。
- 推断：单位为弧度（与 limits 1.57、home 配置值一致）；控制为纯位置目标（无速度/力矩前馈，不使用 `effort/velocity` 字段）。
- 输入不是 gripperValue 标量，不做重定向；20 个关节值直接来自上游（推断为 Core 手套重定向程序，`TOOL_CAPABILITIES_NAMESPACE.md` 中 `requires_glove=1`）。

`send_target_positions(std::array<double,20>)` @ `0x21910`：复制为 `[5][4]` → vptr+32。观察。

### 3.6 使能门控（footkey / playback_key）

观察，标志位：`+2656 footkey`、`+2657 playback_key`、`+2658 control_enabled`、`+2696 home_active`、`+2697 home_latch`、`+2698 footkey_released_after_home`。

- `playback_key_callback` @ `0x22740`：`playback_key = msg.data` → `update_control_enabled()`。
- `footkey_callback` @ `0x22754`：`footkey = msg.data`；若 `home_latch`：收到 `false` → `released=1`；之后收到 `true` 且 `released` 且非 `home_active` → 清 latch，INFO `"Footkey re-armed after Wuji home"`。然后 `update_control_enabled()`。
- `update_control_enabled()` @ `0x22210`：`enabled = !home_active && !home_latch && (footkey || playback_key)`（原子 swap）。
  - 上升沿日志：`"Control enabled by footkey and playback_key"` / `"...by footkey"` / `"...by playback_key"`；
  - 下降沿（且非回零中）→ `hold_actual_positions()`，`"Control disabled; holding measured joint positions"`。
- `hold_actual_positions()` @ `0x21fb4`：以 `+1784`（`publish_state` 最近读到的实测位置）为目标下发并写入 `+1600`；未连接时 `"Control disabled while hardware is unavailable"`。
- 观察：**不订阅 `/tj/control/footkey2`**；只用 `footkey_topic`（默认 `/tj/control/footkey`）。
- 观察：门控只影响 ROS 命令是否被下发，**不改变电机 Enabled 状态**（关节使能只在 connect/disconnect/SetEnabled 中写）。

### 3.7 回零（与机械臂 go-home 联动）

- `go_home_status_callback` @ `0x2d480`：jsoncpp 解析 `std_msgs/String`，要求对象且含 string `state` 与 uint64 `motion_id`，否则 WARN 限频 5 s `"Ignoring invalid go-home status JSON: %s"`。观察。
  - 首条消息只记录 `motion_id` 作为基线（`+2680` 标志），不触发（避免 transient_local 残留的 `running` 误触发）——观察逻辑，动机为推断。
  - `state=="running"` 且 `motion_id` 与上次不同 → `tracking=1`、`start_home(motion_id)`。
  - `state ∈ {canceled, failed, timeout}` 且正在跟踪同一 `motion_id` → 停止：`home_active=0`、`hold_actual_positions()`、`released = !footkey`，WARN `"Wuji home stopped because arm home state is %s"`。
  - `state=="idle"` → 结束跟踪（若跟踪中走同一停止路径）。
- `start_home(motion_id)` @ `0x219b0`：起点 = `+1784`（实测），终点 = `left_home_positions`（`handedness=="left"`）否则 `right_home_positions`；`home_active=1, home_latch=1, released=0, control_enabled=0`，记录 `steady_clock::now()`；INFO `"Starting Wuji %s home for motion_id=%llu (%.2f s)"`。观察。
- `update_home()` @ `0x21c54`（每个 `publish_state` 周期调用）：`s = elapsed_ns/1e9/home_duration_sec`，夹到 `[0,1]`，平滑步 `a = s²(3−2s)`，`target = start + (goal−start)·a` → `set_joint_target_position`；`s≥1` 时 `home_active=0`，INFO `"Wuji %s home target sent (arrival not verified); release and press footkey to resume live control"`。观察。
  - 观察：不校验到位；回零完成后需踏板"松开→踩下"才能恢复实时控制。

### 3.8 状态与诊断发布

- `publish_state()` @ `0x2b180`：若连接且有 controller：`update_home()` → `pos = get_joint_actual_position()`、`eff = get_joint_actual_effort()`（各 20 个，原子读）→ 填 `JointState.header.stamp=now()`、`position`、`effort`；同时把 position 复制到 `+1784`。`frame_id`：**未知**（未见赋值）。观察。
  - 推断：`get_joint_actual_effort` 单位为电流 A（HandDiagnostics 注释 "effort limit (A)"；SDK 字符串 `"Effort feedback requires firmware version >= 1.2.0"`）。
- `publish_diagnostics()` @ `0x21130`：若连接且无诊断任务在跑（原子标志 `+2659`），启动 `std::thread`（lambda @ `0x2c5c0`，句柄 `+2664`，下次进入先 join）。观察。
  - lambda 加锁后：`hand::Temperature`（idx 11）→ `system_temperature`，`hand::InputVoltage`（idx 12）→ `input_voltage`（阻塞 500 ms）；每关节 `joint::Temperature`（joint 偏移 8）、`joint::ErrorCode`（偏移 10，uint32）、`joint::EffortLimit`（偏移 6，double→float），用 `try_wait` 检查结果；`enabled[k]` 取 `+1760`（**最后一次成功使能请求**，非实测，与 msg 注释一致）。`header.stamp=now()`，`handedness=+2592`。观察。
  - 任何读失败：WARN 限频 5 s `"Error reading diagnostics: %s"`。观察。

### 3.9 服务

- `set_enabled_callback` @ `0x23390`（加锁）：未连接 → `success=false, "Hardware not connected"`；`finger_id` ∈ 0–4 或 255，`joint_id` ∈ 0–3 或 255，否则 `"Invalid finger_id"`/`"Invalid joint_id"`。按单关节 / 整指 / 全手写 `joint::Enabled(req.enabled)`，更新 `enabled[]`，消息 `"Joint updated"` / `"Finger joints updated"` / `"All joints enabled"`/`"All joints disabled"`；异常 → `"Error: <what>"`。观察。
  - 观察：`finger_id=255` 时忽略 `joint_id`（直接全手，`0x236a0` 起遍历 idx 32..416 步 16/64）。
- `reset_error_callback` @ `0x238a4`：同样的 id 校验，写 `joint::ResetError(1)`（joint 偏移 9，idx `30+64f+16j`），消息 `"Joint error reset"` / `"Finger errors reset"` / `"All errors reset"`。观察。
- 观察：**无** `std_srvs/Trigger` `reset_grippers`；复位只有上面两个厂商服务。

### 3.10 错误处理与超时汇总

| 场景 | 行为 | 标记 |
|---|---|---|
| 连接/初始化失败 | 抛异常 → 进程退出 → launch Shutdown | 观察 |
| SDO 读写 | 500 ms 超时（`device::TimeoutError`） | 观察 |
| 诊断读失败 | WARN 5 s 限频，继续 | 观察 |
| 运行中 USB 断开 | 驱动侧无重连逻辑；SDK 打印 `"Failed to re-submit receive transfer: Device disconnected. Terminating..."`；节点后续行为 **未知**（推断：反馈停止更新，命令无效） | 观察+推断 |
| 关节故障 | 通过 `ErrorCode` 出现在 `hand_diagnostics.error_codes`；SDK 自身日志 `"Joint Motor F{}J{} Reports an exception: {}."` 及故障表（见 §4.4）；驱动不自动复位/去使能 | 观察 |
| 命令超时/看门狗 | 驱动无命令新鲜度超时；停止发命令时保持最后目标 | 观察（未见相关逻辑）|

---

## 4. `libwujihandcpp.so` 概览

### 4.1 基本信息（观察）

- SONAME `libwujihandcpp.so`；NEEDED：`libusb-1.0.so.0`、`libpthread`、`libm`、`libc`。
- 版本字符串 `"1.5.1"` @ `0x119480`，`"SDK v{} initialized"` @ `0x119488`。
- 编译器：`GCC 14.2.1 (Red Hat 14.2.1-10)`（.comment），静态内嵌 spdlog、std::format。
- 导出符号仅 ~110 个；`device::Hand/Finger/Joint`、`DataOperator`、`FilteredController` 等为**头文件模板**，内联进驱动二进制（驱动中可见弱符号）。

### 4.2 导出 API（观察，`nm -D --defined-only`）

- `wujihandcpp::protocol::Handler`：`Handler(uint16 vid, int pid, const char* serial, size_t storage_count)` @ `0x34a60`；`init_storage_info(int, StorageInfo)`；`start_transmit_receive()`；`read_async / write_async / read_async_unchecked / write_async_unchecked`；`get(int)`；`raw_sdo_read(uint16 index, uint8 sub, ns)`、`raw_sdo_write(index, sub, const void*, size, ns)`；`attach_realtime_controller(IRealtimeController*, bool)`、`detach_realtime_controller()`；`realtime_get_joint_actual_position/effort()`、`realtime_set_joint_target_position(double[5][4])`；`start/stop_latency_test()`；`disable_thread_safe_check()`；`~Handler()`。
- `wujihandcpp::device::Latch::{count_up, count_down(bool), try_wait_internal}`。
- `wujihandcpp::logging::{set_log_path, set_log_level, set_log_to_file, set_log_to_console, log, flush}`；环境变量 `WUJI_LOG_TO_CONSOLE`、`WUJI_LOG_TO_FILE`、`WUJI_LOG_LEVEL`、`WUJI_LOG_PATH`，默认日志目录 `$HOME/.wuji/log/`，文件名 `{:%Y%m%d_%H%M%S}_{}.log`。
- `wujihandcpp::data::FirmwareVersionData::{string_length, write_to_string}`。
- 内部（非导出，typeinfo 可见）：`transport::ITransport`、`transport::Usb`、`transport::Usb::TransferWrapper`、`transport::IBuffer`、`protocol::Header`、`protocol::sdo::{ReadResultSuccess<u8/u16/u32/u64>, ReadResultError, WriteResultSuccess, WriteResultError}`、`protocol::pdo::{Header, CommandResult, CommandResultPosCurErr, LatencyTestResult}`。

### 4.3 USB 传输（观察，`transport::Usb`，代码 `0x34a60`–`0x3e0c0`）

- `libusb_init` → `Usb::select_device(vid, pid, serial)` @ `0x3b58c`（遍历设备列表，比较 VID/PID/`libusb_get_string_descriptor_ascii` 序列号；日志 `"{} Serial Number = {} <-- Matched #{}"`、`"Multiple devices found…specify the Serial Number"`）。
- `libusb_detach_kernel_driver(h, 1)` + `libusb_claim_interface(h, 1)`（`0x34b84`–`0x34ba4`）：**接口 1**。
- 发送 transfer：`endpoint=0x01`、`type=BULK(2)`、`flags=0x02`（`0x3dac0`–`0x3dad4`）。
- 接收 transfer：`endpoint=0x81`、`type=BULK`、长度 512（`0x3d888`–`0x3d8c0`）。
- 事件线程：`Usb::Usb(...)::{lambda}` 调 `libusb_handle_events`；收发线程 `Handler::Impl::start_transmit_receive` 使用 `std::jthread/stop_token`。
- VID/PID 常量：库内无硬编码 0x0483（由调用者传入）；驱动传 `0x0483, -1`；launch/udev 限定 `0483:2000`。观察。

### 4.4 协议提示

- 观察：CANopen 风格 **SDO（index/sub-index）+ PDO**：
  - `"SDO object not found: index=0x{:04X}, sub-index=0x{:02X}"`、`"Invalid SDO command specifier: 0x{:02X}"`、`"SDO Read Request/Success: 0x{:04X}.{} ({}), Mode={}, State={}"`
  - `"TPDO 0x01 Received"`、`"TPDO 0x02 Received"`、`"PDO frame invalid: read_id == 0x{:02X}"`、`"Invalid header type: 0x{:02X}"`、`"RX Frame parsing failed at offset {}"`
  - `"Raw SDO write data size must be 1, 2, 4, or 8 bytes"`
- 观察：`StorageInfo` 编码（`Hand::Hand` @ `0x69930`、`iterate_internal` @ `0x69570`、`Finger::init_storage_info_internal` @ `0x5dc70`）：低 16 位 = SDO index，bits16–23 = sub-index，bits24–25 = 宽度码（推断 0=1B,1=2B,2=4B,3=8B），bit32 起为策略位。
- 观察：手级对象（storage idx → SDO）：

| idx | 数据 | SDO | 宽度码 |
|---|---|---|---|
| 0 | Handedness | 0x5090:00 | 0 |
| 1 | FirmwareVersion | 0x5201:01 | 2 |
| 2 | FirmwareDate | 0x5201:02 | 2 |
| 3 | FullSystemFirmwareVersion | 0x5201:03 | 2 |
| 4–9 | ProductSNPart1–6 | 0x5202:01–06 | 2 |
| 10 | SystemTime | 0x520A:01 | 2 |
| 11 | Temperature | 0x520A:09 | 2 |
| 12 | InputVoltage | 0x520A:0A | 2 |
| 13 | RPdoDirectlyDistribute | 0x52A0:03 | 0 |
| 14 | TPdoProactivelyReport | 0x52A0:04 | 0 |
| 15 | PdoEnabled | 0x52A0:05 | 0 |
| 16 | RPdoId | 0x52A4:01 | 1 |
| 17 | TPdoId | 0x52A4:02 | 1 |
| 18 | PdoInterval | 0x52A4:05 | 2 |
| 19 | RPdoTriggerOffset | 0x52A4:06 | 2 |
| 20 | TPdoTriggerOffset | 0x52A4:07 | 2 |

- 观察：关节对象：storage 基址 `21 + 64·f + 16·j`，SDO 基址 `0x2000 + 0x800·f + 0x100·j`（f=0..4, j=0..3）。驱动使用到的偏移（由回调模板名确认）：

| 偏移 | 数据 | SDO（相对基址） | 来源 | 标记 |
|---|---|---|---|---|
| 0 | joint::FirmwareVersion | +0x01:01 | `check_firmware_version` 读 idx 21+… | 观察 |
| 2 | joint::ControlMode | +0x02:01（1B） | `realtime_controller` 写 idx 23+… | 观察 |
| 4 | joint::PositionFilterCutoffFreq | +0x05:13（4B，float） | 同上 | 观察 |
| 6 | joint::EffortLimit | +0x07:02 | 诊断读 idx 27+… | 观察 |
| 8 | joint::Temperature | +0x0B:08 | 诊断读 idx 29+… | 观察 |
| 9 | joint::ResetError | +0x0D:04 | 服务写 idx 30+… | 观察 |
| 10 | joint::ErrorCode | +0x3F:00 | 诊断读 idx 31+… | 观察 |
| 11 | joint::Enabled | +0x40:00（1B） | 连接/服务写 idx 32+… | 观察 |
| 12 | joint::ActualPosition | +0x64:00 或 +0x7A:00（按固件特性选择） | 连接读 idx 33+… | 观察 |

  其它偏移（1,3,5,7,13–15）对应数据类型 **未知**（FirmwareDate 等，推断）。
- 观察：`Hand::Hand` 初始化：注册 storage → `start_transmit_receive()` → `check_firmware_version()`（读手/20 关节固件版本，检查一致性 `"Inconsistent driver board firmware version detected"`，打印 `"Using firmware version: … , SN: …"`，按版本打开特性：`"RPdo directly distribute enabled"`、`"TPdo proactively report enabled"`、`"Exception detect enabled"`、`"Firmware filter enabled"`）→ 全部关节 `Enabled=0` → `ControlMode = 9 或 6`（按特性 `csel`，`0x69af4`–`0x69b0c`）→ PDO 配置（RPdoId=1、TPdoId、PdoInterval（附近出现常量 2000 与 1000，最终取值未确定）、PdoEnabled=1、TPdoProactivelyReport=1）。版本阈值具体数值：**未知**（见 `0x5cb44 0x44000103`、`0x5cccc 0x4A000406` 常量，含义未解码）。
- 观察：`realtime_controller<true>(LowPass)` @ `0x5aa50`：
  - 若固件滤波可用（`Hand+8` 标志）：给 20 关节写 `PositionFilterCutoffFreq = (float)cutoff`，用 `CompatibleControllerOperator`（直通）；
  - 否则：读 20 关节 `ActualPosition` 作为初值，构造主机侧 `FilteredController<LowPass,true>`（504 B，`setup(double)` @ `0x2fa50`、`step(JointPositions*)` @ `0x33c80`）包在 `FilteredControllerOperator` 中；
  - 随后（观察）：`ControlMode=5`、`RPdoId=1`、`TPdoId=2`、`PdoInterval=2000`、`PdoEnabled=1`，检查 20 个逐关节标志（`sp+48..67`，`0x5afbc`–`0x5b05c`）后 `attach_realtime_controller(ctrl, true)`，之后还有若干 `joint::Enabled` 写入（`0x5b0f8` 起）。推断：这些标志/写入用于在切换模式前后保存并恢复各关节使能状态，细节未完全确认。
  - 推断：`ControlMode=5` 为 PDO 实时位置模式；`PdoInterval=2000` 单位为 µs（500 Hz）——两者含义均为推断，未见文档。
  - 推断：`<true>` 模板参数表示启用上行反馈（实测位置/电流随 TPDO 回传；`pdo::CommandResultPosCurErr` = 位置+电流+错误）。
- 观察：帧头字节布局、校验方式：**未知**（未反汇编 `protocol::Header` 解析代码）。
- 观察：关节故障描述表（ErrorCode 位的文字）：`ADC failure`、`Driver communication fault`、`Driver fault reported`、`Encoder1 communication fault`、`Encoder1 noise detected`、`Bus overvoltage`、`Bus undervoltage`、`Transmission slip detected`、`Phase overcurrent`、`Overtemperature`（提示 `Try improve cooling and reduce load.`）、`Board info invalid`、`Encoder2 communication error`、`Encoder2 noise detected`、`Flash erase/verify/write error`、`User config verification failed`、`Flash write count limit reached`。位号映射：**未知**。

---

## 5. `wujihand_msgs` 定义（观察，`$I/share/wujihand_msgs/`）

只有 1 个 msg + 2 个 srv（无 Joint/Command 自定义消息，命令用 `sensor_msgs/JointState`）。

`msg/HandDiagnostics.msg`
```
std_msgs/Header header
string handedness            # "left" or "right"
float32 system_temperature
float32 input_voltage
# 20 joints: thumb(0-3), index(4-7), middle(8-11), ring(12-15), little(16-19)
# Each finger: mcp_abd, mcp_flex, pip, dip
float32[20] joint_temperatures
uint32[20] error_codes
bool[20] enabled             # Last successful enable request, NOT measured hardware state
float32[20] effort_limits    # Current effort limit settings (A)
```

`srv/SetEnabled.srv`
```
uint8 finger_id   # 0-4, 255 = all fingers
uint8 joint_id    # 0-3, 255 = all joints
bool enabled
---
bool success
string message
```

`srv/ResetError.srv`
```
uint8 finger_id   # 0-4, 255 = all fingers
uint8 joint_id    # 0-3, 255 = all joints
---
bool success
string message
```

---

## 6. 与 Apex 通用夹爪接口的关系

- 观察：不订阅 `/tj/control/gripperValueL/R`，不发布 `/tj/info/gripper_feedback_L/R`、`_err`，不提供 `/tj/control/reset_grippers`，不订阅 `/tj/control/footkey2`。
- 观察：使用 `/tj/control/footkey`（Bool）作为实时控制门控、`/tj/playback_key`（Bool）作为回放门控、`/tj/info/go_home_status`（JSON String）联动回零。
- 推断：Core 的手套重定向程序（本包不包含，见 `COMMON_RUNTIME.md`）直接发布 `/hand_left|right/joint_commands`；回放流程发布 `/hand_*/joint_commands_playback`。上游发布者在本包内 **未知**。

---

## 7. 未知与后续可做

- ParameterDescriptor（`0x22b70`）是否设置 read_only / 描述文字：未查。
- `ControlMode` 取值 5/6/9 的语义、`PdoInterval` 单位、固件版本阈值常量的解码。
- USB 帧格式（`protocol::Header`、PDO 帧布局、`read_id` 含义）。
- ErrorCode 各位与故障文字的对应。
- 运行时 USB 断开后节点是否崩溃/挂起。
- `JointState.header.frame_id` 是否赋值。

---

## 8. 保存的反汇编（`_re/tool/notes/disasm/`）

> 注：注释由 `wuji1_annot.py` 按 adrp 追踪生成；当基址寄存器是 `this`（如 `x19`/`x21`）而非 adrp 结果时，`; 0x8xxxx "..."` 注释是**误报**，应视为成员偏移。

| 文件 | 内容 |
|---|---|
| `wuji1_node_text_20720_2d800.s` | 驱动节点 `0x20720`–`0x2d800` 全部自有函数（带字符串注释） |
| `wuji1_ctor.s` | 构造函数 `0x287c0`–`0x2b180` |
| `wuji1_connect_hardware.s` | `0x279a0`–`0x287c0` |
| `wuji1_disconnect_dtor_services.s` | `disconnect_hardware`、析构、`set_enabled_callback`、`reset_error_callback` |
| `wuji1_process_joint_command.s`、`wuji1_command_callbacks.s`、`wuji1_send_target_positions.s` | 命令路径 |
| `wuji1_home_footkey_enable.s` | `start_home`、`update_home`、`hold_actual_positions`、`update_control_enabled`、`footkey/playback_key` 回调 |
| `wuji1_go_home_status_callback.s` | JSON 回零状态 |
| `wuji1_publish_state.s`、`wuji1_publish_diagnostics.s`、`wuji1_publish_diagnostics_lambda.s` | 发布 |
| `wuji1_main.s` | `main` |
| `wuji1_sdk_Hand_ctor(.r).s`、`wuji1_sdk_hand_storage.s`、`wuji1_sdk_finger_storage.s`、`wuji1_sdk_check_firmware(.r).s`、`wuji1_sdk_realtime_controller(.r).s` | 内联进驱动的 SDK 模板；`.r.s` 附回调函数指针符号 |
| `wuji1_libwujihandcpp_20000_40000.s` | SDK 库 `.text` 前段（Handler 构造、USB 传输） |
| `wuji1_annot.py`、`wuji1_resolve_fnptr.py`、`wuji1_vtable.py` | 注释 / 函数指针解析 / vtable 解析脚本 |
