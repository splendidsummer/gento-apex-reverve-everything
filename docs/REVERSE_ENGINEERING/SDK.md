# SDK 层 `libGentoSDK.so`

日期：2026-11-10。本节从 [REVERSE_ENGINEERING.md](REVERSE_ENGINEERING.md) 抽出。结论来自静态分析，没有在控制器上抓包。证据类型：观察、推断、未知。

端口、帧格式和时序见 [COMM_PROTOCOL.md](COMM_PROTOCOL.md)。指令码、实时信号和运维操作码的字段表见 [CONTROLLER.md](CONTROLLER.md)。

---

## 1. 文件与作用

**文件**：`libGentoSDK.so`，arm64，未 strip。`sdk-manifest.json` 声明版本 `4.7.1`、ABI `4.7`、SHA-256 `3a60f8f8…aad256`。（观察）

| 场景 | 路径 |
|---|---|
| 机器人主机 | `/opt/kernelmind/apex/releases/1.1.7.4/sdk/lib/libGentoSDK.so` |
| 本仓库快照 | `packages/kernelmind/apex/releases/1.1.7.4/sdk/lib/libGentoSDK.so` |
| 本仓库拆包 | `_re/core/root/opt/kernelmind/apex/releases/1.1.7.4/sdk/lib/libGentoSDK.so` |
| 容器内 | `/opt/kernelmind/apex/sdk/lib/libGentoSDK.so` |

**作用**：它是 Gento 机器人的底层 SDK 库，版本 4.7.1。它提供 `FX_L1_*` 系列接口，通过 UDP 3720–3727 与机器人控制器 `6.6.7.190` 通信，下发关节指令并读回 1 kHz 的实时状态。整个 Core 里只有 `marvin_robot_node` 加载它，其他节点只发 ROS 话题（[REVERSE_ENGINEERING.md 第 5 节](REVERSE_ENGINEERING.md)）。Camera 和 Tool 的二进制都不链接它。（观察）

**机器人控制器 `6.6.7.190`**：机器人本体上的实时运动控制器，与运行 Core 的主机是两台设备。从 SDK 的接口和数据结构看，它负责（观察）：

- 接收关节位置 / PD / 力矩 / MIT 指令，在本地闭环驱动左右臂、头、躯干、升降的电机；
- 以 1 kHz 回报实时状态（关节反馈、IMU、帧序号），慢速组回报温度、参数和轨迹状态；
- 管理部件状态（空闲、位置、PD、协作释放、急停）、伺服错误码、软限位、抱闸；
- 通过 EtherCAT 管理伺服从站（SDO 读写），并透传末端 CANFD / RS485 和灵巧手数据；
- 保存机型参数（`R.BASIC.Name`、各部件自由度），处理固件升级、重启、IP、SN 等运维操作；
- 同一时刻只允许一个客户端取得控制权（3720 握手，被占用时返回 `-22`）。

**运行时加载**（观察，来自 `install/apex_backend/share/apex_backend/docker/` 下的脚本）：

1. Runtime 1.0.4 镜像本身不带 SDK。`build_runtime_image.sh` 在 SDK-free 模式下会检查镜像中不存在 `/usr/local/lib/libGentoSDK.so`。
2. `install_stack.sh` 启动容器时，把发布目录里的 `sdk/` 以只读方式挂载到容器内的 `/opt/kernelmind/apex/sdk`：`--mount "type=bind,source=${RELEASE_DIR}/sdk,target=/opt/kernelmind/apex/sdk,readonly"`。
3. `runtime-entrypoint.sh` 调 `sdk_payload.py` 校验：manifest 的版本 / ABI / 归属为 `4.7.1` / `4.7` / `core`；`sdk/` 下只有库和 manifest 两个文件；库的 SHA-256 与 manifest 一致；用 `ctypes` 加载后 `FX_L1_System_GetSDKVersion()` 返回 `0x40701`，且 `FX_L1_System_Link`、`FX_L1_Runtime_SetJointPosCmd`、`FX_L1_Config_SetInterferenceEnable/Disable` 存在。任一项不满足就拒绝启动。
4. 校验通过后设置 `GENTO_SDK_ROOT=/opt/kernelmind/apex/sdk` 和 `LD_LIBRARY_PATH=/opt/kernelmind/apex/sdk/lib:...`。`marvin_robot_node` 的 RUNPATH 是 `/usr/local/lib`，但容器里该位置没有 SDK，实际靠 `LD_LIBRARY_PATH` 找到发布目录这一份。

