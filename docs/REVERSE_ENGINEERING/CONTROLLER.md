# 机器人控制器 `6.6.7.190`

日期：2026-11-10。编号和字段来自 SDK 4.7.1 头文件 `L0Control/UdpCommon.h`、`Common/FXCommon.h`、`L1Robot/SampleOffsetTable.h`；连接流程和包长来自 [SDK.md](SDK.md) 对 `libGentoSDK.so` 的静态分析。没有在控制器上抓包。

机器人控制器 `6.6.7.190` 是机器人本体上的实时运动控制器，与运行 Core 的主机是两台设备。从 SDK 的接口和数据结构看，它负责（观察）：

- 接收关节位置 / PD / 力矩 / MIT 指令，在本地闭环驱动左右臂、头、躯干、升降的电机；
- 以 1 kHz 回报实时状态（关节反馈、IMU、帧序号），慢速组回报温度、参数和轨迹状态；
- 管理部件状态（空闲、位置、PD、协作释放、急停）、伺服错误码、软限位、抱闸；
- 通过 EtherCAT 管理伺服从站（SDO 读写），并透传末端 CANFD / RS485 和灵巧手数据；
- 保存机型参数（`R.BASIC.Name`、各部件自由度），处理固件升级、重启、IP、SN 等运维操作；
- 同一时刻只允许一个客户端取得控制权（3720 握手，被占用时返回 `-22`）。

Core 侧只有 `marvin_robot_node` 加载 `libGentoSDK.so` 并和这台控制器通信。结构体里的数组长度是协议容量：臂 7、头 3、躯干 6、升降 2。实际上启用多少轴由控制器参数 `R.A0/A1/H/B/L.BASIC.Dof` 决定。

慢速组头文件注释写的是 500 Hz。链路超时按 1 kHz 的 `ROBOT_RT` 计算：100 ms 内收不到合法实时帧即判定断链。

---

## 1. UDP 接口

本地端口与控制器端口相同。每个连接两个套接字：接收套接字 `bind` 本地同号端口，发送套接字发往控制器同号端口。

| 端口 | SDK 成员 | 方向 | 包长（字节） | 载荷 |
|---|---|---|---|---|
| 3720 | `m_Comm_NA` | 双向 | 6 / 7 | 控制权 `FXASK` / `FXACK`，心跳 `FXBEAT`（5 Hz） |
| 3721 | `m_RT_NA` | 控制器 → 主机 | 1110 | 2 字节头 + `ROBOT_RT`（1108） |
| 3721 | `m_RT_NA` | 主机 → 控制器 | ≤ 1450 | 1 ms 指令帧 |
| 3722 | `m_SG_NA` | 控制器 → 主机 | 954 | 2 字节头 + `ROBOT_SG`（952） |
| 3723 | `m_Flange_NA0` | 双向 | 272 | 左臂末端 `DDSS` |
| 3724 | `m_Flange_NA1` | 双向 | 272 | 右臂末端 `DDSS` |
| 3725 | `m_Msg_NA` | 控制器 → 主机 | 不定长 | 系统消息文本 |
| 3726 | `m_Hand0_NA` | 主机 → 控制器 | 514 | `"FC"` + `HAND_IN`（512） |
| 3726 | `m_Hand0_NA` | 控制器 → 主机 | 518 | `"FD"` + `HAND_OUT`（4 + 512） |
| 3727 | `m_Hand1_NA` | 双向 | 同上 | 右灵巧手 |

`ROBOT_RT` 前面 2 字节包头的含义尚未确认。3720 上除主机发出的 `FXBEAT` 外，控制器是否回心跳包尚未确认。

### 1.1 3720 控制权与心跳

| 报文 | 长度 | 内容 | 时机 |
|---|---|---|---|
| `FXASK\0` | 6 | 请求控制权 | `FX_L1_System_Link`，最多等 200 ms |
| `FXACK\0` + 1 字节 | 7 | 结果字节 `1` 表示获准 | 控制器应答 |
| `FXBEAT` | 6 | 心跳 | 获准后每 200 ms，由 `DoBeat` 发出 |

