# Camera executor and health environment boundary

Document1.0;2026-10-16;Camera1.0.0/Core1.1.7.1/schema3.
Base:[../API.md](../API.md); full unchanged HTTP/module/log contract:
[active config](API_UPDATE_20261016_camera_active_config.md).

## Implemented change

Camera selection changes its execution and paired package-owned health command together; custom administrator health commands remain preserved,
while preserving other module fields. Host-native health resolves explicit
APEX_CONFIG_DIR from the site EnvironmentFile as data if the host-control caller
does not inherit unit environment. It never executes bootstrap setup values.
It checks readability as apex-camera even when host-control is root.
The existing selected-platform helper loads active business/DDS settings with
Core application setup disabled. After selection Camera HOME points to its
package-owned writable state directory, while original explicit config root,
DDS/domain/namespace/recording directory remain unchanged.

## GET /api/v1/modules/camera/health

Purpose: report actual selected Camera executor health. No path/query inputs
beyond camera, no request body. Existing authentication/headers policy retained;
no Camera-added authentication or credentials. Response content-type JSON.
Synchronous existing host-control bound40s; individual Camera ROS graph queries
bounded4s, no asynchronous task or new heartbeat.
200 success example:
`{"ok":true,"data":{"module":"camera","process_state":"running",
"state":"healthy","healthy":true,"returncode":0,"output":"..."}}`.
200 unhealthy example:
`{"ok":true,"data":{"module":"camera","process_state":"running",
"state":"unhealthy","healthy":false,"returncode":78,
"output":"Camera active configuration ... failed: ..."}}`.
HTTP200 does not imply healthy. Existing404unknown-module and500host-control
error `{detail:"..."}` remain unchanged. Missing/read-denied/invalid config
remains a real nonzero check. Root readability cannot mask Camera-UID denial.
No retry hides errors or fabricates running/healthy status.

## Other existing endpoints

POST module Start/Stop with no new fields remains synchronous, existing200
`{ok:true,data:{action,module,service,status}}` and404/500 error envelopes;
GET `/api/v1/modules/camera/status`, GET logs(`lines`1..2000), and
WS `/ws/v1/logs/camera` retain their complete schemas/authentication/close codes
as documented in the linked baseline update. Recorder DDS service, HTTP record
start/stop requests/success/errors, normal finalize and client reconnect
requirements are unchanged. No frontend migration is required.

## Verification

Real low-privilege systemd launch verifies business fields, writable Camera HOME
and underlay exclusion. Bootstrap-root resolver is exercised in both actual
ROS roots without inherited unit environment. Final selected executor health
API body must show actual healthy=true alongside real frames/logs; HTTP200 alone
is insufficient. Device/source provenance is recorded in the release manifest.
