# N1100 shared Argus per-camera output contract

Document version: 1.0. Date: 2026-10-10. Applicable Camera version: 1.0.0 local
remediation candidate, ROS2 Jazzy/Ubuntu24, L4T38.4/CUDA13/Thor. Schema versions:
sensor_msgs and foxglove_msgs as installed by Jazzy; no wire-schema revision.
Base API: [README.md](../../README.md), compressed streams/raw output reference.

## Change, compatibility and migration

Implemented in this candidate: the shared Argus launch path creates four
CameraComponent consumers of the shared NVMM channels. It previously created
only the shared capture owner and mosaic, omitting per-camera output publishers.
Each consumer reuses existing subscriber-driven compression, publication and
optional raw export. No additional Argus session is opened by a consumer.
Non-shared capture behavior and immutable marvin_msgs schemas remain unchanged.
The internal boolean component parameter shared_argus_input defaults to false;
launch sets it for shared CSI consumers. It is not a new customer YAML field.
Shared capture is limited to CSI without paired depth. Source/slot/profile
selection remains the existing customer configuration contract.
The N1100 Deb's factory wiring selects CSI sensors 0,1,2,3, matching the
supported four-channel Thor host. Shared source/Orin wiring remains 0,1,4,5;
the documented customer override remains available for different wiring.
The current packaged factory codec is h264 with four 1280x720 streams;
MJPEG descriptions/examples require explicitly selecting mjpeg.

Migration: no subscriber schema changes. Install the corrected package and
rediscover the four publishers after restart. The service uses account-owned
/var/lib/apex-camera as working directory, allowing native WebRTC diagnostics
without writing into the root-owned payload. Input mappings retain their buffer
until unmapped and the cache no longer retains capture buffers indefinitely.
Formal release is pending USER freeze/build. Product E2E remains pending.
The health command queries the graph directly, using one second of discovery
per query within the existing four-second query timeout/15-second Core bound;
it does not rely on a previously started ROS CLI daemon.
Health reasserts Camera-owned ROS/cache paths after shared Core configuration,
so Core's /var/log/apex/ros setting does not require login-user permissions.
Thor uses the Camera-owned standard ComponentManager executable with an
explicitly owned ROS context, releasing nodes/executor/context before library
finalizers and joining DDS teardown without changing the selected RMW.
Component loops use their node's context. Orin retains its existing executable.
Encoder appsink callbacks release their captured publisher when the sink is
destroyed; the JPEG sink reference acquired during setup is also released.
Consumers unload before the shared capture owner, and the container verifies
that the ROS context is released before process library finalization.
The composable container allows 12 seconds to drain before SIGTERM and another five before
SIGKILL, within the existing systemd 20-second stop bound.

## Authentication, headers, transport and timing

Authentication is existing deployment DDS/ROS graph policy; there is no HTTP
authentication or per-message credential. Transport/content type: ROS2 DDS
serialized messages of the types below. HTTP headers, URL path/query parameters,
REST methods/status/error codes, request bodies and content-type headers are
not applicable. Method for every endpoint is ROS publish/subscribe.
Streams are asynchronous, live and volatile with best-effort image QoS.
Clients must bound their first-frame wait and rediscover after restart; the
implementation does not guarantee a fixed timeout or automatic client reconnect.
Each compression/publication queue retains the latest frame and can overwrite
older work under load. The default profile requests 30 FPS, not guaranteed
delivery. No synchronous request completion status exists.

## H.264 endpoints

Paths: /camera/left_eye/image_h264, /camera/right_eye/image_h264,
/camera/left_wrist/image_h264, /camera/right_wrist/image_h264.
Purpose: per-slot encoded color when outputs.camera_stream_codec=h264.
Parameters: existing per-slot profile input/output dimensions, fps and
outputs.h264_bitrate/gop, publish_only_with_subscribers. No URL parameters.
Request schema: subscription, no body. Example:
`ros2 topic echo /camera/left_eye/image_h264 --once`.
Success schema: foxglove_msgs/msg/CompressedVideo with timestamp{sec,nanosec},
frame_id string, format=h264 and data uint8[] containing a complete Annex-B AU.
Default SH5 output resolution: 1280x720. Example (abbreviated bytes):
`{timestamp: {sec: 1, nanosec: 0}, frame_id: csi_left_eye, format: h264, data: [0,0,0,1,...]}`.
Errors have no reply status/code. A missing encoder or failed input is reported
in Camera/GStreamer logs and interrupted frames; example:
`h264 color encoder rejected an NV12 frame`. Disabled codec has no H.264 output.

## MJPEG endpoints

Paths: /camera/left_eye/image_raw/compressed,
/camera/right_eye/image_raw/compressed, /camera/left_wrist/image_raw/compressed,
/camera/right_wrist/image_raw/compressed. Purpose: per-slot color when
outputs.camera_stream_codec=mjpeg. Request: subscription, no body; example:
`ros2 topic echo /camera/left_eye/image_raw/compressed --once`.
Parameters: same profile output dimensions, outputs.mjpeg_quality and
publish_only_with_subscribers. Success: sensor_msgs/msg/CompressedImage,
header{stamp{sec,nanosec},frame_id}, format=jpeg, data uint8[] complete JPEG;
SH5 profile defaults 1280x720. Example (abbreviated):
`{header: {stamp: {sec: 1, nanosec: 0}, frame_id: csi_left_eye}, format: jpeg, data: [255,216,...]}`.
Errors have no response/status/code; missing nvJPEG13 prevents encoder startup
and is logged by NVIDIA, e.g. `Failed to load jpeg library for Tegra Acceleration`.

## Optional raw endpoints

Paths: /camera/left_eye/image_nv12, /camera/right_eye/image_nv12,
/camera/left_wrist/image_nv12, /camera/right_wrist/image_nv12.
Purpose: raw color export only with outputs.publish_raw_nv12=true, default false.
Request: subscription, no body; example `ros2 topic echo /camera/left_eye/image_nv12 --once`.
Success: sensor_msgs/msg/Image, header{stamp,frame_id}, height, width,
encoding=nv12, is_bigendian=0, step=width, data uint8[] packed Y followed by UV.
Example (data abbreviated): `{header: {stamp: {sec: 1, nanosec: 0}, frame_id: csi_left_eye}, height: 1984, width: 2560, encoding: nv12, is_bigendian: 0, step: 2560, data: [...]}`.
No success/error status/code exists. Failed NVMM mapping interrupts capture and
is logged as `shared Argus slot 0 NVMM/CUDA mapping failed`.
Mosaic, recorder and signaling API contracts remain unchanged.

## Verification

The task's real N1100 evidence must prove native clean build, four decoded
H.264 streams over 90 seconds plus a restart/30-second sample, JPEG mosaic,
native publisher input/startup, service account and clean shutdown, dependencies
and regression. Alternate MJPEG/raw modes require separate coverage and are
not claimed by an H.264-only smoke. Protocol E2E is inherited; Product E2E and
formal artifact release are not performed by this source validation.
