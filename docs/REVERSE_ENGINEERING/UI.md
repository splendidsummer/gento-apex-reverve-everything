# Apex UI 1.1.7.3（`Apex-UI_v1.1.7.3_amd64.deb`）

日期：2026-11-11。静态分析：拆 deb、读 Electron 主进程源码、对前端打包文件做字符串和上下文提取，并与 Core 1.1.7.4 后端源码对照。**没有运行 UI，也没有连机器人验证。** 证据类型：观察、推断、未知。

总览见 [REVERSE_ENGINEERING.md 第 8 节](REVERSE_ENGINEERING.md)，后端接口见同文第 9 节。

---

## 1. 结论摘要

1. 这是运行在操作员 PC（amd64）上的 Electron 28.3.3 应用，不在机器人上运行。它只连接机器人上的 3 个服务：后端 `8080`（REST + 4 个 WebSocket）、录制回放服务 `8012`、WebRTC 信令 `8554`。（观察）
2. 前端**不直接连 rosbridge**。`roslib` 虽然打包进来了，但没有创建任何 `ROSLIB.Ros` 实例，`9090`、`8081`、`8082`、`8000`、`8001` 这些端口只出现在配置对象和一条日志里。ROS 话题统一经后端 `ws://<ip>:8080/ws/v1/topics` 转发。（观察）
3. UI 订阅了 `/info/gripper_feedback_L/R`，但后端 `TopicBridge` 的默认白名单里没有这两个话题，包里也没有任何地方设置 `APEX_TOPIC_WHITELIST`。推断：默认部署下，UI 的夹爪反馈显示收不到数据。（静态观察 + 推断）修复补丁见第 6 节和 [`docs/fixes/README.md`](../fixes/README.md)。
4. 主机 IP 默认 `192.168.20.123`，可在界面里修改，保存在 `localStorage.hostIP` 和 `userData/config/ip.json` 两处。（观察）
5. Electron 主进程只暴露 4 个 IPC（读写 IP、读写快捷键），没有文件系统或 shell 能力。但窗口设置了 `sandbox: false`，`.desktop` 启动参数还带 `--no-sandbox`。（观察）

---

## 2. 包与文件

| 项 | 内容 |
|---|---|
| deb SHA-256 | `82f01a5276456fc9c2265093b7767865bbd023ee29c46d166f3432f5e27a432e` |
| 包名 / 版本 / 架构 | `apexteleop` / `1.1.7.3` / `amd64` |
| Vendor / Maintainer | `billmarloh <meichaoli01@gmail.com>`，主页 `https://billmarloh.com/apex-teleop` |
| 源码仓库 | `git+https://github.com/KLMmotion/Apex_Frontend.git`；`app-update.yml` 指向 GitHub `KLMmotion/Apex_Frontend`（electron-updater 配置，前端代码里未见自动更新调用） |
| 安装位置 | `/opt/ApexTeleop/`，`/usr/bin/apexteleop` 由 `update-alternatives` 链到 `/opt/ApexTeleop/apexteleop` |
| 可执行文件 | `apexteleop` 177 MB，SHA-256 `6d246635…9f05`，`Electron/28.3.3`、`Chrome/120.0.6099.291` |
| 应用目录 | `resources/app/`（未打成 asar）：`electron/main.js`、`electron/preload.cjs`、`dist/`、`node_modules/` |
| 前端打包 | `dist/assets/index-DbzXo5CB.js`，1623569 字节，SHA-256 `a89c20a3…4c94` |
| 维护脚本 | `postinst`：建 `/usr/bin/apexteleop` 链接、`chmod 4755 chrome-sandbox`、刷新 MIME 和桌面数据库；`postrm`：删除链接 |

`.desktop` 的启动命令是 `/opt/ApexTeleop/apexteleop --no-sandbox --disable-setuid-sandbox %U`。（观察）

---

## 3. Electron 主进程（`electron/main.js`，358 行）

**依据**：源码直接可读。（观察）

