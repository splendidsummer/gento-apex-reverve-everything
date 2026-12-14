#!/usr/bin/env bash
set -euo pipefail
runtime="${WUJI2_RUNTIME_ROOT:-/opt/kernelmind/apex_tool/wuji2_runtime}"
venv="${WUJI2_VENV_PATH:-/opt/kernelmind/apex_tool/wuji2_venv}"
[[ $(/usr/bin/python3 -c 'import sys; print("%d.%d" % sys.version_info[:2])') == 3.10 ]] || {
    echo 'Wuji2 requires system Python 3.10 / Ubuntu 22.04.' >&2; exit 2;
}
# The frozen Common Runtime provides pip but no ensurepip; retain existing venv data.
PYTHONPATH= /usr/bin/python3 -m venv --without-pip --system-site-packages "$venv"
# Use only the bundled, hash-locked wheel. Never change the system/Conda SDK.
PYTHONPATH= PYTHONNOUSERSITE=1 "$venv/bin/python" -m pip --isolated install \
    --no-index --no-deps --ignore-installed --require-hashes \
    --find-links "$runtime/wheels" -r "$runtime/requirements.txt"
PYTHONPATH= PYTHONNOUSERSITE=1 "$venv/bin/python" -c \
    'from importlib.metadata import version; assert version("wuji-sdk") == "2026.8.3"; import wuji_sdk'
echo 'Wuji2 offline runtime ready. No discovery, enable or control API was called.'
