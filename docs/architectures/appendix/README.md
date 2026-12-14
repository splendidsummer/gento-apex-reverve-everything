# 附录

日期：2026-11-12。这里放架构正文里展开会过长的说明。正文仍以 [架构目录](../README.md) 为准。

| 附录 | 回答的问题 |
|---|---|
| [控制面的四档速率](RATES.md) | 90 Hz、500 Hz、250 或 500 Hz、1 kHz 各自由哪只定时器定义，以及对接时怎么取最新一帧、怎么超时丢掉 |
| [per_segment 逐帧对照](retarget_PER_SEGMENT.md) | 骨盆链式缩放和手柄贴肘，与原二进制对过的一帧 |
| [从 IKRequest 到关节角](IKRequest_QP.md) | 500 Hz 挂接并填 11 个槽，再由 `qp_controller` 求速度、积分出发给控制器的关节角 |
| [正运动学](FK.md) | 关节反馈经 Pinocchio 得到末端，再变到 tracking 系发给头显 |
