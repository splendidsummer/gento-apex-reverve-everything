# Camera component active parameter propagation

Version1.0;2026-10-16;Camera1.0.0/Core1.1.7.1/configschema3.
Base:[../API.md](../API.md). Existing complete HTTP routes/auth/requests/error
envelopes/log frames:[active config contract](API_UPDATE_20261016_camera_active_config.md).
Existing DDS recorder request/response:[Host writer](API_UPDATE_20261016_camera_host_writer.md).

## Implemented correction

The launch resolver merged the active override for wiring/output calculations
but still passed the factory YAML file to QuadCsiQuickview for remaining
parameters. Thus recorder.directory could remain `/media/marvin/BAG_STORAGE`
inside Docker despite correct active config environment. The component now
receives the merged parameter dictionary. Recovery preserves this same resolved
configuration rather than rereading factory defaults. All other node launch,
encoding, timestamps, safe errors and normal finalize remain unchanged.

## Existing interfaces and compatibility

No new route/schema/authentication/content type/header/query parameter.
POST `/api/v1/modules/camera/start` and `/stop` remain synchronous with existing
200 `{ok:true,data:{action,module,service,status}}`,404 unknown-module/500
executor `{detail:...}` errors and existing timeout. GET status/logs and
WS `/ws/v1/logs/camera` keep original data/frame/close-code schemas.
Camera DDS `/recorder/set_recording` is VideoCapture with request
`{start_stop:true,save_dir:"/configured/sample/video"}` or stop
`{start_stop:false,save_dir:""}`, response`{success:true,message:""}` or
`{success:false,message:"actual error"}`. No HTTP headers apply to DDS.
An empty start save_dir now uses the actual active recorder.directory; explicit
paths retain the existing supported permission/error contract. Stop waits for
normal close/finalize. Clients do not need migration or synthetic heartbeats.

## Verification

Targeted launch tests assert non-default recorder directory/GOP reaches the
component; actual device tests query GetParameters from the running component,
then invoke real recorder RPC and independently traverse finalized MCAP records.
ROS domains/RMW in observers must match the actual Camera process; a probe with
the wrong RMW is not evidence of a production RPC defect. Final artifacts
record the updated installed Python launch source separately from unchanged
native binaries and dependency caches. No native recompilation is claimed.
