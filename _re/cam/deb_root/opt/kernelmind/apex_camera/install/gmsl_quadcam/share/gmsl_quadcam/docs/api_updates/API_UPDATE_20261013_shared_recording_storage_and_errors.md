# Camera shared recording storage and start errors API update

Document version: 1.0. Date: 2026-10-13 (Asia/Shanghai).
Applicable software: Camera 1.0.0 source candidate after `b0fe82da`, both Orin/Humble and N1100/Jazzy host-native packages. Formal Debs have not been rebuilt or installed. API/schema: ROS 2 `marvin_msgs/srv/VideoCapture`; fields unchanged. Base documents: [INTERFACES.md](../../INTERFACES.md), section 3.1, and [README.md](../../README.md), MCAP recording.

## Change summary and availability

Implemented in source: Camera logs each failed recording start at ERROR level with the requested output path, failed operation and RPC failure result. Filesystem errors include numeric errno and its description when available. The package creates the locked `apex-camera` account's `apex-recording` supplementary group on fresh install and upgrade. The Core host storage preparation action grants the group traversal on private ancestors and writable ACL on the configured bag tree. This is source state only; the currently installed formal Camera packages retain the earlier behavior.

## Compatibility and migration

The service name, request/response fields and successful recording format are unchanged. `save_dir` still overrides the packaged `/var/lib/apex-camera/recordings` default. Core's configured `BAG_STORAGE_ROOT` is preserved; no recording path is migrated. Existing recordings and arbitrary customer data are not recursively changed. `apex-camera` remains a dedicated locked account with `video` and `render` groups. The shared storage contract requires a POSIX group/setgid/default-ACL capable filesystem. A filesystem such as VFAT without that capability is rejected during setup; automatic mount-option repair is unsupported. A Camera package installed before the matching new Core package cannot provide Core-managed shared storage until the Core storage preparation action is available.

## Authentication, content type and timing

Authentication is the existing ROS graph/DDS deployment policy; this service adds no per-request authentication. Content type is ROS 2 service serialization, not HTTP. HTTP headers/statuses, path parameters and query parameters are not applicable. Camera handles each request synchronously under its recorder mutex; the writer and encoder are ready before `success=true` is returned, while frames are then recorded asynchronously. Camera sets no fixed service timeout or reconnect guarantee. Core's caller waits up to 10 seconds for a reply; a timed-out start has an uncertain remote outcome and is followed by a best-effort stop. Clients should inspect Camera logs and status before retrying.

## `/recorder/set_recording`

Method/path: ROS 2 `marvin_msgs/srv/VideoCapture` at `/recorder/set_recording`. Purpose: start or stop mosaic H.264 MCAP recording. Headers: none. Path/query parameters: none.

Request schema: `bool start_stop` (`true` starts, `false` stops), `string save_dir` (empty selects packaged `recorder.directory`). Start example: `{start_stop: true, save_dir: '/home/nvidia/BAG_STORAGE/recorded_bags/example/video'}`. Stop example: `{start_stop: false, save_dir: ''}`.

Success response schema: `bool success`, `string message`. Start example: `{success: true, message: ''}`. Stop example: `{success: true, message: ''}`. The output is `video/record_<epoch_ms>/metadata.yaml` and MCAP data files; no MP4 file is promised.

Error response: `success=false`, `message` contains a diagnostic string and no numeric API code. Examples: `{success: false, message: 'already'}`; `{success: false, message: 'create output directory: errno=13 (Permission denied): ...'}`; `{success: false, message: 'open MCAP writer: ...'}`; `{success: false, message: 'failed to allocate Recorder NVMM pool'}`. Exact OS/library wording is not stable. Camera emits an ERROR log containing `output=<requested path>`, `operation=<step>`, `result=success:false` and the response error. The operation and errno may also appear inside the error field for exceptions raised by the pipeline.

## Verification

Focused account and payload tests cover both platforms, shared group membership, package ACL dependency, and failure log source. Native source compile and an isolated cross-identity ACL/write/finalize simulation are recorded in the task handoff. Product recording remains FAIL until formal rebuild, staging and Tianzhun recording acceptance pass. No robot movement is needed for this source check.