因此 SDK 跟随 Core release：`current` 指向哪个 release，容器挂载的就是哪个 release 的 SDK。Tool 的 `libexec/tool_runtime.py` 对同一个 `release/sdk` 做相同的完整性检查，但不加载它。独立 SDK 包装到主机 `/usr/local/lib`，并附带头文件，不参与 1.1.7.4 的运行时加载（推断：用于开发编译）。

---

## 2. 版本与头文件

两份库文件哈希相同（观察）：Core 1.1.7.4 内置的和独立 SDK 包里的。

4.7.1 库导出 137 个 `FX_L1_*` 符号，其中 `FX_L1_MUTEX` 是数据符号；头文件声明 136 个 `FX_L1_*` 函数，与导出函数一一对应。（观察）

---

## 3. 与控制器的连接流程

**依据**：REA + Ghidra 反编译 `libGentoSDK.so` 的 `FX_L1_System_Link`（`0x135510`）、`RobotCtrl::Link`（`0x1220b0`）、`CMarvNetAgent::OnLinkTo`（`0x12ac90`）、`OnRequestCtrl`（`0x12b0a4`）、`OnSendBeat`（`0x12b170`）。地址按 Ghidra 计（基址 `0x100000`）。（观察）

`FX_L1_System_Link(ip1, ip2, ip3, ip4, log_level)` 的步骤：

1. 拒绝全 0、全 255、首字节为 127 的 IP，返回 `-5`。
2. `RobotCtrl::RequestControl`（`0x122004`）在 **UDP 3720** 上发送 6 字节 `FXASK\0` 请求控制权，最多等 200 ms。应答为 7 字节：`FXACK\0` 后跟 1 字节结果，`1` 表示获准。网络不通返回 `-2`；其他客户端已占用返回 `-22`。
3. `RobotCtrl::Link`（`0x1220b0`）再建立 7 个连接，端口 **3721–3727**。每个连接对应一个 `CMarvNetAgent`，内含两个套接字：接收套接字 `bind` 本地同号端口（非阻塞，开 `SO_REUSEADDR` 和 `SO_REUSEPORT`），发送套接字发往控制器的同号端口。之后启动 1 ms 周期定时器 `CallBackFunc`，每次依次调用 `DoBeat`、`DoSend`、`DoRecv`。端口被占用时返回 `-2`，但报错文本只写了 “3721/3722/3723/3724”，和实际端口数对不上。
4. 1000 ms 内无响应返回 `-3`；SDK 版本不被控制器接受返回 `-4`。
5. 读取控制器参数 `R.BASIC.Name` 识别机型：

| `R.BASIC.Name` | `FX_ROBOT_TYPE` |
|---|---|
| `MarvinPro` | 1 |
| `GentoSkye` | 2 |
| `GentoLuna` | 3 |
| 其他 | 断开，返回 `-20` |

6. 再读取 `R.BASIC.SubName` 和各部件自由度：`R.A0.BASIC.Dof`、`R.A1.BASIC.Dof`、`R.H.BASIC.Dof`、`R.B.BASIC.Dof`、`R.L.BASIC.Dof`（左臂、右臂、头、躯干、升降）。

心跳报文是 6 字节 `FXBEAT`，由 `DoBeat`（`0x1230b0`）在 3720 上每 200 ms 发一次。（观察）

---

## 4. 8 个 UDP 端口的分工

**依据**：`Link` 中各 `CMarvNetAgent` 的对象偏移与端口号；`DoRecv`（`0x122d04`）、`DoSend`（`0x123140`）、`Arm0_Terminal_SetData`（`0x122a80`）、`Arm0_Hand_SetData`（`0x122c20`）、`OnGetSystemMsg`（`0x122680`）的反编译；成员名取自 SDK 头文件 `L0Control/RobotCtrl.h`。结构体大小用头文件编译实测：`ROBOT_RT` 1108、`ROBOT_SG` 952、`HAND_IN` 512、`HAND_OUT` 516、`DDSS` 272 字节。（观察）

