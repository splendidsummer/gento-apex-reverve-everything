# Camera executor selection preserves site configuration

Document version 1.0; date 2026-10-15. Applicable Camera 1.0.0 validation,
Core 1.1.7.1/API v1/config schema 3. Base: ../API.md.

## Implemented selection contract

Root-only local command `camera-select-executor {host|docker}` has no network
endpoint, authentication header or content type. Both executors must be stopped;
real Docker/service inspection errors fail explicitly. Invalid existing Camera
manifest fails without replacement. Exit 0 means selection only, never running.
Selection atomically replaces only the execution mapping, preserving enabled,
health and all administrator extensions. Docker preparation still checks identity,
image/config/mount prerequisites. Stop using the old selection before changing it.
Refresh Backend discovery with the supported config Apply workflow; no automatic
module startup or new protocol. No migration is required for native defaults.

## Existing API compatibility

No endpoint, request, successful response, authentication or log-frame changes.
The complete Camera lifecycle/status/log schemas, errors, examples, headers,
WebSocket reconnect and synchronous timeout requirements remain those in
[the optional runtime contract](API_UPDATE_20261015_optional_camera_runtime.md).
POST /api/v1/modules/camera/start and /stop accept no body or parameters and
return the existing 200 {ok:true,data:{action,module,service,status}} after the
real selected operation. Unknown module 404, actual operation failure 500 detail.
GET /api/v1/modules/camera/status has no body, 200 {ok:true,data:ModuleStatus};
GET /api/v1/modules/camera/logs?lines=200 returns existing actual log strings;
/ws/v1/logs/camera upgrades 101 and sends unchanged log frames. Existing health
command is preserved and must remain valid for the selected deployment. Runtime
Docker health inside its readiness unit is independent of the preserved UI health.
No new asynchronous task, heartbeat or early success is implemented.

## Verification

A focused selector test executes the actual script with OS boundaries isolated,
checks execution replacement and preservation of custom health, enabled and
extension fields. Installed target validation is recorded separately in task evidence.

## Generated-config permission requirement

Camera preparation grants the resolved Camera UID traversal of site ancestors,
read/traverse of generated/revisions/current, read of current runtime.env and
camera.yaml, and read-only default ACLs for future generated revisions. It does
not grant configuration write access, membership of the site user's group,
world access or recursive permissions over the user's home. Camera package
requires existing setfacl support. Failed ACL preparation fails selection/start.
This source change was prompted by actual N1100 EACCES before acquisition;
installed verification is recorded separately.

## Readiness and failed-start cleanup

Docker health now uses the container entrypoint's generated runtime environment
and suppresses rereading private legacy apex.env. A failed readiness/start runs
the same graceful Camera Compose stop in ExecStopPost before systemd removes its
transient directory. The existing SIGINT/20s allowance is retained. Actual start
failure still propagates synchronously; no API success is fabricated.

Readiness tolerates an old stopped container while foreground Compose begins
restarting it; it requires actual running plus successful health before success.
A container exiting after running fails immediately, and no readiness by the
existing 45s budget still fails. This fixes the observed stopped-container race
without creating hardware from the health/log paths or changing API semantics.
