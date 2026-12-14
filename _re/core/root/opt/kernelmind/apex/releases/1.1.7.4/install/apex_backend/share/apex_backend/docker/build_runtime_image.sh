#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ROS_DISTRO_NAME="${APEX_ROS_DISTRO:-humble}"
# P2-A: the base Runtime is platform-independent (orin+thor).  The camera
# role (L4T/CUDA/OpenCV vendor staging, camera compatibility contract) is a
# P2-B concern; a camera variant must NOT be built by this script yet.
RUNTIME_ROLE="${APEX_RUNTIME_ROLE:-base}"
case "${RUNTIME_ROLE}" in
  base|camera) ;;
  *) echo "ERROR: unsupported APEX_RUNTIME_ROLE: ${RUNTIME_ROLE} (base|camera)" >&2; exit 2 ;;
esac
GENTO_SDK_BUILT_WITH="${APEX_GENTO_SDK_BUILT_WITH:-${APEX_GENTO_SDK_VERSION:-4.7.1}}"
GENTO_SDK_ABI="${APEX_GENTO_SDK_ABI:-}"
PIP_INDEX_URL="${APEX_PIP_INDEX_URL:-https://mirrors.aliyun.com/pypi/simple/}"
OFFLINE_APT_ARCHIVE_DIR="${APEX_OFFLINE_APT_ARCHIVE_DIR:-}"
OFFLINE_PIP_VERIFY="${APEX_OFFLINE_PIP_VERIFY:-0}"
REUSE_DEPENDENCY_BASE="${APEX_REUSE_RUNTIME_DEPENDENCY_BASE:-0}"
OPENCV_RUNTIME_DIR="${APEX_OPENCV_RUNTIME_DIR:-/lib}"
CUDA_RUNTIME_DIR="${APEX_CUDA_RUNTIME_DIR:-/usr/local/cuda/targets/$(uname -m)-linux/lib}"

case "${ROS_DISTRO_NAME}" in
  humble)
    DEFAULT_BASE_IMAGE=ros:humble-ros-base-jammy
    # P2-A: ABI drops the platform suffix; the base Runtime serves orin+thor.
    DEFAULT_RUNTIME_ABI=humble-r2
    DEFAULT_RUNTIME_VERSION=1.0.4
    DEFAULT_PYTHON_VERSION=3.10
    DEFAULT_COMPUTE_PLATFORM=orin
    DEFAULT_SUPPORTED_PLATFORMS=orin,thor
    ;;
  jazzy)
    DEFAULT_BASE_IMAGE=ros:jazzy-ros-base-noble
    DEFAULT_RUNTIME_ABI=jazzy-thor-r1
    DEFAULT_RUNTIME_VERSION=jazzy-thor-r1
    DEFAULT_PYTHON_VERSION=3.12
    DEFAULT_COMPUTE_PLATFORM=thor
    DEFAULT_SUPPORTED_PLATFORMS=thor
    ;;
  *)
    echo "ERROR: unsupported ROS distro: ${ROS_DISTRO_NAME}" >&2
    exit 2
    ;;
esac

RUNTIME_ABI="${APEX_RUNTIME_ABI:-${DEFAULT_RUNTIME_ABI}}"
RUNTIME_VERSION="${APEX_RUNTIME_VERSION:-${DEFAULT_RUNTIME_VERSION}}"
# Humble Common builds require explicit identity, independent of the output tag.
if [[ "${ROS_DISTRO_NAME}:${RUNTIME_ROLE}" == humble:base ]]; then
  RUNTIME_VERSION="${APEX_RUNTIME_VERSION-}"
  if [[ ! "${RUNTIME_VERSION}" =~ ^[A-Za-z0-9][A-Za-z0-9_.+-]*$ ]]; then
    echo "ERROR: APEX_RUNTIME_VERSION is required and must be a valid Runtime version" >&2
    exit 2
  fi
fi
IMAGE="${APEX_RUNTIME_IMAGE:-teleoperation-apex-runtime:${RUNTIME_VERSION}}"
BASE_IMAGE="${APEX_ROS_BASE_IMAGE:-${DEFAULT_BASE_IMAGE}}"
DOCKERFILE="${SCRIPT_DIR}/Dockerfile.${ROS_DISTRO_NAME}"
if [[ "${REUSE_DEPENDENCY_BASE}" == 1 ]]; then
  DOCKERFILE="${SCRIPT_DIR}/Dockerfile.runtime-rebase"
elif [[ "${REUSE_DEPENDENCY_BASE}" != 0 ]]; then
  echo "ERROR: APEX_REUSE_RUNTIME_DEPENDENCY_BASE must be 0 or 1." >&2
  exit 2
