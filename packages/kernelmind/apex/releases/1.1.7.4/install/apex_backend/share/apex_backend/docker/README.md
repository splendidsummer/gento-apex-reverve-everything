# Apex 统一 Docker Runtime

生产架构为 dependency-only Runtime Image + 外置版本化 ROS release + 单一 Compose
project。镜像不包含 Apex 源码或 `install/`；`backend`、`robot`、`teleop`、
`camera`、`tool`、`dnsmasq` 使用同一镜像、不同 command/设备/权限。

## 目录与所有权

```text
/opt/kernelmind/apex/releases/<version>/install       # DEB，容器内只读
/opt/kernelmind/apex/releases/<version>/release-manifest.json
/opt/kernelmind/apex/current                          # 健康切换后发布
/etc/apex/apex.env                                    # root 管理的安装配置
/etc/apex/apex-stack.env                              # root 管理的固定 stack 元数据
/home/<user>/.tj_config/apex-core                     # 客户配置、state 与渲染结果
/usr/local/share/apex/stack                           # 固定 Compose bundle
/run/apex-host-control/backend.sock                   # 受限控制 socket
```

Host 的配置绝对路径不会写入容器 `runtime.env`。容器固定把客户配置挂载为 `/config`，
入口在每次启动时派生 `/config/generated/current/*.yaml`。

## 构建 Runtime Image

必须在 ARM64 Jetson 上构建，并提供匹配的 Gento SDK 4.7.1 DEB：

```bash
export APEX_ROS_DISTRO=humble
export APEX_RUNTIME_VERSION=1.0.3
export APEX_GENTO_SDK_DEB=/path/gento-sdk_4.7.1_arm64_ubuntu22.04.deb
export APEX_RUNTIME_IMAGE=teleoperation-apex-runtime:1.0.3
sudo -E UI_node/apex_backend/docker/build_runtime_image.sh
```

Thor/Jazzy：

```bash
export APEX_ROS_DISTRO=jazzy
export APEX_GENTO_SDK_DEB=/path/gento-sdk_4.7.1_arm64_ubuntu24.04.deb
export APEX_RUNTIME_IMAGE=teleoperation-apex-runtime:jazzy-thor-r1
sudo -E UI_node/apex_backend/docker/build_runtime_image.sh
```

可选环境变量：

| 变量 | 作用 |
|---|---|
| `APEX_ROS_BASE_IMAGE` | 覆盖 ROS ARM64 基础镜像 |
| `APEX_ROS_BASE_IMAGE_TAR` | 离线导入基础镜像 |
| `APEX_OFFLINE_APT_ARCHIVE_DIR` | 完全离线构建时使用的本地 DEB 目录；自动生成只读 file:// 仓库 |
| `APEX_OFFLINE_PIP_VERIFY=1` | 不访问 PyPI，仅核验基础镜像已满足 Python lock |
| `APEX_PIP_INDEX_URL` | 构建时 Python 镜像源 |
| `APEX_DOCKER_BUILD_NETWORK` | Docker build 网络，默认 `default` |
| `APEX_DOCKER_RUN_NETWORK` | 构建后 smoke test 的网络，Jetson 默认 `host` |
| `APEX_REUSE_RUNTIME_DEPENDENCY_BASE=1` | 断网时基于已验证的 dependency-only Runtime 重建；禁止复用业务镜像 |
| `APEX_RUNTIME_IMAGE_TAR_OUT` | 构建后输出 `docker save` archive |
| `APEX_L4T_VERSION` | 覆盖自动探测的 `nvidia-l4t-core` 兼容版本 |
| `APEX_CUDA_VERSION` | 覆盖从 `/usr/local/cuda` 自动探测的 CUDA 兼容版本 |
| `APEX_SUPPORTED_PLATFORMS` | Runtime 支持的平台列表；当前 Humble 默认仅 `orin` |
| `APEX_L4T_FAMILY` | 覆盖 L4T `major.minor` 兼容 family |
| `APEX_CUDA_MAJOR` | 覆盖 CUDA major 兼容版本 |

Python Web 依赖按发行版 lock 整组固定为 FastAPI 0.139.2、Starlette 1.6.0、
Pydantic 2.13.4、Uvicorn 0.49.0 和 websockets 15.0.1；websockets 满足既定
`>=10.4,<16` 兼容范围。安装 smoke 会逐项核对版本。NVIDIA driver/CUDA 用户态由目标机 NVIDIA container
runtime 注入，Gento SDK 与非 Apex 相机运行库进入 Runtime Image。

完全离线时，基础镜像必须已经含有 lock 中的 Python 包；本地 DEB 目录必须提供
Dockerfile 所列 apt 包及完整依赖闭包：

