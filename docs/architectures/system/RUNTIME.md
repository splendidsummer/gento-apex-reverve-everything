# 运行时与配置

日期：2026-11-12。证据来自 [逆向报告第 4、9、12 节](../REVERSE_ENGINEERING/REVERSE_ENGINEERING.md)、[SDK.md](../REVERSE_ENGINEERING/SDK.md)、[TOOL.md](../REVERSE_ENGINEERING/TOOL.md)。

这篇文档回答机器人主机上软件怎么装、怎么起、配置归谁。它不讲控制环的节拍；90 Hz、500 Hz 和 1 kHz 见 [附录：控制面的四档速率](appendix/RATES.md)。

文中的 runtime 有五种用法：

| 写在哪里 | 指什么 |
|---|---|
| 标题「运行时与配置」 | 交付系统跑起来之后的安装形态：包、容器、systemd、配置事务 |
| `teleoperation-apex-runtime`、Common Runtime 1.0.4 | 一块 Docker 镜像。Core 遥操和 Tool 驱动都用它当底，版本分别是 1.0.4 和 1.0.3 |
| 「Runtime 镜像是 SDK-free 的」 | 这块镜像里没有 `libGentoSDK.so`。启动时把当前 release 的 `sdk/` 只读挂进容器，校验通过才设 `LD_LIBRARY_PATH` |
| `runtime.env` | Tool 写给 Core 的四行合同：上下文版本、工具类型、配置版本、要不要手套 |
| Camera 表里的 `runtime: nvidia` | Docker Compose 字段，表示这个容器用 NVIDIA 的容器运行时。和上面的 Runtime 镜像不是一回事 |

当前跑的是哪一份 SDK，由 `current` 指向的 release 决定。装到主机 `/usr/local/lib` 的独立 deb 带的是头文件，用来在主机上编译；1.1.7.4 加载的是挂进容器的 release 副本。Tool 检查同一份 `sdk/` 的哈希，然后不加载它。

Core、Camera、Tool 是三份安装包。它们不合成一个进程，也不合成一份配置。Core 的后端只做门面：启停别的包注册进来的 systemd 单元，并把模块配置请求转给那个包自己的 provider。

## 1. 进程放在哪

| 组件 | 镜像 / 服务 | 网络与权限 |
|---|---|---|
| Core 遥操与 `marvin_robot_node` | `teleoperation-apex-runtime:1.0.4`，ABI `humble-r2` | 发布目录里的 `sdk/` 只读挂进容器 |
| `apex_backend` | 同一 Core 栈，FastAPI 监听 8080 | 容器内用 rclpy 访问 ROS |
| Tool 驱动 | `teleoperation-apex-runtime:1.0.3`，容器名 `apex-tool-module` | `--network host`、`--read-only`、`--cap-drop ALL`、非 root；唯一可写挂载是日志目录 |
| Camera | `teleoperation-apex-camera:1.0.0-orin-cuda12`，`runtime: nvidia` | `network_mode: host`、`ipc: host`、`cap_drop: ALL`，挂载 `/dev` 和 Argus socket。另有宿主机直跑模式 |
| UI | 操作员 PC 上的 Electron，不进这些容器 | 只出站连接 8080、8012、8554 |
| 头显 | Pico 本机进程 | 出站连接主机；自己另听 8556 |

ROS 命名空间来自 `APEX_ROS_NAMESPACE`，默认 `tj`。后端把 `/tj/` 前缀去掉后再推给 UI，所以界面上的话题名不带命名空间。

Tool 包声明没有宿主机直跑路径。`postinst` 不启动驱动；驱动要等模块生命周期或 `apex-tool-overlay.service` 拉起。

## 2. SDK 跟着 release 走，不跟着镜像走

Runtime 镜像是 SDK-free 的。`build_runtime_image.sh` 在该模式下会确认镜像里没有 `/usr/local/lib/libGentoSDK.so`。

启动时 `install_stack.sh` 把**当前 release** 的 `sdk/` 只读挂到容器内 `/opt/kernelmind/apex/sdk`。`runtime-entrypoint.sh` 调用 `sdk_payload.py`，下面任何一项失败就拒绝启动：

- manifest 的版本、ABI、归属是 `4.7.1` / `4.7` / `core`
- 目录里只有库和 manifest，没有多余文件
- 库的 SHA-256 与 manifest 一致
- `ctypes` 加载后 `FX_L1_System_GetSDKVersion()` 返回 `0x40701`，且连接、关节位置、干涉开关这几个符号存在

通过之后才设置 `GENTO_SDK_ROOT` 和 `LD_LIBRARY_PATH`。`marvin_robot_node` 的 RUNPATH 写的是 `/usr/local/lib`，容器里那个位置没有库，实际找到的是这次挂载的 release 副本。

因此 `current` 指向哪个 release，容器里就是哪一份 SDK。独立 deb 装到主机 `/usr/local/lib` 并带头文件，推断用于在主机上编译，不参与 1.1.7.4 的运行时加载。Tool 对同一个 `release/sdk` 做完整性检查，确认是 ARM64 ELF 且哈希匹配，然后不 `dlopen`。

