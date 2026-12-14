#!/usr/bin/env bash
set -eo pipefail

RUNTIME_MANIFEST=/etc/apex-runtime-manifest.json
RELEASE_MANIFEST=/opt/kernelmind/apex/release-manifest.json
RELEASE_SETUP=/opt/kernelmind/apex/install/setup.bash

if [[ ! -r "${RUNTIME_MANIFEST}" || ! -r "${RELEASE_MANIFEST}" ]]; then
  echo "ERROR: Apex runtime/release manifest is missing" >&2
  exit 78
fi
if [[ ! -r "${RELEASE_SETUP}" ]]; then
  echo "ERROR: mounted Apex release install is missing: ${RELEASE_SETUP}" >&2
  exit 78
fi

python3 - "${RUNTIME_MANIFEST}" "${RELEASE_MANIFEST}" <<'PY'
import json
import os
import platform
import sys

with open(sys.argv[1], encoding="utf-8") as stream:
    runtime = json.load(stream)
with open(sys.argv[2], encoding="utf-8") as stream:
    release = json.load(stream)

expected_arch = "arm64" if platform.machine() == "aarch64" else platform.machine()
# P2-A: role=base Runtime is platform-independent.  OpenCV/CUDA library
# identity and L4T/CUDA host families gate only the camera role (P2-B); the
# five non-camera services must start regardless of Orin/Thor driver state.
base_role = runtime.get("runtime_role", "camera") == "base"
if base_role:
    checks = {
        "runtime_abi": (runtime.get("runtime_abi"), release.get("runtime_abi")),
        "ros_distro": (runtime.get("ros_distro"), release.get("ros_distro")),
        "architecture": (runtime.get("architecture"), release.get("architecture")),
        "python_version": (runtime.get("python_version"), release.get("python_version")),
    }
else:
    checks = {
        "runtime_abi": (runtime.get("runtime_abi"), release.get("runtime_abi")),
        "ros_distro": (runtime.get("ros_distro"), release.get("ros_distro")),
        "architecture": (runtime.get("architecture"), release.get("architecture")),
        "python_version": (runtime.get("python_version"), release.get("python_version")),
        "opencv_abi": (runtime.get("opencv_abi"), release.get("opencv_abi")),
        "cuda_runtime_libraries": (
            runtime.get("cuda_runtime_libraries"),
            release.get("cuda_runtime_libraries"),
        ),
    }
errors = [
    f"{name}: runtime={left!r}, release={right!r}"
    for name, (left, right) in checks.items()
    if not left or left != right
]

def version_family(value, parts):
    try:
        upstream = str(value).split(":", 1)[-1].split("-", 1)[0]
        values = upstream.split(".")[:parts]
        if len(values) != parts or not all(item.isdigit() for item in values):
            return ""
        return ".".join(values)
    except (AttributeError, TypeError):
        return ""


supported_platforms = runtime.get("supported_platforms")
if not isinstance(supported_platforms, list):
    supported_platforms = [runtime.get("platform")] if runtime.get("platform") else []
release_platform = release.get("compute_platform")
if not release_platform or release_platform not in supported_platforms:
    errors.append(
        f"compute_platform: runtime supports={supported_platforms!r}, "
        f"release={release_platform!r}"
    )

runtime_l4t_family = runtime.get("l4t_family") or version_family(
    runtime.get("l4t_version"), 2
)
release_l4t_family = release.get("l4t_family") or version_family(
    release.get("l4t_version"), 2
)
runtime_cuda_major = str(
    runtime.get("cuda_major") or version_family(runtime.get("cuda_version"), 1)
)
release_cuda_major = str(
    release.get("cuda_major") or version_family(release.get("cuda_version"), 1)
)
if base_role:
    # Platform-family compatibility is a camera-role (P2-B) contract.  The
    # base Runtime deliberately ignores Orin/Thor L4T/CUDA differences.
    family_checks = {}
else:
    family_checks = {
        "l4t_family": (runtime_l4t_family, release_l4t_family),
        "cuda_major": (runtime_cuda_major, release_cuda_major),
    }
