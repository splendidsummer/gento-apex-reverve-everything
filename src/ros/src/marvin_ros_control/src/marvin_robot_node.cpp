// Reconstruction of marvin_ros2_control/src/marvin_robot_node.cpp (Apex 1.1.7.4).
// See ros/README.md for evidence, binary addresses and confidence levels.
#include "marvin_ros_control/marvin_robot_node.hpp"

#include <unistd.h>

#include <algorithm>
#include <chrono>
#include <cstdio>
#include <iostream>
#include <sstream>
#include <stdexcept>

using namespace std::chrono_literals;

namespace
{
bool contains(const std::vector<long> & values, int value)
{
  return std::find(values.begin(), values.end(), static_cast<long>(value)) != values.end();
}

std::string join_ints(const int * values, int n)
{
  std::ostringstream oss;
  for (int i = 0; i < n; ++i) {
    if (i > 0) {
      oss << ",";
    }
    oss << values[i];
  }
  return oss.str();
}

rclcpp::QoS command_qos()
{
  return rclcpp::QoS(rclcpp::KeepLast(1)).best_effort().durability_volatile();
}
}  // namespace

std::string MarvinRobotNode::format_version(int version)
{
  if (version < 0) {
    return "error:" + std::to_string(-version);
  }
  char buf[32];
  std::snprintf(
    buf, sizeof(buf), "%d.%d.%d", (version >> 16) & 0xff, (version >> 8) & 0xff, version & 0xff);
  return buf;
}

