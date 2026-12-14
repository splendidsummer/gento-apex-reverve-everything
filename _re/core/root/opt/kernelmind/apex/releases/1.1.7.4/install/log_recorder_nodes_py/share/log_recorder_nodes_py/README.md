# In-memory rolling MCAP service log

`all_topic_log_recorder` keeps the newest whitelisted ROS messages in a
bounded in-memory ring while the robot service is active. The default window
is five minutes with a 256 MiB memory cap. When either limit is reached, the
oldest messages are discarded.

The default executable is implemented in C++ and uses serialized generic ROS
2 subscriptions. It does not deserialize messages into language-level objects
and does not write live topic data to disk. The whitelist contains both global
and robot-namespaced variants of the core Pro and Gento control topics. Tool
driver topics remain global.

On graceful shutdown, including `systemctl stop apex-robot.service`, the node:

1. removes messages older than the configured window;
2. writes the retained serialized messages to a new MCAP bag under
   `~/.ros/log/topic_log-*`; and
3. keeps at most 10 completed bags, deleting the oldest before saving the
   next bag.

Because the live ring exists only in process memory, an ungraceful process
kill or power loss does not produce a recoverable temporary bag.

The Python implementation remains available as `all_topic_log_recorder.py`.
It retains the legacy disk-segment ring behavior and can be selected manually
for recovery or comparison.

The main ROS parameters are:

| Parameter | Default | Purpose |
| --- | ---: | --- |
| `buffer_duration_sec` | `300` | Rolling history duration |
| `max_buffer_bytes` | `268435456` | C++ serialized-message memory cap |
| `log_storage_dir` | `~/.ros/log` | Completed bag destination |
| `max_log_bags` | `10` | Completed bag retention count |
| `core_allowed_topics` | YAML list | Global and robot-namespaced topics |
| `global_tool_topics` | YAML list | Tool topics that stay global |

`buffer_storage_dir` and `segment_duration_sec` remain declared by the C++
node as ignored compatibility parameters for existing launch configuration.