fi
# P2-B: the camera image builds ON TOP of the unified base Runtime instead of
# repeating the full ROS/apt/Python install; only the platform camera payload
# (OpenCV 4.8 / CUDA SONAMEs, vendor camera libraries) is staged on top, so
# every base layer is shared.  Base/rebase keep the full-install Dockerfiles.
if [[ "${RUNTIME_ROLE}" == camera ]]; then
  DOCKERFILE="${SCRIPT_DIR}/Dockerfile.runtime-camera"
  BASE_IMAGE="${APEX_BASE_RUNTIME_IMAGE:-teleoperation-apex-runtime:${RUNTIME_VERSION}}"
fi
PYTHON_VERSION="${APEX_RUNTIME_PYTHON_VERSION:-${DEFAULT_PYTHON_VERSION}}"
COMPUTE_PLATFORM="${APEX_COMPUTE_PLATFORM:-${DEFAULT_COMPUTE_PLATFORM}}"
SUPPORTED_PLATFORMS="${APEX_SUPPORTED_PLATFORMS:-${DEFAULT_SUPPORTED_PLATFORMS}}"
# The base Runtime must not carry any GPU/Jetson vendor identity: L4T and
# CUDA are supplied at container start by the NVIDIA container runtime, and
# the base contract has no l4t/cuda/opencv labels at all.  The camera role
# (P2-B) will define its own vendor compatibility metadata; the base role
# never gates on it.
if [[ "${RUNTIME_ROLE}" == base ]]; then
  L4T_VERSION=""
  CUDA_VERSION=""
  L4T_FAMILY=""
  CUDA_MAJOR=""
  OPENCV_ABI=""
  CUDA_RUNTIME_LIBRARIES=""
else
  L4T_VERSION="${APEX_L4T_VERSION:-$(dpkg-query -W -f='${Version}' nvidia-l4t-core 2>/dev/null || true)}"
  CUDA_VERSION="${APEX_CUDA_VERSION:-$( (readlink -f /usr/local/cuda 2>/dev/null || true) | sed -n 's|.*/cuda-||p')}"
  L4T_FAMILY="${APEX_L4T_FAMILY:-$(sed -E 's/^[0-9]+://; s/-.*//; s/^([0-9]+\.[0-9]+).*/\1/' <<<"${L4T_VERSION}")}"
  CUDA_MAJOR="${APEX_CUDA_MAJOR:-${CUDA_VERSION%%.*}}"
  OPENCV_ABI="${OPENCV_ABI:-}"
  CUDA_RUNTIME_LIBRARIES="${CUDA_RUNTIME_LIBRARIES:-}"
fi

sdk_abi_from_version() {
  python3 - "$1" <<'PY'
import re
import sys

match = re.match(r"^(?:[0-9]+:)?([0-9]+)\.([0-9]+)(?:[.+~\-]|$)", sys.argv[1])
if not match:
    raise SystemExit(f"invalid Gento SDK version: {sys.argv[1]!r}")
print(f"{match.group(1)}.{match.group(2)}")
PY
}

stage_runtime_soname() {
  local source="$1" expected_soname="$2" resolved actual_soname destination
  [[ -r "${source}" ]] || {
    echo "ERROR: required Runtime library is missing: ${source}" >&2
    exit 2
  }
  resolved="$(readlink -f "${source}")"
  actual_soname="$(readelf -d "${resolved}" | sed -n \
    's/.*Library soname: \[\([^]]*\)\].*/\1/p')"
  [[ "${actual_soname}" == "${expected_soname}" ]] || {
    echo "ERROR: ${source} has SONAME ${actual_soname:-missing}, expected ${expected_soname}" >&2
    exit 2
  }
  destination="${BUILD_CONTEXT}/runtime-rootfs/usr/local/lib"
  install -d "${destination}"
  install -m 0644 "${resolved}" "${destination}/$(basename "${resolved}")"
  ln -sfn "$(basename "${resolved}")" "${destination}/${expected_soname}"
}

SDK_BUILT_WITH_ABI="$(sdk_abi_from_version "${GENTO_SDK_BUILT_WITH}")"
if [[ -z "${GENTO_SDK_ABI}" ]]; then
  GENTO_SDK_ABI="${SDK_BUILT_WITH_ABI}"
fi
if [[ "${SDK_BUILT_WITH_ABI}" != "${GENTO_SDK_ABI}" ]]; then
  echo "ERROR: Gento SDK ${GENTO_SDK_BUILT_WITH} is ABI ${SDK_BUILT_WITH_ABI}, not ${GENTO_SDK_ABI}" >&2
  exit 2
