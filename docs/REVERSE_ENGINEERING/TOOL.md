# Apex Tool 2.0.1（`gento-apex-tool_2.0.1o_humble_arm64.deb`）

日期：2026-11-11。静态分析：拆 deb、读维护脚本和 Python 源码、用 `llvm-objdump-14` 反汇编未 strip 的 C++ 节点。**没有在机器人上安装或运行，也没有接末端硬件。** 证据类型：观察、推断、未知。

总览见 [REVERSE_ENGINEERING.md 第 11 节](REVERSE_ENGINEERING.md)。ZY RS485 帧格式见该文 11.3，Wuji 二代见 11.4，本文不重复。

---

## 1. 包信息

| 项 | 内容 |
|---|---|
| deb SHA-256 | `02c70f9212e876023a8b3aeb64ac50800ece4ac3f50ad79aabba824189800cd3` |
| 包名 / 版本 / 架构 | `gento-apex-tool` / `2.0.1` / `arm64`（文件名带 `o`，control 里是 `2.0.1`） |
| Maintainer | `KernelMind <support@kernelmind.ai>` |
| Depends | `gento-apex (>= 1.1.7.1)`、`docker.io \| docker-ce`、`python3`、`python3-yaml`、`python3-jsonschema`、`sudo`、`iproute2`、`udev` |
| 文件数 | 504 |
| 安装根 | `/opt/kernelmind/apex_tool/` |

包描述原文要点（观察）：ROS 节点**只在** `teleoperation-apex-runtime:1.0.3` 容器里运行，没有宿主机直跑路径；`can_msgs` 和 `libwujihandcpp.so` 1.5.1 都随包自带，不依赖宿主机的同名包；只通过 Core 的模块生命周期接口接入，不替换 Core 或前端文件。

conffiles（升级时保留用户修改）：`/etc/apex/tool-selection.yaml`、两条 udev 规则，以及 `install/share/apex_tool/config/` 下的 `xhand.yaml`、`zy_gripper_rs485.yaml`、`wuji.yaml`、`wuji2.yaml`、`wuji2_home_pose.json`、`dm_gripper_direct.yaml`、`can_direct.yaml`、`zy_gripper_direct.yaml`、`can_zy_direct.yaml`。

### 1.1 维护脚本（观察）

| 脚本 | 行为 |
|---|---|
| `preinst` | 仅在 install/upgrade 时执行：要求 `/etc/apex/apex-stack.env` 存在（否则退出码 2，“Common Core required”）；要求 Core 当前配置 `APEX_CONFIG_SCHEMA_VERSION >= 3`；`<prefix>-teleop` 容器正在运行就拒绝升级（“Stop Teleop before upgrading Tool”）；已加载的 `apex-tool-overlay.service` 先停掉 |
| `postinst` | 检查 Core 的 `module_config_provider.py` 和 `apex_module_lifecycle.py` 存在；要求 `APEX_ROS_DISTRO=humble` 且 `APEX_RUNTIME_IMAGE` 是 `sha256:` 镜像 ID；用该镜像以 `--network none --cap-drop ALL` 跑 `wuji2_runtime/install_runtime.sh` 建 Wuji2 venv；执行 `install_tool_config.py` 初始化配置；执行 `configure_tool.py`（可用环境变量 `APEX_TOOL_PROFILE`、`APEX_TOOL_TRANSPORT` 预选，无 TTY 时非交互）；`daemon-reload`、重载 udev 规则。**不启动任何驱动** |
| `prerm` | `remove` 时停止 `apex-tool-overlay.service` |
| `postrm` | `daemon-reload` |

### 1.2 安装到 `/etc` 和 `/usr` 的文件（观察）

