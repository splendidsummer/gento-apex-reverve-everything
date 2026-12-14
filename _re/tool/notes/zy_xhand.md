# ZY（OmniPicker）CAN 夹爪与 XHAND 灵巧手驱动逆向笔记

对象：Gento Apex Tool 2.0.1，`_re/tool/root/opt/kernelmind/apex_tool/install/lib/` 下的 aarch64 未剥离二进制。仅做静态分析，未运行任何程序。

标注约定：**观察**＝直接从反汇编、字符串、符号或配置读出；**推断**＝根据观察结果推理得到；**未知**＝没有找到证据。

反汇编片段保存在 `_re/tool/notes/disasm/`：
- `annot.py`：objdump 包装脚本，按 `.rela.plt` 顺序标出 PLT 调用目标，并标出 adrp+add 形式的字符串引用。`pltmap.py` 是只解析 PLT 的早期版本。
- `zy_gripper_node_*.s`、`zy_gripper_auto_test_*.s`、`xhand_node_*.s`、`xhand_probe_main.s`、`libxhand_*.s`。

---

## 1. zy_gripper_node（`tool_type=zy`，ZY / AgiBot OmniPicker，CAN）

源文件路径字符串为 `/usr/src/gento-apex-tool/zy_gripper_py/src/zy_gripper_node.cpp`（观察）。程序由 C++ 类 `ZyGripperNode` 和一组 C 风格函数 `zy_*` 组成。`main` @0x16860 的流程是 `rclcpp::init` → `make_shared<ZyGripperNode>` → 单线程 `rclcpp::spin` → `shutdown`。异常会用 `"%s"` 打印到 logger `omni_gripper_motor_node` 后退出（观察）。

### 1.1 节点、参数（`ZyGripperNode::ZyGripperNode()` @0x49350）

节点名为 `omni_gripper_motor_node`（观察，0x4f930）。launch 默认 namespace 为 `tj`。

| 参数 | 类型 | 代码默认值（declare_parameter 调用点） | 处理 |
|---|---|---|---|
| `left_can_interface` | string | `"vcan0"` @0x494bc | 观察 |
| `right_can_interface` | string | `"vcan1"` @0x49548 | 观察 |
| `left_motor_id` | int64 | 8 @0x495e0 | 存入 `this+944`，作为 CAN ID（观察） |
| `right_motor_id` | int64 | 9 @0x49634 | 存入 `this+948`（观察） |
| `Motor1_min_pos` / `Motor1_max_pos` | double | 0.0 / 1.0 | 左侧映射范围 `+968/+976`（观察） |
| `Motor2_min_pos` / `Motor2_max_pos` | double | 0.0 / 1.0 | 右侧映射范围 `+984/+992`（观察） |
| `vel_cmd` | double | 100.0 @0x497c8 | 除以 100，再静默钳位到 [0,1]，存入 `+1000`（观察） |
| `acc_cmd` | double | 100.0 | 同上，存入 `+1016`（观察） |
| `dec_cmd` | double | 100.0 | 同上，存入 `+1024`（观察） |
| `current_limit` | double | 10000.0（0x40C3880000000000） | 除以 10000，钳位到 [0,1]，存入 `+1008`（观察） |
| `control_rate_hz` | double | 1000.0（0x408F4…） | 由 `positive_rate()` @0x28fc0 校验：必须有限且大于 0，否则抛出 `" must be greater than zero"`（观察） |
| `feedback_rate_hz` | double | 200.0 | 同上（观察） |
| `rx_frames_per_cycle` | int64 | 32 | 小于等于 0 时改为 1（`csinc`），存入 `+1032`（观察） |
| `auto_flip` | bool | false | `+1040`（观察） |
| `flip_interval` | double | 2.0 | 单位秒，`+1048`（观察） |
| `auto_calibrate` | bool | false | 观察 |
| `zero_force_on_shutdown` | bool | false | `+1041`（观察）。`zy_gripper_direct.yaml` 中设为 true |

如果 `min_pos > max_pos`，抛出 `"gripper minimum position must not exceed maximum position"`（观察）。

