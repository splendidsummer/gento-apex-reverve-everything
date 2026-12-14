# Camera 统一录制路径接口（2026-11-05）

本更新替代旧 Camera 文档中独立默认录像目录、`recording_parent` 的配置方式。
仅修改 Camera；Core 需先升级到支持公共存储上下文和模块存储依赖的版本。

## 路径来源

唯一持久化设置为 Core 的 `storage.bag_storage_root`。Camera 只读取公共
`/etc/apex/module-runtime.env` 中的 `BAG_STORAGE_ROOT`，不读取 Core 私有配置。
环境赋值按 `shlex` 规则解析，支持空格和引号，不执行其中的 shell 表达式。

Camera provider 保留 `deployment.ros.` 依赖，新增
`restart_on_context: storage.bag_storage_root`。Core 保存候选时不改变运行根；
Apply 激活公共上下文后，原先运行的 Camera 通过原生命周期重建。Core 回滚时先
恢复旧公共根，再恢复 Camera。停止状态保持停止；录制中的 readiness 返回
`recording_active`，生命周期与配置 Apply 使用同一录制锁。

Docker 每次受控启动重新解析公共文件、生成 Compose 并强制重建容器。只把合法根
本身以原绝对路径读写挂载，不再要求另一份祖先目录配置。配置与应用保持只读，
RPC 没有改变挂载的权限。开始前以实际 Camera UID/GID/补充组检查根目录。

## 录制 RPC

`marvin_msgs/srv/VideoCapture` 的名称和消息定义不变：

- `start_stop=true`：`save_dir` 必须为非空绝对目录，处于授权根内。通常为
  `<BAG_STORAGE_ROOT>/recorded_bags/<session>/video`。不添加另一份默认路径。
- `start_stop=false`：继续允许空 `save_dir`。
- 失败返回 `success=false`，消息包含请求路径及缺少上下文、权限、挂载或非法路径等原因。

请求不能包含 `..`，会话目录不能通过符号链接跳出根。目录以当前服务身份创建，
并通过打开的目录 FD 固定 MCAP 写入位置，保持到异步 writer 结束；元数据中的
MCAP 相对路径保持可移植。输出编码、码率、分辨率、分段与时间戳语义不变。

## 存储未就绪

缺少公共根、目录不存在、不可写或不安全时，启动继续提供采集和预览。Docker 不
为缺失路径创建宿主目录，也不挂载替代路径。开始录像会明确失败。provider 的
`runtime.recording_storage` 包含 `root/ready/code/reason/device/inode`，运行元数据
位于 `/var/lib/apex-camera/runtime/storage.json`，不构成第二份路径设置。
旧 Core 的公共路径可能仍链接到登录用户的私有配置目录，Camera 服务账户无法
读取。该权限错误、公共文件格式错误或存储状态不可读只影响录像诊断，不能使
`runtime` 整体失败：`signaling` 和 `streams` 仍返回，前端可继续连接 WebRTC。
Core 后续应按新契约发布到可读取的公共目录；Camera 不通过开放 Core 私有目录
或加入登录用户组来绕过权限。
安装阶段 Core 存储准备失败也会输出原始错误和警告并继续安装预览能力；Camera
账户、共享组及运行目录本身的契约检查仍须成功，录像时仍检查实际权限。

已准备根的设备/目录身份在启动及开始录像时检查；运行后路径替换要求受控重启。
预览模式启动后恢复磁盘也需重建容器，期间预览中断。Camera 不自动挂载磁盘，
不递归更改数据权限。沿用 Core 的 `apex-recording` 共享目录准备流程。
仅凭根路径无法推断管理员期望的外置磁盘身份；如果挂载点下面仍存在同名可写目录，
部署侧仍需确保 Core 存储准备/挂载检查完成，不能以目录存在代替磁盘挂载验收。

## 升级与兼容

1. 先升级 Core，确认 `grep '^export BAG_STORAGE_ROOT=' /etc/apex/module-runtime.env`
   显示当前运行配置的根；不要发布尚未 Apply 的候选。
2. 升级 Camera。新安装和重装仍默认选择 Docker，不启动服务。
3. 相机 schema 移除 `recorder.directory`。旧配置读取时生成不含该字段的新候选；
   旧 applied revision、历史和旧录像保留，回滚历史时同样忽略旧路径字段。
4. 旧 `/etc/apex/camera-runtime.json` 中 `recording_parent` 可以保留，但不再读取。
   不移动或删除现有录像，不自动把旧 Camera 路径写回 Core。
5. 独立部署可无 Core 预览；录像需部署侧显式提供公共上下文、合法存储和本次
   `save_dir`。旧 Core 只有 ROS 字段时，录像不可用，不回退到 shell/旧配置路径。

代码自动化验证与实机联合验收分开记录。此更新本身不证明现场已升级、挂载、
完成相机采集或联合录像；安装及启动由操作者执行。
