#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SERVICE_DIR="$(cd "${SCRIPT_DIR}/../systemd" && pwd)"
ENV_DIR="${APEX_ETC_DIR:-/etc/apex}"
ENV_FILE="${ENV_DIR}/apex.env"

# Shared helpers (as_root, existing_env_value, derive_*, write_apex_env, ...)
# and the central default values. Change a default in apex_env_defaults.sh,
# not here.
# shellcheck source=apex_env_lib.sh
source "${SCRIPT_DIR}/apex_env_lib.sh"
# shellcheck source=apex_env_defaults.sh
source "${SCRIPT_DIR}/apex_env_defaults.sh"

resolve_deployment_user
# Core and Backend share one state/revision tree. Explicit custom directories
# remain available; normalize the historical default to the current name.
CONFIG_DIR_VALUE="${APEX_CONFIG_DIR:-${RUN_HOME}/.tj_config/apex-core}"
CONFIG_FILE_VALUE="${APEX_CONFIG_FILE:-${CONFIG_DIR_VALUE}/config.yaml}"
CONFIG_DIR_VALUE="$(dirname "${CONFIG_FILE_VALUE}")"
if [[ "${CONFIG_FILE_VALUE}" == "${RUN_HOME}/.tj_config/apex-beta/config.yaml" ]]; then
  CONFIG_DIR_VALUE="${RUN_HOME}/.tj_config/apex-core"
  CONFIG_FILE_VALUE="${CONFIG_DIR_VALUE}/config.yaml"