- 生产模式下在 `127.0.0.1:5173` 起一个本地 HTTP 服务，伺服 `dist/` 目录。端口被占用时改用随机端口。固定用 5173 的原因（源码注释）：保持同一 origin，`localStorage` 才能跨次启动保留。找不到的路径一律回落到 `index.html`（单页应用路由），对 `..` 做了路径穿越过滤。
- 开发模式（`NODE_ENV=development` 或 `--dev`）加载 `http://localhost:5173`。
- 主窗口 1280×800；`window.open()` 打开的页面会新建一个全屏 Electron 窗口（1920×1080），用于全屏视频。
- 窗口参数：`contextIsolation: true`、`nodeIntegration: false`、`sandbox: false`。

IPC（`preload.cjs` 以 `window.electronAPI` 暴露）：

| 渲染进程方法 | IPC 通道 | 作用 |
|---|---|---|
| `saveHostIP(ip)` | `save-host-ip` | 写 `userData/config/ip.json`：`{hostIP, updatedAt}` |
| `loadHostIP()` | `load-host-ip` | 读同一文件 |
| `saveShortcuts(obj)` | `save-shortcuts` | 写 `userData/config/shortcuts.json` |
| `loadShortcuts()` | `load-shortcuts` | 读同一文件 |
| `getSystemInfo()` | 无（preload 本地） | 返回 `process.platform`、`process.version` |

`userData` 在 Linux 上一般是 `~/.config/apexteleop/`（推断，Electron 默认规则）。

---

## 4. 前端连接的服务

**依据**：`index-DbzXo5CB.js` 中的端口表 `Pa`、地址表 `Ps`（由 `BW()` 生成）以及各调用点。（观察）

```js
Pa = {ROSBRIDGE:9090, HTTP_API:8081, CONVERT_API:8082, ROS_SERVICE:8000, MODE_SERVICE:8001,
      STATIC_FILES:8080, WEB_VIDEO_SERVER:8080, WEBSOCKET:9090, GENTO_REPLAY:8012, APEX_BACKEND:8080}
```

| 地址 | 引用次数（不含定义） | 实际用途 |
|---|---|---|
| `APEX_API_BASE_URL` = `http://<ip>:8080/api/v1` | 10 | 绝大部分 REST 调用 |
| `APEX_WS_BASE_URL` = `ws://<ip>:8080/ws/v1` | 4 | `topics`、`teleop/control`、`events`、`modules`、`logs/{id}` |
| `APEX_BACKEND_BASE_URL` = `http://<ip>:8080` | 1 | `POST /api/v1/backend_connect` |
| `GENTO_REPLAY_API_BASE_URL` = `http://<ip>:8012/api/gento_replay` | 1 | Gento 机型的录制与回放 |
| `WEBRTC_SIGNALING_URL` = `ws://<ip>:8554` | 1 | 视频信令 |
| `ROSBRIDGE_URL`、`API_BASE_URL`（8081） | 1 | 只出现在启动日志 `Configuration initialized` 里 |
| `CONVERT_API`、`ROS_SERVICE`、`MODE_SERVICE`、`STATIC_FILES`、`WEB_VIDEO_SERVER`、`WEBSOCKET` | 0 | 未使用 |

主机 IP：`cp()` 先读 `localStorage.hostIP`，校验是合法 IPv4 才用，否则返回 `192.168.20.123`。启动时还会从 `ip.json` 读回 IP 写进 `localStorage`。（观察）

---

## 5. REST 调用清单

除特别注明外，基地址都是 `http://<ip>:8080/api/v1`。所有路由都在后端 `backend.py` 或 `module_config_routes.py` 里能找到同名定义（抽查 `backend_connect`、`gripper/restart`、`control/*`、`robot/*`）。（观察）