```bash
export APEX_ROS_BASE_IMAGE=apex-runtime-base:humble-orin-offline
export APEX_OFFLINE_APT_ARCHIVE_DIR=/path/to/offline-debs
export APEX_OFFLINE_PIP_VERIFY=1
export APEX_RUNTIME_IMAGE=teleoperation-apex-runtime:1.0.3
export APEX_RUNTIME_IMAGE_TAR_OUT=/path/to/teleoperation-apex-runtime_1.0.3_humble_orin_arm64.tar
sudo -E UI_node/apex_backend/docker/build_runtime_image.sh
```

离线索引会拒绝 `nvidia-l4t-*` 以及硬依赖 L4T 的宿主机包；这些驱动用户态文件
必须由目标 Jetson 的 NVIDIA Container Runtime 在容器启动时注入，不能在普通
Docker build 阶段执行其 maintainer scripts。

若已有同 ABI 的纯依赖 Runtime，可在断网设备上先 `docker load`，再设置
`APEX_ROS_BASE_IMAGE=<旧依赖镜像>` 与 `APEX_REUSE_RUNTIME_DEPENDENCY_BASE=1`。
构建器会拒绝含 Apex `install/` 的镜像，并逐项核对 Python lock、Cyclone RMW、
dnsmasq、iproute2 与 GStreamer 元件；通过后只覆盖当前 entrypoint、SDK runtime 和
目标机兼容标签，产生新的 image ID。该模式不能用于旧 Backend 业务镜像。

构建器用临时最小 context，只复制 Dockerfile、lock、通用 entrypoint 和依赖运行库。
构建完成后验证镜像中不存在 `/opt/kernelmind/apex/install/setup.bash`。

## Compose 服务

| 服务 | 默认 | 专用资源 |
|---|---|---|
| `backend` | 开机启动 | 配置 RW、BAG、日志、受限 socket |
| `robot` | 按需 | Gento SDK/机器人网络，SIGINT + 60 秒停止 |
| `teleop` | 按需 | 启动前执行 `teleop_guard` |
| `camera` | 按需 | NVIDIA runtime、Argus、video/USB 设备、1 GiB shm |
| `tool` | 按需 | tool release、serial/CAN 设备 |
| `dnsmasq` | 配置启用 | host network、`NET_ADMIN`、`NET_RAW` |

公共设置为 host network、host IPC、只读根文件系统、非 privileged、
`no-new-privileges`、drop all capabilities。Backend 不挂载 Docker socket。

## 安装与离线发布

正式出货由三个独立文件组成：Gento SDK DEB、Apex Runtime Image tar、Gento Apex
DEB。`gento-apex` DEB 自身只携带：

- `/opt/kernelmind/apex/releases/<version>/install`；
- release manifest；
- `runtime-image/runtime-image-manifest.json`（外置 image ID、archive/lock SHA-256）；
- Compose/controller/installer 文件。

`postinst` 自动完成：

1. 保留现有 `apex.env` 和上一 release/服务状态；
2. 核对客户预先离线 `docker load` 的 Runtime Image；
3. 校验 architecture、runtime label、ABI、ROS distro、Python、GStreamer、Gento SDK，
   并按 L4T family/CUDA major 把目标机与 manifest 对比；
4. 校验 ROS package 与锁定的 Python runtime；
5. 复制客户配置到隔离临时目录，在 18080 启动候选 Backend 并读取 Config API；
6. 停止旧运行时，启动生产 8080；
7. 恢复升级前处于 running/active 的按需模块；全部健康后发布
   `current/install` 软链并移除旧模块 unit。

任何阶段失败会恢复旧 Compose；首次从旧 systemd 架构迁移时，会恢复备份 release、
`/opt/kernelmind/apex/install` 兼容软链及升级前处于 active 的服务。

## 运维

```bash
sudo apexctl up
sudo apexctl down
sudo apexctl status backend
sudo apexctl start robot
sudo apexctl stop robot
sudo apexctl restart camera
sudo apexctl logs camera 200
sudo apexctl running-services
docker compose -p apex -f /usr/local/share/apex/stack/compose.humble.yaml ps
```

生产宿主 unit 仅有：

```bash
systemctl status apex-stack.service
systemctl status apex-container-control.service
```

Backend 通过 Unix socket 请求固定 allowlist controller。controller 只调用固定路径的
`apexctl`，不接受任意 project、Compose 文件、服务或 Docker 参数。Camera 故障恢复
也通过该 socket 请求宿主重启 Argus，但唯一允许的宿主服务动作是
`systemctl restart nvargus-daemon.service`。

## tj_config 动态生效