MarvinRobotNode::MarvinRobotNode()
: rclcpp::Node("marvin_robot_node")
{
  // ---- Joint names ---------------------------------------------------------
  left_joint_names_ = declare_parameter<std::vector<std::string>>(
    "left_joints", std::vector<std::string>{});
  right_joint_names_ = declare_parameter<std::vector<std::string>>(
    "right_joints", std::vector<std::string>{});
  head_joint_names_ = declare_parameter<std::vector<std::string>>(
    "head_joints", std::vector<std::string>{});
  body_joint_names_ = declare_parameter<std::vector<std::string>>(
    "body_joints", std::vector<std::string>{});
  lift_joint_names_ = declare_parameter<std::vector<std::string>>(
    "lift_joints", std::vector<std::string>{});

  arm_active_ = !left_joint_names_.empty() || !right_joint_names_.empty();
  head_active_ = !head_joint_names_.empty();
  body_active_ = !body_joint_names_.empty();
  lift_active_ = !lift_joint_names_.empty();

  if (left_joint_names_.size() != 7 || right_joint_names_.size() != 7) {
    throw std::runtime_error("left_joints and right_joints must each contain 7 joints.");
  }
  if (head_joint_names_.size() > 3) {
    throw std::runtime_error("head_joints supports at most 3 joints.");
  }
  if (lift_joint_names_.size() > 2) {
    throw std::runtime_error("lift_joints supports at most 2 joints.");
  }
  if (body_joint_names_.size() > 6) {
    throw std::runtime_error("body_joints supports at most 6 joints.");
  }
  if (lift_joint_names_.size() + body_joint_names_.size() > 6) {
    throw std::runtime_error("lift_joints + body_joints exceeds JointcmdBody positions size.");
  }

  std::cout << "Arm active: " << arm_active_ << std::endl;
  std::cout << "Head active: " << head_active_ << std::endl;
  std::cout << "Body active: " << body_active_ << std::endl;
  std::cout << "Lift active: " << lift_active_ << std::endl;
  std::cout << "Joint names loading" << std::endl;

  all_joint_names_.insert(
    all_joint_names_.end(), left_joint_names_.begin(), left_joint_names_.end());
  all_joint_names_.insert(
    all_joint_names_.end(), right_joint_names_.begin(), right_joint_names_.end());
  all_joint_names_.insert(
    all_joint_names_.end(), lift_joint_names_.begin(), lift_joint_names_.end());
  all_joint_names_.insert(
    all_joint_names_.end(), body_joint_names_.begin(), body_joint_names_.end());
  all_joint_names_.insert(
    all_joint_names_.end(), head_joint_names_.begin(), head_joint_names_.end());
  std::cout << "Joint names loaded from parameters:" << std::endl;

  cmd_body_.assign(body_joint_names_.size(), 0.0);
  cmd_lift_.assign(lift_joint_names_.size(), 0.0);

  // ---- PD / connection parameters -----------------------------------------
  declare_parameter<std::vector<double>>(
    "left_pd.k", std::vector<double>{2.0, 2.0, 2.0, 1.6, 1.0, 1.0, 1.0});
  declare_parameter<std::vector<double>>(
    "left_pd.d", std::vector<double>{0.6, 0.6, 0.6, 0.4, 0.2, 0.2, 0.2});
  declare_parameter<std::vector<double>>(
    "right_pd.k", std::vector<double>{2.0, 2.0, 2.0, 1.6, 1.0, 1.0, 1.0});
  declare_parameter<std::vector<double>>(
    "right_pd.d", std::vector<double>{0.6, 0.6, 0.6, 0.4, 0.2, 0.2, 0.2});
  declare_parameter<std::vector<double>>(
    "body_pd.k", std::vector<double>{12.0, 12.0, 12.0, 8.0, 6.0, 4.0});
  declare_parameter<std::vector<double>>(
    "body_pd.d", std::vector<double>{4.0, 4.0, 4.0, 3.0, 2.0, 1.0});
  declare_parameter<std::string>("robot_ip", "192.168.1.190");
  // No default: both must come from the yaml, otherwise rclcpp throws on get_parameter.
  declare_parameter("left_tool", rclcpp::ParameterType::PARAMETER_DOUBLE_ARRAY);
  declare_parameter("right_tool", rclcpp::ParameterType::PARAMETER_DOUBLE_ARRAY);
  declare_parameter<int>("speed_ratio", 50);
  declare_parameter<int>("accel_ratio", 50);
  declare_parameter<int>("pd_cmd_cycle_time_ms", 10);
  declare_parameter<std::string>("robot_type", "unknown");
  declare_parameter<std::string>("robot_info_topic", "info/robot_info");
  declare_parameter<double>("robot_info_publish_period_s", 5.0);
  declare_parameter<bool>("publish_cmd_pos_debug", false);
  declare_parameter<bool>("check_cmd_timestamp", true);
  declare_parameter<std::vector<long>>("mode1_targets", std::vector<long>{1, 1, 1, 1});
  declare_parameter<std::vector<long>>("mode3_targets", std::vector<long>{3, 1, 1, 1});
  declare_parameter<std::vector<long>>("arm_supported_control_modes", std::vector<long>{2, 3});
  declare_parameter<std::vector<long>>("body_supported_control_modes", std::vector<long>{1, 2});
  declare_parameter<std::vector<long>>("lift_supported_control_modes", std::vector<long>{1});

  arm_supported_modes_ = get_parameter("arm_supported_control_modes").as_integer_array();
  body_supported_modes_ = get_parameter("body_supported_control_modes").as_integer_array();
  lift_supported_modes_ = get_parameter("lift_supported_control_modes").as_integer_array();

  // ---- Connect -------------------------------------------------------------
  robot_ = std::make_unique<MarvinRobot>();

  const std::string robot_ip = get_parameter("robot_ip").as_string();
  int pd_cmd_cycle_time_ms = static_cast<int>(get_parameter("pd_cmd_cycle_time_ms").as_int());
  if (pd_cmd_cycle_time_ms < 1) {
    RCLCPP_WARN(
      get_logger(), "Invalid pd_cmd_cycle_time_ms %d, falling back to 10 ms",
      pd_cmd_cycle_time_ms);
    pd_cmd_cycle_time_ms = 10;
  }
  RCLCPP_INFO(get_logger(), "PD command cycle time: %d ms", pd_cmd_cycle_time_ms);

  if (!robot_->init(robot_ip, pd_cmd_cycle_time_ms)) {
    const std::string msg = "Failed to connect to the robot at " + robot_ip;
    RCLCPP_FATAL(get_logger(), "%s", msg.c_str());
    robot_.reset();
    throw std::runtime_error(msg);
  }
  RCLCPP_INFO(get_logger(), "Robot successfully connected.");

  robot_type_ = get_parameter("robot_type").as_string();
  publish_cmd_pos_debug_ = get_parameter("publish_cmd_pos_debug").as_bool();
  check_cmd_timestamp_ = get_parameter("check_cmd_timestamp").as_bool();

  sdk_version_ = robot_->GetSDKVersion();
  sdk_version_text_ = format_version(sdk_version_);
  controller_version_ = robot_->GetControllerVersion();
  controller_version_text_ = format_version(controller_version_);
  if (sdk_version_ < 0 || controller_version_ < 0 ||
    ((sdk_version_ ^ controller_version_) & 0xffff00) != 0)
  {
    const std::string msg = "Gento SDK/controller version mismatch: SDK " + sdk_version_text_ +
      ", controller " + controller_version_text_;
    RCLCPP_FATAL(get_logger(), "%s", msg.c_str());
    robot_.reset();
    throw std::runtime_error(msg);
  }
  RCLCPP_INFO(
    get_logger(), "Robot info initialized: type=%s, sdk_version=%d (%s), controller_version=%d (%s)",
    robot_type_.c_str(), sdk_version_, sdk_version_text_.c_str(), controller_version_,
    controller_version_text_.c_str());
  RCLCPP_INFO(
    get_logger(), "CMD_Joint_Pos debug publisher: %s",
    publish_cmd_pos_debug_ ? "enabled" : "disabled");
  RCLCPP_INFO(
    get_logger(), "Joint command timestamp check: %s",
    check_cmd_timestamp_ ? "enabled" : "disabled");

  // ---- Initial robot configuration ----------------------------------------
  robot_->SetActiveComponents(arm_active_, head_active_, body_active_, lift_active_);
  robot_->ClearFault();
  robot_->SetModeTargets(1, get_parameter("mode1_targets").as_integer_array());
  robot_->SetModeTargets(3, get_parameter("mode3_targets").as_integer_array());
  robot_->SetMode(0);

  std::vector<double> left_k = get_parameter("left_pd.k").as_double_array();
  std::vector<double> left_d = get_parameter("left_pd.d").as_double_array();
  std::vector<double> right_k = get_parameter("right_pd.k").as_double_array();
  std::vector<double> right_d = get_parameter("right_pd.d").as_double_array();
  std::vector<double> body_k = get_parameter("body_pd.k").as_double_array();
  std::vector<double> body_d = get_parameter("body_pd.d").as_double_array();
  const int speed_ratio = static_cast<int>(get_parameter("speed_ratio").as_int());
  const int accel_ratio = static_cast<int>(get_parameter("accel_ratio").as_int());
  RCLCPP_INFO(get_logger(), "speed ratio %d", speed_ratio);
  RCLCPP_INFO(get_logger(), "acc ratio %d", accel_ratio);

  robot_->SetKDA(left_k, left_d);
  robot_->SetKDB(right_k, right_d);
  if (body_active_ || lift_active_) {
    robot_->SetKDL(body_k, body_d);
  }

  robot_->set_speed_arm(100, 100);
  if (body_active_ || lift_active_) {
    robot_->set_speed_body(speed_ratio, accel_ratio);
  }
  if (head_active_) {
    robot_->set_speed_head(100, 100);
  }

  std::vector<double> left_tool = get_parameter("left_tool").as_double_array();
  std::vector<double> right_tool = get_parameter("right_tool").as_double_array();
  if (left_tool.size() != 10 || right_tool.size() != 10) {
    throw std::runtime_error("left_tool and right_tool must each contain 10 dynamics parameters");
  }
  if (!robot_->init_tool_dyna(left_tool.data(), right_tool.data())) {
    throw std::runtime_error("Failed to apply left/right tool dynamics to the controller");
  }
  RCLCPP_INFO(
    get_logger(), "Tool dynamics applied: left mass=%.3f, right mass=%.3f", left_tool[0],
    right_tool[0]);

  // ---- Timers ----------------------------------------------------------------
  ctrl_timer_ = create_wall_timer(
    std::chrono::milliseconds(pd_cmd_cycle_time_ms),
    std::bind(&MarvinRobotNode::timer_ctrl_callback, this));
  temperature_timer_ = create_wall_timer(
    1s, std::bind(&MarvinRobotNode::PublishJointTemperatures, this));
  const double info_period_s =
    std::max(get_parameter("robot_info_publish_period_s").as_double(), 0.1);
  robot_info_timer_ = create_wall_timer(
    std::chrono::duration_cast<std::chrono::nanoseconds>(
      std::chrono::duration<double>(info_period_s)),
    std::bind(&MarvinRobotNode::publish_robot_info, this));

  // ---- Publishers ------------------------------------------------------------
  joint_state_pub_ = create_publisher<sensor_msgs::msg::JointState>("joint_states", 10);
  joint_feedback_pub_ = create_publisher<marvin_msgs::msg::Jointfeedback>(
    "info/joint_feedback", rclcpp::SensorDataQoS());
  imu_pub_ = create_publisher<sensor_msgs::msg::Imu>("info/imu0", rclcpp::SensorDataQoS());
  joint_temperature_pub_ = create_publisher<marvin_msgs::msg::JointTemperatures>(
    "info/joint_temperatures", rclcpp::SensorDataQoS());
  controller_cmd_pos_A_pub_ = create_publisher<marvin_msgs::msg::JointcmdArm>(
    "info/controller_cmd_pos_A", rclcpp::SensorDataQoS());
  controller_cmd_pos_B_pub_ = create_publisher<marvin_msgs::msg::JointcmdArm>(
    "info/controller_cmd_pos_B", rclcpp::SensorDataQoS());
  if (publish_cmd_pos_debug_) {
    cmd_pos_A_pub_ = create_publisher<marvin_msgs::msg::JointcmdArm>(
      "info/cmd_pos_A", rclcpp::SensorDataQoS());
    cmd_pos_B_pub_ = create_publisher<marvin_msgs::msg::JointcmdArm>(
      "info/cmd_pos_B", rclcpp::SensorDataQoS());
    cmd_pos_body_pub_ = create_publisher<marvin_msgs::msg::JointcmdBody>(
      "info/cmd_pos_body", rclcpp::SensorDataQoS());
    cmd_pos_head_pub_ = create_publisher<marvin_msgs::msg::JointcmdHead>(
      "info/cmd_pos_head", rclcpp::SensorDataQoS());
  }
  robot_state_pub_ = create_publisher<std_msgs::msg::Int16MultiArray>("info/robot_state", 10);
  robot_cmd_state_pub_ =
    create_publisher<std_msgs::msg::Int16MultiArray>("info/robot_cmd_state", 10);
  robot_info_pub_ = create_publisher<marvin_msgs::msg::RobotInfo>(
    get_parameter("robot_info_topic").as_string(), 10);

  // ---- Subscriptions ---------------------------------------------------------
  joint_cmd_A_sub_ = create_subscription<marvin_msgs::msg::JointcmdArm>(
    "control/joint_cmd_A", command_qos(),
    std::bind(&MarvinRobotNode::joint_cmd_A_callback, this, std::placeholders::_1));
  joint_cmd_B_sub_ = create_subscription<marvin_msgs::msg::JointcmdArm>(
    "control/joint_cmd_B", command_qos(),
    std::bind(&MarvinRobotNode::joint_cmd_B_callback, this, std::placeholders::_1));
  joint_cmd_body_sub_ = create_subscription<marvin_msgs::msg::JointcmdBody>(
    "control/joint_cmd_body", command_qos(),
    std::bind(&MarvinRobotNode::joint_cmd_body_callback, this, std::placeholders::_1));
  joint_cmd_head_sub_ = create_subscription<marvin_msgs::msg::JointcmdHead>(
    "control/joint_cmd_head", command_qos(),
    std::bind(&MarvinRobotNode::joint_cmd_head_callback, this, std::placeholders::_1));

  // ---- Services ----------------------------------------------------------------
  using std::placeholders::_1;
  using std::placeholders::_2;
  set_mode_srv_ = create_service<marvin_msgs::srv::Int>(
    "control/set_mode", std::bind(&MarvinRobotNode::set_mode_callback, this, _1, _2));
  clear_fault_srv_ = create_service<std_srvs::srv::Trigger>(
    "control/clear_fault", std::bind(&MarvinRobotNode::clearfault_callback, this, _1, _2));
  get_faults_srv_ = create_service<marvin_msgs::srv::GetRobotFaults>(
    "control/get_faults", std::bind(&MarvinRobotNode::get_faults_callback, this, _1, _2));
  set_ready_srv_ = create_service<std_srvs::srv::Trigger>(
    "control/set_ready", std::bind(&MarvinRobotNode::set_ready_callback, this, _1, _2));

  RCLCPP_INFO(get_logger(), "Marvin Robot Node initialized.");
}

