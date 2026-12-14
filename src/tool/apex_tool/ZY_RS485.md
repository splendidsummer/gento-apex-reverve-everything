# 智元 OmniPicker 天准原生 RS485 直连

适用：ApexTool 1.0.7.88 / 1.0.7.88dex，Ubuntu 22.04、ROS 2 Humble、ARM64。

## 连接与模式

本配置使用天准原生 RS485 串口，不经过末端板、CAN、MarvinSDK，也不需要运行时连接 USB。原有 DM、ZY CAN 直连及末端板配置保留；dex 版原有 Wuji 配置保留。

| 项目 | 左手 | 右手 |
| --- | --- | --- |
| 串口 | /dev/ttysWK1 | /dev/ttysWK3 |
| 夹爪 ID | 8 | 9 |
| 天准接口 | RS485-0，A25/A26 | RS485-1，A27/A28 |

使用独立的左右串口，不支持本配置把两只夹爪接到同一个串口。线缆、供电及实际端子必须按对应天准型号手册确认，不能把 RS232 或 CAN 口当 RS485 口。

夹爪须预先设为 **RS485 自定义协议、115200、8N1**；不支持本配置使用 Modbus。切换硬件开关或夹爪内部参数并非安装本包自动完成。USB 可用于初始配置，保存生效后正式运行无需 USB。上电可能触发夹爪自身归零，请清空行程。供应商配置依据：[OmniPicker 官方手册](https://www.agibot.com.cn/DOCS/PM/X1)，第5.2、6.4节。

## 安装和选择

普通版安装：

```bash
sudo apt install ./gento-apex-tool_1.0.7.88_humble_arm64.deb
```

dex 版新机器使用配套 Wuji bundle 的安装脚本，保留其 SDK 依赖安装流程；已有完整依赖的机器也可安装 dex DEB。普通版与 dex 版为同一软件包的两个变体，二选一，不同时安装。

交互安装依次选择：

1. Communication：Direct host。
2. Direct end effector：ZY (native RS485)。

非交互选择可以显式传入：

```bash
sudo env APEX_RUN_USER="$USER" APEX_TOOL_TRANSPORT=direct APEX_TOOL_TYPE=zy_rs485 \
  DEBIAN_FRONTEND=noninteractive apt install ./gento-apex-tool_1.0.7.88_humble_arm64.deb
```

安装仅更新配置和串口权限规则，不自动启动 Tool。不会帮夹爪改 ID、协议、波特率或校准。已有配置默认保留，升级遇到 dpkg 配置提示时先比较差异，不应覆盖现场定制参数。

## 配置位置

/etc/apex/apex.env：

```ini
APEX_TOOL_TRANSPORT=direct
APEX_TOOL_TYPE=zy_rs485
```

串口及控制参数：

```text
/opt/kernelmind/apex_tool/install/share/apex_tool/config/zy_gripper_rs485.yaml
```

| 参数 | 默认值 | 含义 |
| --- | --- | --- |
| left_enabled / right_enabled | true / true | 启用对应侧；没有接的侧必须设为 false |
| left_serial_port / right_serial_port | /dev/ttysWK1 / /dev/ttysWK3 | 独立物理串口 |
| left_motor_id / right_motor_id | 8 / 9 | 接收与发送均校验该 ID，不自动扫描或改 ID |
| baudrate | 115200 | 本版本只接受115200，固定8N1 |
| control_rate_hz | 200.0 | 持续控制时发送上限，允许1～200，不是实测反馈保证 |
| response_timeout_ms | 50 | 请求等待回帧上限，允许5～500毫秒 |
| command_timeout_s | 0.5 | 控制 Topic 无新指令后停止继续发帧，允许0.1～5秒 |
| speed_force_byte | 32 | 速度和力度两个字段使用同值，范围1～255 |
| acceleration_byte / deceleration_byte | 32 / 32 | 协议加减速度值，范围1～255 |

参数在启动时读取，修改后需现场确认安全再重启 Tool。默认左右同时启用；单左手调试只改 right_enabled: false，不要为调试把出厂右手 ID 改成8。

厂家自定义485表与CAN交叉引用对D5/D6速度、力度顺序描述不一致。此次实测两者均为32，因此本版本有意将二者绑定为 speed_force_byte，避免将未验证顺序当成确定事实。它不是牛顿或安培单位，勿按力传感器标定值使用。

## 启动前及启动

确保现场有人值守、行程内无人员或物品、急停可用，停止其他串口程序，并确保只有一个控制源。首次使用不要直接给全行程指令。

正常启停使用现有上位机 Tool 功能，或经安全确认后：

```bash
sudo systemctl start apex-tool.service
sudo systemctl status apex-tool.service --no-pager
journalctl -u apex-tool.service -n 60 --no-pager
```

驱动启动只打开串口，没有自动开合、使能或校准帧。**已运行的遥操/回放发布者若立即发指令，夹爪仍会立即响应**，不代表启动全过程一定没有动作。服务通过 dialout 附加组访问两个原生串口；不要用 chmod 777 或把全系统串口开放。

## 控制和反馈

沿用现有 Topic：

| Topic | 类型 | 内容 |
| --- | --- | --- |
| /tj/control/gripperValueL、R | std_msgs/msg/Float32 | 输入0～1；0张开、1闭合，与现有ZY CAN路径一致 |
| /tj/info/gripper_feedback_L、R | std_msgs/msg/Float32MultiArray | 五项：[位置、速度、协议力度、0、0] |
| /tj/info/gripper_feedback_L_err、R_err | std_msgs/msg/Int32MultiArray | 一项：设备错误码 |
| /tj/info/gripper_state_L、R | std_msgs/msg/Int32MultiArray | 一项：设备状态码 |

“L、R”表示分别存在左右两个Topic，不是包含逗号的名称。反馈位置0闭合、1张开，与控制输入方向相反；速度及协议力度按原字节/255归一化。最后两项仅兼容旧数组布局，不是测得温度。错误0正常；状态0到位、1运动、2堵转、3物体掉落。禁用的侧不会创建订阅或反馈发布者。

仅在收到有效新回帧后发布反馈，收到新帧即使值相同也会发布。没有控制指令时自定义协议通常无回帧，因此空闲时 Topic 没数据不等于驱动错误。控制频率200Hz是发送上限，实际反馈频率须由实机测量；系统调度、串口应答延时及输入中断均可能降低频率。

监听示例，不会发动作：

```bash
source /etc/apex/apex_ros_env.sh
ros2 topic echo /tj/info/gripper_feedback_L
```

## 异常处理与停止边界

每个串口同时只允许一个未应答请求。解析会处理半帧、粘包、错ID、错校验和本地回显；任一启用侧回帧超时、串口错误或设备故障码非0时，驱动退出，整个本配置 launch 随之退出，不自动重试/重启/复位。需人工排查后再启动。

控制消息超时后不继续发送旧目标；收到新有效控制消息可以恢复发送。驱动退出不额外发闭合、张开或下使能帧。**停止发帧不等于急停，夹爪可能继续完成最后目标或保持夹持力**；安全停止依靠现场硬件措施。仅靠串口协议无序号无法证明严格逐帧事务匹配或测出精确全链路延迟。

本配置不提供自动复位/校准服务，不兼容CAN模式专用reset操作。

## 验证范围

2026-09-24 已在未连接USB的左夹爪ID8上，以天准ttysWK1和115200/8N1完成低速低力度约10%行程通信验证：两次相同目标请求均有有效回帧，反馈位置从0变为26/255、最终到位且错误码0。此为协议链路实测，不是新安装包的双手200Hz长期稳定性验收；右口、双手同时运行和长时间开合仍应由现场测试确认。

软件测试通过情况及安装包校验值见随包构建验证记录。