| 文件 | 内容 |
|---|---|
| `/etc/systemd/system/apex-tool-overlay.service` | `Type=notify`，`ExecStart=tool_runtime.py run`，`ExecStop=... stop`，`ExecStopPost=... cleanup`；启动超时 55 s、停止 45 s；`Restart=no`；`PartOf=apex-stack.service` |
| `/etc/apex/modules.d/tool.yaml` | 向 Core 注册模块 `tool`：执行器 `systemd`、单元 `apex-tool-overlay.service`，健康检查命令 `libexec/tool-health` |
| `/etc/apex/tool-selection.yaml` | 旧版选择文件，只用于一次性迁移：`schema_version: 1`、`tool_type: core`、`transport: bridge` |
| `/etc/udev/rules.d/95-wujihand.rules` | USB `0483:2000`（一代 Wuji 手）`MODE=0666` |
| `/etc/udev/rules.d/96-apex-rs485.rules` | 只放开天准载板 `ttysWK1`、`ttysWK3`：`GROUP=dialout`、`MODE=0660` |
| `/usr/share/apex/module-config/tool/manifest.json` | 模块配置清单，供 Core 的模块配置接口发现 |

Core 后端 `service_manager.py` 里还硬编码了 `tool → apex-tool.service`，但它优先读 `/etc/apex/modules.d` 注册表，所以实际用的是 `apex-tool-overlay.service`。（观察 + 推断）

---

## 2. 运行时：`libexec/tool_runtime.py`

**依据**：源码 454 行。（观察）

### 2.1 启动前校验（`contract()`）

依次检查，任一项不满足就拒绝启动：

1. `/etc/apex/apex-stack.env`：`APEX_ROS_DISTRO=humble`；`APEX_RUNTIME_IMAGE` 是 `sha256:<64 hex>`；`APEX_RUN_UID/GID` 非 0（必须以非 root 用户运行）。
2. Core 当前配置 `generated/current/runtime.env` 含 `APEX_CONFIG_REVISION`、`ROS_DOMAIN_ID`、`APEX_DDS`、`APEX_ROBOT_PLATFORM`、`APEX_ROBOT_MODEL`，schema 版本 ≥ 3；命名空间匹配 `[A-Za-z][A-Za-z0-9_]*`；`ROS_DOMAIN_ID` 在 0–232。
3. Core `release-manifest.json` 的 `(runtime_abi, ros_distro, architecture, python_version)` 必须是 `('humble-r2', 'humble', 'arm64', '3.10')`。
4. Tool 自己的当前配置版本必须位于 `~/.tj_config/apex-tool/generated/revisions/` 内；如果上次 apply 中断（`current` 与 `state.json` 的 `applied_revision` 不一致），先修复。
5. 工具类型不是 `none` 时，校验 Core release 的 `sdk/` 只含 `sdk-manifest.json` 和 `lib/libGentoSDK.so`、没有符号链接、是 ARM64 ELF、SHA-256 与 manifest 一致。**只校验，不加载。**

### 2.2 容器参数（`launch_command()`）

```text
docker run --rm --pull never --name apex-tool-module --label ai.kernelmind.owner=apex-tool-module-v1
  --init --network host --ipc host --read-only --user <uid>:<gid> --cap-drop ALL
  --security-opt no-new-privileges:true --stop-signal SIGINT
  --tmpfs /tmp:size=128m --tmpfs /home/apex/.ros:size=32m --group-add <dialout>
  <只读挂载...> <设备...> <镜像 ID>
  ros2 launch apex_tool tool.launch.py tool_type:=<类型> transport:=<bridge|direct>
```

只读挂载：Core 的 `install/` 和 `release-manifest.json`、整个 `/opt/kernelmind/apex_tool`（另挂一份 `install/` 到 `/opt/kernelmind/apex/tool-install`）、`/etc/apex`、Core 当前配置（`/config/generated/current`）、Tool 当前配置（`/tool-config`）、Core 的 `sdk/`。唯一可写挂载是日志目录 `/var/log/apex/ros/tool`。

传进容器的环境变量只取白名单 `RUNTIME_KEYS`（`ROS_DOMAIN_ID`、`APEX_DDS`、`APEX_ROS_NAMESPACE`、`APEX_TOOL_TYPE`、`APEX_TOOL_PARAMS_DIR=/tool-config` 等）。

按工具类型加的设备（`device_args()`）：

