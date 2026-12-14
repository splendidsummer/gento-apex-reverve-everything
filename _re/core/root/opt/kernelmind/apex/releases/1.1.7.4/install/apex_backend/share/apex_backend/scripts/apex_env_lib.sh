#!/usr/bin/env bash
# Shared helpers for the Apex install scripts. Sourced by
# install_systemd_services.sh; expects ENV_FILE to point at apex.env.

as_root() {
  if [[ "${EUID}" -eq 0 ]]; then
    "$@"
  else
    sudo "$@"
  fi
}

existing_env_value() {
  local key="$1"
  if [[ -r "${ENV_FILE}" ]]; then
    grep -E "^${key}=" "${ENV_FILE}" | tail -n 1 | cut -d= -f2- || true
  fi
}

# Resolve once on the host; containers consume the resulting persisted paths.
resolve_deployment_user() {
  local selected entry password description shell
  if [[ -e "${ENV_FILE}" || -L "${ENV_FILE}" ]]; then
    python3 - "${ENV_FILE}" <<'PYENV'
from pathlib import Path
import re
import shlex
import sys
path = Path(sys.argv[1])
try:
    for number, raw in enumerate(path.read_text().splitlines(), 1):
        line = raw.strip()
        if not line or line.startswith('#'):
            continue
        if line.startswith('export '):
            line = line[7:]
        parts = shlex.split(line, comments=True)
        if len(parts) != 1 or '=' not in parts[0] or not re.fullmatch(r'[A-Za-z_][A-Za-z0-9_]*', parts[0].split('=', 1)[0]):
            raise ValueError(f'invalid assignment at line {number}')
except (OSError, ValueError) as error:
    raise SystemExit(f'Cannot parse existing deployment environment {path}: {error}')
PYENV
  fi
  selected="${APEX_RUN_USER:-$(existing_env_value APEX_RUN_USER)}"
  if [[ -z "${selected}" && -n "${SUDO_USER:-}" && "${SUDO_USER}" != root ]]; then
    selected="${SUDO_USER}"
  fi
  if [[ -z "${selected}" && "${EUID}" != 0 ]]; then
    selected="$(id -u)"
  fi
  [[ -n "${selected}" ]] || {
    echo 'Cannot uniquely determine deployment account; set APEX_RUN_USER explicitly.' >&2; return 2;
  }
  entry="$(getent passwd "${selected}")" || {
    echo "Deployment account not found: ${selected}" >&2; return 2;
  }
  IFS=: read -r RUN_USER password RUN_UID RUN_GID description RUN_HOME shell <<<"${entry}"
  [[ "${RUN_UID}" =~ ^[0-9]+$ && "${RUN_UID}" -gt 0 && "${RUN_HOME}" == /* &&
     "${RUN_HOME}" != / && "${RUN_HOME}" != /root && "${RUN_HOME}" != *$'\n'* &&
     "${RUN_HOME}" != *:* && "${RUN_HOME}" != *,* && "${entry}" != *$'\n'* ]] || {
    echo 'Invalid deployment account/home; a non-root host account with an absolute home is required.' >&2; return 2;
  }
  RUN_GROUP="$(id -gn "${RUN_USER}")"
}

prepare_public_module_context() {
  local config_root="$1" directory=/var/lib/apex/module-context
  local link="${ENV_FILE%/*}/module-runtime.env" target
  if [[ -e "${link}" || -L "${link}" ]]; then
    [[ -L "${link}" ]] || {
      echo "ERROR: refusing to overwrite an unmanaged public module context: ${link}" >&2
      return 2
    }
    target="$(readlink "${link}")"
    case "${target}" in
      "${directory}/module-runtime.env"|\
      "${config_root}/generated/current/module-runtime.env"|\
      "${RUN_HOME}/.tj_config/apex-beta/generated/current/module-runtime.env") ;;
      *)
        echo "ERROR: refusing to replace an unmanaged public module context link: ${link}" >&2
        return 2
        ;;
    esac
  fi
  # Keep the old alias until the production stack has passed installation.
  # An older Backend cannot republish this file if the upgrade rolls back.
  as_root install -d -o "${RUN_UID}" -g "${RUN_GID}" -m 0755 "${directory}"
}

detect_ros_setup() {
  if [[ -n "${ROS_DISTRO:-}" && -f "/opt/ros/${ROS_DISTRO}/setup.bash" ]]; then
    printf '%s\n' "/opt/ros/${ROS_DISTRO}/setup.bash"
    return 0
  fi
  local setup
  for setup in /opt/ros/jazzy/setup.bash /opt/ros/humble/setup.bash /opt/ros/*/setup.bash; do
    if [[ -f "${setup}" ]]; then
      printf '%s\n' "${setup}"
      return 0
    fi
  done
  return 1
}

strip_cidr() {
  local value="$1"
  echo "${value%/*}"
}

validate_ipv4() {
  local ip="$1"
  local o1 o2 o3 o4
  IFS=. read -r o1 o2 o3 o4 <<<"${ip}"
  for octet in "${o1}" "${o2}" "${o3}" "${o4}"; do
    if [[ ! "${octet}" =~ ^[0-9]+$ ]] || ((10#${octet} > 255)); then
      return 1
    fi
  done
  [[ -n "${o1}" && -n "${o2}" && -n "${o3}" && -n "${o4}" ]]
}

resolve_dnsmasq_enabled() {
  local result_var="$1" current_value="$2" interactive="$3"
  local choice default_index
  case "${current_value}" in
    0|1) ;;
    *)
      echo "Invalid APEX_ENABLE_DNSMASQ: ${current_value}. Use 0 or 1." >&2
      return 2
      ;;
  esac
  case "${interactive}" in
    0) ;;
    1)
      echo "Enable Apex dnsmasq DHCP service?"
      if [[ "${current_value}" == 1 ]]; then
        echo "  1) disabled"
        echo "  2) enabled  (current)"
        default_index=2
      else
        echo "  1) disabled  (current)"
        echo "  2) enabled"
        default_index=1
      fi
      read -r -p "Enter choice [${default_index}]: " choice
      choice="${choice:-${default_index}}"
      case "${choice}" in
        1) current_value=0 ;;
        2) current_value=1 ;;
        *)
          echo "Invalid dnsmasq selection: ${choice}. Enter 1 or 2." >&2
          return 2
          ;;
      esac
      ;;
    *)
      echo "Invalid dnsmasq interactive mode: ${interactive}. Use 0 or 1." >&2
      return 2
      ;;
  esac
  printf -v "${result_var}" '%s' "${current_value}"
}

