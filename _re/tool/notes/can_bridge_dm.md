# apex_can_bridge_node 与 dm_motor_test（DM 夹爪驱动）静态逆向笔记

- 来源包：Gento Apex Tool 2.0.1，aarch64，未 strip，ROS 2 Humble。
- 方法：纯静态（`llvm-objdump-14`、`nm -C`、`readelf`、`strings -t x`、python 注释脚本）。**未运行**二进制。
- 标注：**[观察]** = 直接读自反汇编/字符串/配置；**[推断]** = 基于观察的推理；**未知** = 无法确定。
- 反汇编清单：`_re/tool/notes/disasm/can_bridge_*.s`、`_re/tool/notes/disasm/dm_*.s`；注释脚本 `_re/tool/notes/disasm/canbridge_dm_annot.py`（PLT 解析按 `.rela.plt` JUMP_SLOT 顺序 `.plt+0x20+16*i`，adrp+add 字符串、GOT、浮点字面量自动注释）。
  - 注意：同目录下 `annot.py`、`pltmap.py`、`ctor.s`、`zy_*`、`wujihand_*` 属于其他分析任务，不是本笔记的产物。

---

## 1. apex_can_bridge_node

二进制：`_re/tool/root/opt/kernelmind/apex_tool/install/lib/apex_can_bridge/apex_can_bridge_node`
源文件路径字符串：`/src/Apex_Tools/native_ws/src/apex_can_bridge/src/apex_can_bridge_node.cpp` [观察]

### 1.1 结论速览

- **数据通路就是 Linux SocketCAN 原始套接字**（`socket(PF_CAN=29, SOCK_RAW|SOCK_NONBLOCK=0x803, CAN_RAW=1)` → `ioctl(SIOCGIFINDEX=0x8933)` → `bind(sockaddr_can, 24)`）。[观察，`CanChannel::open()` @0x2ec90，0x2ed84–0x2eecc]
- **没有** UDP 3723/3724、DDSS、FX_/MarvinSDK/GentoSDK 的任何迹象：导入表只有 `socket/bind/ioctl/setsockopt/read/write/close/nanosleep`，没有 `sendto/recvfrom/connect`，没有 FX_ 符号。[观察，`nm -D -u`]
- 它是 **纯原始帧桥**：不解析 DM/ZY/Wuji 协议，不产生周期帧，ROS 消息 ↔ `can_frame`/`canfd_frame` 一对一转换。[观察 + 与 README 一致]
- 每个通道一个后台 `std::thread` 运行 `CanChannel::read_loop()`（`std::thread::_M_start_thread` @0x2f33c，入口 0x3eee0）。[观察]

### 1.2 节点

| 项 | 值 | 依据 |
| --- | --- | --- |
| 节点名 | `apex_can_bridge_node` | `ApexCanBridgeNode::ApexCanBridgeNode()` @0x407e0，0x4081c 字符串 0x454c8 [观察] |
| 命名空间 | 代码未设置；launch `can_bridge.launch.py` 也未设置 | [观察] |
| 执行器 | `rclcpp::spin(node)`（单线程执行器） | `main` @0x14b10，0x14bd8 [观察] |
| 异常处理 | `main` 捕获异常 → `RCLCPP_ERROR("%s")` → `rclcpp::shutdown` | 0x14cc4–0x14dc4 [观察] |

### 1.3 参数（`ApexCanBridgeNode::load_channel(prefix)` @0x2fc60，prefix ∈ {`left`,`right`}）

| 参数 | 类型 | 代码默认值 | YAML (`config/can_bridge.yaml`) | 依据 |
| --- | --- | --- | --- | --- |
| `left.interface` / `right.interface` | string | `vcan0`（prefix==`left`）/ `vcan1`（否则） | vcan0 / vcan1 | 0x2fd24–0x2fd8c，`compare("left")` 选择 0x45380/0x45388 [观察] |
| `<p>.mode` | string | `classic` | classic | 0x2fe58–0x2fe98 [观察] |
| `<p>.frame_type` | string | `standard` | standard | 0x2ff04–0x2ff40 [观察] |
| `<p>.nominal_bitrate` | int64 | `1000000`（`0xF4240`） | 1000000 | 0x2ffc0/0x2ffd4 `mov x2,#16960; movk #15,lsl16` [观察] |
| `<p>.data_bitrate` | int64 | **`5000000`**（`0x4C4B40`） | 1000000 | 0x30044/0x30058 [观察]；注意代码默认与 YAML 不同 |
| `<p>.tx_whitelist` | int64[] | 空数组 | 未写 | `ApexCanBridgeNode::read_ids` @0x2f910 → `declare_parameter<std::vector<long>>` @0x2f97c [观察] |
| `<p>.rx_whitelist` | int64[] | 空数组 | 未写 | 同上 [观察] |