| 类型 | 设备 |
|---|---|
| `xhand` | 所有 `/dev/ttyUSB*`、`/dev/ttyACM*`（一个都没有就报错），以及 `/dev/serial`、`/run/udev/data` |
| `wuji` / `wujihand` | 可写挂载 `/dev/bus/usb`，加 `--device-cgroup-rule 'c 189:* rw'`（USB 字符设备） |
| `zy_rs485` | 配置里启用的那一侧串口；路径必须解析为 `ttysWK1/3`、`ttyUSB*`、`ttyACM*` |
| `dm` / `zy` | 不加设备；`direct` 模式靠 `--network host` 直接用宿主机的 `can0` / `can1` |

### 2.3 启停与健康

- 启动后每 200 ms 查一次容器，35 s 内进入 running 就向 systemd 报 `READY=1`，状态文字明确写着“hardware feedback requires separate verification”，也就是**健康只代表容器在跑，不代表末端硬件正常**。
- 容器意外退出时服务失败，不自动重启（`Restart=no`）。
- `stop` 用 `docker stop --time 15`；只操作带自己 label 的容器，名字相同但没有 label 的容器会拒绝处理。
- `tool_type=none` 时不起容器，只常驻一个待机进程并报 `READY=1`，这样 Core 应用配置时的“重启 Tool”不会失败。
- `tool-health` 输出 `{"container_running": ..., "hardware_feedback": "not_checked"}`。

### 2.4 直连 CAN（`prepare-direct-can.py`）

只在 `transport=direct` 且类型是 `dm` 或 `zy` 时运行，由 root 在容器启动前执行。脚本自述“never sends CAN frames”。（观察）

1. 读 `can_direct.yaml`（DM）或 `can_zy_direct.yaml`（ZY）和对应的电机参数；要求左 `can0`、右 `can1`。
2. 仲裁段波特率只允许 500000 或 1000000；DM 用 CAN FD，数据段只允许 2000000 或 5000000；ZY 用经典 CAN（`fd off`）。
3. 两个接口都必须是物理 SocketCAN 且当前是 DOWN；任何一个已经 UP 就拒绝（防止抢别的进程的接口）。
4. `ip link set canX type can bitrate ... [dbitrate ... fd on | fd off] listen-only off restart-ms 0`，再 `up`，把接管的接口记到 `/run/apex-tool-module/can-interfaces`。
5. 停止时（`cleanup`）把记录里的接口 `down` 掉。

`restart-ms 0` 表示总线 bus-off 后不自动恢复（推断：需要重启 Tool）。

---

## 3. 配置模型

**依据**：`tool_config_contract.py`（210 行）、`tool_config_provider.py`（427 行）、`install_tool_config.py`、`configure_tool.py`。（观察）

### 3.1 存储

- 配置存放在部署用户的 `~/.tj_config/apex-tool/`：`config.yaml`（当前快照）、`state.json`（`applied_revision`）、`generated/revisions/NNNNNN/`（每个版本渲染出的 ROS 参数文件和 `runtime.env`）、`generated/current` → 当前版本、`history/`、`config.lock`。
- 安装时 `install_tool_config.py` 把旧的 `/etc/apex/tool` 整体移到这里，旧路径保留为符号链接；Core 后端读的 `/etc/apex/tool/generated/current/runtime.env` 因此仍然有效。旧版 Core 配置里的工具选择会被导入一次，并写 `migration-receipt.json`。
- 每个版本的 `runtime.env`（`public_context`）是 Core 唯一读取的 Tool 信息：

```text
APEX_TOOL_CONTEXT_VERSION=1
APEX_TOOL_TYPE=<类型>
APEX_TOOL_CONFIG_REVISION=<版本>
APEX_TOOL_REQUIRES_GLOVE=<0|1>
```

需要手套的只有 `wuji` / `wujihand`（一代 Wuji）。Core 的 `teleop_guard` 据此决定是否进入手套模式。

### 3.2 类型与传输

`tool_type`：`none`、`dm`、`zy`、`wuji`、`wujihand`、`wuji2`、`xhand`、`zy_rs485`。`transport`：`bridge`、`direct`。除 `none`、`dm`、`zy` 外都只能用 `direct`。