两套部署配置（观察）：
- `share/zy_gripper_py/launch/zy_gripper.launch.py`（`tool_zy.launch.py`，经末端板）：使用 vcan0/vcan1，默认控制 1000 Hz、反馈 200 Hz。这两个频率可以用环境变量 `APEX_GRIPPER_CONTROL_RATE_HZ`、`APEX_GRIPPER_FEEDBACK_RATE_HZ` 覆盖。vel/acc/dec=100，current_limit=10000。
- `share/apex_tool/config/zy_gripper_direct.yaml`（direct 传输）：使用 can0/can1，50/50 Hz，vel/acc/dec=30，current_limit=2000，zero_force_on_shutdown=true。

### 1.2 ROS 接口（全部为相对名，加上 namespace 后是 `/tj/...`）

| 方向 | 名称 | 类型 | QoS | 回调或周期 |
|---|---|---|---|---|
| 订阅 | `control/gripperValueL` / `R` | std_msgs/Float32 | KeepLast 10，默认（reliable、volatile）。profile 数据位于 0x560b0 | `_M_invoke` @0x271e0（L）/ @0x272d0（R）（观察） |
| 发布 | `info/gripper_feedback_L` / `R` | Float32MultiArray | 10 | 反馈定时器（观察） |
| 发布 | `info/gripper_feedback_L_err` / `R_err` | Int32MultiArray | 10 | 同上（观察） |
| 发布 | `info/gripper_state_L` / `R` | Int32MultiArray | 10 | 同上（观察） |
| 服务 | `control/reset_grippers` | std_srvs/Trigger | 默认 | `_M_invoke` @0x2fe70（观察） |
| 定时器 | 控制定时器 | wall timer，周期为 1e9/control_rate_hz ns | — | `GenericTimer<lambda#4>::execute_callback` @0x472f0 → `control_cycle()` @0x46c10（观察） |
| 定时器 | 反馈定时器 | 周期为 1e9/feedback_rate_hz ns | — | `GenericTimer<lambda#5>` @0x3dda0 → 依次对左、右调用 `publish_motor()` @0x3d590（观察） |

### 1.3 传输方式：进程内直接使用 SocketCAN，不经过 `/apex_can/*` ROS topic

`zy_channel_open` @0x4de40 的流程（观察）：
- `socket(29=PF_CAN, 0x803=SOCK_RAW|SOCK_NONBLOCK, 1=CAN_RAW)`
- `strncpy(ifr_name, ifname, 15)`
- `ioctl(SIOCGIFINDEX=0x8933)`
- `bind(sockaddr_can{family=29, ifindex}, 24)`
- `setsockopt(SOL_CAN_RAW=101, CAN_RAW_FILTER=1, {can_id=motor_id, can_mask=0x7FF}, 8)`

这说明只接收 11 位 ID 等于 motor_id 的帧。通道结构有 24 字节：`{int fd; u32 id; zy_motor_state_t state(+8)}`。左通道位于 `this+896`，右通道位于 `this+920`。

推断：节点对接的是 apex_can_bridge 在主机侧提供的 vcan0/vcan1 虚拟 CAN 接口。direct 模式下改为物理口 can0/can1。节点本身不订阅、也不发布 `/apex_can/*`。

**指令帧**（`zy_channel_send` @0x4e014；逻辑等同于 `zy_encode_command` @0x4dca0）。观察到的内容：
- `can_id = motor_id`（标准帧，左 8、右 9），`DLC = 8`，用 `write(fd, can_frame, 16)` 发送。返回值不等于 16 时报告失败。
- 五个浮点参数 s0..s4 按 `clamp(x,0,1)*255` 截断为 u8。小于 0 时取 0，大于 1 时取 255。

| 字节 | 内容 |
|---|---|
| 0 | 0x00 |
| 1 | 位置 = `(1 − target)*255` |
| 2 | 速度 = vel_cmd/100 |
| 3 | 力或电流 = current_limit/10000 |
| 4 | 加速度 = acc_cmd/100 |
| 5 | 减速度 = dec_cmd/100 |
| 6–7 | 0 |

字节 2、3 的具体语义：代码中是 `vel→byte2`、`current→byte3`（观察）。ZY_RS485.md 提到厂家文档对速度和力度两个字节的顺序描述矛盾，所以字节 2、3 的语义也可能相反（推断）。

