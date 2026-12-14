# apex_backend

Unified Apex backend ROS package.

It provides one FastAPI entrypoint for REST and WebSocket clients. Production runs six allowlisted services in one Docker Compose project; native systemd mode remains available only for development and legacy recovery.

Main files:

- `apex_backend/backend.py`: REST and WebSocket service
- `apex_backend/ros_state.py`: ROS state subscriber and robot control service clients
- `apex_backend/service_manager.py`: Docker Compose runtime adapter with native-systemd fallback
- `apex_backend/config_*.py`: unified configuration, migration, validation, rendering and REST routes
- `apex_backend/topic_bridge.py`: ROS topic WebSocket bridge served by the backend
- `apex_backend/teleop_guard.py`: ROS service availability guard before Teleop starts
- `launch/teleop_replay.launch.py`: Teleop + Replay launch without starting Robot Control
- `docker/`: dependency-only Runtime Image, production Compose and `apexctl`
- `systemd/apex-{stack,container-control}.service`: the only production host units
- `docs/API.md`: API contract for frontend and third-party integration
- `docs/APEX_CONFIG_INTEGRATION.md`: self-contained unified-configuration API contract with verified curl responses
- `docs/APEX_CONFIG_FRONTEND_HANDOFF.md`: frontend configuration handoff and compatibility rules

Build:

```bash
cd /path/to/test_apex_ws
colcon build --packages-select apex_backend
source install/setup.bash
ros2 run apex_backend backend
```

Production installation is performed by the `gento-apex` DEB. The release is mounted read-only into the shared Runtime Image; ordinary operations use:

```bash
sudo apexctl status backend
sudo apexctl start robot
sudo apexctl restart camera
sudo apexctl logs camera 200
```

Customer configuration is stored outside the deb payload at
`~/.tj_config/apex-core/config.yaml`. The backend imports legacy `apex.env` and
installed YAML values on first use, then creates immutable generated revisions
under `~/.tj_config/apex-core/generated/revisions`. Package defaults remain
read-only and upgrades do not overwrite the customer file. See the configuration
integration document for `/api/v1/config*`, schema migration, optimistic locking,
validation, apply and rollback behavior.

The installer moves the historical `~/.tj_config/apex-beta` store to `apex-core`
and retains the old path as a compatibility symlink. Explicit custom configuration
directories retain their location; conflicting populated stores are preserved
and reported instead of being merged automatically.

Customer-site configuration writes default to unsecured mode on the trusted
LAN. Set `APEX_CONFIG_ALLOW_UNSECURED_WRITES=0`, configure a valid
`APEX_CONFIG_API_TOKEN`, and recreate Backend to enable fail-closed token mode.
Robot, Teleop and Tool changes remain guarded by
`GET /api/v1/config/apply-readiness`; apply repeats the live safety check before
activating a revision. See
`docs/api_updates/API_UPDATE_20260910_config_safety_mvp.md` for the LAN MVP
security boundary and frontend migration contract.

Installation-time deployment values remain in `/etc/apex/apex.env`; frequently
changed Robot, Teleop, QP, Tool and storage values live in `tj_config`.
`runtime.env` contains logical values only. `/etc/apex/apex.env` is loaded first
and the activated `apex-core/generated/current/runtime.env` overrides revision
values on every new process. Host tools derive paths below the customer home
directory, while containers always use `/config`.

The Runtime Image is platform-specific: Humble targets Orin and Jazzy targets
Thor. `deployment.compute_platform` is read-only in the configuration Schema,
and the entrypoint rejects a Runtime/Release mismatch before starting ROS.

Core Schema v2 delegates all Camera configuration to the independent Camera
package. `/api/v1/module-configs` discovers package providers and
`/api/v1/modules/camera/config*` forwards configuration operations over the
existing host-control socket. Camera settings and revisions live under
`~/.tj_config/apex-camera`, independently of Core. Camera also owns its native
service, profiles and device mapping. See
`docs/api_updates/API_UPDATE_20261030_independent_camera_configuration.md`.

Start a module through the Backend API:

```bash
curl -X POST http://localhost:8080/api/v1/modules/dnsmasq/start
```

The ROS topic WebSocket bridge is served by the Backend container on port `8080`:

```text
ws://localhost:8080/ws/v1/topics
```

Backend does not receive the Docker socket. Its root-owned Unix-socket helper
accepts only the fixed `apex` project, six service names and allowlisted actions.

Terminal ROS CLI is optional and requires matching ROS installed on the host:

```bash
source /etc/apex/apex_ros_env.sh
ros2 daemon stop
ros2 service list -t
ros2 service call /tj/control/set_mode marvin_msgs/srv/Int "{data: 0}"
```

Use this environment script whenever debugging ROS from a shell. It aligns DDS,
domain and namespace with the Compose services.

Frontend/backend permission check:

```bash
curl http://localhost:8080/api/v1/system/permissions
curl http://localhost:8080/api/v1/system/errors?lines=100
```

If `ready` is false, inspect `apex-container-control.service` and `apex-stack.service`;
do not grant the Backend direct Docker or unrestricted sudo access.

Smoke tests:

```bash
cd /path/to/test_apex_ws
colcon test --packages-select apex_backend --python-testing pytest --event-handlers console_direct+
colcon test-result --verbose
```