fi
GENTO_SDK_NEXT_ABI="$(python3 - "${GENTO_SDK_ABI}" <<'PY'
import sys
major, minor = (int(value) for value in sys.argv[1].split("."))
print(f"{major}.{minor + 1}.0")
PY
)"
GENTO_SDK_COMPATIBLE="${APEX_GENTO_SDK_COMPATIBLE:->=${GENTO_SDK_ABI}.0,<${GENTO_SDK_NEXT_ABI}}"

docker_cmd() {
  if docker info >/dev/null 2>&1; then docker "$@"; else sudo docker "$@"; fi
}

if [[ "$(uname -m)" != "aarch64" ]]; then
  echo "ERROR: Apex runtime image must be built on ARM64." >&2
  exit 2
fi
if [[ ! -r "${DOCKERFILE}" ]]; then
  echo "ERROR: runtime Dockerfile is missing: ${DOCKERFILE}" >&2
  exit 2
fi
# Platform identity gates apply to the camera role only.  The base Runtime is
# platform-independent and must build on any ARM64 host regardless of its
# L4T/CUDA state; refusing here would bind base to the builder machine.
if [[ "${RUNTIME_ROLE}" == camera ]]; then
  if [[ -z "${L4T_VERSION}" || -z "${CUDA_VERSION}" ]]; then
    echo "ERROR: cannot determine L4T/CUDA compatibility; set APEX_L4T_VERSION and APEX_CUDA_VERSION" >&2
    exit 2
  fi
  if [[ ! "${L4T_FAMILY}" =~ ^[0-9]+(\.[0-9]+)?$ || ! "${CUDA_MAJOR}" =~ ^[0-9]+$ ]]; then
    echo "ERROR: invalid L4T family/CUDA major: ${L4T_FAMILY}/${CUDA_MAJOR}" >&2
    exit 2
  fi
fi
if [[ ! "${SUPPORTED_PLATFORMS}" =~ ^[a-z0-9_-]+(,[a-z0-9_-]+)*$ ]]; then
  echo "ERROR: APEX_SUPPORTED_PLATFORMS must be a comma-separated platform list" >&2
  exit 2
fi
if [[ ",${SUPPORTED_PLATFORMS}," != *",${COMPUTE_PLATFORM},"* ]]; then
  echo "ERROR: compute platform ${COMPUTE_PLATFORM} is not in APEX_SUPPORTED_PLATFORMS=${SUPPORTED_PLATFORMS}" >&2
  exit 2
fi

BUILD_CONTEXT="$(mktemp -d /tmp/apex-runtime-context.XXXXXX)"
trap 'rm -rf "${BUILD_CONTEXT}"' EXIT
install -m 0644 "${DOCKERFILE}" "${BUILD_CONTEXT}/Dockerfile"
install -m 0644 "${SCRIPT_DIR}/requirements-${ROS_DISTRO_NAME}.lock" \
  "${BUILD_CONTEXT}/requirements-${ROS_DISTRO_NAME}.lock"
install -m 0755 "${SCRIPT_DIR}/runtime-entrypoint.sh" \
  "${BUILD_CONTEXT}/runtime-entrypoint.sh"
install -m 0644 "${SCRIPT_DIR}/sdk_payload.py" "${BUILD_CONTEXT}/sdk_payload.py"
mkdir -p "${BUILD_CONTEXT}/runtime-rootfs"
mkdir -p "${BUILD_CONTEXT}/offline-apt"

OFFLINE_APT=0
if [[ -n "${OFFLINE_APT_ARCHIVE_DIR}" ]]; then
  if [[ ! -d "${OFFLINE_APT_ARCHIVE_DIR}" ]]; then
    echo "ERROR: offline apt archive directory is missing: ${OFFLINE_APT_ARCHIVE_DIR}" >&2
    exit 2
  fi
  if ! command -v dpkg-scanpackages >/dev/null 2>&1; then
    echo "ERROR: dpkg-scanpackages is required for an offline apt build." >&2
    exit 2
  fi
  while IFS= read -r -d '' package; do
    # Jetson host packages have maintainer scripts and /proc/device-tree
    # assumptions that are invalid during an ordinary Docker build.  The
    # NVIDIA container runtime supplies those userspace driver libraries at
    # container start, so neither L4T packages nor packages hard-linked to
    # them belong in this dependency-only image.
    if dpkg-deb -f "${package}" Depends Pre-Depends 2>/dev/null \
        | grep -q 'nvidia-l4t-'; then
      continue
    fi
    ln "${package}" "${BUILD_CONTEXT}/offline-apt/$(basename "${package}")" 2>/dev/null \
      || cp -a "${package}" "${BUILD_CONTEXT}/offline-apt/"
  done < <(
    find "${OFFLINE_APT_ARCHIVE_DIR}" -maxdepth 1 -type f -name '*.deb' \
      ! -name 'nvidia-l4t-*.deb' -print0
  )
  if ! find "${BUILD_CONTEXT}/offline-apt" -maxdepth 1 -type f -name '*.deb' -print -quit \
      | grep -q .; then
    echo "ERROR: no deb packages found in ${OFFLINE_APT_ARCHIVE_DIR}" >&2
    exit 2
  fi
  (
    cd "${BUILD_CONTEXT}/offline-apt"
    dpkg-scanpackages . /dev/null >Packages 2>dpkg-scanpackages.log
    gzip -9c Packages >Packages.gz
    echo "Indexed $(grep -c '^Package: ' Packages) offline apt packages."
  )
  OFFLINE_APT=1
