# 相机设计

日期：2026-11-12。证据来自 [逆向报告第 10 节](../REVERSE_ENGINEERING/REVERSE_ENGINEERING.md)。

相机是独立安装包 `kernelmind-apex-camera-orin` 1.3.3。它不进入关节控制链，不链接 SDK，也不把图像送进 ROS 话题给 QP。它的产品是一条已经拼好、已经编码的 WebRTC 流，外加一份模块配置。

## 1. 包的边界

| 在 Camera 内 | 不在 Camera 内 |
|---|---|
| CSI / RGBD 采集、同步、2×2 拼接、H.264、WebRTC、信令端口 8554 | 遥操节点、`apex_backend` 进程 |
| 自己的 `module_config/provider.py` | 录像根目录（1.1.7.4 起由 Core 的录制存储上下文决定） |
| 一份固定提交的 `marvin_msgs`，供本包使用 | Core 那份 `marvin_msgs` 的替换 |

运行方式有两种。默认是容器 `teleoperation-apex-camera:1.0.0-orin-cuda12`：NVIDIA runtime、主机网络、主机 IPC、丢掉全部 capabilities，挂上 `/dev`、Argus socket 和 USB。另一种是宿主机单元 `apex-camera.service`（`camera.host.yaml`）。健康检查命令是 `camera-health`。

容器失败时最多重启 3 次，间隔从 5 秒按 2 倍增加，上限 30 秒。耗尽之后可以执行 `sudo -n systemctl restart nvargus-daemon.service`。这是 Argus 守护进程的恢复，不是遥操图的恢复。

真正的采集在 `libquad_csi_quickview_component.so` 一类组件库里。仓库里的 `quad_csi_quickview` 可执行文件只是 55 KB 的组件加载器。WebRTC 协议栈静态链接在 `libquickview_link.so` 里。

## 2. 四路进、一路出

`config/quad_quickview.yaml` 的默认槽位：

| 槽位 | profile | 设备 | 单路编码 |
|---|---|---|---|
| `head_left` | `sh5` | `csi://0` | H.264 1280×720 |
| `head_right` | `sh5` | `csi://1` | H.264 1280×720 |
| `wrist_left` | `d405` | `/dev/rgbd_cam/left/color` | H.264 1280×720 |
| `wrist_right` | `d405` | `/dev/rgbd_cam/right/color` | H.264 1280×720 |

支持的 profile 还有 `s56`、`sh3`、`zedx_mini`、`zedx_one_s_fisheye`。换相机改的是这份配置，不是遥操节点。

同步策略是 `master_slot: 0`、`sync_policy: latest`：以头左为节拍，其余三路取各自最新帧。四路按 30 fps 拼成 3840×2160 的 NV12。观看用的 WebRTC 再编成 1920×1488、目标码率 8.24 Mbps（自适应范围 2–12）、GOP 60。录制用另一套参数：1920×1080、20 Mbps，单个 bag 不超过 2 GiB 或 600 秒。

UI 和头显都不能向 Camera 要“只看左手腕”。它们订阅的是同一幅拼接画面。

## 3. 房间是观看名额，不是不同的画面

信令服务器是 `webrtc_signal_server.py`，听 WebSocket 8554，由一份 Node 信令服务器移植而来。消息都带 `message_id`：212 登录、216 发布、217 订阅、215 传递 SDP 或 ICE；服务器用 318–322 应答和转发。

一个房间同时只有一个发布者和一个订阅者。新订阅者把旧订阅者用关闭码 4000 踢掉。订阅成功后，服务器让发布者发 SDP offer，而不是由订阅者发 offer。

三个房间 10、11、12 的编码内容相同，文档写明 “The three WebRTC rooms share one encoded mosaic”。多开房间只是为了同时容纳多个观看者。

| 房间 | 观看者 | 依据 |
|---|---|---|
| 10 | Pico | 头显字符串里的房间号 |
| 11 | Apex UI | 前端优先选 `room_id == "11"` |
| 12 | 第三个客户端 | 推断。板上的压测开过三个浏览器接收端 |

模块配置把每个房间描述成一条流：`id` 为 `mosaic-<room>`，`label` 为 `Camera <room>`，并带上 WebRTC 宽高。UI 不猜端口背后的布局，它读这个列表。

发布者是 Camera 进程。头显和 UI 都只订阅。头显自己的画面走另一条路：头显本机 8556 的长轮询，和 8554 无关。

## 4. 和 Core 的合同

Camera 向 `/etc/apex/modules.d/` 注册自己，后端才能在 `/api/v1/modules/camera` 上启停它，并在 `/api/v1/modules/camera/config` 上转发配置。Core 源码里没有相机参数的第二份副本。

录像文件放在哪，由 Core 的录制存储上下文决定。Camera 1.3.3 不再单独配置录像根目录。谁开始录、谁停止录，UI 调用的是后端的 `/record` 或 8012 上的 Gento 回放接口，不是 Camera 的信令端口。

相机挂了，关节环仍可运行：QP 不订阅图像。反过来，遥操停了，房间 10 和 11 的画面还可以继续推。两条面只在“操作员想同时看见和操作”时才一起用。