errors.extend(
    f"{name}: runtime={left!r}, release={right!r}"
    for name, (left, right) in family_checks.items()
    if not left or left != right
)

def version_tuple(value):
    try:
        upstream = str(value).split(":", 1)[-1].split("-", 1)[0]
        parts = upstream.split(".")
        return tuple(int(part) for part in parts[:3]) + (0,) * max(0, 3 - len(parts))
    except (TypeError, ValueError):
        return ()


runtime_sdk_built_with = runtime.get("gento_sdk_built_with") or runtime.get(
    "gento_sdk_version"
)
release_sdk_built_with = release.get("gento_sdk_built_with") or release.get(
    "gento_sdk_version"
)
release_sdk_minimum = release.get("gento_sdk_minimum") or release_sdk_built_with
runtime_sdk_abi = runtime.get("gento_sdk_abi")
release_sdk_abi = release.get("gento_sdk_abi")
if not runtime_sdk_abi and runtime_sdk_built_with:
    runtime_sdk_abi = ".".join(str(runtime_sdk_built_with).split(".")[:2])
if not release_sdk_abi and release_sdk_built_with:
    release_sdk_abi = ".".join(str(release_sdk_built_with).split(".")[:2])
if not runtime_sdk_abi or runtime_sdk_abi != release_sdk_abi:
    errors.append(
        f"gento_sdk_abi: runtime={runtime_sdk_abi!r}, release={release_sdk_abi!r}"
    )
runtime_sdk_version = version_tuple(runtime_sdk_built_with)
release_sdk_minimum_version = version_tuple(release_sdk_minimum)
if not runtime_sdk_version or not release_sdk_minimum_version:
    errors.append(
        "invalid Gento SDK trace metadata: "
        f"runtime built_with={runtime_sdk_built_with!r}, "
        f"release minimum={release_sdk_minimum!r}"
    )
elif runtime_sdk_version < release_sdk_minimum_version:
    errors.append(
        "Gento SDK runtime is older than the Apex symbol baseline: "
        f"runtime={runtime_sdk_built_with!r}, minimum={release_sdk_minimum!r}"
    )
if runtime.get("gento_sdk_payload") == "absent":
    if runtime.get("gento_sdk_owner") != "core" or release.get("gento_sdk_owner") != "core":
        errors.append("SDK-free Runtime requires a release-owned SDK (Core 1.1.7.2 or compatible)")
    else:
        try:
            sys.path.insert(0, "/usr/local/lib")
            from apex_sdk_payload import verify
            sdk = verify("/opt/kernelmind/apex/sdk", load=True)
            if sdk["version"] != release_sdk_built_with or sdk["abi"] != release_sdk_abi:
                errors.append("Core SDK payload disagrees with release version/ABI")
            from pathlib import Path
            if Path("/usr/local/lib/libGentoSDK.so").exists():
                errors.append("Unexpected global SDK in SDK-free Runtime")
        except (OSError, ValueError, AttributeError, KeyError) as error:
            errors.append("Core SDK payload rejected: " + str(error))
elif release.get("gento_sdk_owner") == "core":
    errors.append("Release-owned SDK requires the SDK-free Runtime pairing")
if runtime.get("architecture") != expected_arch:
    errors.append(
        f"host architecture: runtime={runtime.get('architecture')!r}, host={expected_arch!r}"
    )
if base_role:
    # Base Runtime: the host may be any supported platform with any driver
    # state; L4T/CUDA userspace is injected by the NVIDIA container runtime.
    host_checks = {}
else:
    host_checks = {
        "host_l4t_family": (
            version_family(os.environ.get("APEX_HOST_L4T_VERSION"), 2),
            runtime_l4t_family,
        ),
        "host_cuda_major": (
            version_family(os.environ.get("APEX_HOST_CUDA_VERSION"), 1),
            runtime_cuda_major,
        ),
    }