**反馈帧**（`zy_channel_receive` @0x4e1b4；纯解码版本 `zy_decode_feedback` @0x4ddb0）。观察到的处理：
- 每个周期最多 `read()` `rx_frames_per_cycle` 帧。
- 只接受 `DLC ≥ 5` 且 `(can_id & 0x7FF) == motor_id` 的帧。
- `EAGAIN`（errno 11）表示本轮读完，不算错误；其他读错误返回 −1，由 `receive_both()` 用节流日志报告（2 s 节流，`"left/right ZY CAN receive failed: %s"`）。
- 多帧时以最后一帧覆盖缓存状态。
- 反馈 CAN ID 与指令 CAN ID 相同（观察）。推断：两者靠方向区分。

| 字节 | 内容 | 存储位置（state 偏移） |
|---|---|---|
| 0 | 故障码 | +13 |
| 1 | 状态 | +12 |
| 2 | 位置/255 | +0 float |
| 3 | 速度/255 | +4 float |
| 4 | 力度/255 | +8 float |
| — | 有效标志，收到任意一帧后置 1 | +14 |

状态值的含义引用 ZY_RS485.md：0 到位、1 运动、2 堵转、3 掉落；故障码 0 表示正常。二进制中没有这些枚举的字符串（推断）。

### 1.4 gripperValue 与位置的映射，以及控制周期

- 订阅回调 @0x271e0 中，`target = min + clamp(v,0,1)*(max−min)`，结果写入 `this+952`（左）或 `+960`（右）（观察）。
- `control_cycle()` 每个周期执行两步（观察）：
  1. 对左、右各发一帧 `send(1−target, vel, current, acc, dec)`。
  2. 调用 `receive_both()`。

  发送失败时打印 2 s 节流日志 `"left/right ZY CAN send failed: %s"`。
- 因此 v=0 → 位置字节 255，v=1 → 位置字节 0（观察）。按 ZY_RS485.md 中"反馈位置 0 闭合、1 张开"的说法，v=0 为张开、v=1 为闭合，与公共接口约定一致（推断）。
- 没有指令超时。节点会以 control_rate 持续发送最近一次的目标（观察：control_cycle 中没有时间检查）。与 zy_rs485_node 的 `command_timeout_s` 不同。
- 输入为 NaN 时，钳位分支的比较全部为假，NaN 会原样进入 target。`fcvtzu(NaN)` 结果为 0，位置字节变为 0，即闭合（推断：依据 AArch64 语义，未经实机验证）。
- 初始 target 等于 `Motor*_min_pos`（=0），因此定时器启动后的默认位置字节是 255，即张开（观察和推断）。
- **启动时的特殊帧**（观察 @0x49c54..0x49d0c）：打开两个通道后，构造函数先对左、右各发一帧，位置取 `state.pos`。此时 state.pos 刚被清零，所以实际位置字节为 0；vel、force、acc、dec 用配置值，每帧之后 `nanosleep` 100 ms。推断：启动瞬间会短暂请求闭合约 0.2 s，然后被控制定时器的张开指令覆盖。需要现场确认。
- **auto_flip**（观察 @0x46dbc）：每隔 `flip_interval` 秒翻转一次标志 `+1042`（初值 1），并把左右 target 都设为 1.0 或 0.0，打印 `"auto flip -> open/close"`。这会覆盖遥操输入（启动时警告 `"auto_flip is enabled; teleop commands will be overwritten"`）。标志为 1 时日志打印 "open"，但此时 target=1.0，发出的位置字节是 0。推断：日志里 open/close 的方向和实际动作可能相反。
- **auto_calibrate**（观察 @0x4aabc）：
  1. 左右先发 50 次 `(pos=0, vel=1, force=0.5, acc=1, dec=1)`，每次之间间隔 10 ms 并调用 `receive_both`，把测得的位置记为 min。
  2. 再发 50 次 `pos=1`，把测得的位置记为 max。
  3. 覆盖 Motor1/2_min/max 后才创建订阅。

  启动时会打印 `"ZY auto calibration enabled; the grippers will move during startup"`。

### 1.5 反馈数组（`publish_motor` @0x3d590，观察）

