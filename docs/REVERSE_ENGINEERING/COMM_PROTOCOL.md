# 通信协议

日期：2026-11-10。对象是 Gento Apex 1.1.7.4（SDK 4.7.1、Camera 1.3.3、Tool 2.0.1、UI 1.1.7.3、Pico APK 1.1.0.3）。

本文只写链路上能对上的端口、帧和时序。控制器结构体字段、指令编号和运维操作码的全表在 [CONTROLLER.md](CONTROLLER.md)。各结论的反编译依据在 [REVERSE_ENGINEERING.md](REVERSE_ENGINEERING.md)。没有在机器人或网络上抓包。证据类型沿用那份报告：观察、推断、未知。

多字节整数在已还原的帧里都是小端（TCP 的 `len` 与时间戳、`PICO9` 的魔数与 CRC）。SDK 结构体按 arm64 头文件的内存布局填写，主机和控制器都是小端，但没有抓包证明线上字节序。（观察 + 推断）

---

## 1. 链路

```text
Pico 头显
  ├─ UDP 9000/9001/9004  JSON 位姿 ──────────────► controller_udp
  ├─ UDP 9002/9003       JSON 末端反馈 ◄────────── controller_udp
  ├─ TCP 9010            二进制控制帧 ◄──────────► controller_udp
  ├─ UDP 9870/9871       PICO9 定长帧 ◄──────────► controller_udp
  ├─ UDP 8888            发现广播 ◄──────────────► controller_udp
  ├─ HTTP 8080           REST ──────────────────► apex_backend
  └─ WS 8554 + WebRTC    视频 ◄──────────────────► Camera

Apex UI
  ├─ HTTP/WS 8080 ──────────────────────────────► apex_backend ─► ROS 2
  ├─ HTTP 8012 ─────────────────────────────────► gento_replay_ui_node
  └─ WS 8554 + WebRTC ──────────────────────────► Camera

controller_udp → teleop_manager_v2 → ik_request_mux → qp_controller
            → joint_cmd_mux → marvin_robot_node
                                      │
                                      ▼
                               libGentoSDK.so
                                      │  UDP 3720–3727
                                      ▼
                          机器人控制器 6.6.7.190
                                      │  EtherCAT（控制器内部）
                                      ▼
                                 伺服从站

末端 CANFD / RS485、灵巧手数据由控制器透传，不在 EtherCAT 上。
夹爪节点订阅 ROS 的 gripperValue，再走 vcan 或串口。
```

同一时刻控制器只接受一个 SDK 客户端。TCP 9010 的监听队列长度为 1，只接受一个头显。

| 链路 | 传输 | 谁发起 | 周期 |
|---|---|---|---|
| SDK ↔ 控制器 | UDP 3720–3727 | 主机 `FX_L1_System_Link` | 指令与实时状态 1 kHz；心跳 5 Hz；慢速组头文件标 500 Hz |
| 控制器 ↔ 伺服 | EtherCAT | 控制器上的主站 0/1/2 | 周期未在主机侧读到；PDO 完整度随 `ROBOT_RT` 上报 |
| 头显 ↔ `controller_udp` | UDP JSON、TCP、PICO9 | 头显发位姿；机器人发末端反馈和发现广播 | 末端反馈受 `eef_feedback_rate_hz` 限制；PICO9 超时 500 ms |
| UI / 头显 ↔ 后端 | HTTP、WebSocket 8080 | 客户端 | 请求-响应；事件走 WebSocket |
| UI ↔ ROS | 经后端 `/ws/v1/topics` 转发（UI 1.1.7.3 不连 rosbridge 9090） | 后端推送白名单话题 | 默认 30 fps，UI 端再 50 ms 节流 |
| 主机 ↔ 控制器文件传输 | TCP 10240 | `FX_FileClient_SendFile/RecvFile` | 按需；Apex 不调用（见 [SDK.md 6.4](SDK.md)） |
| 视频 | WebSocket 8554 信令，之后 WebRTC | 订阅者进房间，发布者出 SDP offer | 画面 30 fps 采集，WebRTC GOP 60 |
| 遥操节点之间 | ROS 2，命名空间默认 `tj` | 上游发布 | 由各节点定时器决定 |
| 夹爪 | ROS `Float32`，再转 CAN 或 RS485 | 扳机值来自头显 UDP | ZY RS485 控制上限 200 Hz |

