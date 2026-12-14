// Rebuild of gento-apex-tool 2.0.1o zy_gripper_py/zy_gripper_node.
// Same node name, parameters, topics and service as the original, plus:
//  - feedback_timeout_sec: stale or missing feedback is not republished;
//    *_err publishes [-1] instead.
//  - non-finite gripper commands and parameters are rejected.
//  - the startup frame commands the initial (open) target instead of
//    position byte 0 (close).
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

#include "rclcpp/rclcpp.hpp"
#include "std_msgs/msg/float32.hpp"
#include "std_msgs/msg/float32_multi_array.hpp"
#include "std_msgs/msg/int32_multi_array.hpp"
#include "std_srvs/srv/trigger.hpp"
#include "zy_gripper_py/can_socket.hpp"
#include "zy_gripper_py/zy_protocol.hpp"

namespace
{

using Clock = std::chrono::steady_clock;
using namespace std::chrono_literals;

constexpr int32_t kErrFeedbackLost = -1;

struct Side
{
  const char * name;
  std::string iface;
  uint32_t motor_id{0};
  double min_pos{0.0};
  double max_pos{0.0};
  float target{0.0F};
  apex_can::CanSocket can;
  zy::Feedback feedback;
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

double unit(double v, double scale, const std::string & name)
{
  return std::clamp(finite_or_throw(v, name) / scale, 0.0, 1.0);
}

}  // namespace

class ZyGripperNode : public rclcpp::Node
{
public:
  ZyGripperNode()
  : Node("omni_gripper_motor_node")
  {
    left_.name = "left";
    right_.name = "right";
    left_.iface = declare_parameter<std::string>("left_can_interface", "vcan0");
    right_.iface = declare_parameter<std::string>("right_can_interface", "vcan1");
    left_.motor_id = static_cast<uint32_t>(declare_parameter<int64_t>("left_motor_id", 8)) & 0x7FFU;
    right_.motor_id = static_cast<uint32_t>(declare_parameter<int64_t>("right_motor_id", 9)) & 0x7FFU;
    left_.min_pos = finite_or_throw(declare_parameter<double>("Motor1_min_pos", 0.0), "Motor1_min_pos");
    left_.max_pos = finite_or_throw(declare_parameter<double>("Motor1_max_pos", 1.0), "Motor1_max_pos");
    right_.min_pos = finite_or_throw(declare_parameter<double>("Motor2_min_pos", 0.0), "Motor2_min_pos");
    right_.max_pos = finite_or_throw(declare_parameter<double>("Motor2_max_pos", 1.0), "Motor2_max_pos");
    vel_ = static_cast<float>(unit(declare_parameter<double>("vel_cmd", 100.0), 100.0, "vel_cmd"));
    current_ = static_cast<float>(
      unit(declare_parameter<double>("current_limit", 10000.0), 10000.0, "current_limit"));
    acc_ = static_cast<float>(unit(declare_parameter<double>("acc_cmd", 100.0), 100.0, "acc_cmd"));
    dec_ = static_cast<float>(unit(declare_parameter<double>("dec_cmd", 100.0), 100.0, "dec_cmd"));
    const double control_rate = positive_rate("control_rate_hz", declare_parameter<double>("control_rate_hz", 1000.0));
    const double feedback_rate = positive_rate("feedback_rate_hz", declare_parameter<double>("feedback_rate_hz", 200.0));
    rx_frames_per_cycle_ = std::max<int64_t>(1, declare_parameter<int64_t>("rx_frames_per_cycle", 32));
    auto_flip_ = declare_parameter<bool>("auto_flip", false);
    const double flip_interval = finite_or_throw(declare_parameter<double>("flip_interval", 2.0), "flip_interval");
    const bool auto_calibrate = declare_parameter<bool>("auto_calibrate", false);
    zero_force_on_shutdown_ = declare_parameter<bool>("zero_force_on_shutdown", false);
    const double timeout = finite_or_throw(declare_parameter<double>("feedback_timeout_sec", 0.5), "feedback_timeout_sec");
    if (timeout < 0.0) {
      throw std::invalid_argument("feedback_timeout_sec must not be negative");
    }
    feedback_timeout_ = std::chrono::duration_cast<Clock::duration>(std::chrono::duration<double>(timeout));
    flip_interval_ = std::chrono::duration_cast<Clock::duration>(
      std::chrono::duration<double>(std::max(flip_interval, 0.05)));

    if (left_.min_pos > left_.max_pos || right_.min_pos > right_.max_pos) {
      throw std::invalid_argument("gripper minimum position must not exceed maximum position");
    }
    left_.target = static_cast<float>(left_.min_pos);
    right_.target = static_cast<float>(right_.min_pos);

    open_channel(left_);
    open_channel(right_);
    for (Side * s : {&left_, &right_}) {
      send(*s, 1.0F - s->target, vel_, current_, acc_, dec_);
      std::this_thread::sleep_for(100ms);
    }
    if (auto_calibrate) {
      RCLCPP_WARN(get_logger(), "ZY auto calibration enabled; the grippers will move during startup");
      calibrate();
    }
    if (auto_flip_) {
      RCLCPP_WARN(get_logger(), "auto_flip is enabled; teleop commands will be overwritten");
    }

    cmd_sub_l_ = create_subscription<std_msgs::msg::Float32>(
      "control/gripperValueL", 10,
      [this](std_msgs::msg::Float32::ConstSharedPtr msg) {on_command(left_, msg->data);});
    cmd_sub_r_ = create_subscription<std_msgs::msg::Float32>(
      "control/gripperValueR", 10,
      [this](std_msgs::msg::Float32::ConstSharedPtr msg) {on_command(right_, msg->data);});
    fb_pub_l_ = create_publisher<std_msgs::msg::Float32MultiArray>("info/gripper_feedback_L", 10);
    fb_pub_r_ = create_publisher<std_msgs::msg::Float32MultiArray>("info/gripper_feedback_R", 10);
    err_pub_l_ = create_publisher<std_msgs::msg::Int32MultiArray>("info/gripper_feedback_L_err", 10);
    err_pub_r_ = create_publisher<std_msgs::msg::Int32MultiArray>("info/gripper_feedback_R_err", 10);
    state_pub_l_ = create_publisher<std_msgs::msg::Int32MultiArray>("info/gripper_state_L", 10);
    state_pub_r_ = create_publisher<std_msgs::msg::Int32MultiArray>("info/gripper_state_R", 10);
    reset_srv_ = create_service<std_srvs::srv::Trigger>(
      "control/reset_grippers",
      [this](const std::shared_ptr<std_srvs::srv::Trigger::Request>,
      std::shared_ptr<std_srvs::srv::Trigger::Response> res) {on_reset(*res);});

    last_flip_ = Clock::now();
    control_timer_ = create_wall_timer(
      std::chrono::nanoseconds(static_cast<int64_t>(1e9 / control_rate)), [this]() {control_cycle();});
    feedback_timer_ = create_wall_timer(
      std::chrono::nanoseconds(static_cast<int64_t>(1e9 / feedback_rate)), [this]() {publish_feedback();});

    RCLCPP_INFO(
      get_logger(),
      "Native ZY gripper ready: namespace=%s control=%.1f Hz feedback=%.1f Hz left=%s/%u right=%s/%u "
      "feedback_timeout=%.3f s",
      get_namespace(), control_rate, feedback_rate, left_.iface.c_str(), left_.motor_id,
      right_.iface.c_str(), right_.motor_id, timeout);
  }

