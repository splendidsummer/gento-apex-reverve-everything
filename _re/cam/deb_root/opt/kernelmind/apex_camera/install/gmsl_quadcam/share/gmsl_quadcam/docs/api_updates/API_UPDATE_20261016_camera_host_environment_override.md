# Camera Host environment-file override correction

Document version: 1.0. Date: 2026-10-16.
Applicable software: Camera 1.0.0 engineering patch after
`a39c739284cd49d595242dc5b519b2e5ace71655`; Core 1.1.7.1/API v1.
Unified config schema: unchanged; shared-helper renderer allowlist unchanged.
Base: [docs/API.md](../API.md). This is implemented engineering source behavior,
not a formal release or an installed-hardware acceptance claim.

## Summary, compatibility and migration

A native Camera start must not source the Core application setup, even when
`/etc/apex/apex.env` contains `APEX_WS_SETUP` pointing to the Core release.
The previous native unit Environment assignment was overridden by systemd's
EnvironmentFile loading. This was reproduced on the frozen N1100 candidate;
that failure remains part of the historical evidence.

The Camera-owned native unit now invokes:

```ini
ExecStart=/usr/bin/env APEX_WS_SETUP=/dev/null /opt/kernelmind/apex_camera/bin/camera-launch
```

This override is applied after EnvironmentFile, before the first ROS setup or
shared-helper invocation. The launcher still chooses the packaged Humble/Orin
or Jazzy/N1100 ROS and Camera overlay. Its existing `APEX_ENV_FILE=/dev/null`
helper call prevents a second apex.env read from restoring the Core selector.
The generated runtime.env data allowlist does not include APEX_WS_SETUP.
DDS/RMW/domain/namespace, config revision/paths, recording root and configured
HOME remain inherited; Camera-owned ROS log/cache locations remain unchanged.
No clearing of the environment, Core helper edit, setup-error suppression,
recording-finalize shortcut, or graceful-exit timeout change is introduced.

Only the Host unit and its exact payload checks change. The launcher/helper,
Compose, Docker entrypoint, runtime build inputs and native application bytes
are unchanged; existing r5/r7 may be paired with new engineering Camera Debs.
No Runtime rebuild or site-env edit is required. Do not treat the old validation
Deb as containing this patch. No automatic package install, executor switch,
Camera start or fallback is added. Deployment on an acceptance device requires
its separately released window and original-package/config restoration.

All existing routes, parameters, successful schemas, authentication and log/WS
frames below remain compatible. Frontend migration is not required. Source or
isolated-systemd PASS does not claim actual Camera hardware has been retested.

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

## Verification and remaining gates

The opt-in `test/test_camera_systemd_host_environment.py` uses a real local
systemd manager, the production unit's environment/ExecStart settings, the
unaltered Camera launcher/shared helper and real matching ROS/Camera setup
scripts in private image-derived RootDirectory filesystems. It does not rewrite
those source chains. Only the final ros2 executable and the bounded Argus
hardware command are replaced with diagnostic recorders, with private devices
and network and a non-root service identity. Whitelisted environment fields and
source filenames are recorded; no private site environment is captured.

Both distro cases compare the frozen baseline's actual Core-source execution
with the patched unit's absence of that execution; business values survive.
Missing and explicitly failing required ROS/Camera setup scripts must produce a
real nonzero unit status and never execute the final command. These are isolated
systemd environment tests, not actual Jazzy/Orin Camera acquisition or Argus tests.
The reused native install setup chains are checked for hidden Core prefixes.

No previous Camera capture, 600-frame recording, metadata, WebRTC, UI, or long-run
quality result is rerun or upgraded by this patch. Installed Host environment,
normal Camera start/stop and affected executor switching remain NOT_RUN pending
a new device window. No formal build/install, source commit/push, or test3/1014
delivery update is performed by this task.
