# Pico 头显 APK 逆向记录（Apex-VR 1.1.0.3）

日期：2026-11-11。对象是 `packages/Apex-VR_v1.1.0.3_pxr.apk`（包名 `com.KernalMind.Apex_Teleop`，`versionName` `1.1.0.3_pxr`）。旧版 `packages/Apex_Teleop_1.0.8.2_pxr.apk` 只用作对照。

本文回答四个问题：头显发给机器人的 `PICO9` 帧每个字节是什么；`/api/connect` 等 4 个路由由谁提供；设备发现两端能不能对上；按键到功能的绑定在哪里、是什么。机器人端的对应实现见 [REVERSE_ENGINEERING.md](REVERSE_ENGINEERING.md) 第 7 节和 [COMM_PROTOCOL.md](COMM_PROTOCOL.md)。

证据标记沿用主文档：**观察**（直接读到的元数据、反汇编、序列化数据）、**推断**（由观察推出）、**未知**（未确认）。

全部结论来自静态分析，**没有在头显或真机上运行、抓包验证过**。

---

## 1. 结论摘要

1. `PICO9` 帧 745 字节已逐字节确认：偏移 5–16 是 `u32` 帧序号加 `u64` Unix 毫秒时间戳；9 个点位依次是头、左手柄、右手柄和 6 个身体关节；10 个按键只用前 4 个（X、Y、A、B）；8 个模拟量是两个摇杆的 x/y、两个扳机和两个握持；CRC 是 CRC16-Modbus，与机器人端一致。（观察，第 3 节）
2. 发送频率是 **90 Hz**。构造函数里写的是 100，但场景序列化值 `90.0` 会覆盖它。（观察，第 3.4 节）
3. `/api/connect`、`/api/info`、`/api/msg`、`/api/get-msg` 的服务端是**头显自己**：`Apex.VideoSender.SignalingServer` 在 8556 端口起 `HttpListener`，用来把头显画面通过 WebRTC 推给浏览器。机器人端没有这几个路由是正常的。（观察，第 4 节）
4. **两端的设备发现协议对不上**。头显只在组播 `224.0.0.225:7447` 上收发 Zenoh 风格的 JSON（`msg_type` = `scout`/`hello`）。机器人 `controller_udp` 只在 UDP 8888 上收发扁平 JSON（`{"name":"ApexHost",...}`），而且不加入组播组。按静态代码看，头显列表里不会出现机器人，机器人也认不出头显的 hello。实际连接要靠手填 IP 或 `PlayerPrefsConfig.json`（默认 `6.6.7.123`）。（观察 + 推断，第 5 节）
5. 按键绑定不在代码里，在场景数据 `data.unity3d` 里：11 条手势配置对应 14 个功能。和手册对照，多出两条手册没写的绑定：**左摇杆双击切到"Gento Arms Head Control"，右摇杆双击切到"Gento Fullbody Control"**。（观察，第 6 节）
6. 发布场景里 `TeleopManager.useRosCoordinateSystem = true`，因此 `PICO9` 点位和 `CMD_SEND_VERSION` 都按 ROS 坐标系输出。（观察，第 3.2 节）
7. 传输协议选 `Reliable` 时，位姿改走 TCP 命令 `0x6d`，机器人不处理这个命令，遥操会失效；必须用内置的 `BestEffort`（UDP JSON）。UDP JSON 按渲染帧发送，名义 90 Hz；机器人每 1 s 发一次 `APLYLINK`。（观察 + 推断，第 7.1 节）

---

## 2. 样本与方法

| 文件 | SHA-256 |
|---|---|
| `packages/Apex-VR_v1.1.0.3_pxr.apk` | `eef9eb47c65f74ca19c41364c2172ac3e3a7db78879ece282af89a2e5e38f233` |
| `assets/bin/Data/data.unity3d` | `d71509c8a26f4b0d7b7690765a9a1dd46693ab9e3ca324050e97234cae5888ab` |