`apexctl` 的 lifecycle 动作重新读取 `/etc/apex/apex.env` 和
`<APEX_CONFIG_DIR>/generated/current/runtime.env`，严格解析数据而不以 root source；
`status`/`logs` 直接读取 Docker，不生成 runtime 文件。
restart 使用 `compose up --force-recreate`，所以 DDS、Robot IP、Camera source/flip、
Tool 参数和 `BAG_STORAGE_ROOT` 会进入新容器。

Core 默认配置根目录为 `/home/<user>/.tj_config/apex-core`。基础 env 只保存机器级
安装参数；active runtime 后加载并覆盖 DDS、Domain、Robot Model 与
`APEX_CONFIG_REVISION`。Backend 的 ROS state 和 TopicBridge 初始化成功后才确认
revision，防止启动失败却误清 pending 状态。

当 BAG 位于 `/media/...` 时，Compose 挂载 `/media` 并使用 `rslave`，支持容器创建后
U 盘重新插拔；其他绝对路径精确 bind。客户配置、BAG、日志在容器重建和包卸载后保留。

Camera source 不由前端填写。Backend 根据平台生成 CSI/V4L2 source；
`camera.slots.<slot>.enabled=false` 生成 `source: none`，`flip_180` 生成
`flip_method`。

## 验收

在机器人安全状态下完成：

- `docker compose ... config --quiet`；
- 六个服务均属于 project `apex`，无 Apex ROS 进程留在宿主；
- REST/WebSocket、模块启停/状态/日志、DDS discovery；
- Robot SIGINT/失能、Teleop guard、Tool 实机；
- Camera 四路、H264/MJPEG、WebRTC、MCAP；
- 修改 `storage.bag_storage_root` 后仅 apply/recreate 即切换 mount；
- 断网全新安装、覆盖升级、故障自动回滚、卸载保留数据。

## Backend boot ownership and socket readiness

Backend uses `restart: "no"` in both Compose distributions. systemd is the
single boot owner: Docker starts, `apex-container-control.service` binds and
verifies its Unix socket, sends `READY=1` (`Type=notify`), then
`apex-stack.service` starts Backend. Docker must not independently restore
Backend before this readiness barrier. A stopped/crashed Backend requires
stack/operator recovery; Docker automatic restart is intentionally disabled.

Mount `/run/apex-host-control` read-only with `create_host_path: false`, never
`backend.sock` as a single-file bind. Socket replacement then remains visible
inside the container. `RuntimeDirectoryPreserve=restart` preserves the mounted
parent inode on controller restart. A controller restart may stop the dependent
oneshot stack through `Requires`; explicitly start `apex-stack.service` afterward
if inactive. A full stop/start of the controller can replace its runtime directory;
recreate Backend through the stack in that case.

The installer removes only an empty historical `backend.sock/` using `rmdir`,
before stopping services/entering rollback. Non-empty directories, regular files
and symlinks fail closed. The daemon only unlinks stale Unix sockets. Existing
`apex-backend` containers have their persisted Docker restart policy changed to
`no` during upgrade before controller activation and Compose recreation.

No Camera lifecycle ownership is added. See
`docs/api_updates/API_UPDATE_20261010_backend_boot_readiness.md` for API timing.

## Humble Common Runtime identity

Humble/base builds require explicit `APEX_RUNTIME_VERSION`; the formal wrapper
`packaging/build_runtime_image.sh <version>` forwards its normalized argument.
Version is embedded in `com.kernelmind.apex.runtime-version`, image environment
`APEX_RUNTIME_VERSION`, and `/etc/apex-runtime-manifest.json` `runtime_version`.
ABI remains `com.kernelmind.apex.runtime-abi`, `APEX_RUNTIME_ABI`, and
`runtime_abi`. Tags/tar names do not prove these identities. The inherited OCI
version label describes Ubuntu and is not the Runtime version.

The builder verifies image inspect, container manifest/environment, and exported
single-image archive before declaring success. Offline verification:

```bash
python3 docker/verify_runtime_identity.py --archive /path/runtime.tar \
  --version 1.0.3 --abi humble-r2
```

The dependency-rebase Dockerfile carries the same identity contract; full
Humble builds remain the formal Common delivery path. See
[metadata contract](../docs/api_updates/API_UPDATE_20261010_common_runtime_identity.md).


## Core-owned SDK (Core1.1.7.2 / Runtime1.0.4)

Humble Common builds stage no SDK; all selected release containers bind `sdk/`
read-only and verify its metadata/library before exec. Generic ABI stays humble-r2
for unchanged module dependencies and Tool2.0.0; owner=core/payload=absent is the
additional pairing gate. Do not rebase SDK-free images from SDK-containing layers.
No unverified collision models are shipped. See
[the API update](../docs/api_updates/API_UPDATE_20261017_core_owned_sdk_runtime.md).
