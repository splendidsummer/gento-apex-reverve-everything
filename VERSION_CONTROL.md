# 版本记录

日期：2026-11-10。发布页 [Gento 专用遥操系统 v1.1.7.4gento](https://github.com/Gento-Teleoperation-Apex/KernelMind_Apex_Deb/releases/tag/v1.1.7.4gento) 于 2026-11-05 发布，2026-11-09 更新。下面先按该页原文记录，再记本机文件和快照。协议与实现见 [REVERSE_ENGINEERING.md](docs/REVERSE_ENGINEERING/REVERSE_ENGINEERING.md)。

## v1.1.7.4g（2026-11-05）

本版本更新 **Camera / Tool 独立配置管理、Core 统一录制路径、模块状态与错误提示及升级配置保护**，并优化头部标定与遥操重新接管体验。

Core 继续采用 **Core Deb + Common Runtime** 的安装方式，配套 **Common Runtime 1.0.4**。**Gento SDK 4.7.1 已随 Core 安装包一并交付和安装，无需独立安装 SDK。**

### 主要更新

- **模块配置独立管理**：Camera、Tool 通过各自配置页面完成参数校验、保存、应用和历史管理，Core 统一提供模块状态与启停入口。
- **统一录制路径**：录制根目录统一在系统配置中设置，配套 Camera 使用同一系统根保存视频，无需重复配置相机录像根目录。
- **更清楚的操作反馈**：模块启动、停止、重启或配置应用遇到问题时，前端可展示具体原因并提供日志入口。
- **升级配置保护**：保留已有部署配置和配置历史，自动迁移旧配置目录，并完善升级失败时的配置恢复流程。

### 控制改进

- 修复头部标定后重复叠加偏移的问题，改善静止接管时的头部目标一致性。
- 重新标定时同步更新机器人躯干、头部目标及平滑状态，避免沿用上一次遥操的目标。
- 保留双臂独立接管、松开保持和分组平滑恢复规则。

### 安装与升级

完整步骤见 [Gento Apex v1.1.7.4g 安装与升级说明](https://github.com/Gento-Teleoperation-Apex/KernelMind_Apex_Deb/blob/main/docs/GENTO_INSTALLATION_v1.1.7.4g.md)，包含环境准备、镜像导入、Core / Camera / Tool / UI 安装、配置应用及常见问题。

升级前请正常结束录制、回放和遥操，并按安装说明停止相关模块。保存配置后执行 Apply，再按现场操作流程恢复运行。

### 配套版本

发布页上的配套表：

| 组件 | 版本 / 要求 | 装在哪里 |
|---|---|---|
| Gento Apex Core | [v1.1.7.4g](https://github.com/Gento-Teleoperation-Apex/KernelMind_Apex_Deb/releases/tag/v1.1.7.4gento) | 机器人 `/opt/kernelmind/apex` |
| Common Runtime | [v1.0.4](https://github.com/orgs/Gento-Teleoperation-Apex/packages/container/teleoperation-apex-runtime/1407924047?tag=1.0.4)，ABI `humble-r2` | Docker 镜像 `teleoperation-apex-runtime:1.0.4` |
| Gento SDK | `v4.7.1`，ABI `4.7`，随 Core 一并安装，无需独立安装 | 随 Core |
| Camera Deb | [v1.3.3](https://github.com/Gento-Teleoperation-Apex/Apex_Camera_Deb/releases/tag/v1.3.3)，按平台选择本版配套构建 | 机器人 `/opt/kernelmind/apex_camera` |
| Camera Runtime | Orin：[1.0.0-orin-cuda12](https://github.com/orgs/Gento-Teleoperation-Apex/packages/container/teleoperation-apex-camera/1407924750?tag=1.0.0-orin-cuda12) / Thor：[1.0.0-thor-cuda13](https://github.com/orgs/Gento-Teleoperation-Apex/packages/container/teleoperation-apex-camera/1408159699?tag=1.0.0-thor-cuda13) | Docker 镜像，本机未下载 |
| Apex Tool | [v2.0.1](https://github.com/Gento-Teleoperation-Apex/Apex-tool-deb/releases#release-v2.0.1o) | 机器人 `/opt/kernelmind/apex_tool` |
| Apex UI | [v1.1.7.3](https://github.com/Gento-Teleoperation-Apex/KernelMind_Apex_Web_Deb/releases) | 操作电脑 `/opt/ApexTeleop` |
| VR 头显 APK | [v1.1.0.3](https://github.com/Gento-Teleoperation-Apex/KernelMind_Apex_VR_Apk/releases) | 头显 |

发布页只挂了 Core 一个文件：`Gento-Teleoperation-Apex_v1.1.7.4o_humble_arm64.deb`，290,975,910 字节，SHA-256 `c4362aa6acafeac77a5e55d21a7b13e67008815770a6d2eaeb42a36d90f7d7b7`。

本地 `packages/Gento-Teleoperation-Apex_v1.1.7.4o_humble_arm64.deb` 与上面这个 digest 一致。（观察）

版本号的一处出入（观察）：安装说明写 “Core Deb 内部版本为 `1.1.7.4g`”，并要求用 `dpkg-query` 确认版本为 `1.1.7.4g`。deb 的 `control` 里 `Version` 是 `1.1.7.4`，`release-manifest.json` 里也是 `"version": "1.1.7.4"`，没有 `g` 后缀。按说明里的命令检查，看到的会是 `1.1.7.4`。

## 安装包与快照

Camera 和 Tool 是单独的安装包，分别装到 `/opt/kernelmind/apex_camera` 和 `/opt/kernelmind/apex_tool`。快照 `apex-kermind.tar` 就是 Core、Camera、Tool 这三个包装好后 `/opt/kernelmind` 的样子：按配套版本把三个机器人侧安装包里的这部分解出来合成，顶层目录为 `kernelmind/`，已解压在 `packages/kernelmind/`。这是离线合成的，不是从机器人上打包的。（观察）

| 目录 | 来源安装包 | 版本 |
|---|---|---|
| `packages/kernelmind/apex/releases/1.1.7.4/` | `Gento-Teleoperation-Apex_v1.1.7.4o_humble_arm64.deb` | 1.1.7.4 |
| `packages/kernelmind/apex_camera/` | `Apex-cam_v1.3.3o_humble_arm64.zip` 内的 deb（`SHA256SUMS` 校验通过） | 1.3.3 |
| `packages/kernelmind/apex_tool/` | `gento-apex-tool_2.0.1o_humble_arm64.deb` | 2.0.1 |

- `packages/kernelmind/apex/current` → `/opt/kernelmind/apex/releases/1.1.7.4`，`install` → `/opt/kernelmind/apex/current/install`，按 Core `postinst` 建立。这是机器人上的绝对路径链接，在本机打不开。
- 快照只覆盖 `/opt/kernelmind`。各包装到 `/etc/apex`、`/etc/systemd`、`/etc/udev`、`/usr/share/apex` 的文件，以及安装时才生成的内容（如 Tool 的 `wuji2_venv`、`/etc/apex/` 下的运行配置），都不在快照里。
- Common Runtime、Camera Runtime、UI、VR 都不属于 `/opt/kernelmind`。
- `apex-kermind.tar`：892,600,320 字节，SHA-256 `ddd547ce7f766db07f2f17befc706631d3043dd73b005ad0d6fa3906773a6a40`。

Camera ZIP（观察）：

- `packages/Apex-cam_v1.3.3o_humble_arm64.zip`，8,853,237 字节，SHA-256 `4cc1032c6a1262b0150cf2897f575b5637bdb6f6af15b2499a7d4b7875b4e68f`。
- 里面有 `Apex-cam_v1.3.3o_humble_arm64.deb`、`INSTALL.md`、`build_manifest.json`、`SHA256SUMS`、`select-camera-executor.sh`。
- 不含 Docker 模式要用的镜像 `teleoperation-apex-camera_1.0.0_orin_cuda12_humble_arm64.tar`。
- `packages/` 里还有 Thor 版 `Apex-cam_v1.3.3t_jazzy_arm64.zip`，逆向报告没有分析。
