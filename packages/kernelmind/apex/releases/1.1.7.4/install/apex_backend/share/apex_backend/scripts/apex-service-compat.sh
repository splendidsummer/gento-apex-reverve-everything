#!/usr/bin/env bash
set -euo pipefail

APEXCTL="${APEXCTL:-/usr/local/bin/apexctl}"
ACTION="${1:-status}"
SERVICE="${2:-}"

case "${SERVICE}" in
  backend|robot|teleop|camera|tool|dnsmasq) ;;
  *) echo "ERROR: unsupported Apex compatibility service: ${SERVICE}" >&2; exit 2 ;;
esac

container_name() {
  "${APEXCTL}" status "${SERVICE}" | python3 -c '
import json
import sys

containers = json.load(sys.stdin)
if not containers or not containers[0].get("State", {}).get("Running"):
    raise SystemExit(3)
print(containers[0]["Name"].lstrip("/"))
'
}

monitor_container() {
  local name attempt
  while name="$(container_name)"; do
    /usr/bin/docker wait "${name}" >/dev/null
    # A direct `apexctl restart` replaces the container outside systemd. Give
    # that replacement a brief window, then exit so systemd never remains
    # active after a container has actually stopped.
    for attempt in {1..20}; do
      container_name >/dev/null 2>&1 && continue 2
      sleep 0.1
    done
    return 0
  done
  return 3
}

case "${ACTION}" in
  start)
    "${APEXCTL}" start "${SERVICE}"
    monitor_container
    ;;
  stop)
    "${APEXCTL}" stop "${SERVICE}"
    ;;
  restart)
    "${APEXCTL}" restart "${SERVICE}"
    ;;
  status)
    name="$(container_name)"
    printf '%s container is running: %s\n' "${SERVICE}" "${name}"
    ;;
  *)
    echo "Usage: apex-service-compat {start|stop|restart|status} {backend|robot|teleop|camera|tool|dnsmasq}" >&2
    exit 2
    ;;
esac