errors.extend(
    f"{name}: host={left!r}, runtime={right!r}"
    for name, (left, right) in host_checks.items()
    if not left or left != right
)
if errors:
    raise SystemExit("Incompatible Apex runtime/release: " + "; ".join(errors))
PY

set -a
if [[ "${APEX_CONTAINER_ENV_LOADED:-0}" != "1" && -r /etc/apex/apex.env ]]; then
  source /etc/apex/apex.env
fi
set +a

export HOME=/home/apex
export APEX_CONFIG_DIR=/config
export APEX_CONFIG_FILE=/config/config.yaml
if [[ -r /config/generated/current/runtime.env ]]; then
  # runtime.env is customer data, not a shell program. Parse only the logical
  # keys emitted by config_renderer; never source it inside a service process.
  runtime_parse_file="$(mktemp /tmp/apex-runtime-env.XXXXXX)" || {
    echo "ERROR: cannot allocate runtime.env parser buffer" >&2
    exit 78
  }
  if ! python3 - /config/generated/current/runtime.env >"${runtime_parse_file}" <<'PY'
import pathlib
import re
import shlex
import sys

allowed = {
    "APEX_BASE_MODEL",
    "APEX_CONFIG_REVISION",
    "APEX_CONFIG_SCHEMA_VERSION",
    "APEX_CYCLONEDDS_INTERFACE",
    "APEX_DDS",
    "APEX_ROBOT_MODEL",
    "APEX_ROBOT_PLATFORM",
    "APEX_ROS_NAMESPACE",
    "APEX_STAND_HEIGHT_M",
    "APEX_STAND_SHOULDER_WIDTH_M",
    "APEX_TELEOP_MODE",
    "BAG_STORAGE_ROOT",
    "ROS_DOMAIN_ID",
    "ROS_LOCALHOST_ONLY",
}
required = {
    "APEX_CONFIG_REVISION", "APEX_DDS", "APEX_ROBOT_MODEL",
    "APEX_ROBOT_PLATFORM", "ROS_DOMAIN_ID",
}
seen = set()
for line_number, raw in enumerate(
    pathlib.Path(sys.argv[1]).read_text(encoding="utf-8").splitlines(), start=1
):
    line = raw.strip()
    if not line or line.startswith("#"):
        continue
    if line.startswith("export "):
        line = line[7:].lstrip()
    try:
        fields = shlex.split(line, comments=True, posix=True)
    except ValueError as exc:
        raise SystemExit(f"invalid runtime.env line {line_number}: {exc}") from exc
    if len(fields) != 1 or "=" not in fields[0]:
        raise SystemExit(f"invalid runtime.env assignment at line {line_number}")
    key, value = fields[0].split("=", 1)
    if key in allowed and re.fullmatch(r"[A-Z][A-Z0-9_]*", key):
        seen.add(key)
        sys.stdout.buffer.write(key.encode() + b"\0" + value.encode() + b"\0")
missing = sorted(required - seen)
if missing:
    raise SystemExit("runtime.env is missing required keys: " + ", ".join(missing))
PY
  then
    rm -f -- "${runtime_parse_file}"
    echo "ERROR: refusing to load invalid active Apex runtime.env" >&2
    exit 78
  fi
  while IFS= read -r -d '' key && IFS= read -r -d '' value; do
    printf -v "${key}" '%s' "${value}"
    export "${key}"
  done <"${runtime_parse_file}"
  rm -f -- "${runtime_parse_file}"
  unset runtime_parse_file
fi

runtime_platforms="$(python3 - "${RUNTIME_MANIFEST}" <<'PY'
import json
import sys
with open(sys.argv[1], encoding="utf-8") as stream:
    manifest = json.load(stream)
platforms = manifest.get("supported_platforms")
if not isinstance(platforms, list):
    platforms = [manifest.get("platform")] if manifest.get("platform") else []
print(",".join(platforms))
PY
)"
if [[ -n "${APEX_COMPUTE_PLATFORM:-}" && \
      ",${runtime_platforms}," != *",${APEX_COMPUTE_PLATFORM},"* ]]; then
  echo "ERROR: tj_config compute_platform=${APEX_COMPUTE_PLATFORM} is incompatible with runtime supported_platforms=${runtime_platforms}" >&2
  exit 78
