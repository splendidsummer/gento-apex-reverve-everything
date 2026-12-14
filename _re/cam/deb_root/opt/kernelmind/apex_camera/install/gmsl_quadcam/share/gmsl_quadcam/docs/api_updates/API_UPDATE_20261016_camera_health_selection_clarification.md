# Camera health selection and Docker readiness clarification

Document version: 1.0. Date: 2026-10-16 (Asia/Shanghai).
Applicable software: Camera1.0.0 engineering source; Core1.1.7.1/APIv1,
config schema3. Base: [docs/API.md](../API.md). Authoritative existing Backend
contract: Apex_backend16dede3effac63122a7717c85fc9628c5bd043e8.

## Change summary, availability and migration

This corrects documentation ambiguity; no implementation or wire behavior changes.
`camera-select-executor` preserves every non-execution manifest field, including
`health.command`. Starting from the packaged native manifest therefore retains
host `/opt/kernelmind/apex_camera/bin/camera-health` after selecting Docker.
The Camera Docker unit's readiness probe independently invokes the image's
health through its non-root entrypoint. Both consume the configured DDS domain;
ROS graph availability does not prove frames, recording or encoder quality.
An administrator-supplied health command is preserved and must be valid for the
chosen deployment. The Docker manifest template describes a container health
command; selecting an executor does not replace the existing manifest health.
This clarifies the container-health wording in the historical optional-runtime
update. No frontend migration, upgrade, heartbeat or new route is required.

## Authentication, headers and content type

Existing trusted-site Backend access policy remains authoritative. No new Camera
credential or authentication header. Request body absent; Accept: application/json
is optional. Response Content-Type: application/json. No content-type requirement
for the empty GET request, no required additional headers.

## GET /api/v1/modules/camera/health

Purpose: execute the preserved Camera manifest health command and report its real
result separately from the module process status and unit startup readiness.
No path/query parameters; no request body/schema fields.

Request example:

```http
GET /api/v1/modules/camera/health HTTP/1.1
Host: approved-development-host:8080
Accept: application/json
```

### Success HTTP200

Schema: `{ok:true,data:HealthResult}`. `HealthResult.module` is string camera;
`process_state` is the existing module lifecycle state string. With a configured
enabled check, `state` is healthy/unhealthy, `healthy` boolean, `returncode` integer,
`output` string from actual command output. A nonzero health command result is
HTTP200 unhealthy, not a fabricated success or automatically an HTTP500.

```json
{"ok":true,"data":{"module":"camera","process_state":"running","state":"healthy","healthy":true,"returncode":0,"output":"Camera ROS node and image topic are available"}}
```

Unhealthy example:

```json
{"ok":true,"data":{"module":"camera","process_state":"stopped","state":"unhealthy","healthy":false,"returncode":1,"output":"Camera ROS node is unavailable"}}
```

Existing special cases: a disabled manifest returns state disabled/healthy null;
no configured health returns state unknown/healthy null with message
`No health check configured`. Those cases omit returncode/output. Module running
and health are separate observations; no new connected field is added.

### Errors

- HTTP404: unknown/unregistered module, existing `{detail:string}` envelope.
  Example: `{"detail":"Unknown module: camera"}` (Backend-owned exact wording).
- HTTP500: actual command-execution/host-control/infrastructure failure, existing
  `{detail:string}`; e.g. `{"detail":"Host control request failed"}`. Output and
  errors must not be converted to empty healthy responses.

### Timing and compatibility

Synchronous endpoint, no async task identifier. Existing health command budget
15s, per-ROS-query4s; current Backend host-control health request allowance40s
also includes status/control overhead. These are bounds, not latency guarantees.
After a transport timeout inspect actual status/health; do not automatically start
another Camera executor. No WebSocket protocol/reconnect behavior changes; existing
`/ws/v1/modules` and `/ws/v1/logs/camera` routes retain their contracts.

## Verification notes

Selector source and its isolated administrator-field-preservation test establish
which command is preserved. Both platform helper-source tests check underlay
isolation and real setup errors. Existing installed/UI/hardware results are
reported with their exact Deb/source snapshots in the source review record;
public health success is not substituted for those acceptance gates. No new
hardware test, package build, install or formal release performed by this review.