`~/Downloads/Apex-VR_v1.1.0.3_pxr.apk` 是另一个构建（SHA-256 前缀 `7c6e50f4`），本文未分析。它的元数据里同样有 `224.0.0.225` 和 `ApexHeadset`，没有 `ApexHost`。（观察）

两个 APK 都只有 v2 签名，证书 SHA-256 相同：`b5f55d9fb05c5014f2bd4a4703dfefd70a6ae9de1af6e6895ce4db263be53540`。（观察）

| 证据 | ID |
|---|---|
| 1.1.0.3 IL2CPP 元数据 | `ev_3f2bde08c59989f75f210aebc1fd74f94ea258e12a2bd17616ab87d95ea915cd` |
| 1.0.8.2 IL2CPP 元数据 | `ev_c9e8949e9553473aa804bdff1c6854760c6c3a2701a969baa87574a45d0d6685` |
| 1.1.0.3 签名 | `ev_3de612610650718e5be56ed40b41f7d678e2a36a486e4aa67c9971156e68ebd1` |
| 1.0.8.2 签名 | `ev_4bca5fe7fa7f6fd79a7acc307743a801ea3e9e60259c4aba09e9d49c6fb85ad3` |

方法：

- REA `inspect_il2cpp_metadata` 读取元数据（v31，未加密；95 个镜像、16052 个类型、128219 个方法，其中 114668 个有代码），同时传入 `libil2cpp.so` 恢复方法地址。业务代码在 `Assembly-CSharp`（镜像 12）。
- `llvm-objdump-14` 反汇编 `libil2cpp.so`（101442560 字节）中 `Assembly-CSharp-firstpass` 和 `Assembly-CSharp` 的全部方法，再用脚本把 `bl` 目标、GOT 装载和 IL2CPP 运行时元数据槽注释成类型名、方法名、字段名和字符串。槽的初值是 `(usage << 29) | (index << 1) | 1`。
- 字段的访问标志从 `Il2CppType.attrs` 读取（`types` 表在 `libil2cpp.so` 的 `0x5c4b930`，共 54438 项）；`[SerializeField]` 等属性从元数据的 `attributeData` / `attributeDataRange` 读取。
- 场景里的组件参数：`data.unity3d` 的 typetree 已被剥离，因此先用 UnityPy 1.25.4 取出 MonoBehaviour 的原始字节，再按上面得到的"哪些字段会被序列化"手工解码。按键绑定解码后剩余字节为 0，说明布局读对了。

脚本在 `_re/il2cpp_tools/`：

| 脚本 | 用途 |
|---|---|
| `dump.py` | 输出类、字段、方法和方法地址 |
| `disasm.py` | 按方法名或地址范围反汇编并注释 |
| `field_data.py` | 读字段默认值和 RVA 数据（`const`、静态数组初值） |
| `field_attrs.py` | 读字段访问标志和 `[SerializeField]` 等属性 |
| `unity_mb.py` | 列出场景中的 MonoBehaviour，导出指定类的原始字节 |
| `unity_interaction.py` | 解码 `TeleopInteractionConfigSO` 和 `TeleopInteractionDispatcher` |

证据包 `_re/vr/evidence_il2cpp.json` 同时含两个版本的记录，脚本用环境变量 `IL2CPP_MATCH=<元数据路径子串>` 选择。注意别让 1.0.8.2 的 `IL2CPP_MATCH` 残留在 shell 里，否则会用错记录去解 1.1.0.3 的二进制。

产物：`_re/vr/dump_assembly_csharp.cs`（9290 行）、`_re/vr/disasm/`、`_re/vr/strings_by_function.tsv`（1978 行，按函数列出字符串引用）、`_re/vr/interaction_bindings.txt`、`_re/vr/unity_mb.txt`。1.0.8.2 的对应产物在 `_re/vr_1082/`。

---

## 3. `PICO9` 帧（头显 → 机器人 UDP 9870）