## 3. 模块怎么注册

Camera 和 Tool 各自往 `/etc/apex/modules.d/` 放一份描述，向 Core 声明自己的 systemd 单元和健康检查命令。后端的模块接口是：

- 生命周期：`/api/v1/modules/{id}/start|stop|restart|status|health|logs`
- 推送：`/ws/v1/modules`、`/ws/v1/logs/{id}`
- 配置门面：`/api/v1/module-configs` 和 `/api/v1/modules/{module}/config/...`

门面后面是各包自己的程序。Tool 的入口是 `libexec/tool-config`（`tool_config_provider.py`）。Camera 的入口是 `module_config/provider.py`。Core 包里没有相机服务，也没有相机配置副本；“Camera、Tool 独立配置”指的就是这条转发。

Tool 注册的单元是 `apex-tool-overlay.service`（`PartOf=apex-stack.service`）。后端源码里还写着 `tool → apex-tool.service`，但注册表优先，实际走 overlay 单元。

健康检查的含义要分开看。Tool 的 `tool-health` 只报告容器是否在跑，字段 `hardware_feedback` 固定是 `not_checked`。systemd 收到 `READY=1` 只表示容器起来了。`tool_type=none` 时不起容器，用一个待机进程报就绪，这样 Core 在“无工具”配置下执行重启也不会失败。

## 4. 配置所有权

三份配置，三套事务，互相只留一个窄合同。

| 配置 | 存在哪 | 谁能改 | 别的包能读到什么 |
|---|---|---|---|
| Core 系统配置 | Core 的 generated 目录；schema 3 | UI 经 `/api/v1/config` 的 validate / apply / rollback | Tool 启动时要求其中有 revision、`ROS_DOMAIN_ID`、DDS、平台、机型 |
| Tool | 部署用户的 `~/.tj_config/apex-tool/`，旧路径 `/etc/apex/tool` 保留为符号链接 | Tool provider；遥操容器在跑时 apply 返回 423 | 只公开 `runtime.env` 的四行：上下文版本、工具类型、配置版本、是否需要手套 |
| Camera | Camera 自己的模块配置 | Camera provider | 流列表（房间号、分辨率）经模块配置接口给 UI |

工具型号不再放在 Core 的 `deployment.tool_type`。`tool.launch.py` 只接受 `dm`、`zy`、`zy_rs485`、`wuji` / `wujihand`、`wuji2`、`xhand`、`none`。

Core 读 Tool 的唯一合同是 `/etc/apex/tool/generated/current/runtime.env`（可用 `APEX_TOOL_RUNTIME_FILE` 覆盖）：

```text
APEX_TOOL_CONTEXT_VERSION=1
APEX_TOOL_TYPE=<类型>
APEX_TOOL_CONFIG_REVISION=<版本>
APEX_TOOL_REQUIRES_GLOVE=<0|1>
```

`teleop_guard` 在启动遥操前读它。文件不存在时按 `tool=none` 放行。文件存在但缺版本行或缺手套声明时拒绝启动。手套模式在下面任一条件成立时打开：`APEX_GLOVE_MODE=true`、`APEX_TELEOP_MODE=dexhand`、或 Tool 声明需要手套。声明需要手套的只有一代 Wuji。

录像根目录在 1.1.7.4 收归 Core 的录制存储上下文。Camera 不再单独配置这个路径。

apply 失败时的恢复是各包自己的。Core 的 `postinst` 在安装失败时回滚 `current` / `install` 链接。Tool 的 apply 失败时恢复上一版本并**停止** Tool，返回 503。Tool 不在遥操运行期间改配置。

## 5. 安装顺序

安装说明要求的顺序是：

1. Common Runtime 1.0.4 和 Core。
2. 在 UI 里应用系统配置，schema 必须是 3。
3. 再装 Camera 和 Tool。

Tool 2.0.1 的 `preinst` 另外要求：`/etc/apex/apex-stack.env` 已存在，当前配置 schema ≥ 3，遥操容器没在跑。正在升级时如果遥操还在运行，安装直接失败。

Tool 未安装时，`runtime.env` 不存在，遥操守卫按无工具放行。模块列表里那时也没有实际的工具选择。

## 6. 容器之间怎么看见对方

它们不通过容器网络互访。ROS 用主机网络语义下的 DDS（`ROS_DOMAIN_ID` 限制在 0–232）。HTTP 和 WebRTC 端口绑在主机上：8080、8012、8554。

SDK 端口是另一张网。`marvin_robot_node` 把本地 3720–3727 bind 到同号端口，发往控制器的同号端口。这张网和操作员 PC 无关。UI 不连接 3720，也不连接控制器。

操作员到主机的链路上，UI 实际使用的只有 8080、8012、8554。前端打包文件里的 9090、8081、8082、8000、8001 没有被实例化。
