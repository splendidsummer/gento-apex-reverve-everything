# src

七个包的代码。旧路径（仓库根的 `ros`、`teleop`，以及 `packages/kernelmind/apex_tool`、`packages/kernelmind/apex_camera`、`_re/sdk`、`_re/vr*`、UI 的 `resources/app`、`docs/fixes/tool/grippers`）是符号链接，指向这里。

| 目录 | 内容 |
|---|---|
| `ros/` | 重建的手臂节点工作区。可编译源码在 `ros/src/`，反编译原文在 `_re/ros/`（`ros/re` 是符号链接） |
| `teleop/` | 重建的遥操工作区。可编译源码在 `teleop/src/`，反编译原文在 `_re/teleop/`（`teleop/re` 是符号链接） |
| `tool/grippers/` | 重建的 DM、ZY 夹爪，带反馈超时和 NaN 过滤 |
| `tool/apex_tool/` | Tool 2.0.1 解包树（`tool_runtime.py`、原夹爪二进制、launch） |
| `ui/` | Apex UI 1.1.7.3。主进程在 `electron/main.js`，前端在 `dist/` |
| `camera/` | Camera 1.3.3 包 |
| `vr/1.1.0.3/` | 当前 Pico APK 的 IL2CPP 导出和反汇编 |
| `vr/1.1.0.3-apk/` | 同一 APK 的拆包 |
| `vr/1.0.8.2/` | 旧版 APK 的拆包 |
| `sdk/` | Gento SDK 4.7.1 解包。头文件在 `sdk/root/usr/local/include/gentosdk/`，库是 `sdk/root/usr/local/lib/libGentoSDK.so` |

说明见 [SOURCE_GUIDE.md](../docs/REVERSE_ENGINEERING/SOURCE_GUIDE.md)。Core 后端仍在 `packages/kernelmind/apex/releases/1.1.7.4/`，不在这七个包里。