校验（validate 已内联进 `load_channel`）[观察]：
- `mode` 只接受 `classic`/`fd`，`frame_type` 只接受 `standard`/`extended`/`both`，否则抛 `std::runtime_error("invalid CAN mode or frame_type for <prefix>")`（0x302c8–0x3036c）。
- 两个比特率必须 > 0，否则抛 `"CAN bitrates must be positive"`（0x30200–0x30218 → 0x30604）。
- `classic` 且 `nominal != data` 时 WARN：`"%s uses classic CAN; data_bitrate is ignored"`（0x3021c–0x3022c → 0x30370）。[观察] 因代码默认 data=5M、nominal=1M，若不加载 YAML 启动会打这条 WARN。[推断]
- 白名单每个 ID 必须 ≤ `0x1FFFFFFF`，否则抛 `"CAN whitelist ID out of range: "`（`read_ids` 0x2fa38–0x2fa5c）。[观察]
- 比特率**只用于日志/校验**，不调用 netlink/`ip link`，不改网卡比特率（导入表无 netlink 相关调用）。[观察 + 推断]

内部枚举（由比较/分支推得）[推断，置信度高]：`mode`: classic=0, fd=1（`ChannelConfig+96`）；`frame_type`: standard=0, extended=1, both=2（`+100`）。`tx_whitelist` 在 `+120`，`rx_whitelist` 在 `+144`，socket fd 在 `+200`，running 标志 `+204`，TX 互斥锁 `+216`。

### 1.4 话题（全部 `can_msgs/msg/Frame`）

| 话题 | 方向 | 类型 | QoS | 依据 |
| --- | --- | --- | --- | --- |
| `/apex_can/get_leftend` | 发布（左 CAN → ROS） | `can_msgs/msg/Frame` | `QoS(100)`（keep_last 100，reliable，volatile） | 0x40940–0x409e8 [观察] |
| `/apex_can/get_rightend` | 发布 | 同上 | `QoS(100)` | 0x40a3c–0x40ae0 [观察] |
| `/apex_can/send_leftend` | 订阅（ROS → 左 CAN） | 同上 | `QoS(100)` | 0x411c8–0x413ec [观察] |
| `/apex_can/send_rightend` | 订阅 | 同上 | `QoS(100)` | 0x4144c– [观察] |

- 绝对话题名（前导 `/`），不受命名空间影响。[观察]
- 无定时器、无服务。（`GenericTimer`/`WallTimer` 模板符号只是 rclcpp 订阅统计的模板实例化；构造函数里没有 `create_wall_timer` 调用。）[观察 + 推断]
- 启动日志：`"Raw CAN bridge ready: send_leftend/get_leftend, send_rightend/get_rightend"`（0x41744）；每通道 `"%s opened on %s mode=%s nominal=%ld data=%ld frame_type=%s"`（INFO，0x2f40c）。[观察]
- 任一通道 `open()` 失败 → 抛 `"failed to open one or more CAN channels"`（0x41a48）→ 节点退出。[观察]

### 1.5 `CanChannel::open()` @0x2ec90 [观察]

