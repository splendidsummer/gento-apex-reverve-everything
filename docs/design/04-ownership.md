# 所有权

日期：2026-11-12。进程、容器和配置事务见 [运行时与配置](../architectures/RUNTIME.md)。SDK 通道见 [SDK 与控制器](../architectures/SDK_AND_CONTROLLER.md)。Tool 和 Camera 的所有权代码在 [`src/tool/apex_tool/libexec`](../../src/tool/apex_tool/libexec) 和 [`src/camera/module_config`](../../src/camera/module_config)。

设计上，Core、Camera、Tool 是三份安装包。它们不合成一个进程，也不合成一份配置。能跨包看到的东西被收成几条窄合同。

## 1. 进程放在哪

| 组件 | 放在哪 | 和别人怎么见面 |
|---|---|---|
| 遥操与 `marvin_robot_node` | Core 容器，镜像 `teleoperation-apex-runtime:1.0.4` | ROS 使用主机网络语义下的 DDS。`ROS_DOMAIN_ID` 限制在 0–232，命名空间默认 `tj` |
| `apex_backend` | 同一 Core 栈，FastAPI 监听 8080 | 容器内用 rclpy 访问 ROS |
| Tool 驱动 | 另一个运行时容器，只读根文件系统、非 root、丢掉全部 capabilities | 主机网络。唯一可写挂载是日志目录 |
| Camera | 相机容器，或宿主机单元 | 主机网络、主机 IPC，挂载设备和 Argus socket |
| UI | 操作员 PC | 只出站连接 8080、8012、8554 |
| 头显 | Pico 本机 | 出站连接主机；自己另听 8556 |

它们不通过容器网络互访。HTTP 和 WebRTC 端口绑在主机上。SDK 的 3720–3727 是主机到控制器的另一张网，操作员 PC 不连接这些端口。

## 2. SDK 跟着 release 走

运行时镜像里没有 SDK。启动时，当前 release 的 `sdk/` 被只读挂进容器。校验版本、ABI、归属、文件清单、库的哈希，以及 `FX_L1_System_GetSDKVersion()` 返回 `0x40701` 之后，才设置库路径。因此 `current` 指向哪个 release，容器里就是哪一份 SDK。

`marvin_robot_node` 的 RUNPATH 写的是 `/usr/local/lib`。容器里那个位置没有库，实际找到的是这次挂载的副本。独立 deb 装到主机 `/usr/local/lib` 并带头文件，**推断**用于在主机上编译，不参与 1.1.7.4 的运行时加载。

Tool 对同一个 `sdk/` 做完整性检查，确认是 ARM64 ELF 且哈希匹配，然后不加载它。

`Link` 还会读控制器参数里的机型名，只接受 MarvinPro、GentoSkye、GentoLuna，并读出五个部件的实际自由度。结构体容量是臂 7、头 3、躯干 6、升降 2；轴数以控制器参数为准。

## 3. 三份配置，一个窄合同

| 配置 | 谁能改 | 别的包能读到什么 |
|---|---|---|
| Core 系统配置，schema 3 | UI 经后端做校验、应用、回滚 | Tool 启动时要求其中有 revision、`ROS_DOMAIN_ID`、DDS、平台、机型 |
| Tool，在部署用户的 `~/.tj_config/apex-tool/` | Tool 自己的 provider。遥操容器在跑时应用返回 423 | 只公开 `runtime.env` 的四行：上下文版本、工具类型、配置版本、是否需要手套 |
| Camera 模块配置 | Camera 自己的 provider | 流列表（房间号、分辨率）经模块配置接口给 UI |

```text
APEX_TOOL_CONTEXT_VERSION=1
APEX_TOOL_TYPE=<类型>
APEX_TOOL_CONFIG_REVISION=<版本>
APEX_TOOL_REQUIRES_GLOVE=<0|1>
```

`teleop_guard` 在启动遥操前读这四行。文件不存在时按无工具放行。文件存在但缺版本行或缺手套声明时拒绝启动。手套模式在下面任一条件成立时打开：环境要求手套、遥操模式是灵巧手、或 Tool 声明需要手套。声明需要手套的只有一代 Wuji。

应用失败时的恢复是各包自己的。Core 安装失败时回滚 `current` / `install` 链接。Tool 应用失败时恢复上一版本并停止 Tool。Tool 不在遥操运行期间改配置。

录像根目录收归 Core 的录制存储上下文。Camera 不再单独配置这个路径。

## 4. 模块怎样让 Core 看见自己

Camera 和 Tool 各自往 `/etc/apex/modules.d/` 放一份描述，声明 systemd 单元和健康检查命令。后端据此提供启停、健康、日志，并把配置请求转给那个包的 provider。

Tool 注册的单元是 `apex-tool-overlay.service`。健康检查只报告容器是否在跑，不读末端反馈。`tool_type=none` 时不起容器，用一个待机进程报就绪，这样 Core 在“无工具”配置下执行重启也不会失败。

## 5. 安装与启动的顺序

安装说明要求：

1. Common Runtime 1.0.4 和 Core。
2. 在 UI 里应用系统配置，schema 必须是 3。
3. 再装 Camera 和 Tool。

Tool 的安装前检查另外要求栈环境已经存在、当前配置 schema 不低于 3、遥操容器没在跑。正在升级时如果遥操还在运行，安装直接失败。没有交互终端、也没有预选环境变量时，安装脚本不会替用户猜一个工具型号。

一次可以开始遥操的运行时，因此是这个顺序的结果：Core 配置已经应用，SDK 载荷挂上并通过校验，Tool 要么缺席（按无工具放行），要么已经写出合法的四行合同。相机可以在这之后才起来，因为它不参与关节链的启动条件。

## 6. 这一章对应的源码

| 所有权规则 | 打开 |
|---|---|
| Tool 容器怎样起、校验 SDK 载荷但不加载 | [`tool_runtime.py`](../../src/tool/apex_tool/libexec/tool_runtime.py) |
| 四行 `runtime.env`、遥操运行中拒绝 apply | [`tool_config_provider.py`](../../src/tool/apex_tool/libexec/tool_config_provider.py)、[`tool_config_contract.py`](../../src/tool/apex_tool/libexec/tool_config_contract.py) |
| CAN 在进容器前由 root 配好 | [`prepare-direct-can.py`](../../src/tool/apex_tool/libexec/prepare-direct-can.py) |
| Camera 向 Core 注册的配置入口 | [`provider.py`](../../src/camera/module_config/provider.py) |
| 相机容器 / 宿主机单元 | [`camera.docker.yaml`](../../src/camera/config/camera.docker.yaml)、[`camera.host.yaml`](../../src/camera/config/camera.host.yaml) |
| 独立 SDK deb 的安装脚本 | [`src/sdk/control/`](../../src/sdk/control)。运行时挂载的是 Core release 里的 `sdk/`，不是这里 |
| 头文件所描述的端口和 `FX_L1_*` | [`L1Robot.h`](../../src/sdk/root/usr/local/include/gentosdk/L1Robot/L1Robot.h)、[`L0Control/UdpCommon.h`](../../src/sdk/root/usr/local/include/gentosdk/L0Control/UdpCommon.h) |

Core 的 `install_stack.sh`、`sdk_payload.py`、`teleop_guard` 和 `apex_backend` 在 `packages/kernelmind/apex/releases/1.1.7.4/`，没有放进 `src/`。
