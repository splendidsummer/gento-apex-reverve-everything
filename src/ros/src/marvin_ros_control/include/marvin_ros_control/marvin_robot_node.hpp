// Reconstruction of marvin_ros2_control/src/marvin_robot_node.cpp (Apex 1.1.7.4).
// See ros/README.md for evidence, binary addresses and confidence levels.
#pragma once

#include <array>
#include <atomic>
#include <memory>
#include <string>
#include <vector>

#include "marvin_msgs/msg/jointcmd_arm.hpp"
#include "marvin_msgs/msg/jointcmd_body.hpp"
#include "marvin_msgs/msg/jointcmd_head.hpp"
#include "marvin_msgs/msg/jointfeedback.hpp"
#include "marvin_msgs/msg/joint_temperatures.hpp"
#include "marvin_msgs/msg/robot_info.hpp"
#include "marvin_msgs/srv/get_robot_faults.hpp"
#include "marvin_msgs/srv/int.hpp"
#include "marvin_ros_control/marvin_robot.hpp"
#include "rclcpp/rclcpp.hpp"
#include "sensor_msgs/msg/imu.hpp"
#include "sensor_msgs/msg/joint_state.hpp"
#include "std_msgs/msg/int16_multi_array.hpp"
#include "std_srvs/srv/trigger.hpp"

class MarvinRobotNode : public rclcpp::Node
{
public:
  MarvinRobotNode();
  ~MarvinRobotNode() override;

  // Present in the binary but never called (servos are NOT switched off on exit).
  void Shutdown();

private:
  void timer_ctrl_callback();
  void ReadRobotState();
  bool sync_command_targets_to_feedback();

  void PublishBaseImu(const BaseImuData & imu, const rclcpp::Time & stamp);
  void PublishCmdPositions();
  void PublishControllerCmdPositions();
  void PublishJointTemperatures();
  void publish_robot_info();

  bool is_stale(const builtin_interfaces::msg::Time & stamp);
  void joint_cmd_A_callback(const marvin_msgs::msg::JointcmdArm::SharedPtr msg);
  void joint_cmd_B_callback(const marvin_msgs::msg::JointcmdArm::SharedPtr msg);
  void joint_cmd_body_callback(const marvin_msgs::msg::JointcmdBody::SharedPtr msg);
  void joint_cmd_head_callback(const marvin_msgs::msg::JointcmdHead::SharedPtr msg);

  void set_mode_callback(
    const std::shared_ptr<marvin_msgs::srv::Int::Request> request,
    std::shared_ptr<marvin_msgs::srv::Int::Response> response);
  void clearfault_callback(
    const std::shared_ptr<std_srvs::srv::Trigger::Request> request,
    std::shared_ptr<std_srvs::srv::Trigger::Response> response);
  void get_faults_callback(
    const std::shared_ptr<marvin_msgs::srv::GetRobotFaults::Request> request,
    std::shared_ptr<marvin_msgs::srv::GetRobotFaults::Response> response);
  void set_ready_callback(
    const std::shared_ptr<std_srvs::srv::Trigger::Request> request,
    std::shared_ptr<std_srvs::srv::Trigger::Response> response);

  static std::string format_version(int version);

  // Joint names (parameters).
  std::vector<std::string> left_joint_names_;
  std::vector<std::string> right_joint_names_;
  std::vector<std::string> head_joint_names_;
  std::vector<std::string> body_joint_names_;
  std::vector<std::string> lift_joint_names_;
  // Order: left(7), right(7), lift, body, head.
  std::vector<std::string> all_joint_names_;

  std::unique_ptr<MarvinRobot> robot_;

  rclcpp::TimerBase::SharedPtr ctrl_timer_;
  rclcpp::TimerBase::SharedPtr robot_info_timer_;
  rclcpp::TimerBase::SharedPtr temperature_timer_;

  rclcpp::Publisher<sensor_msgs::msg::JointState>::SharedPtr joint_state_pub_;
  rclcpp::Publisher<marvin_msgs::msg::Jointfeedback>::SharedPtr joint_feedback_pub_;
  rclcpp::Publisher<sensor_msgs::msg::Imu>::SharedPtr imu_pub_;
  rclcpp::Publisher<marvin_msgs::msg::JointTemperatures>::SharedPtr joint_temperature_pub_;
  rclcpp::Publisher<marvin_msgs::msg::JointcmdArm>::SharedPtr controller_cmd_pos_A_pub_;
  rclcpp::Publisher<marvin_msgs::msg::JointcmdArm>::SharedPtr controller_cmd_pos_B_pub_;
  rclcpp::Publisher<marvin_msgs::msg::JointcmdArm>::SharedPtr cmd_pos_A_pub_;
  rclcpp::Publisher<marvin_msgs::msg::JointcmdArm>::SharedPtr cmd_pos_B_pub_;
  rclcpp::Publisher<marvin_msgs::msg::JointcmdBody>::SharedPtr cmd_pos_body_pub_;
  rclcpp::Publisher<marvin_msgs::msg::JointcmdHead>::SharedPtr cmd_pos_head_pub_;
  rclcpp::Publisher<std_msgs::msg::Int16MultiArray>::SharedPtr robot_state_pub_;
  rclcpp::Publisher<std_msgs::msg::Int16MultiArray>::SharedPtr robot_cmd_state_pub_;
  rclcpp::Publisher<marvin_msgs::msg::RobotInfo>::SharedPtr robot_info_pub_;

  rclcpp::Subscription<marvin_msgs::msg::JointcmdArm>::SharedPtr joint_cmd_A_sub_;
  rclcpp::Subscription<marvin_msgs::msg::JointcmdArm>::SharedPtr joint_cmd_B_sub_;
  rclcpp::Subscription<marvin_msgs::msg::JointcmdBody>::SharedPtr joint_cmd_body_sub_;
  rclcpp::Subscription<marvin_msgs::msg::JointcmdHead>::SharedPtr joint_cmd_head_sub_;

  rclcpp::Service<marvin_msgs::srv::Int>::SharedPtr set_mode_srv_;
  rclcpp::Service<std_srvs::srv::Trigger>::SharedPtr clear_fault_srv_;
  rclcpp::Service<marvin_msgs::srv::GetRobotFaults>::SharedPtr get_faults_srv_;
  rclcpp::Service<std_srvs::srv::Trigger>::SharedPtr set_ready_srv_;

  // Command targets (rad / m) sent by PosCmd every control tick when ready && mode_ok.
  std::array<double, 7> cmd_A_{};
  std::array<double, 7> cmd_B_{};
  std::array<double, 3> cmd_head_{};
  std::vector<double> cmd_body_;
  std::vector<double> cmd_lift_;

  std::vector<long> arm_supported_modes_;
  std::vector<long> body_supported_modes_;
  std::vector<long> lift_supported_modes_;

  bool ready_ = false;
  bool mode_ok_ = false;
  bool arm_active_ = true;
  bool head_active_ = true;
  bool body_active_ = false;
  bool lift_active_ = false;
  int cycle_counter_ = 0;

  bool tool_channel_open_ = false;  // never set true in 1.1.7.4
  bool publish_cmd_pos_debug_ = false;
  bool check_cmd_timestamp_ = true;

  std::string robot_type_;
  int sdk_version_ = -1;
  std::string sdk_version_text_;
  int controller_version_ = -1;
  std::string controller_version_text_;

  std::atomic<bool> mode_switch_done_{false};  // written by set_mode, never read
};
