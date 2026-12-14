# Camera Host underlay isolation and Orin engineering package pairing

Document version: 1.0. Date: 2026-10-15. Applies to Camera 1.0.0 engineering
source candidate, existing Core 1.1.7.1/API v1 and deployed config schema.
Base: [docs/API.md](../API.md). Implemented source and isolated tests only;
Orin hardware and original UI acceptance require a released window.

## Change, compatibility and migration

Camera native unit and Camera-owned rendered Compose provide the existing
`APEX_WS_SETUP=/dev/null` setting. Camera health explicitly uses it while sourcing
the existing shared config/DDS helper. The helper does not source Core's host
overlay; Camera still loads its required platform ROS and Camera overlay.
Required ROS/Camera setup failures remain errors; stderr is not suppressed.
This prevents an unrelated Core Humble prefix from contaminating native Jazzy
Camera or introducing stale workspace paths. No Core/helper source changes.

Orin r5 Runtime bytes remain unchanged; its existing launcher understands the
environment switch. New Orin validation Deb pairs with the actual r5 tag using
a validation-only builder input. Formal source/image policy is unchanged.
Native Host remains default; no automatic Camera start or fallback.
No route, request, response, authentication, log frame or Frontend changes.

## Common transport and schemas

Authentication: existing trusted-site Backend policy, no new Camera token/header.
HTTP JSON uses `Content-Type: application/json`, `Accept: application/json`.
No required path/query parameter unless listed; no body for these module APIs.
WebSocket uses standard HTTP Upgrade, no new subprotocol or heartbeat.
`ModuleStatus` retains id/name/description/service/state/load_state/unit_file_state/
active_state/sub_state/result/fragment_path/timestamp strings, nullable integer
exec_main_pid/exec_main_status, nullable boolean healthy, boolean error and
existing optional runtime/runtime_service/container_name fields.
`state` reflects actual starting/running/stopping/stopped/failed/unknown.
Examples with shortened status objects are explicitly excerpts.

## POST /api/v1/modules/camera/start

Synchronously start the selected executor. No body or parameters. Example:
`POST /api/v1/modules/camera/start` with headers above.
200 schema: `{ok:true,data:{action:"start",module:"camera",service:string,status:ModuleStatus}}`.
Success example excerpt:
`{"ok":true,"data":{"action":"start","module":"camera","service":"apex-camera-docker.service","status":{"id":"camera","state":"running","error":false}}}`.
Unknown module404; true setup/start/health/Docker failures500
`{"detail":"actual diagnostic"}`; no new error code. Unit start90s/readiness45s
bounds retained. Timeout requires checking actual status before retry, not
assuming success, repeatedly starting or launching another executor.

## POST /api/v1/modules/camera/stop

Synchronously stop the current executor and allow graceful finalization.
No body/parameters. Example: `POST /api/v1/modules/camera/stop`.
200 schema `{ok:true,data:{action:"stop",module:"camera",service:string,status:ModuleStatus}}`.
Success excerpt:
`{"ok":true,"data":{"action":"stop","module":"camera","service":"apex-camera-docker.service","status":{"id":"camera","state":"stopped","error":false}}}`.
404 unknown module; actual control failures500/detail string; failed unit/container
remains visible in status. SIGINT/20s container grace/35s Docker-unit budget
unchanged. Compose130 normalization still requires requested deactivation AND
actual stopped container exit0; other130/crash/timeout/errors are not hidden.

## GET /api/v1/modules/camera/status

Synchronous actual status, no body/parameters. Example:
`GET /api/v1/modules/camera/status`.200 `{ok:true,data:ModuleStatus}`;
excerpt `{"ok":true,"data":{"id":"camera","state":"stopped","error":false}}`.
404 unknown module; actual infrastructure errors500/detail string.
No new status cache, timing promise or asynchronous task API.

## GET /api/v1/modules/camera/logs

Synchronous journal log snapshot; optional `lines` integer1..2000, default200.
Example `GET /api/v1/modules/camera/logs?lines=200`, no body.
200 `{ok:true,data:{module:"camera",service:string,lines:integer,logs:[string]}}`.
Example `{"ok":true,"data":{"module":"camera","service":"apex-camera.service","lines":200,"logs":["actual Camera diagnostic"]}}`.
404 unknown module,422 invalid query,500 actual journal/control error with detail.
Both real stdout/stderr remain visible, no synthetic logs or suppressed warnings.

## GET /ws/v1/logs/camera (Upgrade)

No body/query parameters. HTTP101 then asynchronous real
`{type:"log",module:"camera",service:string,line:string}` frames.
Example `{"type":"log","module":"camera","service":"apex-camera.service","line":"actual diagnostic"}`.
Unknown module error/1008; actual stream error
`{"type":"error","message":"actual diagnostic"}`/1011. Idle may be silent.
Clients reconnect on closure using the existing route; no new heartbeat format.

## GET /ws/v1/modules (Upgrade)

No body/query parameters. HTTP101 then existing asynchronous
`{type:"module_status",data:[ModuleStatus]}`; excerpt
`{"type":"module_status","data":[{"id":"camera","state":"running","error":false}]}`.
No new error frame/close code or connected field. Existing polling/reconnect
behavior retained. A handshake alone is not proof of real state/log frames.

## Verification and exclusions

Isolated tests run the actual shared helper semantics with an intentionally
wrong Core prefix and verify prevention on Humble/Jazzy, while required ROS
setup failures still fail. Existing ACL, health-env, reused-container readiness
and contextual clean-stop tests are reused only at source level for Orin.
Hardware capture, metadata, installed switching, original UI and management
connection before/after restore are separate pending gates. N1100 results are
not Orin results. No test3 artifact or delivery mutation; no formal release.
