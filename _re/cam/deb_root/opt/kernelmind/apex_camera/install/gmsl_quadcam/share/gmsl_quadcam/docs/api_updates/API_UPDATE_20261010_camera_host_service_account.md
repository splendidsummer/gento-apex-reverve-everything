# Camera host service identity and recorder destination API update

Document version: 1.0. Date: 2026-10-10 (Asia/Shanghai).
Applicable software: Camera 1.0.0, Orin/Humble and N1100/Jazzy host-native Debs.
API/schema: ROS 2 `marvin_msgs/srv/VideoCapture`, immutable source pin
`b13cab0718fa2acfde9cd8dcaf87d33ee843fa42`; schema unchanged.
Base contract: [README.md — MCAP recording](../../README.md#MCAP-录像), the
repository's existing API documentation (no prior `docs/API.md`).

## Change summary and availability

Implemented in the local Camera packaging candidate: the host-native service
executes as a package-created, locked non-login `apex-camera:apex-camera`, with
video/render access. Its packaged factory recorder directory is
`/var/lib/apex-camera/recordings`, mode 0750 and owned by that identity.
ROS logs use `/var/log/apex-camera`; ROS state, cache and runtime state use
Camera-owned directories. Source-workspace launches retain their prior default.
This is implemented source, not a remote-frozen or formally installed release.

## Compatibility and migration

No request/response fields, service names or marvin_msgs source pin change.
Calls with an empty `save_dir` use the new factory directory in host Debs.
Previously recorded files are neither moved nor deleted. Explicit destinations
and customer `recorder.directory` overrides still apply, but must be writable
and traversable by `apex-camera`. Account setup rejects conflicting identities
rather than adopting an unrelated login user; configure fails until an
administrator resolves the conflict. Removal/purge retains the system account
and persistent data. The package has no Camera Runtime formal-build dependency.

## Authentication, transport and execution

Authentication: ROS graph/DDS deployment policy; this service adds no HTTP or
per-request authentication. It executes with the host Camera service identity,
not with the caller's UID. Content type: ROS 2 service serialization of
`marvin_msgs/srv/VideoCapture`; examples below use ROS CLI YAML. HTTP headers,
HTTP methods/statuses, URL path/query parameters and HTTP error codes are not
applicable. No REST endpoint is added. Upper-level Apex APIs are unchanged.

## Endpoint: `/recorder/set_recording`

Method: ROS 2 service request/reply. Purpose: start/stop MCAP recording of the
processed mosaic H.264 `sensor_msgs/msg/CompressedImage` stream at
`/recorder/quad_tile/compressed_undistorted` (stored in the bag, not an ordinary
ROS Publisher). Path parameters: none. Query parameters: none. Headers: none.

Request schema:

```text
bool start_stop  # true starts; false stops
string save_dir # empty uses recorder.directory; otherwise an output directory
```

Start example (uses the new packaged default):

```bash
ros2 service call /recorder/set_recording marvin_msgs/srv/VideoCapture \
  "{start_stop: true, save_dir: ''}"
```

Stop example:

```bash
ros2 service call /recorder/set_recording marvin_msgs/srv/VideoCapture \
  "{start_stop: false, save_dir: ''}"
```

Success schema (ROS reply, no HTTP status):

```text
bool success
string message
```

Successful start example: `{success: true, message: ''}`. Stop returns
`success: true`; no newly defined message/code is promised.

Errors use the same reply with `success: false`; there is no numeric error code.
Implemented examples:

- Already recording: `{success: false, message: 'already'}`.
- Invalid limits: `{success: false, message: 'recorder.gop must be positive uint32 and bagfile limits non-negative'}`.
- Allocation failure: `{success: false, message: 'failed to allocate Recorder NVMM pool'}`.
- Filesystem/encoder failure: `{success: false, message: '<runtime exception text>'}`,
  including inability to create an unwritable destination. Exact OS-specific
  filesystem error text is not a stable code.

The callback is synchronous and serialized by the recorder mutex. It replies
after writer/encoder setup or stop. Recording continues asynchronously after a
successful start. No fixed recorder RPC timeout or reconnect guarantee is
implemented. Callers should bound their own wait and recheck service availability
after Camera restarts. systemd retains the existing 90-second startup and
20-second stop limits; these are service lifecycle limits, not RPC timeouts.
Automatic retry of a timed-out recording start is unsupported because completion
may be uncertain. No new recording or protocol feature is planned in this task.

## Verification

Focused tests cover identity rejection, real isolated sysusers idempotency,
both package paths, required policy payloads and missing lifecycle failure.
The remediation task records actual native builds, validation Debs, live systemd
account/device/path checks and host restoration. Bounded service startup checks
prove the account contract; they do not claim full recording, frame-delivery,
WebRTC product E2E or formal delivery validation.
