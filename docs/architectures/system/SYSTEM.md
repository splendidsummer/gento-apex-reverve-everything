# 系统总览

日期：2026-11-12。证据来自 [逆向报告第 1、3 节](../REVERSE_ENGINEERING/REVERSE_ENGINEERING.md)。

Apex 把一次遥操拆成四台设备、三条互不替代的数据面。关节能不能动，只由控制面最末端的那一个进程决定。

## 1. 四台设备

| 设备 | 跑什么 | 不跑什么 |
|---|---|---|
| 操作员 PC（amd64） | Electron UI 1.1.7.3 | ROS、SDK、相机编码 |
| Pico 头显 | Apex-VR 1.1.0.3（Unity IL2CPP） | 不求解逆运动学，不发关节角 |
| 机器人主机（Orin，arm64） | Core、Camera、Tool，各自在容器或独立服务里 | 不闭环驱动关节电机 |
| 运动控制器 `6.6.7.190` | 1 kHz 关节闭环、EtherCAT 伺服、末端总线透传 | 不跑 ROS，不做人体重定向 |

主机和控制器是两台机器。配置示例里控制器地址是 `6.6.7.190`，UI 默认连的主机是 `192.168.20.123`，头显配置里的默认机器人地址是 `6.6.7.123`。这三份地址各自写在自己的配置里，没有一个统一的发现结果把它们绑在一起（发现协议见 [头显](HEADSET.md)）。

## 2. 分层

交付系统的分层是：

```text
头显 / UI
    │  位姿、按键、HTTP
    ▼
teleop（ROS 2，命名空间默认 tj）
    │  关节指令话题
    ▼
marvin_robot_node          ← 整个 Core install 里唯一加载 libGentoSDK.so 的进程
    │  FX_L1_*
    ▼
libGentoSDK.so 4.7.1
    │  UDP 3720–3727
    ▼
运动控制器 → EtherCAT 伺服
```

Camera 和 Tool 不在这条链上，也不链接 SDK。它们和遥操共享 ROS 域，但是独立安装包、独立配置、独立生命周期。

```mermaid
flowchart LR
  subgraph op["操作员 PC"]
    UI["Apex UI"]
  end
  subgraph pico["Pico 头显"]
    VR["Apex-VR"]
  end
  subgraph host["机器人主机"]
    BE["apex_backend :8080"]
    CU["controller_udp 头显入口"]
    TM["teleop_manager_v2"]
    IKM["ik_request_mux"]
    QP["qp_controller"]
    JCM["joint_cmd_mux"]
    MRN["marvin_robot_node"]
    CAM["Camera :8554"]
    TOOL["Tool 节点"]
  end
  subgraph motion["运动控制器"]
    CTRL["控制器 6.6.7.190"]
  end

  VR -->|位姿与会话| CU
  VR -->|HTTP| BE
  UI -->|REST/WebSocket| BE
  VR -->|WebRTC房间10| CAM
  UI -->|WebRTC房间11| CAM
  CU --> TM --> IKM --> QP --> JCM --> MRN
  BE -->|rclpy| MRN
  MRN -->|UDP3720-3727| CTRL
  CU -->|gripperValue| TOOL
```

图上的「房间」是视频信令里的频道号，不是设备，也不是某一路相机。Camera 在 8554 上只编码一路 2×2 拼接画面。信令按频道转发，线上字段是 `channel_id`；配置和 UI 把同一个号叫 `room_id`，头显界面写的是 `Room 10`。每个频道同时只允许一个订阅者，所以同一路画面要登记进多个频道才能让头显和 UI 一起看：头显用 10，UI 优先用 11，12 留给第三个观看端。号码是配置里的频道编号，不表示第 10 路相机。

`controller_udp` 是机器人主机上的 ROS 节点，节点名 `VR_reader`。名字里的 controller 指头显手柄，不是右侧的运动控制器 `6.6.7.190`。它只把头发来的 UDP/TCP 收成 ROS 话题，交给 `teleop_manager_v2`；不算逆解，也不加载 SDK。扳机从这里经 `gripperValue` 直接到 Tool，不进后面的关节链。节点、话题和控制服务的全图在 [ROS.md](ROS.md)。

