from apex_backend.tool_context import tool_glove_mode
import os

from apex_backend.config_models import normalize_gento_model

from ament_index_python.packages import get_package_share_directory
from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument, IncludeLaunchDescription, OpaqueFunction
from launch.launch_description_sources import PythonLaunchDescriptionSource
from launch.substitutions import LaunchConfiguration
from launch_ros.actions import Node


GENTO_TELEOP_LAUNCH_BY_MODEL = {
    "Gento_luna_v2": "teleop_luna_v2.launch.py",
    "Gento_luna_v3_615": "teleop_luna_v3_615.launch.py",
    "Gento_luna_v3_680": "teleop_luna_v3_680.launch.py",
    "Gento_luna_v3_750": "teleop_luna_v3_750.launch.py",
    "Gento_skye_v1": "teleop_skye_v1.launch.py",
    "Gento_skye_v2_920": "teleop_skye_v2_920.launch.py",
}



def _launch_file(package_name, *parts):
    return os.path.join(get_package_share_directory(package_name), "launch", *parts)


def _record_storage_path():
    # Mirror ApexStateNode._bag_directory so the recorder writes where the
    # backend's /api/v1/replay/bags scan reads.
    storage_root = os.environ.get("BAG_STORAGE_ROOT", "").strip()
    if not storage_root or not os.path.isabs(storage_root):
        raise RuntimeError("BAG_STORAGE_ROOT must be the host-resolved effective recording root")
    return os.path.join(storage_root, "recorded_bags")


def _recording_config():
    # recording_playback.yaml holds both the data_bag_recorder and playback_node
    # parameter sections. Optional: recorder/playback fall back to code defaults.
    path = os.path.join(
        get_package_share_directory("recording_playback_nodes_py"),
        "config",
        "recording_playback.yaml",
    )
    return path if os.path.exists(path) else None


def _generated_recording_config():
    path = os.environ.get("APEX_RECORDING_CONFIG_FILE", "").strip()
    return path if path and os.path.exists(path) else None


def _data_bag_recorder_node():
    # data_bag_recorder owns the recorder/control service the backend calls for
    # /api/v1/record/* and /api/v1/storage/*.
    parameters = []
    recording_config = _recording_config()
    if recording_config is not None:
        parameters.append(recording_config)
    generated_config = _generated_recording_config()
    if generated_config is not None:
        parameters.append(generated_config)
    parameters.append({"record_bags_storage_dir": _record_storage_path()})
    return Node(
        package="recording_playback_nodes_py",
        executable="data_bag_recorder",
        name="data_bag_recorder",
        parameters=parameters,
        output="screen",
    )


def _playback_node():
    # playback_node (rd_playback_node) owns playback/control, used by the backend
    # /api/v1/replay/*. Kept here next to the recorder so recording and replay are
    # launched together from the backend, not from marvin_teleop.
    parameters = []
    recording_config = _recording_config()
    if recording_config is not None:
        parameters.append(recording_config)
    return Node(
        package="recording_playback_nodes_py",
        executable="rd_playback_node",
        name="playback_node",
        parameters=parameters,
        output="screen",
    )


def _gento_actions(model, use_rviz, ros_namespace):
    teleop_launch = GENTO_TELEOP_LAUNCH_BY_MODEL.get(model)
    if teleop_launch is None:
        valid_models = ", ".join(sorted(GENTO_TELEOP_LAUNCH_BY_MODEL))
        raise RuntimeError(f"Unsupported Gento robot_model '{model}'. Valid values: {valid_models}")

    return [
        IncludeLaunchDescription(
            PythonLaunchDescriptionSource(_launch_file("marvin_teleop", teleop_launch)),
            launch_arguments={
                "use_rviz": use_rviz,
                "glove_mode": LaunchConfiguration("glove_mode"),
                "apex_ros_namespace": ros_namespace,
            }.items(),
        ),
        IncludeLaunchDescription(
            PythonLaunchDescriptionSource(_launch_file("gento_replay", "gento_replay.launch.py")),
        ),
        IncludeLaunchDescription(
            PythonLaunchDescriptionSource(
                _launch_file("lingho_base_control", "base_teleop.launch.py")
            ),
        ),
    ]


def _pro_actions(use_rviz, ros_namespace):
    # Recording (data_bag_recorder) and replay (playback_node) are both launched
    # here so they live with the backend; teleop_byconfig.launch.py only brings up
    # the teleop stack now.
    launch_arguments = {
        "glove_mode": LaunchConfiguration("glove_mode"),
        "use_rviz": use_rviz,
        "apex_ros_namespace": ros_namespace,
    }
    return [
        IncludeLaunchDescription(
            PythonLaunchDescriptionSource(_launch_file("marvin_teleop", "teleop_byconfig.launch.py")),
            launch_arguments=launch_arguments.items(),
        ),
        # The launch_ros `ros_namespace` context is inherited automatically.
        _data_bag_recorder_node(),
        _playback_node(),
    ]


def _default_glove_mode():
    return "true" if tool_glove_mode() else "false"


def _launch_setup(context, *args, **kwargs):
    platform = LaunchConfiguration("robot_platform").perform(context).strip().lower()
    model = LaunchConfiguration("robot_model").perform(context).strip().lower()
    model = normalize_gento_model(model)
    use_rviz = LaunchConfiguration("use_rviz")
    ros_namespace = LaunchConfiguration("apex_ros_namespace")

    if platform == "gento":
        return _gento_actions(model, use_rviz, ros_namespace)
    if platform == "pro":
        return _pro_actions(use_rviz, ros_namespace)

    raise RuntimeError("Unsupported robot_platform '{}'. Valid values: gento, pro".format(platform))


def generate_launch_description():
    default_platform = os.environ.get("APEX_ROBOT_PLATFORM", "gento").strip().lower() or "gento"
    model_default = "Gento_luna_v2" if default_platform == "gento" else "pro_m6s_696_new"
    default_model = os.environ.get("APEX_ROBOT_MODEL", model_default).strip().lower() or model_default

    if default_platform == "gento":
        default_model = normalize_gento_model(default_model)

    return LaunchDescription(
        [
            DeclareLaunchArgument(
                "robot_platform",
                default_value=default_platform,
                description="Backend launch platform: gento or pro.",
            ),
            DeclareLaunchArgument(
                "robot_model",
                default_value=default_model,
                description="Robot model, for example Gento_luna_v3_615, Gento_skye_v2_920, or pro_m6s_696_new.",
            ),
            DeclareLaunchArgument("glove_mode", default_value=_default_glove_mode()),
            DeclareLaunchArgument(
                "apex_ros_namespace",
                default_value=os.environ.get("APEX_ROS_NAMESPACE", "tj").strip().strip("/"),
                description="ROS namespace for the Apex control graph",
            ),
            DeclareLaunchArgument(
                "use_rviz",
                default_value=os.environ.get("APEX_USE_RVIZ", "false"),
                description="Whether to start visualization nodes that require a display.",
            ),
            OpaqueFunction(function=_launch_setup),
        ]
    )