---

## 2. 主机 ↔ 控制器（UDP 3720–3727）

控制器地址在配置示例 `robot_param_luna_v3_680.yaml` 里是 `6.6.7.190`。Core 里只有 `marvin_robot_node` 加载 `libGentoSDK.so` 并打开这些端口。本地端口与控制器端口相同：接收套接字 `bind` 本地同号端口，发送套接字发往控制器同号端口。

| 端口 | 方向 | 长度（字节） | 内容 |
|---|---|---|---|
| 3720 | 双向 | 6 / 7 | 控制权与心跳 |
| 3721 | 控制器 → 主机 | 1110 | 2 字节头 + `ROBOT_RT`（1108） |
| 3721 | 主机 → 控制器 | ≤ 1450 | 1 ms 指令帧 |
| 3722 | 控制器 → 主机 | 954 | 2 字节头 + `ROBOT_SG`（952） |
| 3723 | 双向 | 272 | 左臂末端 `DDSS` |
| 3724 | 双向 | 272 | 右臂末端 `DDSS` |
| 3725 | 控制器 → 主机 | 不定长 | 系统消息文本 |
| 3726 | 主机 → 控制器 | 514 | `"FC"` + `HAND_IN`（512） |
| 3726 | 控制器 → 主机 | 518 | `"FD"` + `HAND_OUT`（4 + 512） |
| 3727 | 双向 | 同上 | 右灵巧手 |

`ROBOT_RT` 前面 2 字节的含义尚未确认。3720 上除主机发出的 `FXBEAT` 外，控制器是否回心跳包尚未确认。

### 2.1 取得控制权

`FX_L1_System_Link` 拒绝全 0、全 255、以及首字节为 127 的地址，返回 `-5`。

```text
主机 → 控制器   36 58 41 53 4b 00     "FXASK\0"     6 字节，最多等 200 ms
控制器 → 主机   46 58 41 43 4b 00 ??  "FXACK\0" + 1 字节结果
```

结果字节为 `1` 才算获准。其他客户端已占用时 SDK 返回 `-22`。

获准后 SDK 再打开 3721–3727，并启动 1 ms 定时器，每个周期依次 `DoBeat`、`DoSend`、`DoRecv`。端口被占用返回 `-2`（网络不通也是 `-2`）。1000 ms 内无响应返回 `-3`。控制器不接受该 SDK 版本返回 `-4`。

然后读参数 `R.BASIC.Name`：

| 字符串 | 机型枚举 | 不匹配 |
|---|---|---|
| `MarvinPro` | 1 | |
| `GentoSkye` | 2 | |
| `GentoLuna` | 3 | |
| 其他 | | 断开，返回 `-20` |

接着读 `R.BASIC.SubName` 和各部件自由度：`R.A0.BASIC.Dof`、`R.A1.BASIC.Dof`、`R.H.BASIC.Dof`、`R.B.BASIC.Dof`、`R.L.BASIC.Dof`（左臂、右臂、头、躯干、升降）。结构体容量是臂 7、头 3、躯干 6、升降 2；实际轴数由这些参数决定。

心跳是 6 字节 `FXBEAT`，在 3720 上每 200 ms 发一次。

链路存活只看 3721 的 `ROBOT_RT`：每收到一帧合法实时包，计数器置 100，每个 1 ms 周期减 1。减到 0 即断链，也就是 **100 ms 内没有合法实时帧就算断开**。

### 2.2 3721 指令帧

`DoSend` 每 1 ms 从 8 个队列取出待发指令，拼成一帧：

```text
偏移  长度  字段
0     2     'F' 'a'          46 61
2     2     长度 u16         值 = 整帧长度 − 6
4     1     校验和 u8        从“子指令数”到帧尾的 8 位累加和
5     1     子指令数 u8
6     …     子指令
```