**依据**：`Apex.Network.RTUDP.RTUDPSender::AssemblePico9PacketInPlace`（`0x2b2d5f0`）的反汇编。`BinaryWriter` 的虚表槽：`Write(byte)` 456、`Write(byte[])` 488、`Write(ushort)` 584、`Write(uint)` 616、`Write(ulong)` 648、`Write(float)` 664。1.0.8.2 的组帧逻辑与此相同，只是每个虚表槽都多 32。（观察）

### 3.1 布局

| 偏移 | 长度 | 内容 |
|---|---|---|
| 0 | 5 | `OP_PICO_MAGIC`，ASCII `PICO9`（`'9'` 是魔数的一部分） |
| 5 | 4 | `_sequenceId`，`u32` 小端，每帧先写后加 1 |
| 9 | 8 | `DateTimeOffset.UtcNow.ToUnixTimeMilliseconds()`，`u64` 小端；同时存入 `LastTimestampMs` |
| 17 | 684 | 9 个 `OpPicoJoint`，每个 19 个 `float`，顺序见 3.2 |
| 701 | 10 | 10 个按键，每个 1 字节（0/1），见 3.3 |
| 711 | 32 | 8 个 `float` 模拟量，见 3.3 |
| 743 | 2 | CRC16-Modbus，覆盖前 743 字节，以 `ushort` 小端写入；同时存入 `LatestCrc` |

函数返回 745。（全部为观察）

CRC 由 `RTUDPSender::CalculateCrc16`（`0x2b2ef18`）计算：初值 `0xFFFF`，逐位右移，反射多项式 `0xA001`，无末尾异或。这就是 CRC16-Modbus，与机器人端 `RtudpReceiver::valid_frame` 一致。（观察）

`OpPicoJoint` 的 19 个 `float` 按声明顺序排列：`px py pz`、`qx qy qz qw`、`vx vy vz`、`avx avy avz`、`ax ay az`、`aax aay aaz`。

### 3.2 9 个点位

| 序号 | 来源 | `TeleopManager` 字段偏移（位置、姿态、速度、角速度、加速度、角加速度） |
|---|---|---|
| 0 | 头 | 96、104、120、128、136、144 |
| 1 | 左手柄 | 152、160、240、248、256、264 |
| 2 | 右手柄 | 272、280、360、368、376、384 |
| 3–8 | `GetBodyJoint(bodyTrackingSystem, BodySparseIndices[i-3])` | — |

- `BodySparseIndices = [0, 4, 5, 10, 11, 9]`，是静态数组，初值从 `<PrivateImplementationDetails>` 读出。（观察）
- 按 Pico `BodyTrackerRole` 的编号，这 6 个依次是 Pelvis、LEFT_KNEE、RIGHT_KNEE、LEFT_FOOT、RIGHT_FOOT、SPINE3。（推断：编号对应关系取自 Pico SDK 的枚举顺序，没有在 APK 里逐项核对）
- 没有身体追踪系统时，点位 3–8 全部写 0。（观察）
- `TeleopManager.useRosCoordinateSystem` 为真时，每个点位先经过 `ROS2.Transformations::Unity2Ros` 再写入。发布场景里这个字段的序列化值是 **true**。（观察）

### 3.3 按键与模拟量

| 按键下标 | 含义 | 来源字段（`TeleopManager` 偏移） |
|---|---|---|
| 0 | 左 primary（X） | 200 |
| 1 | 左 secondary（Y） | 208 |
| 2 | 右 primary（A） | 320 |
| 3 | 右 secondary（B） | 328 |
| 4–9 | 恒为 0 | — |

| 模拟量下标 | 含义 | 来源字段 |
|---|---|---|
| 0、1 | 左摇杆 x、y | 224 |
| 2、3 | 右摇杆 x、y | 344 |
| 4 | 左扳机 | 184 |
| 5 | 右扳机 | 304 |
| 6 | 左握持 | 192 |
| 7 | 右握持 | 312 |

