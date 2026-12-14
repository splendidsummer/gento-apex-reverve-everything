// Rebuild of gento-apex-tool 2.0.1o dm_gripper_py/dm_motor_test.
// Same node name, parameters, topics and service as the original, plus:
//  - feedback_timeout_sec: stale or missing feedback is not republished;
//    *_err publishes [-1] instead.
//  - non-finite gripper commands and parameters are rejected.
//  - auto-calibration results are only applied when they are usable.

#include <algorithm>
#include <array>
#include <chrono>
#include <cmath>
#include <cstring>
#include <memory>
#include <stdexcept>
#include <string>
#include <thread>
#include <vector>

#include "dm_gripper_py/can_socket.hpp"
#include "dm_gripper_py/dm_protocol.hpp"
#include "rclcpp/rclcpp.hpp"
#include "std_msgs/msg/float32.hpp"
#include "std_msgs/msg/float32_multi_array.hpp"
#include "std_msgs/msg/int32_multi_array.hpp"
#include "std_srvs/srv/trigger.hpp"

namespace
{

using Clock = std::chrono::steady_clock;
using namespace std::chrono_literals;

constexpr int32_t kErrFeedbackLost = -1;

struct Side
{
  const char * name;
  std::string iface;
  uint32_t cmd_id{0};
  uint32_t master_id{0};
  double min_pos{0.0};
  double max_pos{0.0};
  float target{0.0F};
  apex_can::CanSocket can;
  dm::Feedback feedback;
  bool has_feedback{false};
  Clock::time_point last_rx{};
};

double finite_or_throw(double v, const std::string & name)
{
  if (!std::isfinite(v)) {
    throw std::invalid_argument(name + " must be finite");
  }
  return v;
}

}  // namespace