1. 接口名为空 → ERROR `"%s interface is empty"`，返回失败。
2. `socket(29, 0x803, 1)`；失败 → `"socket"` + errno。
3. 若 `mode==fd`：`setsockopt(SOL_CAN_RAW=101, CAN_RAW_FD_FRAMES=5, &1, 4)`；失败 → `"CAN_RAW_FD_FRAMES"`。
4. `strncpy(ifr_name, iface, 15)`；`ioctl(SIOCGIFINDEX)`；失败 → `"SIOCGIFINDEX"`（即 README 中的 `SIOCGIFINDEX failed`）。
5. `bind(AF_CAN, ifindex)`；失败 → `"bind"`。
6. 若 `rx_whitelist` 非空，构造内核过滤器 `CAN_RAW_FILTER(1)`（0x2f20c–0x2f2dc）：
   - standard：每个 ID 生成 `{id, 0x7FF}`；
   - extended：`{id | CAN_EFF_FLAG(0x80000000), 0x9FFFFFFF}`；
   - both：两种都生成。
   - 该 `setsockopt` 的返回值**不检查**。
7. 置 running=1，启动 `read_loop` 线程。
- 未设置 `CAN_RAW_ERR_FILTER`，因此内核默认不投递错误帧。[推断]
- 未设置 `CAN_RAW_LOOPBACK`/`RECV_OWN_MSGS`（保持内核默认：本机其他 socket 能看到回环，自身 socket 收不到自己发的帧）。[推断]

### 1.6 RX：`CanChannel::read_loop()` @0x3eee0 + `publish_frame` @0x3eaa0 [观察]

- 循环条件：`ldarb [this+204]`（running 原子标志）。
- classic：`read(fd, buf, 16)`，仅当返回 16 才处理；fd 模式：`read(fd, buf, 72)`，返回 16 或 72 均处理。
- `EAGAIN(11)` → `nanosleep(0, 1 000 000 ns)` = **1 ms 轮询**（timespec 常量 @0x4aa70）；`EINTR` 继续睡。
- 其他错误 → ERROR `"CAN RX"`/`"CAN FD RX"` + errno，**2 s 节流**（`0x77359400` ns）。
- `publish_frame(can_id, len, data)`：
  - `can_id` bit31(EFF) → 扩展帧：`id = can_id & 0x1FFFFFFF`，需 frame_type ∈ {extended, both}；否则 `id = can_id & 0x7FF`，需 frame_type ∈ {standard, both}。
  - `len > 8` 拒绝（因此 FD 模式下 9–64 字节帧被丢弃）。
  - 必须在 `rx_whitelist` 中（`contains_id` @0x152c0；空表=全部通过）[推断：空表返回 true，与 README 一致]。
  - 被拒：WARN `"%s RX frame rejected: id=0x%X dlc=%u extended=%s"`，2 s 节流。
  - 填充 `Frame`：`header.stamp = node clock now()`，`header.frame_id = ""`；`id`；`is_rtr = bit30`；`is_extended = bit31`；`is_error = bit29`；`dlc = len`；`data[0..len)` memcpy，其余为 0。
  - 通过 `std::function`（`this+168`）回调到发布者 publish（回调在 RX 线程中执行）。

### 1.7 TX：订阅回调 → `CanChannel::send(Frame const&)` @0x18b80 [观察]

- fd < 0 → ERROR `"%s is not open"`（2 s 节流）。
- 校验：`dlc ≤ 8`；`is_extended==false` 时要求 `id & 0x1FFFF800 == 0`（即 ≤0x7FF）且 frame_type ∈ {standard,both}；`is_extended==true` 时要求 frame_type ∈ {extended,both}；`id`（`& 0x1FFFFFFF`）在 `tx_whitelist` 中。失败 → WARN `"%s TX frame rejected: ..."`。
  - 扩展帧**没有**显式范围检查，`id` 高 3 位被 `& 0x1FFFFFFF` 截掉而不是拒绝（与 README "扩展帧 ID 大于 0x1FFFFFFF 会被拒绝" 的说法不完全一致）。[观察]
- `can_id = (id & 0x1FFFFFFF) | is_rtr<<30 | is_extended<<31`；`is_error` 字段在 TX 时被**忽略**。
- 持 `pthread_mutex`（`this+216`）后：
  - classic：16 字节 `can_frame{can_id, len=dlc, data}`，`write(fd, 16)`；
  - fd：72 字节 `canfd_frame{can_id, len=dlc, flags=mode值(=1=CANFD_BRS)}`，`write(fd, 72)`。
- 写失败（返回长度不等）→ ERROR `"CAN TX"` + errno，2 s 节流；**无重试、无队列**（socket 为非阻塞，`ENOBUFS` 直接丢帧）。[观察 + 推断]
- 速率：完全由上游 ROS 发布速率决定；节点本身不限速、不定时。[观察：无定时器]

