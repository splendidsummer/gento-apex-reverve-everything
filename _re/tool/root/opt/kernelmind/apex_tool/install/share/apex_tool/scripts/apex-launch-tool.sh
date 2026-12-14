#!/usr/bin/env bash
# Terminal/debug launcher. Packaged service uses the Common Runtime supervisor.
set -eo pipefail

source /etc/apex/apex_ros_env.sh
source /opt/kernelmind/apex_tool/install/setup.bash

export APEX_TOOL_PARAMS_DIR="${APEX_TOOL_PARAMS_DIR:-${HOME}/.tj_config/apex-tool/generated/current}"
selection="$(python3 - "${APEX_TOOL_PARAMS_DIR}/snapshot.yaml" <<'PY'
from pathlib import Path
import sys
import yaml
snapshot = yaml.safe_load(Path(sys.argv[1]).read_text())
config = snapshot['config']
kind, mode = config['tool_type'], config['transport']
if kind not in {'none','dm','zy','wuji','wujihand','wuji2','xhand','zy_rs485'} or mode not in {'bridge','direct'}:
    raise SystemExit('Invalid applied Tool selection')
print(kind, mode)
PY
)" || exit 78
read -r tool_type transport <<< "${selection}"
export APEX_TOOL_TYPE="${tool_type}"
exec ros2 launch apex_tool tool.launch.py tool_type:="${tool_type}" transport:="${transport}"
