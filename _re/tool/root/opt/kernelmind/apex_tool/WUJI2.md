# ApexTool 1.0.7.86dex：Wuji 二代手直连使用说明

本版本基于已完成实机测试的 Wuji 二代手原始控制代码进行集成。
客户交付与操作流程请阅读 [Wuji 二代手客户使用说明](WUJI2_CUSTOMER_1.0.7.86dex.md)。

## 1. 本版范围

- 基于 1.0.7.85dex，保留 DM、智元、一代 Wuji；新增 `direct + wuji2`。
- Wuji 二代手通过以太网连接 Orin/天准，使用 Wuji SDK，不走机器人末端板、vCAN、MarvinSDK 或 GentoSDK。
- 支持左手、右手、双手；默认 `both`，只发现一只时运行已连接侧。左右按设备 handedness 识别，不按发现顺序分配。
- 包含二代手驱动、ROS 指令/反馈、触觉解码、Home 配置和运行依赖。不包含手套采集、骨架重定向、F7 监听和前端换档改造。
- 本版二代手适配层是 Python，厂商 SDK 内含原生库；原 DM/ZY/一代 Wuji C/C++ 驱动不变。不能称二代手已做 C++ 重写。
- 平台：ARM64 Ubuntu 22.04、ROS 2 Humble、系统 Python 3.10。不支持拿本包安装到 x86、Windows 或 Jazzy。

安装不自动启动 Tool。启动二代手节点只发现设备并接收数据，不自动清故障、设置电机参数、上使能、回零或发送目标。若硬件已被其他程序使能，本节点启动不等于已将其下使能。

## 2. 安装

使用完整包 `gento-apex-tool_1.0.7.86dex_humble_arm64_wuji_bundle.tar.gz`。不要只拷贝 DEB 后期待联网补齐全部依赖。

前提：目标机已安装可用的 Apex 与 ROS 2 Humble。完整包携带一代 `wujihandcpp`、二代固定 SDK wheel，以及 Python venv/rclpy 等运行依赖及其下载时的依赖闭包；不是操作系统或完整遥操系统安装镜像。

```bash
tar -xzf gento-apex-tool_1.0.7.86dex_humble_arm64_wuji_bundle.tar.gz
cd gento-apex-tool_1.0.7.86dex_humble_arm64_wuji_bundle
bash install.sh --check
```

`--check` 校验 SHA256，并仅用包内临时 APT 源模拟安装。确认没有非预期的软件变更后：

```bash
bash install.sh
```

菜单先选择 `Direct host`，再选 `4) Wuji2 (Ethernet, no glove)`。脚本不执行全系统升级或自动移除。若本机已有更新且不兼容的依赖，模拟安装可能失败，应先核对系统，不强行降级。

安装位置：

| 内容 | 位置 |
| --- | --- |
| 通信/末端类型 | `/etc/apex/apex.env` |
| 二代手配置 | `/opt/kernelmind/apex_tool/install/share/apex_tool/config/wuji2.yaml` |
| Home 参考位 | 同目录 `wuji2_home_pose.json` |
| 二代 SDK 独立环境 | `/opt/kernelmind/apex_tool/wuji2_venv` |
| 离线 SDK wheel 与安装脚本 | `/opt/kernelmind/apex_tool/wuji2_runtime` |
| 本说明 | `/opt/kernelmind/apex_tool/WUJI2.md` |

固定 `wuji-sdk==2026.8.3`，CPython 3.10 / manylinux_2_34_aarch64。安装时在独立 venv 中使用带 SHA256 的离线 wheel，不改系统或 Conda 的 SDK。ROS 和 YAML 仍使用系统依赖。即使选择其他末端，完整 dex 包也准备好二代 SDK，方便后续切换。

## 3. 配置

`apex.env` 这两个值决定选择：

```ini
APEX_TOOL_TRANSPORT=direct
APEX_TOOL_TYPE=wuji2
```

修改现有两行，不要覆盖整个文件。原有组合：`bridge + dm/zy/none`；`direct + dm/zy/wuji/wuji2`。`wuji` 是一代 USB，`wuji2` 是二代以太网，不能混用。

`wuji2.yaml` 是独立驱动配置，不加 `ros__parameters`，修改后需重启 Tool 才生效：

