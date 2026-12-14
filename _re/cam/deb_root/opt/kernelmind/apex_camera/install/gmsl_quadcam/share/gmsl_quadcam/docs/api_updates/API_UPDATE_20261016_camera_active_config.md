# Camera active configuration and lifecycle errors

Document version: 1.0. Date: 2026-10-16. Applies to Camera 1.0.0,
Core 1.1.7.1 existing module API and configuration schema 3.
Base contract: [../API.md](../API.md). Implemented by the Camera package;
no new frontend protocol or API is introduced.

## Change and compatibility

Host ExecStartPre prepares scoped read-only ACLs for the actual Camera UID.
Generated revision directories inherit read/traverse permissions, including
normal Config Apply file creation/chmod/atomic current-link replacement.
Camera has no config/state/history write grant. Docker uses the same preparer.
The launcher checks actual readable runtime and Camera YAML, matching recorder
directory and revision; after the existing helper it verifies actual loaded
values. Exit 78 reports a configuration error; factory recording fallback is
unsupported when the active configuration cannot be consumed. Required setup
failures remain nonzero. Core underlay remains excluded.

Existing clients need no migration or new fields. Install the matching Camera
Deb and Camera Runtime before selecting Docker. Formal builds may bind an
explicit frozen development branch; clean HEAD and exact remote equality are
still required. Native/dependency cache reuse verifies original snapshots and
archive filesystems, rebuilds changed control files through Dockerfile layers,
and records original and final source provenance. It is not a native rebuild.

## Existing affected interfaces

Authentication and headers: retain the installed Core authentication policy;
this package adds no credentials or bypass. Content-Type application/json for
HTTP. The examples below describe unchanged Core 1.1.7.1 contracts; Camera
does not implement a second HTTP server.

### POST /api/v1/modules/{module}/start

Purpose: synchronously start the selected module executor. Path `module` is
`camera` for this change; no added query parameters or request fields. Request
body is absent (existing optional request handling unchanged). Existing success
status/body is unchanged; e.g. the installed Core module operation response.
On Camera config failure, the actual executor error reaches the existing HTTP
error response, with stderr `Camera active configuration ... failed: <path>: ...`.
No new error code/schema is introduced. Existing Core timeout applies; Camera
unit startup bound is 90 seconds, not an asynchronous task acknowledgment.

### GET /api/v1/modules/{module}/status

Purpose: read actual executor/health state. No body or added parameters. Existing
JSON success fields/status and Core error responses are unchanged. A running
process with invalid/mismatched config cannot pass Camera health. This does not
fabricate module running/robot feedback.

### POST /api/v1/modules/{module}/stop

Purpose: synchronously stop the current executor. No new request fields or
response fields. Normal SIGINT, recording finalize and existing timeout/error
semantics are preserved. This patch does not convert arbitrary exit 130 to
success or shorten graceful stop.

### Existing GET logs and module log WebSocket

Routes, authentication, headers, log frame schemas, reconnect behavior and
stdout/stderr forwarding remain those of installed Core. Configuration stderr
is real device-service output; no synthetic heartbeat/log drives UI state.
This package neither adds nor renames a log endpoint.

## Error examples and verification

Examples of executor stderr: `Camera active configuration check failed: ...:
[Errno 13] Permission denied`, missing required runtime key, invalid Camera YAML,
or recorder directory mismatch. Core owns HTTP status/error-envelope mapping;
it is unchanged and not redefined here. Missing ROS/Camera setup remains the
actual shell error/nonzero status.

Real isolated systemd units cover private configuration, denied reads, invalid
configuration, atomic new revisions, both ROS selections, Core setup exclusion
and setup failures. Final package/device verification is separately recorded
in the release manifest. UI recording, long quality and fresh-device install
are only PASS if separately exercised; source/offline tests do not imply them.

## Unchanged wire examples (installed Core 1.1.7.1)

No endpoint has new authentication or request fields. On the trusted existing
LAN API there is no Camera-added Authorization header.

`POST /api/v1/modules/camera/start` or `/stop`, empty body, example:
`curl -X POST http://HOST:PORT/api/v1/modules/camera/start`.
200 JSON: `{"ok":true,"data":{"action":"start","module":"camera",
"service":"apex-camera.service","status":{...}}}`. `status` is the full
existing module status object, not an abbreviated new response: it includes id,
name, description, service, state, load_state, unit_file_state, active_state,
sub_state, result, exec_main_pid, exec_main_status, fragment_path, timestamps,
healthy and error (executor-specific compatibility fields retained).

`GET /api/v1/modules/camera/status`, no body/query parameters, 200
`{"ok":true,"data":{...existing module status...}}`.
`GET /api/v1/modules/camera/logs?lines=200`, integer lines 1..2000, no body;
200 `{"ok":true,"data":{"module":"camera","service":"apex-camera.service","lines":200,"logs":["...actual log line..."]}}` (existing executor compatibility fields retained).
All these endpoints preserve 404 `{"detail":"unknown module ..."}`, executor
500 `{"detail":"...actual Camera configuration error..."}` and FastAPI request
validation 422 responses. No Camera-specific HTTP error envelope is added.

`WS /ws/v1/logs/camera`, standard Upgrade headers, no request body or new query
parameters. 101 then frames
`{"type":"log","module":"camera","service":"apex-camera.service","line":"..."}`.
Unknown module sends `{"type":"error","message":"..."}` and close1008;
executor log failure sends existing error and close1011. Reconnect remains the
existing client behavior; an idle connected stream is not fake module success.
Module lifecycle calls retain the existing host-control70s bound; service
startup90s/Hoststop20s/Dockerstop35s are service bounds, not promises of duration.
