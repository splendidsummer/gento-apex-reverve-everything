cmake_minimum_required(VERSION 3.8)
project(marvin_msgs)

find_package(ament_cmake REQUIRED)
find_package(rosidl_default_generators REQUIRED)
find_package(std_msgs REQUIRED)
find_package(geometry_msgs REQUIRED)
find_package(sensor_msgs REQUIRED)

rosidl_generate_interfaces(${PROJECT_NAME}
  "msg/Collimarker.msg"
  "msg/IKRequest.msg"
  "msg/IKResult.msg"
  "msg/Jointcmd.msg"
  "msg/JointcmdArm.msg"
  "msg/JointcmdBody.msg"
  "msg/JointcmdHead.msg"
  "msg/JointcmdLift.msg"
  "msg/Jointfeedback.msg"
  "msg/JointTemperatures.msg"
  "msg/RobotFault.msg"
  "msg/RobotInfo.msg"
  "msg/VrBody.msg"
  "msg/VrController.msg"
  "srv/GentoReplay.srv"
  "srv/GetRobotFaults.srv"
  "srv/Int.srv"
  "srv/JsonCommand.srv"
  "srv/MotorErrCode.srv"
  "srv/MoveJ.srv"
  "srv/Velratio.srv"
  "srv/VideoCapture.srv"
  DEPENDENCIES std_msgs geometry_msgs sensor_msgs
)

ament_export_dependencies(rosidl_default_runtime)
ament_package()