| 端口 | 成员 | 方向 | 包长 | 内容 |
|---|---|---|---|---|
| 3720 | `m_Comm_NA` | 双向 | 6 / 7 | 控制权握手 `FXASK` / `FXACK`，心跳 `FXBEAT`（5 Hz） |
| 3721 | `m_RT_NA` | 收 | 1110 | 2 字节头 + `ROBOT_RT`（1 kHz 实时状态：帧序号、IMU、头/双臂/躯干/升降的状态与反馈、用户反馈通道） |
| 3721 | `m_RT_NA` | 发 | ≤ 1450 | 指令帧（见下） |
| 3722 | `m_SG_NA` | 收 | 954 | 2 字节头 + `ROBOT_SG`（慢速组：各部件参数回读、温度、轨迹状态，以及运维操作 `OP_SET` 的应答） |
| 3723 | `m_Flange_NA0` | 双向 | 272 | 左臂末端透传 `DDSS`：`m_CH`、`m_SUB_CH`（1 = CANFD，2/3 = 两路 RS485）、`m_Serial`（1 到 1000000 循环）、`m_Size`（1–256）、`m_Data[256]` |
| 3724 | `m_Flange_NA1` | 双向 | 272 | 右臂末端透传，格式同上 |
| 3725 | `m_Msg_NA` | 收 | 不定长 | 控制器系统消息文本，进入环形缓冲区，由 `FX_L0_GetSystemMsg` 读取 |
| 3726 | `m_Hand0_NA` | 双向 | 发 514 / 收 518 | 左灵巧手：发 `"FC"` + `HAND_IN`（512 字节）；收 `"FD"` + `HAND_OUT`（帧序号 + 512 字节） |
| 3727 | `m_Hand1_NA` | 双向 | 同上 | 右灵巧手 |

3721 指令帧由 `DoSend` 每 1 ms 组装一次：从 8 个发送队列（`m_RuntimeACB[8]`）里依次取出待发指令拼进一帧（观察）：

```text
'F' 'a' | 长度 u16（= 总长 - 6） | 校验和 u8 | 子指令数 u8 | 子指令...
```

校验和是从“子指令数”字节到帧尾所有字节的 8 位累加和；整帧不超过 1450 字节，放不下的指令留到下一周期。

链路存活：每收到一个合法 `ROBOT_RT` 包，计数器重置为 100，`DoRecv` 每周期减 1，减到 0 即判定断链，也就是 **100 ms 内收不到实时帧就算断开**。末端透传和系统消息先进 SDK 内部的环形缓冲区，头文件注释提醒：用户不读取时缓冲区写满，新数据会被丢弃。（观察）

头文件中的灵巧手类型 `FXHandType`：0 未使用、1 `TJDH_6`、2 `TJDH_21`、3 `DEXBOT`、4 `STARERA`。（观察）

---

## 5. UDP 指令与运维操作码

`L0Control/UdpCommon.h` 直接给出了编号表。（观察）

`UdpInsType`（实时/设置指令），每个部件一段：

| 部件 | 编号段 | 内容 |
|---|---|---|
| 左臂 ARM0 | 0–19 | 状态、关节位置/力矩、力/力矩方向、速度/加速度比、关节/笛卡尔/PD/工具 K、D、阻抗类型、拖动类型、参考姿态、PD 序号、打标 |
| 右臂 ARM1 | 30–49 | 同上 |
| 头 HEAD | 60–64 | 状态、位置、速度/加速度比、打标 |
| 躯干 BODY | 90–98 | 状态、位置、控制类型、速度/加速度比、PD K/D、PD 序号、打标 |
| 升降 LIFT | 120–124 | 状态、位置、速度/加速度比、打标 |
| 系统 | 150–153 | 用户反馈类型 0–3 |
| 急停 | 200–204 | 各部件 `SP_Emcy` |
| 轨迹 | 210–225 | 各部件 Init/Set/Run/Stop Traj |
| MIT | 230–231 | 左右臂 `SP_CmdMIT` |
| 运维 | 254 | `UDP_OPERATION`，载荷为下表操作码 |

`OpInsType`（运维操作码，输入输出通过 `m_OpValueS[30]`、`m_OpValueI`、`m_OpValueF` 传递）：

