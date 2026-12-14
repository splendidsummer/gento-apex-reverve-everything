# 逆向发现问题的修复

对应 `docs/REVERSE_ENGINEERING/` 里“需要上机确认”的四个问题。交付形式是源码、补丁和部署步骤，**不重新打 deb**。

> 全部修复只在 x86_64 开发机上编译、跑过单元测试，并在用户命名空间里的 vcan 上用模拟电机做过端到端检查。**没有在 Orin、真实夹爪或整机上测试过。**

| 问题 | 修复 | 文件 |
|---|---|---|
| UI 夹爪反馈不显示：后端话题白名单缺 `info/gripper_feedback_L/R` | 白名单加这两个话题 | `core/topic_bridge-gripper_feedback.patch` |
| DM、ZY 夹爪不检测反馈超时，断线后一直重发旧值 | 按逆向结果重建两个驱动，加反馈超时 | `tool/grippers/` |
| DM、ZY 输入 NaN 不钳位（DM 编码成 −12.5 rad，ZY 变成闭合） | 同上，非有限输入直接丢弃 | `tool/grippers/` |
| ZY 启动时先发约 0.2 s 的“闭合”帧 | 同上，启动帧改发初始目标（张开） | `tool/grippers/` |
| XHAND 厂家库带联网代码，Tool 容器用 host 网络 | xhand 容器把两个域名解析到 127.0.0.1 | `tool/tool_runtime-xhand_offline.patch` |

夹爪源码的位置是 [`src/tool/grippers/`](../../src/tool/grippers)。下面写的 `tool/grippers/` 仍可用，它是指向该目录的符号链接。

## 1. 夹爪驱动重建（`src/tool/grippers/`）

colcon 工作区，两个 ament_cmake C++ 包，包名、可执行文件名、节点名、参数、话题、服务和原版一致，可以直接替换原二进制。原版 launch 文件和 YAML 不用改。

| 包 | 可执行文件 | 节点名 | 原二进制位置（设备上） |
|---|---|---|---|
| `dm_gripper_py` | `dm_motor_test` | `dm_gripper_motor_node` | `/opt/kernelmind/apex_tool/install/lib/dm_gripper_py/dm_motor_test` |
| `zy_gripper_py` | `zy_gripper_node` | `omni_gripper_motor_node` | `/opt/kernelmind/apex_tool/install/lib/zy_gripper_py/zy_gripper_node` |

协议编码、参数默认值、启动顺序、reset 服务、标定和退出处理都照 `_re/tool/notes/can_bridge_dm.md`、`_re/tool/notes/zy_xhand.md` 的反编译结果实现（推断：行为与原版一致；逐帧比对只在 vcan 上做过）。

### 1.1 和原版的区别

1. **反馈超时**：新参数 `feedback_timeout_sec`，默认 0.5 s（自选），设为 0 则关闭检测。
   - 从未收到反馈，或超过该时间没收到新反馈时：不再发布 `info/gripper_feedback_L/R`（ZY 也不发 `info/gripper_state_L/R`）；`info/gripper_feedback_L/R_err` 发布 `[-1]`；每 2 s 打一条 ERROR 日志。
   - 指令照常发送。反馈恢复后自动恢复发布。
   - `-1` 不是电机本身的错误码。Core 里只有 `vlahost` 订阅 `_err`，而且只缓存最新值，不会因此拦截遥操（观察）。
   - Tool 配置 JSON Schema 是 `additionalProperties: false`，所以这个参数**没有**写进 YAML，只能改代码默认值。
2. **NaN 和 Inf**：
   - `control/gripperValueL/R` 收到非有限值时丢弃，保持上一次目标，并打节流 WARN。
   - 编码函数遇到非有限值时拒绝发帧，作为第二道防线。
   - 浮点参数非有限时启动报错。
3. **ZY 启动帧**：原版对两侧各发一帧位置字节 0（闭合），每侧等 100 ms。现在改发 `1 − 初始目标`，和第一个控制周期的帧相同；默认配置下就是张开（位置字节 255）。
4. **标定结果检查**（`auto_calibrate=true` 时）：某一侧在标定期间没收到反馈，或测得 min ≥ max，就保留配置值并打 ERROR。原版不检查。
5. ZY `auto_flip` 的日志方向改为和实际动作一致（原版标志为 1 时打印 "open"，实际发的是闭合）。
6. 启动日志末尾多打印 `feedback_timeout=...`。

### 1.2 已做的验证（x86_64，Humble）

- `colcon build` 没有警告；`colcon test`：DM 协议 6 项、ZY 协议 5 项单元测试全部通过。
- `test/vcan_check.py` 端到端检查（模拟电机），DM 和 ZY 各 7 项全部通过：
  - 启动首帧：DM 是使能帧，ZY 是张开帧；
  - 有反馈时正常发布，`_err` 是电机值；
  - 发 NaN 后目标保持不变；
  - 停止回复后反馈停发，`_err = [-1]`；
  - 恢复回复后反馈恢复。
- 用原版 `dm_gripper.yaml`、`dm_gripper_direct.yaml`、`zy_gripper_direct.yaml`，以及 launch 形式的字符串参数启动，都能正常加载，没有类型错误。
- 重建版和原版的动态库依赖（NEEDED）一致，glibc 最高要求都是 2.34。

本机复现命令：