| 方法 | 路径 | 前端用途 |
|---|---|---|
| POST | `/backend_connect` | 启动时上报 `{client_id:"apexteleop", client_name:"apex", client_version:"1.1.7.3"}`，返回的 `data.robot.robot_model` 决定 3D 模型 |
| GET | `/robot/status` | 机器人状态 |
| POST | `/robot/ready` | “启动机器人” |
| POST | `/robot/mode` | 模式切换 |
| POST | `/robot/reset` | 非 Gento 机型的复位（先 `set_input(2)`） |
| POST | `/robot/go_home` | Gento 机型回 Home |
| POST | `/gripper/restart` | 重启夹爪，超时 10 s |
| POST | `/control/set_input` | 输入源切换 |
| POST | `/control/set_ik_input` | IK 输入：0 Idle、1 VR、2 VLA |
| POST | `/control/base_mode` | 底盘模式：0 无、1 摇杆、2 全身 |
| GET | `/system/errors?lines=N` | 系统错误日志 |
| GET | `/modules`、`/modules/{id}/status`、`/modules/{id}/logs?lines=N` | 模块状态和日志（N 限制在 1–2000，默认 200） |
| POST | `/modules/{id}/start` / `stop` / `restart` | 模块启停，超时 120 s |
| GET / PATCH | `/config` | 主配置；PATCH 可带请求头 `X-Apex-Config-Token` |
| GET / POST | `/config/schema`、`validate`、`apply`、`apply-readiness`、`history`、`rollback` | 主配置的校验、应用和回滚，超时 60 s |
| GET | `/module-configs` | 列出可独立配置的模块 |
| GET / POST | `/modules/{module}/config/{schema,validate,apply,apply-readiness,history,rollback,runtime}` | Camera、Tool 等模块的独立配置 |
| GET / POST | `/record/status`、`/record/start`、`/record/stop` | Marvin 机型录制 |
| GET / POST | `/replay/bags`、`/replay/status`、`/replay/control` | Marvin 机型回放；`control` 的 `command` 有 `load` 等，只列出路径以 `/data` 结尾的 bag |

8012（`gento_replay_ui_node.py`，Core 内）（观察）：

| 方法 | 路径 |
|---|---|
| GET | `/api/gento_replay/status` |
| GET | `/api/gento_replay/bags` |
| POST | `/api/gento_replay/record`，body `{command, name?}` |
| POST | `/api/gento_replay/playback`，body `{command, name?}` |

后端另有 `DELETE /api/gento_replay/bags/latest`，前端没有调用。

---

## 6. WebSocket 通道

### 6.1 `/ws/v1/topics`（话题转发）

客户端类 `Rre`（单例 `As`）。（观察）

- 只收不发：客户端从不发送订阅请求，服务器推送 `{topic, msg}`，客户端在本地按话题名分发。`topic == "hello"` 的消息只打印。
- 同一话题内容不变时丢弃；变化时 50 ms 节流后再回调。
- 断线后按 3 s、6 s、12 s、24 s、48 s 重连，最多 5 次，之后不再重连。

UI 订阅的话题与后端白名单对照：

| UI 订阅 | 用途 | 在后端默认白名单中 |
|---|---|---|
| `/info/robot_state` | 6 个部件状态（左右臂、身体、头、升降、保留） | 是 |
| `/info/vr_connected` | 头显连接状态 | 是 |
| `/joint_states` | 驱动 3D 模型关节 | 是 |
| `/info/gripper_feedback_L` | 左夹爪反馈 | **否** |
| `/info/gripper_feedback_R` | 右夹爪反馈 | **否** |

后端 `topic_bridge.py` 的 `DEFAULT_TOPIC_WHITELIST` 是：`base_teleop`、`info/arm_state`、`info/base_teleop/active_mode`、`info/base_local_state`、`info/robot_state`、`info/vr_connected`、`joint_states`、`move/ManualMoveCmd`、`move/State`、`move/state`、`odometry`、`target_pose`，默认 30 fps。白名单只能用环境变量 `APEX_TOPIC_WHITELIST` 覆盖；`backend.py` 构造 `TopicBridge(state_node)` 时不传白名单，Core 包里也没有设置这个变量。后端把 `/tj/...` 去掉命名空间前缀后推给前端，所以话题名格式和 UI 一致。（观察）

后端容器的环境来自 compose 的 `env_file: ${APEX_SERVICE_ENV_FILE}`。这个文件（`service.env`）由 `apexctl` 每次生成，手工加 `APEX_TOPIC_WHITELIST` 会被覆盖（观察）。所以修复改的是源码默认列表：`docs/fixes/core/topic_bridge-gripper_feedback.patch` 在 `DEFAULT_TOPIC_WHITELIST` 里加上 `info/gripper_feedback_L`、`info/gripper_feedback_R`，打补丁后重启 `apex-backend.service`。

补丁已在原文件上 dry-run 通过，未上机验证。部署见 [`docs/fixes/README.md`](../fixes/README.md)。

### 6.2 `/ws/v1/teleop/control`

