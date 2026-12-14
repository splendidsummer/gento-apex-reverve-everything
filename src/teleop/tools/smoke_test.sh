#!/bin/bash
# Closed-loop smoke test on x86: stub-SDK robot node + full teleop stack + UDP mock.
# Usage: teleop/tools/smoke_test.sh [model] [install_base]   (defaults luna_v3_680, /tmp/tws/install)

# tools/ -> teleop/ -> src/ -> repo root. Walk up so this still works if the
# script is reached through the teleop symlink at the repo root.
ROOT=$(cd "$(dirname "$0")" && pwd)
while [ ! -d "$ROOT/packages/kernelmind/apex/releases/1.1.7.4/install/marvin_description" ] && [ "$ROOT" != / ]; do
  ROOT=$(dirname "$ROOT")
done
MODEL=${1:-luna_v3_680}
INSTALL=${2:-/tmp/tws/install}
L=${SMOKE_LOG_DIR:-/tmp/teleop_smoke}
cd "$ROOT"
export PATH=/usr/bin:/bin
unset GENTO_STUB_FAIL_RT GENTO_STUB_FAIL_MODE GENTO_STUB_FAIL_POSCMD
unset AMENT_PREFIX_PATH CMAKE_PREFIX_PATH COLCON_PREFIX_PATH LD_LIBRARY_PATH PYTHONPATH CONDA_PREFIX
source /opt/ros/humble/setup.bash
source "$INSTALL/setup.bash"
export AMENT_PREFIX_PATH=$AMENT_PREFIX_PATH:$ROOT/packages/kernelmind/apex/releases/1.1.7.4/install/marvin_description
export ROS_DOMAIN_ID=${ROS_DOMAIN_ID:-78} APEX_ROS_NAMESPACE=tj
rm -rf "$L"; mkdir -p "$L"

STACK_RE="$INSTALL/.*(qp_controller|ik_request_mux|joint_cmd_mux|controller_udp|teleop_manager_v2|marvin_robot_node|teleop_udp_mock)"
wait_stack_gone() {
  for _ in $(seq 30); do
    pgrep -f "$STACK_RE" > /dev/null || return 0
    sleep 1
  done
  return 1
}
# A previous run that is still shutting down shares the domain and namespace and
# corrupts this one (duplicate go_home, competing TCP headsets).
if ! wait_stack_gone; then
  echo "previous teleop stack still running:"; pgrep -af "$STACK_RE"; exit 1
fi

timeout 130 ros2 launch marvin_ros_control bringup_control_gento_${MODEL}.launch.py use_rviz:=false > "$L/robot.log" 2>&1 &
sleep 4
timeout 125 ros2 launch marvin_teleop teleop_${MODEL}.launch.py use_rviz:=false > "$L/stack.log" 2>&1 &
sleep 6
timeout 10 ros2 service call /tj/control/set_ready std_srvs/srv/Trigger > /dev/null
timeout 10 ros2 service call /tj/control/set_mode marvin_msgs/srv/Int "{data: 1}" > /dev/null
sleep 2
# enable_motion:=false — the mock's +0.5 m x sweep pushes the hands out of reach.
timeout 70 ros2 launch marvin_teleop teleop_udp_mock.launch.py enable_motion:=false > "$L/mock.log" 2>&1 &
sleep 10

echo "== nodes"; ros2 node list
for t in control/ik_request/vr control/ik_request info/vr_connected; do
  echo "== hz $t"; timeout 4 ros2 topic hz /tj/$t 2>&1 | grep average | tail -1
done
echo "== go_home"; timeout 20 ros2 service call /tj/control/go_home std_srvs/srv/Trigger | grep -o 'success=[A-Za-z]*'
sleep 6
echo "== hz control/joint_cmd_A after home"; timeout 4 ros2 topic hz /tj/control/joint_cmd_A 2>&1 | grep average | tail -1
echo "== eef_left at home"; timeout 4 ros2 topic echo --once /tj/info/eef_left 2>&1 | grep -A3 position

# go_home demands a fresh disarm/re-arm: drop the headset, then reconnect.
pkill -INT -f teleop_udp_mock; sleep 4
timeout 40 ros2 launch marvin_teleop teleop_udp_mock.launch.py enable_motion:=false > "$L/mock2.log" 2>&1 &
sleep 8
echo "== eef_left after re-arm"; timeout 4 ros2 topic echo --once /tj/info/eef_left 2>&1 | grep -A3 position
echo "== hz control/qp_controller/joint_cmd_A after re-arm"; timeout 4 ros2 topic hz /tj/control/qp_controller/joint_cmd_A 2>&1 | grep average | tail -1
echo "== joint_cmd_body after re-arm"; timeout 4 ros2 topic echo --once --flow-style /tj/control/joint_cmd_body 2>&1 | grep -E 'data|position' | head -3
echo "== key log lines"
grep -h -E 'hooked|released|takeover|timed out|completed|FATAL|has died' "$L/stack.log" | cut -c1-160
echo "== robot command clamps: $(grep -c 'Clamping' "$L/robot.log")"
grep -h 'Clamping' "$L/robot.log" | sort -u -t']' -k4 | cut -c1-160 | head -5
pkill -INT -f 'ros2 launch'
wait_stack_gone || pkill -KILL -f "$STACK_RE"