  ~ZyGripperNode() override
  {
    for (Side * s : {&left_, &right_}) {
      if (zero_force_on_shutdown_ && s->has_feedback) {
        send(*s, s->feedback.position, 0.5F, 0.0F, 1.0F, 1.0F);
        std::this_thread::sleep_for(10ms);
      }
      s->can.close();
    }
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
    const std::vector<can_filter> filters{{s.motor_id, CAN_SFF_MASK}};
    const int err = s.can.open(s.iface, false, filters);
    if (err != 0) {
      throw std::runtime_error(
              std::string("cannot open ") + s.name + " CAN interface " + s.iface + ": " +
              std::strerror(err));
    }
  }

  // Position uses the command scale (0 = closed). Returns 0 or an errno value.
  int send(Side & s, float position, float velocity, float force, float acc, float dec)
  {
    std::array<uint8_t, 8> data{};
    if (!zy::encode_command(position, velocity, force, acc, dec, data)) {
      return EINVAL;
    }
    return s.can.send(s.motor_id, data.data(), 8);
  }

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
      if ((frame.can_id & (CAN_EFF_FLAG | CAN_RTR_FLAG | CAN_ERR_FLAG)) != 0) {
        continue;
      }
      if (zy::decode_feedback(frame.can_id, frame.data, frame.len, s.motor_id, s.feedback)) {
        s.has_feedback = true;
        s.last_rx = Clock::now();
      }
    }
    return 0;
  }

  void receive_both()
  {
    for (Side * s : {&left_, &right_}) {
      const int err = receive(*s);
      if (err != 0) {
        RCLCPP_ERROR_THROTTLE(
          get_logger(), *get_clock(), 2000, "%s ZY CAN receive failed: %s", s->name, std::strerror(err));
      }
    }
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
    if (auto_flip_) {
      const auto now = Clock::now();
      if (now - last_flip_ >= flip_interval_) {
        last_flip_ = now;
        flip_closed_ = !flip_closed_;
        const float t = flip_closed_ ? 1.0F : 0.0F;
        left_.target = t;
        right_.target = t;
        RCLCPP_INFO(get_logger(), "auto flip -> %s", flip_closed_ ? "close" : "open");
      }
    }
    for (Side * s : {&left_, &right_}) {
      const int err = send(*s, 1.0F - s->target, vel_, current_, acc_, dec_);
      if (err != 0) {
        RCLCPP_ERROR_THROTTLE(
          get_logger(), *get_clock(), 2000, "%s ZY CAN send failed: %s", s->name, std::strerror(err));
      }
    }
    receive_both();
  }

  void publish_side(
    Side & s, Clock::time_point now,
    const rclcpp::Publisher<std_msgs::msg::Float32MultiArray>::SharedPtr & fb_pub,
    const rclcpp::Publisher<std_msgs::msg::Int32MultiArray>::SharedPtr & err_pub,
    const rclcpp::Publisher<std_msgs::msg::Int32MultiArray>::SharedPtr & state_pub)
  {
    std_msgs::msg::Int32MultiArray err;
    if (!feedback_fresh(s, now)) {
      err.data = {kErrFeedbackLost};
      err_pub->publish(err);
      RCLCPP_ERROR_THROTTLE(
        get_logger(), *get_clock(), 2000, "%s ZY gripper feedback %s (motor %u on %s)", s.name,
        s.has_feedback ? "timed out" : "not received yet", s.motor_id, s.iface.c_str());
      return;
    }
    std_msgs::msg::Float32MultiArray fb;
    fb.data = {s.feedback.position, s.feedback.velocity, s.feedback.force, 0.0F, 0.0F};
    fb_pub->publish(fb);
    err.data = {static_cast<int32_t>(s.feedback.fault)};
    err_pub->publish(err);
    std_msgs::msg::Int32MultiArray state;
    state.data = {static_cast<int32_t>(s.feedback.state)};
    state_pub->publish(state);
  }

  void publish_feedback()
  {
    const auto now = Clock::now();
    publish_side(left_, now, fb_pub_l_, err_pub_l_, state_pub_l_);
    publish_side(right_, now, fb_pub_r_, err_pub_r_, state_pub_r_);
  }

  void on_reset(std_srvs::srv::Trigger::Response & res)
  {
    bool ok = true;
    for (Side * s : {&left_, &right_}) {
      send(*s, s->feedback.position, 0.5F, 0.0F, 1.0F, 1.0F);
      std::this_thread::sleep_for(10ms);
      std::this_thread::sleep_for(100ms);
      ok = send(*s, s->feedback.position, 1.0F, 1.0F, 1.0F, 1.0F) == 0 && ok;
    }
    res.success = ok;
    res.message = ok ? "OmniPicker reset successful." : "OmniPicker reset failed.";
  }

  void calibrate_phase(float position)
  {
    for (int i = 0; i < 50; ++i) {
      send(left_, position, 1.0F, 0.5F, 1.0F, 1.0F);
      send(right_, position, 1.0F, 0.5F, 1.0F, 1.0F);
      std::this_thread::sleep_for(10ms);
      receive_both();
    }
  }

  void calibrate()
  {
    const auto started = Clock::now();
    calibrate_phase(0.0F);
    const bool min_ok_l = left_.has_feedback && left_.last_rx >= started;
    const bool min_ok_r = right_.has_feedback && right_.last_rx >= started;
    const float min_l = left_.feedback.position;
    const float min_r = right_.feedback.position;
    const auto second = Clock::now();
    calibrate_phase(1.0F);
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
  float vel_{1.0F};
  float current_{1.0F};
  float acc_{1.0F};
  float dec_{1.0F};
  int64_t rx_frames_per_cycle_{32};
  bool auto_flip_{false};
  bool flip_closed_{false};
  bool zero_force_on_shutdown_{false};
  Clock::duration flip_interval_{};
  Clock::duration feedback_timeout_{};
  Clock::time_point last_flip_{};

  rclcpp::Subscription<std_msgs::msg::Float32>::SharedPtr cmd_sub_l_;
  rclcpp::Subscription<std_msgs::msg::Float32>::SharedPtr cmd_sub_r_;
  rclcpp::Publisher<std_msgs::msg::Float32MultiArray>::SharedPtr fb_pub_l_;
  rclcpp::Publisher<std_msgs::msg::Float32MultiArray>::SharedPtr fb_pub_r_;
  rclcpp::Publisher<std_msgs::msg::Int32MultiArray>::SharedPtr err_pub_l_;
  rclcpp::Publisher<std_msgs::msg::Int32MultiArray>::SharedPtr err_pub_r_;
  rclcpp::Publisher<std_msgs::msg::Int32MultiArray>::SharedPtr state_pub_l_;
  rclcpp::Publisher<std_msgs::msg::Int32MultiArray>::SharedPtr state_pub_r_;
  rclcpp::Service<std_srvs::srv::Trigger>::SharedPtr reset_srv_;
  rclcpp::TimerBase::SharedPtr control_timer_;
  rclcpp::TimerBase::SharedPtr feedback_timer_;
};

int main(int argc, char ** argv)
{
  rclcpp::init(argc, argv);
  int rc = 0;
  try {
    rclcpp::spin(std::make_shared<ZyGripperNode>());
  } catch (const std::exception & e) {
    RCLCPP_FATAL(rclcpp::get_logger("omni_gripper_motor_node"), "%s", e.what());
    rc = 1;
  }
  rclcpp::shutdown();
  return rc;
}
