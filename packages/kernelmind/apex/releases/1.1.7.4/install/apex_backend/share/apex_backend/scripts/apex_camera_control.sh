#!/usr/bin/env bash
# Sourced by install_stack.sh. No devices or services are started on install.

is_orphaned_legacy_camera_unit() {
  local root="${1:-}" unit="${1:-}/etc/systemd/system/apex-camera.service"
  [[ -f "${unit}" && ! -L "${unit}" &&
     ! -e "${root}/etc/apex/apex-launch-camera.sh" &&
     ! -L "${root}/etc/apex/apex-launch-camera.sh" ]] || return 1
  # Package-owned units and any customized directives remain site-owned.
  if dpkg-query -S "${unit}" >/dev/null 2>&1; then return 1; fi
  python3 - "${unit}" <<'PYLEGACYCAMERA'
import configparser
import sys

parser = configparser.ConfigParser(interpolation=None)
parser.optionxform = str
expected = {
    "Unit": {"Description": "Apex Camera module", "After": "network-online.target",
             "Wants": "network-online.target"},
    "Service": {"Type": "simple", "EnvironmentFile": "-/etc/apex/apex.env",
                "ExecStart": "/bin/bash /etc/apex/apex-launch-camera.sh",
                "Restart": "on-failure", "RestartSec": "3", "KillSignal": "SIGINT",
                "TimeoutStopSec": "20"},
    "Install": {"WantedBy": "multi-user.target"},
}
try:
    parser.read(sys.argv[1])
    user = parser["Service"]["User"]
    expected["Service"].update(User=user, Group=parser["Service"]["Group"],
                               WorkingDirectory="/home/" + user)
    actual = {section: dict(parser[section]) for section in parser.sections()}
    raise SystemExit(0 if actual == expected else 1)
except (configparser.Error, KeyError):
    raise SystemExit(1)
PYLEGACYCAMERA
}

# One-time ownership handoff. Core never installs Camera runtime files.
migrate_core_camera_control() {
  local root="${1:-}" path unit="${1:-}/etc/systemd/system/apex-camera.service" backup legacy=0
  if [[ -f "${unit}" ]] && { grep -Fqx '# Managed by Apex Core: camera-native-v1' "${unit}" || is_orphaned_legacy_camera_unit "${root}"; }; then
    legacy=1
    if [[ -z "${root}" ]] && systemctl is-active --quiet apex-camera.service; then
      echo 'Stop the legacy Camera service before upgrading Core; recording must be idle.' >&2
      return 2
    fi
  fi
  backup="${root}/var/backups/apex-camera-core-handoff"
  for path in "${unit}" "${root}/etc/apex/modules.d/camera.yaml" \
    "${root}/usr/local/libexec/apex/apex-launch-camera.sh" \
    "${root}/usr/local/libexec/apex/apex_camera_config.py" "${root}/etc/sudoers.d/apex-camera-argus"; do
    if [[ -f "${path}" && ! -L "${path}" ]] && { { [[ "${path}" == "${unit}" && "${legacy}" == 1 ]]; } || grep -Fqx '# Managed by Apex Core: camera-native-v1' "${path}"; }; then
      as_root install -d -m 0750 "${backup}"
      as_root cp -a -- "${path}" "${backup}/$(basename "${path}")"
      as_root rm -f -- "${path}"
    fi
  done
  path="${root}/etc/systemd/system/apex-camera.service.d/90-apex-compose-compat.conf"
  if [[ -f "${path}" && ! -L "${path}" ]] && grep -Fqx 'ExecStart=/usr/local/bin/apex-service-compat start camera' "${path}"; then
    as_root install -d -m 0750 "${backup}"
    as_root cp -a -- "${path}" "${backup}/90-apex-compose-compat.conf"
    as_root rm -f -- "${path}"
  fi
}

remove_core_camera_control() {
  # Camera-owned vendor units, registry, sudoers and user data survive Core removal.
  migrate_core_camera_control "$@"
}