class DmGripperNode : public rclcpp::Node
{
public:
  DmGripperNode()
  : Node("dm_gripper_motor_node")
  {
    left_.name = "left";
    right_.name = "right";
    left_.iface = declare_parameter<std::string>("left_can_interface", "vcan0");
    right_.iface = declare_parameter<std::string>("right_can_interface", "vcan1");
    left_.cmd_id = static_cast<uint32_t>(declare_parameter<int64_t>("left_motor_id", 1)) & 0x7FFU;
    right_.cmd_id = static_cast<uint32_t>(declare_parameter<int64_t>("right_motor_id", 2)) & 0x7FFU;
    left_.min_pos = finite_or_throw(declare_parameter<double>("Motor1_min_pos", 0.0), "Motor1_min_pos");
    left_.max_pos = finite_or_throw(declare_parameter<double>("Motor1_max_pos", 1.6), "Motor1_max_pos");
    right_.min_pos = finite_or_throw(declare_parameter<double>("Motor2_min_pos", 0.0), "Motor2_min_pos");
    right_.max_pos = finite_or_throw(declare_parameter<double>("Motor2_max_pos", 1.6), "Motor2_max_pos");
    vel_cmd_ = finite_or_throw(declare_parameter<double>("vel_cmd", 0.0), "vel_cmd");
    current_limit_ = finite_or_throw(declare_parameter<double>("current_limit", 0.0), "current_limit");
    kp_ = finite_or_throw(declare_parameter<double>("kp", 3.0), "kp");
    kd_ = finite_or_throw(declare_parameter<double>("kd", 0.12), "kd");
    const double control_rate = positive_rate("control_rate_hz", declare_parameter<double>("control_rate_hz", 1000.0));
    const double feedback_rate = positive_rate("feedback_rate_hz", declare_parameter<double>("feedback_rate_hz", 200.0));
    rx_frames_per_cycle_ = std::max<int64_t>(1, declare_parameter<int64_t>("rx_frames_per_cycle", 32));
    disable_on_shutdown_ = declare_parameter<bool>("disable_on_shutdown", false);
    const bool auto_calibrate = declare_parameter<bool>("auto_calibrate", false);
    const double timeout = finite_or_throw(declare_parameter<double>("feedback_timeout_sec", 0.5), "feedback_timeout_sec");
    if (timeout < 0.0) {
      throw std::invalid_argument("feedback_timeout_sec must not be negative");
    }
    feedback_timeout_ = std::chrono::duration_cast<Clock::duration>(std::chrono::duration<double>(timeout));

    if (left_.min_pos > left_.max_pos || right_.min_pos > right_.max_pos) {
      throw std::invalid_argument("gripper minimum position must not exceed maximum position");
    }
    left_.master_id = left_.cmd_id + dm::kMasterIdOffset;
    right_.master_id = right_.cmd_id + dm::kMasterIdOffset;
    left_.target = static_cast<float>(left_.min_pos);
    right_.target = static_cast<float>(right_.min_pos);

    open_channel(left_);
    open_channel(right_);
    enable_both();
    if (auto_calibrate) {
      calibrate();
    }

    cmd_sub_l_ = create_subscription<std_msgs::msg::Float32>(
      "control/gripperValueL", 10,
      [this](std_msgs::msg::Float32::ConstSharedPtr msg) {on_command(left_, msg->data);});
    cmd_sub_r_ = create_subscription<std_msgs::msg::Float32>(
      "control/gripperValueR", 10,
      [this](std_msgs::msg::Float32::ConstSharedPtr msg) {on_command(right_, msg->data);});
    fb_pub_l_ = create_publisher<std_msgs::msg::Float32MultiArray>("info/gripper_feedback_L", 10);
    fb_pub_r_ = create_publisher<std_msgs::msg::Float32MultiArray>("info/gripper_feedback_R", 10);
    err_pub_l_ = create_publisher<std_msgs::msg::Int32MultiArray>("info/gripper_feedback_L_err", 5);
    err_pub_r_ = create_publisher<std_msgs::msg::Int32MultiArray>("info/gripper_feedback_R_err", 5);
    reset_srv_ = create_service<std_srvs::srv::Trigger>(
      "control/reset_grippers",
      [this](const std::shared_ptr<std_srvs::srv::Trigger::Request>,
      std::shared_ptr<std_srvs::srv::Trigger::Response> res) {on_reset(*res);});

    control_timer_ = create_wall_timer(
      std::chrono::nanoseconds(static_cast<int64_t>(1e9 / control_rate)), [this]() {control_cycle();});
    feedback_timer_ = create_wall_timer(
      std::chrono::nanoseconds(static_cast<int64_t>(1e9 / feedback_rate)), [this]() {publish_feedback();});

    RCLCPP_INFO(
      get_logger(),
      "Native DM gripper ready: namespace=%s control=%.1f Hz feedback=%.1f Hz left=%s/%u right=%s/%u "
      "feedback_timeout=%.3f s",
      get_namespace(), control_rate, feedback_rate, left_.iface.c_str(), left_.cmd_id,
      right_.iface.c_str(), right_.cmd_id, timeout);
  }

  ~DmGripperNode() override
  {
    if (disable_on_shutdown_) {
      send_command(left_, dm::kCmdDisable);
      send_command(right_, dm::kCmdDisable);
    }
    left_.can.close();
    right_.can.close();
  }

private:
  static double positive_rate(const std::string & name, double v)
  {
    if (!std::isfinite(v) || v <= 0.0) {
      throw std::invalid_argument(name + " must be greater than zero");
    }
    return v;
  }

  void open_channel(Side & s)
  {
    const std::vector<can_filter> filters{
      {s.cmd_id, CAN_SFF_MASK}, {s.master_id, CAN_SFF_MASK}, {0, CAN_SFF_MASK}};
    const int err = s.can.open(s.iface, true, filters);
    if (err != 0) {
      throw std::runtime_error(
              std::string("cannot open ") + s.name + " CAN interface " + s.iface + ": " +
              std::strerror(err));
    }
  }

  int send_command(Side & s, uint8_t cmd)
  {
    const auto data = dm::encode_command(cmd);
    return s.can.send(s.cmd_id, data.data(), 8);
  }