| `FX_L1_System_Link` 返回值 | 含义 |
|---|---|
| `-2` | 网络不通，或后续端口被占用 |
| `-3` | 1000 ms 内无响应 |
| `-4` | 控制器不接受该 SDK 版本 |
| `-5` | IP 为全 0、全 255，或首字节为 127 |
| `-20` | `R.BASIC.Name` 不是已知机型 |
| `-22` | 已有其他客户端占用控制权 |

| `R.BASIC.Name` | `FX_ROBOT_TYPE` |
|---|---|
| `MarvinPro` | 1 |
| `GentoSkye` | 2 |
| `GentoLuna` | 3 |
| 其他 | 断开，返回 `-20` |

连上后再读 `R.BASIC.SubName`，以及 `R.A0.BASIC.Dof`、`R.A1.BASIC.Dof`、`R.H.BASIC.Dof`、`R.B.BASIC.Dof`、`R.L.BASIC.Dof`（左臂、右臂、头、躯干、升降）。

### 1.2 3721 指令帧

`DoSend` 每 1 ms 从 8 个发送队列 `m_RuntimeACB[8]` 取指令，拼成一帧：

```text
'F' 'a' | 长度 u16（= 总长 - 6） | 校验和 u8 | 子指令数 u8 | 子指令...
```

校验和是从“子指令数”到帧尾的 8 位累加和。整帧不超过 1450 字节，放不下的指令留到下一周期。

### 1.3 3723 / 3724 末端透传 `DDSS`

| 字段 | 类型 | 含义 |
|---|---|---|
| `m_CH` | int32 | 通道 |
| `m_SUB_CH` | int32 | 1 = CANFD，2 / 3 = 两路 RS485 |
| `m_Serial` | int32 | 序号，1 到 1000000 循环 |
| `m_Size` | int32 | 有效数据长度，1–256 |
| `m_Data[256]` | uint8 | 透传数据 |

### 1.4 3726 / 3727 灵巧手

| 结构 | 大小 | 字段 |
|---|---|---|
| `HAND_IN` | 512 | `data[512]`，主机发给控制器 |
| `HAND_OUT` | 516 | `m_FrameSerial`（int32，0–1000000 取模）+ `data[512]`，控制器 1000 Hz 输出 |

`FXHandType`：0 未使用、1 `TJDH_6`、2 `TJDH_21`、3 `DEXBOT`、4 `STARERA`。

末端透传和系统消息先进入 SDK 环形缓冲区。用户不读时缓冲区写满，新数据被丢弃。

---

## 2. 实时指令 `UdpInsType`

这些编号走 3721 指令帧。右臂与左臂一一对应，编号加 30。

### 2.1 左臂 ARM0（0–19）与右臂 ARM1（30–49）

| ARM0 | ARM1 | 名称 | 含义 |
|---|---|---|---|
| 0 | 30 | `RT_CmdState` | 状态 |
| 1 | 31 | `RT_CmdJointPos` | 关节位置，settag 0 |
| 2 | 32 | `RT_CmdJointTor` | 关节力矩，settag 1 |
| 3 | 33 | `RT_ForceDir` | 力方向，settag 2 |
| 4 | 34 | `RT_TorqueDir` | 力矩方向，settag 3 |
| 5 | 35 | `SG_VelRatio` | 速度比，settag 4 |
| 6 | 36 | `SG_AccRatio` | 加速度比，settag 5 |
| 7 | 37 | `SG_JointK` | 关节刚度 K，settag 6 |
| 8 | 38 | `SG_JointD` | 关节阻尼 D，settag 7 |
| 9 | 39 | `SG_CartK` | 笛卡尔刚度 K，settag 8 |
| 10 | 40 | `SG_CartD` | 笛卡尔阻尼 D，settag 9 |
| 11 | 41 | `SG_PDK` | PD 比例 K，settag 10 |
| 12 | 42 | `SG_PDD` | PD 微分 D，settag 11 |
| 13 | 43 | `SG_ToolK` | 工具运动学，settag 12 |
| 14 | 44 | `SG_ToolD` | 工具动力学，settag 13 |
| 15 | 45 | `SG_ImpType` | 阻抗类型，settag 14 |
| 16 | 46 | `RT_DragType` | 拖动类型，settag 15 |
| 17 | 47 | `RT_RefOri` | 参考姿态，settag 16 |
| 18 | 48 | `RT_CmdPDSerial` | PD 指令序号，settag 17 |
| 19 | 49 | `RT_CmdTag` | 用户标记 |