resolve_robot_config_file() {
  local config_dir="$1"
  local robot_platform="${2,,}"
  local robot_model="${3,,}"

  case "${robot_platform}:${robot_model}" in
    gento:luna|gento:luna_v2|gento:gento_luna_v2)
      echo "${config_dir}/robot_param_luna_v2.yaml"
      ;;
    gento:luna_v3_615|gento:luna_v3|gento:lunav3|gento:lunav3615|gento:gento_luna_v3_615)
      echo "${config_dir}/robot_param_luna_v3_615.yaml"
      ;;
    gento:luna_v3_680|gento:lunav3680|gento:luna680|gento:gento_luna_v3_680)
      echo "${config_dir}/robot_param_luna_v3_680.yaml"
      ;;
    gento:luna_v3_750|gento:lunav3750|gento:luna750|gento:gento_luna_v3_750)
      echo "${config_dir}/robot_param_luna_v3_750.yaml"
      ;;
    gento:sky|gento:skye|gento:skye_v1|gento:gento_skye_v1)
      echo "${config_dir}/robot_param_skye_v1.yaml"
      ;;
    gento:skye_v2_920|gento:skye_v2|gento:skyev2|gento:skye920|gento:gento_skye_v2|gento:gento_skye_v2_920)
      echo "${config_dir}/robot_param_skye_v2_920.yaml"
      ;;
    pro:*)
      echo "${config_dir}/robot_param_common.yaml"
      ;;
    *)
      echo "Unsupported robot platform/model for robot_ip config: ${robot_platform}/${robot_model}" >&2
      return 2
      ;;
  esac
}