| 段 | 内容 |
|---|---|
| 1–6 | 参数读写与保存（int32 / float / string） |
| 10–22 | 升级、重启、版本查询与校验、PD 周期、时间、IP（默认示例 `192.168.1.190`）、恢复镜像、SN |
| 23–34 | EtherCAT SDO 读写（编码：index 16b、subindex 8b、master_id 4b、slave_pos 4b） |
| 100–156 | 左臂：复位、软限位、抱闸、编码器清零/清错、传感器偏置、伺服错误码/固件版本、物理状态、手型 |
| 200–256 | 右臂：同上 |
| 300–355 | 头 |
| 400–455 | 躯干 |
| 500–554 | 升降 |

灵巧手数据为 512 字节透传块（`HAND_IN` / `HAND_OUT`，输出 1000 Hz，带帧序号）。

---

## 6. 独立 SDK 包 `gento-sdk_4.7.1_arm64_ubuntu22.04.deb`

日期：2026-11-11。静态分析（`dpkg-deb`、`nm -D`、`llvm-objdump-14`），没有在控制器上运行或抓包。拆包目录 [`src/sdk/`](../../src/sdk)（`root/` 是安装树，`control/` 是维护脚本）。`_re/sdk` 是指向这里的符号链接。

### 6.1 包信息（观察）

| 项 | 内容 |
|---|---|
| deb SHA-256 | `540004674c1fc95dd459ef5932a021489ef38829bfe8243d35aaeceed0883d1a` |
| 包名 / 版本 / 架构 | `gento-sdk` / `4.7.1` / `arm64` |
| Maintainer | `Gento <support@gento.local>` |
| 维护脚本 | `postinst`、`postrm` 只执行 `ldconfig` |

| 安装路径 | 内容 |
|---|---|
| `/usr/local/lib/libGentoSDK.so` | 675728 字节，SHA-256 `3a60f8f8…aad256`，与 Core 1.1.7.4 内置的那份相同 |
| `/usr/local/bin/gento-sdk-version` | 9600 字节（SHA-256 `8386a666…48aff`），源文件名 `gento_sdk_version.cpp`；调用 `FX_L1_System_GetSDKVersion` 后打印 `Gento SDK version: ...`，RUNPATH `/usr/local/lib` |
| `/usr/local/include/gentosdk/` | 37 个头文件，分目录 `FileClient`、`L1Robot`、`Kinematics`、`L0Control`、`ToolDynaIdent`、`Interf`、`Common`、`FXUtility` |

1.1.7.4 的运行时不加载这一份（容器只挂载 release 目录里的 `sdk/`，见第 1 节）。这个包的用途推断为：在主机上开发、编译调用 SDK 的程序。

### 6.2 导出接口分组（观察）

| 前缀 | 数量 | 说明 |
|---|---|---|
| `FX_L1_Config_*` | 24 | 参数与开关设置 |
| `FX_L1_Fbk_*` | 14 | 读反馈 |
| `FX_L1_Hand_*` | 3 | 灵巧手 |
| `FX_L1_Kinematics_*` | 25 | 运动学与规划，见 6.3 |
| `FX_L1_Param_*` | 5 | 控制器参数读写 |
| `FX_L1_Runtime_*` | 25 | 实时指令 |
| `FX_L1_State_*` | 16 | 部件状态 |
| `FX_L1_System_*` | 19 | 连接、版本、运维 |
| `FX_L1_Terminal_*` | 3 | 末端透传 |
| 其他 `FX_L1_*` | 3 | `Matrix2XYZABC`、`XYZABC2Matrix`，数据符号 `FX_L1_MUTEX` |
| `FX_L0_*` | — | 底层接口（`FX_L0_Arm0_*`、`FX_L0_Kinematics_*` 等） |
| `FX_Interf_*` | 14 | 干涉（碰撞）检测：`Create`、`Init`、`CalInterfDistance`、`GetCoM`、`GetMass`、`UpdateConvex` 等 |
| `FX_FileClient_*` | 2 | `SendFile`、`RecvFile`，见 6.4 |

另有约 689 个 C++ 符号（未 strip）。

### 6.3 运动学接口是纯本地计算（观察）

`FX_L1_Kinematics_*` 只是对 `FX_L0_Kinematics_*` 的薄封装。例如 `FX_L1_Kinematics_ForwardKinematics` 依次调用 `FX_L0_Kinematics_forward_kinematics`，失败时调 `_FX_ERR` 打日志；整个调用路径里没有任何网络调用。

