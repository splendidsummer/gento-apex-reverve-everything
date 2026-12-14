#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
BACKEND_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"
ACTION="${1:-install}"
IMAGE="${APEX_RUNTIME_IMAGE:-teleoperation-apex-runtime:1.0.4}"
RESOLVED_IMAGE="${IMAGE}"
IMAGE_TAR="${APEX_RUNTIME_IMAGE_TAR:-}"
IMAGE_METADATA="${APEX_RUNTIME_IMAGE_METADATA:-}"
ROS_DISTRO_NAME="${APEX_ROS_DISTRO:-humble}"
RELEASE_DIR="${APEX_RELEASE_DIR:-}"
MANAGEMENT_DIR=/usr/local/share/apex/stack
STACK_ENV=/etc/apex/apex-stack.env
APEXCTL=/usr/local/libexec/apex/apexctl
MODULE_EXECUTOR=/usr/local/libexec/apex/apex_module_lifecycle.py
MODULE_EXECUTOR_LIBRARY=/usr/local/libexec/apex/module_lifecycle.py
CONTAINER_LOGGER=/usr/local/libexec/apex/apex_container_logs.py
APEXCTL_CLI=/usr/local/bin/apexctl
COMPAT_HELPER=/usr/local/bin/apex-service-compat
CONTROL_HELPER=/usr/local/libexec/apex/apex_container_control.py
CONTROL_UNIT=/etc/systemd/system/apex-container-control.service
STORAGE_UNIT=/etc/systemd/system/apex-recording-storage.service
STACK_UNIT=/etc/systemd/system/apex-stack.service
LEGACY_UNITS=(apex-backend apex-dnsmasq apex-robot apex-teleop apex-tool)
LEGACY_CONTROL_UNIT=apex-backend-host-control
TRANSACTION_ACTIVE=0
HAD_PREVIOUS_STACK=0
PREVIOUS_STACK_FILE=""
PREVIOUS_COMPOSE_STATE_FILE=""
LEGACY_STATE_FILE=""
INSTALLER_SELECTION_FILE=/run/apex/installer-selection.json
INSTALLER_SELECTION_ACTIVE=0
CONFIG_BACKUP_DIR="${APEX_CONFIG_BACKUP_DIR:-}"
CONFIG_BACKUP_OWNED=0
CAMERA_CONTROL_LIBRARY="${BACKEND_DIR}/scripts/apex_camera_control.sh"
[[ -r "${CAMERA_CONTROL_LIBRARY}" ]] || CAMERA_CONTROL_LIBRARY="${SCRIPT_DIR}/apex_camera_control.sh"
# Also available beside the installed uninstaller after a release is removed.
source "${CAMERA_CONTROL_LIBRARY}"

as_root() {
  if [[ "$(id -u)" -eq 0 ]]; then "$@"; else sudo "$@"; fi
}
docker_cmd() {
  if docker info >/dev/null 2>&1; then docker "$@"; else as_root docker "$@"; fi
}
ENV_FILE=/etc/apex/apex.env
if [[ -r "${BACKEND_DIR}/scripts/apex_env_lib.sh" ]]; then
  source "${BACKEND_DIR}/scripts/apex_env_lib.sh"
else
  source "${SCRIPT_DIR}/apex_env_lib.sh"
fi
http_ready() {
  local port="$1" path="${2:-/api/v1/system/health}"
  python3 - "${port}" "${path}" <<'PY' >/dev/null 2>&1
import sys
import urllib.request
with urllib.request.urlopen(
    f"http://127.0.0.1:{sys.argv[1]}{sys.argv[2]}", timeout=15
) as response:
    if response.status != 200:
        raise SystemExit(1)
PY
}
wait_health() {
  local port="$1" attempt
  for attempt in $(seq 1 60); do
    http_ready "${port}" && return 0
    sleep 1
  done
  return 1
}

resolve_deployment_user
ROS_LOG_HOST_DIR="${RUN_HOME}/.ros/log"

write_stack_env() {
  local output="$1" release="$2" image="$3"
  local compose_file="${MANAGEMENT_DIR}/compose.${ROS_DISTRO_NAME}.yaml"
  local core_product
  core_product="$(python3 - "${release}/release-manifest.json" <<'PYCORE'
import json
import sys
with open(sys.argv[1], encoding="utf-8") as stream:
    product = json.load(stream).get("robot_platform", "pro")
if product not in {"pro", "gento"}:
    raise SystemExit("Unsupported Core robot_platform")
print(product)
PYCORE
)"
  if [[ "${core_product}" == gento ]]; then
    [[ "${ROS_DISTRO_NAME}" == humble ]] || { echo "ERROR: Gento Common requires Humble" >&2; return 2; }
    compose_file="${MANAGEMENT_DIR}/compose.gento.humble.yaml"
  fi

  cat >"${output}" <<EOF
APEX_RUNTIME_IMAGE=${image}
APEX_RELEASE_DIR=${release}
APEX_ROS_DISTRO=${ROS_DISTRO_NAME}
APEX_RUN_USER=${RUN_USER}
APEX_RUN_UID=${RUN_UID}
APEX_RUN_GID=${RUN_GID}
APEX_RUN_HOME=${RUN_HOME}
APEX_COMPOSE_FILE=${compose_file}
APEX_COMPOSE_PROJECT=apex
EOF
}

