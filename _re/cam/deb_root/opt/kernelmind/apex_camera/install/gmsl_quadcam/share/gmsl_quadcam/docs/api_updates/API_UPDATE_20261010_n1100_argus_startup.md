# N1100 host Camera startup and Argus ownership

Document version: 1.0. Date: 2026-10-10. Applicable software: Camera 1.0.0
local remediation candidate, kernelmind-apex-camera-n1100, Ubuntu24/Jazzy,
L4T38.4/JetPack7.1/CUDA13. ROS message schemas are unchanged.
Base API: [README.md](../../README.md), host Camera startup and recovery.

## Change and compatibility

Implemented in this candidate: the package-owned Jazzy launcher resets
nvargus-daemon before each ROS launch using the existing exact sudoers rule.
An orderly four-camera stop can leave this BSP's VI state unusable for a new
capture, including with NVIDIA's standalone GStreamer launcher. Argus reset is
therefore a deterministic package-provisioned startup prerequisite. It is not
an undocumented engineering setup step. The Camera ROS process remains
apex-camera:apex-camera with video/render supplementary groups.

Migration: install the corrected N1100 package and use its owned systemd
service. This service exclusively owns host Argus; concurrent independent
Argus clients are unsupported and their sessions would be interrupted by the
reset. Orin/Humble startup and all ROS wire schemas remain unchanged.
Direct source-workspace ROS launch does not acquire this packaged reset policy.
Formal release, Product E2E and concurrent Argus-client operation are not
claimed or implemented by this validation.

## Endpoint: Camera service lifecycle

Method and path: systemd StartUnit/RestartUnit for apex-camera.service, invoked
as `systemctl start apex-camera.service` or `systemctl restart apex-camera.service`.
Purpose: start the package-owned host-native four-camera and QuickView/publisher
path. Authentication: existing host root/systemd authorization; the unprivileged
Camera account can invoke only `/usr/bin/systemctl restart nvargus-daemon.service`
through its package-provisioned passwordless sudo rule. No general root shell
is granted. HTTP authentication, content type, headers, URL path/query parameters,
HTTP statuses and request/response bodies are not applicable to systemd.

Request schema/example: the systemd unit name, e.g.
`sudo systemctl restart apex-camera.service`. Existing optional readable
APEX_CAMERA_CONFIG_FILE overrides retain their existing YAML schema.
Success response: systemctl exit status 0 means the Type=simple service was
started; it does not guarantee a first frame. Example:
`systemctl is-active apex-camera.service` returns `active`. Actual readiness
requires Camera health/ROS frame observation. ROS streams remain asynchronous.

Startup executes `timeout 20 sudo -n /usr/bin/systemctl restart nvargus-daemon.service`;
only after success does it wait three seconds and execute ROS launch. Failure
returns a nonzero launcher status and does not start ROS. Timeout returns 124;
other failures preserve the command's nonzero exit status. Example error:
`sudo: a password is required` indicates unavailable scoped privilege. The
unit's existing Restart=on-failure/RestartSec=3 may retry a failed launcher.
ROS first-frame/reconnect timing remains the existing asynchronous contract;
clients must rediscover after restart. Service start success is not a media
success status, and subscriber reconnection is not automatically guaranteed.

Stop uses the existing SIGINT and 20-second systemd bound. Components release
consumers, capture owner and ROS context before process finalization. Stop does
not reset Argus; the next packaged launch performs the reset.

## Verification

Launcher regression covers Jazzy successful reset, fail-closed reset failure,
and Humble startup without reset. Real N1100 validation must prove package
install/account policy, actual start/restart, four sustained decoded H.264
streams, JPEG mosaic, native publisher input, and clean shutdown in both cycles.
Platform daemon PID changes are intentional; restoration checks its enabled/
active state and unchanged configuration, not preservation of its old PID.
