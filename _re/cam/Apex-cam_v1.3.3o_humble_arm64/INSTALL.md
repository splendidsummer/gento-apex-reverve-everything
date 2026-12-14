# Apex Camera 1.3.3 — Orin 交付说明

适用：ARM64，Ubuntu 22.04、L4T 36、CUDA 12、ROS 2 Humble。源码：`783bfb4111f747dc8aae8bb7b4003202dedb312e`。

## 本次行为

本次修复前端 WebRTC 黑屏：存储公共文件不可读、缺失或格式错误时，Camera
`runtime` 接口继续返回 `signaling` 和 `streams`，仅把录像标记为不可用。
旧 Core 公共路径可能指向登录用户的私有目录，Camera 服务账户无读取权限；
本包不会修改私有目录权限，而是隔离该诊断错误，确保视频连接信息仍可发现。
安装后刷新前端，重新打开视频窗口。

本次统一录制路径：Core 的 `storage.bag_storage_root` 是唯一配置来源。
Camera 读取公共 `BAG_STORAGE_ROOT`，开始录像必须传入本次完整 `save_dir`。
缺少磁盘或写权限时仍可预览；旧路径字段不再决定落盘位置。
请按下文先升级 Core，再安装 Camera。

本包修复前端从 D405 切换为 SH5 时清空 Depth device 被误拒绝的问题。
CSI 型号允许该字段为空；启用中的 D405 仍要求有效深度路径。安装后刷新 Camera configuration，
获取新版 schema，再编辑、Validate、Save 和 Apply。保存与应用分开，修复包不代替现场切换。

本包进一步修复 `quad_csi_quickview` 加载时找不到 `libquickview_link.so` 的问题：
启动环境显式加入 Deb 内 QuickView SDK 路径；Thor 工作区已关闭 symlink install，
重新生成带正确相对 RUNPATH 的构建产物。Deb 检查拒绝组件引用 `/home/`、`/tmp/` 编译路径。
安装不会强制指定现场型号；回车保留已有设置，实际更换硬件后需保存并应用对应配置。

本包已补齐 Jetson VI capture 通道的 Docker 设备权限：启动准备时枚举宿主机
`/dev/capture-vi-channelN` 字符设备，按实际 major/minor 放行读写。
该修复针对 D405 的 `Error opening VI capture channel ... err: -1` 和随后的首帧超时。
保持非 root、原有设备映射和 capability 限制；无需重新构建 Runtime 镜像。

安装、升级或同版本重装完成后，默认选择 **Docker**（`apex-camera-docker.service`）。安装器与 D405 配置工具不启动、重启或启用相机服务。需要 host 时，安装完成后手动切换。

保留原有相机参数、录像编码和分段配置、型号选择菜单、D405 可选端口绑定，以及 host 原生执行器。本包继续包含升级默认字段兼容修复和对应 ROS 的 RealSense/compressedDepth 依赖。安装会更新执行器选择；模块名称、enabled 状态和自定义字段保留。

## 交付文件

- `Apex-cam_v1.3.3o_humble_arm64.deb`：相机应用、独立配置、安装菜单、D405 工具、host/Docker 执行器及其 Python/Compose/systemd 配套文件。
- `select-camera-executor.sh`：调用 Deb 内置切换工具，不启动相机。
- `build_manifest.json`：源码、平台、Runtime 和编译来源。
- `SHA256SUMS`：本目录交付文件校验和。

独立 Camera Runtime 镜像不包含在 Deb 中。默认镜像为 `teleoperation-apex-camera:1.0.0-orin-cuda12`；应用版本 1.3.3 与 Runtime 版本独立。

## 统一录制路径与升级顺序

先升级支持公共存储上下文的 Core，再升级本 Camera 包。系统配置中的
`storage.bag_storage_root` 是唯一录制根；Camera 配置页不再提供默认录像路径。
Core 通过公共环境文件发布当前运行根，Camera 不读取 Core 私有配置。

```bash
grep '^export BAG_STORAGE_ROOT=' /etc/apex/module-runtime.env
```

联合录制继续通过原 `VideoCapture` 服务传入本次完整目录
`<BAG_STORAGE_ROOT>/recorded_bags/<session>/video`。开始请求的 `save_dir` 必须非空，
停止请求允许为空。旧 `recorder.directory` 和 `recording_parent` 不再决定位置，
旧 applied revision、配置历史和旧录像保持保留，不自动搬迁数据。

Core 保存候选路径不会改变挂载；Apply 通过存储依赖对原先运行中的 Camera 重建
挂载，停止的 Camera 保持停止。录制中 readiness 会阻止 Apply；失败恢复时重新
消费 Core 已恢复的旧公共根。

缺少公共存储字段、目录不存在或不可写时仍允许预览，录像明确失败。安装器会
显示 Core 存储准备错误并继续安装预览能力；服务账户和共享组检查仍必须通过。
修复磁盘、权限或公共上下文后，经受控重启重新准备挂载，期间预览会中断。
不会因录制请求自动扩大挂载、创建替代根或写入未挂载的容器目录。

## 安装或重装（由使用者执行）

先正常结束录制，再停止两个执行器：

```bash
sha256sum -c SHA256SUMS
for unit in apex-camera.service apex-camera-docker.service apex-camera-health.service; do
  if systemctl cat "$unit" >/dev/null 2>&1; then
    sudo systemctl stop "$unit"
  fi
done
sudo apt install ./Apex-cam_v1.3.3o_humble_arm64.deb
```

同版本重装或此前安装未配置成功时，可直接使用：

```bash
sudo dpkg -i ./Apex-cam_v1.3.3o_humble_arm64.deb
```

若提示缺少依赖，先确认对应 ROS APT 源可用，再运行 `sudo apt-get -f install`。

