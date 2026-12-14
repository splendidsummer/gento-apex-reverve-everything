> 能力声明和 namespace 已在后续批次完成代码改造，最新交付见 [TOOL_CAPABILITIES_NAMESPACE.md](TOOL_CAPABILITIES_NAMESPACE.md)。下文保留前三项收尾时的版本与验证记录。

# Tool 解耦前三项收尾（2026-10-31）

本轮范围按用户最新要求限定为：旧启动入口清理、运行操作互斥、前端参数分组解耦。
Tool 继续使用 `feat/guiguo1031/tool-config-decoupling` 分支，默认打包版本为 `1.1.7.92`。
Core、Tool、Frontend 需要使用本批源码配套构建；仅检查 Core schema v3 不足以区分上一批与本批行为。

## 已完成的代码

| 项目 | 改动 | 可观察行为 |
| --- | --- | --- |
| Apex_Deploy | 三份 Core Compose 移除 Tool 服务、挂载与默认 DM 命令 | 直接执行 Core Compose 的 `up tool` 不再启动设备 |
| Apex_Deploy | apexctl 移除 Tool 固定栈回退、Core 恢复列表及串口枚举 | 未安装 Tool manifest 时 start/restart 明确失败；状态为 not_installed |
| Apex_Deploy | 通用 module executor 调用包注册的 lifecycle provider | HTTP API、apexctl、旧 apex-tool.service 兼容入口使用同一驱动启动策略 |
| Apex_Deploy | provider 使用部署账户 UID；生命周期冲突传递至 HTTP | 409/423 可返回具体操作阻塞原因，不再统一变成 500 |
| Apex_Tools | apply/start/restart 持有现有 Core `apexctl.lock` | 与受支持的 Teleop 启动入口互斥，锁覆盖检查、重启、状态提交及失败恢复 |
| Apex_Deploy | Teleop start/restart 遇锁立即拒绝 | 不排队等待，避免 Tool 应用失败后请求继续启动遥操作 |
| Apex_Tools / Apex_Deploy | Tool stop 不等待配置锁，通用 executor 的 stop 不等待启动锁 | 应用或启动期间仍能请求停止；停止失败继续如实报告 |
| Apex_Tools | schema 为参数组提供 `x-visible-when` | 工具名称、通信方式与参数组映射由 Tool 维护 |
| Apex_Frontend | 通用 schema 可见性函数取代驱动名称判断 | 可按 Tool 元数据展示新增驱动，识别未保存的选项；旧 schema 无元数据时展示原字段 |

收尾与后续能力/namespace 改造统一纳入 `1.1.7.92`；构建时使用干净的 build/stage，避免复用整合前的中间产物。
配置 schema 和用户 revision 沿用现有版本，元数据为兼容性增加，不重置参数。

## 互斥与错误处理

共享锁是既有宿主 `/run/apex/apexctl.lock`，沿用 Core 的 `APEX_RUNTIME_DIR` 配置。
Tool provider 仅在打开宿主锁和固定服务操作时临时恢复有效 root 身份，配置读写仍使用部署账户。

- Teleop 已运行：Tool 应用检查拒绝，保持当前配置。
- Core 正在启动 Teleop：Tool 应用返回 409，配置不切换。
- Tool 正在应用：Teleop start/restart 立即拒绝，HTTP 返回 409；不会隐藏排队。
- Tool 重启失败或超时：恢复旧 applied 链接、停止 Tool、释放锁；不自动重新使能旧配置。
- Tool 停止失败：保留错误和停止结果，需要核对实际设备，不能只看配置恢复成功。
- 服务停止命令可打断应用；此时应用若无法达到运行状态，会按失败恢复处理。

以上覆盖本项目支持的 HTTP、apexctl、旧兼容 unit 入口。
直接执行底层 `apex-tool-overlay.service`、私有 Docker 命令或手工 `ros2 launch` 属于运维路径，不能据此宣称也具备应用互斥。

## 前端元数据合同

每个参数组可附带以下声明，所有条件同时满足时显示：

```json
{
  "x-visible-when": {
    "tool_type": ["dm"],
    "transport": ["direct"]
  }
}
```

条件键为配置字段的点分路径，值为允许值数组。前端优先取未保存覆盖值，再取配置快照。
前端不推断驱动名和 profile 命名规则；缺失或无法识别的可见性元数据保持字段可见。
隐藏只影响展示，不删除保存的其他 profile 数据。参数合法性仍由 Tool provider 校验。

## 收尾阶段验证

以下为整合发布前的历史记录；本次发布验证见 [RELEASE_1.1.7.92.md](RELEASE_1.1.7.92.md)。

本轮验证结果：

- Core Backend：482 passed、8 skipped。
- Tool：286 passed、30 skipped；私有 SDK 内容测试及历史 Core fixture 的跳过条件沿用原合同。
- Core 打包回归：237 passed、26 skipped。
- 前端 TypeScript 检查、生产构建及 `node scripts/test-module-schema.mjs` 均通过。
- Python/Shell 语法及 Git 空白检查通过。

新增测试覆盖：

- 实际 Tool provider 持有锁时，实际 Core apexctl 立即拒绝 Teleop，且不执行 Docker 启动。
- Core 占用生命周期锁时，Tool 不切换配置；锁释放后可以重试。
- 锁覆盖重启及失败停止；重启超时恢复旧 applied 版本并释放锁。
- stop 在配置锁和生命周期锁占用期间仍可请求执行。
- module executor 的三种动作进入包 provider，冲突状态不丢失。
- HTTP 生命周期接口返回 409/423。
- schema 参数组元数据与合法配置兼容。
- 前端直接运行实际 TypeScript 函数，验证新工具分组、候选覆盖、未知元数据回退和输入不可变。

前端复核命令：

```bash
cd ~/Apex_Frontend/UI-React
npm ci
node scripts/test-module-schema.mjs
npx tsc --noEmit
npm run build
```

Tool 构建继续使用 `debian/build_arm64_deb.sh`，默认版本为 `1.1.7.92`，私有 SDK 和离线 wheel 要求沿用原合同。
本轮未执行正式 ARM64 Deb 安装、设备使能或硬件动作。

## 明确暂缓

- Core 的具体工具类型判断改为通用能力声明。
- Wuji 等驱动的 namespace 全链路改造。
- 真实电机反馈健康判定与硬件使能、停止、断线恢复验收。
- 更换工具后的机器人质量、质心、惯量核对。

Common Runtime、ROS/DDS、部署账户与 Core 公共环境依赖继续保留；Tool 未改为独立于 Core 的宿主原生运行。
当前自动测试结果不能代替私有 SDK 编译及实机验收。
