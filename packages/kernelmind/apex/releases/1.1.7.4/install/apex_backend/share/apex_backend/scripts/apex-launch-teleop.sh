#!/usr/bin/env bash
# ExecStart entrypoint for apex-teleop.service: resolve the robot model from
# /etc/apex/apex.env, then launch teleop_replay (which itself re-derives
# base_model/arm_model for the pro byconfig launch chain).

if [[ "${APEX_CONTAINER_ENV_LOADED:-0}" != "1" ]]; then
  source /etc/apex/apex_ros_env.sh
fi

platform="${APEX_ROBOT_PLATFORM:-gento}"
case "${platform}" in
  gento)
    APEX_ROBOT_MODEL="${APEX_ROBOT_MODEL:-Gento_luna_v2}"
    case "${APEX_ROBOT_MODEL,,}" in
      luna|luna_v2|gento_luna_v2) APEX_ROBOT_MODEL="Gento_luna_v2" ;;
      luna_v3_615|luna_v3|lunav3|lunav3615|gento_luna_v3_615) APEX_ROBOT_MODEL="Gento_luna_v3_615" ;;
      luna_v3_680|lunav3680|luna680|gento_luna_v3_680) APEX_ROBOT_MODEL="Gento_luna_v3_680" ;;
      luna_v3_750|lunav3750|luna750|gento_luna_v3_750) APEX_ROBOT_MODEL="Gento_luna_v3_750" ;;
      sky|skye|skye_v1|gento_skye_v1) APEX_ROBOT_MODEL="Gento_skye_v1" ;;
      skye_v2_920|skyev2|skye_v2|skye920|gento_skye_v2|gento_skye_v2_920) APEX_ROBOT_MODEL="Gento_skye_v2_920" ;;
    esac
    ;;
  pro)
    APEX_ROBOT_MODEL="${APEX_ROBOT_MODEL:-pro_m6s_696_new}"
    case "${APEX_ROBOT_MODEL}" in
      pro_*_*) ;;
      *)
        echo "Unsupported APEX_ROBOT_MODEL=${APEX_ROBOT_MODEL}; expected pro_arm_base, e.g. pro_m6s_696_new" >&2
        exit 2
        ;;
    esac
    ;;
  *)
    echo "Unsupported APEX_ROBOT_PLATFORM=${platform}; valid values: gento, pro" >&2
    exit 2
    ;;
esac

# Read only the applied capability contract; Tool owns driver-specific choices.
APEX_GLOVE_MODE="$(python3 - <<'PYTHON'
from apex_backend.tool_context import tool_glove_mode
print('true' if tool_glove_mode() else 'false')
PYTHON
)" || exit 78
export APEX_GLOVE_MODE

# Namespace comes from APEX_ROS_NAMESPACE in the environment (apex.env); do NOT
# pass ros_namespace:= — that key is reserved by launch_ros and setting it here
# double-applies the namespace (/tj/tj).
exec ros2 launch apex_backend teleop_replay.launch.py \
  robot_platform:="${platform}" \
  robot_model:="${APEX_ROBOT_MODEL}" \
  glove_mode:="${APEX_GLOVE_MODE}" \
  use_rviz:="${APEX_USE_RVIZ:-false}"