fi
unset runtime_platforms

# Execution paths are derived here, never persisted in shared configuration.
export APEX_CONFIG_DIR=/config
export APEX_CONFIG_FILE=/config/config.yaml
APEX_GENERATED_CONFIG_DIR=/config/generated/current
export APEX_ROBOT_CONFIG_FILE="${APEX_GENERATED_CONFIG_DIR}/robot_control.yaml"
export APEX_TELEOP_CONFIG_FILE="${APEX_GENERATED_CONFIG_DIR}/teleop.yaml"
export APEX_QP_CONFIG_FILE="${APEX_GENERATED_CONFIG_DIR}/qp_controller.yaml"
export APEX_QP_TASKS_FILE="${APEX_GENERATED_CONFIG_DIR}/qp_ik_tasks.yaml"
export APEX_RECORDING_CONFIG_FILE="${APEX_GENERATED_CONFIG_DIR}/recording_playback.yaml"
unset APEX_GENERATED_CONFIG_DIR

export PYTHONNOUSERSITE=1
export ROS_DISTRO="${ROS_DISTRO:?ROS_DISTRO is required}"
export ROS_DOMAIN_ID="${ROS_DOMAIN_ID:-0}"
export ROS_LOCALHOST_ONLY="${ROS_LOCALHOST_ONLY:-0}"
export ROS_LOG_DIR="${APEX_SERVICE_LOG_DIR:-/var/log/apex/ros/${APEX_SERVICE_NAME:-container}}"
mkdir -p "${ROS_LOG_DIR}" /home/apex/.ros

case "${APEX_DDS:-fastdds}" in
  cyclone|cyclonedds)
    export RMW_IMPLEMENTATION=rmw_cyclonedds_cpp
    export APEX_CYCLONEDDS_INTERFACE="${APEX_CYCLONEDDS_INTERFACE:-${APEX_DNSMASQ_INTERFACE:-eth0}}"
    if [[ -r /etc/apex/cyclonedds.xml ]]; then
      export CYCLONEDDS_URI=file:///etc/apex/cyclonedds.xml
    fi
    ;;
  *)
    export RMW_IMPLEMENTATION=rmw_fastrtps_cpp
    unset CYCLONEDDS_URI
    ;;
esac

source "/opt/ros/${ROS_DISTRO}/setup.bash"
source "${RELEASE_SETUP}"

# Generic optional Tool slot (P2-C).  The Tool overlay arrives as a read-only
# bind mount, so colcon's build-time prefix (/opt/kernelmind/apex_tool/install)
# does not exist in the container; COLCON_CURRENT_PREFIX pins the source-time
# prefix to the mount target and removes any need for callers to export it.
# An empty placeholder directory (apexctl tool-empty fallback, no manifest and
# no setup) means "no Tool installed": the Apex Core services must keep
# starting.  Anything that looks like a real Tool overlay but breaks the
# contract fails closed instead of falling back to host-native ROS execution.
TOOL_OVERLAY_PREFIX=/opt/kernelmind/apex/tool-install
TOOL_MANIFEST=/opt/kernelmind/apex/tool-manifest.json
if [[ -r "${TOOL_OVERLAY_PREFIX}/setup.bash" || -r "${TOOL_MANIFEST}" ]]; then
  # Fail closed when the overlay looks real but its contract is broken: a
  # missing Tool manifest means the Tool release predates the ABI gate, and a
  # missing overlay setup means the Tool delivery is incomplete.  In both
  # cases the container must not fall back to host-native ROS execution.
  if [[ ! -r "${TOOL_MANIFEST}" ]]; then
    echo "ERROR: Tool overlay is mounted but its ABI manifest is missing: ${TOOL_MANIFEST}" >&2
    exit 78
  fi
  if [[ ! -r "${TOOL_OVERLAY_PREFIX}/setup.bash" ]]; then
    echo "ERROR: Tool overlay setup is missing: ${TOOL_OVERLAY_PREFIX}/setup.bash" >&2
    exit 78
  fi
  # Intersection gate: the Tool manifest's compatibility ranges must contain
  # the Runtime identity published in /etc/apex-runtime-manifest.json.  The
  # Runtime ABI string (e.g. humble-r2) encodes <family>-r<number>; an Apex
  # version match is deliberately NOT part of this contract.
  python3 - "${RUNTIME_MANIFEST}" "${TOOL_MANIFEST}" <<'PY'
