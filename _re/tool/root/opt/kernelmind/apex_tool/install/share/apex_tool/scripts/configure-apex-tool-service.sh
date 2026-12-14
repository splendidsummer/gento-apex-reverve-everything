#!/bin/sh
# Configure apex-tool.service to run as the user that installed the package.

set -eu

SERVICE_FILE="${APEX_TOOL_SERVICE_FILE:-/etc/systemd/system/apex-tool.service}"

if [ -n "${APEX_RUN_USER:-}" ]; then
    RUN_USER="${APEX_RUN_USER}"
elif [ -n "${SUDO_USER:-}" ] && [ "${SUDO_USER}" != "root" ]; then
    RUN_USER="${SUDO_USER}"
elif [ -n "${USER:-}" ] && [ "${USER}" != "root" ]; then
    RUN_USER="${USER}"
else
    RUN_USER="$(getent passwd 1000 | cut -d: -f1)"
fi

if [ -z "${RUN_USER:-}" ] || ! id "${RUN_USER}" >/dev/null 2>&1; then
    echo "Cannot determine Apex run user; set APEX_RUN_USER and retry." >&2
    exit 2
fi

if [ ! -f "${SERVICE_FILE}" ]; then
    echo "Apex tool service file not found: ${SERVICE_FILE}" >&2
    exit 2
fi

RUN_GROUP="$(id -gn "${RUN_USER}")"

sed -i "s/^User=.*/User=${RUN_USER}/" "${SERVICE_FILE}"
sed -i "s/^Group=.*/Group=${RUN_GROUP}/" "${SERVICE_FILE}"

echo "Configured apex-tool.service for ${RUN_USER}:${RUN_GROUP}."