整帧不超过 1450 字节。放不下的指令留到下一毫秒。子指令编号是 `UdpInsType`，分段为：左臂 0–19、右臂 30–49、头 60–64、躯干 90–98、升降 120–124、用户反馈源 150–153、急停 200–204、轨迹 210–225、MIT 230–231、运维 254。编号表和每条指令的载荷在 [CONTROLLER.md 第 2 节](CONTROLLER.md)。

`marvin_robot_node` 下发前把关节角从弧度乘 57.2958 转成度，升降值乘 1000（推断为米转毫米）。部件当前状态码为 `0xb` 时走 PD 位置接口，否则走普通位置接口。

### 2.3 3721 / 3722 状态

`ROBOT_RT` 是 1 kHz 实时量：帧序号、两路 IMU、三路 EtherCAT PDO 状态、四路用户反馈，以及头、双臂、躯干、升降的指令回显和关节反馈。字段表在 [CONTROLLER.md 第 3 节](CONTROLLER.md)。

`ROBOT_SG` 头文件标为 500 Hz：速度比、刚度阻尼、温度、轨迹状态、PD 传输质量，以及运维应答 `m_OP_SET`。字段表在 [CONTROLLER.md 第 4 节](CONTROLLER.md)。

### 2.4 末端透传与灵巧手

3723、3724 上的 `DDSS` 共 272 字节：

| 字段 | 类型 | 含义 |
|---|---|---|
| `m_CH` | int32 | 通道 |
| `m_SUB_CH` | int32 | 1 = CANFD，2 / 3 = 两路 RS485 |
| `m_Serial` | int32 | 1 到 1000000 循环 |
| `m_Size` | int32 | 有效字节数，1–256 |
| `m_Data` | uint8 × 256 | 透传字节 |

3726、3727：

```text
主机 → 控制器   "FC" | HAND_IN.data[512]
控制器 → 主机   "FD" | HAND_OUT.m_FrameSerial (int32, 对 1000001 取模) | data[512]
```

控制器以 1000 Hz 输出 `HAND_OUT`。手型枚举：0 未使用、1 `TJDH_6`、2 `TJDH_21`、3 `DEXBOT`、4 `STARERA`。

末端透传和 3725 的系统消息先进入 SDK 环形缓冲区。调用方不读时缓冲区写满，新数据被丢弃。

### 2.5 运维与 EtherCAT SDO

运维走 3721 的指令 254，应答在 3722 的 `m_OP_SET`（操作码、30 字节字符串、一个 int32、一个 float、命令序号、返回序号）。参数读写、升级、重启、版本、PD 周期、时间、IP、SN 的编号是 1–22，见 [CONTROLLER.md 第 5 节](CONTROLLER.md)。

编号 23–34 是 EtherCAT SDO 读写。地址打进 `m_OpValueI`：

```text
31          16 15     8 7      4 3        0
index (16b)   subindex  master_id  slave_pos
```

23 起按 int8、uint8、int16、uint16、int32、uint32 排列，每种先 SET 后 GET。写操作的数据在 `m_OpValueS`，读操作的返回数据也在那里。

这是主机能够碰到 EtherCAT 的唯一接口，而且只用于偶尔的配置和诊断。周期数据不从这里走。

### 2.6 文件传输（TCP 10240）

SDK 的 `FX_FileClient_SendFile/RecvFile` 连控制器 TCP 10240。帧格式：`"INSDA@"` + 3 字节百进制长度 + `'#'` + 载荷 `FileIns` + `"ED"`，总长 `len + 12`；文件按 80000 字节分块。Apex 1.1.7.4 的二进制都没有导入这两个函数。字段与指令号见 [SDK.md 6.4](SDK.md)。（观察）

---

## 3. 控制器内部的 EtherCAT

EtherCAT 不出现在主机的 UDP 上。控制器自己是主站，伺服从站挂在它下面。主机只看见两样东西：

- `ROBOT_RT.m_DEVICE_FBK_Pdo_State`，int8 × 3。下标 0/1/2 对应三路主站的过程数据：0 无、1 不完整、2 完整。
- 上面的 SDO 操作码 23–34。

PDO 是每个周期交换的过程数据，关节指令和反馈走这里。SDO 是按索引读写的对象字典，用来改参数、读错误码和固件版本。主站如何组帧、从站顺序、以及每个 PDO 槽位对应哪一个关节，主机侧的 SDK 里没有这张表。（未知）