| 配置段 | 生效条件 | ROS 参数文件 / 节点 |
|---|---|---|
| `dm_bridge` | dm + bridge | `dm_gripper.yaml` / `dm_gripper_motor_node` |
| `dm_direct` + `can_direct` | dm + direct | `dm_gripper_direct.yaml` / `/tj/dm_gripper_motor_node` |
| `zy_bridge` | zy + bridge | 生成 `zy_gripper.yaml` / `omni_gripper_motor_node` |
| `zy_direct` + `can_zy_direct` | zy + direct | `zy_gripper_direct.yaml` / `/tj/omni_gripper_motor_node` |
| `zy_rs485` | zy_rs485 | `zy_gripper_rs485.yaml` / `/tj/omni_gripper_motor_node` |
| `wuji` | wuji / wujihand | `wuji.yaml` / `/**` |
| `wuji2` | wuji2 | `wuji2.yaml` |
| `xhand` | xhand | `xhand.yaml`：`/**`、`/tj/xhand_left`、`/tj/xhand_right` |

`zy_bridge` 的出厂值写死在代码里：`control_rate_hz 1000`、`feedback_rate_hz 200`、`rx_frames_per_cycle 32`、`vel/acc/dec_cmd 100`、`current_limit 10000`、左 `vcan0` 电机 ID 8、右 `vcan1` 电机 ID 9、`Motor1/2` 位置范围 0–1。

### 3.3 校验规则（`schema()` + `validate()`）

- JSON Schema 由出厂参数自动生成：类型跟随出厂值，`additionalProperties: false`；`*_motor_id`、`hand_id` 为 0–255；`*_rate_hz`、`*_timeout_sec` 等大于 0 且不超过 10000；`kp`、`kd`、`current_limit` 等不小于 0；`position_ema` 在 0–1；`*_serial_port` 只允许空字符串、`ttyUSB*`、`ttyACM*`、`ttysWK1/3`、`/dev/serial/by-id/...`。
- Wuji2 额外限制：`state_rate_hz` 1–200、`kp` 0–5、`kd` 0–0.15、`effort_limit` 0.01–1.5、`position_ema` 0.01–1、指令/反馈超时 0.1–5 s；左右序列号不能相同。
- 所有浮点数必须有限；`MotorN_min_pos < MotorN_max_pos`；直连夹爪必须左 `can0`、右 `can1`；RS485 两侧启用时串口不能相同。
- XHAND：`release_threshold < grasp_threshold`；每个关节 `lower < upper`，`open` 和 `grasp` 都在上下限之间；关闭自动检测时，启用的手必须给出串口和期望序列号，且两只手互不相同。

### 3.4 操作接口

`tool_config_provider.py`（经 `libexec/tool-config` 调用，设置 `APEX_TOOL_PACKAGE_VERSION=2.0.1`）支持：`read`、`schema`、`validate`、`patch`、`apply`、`history`、`rollback`、`runtime`、`readiness`、`lifecycle`（start / stop / restart）。Core 后端的 `/api/v1/modules/tool/config/*` 和 UI 的模块配置页最终都调到这里。

- `apply` 必须带 `confirm: true` 和当前版本号（不一致返回 409）。遥操正在运行时（宿主机 `apex-teleop.service` 活动，或 `<prefix>-teleop` 容器在跑）返回 423 `teleop_active`，无法确认遥操状态时也拒绝。
- 通过后切换 `current`；Tool 正在运行就 `systemctl restart apex-tool-overlay.service` 并等待就绪。失败时恢复上一版本、**停止 Tool**，返回 503 `apply_failed`（“Previous Tool configuration restored; Tool stopped”）。
- `lifecycle` 的 start / restart 也做同样的 readiness 检查。
- `configure_tool.py` 是同一套逻辑的命令行入口；Tool 正在运行时拒绝修改（423 `tool_active`）。

---

## 4. 驱动节点

