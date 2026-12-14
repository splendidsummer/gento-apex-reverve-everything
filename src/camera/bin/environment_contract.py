"""Platform identity shared by build-time and deployment-time image checks."""
import re

EXPECTED = {"orin": ("orin", "humble", "12", "36"), "n1100": ("thor", "jazzy", "13", "38.4")}


def verify_environment(info, platform):
    expected = EXPECTED[platform]
    labels = info.get("Config", {}).get("Labels") or {}
    if info.get("Architecture") != "arm64" or labels.get("com.kernelmind.apex.role") != "camera":
        raise ValueError("Not an arm64 Camera environment image")
    for key, value in zip(("compute-platform", "ros-distro", "cuda-major", "l4t-family"), expected):
        actual = str(labels.get("com.kernelmind.apex." + key, ""))
        if actual != value and not (key == "l4t-family" and value == "36" and actual.startswith("36.")):
            raise ValueError(f"Camera environment {key}: {actual!r}, expected {value!r}")
    return expected


def verify_rosbag2_release(runtime_version, build_version):
    """Retain the upstream/Debian release check across ROS buildfarm rebuilds.

    ROS binary rebuilds append .YYYYMMDD.HHMMSS to an otherwise unchanged
    release. Actual component loading remains required to check ELF symbols.
    """
    def release(version):
        return re.sub(r'\.\d{8}\.\d{6}$', '', version.strip())
    if release(runtime_version) != release(build_version):
        raise ValueError('Runtime rosbag2 release differs from Camera Deb build environment: '
                         +runtime_version+' != '+build_version)
