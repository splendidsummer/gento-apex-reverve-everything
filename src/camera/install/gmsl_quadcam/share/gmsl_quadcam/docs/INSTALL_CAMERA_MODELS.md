# Camera Deb 安装时选择型号

安装新版 Deb 时，在有控制终端的 shell 中执行 `sudo apt install ./Apex-cam_....deb`，安装器依次显示两个编号菜单：

```text
头部相机型号（当前：zedx_mini；回车保留）
  1) s56
  2) sh5
  3) zedx_mini

腕部相机型号（当前：zedx_one_s_fisheye；回车保留）
  1) sh5
  2) sh3
  3) d405
  4) zedx_one_s_fisheye
```

可以输入编号或完整型号。一次选择分别作用于左右头部、左右腕部；两次回车保留已有配置。左右不同型号的自定义配置也可直接回车保留。

型号选择由 Camera 自己的 Provider 校验、保存并应用到 `~/.tj_config/apex-camera` 的新 revision，安装过程不启动 Camera。已保存但未应用的候选配置保持原状态；如果此时要求实际变更型号，安装器会在写入前报错，需先通过前端应用或回滚已有候选。已运行的 Camera、录制或其他采集进程需要先停止。

升级时，Provider 可能因补齐包内新增默认字段或更新只读 profile 路径而生成候选 revision。安装器会用同一版工厂配置分别规范化候选和已应用配置；若两者等价，允许继续选择型号，无需先手动应用这类包默认值更新。真正未应用的用户参数修改仍会阻止型号变更，不会被安装菜单顺带应用。

实际更换型号时，采集尺寸、帧率、独立 H.264 尺寸采用该 profile 的默认值。相同型号的自定义尺寸、帧率和接线保持原值。安装翻转、禁用状态、拼图和录像输出设置保留。

ZED 头部在 Thor 和 Orin 上均为左 `csi://1`、右 `csi://0`；S56、SH5 头部保持左 `csi://0`、右 `csi://1`。CSI 腕部左/右在 Thor 上为 `csi://2/3`，Orin 上为 `csi://4/5`。因此按 `head_left/head_right/wrist_left/wrist_right` 排序，ZED 组合为 Thor `1/0/2/3`、Orin `1/0/4/5`；`0123/0145` 只描述端口集合，不表示 ZED 头部左右顺序。打包时将对应型号和平台的标准接线写入工厂配置；安装菜单在明确选择型号时采用同一规则。回车保留已有配置，重新选择同一型号可修正旧标准接线；自定义 CSI 接线、禁用状态和安装翻转继续保留。首次出图时按槽位核对镜头。

## 前端从 SH5 + D405 切换到四路 SH5

先停止录制和 Camera，更换并确认实际硬件后，在 Camera configuration 中修改、
验证、保存，再应用；仅修改 profile 下拉框不会自动重置已有的逐槽位覆盖项。

| 字段 | 头左 | 头右 | 腕左 | 腕右 |
| --- | --- | --- | --- | --- |
| profile | sh5 | sh5 | sh5 | sh5 |
| source（Thor 标准接线） | csi://0 | csi://1 | csi://2 | csi://3 |
| source（Orin 标准接线） | csi://0 | csi://1 | csi://4 | csi://5 |
| Depth device (D405) | 空 | 空 | 空 | 空 |
| input_width | 2560 | 2560 | 2560 | 2560 |
| input_height | 1984 | 1984 | 1984 | 1984 |
| h264_output_width | 1280 | 1280 | 1280 | 1280 |
| h264_output_height | 720 | 720 | 720 | 720 |
| fps | 30 | 30 | 30 | 30 |

CSI source 必须互不重复；物理左右以现场接线和画面核对为准。flip method 保留实际安装方向。
非深度型号允许清空 Depth device；仍启用的 D405 则必须填写有效的 `/dev/...` 深度设备。
SHW5G 是驱动名称，在 Camera profile 中选择 `sh5`。

## USB 腕部

- SH3：仓库没有通用的设备编号，菜单追加询问左右 `/dev/...` V4L2 设备路径，不能猜测 videoN。
- D405：默认使用 `/dev/rgbd_cam/left/{color,depth}`、`/dev/rgbd_cam/right/{color,depth}`。安装器在型号选择后提供“保留已有绑定 / 稍后配置”和“配置左右设备树端口”两个选项。端口配置用于 Thor d4xx/tegra-video 驱动的 GMSL D405，不安装 BSP 驱动；自定义颜色和深度设备仍可通过下面的参数覆盖。
- 混合 USB/CSI 时关闭不兼容的共享 Argus 模式；ZED 保持独立采集模式。