- `gripper_feedback_*`：Float32MultiArray，共 5 个元素 `[pos, vel, force, 0, 0]`，数值均为原始字节除以 255。注意 pos 没有经过 `1−` 反转，因此 0 表示闭合方向（推断）。
- `gripper_feedback_*_err`：Int32MultiArray，1 个元素，为故障码字节 0。
- `gripper_state_*`：Int32MultiArray，1 个元素，为状态字节 1。
- 发布时不检查有效标志，也不检查反馈是否过期。即使从未收到反馈也会发布全 0；反馈中断后会一直重复最后一次的值（观察：publish_motor 没有读 +14）。没有通信超时故障码（观察）。

### 1.6 reset 服务和退出处理

- `control/reset_grippers`（@0x2fe70，观察），对左右依次执行：
  1. 发 `(pos=当前测量位置, vel=0.5, force=0, acc=1, dec=1)`。
  2. 等 10 ms，再等 100 ms。
  3. 发 `(pos=当前位置, vel=force=acc=dec=1.0)`。

  第 3 步两次发送都成功时，返回 `success=true, "OmniPicker reset successful."`；否则返回 `"OmniPicker reset failed."`。推断：先发"力 0"清除堵转或故障，再恢复满力保持当前位置。注意这里的 pos 直接用了测量值，没有做 `1−` 换算，所以"保持当前位置"是否成立取决于反馈和指令的标度是否一致。
- `~ZyGripperNode` @0x2a8e0：当 `zero_force_on_shutdown` 为 true，且该侧曾收到反馈（`+918`/`+942` 有效标志）时，发一帧 `(pos=测量位置, vel=0.5, force=0, acc=1, dec=1)`，等 10 ms，然后 `close` 套接字（观察）。

## 2. zy_gripper_auto_test

源文件为 `zy_gripper_auto_test.cpp`，类名 `AutoTestPublisher`（ctor @0x12ba0）（观察）：
- 节点名 `zy_gripper_auto_test`。参数只有 `flip_interval`（double，默认 2.0），取值下限钳到 0.05 s（`fcsel`，常量位于 0x18d60）。
- 发布**绝对名** `/tj/control/gripperValueL` 和 `/tj/control/gripperValueR`（Float32，QoS 10），不随 namespace 变化。
- 定时器周期为 `flip_interval` 秒。回调 @0x15160 中 `v = (v_prev > 0.5) ? 0.0 : 1.0`，同一个值同时发到左右两路（观察）。推断：首次发布 1.0（闭合），之后每隔 flip_interval 秒在 0 和 1 之间往复。
- 不访问 CAN，也没有订阅和服务。它只是一个开合压力测试的发令器（观察：导入表中没有 socket 相关函数）。

---

## 3. xhand_node（`tool_type=xhand`，XHAND1 灵巧手，USB 转 RS485）

源文件路径为 `/src/Apex_Tools/native_ws/src/xhand_driver/src/xhand_node.cpp`。RUNPATH 为 `$ORIGIN/vendor`，动态依赖 `libxhand_control.so`（观察）。主类是 `XhandNode`（ctor @0x595a0）。启动顺序：先由 launch 调用 `xhand_probe` 完成自动发现，再为每只手启动一个 `xhand_node`，节点名为 `xhand_left` 或 `xhand_right`；代码中的默认节点名是 `xhand_right`（观察）。

### 3.1 参数（ctor 中的 declare_parameter 调用点）