MarvinRobotNode::~MarvinRobotNode() = default;

void MarvinRobotNode::Shutdown()
{
  if (robot_ && robot_->is_connected()) {
    robot_->ClearFault();
    robot_->servo_off();
    robot_->ClearFault();
    robot_->disconnect();
    std::cout << "Shutdown complete. Robot servos turned off, faults cleared, and SDK unlinked."
              << std::endl;
  } else {
    std::cout << "Robot not connected. No shutdown actions performed." << std::endl;
  }
}

// ---------------------------------------------------------------------------
// Control loop
// ---------------------------------------------------------------------------

void MarvinRobotNode::timer_ctrl_callback()
{
  if (!robot_->is_connected()) {
    RCLCPP_WARN(get_logger(), "Robot not connected. Skipping state retrieval.");
    usleep(5000000);  // blocks the executor for 5 s
    return;
  }
  ReadRobotState();
  if (mode_ok_ && ready_) {
    robot_->PosCmd(cmd_A_, cmd_B_, cmd_head_, cmd_body_, cmd_lift_);
  }
}

void MarvinRobotNode::ReadRobotState()
{
  std::vector<float> arm_pos, arm_vel, arm_eff;
  std::vector<float> body_pos, body_vel, body_eff;
  std::vector<float> lift_pos, lift_vel, lift_eff;
  std::vector<float> head_pos;

  bool ok = true;
  if (arm_active_) {
    ok = robot_->ReadState_arm(arm_pos, arm_vel, arm_eff) && ok;
  }
  if (body_active_) {
    ok = robot_->ReadState_body(body_pos, body_vel, body_eff) && ok;
  }
  if (lift_active_) {
    ok = robot_->ReadState_lift(lift_pos, lift_vel, lift_eff) && ok;
  }
  if (head_active_) {
    ok = robot_->ReadState_head(head_pos) && ok;
  }
  if (!ok) {
    RCLCPP_WARN_THROTTLE(
      get_logger(), *get_clock(), 1000, "Robot feedback is unavailable. Skipping state publish.");
    return;
  }

  const rclcpp::Time now = this->now();

  BaseImuData imu{};
  if (robot_->ReadBaseImu(imu)) {
    PublishBaseImu(imu, now);
  } else {
    RCLCPP_WARN_THROTTLE(
      get_logger(), *get_clock(), 1000, "Base IMU feedback is unavailable. Skipping IMU publish.");
  }

  const size_t head_n = head_joint_names_.size();
  const size_t body_n = body_joint_names_.size();
  const size_t lift_n = lift_joint_names_.size();
  const size_t arm_n = arm_active_ ? 14 : 0;

  // JointState: arms(14), lift, body, head.
  sensor_msgs::msg::JointState js;
  js.header.stamp = now;
  js.name = all_joint_names_;
  js.position.assign(all_joint_names_.size(), 0.0);
  js.velocity.assign(all_joint_names_.size(), 0.0);
  js.effort.assign(all_joint_names_.size(), 0.0);
  size_t idx = 0;
  for (size_t i = 0; i < arm_n && i < arm_pos.size(); ++i, ++idx) {
    js.position[idx] = arm_pos[i];
    js.velocity[idx] = arm_vel[i];
    js.effort[idx] = arm_eff[i];
  }
  idx = arm_n;
  for (size_t i = 0; i < lift_n; ++i, ++idx) {
    js.position[idx] = lift_pos[i];
    js.velocity[idx] = lift_vel[i];
    js.effort[idx] = lift_eff[i];
  }
  for (size_t i = 0; i < body_n; ++i, ++idx) {
    js.position[idx] = body_pos[i];
    js.velocity[idx] = body_vel[i];
    js.effort[idx] = body_eff[i];
  }
  for (size_t i = 0; i < head_n; ++i, ++idx) {
    js.position[idx] = head_pos[i];
  }

  // Jointfeedback: body_* packs lift first, then body (max 6).
  marvin_msgs::msg::Jointfeedback fb;
  fb.header.stamp = now;
  for (size_t i = 0; i < arm_n && i < arm_pos.size(); ++i) {
    fb.arm_positions[i] = arm_pos[i];
    fb.arm_velocities[i] = arm_vel[i];
    fb.arm_efforts[i] = arm_eff[i];
  }
  size_t b = 0;
  for (size_t i = 0; i < lift_n && b < 6; ++i, ++b) {
    fb.body_positions[b] = lift_pos[i];
    fb.body_velocities[b] = lift_vel[i];
    fb.body_efforts[b] = lift_eff[i];
  }
  for (size_t i = 0; i < body_n && b < 6; ++i, ++b) {
    fb.body_positions[b] = body_pos[i];
    fb.body_velocities[b] = body_vel[i];
    fb.body_efforts[b] = body_eff[i];
  }
  for (size_t i = 0; i < head_n; ++i) {
    fb.head_positions[i] = head_pos[i];
  }

  // Until set_ready, command targets track feedback so the first PosCmd is a no-op move.
  if (!ready_) {
    if (arm_active_) {
      for (size_t i = 0; i < 7; ++i) {
        cmd_A_[i] = arm_pos[i];
        cmd_B_[i] = arm_pos[7 + i];
      }
    }
    for (size_t i = 0; i < lift_n; ++i) {
      cmd_lift_[i] = lift_pos[i];
    }
    for (size_t i = 0; i < body_n; ++i) {
      cmd_body_[i] = body_pos[i];
    }
    for (size_t i = 0; i < 3; ++i) {
      cmd_head_[i] = i < head_n ? head_pos[i] : 0.0;
    }
  }

  joint_feedback_pub_->publish(fb);
  if (publish_cmd_pos_debug_) {
    PublishCmdPositions();
  }
  PublishControllerCmdPositions();

  if (cycle_counter_ % 5 == 0) {
    joint_state_pub_->publish(js);

    int cur[6], cmd[6], err[6];
    robot_->GetState(cur, cmd, err);
    // cur order: left_arm, right_arm, head, body, lift, 0. Raw ArmState/BodyState/LiftState codes.
    mode_ok_ = (!arm_active_ || contains(arm_supported_modes_, cur[0])) &&
      (!body_active_ || contains(body_supported_modes_, cur[3])) &&
      (!lift_active_ || contains(lift_supported_modes_, cur[4]));

    std_msgs::msg::Int16MultiArray state;
    state.data.resize(6);
    for (int i = 0; i < 6; ++i) {
      state.data[i] = ready_ ? static_cast<int16_t>(cur[i]) : static_cast<int16_t>(-1);
    }
    robot_state_pub_->publish(state);
    cycle_counter_ = 0;
  }
  ++cycle_counter_;
}