| 字段 | 默认值 | 说明 |
| --- | --- | --- |
| `side` | `both` | `left`、`right`、`both` |
| `left_serial_number` | 空字符串 | 自动识别左手；多只同侧设备时必须指定 SN |
| `right_serial_number` | 空字符串 | 自动识别右手；只填写左侧 SN 不影响右侧自动识别 |
| `home_pose_file` | `wuji2_home_pose.json` | 相对本 YAML 或绝对路径 |
| `state_rate_hz` | `50.0` | 接收/反馈轮询预算，允许 1～200 Hz，不是实测保证 |
| `kp` / `kd` | `5.0` / `0.15` | 显式使能时设置的 MIT 参数；范围分别 0～5、0～0.15 |
| `effort_limit` | `1.5` | SDK 电机 effort 限制，范围 0.01～1.5；不是指尖夹持力 |
| `position_ema` | `0.35` | 目标位置滤波系数，0.01～1；不等于速度/加速度限位 |
| `command_timeout_sec` | `0.5` | 模式 1/3/4 开始接收有效目标后，超时锁定保持；0.1～5 秒 |
| `feedback_timeout_sec` | `0.5` | 完整关节反馈超时后请求下使能；0.1～5 秒 |
| `enable_tactile` | `true` | 接收设备实际提供的触觉数据，不自动校准触觉 |

默认双方共用原项目的 20 个 Home 角度，保留原文件的设备类型、采集 SN 与时间信息。首次回零或更换设备时，须核对姿态与当前左右手关节定义、机械限位及安装空间是否匹配。文件缺失、单位不是 `rad`、不是恰好 20 个有限数值时禁用 Home，不使用零数组替代。

同侧多设备存在歧义时拒绝启动；未发现任意所选手时退出。当前仅启动时发现设备，没有热插拔自动重连/重新使能。

## 4. 网络与启动

先确保手与主机网卡的 IP/掩码可互通、网线连接正确、SDK发现报文未被防火墙或代理拦截。原项目使用过左 `192.168.10.110` / 右 `192.168.10.111`，只是该现场地址，不是本包自动设置或所有设备的固定值。

不要运行机械臂启动、回零或整套系统重启脚本来测试本驱动。二代手直连不需要启动 Robot 服务或头显。确认现场安全后，单独启动 Tool：

```bash
sudo systemctl start apex-tool.service
journalctl -u apex-tool.service -n 60 --no-pager
```

切换配置前停止 Tool、确认原末端处于安全状态，修改后再单独启动。不要同时运行原 Orin 二代手驱动、旧手套 SDK 直驱和本节点，否则会争用设备。

## 5. 接口

所有接口属于 `/tj`。只有实际连接的手才创建对应接口。下表以左手为例，右手把 `left` 换成 `right`：

| 名称 | 类型 | 方向/作用 |
| --- | --- | --- |
| `/tj/control/footkey2` | `std_msgs/msg/Int32` | 输入，左右手共享模式 0～4；不是 Bool 版 footkey |
| `/tj/hand_left2/set_enabled` | `std_srvs/srv/SetBool` | 显式申请上/下使能，只影响左手 |
| `/tj/hand_left2/enabled` | `std_msgs/msg/Bool` | 驱动已确认并持有的使能状态；不是独立安全传感器 |
| `/tj/hand_left2/joint_commands` | `sensor_msgs/msg/JointState` | 模式 1 输入 |
| `/tj/hand_left_cmd` | `sensor_msgs/msg/JointState` | 模式 1 兼容输入，与上一接口二选一使用 |
| `/tj/hand_left_user` | `sensor_msgs/msg/JointState` | 模式 3 输入 |
| `/tj/hand_left_replay` | `sensor_msgs/msg/JointState` | 模式 4 输入 |
| `/tj/hand_left2/joint_states` | `sensor_msgs/msg/JointState` | 输出，20 关节 position/velocity/effort |
| `/tj/hand_left2/tactile` | `std_msgs/msg/Float32MultiArray` | 输出，5 指 × 6 项汇总，设备有触觉时创建 |
| `/tj/hand_left2/tactile/thumb` | `std_msgs/msg/Float32MultiArray` | 输出，每触点 fx/fy/fz；另有 index/middle/ring/pinky |

位置指令严格为 20 个有限数值，顺序 `thumb,index,middle,ring,pinky`，每指 4 关节，单位 rad。`name` 留空，或依次 `j0`～`j19`；不会根据名字自动重排。`velocity` / `effort` 输入不作为目标使用。驱动不内置未经确认的二代关节角度限位，用户必须遵守硬件限位、采用连续低速轨迹；EMA 不是运动安全保证。

关节反馈只发布本次收到的完整、有限、无重复 ID 的 20 关节帧，不把不完整数据补零或无新数据重复发布。`effort` 保留 SDK 字段语义，不能未经厂商确认就当作指尖力或 N·m。

触觉汇总顺序：每指 `[fx, fy, fz, temperature, contacts, max_force]`；接触计数阈值沿用原例程 0.2，力/温度单位及标定以该设备格式说明为准。当前周期缺失的手指字段为 NaN，不伪造零接触。全部无数据则不发汇总；分指数据与汇总没有统一硬件时间戳，不能声称严格同步。

## 6. 模式与安全门控