机器人端只读按键 0–3，并按 X、Y、A、B 发布，顺序与头显一致。（观察，两端对照）

### 3.4 发送与链路控制

- 目标端口取自 `GetEffectiveSendPort`，默认 9870；头显在 9871 上监听（场景中 `RTUDPReceiver.listenPort = 9871`）。（观察）
- 发送线程用 `Stopwatch` 定时，结合 `Sleep` 和 `SpinWait`，两块 2048 字节缓冲区交替写和发。（观察）
- 频率：`RTUDPSender.sendRateHz` 是 public 字段。构造函数写 100（`0x42C80000`），场景序列化值是 `0x42B40000` = **90.0**，运行时以场景值为准。（观察）
- 9871 上的 ASCII 控制报文按前缀匹配（`RTUDPReceiver.<>c__DisplayClass45_0::<ProcessIncomingPacket>b__0`）：
  - `APLYLINK` 触发 `OnAplyLinkReceivedGlobal(endpoint)`。
  - `RELEASELINK` 触发 `OnReleaseLinkReceivedGlobal`，随后 `RTUDPManager.StopSend` 打印 `Send temporarily stopped. Will resume automatically if APLYLINK is received.`（观察）
- 机器人端对应 `RtudpReceiver::maintain_link`（`controller_udp` `0xc0f50`）：
  - 向头显 IP 的 9871 发 8 字节 `APLYLINK`；头显 IP 变化时先向旧 IP 发 11 字节 `RELEASELINK`。
  - `stop`、析构和 `set_peer_ip` 里也发 `RELEASELINK`。
  - `maintain_link` 内部没有计时，每调用一次就发一次。它由构造函数里的 `create_wall_timer<long, std::ratio<1,1>>(1, …)`（`0xb6184`–`0xb61b0`，绑定 `ControllerUdpNode::maintain_rtudp_link`）驱动，周期 **1 s**。重建版 `controller_udp_node.cpp` 用的也是 `1s`。（观察）
  - 因此头显收到 `RELEASELINK` 暂停后，最多约 1 s 就会因下一个 `APLYLINK` 恢复发送。（推断）

---

## 4. 头显自带的 HTTP 服务（8556）

**依据**：`Apex.VideoSender.SignalingServer` 和 `VideoSender.EnsureSignalingServerStarted`（`mov w1, #8556`）。

- 用 `HttpListener` 监听 `http://*:{port}/`，失败时退到 `localhost` 和 `127.0.0.1`；端口写死为 8556。（观察）
- 路由：

| 路由 | 响应 |
|---|---|
| `/`、`/index.html` | `ReceiverPage.html`（浏览器端接收页） |
| `/api/info` | `{"version":"…","status":"ok"}` |
| `/api/connect` | `{"status":"ok"}` |
| `/api/msg` | `{"status":"received"}`，接收浏览器发来的信令 |
| `/api/get-msg` | 待发信令的 JSON 数组（长轮询） |

- 所有响应都带 CORS `*`，并且不缓存。（观察）
- 用途是把头显视角经 WebRTC 推给浏览器，有第一人称和自由视角两种，并可选画质，对应手册 §1.7。（观察 + 手册）
- 场景中 `VideoSender.Config` 的值：1280×960、30 fps、目标码率 2.5 Mbps、最低 1 Mbps、`scaleResolutionDownBy` 1.0、ICE 策略 `all`、无 ICE 服务器、数据通道 `control`（有序）、自动启动信令、最多 4 个信令客户端、统计间隔 2 s。`qualityPreset` 的序列化值是 2；按枚举声明顺序 High、Regular、Low 对应 Low。（观察；预设到参数的映射是推断）

这 4 个路由和机器人上的 WebRTC 信令（WebSocket 8554）是两条独立的链路。主文档 §7.9 里"服务端未知"的说法到此结束。

---

## 5. 设备发现：两端协议不一致

### 5.1 头显端（`Apex.NetworkHelper.LANDiscoveryManager`）