末端 CANFD、RS485 和灵巧手是控制器上的另一路透传，不占用这三路 PDO。

---

## 4. ROS 2（命名空间 `tj`）

这些话题不出主机。它们把头显数据和规划结果收成关节指令，再交给上一节的 UDP。

```text
controller_udp          control/vr_body、info/vr_connected、手柄位姿与按键
        │
teleop_manager_v2       control/ik_request/vr
        │
ik_request_mux          idle / teleop / vla / replay → control/ik_request
        │
qp_controller           control/qp_controller/*
        │
joint_cmd_mux           teleop / planner / user / replay，过渡 2 s
        │
        ▼
control/joint_cmd_*     至少包含 joint_cmd_body、joint_cmd_head，以及左右臂
        │
marvin_robot_node       见下
```

`marvin_robot_node`：

| 方向 | 名称 |
|---|---|
| 订阅 | `control/joint_cmd_body`、`control/joint_cmd_head`、左右臂关节指令 |
| 服务 | `control/set_mode`、`control/set_ready`、`control/clear_fault`、`control/get_faults` |
| 发布 | `info/joint_feedback`、`info/robot_state`、`info/robot_info`、`info/imu0`、`info/joint_temperatures`、`info/cmd_pos_*` |

左右臂指令话题的完整名字在报告里没有单列。（未知）

遥操范围 `teleop_mode`：0 全身、1 仅双臂、2 双臂加头、3 双臂加躯干，运行时服务是 `control/set_teleop_motion_mode`。

夹爪对遥操暴露的是另一组话题，见第 8 节。扳机值从手柄 JSON 进来，同时发到 `control/gripperValueL` / `control/gripperValueR`。

---

## 5. Pico 头显 ↔ `controller_udp`

两端的字段名和命令号已经对上：机器人端是 `controller_udp` 的反编译，头显端是 APK 1.1.0.3 的 IL2CPP 元数据。端口默认值两边一致。

| 通道 | 端口 | 方向 | 格式 | 机器人端参数 |
|---|---|---|---|---|
| 左手柄 | UDP 9000 | 头显 → 机器人 | JSON | `udp_port_left` |
| 右手柄 | UDP 9001 | 头显 → 机器人 | JSON | `udp_port_right` |
| 左末端反馈 | UDP 9002 | 机器人 → 头显 | JSON | `udp_feedback_port_left` |
| 右末端反馈 | UDP 9003 | 机器人 → 头显 | JSON | `udp_feedback_port_right` |
| 全身骨架 | UDP 9004 | 头显 → 机器人 | JSON | `udp_port_body` |
| 控制会话 | TCP 9010 | 双向 | 二进制 | `tcp_port` |
| 设备发现 | UDP 8888 | 广播 | JSON | `discovery_port` |
| `PICO9` | UDP 9870，控制口 9871 | 双向 | 745 字节 | 写死在日志字符串里 |

TCP 断开后，机器人暂停 JSON 位姿 UDP，`PICO9` 接收保持活动。

### 5.1 手柄 JSON（9000 / 9001）

头显类型 `PoseTriggerMessageL` / `PoseTriggerMessageR`：

| 字段 | 含义 |
|---|---|
| `px` `py` `pz` | 位置 |
| `qx` `qy` `qz` `qw` | 四元数，`qw` 缺省为 1 |
| `grip` | 握持键 |
| `triggerValue` | 扳机，同时驱动夹爪 |
| `buttonX` `buttonY` | 按键 |
| `joystickX` `joystickY` `joystickClick` | 摇杆 |

位置超出阈值会被夹紧。位置全为零时机器人关掉遥操使能。

### 5.2 全身 JSON（9004）

`MultiPoseMessage`。每个关节是一组 `px..qw`，键名为 `head`、`torso`、`pelvis`、`left_elbow`、`right_elbow`、`left_knee`、`right_knee`、`left_foot`、`right_foot`，另有 `user_height`。机器人把它发布成 `marvin_msgs/VrBody`。

### 5.3 末端反馈 JSON（9002 / 9003）