write_robot_ip_yaml() {
  local config_file="$1"
  local robot_ip="$2"
  if [[ ! -f "${config_file}" ]]; then
    echo "Robot control config not found: ${config_file}" >&2
    return 2
  fi
  if ! validate_ipv4 "${robot_ip}"; then
    echo "Invalid robot IP: ${robot_ip}." >&2
    return 2
  fi
  if ! grep -q -E "^[[:space:]]*robot_ip:" "${config_file}"; then
    echo "robot_ip key not found in robot control config: ${config_file}" >&2
    return 2
  fi
  as_root sed -i -E \
    "s|^([[:space:]]*robot_ip:[[:space:]]*).*|\\1${robot_ip}|" \
    "${config_file}"
}

derive_dnsmasq_network() {
  local host_ip="$1"
  local o1 o2 o3 o4
  IFS=. read -r o1 o2 o3 o4 <<<"${host_ip}"
  if ! validate_ipv4 "${host_ip}"; then
    echo "Invalid dnsmasq host IP: ${host_ip}. Use a /24 host IP with last octet 1..253." >&2
    exit 2
  fi

  o1=$((10#${o1}))
  o2=$((10#${o2}))
  o3=$((10#${o3}))
  o4=$((10#${o4}))
  if ((o4 <= 0 || o4 >= 254)); then
    echo "Invalid dnsmasq host IP: ${host_ip}. Use a /24 host IP with last octet 1..253." >&2
    exit 2
  fi

  DNSMASQ_HOST_CIDR_VALUE="${host_ip}/24"
  DNSMASQ_DHCP_START_VALUE="${o1}.${o2}.${o3}.$((o4 + 1))"
  local dhcp_end_octet=$((o4 + 21))
  if ((dhcp_end_octet > 254)); then
    dhcp_end_octet=254
  fi
  DNSMASQ_DHCP_END_VALUE="${o1}.${o2}.${o3}.${dhcp_end_octet}"
}

derive_robot_ip() {
  local host_ip="$1"
  local o1 o2 o3 o4
  IFS=. read -r o1 o2 o3 o4 <<<"${host_ip}"
  if ! validate_ipv4 "${host_ip}"; then
    echo "Invalid host IP for robot IP derivation: ${host_ip}." >&2
    exit 2
  fi
  echo "$((10#${o1})).$((10#${o2})).$((10#${o3})).190"
}

# ── apex.env generation ───────────────────────────────────────────────────────
# The installer resolves every key to its final value with set_env_value, then
# write_apex_env regenerates the file from a fixed, commented template. Keys
# found in an existing apex.env that are not part of the template survive in a
# trailing "Custom" section, so manual additions are never lost.

declare -A _APEX_ENV_VALUES=()
declare -A _APEX_ENV_MANIFEST=()

set_env_value() {
  _APEX_ENV_VALUES["$1"]="$2"
}

_emit_env_section() {
  local title="$1"
  shift
  printf '\n## %s\n' "${title}"
  local key
  for key in "$@"; do
    _APEX_ENV_MANIFEST["${key}"]=1
    if [[ -v "_APEX_ENV_VALUES[${key}]" ]]; then
      printf '%s=%s\n' "${key}" "${_APEX_ENV_VALUES[${key}]}"
    fi
  done
}

_emit_custom_section() {
  local env_file="$1"
  [[ -r "${env_file}" ]] || return 0
  local header_printed=0 line key
  declare -A seen=()
  while IFS= read -r line; do
    [[ "${line}" =~ ^[A-Za-z_][A-Za-z0-9_]*= ]] || continue
    key="${line%%=*}"
    [[ "${key}" == APEX_WRIST_CAMERA || "${key}" == APEX_CAMERA_CONFIG_FILE || "${key}" == APEX_TOOL_TYPE || "${key}" == APEX_TOOL_CONFIG_FILE || "${key}" == APEX_DM_GRIPPER_CONFIG ]] && continue
    [[ -v "_APEX_ENV_MANIFEST[${key}]" ]] && continue
    [[ -v "seen[${key}]" ]] && continue
    seen["${key}"]=1
    if ((header_printed == 0)); then
      printf '\n## Custom (preserved from previous apex.env)\n'
      header_printed=1
    fi
    # Keep the last occurrence, matching existing_env_value semantics.
    grep -E "^${key}=" "${env_file}" | tail -n 1
  done <"${env_file}"
}

write_apex_env() {
  local env_file="$1"
  local tmp target_group
  tmp="$(mktemp)"
  target_group="${RUN_GROUP:-$(id -gn)}"
  {
    printf '# Apex runtime environment. Generated by install_systemd_services.sh.\n'
    printf '# Values here survive reinstalls; defaults live in apex_env_defaults.sh.\n'
    printf '# Edit and restart the apex-* services (or re-run the installer).\n'
    _emit_env_section "Run user" \
      APEX_RUN_USER APEX_RUN_HOME HOME BAG_STORAGE_ROOT
    _emit_env_section "ROS / workspace" \
      APEX_ROS_SETUP APEX_WS_SETUP APEX_ROS_NAMESPACE ROS_DOMAIN_ID ROS_LOCALHOST_ONLY ROS_LOG_DIR \
      APEX_DDS APEX_CYCLONEDDS_INTERFACE
    _emit_env_section "Backend" \
      APEX_BACKEND_HOST APEX_BACKEND_PORT APEX_CONFIG_DIR APEX_CONFIG_FILE APEX_CONFIG_API_TOKEN \
      APEX_CONFIG_ALLOW_UNSECURED_WRITES \
      APEX_CORS_ALLOWED_ORIGINS APEX_CONFIG_MAX_BODY_BYTES \
      APEX_CONFIG_JOINT_STATE_STALE_SEC APEX_CONFIG_MAX_SAFE_JOINT_VELOCITY_RAD_S \
      APEX_CONFIG_REQUIRED_STATIONARY_SEC APEX_CONFIG_REVISION APEX_CONFIG_SCHEMA_VERSION
    _emit_env_section "Robot" \
      APEX_ROBOT_PLATFORM APEX_COMPUTE_PLATFORM APEX_ROBOT_MODEL \
      APEX_ROBOT_IP APEX_STAND_SHOULDER_WIDTH_M APEX_STAND_HEIGHT_M
    _emit_env_section "Teleop" \
      APEX_TELEOP_MODE
    _emit_env_section "Python" \
      PYTHONPATH PYTHONNOUSERSITE
    _emit_env_section "DNSMasq" \
      APEX_ENABLE_DNSMASQ APEX_DNSMASQ_INTERFACE APEX_DNSMASQ_HOST_IP \
      APEX_DNSMASQ_HOST_CIDR APEX_DNSMASQ_DHCP_START APEX_DNSMASQ_DHCP_END \
      APEX_DNSMASQ_LEASE_TIME
    _emit_custom_section "${env_file}"
  } >"${tmp}"
  if ! as_root install -m 0640 -g "${target_group}" "${tmp}" "${env_file}"; then
    rm -f "${tmp}"
    return 1
  fi
  rm -f "${tmp}"
}

write_dnsmasq_conf() {
  local conf_file="$1" interface="$2" host_cidr="$3"
  local dhcp_start="$4" dhcp_end="$5" lease_time="$6"
  as_root tee "${conf_file}" >/dev/null <<EOF
# Generated by Apex install_systemd_services.sh
interface=${interface}
bind-interfaces
port=0
dhcp-authoritative
dhcp-range=${dhcp_start},${dhcp_end},${lease_time}
dhcp-option=3,${host_cidr%/*}
log-dhcp
EOF
}