阻抗类型 `FXImpType`：0 无、1 关节空间、2 笛卡尔、3 力、4 PD。

拖动类型 `FXDragType`：0 关闭、1 关节、2–4 笛卡尔 X/Y/Z、5 旋转。

参考姿态类型 `FXRefOriType`：0 关闭、1 用户定义姿态、2 TCP 姿态。

### 2.2 头、躯干、升降

| 编号 | 名称 | 含义 |
|---|---|---|
| 60 | `UDP_HEAD_RT_CmdState` | 头状态 |
| 61 | `UDP_HEAD_RT_CmdPos` | 头位置，settag 0 |
| 62 | `UDP_HEAD_SG_VelRatio` | 头速度比，settag 1 |
| 63 | `UDP_HEAD_SG_AccRatio` | 头加速度比，settag 2 |
| 64 | `UDP_HEAD_RT_CmdTag` | 头标记 |
| 90 | `UDP_BODY_RT_CmdState` | 躯干状态 |
| 91 | `UDP_BODY_RT_CmdPos` | 躯干位置，settag 0 |
| 92 | `UDP_BODY_RT_CmdCtrlType` | 躯干控制类型，settag 1 |
| 93 | `UDP_BODY_SG_VelRatio` | 躯干速度比，settag 2 |
| 94 | `UDP_BODY_SG_AccRatio` | 躯干加速度比，settag 3 |
| 95 | `UDP_BODY_SG_PDK` | 躯干 PD K，settag 4 |
| 96 | `UDP_BODY_SG_PDD` | 躯干 PD D，settag 5 |
| 97 | `UDP_BODY_RT_CmdPDSerial` | 躯干 PD 序号，settag 6 |
| 98 | `UDP_BODY_RT_CmdTag` | 躯干标记 |
| 120 | `UDP_LIFT_RT_CmdState` | 升降状态 |
| 121 | `UDP_LIFT_RT_CmdPos` | 升降位置，settag 0 |
| 122 | `UDP_LIFT_SG_VelRatio` | 升降速度比，settag 1 |
| 123 | `UDP_LIFT_SG_AccRatio` | 升降加速度比，settag 2 |
| 124 | `UDP_LIFT_RT_CmdTag` | 升降标记 |

### 2.3 系统反馈通道、急停、轨迹、MIT

| 编号 | 名称 | 含义 |
|---|---|---|
| 150–153 | `UDP_SYSTEM_RT_UserFbkType0` … `Type3` | 选择 4 路用户反馈的数据源，取值见第 4 节 |
| 200 | `UDP_ARM0_SP_Emcy` | 左臂急停 |
| 201 | `UDP_ARM1_SP_Emcy` | 右臂急停 |
| 202 | `UDP_HEAD_SP_Emcy` | 头急停 |
| 203 | `UDP_BODY_SP_Emcy` | 躯干急停 |
| 204 | `UDP_LIFT_SP_Emcy` | 升降急停 |
| 210–213 | `UDP_ARM0_SP_Init/Set/Run/StopTraj` | 左臂轨迹 |
| 214–217 | `UDP_ARM1_SP_Init/Set/Run/StopTraj` | 右臂轨迹 |
| 218–221 | `UDP_BODY_SP_Init/Set/Run/StopTraj` | 躯干轨迹 |
| 222–225 | `UDP_LIFT_SP_Init/Set/Run/StopTraj` | 升降轨迹 |
| 230 | `UDP_ARM0_SP_CmdMIT` | 左臂 MIT |
| 231 | `UDP_ARM1_SP_CmdMIT` | 右臂 MIT |
| 254 | `UDP_OPERATION` | 运维操作，载荷为第 5 节的 `OpInsType` |