load_and_verify_image() {
  if [[ -n "${IMAGE_TAR}" ]]; then
    [[ -r "${IMAGE_TAR}" ]] || { echo "ERROR: runtime image archive missing" >&2; exit 2; }
    if [[ -z "${IMAGE_METADATA}" ]]; then
      IMAGE_METADATA="$(dirname "${IMAGE_TAR}")/runtime-image-manifest.json"
    fi
    [[ -r "${IMAGE_METADATA}" ]] || {
      echo "ERROR: runtime image metadata missing: ${IMAGE_METADATA}" >&2; exit 2;
    }
    python3 - "${IMAGE_TAR}" "${IMAGE_METADATA}" "${IMAGE}" <<'PY'
import hashlib
import json
import sys

archive, metadata_path, expected_image = sys.argv[1:]
with open(metadata_path, encoding="utf-8") as stream:
    metadata = json.load(stream)
digest = hashlib.sha256()
with open(archive, "rb") as stream:
    for chunk in iter(lambda: stream.read(4 * 1024 * 1024), b""):
        digest.update(chunk)
if digest.hexdigest() != metadata.get("archive_sha256"):
    raise SystemExit("runtime image archive checksum mismatch")
if metadata.get("image") != expected_image:
    raise SystemExit(
        f"runtime image metadata mismatch: {metadata.get('image')} != {expected_image}"
    )
PY
    docker_cmd load --input "${IMAGE_TAR}"
  fi
  if ! docker_cmd image inspect "${IMAGE}" >/dev/null 2>&1; then
    echo "ERROR: required Runtime Image is not loaded: ${IMAGE}" >&2
    echo "Load the separately delivered image tar with: sudo docker load -i <runtime-image.tar>" >&2
    exit 2
  fi
  [[ -n "${IMAGE_METADATA}" && -r "${IMAGE_METADATA}" ]] || {
    echo "ERROR: Runtime identity metadata required" >&2; exit 2;
  }
  local saved_archive
  saved_archive="$(mktemp /tmp/apex-runtime-verify.XXXXXX.tar)"
  if ! docker_cmd image save --output "${saved_archive}" "${IMAGE}" || \
     ! python3 "${SCRIPT_DIR}/runtime_archive.py" "${saved_archive}" "${IMAGE_METADATA}" "${IMAGE}"; then
    as_root rm -f "${saved_archive}"
    echo "ERROR: loaded Runtime content does not match package metadata" >&2; exit 2;
  fi
  as_root rm -f "${saved_archive}"
  RESOLVED_IMAGE="$(docker_cmd image inspect "${IMAGE}" --format '{{.Id}}')"
  [[ "$(docker_cmd image inspect "${IMAGE}" --format '{{.Architecture}}')" == arm64 ]] || {
    echo "ERROR: runtime image is not arm64" >&2; exit 2;
  }
  if ! docker_cmd run --rm --network none --entrypoint /bin/bash "${IMAGE}" -lc \
    'test ! -e /opt/kernelmind/apex/install/setup.bash'; then
    echo "ERROR: runtime image illegally contains an Apex install" >&2
    exit 2
  fi
}

pin_previous_stack_image() {
  local old_image old_image_id
  [[ -r "${PREVIOUS_STACK_FILE}" ]] || return 0
  old_image="$(sed -n 's/^APEX_RUNTIME_IMAGE=//p' "${PREVIOUS_STACK_FILE}" | tail -n 1)"
  [[ -n "${old_image}" ]] || return 0
  old_image_id="$(docker_cmd image inspect "${old_image}" --format '{{.Id}}' 2>/dev/null || true)"
  if [[ -n "${old_image_id}" ]]; then
    sed -i "s|^APEX_RUNTIME_IMAGE=.*|APEX_RUNTIME_IMAGE=${old_image_id}|" \
      "${PREVIOUS_STACK_FILE}"
  fi
}

migrate_control_socket_directory() {
  local socket_path="${1:-/run/apex-host-control/backend.sock}"
  if [[ -L "${socket_path}" ]]; then
    echo "ERROR: Refusing symlink control socket path: ${socket_path}" >&2
    return 1
  fi
  if [[ -d "${socket_path}" ]]; then
    # Docker short binds in old releases created this directory. Only rmdir
    # can recover it safely: unknown contents must fail the upgrade closed.
    as_root rmdir -- "${socket_path}" || {
      echo "ERROR: Control socket directory is not empty or cannot be removed: ${socket_path}" >&2
      return 1
    }
  elif [[ -e "${socket_path}" && ! -S "${socket_path}" ]]; then
    echo "ERROR: Refusing non-socket control path: ${socket_path}" >&2
    return 1
  fi
}

