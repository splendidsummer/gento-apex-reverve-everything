# QP 控制器

日期：2026-11-12。节点顺序见 [遥操](TELEOP.md)，求解公式见 [附录：从 IKRequest 到关节角](appendix/IKRequest_QP.md)。头文件接口是观察，实现按反编译重建。

`qp_controller` 是一个 ROS 进程，里面有两层。`QpControllerCore` 是求解器，不是另一个 ROS 节点。`QPControllerNode` 只负责收话题、看门、再把结果发出去。两层都不链接 SDK。

## 1. 核心

核心的接口是普通 C++。构造时读 MJCF、`ik_tasks.yaml`、碰撞对和速度限幅，内部用 Pinocchio 和 daqp。头文件里没有 ROS 类型，也不调用 `FX_L1_*`。

每一拍调用 `step()`，做三件事：

1. 按当前关节位置 `q` 算任务误差。任务是 frame 位姿和质心。
2. 求出关节速度 `v`。速度限幅和位置限位进 daqp 的简单边界。碰撞（最小距离 0.005 m，检测距离 0.15 m）和支撑多边形是一般不等式。
3. 用 `pinocchio::integrate` 把 `q` 推进一步。失败就把上一拍速度清掉。

反编译看到的积分步长是 `dt = 0.004` s。重建代码把 `dt` 设为 `1 / control_frequency_hz`，使积分步长和发布周期相同。这是重建选择，不是已证实的原版行为。Luna 的发布周期是 2 ms，Skye 是 4 ms。

碰撞对来自 `collision_pairs.json`，几何体名字是 MJCF 名。Pinocchio 加载后的名字不是 MJCF 原名，中间有一层映射。这层映射在原版里的做法未知。重建版映射失败会拒绝启动。

daqp 是交付二进制使用的求解器，源码随包放在遥操工程的 `third_party/`。换求解器会改变「速度限幅当作简单边界」和失败时清零速度这两条行为。

## 2. 离线是什么意思

离线指的是：给它模型文件和一组目标位姿，循环调用 `step()`，就能得到一串关节角。不需要 ROS 图，也不需要头显或控制器连着。

重建里的 `qp_core_benchmark` 就是这么跑的：把左手目标从 home 挪开，跑 1000 步。这个基准程序是重建时加的，1.1.7.4 的交付包里没有它。交付包里能离线调用的是核心本身的接口：安装出去的头文件，加上 `libqp_controller_core.a` 里的实现。

调用顺序是：构造 `QpControllerCore`，用 `set_named_task_target` 或 `set_named_task_relative_target` 写入目标，然后反复 `step()`，从 `StepResult::q` 读关节角。相对任务的目标写在根帧系里，例如躯干系下的手。`step()` 不检查头显、反馈新鲜度或 `go_home`。

## 3. ROS 包装

ROS 包装才和机器人有关。它在自己的定时器里决定这一拍叫不叫 `step()`。共同条件是：反馈还新鲜，机器人处于可动模式，上电后的 `go_home` 已经完成，mux 源是 teleop、vla 或 replay，并且这一路请求还新鲜。teleop 还要头显连着，并且 `go_home` 之后重新使能。门没开时不往下游发跟随指令。

通过之后，包装把 `control/ik_request` 写成核心的任务目标，再把算出来的 `q` 拆成 `control/qp_controller/joint_cmd_A`、`joint_cmd_B`、`joint_cmd_body`、`joint_cmd_head`。`joint_cmd_body` 里升降在前。这四路还要等 `joint_cmd_mux` 选中 teleop 源，才会进 `marvin_robot_node`。

下面这些都在包装层，不在 `step()` 里：

| 包装层拥有的事 | 做什么 |
|---|---|
| `go_home` | 服务 `control/go_home`。把求解器里的 `q` 用 smoothstep 拉回 MJCF home。完成之前不输出跟随指令 |
| 接管对齐 | 切回 teleop 或重启时，用机器人反馈、mux 的 `latest_joint_cmd` 或切换种子重新锚定 `q`，而不是对齐到模型 home |
| `teleop_mode` | 按连续自由度段把速度锁成零：0 全身、1 仅双臂、2 双臂加头、3 双臂加躯干。解冻时用速度斜坡 |
| 底盘闭环 | 用 `info/base_local_odom` 修正目标。机制在二进制里能看到；滤波和钳位的具体系数在重建里有推断成分 |
| 发布前平滑 | 二阶平滑。重建版默认权重是 0，也就是直通。这个默认值是自选的 |

手任务若相对躯干，包装用 `set_named_task_relative_target` 直接给躯干系目标。Skye 的 `body_height_only` 只采用躯干和骨盆目标的高度，姿态留在使能时刻。

## 4. 源码落点

| 这一层 | 打开 |
|---|---|
| 核心 | [`qp_controller_core.hpp`](../../src/teleop/src/marvin_qp_controller/include/marvin_qp_controller/qp_controller_core.hpp)、[`qp_controller_core.cpp`](../../src/teleop/src/marvin_qp_controller/src/qp_controller_core.cpp) |
| ROS 包装 | [`qp_controller_ros2_wrapper.cpp`](../../src/teleop/src/marvin_qp_controller/src/qp_controller_ros2_wrapper.cpp) |
| 离线基准（重建新增） | [`qp_core_benchmark.cpp`](../../src/teleop/src/marvin_qp_controller/src/qp_core_benchmark.cpp) |
| daqp | [`third_party/daqp`](../../src/teleop/src/marvin_qp_controller/third_party/daqp) |
| 机型任务与频率 | [`config/`](../../src/teleop/src/marvin_qp_controller/config) |
