# 人、画面与末端

日期：2026-11-12。头显见 [HEADSET.md](../architectures/HEADSET.md)，界面与后端见 [OPERATOR.md](../architectures/OPERATOR.md)，相机见 [CAMERA.md](../architectures/CAMERA.md)，末端见 [TOOL.md](../architectures/TOOL.md)。源码在 [`src/vr`](../../src/vr)、[`src/ui`](../../src/ui)、[`src/camera`](../../src/camera)、[`src/tool`](../../src/tool)。

人参与这套系统的方式有三种：戴着头显提供位姿和按键，坐在电脑前启停和观看，用手上的扳机或手套驱动末端。这三件事都被设计成控制链旁边的接口，求解和伺服闭环不依赖它们一直成功。

## 1. 头显是跟踪器，也是一套按键

头显和主机之间是五条链路，每条一种职责。

| 链路 | 传输 | 断了以后 |
|---|---|---|
| 位姿 | UDP 9000 / 9001 / 9004，JSON，场景里 90 Hz | TCP 会话断开时，机器人主动停掉这条 |
| 会话 | TCP 9010，二进制 | 位姿停；按键不停。监听队列长度是 1，同时只服务一个头显 |
| 按键 | UDP 9870，745 字节 `PICO9` | 500 ms 没有合法帧，机器人把 X/Y/A/B 都发布成松开 |
| 监督 | HTTP 8080 | 不影响已经在跑的关节环 |
| 看机器人 | WebSocket 8554，房间 10 | 不影响控制 |

`PICO9` 帧里也带点位和模拟量。机器人只取其中四个按键字节。遥操位姿的唯一来源是三路 JSON。传输必须是 best effort；选 reliable 时位姿改走一条机器人不处理的 TCP 命令，遥操就没有位姿输入。

扳机从位姿报文里取出，发布成 `gripperValue`，不进入关节链。末端位姿回传走 UDP 9002 / 9003，那是正运动学的显示，不是控制输入。

发布场景把坐标系设为 ROS 系。机器人侧的重定向按这个约定读取，不再做第二套坐标转换。

头显也会调用 8080 上的一部分接口（连接、输入源、回 home、录制）。它不打开操作员界面用的 WebSocket，也不读模块配置页。头显自己的画面由头显进程在 8556 上用长轮询提供，那四个本地路由不在机器人上。

功能绑定写在场景的手势配置里，最后变成发往机器人的模式命令。真正把某个部位的速度锁住的，仍是 `qp_controller`。

## 2. 操作员站在实时环外面

UI 跑在另一台 amd64 电脑上，只和主机的三个端口说话：8080（后端）、8012（Gento 机型的回放）、8554（视频信令）。前端打包里出现过的 rosbridge 端口没有被实例化。ROS 话题的唯一通道是后端按白名单推送的 WebSocket：默认 30 fps，去掉 `/tj/` 前缀。客户端不发送订阅请求。

默认白名单里有关节状态、机器人状态和头显是否连着，所以三维模型和连接灯有数据。界面还想看夹爪反馈，白名单里没有这两项，默认部署下到不了界面。

会改变机器人模式的操作都先进入 `apex_backend`，由它再调用 ROS 服务或 systemd。界面上的动作模式是字符串（`full_body`、`arms_only`、`arms_head`、`arms_body`），后端再转成服务参数。HTTP 里的整数和 ROS 服务的整数不是同一套编号。

后端没有单独的“操作员锁”。头显和 UI 可以同时作为 HTTP 客户端。会不会互相覆盖，取决于它们是否调用同一个切源或切模式接口。SDK 的单客户端限制在更下面一层，管的是谁连接控制器，不管谁调用了 HTTP。

软件脚踏走 WebSocket。连接断开时后端自己补一帧“松开”，避免界面关掉以后脚踏还停在按下。

## 3. 相机产出一条已经拼好的画面

相机不进入关节控制链，不链接 SDK，也不把图像送进 ROS 给求解器。它的产品是一条 2×2 拼接后再编码的 WebRTC 流。

四路默认是头左、头右、左腕、右腕，以头左为节拍，其余三路取各自最新帧，30 fps 拼成一幅画面。UI 和头显都不能向相机要“只看左手腕”。