头没有轨迹指令段。

---

## 3. 1 kHz 信号 `ROBOT_RT`（3721，1108 字节）

方向是控制器发给主机。`IN` 是控制器回显的指令，`OUT` 是反馈。右臂 `m_ARMS[1]` 与左臂 `m_ARMS[0]` 字段相同。

每个部件的状态块 `StateCtr`：

| 字段 | 类型 | 含义 |
|---|---|---|
| `m_CurState` | uint16 | 当前状态机状态 |
| `m_CmdState` | uint16 | 指令目标状态 |
| `m_ERRCode` | uint32 | 错误码 |

`marvin_robot_node` 里观察到：部件状态码为 `0xb` 时走 PD 位置接口，否则走普通位置接口。完整状态机枚举头文件没有给出。

### 3.1 设备与系统

| 字段 | 类型 × 数量 | 含义 |
|---|---|---|
| `m_RT_FrameSerial` | int32 × 1 | 实时帧序号 |
| `m_DEVICE_FBK_Robot_IMU` | float × 9 | 本体 IMU：ACCX/Y/Z，OMGX/Y/Z，ANGX/Y/Z |
| `m_DEVICE_FBK_Agv_IMU` | float × 9 | AGV IMU，轴序相同 |
| `m_DEVICE_FBK_Pdo_State` | int8 × 3 | EtherCAT master 0/1/2 的 PDO：0 无、1 不完整、2 完整 |
| `m_DEVICE_pad` | int8 × 1 | 对齐 |
| `m_SYSTEM_UserFbk_Type` | int16 × 4 | 四路用户反馈当前类型 |
| `m_SYSTEM_UserFbk0` … `UserFbk3` | float × 8，各一路 | 四路用户反馈数值 |

### 3.2 左臂 / 右臂实时量

| 字段 | 类型 × 数量 | 方向 | 含义 |
|---|---|---|---|
| `m_ARM_CMD_Joint_Tor` | float × 7 | 回显 | 关节力矩指令 |
| `m_ARM_CMD_Joint_Pos` | float × 7 | 回显 | 关节位置指令 |
| `m_ARM_CMD_Ctrl_ForceDir` | float × 5 | 回显 | 力方向 |
| `m_ARM_CMD_Ctrl_TorqueDir` | float × 5 | 回显 | 力矩方向 |
| `m_ARM_CMD_Ctrl_RefOriType` | int16 × 1 | 回显 | 参考姿态类型 |
| `m_ARM_CMD_Ctrl_RefOri` | float × 3 | 回显 | 参考姿态 |
| `m_ARM_CMD_Tag` | int32 × 1 | 回显 | 用户标记 |
| `m_ARM_CMD_PD_Serial` | int16 × 1 | 回显 | PD 指令序号 |
| `m_ARM_CMD_Ctrl_DragType` | int16 × 1 | 回显 | 拖动类型 |
| `m_ARM_FBK_Joint_Pos` | float × 7 | 反馈 | 关节位置 |
| `m_ARM_FBK_Joint_Vel` | float × 7 | 反馈 | 关节速度 |
| `m_ARM_FBK_Joint_Cmd` | float × 7 | 反馈 | 上次位置指令 |
| `m_ARM_FBK_Joint_SensorTor` | float × 7 | 反馈 | 力矩传感器 |
| `m_ARM_FBK_Joint_ExternalTorEst` | float × 7 | 反馈 | 外力估计 |
| `m_ARM_FBK_Joint_GravityTor` | float × 7 | 反馈 | 重力补偿力矩 |
| `m_ARM_FBK_Base_FNEst` | float × 6 | 反馈 | 基座力/力矩估计 |
| `m_ARM_FBK_Flange_FTSensor` | float × 6 | 反馈 | 法兰力/力矩传感器 |

### 3.3 头、躯干、升降实时量

