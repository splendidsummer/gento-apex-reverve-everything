# 系统形状

日期：2026-11-12。契约细节见 [系统总览](../architectures/SYSTEM.md)。七个源码目录的入口见 [源码地图](06-sources.md)。

Apex 把一次遥操拆开，使“人在动”“关节在跟”“人能看见”“人能启停”四件事落在不同的机器和不同的进程里。关节能不能动，只由控制链最末端的那一个进程决定。

## 1. 四台设备

| 设备 | 设计角色 |
|---|---|
| Pico 头显 | 跟踪和按键的源头。它发出人体和手柄位姿，不求解逆运动学，不发关节角。 |
| 操作员 PC（amd64） | Electron 界面。它发起启停、模式、配置和录制，不跑 ROS，不编码相机。 |
| 机器人主机（Orin，arm64） | 遥操计算、后端、相机、末端驱动。它组关节目标，不闭环驱动关节电机。 |
| 运动控制器（配置示例 `6.6.7.190`） | 1 kHz 关节闭环、EtherCAT 伺服、末端总线透传。它不跑 ROS，不做人体重定向。 |

主机和控制器是两台机器。三份地址各自写在自己的配置里，没有一次发现把它们绑在一起：

| 配置所在 | 写的地址 | 指的机器 |
|---|---|---|
| UI 缺省 | `192.168.20.123` | 机器人主机 |
| 头显 `PlayerPrefsConfig.json` | `6.6.7.123` | 机器人主机 |
| 机型 yaml 示例 | `6.6.7.190` | 运动控制器 |

连哪一台，由每条链路自己的配置决定。头显和主机各自实现了一套“在局域网上找对方”的报文，格式对不上，按静态代码互相发现不了。见 [头显设计](../architectures/HEADSET.md)。

## 2. 三条数据面

三条面用不同的传输。一条失败，另外两条继续。

| 面 | 携带的东西 | 节拍 |
|---|---|---|
| 控制 | 位姿变成关节指令，再变成电机指令 | 头显约 90 Hz；IK 请求 500 Hz；QP 按机型 250 或 500 Hz；SDK 与控制器 1 kHz |
| 监督 | 启停、模式、配置、录制、状态显示 | 请求-响应。话题转发给界面默认 30 fps，界面再按 50 ms 节流 |
| 视频 | 四路相机合成的一路画面 | 采集 30 fps，经 WebRTC 送出 |

```mermaid
flowchart LR
  subgraph pico["头显"]
    VR["跟踪与按键"]
  end
  subgraph op["操作员 PC"]
    UI["Apex UI"]
  end
  subgraph host["机器人主机"]
    TEL["遥操链"]
    BE["apex_backend :8080"]
    CAM["Camera :8554"]
    TOOL["Tool"]
  end
  subgraph motion["运动控制器"]
    CTRL["1 kHz 闭环"]
  end

  VR -->|控制：位姿与会话| TEL
  VR -->|监督：HTTP| BE
  UI -->|监督：REST / WebSocket| BE
  VR -->|视频：房间 10| CAM
  UI -->|视频：房间 11| CAM
  TEL -->|关节目标| CTRL
  VR -->|扳机| TOOL
```

夹爪走控制面的旁路：扳机值进 ROS 之后，由 Tool 直接上 CAN、串口或 USB。它不经过求解，也不经过运动控制器。SDK 自己留着末端透传口和灵巧手口，1.1.7.4 的 Tool 驱动不用它们。

## 3. 控制链上每个进程只做一种变换

```text
头显位姿 / UI 的 HTTP
        │
        ▼
controller_udp          头显报文 → ROS 消息
        │
        ▼
teleop_manager_v2       人体或手柄位姿 → 任务空间目标，并做正运动学
        │
        ▼
ik_request_mux          选出这一拍的任务空间来源
        │
        ▼
qp_controller           任务空间目标 → 关节目标
        │
        ▼
joint_cmd_mux           选出这一拍的关节空间来源
        │
        ▼
marvin_robot_node       弧度换成度，调用 SDK
        │
        ▼
libGentoSDK.so          UDP 3720–3727
        │
        ▼
运动控制器 → EtherCAT 伺服
```

整条链里，只有 `marvin_robot_node` 加载 `libGentoSDK.so`。它前面的节点、相机、末端驱动的动态链接表里都没有这个库。逆运动学放在主机上的 `qp_controller`，用仓库里的 MJCF 和 Pinocchio。头显不算，SDK 里的运动学函数也没有被这条链调用。

相机和末端工具共享 ROS 域，但是独立安装包、独立配置、独立生命周期。它们不在上面这条链上。

## 4. 五个安装包各自守住的边界

| 包 | 守住的东西 |
|---|---|
| Core 1.1.7.4 | 遥操图、`marvin_robot_node`、`apex_backend`、随 release 发布的 SDK 载荷、录制存储上下文 |
| SDK 4.7.1 独立 deb | 头文件和同一份库，供在主机上编译。1.1.7.4 运行时加载的是 release 目录里那一份，不是装到 `/usr/local/lib` 的那一份 |
| Camera 1.3.3 | 采集、拼接、编码、WebRTC，以及自己的模块配置 |
| Tool 2.0.1 | 末端驱动和自己的模块配置。它只向 Core 公开四行 `runtime.env` |
| UI 1.1.7.3 | 操作员侧的展示和操作。它只出站连接主机的 8080、8012、8554 |
| Pico 1.1.0.3 | 跟踪、按键、会话，以及一个只服务头显自身画面的本地 HTTP |

Core 的后端是门面：它启停别的包注册进来的 systemd 单元，并把模块配置请求转给那个包自己的程序。Core 源码里没有相机参数的第二份副本，工具型号也不再写在 Core 的部署字段里。

## 5. 这个形状要保住的性质

- **动关节的入口只有一个。** 控制器同一时刻只接受一个 SDK 客户端。第二个连接拿到占用应答后返回 `-22`。
- **看和动可以分开坏。** 相机停了，关节环仍可运行，因为求解不订阅图像。遥操停了，画面仍可继续推。
- **夹爪坏了不占用伺服闭环。** 末端指令不进入 1 kHz 的关节帧。
- **操作员不站在实时环里。** 界面上的一次点击变成一次 HTTP 或一次 ROS 服务调用，不直接写关节目标。

## 6. 形状在源码里的落点

| 形状里的一块 | 目录 | 读的时候注意 |
|---|---|---|
| 遥操五站 | [`src/teleop/src/`](../../src/teleop/src) | 重建。节点顺序以 launch 和话题名为准 |
| SDK 桥 | [`src/ros/src/marvin_ros_control/`](../../src/ros/src/marvin_ros_control) | 重建。交付二进制没有有限值检查和退出时下伺服 |
| SDK 本体 | [`src/sdk/`](../../src/sdk) | 解包的头文件和库。调用者只有 `marvin_robot.cpp` |
| 末端 | [`src/tool/apex_tool/`](../../src/tool/apex_tool) | 解包原树。DM/ZY 的替换实现在 [`src/tool/grippers/`](../../src/tool/grippers) |
| 画面 | [`src/camera/`](../../src/camera) | 解包原树 |
| 操作员 | [`src/ui/`](../../src/ui) | 解包原树。前端逻辑在 `dist/` |
| 头显 | [`src/vr/1.1.0.3/`](../../src/vr/1.1.0.3) | IL2CPP 导出，没有可编译的 C# 工程 |

后端不在 `src/`，在 Core release 的 `apex_backend`。文件级对照见 [源码地图](06-sources.md)。