| 类别 | 接口 |
|---|---|
| 实例 | `Create`、`Destroy`、`SetLogLevel` |
| 单臂初始化 | `InitSingleArm_ByIniConfig`、`InitSingleArm_ByInputParams` |
| 单臂运动学 | `ForwardKinematics`、`InverseKinematics`、`Jacobian`、`SetTool`、`RemoveTool` |
| 规划 | `PlanJointMove`、`PlanLinearMove`、`PlanLinearMoveKeepJoints`、`PlanLinearMove_MultiPoints_SetStart` / `SetNextPoints` / `GetPoints`、`ArmsSynchronousPlanning` |
| Luna 本体 | `LunaBodyInit_ByIniConfig` / `ByInputParams`、`LunaBodyForwardKinematics`、`LunaBodyInverseKinematics` |
| Skye 本体 | `SetSkyeBodyCondition`、`SkyeBodyForwardKinematics`、`SkyeBodyInverseKinematics`、`SkyeBodyInverseKinematicsWithRef` |

Core 和 Tool 的二进制都没有导入 `FX_L1_Kinematics_*`、`FX_Interf_*` 和 `FX_FileClient_*`（逐个检查了 `nm -D --undefined-only`）。Apex 只用到 SDK 的连接、实时指令、反馈和末端透传部分。

### 6.4 文件传输客户端（TCP 10240）

**依据**：头文件 `FileClient/FXFileClient.h`、`FileOP.h`、`Parser.h`；反汇编 `FX_FileClient_SendFile`（`0x2b860`）、`FX_FileClient_RecvFile`（`0x2b970`）、`CParser::CParser`（`0x2c5e0`）、`CParser::OnPack`（`0x2c670`）、`CParser::OnUnPack`（`0x2c880`）、`CTCPFileClient::OnSendFile`（`0x2d5d0`）。地址按 `llvm-objdump` 计（基址 0）。

```c
int FX_FileClient_SendFile(uint8 ip1, uint8 ip2, uint8 ip3, uint8 ip4, char* local_file, char* remote_file);
int FX_FileClient_RecvFile(uint8 ip1, uint8 ip2, uint8 ip3, uint8 ip4, char* local_file, char* remote_file);
```

流程（观察）：新建 `CTCPFileClient`，调用 `CTCPAgent::OnLinkTo(ip, 10240)`（端口来自 `mov x5, #10240`），再调用 `OnSendFile` 或 `OnRecvFile`，然后循环 `UninetSleep` 并检查 `OnCheckStateOK` / `OnCheckErrorTag`，最后 `OnQuit`。头文件说明返回 1 表示成功；反汇编里失败路径返回 `-2` 或 `-1`。

**TCP 帧**（观察，`CParser` 构造函数写入固定帧头模板，`OnPack` 填长度和尾部，`OnUnPack` 逐字节校验相同的常量）：

| 偏移 | 长度 | 内容 |
|---|---|---|
| 0 | 4 | `'I' 'N' 'S' 'D'` |
| 4 | 2 | `'A' '@'` |
| 6 | 1 | `len / 10000` |
| 7 | 1 | `(len % 10000) / 100` |
| 8 | 1 | `len % 100` |
| 9 | 1 | `'#'` |
| 10 | `len` | 载荷（`FileIns`） |
| 10 + `len` | 2 | `'E' 'D'` |

长度按百进制拆成 3 个字节，总帧长 `len + 12`。`OnPack` 拒绝超过约 81000 字节的载荷（头文件 `MAX_TCP_BUFSIZE` 81000）。

**载荷 `FileIns`**（观察，头文件，`#pragma pack(4)`）：`InsType`、`TotalBlockNum`、`CurrentBlockSerial`、`CellSize`、`ErrorCode`、`CellContent[80001]`、`unsigned char CRC`。单块最多 80000 字节（`MAX_FILE_CELL_SIZE`）。

| `InsType` | 含义 |
|---|---|
| 1 / 2 | 发送请求 / 应答 |
| 3 / 4 | 发送文件块 / 应答 |
| 5 / 6 | 获取请求 / 应答 |
| 7 / 8 | 获取文件块 / 应答 |
| 9 | 错误 |

未知：`CRC` 字段的算法（`CFileOp::OnSendFile` 里没有看到明显的校验循环）；控制器端 10240 服务能读写哪些路径。推断：这是给控制器传固件或配置文件用的通道，与第 5 节运维操作码中的“升级”配合使用。