| 模式 | 作用 |
| --- | --- |
| 0 | 待机。未使能不发目标；已使能保持最近实际发出的滤波目标，不等于下使能 |
| 1 | 接收遥操 joint_commands / *_cmd；本包不提供手套输入源 |
| 2 | 发送 Home 目标，仅已显式使能且未锁定的手可执行 |
| 3 | 接收 *_user 自定义目标 |
| 4 | 接收 *_replay 回放目标；本包不自带录制/回放播放器 |

目前不自动监听前端 Hold/Go Home，也不提供或调用全局 `/tj/control/go_home`。换档前端后续再适配；当前开发者通过 Int32 Topic 切换。**换档本身不会上使能**。

使能操作先要求模式 0、完整新鲜反馈；以当前位置初始化目标，发送使能后异步检查 20 关节诊断。服务返回 `success=true` 仅表示请求已受理，须等对应 `enabled=true`；5 秒未全部确认则请求下使能。等待期间不阻塞另一只手的接收计时器。

有效目标流开始后，模式 1/3/4 超时会锁定保持，迟来的消息不会自动恢复控制；需模式 0、显式下使能再上使能。反馈超时请求下使能，数据恢复也不会自动重新使能。断电、断网或 SDK 阻塞时软件不能保证物理下使能成功，必须依赖现场急停和硬件保护；这些监测不是安全认证系统。

## 7. 查看数据与显式操作

只读查看，不会下发动作：

```bash
source /etc/apex/apex_ros_env.sh
source /opt/kernelmind/apex_tool/install/setup.bash
ros2 topic echo /tj/hand_left2/joint_states --qos-reliability best_effort
```

另一个终端查看频率：

```bash
source /etc/apex/apex_ros_env.sh
ros2 topic hz /tj/hand_left2/joint_states
```

以下操作可能使手产生力或运动。仅在已确认现场安全、手部测试获授权、没有其他控制源时执行；不包含任何机械臂指令。

```bash
# 先选待机，再只申请左手使能。
ros2 topic pub --once /tj/control/footkey2 std_msgs/msg/Int32 '{data: 0}'
ros2 service call /tj/hand_left2/set_enabled std_srvs/srv/SetBool '{data: true}'
ros2 topic echo /tj/hand_left2/enabled
```

确认 `enabled=true` 后停止 echo。外部开发程序准备好连续有效目标流后选择模式 3：

```bash
ros2 topic pub --once /tj/control/footkey2 std_msgs/msg/Int32 '{data: 3}'
```

发送目标到 `/tj/hand_left_user`。此处不提供未经实机核对的任意握拳数组。只有确认原 Home 位适用于当前硬件、空间无碰撞后，才可将模式切到 2 测试回零；它会作用于当前所有已使能的二代手。

停止左手并停止驱动：

```bash
ros2 topic pub --once /tj/control/footkey2 std_msgs/msg/Int32 '{data: 0}'
ros2 service call /tj/hand_left2/set_enabled std_srvs/srv/SetBool '{data: false}'
sudo systemctl stop apex-tool.service
```

右手同理。模式 0 是保持，不是紧急停止。节点正常退出会尝试给本节点已使能/正在使能的手下使能；强制杀进程或通信故障不能保证完成。

## 8. 故障定位与回退

- 没有手：核对 IP/网卡、供电、SDK 是否发现设备、SN 与左右属性；未接侧不应被当作两侧都失败。
- 有反馈但不能动：查看模式、对应 `enabled`、超时锁定日志；只发布角度或只换模式不会使能。
- 上使能失败：查看是否得到完整 20 关节状态、诊断确认与错误日志，不绕过检查。
- 没有触觉：可能未装传感器、设备未上报或格式不支持。关节位置可用不等于触觉已可用。
- Home 不可用：核对 JSON 路径、rad/20 数值及日志，不改成全零绕过校验。
- SDK 导入失败：检查完整包安装结果和固定 ARM64/Python3.10 标签，不向系统 pip/Conda 混装版本。

先停止二代手、确认物理安全，再恢复已备份的 `apex.env` 和旧配置；需要退包时使用已保留的 85dex 完整包明确执行版本回退。不要删除整个 `/opt/kernelmind`。本轮构建不会自动替换现场旧包。

## 9. 构建与验证边界

源码位于 `dexhand` 工作树。先下载固定 wheel，再在 ARM64 Ubuntu22.04/Humble 获取离线运行依赖：

```bash
bash debian/wuji2/download_wheels.sh
bash debian/wuji2/download_runtime_debs.sh
WUJI_SDK_DEB=/path/to/wujihandcpp-1.5.1-arm64.deb bash debian/build_arm64_deb.sh
```

构建脚本校验 SDK wheel 的固定哈希、运行测试、构建 ROS 模块、生成 DEB 和完整离线包；缺离线依赖会失败。原始二代手控制代码的实机测试已由项目同事完成；本包的构建与自动化检查另见 `TEST_RECORD_1.0.7.86dex.md`。现场使用仍需按当前设备配置核对接线、反馈、使能状态和 Home 姿态。