install_management() {
  # ament_python installs modules under the package prefix, not its share tree.
  local -a module_library_sources=("${RELEASE_DIR}"/install/apex_backend/lib/python*/site-packages/apex_backend/module_lifecycle.py)
  if [[ "${#module_library_sources[@]}" != 1 || ! -f "${module_library_sources[0]}" ]]; then
    echo "ERROR: release must contain exactly one installed module_lifecycle.py" >&2
    return 2
  fi
  local -a config_provider_sources=("${RELEASE_DIR}"/install/apex_backend/lib/python*/site-packages/apex_backend/module_config_provider.py)
  if [[ "${#config_provider_sources[@]}" != 1 || ! -f "${config_provider_sources[0]}" ]]; then
    echo "ERROR: release must contain exactly one installed module_config_provider.py" >&2
    return 2
  fi
  migrate_control_socket_directory
  as_root install -d -m 0755 "${MANAGEMENT_DIR}" /usr/local/libexec/apex \
    /etc/apex /etc/apex/modules.d
  as_root install -d -o root -g root -m 0755 /var/lib/apex/dnsmasq
  # Tool may replace its entire store during migration. Mount the stable parent
  # so already-running Core containers see the replacement without recreation.
  as_root install -d -o "${RUN_UID}" -g "${RUN_GID}" -m 0750 "${RUN_HOME}/.tj_config"
  prepare_public_module_context "$(existing_env_value APEX_CONFIG_DIR)"
  # Preserve completed rolling logs across Robot container recreation and Apex
  # upgrades.  This adjusts only the destination directory metadata; existing
  # topic_log-* entries are never removed or truncated.
  as_root install -d -o "${RUN_UID}" -g "${RUN_GID}" -m 0750 \
    "${ROS_LOG_HOST_DIR}"
  as_root install -m 0644 "${BACKEND_DIR}/docker/compose.humble.yaml" \
    "${MANAGEMENT_DIR}/compose.humble.yaml"
  as_root install -m 0644 "${BACKEND_DIR}/docker/compose.gento.humble.yaml" \
    "${MANAGEMENT_DIR}/compose.gento.humble.yaml"
  as_root install -m 0644 "${BACKEND_DIR}/docker/compose.jazzy.yaml" \
    "${MANAGEMENT_DIR}/compose.jazzy.yaml"
  as_root install -m 0644 "${BACKEND_DIR}/docker/runtime_archive.py" "${MANAGEMENT_DIR}/runtime_archive.py"
  as_root install -m 0644 "${BACKEND_DIR}/docker/sdk_payload.py" "${MANAGEMENT_DIR}/sdk_payload.py"
  as_root install -m 0644 "${BACKEND_DIR}/scripts/apex_env_lib.sh" "${MANAGEMENT_DIR}/apex_env_lib.sh"
  as_root install -m 0755 "${BACKEND_DIR}/docker/install_stack.sh" \
    "${MANAGEMENT_DIR}/install_stack.sh"
  as_root install -m 0644 "${BACKEND_DIR}/scripts/apex_camera_control.sh" \
    "${MANAGEMENT_DIR}/apex_camera_control.sh"
  as_root install -m 0755 "${BACKEND_DIR}/docker/apexctl" "${APEXCTL}"
  as_root install -m 0755 "${BACKEND_DIR}/scripts/apex_container_logs.py" "${CONTAINER_LOGGER}"
  as_root install -m 0755 "${BACKEND_DIR}/scripts/apex_module_lifecycle.py" \
    "${MODULE_EXECUTOR}"
  as_root install -m 0644 "${module_library_sources[0]}" \
    "${MODULE_EXECUTOR_LIBRARY}"
  as_root install -m 0644 "${config_provider_sources[0]}" \
    /usr/local/libexec/apex/module_config_provider.py
  as_root ln -sfn "${APEXCTL}" "${APEXCTL_CLI}"
  as_root install -m 0755 "${BACKEND_DIR}/scripts/apex-service-compat.sh" \
    "${COMPAT_HELPER}"
  as_root install -m 0755 "${BACKEND_DIR}/scripts/apex_backend_host_control.py" \
    "${CONTROL_HELPER}"
  sed \
    -e "s/APEX_HOST_CONTROL_UID=1000/APEX_HOST_CONTROL_UID=${RUN_UID}/" \
    -e "s/APEX_HOST_CONTROL_GID=1000/APEX_HOST_CONTROL_GID=${RUN_GID}/" \
    "${BACKEND_DIR}/systemd/apex-container-control.service" \
    | as_root tee "${CONTROL_UNIT}" >/dev/null
  as_root install -m 0644 "${BACKEND_DIR}/systemd/apex-stack.service" "${STACK_UNIT}"
  as_root install -m 0644 "${BACKEND_DIR}/systemd/apex-recording-storage.service" \
    "${STORAGE_UNIT}"
  # The legacy controller owns the same Unix socket. Stop it before activating
  # the fixed-allowlist Compose controller; the transaction rollback restores
  # it when this is a first-time migration and validation fails.
  # Stop its dependent Backend first, otherwise systemd waits for the Backend
  # while trying to tear down a unit that the Backend still Requires.
  as_root systemctl stop apex-backend.service >/dev/null 2>&1 || true
  as_root systemctl stop "${LEGACY_CONTROL_UNIT}.service" >/dev/null 2>&1 || true
  # Upgrade existing containers too; new Compose policy alone cannot change
  # Docker's persisted restart policy before the stack is recreated.
  if docker_cmd inspect apex-backend >/dev/null 2>&1; then
    docker_cmd update --restart=no apex-backend >/dev/null
  fi
  as_root systemctl daemon-reload
  as_root systemctl enable apex-container-control.service
  as_root systemctl restart apex-container-control.service
  for _ in $(seq 1 50); do
    [[ -S /run/apex-host-control/backend.sock ]] && return 0
    sleep 0.1
  done
  echo "ERROR: Apex container control socket was not created" >&2
  exit 1
}