fi
INSTALLER_SELECTION_FILE=/run/apex/installer-selection.json
if [[ "${CONFIG_DIR_VALUE}" != /* || "${CONFIG_DIR_VALUE}" == / ||
      "${CONFIG_DIR_VALUE}" == *$'\n'* || "${CONFIG_DIR_VALUE}" == *:* ||
      "${CONFIG_DIR_VALUE}" == *,* ]]; then
  echo "Invalid APEX_CONFIG_DIR: use a non-root absolute path without colon/comma/newline." >&2
  exit 2
fi
active_runtime_value() {
  local key="$1" runtime_file="${CONFIG_DIR_VALUE}/generated/current/runtime.env"
  # Read the existing applied values before the install phase moves the store.
  if [[ "${CONFIG_DIR_VALUE}" == "${RUN_HOME}/.tj_config/apex-core" &&
        ! -e "${runtime_file}" && ! -L "${runtime_file}" ]]; then
    runtime_file="${RUN_HOME}/.tj_config/apex-beta/generated/current/runtime.env"
  fi
  [[ -e "${runtime_file}" || -L "${runtime_file}" ]] || return 0
  [[ -r "${runtime_file}" ]] || { echo "Cannot read active configuration: ${runtime_file}" >&2; return 2; }
  python3 - "${runtime_file}" "${key}" <<'PY'
import pathlib
import shlex
import sys

value = ""
for raw in pathlib.Path(sys.argv[1]).read_text(encoding="utf-8").splitlines():
    line = raw.strip()
    if not line or line.startswith("#"):
        continue
    if line.startswith("export "):
        line = line[7:].lstrip()
    fields = shlex.split(line, comments=True, posix=True)
    if len(fields) == 1 and "=" in fields[0]:
        key, candidate = fields[0].split("=", 1)
        if key == sys.argv[2]:
            value = candidate
print(value)
PY
}

# Never consume a stale selection from an interrupted earlier installer run.
as_root rm -f "${INSTALLER_SELECTION_FILE}"
ROS_LOG_DIR_VALUE="${DEFAULT_ROS_LOG_DIR}"
SUDOERS_FILE="/etc/sudoers.d/apex-${RUN_USER}"
ROBOT_PLATFORM_FROM_ARG=0
COMPUTE_PLATFORM_FROM_ARG=0
ROBOT_MODEL_FROM_ARG=0
STAND_SHOULDER_WIDTH_FROM_ARG=0
STAND_HEIGHT_FROM_ARG=0
ROBOT_IP_FROM_ARG=0
ROBOT_IP_FROM_ENV=0
TELEOP_MODE_FROM_ARG=0
DDS_FROM_ARG=0
CYCLONEDDS_INTERFACE_FROM_ARG=0
ROS_DOMAIN_ID_FROM_ARG=0
ROS_LOCALHOST_ONLY_FROM_ARG=0
ROS_NAMESPACE_FROM_ARG=0
DNSMASQ_INTERFACE_FROM_ARG=0
DNSMASQ_HOST_IP_FROM_ARG=0
DNSMASQ_LEASE_TIME_FROM_ARG=0
ENABLE_DNSMASQ_FROM_ARG=0

robot_config_file() {
  local config_dir="${APEX_MARVIN_ROS_CONTROL_CONFIG_DIR:-/opt/kernelmind/apex/install/marvin_ros_control/share/marvin_ros_control/config}"
  resolve_robot_config_file \
    "${config_dir}" "${ROBOT_PLATFORM_VALUE}" "${ROBOT_MODEL_VALUE}"
}

update_robot_ip_yaml() {
  local config_file
  config_file="$(robot_config_file)"
  write_robot_ip_yaml "${config_file}" "${ROBOT_IP_VALUE}"
}

# Prints a numbered menu of $options and stores the chosen option in $__resultvar.
# Usage: prompt_select RESULT_VAR "Prompt title" "current_value" opt1 opt2 ...
prompt_select() {
  local __resultvar="$1"
  local prompt_label="$2"
  local current_value="$3"
  shift 3
  local options=("$@")
  local default_index=1
  local i
  echo "${prompt_label}"
  for i in "${!options[@]}"; do
    local marker=""
    if [[ "${options[$i]}" == "${current_value}" ]]; then
      default_index=$((i + 1))
      marker="  (current)"
    fi
    echo "  $((i + 1))) ${options[$i]}${marker}"
  done
  local choice
  read -r -p "Enter choice [${default_index}]: " choice
  choice="${choice:-${default_index}}"
  if [[ ! "${choice}" =~ ^[0-9]+$ ]] || ((choice < 1 || choice > ${#options[@]})); then
    echo "Invalid selection: ${choice}. Enter a number between 1 and ${#options[@]}." >&2
    exit 2
  fi
  printf -v "${__resultvar}" '%s' "${options[$((choice - 1))]}"
}

# Resolve every value as: explicit override > existing apex.env value > default.
ROS_DOMAIN_ID_VALUE="${ROS_DOMAIN_ID:-$(active_runtime_value ROS_DOMAIN_ID)}"
ROS_DOMAIN_ID_VALUE="${ROS_DOMAIN_ID_VALUE:-$(existing_env_value ROS_DOMAIN_ID)}"
ROS_DOMAIN_ID_VALUE="${ROS_DOMAIN_ID_VALUE:-${DEFAULT_ROS_DOMAIN_ID}}"
ROS_LOCALHOST_ONLY_VALUE="${ROS_LOCALHOST_ONLY:-$(active_runtime_value ROS_LOCALHOST_ONLY)}"
ROS_LOCALHOST_ONLY_VALUE="${ROS_LOCALHOST_ONLY_VALUE:-$(existing_env_value ROS_LOCALHOST_ONLY)}"
ROS_LOCALHOST_ONLY_VALUE="${ROS_LOCALHOST_ONLY_VALUE:-${DEFAULT_ROS_LOCALHOST_ONLY}}"
ROS_NAMESPACE_VALUE="${APEX_ROS_NAMESPACE:-$(active_runtime_value APEX_ROS_NAMESPACE)}"
ROS_NAMESPACE_VALUE="${ROS_NAMESPACE_VALUE:-$(existing_env_value APEX_ROS_NAMESPACE)}"
ROS_NAMESPACE_VALUE="${ROS_NAMESPACE_VALUE:-${DEFAULT_APEX_ROS_NAMESPACE}}"
ROBOT_PLATFORM_VALUE="${APEX_ROBOT_PLATFORM:-$(active_runtime_value APEX_ROBOT_PLATFORM)}"
ROBOT_PLATFORM_VALUE="${ROBOT_PLATFORM_VALUE:-$(existing_env_value APEX_ROBOT_PLATFORM)}"
ROBOT_PLATFORM_VALUE="${ROBOT_PLATFORM_VALUE:-${DEFAULT_APEX_ROBOT_PLATFORM}}"
COMPUTE_PLATFORM_VALUE="${APEX_COMPUTE_PLATFORM:-$(active_runtime_value APEX_COMPUTE_PLATFORM)}"
COMPUTE_PLATFORM_VALUE="${COMPUTE_PLATFORM_VALUE:-$(existing_env_value APEX_COMPUTE_PLATFORM)}"
COMPUTE_PLATFORM_VALUE="${COMPUTE_PLATFORM_VALUE:-}"
ROBOT_MODEL_VALUE="${APEX_ROBOT_MODEL:-$(active_runtime_value APEX_ROBOT_MODEL)}"
ROBOT_MODEL_VALUE="${ROBOT_MODEL_VALUE:-$(existing_env_value APEX_ROBOT_MODEL)}"
ROBOT_MODEL_VALUE="${ROBOT_MODEL_VALUE:-}"
STAND_SHOULDER_WIDTH_VALUE="${APEX_STAND_SHOULDER_WIDTH_M:-$(active_runtime_value APEX_STAND_SHOULDER_WIDTH_M)}"
STAND_SHOULDER_WIDTH_VALUE="${STAND_SHOULDER_WIDTH_VALUE:-$(existing_env_value APEX_STAND_SHOULDER_WIDTH_M)}"
STAND_HEIGHT_VALUE="${APEX_STAND_HEIGHT_M:-$(active_runtime_value APEX_STAND_HEIGHT_M)}"
STAND_HEIGHT_VALUE="${STAND_HEIGHT_VALUE:-$(existing_env_value APEX_STAND_HEIGHT_M)}"
ROBOT_IP_VALUE="${APEX_ROBOT_IP:-$(existing_env_value APEX_ROBOT_IP)}"
if [[ -n "${APEX_ROBOT_IP:-}" ]]; then
  ROBOT_IP_FROM_ENV=1
fi
TELEOP_MODE_VALUE="${APEX_TELEOP_MODE:-$(active_runtime_value APEX_TELEOP_MODE)}"
TELEOP_MODE_VALUE="${TELEOP_MODE_VALUE:-$(existing_env_value APEX_TELEOP_MODE)}"
TELEOP_MODE_VALUE="${TELEOP_MODE_VALUE:-${DEFAULT_APEX_TELEOP_MODE}}"
DDS_VALUE="${APEX_DDS:-$(active_runtime_value APEX_DDS)}"
DDS_VALUE="${DDS_VALUE:-$(existing_env_value APEX_DDS)}"
DDS_VALUE="${DDS_VALUE:-${DEFAULT_APEX_DDS}}"
DNSMASQ_INTERFACE_VALUE="${APEX_DNSMASQ_INTERFACE:-$(existing_env_value APEX_DNSMASQ_INTERFACE)}"
DNSMASQ_INTERFACE_VALUE="${DNSMASQ_INTERFACE_VALUE:-${DEFAULT_APEX_DNSMASQ_INTERFACE}}"
CYCLONEDDS_INTERFACE_VALUE="${APEX_CYCLONEDDS_INTERFACE:-$(active_runtime_value APEX_CYCLONEDDS_INTERFACE)}"
CYCLONEDDS_INTERFACE_VALUE="${CYCLONEDDS_INTERFACE_VALUE:-$(existing_env_value APEX_CYCLONEDDS_INTERFACE)}"
CYCLONEDDS_INTERFACE_VALUE="${CYCLONEDDS_INTERFACE_VALUE:-${DEFAULT_APEX_CYCLONEDDS_INTERFACE}}"
CYCLONEDDS_INTERFACE_VALUE="${CYCLONEDDS_INTERFACE_VALUE:-${DNSMASQ_INTERFACE_VALUE}}"
DNSMASQ_HOST_IP_VALUE="${APEX_DNSMASQ_HOST_IP:-$(existing_env_value APEX_DNSMASQ_HOST_IP)}"
DNSMASQ_HOST_IP_VALUE="${DNSMASQ_HOST_IP_VALUE:-$(strip_cidr "${APEX_DNSMASQ_HOST_CIDR:-$(existing_env_value APEX_DNSMASQ_HOST_CIDR)}")}"
DNSMASQ_HOST_IP_VALUE="${DNSMASQ_HOST_IP_VALUE:-${DEFAULT_APEX_DNSMASQ_HOST_IP}}"
DNSMASQ_LEASE_TIME_VALUE="${APEX_DNSMASQ_LEASE_TIME:-$(existing_env_value APEX_DNSMASQ_LEASE_TIME)}"
DNSMASQ_LEASE_TIME_VALUE="${DNSMASQ_LEASE_TIME_VALUE:-${DEFAULT_APEX_DNSMASQ_LEASE_TIME}}"
ENABLE_DNSMASQ_VALUE="${APEX_ENABLE_DNSMASQ:-$(existing_env_value APEX_ENABLE_DNSMASQ)}"
ENABLE_DNSMASQ_VALUE="${ENABLE_DNSMASQ_VALUE:-${DEFAULT_APEX_ENABLE_DNSMASQ}}"
ROS_SETUP_VALUE="${APEX_ROS_SETUP:-$(existing_env_value APEX_ROS_SETUP)}"
ROS_SETUP_VALUE="${ROS_SETUP_VALUE:-$(detect_ros_setup || true)}"
ROS_SETUP_VALUE="${ROS_SETUP_VALUE:-${DEFAULT_APEX_ROS_SETUP}}"
WS_SETUP_VALUE="${APEX_WS_SETUP:-$(existing_env_value APEX_WS_SETUP)}"
WS_SETUP_VALUE="${WS_SETUP_VALUE:-${DEFAULT_APEX_WS_SETUP}}"
BACKEND_HOST_VALUE="$(existing_env_value APEX_BACKEND_HOST)"
BACKEND_HOST_VALUE="${BACKEND_HOST_VALUE:-${DEFAULT_APEX_BACKEND_HOST}}"
BACKEND_PORT_VALUE="$(existing_env_value APEX_BACKEND_PORT)"
BACKEND_PORT_VALUE="${BACKEND_PORT_VALUE:-${DEFAULT_APEX_BACKEND_PORT}}"
CONFIG_API_TOKEN_VALUE="${APEX_CONFIG_API_TOKEN:-$(existing_env_value APEX_CONFIG_API_TOKEN)}"
ALLOW_UNSECURED_WRITES_EXISTING="$(existing_env_value APEX_CONFIG_ALLOW_UNSECURED_WRITES)"
ALLOW_UNSECURED_WRITES_VALUE="${APEX_CONFIG_ALLOW_UNSECURED_WRITES:-${ALLOW_UNSECURED_WRITES_EXISTING}}"
if [[ -z "${APEX_CONFIG_ALLOW_UNSECURED_WRITES+x}" &&
      "${ALLOW_UNSECURED_WRITES_EXISTING}" == "${PREVIOUS_DEFAULT_APEX_CONFIG_ALLOW_UNSECURED_WRITES}" ]]; then
  ALLOW_UNSECURED_WRITES_VALUE="${DEFAULT_APEX_CONFIG_ALLOW_UNSECURED_WRITES}"
fi
ALLOW_UNSECURED_WRITES_VALUE="${ALLOW_UNSECURED_WRITES_VALUE:-${DEFAULT_APEX_CONFIG_ALLOW_UNSECURED_WRITES}}"
CORS_ALLOWED_ORIGINS_EXISTING="$(existing_env_value APEX_CORS_ALLOWED_ORIGINS)"
CORS_ALLOWED_ORIGINS_VALUE="${APEX_CORS_ALLOWED_ORIGINS:-${CORS_ALLOWED_ORIGINS_EXISTING}}"
if [[ -z "${APEX_CORS_ALLOWED_ORIGINS+x}" &&
      "${CORS_ALLOWED_ORIGINS_EXISTING}" == "${PREVIOUS_DEFAULT_APEX_CORS_ALLOWED_ORIGINS}" ]]; then
  CORS_ALLOWED_ORIGINS_VALUE="${DEFAULT_APEX_CORS_ALLOWED_ORIGINS}"
fi
CORS_ALLOWED_ORIGINS_VALUE="${CORS_ALLOWED_ORIGINS_VALUE:-${DEFAULT_APEX_CORS_ALLOWED_ORIGINS}}"
CONFIG_MAX_BODY_BYTES_VALUE="${APEX_CONFIG_MAX_BODY_BYTES:-$(existing_env_value APEX_CONFIG_MAX_BODY_BYTES)}"
CONFIG_MAX_BODY_BYTES_VALUE="${CONFIG_MAX_BODY_BYTES_VALUE:-${DEFAULT_APEX_CONFIG_MAX_BODY_BYTES}}"
CONFIG_JOINT_STATE_STALE_SEC_VALUE="${APEX_CONFIG_JOINT_STATE_STALE_SEC:-$(existing_env_value APEX_CONFIG_JOINT_STATE_STALE_SEC)}"
CONFIG_JOINT_STATE_STALE_SEC_VALUE="${CONFIG_JOINT_STATE_STALE_SEC_VALUE:-${DEFAULT_APEX_CONFIG_JOINT_STATE_STALE_SEC}}"
CONFIG_MAX_SAFE_JOINT_VELOCITY_VALUE="${APEX_CONFIG_MAX_SAFE_JOINT_VELOCITY_RAD_S:-$(existing_env_value APEX_CONFIG_MAX_SAFE_JOINT_VELOCITY_RAD_S)}"
CONFIG_MAX_SAFE_JOINT_VELOCITY_VALUE="${CONFIG_MAX_SAFE_JOINT_VELOCITY_VALUE:-${DEFAULT_APEX_CONFIG_MAX_SAFE_JOINT_VELOCITY_RAD_S}}"
CONFIG_REQUIRED_STATIONARY_SEC_VALUE="${APEX_CONFIG_REQUIRED_STATIONARY_SEC:-$(existing_env_value APEX_CONFIG_REQUIRED_STATIONARY_SEC)}"
CONFIG_REQUIRED_STATIONARY_SEC_VALUE="${CONFIG_REQUIRED_STATIONARY_SEC_VALUE:-${DEFAULT_APEX_CONFIG_REQUIRED_STATIONARY_SEC}}"
case "${ALLOW_UNSECURED_WRITES_VALUE,,}" in
  1|true|yes|on) ALLOW_UNSECURED_WRITES_VALUE="1" ;;
  0|false|no|off) ALLOW_UNSECURED_WRITES_VALUE="0" ;;
  *)
    echo "Invalid APEX_CONFIG_ALLOW_UNSECURED_WRITES: ${ALLOW_UNSECURED_WRITES_VALUE}. Use 0 or 1." >&2
    exit 2
    ;;
esac
if [[ -z "${CONFIG_API_TOKEN_VALUE}" ]]; then
  CONFIG_API_TOKEN_VALUE="$(od -An -N32 -tx1 /dev/urandom | tr -d ' \n')"
fi
if [[ ! "${CONFIG_API_TOKEN_VALUE}" =~ ^[A-Za-z0-9_-]{43,128}$ ]]; then
  if [[ -n "${APEX_CONFIG_API_TOKEN:-}" && "${ALLOW_UNSECURED_WRITES_VALUE}" != "1" ]]; then
    echo "Invalid APEX_CONFIG_API_TOKEN. Use 43-128 base64url/hex characters." >&2
    exit 2
  fi
  echo "APEX_CONFIG_API_TOKEN is weak or invalid; rotating the inactive/fallback token." >&2
  CONFIG_API_TOKEN_VALUE="$(od -An -N32 -tx1 /dev/urandom | tr -d ' \n')"
fi
if [[ ! "${CONFIG_MAX_BODY_BYTES_VALUE}" =~ ^[0-9]+$ ]] ||
   ((CONFIG_MAX_BODY_BYTES_VALUE < 1024)); then
  echo "Invalid APEX_CONFIG_MAX_BODY_BYTES: ${CONFIG_MAX_BODY_BYTES_VALUE}. Minimum is 1024." >&2
  exit 2
fi
# Preserve the active/customer path. Only unconfigured installs select host home.
BAG_STORAGE_ROOT_VALUE="$(active_runtime_value BAG_STORAGE_ROOT)"
BAG_STORAGE_ROOT_VALUE="${BAG_STORAGE_ROOT_VALUE:-${APEX_BAG_STORAGE_ROOT:-$(existing_env_value BAG_STORAGE_ROOT)}}"
BAG_STORAGE_ROOT_VALUE="${BAG_STORAGE_ROOT_VALUE:-${RUN_HOME}/BAG_STORAGE}"

usage() {
  cat <<'EOF'
Usage: install_systemd_services.sh [options]

Options:
  --robot-platform gento|pro
                          Select systemd launch platform written to /etc/apex/apex.env.
  --compute-platform orin|thor
                          Select compute platform written to /etc/apex/apex.env.
  --robot-model MODEL      Set robot model written to /etc/apex/apex.env.
                          For Gento: Gento_luna_v2|Gento_luna_v3_615|Gento_luna_v3_680|Gento_luna_v3_750|Gento_skye_v1|Gento_skye_v2_920. For pro: pro_arm_base, e.g. pro_m6s_696_new.
                          base: legacy|new|m6stand|m6litestand|user. arm: m6s_696|m3s_615|m6s_lite_615|m6s_lite_680|m6s_lite_750|m6s_809.
                          m6stand/m6litestand are fixed CAD stand profiles; user uses customer dimensions.
  --stand-shoulder-width-m METRES
                          Joint1 axis center distance; required for the user stand.
  --stand-height-m METRES  Ground-to-Joint1 axis height; required for the user stand.
  --robot-ip IP            Set APEX_ROBOT_IP and the selected robot config's robot_ip.
  --teleop-mode controller|dexhand
                          Set teleoperation input mode written to /etc/apex/apex.env.
  --dds fastdds|cyclone    Select the ROS 2 DDS implementation written to /etc/apex/apex.env.
                          cyclone uses /etc/apex/cyclonedds.xml.
  --cyclonedds-interface IFACE
                          Network interface used by Cyclone DDS. Defaults to
                          APEX_DNSMASQ_INTERFACE; set explicitly on multi-NIC hosts.
  --ros-domain-id ID        Set ROS_DOMAIN_ID written to /etc/apex/apex.env.
  --ros-localhost-only 0|1  Set ROS_LOCALHOST_ONLY written to /etc/apex/apex.env.
  --ros-namespace NAME      Set the Apex ROS namespace (default: tj).
  --enable-dnsmasq 0|1      Enable or disable the Apex dnsmasq DHCP service.
  --dnsmasq-interface IFACE Set interface used by apex-dnsmasq.service.
  --dnsmasq-host-ip IP      Set host interface IP. /24 mask is fixed and DHCP range is derived.
  --dnsmasq-lease-time TIME Set DHCP lease time, e.g. 12h.
  -h, --help                Show this help.

Environment overrides:
  APEX_ROBOT_PLATFORM
  APEX_COMPUTE_PLATFORM
  APEX_ROBOT_MODEL
  APEX_STAND_SHOULDER_WIDTH_M
  APEX_STAND_HEIGHT_M
  APEX_ROBOT_IP
  APEX_TELEOP_MODE
  APEX_DDS
  APEX_CYCLONEDDS_INTERFACE
  APEX_BAG_STORAGE_ROOT
  ROS_DOMAIN_ID
  ROS_LOCALHOST_ONLY
  APEX_ROS_NAMESPACE
  APEX_ENABLE_DNSMASQ
  APEX_DNSMASQ_INTERFACE
  APEX_DNSMASQ_HOST_IP
  APEX_DNSMASQ_HOST_CIDR
  APEX_DNSMASQ_LEASE_TIME
  APEX_CONFIG_API_TOKEN
  APEX_CONFIG_ALLOW_UNSECURED_WRITES
  APEX_CORS_ALLOWED_ORIGINS
  APEX_CONFIG_MAX_BODY_BYTES
  APEX_CONFIG_JOINT_STATE_STALE_SEC
  APEX_CONFIG_MAX_SAFE_JOINT_VELOCITY_RAD_S
  APEX_CONFIG_REQUIRED_STATIONARY_SEC

Defaults live in apex_env_defaults.sh next to this script.
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --robot-platform)
      ROBOT_PLATFORM_VALUE="${2:?missing value for --robot-platform}"
      ROBOT_PLATFORM_FROM_ARG=1
      shift 2
      ;;
    --compute-platform)
      COMPUTE_PLATFORM_VALUE="${2:?missing value for --compute-platform}"
      COMPUTE_PLATFORM_FROM_ARG=1
      shift 2
      ;;
    --robot-model)
      ROBOT_MODEL_VALUE="${2:?missing value for --robot-model}"
      ROBOT_MODEL_FROM_ARG=1
      shift 2
      ;;
    --stand-shoulder-width-m)
      STAND_SHOULDER_WIDTH_VALUE="${2:?missing value for --stand-shoulder-width-m}"
      STAND_SHOULDER_WIDTH_FROM_ARG=1
      shift 2
      ;;
    --stand-height-m)
      STAND_HEIGHT_VALUE="${2:?missing value for --stand-height-m}"
      STAND_HEIGHT_FROM_ARG=1
      shift 2
      ;;
    --robot-ip)
      ROBOT_IP_VALUE="${2:?missing value for --robot-ip}"
      ROBOT_IP_FROM_ARG=1
      shift 2
      ;;
    --teleop-mode)
      TELEOP_MODE_VALUE="${2:?missing value for --teleop-mode}"
      TELEOP_MODE_FROM_ARG=1
      shift 2
      ;;
    --dds)
      DDS_VALUE="${2:?missing value for --dds}"
      DDS_FROM_ARG=1
      shift 2
      ;;
    --cyclonedds-interface)
      CYCLONEDDS_INTERFACE_VALUE="${2:?missing value for --cyclonedds-interface}"
      CYCLONEDDS_INTERFACE_FROM_ARG=1
      shift 2
      ;;
    --ros-domain-id)
      ROS_DOMAIN_ID_VALUE="${2:?missing value for --ros-domain-id}"
      ROS_DOMAIN_ID_FROM_ARG=1
      shift 2
      ;;
    --ros-localhost-only)
      ROS_LOCALHOST_ONLY_VALUE="${2:?missing value for --ros-localhost-only}"
      ROS_LOCALHOST_ONLY_FROM_ARG=1
      shift 2
      ;;
    --ros-namespace)
      ROS_NAMESPACE_VALUE="${2:?missing value for --ros-namespace}"
      ROS_NAMESPACE_FROM_ARG=1
      shift 2
      ;;
    --enable-dnsmasq)
      ENABLE_DNSMASQ_VALUE="${2:?missing value for --enable-dnsmasq}"
      ENABLE_DNSMASQ_FROM_ARG=1
      shift 2
      ;;
    --dnsmasq-interface)
      DNSMASQ_INTERFACE_VALUE="${2:?missing value for --dnsmasq-interface}"
      DNSMASQ_INTERFACE_FROM_ARG=1
      shift 2
      ;;
    --dnsmasq-host-ip)
      DNSMASQ_HOST_IP_VALUE="${2:?missing value for --dnsmasq-host-ip}"
      DNSMASQ_HOST_IP_FROM_ARG=1
      shift 2
      ;;
    --dnsmasq-host-cidr)
      DNSMASQ_HOST_IP_VALUE="$(strip_cidr "${2:?missing value for --dnsmasq-host-cidr}")"
      DNSMASQ_HOST_IP_FROM_ARG=1
      shift 2
      ;;
    --dnsmasq-dhcp-start)
      echo "Ignoring deprecated --dnsmasq-dhcp-start; DHCP range is derived from host IP." >&2
      shift 2
      ;;
    --dnsmasq-dhcp-end)
      echo "Ignoring deprecated --dnsmasq-dhcp-end; DHCP range is derived from host IP." >&2
      shift 2
      ;;
    --dnsmasq-lease-time)
      DNSMASQ_LEASE_TIME_VALUE="${2:?missing value for --dnsmasq-lease-time}"
      DNSMASQ_LEASE_TIME_FROM_ARG=1
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown argument: $1" >&2
      usage >&2
      exit 2
      ;;
  esac
done

ROBOT_PLATFORM_VALUE="$(echo "${ROBOT_PLATFORM_VALUE}" | tr '[:upper:]' '[:lower:]')"
case "${ROBOT_PLATFORM_VALUE}" in
  gento|pro) ;;
  *)
    echo "Unsupported robot platform: ${ROBOT_PLATFORM_VALUE}. Valid values: gento, pro." >&2
    exit 2
    ;;
esac

if [[ "${ROBOT_PLATFORM_FROM_ARG}" -eq 0 && -t 0 ]]; then
  prompt_select ROBOT_PLATFORM_VALUE "Select APEX_ROBOT_PLATFORM:" "${ROBOT_PLATFORM_VALUE}" gento pro
  ROBOT_PLATFORM_FROM_ARG=1
fi

COMPUTE_PLATFORM_VALUE="$(echo "${COMPUTE_PLATFORM_VALUE}" | tr '[:upper:]' '[:lower:]')"
COMPUTE_PLATFORM_VALUE="${COMPUTE_PLATFORM_VALUE:-${DEFAULT_APEX_COMPUTE_PLATFORM}}"
case "${COMPUTE_PLATFORM_VALUE}" in
  orin|thor) ;;
  *)
    echo "Unsupported compute platform: ${COMPUTE_PLATFORM_VALUE}. Valid values: orin, thor." >&2
    exit 2
    ;;
esac
if [[ "${COMPUTE_PLATFORM_FROM_ARG}" -eq 0 && -t 0 ]]; then
  prompt_select COMPUTE_PLATFORM_VALUE "Select APEX_COMPUTE_PLATFORM:" "${COMPUTE_PLATFORM_VALUE}" orin thor
  COMPUTE_PLATFORM_FROM_ARG=1
fi

ROBOT_MODEL_VALUE="$(echo "${ROBOT_MODEL_VALUE}" | tr '[:upper:]' '[:lower:]')"
case "${ROBOT_MODEL_VALUE,,}" in
  luna|luna_v2|gento_luna_v2) ROBOT_MODEL_VALUE="Gento_luna_v2" ;;
  luna_v3_615|luna_v3|lunav3|lunav3615|gento_luna_v3_615) ROBOT_MODEL_VALUE="Gento_luna_v3_615" ;;
  luna_v3_680|lunav3680|luna680|gento_luna_v3_680) ROBOT_MODEL_VALUE="Gento_luna_v3_680" ;;
  luna_v3_750|lunav3750|luna750|gento_luna_v3_750) ROBOT_MODEL_VALUE="Gento_luna_v3_750" ;;
  sky|skye|skye_v1|gento_skye_v1) ROBOT_MODEL_VALUE="Gento_skye_v1" ;;
  skye_v2_920|skyev2|skye_v2|skye920|gento_skye_v2|gento_skye_v2_920) ROBOT_MODEL_VALUE="Gento_skye_v2_920" ;;
esac
if [[ -z "${ROBOT_MODEL_VALUE}" ]]; then
  if [[ "${ROBOT_PLATFORM_VALUE}" == "gento" ]]; then
    ROBOT_MODEL_VALUE="${DEFAULT_APEX_ROBOT_MODEL_GENTO}"
  else
    ROBOT_MODEL_VALUE="${DEFAULT_APEX_ROBOT_MODEL_PRO}"
  fi
elif [[ "${ROBOT_PLATFORM_VALUE}" == "gento" && "${ROBOT_MODEL_FROM_ARG}" -eq 0 ]]; then
  case "${ROBOT_MODEL_VALUE}" in
    Gento_luna_v2|Gento_luna_v3_615|Gento_luna_v3_680|Gento_luna_v3_750|Gento_skye_v1|Gento_skye_v2_920) ;;
    *) ROBOT_MODEL_VALUE="${DEFAULT_APEX_ROBOT_MODEL_GENTO}" ;;
  esac
elif [[ "${ROBOT_PLATFORM_VALUE}" != "gento" && "${ROBOT_MODEL_FROM_ARG}" -eq 0 ]]; then
  case "${ROBOT_MODEL_VALUE}" in
    pro_*_*)
      ;;
    *)
      ROBOT_MODEL_VALUE="${DEFAULT_APEX_ROBOT_MODEL_PRO}"
      ;;
  esac
fi
if [[ "${ROBOT_PLATFORM_VALUE}" == "gento" && "${ROBOT_MODEL_VALUE}" != "Gento_luna_v2" && "${ROBOT_MODEL_VALUE}" != "Gento_luna_v3_615" && "${ROBOT_MODEL_VALUE}" != "Gento_luna_v3_680" && "${ROBOT_MODEL_VALUE}" != "Gento_luna_v3_750" && "${ROBOT_MODEL_VALUE}" != "Gento_skye_v1" && "${ROBOT_MODEL_VALUE}" != "Gento_skye_v2_920" ]]; then
  echo "Unsupported robot model: ${ROBOT_MODEL_VALUE}. Valid values: Gento_luna_v2, Gento_luna_v3_615, Gento_luna_v3_680, Gento_luna_v3_750, Gento_skye_v1, Gento_skye_v2_920." >&2
  exit 2
fi
if [[ "${ROBOT_PLATFORM_VALUE}" != "gento" && ! "${ROBOT_MODEL_VALUE}" =~ ^pro_[a-z0-9_]+_[a-z0-9]+$ ]]; then
  echo "Unsupported robot model: ${ROBOT_MODEL_VALUE}. For ${ROBOT_PLATFORM_VALUE}, use pro_arm_base format, e.g. pro_m6s_696_new." >&2
  exit 2
fi
if [[ "${ROBOT_PLATFORM_VALUE}" != "gento" ]]; then
  BASE_MODEL_CURRENT="${ROBOT_MODEL_VALUE##*_}"
  ROBOT_MODEL_BODY="${ROBOT_MODEL_VALUE#pro_}"
  ARM_MODEL_CURRENT="${ROBOT_MODEL_BODY%_*}"
  case "${BASE_MODEL_CURRENT}" in
    legacy|new|m6stand|m6litestand|user) ;;
    *)
      echo "Unsupported stand model: ${BASE_MODEL_CURRENT}. Valid values: legacy, new, m6stand, m6litestand, user." >&2
      exit 2
      ;;
  esac
  case "${ARM_MODEL_CURRENT}" in
    m6s_696|m3s_615|m6s_lite_615|m6s_lite_680|m6s_lite_750|m6s_809) ;;
    *)
      echo "Unsupported arm model: ${ARM_MODEL_CURRENT}." >&2
      exit 2
      ;;
  esac
fi

if [[ "${ROBOT_PLATFORM_VALUE}" == "gento" && "${ROBOT_MODEL_FROM_ARG}" -eq 0 && -t 0 ]]; then
  prompt_select ROBOT_MODEL_VALUE "Select APEX_ROBOT_MODEL:" "${ROBOT_MODEL_VALUE}" Gento_luna_v2 Gento_luna_v3_615 Gento_luna_v3_680 Gento_luna_v3_750 Gento_skye_v1 Gento_skye_v2_920
  ROBOT_MODEL_FROM_ARG=1
fi
if [[ "${ROBOT_PLATFORM_VALUE}" != "gento" && "${ROBOT_MODEL_FROM_ARG}" -eq 0 && -t 0 ]]; then
  BASE_MODEL_CURRENT="${ROBOT_MODEL_VALUE##*_}"
  ROBOT_MODEL_BODY="${ROBOT_MODEL_VALUE#pro_}"
  ARM_MODEL_CURRENT="${ROBOT_MODEL_BODY%_*}"
  prompt_select BASE_MODEL_SELECTED "Select APEX_BASE_MODEL:" "${BASE_MODEL_CURRENT}" legacy new m6stand m6litestand user
  prompt_select ARM_MODEL_SELECTED "Select APEX_ARM_MODEL:" "${ARM_MODEL_CURRENT}" m6s_696 m3s_615 m6s_lite_615 m6s_lite_680 m6s_lite_750 m6s_809
  ROBOT_MODEL_VALUE="pro_${ARM_MODEL_SELECTED}_${BASE_MODEL_SELECTED}"
  ROBOT_MODEL_FROM_ARG=1
  if [[ ! "${ROBOT_MODEL_VALUE}" =~ ^pro_[a-z0-9_]+_[a-z0-9]+$ ]]; then
    echo "Unsupported robot model: ${ROBOT_MODEL_VALUE}. For ${ROBOT_PLATFORM_VALUE}, use pro_arm_base format, e.g. pro_m6s_696_new." >&2
    exit 2
  fi
fi

if [[ "${ROBOT_PLATFORM_VALUE}" != "gento" && "${ROBOT_MODEL_VALUE##*_}" == "user" ]]; then
  if [[ ( -z "${STAND_SHOULDER_WIDTH_VALUE}" || -z "${STAND_HEIGHT_VALUE}" ) && ! -t 0 ]]; then
    echo "The user stand requires --stand-shoulder-width-m and --stand-height-m (or matching APEX_STAND_* environment values)." >&2
    exit 2
  fi
  STAND_SHOULDER_WIDTH_VALUE="${STAND_SHOULDER_WIDTH_VALUE:-0.401}"
  STAND_HEIGHT_VALUE="${STAND_HEIGHT_VALUE:-1.121}"
  if [[ "${STAND_SHOULDER_WIDTH_FROM_ARG}" -eq 0 && -z "${APEX_STAND_SHOULDER_WIDTH_M:-}" && -t 0 ]]; then
    read -r -p "Enter shoulder axis center distance in metres [${STAND_SHOULDER_WIDTH_VALUE}]: " STAND_SHOULDER_WIDTH_INPUT
    STAND_SHOULDER_WIDTH_VALUE="${STAND_SHOULDER_WIDTH_INPUT:-${STAND_SHOULDER_WIDTH_VALUE}}"
    STAND_SHOULDER_WIDTH_FROM_ARG=1
  fi
  if [[ "${STAND_HEIGHT_FROM_ARG}" -eq 0 && -z "${APEX_STAND_HEIGHT_M:-}" && -t 0 ]]; then
    read -r -p "Enter ground-to-arm-axis height in metres [${STAND_HEIGHT_VALUE}]: " STAND_HEIGHT_INPUT
    STAND_HEIGHT_VALUE="${STAND_HEIGHT_INPUT:-${STAND_HEIGHT_VALUE}}"
    STAND_HEIGHT_FROM_ARG=1
  fi
  if [[ ! "${STAND_SHOULDER_WIDTH_VALUE}" =~ ^[0-9]+([.][0-9]+)?$ ]] ||
     ! awk -v value="${STAND_SHOULDER_WIDTH_VALUE}" 'BEGIN { exit !(value > 0) }'; then
    echo "Invalid user stand shoulder width: ${STAND_SHOULDER_WIDTH_VALUE}. Enter positive metres." >&2
    exit 2
  fi
  if [[ ! "${STAND_HEIGHT_VALUE}" =~ ^[0-9]+([.][0-9]+)?$ ]] ||
     ! awk -v value="${STAND_HEIGHT_VALUE}" 'BEGIN { exit !(value > 0) }'; then
    echo "Invalid user stand height: ${STAND_HEIGHT_VALUE}. Enter positive metres." >&2
    exit 2
  fi
fi

TELEOP_MODE_VALUE="$(echo "${TELEOP_MODE_VALUE}" | tr '[:upper:]' '[:lower:]')"
case "${TELEOP_MODE_VALUE}" in
  controller|dexhand) ;;
  *)
    echo "Unsupported teleop mode: ${TELEOP_MODE_VALUE}. Valid values: controller, dexhand." >&2
    exit 2
    ;;
esac

if [[ "${TELEOP_MODE_FROM_ARG}" -eq 0 && -t 0 ]]; then
  prompt_select TELEOP_MODE_VALUE "Select APEX_TELEOP_MODE:" "${TELEOP_MODE_VALUE}" controller dexhand
  TELEOP_MODE_FROM_ARG=1
fi

DDS_VALUE="$(echo "${DDS_VALUE}" | tr '[:upper:]' '[:lower:]')"
case "${DDS_VALUE}" in
  cyclonedds) DDS_VALUE="cyclone" ;;
  fastrtps) DDS_VALUE="fastdds" ;;
esac
case "${DDS_VALUE}" in
  fastdds|cyclone) ;;
  *)
    echo "Unsupported DDS implementation: ${DDS_VALUE}. Valid values: fastdds, cyclone." >&2
    exit 2
    ;;
esac

if [[ "${DDS_FROM_ARG}" -eq 0 && -t 0 ]]; then
  prompt_select DDS_VALUE "Select APEX_DDS:" "${DDS_VALUE}" fastdds cyclone
  DDS_FROM_ARG=1
fi

if [[ "${DDS_VALUE}" == "cyclone" &&
      "${CYCLONEDDS_INTERFACE_FROM_ARG}" -eq 0 && -t 0 ]]; then
  read -r -p "Enter Cyclone DDS network interface [${CYCLONEDDS_INTERFACE_VALUE}]: " CYCLONEDDS_INTERFACE_INPUT
  CYCLONEDDS_INTERFACE_VALUE="${CYCLONEDDS_INTERFACE_INPUT:-${CYCLONEDDS_INTERFACE_VALUE}}"
  CYCLONEDDS_INTERFACE_FROM_ARG=1
fi
if [[ ! "${CYCLONEDDS_INTERFACE_VALUE}" =~ ^[A-Za-z0-9_.:-]+$ ]]; then
  echo "Invalid Cyclone DDS interface: ${CYCLONEDDS_INTERFACE_VALUE}." >&2
  exit 2
fi
# Inherited legacy NIC names may no longer exist on the staging host.
if [[ "${DDS_VALUE}" == cyclone && ! -d "/sys/class/net/${CYCLONEDDS_INTERFACE_VALUE}" ]]; then
  if [[ "${CYCLONEDDS_INTERFACE_FROM_ARG}" == 1 || ! -d "/sys/class/net/${DNSMASQ_INTERFACE_VALUE}" ]]; then
    echo "ERROR: configured Cyclone DDS interface does not exist: ${CYCLONEDDS_INTERFACE_VALUE}" >&2
    exit 2
  fi
  echo "Repairing inherited Cyclone DDS interface ${CYCLONEDDS_INTERFACE_VALUE} -> ${DNSMASQ_INTERFACE_VALUE}"
  CYCLONEDDS_INTERFACE_VALUE="${DNSMASQ_INTERFACE_VALUE}"
  CYCLONEDDS_INTERFACE_FROM_ARG=1
fi


if [[ "${ROS_DOMAIN_ID_FROM_ARG}" -eq 0 && -t 0 ]]; then
  read -r -p "Enter ROS_DOMAIN_ID [${ROS_DOMAIN_ID_VALUE}]: " ROS_DOMAIN_ID_INPUT
  ROS_DOMAIN_ID_VALUE="${ROS_DOMAIN_ID_INPUT:-${ROS_DOMAIN_ID_VALUE}}"
  ROS_DOMAIN_ID_FROM_ARG=1
fi

if [[ "${ROS_LOCALHOST_ONLY_FROM_ARG}" -eq 0 && -t 0 ]]; then
  read -r -p "Enter ROS_LOCALHOST_ONLY (0 or 1) [${ROS_LOCALHOST_ONLY_VALUE}]: " ROS_LOCALHOST_ONLY_INPUT
  ROS_LOCALHOST_ONLY_VALUE="${ROS_LOCALHOST_ONLY_INPUT:-${ROS_LOCALHOST_ONLY_VALUE}}"
  ROS_LOCALHOST_ONLY_FROM_ARG=1
fi

ENABLE_DNSMASQ_INTERACTIVE=0
if [[ "${ENABLE_DNSMASQ_FROM_ARG}" -eq 0 && -t 0 ]]; then
  ENABLE_DNSMASQ_INTERACTIVE=1
fi
resolve_dnsmasq_enabled ENABLE_DNSMASQ_VALUE \
  "${ENABLE_DNSMASQ_VALUE}" "${ENABLE_DNSMASQ_INTERACTIVE}"

ROS_NAMESPACE_VALUE="${ROS_NAMESPACE_VALUE#/}"
ROS_NAMESPACE_VALUE="${ROS_NAMESPACE_VALUE%/}"
if [[ ! "${ROS_NAMESPACE_VALUE}" =~ ^[a-z][a-z0-9_]*$ ]]; then
  echo "Invalid ROS namespace: ${ROS_NAMESPACE_VALUE}. Use lowercase letters, digits, and underscores." >&2
  exit 2
fi

if [[ "${DNSMASQ_INTERFACE_FROM_ARG}" -eq 0 && -t 0 ]]; then
  read -r -p "Enter dnsmasq interface [${DNSMASQ_INTERFACE_VALUE}]: " DNSMASQ_INTERFACE_INPUT
  DNSMASQ_INTERFACE_VALUE="${DNSMASQ_INTERFACE_INPUT:-${DNSMASQ_INTERFACE_VALUE}}"
fi

if [[ "${DNSMASQ_HOST_IP_FROM_ARG}" -eq 0 && -t 0 ]]; then
  read -r -p "Enter host IP for ${DNSMASQ_INTERFACE_VALUE} (/24) [${DNSMASQ_HOST_IP_VALUE}]: " DNSMASQ_HOST_IP_INPUT
  DNSMASQ_HOST_IP_VALUE="${DNSMASQ_HOST_IP_INPUT:-${DNSMASQ_HOST_IP_VALUE}}"
fi

derive_dnsmasq_network "${DNSMASQ_HOST_IP_VALUE}"
if [[ -z "${ROBOT_IP_VALUE}" ]]; then
  if [[ "${ROBOT_PLATFORM_VALUE}" == "pro" ]]; then
    ROBOT_IP_VALUE="${DEFAULT_APEX_ROBOT_IP_PRO}"
  else
    ROBOT_IP_VALUE="$(derive_robot_ip "${DNSMASQ_HOST_IP_VALUE}")"
  fi
fi
if ! validate_ipv4 "${ROBOT_IP_VALUE}"; then
  echo "Invalid robot IP: ${ROBOT_IP_VALUE}." >&2
  exit 2
fi

if [[ "${ROBOT_IP_FROM_ARG}" -eq 0 && "${ROBOT_IP_FROM_ENV}" -eq 0 ]]; then
  ROBOT_IP_INPUT=""
  ROBOT_IP_PROMPTED=0
  if [[ -r /dev/tty && -w /dev/tty ]] &&
      printf "Enter robot IP [%s]: " "${ROBOT_IP_VALUE}" >/dev/tty 2>/dev/null; then
    read -r ROBOT_IP_INPUT </dev/tty || ROBOT_IP_INPUT=""
    ROBOT_IP_PROMPTED=1
  elif [[ -t 0 ]]; then
    read -r -p "Enter robot IP [${ROBOT_IP_VALUE}]: " ROBOT_IP_INPUT
    ROBOT_IP_PROMPTED=1
  fi
  ROBOT_IP_VALUE="${ROBOT_IP_INPUT:-${ROBOT_IP_VALUE}}"
  if (( ROBOT_IP_PROMPTED )); then
    ROBOT_IP_FROM_ARG=1
  fi
fi
if ! validate_ipv4 "${ROBOT_IP_VALUE}"; then
  echo "Invalid robot IP: ${ROBOT_IP_VALUE}." >&2
  exit 2
fi

if [[ "${DNSMASQ_LEASE_TIME_FROM_ARG}" -eq 0 && -t 0 ]]; then
  read -r -p "Enter DHCP lease time [${DNSMASQ_LEASE_TIME_VALUE}]: " DNSMASQ_LEASE_TIME_INPUT
  DNSMASQ_LEASE_TIME_VALUE="${DNSMASQ_LEASE_TIME_INPUT:-${DNSMASQ_LEASE_TIME_VALUE}}"
fi

as_root "${SCRIPT_DIR}/prepare_recording_storage.sh" --ensure-group
as_root install -d "${ENV_DIR}"
as_root install -d -m 0775 "${ROS_LOG_DIR_VALUE}"
as_root chown "${RUN_USER}:${RUN_GROUP}" "${ROS_LOG_DIR_VALUE}"
as_root python3 "${SCRIPT_DIR}/apex_migrate_core_config.py" "${RUN_HOME}" "${CONFIG_DIR_VALUE}"
as_root install -d -m 0750 -o "${RUN_USER}" -g "${RUN_GROUP}" "${CONFIG_DIR_VALUE}"

# Regenerate /etc/apex/apex.env from the template in apex_env_lib.sh. Keys not
# listed there (manual additions) are preserved in a trailing Custom section.
set_env_value "HOME" "${RUN_HOME}"
set_env_value "APEX_RUN_USER" "${RUN_USER}"
set_env_value "APEX_RUN_HOME" "${RUN_HOME}"
set_env_value "BAG_STORAGE_ROOT" "${BAG_STORAGE_ROOT_VALUE}"
set_env_value "APEX_ROS_SETUP" "${ROS_SETUP_VALUE}"
set_env_value "APEX_WS_SETUP" "${WS_SETUP_VALUE}"
set_env_value "APEX_ROS_NAMESPACE" "${ROS_NAMESPACE_VALUE}"
set_env_value "ROS_DOMAIN_ID" "${ROS_DOMAIN_ID_VALUE}"
set_env_value "ROS_LOCALHOST_ONLY" "${ROS_LOCALHOST_ONLY_VALUE}"
set_env_value "ROS_LOG_DIR" "${ROS_LOG_DIR_VALUE}"
set_env_value "APEX_BACKEND_HOST" "${BACKEND_HOST_VALUE}"
set_env_value "APEX_BACKEND_PORT" "${BACKEND_PORT_VALUE}"
set_env_value "APEX_CONFIG_DIR" "${CONFIG_DIR_VALUE}"
set_env_value "APEX_CONFIG_FILE" "${CONFIG_FILE_VALUE}"
set_env_value "APEX_CONFIG_API_TOKEN" "${CONFIG_API_TOKEN_VALUE}"
set_env_value "APEX_CONFIG_ALLOW_UNSECURED_WRITES" "${ALLOW_UNSECURED_WRITES_VALUE}"
set_env_value "APEX_CORS_ALLOWED_ORIGINS" "${CORS_ALLOWED_ORIGINS_VALUE}"
set_env_value "APEX_CONFIG_MAX_BODY_BYTES" "${CONFIG_MAX_BODY_BYTES_VALUE}"
set_env_value "APEX_CONFIG_JOINT_STATE_STALE_SEC" "${CONFIG_JOINT_STATE_STALE_SEC_VALUE}"
set_env_value "APEX_CONFIG_MAX_SAFE_JOINT_VELOCITY_RAD_S" "${CONFIG_MAX_SAFE_JOINT_VELOCITY_VALUE}"
set_env_value "APEX_CONFIG_REQUIRED_STATIONARY_SEC" "${CONFIG_REQUIRED_STATIONARY_SEC_VALUE}"
set_env_value "APEX_ROBOT_PLATFORM" "${ROBOT_PLATFORM_VALUE}"
set_env_value "APEX_COMPUTE_PLATFORM" "${COMPUTE_PLATFORM_VALUE}"
set_env_value "APEX_ROBOT_MODEL" "${ROBOT_MODEL_VALUE}"
set_env_value "APEX_STAND_SHOULDER_WIDTH_M" "${STAND_SHOULDER_WIDTH_VALUE}"
set_env_value "APEX_STAND_HEIGHT_M" "${STAND_HEIGHT_VALUE}"
set_env_value "APEX_TELEOP_MODE" "${TELEOP_MODE_VALUE}"
set_env_value "APEX_DDS" "${DDS_VALUE}"
set_env_value "APEX_CYCLONEDDS_INTERFACE" "${CYCLONEDDS_INTERFACE_VALUE}"
set_env_value "APEX_ROBOT_IP" "${ROBOT_IP_VALUE}"
# PYTHONPATH is intentionally NOT persisted in apex.env. apex_ros_env.sh adds
# only the version-locked /opt/kernelmind/apex/python/vendor directory after
# sourcing ROS, while PYTHONNOUSERSITE prevents ~/.local packages (numpy 2,
# cmeel pinocchio, placo, etc.) from leaking into host services.
set_env_value "PYTHONNOUSERSITE" "${DEFAULT_PYTHONNOUSERSITE}"
set_env_value "APEX_ENABLE_DNSMASQ" "${ENABLE_DNSMASQ_VALUE}"
set_env_value "APEX_DNSMASQ_INTERFACE" "${DNSMASQ_INTERFACE_VALUE}"
set_env_value "APEX_DNSMASQ_HOST_IP" "${DNSMASQ_HOST_IP_VALUE}"
set_env_value "APEX_DNSMASQ_HOST_CIDR" "${DNSMASQ_HOST_CIDR_VALUE}"
set_env_value "APEX_DNSMASQ_DHCP_START" "${DNSMASQ_DHCP_START_VALUE}"
set_env_value "APEX_DNSMASQ_DHCP_END" "${DNSMASQ_DHCP_END_VALUE}"
set_env_value "APEX_DNSMASQ_LEASE_TIME" "${DNSMASQ_LEASE_TIME_VALUE}"
write_apex_env "${ENV_FILE}"
BACKEND_SERVICE_MODE="${APEX_BACKEND_SERVICE_MODE:-stack}"
if [[ "${BACKEND_SERVICE_MODE}" == "stack" ]]; then
  prepare_public_module_context "${CONFIG_DIR_VALUE}"
else
  as_root ln -sfn "${CONFIG_DIR_VALUE}/generated/current/module-runtime.env" "${ENV_DIR}/module-runtime.env"
fi

if [[ "${BACKEND_SERVICE_MODE}" == "stack" ]]; then
  INSTALLER_SELECTION=()
  (( ROBOT_PLATFORM_FROM_ARG )) && INSTALLER_SELECTION+=(APEX_ROBOT_PLATFORM "${ROBOT_PLATFORM_VALUE}")
  (( COMPUTE_PLATFORM_FROM_ARG )) && INSTALLER_SELECTION+=(APEX_COMPUTE_PLATFORM "${COMPUTE_PLATFORM_VALUE}")
  (( ROBOT_MODEL_FROM_ARG )) && INSTALLER_SELECTION+=(APEX_ROBOT_MODEL "${ROBOT_MODEL_VALUE}")
  (( STAND_SHOULDER_WIDTH_FROM_ARG )) && INSTALLER_SELECTION+=(APEX_STAND_SHOULDER_WIDTH_M "${STAND_SHOULDER_WIDTH_VALUE}")
  (( STAND_HEIGHT_FROM_ARG )) && INSTALLER_SELECTION+=(APEX_STAND_HEIGHT_M "${STAND_HEIGHT_VALUE}")
  (( ROBOT_IP_FROM_ARG )) && INSTALLER_SELECTION+=(APEX_ROBOT_IP "${ROBOT_IP_VALUE}")
  (( TELEOP_MODE_FROM_ARG )) && INSTALLER_SELECTION+=(APEX_TELEOP_MODE "${TELEOP_MODE_VALUE}")
  (( DDS_FROM_ARG )) && INSTALLER_SELECTION+=(APEX_DDS "${DDS_VALUE}")
  (( CYCLONEDDS_INTERFACE_FROM_ARG )) && INSTALLER_SELECTION+=(APEX_CYCLONEDDS_INTERFACE "${CYCLONEDDS_INTERFACE_VALUE}")
  (( ROS_DOMAIN_ID_FROM_ARG )) && INSTALLER_SELECTION+=(ROS_DOMAIN_ID "${ROS_DOMAIN_ID_VALUE}")
  (( ROS_LOCALHOST_ONLY_FROM_ARG )) && INSTALLER_SELECTION+=(ROS_LOCALHOST_ONLY "${ROS_LOCALHOST_ONLY_VALUE}")
  (( ROS_NAMESPACE_FROM_ARG )) && INSTALLER_SELECTION+=(APEX_ROS_NAMESPACE "${ROS_NAMESPACE_VALUE}")

  if (( ${#INSTALLER_SELECTION[@]} )); then
    INSTALLER_SELECTION_TEMP="$(mktemp)"
    python3 - "${INSTALLER_SELECTION_TEMP}" "${INSTALLER_SELECTION[@]}" <<'PY'
import json
import pathlib
import sys

allowed = {
    "APEX_ROBOT_PLATFORM", "APEX_COMPUTE_PLATFORM", "APEX_ROBOT_MODEL",
    "APEX_STAND_SHOULDER_WIDTH_M", "APEX_STAND_HEIGHT_M",
    "APEX_ROBOT_IP",
    "APEX_TELEOP_MODE", "APEX_DDS", "APEX_CYCLONEDDS_INTERFACE",
    "ROS_DOMAIN_ID", "ROS_LOCALHOST_ONLY", "APEX_ROS_NAMESPACE",
}
arguments = sys.argv[2:]
if len(arguments) % 2:
    raise SystemExit("invalid installer selection key/value list")
values = dict(zip(arguments[::2], arguments[1::2], strict=True))
unknown = sorted(set(values) - allowed)
if unknown:
    raise SystemExit("unsupported installer selection fields: " + ", ".join(unknown))
pathlib.Path(sys.argv[1]).write_text(
    json.dumps({"schema_version": 1, "values": values}, sort_keys=True) + "\n",
    encoding="utf-8",
)
PY
    as_root install -d -o root -g root -m 0755 "$(dirname "${INSTALLER_SELECTION_FILE}")"
    as_root install -o root -g "${RUN_GROUP}" -m 0640 \
      "${INSTALLER_SELECTION_TEMP}" "${INSTALLER_SELECTION_FILE}"
    rm -f "${INSTALLER_SELECTION_TEMP}"
  fi
fi
# The Compose architecture mounts versioned releases read-only. In stack mode
# all deployment-specific Robot values are rendered by tj_config and
# package-owned YAML files must remain immutable.
if [[ "${BACKEND_SERVICE_MODE}" != "stack" ]]; then
  update_robot_ip_yaml
fi

write_dnsmasq_conf "${ENV_DIR}/dnsmasq.conf" \
  "${DNSMASQ_INTERFACE_VALUE}" "${DNSMASQ_HOST_CIDR_VALUE}" \
  "${DNSMASQ_DHCP_START_VALUE}" "${DNSMASQ_DHCP_END_VALUE}" \
  "${DNSMASQ_LEASE_TIME_VALUE}"

# Remove only the legacy files previously copied by Apex Core. A Camera-owned
# replacement at the same unit path must survive later Core upgrades.
if [[ -f /etc/systemd/system/apex-camera.service ]] &&
   grep -Fqx "ExecStart=/usr/local/bin/apex-service-compat start camera" \
     /etc/systemd/system/apex-camera.service; then
  as_root rm -f /etc/systemd/system/apex-camera.service
fi
if [[ -f "${ENV_DIR}/apex-launch-camera.sh" ]] &&
   grep -Fq "ros2 launch gmsl_quadcam quad_csi_quickview.launch.py" \
     "${ENV_DIR}/apex-launch-camera.sh"; then
  as_root rm -f "${ENV_DIR}/apex-launch-camera.sh"
fi
if [[ -f "${ENV_DIR}/apex-configure-camera.sh" ]] &&
   grep -Fq "write_camera_platform_yaml" "${ENV_DIR}/apex-configure-camera.sh"; then
  as_root rm -f "${ENV_DIR}/apex-configure-camera.sh"
fi

if [[ "${APEX_PRESERVE_ROS_ENV:-0}" != "1" ]]; then
  as_root install -m 0644 "${SCRIPT_DIR}/apex_ros_env.sh" "${ENV_DIR}/apex_ros_env.sh"
fi
# This file is package managed.  Reinstall the variable-based template on every
# upgrade so a stale hard-coded NIC cannot override APEX_CYCLONEDDS_INTERFACE.
CYCLONEDDS_XML_SRC="${SCRIPT_DIR}/../config/cyclonedds.xml"
if [[ -f "${CYCLONEDDS_XML_SRC}" ]]; then
  as_root install -m 0644 "${CYCLONEDDS_XML_SRC}" "${ENV_DIR}/cyclonedds.xml"
fi
if [[ "${BACKEND_SERVICE_MODE}" != "stack" ]]; then
  as_root install -m 0755 "${SCRIPT_DIR}/apex-launch-robot.sh" "${ENV_DIR}/apex-launch-robot.sh"
  as_root install -m 0755 "${SCRIPT_DIR}/apex-launch-teleop.sh" "${ENV_DIR}/apex-launch-teleop.sh"
fi
if [[ "${BACKEND_SERVICE_MODE}" == "native" ]]; then
  as_root install -m 0644 "${SERVICE_DIR}/apex-backend.service" /etc/systemd/system/apex-backend.service
fi
if [[ "${BACKEND_SERVICE_MODE}" != "stack" ]]; then
  as_root install -m 0644 "${SERVICE_DIR}/apex-dnsmasq.service" /etc/systemd/system/apex-dnsmasq.service
  as_root install -m 0644 "${SERVICE_DIR}/apex-robot.service" /etc/systemd/system/apex-robot.service
  as_root install -m 0644 "${SERVICE_DIR}/apex-teleop.service" /etc/systemd/system/apex-teleop.service
fi

if [[ "${BACKEND_SERVICE_MODE}" != "stack" ]]; then
  for SERVICE_FILE in \
    /etc/systemd/system/apex-backend.service \
    /etc/systemd/system/apex-robot.service \
    /etc/systemd/system/apex-teleop.service; do
    [[ -f "${SERVICE_FILE}" ]] || continue
    as_root sed -i "s/^User=.*/User=${RUN_USER}/" "${SERVICE_FILE}"
    as_root sed -i "s/^Group=.*/Group=${RUN_GROUP}/" "${SERVICE_FILE}"
    as_root sed -i "s|^WorkingDirectory=.*|WorkingDirectory=${RUN_HOME}|" "${SERVICE_FILE}"
  done
fi
# Migrate legacy drop-ins without deleting unrelated site-specific settings.
# This prevents a lower-level `User=<legacy user>` override from reintroducing
# 217/USER.  The legacy defaults are matched generically (any single-word user,
# any /home/* working directory) so the migration logic itself carries no
# build-machine or historical-dev-machine absolute path.
if [[ "${BACKEND_SERVICE_MODE}" != "stack" ]]; then
  for DROPIN in /etc/systemd/system/apex-*.service.d/*.conf; do
    [[ -f "${DROPIN}" ]] || continue
    as_root sed -i -E \
      -e "s/^User=[a-z_][a-z0-9_-]*$/User=${RUN_USER}/" \
      -e "s/^Group=[a-z_][a-z0-9_-]*$/Group=${RUN_GROUP}/" \
      -e "s#^WorkingDirectory=/home/[^/]+\$#WorkingDirectory=${RUN_HOME}#" \
      "${DROPIN}"
  done
fi

as_root systemctl disable --now apex-websocket.service >/dev/null 2>&1 || true
as_root rm -f /etc/systemd/system/apex-websocket.service

if [[ "${BACKEND_SERVICE_MODE}" == "native" ]]; then
  as_root tee "${SUDOERS_FILE}" >/dev/null <<EOF
${RUN_USER} ALL=(root) NOPASSWD: /usr/bin/systemctl start apex-dnsmasq.service, /usr/bin/systemctl stop apex-dnsmasq.service, /usr/bin/systemctl restart apex-dnsmasq.service
${RUN_USER} ALL=(root) NOPASSWD: /usr/bin/systemctl start apex-robot.service, /usr/bin/systemctl stop apex-robot.service, /usr/bin/systemctl restart apex-robot.service
${RUN_USER} ALL=(root) NOPASSWD: /usr/bin/systemctl start apex-teleop.service, /usr/bin/systemctl stop apex-teleop.service, /usr/bin/systemctl restart apex-teleop.service
${RUN_USER} ALL=(root) NOPASSWD: /usr/bin/systemctl restart apex-backend.service
${RUN_USER} ALL=(root) NOPASSWD: /usr/bin/journalctl *
EOF
  as_root chmod 0440 "${SUDOERS_FILE}"
  as_root visudo -cf "${SUDOERS_FILE}" >/dev/null
else
  # Container Backend controls only allowlisted units through the root-owned
  # Unix socket proxy. Remove broad sudo rules left by native releases.
  as_root rm -f "${SUDOERS_FILE}"
fi

as_root systemctl daemon-reload
if [[ "${BACKEND_SERVICE_MODE}" == "native" ]]; then
  as_root systemctl enable apex-backend.service
fi

if [[ "${BACKEND_SERVICE_MODE}" == "stack" ]]; then
  echo "Prepared Apex environment for Compose services."
else
  echo "Installed legacy Apex systemd services."
fi
echo "RUN_USER=${RUN_USER}"
echo "RUN_GROUP=${RUN_GROUP}"
echo "APEX_ROBOT_PLATFORM=${ROBOT_PLATFORM_VALUE}"
echo "APEX_COMPUTE_PLATFORM=${COMPUTE_PLATFORM_VALUE}"
echo "APEX_ROBOT_MODEL=${ROBOT_MODEL_VALUE}"
if [[ "${ROBOT_PLATFORM_VALUE}" != "gento" && "${ROBOT_MODEL_VALUE##*_}" == "user" ]]; then
  echo "APEX_STAND_SHOULDER_WIDTH_M=${STAND_SHOULDER_WIDTH_VALUE}"
  echo "APEX_STAND_HEIGHT_M=${STAND_HEIGHT_VALUE}"
fi
echo "APEX_TELEOP_MODE=${TELEOP_MODE_VALUE}"
echo "APEX_DDS=${DDS_VALUE}"
echo "APEX_CYCLONEDDS_INTERFACE=${CYCLONEDDS_INTERFACE_VALUE}"
echo "APEX_ROBOT_IP=${ROBOT_IP_VALUE}"
echo "APEX_CONFIG_API_TOKEN is stored in ${ENV_FILE} (not printed)."
echo "APEX_CONFIG_ALLOW_UNSECURED_WRITES=${ALLOW_UNSECURED_WRITES_VALUE}"
echo "ROS_DOMAIN_ID=${ROS_DOMAIN_ID_VALUE}"
echo "ROS_LOCALHOST_ONLY=${ROS_LOCALHOST_ONLY_VALUE}"
echo "APEX_DNSMASQ_INTERFACE=${DNSMASQ_INTERFACE_VALUE}"
echo "APEX_DNSMASQ_HOST_CIDR=${DNSMASQ_HOST_CIDR_VALUE}"
echo "APEX_DNSMASQ_DHCP_RANGE=${DNSMASQ_DHCP_START_VALUE}-${DNSMASQ_DHCP_END_VALUE}"
if [[ "${BACKEND_SERVICE_MODE}" == "stack" ]]; then
  echo "Apex environment prepared for the unified Compose stack."
elif [[ "${BACKEND_SERVICE_MODE}" == "container" ]]; then
  echo "Host module services installed; Docker Backend installation follows."
else
  echo "Backend is enabled for boot. Package-owned optional modules and Core services remain on-demand."
  echo "Start backend now with: sudo systemctl start apex-backend.service"
fi
