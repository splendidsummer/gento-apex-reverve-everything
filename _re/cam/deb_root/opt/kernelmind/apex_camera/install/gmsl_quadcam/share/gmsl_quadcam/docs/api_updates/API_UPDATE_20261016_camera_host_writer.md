# N1100 Camera Host private writer backport

Document version1.0; date2026-10-16; Camera1.0.0, Core1.1.7.1, schema3.
Base:[../API.md](../API.md). Related complete unchanged endpoint/auth/schema
reference:[Camera active config](API_UPDATE_20261016_camera_active_config.md).

## Implemented change and compatibility

Actual N1100 Host sample:598 raw MCAP/internal/topic/total messages,1196
per-file metadata messages. No actual duplicate message. The already-approved
rosbag2_cpp0.26.11 patch is now Camera-private in the N1100 Deb, selected only
for native Jazzy Camera launch/health after ROS setup. Host `/opt/ros`, Core,
message/topic/timestamp/encoding and synchronous normal finalize are unchanged.
The existing Docker Runtime keeps its patched library in its own Jazzy prefix.
A missing private writer fails startup; it cannot silently use the broken host
writer. The package build verifies the library hash against patch provenance.

## Existing interfaces (no new routes or schemas)

Camera `marvin_msgs/srv/VideoCapture /recorder/set_recording` uses ROS2 DDS,
existing DDS access policy, no HTTP headers/content type, no query/path params.
Request fields: `start_stop` boolean, `save_dir` string. Start example
`{start_stop:true,save_dir:"/configured/root/recorded_bags/sample/video"}`; stop
`{start_stop:false,save_dir:""}`. Response unchanged:
`{success:true,message:""}` or `{success:false,message:"actual recorder error"}`.
The service is synchronous; stop returns after normal close/finalize. Existing
caller timeouts/reconnect apply; no asynchronous fake success or new error code.

Core POST `/api/v1/record/start`, `/api/v1/record/stop`, module lifecycle/status,
GET logs and log WebSocket keep the existing base API requests/responses,
authentication, HTTP error status and frame protocols. No frontend migration
or additional request headers are needed. Error responses remain real errors;
this fixes metadata generation rather than editing finalized historical YAML.

## Verification and deployment

Use the new N1100 Camera Deb with its paired Runtime. Private dependency is
owned by Camera and removed/restored through the package workflow. The source
backport builder supports a private output prefix; it never updates host ROS
when used for native packaging. Final device counts must independently traverse
raw MCAP records per-file/topic/total; `ros2 bag info` alone is insufficient.
Prior broken Host sample is retained. Formal install/short regression results
are recorded separately in the1016 release manifest; source tests do not imply
UI recording, long quality or all robot acceptance.