record_legacy_state() {
  local output="$1" unit
  : >"${output}"
  for unit in "${LEGACY_CONTROL_UNIT}" "${LEGACY_UNITS[@]}"; do
    if as_root systemctl is-active --quiet "${unit}.service"; then
      printf '%s\n' "${unit}" >>"${output}"
    fi
  done
}

record_compose_state() {
  local output="$1" service
  : >"${output}"
  for service in backend robot teleop dnsmasq; do
    if [[ "$(docker_cmd inspect --format '{{.State.Running}}' "apex-${service}" 2>/dev/null || true)" == true ]]; then
      printf '%s\n' "${service}" >>"${output}"
    fi
  done
}

start_services_from_state() {
  local state_file="$1" service
  [[ -r "${state_file}" ]] || return 0
  # Backend is created by apexctl up. Robot must precede Teleop; the remaining
  # services are independent and keep their pre-upgrade running state.
  for service in robot teleop dnsmasq; do
    if grep -qx "${service}" "${state_file}"; then
      "${APEXCTL}" start "${service}"
    fi
  done
}

start_services_from_legacy_state() {
  local service
  for service in robot teleop dnsmasq; do
    if grep -qx "apex-${service}" "${LEGACY_STATE_FILE}" 2>/dev/null; then
      "${APEXCTL}" start "${service}"
    fi
  done
}

stop_legacy_runtime() {
  local unit
  for unit in "${LEGACY_UNITS[@]}"; do
    as_root systemctl stop "${unit}.service" >/dev/null 2>&1 || true
  done
  as_root systemctl stop "${LEGACY_CONTROL_UNIT}.service" >/dev/null 2>&1 || true
}

restore_install_compatibility_link() {
  local rollback_release="${APEX_ROLLBACK_RELEASE:-}"
  [[ -n "${rollback_release}" && -r "${rollback_release}/install/setup.bash" ]] || return 0
  if [[ -e /opt/kernelmind/apex/install || -L /opt/kernelmind/apex/install ]]; then
    as_root rm -rf /opt/kernelmind/apex/install
  fi
  as_root ln -s "${rollback_release}/install" /opt/kernelmind/apex/install
  as_root ln -sfnT "${rollback_release}" /opt/kernelmind/apex/current
}

publish_release_links() {
  local release="$1"
  [[ -r "${release}/install/setup.bash" ]] || return 1
  as_root install -d -m 0755 /opt/kernelmind/apex
  if [[ -e /opt/kernelmind/apex/install || -L /opt/kernelmind/apex/install ]]; then
    as_root rm -rf /opt/kernelmind/apex/install
  fi
  as_root ln -sfnT "${release}" /opt/kernelmind/apex/current
  as_root ln -s /opt/kernelmind/apex/current/install /opt/kernelmind/apex/install
}

restore_legacy_runtime() {
  local unit
  as_root systemctl disable --now apex-container-control.service >/dev/null 2>&1 || true
  if [[ -n "${APEX_ROLLBACK_APEX_ENV:-}" && -r "${APEX_ROLLBACK_APEX_ENV}" ]]; then
    as_root cp -a "${APEX_ROLLBACK_APEX_ENV}" /etc/apex/apex.env
    as_root chmod 0640 /etc/apex/apex.env
  fi
  restore_install_compatibility_link
  as_root systemctl daemon-reload
  if grep -qx "${LEGACY_CONTROL_UNIT}" "${LEGACY_STATE_FILE}" 2>/dev/null; then
    as_root systemctl start "${LEGACY_CONTROL_UNIT}.service" || true
  fi
  for unit in "${LEGACY_UNITS[@]}"; do
    if grep -qx "${unit}" "${LEGACY_STATE_FILE}" 2>/dev/null; then
      as_root systemctl start "${unit}.service" || true
    fi
  done
}

repair_previous_stack_env() {
  local old_release rollback_release="${APEX_ROLLBACK_RELEASE:-}"
  old_release="$(sed -n 's/^APEX_RELEASE_DIR=//p' "${PREVIOUS_STACK_FILE}" | tail -n 1)"
  if [[ ! -r "${old_release}/install/setup.bash" && \
        -n "${rollback_release}" && \
        -r "${rollback_release}/install/setup.bash" ]]; then
    sed -i "s|^APEX_RELEASE_DIR=.*|APEX_RELEASE_DIR=${rollback_release}|" \
      "${PREVIOUS_STACK_FILE}"
  fi
}

