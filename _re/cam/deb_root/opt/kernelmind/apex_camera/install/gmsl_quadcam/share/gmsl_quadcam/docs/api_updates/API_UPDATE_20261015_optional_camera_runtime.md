# Optional Camera Docker execution contract

Document version1.0. Date2026-10-15. Applicable Camera1.0.0 candidate,
Core1.1.7.1/APIv1/config schema3. Base: [Camera API](../API.md), and existing
Apex_backend docs/API.md at16dede3effac63122a7717c85fc9628c5bd043e8.

## Change and compatibility

Implemented source adds an optional Camera-owned Docker systemd executor;
default native execution and all existing routes/schemas remain. No Frontend
upgrade, new heartbeat or asynchronous job protocol. Source implementation and
isolated tests are distinct from future installed Core/UI physical validation.
No new endpoint is implemented by Camera. Generic Backend remains authoritative
for exact envelope/status fields and authentication. HTTP example host is an
isolated approved development target, not an instruction to control hardware.

Authentication: existing trusted-site Backend API has no added Camera-specific
credential/header. Preserve the site's existing access controls. HTTP responses
and examples use application/json; requests below have no body. Accept:
application/json is optional; no new required headers. WebSocket uses normal
HTTP Upgrade; no new subprotocol or auth token is introduced.

## Lifecycle endpoints

| Method and path | Purpose | Parameters / request |
|---|---|---|
| POST /api/v1/modules/camera/start | Start selected Camera executor | No path/query parameters or body |
| POST /api/v1/modules/camera/stop | Graceful Camera stop | No parameters or body |
| POST /api/v1/modules/camera/restart | Existing stop/start operation | No parameters or body |

Example: `curl -X POST http://development-host:8080/api/v1/modules/camera/start`.
These are synchronous control operations. A selected optional Docker unit
prepares current configuration/mounts, refuses an active old executor, performs
the existing bounded N1100 host Argus preparation, runs foreground Compose and
checks real container/ROS graph readiness before start completes. Unit start
budget90s, current readiness wait45s; existing Core/client timeout remains
unchanged and must be verified during integration. Stop uses SIGINT and existing
20s Camera grace; unit stop budget35s. No early success or new async task ID.
Readiness does not itself prove frames, video quality or successful MCAP finalize.

HTTP200 success schema remains `{ok:true,data:{action:string,module:string,
service:string,status:ModuleStatus}}`; action is the requested start/stop/restart,
module camera; service reflects selected unit. ModuleStatus retains upstream
fields for actual systemd/container state and health, without a new mandatory
field. Illustrative envelope (status shown partially):
`{"ok":true,"data":{"action":"start","module":"camera","service":"apex-camera-docker.service","status":{"id":"camera","active_state":"active","sub_state":"running","error":false}}}`.

Unknown/not-registered module uses existing404/detail behavior. Actual lifecycle
failure remains500 with detail string, e.g.
`{"detail":"Host Camera is not stopped: active"}` or a systemd failure containing
the actual renderer/Compose error. Invalid missing permissions/config/root/image
must not be converted to success. No new error code/schema is added. Exact outer
wording is Backend-owned. Do not automatically retry/fallback onto devices that
may still be owned by an executor after a timeout; query state first.

## Status and health

GET /api/v1/modules/camera/status: no request/query/body. HTTP200 existing
`{ok:true,data:ModuleStatus}`. Example subset:
`{"ok":true,"data":{"id":"camera","active_state":"inactive","error":false}}`.
GET /api/v1/modules/camera/health: no request/query/body. HTTP200 existing
`{ok:true,data:{module,process_state,state,healthy,returncode,output}}`, e.g.
`{"ok":true,"data":{"module":"camera","process_state":"running","state":"healthy","healthy":true,"returncode":0,"output":"Camera ROS node and image topic are available"}}`.
A nonzero health command produces unhealthy, not fabricated running/healthy.
Unknown module404, command/infrastructure failure500 detail. Existing whole
health-command bound15s and per-ROS-query4s remain. Optional host command executes
Camera's own health in the container identity/config context, not host ROS.

## Logs and WebSocket

GET /api/v1/modules/camera/logs?lines=200: query integer lines1..2000, no body.
HTTP200 existing schema `{ok:true,data:{module,service,lines,logs:[string]}}`, e.g.
`{"ok":true,"data":{"module":"camera","service":"apex-camera-docker.service","lines":1,"logs":["actual container diagnostic"]}}`.
Unknown module404, actual command/daemon error500, invalid query422, each existing
`detail` payload. Foreground Compose stdout and stderr flow to the selected
Camera unit journal. No synthetic device logs or empty-success substitution.

GET /ws/v1/logs/camera with WebSocket Upgrade: HTTP101 then existing frame
`{"type":"log","module":"camera","service":"apex-camera-docker.service","line":"actual container diagnostic"}`.
No query/request body. Unknown module emits existing error frame and closes1008;
real stream failure emits `{type:"error",message:string}` and closes1011.
Client reconnects using the same route. Idle connection need not produce frames;
original UI Connecting text may remain until a real log. This does not override
Start result. Existing disconnect cleanup is unchanged.
GET /ws/v1/modules uses existing101 and `{type:"module_status",data:[ModuleStatus]}`
frames; no Camera-specific fields or protocol required.

## Recording and mount compatibility

Existing Camera VideoCapture ROS request/response and Core record API are not
changed. Same absolute host recording path is visible through the prepared
writable parent; actual UID/GID plus apex-recording supplementary group retain
shared ACL/setgid behavior. New sibling roots stay visible. Outside-parent roots
require stopped Camera re-preparation and must fail explicitly until supported;
no silent old-root redirect. Writable HOME/log/cache are persistent. Native and
Docker executors must never own the same cameras concurrently.

## Shared response schemas

ModuleStatus is an object with existing string fields id, name, description,
service, state, load_state, unit_file_state, active_state, sub_state, result,
fragment_path, active_enter_timestamp, inactive_enter_timestamp and
state_change_timestamp; exec_main_pid and exec_main_status are integers;
healthy is boolean or null; error is boolean. Existing optional compatibility
fields runtime, runtime_service and container_name are strings and
container_health is string or null. Camera has no Robot control object.
state is one of not_installed, disabled, stopped, starting, running, stopping,
degraded, failed or unknown. Timestamp strings may be empty. Manifest status
has healthy=null until queried independently; do not infer health from active.
Examples above abbreviate ModuleStatus; these definitions supply its full shared
field types and do not add a new mandatory field.

Lifecycle data.action is start/stop/restart, data.module is camera,
data.service is the selected unit string and data.status is ModuleStatus.
Logs data.lines is the requested bounded integer; data.logs is an array of
actual text lines (possibly empty while idle). Health data.process_state uses
the same lifecycle enum, data.state is healthy/unhealthy/unknown,
data.healthy is boolean or null, data.returncode is an integer when executed,
and data.output is text. HTTP failures retain detail string or upstream
validation detail array for422. WebSocket error frames contain type=error and
message string; log frames contain type=log,module,service,line strings;
module_status frames contain data as an array of ModuleStatus objects.

## Verification status

See this task's external evidence for actual builds and hardware results. Source
contract tests cover dynamic identity, disallowed mounts, sibling revisions,
permission/daemon errors and active-executor refusal. Candidate dependency smoke,
real capture, stop/restart/finalize and original Core/UI integration are separate
gates; neither an empty stream nor these examples prove product acceptance.