bool MarvinRobotNode::sync_command_targets_to_feedback()
{
  std::vector<float> arm_pos, arm_vel, arm_eff;
  std::vector<float> body_pos, body_vel, body_eff;
  std::vector<float> lift_pos, lift_vel, lift_eff;
  std::vector<float> head_pos;

  if (arm_active_) {
    if (!robot_->ReadState_arm(arm_pos, arm_vel, arm_eff) || arm_pos.size() < 14) {
      return false;
    }
  }
  if (lift_active_) {
    if (!robot_->ReadState_lift(lift_pos, lift_vel, lift_eff) ||
      lift_pos.size() < cmd_lift_.size())
    {
      return false;
    }
  }
  if (body_active_) {
    if (!robot_->ReadState_body(body_pos, body_vel, body_eff) ||
      body_pos.size() < cmd_body_.size())
    {
      return false;
    }
  }
  if (head_active_) {
    if (!robot_->ReadState_head(head_pos) || head_pos.size() < head_joint_names_.size()) {
      return false;
    }
  }

  if (arm_active_) {
    for (size_t i = 0; i < 7; ++i) {
      cmd_A_[i] = arm_pos[i];
      cmd_B_[i] = arm_pos[7 + i];
    }
  }
  for (size_t i = 0; i < cmd_lift_.size(); ++i) {
    cmd_lift_[i] = lift_pos[i];
  }
  for (size_t i = 0; i < cmd_body_.size(); ++i) {
    cmd_body_[i] = body_pos[i];
  }
  const size_t head_n = head_joint_names_.size();
  for (size_t i = 0; i < 3; ++i) {
    cmd_head_[i] = (head_active_ && i < head_n) ? head_pos[i] : 0.0;
  }
  return true;
}