rollback_transaction() {
  local exit_code="${1:-1}" previous_release=""
  [[ "${TRANSACTION_ACTIVE}" == 1 ]] || return "${exit_code}"
  TRANSACTION_ACTIVE=0
  set +e
  if [[ "${INSTALLER_SELECTION_ACTIVE}" == 1 ]]; then
    runtime_config_action restore >/dev/null 2>&1 || true
  fi
  if [[ -x "${APEXCTL}" && -r "${STACK_ENV}" ]]; then
    "${APEXCTL}" down >/dev/null 2>&1
  fi
  as_root systemctl stop apex-stack.service >/dev/null 2>&1
  if [[ -n "${CONFIG_BACKUP_DIR}" ]]; then
    if ! as_root python3 "${BACKEND_DIR}/scripts/apex_core_config_transaction.py" restore "${CONFIG_BACKUP_DIR}"; then
      echo "ERROR: Core configuration restore failed; backup retained at ${CONFIG_BACKUP_DIR}" >&2
      exit "${exit_code}"
    fi
    if [[ "${CONFIG_BACKUP_OWNED}" == 1 ]]; then as_root rm -rf "${CONFIG_BACKUP_DIR}"; fi
  fi
  if [[ -n "${APEX_ROLLBACK_APEX_ENV:-}" && -r "${APEX_ROLLBACK_APEX_ENV}" ]]; then
    as_root cp -a "${APEX_ROLLBACK_APEX_ENV}" /etc/apex/apex.env
    as_root chmod 0640 /etc/apex/apex.env
  fi
  if [[ "${HAD_PREVIOUS_STACK}" == 1 ]]; then
    repair_previous_stack_env
    as_root install -m 0644 "${PREVIOUS_STACK_FILE}" "${STACK_ENV}"
    previous_release="$(sed -n 's/^APEX_RELEASE_DIR=//p' "${PREVIOUS_STACK_FILE}" | tail -n 1)"
    publish_release_links "${previous_release}"
    as_root systemctl restart apex-container-control.service
    as_root systemctl start apex-stack.service
    start_services_from_state "${PREVIOUS_COMPOSE_STATE_FILE}"
  else
    as_root rm -f "${STACK_ENV}"
    restore_legacy_runtime
  fi
  rm -f "${PREVIOUS_STACK_FILE}" "${PREVIOUS_COMPOSE_STATE_FILE}" "${LEGACY_STATE_FILE}"
  as_root rm -rf /run/apex-candidate
  echo "ERROR: candidate stack failed; previous Apex runtime restored" >&2
  exit "${exit_code}"
}

smoke_test() {
  local smoke_root smoke_env smoke_apex_env smoke_config source_config
  smoke_root="$(mktemp -d /tmp/apex-stack-smoke.XXXXXX)"
  smoke_env="${smoke_root}/stack.env"
  smoke_apex_env="${smoke_root}/apex.env"
  smoke_config="${smoke_root}/config"
  mkdir -p "${smoke_config}"
  source_config="$(sed -n 's/^APEX_CONFIG_DIR=//p' /etc/apex/apex.env | tail -n 1)"
  if [[ -n "${source_config}" && -d "${source_config}" ]]; then
    cp -a "${source_config}/." "${smoke_config}/"
  fi
  as_root chown -R "${RUN_UID}:${RUN_GID}" "${smoke_config}"
  as_root install -d -o "${RUN_UID}" -g "${RUN_GID}" -m 0755 "${smoke_root}/public"
  cp /etc/apex/apex.env "${smoke_apex_env}"
  printf '\nAPEX_BACKEND_PORT=18080\nAPEX_CONFIG_DIR=%s\n' "${smoke_config}" \
    >>"${smoke_apex_env}"
  write_stack_env "${smoke_env}" "${RELEASE_DIR}" "${RESOLVED_IMAGE}"
  {
    echo "APEX_COMPOSE_PROJECT=apex-smoke"
    echo "APEX_CONTAINER_PREFIX=apex-smoke"
    echo "APEX_PUBLIC_CONTEXT_DIR=${smoke_root}/public"
  } >>"${smoke_env}"
  if ! APEX_STACK_ENV_FILE="${smoke_env}" \
      APEX_ENV_FILE="${smoke_apex_env}" \
      APEX_RUNTIME_DIR=/run/apex-smoke "${APEXCTL}" validate; then
    as_root rm -rf "${smoke_root}" /run/apex-smoke
    echo "ERROR: candidate Compose validation failed" >&2
    return 1
  fi
  if ! APEX_STACK_ENV_FILE="${smoke_env}" \
      APEX_ENV_FILE="${smoke_apex_env}" \
      APEX_RUNTIME_DIR=/run/apex-smoke "${APEXCTL}" start backend; then
    docker_cmd logs --tail 200 apex-smoke-backend || true
    APEX_STACK_ENV_FILE="${smoke_env}" APEX_ENV_FILE="${smoke_apex_env}" \
      APEX_RUNTIME_DIR=/run/apex-smoke "${APEXCTL}" down || true
    as_root rm -rf "${smoke_root}" /run/apex-smoke
    echo "ERROR: candidate Backend container failed to start" >&2
    return 1
  fi
  if ! wait_health 18080 || ! http_ready 18080 /api/v1/config; then
    docker_cmd logs --tail 200 apex-smoke-backend || true
    APEX_STACK_ENV_FILE="${smoke_env}" APEX_ENV_FILE="${smoke_apex_env}" \
      APEX_RUNTIME_DIR=/run/apex-smoke "${APEXCTL}" down || true
    as_root rm -rf "${smoke_root}" /run/apex-smoke
    echo "ERROR: candidate Backend smoke test failed" >&2
    return 1
  fi
  if ! APEX_STACK_ENV_FILE="${smoke_env}" APEX_ENV_FILE="${smoke_apex_env}" \
      APEX_RUNTIME_DIR=/run/apex-smoke "${APEXCTL}" down; then
    as_root rm -rf "${smoke_root}" /run/apex-smoke
    echo "ERROR: candidate smoke project could not be removed" >&2
    return 1
  fi
  as_root rm -rf "${smoke_root}" /run/apex-smoke
}

