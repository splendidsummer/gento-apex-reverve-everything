from ament_index_python.packages import get_package_share_directory
from launch import LaunchDescription
from launch.actions import ExecuteProcess, RegisterEventHandler, EmitEvent
from launch.event_handlers import OnProcessExit
from launch.events import Shutdown
import os


def generate_launch_description():
    config = os.path.join(os.environ.get("APEX_TOOL_PARAMS_DIR") or os.path.join(get_package_share_directory("apex_tool"), "config"), "wuji2.yaml")
    driver = ExecuteProcess(
        cmd=["/opt/kernelmind/apex_tool/wuji2_venv/bin/python", "-m",
             "apex_tool.wuji2_driver", "--config", config],
        additional_env={"PYTHONNOUSERSITE": "1"}, output="screen")
    return LaunchDescription([
        RegisterEventHandler(OnProcessExit(target_action=driver, on_exit=[
            EmitEvent(event=Shutdown(reason="Wuji Hand 2 driver exited"))])),
        driver,
    ])