## 3. 三条数据面

三条面使用不同的传输，失败时互不影响。

| 面 | 内容 | 路径 | 节拍 |
|---|---|---|---|
| 控制 | 人体/手柄位姿变成关节指令，再变成电机指令 | 头显 → `controller_udp` → 遥操链 → `marvin_robot_node` → SDK → 控制器 | 头显约 90 Hz；IK 请求 500 Hz；QP 按机型 250 或 500 Hz；SDK 与控制器 1 kHz |
| 监督 | 启停、模式、配置、录制、状态显示 | UI 或头显 → `apex_backend` → ROS 服务 / systemd | 请求-响应；话题转发默认 30 fps，UI 再按 50 ms 节流 |
| 视频 | 四路相机合成的一路画面 | Camera 编码 → WebRTC；信令在 WebSocket 8554 | 采集 30 fps |

夹爪是控制面的旁路：扳机值从 `controller_udp` 进 ROS，由 Tool 节点直接上 CAN、串口或 USB，不经过 SDK，也不经过 `marvin_robot_node`。SDK 自己有末端透传口（3723/3724）和灵巧手口（3726/3727），Apex 的 Tool 驱动不用它们。

## 4. 谁有权让关节动

同时满足下面几条，关节指令才会到达电机。任何一条断开，上游话题可以继续发，机器人不动。

1. **控制器只认一个 SDK 客户端。** `FX_L1_System_Link` 在 UDP 3720 上发 `FXASK`。已被占用时返回 `-22`。
2. **主机上只有 `marvin_robot_node` 加载 SDK。** `controller_udp`、`teleop_manager_v2`、`qp_controller`、`joint_cmd_mux`、Camera、Tool 的动态链接表里都没有 `libGentoSDK.so`。
3. **关节指令在进这个节点之前经过两级选择。** `ik_request_mux` 决定谁提供笛卡尔目标（idle / teleop / vla / replay）；`joint_cmd_mux` 决定谁提供关节指令（teleop / planner / user / replay，外加 idle）。两级都不是“后来的覆盖先前的”，切换时要清缓存或做混合。
4. **QP 有自己的门。** 它解的是 `ik_request_mux` 选出的那一帧，源可以是 teleop、vla 或 replay。共同条件是反馈新鲜、机器人处于可动模式、这一路请求还在、上电后的 `go_home` 已经完成。teleop 还要头显连着，并且 `go_home` 之后重新使能。门没开时 QP 不往下游发跟随指令。idle 没有请求。关节级 replay 不进这扇门，它走 `joint_cmd_mux`。
5. **SDK 链路以 1 kHz 实时帧为心跳。** 100 ms 内收不到合法 `ROBOT_RT`，SDK 判定断链。

因此：UI 上的“启动机器人”、头显上的使能、QP 的接管、mux 的选源、SDK 的控制权，是五道分开的闸，不是同一个布尔量。

## 5. 速率域

不同层不共享一个时钟。每一档更新的是不同的量，而且跑在不同的时钟源上。下游要的是“当前目标还在不在”，要的不是“这一帧是在哪一台机器的哪个时刻采的”。四档对得上的是各自的节拍，对不上一个公共时间轴。对接按“最新一帧”或“超时丢弃”处理。500 Hz 和 1 kHz 都是各自定时器多久醒一次。定时器怎么创建、两只 500 Hz 为什么不是同一只钟、以及时间戳停在哪一跳，见 [附录：控制面的四档速率](appendix/RATES.md)。

