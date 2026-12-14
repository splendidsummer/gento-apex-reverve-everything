#!/usr/bin/env bash
# Use the executor selector shipped by the installed Camera Deb.
# Both executors must already be stopped. Selecting never starts Camera.
set -euo pipefail
if [[ $# -ne 1 || ( "$1" != host && "$1" != docker ) ]]; then
  echo "Usage: bash $0 {host|docker}" >&2
  echo 'End recording and stop both Camera executors before switching.' >&2
  exit 2
fi
selector=/opt/kernelmind/apex_camera/bin/camera-select-executor
[[ -x "$selector" ]] || { echo 'Install the Camera Deb before selecting an executor.' >&2; exit 1; }
if (( EUID == 0 )); then
  exec "$selector" "$1"
else
  exec sudo "$selector" "$1"
fi