// ---------------------------------------------------------------------------
// Publishers
// ---------------------------------------------------------------------------

void MarvinRobotNode::PublishBaseImu(const BaseImuData & imu, const rclcpp::Time & stamp)
{
  sensor_msgs::msg::Imu msg;
  msg.header.stamp = stamp;
  msg.header.frame_id = "device_base_imu";
  msg.orientation.x = 0.0;
  msg.orientation.y = 0.0;
  msg.orientation.z = 0.0;
  msg.orientation.w = 0.0;
  msg.orientation_covariance.fill(0.0);
  msg.orientation_covariance[0] = -1.0;
  msg.angular_velocity.x = imu.angular_velocity[0];
  msg.angular_velocity.y = imu.angular_velocity[1];
  msg.angular_velocity.z = imu.angular_velocity[2];
  msg.angular_velocity_covariance.fill(0.0);
  msg.linear_acceleration.x = imu.linear_acceleration[0];
  msg.linear_acceleration.y = imu.linear_acceleration[1];
  msg.linear_acceleration.z = imu.linear_acceleration[2];
  msg.linear_acceleration_covariance.fill(0.0);
  imu_pub_->publish(msg);
}

void MarvinRobotNode::PublishCmdPositions()
{
  if (!cmd_pos_A_pub_ || !cmd_pos_B_pub_ || !cmd_pos_body_pub_ || !cmd_pos_head_pub_) {
    return;
  }
  const rclcpp::Time now = this->now();

  std::vector<double> a, b;
  if (robot_->ReadCmdPos_arm(a, b)) {
    marvin_msgs::msg::JointcmdArm msg_a;
    marvin_msgs::msg::JointcmdArm msg_b;
    msg_a.header.stamp = now;
    msg_b.header.stamp = now;
    for (size_t i = 0; i < 7; ++i) {
      msg_a.positions[i] = a[i];
      msg_b.positions[i] = b[i];
    }
    cmd_pos_A_pub_->publish(msg_a);
    cmd_pos_B_pub_->publish(msg_b);
  }

  std::vector<double> body, lift;
  if (robot_->ReadCmdPos_body(body) && robot_->ReadCmdPos_lift(lift)) {
    marvin_msgs::msg::JointcmdBody msg;
    msg.header.stamp = now;
    size_t k = 0;
    for (size_t i = 0; i < lift_joint_names_.size() && k < 6; ++i, ++k) {
      msg.positions[k] = lift[i];
    }
    for (size_t i = 0; i < body_joint_names_.size() && k < 6; ++i, ++k) {
      msg.positions[k] = body[i];
    }
    cmd_pos_body_pub_->publish(msg);
  }

  std::vector<double> head;
  if (robot_->ReadCmdPos_head(head)) {
    marvin_msgs::msg::JointcmdHead msg;
    msg.header.stamp = now;
    for (size_t i = 0; i < 3; ++i) {
      msg.positions[i] = head[i];
    }
    cmd_pos_head_pub_->publish(msg);
  }
}