- 运行时参数取构造函数初值：`enableLanScouting = true`、`scoutInterval = 2.0 s`、`enableLanAutoDiscovery = true`、`maxMisses = 3`、`pruneCheckInterval = 2.0 s`、`discoveryPort = 7447`、`whatami = Peer`。这些字段都是 private 且没有 `[SerializeField]`，场景改不了。（观察）
- 场景里这个组件只序列化了 `_devices`（带 `[SerializeField]`，空列表）和 4 个 public `UnityEvent`，共 20 字节，全为 0。（观察）
- `mainTcpPort = 8888` 没有任何代码读取。（观察）
- `OnEnable` → `StartDiscovery`：
  - 建 `UdpClient`，绑定 `IPAddress.Any:7447`，加入组播组 `224.0.0.225`（`const`），打开组播回环，TTL 设为 1。
  - `enableLanAutoDiscovery` 为真时启动监听线程 `LANDiscoveryListenerThread`。
  - `enableLanScouting` 为真时启动 `ScoutLoop` 协程。
  - 最后不论开关如何，各发一次 scout 和 hello。（观察）
- 报文是 `ZenohMsg` 的 JSON：`{msg_type, zid, whatami, locators, metadata{name, model, app_version}}`。
  - `msg_type` 只有 `scout` 和 `hello` 两种。
  - 头显的 hello：`metadata.name = "ApexHeadset"`、`model = SystemInfo.deviceModel`、`app_version = BuildVersion`；`locators` 为 `tcp/{ip}:{Apex_PortTCP}`、`udp/{ip}:{Apex_PortRecL}`、`udp/{ip}:{Apex_PortRecR}`。（观察）
- 收到 `scout` 就回 hello；收到 `hello` 交给 `ProcessHelloMessage`：
  - 取第一个以 `tcp/` 开头的 locator，截出 IP，再用 `metadata.name` 记一台设备，打印 `Discovered new device: '…' (…) ZID: …`。
  - 不带 `msg_type` 的报文会被忽略。（观察）
- 界面 `Apex.Dashboard.FillTargetIPButton` 从 `GetDiscoveredDevicesSnapshot` 取设备列表，显示 `name + " " + ip`，没有设备时显示 `Searching on LAN...`；点主按钮把 IP 填进目标输入框。手册 §1.4 说的"ApexHost x.x.x.x"提示就是这个按钮，前提是有设备发来 `metadata.name = "ApexHost"` 的 hello。（观察 + 推断）
- 1.0.8.2 的这部分逻辑与 1.1.0.3 相同。三份元数据（1.0.8.2、1.1.0.3、`~/Downloads` 里的另一个 1.1.0.3 构建）都没有 `ApexHost` 字符串。（观察）

### 5.2 机器人端（`controller_udp` 1.1.7.4）

- 发现套接字绑定 `0.0.0.0:discovery_port`（默认 8888，立即数在 `0xb4544`）。（观察）
- 全部 `setsockopt` 调用都是 `SOL_SOCKET` 级别（`SO_REUSEADDR` / `SO_BROADCAST`），没有 `IPPROTO_IP` / `IP_ADD_MEMBERSHIP`，也就是不加入任何组播组。（观察）
- 广播 `{"name":"ApexHost","model":"Orin_agx","app_version":"251223"}` 到"子网前缀 + 255"的 8888 端口；收到报文时检查顶层 `name` / `model` 是否含 `headset`，或 `name` 是否等于 `apexheadset`。（观察，见主文档 §7.7）
- `marvin_teleop/ros_comm_mock.py` 的模拟实现一样：在 8888 上监听顶层 `name == "ApexHeadset"`，广播 `{"name":"ApexHost","model":"Windows_Mock","app_version":"251223"}`。（观察）
- 在 Core、Tool、Camera、Web 四个安装包里搜索 `224.0.0.225`、`whatami`、`msg_type`、`zenoh`，除上面两个文件里的 `ApexHeadset` 外没有任何命中。（观察）