fi
if [[ "${OFFLINE_PIP_VERIFY}" != "0" && "${OFFLINE_PIP_VERIFY}" != "1" ]]; then
  echo "ERROR: APEX_OFFLINE_PIP_VERIFY must be 0 or 1." >&2
  exit 2
fi

SDK_FREE=0
if [[ "${ROS_DISTRO_NAME}:${RUNTIME_ROLE}" == humble:base ]]; then
  SDK_FREE=1
else
  if [[ -n "${APEX_GENTO_SDK_DEB:-}" ]]; then
    if [[ ! -r "${APEX_GENTO_SDK_DEB}" ]]; then
      echo "ERROR: APEX_GENTO_SDK_DEB is unreadable: ${APEX_GENTO_SDK_DEB}" >&2
      exit 2
    fi
    SDK_DEB_VERSION="$(dpkg-deb -f "${APEX_GENTO_SDK_DEB}" Version)"
    if [[ "${SDK_DEB_VERSION}" != "${GENTO_SDK_BUILT_WITH}" ]]; then
      echo "ERROR: Gento SDK deb is ${SDK_DEB_VERSION}, expected build baseline ${GENTO_SDK_BUILT_WITH}" >&2
      exit 2
    fi
    dpkg-deb -x "${APEX_GENTO_SDK_DEB}" "${BUILD_CONTEXT}/runtime-rootfs"
  elif [[ -r /usr/local/lib/libGentoSDK.so ]]; then
    INSTALLED_SDK_VERSION="$(dpkg-query -W -f='${Version}' gento-sdk 2>/dev/null || true)"
    if [[ "${INSTALLED_SDK_VERSION}" != "${GENTO_SDK_BUILT_WITH}" ]]; then
      echo "ERROR: installed Gento SDK is ${INSTALLED_SDK_VERSION:-unknown}, expected build baseline ${GENTO_SDK_BUILT_WITH}; set APEX_GENTO_SDK_DEB" >&2
      exit 2
    fi
    install -d "${BUILD_CONTEXT}/runtime-rootfs/usr/local/lib"
    cp -aL /usr/local/lib/libGentoSDK.so \
      "${BUILD_CONTEXT}/runtime-rootfs/usr/local/lib/libGentoSDK.so"
    if [[ -x /usr/local/bin/gento-sdk-version ]]; then
      install -d "${BUILD_CONTEXT}/runtime-rootfs/usr/local/bin"
      cp -aL /usr/local/bin/gento-sdk-version \
        "${BUILD_CONTEXT}/runtime-rootfs/usr/local/bin/gento-sdk-version"
    fi
  else
    echo "ERROR: Gento SDK runtime not found; set APEX_GENTO_SDK_DEB." >&2
    exit 2
  fi
fi

# Camera-vendor staging (host OpenCV 4.8 / CUDA 12 SONAMEs, libgeaccam) is a
# camera-role concern.  The base Runtime must stay free of host GPU/Jetson
# files so it can run unchanged on Orin and Thor; a camera variant is a
# P2-B deliverable and must not be produced by the base build path.
if [[ "${RUNTIME_ROLE}" == camera ]]; then
  # Every camera payload lives in an explicit, declared staging directory
  # (never an accidental build-host path).  Orin camera builds may fall back
  # to the JetPack host layout of this dev machine; Thor camera builds must
  # have their vendor input staged explicitly (CUDA 13 SONAMEs do not exist
  # on the Orin builder), otherwise the build fails instead of guessing.
  CAMERA_VENDOR_DIR="${APEX_CAMERA_VENDOR_DIR:-}"
  if [[ -n "${CAMERA_VENDOR_DIR}" ]]; then
    [[ -d "${CAMERA_VENDOR_DIR}" ]] || {
      echo "ERROR: APEX_CAMERA_VENDOR_DIR is not a directory: ${CAMERA_VENDOR_DIR}" >&2
      exit 2
    }
    # Declared vendor input contract: each platform variant carries its own
    # manifest so the produced image is traceable to explicit inputs.
    [[ -r "${CAMERA_VENDOR_DIR}/camera-vendor-manifest.json" ]] || {
      echo "ERROR: ${CAMERA_VENDOR_DIR} is missing camera-vendor-manifest.json" >&2
      exit 2
    }
    python3 - "${CAMERA_VENDOR_DIR}/camera-vendor-manifest.json" \
      "${COMPUTE_PLATFORM}" "${L4T_FAMILY}" "${CUDA_MAJOR}" <<'PY'