```bash
cd src/tool/grippers
source /opt/ros/humble/setup.bash
colcon build && colcon test && colcon test-result --verbose
source install/setup.bash
for k in dm zy; do
  unshare -rn sh -c 'ip link set lo up; for i in 0 1; do ip link add vcan$i type vcan; ip link set vcan$i up; done; python3 test/vcan_check.py '$k
done
```

### 1.3 在 Orin 上编译（aarch64）

设备是 arm64，必须在 Orin 上编译，或者在 arm64 的 Ubuntu 22.04 + Humble 环境里编译。在 Orin 上用官方镜像编译的示例：

```bash
cd src/tool/grippers
docker run --rm -u "$(id -u):$(id -g)" -e HOME=/tmp -v "$PWD":/ws -w /ws ros:humble-ros-base \
  bash -lc 'source /opt/ros/humble/setup.bash && colcon build --cmake-args -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF'
file install/dm_gripper_py/lib/dm_gripper_py/dm_motor_test   # 应为 ARM aarch64
```

### 1.4 部署

替换宿主机上的文件。Tool 容器会把 `/opt/kernelmind/apex_tool/install` 只读挂载进去，所以不需要改容器。替换前要先停遥操。

```bash
L=/opt/kernelmind/apex_tool/install/lib
B=/var/backups/apex-fixes && sudo mkdir -p $B
sudo systemctl stop apex-tool-overlay.service
sudo cp -a $L/dm_gripper_py/dm_motor_test   $B/dm_motor_test.orig
sudo cp -a $L/zy_gripper_py/zy_gripper_node $B/zy_gripper_node.orig
sudo install -m 0755 -o root -g root install/dm_gripper_py/lib/dm_gripper_py/dm_motor_test   $L/dm_gripper_py/dm_motor_test
sudo install -m 0755 -o root -g root install/zy_gripper_py/lib/zy_gripper_py/zy_gripper_node $L/zy_gripper_py/zy_gripper_node
sudo systemctl start apex-tool-overlay.service
```

回滚：停服务，把 `$B/*.orig` 拷回原位置，再启动服务。

上机检查（`/tj` 是默认命名空间）：

- `docker logs apex-tool-module | grep 'gripper ready'`：日志末尾应有 `feedback_timeout=0.500 s`。
- 拔掉夹爪 CAN 线或断电，`ros2 topic echo /tj/info/gripper_feedback_L_err` 应在约 0.5 s 内变成 `[-1]`，`gripper_feedback_L` 停止更新。
- ZY 经末端板时，启动时 `candump vcan0` 的第一帧应为 `008#00FF...`（位置字节 255），而不是 `008#0000...`。

## 2. 后端话题白名单（`core/topic_bridge-gripper_feedback.patch`）

后端容器把宿主机 `${APEX_RELEASE_DIR}/install` 只读挂载进去。`APEX_SERVICE_ENV_FILE`（`service.env`）由 `apexctl` 生成，手工加 `APEX_TOPIC_WHITELIST` 会被覆盖，所以直接改源码默认列表。

```bash
cd /opt/kernelmind/apex/releases/1.1.7.4
sudo patch -p1 --dry-run < docs/fixes/core/topic_bridge-gripper_feedback.patch
sudo patch -p1 -b < docs/fixes/core/topic_bridge-gripper_feedback.patch   # -b 会留 .orig 备份
sudo systemctl restart apex-backend.service
```

回滚：`sudo patch -R -p1 < ...`，然后重启 `apex-backend.service`。

说明：
- 消息类型由后端用 `get_topic_names_and_types` 自动发现，以 30 fps 推给 UI（观察）。
- 夹爪反馈超时后驱动不再发布，UI 会停在最后一个值，界面上没有“已断开”提示（推断）。要显示断开状态，需要 UI 同时订阅 `_err`，这次没有改 UI。

## 3. XHAND 断网（`tool/tool_runtime-xhand_offline.patch`）

`libxhand_control.so` 里有 curl 请求 `http://ifconfig.me`（`IpUtil::get_public_ip`），还有静态初始化拼出的 `https://` + `roboteraapi.com`（观察）。补丁在 `tool_type == 'xhand'` 时给 `docker run` 加：

```
--add-host=ifconfig.me:127.0.0.1 --add-host=roboteraapi.com:127.0.0.1
```

选 127.0.0.1 而不是不可路由地址，是为了让连接立刻失败，而不是卡到 curl 超时（自选）。已在本机验证：`--network host --read-only` 下 Docker 接受 `--add-host`，容器内两个域名都解析到 127.0.0.1。

```bash
cd /opt/kernelmind/apex_tool
sudo patch -p1 --dry-run < docs/fixes/tool/tool_runtime-xhand_offline.patch
sudo patch -p1 -b < docs/fixes/tool/tool_runtime-xhand_offline.patch
sudo systemctl restart apex-tool-overlay.service    # 先停遥操
docker exec apex-tool-module getent hosts ifconfig.me roboteraapi.com   # 应为 127.0.0.1
```

局限：
- 只拦了这两个主机名。库里还有 `8.8.8.8` 字符串，推断是用 UDP connect 取本机 IP，不发数据，但没有确认。
- 如果库直接按 IP 连接，或者用了没出现在字符串里的域名，这个办法拦不住。
- 需要严格离线时，仍建议在路由器或主机防火墙上限制机器人出网。

## 4. 升级注意

- 这些改动都会让 `dpkg --verify` 报文件已修改。Core 或 Tool 包没有其他哈希校验（观察）。
- 升级 Tool deb 会覆盖两个夹爪二进制和 `tool_runtime.py`；升级 Core 会换新的 release 目录。升级后要重新应用。