### 1.8 Frame 消息内存布局（由偏移推得）[推断，置信度高]

`header`(0..39) / `id`@40 / `is_rtr`@44 / `is_extended`@45 / `is_error`@46 / `dlc`@47 / `data[8]`@48。

---

## 2. dm_motor_test（DM / 达妙电机夹爪驱动）

二进制：`_re/tool/root/opt/kernelmind/apex_tool/install/lib/dm_gripper_py/dm_motor_test`
源文件路径字符串：`/usr/src/gento-apex-tool/dm_gripper_py/src/dm_gripper_node.cpp` [观察]
结构：C++ 节点类 `DmGripperNode` + C 核心（`dm_float_to_uint`、`dm_uint_to_float`、`dm_encode_mit`、`dm_decode_feedback`、`dm_channel_open/close/send_mit/send_command/receive`，0x4f430–0x4fc58）。[观察] 名字虽叫 `*_py`，实际不含 Python。

### 2.1 结论速览

- **直接打开 SocketCAN**（与 apex_can_bridge 无关，不走 `/apex_can/*` 话题）：`dm_channel_open` @0x4f790 `socket(29, 0x803, 1)` + **无条件** `CAN_RAW_FD_FRAMES=1` + `SIOCGIFINDEX` + `bind` + 3 条内核过滤器。[观察]
- **CAN ID**：命令帧 ID = `motor_id`（左 1、右 2）；反馈（Master）ID = `motor_id + 0x10`（左 0x11、右 0x12）；另外接受 ID 0。[观察：ctor 0x4b870–0x4b898 `add w3, w2, #16`]
- **MIT 打包**：标准达妙 MIT 格式，P_MAX=12.5 rad（16 bit）、V_MAX=30 rad/s（12 bit）、KP 0..500（12 bit）、KD 0..5（12 bit）、T_MAX=10 N·m（12 bit）。[观察]
- 控制环 1000 Hz（代码默认/`dm_gripper.yaml`），反馈发布 200 Hz；`dm_gripper_direct.yaml` 为 200/200 Hz。[观察]

### 2.2 节点

| 项 | 值 | 依据 |
| --- | --- | --- |
| 节点名 | `dm_gripper_motor_node` | ctor @0x4b0e0，0x4b120 [观察] |
| 命名空间 | 代码不设；launch 用 `APEX_ROS_NAMESPACE`，默认 `tj` | `dm_gripper.launch.py` [观察] |
| 执行器 | `rclcpp::spin(node)`（单线程） | `main` @0x168a0，0x16968 [观察] |
| 启动日志 | `"Native DM gripper ready: namespace=%s control=%.1f Hz feedback=%.1f Hz left=%s/%u right=%s/%u"` | 0x4c5ec [观察] |

### 2.3 参数（全部在 `DmGripperNode::DmGripperNode()` @0x4b0e0 中声明）