### 5.3 结论

| | 头显 1.1.0.3 | 机器人 1.1.7.4 |
|---|---|---|
| 地址 | 组播 224.0.0.225:7447 | 广播 x.x.x.255:8888 |
| 报文 | `{msg_type, zid, whatami, locators, metadata{name,…}}` | `{name, model, app_version}` |
| 识别对方 | `msg_type == "hello"`，用 `metadata.name` 和 `tcp/` locator | 顶层 `name` / `model` 含 `headset` |

两边的端口、地址类型和 JSON 结构都不同。按静态代码看，头显听不到机器人的 8888 广播，即使听到也会因为缺少 `msg_type` 而丢弃；机器人不加入 224.0.0.225，而且 hello 的 `name` 在 `metadata` 里，不在顶层。（推断）

实际影响：手册描述的自动发现在这个版本组合下不会生效。头显的目标 IP 来自手动输入或 `PlayerPrefsConfig.json`（内置值 `6.6.7.123`）；机器人端的头显 IP 则在 TCP 9010 连接建立时从对端地址更新（日志 `[TCP] Headset connected from %s:%d`）。（推断；未抓包验证）

**未知**：是否有别的版本的机器人软件实现了 Zenoh JSON 发现（`ApexHost` 这个名字与机器人广播里的 `name` 一致，看起来像是同一个设计换了报文格式）；手册截图对应哪个版本。

---

## 6. 按键与功能绑定（`Apex.Interaction`）

**依据**：`data.unity3d` 中 11 个 `TeleopInteractionConfigSO` 和 1 个 `TeleopInteractionDispatcher` 的序列化数据（`_re/vr/interaction_bindings.txt`）。

`TeleopInteractionDispatcher` 的时间常数（元数据默认值）：双击间隔 0.3 s，长按 0.8 s，组合键窗口 0.8 s，组合键冷却 0.8 s。（观察）

| 手势 | 输入动作 | 功能 | 实际调用 |
|---|---|---|---|
| Y 单击 | `XRI Left/ButtonY` | Start Teleoperation | `TeleopManager.StartTeleopReceive()`、`StartTeleopSend()` |
| X 单击 | `XRI Left/ButtonX` | Stop Teleoperation | `TeleopManager.StopTeleopSend()` |
| A 单击 | `XRI Right/ButtonA` | Return to Initial Pose | `FastAPIResetManager.ResetOrGoHomeCurrentModel()` |
| B 单击 | `XRI Right/ButtonB` | Record Toggler | `FastAPIRecordManager.ToggleRecording()` |
| B 长按 | `XRI Right/ButtonB` | Record Discard | `FastAPIRecordDeleteManager.DeleteRecording()` |
| 双握持双击 | 左右 `Select Value` | Continuous Control | `ContinuousGripEnableController.ToggleContinuousEnable()` |
| 右摇杆长按 | `XRI Right Interaction/Scale Toggle` | Drive Chassis by Thumbstick | `ChassisModeController.SetModeJoystick()` |
| 左摇杆长按 | `XRI Left Interaction/Scale Toggle` | Drive Chassis by Body | `ChassisModeController.SetModeWholeBody()` |
| 双摇杆长按 | 左右 `Scale Toggle` | Disable Chassis Control | `ChassisModeController.SetModeNoChassis()` |
| 左摇杆双击 | `XRI Left Interaction/Scale Toggle` | Gento Arms Head Control | `FastAPIInputManager.SetTeleopModeArmsHead()` |
| 右摇杆双击 | `XRI Right Interaction/Scale Toggle` | Gento Fullbody Control | `FastAPIInputManager.SetTeleopModeFullBody()` |