| 层 | 这个数怎么定义 | 这一拍实际更新什么 |
|---|---|---|
| 头显约 90 Hz | Unity 渲染帧，`displayFrequency = 90`，掉帧就变慢 | 一帧新的人体或手柄位姿 |
| IK 500 Hz | `teleop_manager_v2` 的 wall timer，周期 2 ms，日志 `IK loop: 500 Hz` | 用缓存位姿发一帧 `IKRequest` |
| QP 250 / 500 Hz | `qp_controller` 按 `control_frequency_hz` 另建一只 wall timer | 一次加权最小二乘 |
| 控制器 1 kHz | `Link` 之后 `libGentoSDK.so` 里的 1 ms 定时器 | 3721 上交换一帧；没有新目标就发上一帧 |

| 域 | 周期 | 断连判定 |
|---|---|---|
| 控制器实时环 | 1 ms（SDK 定时器；PD 周期配置示例为 2 ms） | 100 ms 无合法 `ROBOT_RT` |
| SDK 心跳 | 200 ms，`FXBEAT` 走 3720 | 与实时帧断链分开 |
| 头显位姿 | 渲染帧，场景里是 90 Hz | TCP 心跳超时由参数决定；TCP 断了只停位姿 UDP |
| 按键 `PICO9` | 头显 90 Hz | 机器人侧 500 ms 无合法帧则视为全部松开 |
| IK 请求 | 500 Hz（`teleop_manager_v2`） | 重建版里超时默认 0.2 s，该默认值是自选，不是逆向结果 |
| QP | Luna 500 Hz，Skye 250 Hz | 跟 IK 流和反馈新鲜度 |
| 话题转发 | 后端默认 30 fps | WebSocket 断线由客户端重连 |

**推断：** 四档分开，是因为头显提供新的人体测量，500 Hz 把缓存位姿重发成主机侧稳定的任务流，QP 的频率是 Orin 上一次完整求解的预算，1 kHz 保住关节闭环和 100 ms 断链判定。

## 6. 交付包各自拥有的边界

| 包 | 拥有 | 不拥有 |
|---|---|---|
| Core 1.1.7.4 | 遥操图、`marvin_robot_node`、`apex_backend`、随 release 发布的 SDK 载荷、录制存储上下文 | 相机参数、工具型号 |
| SDK 4.7.1（独立 deb） | 头文件、同一份 `libGentoSDK.so`、本地运动学、文件传输客户端 | 1.1.7.4 运行时不加载这份安装到 `/usr/local/lib` 的库 |
| Camera 1.3.3 | 采集、拼接、编码、WebRTC、自己的模块配置 | 录像根目录（1.1.7.4 起归 Core） |
| Tool 2.0.1 | 末端驱动和自己的模块配置；写出一份很短的 `runtime.env` 给 Core | 不加载 SDK，不改 Core 二进制 |
| UI 1.1.7.3 | 操作员侧展示和操作 | 不连 rosbridge，不在机器人上运行 |
| Pico 1.1.0.3 | 跟踪、按键、会话；另有一个只服务头显画面的本地 HTTP | 不发现机器人上的 8888 广播 |

## 7. 坐标与单位在边界上切换

系统内部没有统一单位。切换点是固定的，改一层时不能把换算挪到另一层。

| 边界 | 约定 |
|---|---|
| 头显 JSON / `PICO9` | 发布场景里 `useRosCoordinateSystem = true`，点位按 ROS 坐标系 |
| 遥操内部 | 弧度、米；Pinocchio / MJCF |
| `marvin_robot_node` → SDK | 关节角乘 57.29577951308232 变成度；升降乘 1000（推断为米到毫米） |
| 头部两轴 | ROS 与 SDK 之间交换前两维，下发和读回都是 `[h1, h0, h2]` |
| 躯干指令 | `joint_cmd_body` 里升降在前、躯干在后。QP 输出遵守同一约定 |
| QP 模型的 DoF 顺序 | 躯干 → 头 → 双臂。`teleop_mode` 靠把连续区间的速度锁零来冻结部位 |

两套状态码也不能混用。API 层 `FXStateType` 里 PD 是 11；实时帧 `ROBOT_RT` 里力矩/PD 是 2。`PosCmd` 用 11 决定走哪条下发接口；遥操门控读的是 `info/robot_state` 里的实时原始码。详见 [ROS 桥](ROS_BRIDGE.md)。