| 参数 | 类型 | 代码默认 | `dm_gripper.yaml` | `dm_gripper_direct.yaml` | 成员偏移 / 用途 | 依据 |
| --- | --- | --- | --- | --- | --- | --- |
| `left_can_interface` | string | `vcan0` | vcan0 | can0 | 左 SocketCAN 接口 | 0x4b1fc–0x4b264 [观察] |
| `right_can_interface` | string | `vcan1` | vcan1 | can1 | 右接口 | 0x4b2b0–0x4b2f0 [观察] |
| `left_motor_id` | int64 | `1` | 1 | 1 | `+952`，命令 ID；反馈 ID=+0x10 | 0x4b358 `mov x2,#1` [观察] |
| `right_motor_id` | int64 | `2` | 2 | 2 | `+956` | 0x4b3ac `mov x2,#2` [观察] |
| `Motor1_min_pos` | double | `0.0` | 0.0 | 0.0 | `+976`，左 0（张开）位置 rad | 0x4b3f0 `movi d0,#0` [观察] |
| `Motor1_max_pos` | double | `1.6` | 1.6 | 1.6 | `+984`，左 1（闭合）位置 | 0x4b454 常量 @0x579a8 [观察] |
| `Motor2_min_pos` | double | `0.0` | 0.0 | 0.0 | `+992`，右 | 0x4b49c [观察] |
| `Motor2_max_pos` | double | `1.6` | 1.6 | 1.6 | `+1000`，右 | 0x4b500 [观察] |
| `vel_cmd` | double | `0.0` | 0.0 | 0.0 | `+1008`，MIT 速度目标 | 0x4b548 [观察] |
| `current_limit` | double | `0.0` | 0.0 | 0.0 | `+1016`，**实际作为 MIT 前馈力矩 `t_ff`** 发送，并非限流 | 0x4b59c；`control_cycle` 0x48708 `d4`→`s4`（torque 参数）[观察] |
| `kp` | double | `3.0` | 3.0 | 3.0 | `+1024` | 0x4b5f0 `fmov d0,#3.0` [观察] |
| `kd` | double | `0.12` | 0.12 | 0.12 | `+1032` | 0x4b654 常量 @0x579b8 [观察] |
| `control_rate_hz` | double | `1000.0` | 1000.0 | 200.0 | 控制定时器频率；必须 >0 且有限 | 0x4b69c–0x4b6c0（`0x408F400000000000`），`positive_rate` @0x28e10 [观察] |
| `feedback_rate_hz` | double | `200.0` | 200.0 | 200.0 | 反馈发布定时器频率；必须 >0 | 0x4b700（`0x4069000000000000`）[观察] |
| `rx_frames_per_cycle` | int64 | `32` | 32 | 32 | `+1040`，每周期每侧最多 `read()` 次数；≤0 时强制为 1 | 0x4b770，0x4b780 `csinc` [观察] |
| `disable_on_shutdown` | bool | `false` | false | true | `+1048`，析构时发送失能帧 | 0x4b7d0 [观察] |
| `auto_calibrate` | bool | `false` | false | false | 启动时执行 `calibrate_limits()` | 0x4b824 [观察] |

校验 [观察]：
- `positive_rate`：值 ≤0 或非有限 → `std::invalid_argument("<name> must be greater than zero")`。
- `Motor1_min_pos > Motor1_max_pos` 或 `Motor2_min_pos > Motor2_max_pos` → `std::invalid_argument("gripper minimum position must not exceed maximum position")`（0x4b850–0x4b86c）。
- 打开 CAN 失败 → `runtime_error("cannot open left|right CAN interface <if>: <strerror>")`。
- **没有**对 motor_id 范围（例如 ≤0x7EF / 1..15）做检查。[观察]

### 2.4 话题 / 服务 / 定时器（名字为相对名，`tj` 命名空间下即 `/tj/...`）

| 名称 | 种类 | 类型 | QoS | 回调/用途 | 依据 |
| --- | --- | --- | --- | --- | --- |
| `control/gripperValueL` | 订阅 | `std_msgs/msg/Float32` | KeepLast(10)，reliable，volatile（rmw 默认 profile @0x57a30） | lambda#1 @0x271d0：写左目标位置 `+960` | 0x4b8c0–0x4bb10 [观察] |
| `control/gripperValueR` | 订阅 | `std_msgs/msg/Float32` | 同上 | lambda#2 @0x270e0：写右目标 `+968` | 0x4bb6c–0x4bd8c [观察] |
| `info/gripper_feedback_L` | 发布 | `std_msgs/msg/Float32MultiArray` | `QoS(10)` | 反馈 5 字段 | 0x4bde8–0x4bea4 [观察] |
| `info/gripper_feedback_R` | 发布 | 同上 | `QoS(10)` | | 0x4bf10–0x4bfc8 [观察] |
| `info/gripper_feedback_L_err` | 发布 | `std_msgs/msg/Int32MultiArray` | `QoS(5)` | 错误码 1 字段 | 0x4c034–0x4c0ec [观察] |
| `info/gripper_feedback_R_err` | 发布 | 同上 | `QoS(5)` | | 0x4c158–0x4c210 [观察] |
| `control/reset_grippers` | 服务 | `std_srvs/srv/Trigger` | 服务默认 QoS | lambda @0x30480 | 0x4c27c–0x4c2b0 [观察] |
| 控制定时器 | wall timer | — | 周期 `int64(1e9 / control_rate_hz)` ns（默认 1 ms） | `control_cycle()` @0x486c0 | 0x4c300–0x4c348，`GenericTimer<lambda#4>::execute_callback` @0x49050 [观察] |
| 反馈定时器 | wall timer | — | 周期 `int64(1e9 / feedback_rate_hz)` ns（默认 5 ms） | 两次 `publish_motor()` | 0x4c388–0x4c3c8，`execute_callback` @0x3dd90 [观察] |