- 每个功能都会先调用 `AudioManager.PlaySFX(ButtonPop)` 播放提示音。（观察）
- 14 个已注册功能中有 3 个没有绑定手势：`Teleoperation Toggler`（`TeleopManager.ToggleTeleop()`）、`Continuous Control Start` / `Stop`（`SetContinuousEnable(true/false)`）。它们只能通过 `ExecuteFunction(name)` 按名字调用。（观察）
- 和手册对照：前 9 行一致；最后两行（摇杆双击切换遥操模式）手册没有写。手册里的"摇杆控制底盘旋转/平移""菜单键长按重置 XR 原点""扳机点 UI / 控制夹爪""握持控制机器人"不经过这个分发器，走的是 `PICO9` 模拟量、UDP JSON 位姿和 XR Interaction Toolkit。（观察 + 推断）

---

## 7. 配置与其他

- **PlayerPrefs 键**：`Apex_IPAddress`、`Apex_PortTCP`、`PortPubL/R`、`PortRecL/R`、`PortPubBody`、`PortWebRTC`、`PortFastAPI`、`TeleopMode`、`TransportProtocol`、`UserHeight`、`Language`、`IsStereoVideo`、`ActivateWristVideo`、`WebRTCBandwidth`、`LastBuildGUID`、`LastConfigIdentifier`、`LastInstalledVersion`、`ConfigInitialized`。（观察）
- **IP 兜底值**：代码里是 `192.168.12.123`；内置 `PlayerPrefsConfig.json` 是 `6.6.7.123`（`configIdentifier` `lab`，`transportProtocol` 1，`webrtcServerPort` 8554，`fastapiServerPort` 8080）。（观察）
- 配置会解压到 `/sdcard/Android/data/com.KernalMind.Apex_Teleop/files/PlayerPrefsConfig.json`。版本、构建 GUID 或 `configIdentifier` 不一致时覆盖本地值。（观察）
- **`CMD_SEND_VERSION`（TCP `0x6c`）的 body**是 JSON `VersionPayload`：
  - `version`：`Resources/BuildVersion` 文本，没有时用 `Application.version`；
  - `protocol`：`TeleopManager._activeProtocol.ToString()`，`Reliable` 或 `BestEffort`；
  - `coordinateSystem`：`ros` 或 `unity`。（观察）
- **应用内更新**：`ReleaseListPull` 请求 `https://api.github.com/repos/{0}/{1}/releases?per_page={2}`，带 `Accept: application/vnd.github+json` 和 `User-Agent: Unity-XR-App-Updater`，只保留后缀为 `_pxr.apk` 的附件（场景值）；缓存到 `release_list_cache.json`；下载链接前加 `https://ghproxy.net/` 后用系统浏览器打开。（观察）仓库参数的字符串是 `Gento-Teleoperation-Apex` 和 `KernelMind_Apex_VR_Apk`，推断分别是 owner 和 repo。（推断）
- **权限**：`INTERNET`、`ACCESS_NETWORK_STATE`、`ACCESS_WIFI_STATE`、`CHANGE_WIFI_MULTICAST_STATE`、`CAMERA`、`RECORD_AUDIO`、`MODIFY_AUDIO_SETTINGS`、`BLUETOOTH`、`WAKE_LOCK`、`com.picovr.permission.SPATIAL_DATA`、`com.pvr.tobactivate.permission.AUTH_CHECK`。启动 Activity 为 `com.unity3d.player.UnityPlayerGameActivity`，使用 Unity OpenXR 1.4.1。（观察）

### 7.1 传输协议与各链路发送频率

`TransportProtocol` 存在 `TeleopManager._activeProtocol`（+32）里，由 `RefreshProtocolFromConfig` 从 `PlayerPrefsConfigSO.transportProtocol` 读入。它决定遥操位姿走哪条链路（观察，`StartTeleopSend` `0x2b02f74`、`StartTeleopReceive` `0x2b02e34`）：