void MarvinRobotNode::PublishControllerCmdPositions()
{
  std::vector<double> a, b;
  if (!robot_->ReadControllerCmdPos_arm(a, b)) {
    return;
  }
  const rclcpp::Time now = this->now();
  marvin_msgs::msg::JointcmdArm msg_a;
  marvin_msgs::msg::JointcmdArm msg_b;
  msg_a.header.stamp = now;
  msg_b.header.stamp = now;
  for (size_t i = 0; i < 7; ++i) {
    msg_a.positions[i] = a[i];
    msg_b.positions[i] = b[i];
  }
  controller_cmd_pos_A_pub_->publish(msg_a);
  controller_cmd_pos_B_pub_->publish(msg_b);
}

void MarvinRobotNode::PublishJointTemperatures()
{
  if (!robot_ || !robot_->is_connected()) {
    return;
  }
  JointTemperatureData data{};
  if (!robot_->ReadJointTemperatures(data)) {
    return;
  }
  marvin_msgs::msg::JointTemperatures msg;
  msg.header.stamp = now();
  // Lift has no temperature channel in the SDK.
  msg.name.insert(msg.name.end(), left_joint_names_.begin(), left_joint_names_.end());
  msg.name.insert(msg.name.end(), right_joint_names_.begin(), right_joint_names_.end());
  msg.name.insert(msg.name.end(), body_joint_names_.begin(), body_joint_names_.end());
  msg.name.insert(msg.name.end(), head_joint_names_.begin(), head_joint_names_.end());
  for (size_t i = 0; i < left_joint_names_.size(); ++i) {
    msg.temperature.push_back(data.values[i]);
  }
  for (size_t i = 0; i < right_joint_names_.size(); ++i) {
    msg.temperature.push_back(data.values[7 + i]);
  }
  for (size_t i = 0; i < body_joint_names_.size(); ++i) {
    msg.temperature.push_back(data.values[14 + i]);
  }
  for (size_t i = 0; i < head_joint_names_.size(); ++i) {
    msg.temperature.push_back(data.values[20 + i]);
  }
  joint_temperature_pub_->publish(msg);
}