`PoseTriggerMessageRec`：`px py pz qx qy qz qw`、`vibration`、`base_x`、`base_y`、`base_yaw`。位姿已经从 `tracking_base_link` 变到 `base_link`。1.1.7.4 起数据来源话题由 `eef_feedback_topic_left/right` 配置，launch 里设为 `info/teleop_eef_left/right`。

### 5.4 TCP 9010

```text
机器人 → 头显： CF | cmd | len u32 | body | 时间戳 ms u64 | A5
头显 → 机器人： 3F | cmd | len u32 | body | [时间戳 ms u64，可省略] | A5
```

`0x3F` 是 `'?'`，`0xCF` 是头显的 `RECEIVE_PACKET_HEAD`，帧尾都是 `0xA5`。`len` 和时间戳都是小端。

机器人在接收缓冲区里找 `'?'`。`len` 超过 1 MiB 就丢掉 1 字节重新同步。帧尾在 `6 + len`（无时间戳）或 `14 + len`（有时间戳）都接受；两处都是 `0xA5` 时按带时间戳处理。心跳超时由参数决定，超时后断开。

| cmd | 名称 | body |
|---|---|---|
| `0x19` | `CMD_CONNECT` | 字符串 |
| `0x23` `'#'` | `CMD_HEARTBEAT` | 8 字节大端 double 时间戳；机器人用它算 RTT 并回心跳 |
| `0x6c` `'l'` | `CMD_SEND_VERSION` | 字符串 |
| `0x6d` `'m'` | `CMD_FUNCTION_TO_PC` | 头显定义了，机器人不处理 |
| `0x5f` `'_'` | `CMD_FUNCTION_FROM_PC` | 同上 |

心跳 body 是这条链路上唯一确认的大端字段。

### 5.5 `PICO9`（9870）

定长 745 字节。CRC 失败或长度不对的包丢掉。机器人只接受来源 IP 等于当前头显 IP 的包，并只保留套接字里最新的一包。

布局已从头显组帧代码确认（观察，见 [PICO_APK.md](PICO_APK.md) 第 3 节）：

| 偏移 | 长度 | 内容 |
|---|---|---|
| 0 | 5 | 魔数 `PICO9`（ASCII） |
| 5 | 4 | 帧序号 `u32` 小端 |
| 9 | 8 | Unix 毫秒时间戳 `u64` 小端 |
| 17 | 684 | 9 个点：头、左手柄、右手柄、6 个身体关节；每个 19 个 float |
| 701 | 10 | 10 个按键字节；701–704 是 X、Y、A、B，其余恒为 0 |
| 711 | 32 | 8 个 float：左摇杆 x/y、右摇杆 x/y、左右扳机、左右握持 |
| 743 | 2 | CRC16-Modbus（初值 `0xFFFF`，多项式 `0xA001`），小端，覆盖前 743 字节 |

每个点的 19 个 float 在头显里叫 `OpPicoJoint`：位置 `px py pz`，四元数 `qx qy qz qw`，线速度，角速度，线加速度，角加速度。头显以 90 Hz 发送，点位为 ROS 坐标系。机器人不用这些点，也不用 8 个模拟量。遥操位姿走的是 9000/9001/9004 的 JSON。

机器人只取 701–704 四个字节，非 0 即按下，发布 `control/buttonX`、`control/buttonY`、`control/buttonA`、`control/buttonB`。超过 500 ms 没有合法帧，就回调一次“全部松开”。

头显在 9871 上接收 ASCII 控制报文：`APLYLINK` 开始或恢复发送，`RELEASELINK` 暂停发送。机器人的 `maintain_rtudp_link` 定时发 `APLYLINK`，头显 IP 改变时先向旧 IP 发 `RELEASELINK`。

### 5.6 发现（8888）

机器人向“子网前缀 + 255”（例如 `6.6.7.255`）广播：

```json
{"name":"ApexHost","model":"Orin_agx","app_version":"251223"}
```

收到的 JSON 里，`name` 或 `model` 转成小写后包含 `headset`，或者 `name` 等于 `apexheadset`，就记为头显，并按来源 IP 写入发现表。名字与配置的目标一致时更新头显 IP。