import json
import sys

with open(sys.argv[1], encoding="utf-8") as stream:
    manifest = json.load(stream)
platform = sys.argv[2]
errors = []
if manifest.get("compute_platform") != platform:
    errors.append(
        f"compute_platform: {manifest.get('compute_platform')!r} != {platform!r}"
    )
if manifest.get("l4t_family") != sys.argv[3]:
    errors.append(
        f"l4t_family: {manifest.get('l4t_family')!r} != {sys.argv[3]!r}"
    )
if str(manifest.get("cuda_major")) != sys.argv[4]:
    errors.append(
        f"cuda_major: {manifest.get('cuda_major')!r} != {sys.argv[4]!r}"
    )
libraries = manifest.get("libraries")
if not isinstance(libraries, list) or not libraries:
    errors.append("libraries: must be a non-empty list of entries")
else:
    for index, entry in enumerate(libraries):
        if not isinstance(entry, dict) or not entry.get("soname"):
            errors.append(f"libraries[{index}]: missing soname")
            continue
        source = entry.get("source")
        if not source:
            errors.append(f"libraries[{index}]: missing source")
            continue
        if entry.get("provenance") in {None, "", "unknown"}:
            errors.append(f"libraries[{index}]: missing provenance")
    if errors:
        pass
if errors:
    raise SystemExit(
        "camera vendor manifest rejected: " + "; ".join(errors)
    )
print(
    f"camera vendor manifest accepted: platform={platform}, "
    f"{len(libraries)} declared libraries"
)
PY
    python3 - "${CAMERA_VENDOR_DIR}/camera-vendor-manifest.json" <<'PY' >"${BUILD_CONTEXT}/camera-vendor.files"
import json
import sys

with open(sys.argv[1], encoding="utf-8") as stream:
    manifest = json.load(stream)
for entry in manifest["libraries"]:
    print(entry["source"])
