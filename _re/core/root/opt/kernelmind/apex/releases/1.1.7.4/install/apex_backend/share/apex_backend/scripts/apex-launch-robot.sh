#!/usr/bin/env bash
# ExecStart entrypoint for apex-robot.service. robot_service.launch.py keeps
# robot bringup and the five-minute rolling MCAP recorder in the same launch
# process so systemd starts and stops them together.

if [[ "${APEX_CONTAINER_ENV_LOADED:-0}" != "1" ]]; then
  source /etc/apex/apex_ros_env.sh
fi

platform="${APEX_ROBOT_PLATFORM:-gento}"
case "${platform}" in
  gento)
    robot_model="${APEX_ROBOT_MODEL:-Gento_luna_v2}"
    case "${robot_model,,}" in
      luna|luna_v2|gento_luna_v2) robot_model="Gento_luna_v2" ;;
      luna_v3_615|luna_v3|lunav3|lunav3615|gento_luna_v3_615) robot_model="Gento_luna_v3_615" ;;
      luna_v3_680|lunav3680|luna680|gento_luna_v3_680) robot_model="Gento_luna_v3_680" ;;
      luna_v3_750|lunav3750|luna750|gento_luna_v3_750) robot_model="Gento_luna_v3_750" ;;
      sky|skye|skye_v1|gento_skye_v1) robot_model="Gento_skye_v1" ;;
      skye_v2_920|skyev2|skye_v2|skye920|gento_skye_v2|gento_skye_v2_920) robot_model="Gento_skye_v2_920" ;;
    esac
    case "${robot_model}" in
      Gento_luna_v2|Gento_luna_v3_615|Gento_luna_v3_680|Gento_luna_v3_750|Gento_skye_v1|Gento_skye_v2_920) ;;
      *)
        echo "Unsupported Gento APEX_ROBOT_MODEL=${robot_model}; expected Gento_luna_v2, Gento_luna_v3_615, Gento_luna_v3_680, Gento_luna_v3_750, Gento_skye_v1 or Gento_skye_v2_920" >&2
        exit 2
        ;;
    esac
    ;;
  pro)
    robot_model="${APEX_ROBOT_MODEL:-pro_m6s_696_new}"
    case "${robot_model}" in
      pro_*_*) ;;
      *)
        echo "Unsupported Pro APEX_ROBOT_MODEL=${robot_model}; expected pro_arm_base, e.g. pro_m6s_696_new" >&2
        exit 2
        ;;
    esac
    ;;
  *)
    echo "Unsupported APEX_ROBOT_PLATFORM=${platform}; valid values: gento, pro" >&2
    exit 2
    ;;
esac

exec ros2 launch apex_backend robot_service.launch.py \
  robot_platform:="${platform}" \
  robot_model:="${robot_model}" \
  apex_ros_namespace:="${APEX_ROS_NAMESPACE:-tj}" \
  use_rviz:="${APEX_USE_RVIZ:-false}"
