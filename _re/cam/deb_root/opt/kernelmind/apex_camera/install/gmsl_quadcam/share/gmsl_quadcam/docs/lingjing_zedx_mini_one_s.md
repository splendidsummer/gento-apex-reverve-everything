# 灵境 ZED X Mini + 两个 ZED X One S Fisheye

通过已安装的设备树、驱动和 `nvarguscamerasrc` 采集四个 CSI 传感器。
不依赖 ZED SDK；本配置提供图像，不计算双目深度或执行双目校正。

## 接线与图像

ZED 头部在 Thor 和 Orin 上均为左 sensor 1、右 sensor 0；Thor 腕部左/右为 2/3，Orin 腕部左/右为 4/5。`0123/0145` 表示端口集合，不表示头部左右顺序。
下表为 Thor；Orin 打包时只将腕部来源调整为 `csi://4`、`csi://5`。首次出图后逐个遮挡镜头核对槽位。

| 槽位 | 相机 | Thor 默认来源 | 独立话题 |
| --- | --- | --- | --- |
| head_left | Mini 左眼 | csi://1 | /camera/left_eye/image_h264 |
| head_right | Mini 右眼 | csi://0 | /camera/right_eye/image_h264 |
| wrist_left | One S Fisheye 左腕 | csi://2 | /camera/left_wrist/image_h264 |
| wrist_right | One S Fisheye 右腕 | csi://3 | /camera/right_wrist/image_h264 |

使用 mode 0，1920×1200、30fps。设备预览已经验证该模式的 60fps 能力，
此处以 30fps 接入现有输出链路。四路独立 H.264 使用原生 1920×1200、8Mbps、GOP30，不缩小输入图像，
保持原始 16:10 比例；拼接画布 2560×1600，WebRTC 输出 1920×1200。
`flip_method=false` 与厂家预览一致，实机安装方向需要单独核对。

两类相机各有独立 profile。关闭 SH5 去畸变和深度输出；腕部保留原始鱼眼画面。
未提供设备标定，当前不能声称具有鱼眼校正、立体校正或硬件曝光同步。
AE/AWB 持续自动调整，不使用原相机的五秒后锁定设置。

## 启动

源码默认配置保留 SH5 头部与 D405 腕部。使用 ZED 时，先在部署配置中显式设置上表的 profile/source，四路 `flip_method: false`、`h264_output_width: 1920`、`h264_output_height: 1200`，并按上文设置拼接/WebRTC 尺寸。

先退出厂家预览及其他占用 Argus 的采集程序。在 ROS 2 Jazzy 工作区编译后：

```bash
source /opt/ros/jazzy/setup.bash
source /home/user/gmsl_ws/install/local_setup.bash
ros2 launch gmsl_quadcam quad_csi_quickview.launch.py \
  params_file:=/home/user/gmsl_ws/install/gmsl_quadcam/share/gmsl_quadcam/config/quad_quickview.yaml
```

以下是旧手工部署记录。Camera 1.0.2 Deb 安装会备份并停用已识别的
`90-native-sync.conf`，由包内启动入口读取独立配置，不再依赖 home 下的脚本。

本次灵境部署已将 `/home/user/gmsl_ws/start_camera_sync.sh` 默认参数文件切到
统一的 `quad_quickview.yaml`，现有 `apex-camera.service` 使用这个工作区入口：

```bash
sudo systemctl start apex-camera.service
# 结束采集
sudo systemctl stop apex-camera.service
```

完整构建时先清理终端继承的工作区路径，再加载 Jazzy；同时构建本地消息包，
这样在删除过 build/install 后也能直接恢复：

```bash
cd /home/user/gmsl_ws
unset AMENT_PREFIX_PATH CMAKE_PREFIX_PATH COLCON_PREFIX_PATH LD_LIBRARY_PATH PYTHONPATH
source /opt/ros/jazzy/setup.bash
colcon build --base-paths src --symlink-install --executor sequential \
  --cmake-args -DCMAKE_BUILD_TYPE=Release
```