| 参数 | 类型 | 默认值 | 校验（观察到的错误串） |
|---|---|---|---|
| `side` | string | `"right"` | 只能是 left 或 right，否则报 `"side must be left/right"` |
| `serial_port` | string | `""` | 必须以 `/dev/serial/by-id/` 开头（`rfind`），否则报 `"Configure a stable /dev/serial/by-id/ path and expected_serial"` |
| `expected_serial` | string | `""` | 同上 |
| `hand_id` | int | 0 | 无效时报 `"Invalid hand_id"` |
| `auto_enable` | bool | true | |
| `profile_confirmed` | bool | true | 显式设为 false 时进入只读模式，报 `"Legacy profile_confirmed=false keeps this configuration read-only"` |
| `baudrate` | int | 3000000（`#50880 + 45<<16`） | 必须等于 3000000，否则报 `"This profile requires 3000000 baud"` |
| `control_rate_hz` | double | 20.0 | 范围 1..30，否则报 `"XHAND query/control loop must be 1..30 Hz"` |
| `kp` / `ki` / `kd` / `tor_max` | int | 225 / 0 / 0 / 100 | 不合法时报 `"Invalid gains or position-mode tor_max"` |
| `open_deg` / `grasp_deg` / `lower_deg` / `upper_deg` | double[12] | 由 `pose_param()` @0x2fce0 读取，代码默认值未知 | 数组长度不是 12 时报 `" needs 12 degree values"`；姿态超出限位时报 `"Pose outside configured limits"` |
| `max_speed_deg_s` | double | 110.0（0x405B8…） | |
| `command_timeout_sec` | double | 1.0 | |
| `thumb_delay_enabled` | bool | true | |
| `transition_time_sec` | double | 1.0 | 范围 0.2..10 |
| `grasp_mode` | string | `"linear"` | 只能是 linear 或 binary |
| `close_when_high` | bool | true | |
| `release_threshold` / `grasp_threshold` | double | 0.0 / 1.0 | 需满足 `0 ≤ rel < grasp ≤ 1`，否则报 `"Invalid grasp thresholds, speed or timeout"` |

`share/apex_tool/config/xhand.yaml` 中的 `auto_detect` 和 `usb_adapter_serials` 只供 launch 和 Python 的 `xhand_discovery` 使用，xhand_node 本身不声明这两个参数（观察：ctor 中没有对应字符串）。

### 3.2 ROS 接口（S 为 `L` 或 `R`，取自 `side`）

| 方向 | 名称 | 类型 | QoS |
|---|---|---|---|
| 订阅 | `control/gripperValue` + S（即 `/tj/control/gripperValueL/R`） | Float32，回调带 `MessageInfo` | depth 1，**best_effort**，volatile（观察 @0x5a7f4–0x5a810） |
| 发布 | `info/xhand_joint_states_` + S | sensor_msgs/JointState | 10 |
| 发布 | `info/xhand_current_ma_` + S | Float32MultiArray | 10 |
| 发布 | `~/status`（即 `/tj/xhand_<side>/status`） | std_msgs/String（JSON，用 nlohmann 生成） | depth 1，transient_local |
| 服务 | `~/set_enabled` | std_srvs/SetBool | lambda#2 @0x48780 |
| 服务 | `~/release_passive` | std_srvs/Trigger | lambda#3 @0x49430 |
| 定时器 | `create_wall_timer<double>`，周期为 1/control_rate_hz 秒 | — | lambda#4 → `XhandNode::tick()` @0x5cd10 |

ZY 节点的 `gripper_feedback_*` 和 `reset_grippers` 在这里都不存在（观察）。

### 3.3 设备打开与身份核对（ctor @0x5abb0–0x5ad8c，观察）

1. 调用 `open(serial_port, 0x80902 = O_RDWR|O_NOCTTY|O_NONBLOCK|O_CLOEXEC)`，然后 `flock(LOCK_EX|LOCK_NB)`。
   - open 失败时报 `"Cannot open serial port: check path, ownership and dialout permission"`。
   - flock 失败时报 `"Serial port locked by another Apex XHAND process"`。
2. `XHandControl::open_serial(port, 3000000)`。
3. 对锁文件描述符调用 `ioctl(TIOCEXCL=0x540C)`，失败时报 `"Cannot claim exclusive serial access"`。
4. `list_hands_id()` 必须恰好返回 1 个 ID，且等于 `hand_id`，否则报 `"Expected exactly one configured hand on this serial adapter"`。
5. `get_hand_type(id)` 的首字符经 `toupper` 后与 side 比较；`get_serial_number(id)` 与 `expected_serial` 比较。不一致时报 `"Hand side/serial mismatch; refusing commands"`。
6. 日志打印 `"SDK=%s side=%s ID=%u serial=%s; NO startup motion"`（版本来自 `get_sdk_version()`）。

### 3.4 控制循环 `tick()`（观察以下要点，细节与 XHAND.md 一致）

- 每个周期先调用 `read_state(hand_id, force_update=true)` @0x5cd64；ErrorStruct 非 0 时进入 `"feedback failed: "` 路径。然后才考虑发送指令，查询和发送是串行的。
- HandState 中有 12 个 finger 记录，每个 24 字节，起始于 sp+1112（推断）：

  | 偏移 | 内容 |
  |---|---|
  | +0 | u8 id，必须等于下标，否则报 `"joint ID, nonfinite feedback or device error"` |
  | +2 | float 位置（rad） |
  | +6 | int16 电流（mA） |
  | +18 | int16 速度，除以 1000.0 后单位为 rad/s |