release_smoke_test() {
  docker_cmd run --rm --network none \
    --mount "type=bind,source=${RELEASE_DIR}/sdk,target=/opt/kernelmind/apex/sdk,readonly" \
    --mount "type=bind,source=${RELEASE_DIR}/install,target=/opt/kernelmind/apex/install,readonly" \
    --mount "type=bind,source=${RELEASE_DIR}/release-manifest.json,target=/opt/kernelmind/apex/release-manifest.json,readonly" \
    --env "ROS_DISTRO=${ROS_DISTRO_NAME}" \
    --env APEX_CONTAINER_ENV_LOADED=1 \
    "${RESOLVED_IMAGE}" /bin/bash -lc '
      set -e
      for package in apex_backend log_recorder_nodes_py \
        marvin_description marvin_msgs marvin_qp_controller marvin_ros_control \
        marvin_teleop node_manager recording_playback_nodes_py robot_setting \
        vlahost; do
        ros2 pkg prefix "${package}" >/dev/null
      done
      # Gento application/interface packages live in the Core overlay, never
      # in the shared dependency-only Runtime image.
      python3 - <<"PYPRODUCT"
import json
import subprocess
from pathlib import Path
manifest = Path("/opt/kernelmind/apex/release-manifest.json")
product = json.loads(manifest.read_text()).get("robot_platform", "pro")
if product == "gento":
    for name in ("gento_replay", "lingho_base_control", "move"):
        subprocess.run(["ros2", "pkg", "prefix", name], check=True)
PYPRODUCT
      command -v dnsmasq >/dev/null
      python3 - <<"PY"
import importlib.metadata as metadata

expected = {
    "fastapi": "0.139.2",
    "pydantic": "2.13.4",
    "pydantic-core": "2.46.4",
    "starlette": "1.6.0",
    "uvicorn": "0.49.0",
    "websockets": "15.0.1",
}
actual = {name: metadata.version(name) for name in expected}
if actual != expected:
    raise SystemExit(f"Apex Python runtime lock mismatch: {actual!r}")
print(actual)
PY
      python3 /usr/local/lib/apex_sdk_payload.py /opt/kernelmind/apex/sdk
      for element in appsrc appsink webrtcbin x264enc; do
        gst-inspect-1.0 "${element}" >/dev/null
      done
    '
}

