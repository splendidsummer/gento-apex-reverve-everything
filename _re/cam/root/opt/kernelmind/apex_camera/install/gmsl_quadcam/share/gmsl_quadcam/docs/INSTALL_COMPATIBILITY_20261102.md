# 1025 交付说明与 Camera 1.0.2 安装兼容性

对照资料：`Gento_Apex_v1.1.7.2g_arm64_交付包_1025/README_Gento_Apex_安装说明.txt`。
该文档对应旧 Camera 1.0.1、旧 Core/Tool 交付；下面记录新版源码处理情况，
不能将这些结论当成已经修改了 1025 目录里的旧 Deb。

## 本轮合入的 Camera 安装修复

| 旧交付现象 | 新版源码行为 |
| --- | --- |
| `/etc/systemd/system/apex-camera.service` 覆盖包内服务，旧 `ConditionPathExists` 导致 skipped | 识别历史内联 ROS、旧 launcher 和带 `camera-native-v1` 的已知服务模板，备份后交还包内服务；兼容数字 UID/GID 和历史 RuntimeDirectory 变体 |
| `zz-standalone.conf` 继续启动 `/usr/bin/gmsl-quadcam-launch` | 只归档已确认的旧指令集合，保留备份 |
| 旧 `rgbd.conf` 无论型号都执行 D405 绑定检查 | 只归档已确认的旧全局检查；实际 D405 的接线、设备路径和绑定仍需按当前配置检查 |
| 保留旧 `camera.yaml`，旧 required_paths 让模块显示 not_installed | 精确识别旧 Core 模块注册，备份后恢复 Camera 包提供的注册；未知定制注册保持原样 |
| 迁移后后续配置失败，systemd 仍缓存旧服务 | 两个平台 postinst 在迁移后立即 daemon-reload，再初始化账户和配置 |
| 可选录像盘缺失，安装退出 75 | 仅将录像存储初始化的返回 75 作为警告继续；其他非零错误继续中止安装 |
| 选择 CycloneDDS 后加载不到 librmw_cyclonedds_cpp.so | 两平台 Deb 显式依赖对应 ROS 发行版的 rmw-cyclonedds-cpp，并补充 ROS 包运行依赖；宿主原生执行使用宿主插件，镜像内安装不能替代宿主依赖 |

迁移前要求新版厂商服务存在；未知管理员服务、定制 DropIn、软链接及 mask 不会被
当成已知旧模板删除。备份保存在 `/var/lib/apex-camera/legacy-units/`，名称带唯一后缀。
安装前仍须停止采图和录像；安装不会自动启动 Camera，也不会创建或挂载缺失的录像盘。

这些修复由重新打出的两个平台 Deb 携带。只重新执行旧 1.0.1 的
`dpkg --configure` 不会获得源码修复。实机升级后仍需确认 FragmentPath、DropInPaths、
模块状态，以及实际图像、录像和回放。

## 当前源码已具备的修复

- Camera 账户允许 `apex-recording`，自动创建、加入和检查录像组。
- Core 导出公共 DDS 网卡变量，Camera 读取相同公共上下文。
- Thor 私有 Jazzy 录像计数修复库随 Camera Deb 交付。
- Tool 使用独立配置；安装选择通过 Tool Provider 保存和应用，不再依赖 Core 的 tool_type。
- Tool 的宿主 Debian 依赖不再强制 Humble/Python 3.10；实现运行在其匹配的容器环境。
- Core 清理已安装 setup 脚本的旧 release 前缀链，新配置默认根目录为 apex-core。

## 后续可做的交付改进

1. 新版现场排查脚本读取 Tool 自己的 applied runtime 和候选/已应用 revision；
   1025 随附脚本仍主要读取旧 Core 的 deployment.tool_type，不能原样用于判断解耦版本。
2. Core 在 Runtime 短标签缺失时，验证已加载的对应 GHCR 镜像后补标签，减少人工 docker tag；
   摘要和层内容验证仍应保留。
3. 为新版交付单独生成安装说明，区分 Core、Camera、Tool 的配置页面与根目录；
   保留 1025 文档作为旧交付的维护依据。

实际网卡名称、授权有效性、磁盘挂载及设备绑定依赖现场状态；源码无法用固定值替代。
历史录像、授权、配置残留和 Docker 多标签也不属于可以统一自动删除的安装故障。
