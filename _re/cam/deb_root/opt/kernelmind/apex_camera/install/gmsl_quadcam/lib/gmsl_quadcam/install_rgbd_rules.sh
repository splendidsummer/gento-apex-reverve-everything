#!/usr/bin/env bash
set -euo pipefail
# Default invocation previews rules. --install is the only system-write mode.
script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
exec /usr/bin/python3 "$script_dir/inspect_rgbd_devices.py" "$@"