| 部件 | 字段 | 类型 × 数量 | 含义 |
|---|---|---|---|
| 头 | `m_HEAD_CMD_Joint_Pos` | float × 3 | 位置指令回显 |
| 头 | `m_HEAD_CMD_Tag` | int32 × 1 | 标记回显 |
| 头 | `m_HEAD_FBK_Joint_Pos` | float × 3 | 位置反馈 |
| 躯干 | `m_BODY_CMD_Ctrl_Type` | int32 × 1 | 控制类型回显 |
| 躯干 | `m_BODY_CMD_Joint_Pos` | float × 6 | 位置指令回显 |
| 躯干 | `m_BODY_CMD_Tag` | int32 × 1 | 标记回显 |
| 躯干 | `m_BODY_CMD_PD_Serial` | int16 × 1 | PD 序号回显 |
| 躯干 | `m_BODY_FBK_Joint_Pos` | float × 6 | 位置反馈 |
| 躯干 | `m_BODY_FBK_Joint_Vel` | float × 6 | 速度反馈 |
| 躯干 | `m_BODY_FBK_Joint_SensorTor` | float × 6 | 力矩传感器 |
| 躯干 | `m_BODY_FBK_Joint_GravityTor` | float × 6 | 重力补偿力矩 |
| 升降 | `m_LIFT_CMD_Joint_Pos` | float × 2 | 位置指令回显 |
| 升降 | `m_LIFT_CMD_Tag` | int32 × 1 | 标记回显 |
| 升降 | `m_LIFT_FBK_Joint_Pos` | float × 2 | 位置反馈 |

---

## 4. 慢速信号 `ROBOT_SG`（3722，952 字节）

头文件把该结构标为 500 Hz。`SET` 是参数回读，`GET` 是慢速反馈。右臂与左臂字段相同。

| 字段 | 类型 × 数量 | 含义 |
|---|---|---|
| `m_SG_FrameSerial` | int32 × 1 | 慢速帧序号 |
| `m_ARM_Ctrl_ImpType` | uint32 × 1 | 阻抗类型 |
| `m_ARM_Ctrl_VelRatio` / `AccRatio` | float × 1 | 速度比 / 加速度比 |
| `m_ARM_Ctrl_JointK` / `JointD` | float × 7 | 关节刚度 / 阻尼 |
| `m_ARM_Ctrl_CartK` / `CartD` | float × 7 | 笛卡尔刚度 / 阻尼 |
| `m_ARM_Ctrl_PDK` / `PDD` | float × 7 | PD 增益 |
| `m_ARM_Ctrl_ToolKine` | float × 6 | 工具运动学 |
| `m_ARM_Ctrl_ToolDyna` | float × 10 | 工具动力学 |
| `m_ARM_SET_SetTag` / `UpdateTag` | bool × 20 | 参数设置 / 更新标记 |
| `m_ARM_FBK_Joint_Tor` | float × 7 | 关节力矩 |
| `m_ARM_FBK_Joint_ExtPos` | float × 7 | 外编码器位置 |
| `m_ARM_FBK_Joint_Temp` | int8 × 7 | 电机温度 |
| `m_ARM_FBK_Flange_DI` | int8 × 1 | 法兰数字输入 |
| `m_ARM_FBK_LowSpdFlag` | int8 × 1 | 低速标志 |
| `m_ARM_FBK_TrajState` | int8 × 1 | 轨迹状态 |
| `m_ARM_FBK_PD_CmdQuality` | int8 × 1 | PD 指令传输质量，0–100 |

头：速度比、加速度比、`SetTag`/`UpdateTag` 各 4；反馈为力矩、外编码器、温度，各 3。

躯干：速度比、加速度比；PD K/D 各 6；`SetTag`/`UpdateTag` 各 6；反馈为力矩、外编码器、温度各 6，以及低速标志、轨迹状态、PD 质量。

升降：速度比、加速度比；`SetTag`/`UpdateTag` 各 4；反馈为力矩 × 2 和轨迹状态。

运维应答在同一结构的 `m_OP_SET`：