  int send_mit(Side & s, float p, float v, float kp, float kd, float t)
  {
    std::array<uint8_t, 8> data{};
    if (!dm::encode_mit(p, v, kp, kd, t, data)) {
      return EINVAL;
    }
    return s.can.send(s.cmd_id, data.data(), 8);
  }

  bool enable_both()
  {
    const bool ok_l = send_command(left_, dm::kCmdEnable) == 0;
    std::this_thread::sleep_for(100ms);
    const bool ok_r = send_command(right_, dm::kCmdEnable) == 0;
    std::this_thread::sleep_for(100ms);
    return ok_l && ok_r;
  }

  // Drains up to rx_frames_per_cycle frames. Returns 0 or an errno value.
  int receive(Side & s)
  {
    apex_can::RxFrame frame;
    for (int64_t i = 0; i < rx_frames_per_cycle_; ++i) {
      const int r = s.can.receive(frame);
      if (r == 0) {
        return 0;
      }
      if (r < 0) {
        return -r;
      }
      if ((frame.can_id & (CAN_EFF_FLAG | CAN_RTR_FLAG | CAN_ERR_FLAG)) != 0 || frame.len != 8) {
        continue;
      }
      if (dm::decode_feedback(frame.can_id, frame.data, s.cmd_id, s.master_id, s.feedback)) {
        s.has_feedback = true;
        s.last_rx = Clock::now();
      }
    }
    return 0;
  }

  bool feedback_fresh(const Side & s, Clock::time_point now) const
  {
    if (!s.has_feedback) {
      return false;
    }
    return feedback_timeout_ == Clock::duration::zero() || now - s.last_rx <= feedback_timeout_;
  }

  void on_command(Side & s, float value)
  {
    if (!std::isfinite(value)) {
      RCLCPP_WARN_THROTTLE(
        get_logger(), *get_clock(), 2000, "%s gripper command is not finite, ignored", s.name);
      return;
    }
    const double v = std::clamp(static_cast<double>(value), 0.0, 1.0);
    s.target = static_cast<float>(s.min_pos + v * (s.max_pos - s.min_pos));
  }

  void control_cycle()
  {
    for (Side * s : {&left_, &right_}) {
      const int err = send_mit(
        *s, s->target, static_cast<float>(vel_cmd_), static_cast<float>(kp_),
        static_cast<float>(kd_), static_cast<float>(current_limit_));
      if (err != 0) {
        RCLCPP_ERROR_THROTTLE(
          get_logger(), *get_clock(), 2000, "%s DM CAN send failed: %s", s->name, std::strerror(err));
      }
    }
    for (Side * s : {&left_, &right_}) {
      const int err = receive(*s);
      if (err != 0) {
        RCLCPP_ERROR_THROTTLE(
          get_logger(), *get_clock(), 2000, "%s DM CAN receive failed: %s", s->name, std::strerror(err));
      }
    }
  }

  void publish_side(
    Side & s, Clock::time_point now,
    const rclcpp::Publisher<std_msgs::msg::Float32MultiArray>::SharedPtr & fb_pub,
    const rclcpp::Publisher<std_msgs::msg::Int32MultiArray>::SharedPtr & err_pub)
  {
    std_msgs::msg::Int32MultiArray err;
    if (!feedback_fresh(s, now)) {
      err.data = {kErrFeedbackLost};
      err_pub->publish(err);
      RCLCPP_ERROR_THROTTLE(
        get_logger(), *get_clock(), 2000, "%s DM gripper feedback %s (motor %u on %s)", s.name,
        s.has_feedback ? "timed out" : "not received yet", s.cmd_id, s.iface.c_str());
      return;
    }
    std_msgs::msg::Float32MultiArray fb;
    fb.data = {
      s.feedback.position, s.feedback.velocity, s.feedback.torque,
      static_cast<float>(s.feedback.t_mos), static_cast<float>(s.feedback.t_rotor)};
    fb_pub->publish(fb);
    err.data = {static_cast<int32_t>(s.feedback.error)};
    err_pub->publish(err);
  }