**依据**：`llvm-objdump-14` 反汇编（二进制均未 strip）、`strings`、`nm -D`，对照 `install/share/*/config` 和 launch 文件。地址按 `llvm-objdump` 计。详细笔记和反汇编片段在 `_re/tool/notes/`（`can_bridge_dm.md`、`zy_xhand.md`、`wuji1.md`，以及 `disasm/`）。

### 4.0 总表

| 节点（二进制） | 工具类型 | 传输 | 实现统一夹爪接口（11.2） |
|---|---|---|---|
| `apex_can_bridge_node` | dm / zy 的 bridge 模式 | SocketCAN ↔ ROS 话题 | 不适用 |
| `dm_gripper_motor_node`（`dm_motor_test`） | dm | 进程内 SocketCAN | 是 |
| `omni_gripper_motor_node`（`zy_gripper_node`） | zy | 进程内 SocketCAN | 是（另发 `gripper_state_*`） |
| `omni_gripper_motor_node`（`zy_rs485_node`） | zy_rs485 | RS485 串口 | 是（见主文档 11.3） |
| `xhand_left/right`（`xhand_node`） | xhand | USB-RS485，3 Mbaud | 只订阅 `gripperValueL/R`，反馈另有话题 |
| `wujihand_driver_<serial>` | wuji / wujihand | USB（libusb） | **否**，收 20 关节 `JointState` |

### 4.1 `apex_can_bridge_node`（观察）

- 纯 Linux SocketCAN 原始套接字（`CanChannel::open()` `0x2ec90`：`socket(PF_CAN, SOCK_RAW|SOCK_NONBLOCK|SOCK_CLOEXEC, CAN_RAW)`、`SIOCGIFINDEX`、`bind`）。没有 `sendto`/`recvfrom`，也没有任何 `FX_` 符号，**不走 SDK 的 3723/3724 末端透传**。
- 话题：`/apex_can/send_leftend`、`get_leftend`、`send_rightend`、`get_rightend`，类型 `can_msgs/msg/Frame`，QoS 深度 100。没有定时器和服务。
- 参数（`left.` / `right.` 各一组）：`interface`（vcan0 / vcan1）、`mode`（`classic` 或 `fd`）、`frame_type`（`standard` / `extended` / `both`）、`nominal_bitrate`（1000000）、`data_bitrate`（代码默认 5000000，YAML 写 1000000）、`tx_whitelist`、`rx_whitelist`。比特率只做校验和打印，不改网卡。
- 接收：每通道一个线程（`read_loop` `0x3eee0`），非阻塞读，空闲时睡 1 ms；`can_id` 的 bit31/30/29 映射为 `is_extended` / `is_rtr` / `is_error`，DLC > 8 丢弃；`rx_whitelist` 非空时装内核过滤器 `CAN_RAW_FILTER`。
- 发送：持锁 `write` 16 字节 `can_frame`；FD 模式写 72 字节 `canfd_frame` 并置 BRS。
- 与 README 不一致的两处：发送时忽略 `is_error`；超过 29 位的扩展 ID 被截断而不是拒绝。
- 错误只打日志（2 s 节流），不重试、不排队。

`vcan0/1` 另一端由谁连到真实末端（SDK 透传还是别的进程）在这两个包里都找不到。（未知）

### 4.2 DM 夹爪 `dm_gripper_motor_node`（二进制 `dm_motor_test`）

二进制名像测试程序，实际是 `tool_type=dm` 的正式驱动。它自带一套 C 实现（`dm_*`，`0x4f430` 起），**直接打开 SocketCAN**，不经过 4.1 的话题。（观察）

