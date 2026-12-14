# 操作员界面与后端

日期：2026-11-12。调用清单见 [UI.md](../REVERSE_ENGINEERING/UI.md)。后端路由见 [逆向报告第 9 节](../REVERSE_ENGINEERING/REVERSE_ENGINEERING.md)。

操作员不参加实时环。UI 跑在另一台 amd64 电脑上，只和机器人主机的三个端口说话。所有会改变机器人模式的操作都先进入 `apex_backend`，由它再调用 ROS 服务或 systemd。

## 1. 三层里面各做什么

| 层 | 技术 | 拥有的状态 |
|---|---|---|
| Electron 主进程 | Electron 28.3.3，`main.js` 358 行 | 窗口、本机 IP 和快捷键文件。不访问 ROS，不访问文件系统以外的机器人 |
| 渲染进程 | React 19、three.js、axios、WebRTC | 当前主机 IP、面板状态、3D 关节显示 |
| `apex_backend` | FastAPI、uvicorn、rclpy，听 8080 | ROS 图里的监督节点：服务调用、话题白名单、模块生命周期、配置事务 |

主进程在 `127.0.0.1:5173` 伺服 `dist/`，是为了每次启动保持同一个 origin，`localStorage` 才能留住。找不到的路径回落到 `index.html`。开发模式改为加载已有的 `localhost:5173`。

IPC 只有四项：读写 `userData/config/ip.json`，读写 `shortcuts.json`。渲染进程另有一份 `localStorage.hostIP`。启动时从文件读进 localStorage，界面改 IP 时两处都写。缺省 IP 是 `192.168.20.123`。

`window.open` 会再开一个 1920×1080 的 Electron 窗口，给全屏视频用。全屏页自己连 8554，不经过主窗口的 WebRTC 对象。

## 2. 后端是唯一的 ROS 外观

前端打包进了 `roslib`，端口表里也留着 9090、8081、8082、8000、8001。这些只出现在配置对象和一条启动日志里，没有 `ROSLIB.Ros` 实例。ROS 话题的唯一通道是 `ws://<ip>:8080/ws/v1/topics`。

这条通道是服务器推、客户端选：

- 客户端不发送订阅请求。
- 后端按白名单采样，默认 30 fps，把 `/tj/` 前缀去掉后推 `{topic, msg}`。
- 客户端丢掉内容没变的消息，变化后的消息再按 50 ms 节流。
- 断线重连间隔 3、6、12、24、48 秒，最多 5 次。

默认白名单里有 `info/robot_state`、`info/vr_connected`、`joint_states`，所以 3D 模型和连接灯有数据。UI 还订阅 `info/gripper_feedback_L/R`，白名单里没有这两项，包内也没有设置 `APEX_TOPIC_WHITELIST`。默认部署下夹爪反馈到不了界面。补丁在 `docs/fixes/`，还没有上机。

白名单不能靠改容器环境文件来覆盖：`service.env` 由 `apexctl` 每次生成，手写的变量会被盖掉。

## 3. 五条 WebSocket 分工

都在 `/ws/v1` 下。

| 路径 | 方向 | 用途 |
|---|---|---|
| `topics` | 后端 → UI | 白名单话题 |
| `teleop/control` | 双向 | 软件脚踏；遥操动作模式 `full_body` / `arms_only` / `arms_head` / `arms_body` |
| `events` | 后端 → UI | `system_event` |
| `modules` | 后端 → UI | 模块状态 |
| `logs/{id}` | 后端 → UI | 该模块的日志流 |

脚踏在这条套接字上是 `{type: footkey, pressed}`。连接断开时后端自己补一帧 `pressed: false`，避免 UI 关掉以后脚踏还停在按下。动作模式在这条套接字上等应答，5 秒没应答算超时。后端还接受 `{type: ik_input}`，UI 不用它，改走 REST `set_ik_input`。

REST 覆盖的操作面是：

- 机器人：ready、mode、go_home、reset、状态
- 遥操：输入源、IK 源（0 idle、1 VR、2 VLA、3 replay）、底盘模式（0 无、1 摇杆、2 全身）
- 模块：启停和日志
- 配置：Core 的 schema / validate / apply / rollback，以及 Camera、Tool 的同名操作
- 录制回放：Marvin 走 8080 的 `/record` 和 `/replay`；Gento 机型另走 8012 的 `/api/gento_replay`

8012 的进程是 Core 里的 `gento_replay_ui_node`，不在 `apex_backend` 进程内。UI 按机型选其中一条，不把两套录制合成一个 API。

启动时 UI `POST /backend_connect`，带上 `client_id: apexteleop` 和版本 `1.1.7.3`。应答里的 `data.robot.robot_model` 决定加载哪一个 3D 模型。

## 4. 配置操作是事务，不是写文件

UI 不打开机器人上的 yaml。它调用：

1. `schema` 拿当前结构。
2. `validate` 检查草稿。
3. `apply-readiness` 问现在能不能动。
4. `apply` 提交。Core 配置可以带 `X-Apex-Config-Token`。
5. 失败则 `rollback`。历史在 `history`。

Camera 和 Tool 走同一组动词，路径是 `/api/v1/modules/{module}/config/{operation}`。后端把调用转给那个包的 provider。Tool 在遥操正在运行时返回 423，不改配置。见 [运行时与配置](RUNTIME.md)。

模块启停的 HTTP 超时是 120 秒，配置 apply 是 60 秒，夹爪重启是 10 秒。这些超时是 UI 的等待上限，不是机器人侧的完成保证。

## 5. 视频在 UI 里只是一个订阅者

信令地址 `ws://<ip>:8554`。UI 从 Camera 模块配置的 `streams` 里优先选 `room_id == "11"`，没有就用第一条，再没有就用 `/11`。房间含义见 [相机](CAMERA.md)。

ICE 只配置了 `stun:stun.l.google.com:19302`。操作员和主机在同一局域网时，连接不依赖这个地址；离线时解析失败只影响 srflx 候选。

## 6. 头显和 UI 共用后端，不共用通道

头显也调用 8080 上的一部分 `/api/v1`（连接、输入源、回 home、录制）。它不打开 UI 的 WebSocket，也不读模块配置页。两边可以同时成为 HTTP 客户端。会不会互相覆盖，取决于它们调用的是不是同一个切源或切模式接口；后端没有单独的“操作员锁”。SDK 的单客户端限制在更下面一层，管的是谁 `Link` 控制器，不管谁调用了 HTTP。
