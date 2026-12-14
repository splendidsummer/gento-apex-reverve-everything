# Camera Docker clean-stop status contract

Document version 1.0; date 2026-10-15. Camera1.0.0 engineering candidate,
Core1.1.7.1/APIv1/config schema3. Base: ../API.md. Source implemented;
installed original-UI validation is recorded separately, not assumed here.

## Change, compatibility and migration

Original UI Stop physically closed Camera with container exit0 but foreground
Compose returned130 while systemd was deactivating. The Camera-owned foreground
runner now treats130/SIGINT as success ONLY when unit is deactivating AND the
actual Camera container is exited, not running, exit0. Startup interrupts,
unexpected exits, running containers, nonzero container exits and Docker/control
errors remain failures. No unconditional SuccessExitStatus130 is introduced.
No grace/finalize timeout, recording data, route or frontend asset changes.
Use matching Camera validation Deb; no runtime rebuild or client migration.

## Common transport/authentication/schema

Trusted-site existing Backend authentication remains; no new token/header is
required by Camera. Requests and HTTP responses application/json; no new
mandatory headers. WebSocket uses existing HTTP Upgrade, no new subprotocol.
Error payload remains {detail:string} or existing upstream validation detail.
ModuleStatus retains id/name/description/service/state/load_state/unit_file_state/
active_state/sub_state/result/fragment_path/timestamps strings, exec_main_pid and
exec_main_status integer or null, healthy boolean or null, error boolean and
optional runtime/runtime_service/container_name strings. State reflects actual
running/stopped/starting/stopping/failed/unknown, not fabricated UI state.

## POST /api/v1/modules/camera/start

Purpose: synchronously start selected installed Camera executor. No path/query
parameters, no request body. Example: POST /api/v1/modules/camera/start.
200 schema {ok:true,data:{action:"start",module:"camera",service:string,
status:ModuleStatus}} after actual readiness; example status subset
{state:"running",active_state:"active",error:false}. Unknown module404,
real start/Docker/health failure500 {detail:"actual diagnostic"}. Existing unit
start90s, readiness45s bounds retained; client should query status after a timeout,
not repeatedly start or fall back while devices may be owned.

## POST /api/v1/modules/camera/stop

Purpose: synchronously stop selected Camera. No parameters/body. Example:
POST /api/v1/modules/camera/stop. Existing 200 envelope
{ok:true,data:{action:"stop",module:"camera",service:string,status:ModuleStatus}}.
A verified clean stop has state:"stopped",active_state:"inactive",error:false.
True failures remain exposed in actual status/result and existing control errors;
404 unknown module,500 command/control failure with detail string. The existing
SIGINT/20s Camera stop allowance and35s unit stop budget remain. This is not an
asynchronous task interface and does not report stopped before actual exit.

## GET /api/v1/modules/camera/status

No parameters/body; existing 200 {ok:true,data:ModuleStatus}, e.g.
{ok:true,data:{id:"camera",state:"stopped",active_state:"inactive",error:false}}
(abbreviated ModuleStatus). Unknown module404; true infrastructure errors500.
Status queried during stop may be stopping; after verified completion it must
match the real container/unit. No new polling requirement or status field.

## Logs and status WebSocket

GET /api/v1/modules/camera/logs?lines=200, lines1..2000, no body;
200 {ok:true,data:{module:"camera",service:string,lines:integer,logs:[string]}}.
Example logs:["actual Camera diagnostic"].404 unknown,422 invalid query,
500 actual journal/control error; no synthetic logs. Foreground stdout/stderr
still flow to unit journal through the runner.
GET /ws/v1/logs/camera upgrades101 and emits unchanged
{type:"log",module:"camera",service:string,line:string}; no parameters/body.
Unknown module error frame/1008, actual failure {type:"error",message:string}/1011.
GET /ws/v1/modules upgrades101 and emits {type:"module_status",data:[ModuleStatus]}.
Existing clients reconnect on closure with the same route; idle silence does
not imply successful recording or failed start. No new heartbeat protocol.

## Verification

Negative cases require no masking of startup130, active-unit130, running container,
container130/137 or other Compose errors. Positive case requires all three
independent conditions: requested deactivation, container stopped, exit0.
Original UI before-fix sample: HTTP2009.295817s/containerexit0/unitfailed130;
Start2008.500270s/real frames/real101logs. After-fix installed/UI results must be
recorded separately; source tests do not upgrade original UI acceptance.