- JointState：关节名由 `"xhand_"…"_joint_"` 加两位编号拼成，带 position 和 velocity，effort 为空。`xhand_current_ma_*` 是 12 个电流浮点值（观察）。
- 自动使能：连续 3 次获得健康反馈，且姿态在限位内（容差 0.0873 rad，即 5°，常量位于 0x6a618）。之后调用 `apex_xhand::Grasp::seed()` @0x2da80，日志打印 `"automatically armed; release then press trigger to begin"`（观察）。
- 拇指分段曲线：关节 0–2 使用常量 0.2、0.12、2.2（0x6a620–0x6a630）；单步最大推进 0.05 s（0x6a660）；判定"已松开"的容差为 1e-7（0x6a638）（观察）。转折点 0.6 未在常量池中直接看到，推断由 0.12/0.2 计算得到（未知）。
- **send_command 的 HandCommand_t**（@0x5de6c–0x5e05c，观察）：共 288 字节，即 12 个 24 字节的 FingerCommand：

  | 偏移 | 内容 |
  |---|---|
  | +0 | u16 id，取 0..11 |
  | +2 | i16 kp |
  | +4 | i16 ki |
  | +6 | i16 kd |
  | +8 | float position（rad） |
  | +12 | i16 tor_max |
  | +14 | u16 mode=3（推断为位置模式） |

  发送失败时调用 `disarm("send failed: "+code)`；成功时 `sent_commands++`。
- 被动释放（@0x49430）：只设置 12 个 id，其余字段全部为 0，即 mode=0、kp=0、tor=0（观察）。推断为"无力或被动"模式。日志依次为 `"explicit passive release requested"` → `"Passive command accepted"`。
- 指令来源锁：订阅回调 @0x31230 从 `get_rmw_message_info()` 取出 publisher GID，转成十六进制串后 `memcmp`。来源变化时报 `"command source changed or unavailable; re-enable required"`；非有限值或越界输入时报 `"invalid command or control clock; re-enable required"`（观察）。
- 输入中断超过 `command_timeout_sec` 时，`update_input_pause()` @0x30e80 打印 `"control input paused; release then press trigger to resume"`，输入恢复后打印 `"…resumed after release/press"`（观察）。
- status JSON 的字段（观察）：`side, enabled, waiting_release, waiting_grasp, auto_enable, input_paused, auto_enable_pending, command_publisher_gid, command_source_fault, healthy, reason, valid_reads, failed_reads, sent_commands`，以及身份相关字段。

## 4. xhand_probe

`main` @0x51b0（观察）：
- 用法：`xhand_probe --read-only /dev/serial/by-id/DEVICE`。参数不是 by-id 路径时退出。
- `SerialGuard` 的处理方式与 3.3 相同：open、flock、TIOCEXCL。
- 调用 `open_serial(port, 3000000)`。`list_hands_id()` 必须恰好返回 1 个，否则报 `"Expected exactly one XHAND on this adapter"`。
- 读取 `get_hand_type` 和 `get_serial_number`，失败时报 `"Cannot read hand side and serial number"`。类型首字母只接受 L 或 R，否则报 `"Unknown hand type; not guessing by port order"`。
- 输出一行 `APEX_XHAND_DISCOVERY {"port","hand_id","side":"left|right","serial_number","sdk_version"}`（JSON），然后 `close_device()`。失败时输出 `"XHAND discovery failed: …"`。
- 不调用 `send_command`、`set_hand_id`、`reset_sensor` 或任何标定接口（观察：导入表中只有 open_serial、list_hands_id、get_hand_type、get_serial_number、get_sdk_version、close_device、ctor、dtor）。

## 5. libxhand_control.so（厂家 SDK v1.4.3，未剥离）