| 项 | 内容（观察） |
|---|---|
| CAN ID | 指令 ID = `motor_id`（左 1、右 2）；反馈 ID = `motor_id + 0x10`（0x11 / 0x12），也接受 ID 0 且 `data[0]` 低 4 位匹配的帧 |
| 使能 / 失能 | `FF FF FF FF FF FF FF FC` / `... FD`；不使用 `FE`（设零点）和 `FB`（清错） |
| MIT 打包（`dm_encode_mit` `0x4f4b0`） | 位置 16 位 ±12.5 rad、速度 12 位 ±30 rad/s、kp 12 位 0–500、kd 12 位 0–5、力矩 12 位 ±10 N·m，向零截断 |
| 目标位置 | `min + clamp(v, 0, 1) × (max − min)`，默认 0 → 0 rad、1 → 1.6 rad，无斜坡 |
| `current_limit` | 实际作为 MIT 的**前馈力矩**发出，不是电流限制 |
| 反馈 | `gripper_feedback_*` = `[位置, 速度, 力矩, MOS 温度, 线圈温度]`（温度含义按达妙手册推断）；`_err` = `[D0 >> 4]`，原样转发 |
| 周期（`control_cycle` `0x486c0`） | 控制默认 1000 Hz、反馈 200 Hz；direct 配置 200 / 200 Hz；每周期两侧各发 1 帧 MIT，每侧最多读 32 帧 |
| `reset_grippers` | 两侧失能 → 100 ms → 左使能 → 100 ms → 右使能；`success` 只看写是否成功 |
| `auto_calibrate` | 速度模式 +3 rad/s 转 1 s 记为 min，−3 rad/s 转 1 s 记为 max，不校验 min ≤ max |
| 退出 | `disable_on_shutdown` 为真时两侧发失能；bridge 配置默认 false，direct 配置为 true |

风险（代码路径为观察，后果为推断）：

- **没有反馈超时**：解码后的 `valid` 标志从不被检查，断线后一直发布最后一次的值（开机前全 0）。
- **NaN 不被钳位**：`clamp` 的两次比较对 NaN 都不成立，最终编码成位置下限 −12.5 rad。
- bridge 模式退出时不失能，电机保持最后的 MIT 目标，之后的行为取决于达妙固件的通讯超时设置（未知）。

**修复**：`src/tool/grippers/src/dm_gripper_py` 按上表重建了 `dm_motor_test`，接口不变，可直接替换原二进制。改动如下：
- 加反馈超时 `feedback_timeout_sec`（默认 0.5 s，自选）。超时或从未收到反馈时，不发布反馈，`_err` 发 `[-1]`。
- 丢弃 NaN 和 Inf 输入。
- 标定结果不可用时保留配置值。

只在 x86 + vcan 上验证过，未上机。详见 [`docs/fixes/README.md`](../fixes/README.md)。

### 4.3 ZY 夹爪 `omni_gripper_motor_node`（二进制 `zy_gripper_node`）

同样在进程内直接用 SocketCAN（`zy_channel_open` `0x4de40`，按 ID 精确过滤），默认 vcan0 / vcan1，direct 配置为 can0 / can1、50 Hz。（观察）

指令帧（`zy_channel_send` `0x4e014`），CAN ID = 电机 ID（左 8、右 9），8 字节，各值先钳到 0–1 再乘 255：

| 字节 | 0 | 1 | 2 | 3 | 4 | 5 | 6–7 |
|---|---|---|---|---|---|---|---|
| 内容 | 0 | 位置 = `(1 − target) × 255` | 速度 = `vel_cmd / 100` | 力 = `current_limit / 10000` | 加速度 `/100` | 减速度 `/100` | 0 |

位置字节方向与输入相反：输入 0（松开）→ 255，输入 1（按下）→ 0。字节 2、3 谁是速度谁是力，厂家文档自相矛盾，代码按速度在前。（观察）

反馈帧（`zy_channel_receive` `0x4e1b4`）：同一 CAN ID，DLC ≥ 5，`[故障码, 状态, 位置, 速度, 力]`。`gripper_feedback_*` 发 `[位置, 速度, 力, 0, 0]`（原始字节 / 255），`_err` 发故障码，`gripper_state_*` 发状态。控制 1000 Hz、反馈 200 Hz（`control_cycle` `0x46c10`，先发后收，每次最多读 32 帧）。（观察）

- `reset_grippers`：先发力 0，再以满力保持在当前测量位置。
- `auto_calibrate`：关、开各 0.5 s，用测到的位置覆盖 min / max。

风险（推断）：

- **启动时可能短暂闭合**：启动阶段先发约 0.2 s 位置字节为 0 的指令，0 正好代表闭合。
- 没有指令超时，也没有反馈过期检测。
- NaN 输入会变成位置字节 0，即闭合。