void MarvinRobotNode::publish_robot_info()
{
  marvin_msgs::msg::RobotInfo msg;
  msg.header.stamp = now();
  msg.robot_type = robot_type_;
  msg.controller_version = controller_version_;
  msg.controller_version_text = controller_version_text_;
  robot_info_pub_->publish(msg);
}

// ---------------------------------------------------------------------------
// Command subscriptions
// ---------------------------------------------------------------------------

bool MarvinRobotNode::is_stale(const builtin_interfaces::msg::Time & stamp)
{
  return check_cmd_timestamp_ && (now() - rclcpp::Time(stamp, RCL_ROS_TIME)).seconds() > 0.1;
}

void MarvinRobotNode::joint_cmd_A_callback(const marvin_msgs::msg::JointcmdArm::SharedPtr msg)
{
  if (is_stale(msg->header.stamp)) {
    return;
  }
  if (!mode_ok_) {
    RCLCPP_WARN(get_logger(), "Robot not in postion or impedance mode.");
    return;
  }
  for (size_t i = 0; i < 7; ++i) {
    cmd_A_[i] = msg->positions[i];
  }
}

void MarvinRobotNode::joint_cmd_B_callback(const marvin_msgs::msg::JointcmdArm::SharedPtr msg)
{
  if (is_stale(msg->header.stamp)) {
    return;
  }
  if (!mode_ok_) {
    RCLCPP_WARN(get_logger(), "Robot not in position or impedance mode.");
    return;
  }
  for (size_t i = 0; i < 7; ++i) {
    cmd_B_[i] = msg->positions[i];
  }
}

void MarvinRobotNode::joint_cmd_body_callback(const marvin_msgs::msg::JointcmdBody::SharedPtr msg)
{
  if (is_stale(msg->header.stamp)) {
    return;
  }
  if (!mode_ok_) {
    RCLCPP_WARN(get_logger(), "Robot not in position or impedance mode.");
    return;
  }
  const size_t lift_n = cmd_lift_.size();
  for (size_t i = 0; i < lift_n; ++i) {
    cmd_lift_[i] = msg->positions[i];
  }
  for (size_t i = 0; i < cmd_body_.size(); ++i) {
    cmd_body_[i] = msg->positions[lift_n + i];
  }
}

void MarvinRobotNode::joint_cmd_head_callback(const marvin_msgs::msg::JointcmdHead::SharedPtr msg)
{
  if (is_stale(msg->header.stamp)) {
    return;
  }
  if (!mode_ok_) {
    RCLCPP_WARN(get_logger(), "Robot not in position or impedance mode.");
    return;
  }
  const size_t head_n = head_joint_names_.size();
  for (size_t i = 0; i < 3; ++i) {
    cmd_head_[i] = i < head_n ? msg->positions[i] : 0.0;
  }
}

// ---------------------------------------------------------------------------
// Services
// ---------------------------------------------------------------------------

void MarvinRobotNode::set_ready_callback(
  const std::shared_ptr<std_srvs::srv::Trigger::Request>,
  std::shared_ptr<std_srvs::srv::Trigger::Response> response)
{
  if (!robot_->is_connected()) {
    response->success = false;
    response->message = "Robot not connected. Cannot set ready state.";
    RCLCPP_WARN(get_logger(), "%s", response->message.c_str());
    return;
  }
  if (!sync_command_targets_to_feedback()) {
    ready_ = false;
    response->success = false;
    response->message = "Robot feedback unavailable. Cannot set ready state safely.";
    RCLCPP_WARN(get_logger(), "%s", response->message.c_str());
    return;
  }
  ready_ = true;
  response->success = true;
  response->message = "Robot is ready.";
  RCLCPP_INFO(get_logger(), "%s", response->message.c_str());
}