| 方向 | 消息 | 说明 |
|---|---|---|
| UI → 后端 | `{"type":"footkey","pressed":bool}` | 软件脚踏；后端发布 footkey 话题并回显。连接断开时后端自动发布 `pressed=false` |
| UI → 后端 | `{"type":"teleop_motion_mode","mode":...}` | 遥操动作模式：`full_body`、`arms_only`、`arms_head`、`arms_body`；5 s 无应答按超时处理 |
| 后端 → UI | `{"type":"teleop_motion_mode", success, mode, value, message}` | 模式切换结果 |
| 后端 → UI | `{"type":"error","message":...}` | 错误 |

后端还支持 `{"type":"ik_input","input":0..3}`，UI 没有经这个通道发送（它改用 REST `set_ik_input`）。断线后 3 s 重连。（观察）

### 6.3 其他

| 路径 | 消息 | 用途 |
|---|---|---|
| `/ws/v1/events` | `type == "system_event"` | 系统事件，3 s 重连 |
| `/ws/v1/modules` | 模块状态推送 | 模块面板 |
| `/ws/v1/logs/{id}` | `type == "log"` | 模块日志流，3 s 重连 |

---

## 7. 视频（WebRTC）

- 信令地址 `ws://<ip>:8554`，消息号与 Camera 的信令服务器一致：212 LOGIN、215 MESSAGE、217 SUBSCRIBE、318、319、321、322（协议见 [REVERSE_ENGINEERING.md 10.2](REVERSE_ENGINEERING.md)）。（观察）
- 房间：从 Camera 模块配置的 `streams` 里优先选 `room_id == "11"`，没有就取第一个，都没有则用 `/11`。（观察）
- ICE 只配置了 `stun:stun.l.google.com:19302`。机器人和操作员 PC 在同一局域网时用不到 STUN；离线环境下这个地址解析失败，但只影响 srflx 候选。（观察 + 推断）
- `dist/fullscreen.html`（标题“全屏视频”）是独立的全屏播放页，自己连 `ws://<host>:8554`，按 `channel_id` 订阅，并通过 `postMessage` 和主窗口同步录制状态。（观察）

---

## 8. 键盘快捷键

默认值存在 `localStorage`（`hotkey_*`），同时写入 `shortcuts.json`。（观察）

| 功能 | 默认按键 | 动作 |
|---|---|---|
| 录制开关 | `F8` | 开始/停止录制，800 ms 防抖 |
| 脚踏 | `F7` | 按住等于踩下脚踏（经 6.2 的 `footkey`） |
| 切到遥操输入 | `Shift+ArrowLeft` | 输入模式 1 |
| 切到自定义输入 | `Shift+ArrowRight` | 输入模式 3 |
| 回 Home / 复位 | `Shift+ArrowUp` | Gento：`/robot/go_home`；其他：`set_input(2)` 后 `/robot/reset` |
| 回放 | `Shift+ArrowDown` | 回放面板 |

---

## 9. 机型与 3D 模型

`backend_connect` 返回的 `robot_model` 映射到下表之一，URDF 从本地静态服务器加载（文件都在 `dist/` 下：`urdf/`、`arms/`、`stands/`、`pro_matrix/`、`meshes/` 共 363 个网格文件）。（观察）

| 系列 | `modelName` |
|---|---|
| Gento | `Gento_luna_v2`、`Gento_luna_v3_615/680/750`、`Gento_skye_v1`、`Gento_skye_v2_920` |
| Marvin | `Marvin_Pro`、`Marvin_Ultra` |
| Pro 组合（臂 + 支架） | `pro_m3_615_*`、`pro_m6_696_*`、`pro_m6s_809_*`、`pro_m6s_lite_615/680/750_*`（`legacy` / `new`），以及 `pro_m6s_696_m6stand`、`pro_m6s_lite_615_m6litestand` |

共 22 个。界面文字支持中英文（`i18next`）。

---

## 10. 未知与未做

- 没有逐个确认 `/robot/mode`、`/control/set_input` 请求体中每个数值的含义（输入模式 1 = 遥操、3 = 自定义，2 推断为复位前的“空闲 / 安全”模式）。
- `/ws/v1/modules` 的消息格式没有展开。
- 没有运行 UI；第 1 节第 3 条（夹爪反馈收不到）是根据源码得出的推断。