| 值 | 名称 | `StartTeleopSend` | `StartTeleopReceive` |
|---|---|---|---|
| 0 | `Reliable` | 只把 `IsTcpDataEnabled`（+464）置 1，日志 `TCP Data Sending Enabled.`；不开 UDP | 不开 UDP 接收 |
| 1 | `BestEffort` | `UDPDashboardManager.StartReceivingConnections` + `StartSendingConnections`，日志 `Started UDP sending and receiving.` | `StartReceivingConnections`（末端反馈 9002/9003） |

- Reliable 下位姿由 `TcpDataPublisher.LateUpdate` 发出：条件是 `TcpManager` 状态为 3（已连接）且 `IsTcpDataEnabled` 为真；按 `maxSendRateHz` 限速；`PublishTracking` 把 `UepTrackingMessage` 转成 JSON，经 `NetworkCommander.SendMessage(109, …)` 走 TCP，也就是命令 `0x6d` `CMD_FUNCTION_TO_PC`。（观察）
- 机器人 `controller_udp` 的 `handle_tcp_packet` 不处理 `0x6d`（主文档 §7.5），所以**选 Reliable 时机器人收不到位姿，也没有末端反馈**。内置配置用的是 `transportProtocol: 1`（BestEffort），应保持这个值。（观察 + 推断）
- `PICO9`（9870）不受这个选项影响，两种模式下都会发送。（观察：`StartTeleopSend` 里没有 RTUDP 分支）

发送频率：

| 链路 | 频率 | 依据 |
|---|---|---|
| UDP JSON 位姿 9000/9001/9004 | 每渲染帧一次，名义 **90 Hz** | `EgocentricDataPublisher.LateUpdate` 每帧调用 `PublishBody`，`isSending` 为真时再调 `PublishLeftHand` / `PublishRightHand`，三者都不读时间；`PICOProjectSetting.displayFrequency` 场景值为 90（`0x5a`）。实际频率随帧率变化，掉帧时降低（推断） |
| TCP UEP 位姿（仅 Reliable） | 最高 60 Hz | `TcpDataPublisher.maxSendRateHz` 场景值 60.0 |
| TCP UEP 扩展数据 | 最高 60 Hz | `UepExtensionDataPublisher.maxSendRateHz` 场景值 60.0；场景只开了 `sendFullBodySparse` 和 `sendDevicePosition` |
| `PICO9` 9870 | 90 Hz | 3.4 节 |
| 机器人 `APLYLINK` | 1 Hz | 3.4 节 |

### 7.2 与 1.0.8.2 的差异（类型级）

- 1.1.0.3 删除：CycloneDDS 相关（`Ros2TransformPublisher`、`geometry_msgs`、`libddsc`）、`QuickviewWebRTCReceiver`、`WebRTCVideoReceiver`、`TCPClient`、`TeleopAxisSwitch` 的模式枚举。（观察）
- 1.1.0.3 新增：`Apex.Interaction.*`（第 6 节的分发器）、`ContinuousGripEnableController`、`RecenterPoseProcessorHandler`、`RecoverySpeedLevel`、`Apex.OffscreenUI.*`、`Apex.XR.CompositionLayers.OpenXRStereo*`、`TeleopHandPoseOffset`、`TeleopModePreset`、`TeleopTrackingType`、`TrackingBackendHook`、`FastAPIRecordDeleteManager`、`ReleaseListPull`、`MarkdownToTmpConverter`、`PbsServiceController`、`StreamingAssetsHelper`、`UIInteractableController`。（观察）
- `TeleopManager` 的字段顺序两版相同；`TransportProtocol` 从 `Apex.Network` 移到了 `Apex.Interaction`。`PICO9` 组帧逻辑相同。（观察）

---

## 8. 仍未知

已解决：`TransportProtocol` 的作用、UDP JSON 位姿的发送频率（7.1 节）、`maintain_rtudp_link` 的周期（3.4 节）。

1. `TeleopPoseProcessor` 的滤波和偏置细节。
2. 头显实际帧率是否稳定在 90 Hz（决定 UDP JSON 的真实频率），需要在设备上测。
3. 第 5 节的发现不兼容只是静态结论，需要在真机上抓包确认。
