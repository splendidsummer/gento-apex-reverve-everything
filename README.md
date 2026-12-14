# gento-apex-reverve-everything

1.1.7.4 运行用到的四个仓库已经收进同一个目录：`~/Projects/gento-apex-reverve-everything`。原来在 `~/Projects/KernelMind_Apex_Deb` 的 Core 仓库已移入这里，另外三个是新克隆的。

## 仓库

| 组件 | 目录 |
|---|---|
| Gento Apex Core | `KernelMind_Apex_Deb`（`ebe75e0`，v1.1.7.4g 说明） |
| Camera Deb | `Apex_Camera_Deb` |
| Apex Tool | `Apex-tool-deb` |
| Apex UI | `KernelMind_Apex_Web_Deb` |

配套版本和快照记录在 [VERSION_CONTROL.md](VERSION_CONTROL.md)。

七个包的代码在 [`src/`](src)：`ros`、`teleop`、`tool`、`ui`、`camera`、`vr`、`sdk`。阅读入口是 [SOURCE_GUIDE.md](docs/REVERSE_ENGINEERING/SOURCE_GUIDE.md)。整份设计说明在 [docs/design](docs/design/README.md)，分层契约在 [docs/architectures](docs/architectures/README.md)。仓库根上的 `ros`、`teleop` 是指向 `src/` 的符号链接。

## 安装包

对应安装包在 `~/Projects/gento-apex-reverve-everything/packages`，文件大小与发布页一致，Camera 压缩包校验通过：

- `Gento-Teleoperation-Apex_v1.1.7.4o_humble_arm64.deb`（Core，内含 Gento SDK 4.7.1）
- `Apex-cam_v1.3.3o_humble_arm64.zip`（Orin / Humble / CUDA 12，与 Core、Tool 的 `o` 后缀一致，源码提交 `783bfb4`，快照 `apex-kermind.tar` 中的 `apex_camera/` 即由它生成）
- `Apex-cam_v1.3.3t_jazzy_arm64.zip`（Thor / N1100 / Jazzy / CUDA 13，备用）
- `gento-apex-tool_2.0.1o_humble_arm64.deb`
- `Apex-UI_v1.1.7.3_amd64.deb`（这台电脑是 x86_64）
- `Apex-VR_v1.1.0.3_pxr.apk`（PICO，Core 1.1.7.4g 配套；本机直接使用 Pico）
- `Apex-VR_v1.1.0.3_MANUAL.pdf`、`Apex-VR_v1.1.0.3_PlayerPrefsConfig_README.pdf`
- `gento-sdk_4.7.1_arm64_ubuntu22.04.deb`（独立 SDK 包，从头文件和库；不是发布页单独挂出的文件）

### Pico VR APK

| 项 | 内容 |
|---|---|
| 发布页 | [KernelMind_Apex_VR_Apk v1.1.0.3](https://github.com/Gento-Teleoperation-Apex/KernelMind_Apex_VR_Apk/releases/tag/v1.1.0.3) |
| 设备 | PICO 4 Ultra / PICO 4 Ultra E（`_pxr`；Quest 版 `_ovr` 未下载） |
| 文件 | `packages/Apex-VR_v1.1.0.3_pxr.apk`（约 98 MB） |
| 包名 | `com.KernalMind.Apex_Teleop` |
| 版本名 | `1.1.0.3_pxr` |
| SHA-256 | `eef9eb47c65f74ca19c41364c2172ac3e3a7db78879ece282af89a2e5e38f233` |
| 形态 | Unity IL2CPP + OpenXR Pico；ZIP 完整性已校验 |

项目根目录另有旧包 `Apex_Teleop_1.0.8.2_pxr.apk`（`1.0.8.2_pxr`），不是本轮配套版本，保留作对照。

### Camera 与 Tool 的发布位置

Camera 和 Tool 是独立于 Core 的安装包。安装说明里 Camera 的“发布入口”链接指向 `Apex-tool-deb`，但那里没有 Camera；实际发布在 [Apex_Camera_Deb v1.3.3](https://github.com/Gento-Teleoperation-Apex/Apex_Camera_Deb/releases/tag/v1.3.3)。Tool 在 [Apex-tool-deb tool-v2.0.1](https://github.com/Gento-Teleoperation-Apex/Apex-tool-deb/releases/tag/v2.0.1o)，只有 Orin / Humble 一个包。

| 文件 | SHA-256（与发布页一致） |
|---|---|
| `Apex-cam_v1.3.3o_humble_arm64.zip` | `4cc1032c6a1262b0150cf2897f575b5637bdb6f6af15b2499a7d4b7875b4e68f` |
| `Apex-cam_v1.3.3t_jazzy_arm64.zip` | `2a90a4a4f7b5f66640e72257ac3c1d243b9203533856804babc1f881a125a04b` |
| `gento-apex-tool_2.0.1o_humble_arm64.deb` | `02c70f9212e876023a8b3aeb64ac50800ece4ac3f50ad79aabba824189800cd3` |

### SDK deb

`packages/gento-sdk_4.7.1_arm64_ubuntu22.04.deb` 是从机器人上 1.1.7.4 交付包里复制来的，不是单独发布的。它和 Core 发布目录里的 `sdk/lib/libGentoSDK.so` 逐字节相同，并多带头文件，安装位置是 `/usr/local/{include/gentosdk,lib,bin}`。

1.1.7.4 配套的 Runtime 1.0.4 是不带 SDK 的镜像。运行时由 `install_stack.sh` 把 Core 发布目录的 `sdk/` 只读挂载到容器内 `/opt/kernelmind/apex/sdk`，只有 `marvin_robot_node` 加载这个库。`build_runtime_image.sh` 里的 `APEX_GENTO_SDK_DEB` 是把 SDK 打进镜像的另一条构建路径，本版运行时不走它。细节见 [REVERSE_ENGINEERING.md](docs/REVERSE_ENGINEERING/REVERSE_ENGINEERING.md) 第 4 节。

Common Runtime 和 Camera Runtime 镜像没有下载（ZIP 里不含镜像）。