PY
    while IFS= read -r vendor_file; do
      [[ "${vendor_file}" = /* ]] || vendor_file="${CAMERA_VENDOR_DIR%/}/${vendor_file}"
      [[ -r "${vendor_file}" ]] || {
        echo "ERROR: declared camera vendor file is missing: ${vendor_file}" >&2
        exit 2
      }
      install -d "${BUILD_CONTEXT}/runtime-rootfs/usr/local/lib/apex-camera-vendor"
      install -m 0644 "${vendor_file}" \
        "${BUILD_CONTEXT}/runtime-rootfs/usr/local/lib/apex-camera-vendor/$(basename "${vendor_file}")"
    done <"${BUILD_CONTEXT}/camera-vendor.files"
    rm -f "${BUILD_CONTEXT}/camera-vendor.files"
    # Manifest itself travels inside the image for provenance inspection.
    install -d "${BUILD_CONTEXT}/runtime-rootfs/etc"
    install -m 0644 "${CAMERA_VENDOR_DIR}/camera-vendor-manifest.json" \
      "${BUILD_CONTEXT}/runtime-rootfs/etc/apex-camera-vendor-manifest.json"
  elif [[ "${ROS_DISTRO_NAME}:${COMPUTE_PLATFORM}" == "humble:orin" ]]; then
    # Declared Orin fallback: the JetPack host layout of the dev Orin builder
    # (the same staging path the P2-A camera branch verified).  The Humble/Orin
    # camera binaries are built against the real OpenCV 4.8 ABI and CUDA 12
    # runtime SONAMEs.  Do not alias Ubuntu OpenCV 4.5 files to the
    # incompatible .408 SONAME.
    command -v readelf >/dev/null || {
      echo "ERROR: readelf is required to validate Runtime library SONAMEs" >&2
      exit 2
    }
    stage_runtime_soname "${OPENCV_RUNTIME_DIR}/libopencv_core.so.408" \
      libopencv_core.so.408
    stage_runtime_soname "${OPENCV_RUNTIME_DIR}/libopencv_imgproc.so.408" \
      libopencv_imgproc.so.408
    stage_runtime_soname "${OPENCV_RUNTIME_DIR}/libopencv_imgcodecs.so.408" \
      libopencv_imgcodecs.so.408
    stage_runtime_soname "${CUDA_RUNTIME_DIR}/libcudart.so.12" libcudart.so.12
    stage_runtime_soname "${CUDA_RUNTIME_DIR}/libnppc.so.12" libnppc.so.12
    stage_runtime_soname "${CUDA_RUNTIME_DIR}/libnppicc.so.12" libnppicc.so.12

    # Vendor camera runtime is not an Apex build artifact. Bundle it when present;
    # NVIDIA driver/CUDA userspace remains supplied by the NVIDIA container runtime.
    if [[ -r /lib/libgeaccam.so.1 ]]; then
      # Ubuntu usrmerge exposes /lib as a symlink to /usr/lib. Docker COPY cannot
      # overlay a real source directory on that symlink, so stage the camera ABI in
      # its canonical merged-usr location.
      install -d "${BUILD_CONTEXT}/runtime-rootfs/usr/lib"
      cp -aL /lib/libgeaccam.so.1 \
        "${BUILD_CONTEXT}/runtime-rootfs/usr/lib/libgeaccam.so.1"
    fi
  else
    echo "ERROR: camera role on ${ROS_DISTRO_NAME}:${COMPUTE_PLATFORM} requires APEX_CAMERA_VENDOR_DIR with camera-vendor-manifest.json" >&2
    exit 2
  fi
fi

if ! docker_cmd image inspect "${BASE_IMAGE}" >/dev/null 2>&1; then
  if [[ -n "${APEX_ROS_BASE_IMAGE_TAR:-}" ]]; then
    docker_cmd load --input "${APEX_ROS_BASE_IMAGE_TAR}"
  else
    docker_cmd pull "${BASE_IMAGE}"
  fi
fi

if [[ "${REUSE_DEPENDENCY_BASE}" == 1 ]]; then
  [[ "${BASE_IMAGE}" != "${IMAGE}" ]] || {
    echo "ERROR: rebase source and output Runtime Image tags must differ" >&2
    exit 2
  }
  [[ "$(docker_cmd image inspect "${BASE_IMAGE}" --format '{{.Architecture}}')" == arm64 ]] || {
    echo "ERROR: dependency base is not arm64" >&2
    exit 2
  }
  [[ "$(docker_cmd image inspect "${BASE_IMAGE}" --format '{{index .Config.Labels "com.kernelmind.apex.runtime"}}')" == true ]] || {
    echo "ERROR: dependency base is not an Apex Runtime Image" >&2
    exit 2
  }
  python3 - \
    "$(docker_cmd image inspect "${BASE_IMAGE}" --format '{{json .Config.Labels}}')" \
    "${ROS_DISTRO_NAME}" "${COMPUTE_PLATFORM}" "${PYTHON_VERSION}" \
    "${RUNTIME_ABI}" "${GENTO_SDK_ABI}" "${SDK_FREE}" <<'PY'
import json
import sys

labels = json.loads(sys.argv[1])
# P2-A: the base Runtime is platform-independent; cuda-major/l4t-family are
# camera-role labels and are deliberately NOT required here.
expected = {
    "com.kernelmind.apex.ros-distro": sys.argv[2],
    "com.kernelmind.apex.python-version": sys.argv[4],
    "com.kernelmind.apex.runtime-abi": sys.argv[5],
}
errors = [
    f"{key}: base={labels.get(key)!r}, expected={value!r}"
    for key, value in expected.items()
    if labels.get(key) != value
]
supported = labels.get("com.kernelmind.apex.supported-platforms", "").split(",")
if sys.argv[3] not in supported:
    errors.append(f"supported platforms: base={supported!r}, required={sys.argv[3]!r}")
base_sdk_abi = labels.get("com.kernelmind.apex.gento-sdk-abi")
if not base_sdk_abi:
    legacy_sdk = labels.get("com.kernelmind.apex.gento-sdk-version", "")
    base_sdk_abi = ".".join(legacy_sdk.split(".")[:2])
if base_sdk_abi != sys.argv[6]:
    errors.append(f"Gento SDK ABI: base={base_sdk_abi!r}, expected={sys.argv[6]!r}")
if sys.argv[7] == '1' and labels.get('com.kernelmind.apex.gento-sdk-payload') != 'absent':
    errors.append('SDK-free Runtime cannot inherit a base containing SDK payload')
if errors:
    raise SystemExit("incompatible Runtime dependency base: " + "; ".join(errors))
PY
  docker_cmd run --rm --network "${APEX_DOCKER_RUN_NETWORK:-host}" \
    --entrypoint /bin/bash \
    --env "APEX_EXPECTED_ROS_DISTRO=${ROS_DISTRO_NAME}" \
    "${BASE_IMAGE}" -lc '
      set -e
      test ! -e /opt/kernelmind/apex/install/setup.bash
      test "${ROS_DISTRO}" = "${APEX_EXPECTED_ROS_DISTRO}"
      test -r "/opt/ros/${APEX_EXPECTED_ROS_DISTRO}/setup.bash"
      python3 - <<"PY"
import importlib.metadata as metadata
expected = {
    "fastapi": "0.139.2", "pydantic": "2.13.4",
    "pydantic-core": "2.46.4", "starlette": "1.6.0",
    "uvicorn": "0.49.0", "websockets": "15.0.1",
}
actual = {name: metadata.version(name) for name in expected}
assert actual == expected, actual
PY
      command -v dnsmasq >/dev/null
      command -v ip >/dev/null
      source "/opt/ros/${APEX_EXPECTED_ROS_DISTRO}/setup.bash"
      ros2 pkg prefix rmw_cyclonedds_cpp >/dev/null
      if [ "${APEX_EXPECTED_ROS_DISTRO}" = humble ]; then
        ros2 pkg prefix compressed_image_transport >/dev/null
      fi
      for element in appsrc appsink webrtcbin x264enc; do
        gst-inspect-1.0 "${element}" >/dev/null
      done
    '
fi

CAMERA_BUILD_ARGS=()
if [[ "${RUNTIME_ROLE}" == camera ]]; then
  CAMERA_BUILD_ARGS=(
    --build-arg "APEX_BASE_RUNTIME_IMAGE=${BASE_IMAGE}"
    --build-arg "APEX_L4T_FAMILY=${L4T_FAMILY}"
    --build-arg "APEX_CUDA_MAJOR=${CUDA_MAJOR}"
    --build-arg "APEX_OPENCV_ABI=${OPENCV_ABI:-none}"
    --build-arg "APEX_CUDA_RUNTIME_LIBRARIES=${CUDA_RUNTIME_LIBRARIES:-none}"
  )
fi

docker_cmd build \
  --progress plain \
  --network "${APEX_DOCKER_BUILD_NETWORK:-host}" \
  --build-arg "ROS_BASE_IMAGE=${BASE_IMAGE}" \
  --build-arg "APEX_PIP_INDEX_URL=${PIP_INDEX_URL}" \
  --build-arg "APEX_OFFLINE_APT=${OFFLINE_APT}" \
  --build-arg "APEX_OFFLINE_PIP_VERIFY=${OFFLINE_PIP_VERIFY}" \
  --build-arg "APEX_RUNTIME_VERSION=${RUNTIME_VERSION}" \
  --build-arg "APEX_RUNTIME_ABI=${RUNTIME_ABI}" \
  --build-arg "APEX_SUPPORTED_PLATFORMS=${SUPPORTED_PLATFORMS}" \
  --build-arg "APEX_GENTO_SDK_BUILT_WITH=${GENTO_SDK_BUILT_WITH}" \
  --build-arg "APEX_GENTO_SDK_ABI=${GENTO_SDK_ABI}" \
  --build-arg "APEX_GENTO_SDK_COMPATIBLE=${GENTO_SDK_COMPATIBLE}" \
  --build-arg "APEX_RUNTIME_PYTHON_VERSION=${PYTHON_VERSION}" \
  --build-arg "APEX_RUNTIME_ROLE=${RUNTIME_ROLE}" \
  --build-arg "APEX_ROS_DISTRO=${ROS_DISTRO_NAME}" \
  --build-arg "APEX_COMPUTE_PLATFORM=${COMPUTE_PLATFORM}" \
  "${CAMERA_BUILD_ARGS[@]}" \
  --tag "${IMAGE}" \
  "${BUILD_CONTEXT}"

if [[ "${ROS_DISTRO_NAME}:${RUNTIME_ROLE}" == humble:base ]]; then
  docker_cmd image inspect "${IMAGE}" | python3 "${SCRIPT_DIR}/verify_runtime_identity.py" \
    --version "${RUNTIME_VERSION}" --abi "${RUNTIME_ABI}"
fi

# Host networking keeps the smoke test working on Tegra kernels that lack the
# iptables 'raw' table, where Docker cannot set up bridge endpoints.
docker_cmd run --rm --network "${APEX_DOCKER_RUN_NETWORK:-host}" \
  --entrypoint /bin/bash \
  --env "APEX_EXPECTED_SDK_FREE=${SDK_FREE}" \
  --env "APEX_EXPECTED_RUNTIME_VERSION=${RUNTIME_VERSION}" \
  --env "APEX_EXPECTED_RUNTIME_ABI=${RUNTIME_ABI}" \
  --env "APEX_EXPECTED_PYTHON_VERSION=${PYTHON_VERSION}" \
  --env "APEX_EXPECTED_CAMERA_RUNTIME=$([[ "${RUNTIME_ROLE}" == camera && "${ROS_DISTRO_NAME}:${COMPUTE_PLATFORM}" == humble:orin ]] && printf 1 || printf 0)" \
  --env "APEX_EXPECTED_ROLE=${RUNTIME_ROLE}" \
  --env "APEX_EXPECTED_COMPUTE_PLATFORM=${COMPUTE_PLATFORM}" \
  --env "APEX_EXPECTED_L4T_FAMILY=${L4T_FAMILY:-}" \
  --env "APEX_EXPECTED_CUDA_MAJOR=${CUDA_MAJOR:-}" \
  "${IMAGE}" -lc \
  'set -e
   test ! -e /opt/kernelmind/apex/install/setup.bash
   test -r /etc/apex-runtime-manifest.json
   test "$(python3 -c '\''import sys; print(f"{sys.version_info.major}.{sys.version_info.minor}")'\'')" = "${APEX_EXPECTED_PYTHON_VERSION}"
   if [ "${APEX_EXPECTED_SDK_FREE}" = 1 ]; then
     test ! -e /usr/local/lib/libGentoSDK.so
     test ! -e /usr/local/include/gentosdk
     test ! -e /usr/local/bin/gento-sdk-version
     ! ldconfig -p | grep -q libGentoSDK
   else
     ldconfig -p | grep -q libGentoSDK
   fi
   # P2-B: role/platform identity must match the build contract in both the
   # Docker labels and the runtime manifest.
   python3 - <<PY
import json
labels_role = "${APEX_EXPECTED_ROLE}"
manifest = json.load(open("/etc/apex-runtime-manifest.json"))
assert manifest["runtime_role"] == labels_role, manifest["runtime_role"]
if labels_role == "base" and manifest["ros_distro"] == "humble":
    import os
    assert manifest["runtime_version"] == os.environ["APEX_RUNTIME_VERSION"] == "${APEX_EXPECTED_RUNTIME_VERSION}", manifest
    assert manifest["runtime_abi"] == os.environ["APEX_RUNTIME_ABI"] == "${APEX_EXPECTED_RUNTIME_ABI}", manifest
if labels_role == "camera":
    assert manifest["compute_platform"] == "${APEX_EXPECTED_COMPUTE_PLATFORM}", manifest
    assert manifest["l4t_family"] == "${APEX_EXPECTED_L4T_FAMILY}", manifest
    assert manifest["cuda_major"] == "${APEX_EXPECTED_CUDA_MAJOR}", manifest
PY
   if [ "${APEX_EXPECTED_CAMERA_RUNTIME}" = 1 ]; then
     for library in libopencv_core.so.408 libopencv_imgproc.so.408 libopencv_imgcodecs.so.408 libcudart.so.12 libnppc.so.12 libnppicc.so.12; do
       path="$(ldconfig -p | awk -v name="${library}" '\''$1 == name {print $NF; exit}'\'')"
       test -n "${path}"
       if ldd "${path}" | grep -q "not found"; then
         echo "ERROR: unresolved Runtime dependency for ${library}" >&2
         exit 1
       fi
     done
   fi
   for element in appsrc appsink webrtcbin x264enc; do
     gst-inspect-1.0 "${element}" >/dev/null
   done
   source /opt/ros/humble/setup.bash 2>/dev/null || source "/opt/ros/${ROS_DISTRO}/setup.bash"
   ros2 run image_transport list_transports'
docker_cmd image inspect "${IMAGE}" \
  --format 'Built {{.RepoTags}} arch={{.Architecture}} size={{.Size}}'

if [[ -n "${APEX_RUNTIME_IMAGE_TAR_OUT:-}" ]]; then
  docker_cmd save "${IMAGE}" >"${APEX_RUNTIME_IMAGE_TAR_OUT}"
  if [[ "${ROS_DISTRO_NAME}:${RUNTIME_ROLE}" == humble:base ]]; then
    python3 "${SCRIPT_DIR}/verify_runtime_identity.py" \
      --archive "${APEX_RUNTIME_IMAGE_TAR_OUT}" --version "${RUNTIME_VERSION}" --abi "${RUNTIME_ABI}"
  fi
  echo "Saved runtime image archive: ${APEX_RUNTIME_IMAGE_TAR_OUT}"
fi