头显 1.1.0.3 不说这套协议。它在组播 `224.0.0.225:7447` 上收发 `{msg_type:"scout"|"hello", zid, whatami, locators, metadata{name, model, app_version}}`，不监听 8888；机器人也不加入这个组播组。按静态代码看，两端互相发现不了，头显 IP 需要手填或用 `PlayerPrefsConfig.json`。（推断，见 [PICO_APK.md](PICO_APK.md) 第 5 节）

---

## 6. HTTP 与 WebSocket（8080）

`apex_backend` 是 FastAPI，监听 8080。头显实际调用并且后端存在的路由：

| 方法所在分组 | 路径 |
|---|---|
| 连接 | `/api/v1/backend_connect` |
| 遥操 | `/api/v1/control/set_input`、`set_ik_input`、`teleop_motion_mode`、`base_mode` |
| 录制 | `/api/v1/record/start`、`stop`、`status` |
| 机器人 | `/api/v1/robot/go_home`、`reset`、`reset/status` |

后端另外还有系统、配置、模块、回放和存储，大约 60 个接口。模块配置：

| 方法 | 路径 |
|---|---|
| GET | `/api/v1/module-configs` |
| GET | `/api/v1/modules/{module}/config` |
| GET | `/api/v1/modules/{module}/config/{operation}` |
| PATCH | `/api/v1/modules/{module}/config` |
| POST | `/api/v1/modules/{module}/config/{operation}` |

WebSocket：`/ws/v1/events`、`/ws/v1/topics`、`/ws/v1/modules`、`/ws/v1/logs/{id}`、`/ws/v1/teleop/control`。

UI 1.1.7.3 除 8080 外只用回放 8012 和信令 8554。打包文件里还定义了 rosbridge 9090、`HTTP_API` 8081、`CONVERT_API` 8082、`ROS_SERVICE` 8000、`MODE_SERVICE` 8001，但没有任何调用点（见 [UI.md 第 4 节](UI.md)）。回放服务是 `gento_replay_ui_node.py`，前缀 `/api/gento_replay`，下面有 `/status`、`/bags`、`/bags/latest`、`/record`、`/playback`。

`/ws/v1/topics` 只由服务器推送 `{topic, msg}`，白名单默认不含 `info/gripper_feedback_L/R`；`/ws/v1/teleop/control` 接受 `footkey`、`teleop_motion_mode`、`ik_input` 三种消息。详见 [UI.md 第 6 节](UI.md)。

头显元数据里的 `/api/connect`、`/api/info`、`/api/msg`、`/api/get-msg` 不是机器人的接口，而是头显自己在 8556 端口提供的 WebRTC 信令服务（`Apex.VideoSender.SignalingServer`），用来把头显画面推给浏览器。（观察，见 [PICO_APK.md](PICO_APK.md) 第 4 节）

请求和响应的 JSON 模式以 `apex_backend` 源码为准，本文不展开。

---

## 7. 视频信令（WebSocket 8554）

Camera 把四路 1280×720、30 fps 的画面拼成 3840×2160，再编成一路 WebRTC：1920×1488，目标码率 8.24 Mbps（自适应范围 2–12 Mbps），GOP 60。信令服务是 `webrtc_signal_server.py`。三个房间 `10`、`11`、`12` 的画面相同；每个房间一个发布者、一个订阅者。头显用 10，UI 优先用 11，12 留给第三个观看端（推断）。新订阅者以关闭码 4000 踢掉旧订阅者。

消息都是带 `message_id` 的 JSON。

| 方向 | id | 名称 | 字段 |
|---|---|---|---|
| 客户端 → 服务器 | 212 | LOGIN | `peer_name` |
| 客户端 → 服务器 | 216 | PUBLISH | `channel_id` |
| 客户端 → 服务器 | 217 | SUBSCRIBE | `channel_id` |
| 客户端 → 服务器 | 215 | MESSAGE | `type`：0 是 SDP，`body` 为字符串；1 是 ICE，`body` 含 `candidate`、`mid`、`mLineIndex` |
| 服务器 → 客户端 | 318 | LOGIN 应答 | `code` |
| 服务器 → 客户端 | 320 | PUBLISH 应答 | `code`、`stream_id` |
| 服务器 → 客户端 | 321 | SUBSCRIBE 应答 | `code`、`stream_id` |
| 服务器 → 客户端 | 319 | 转发 MESSAGE | 原样 |
| 服务器 → 客户端 | 322 | 订阅者断开 | `stream_id` |