- 依赖 `libcurl.so.4`。构建路径为 `/home/xbot_nuc/sk/xhand_control_sdk/...`，内含 wjwwood `serial` 库、SOEM（EtherCAT）和 nlohmann/json（观察）。
- **导出的 `xhand_control::XHandControl` API**（观察）：
  - 连接：`open_serial(port, baud)`、`open_ethercat(ifname)`、`enumerate_devices(...)`、`close_device()`
  - 身份：`list_hands_id()`、`get_hand_type`、`get_hand_name`、`set_hand_name`、`get_serial_number`、`get_all_serial_numbers`、`set_hand_id`、`get_sdk_version`、`read_version`、`read_device_info`
  - 控制与状态：`send_command(id, HandCommand_t)`、`read_state(id, force_update)`、`reset_sensor`
  - 参数与动作：`read_parameters`、`set_parameters(HandParam_t)`、`action_group_run`、`get_action_counts`、`clear_actions_count`
  - 固件：`read_firmware_state`、`set_firmware_state`
  - 其他：`checkCalibrationValidity`、`ErrorManager::get_error_info`
- 后端有两个：`serial_communication::SerialCommunication`（RS485 串口）和 `ethercat_communication::EthercatCommunication`（SOEM，含 `ec_init on %s`、EoE 等）。xhand_node 只使用串口后端（观察）。
- **串口帧**（`protocolCreatPacket` @0x47410，`SerialCommunication::package` @0x48440，观察）。总长为 N+9 字节：

  | 字节 | 内容 |
  |---|---|
  | 0–1 | `55 AA`（u16 0xAA55，小端） |
  | 2 | 源地址 0xFE（主机） |
  | 3 | 目标地址，等于 hand_id 与一个 u16 标志按位或（推断） |
  | 4 | 命令字 |
  | 5–6 | 载荷长度 N（u16，小端） |
  | 7…7+N−1 | 载荷 |
  | 末 2 字节 | CRC16，低字节在前 |

  CRC 为表驱动 MSB-first 算法，多项式 0x1021，初值 0，即 CRC-16/XMODEM，覆盖前 7+N 字节（`crc16` @0x32ef0，表位于 0x83970）。具体命令字的取值未知（未逐一追踪）。
- 设备枚举使用 `serial::list_ports()`，glob 模式为 `/dev/ttyUSB*`、`/dev/ttyACM*`、`/dev/ttyS*`、`/dev/rfcomm*`、`/dev/tty.*`、`/dev/cu.*`，再结合 `/sys/class/tty/%s/device`（观察）。波特率 3000000 由调用方传入；库内部如何设置非标准波特率未知。`reconfigurePort` 使用 termios 和 ioctl（观察）。
- **遥测与日志**（观察）：
  - 字符串中有 `https://` + `roboteraapi.com`，仅在静态初始化中引用，未找到使用它的 curl 调用。
  - `IpUtil::get_public_ip()` 用 curl 请求 `http://ifconfig.me`；`get_gateway_ip()` 用 `popen("ip route | grep default | awk '{print $3}'")`。
  - 日志写到 `$HOME/.xhand/xhand_sdk_use_logs`、`/tmp/xhand_sdk_error_info.log`、`/tmp/xhand_sdk_user_info.log`。
  - 上述 IP 函数只被 `InfoUtils::save_error_info_list` 和 `InfoUtils::write_event_to_file` 调用。按直接 `bl` 调用链追踪，只有 `XHandControl::read_parameters` 会进入 `get_sn_and_save_sdk_error` → `save_sdk_error`。xhand_node 和 xhand_probe 都不导入 read_parameters。
  - 推断：常规路径（open_serial、read_state、send_command）不会触发外网请求。但通过虚函数或线程间接调用的可能性未完全排除（未知）。现场如需离线，建议在防火墙层面屏蔽 ifconfig.me 和 roboteraapi.com。

## 6. 未知与待确认

- ZY 指令字节 2 和 3 分别是速度还是力度：代码写法是速度在字节 2、力度在字节 3，厂家文档的说法存在矛盾。
- ZY 启动时用 state.pos=0 发出的首帧是否会让夹爪短暂闭合，需要实机确认。
- ZY 反馈中断时不会报错，也不会停止重复发布旧值。需要上层自行判断反馈是否过期。
- `open_deg` 等四个数组在代码中的默认值，以及 HandState 中其余字段（温度、传感器等）的含义。
- libxhand 串口命令字列表，以及 `read_state`、`send_command` 的载荷格式。