房间 10、11、12 的编码内容相同。一个房间同时只有一个发布者和一个订阅者，多开房间是为了同时容纳多个观看者：头显用 10，UI 优先用 11，12 留给第三个观看端（**推断**）。号码是频道编号，不是第 10 路相机。

谁开始录、谁停止录，走后端的录制接口或 8012 上的 Gento 回放。录像根目录从 1.1.7.4 起归 Core。相机挂了只影响这一路画面。

## 4. 末端是关节链旁边的一条执行链

```text
controller_udp
    ├─ 位姿与全身  → 遥操 → QP → marvin_robot_node → SDK → 控制器
    └─ 扳机        → Tool 节点 → SocketCAN / 串口 / USB
```

分界是话题。工具进程不调用 SDK 的末端透传。`marvin_robot_node` 自己尝试打开 `vcan0` / `vcan1`，失败只记日志；Tool 的 direct 模式用的是物理口 `can0` / `can1`。两边的接口名不同。

`tool_type` 决定启动哪一个节点。DM、ZY、ZY RS485 共用一套夹爪话题：扳机是 0 到 1 的标量，反馈和错误码另发，复位是一个服务。XHAND 只订阅扳机，反馈话题不同。一代 Wuji 收 20 个关节，不收扳机，并且是唯一在 `runtime.env` 里声明“需要手套”的类型。二代 Wuji 用脚踏话题选模式，使能是单独的服务。

Core 只从那四行环境文件知道工具类型、配置版本、以及要不要手套。它不知道关节映射，也不在遥操进程里打开末端总线。

改夹爪行程或波特率，只重启 Tool 容器。改“要不要手套”，影响的是下一次遥操允许怎样启动。遥操容器正在跑时，Tool 拒绝改配置。

## 5. 这一章对应的源码

头显、界面、相机、Tool 原包都是解包树，可以直接当交付内容读。DM 和 ZY 另有一份带超时和 NaN 过滤的重建。

| 设计角色 | 打开 |
|---|---|
| 头显位姿、会话、房间 10、本地 8556 | [`src/vr/1.1.0.3/dump_assembly_csharp.cs`](../../src/vr/1.1.0.3/dump_assembly_csharp.cs) |
| 手势绑到哪个功能 | [`interaction_bindings.txt`](../../src/vr/1.1.0.3/interaction_bindings.txt) |
| 头显默认地址 | [`PlayerPrefsConfig.json`](../../src/vr/1.1.0.3/assets/PlayerPrefsConfig.json) |
| 旧头显，只作对照 | [`src/vr/1.0.8.2/`](../../src/vr/1.0.8.2) |
| 机器人侧收头显、发扳机 | [`controller_udp_node.cpp`](../../src/teleop/src/marvin_teleop/src/controller_udp_node.cpp) |
| 操作员窗口，不访问 ROS | [`src/ui/electron/main.js`](../../src/ui/electron/main.js) |
| 8080 / 8012 / 8554 的调用 | [`src/ui/dist/`](../../src/ui/dist) |
| 四路拼接配置 | [`quad_quickview.yaml`](../../src/camera/install/gmsl_quadcam/share/gmsl_quadcam/config/quad_quickview.yaml) |
| 信令与三个房间 | [`webrtc_signal_server.py`](../../src/camera/install/gmsl_quadcam/lib/gmsl_quadcam/webrtc_signal_server.py) |
| 相机配置门面 | [`module_config/provider.py`](../../src/camera/module_config/provider.py) |
| 按 `tool_type` 起节点 | [`tool.launch.py`](../../src/tool/apex_tool/install/share/apex_tool/launch/tool.launch.py) |
| 二代 Wuji | [`wuji2_driver.py`](../../src/tool/apex_tool/install/lib/python3.10/site-packages/apex_tool/wuji2_driver.py) |
| DM / ZY 重建 | [`src/tool/grippers/`](../../src/tool/grippers) |

后端把 HTTP 转成 ROS 服务的代码在 `packages/kernelmind/.../apex_backend/`，不在 `src/ui`。