### 2.5 达妙协议：CAN 层（C 核心）

**dm_channel_t 布局** [推断，置信度高]：`fd`@0、`cmd_id`@4、`master_id`@8、`dm_motor_state_t state`@12（16 字节）。左通道在节点 `+896`，右通道在 `+924`。

**dm_channel_open(ch, ifname, cmd_id, master_id)** @0x4f790 [观察]：
- `socket(PF_CAN, SOCK_RAW|SOCK_NONBLOCK, CAN_RAW)`；`setsockopt(101, CAN_RAW_FD_FRAMES, 1)`（无条件开启）；`SIOCGIFINDEX`；`bind`。
- `CAN_RAW_FILTER`（24 字节，3 条）：`{cmd_id, 0x7FF}`、`{master_id, 0x7FF}`、`{0x000, 0x7FF}`。该 setsockopt 返回值不检查。
- 打开时清零 state（含 valid 标志）。

**命令帧（使能/失能）`dm_channel_send_command(ch, cmd)`** @0x4fa74 [观察]：
- 标准 11 bit 帧，`can_id = cmd_id`，`len = 8`，`data = FF FF FF FF FF FF FF <cmd>`（`x4 = 0x00FFFFFFFFFFFFFF` 再 `bfi` 最高字节）。
- 实际使用的 `cmd` [观察]：`0xFC`（`mov w1,#-4`）= **使能**；`0xFD`（`#-3`）= **失能**。
- **未使用** `0xFE`（保存零点）和 `0xFB`（清错误）。[观察：全二进制只出现 -3/-4 作为 send_command 参数]

**MIT 控制帧 `dm_channel_send_mit(ch, p, v, kp, kd, t)`** @0x4f9c4 → `dm_encode_mit` @0x4f4b0 [观察]：
- 标准帧，`can_id = cmd_id`，`len = 8`，`write(fd, 16)`（经典 `can_frame`，即使开启了 FD 接收）。

| 字段 | 范围（钳位） | 位宽 | 换算 | 依据 |
| --- | --- | --- | --- | --- |
| position | [-12.5, 12.5] rad | 16 | `(p+12.5)/25*65535` | `fmov s5,#-12.5/#12.5`，`#25.0`，`0x477FFF00`=65535.0 |
| velocity | [-30, 30] rad/s | 12 | `(v+30)/60*4095` | `#-30/#30`，`0x42700000`=60.0，`0x457FF000`=4095.0 |
| kp | [0, 500] | 12 | `kp/500*4095` | `0x43FA0000`=500.0 |
| kd | [0, 5] | 12 | `kd/5*4095` | `fmov s1,#5.0` |
| torque | [-10, 10] N·m | 12 | `(t+10)/20*4095` | `#-10/#10`，`#20.0` |

字节布局（大端，标准达妙 MIT）[观察 0x4f600–0x4f61c]：
`D0=p[15:8] D1=p[7:0] D2=v[11:4] D3=v[3:0]<<4|kp[11:8] D4=kp[7:0] D5=kd[11:4] D6=kd[3:0]<<4|t[11:8] D7=t[7:0]`
- 量化用 `fcvtzu`（向零截断，不四舍五入）。[观察]
- NaN 输入：两次比较均不成立 → `fcvtzu(NaN)=0` → 编码为下限（位置 -12.5 rad）。[观察代码路径；后果为推断]

**接收 `dm_channel_receive(ch, max)`** @0x4fb24 [观察]：
- 最多 `max`（=`rx_frames_per_cycle`）次 `read(fd, buf, 72)`；接受返回 16 或 72 的帧。
- 过滤 `(*(u64*)buf & 0xFFE0000000) == 0x800000000` ⇒ 要求 EFF/RTR/ERR 三个标志位都为 0 **且 len == 8**。
- `EAGAIN` 结束本轮（返回已解码帧数）；其他错误返回 -1。