| 字段 | 类型 | 含义 |
|---|---|---|
| `m_OpIns` | int16 | 操作码，见第 5 节 |
| `m_OpValueS` | char × 30 | 字符串参数或返回值 |
| `m_OpValueI` | int32 | 整数参数或返回值 |
| `m_OpValueF` | float | 浮点参数或返回值 |
| `m_OpCmdSerial` | int16 | 命令序号 |
| `m_OpRetSerial` | int16 | 返回序号或错误码 |

### 4.1 用户反馈源 `FXUserFbkType`

由指令 150–153 选择，数值出现在 `m_SYSTEM_UserFbk0`–`3`。

| 值 | 名称 | 内容 |
|---|---|---|
| 0 | `USER_FBK_NULL` | 空 |
| 1 | `USER_FBK_ROBOT_MASS` | 机器人质量，kg；质心 X/Y/Z，m |
| 100 | `ARM0_INTERNAL_FFDTOR` | 左臂前馈力矩，N·m |
| 101 / 102 | `ARM0_INTERNAL_TOOL_K` / `TOOL_D` | 工具运动学 X/Y/Z/A/B/C；动力学 mass、mcp、Ixx/Iyy/Izz |
| 103 / 104 | `ARM0_INTERNAL_JOINT_K` / `JOINT_D` | 左臂关节刚度 / 阻尼 |
| 105 / 106 | `ARM0_INTERNAL_CART_K` / `CART_D` | 左臂笛卡尔刚度 / 阻尼 |
| 107 / 108 | `ARM0_INTERNAL_PD_K` / `PD_D` | 左臂 PD 增益 |
| 200–208 | `ARM1_INTERNAL_*` | 与 100–108 相同，右臂 |
| 300 | `BODY_INTERNAL_FFDTOR` | 躯干前馈力矩，N·m |
| 301 / 302 | `BODY_INTERNAL_PD_K` / `PD_D` | 躯干 PD 增益 |
| 303 / 304 | `BODY_INTERNAL_ANTIIP_TOR_MIN` / `MAX` | 躯干抗冲击力矩下限 / 上限 |

---

## 5. 运维操作码 `OpInsType`

走指令 254，应答在 3722 的 `m_OP_SET`。SDO 地址编码：`m_OpValueI` = index 16 位、subindex 8 位、master_id 4 位、slave_pos 4 位；数据在 `m_OpValueS`。

### 5.1 参数与系统

| 编号 | 名称 | 输入 | 输出 |
|---|---|---|---|
| 1 | `OPINS_PARAM_SET_INT32` | 名 + int32 | 无 |
| 2 | `OPINS_PARAM_SET_FLOAT` | 名 + float | 无 |
| 3 | `OPINS_PARAM_GET_INT32` | 名 | int32 |
| 4 | `OPINS_PARAM_GET_FLOAT` | 名 | float |
| 5 | `OPINS_PARAM_GET_STRING` | 名 | 字符串 |
| 6 | `OPINS_PARAM_SAVE` | 名 | 无 |
| 10 | `OPINS_SYSTEM_UPDATE` | 无 | 无 |
| 11 | `OPINS_SYSTEM_REBOOT` | 无 | 无 |
| 12 | `OPINS_SYSTEM_GET_VERSION` | 无 | int32 |
| 13 | `OPINS_SYSTEM_CHECK_VERSION` | SDK 版本 int32 | 0 失败，1 通过 |
| 14 | `OPINS_SYSTEM_SET_PD_CMD_CYCLE_TIME` | PD 周期，ms | 无 |
| 15 | `OPINS_SYSTEM_GET_PD_CMD_CYCLE_TIME` | 无 | PD 周期，ms |
| 16 | `OPINS_SYSTEM_SET_TIME` | `YYYY-MM-DD hh:mm:ss` | 无 |
| 17 | `OPINS_SYSTEM_GET_TIME` | 无 | 同上格式 |
| 18 | `OPINS_SYSTEM_SET_IP` | 字符串，示例 `192.168.1.190` | 无 |
| 19 | `OPINS_SYSTEM_GET_IP` | 无 | IP 字符串 |
| 20 | `OPINS_SYSTEM_RESTORE_IMAGE` | 无 | 无 |
| 21 | `OPINS_SYSTEM_SET_SN` | 字符串 | 无 |
| 22 | `OPINS_SYSTEM_GET_SN` | 无 | 字符串 |
| 23–34 | `SET/GET_SDO_{INT,UINT}{8,16,32}` | 地址；写操作另带数据 | 读操作返回数据 |

