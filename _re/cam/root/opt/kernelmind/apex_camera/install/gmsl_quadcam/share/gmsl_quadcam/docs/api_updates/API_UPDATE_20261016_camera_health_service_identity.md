# Camera health service identity delegation

Document1.0;2026-10-16;Camera1.0.0/Core1.1.7.1/schema3.
Base:[../API.md](../API.md); full unchanged HTTP/module/log contract:
[active config](API_UPDATE_20261016_camera_active_config.md).

## Historical correction

The earlier health-boundary document described a user-namespace attribution.
The target actually reports PrivateUsers=no. The confirmed failure is direct
runuser UID switching returning EPERM in the host-control execution context;
no unproven flag attribution is required for this fix. The previous direct
UID-switch implementation failed its real product health test and is superseded.

## Implemented change

Camera selection changes its execution and paired package-owned health command together; custom administrator health commands remain preserved,
while preserving other module fields. Host-native health resolves explicit
APEX_CONFIG_DIR from the site EnvironmentFile as data if the host-control caller
does not inherit unit environment. It never executes bootstrap setup values.
It checks readability as apex-camera even when host-control is root: a fixed
Camera-owned apex-camera-health.service oneshot runs the check under PID1,
because the existing host-control sandbox rejects a direct UID switch to
the host Camera account. No Core sandbox is relaxed. The oneshot has no
Camera/Argus start dependency and only reads configuration and ROS graph.
The host wrapper returns the real systemctl check result, with child errors
from its journal; it does not create a fake healthy state.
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
"state":"unhealthy","healthy":false,"returncode":1,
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

## Identity and verification boundary

Host default health command is the Camera-owned camera-host-health wrapper.
It synchronously starts only apex-camera-health.service, a fixed oneshot with
User/Group apex-camera, NoNewPrivileges and private devices. PID1 owns the
identity change; the host-control sandbox is unchanged. The service has no
Camera/Argus/Robot/Teleop/Tool start dependency or install target. Failures remain
nonzero, with the child journal available for diagnosis. Docker health runs
inside its existing non-root Camera container without this host delegation.
Administrator-supplied health commands remain preserved by executor selection.

Two real systemd services in isolated matching Humble/Jazzy roots verify the
role delegation from a caller without CAP_SETUID/CAP_SETGID. Only final ROS
graph commands are recorders; this is not physical Camera evidence. Exact
installed packages must additionally pass real frames and product healthy=true.

For Host health, public returncode is the actual host-wrapper exit status
(nonzero1 on a failed systemd check); the child cause such as exit78 remains
in the journal/output. Docker health still propagates its actual docker-exec
status. This is not a fixed error-code enumeration; healthy/state remain the
existing semantic fields.