旧测试目录 `lingjing_sync_20261024/` 和 `backups/` 已放置 `COLCON_IGNORE`，
默认运行 `colcon build` 也不会扫描这些目录里的备份包。
仅再次 source ROS 环境不会清除旧 AMENT/CMake 路径；清理环境也能避免无意中
覆盖 Core 安装目录的 marvin_msgs。这里构建的是 src 中的本地 marvin_msgs 和相机包，
不会替换 `/opt/kernelmind/apex/install` 的文件。

保持 `camera.shared_argus_pipeline=false`、`camera.group_csi_capture=false`。
该驱动在四路同时启动时出现过 Argus buffer FD 错误，因此此配置使用四个
CameraComponent 按既有 init_order 顺序启动，各自采集并输出。
`group_csi_capture` 的通用默认值仍为 true，保留旧 SHW5G 的 Thor 集中采集路径。
相机原始采集时间戳
继续沿用现有 NVMM、拼接和 H.264 链路。独立编码默认在有订阅者时启用。

只维护 `config/quad_quickview.yaml` 一份主配置，当前源码默认是 SH5 + D405 组合；灵境 ZED 组合需显式选择。
型号参数仍复用 `camera_profiles/` 下的文件；旧 SH5、S56、SH3、D405 和新 ZED
profile 全部在这份主配置中注册。
Core 的 camera module 如果另传 `override_params_file`，需同步选择新 profile
及 CSI 来源，防止旧 SH5/D405 设置覆盖本配置。

## 在同一份主配置切换相机

使用四路 SHW5G 时，修改主配置中的四个槽位：profile 均为 `sh5`，source 按
设备接线设为 `csi://0`、`csi://1`、`csi://2`、`csi://3`，
`h264_output_width/height` 均为 1280/720，安装方向按实机填写。
设置 `camera.group_csi_capture=true`，保留 `shared_argus_pipeline=false`，
在 Thor 上启用集中采集和四路独立编码。原 SHW5G 部署采用四路 `flip_method=true`。
需要原来的输出尺寸时，将 `mosaic.output_width/height` 设为 3840/2160，
`webrtc.output_width/height` 设为 1920/1488，`recorder.output_width/height`
设为 1920/1080。录制目录按部署机器填写。nearest、history2、16ms 设置可保留。

使用原 SH5 + D405 混合组合时，头部 profile 为 `sh5`、来源按 CSI 接线填写；
腕部 profile 为 `d405`，source 为 `/dev/rgbd_cam/left/color` 和
`/dev/rgbd_cam/right/color`，depth_source 为对应的 `/depth` 路径。
四路独立输出高度改为 720。混合 CSI/USB 时不会自动进入集中 CSI 采集。
这些修改均在同一个主配置完成，不另建组合配置文件。

## 本次验证

以下为 2026-10-30 旧接线的历史验证记录；本轮默认映射以上表为准，需要按新包重新验收。

最初的 1280×800 独立流配置在 2026-10-30 通过 123 项配置/启动测试及工作区 Release 编译。
30 秒订阅中四路独立流分别收到 902/901/901/901 帧，两路拼接各 900 帧，
没有重复、倒退时间戳或超过 66ms 的帧间隔。逐帧软件解码无错误，PTS 与输入
一致；第二路拼接订阅起点在 IDR 之前，跳过开头 5 个非关键帧后解码 895 帧。
通过现有 systemd 服务重新启动后再订阅 15 秒，六路均约 30fps。
这是短时采集/编码验收；尚未进行长时间运行、MCAP 录制或浏览器 WebRTC 播放验收。

本轮槽位身份按上表配置；各路实际安装方向仍需人工核对。当前画面保留厂家预览方向。
备份和测试证据位于 `/home/user/gmsl_ws/backups/zedx_adapt_20261030/`。

原生独立流更新：四路 `h264_output_width/height` 均改为 1920/1200，ZED profiles 同步更新。
8 项 ZED 配置测试通过；经 systemd 启动后订阅 15 秒，四路分别收到 451/451/451/452 帧，
均约 30fps，解码尺寸全部为 1920×1200，无解码错误，PTS 与输入一致。验证后服务已停止。