23 起按 int8、uint8、int16、uint16、int32、uint32 排列，每种先 SET 后 GET。

### 5.2 部件维护

左臂基址 100，右臂 200，头 300，躯干 400。下表是相对基址的偏移。升降不使用这张表。

| 偏移 | 动作 | 输入 |
|---|---|---|
| +0 | 复位 | 无 |
| +1 | 关闭软限位 | int32，bit0–7 对应各编码器 |
| +2 | 抱闸锁 | int32，bit0–7 对应各轴 |
| +3 | 抱闸松 | 同上 |
| +4 | 编码器单圈清零 | bit0–7 |
| +5 | 编码器清错 | bit0–7 |
| +6 | 外编码器多圈清零 | bit0–7 |
| +7 … +14 | 传感器 0–7 偏置 | int32 偏置值 |

查询段：左臂 150–156，右臂 250–256，头 350/351/354/355，躯干 450–455。

| 编号（左臂） | 动作 | 输入 | 输出 |
|---|---|---|---|
| 150 | 伺服错误码 | 伺服 id | 错误码 |
| 151 | 伺服固件版本 | 伺服 id | 字符串 |
| 152 | 传感器版本 | 传感器 id | int32 |
| 153 | 传感器序列号 | 传感器 id | int32 |
| 154 | 物理状态 | 无 | int32 |
| 155 | 伺服配置版本 | 伺服 id | int32 |
| 156 | 手型 | 无 | `FXHandType` |

头没有传感器偏置，也没有 152、153、156。躯干没有 156。

升降：

| 编号 | 名称 | 输入 | 输出 |
|---|---|---|---|
| 500 | `OPINS_LIFT_RESET` | 无 | 无 |
| 501 | `OPINS_LIFT_DISABLE_SOFTLIMIT` | bit0–7 | 无 |
| 504 | `OPINS_LIFT_ENC_RESET_OFFSET` | bit0 | 无 |
| 505 | `OPINS_LIFT_ENC_CLEAR_ERROR` | bit0 | 无 |
| 550 | `OPINS_LIFT_SERVO_GET_ERROR_CODE` | 伺服 id | 错误码 |
| 554 | `OPINS_LIFT_GET_PHYSIC_STATE` | 无 | int32 |

---

## 6. Apex 实际调用的子集

控制器接口比 Apex 用到的多。`marvin_robot_node` 只导入下面 23 个 `FX_L1_*`。关节角下发前由弧度乘 57.2958 转成度；升降值乘 1000（推断为米转毫米）。

| 类别 | 函数 |
|---|---|
| 连接 | `System_Link`、`System_Unlink`、`System_GetSDKVersion`、`System_GetControllerVersion` |
| 配置 | `Config_SetPDCmdCycleTime` |
| 指令 | `Runtime_SetJointPosCmd`、`Runtime_SetJointPosPDCmd`、`Runtime_SetJointKD`、`Runtime_SetPD`、`Runtime_SetSpeedRatio`、`Runtime_SetToolD` |
| 状态 | `State_SwitchToIdle`、`State_SwitchToPositionMode`、`State_SwitchToPDMode`、`State_SwitchToCollaborativeRelease`、`State_ResetError`、`State_GetServoErrorCode` |
| 反馈 | `Fbk_GetRT`、`Fbk_GetSG`、`Fbk_CurrentState`、`Fbk_GetSystemMsg` |
| 末端 | `Terminal_GetData`、`Terminal_SetData` |

配置示例 `robot_param_luna_v3_680.yaml` 里的控制器 IP 是 `6.6.7.190`，PD 周期 2 ms。
