#!/usr/bin/env bash
# Prepare only the configured bag tree; the Camera service itself remains unprivileged.
set -euo pipefail

if [[ "${1:-}" == --ensure-group ]]; then
  [[ "${EUID}" == 0 ]] || { echo 'Recording group initialization requires root' >&2; exit 2; }
  if ! getent group apex-recording >/dev/null; then
    # groupadd serializes the database; a concurrent Camera install may win.
    groupadd --system apex-recording || getent group apex-recording >/dev/null
  fi
  entry="$(getent group apex-recording)"
  IFS=: read -r name _ gid members <<<"${entry}"
  [[ "${name}" == apex-recording && "${gid}" =~ ^[0-9]+$ && "${gid}" -gt 0 ]] || {
    echo 'Invalid existing apex-recording group' >&2; exit 2;
  }
  exit 0
fi

root="${1:?recording root required}"
run_uid="${2:?runtime uid required}"
account_mode="${3:-shared-camera}"
[[ "${EUID}" == 0 && "${root}" == /* && "${root}" != / &&
   "${run_uid}" =~ ^[0-9]+$ ]] || { echo 'Invalid recording storage setup request' >&2; exit 2; }
group_name=apex-recording
if [[ "${account_mode}" == deployment-user ]]; then
  # Core's native Camera adapter and Common containers use the same UID.
  # No separate camera account or shared-group provisioning is necessary.
  group_id="$(id -g "${run_uid}")"
  group_name="$(id -gn "${run_uid}")"
elif [[ "${account_mode}" == shared-core || "${account_mode}" == shared-camera ]]; then
  group_entry="$(getent group apex-recording)" || { echo 'apex-recording group missing' >&2; exit 2; }
  group_id="${group_entry#*:*:}"
  group_id="${group_id%%:*}"
  [[ "${group_id}" =~ ^[0-9]+$ && "${group_id}" -gt 0 ]] || {
    echo 'apex-recording must have a nonzero numeric GID' >&2; exit 2;
  }
  [[ -z "${group_entry##*:}" || "${group_entry##*:}" == apex-camera ]] || {
    echo 'apex-recording has unexpected or missing members' >&2; exit 2;
  }
  # Core owns the recording tree and container supplemental GID, not the
  # optional Camera package's account policy. Only an explicit Camera check
  # requires that account to join the shared group.
  if [[ "${account_mode}" == shared-camera ]] && getent passwd apex-camera >/dev/null; then
    id -nG apex-camera | tr ' ' '\n' | grep -qx apex-recording || {
      echo 'apex-camera is not in apex-recording' >&2; exit 2;
    }
  fi
else
  echo 'Unknown recording account mode' >&2; exit 2
fi
[[ "${group_id}" =~ ^[0-9]+$ ]] || { echo 'Invalid recording GID' >&2; exit 2; }
command -v setfacl >/dev/null || { echo 'setfacl is required for shared recording storage' >&2; exit 2; }

# Do not follow links or grant access through an unrelated owner's private tree.
path="${root}"
while [[ "${path}" != / ]]; do
  [[ ! -L "${path}" ]] || { echo "Symlink in recording path: ${path}" >&2; exit 2; }
  if [[ -e "${path}" ]]; then
    [[ -d "${path}" ]] || { echo "Not a recording directory: ${path}" >&2; exit 2; }
    owner="$(stat -c %u -- "${path}")"
    [[ "${owner}" == 0 || "${owner}" == "${run_uid}" ]] || {
      echo "Unexpected recording path owner: ${path}" >&2; exit 2;
    }
  fi
  path="$(dirname -- "${path}")"
done

# Only an absent optional recording root is nonfatal to Core installation.
# Path, account and ACL errors retain their existing failure status.
[[ -d "${root}" ]] || {
  echo "WARNING: Recording root is absent: ${root}; skipping optional storage initialization. Mount the recording disk before recording." >&2
  exit 75
}
parent="$(dirname -- "${root}")"
while [[ "${parent}" != / ]]; do
  mode="$(stat -c %a -- "${parent}")"
  if (( (8#${mode} & 0001) == 0 )); then
    # The same-UID adapter already traverses its deployment user's home.
    if [[ "${account_mode}" == shared-core || "${account_mode}" == shared-camera ]]; then
      setfacl -m g:apex-recording:--x -- "${parent}"
    fi
  fi
  parent="$(dirname -- "${parent}")"
done

bags="${root}/recorded_bags"
[[ ! -L "${bags}" && "$(stat -c %u -- "${root}")" == "${run_uid}" ]] || {
  echo 'Unexpected recording directory ownership or symlink' >&2; exit 2;
}
if [[ ! -e "${bags}" ]]; then
  install -d -m 2770 -o "${run_uid}" -g "${group_id}" -- "${bags}"
fi
for path in "${root}" "${bags}"; do
  [[ ! -L "${path}" && -d "${path}" && "$(stat -c %u -- "${path}")" == "${run_uid}" ]] || {
    echo "Unexpected recording directory ownership: ${path}" >&2; exit 2;
  }
  mode="$(stat -c %a -- "${path}")"
  (( (8#${mode} & 0002) == 0 )) || { echo "World-writable recording directory: ${path}" >&2; exit 2; }
  if [[ "$(stat -c %g -- "${path}")" != "${group_id}" ]]; then
    chgrp "${group_id}" -- "${path}"
  fi
  mode="$(stat -c %a -- "${path}")"
  # RestrictSUIDSGID rejects even an unchanged chmod g+s in the control service.
  if (( (8#${mode} & 02770) != 02770 )); then
    chmod u+rwx,g+rwx,g+s -- "${path}"
  fi
  # Existing BAG_STORAGE roots may inherit world read/traverse by default.
  # Close only the default entry so new data/record_<time> directories are 2770.
  setfacl -m "g:${group_id}:rwx,u:${run_uid}:rwx,m:rwx,d:g:${group_id}:rwx,d:u:${run_uid}:rwx,d:m:rwx,d:o:---" -- "${path}"
  [[ "$(stat -c %G -- "${path}")" == "${group_name}" &&
     $(( 8#$(stat -c %a -- "${path}") & 02000 )) -ne 0 ]] || {
    echo "Recording directory lacks shared group/setgid: ${path}" >&2; exit 2;
  }
done