  void publish_feedback()
  {
    const auto now = Clock::now();
    publish_side(left_, now, fb_pub_l_, err_pub_l_);
    publish_side(right_, now, fb_pub_r_, err_pub_r_);
  }

  void on_reset(std_srvs::srv::Trigger::Response & res)
  {
    const bool ok_l = send_command(left_, dm::kCmdDisable) == 0;
    const bool ok_r = send_command(right_, dm::kCmdDisable) == 0;
    std::this_thread::sleep_for(100ms);
    const bool ok = enable_both() && ok_l && ok_r;
    res.success = ok;
    res.message = ok ? "Gripper motors have been reset." : "Gripper motor reset failed.";
  }

  void calibrate_phase(float velocity)
  {
    for (int i = 0; i < 200; ++i) {
      for (Side * s : {&left_, &right_}) {
        send_mit(*s, 0.0F, velocity, 0.0F, 1.0F, 0.0F);
        receive(*s);
      }
      std::this_thread::sleep_for(5ms);
    }
  }

  void calibrate()
  {
    const auto started = Clock::now();
    calibrate_phase(3.0F);
    const bool min_ok_l = left_.has_feedback && left_.last_rx >= started;
    const bool min_ok_r = right_.has_feedback && right_.last_rx >= started;
    const float min_l = left_.feedback.position;
    const float min_r = right_.feedback.position;
    const auto second = Clock::now();
    calibrate_phase(-3.0F);
    const bool ok_l = min_ok_l && left_.last_rx >= second && min_l < left_.feedback.position;
    const bool ok_r = min_ok_r && right_.last_rx >= second && min_r < right_.feedback.position;
    if (ok_l) {
      left_.min_pos = min_l;
      left_.max_pos = left_.feedback.position;
    }
    if (ok_r) {
      right_.min_pos = min_r;
      right_.max_pos = right_.feedback.position;
    }
    if (!ok_l || !ok_r) {
      RCLCPP_ERROR(
        get_logger(), "calibration rejected for%s%s (no feedback or min >= max); configured limits kept",
        ok_l ? "" : " left", ok_r ? "" : " right");
    }
    left_.target = static_cast<float>(left_.min_pos);
    right_.target = static_cast<float>(right_.min_pos);
    RCLCPP_INFO(
      get_logger(), "calibrated limits: L=[%.4f, %.4f] R=[%.4f, %.4f]", left_.min_pos,
      left_.max_pos, right_.min_pos, right_.max_pos);
  }

  Side left_;
  Side right_;
  double vel_cmd_{0.0};
  double current_limit_{0.0};
  double kp_{0.0};
  double kd_{0.0};
  int64_t rx_frames_per_cycle_{32};
  bool disable_on_shutdown_{false};
  Clock::duration feedback_timeout_{};

  rclcpp::Subscription<std_msgs::msg::Float32>::SharedPtr cmd_sub_l_;
  rclcpp::Subscription<std_msgs::msg::Float32>::SharedPtr cmd_sub_r_;
  rclcpp::Publisher<std_msgs::msg::Float32MultiArray>::SharedPtr fb_pub_l_;
  rclcpp::Publisher<std_msgs::msg::Float32MultiArray>::SharedPtr fb_pub_r_;
  rclcpp::Publisher<std_msgs::msg::Int32MultiArray>::SharedPtr err_pub_l_;
  rclcpp::Publisher<std_msgs::msg::Int32MultiArray>::SharedPtr err_pub_r_;
  rclcpp::Service<std_srvs::srv::Trigger>::SharedPtr reset_srv_;
  rclcpp::TimerBase::SharedPtr control_timer_;
  rclcpp::TimerBase::SharedPtr feedback_timer_;
};

int main(int argc, char ** argv)
{
  rclcpp::init(argc, argv);
  int rc = 0;
  try {
    rclcpp::spin(std::make_shared<DmGripperNode>());
  } catch (const std::exception & e) {
    RCLCPP_FATAL(rclcpp::get_logger("dm_gripper_motor_node"), "%s", e.what());
    rc = 1;
  }
  rclcpp::shutdown();
  return rc;
}
