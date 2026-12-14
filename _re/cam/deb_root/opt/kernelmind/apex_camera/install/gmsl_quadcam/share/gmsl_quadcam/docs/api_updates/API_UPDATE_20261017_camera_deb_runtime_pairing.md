# Camera formal Deb / Runtime pairing API update

Document version:1.0. Date:2026-10-17. Applies to Camera Deb1.0.1, Runtime1.0.0,
Core APIv1, config schema3. Baseline:[../API.md](../API.md).

## Implemented change and migration

The formal Orin and N1100 Deb builders accept `CAMERA_IMAGE` with an existing
matching-platform formal x.y.z image. Default remains the Deb version. This
supports a new account/bootstrap Deb while retaining a verified compatible
Runtime archive. Runtime-build mode continues to use its own version. No new
HTTP route, request, response, auth, error, topic or WebSocket schema is added.
Images containing validation/test/payload markers or a wrong platform are
rejected by formal entrypoints. Setting an image reference is not a compatibility
certification: release verification must prove the selected image/archive.

## Build interface

Method/path: local executable `packaging/build_camera_deb.sh --version 1.0.1`
(Orin), `packaging/n1100/build_camera_n1100_deb.sh --version 1.0.1` (N1100).
Purpose: create a formal native Deb with an independently frozen Runtime reference.
Authentication: local authorized build user; existing remote Git/SSH gates apply.
Content type: environment strings and CLI arguments, not HTTP.
Headers/path/query parameters: not applicable.
Request schema: `--version` x.y.z; optional `CAMERA_IMAGE` string equal to
`teleoperation-apex-camera:<x.y.z>-orin-cuda12` or the N1100 suffix `-thor-cuda13`.
Other existing frozen-source, pins and native-cache requirements remain mandatory.
Example: `CAMERA_IMAGE=teleoperation-apex-camera:1.0.0-orin-cuda12 packaging/build_camera_deb.sh --version 1.0.1`.
Success: process exit0; formal platform Deb and JSON build provenance; Deb Version
remains1.0.1 while packaged `CAMERA_IMAGE` remains1.0.0. Example reference:
`CAMERA_IMAGE=teleoperation-apex-camera:1.0.0-orin-cuda12`.
Errors: nonzero exit for invalid image, source/remote/pin mismatch, invalid native
cache, build or artifact-gate failure. Example: `Invalid formal Camera Runtime
image: teleoperation-apex-camera:1.0.0-thor-cuda13` in the Orin builder. No HTTP
status/code/body is produced by this build interface.
Timing: synchronous, wait for exit0 and artifact validation; no fixed compile
completion timeout. A disconnected client must inspect the original build/log
before restarting into an output directory. No runtime reconnect change.

## Endpoint compatibility

No HTTP endpoint is changed; existing Core module lifecycle and executor
selection endpoints remain exactly as specified in the baseline and prior
Camera API updates. Their auth, JSON schemas, readiness/finalization and errors
remain applicable; this update introduces no wire migration.

## Verification and unsupported behavior

Negative formal-entrypoint image tests and shell syntax checks cover input
validation. The1017 release evidence records actual package/source/hash checks,
selected Runtime identity, native cache closure and isolated install results.
Hardware Camera capture and physical product acceptance are separate/manual;
this build option does not claim them. Arbitrary cross-platform or unverified
Runtime compatibility is unsupported.