## 无人值守安装

`DEBIAN_FRONTEND=noninteractive` 或没有控制终端时不等待输入。没有预设则保留已有配置，新装保留包内默认配置。

```bash
sudo env DEBIAN_FRONTEND=noninteractive \
  APEX_CAMERA_HEAD_MODEL=s56 \
  APEX_CAMERA_WRIST_MODEL=zedx_one_s_fisheye \
  apt install ./Apex-cam_....deb
```

SH3 示例（替换为实际稳定设备路径）：

```bash
sudo env DEBIAN_FRONTEND=noninteractive \
  APEX_CAMERA_HEAD_MODEL=sh5 \
  APEX_CAMERA_WRIST_MODEL=sh3 \
  APEX_CAMERA_WRIST_LEFT_SOURCE=/dev/v4l/by-path/LEFT_WRIST_DEVICE \
  APEX_CAMERA_WRIST_RIGHT_SOURCE=/dev/v4l/by-path/RIGHT_WRIST_DEVICE \
  apt install ./Apex-cam_....deb
```

可选变量与本地 CLI 对应：

| 安装环境变量 | configure_camera.py 参数 |
| --- | --- |
| APEX_CAMERA_HEAD_MODEL | --head |
| APEX_CAMERA_WRIST_MODEL | --wrist |
| APEX_CAMERA_WRIST_LEFT_SOURCE | --wrist-left-source |
| APEX_CAMERA_WRIST_RIGHT_SOURCE | --wrist-right-source |
| APEX_CAMERA_WRIST_LEFT_DEPTH_SOURCE | --wrist-left-depth-source |
| APEX_CAMERA_WRIST_RIGHT_DEPTH_SOURCE | --wrist-right-depth-source |

本地 CLI 为 `/usr/bin/python3 /opt/kernelmind/apex_camera/module_config/configure_camera.py`；使用 `--noninteractive` 跳过菜单。包内 ROS 标记用于确定 Orin/Humble 或 Thor/Jazzy，源码调试可显式传入 `--platform orin|thor`。

## D405 稳定设备绑定（1.3.3）

选择配置端口后，安装器列出每个同时具有唯一 color/depth 节点的完整 OF 端口，由操作员指定物理左腕和右腕，并在安装前预览、确认。不会根据 videoN 或枚举顺序猜测左右。

绑定写入 `/etc/apex/rgbd-bindings.json`，生成 `/etc/udev/rules.d/99-apex-rgbd.rules`，通过 udev 创建四个稳定别名。已有规则、helper 和绑定会先备份到 `/etc/apex/rgbd-backups/`。工具读取已应用的独立配置，而非修改包内工厂 YAML。

安装和绑定工具均不启动、启用或重启相机服务。配置前需停止 Camera 两个执行器及录制；若服务仍在运行，工具报错退出。菜单回车或无人值守未提供端口时保留现有绑定，也可稍后单独执行：

```bash
sudo /opt/kernelmind/apex_camera/bin/camera-setup-d405 --dry-run
sudo /opt/kernelmind/apex_camera/bin/camera-setup-d405
```

无人值守绑定必须显式提供物理左右端口；以下路径需替换为设备实际完整 OF 路径：

```bash
sudo env DEBIAN_FRONTEND=noninteractive \
  APEX_CAMERA_WRIST_MODEL=d405 \
  APEX_CAMERA_D405_SETUP=configure \
  APEX_CAMERA_D405_LEFT_OF=/bus@0/LEFT_WRIST_OF_PATH \
  APEX_CAMERA_D405_RIGHT_OF=/bus@0/RIGHT_WRIST_OF_PATH \
  apt install ./Apex-cam_v1.3.3t_jazzy_arm64.deb
```

`APEX_CAMERA_D405_SETUP=keep` 显式保留绑定；无人值守请求 configure 却缺少任一端口时会报错。左右端口相同、端口不存在或已应用配置未使用两路 D405 固定别名时拒绝安装绑定。

辅助 USB 头部深度相机仍走 `realsense2_camera`，与上述 GMSL D405 端口绑定分开。Deb 声明对应 ROS 发行版的 RealSense 驱动和 compressedDepth 运行依赖；连接多台 USB RealSense 时，须在辅助 RGB-D 配置中明确填写目标设备的 `serial_no`，本工具不会替代选择。
