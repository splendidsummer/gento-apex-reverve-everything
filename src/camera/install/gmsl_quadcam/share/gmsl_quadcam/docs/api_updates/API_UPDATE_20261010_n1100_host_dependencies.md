# N1100 host-native Camera media dependency contract

Document version: 1.0. Date: 2026-10-10.
Applicable software: Camera1.0.0 local validation candidate; Ubuntu24/Noble,
ROS2 Jazzy, L4T38.4, CUDA13/sm_110. Manifest schema3. Base API document:
[README.md](../../README.md), per-camera compressed output and topic reference.
Immutable marvin_msgs source b13cab0718fa2acfde9cd8dcaf87d33ee843fa42,
tree205acddd064608488767360ec3936f3072cf240d; wire schemas unchanged.

## Implemented change and compatibility

The N1100 Deb declares NVIDIA nvJPEG13, NPP13, CUDA13 and OpenCV4.8 runtime
packages, required L4T38.4 multimedia plugins and Jazzy components. A supported
customer host must enable the signed JetPack BSP r38.4 repository; installation
uses APT dependency resolution, not manual library copying or a Runtime tar.
The native builder selects NPP13 explicitly. Validation uses the same public
entrypoint with --validate-only, package Version1.0.0 and .validation.deb filename;
candidate manifest hashes distinguish uncommitted source from its frozen base.
Formal availability requires USER source freeze/build/release. No source pin,
ROS schema, publisher architecture or protocol change is introduced.

Migration: use APT to install the Deb on the supported platform. Existing
CUDA12 libraries may remain for other packages; Camera must link to CUDA/NPP13.
For legacy kernelmind-apex versions below1.1.7.1, a bounded Debian Replaces
transfers overlapping Camera-owned files to this package; Core is not removed.
Current Core versions must already exclude concrete Camera implementation.
No cross-major symlink is supported. Camera runs as apex-camera:apex-camera,
video/render groups. Customer wiring remains an explicit supported configuration
override; source defaults are not inferred from Linux video node numbers.

## Authentication, serialization and lifecycle

Authentication is deployment ROS graph/DDS policy; no per-message or HTTP
authentication is added. Content type is ROS2 serialized CompressedImage or
CompressedVideo. Methods below are ROS publish/subscribe; HTTP headers, HTTP
statuses, URL query/path parameters, request bodies and REST error codes are
not applicable. No HTTP/API/control socket is added. Consumers subscribe to
asynchronous streams and bound their own wait; no fixed first-frame timeout,
delivery guarantee or automatic subscriber reconnect guarantee is implemented.
After a Camera restart consumers must rediscover the publisher. Existing latest
frame queues can overwrite old frames under load. WebRTC Product E2E remains
separate from native publisher startup validation.

## Endpoint group: per-camera compressed image

Method: ROS publish/subscribe. Paths:
`/camera/left_eye/image_raw/compressed`,
`/camera/right_eye/image_raw/compressed`,
`/camera/left_wrist/image_raw/compressed`,
`/camera/right_wrist/image_raw/compressed`.
Purpose: JPEG color frames when camera_stream_codec=mjpeg; headers/query/path
parameters: none. Request schema: no RPC request; subscription example:
`ros2 topic echo /camera/left_eye/image_raw/compressed --once`.
Success schema: sensor_msgs/msg/CompressedImage, header{stamp{sec,nanosec},
frame_id}, format string, data uint8[]. Example:
`{header: {stamp: {sec: 1, nanosec: 0}, frame_id: left_eye}, format: jpeg, data: [255,216,...]}`
(data abbreviated; real bytes are a complete JPEG). There is no success status.
Dimensions are encoded in JPEG and selected by h264_output_width/height.
Errors: absent nvjpegenc provider prevents MJPEG pipeline initialization;
empty/failed output is diagnosed in Camera/GStreamer logs, not a ROS error reply.
Example diagnostic: `dlopen: Failed to load jpeg library for Tegra Acceleration`.

## Endpoint: `/quad_tile/jpeg/compressed`

Method: ROS publish/subscribe. Purpose: processed JPEG mosaic, on demand while
subscribed and mjpeg.publish=true. Headers/query/path parameters: none.
Request: subscription, no RPC body. Example:
`ros2 topic echo /quad_tile/jpeg/compressed --once`.
Success schema: sensor_msgs/msg/CompressedImage as above, frame_id=quad_jpeg,
format=jpeg, complete JPEG data; default dimensions640x360, quality55.
Example: `{header: {stamp: {sec: 1, nanosec: 0}, frame_id: quad_jpeg}, format: jpeg, data: [255,216,...]}`.
Errors have no status/code/reply. If nvjpegenc tee initialization fails, the
existing pipeline can continue without JPEG and logs:
`[MJPEG] nvjpegenc branch unavailable; /quad_tile/jpeg/compressed will not publish`.
The declared dependency closes the known missing-provider cause; it does not
promise recovery from unrelated hardware or encoder faults.

## Endpoint group: H.264 color output (unchanged fallback selection)

Method: ROS publish/subscribe. Paths `/camera/{left_eye,right_eye,left_wrist,right_wrist}/image_h264`
(four concrete slot topics, no runtime path parameter). Purpose: encoded color
when camera_stream_codec=h264. Headers/query parameters: none. Request: no RPC
body; example `ros2 topic echo /camera/left_eye/image_h264 --once`.
Success schema: foxglove_msgs/msg/CompressedVideo, timestamp{sec,nanosec},
frame_id string, format string, data uint8[]; example:
`{timestamp: {sec: 1, nanosec: 0}, frame_id: left_eye, format: h264, data: [0,0,0,1,...]}`.
No status/error reply. NVENC/capture failures appear in logs and interrupted
frames; no new numeric error codes. QuickView consumes the existing native
media pipeline and Chromium libwebrtc publisher; gstreamer-nice is not a
publisher prerequisite. Optional Python viewer parity is unsupported by this
runtime closure claim. The recorder service contract in the base and prior API
update is unchanged; no new requests/responses or timing semantics.

## Verification notes

Validation must prove native Jazzy marvin_msgs/Camera Release/sm_110 compile,
new ELF CUDA/NPP13/OpenCV4.8 linkage, plugin loads/real encoding, package APT
dependency resolution, apex-camera lifecycle, sustained four-channel frames,
JPEG mosaic and native publisher startup, installed RUNPATH/ROS discovery and
regression. Task evidence records actual results; this document alone does not
claim formal release or ApexTeleop Product E2E. Planned/unsupported: formal
Camera Runtime delivery and Product E2E are not executed by this candidate.