runtime_config_action() {
  local action="$1" config_root selection_path=""
  local -a selection_mount=() arguments=("${action}")
  config_root="$(sed -n 's/^APEX_CONFIG_DIR=//p' /etc/apex/apex.env | tail -n 1)"
  [[ -n "${config_root}" && "${config_root}" == /* ]] || {
    echo "ERROR: APEX_CONFIG_DIR is missing or not absolute" >&2
    return 1
  }
  as_root install -d -m 0750 -o "${RUN_USER}" -g "$(id -gn "${RUN_USER}")" \
    "${config_root}"
  if [[ "${action}" == reconcile ]]; then
    [[ -f "${INSTALLER_SELECTION_FILE}" && ! -L "${INSTALLER_SELECTION_FILE}" ]] || {
      echo "ERROR: installer selection is missing or invalid" >&2
      return 1
    }
    selection_path=/run/apex-installer-selection.json
    selection_mount=(--mount "type=bind,source=${INSTALLER_SELECTION_FILE},target=${selection_path},readonly")
    arguments+=("${selection_path}")
  fi

  docker_cmd run --rm --network none \
    --entrypoint /bin/bash \
    --user "${RUN_UID}:${RUN_GID}" \
    --mount "type=bind,source=${RELEASE_DIR}/sdk,target=/opt/kernelmind/apex/sdk,readonly" \
    --mount "type=bind,source=${RELEASE_DIR}/install,target=/opt/kernelmind/apex/install,readonly" \
    --mount "type=bind,source=${config_root},target=/config" \
    --mount "type=bind,source=/etc/apex/apex.env,target=/etc/apex/apex.env,readonly" \
    "${selection_mount[@]}" \
    --env "ROS_DISTRO=${ROS_DISTRO_NAME}" \
    --env APEX_CONFIG_DIR=/config \
    --env APEX_CONFIG_FILE=/config/config.yaml \
    --env APEX_ENV_FILE=/etc/apex/apex.env \
    --env "APEX_RUN_HOME=${RUN_HOME}" \
    --env PYTHONDONTWRITEBYTECODE=1 \
    "${RESOLVED_IMAGE}" -lc '
      set -e
      source "/opt/ros/${ROS_DISTRO}/setup.bash"
      source /opt/kernelmind/apex/install/setup.bash
      exec python3 -m apex_backend.config_installer "$@"
    ' _ "${arguments[@]}"
}

bootstrap_runtime_config() {
  local config_root
  config_root="$(sed -n 's/^APEX_CONFIG_DIR=//p' /etc/apex/apex.env | tail -n 1)"
  # Fresh devices bootstrap from apex.env. Existing devices retain their
  # unified configuration unless this installer invocation created a
  # root-owned, fixed-allowlist selection artifact.
  runtime_config_action bootstrap
  if [[ "${ACTION}" == install && -r "${INSTALLER_SELECTION_FILE}" ]]; then
    runtime_config_action reconcile
    INSTALLER_SELECTION_ACTIVE=1
  fi
  [[ -r "${config_root}/generated/current/runtime.env" ]] || {
    echo "ERROR: ConfigManager did not activate runtime.env in ${config_root}" >&2
    return 1
  }
}

backup_runtime_config() {
  local config_root
  config_root="$(sed -n 's/^APEX_CONFIG_DIR=//p' /etc/apex/apex.env | tail -n 1)"
  [[ -n "${config_root}" && "${config_root}" == /* && "${config_root}" != / ]] || return 2
  if [[ -z "${CONFIG_BACKUP_DIR}" ]]; then
    CONFIG_BACKUP_DIR="$(as_root mktemp -d /tmp/apex-config-rollback.XXXXXXXX)"
    CONFIG_BACKUP_OWNED=1
  fi
  as_root python3 "${BACKEND_DIR}/scripts/apex_core_config_transaction.py" backup "${config_root}" "${CONFIG_BACKUP_DIR}"
}

install_compatibility_unit() {
  local unit="$1" service="${1#apex-}"
  local installed="/etc/systemd/system/${unit}.service"
  local source="${BACKEND_DIR}/systemd/${unit}.service"
  local dropin_dir="${installed}.d"

  if [[ ! -e "${installed}" ]] || \
     grep -q "apex-service-compat start ${service}" "${installed}"; then
    as_root install -m 0644 "${source}" "${installed}"
  fi

  # The legacy Tool unit is a CLI facade only. apexctl dispatches its
  # package manifest/provider; Core never starts a Tool Compose container.
  if [[ "${service}" == tool ]] || \
     ! grep -q "apex-service-compat start ${service}" "${installed}"; then
    as_root install -d -m 0755 "${dropin_dir}"
    as_root tee "${dropin_dir}/90-apex-compose-compat.conf" >/dev/null <<EOF
[Unit]
Requires=apex-stack.service
After=apex-stack.service

[Service]
Type=simple
User=root
Group=root
EnvironmentFile=
WorkingDirectory=/
ExecStartPre=
ExecStart=
ExecStart=${COMPAT_HELPER} start ${service}
ExecReload=
ExecReload=${COMPAT_HELPER} restart ${service}
ExecStop=
ExecStop=${COMPAT_HELPER} stop ${service}
Restart=no
KillSignal=SIGTERM
TimeoutStartSec=90
TimeoutStopSec=$([[ "${service}" == robot ]] && printf 70 || printf 30)
EOF
  else
    as_root rm -f "${dropin_dir}/90-apex-compose-compat.conf"
  fi
}

install_compatibility_facades() {
  local unit service
  for unit in "${LEGACY_UNITS[@]}"; do
    install_compatibility_unit "${unit}"
  done
  remove_legacy_camera_facade
  migrate_core_camera_control
  as_root systemctl disable --now "${LEGACY_CONTROL_UNIT}.service" >/dev/null 2>&1 || true
  as_root rm -f "/etc/systemd/system/${LEGACY_CONTROL_UNIT}.service"
  as_root systemctl daemon-reload
  as_root systemctl start apex-recording-storage.service
  as_root systemctl enable apex-backend.service
  for service in backend robot teleop dnsmasq; do
    if [[ "$(docker_cmd inspect --format '{{.State.Running}}' \
        "apex-${service}" 2>/dev/null || true)" == true ]]; then
      as_root systemctl start "apex-${service}.service"
    fi
  done
}

# Camera is a package-owned optional module. Remove only the legacy Core-owned
# Compose facade signature so a future Camera-owned apex-camera.service at the
# same unit path is never deleted by a later Core install or upgrade.
remove_legacy_camera_facade() {
  if grep -Fqx 'ExecStart=/usr/local/bin/apex-service-compat start camera' \
      /etc/systemd/system/apex-camera.service 2>/dev/null; then
    as_root systemctl disable --now apex-camera.service >/dev/null 2>&1 || true
    as_root rm -f /etc/systemd/system/apex-camera.service
    as_root rmdir /etc/systemd/system/apex-camera.service.d >/dev/null 2>&1 || true
  fi
}

remove_compatibility_facades() {
  local unit installed dropin
  remove_core_camera_control
  for unit in "${LEGACY_UNITS[@]}"; do
    installed="/etc/systemd/system/${unit}.service"
    dropin="${installed}.d/90-apex-compose-compat.conf"
    as_root systemctl disable --now "${unit}.service" >/dev/null 2>&1 || true
    as_root rm -f "${dropin}"
    as_root rmdir "${installed}.d" >/dev/null 2>&1 || true
    if grep -q 'apex-service-compat start' "${installed}" 2>/dev/null; then
      as_root rm -f "${installed}"
    fi
  done
  # Camera is no longer a Core legacy unit. Remove only the legacy Core-owned
  # Compose facade signature so a future Camera-owned apex-camera.service at
  # the same path survives the uninstall.
  remove_legacy_camera_facade
  as_root rm -f "${COMPAT_HELPER}"
}

install_stack() {
  [[ -n "${RELEASE_DIR}" && -r "${RELEASE_DIR}/install/setup.bash" ]] || {
    echo "ERROR: APEX_RELEASE_DIR does not contain an install: ${RELEASE_DIR:-unset}" >&2; exit 2;
  }
  [[ -r "${RELEASE_DIR}/release-manifest.json" ]] || {
    echo "ERROR: release manifest missing from ${RELEASE_DIR}" >&2; exit 2;
  }
  # Fail before service stops or rollback can touch an unexpected socket path.
  migrate_control_socket_directory
  local candidate production_port
  candidate="$(mktemp)"
  PREVIOUS_STACK_FILE="$(mktemp)"
  PREVIOUS_COMPOSE_STATE_FILE="$(mktemp)"
  LEGACY_STATE_FILE="$(mktemp)"
  record_legacy_state "${LEGACY_STATE_FILE}"
  if [[ -r "${STACK_ENV}" ]]; then
    cp "${STACK_ENV}" "${PREVIOUS_STACK_FILE}"
    HAD_PREVIOUS_STACK=1
    record_compose_state "${PREVIOUS_COMPOSE_STATE_FILE}"
    pin_previous_stack_image
  fi
  TRANSACTION_ACTIVE=1
  trap 'rollback_transaction $?' ERR INT TERM

  /usr/bin/docker compose version >/dev/null
  load_and_verify_image
  release_smoke_test
  backup_runtime_config
  bootstrap_runtime_config
  install_management
  smoke_test

  write_stack_env "${candidate}" "${RELEASE_DIR}" "${RESOLVED_IMAGE}"
  APEX_STACK_ENV_FILE="${candidate}" APEX_RUNTIME_DIR=/run/apex-candidate \
    "${APEXCTL}" validate
  as_root rm -rf /run/apex-candidate
  as_root systemctl stop apex-stack.service >/dev/null 2>&1 || true
  stop_legacy_runtime
  as_root install -m 0644 "${candidate}" "${STACK_ENV}"
  as_root systemctl enable apex-stack.service
  as_root systemctl start apex-stack.service
  production_port="$(sed -n 's/^APEX_BACKEND_PORT=//p' /etc/apex/apex.env | tail -n 1)"
  [[ "${production_port}" =~ ^[0-9]+$ ]] || production_port=8080
  wait_health "${production_port}"
  if [[ "${HAD_PREVIOUS_STACK}" == 1 ]]; then
    start_services_from_state "${PREVIOUS_COMPOSE_STATE_FILE}"
  else
    start_services_from_legacy_state
  fi
  if [[ "${INSTALLER_SELECTION_ACTIVE}" == 1 ]]; then
    runtime_config_action finalize
    as_root rm -f "${INSTALLER_SELECTION_FILE}"
    INSTALLER_SELECTION_ACTIVE=0
  fi
  publish_release_links "${RELEASE_DIR}"
  install_compatibility_facades
  as_root ln -sfn /var/lib/apex/module-context/module-runtime.env /etc/apex/module-runtime.env
  TRANSACTION_ACTIVE=0
  trap - ERR INT TERM
  if [[ "${CONFIG_BACKUP_OWNED}" == 1 ]]; then as_root rm -rf "${CONFIG_BACKUP_DIR}"; fi
  rm -f "${candidate}" "${PREVIOUS_STACK_FILE}" \
    "${PREVIOUS_COMPOSE_STATE_FILE}" "${LEGACY_STATE_FILE}"
  echo "Apex Compose stack is healthy; release=${RELEASE_DIR}, image=${RESOLVED_IMAGE}"
}

uninstall_stack() {
  local installed_image="${IMAGE}"
  if [[ -r "${STACK_ENV}" ]]; then
    installed_image="$(sed -n 's/^APEX_RUNTIME_IMAGE=//p' "${STACK_ENV}" | tail -n 1)"
    installed_image="${installed_image:-${IMAGE}}"
  fi
  if [[ -x "${APEXCTL}" && -r "${STACK_ENV}" ]]; then "${APEXCTL}" down || true; fi
  remove_compatibility_facades
  as_root systemctl disable --now apex-stack.service apex-container-control.service \
    >/dev/null 2>&1 || true
  as_root rm -f "${STACK_UNIT}" "${CONTROL_UNIT}" "${STORAGE_UNIT}" "${CONTROL_HELPER}" \
    "${APEXCTL}" "${MODULE_EXECUTOR}" "${MODULE_EXECUTOR_LIBRARY}" /usr/local/libexec/apex/module_config_provider.py "${CONTAINER_LOGGER}" \
    "${APEXCTL_CLI}" "${STACK_ENV}"
  as_root rm -rf "${MANAGEMENT_DIR}"
  as_root systemctl daemon-reload
  # Runtime Image is a separately delivered, potentially shared artifact.
  # Removing the Apex release must not delete it unless explicitly requested.
  if [[ "${APEX_REMOVE_RUNTIME_IMAGE:-0}" == 1 ]]; then
    docker_cmd image rm "${installed_image}" >/dev/null 2>&1 || true
  fi
}

case "${ACTION}" in
  install) install_stack ;;
  smoke) load_and_verify_image; release_smoke_test; bootstrap_runtime_config; install_management; smoke_test ;;
  uninstall) uninstall_stack ;;
  *) echo "Usage: install_stack.sh {install|smoke|uninstall}" >&2; exit 2 ;;
esac