**修复**：`src/tool/grippers/src/zy_gripper_py` 重建了 `zy_gripper_node`，接口不变。改动如下：
- 启动帧改发初始目标，默认是张开（位置字节 255）。
- 加反馈超时，行为同 DM。
- 丢弃 NaN 和 Inf 输入。
- `auto_flip` 日志的方向改为和实际动作一致。

只在 x86 + vcan 上验证过，未上机。

`zy_gripper_auto_test` 只向 `/tj/control/gripperValueL/R` 交替发布 0 / 1（间隔 `flip_interval`，默认 2 s、最小 0.05 s），不碰 CAN。（观察）

### 4.4 XHAND（`xhand_node`、`xhand_probe`、`vendor/libxhand_control.so`）

- 连接：串口必须用 `/dev/serial/by-id/...` 路径，波特率固定 3000000；打开后加 `flock` 独占锁和 `TIOCEXCL`；身份校验要求总线上只有一只手，且 ID、左右、序列号都和配置一致。（观察）
- 用到的 SDK 接口：`open_serial`、`list_hands_id`、`get_hand_type`、`get_serial_number`、`get_sdk_version`、`read_state`、`send_command`、`close_device`。（观察）
- 每只手 12 个关节，每关节指令 `{id, kp, ki, kd, 位置(rad), tor_max, mode}`，共 24 字节。正常控制 `mode=3`（推断为位置模式）；`release_passive` 发全 0（`mode=0`，推断为卸力）。（观察 + 推断）
- 订阅 `/tj/control/gripperValueL/R`（深度 1，best_effort），默认 20 Hz（允许 1–30 Hz），按标量映射到抓握姿态，拇指用分段曲线（常量 0.2 / 0.12 / 2.2）；只接受第一个发布者（按 GID 锁定指令来源）。（观察，与包内 `XHAND.md` 一致）
- 发布 `info/xhand_joint_states_L/R`（`JointState`）、`info/xhand_current_ma_L/R`（电流 mA）、`~/status`（JSON）；服务 `~/set_enabled`、`~/release_passive`。（观察）
- `xhand_probe` 只做身份查询，输出一行 `APEX_XHAND_DISCOVERY {port, hand_id, side, serial_number, sdk_version}`，不发控制命令。（观察）
- 厂家库有串口和 EtherCAT（SOEM）两套后端，节点只用串口。串口帧：`55 AA | 源 0xFE | 目标 ID | 命令字 | 长度 u16 LE | 载荷 | CRC16`，CRC-16/XMODEM（多项式 0x1021，初值 0），低字节在前。命令字和载荷没有逐个追。（观察）

**外网访问（需要现场确认）**：`libxhand_control.so` 里有 `curl_easy_*`、`http://ifconfig.me`、`roboteraapi.com`、`ip route | grep default | awk '{print $3}'`，并会写 `~/.xhand/xhand_sdk_error`、`~/.xhand/xhand_sdk_use_logs`、`/tmp/xhand_sdk_error_info.log`（观察，已用 `strings` 复核）。按直接调用链，这些只从 `read_parameters` 进入，而 `xhand_node` 和 `xhand_probe` 都不导入它，所以推断常规运行不会联网；经虚函数或线程间接触发的可能没有完全排除。Tool 容器用 `--network host` 运行，机器人有默认路由时就能连外网。要求离线的现场建议在防火墙上屏蔽这两个域名。

**缓解措施**：`docs/fixes/tool/tool_runtime-xhand_offline.patch` 会在 xhand 容器的 `docker run` 命令里加 `--add-host`，把 `ifconfig.me`、`roboteraapi.com` 解析到 127.0.0.1。本机已验证 Docker 在 `--network host --read-only` 下接受该参数。这个办法拦不住直接按 IP 的连接，严格离线仍需防火墙。

### 4.5 一代 Wuji `wujihand_driver_node`（`libwujihandcpp.so` 1.5.1）