`code`：0 成功、1 就绪、-1 错误（带 `reason`）。订阅成功后服务器给发布者发 `320` 且 `code = 1`，由发布者发起 SDP offer。

---

## 8. 末端工具

这些帧在控制器透传或 Tool 节点之后，不经过 SDK 的 3721 指令帧。

### 8.1 统一的 ROS 口

| 名称 | 类型 | 含义 |
|---|---|---|
| `/tj/control/gripperValueL`、`gripperValueR` | `Float32` | 0 松开、1 按下 |
| `/tj/info/gripper_feedback_L/R` | `Float32MultiArray` | 各驱动字段不同 |
| `/tj/info/gripper_feedback_L/R_err` | `Int32MultiArray` | 错误码 |
| `/tj/control/reset_grippers` | `Trigger` | 复位或张开 |

`apex_can_bridge` 只是 SocketCAN 与 `can_msgs/Frame` 话题之间的桥（`/apex_can/send_leftend`、`get_leftend` 等），不走 3723/3724。DM、ZY 夹爪节点自己直接打开 `vcan0/1`（bridge）或 `can0/1`（direct）。线上帧（详见 [TOOL.md](TOOL.md) 第 4 节）：

| 末端 | 指令 | 反馈 |
|---|---|---|
| DM（达妙 MIT） | ID 1 / 2；位置 16 位 ±12.5 rad、速度 12 位 ±30、kp 12 位 0–500、kd 12 位 0–5、力矩 12 位 ±10；使能 `FF×7 FC`、失能 `FF×7 FD` | ID 0x11 / 0x12 |
| ZY（CAN） | ID 8 / 9；`[0, 位置, 速度, 力, 加速度, 减速度, 0, 0]`，位置字节 0 为闭合 | 同 ID；`[故障码, 状态, 位置, 速度, 力]` |
| XHAND | USB-RS485 3 Mbaud；`55 AA FE <ID> <命令> <长度 LE16> <载荷> <CRC16/XMODEM>` | 同格式 |
| 一代 Wuji | USB 批量端点 0x01 / 0x81，CANopen 风格 SDO + PDO；关节对象 `0x2000 + 0x800×手指 + 0x100×关节` | 同 |

一代 Wuji 不用上表的统一 ROS 口，订阅 `/hand_<side>/joint_commands`（20 关节 `JointState`）。

### 8.2 ZY RS485

左 `/dev/ttysWK1`（ID 8），右 `/dev/ttysWK3`（ID 9），115200 8N1。控制上限 200 Hz，应答超时 50 ms。两个方向都是 12 字节，以 `41 41` 开头。校验是第 2 到第 10 字节之和按位取反后的低 8 位。

```text
指令：41 41 | id | 00 | a | sf | sf | b | c | 00 00 | checksum
应答：41 41 | id | b3 | b4 | b5 b6 b7 | b8 b9 b10 | checksum
```

应答的 `id` 必须和请求一致。`b3` 不小于 5，或 `b4` 不小于 4，整帧丢弃。解析器在字节流里滑动找 `AA`，校验失败就丢 1 字节。

字节含义是推断：指令的 `a`、`sf`、`b`、`c` 对应目标位置、速度、力、加速度、减速度，速度和力被绑成同一个 `speed_force_byte`。应答的 `b3`–`b7` 对应故障码、状态（0 到位、1 运动、2 堵转、3 掉落）、位置、速度、力。

### 8.3 Wuji 二代

以太网直连，厂商 SDK `wuji-sdk 2026.8.3`。现场用过的地址是左 `192.168.10.110`、右 `192.168.10.111`。每只手 20 个关节，单位弧度。模式话题 `/tj/control/footkey2`：0 待机、1 遥操、2 回 Home、3 用户、4 回放。使能是 `/tj/hand_left2/set_enabled`。厂商帧格式不在本仓库里。

走控制器 3726/3727 的灵巧手是另一条路径，手型由 `FXHandType` 区分，和 Wuji 二代的以太网 SDK 不是同一个口。