安装菜单选择头部/腕部型号；回车保留当前型号。使用 D405 时，已有正确绑定选“1”；首次建立左右腕绑定选“2”，按实物左右选择完整设备树端口，确认时输入大写 `YES`。不确定端口时先保留，稍后配置。工具适用于 d4xx/tegra-video 驱动下的 GMSL D405，不能用 `/dev/videoN` 推断物理左右；其他接入方式先确认驱动和枚举支持。

```bash
sudo /opt/kernelmind/apex_camera/bin/camera-setup-d405 --dry-run
sudo /opt/kernelmind/apex_camera/bin/camera-setup-d405
```

配置位于部署用户 `~/.tj_config/apex-camera/`。USB D435/D455 与 GMSL D405 绑定分开；同时连接多台 USB RealSense 时，辅助 RGB-D 配置应明确指定 `serial_no`。

## 前端切换四路 SHW5G / SH5

先停止录制与 Camera，确认硬件已更换。SHW5G 是驱动名，profile 选择 `sh5`。
只改 profile 不会自动重置已有尺寸和 source；请按实际接线同时调整。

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

source 必须互不重复，物理左右需按现场接线与画面核对；flip method 按安装方向保留。
完成后依次 Validate、Save、Apply，再由使用者启动 Camera。四路 SH5 不需要重新配置 D405 绑定。

## 查看当前执行器

```bash
python3 -c 'import yaml; p=yaml.safe_load(open("/etc/apex/modules.d/camera.yaml")); print(p["execution"]["unit"])'
systemctl is-active apex-camera.service apex-camera-docker.service
```

`apex-camera-docker.service` 表示选择 Docker；`apex-camera.service` 表示选择 host。选择与正在运行是两种状态，安装后通常仍为 inactive；`is-active` 在未运行时返回非零属正常。

## 手动切换 host / Docker

先结束录制并停止两个执行器，然后执行其中一个命令：

```bash
sudo systemctl stop apex-camera.service apex-camera-docker.service
bash ./select-camera-executor.sh host
# 或切回 Docker
bash ./select-camera-executor.sh docker
```

等价的包内命令：

```bash
sudo /opt/kernelmind/apex_camera/bin/camera-select-executor host
sudo /opt/kernelmind/apex_camera/bin/camera-select-executor docker
```

切换不启动服务。Docker 切换会校验镜像和录像挂载，校验失败时保留原选择。Core/Backend 若缓存模块注册，按现场支持的配置流程刷新模块发现。

## Docker 启动前检查

主机需要可用的 Docker Engine、Compose 插件和 NVIDIA Container Runtime，以及匹配平台的 Camera Runtime 镜像。

```bash
sudo docker image inspect teleoperation-apex-camera:1.0.0-orin-cuda12 --format '{{.Id}}'
sudo docker compose version
sudo cat /etc/apex/camera-runtime.json
```

目标机目前已加载该默认镜像；其他机器首次部署时，另行取得兼容镜像并执行 `sudo docker load -i /实际路径/镜像.tar`。Deb 不会自动下载、加载或重新构建镜像。

`camera-runtime.json` 的 `config_dir` 必须对应独立 Camera 配置；image 需匹配平台。
其中旧 `recording_parent` 字段可以保留，但执行器不再读取。无需手工同步第二份路径。
Camera 在每次受控启动时重新读取公共 `BAG_STORAGE_ROOT`，以实际 `apex-camera`
身份检查访问权限，并把根本身以相同绝对路径挂载。新目录不是由 Docker 自动创建。

Core 需完成 `apex-recording` 共享存储准备及实际磁盘挂载检查。不要改为 777；
若挂载点下仍有同名普通目录，仅凭路径存在无法确认目标磁盘，需由部署侧核实。
运行诊断可查看 `/var/lib/apex-camera/runtime/storage.json`，包含路径和未就绪原因。

检查通过后仅准备 Compose（不启动相机）：

```bash
sudo /opt/kernelmind/apex_camera/bin/prepare_compose.py
```

确认相机型号、接线、录像路径后，使用者手动启动所选执行器：

```bash
# Docker（安装默认）
sudo systemctl start apex-camera-docker.service
# 或：已手动切换 host 后
sudo systemctl start apex-camera.service
```

两个执行器不能同时占用相机。日志使用 `journalctl -u apex-camera-docker.service -n 100 --no-pager`，host 对应 `apex-camera.service`。

## 验证范围

Python 完整回归：654 passed、98 skipped。新增公共文件不可读/格式错误/缺失、
存储状态文件不可读时的视频发现回归。灵境真实 apex-camera:978:978 隔离对比：
旧 provider 返回 422 Permission denied，新 provider 返回信令端口与三个房间。
未更改现场配置；隔离配置 revision 不代表现场运行 revision。
此前同一原生采集实现的 6 项测试通过，包含目录授权、真实 MCAP 写入、录制失败处理、回调生命期、
master 节奏及时间戳。Orin 采集程序在对应目标机原生重新编译，非 symlink 安装。

最终包在各自默认 Runtime 中以非 root 身份加载全部组件，检查 21 个动态 ELF、
GStreamer/ROS 依赖；以非 root 身份执行最终 Deb 的 provider CLI，验证存储公共
文件不可读、格式错误和缺失时仍返回视频连接信息，并在临时目录完成目录授权
与 MCAP 写入/关闭/元数据检查。
测试不采集相机；本次未安装 Deb、启动现场服务或进行实际联合录像验收。

发布前会备份原交付目录和 ZIP。由于沿用 1.3.3 文件名，安装前请重新进入交付目录并
执行 `sha256sum -c SHA256SUMS`，避免旧终端仍停留在已移走的旧目录。