import json
import sys

with open(sys.argv[1], encoding="utf-8") as stream:
    runtime = json.load(stream)
with open(sys.argv[2], encoding="utf-8") as stream:
    tool = json.load(stream)

errors = []
runtime_abi = str(runtime.get("runtime_abi", ""))
try:
    family, _, revision = runtime_abi.rpartition("-r")
    runtime_abi_number = int(revision) if family and revision.isdigit() else None
except (TypeError, ValueError):
    runtime_abi_number = None
if not family or runtime_abi_number is None:
    errors.append(f"runtime_abi: Apex={runtime_abi!r} does not encode <family>-r<number>")

def abi_range(manifest, name):
    try:
        low = int(manifest.get(f"{name}_min"))
        high = int(manifest.get(f"{name}_max"))
    except (TypeError, ValueError):
        return None
    if low > high:
        return None
    return (low, high)

tool_runtime_range = abi_range(tool, "runtime_abi")
tool_module_range = abi_range(tool, "module_api_abi")
module_api = runtime.get("module_api_abi")

if family and family != tool.get("runtime_abi_family"):
    errors.append(
        f"runtime_abi_family: runtime={family!r}, tool={tool.get('runtime_abi_family')!r}"
    )
if runtime_abi_number is not None and tool_runtime_range is None:
    errors.append(
        "runtime_abi range: tool="
        f"{tool.get('runtime_abi_min')!r}..{tool.get('runtime_abi_max')!r} is malformed"
    )
elif runtime_abi_number is not None and not (
    tool_runtime_range[0] <= runtime_abi_number <= tool_runtime_range[1]
):
    errors.append(
        f"runtime_abi: Apex={runtime_abi_number} outside Tool range="
        f"{tool_runtime_range[0]}..{tool_runtime_range[1]}"
    )
if not isinstance(module_api, int):
    errors.append(f"module_api_abi: runtime={module_api!r} is missing or malformed")
elif tool_module_range is None:
    errors.append(
        "module_api_abi range: tool="
        f"{tool.get('module_api_abi_min')!r}..{tool.get('module_api_abi_max')!r} is malformed"
    )
elif not (tool_module_range[0] <= module_api <= tool_module_range[1]):
    errors.append(
        f"module_api_abi: Apex={module_api} outside Tool range="
        f"{tool_module_range[0]}..{tool_module_range[1]}"
    )
for name in ("ros_distro", "architecture"):
    if runtime.get(name) != tool.get(name):
        errors.append(
            f"{name}: runtime={runtime.get(name)!r}, tool={tool.get(name)!r}"
        )
if errors:
    raise SystemExit("Incompatible Tool overlay ABI: " + "; ".join(errors))
PY
  COLCON_CURRENT_PREFIX="${TOOL_OVERLAY_PREFIX}" \
  source "${TOOL_OVERLAY_PREFIX}/setup.bash"
  unset COLCON_CURRENT_PREFIX
fi

if python3 -c 'import json; raise SystemExit(json.load(open("/etc/apex-runtime-manifest.json")).get("gento_sdk_payload") != "absent")'; then
  export GENTO_SDK_ROOT=/opt/kernelmind/apex/sdk
  export APEX_GENTO_SDK_DIR=/opt/kernelmind/apex/sdk
  export LD_LIBRARY_PATH="${GENTO_SDK_ROOT}/lib${LD_LIBRARY_PATH:+:${LD_LIBRARY_PATH}}"
fi
exec "$@"