**反馈解码 `dm_decode_feedback(can_id, data, cmd_id, master_id, out)`** @0x4f684 [观察]：
- `id = can_id & 0x7FF`；若 `id == cmd_id || id == master_id` 则接受；否则若 `id == 0` 且 `(data[0] & 0x0F)` 等于 `cmd_id` 或 `master_id` 也接受；其余丢弃。
- 字段：

| 输出 | 位置 | 换算 |
| --- | --- | --- |
| `pos`（float @0） | `D1<<8 \| D2`（16 bit） | `/65535*25 - 12.5` rad |
| `vel`（float @4） | `D3<<4 \| D4>>4`（12 bit） | `/4095*60 - 30` rad/s |
| `tau`（float @8） | `(D4&0xF)<<8 \| D5`（12 bit） | `/4095*20 - 10` N·m |
| `err`（u8 @12） | `D0 >> 4` | 状态/错误码 |
| `t_mos`（u8 @13） | `D6` | MOS 温度 ℃ [推断，达妙手册] |
| `t_rotor`（u8 @14） | `D7` | 线圈温度 ℃ [推断] |
| `valid`（u8 @15） | 置 1 | 之后从未被读取 [观察] |

### 2.6 gripperValue → 电机位置

`lambda#1/#2`（@0x271d0 / @0x270e0）[观察]：
```
v = clamp(msg.data, 0.0, 1.0)          // <0 → 0；>1 → 1
target_L = Motor1_min_pos + v * (Motor1_max_pos - Motor1_min_pos)   // +960
target_R = Motor2_min_pos + v * (Motor2_max_pos - Motor2_min_pos)   // +968
```
- 默认 0 → 0.0 rad（张开），1 → 1.6 rad（闭合）。[观察数值；开/合语义来自已知事实]
- NaN 不被钳位（比较不成立直接 `fcvt`），目标变 NaN，MIT 编码后位置为 -12.5 rad。[观察代码路径；推断为潜在安全隐患]
- 回调只改目标，不立即发帧；由下一次控制周期发送。[观察]
- 无斜坡/限速/滤波，位置跟随完全依赖 MIT 的 kp=3、kd=0.12。[观察]

### 2.7 控制循环 `DmGripperNode::control_cycle()` @0x486c0 [观察]

每个控制周期（默认 1 ms）：
1. `dm_channel_send_mit(left,  target_L, vel_cmd, kp, kd, current_limit)`；失败 → ERROR `"left DM CAN send failed: %s"`（2 s 节流），**继续**。
2. 右侧同理（`"right DM CAN send failed: %s"`）。
3. `dm_channel_receive(left, rx_frames_per_cycle)`；<0 → ERROR `"left DM CAN receive failed: %s"`（2 s 节流）。
4. 右侧同理。
- double → float 转换后传入（`fcvt`）。
- **没有反馈超时/掉线检测**：`valid` 标志从不被检查，最后一次解码值一直保留并发布（开机前为全 0）。[观察]
- 不根据错误码自动失能/复位。[观察]

### 2.8 反馈发布 `DmGripperNode::publish_motor(state, pub_f, pub_err)` @0x3d120 [观察]

反馈定时器每次先左（state `+908`，pub `+1088`/`+1120`）后右（`+936`，`+1104`/`+1136`）。

`info/gripper_feedback_L/R`（Float32MultiArray，`layout` 为空，`data` 长度 5）：

| 下标 | 内容 | 单位 |
| --- | --- | --- |
| 0 | position | rad |
| 1 | velocity | rad/s |
| 2 | torque | N·m |
| 3 | `t_mos`（u8 转 float） | ℃ [推断] |
| 4 | `t_rotor`（u8 转 float） | ℃ [推断] |

`info/gripper_feedback_L/R_err`（Int32MultiArray，长度 1）：`[D0 >> 4]`。[观察]

达妙状态码含义（来自达妙手册，非二进制）[推断]：`0`失能、`1`使能、`8`过压、`9`欠压、`0xA`过流、`0xB`MOS 过温、`0xC`线圈过温、`0xD`通讯丢失、`0xE`过载。二进制里**没有**任何码值表或判断逻辑，只原样转发。[观察]