void MarvinRobotNode::set_mode_callback(
  const std::shared_ptr<marvin_msgs::srv::Int::Request> request,
  std::shared_ptr<marvin_msgs::srv::Int::Response> response)
{
  response->error_code = -1;
  response->success = false;
  response->message = "";
  mode_switch_done_ = false;

  if (tool_channel_open_) {
    tool_channel_open_ = false;
    RCLCPP_INFO(get_logger(), "Tool communication channel closed for mode change.");
  }

  const int mode = static_cast<int>(request->data);
  if (!robot_->is_connected()) {
    response->error_code = -27;
    RCLCPP_WARN(get_logger(), "Robot not connected. Cannot set mode.");
  } else if (!ready_) {
    response->error_code = -6;
    response->message = "Robot not ready. Cannot set mode.";
    RCLCPP_WARN(get_logger(), "%s", response->message.c_str());
  } else if (mode != 0 && mode != 1 && mode != 3) {
    response->error_code = -5;
    response->message = "Invalid mode requested. Valid modes are 0, 1, or 3. 2 is not used";
    RCLCPP_ERROR(
      get_logger(), "Invalid mode requested: %d. Valid modes are 0, 1, or 3. 2 is not used", mode);
  } else {
    bool seeded = true;
    if (mode != 0) {
      if (!sync_command_targets_to_feedback()) {
        ready_ = false;
        response->error_code = -6;
        response->message = "Robot feedback unavailable. Cannot switch mode safely.";
        RCLCPP_WARN(get_logger(), "%s", response->message.c_str());
        seeded = false;
      } else if (!robot_->PosCmd(cmd_A_, cmd_B_, cmd_head_, cmd_body_, cmd_lift_)) {
        ready_ = false;
        response->error_code = -1;
        response->message = "Failed to seed the current pose before switching mode.";
        RCLCPP_WARN(get_logger(), "%s", response->message.c_str());
        seeded = false;
      }
    }

    if (seeded) {
      int sdk_err = 0;
      if (robot_->SetMode(mode, sdk_err)) {
        // error_code intentionally stays -1 on success (observed in 1.1.7.4).
        response->success = true;
        RCLCPP_INFO(get_logger(), "Mode set to %d successfully.", mode);
      } else {
        ReadRobotState();
        int cur[6], cmd[6], err[6];
        robot_->GetState(cur, cmd, err);
        int code = err[0] != 0 ? err[0] : err[1];
        if (code == 0) {
          code = sdk_err;
        }
        response->error_code = code;
        response->message = "Failed to set mode to " + std::to_string(mode) +
          "; current=[" + join_ints(cur, 5) + "], commanded=[" + join_ints(cmd, 5) +
          "], errors=[" + join_ints(err, 5) + "]";
        RCLCPP_ERROR(get_logger(), "%s", response->message.c_str());
      }
    }
  }

  mode_switch_done_ = true;
}

void MarvinRobotNode::clearfault_callback(
  const std::shared_ptr<std_srvs::srv::Trigger::Request>,
  std::shared_ptr<std_srvs::srv::Trigger::Response> response)
{
  response->success = robot_->ClearFault();
  if (response->success) {
    response->message = "Robot faults cleared successfully.";
    RCLCPP_INFO(get_logger(), "%s", response->message.c_str());
  } else {
    response->message = "Failed to clear one or more robot faults.";
    RCLCPP_ERROR(get_logger(), "%s", response->message.c_str());
  }
}

void MarvinRobotNode::get_faults_callback(
  const std::shared_ptr<marvin_msgs::srv::GetRobotFaults::Request>,
  std::shared_ptr<marvin_msgs::srv::GetRobotFaults::Response> response)
{
  std::vector<RobotFaultInfo> faults;
  std::string system_msg;
  int error_code = 0;
  const bool ok = robot_->GetFaults(faults, system_msg, error_code);

  response->success = ok;
  response->error_code = error_code;
  response->message = system_msg;
  for (const auto & f : faults) {
    marvin_msgs::msg::RobotFault rf;
    rf.component = f.component;
    rf.current_state = f.state.m_CurState;
    rf.commanded_state = f.state.m_CmdState;
    rf.state_error_code = f.state.m_ERRCode;
    rf.servo_error_codes = f.servo_error_codes;
    rf.has_fault = f.state.m_ERRCode != 0 ||
      std::any_of(
      f.servo_error_codes.begin(), f.servo_error_codes.end(),
      [](uint32_t c) {return c != 0;});
    response->faults.push_back(rf);
  }
  if (response->message.empty()) {
    response->message =
      ok ? "Robot fault status queried successfully." : "Failed to query robot fault status.";
  }
}

int main(int argc, char ** argv)
{
  rclcpp::init(argc, argv);
  try {
    auto node = std::make_shared<MarvinRobotNode>();
    rclcpp::spin(node);
  } catch (const std::exception & e) {
    RCLCPP_FATAL(
      rclcpp::get_logger("marvin_robot_node"), "Marvin Robot Node startup failed: %s", e.what());
    rclcpp::shutdown();
    return 1;
  }
  rclcpp::shutdown();
  return 0;
}