**它不实现统一夹爪接口**：二进制里没有 `gripperValue`、`gripper_feedback`、`reset_grippers`、`footkey2` 字符串（观察，已复核）。它接收 20 个关节位置（rad）的 `sensor_msgs/JointState`。Core 里只有回放节点发布 `hand_*/joint_commands_playback`，录制节点录制 `/hand_left|right/joint_commands`；实时的 `joint_commands` 不由 Core 发布，推断来自外部手套重定向程序。这和配置契约中只有 `wuji` / `wujihand` 的 `requires_glove = true` 相符。

| 项 | 内容（观察） |
|---|---|
| 节点 | launch 按 USB 序列号各起一个 `wujihand_driver_<serial>`，命名空间 `/tj`；任一节点退出整个 launch 关闭 |
| 参数（构造函数 `0x287c0`） | `serial_number`（""）、`publish_rate`（1000）、`filter_cutoff_freq`（10）、`diagnostics_rate`（10）、`home_duration_sec`（2.0）、三个门控 / 回零话题名、左右各 20 个 home 位置；连接后回写 `handedness`、`firmware_version` 和关节上下限数组 |
| 话题（全局，不在 `/tj` 下） | 发布 `/hand_<left\|right>/joint_states`（SensorDataQoS）、`hand_diagnostics`（QoS 10）；订阅 `joint_commands`、`joint_commands_playback` |
| 门控 | `/tj/control/footkey`、`/tj/playback_key`（`Bool`），`/tj/info/go_home_status`（JSON 字符串） |
| 服务 | `set_enabled`、`reset_error`（按手指 / 关节编号，255 表示全部） |
| 定时器 | 状态 1 ms；诊断 100 ms（后台线程读取） |
| USB | `Hand(serial, -1, 0x0483, 0)`：只限定 VID，按序列号选设备；launch 侧筛选 `0483:2000`；每侧用 `/tmp/apex_wuji_<side>.lock` 防止重复驱动 |
| 控制 | `realtime_controller<true>(LowPass{filter_cutoff_freq})`，PDO 下发位置；固件支持时滤波放到固件，否则主机侧低通；SDO 超时 500 ms |
| 连接流程 | 读左右手 → 以实测位置为初始目标 → 使能 20 个关节；断开时失能 |

- 指令按顺序或按名字（`finger1_joint1` / `left_finger1_joint1`）匹配。**驱动不按关节限位钳位**；限位（每指 joint1 ±0.5，其余 0–1.57）只作为参数发布。（观察）
- 只有踩下脚踏（或回放键按下）且不在回零时才接受指令；失去门控时保持实测位置。（观察）
- 机械臂回零状态变为 `running` 时，平滑插值到 home 位置；完成后要“松开再踩下”脚踏才恢复实时控制（日志：“home target sent (arrival not verified)”）。（观察）
- `libwujihandcpp.so`：依赖 libusb，接口 1，批量端点 0x01（发）/ 0x81（收，512 字节）；CANopen 风格 SDO + PDO，关节对象地址 `0x2000 + 0x800 × 手指 + 0x100 × 关节`，手级对象如 `Handedness` 位于 `0x5090:00`。（观察）
- `wujihand_msgs`：消息 `HandDiagnostics`，服务 `SetEnabled`、`ResetError`。（观察）

未知：`ControlMode` 取值 5 / 6 / 9 的含义、`PdoInterval` 单位、固件版本阈值、USB 帧头、ErrorCode 位与故障文字的对应、运行中 USB 掉线后的行为。

---

## 5. 未知与未做

- vcan0 / vcan1 的另一端如何连到真实末端（4.1）。
- 达妙固件的通讯超时设置；ZY 启动瞬间是否真的会闭合（需要上机观察；重建版已改为启动时发张开帧）。
- 重建的 DM、ZY 驱动和原版在真实硬件上的逐帧一致性（只在 vcan 上比对过）。
- XHAND 串口命令字和载荷；SDK 联网代码能否被间接触发。
- 一代 Wuji 的上述未知项；实时 `joint_commands` 的实际发布者。
- `zy_rs485_node` 只反编译了帧收发函数（主文档 11.3）。