### 2.9 使能、复位、标定、关闭

**启动顺序**（ctor）[观察]：参数 → min/max 校验 → `dm_channel_open(左, 1, 0x11)` → `dm_channel_open(右, 2, 0x12)` → `target_L/R = Motor*_min_pos` → `enable_both()` → 若 `auto_calibrate` 则 `calibrate_limits()` → 创建订阅/发布/服务/定时器。

**`enable_both()`** @0x2a960 [观察]：左发 `FF..FC` → 失败 ERROR `"failed to enable left DM gripper: %s"` → `nanosleep(100 ms)` → 右发 `FF..FC`（失败同理）→ `nanosleep(100 ms)`。失败只打日志，不抛异常。

**服务 `control/reset_grippers`**（lambda @0x30480）[观察]：
1. 左 `FF..FD`（失能），右 `FF..FD`；
2. `nanosleep(100 ms)`（timespec @0x57950）；
3. 左 `FF..FC`（使能）；
4. `nanosleep(100 ms)`；
5. 右 `FF..FC`。
- `success = 所有 write 均成功`，`message = "Gripper motors have been reset."` 或 `"Gripper motor reset failed."`。
- 不清错误（无 0xFB）、不设零点（无 0xFE）、不改目标位置、不检查反馈。
- 服务在单线程执行器中阻塞约 200 ms，期间控制定时器不运行（不发 MIT）。[推断]

**`calibrate_limits()`** @0x2acc0（仅 `auto_calibrate=true`）[观察]：
- WARN `"DM auto calibration enabled; the grippers will move during startup"`。
- 阶段 1：200 次 × [两侧 MIT(p=0, v=+3.0, kp=0, kd=1.0, t=0) + receive + `nanosleep(5 ms)`]（约 1 s 纯速度模式）→ 记录当前位置为 `Motor1_min_pos`/`Motor2_min_pos`。
- 阶段 2：同样 200 次，v = **-3.0** → 记录当前位置为 `Motor*_max_pos`。
- 目标设为新的 min；INFO `"calibrated limits: L=[%.4f, %.4f] R=[%.4f, %.4f]"`。
- 标定后**不再**检查 min ≤ max，也不检查是否收到反馈（没有反馈时会记录 0）。[观察]；若电机方向与假设相反，映射会被反转。[推断]

**析构 `~DmGripperNode()`** @0x2a800 / @0x32d10 [观察]：若 `disable_on_shutdown`，左右各发 `FF..FD`；然后 `dm_channel_close` 两个通道。默认 YAML（bridge 模式）为 false → 退出时电机保持使能、保持最后的 MIT 目标（达妙固件有通讯超时则由固件处理）[推断]；direct 模式 YAML 为 true。

### 2.10 与 apex_can_bridge 的关系 [观察 + 推断]

- `dm_motor_test` 与 `apex_can_bridge_node` 都直接用 SocketCAN，二者**互不依赖**；`tool.launch.py` 在 `tool_type=dm` 时只启动 `dm_gripper.launch.py`（bridge 模式用 `vcan0/vcan1`，direct 模式用 `dm_gripper_direct.yaml` 的 `can0/can1`）。
- bridge 模式下 `vcan0/vcan1` 另一端由 Core / 末端板转发进程负责（不在这两个二进制里）。[推断]
- 若同时运行 apex_can_bridge 与 dm 驱动在同一个 vcan 上，bridge 的 `get_*` 会看到 DM 的 MIT 帧与反馈帧（内核回环），bridge 自身不会干扰。[推断]

---

## 3. 未知项

- `vcan0/vcan1` 的另一端（Gento SDK UDP 3723/3724 / DDSS 末端透传）由哪个进程实现：**未知**（不在这两个二进制中）。
- 达妙电机实际固件中 Master ID 是否配置为 `motor_id+0x10`：二进制假设如此，实际硬件配置**未知**。
- 达妙固件的通讯超时设置（决定 `disable_on_shutdown=false` 时退出后的行为）：**未知**。
- `t_mos`/`t_rotor` 的确切单位与偏移：二进制只原样转为 float，**未知**（按手册推断为 ℃）。
