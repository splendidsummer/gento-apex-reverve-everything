#include <algorithm>
#include <array>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <memory>
#include <mutex>
#include <optional>
#include <string>
#include <vector>

#include <rclcpp/rclcpp.hpp>
#include <sensor_msgs/msg/joint_state.hpp>
#include <std_msgs/msg/int16_multi_array.hpp>
#include <std_msgs/msg/int32.hpp>

#include "marvin_msgs/msg/jointcmd_arm.hpp"
#include "marvin_msgs/msg/jointcmd_body.hpp"
#include "marvin_msgs/msg/jointcmd_head.hpp"
#include "marvin_msgs/msg/jointfeedback.hpp"
#include "marvin_msgs/srv/int.hpp"
#include "marvin_qp_controller/feedback_validation.hpp"
#include "marvin_qp_controller/service_request_trace.hpp"

using namespace std::chrono_literals;
using marvin_msgs::msg::JointcmdArm;
using marvin_msgs::msg::JointcmdBody;
using marvin_msgs::msg::JointcmdHead;

namespace
{

constexpr int kIdle = -1;
constexpr std::size_t kRobotStateBody = 3;
constexpr std::size_t kRobotStateLift = 4;

struct CommandSnapshot
{
  std::array<double, 7> a{};
  std::array<double, 7> b{};
  std::array<double, 6> body{};
  std::array<double, 3> head{};
  bool a_valid{false};
  bool b_valid{false};
  bool body_valid{false};
  bool head_valid{false};

  bool complete() const {return a_valid && b_valid && body_valid;}
};

template<std::size_t N>
std::array<double, N> blend(const std::array<double, N> & from, const std::array<double, N> & to, double s)
{
  std::array<double, N> out{};
  for (std::size_t i = 0; i < N; ++i) {
    out[i] = from[i] + (to[i] - from[i]) * s;
  }
  return out;
}

}  // namespace

class JointCmdMuxNode : public rclcpp::Node
{
public:
  JointCmdMuxNode()
  : Node("joint_cmd_mux")
  {
    source_names_ = declare_parameter<std::vector<std::string>>(
      "source_names", {"teleop_ik", "model", "replay"});
    source_prefixes_ = declare_parameter<std::vector<std::string>>(
      "source_prefixes", {"control/teleop_ik", "control/model", "control/replay"});
    output_prefix_ = declare_parameter<std::string>("output_prefix", "control");
    const auto switch_service =
      declare_parameter<std::string>("switch_service", "control/joint_cmd_mux/select");
    const auto compat_set_input_service =
      declare_parameter<std::string>("compat_set_input_service", "");
    const auto compat_input_mode_topic = declare_parameter<std::string>("compat_input_mode_topic", "");
    const auto latest_topic = declare_parameter<std::string>(
      "latest_joint_cmd_topic", "info/joint_cmd_mux/latest_joint_cmd");
    const auto seed_topic = declare_parameter<std::string>(
      "switch_seed_joint_cmd_topic", "info/joint_cmd_mux/switch_seed_joint_cmd");
    const auto feedback_topic =
      declare_parameter<std::string>("joint_feedback_topic", "info/joint_feedback");
    body_joint_count_ = static_cast<int>(declare_parameter<int64_t>("body_joint_count", 6));
    head_joint_count_ = static_cast<int>(declare_parameter<int64_t>("head_joint_count", 2));
    publish_cached_on_switch_ = declare_parameter<bool>("publish_cached_on_switch", true);
    transition_duration_ = declare_parameter<double>("transition_duration", 2.0);
    const double transition_rate_hz = declare_parameter<double>("transition_rate_hz", 500.0);
    const double latest_rate_hz = declare_parameter<double>("latest_joint_cmd_rate_hz", 50.0);
    smooth_initial_output_ = declare_parameter<bool>("smooth_initial_output", true);
    smooth_on_switch_ = declare_parameter<bool>("smooth_on_switch", true);
    require_initial_feedback_ = declare_parameter<bool>("require_initial_feedback", true);
    require_robot_movable_ = declare_parameter<bool>("require_robot_movable", true);
    robot_body_active_ = declare_parameter<bool>("robot_body_active", true);
    robot_lift_active_ = declare_parameter<bool>("robot_lift_active", false);
    robot_body_movable_modes_ =
      declare_parameter<std::vector<int64_t>>("robot_body_movable_modes", {1, 2});
    robot_lift_movable_modes_ =
      declare_parameter<std::vector<int64_t>>("robot_lift_movable_modes", {1});
    feedback_timeout_ = declare_parameter<double>("feedback_timeout", 0.5);
    int active = static_cast<int>(declare_parameter<int64_t>("active_source", 0));

    body_joint_count_ = std::clamp(body_joint_count_, 0, 6);
    head_joint_count_ = std::clamp(head_joint_count_, 0, 3);
    if (source_prefixes_.size() < source_names_.size()) {
      source_names_.resize(source_prefixes_.size());
    }
    for (std::size_t i = source_names_.size(); i < source_prefixes_.size(); ++i) {
      source_names_.push_back("source_" + std::to_string(i));
    }
    sources_.resize(source_prefixes_.size());
    if (active < kIdle || active >= static_cast<int>(sources_.size())) {
      RCLCPP_WARN(get_logger(), "Invalid initial active_source %d, falling back to idle (-1)", active);
      active = kIdle;
    }
    active_source_ = active;
    initial_output_pending_ = active_source_ != kIdle;

    pub_a_ = create_publisher<JointcmdArm>(output_prefix_ + "/joint_cmd_A", 10);
    pub_b_ = create_publisher<JointcmdArm>(output_prefix_ + "/joint_cmd_B", 10);
    pub_body_ = create_publisher<JointcmdBody>(output_prefix_ + "/joint_cmd_body", 10);
    pub_head_ = create_publisher<JointcmdHead>(output_prefix_ + "/joint_cmd_head", 10);
    latest_pub_ = create_publisher<sensor_msgs::msg::JointState>(latest_topic, 10);
    seed_pub_ = create_publisher<sensor_msgs::msg::JointState>(
      seed_topic, rclcpp::QoS(1).reliable().transient_local());
    const auto latched = rclcpp::QoS(1).reliable().transient_local();
    active_pub_ = create_publisher<std_msgs::msg::Int32>("info/joint_cmd_mux/active_source", latched);
    if (!compat_input_mode_topic.empty()) {
      input_mode_pub_ = create_publisher<std_msgs::msg::Int32>(compat_input_mode_topic, latched);
    }

    for (std::size_t i = 0; i < source_prefixes_.size(); ++i) {
      const std::string & p = source_prefixes_[i];
      subs_.push_back(create_subscription<JointcmdArm>(p + "/joint_cmd_A", 10,
        [this, i](JointcmdArm::ConstSharedPtr m) {
          on_arm(i, *m, true);
        }));
      subs_.push_back(create_subscription<JointcmdArm>(p + "/joint_cmd_B", 10,
        [this, i](JointcmdArm::ConstSharedPtr m) {
          on_arm(i, *m, false);
        }));
      subs_.push_back(create_subscription<JointcmdBody>(p + "/joint_cmd_body", 10,
        [this, i](JointcmdBody::ConstSharedPtr m) {on_body(i, *m);}));
      subs_.push_back(create_subscription<JointcmdHead>(p + "/joint_cmd_head", 10,
        [this, i](JointcmdHead::ConstSharedPtr m) {on_head(i, *m);}));
    }
    feedback_sub_ = create_subscription<marvin_msgs::msg::Jointfeedback>(
      feedback_topic, rclcpp::SensorDataQoS(),
      [this](marvin_msgs::msg::Jointfeedback::ConstSharedPtr m) {on_feedback(*m);});
    robot_state_sub_ = create_subscription<std_msgs::msg::Int16MultiArray>(
      "info/robot_state", 10,
      [this](std_msgs::msg::Int16MultiArray::ConstSharedPtr m) {on_robot_state(*m);});
    ik_active_sub_ = create_subscription<std_msgs::msg::Int32>(
      "info/ik_request_mux/active_source", rclcpp::QoS(1).reliable().transient_local(),
      [this](std_msgs::msg::Int32::ConstSharedPtr m) {
        std::lock_guard<std::mutex> lock(mutex_);
        ik_active_source_ = m->data;
      });

    switch_srv_ = create_service<marvin_msgs::srv::Int>(switch_service,
        [this, switch_service](const std::shared_ptr<rmw_request_id_t> h,
        const std::shared_ptr<marvin_msgs::srv::Int::Request> req,
        std::shared_ptr<marvin_msgs::srv::Int::Response> res) {
          handle_switch(h, req, res, switch_service);
        });
    if (!compat_set_input_service.empty() && compat_set_input_service != switch_service) {
      compat_srv_ = create_service<marvin_msgs::srv::Int>(compat_set_input_service,
          [this, compat_set_input_service](const std::shared_ptr<rmw_request_id_t> h,
          const std::shared_ptr<marvin_msgs::srv::Int::Request> req,
          std::shared_ptr<marvin_msgs::srv::Int::Response> res) {
            handle_switch(h, req, res, compat_set_input_service);
          });
    }

    const auto period = [](double hz) {
        return std::chrono::nanoseconds(static_cast<int64_t>(1e9 / std::max(hz, 1.0)));
      };
    transition_timer_ = create_wall_timer(period(transition_rate_hz), [this]() {transition_tick();});
    latest_timer_ = create_wall_timer(period(latest_rate_hz), [this]() {publish_latest();});
    status_timer_ = create_wall_timer(200ms, [this]() {publish_active_source();});
    publish_active_source();

    RCLCPP_INFO(get_logger(), "joint_cmd_mux active source %d (%s), output prefix '%s'",
      active_source_, source_label(active_source_).c_str(), output_prefix_.c_str());
  }

private:
  std::string source_label(int source) const
  {
    if (source == kIdle) {
      return "idle";
    }
    return source_names_[static_cast<std::size_t>(source)];
  }

  bool fresh(const std::optional<rclcpp::Time> & stamp) const
  {
    return stamp && (now() - *stamp).seconds() <= feedback_timeout_;
  }

  // Caller must hold mutex_.
  bool feedback_fresh_locked() const {return feedback_ && fresh(feedback_stamp_);}

  bool mode_in(int64_t mode, const std::vector<int64_t> & modes) const
  {
    return std::find(modes.begin(), modes.end(), mode) != modes.end();
  }

  // Caller must hold mutex_.
  bool motion_ready_locked() const
  {
    if (!feedback_fresh_locked()) {
      return false;
    }
    if (!require_robot_movable_) {
      return true;
    }
    if (!robot_state_ || !fresh(robot_state_stamp_)) {
      return false;
    }
    const auto & d = robot_state_->data;
    if (robot_body_active_ &&
      (d.size() <= kRobotStateBody || !mode_in(d[kRobotStateBody], robot_body_movable_modes_)))
    {
      return false;
    }
    if (robot_lift_active_ &&
      (d.size() <= kRobotStateLift || !mode_in(d[kRobotStateLift], robot_lift_movable_modes_)))
    {
      return false;
    }
    return true;
  }

  // Caller must hold mutex_.
  CommandSnapshot feedback_snapshot_locked() const
  {
    CommandSnapshot s;
    const auto & f = *feedback_;
    std::copy_n(f.arm_positions.begin(), 7, s.a.begin());
    std::copy_n(f.arm_positions.begin() + 7, 7, s.b.begin());
    std::copy(f.body_positions.begin(), f.body_positions.end(), s.body.begin());
    std::copy(f.head_positions.begin(), f.head_positions.end(), s.head.begin());
    s.a_valid = s.b_valid = s.body_valid = s.head_valid = true;
    return s;
  }

  void on_feedback(const marvin_msgs::msg::Jointfeedback & msg)
  {
    std::lock_guard<std::mutex> lock(mutex_);
    const int64_t steady_ns = std::chrono::duration_cast<std::chrono::nanoseconds>(
      std::chrono::steady_clock::now().time_since_epoch()).count();
    if (!validator_.accept(msg, steady_ns)) {
      RCLCPP_WARN_THROTTLE(get_logger(), *get_clock(), 2000, "Ignoring joint feedback: %s",
        validator_.reason());
      return;
    }
    feedback_ = msg;
    feedback_stamp_ = now();
  }

  void on_robot_state(const std_msgs::msg::Int16MultiArray & msg)
  {
    std::lock_guard<std::mutex> lock(mutex_);
    robot_state_ = msg;
    robot_state_stamp_ = now();
  }

  void on_arm(std::size_t i, const JointcmdArm & msg, bool left)
  {
    std::lock_guard<std::mutex> lock(mutex_);
    auto & s = sources_[i];
    std::copy(msg.positions.begin(), msg.positions.end(), (left ? s.a : s.b).begin());
    (left ? s.a_valid : s.b_valid) = true;
    on_source_update_locked(i, left ? Group::kA : Group::kB);
  }

  void on_body(std::size_t i, const JointcmdBody & msg)
  {
    std::lock_guard<std::mutex> lock(mutex_);
    std::copy(msg.positions.begin(), msg.positions.end(), sources_[i].body.begin());
    sources_[i].body_valid = true;
    on_source_update_locked(i, Group::kBody);
  }

  void on_head(std::size_t i, const JointcmdHead & msg)
  {
    std::lock_guard<std::mutex> lock(mutex_);
    std::copy(msg.positions.begin(), msg.positions.end(), sources_[i].head.begin());
    sources_[i].head_valid = true;
    on_source_update_locked(i, Group::kHead);
  }

  enum class Group { kA, kB, kBody, kHead };

  // Caller must hold mutex_.
  void on_source_update_locked(std::size_t i, Group group)
  {
    if (static_cast<int>(i) != active_source_ || blending_) {
      return;
    }
    if (initial_output_pending_) {
      start_initial_output_locked();
      return;
    }
    const auto & s = sources_[i];
    switch (group) {
      case Group::kA: output_.a = s.a; output_.a_valid = true; publish_a(output_.a); break;
      case Group::kB: output_.b = s.b; output_.b_valid = true; publish_b(output_.b); break;
      case Group::kBody:
        output_.body = s.body; output_.body_valid = true; publish_body(output_.body); break;
      case Group::kHead:
        output_.head = s.head; output_.head_valid = true; publish_head(output_.head); break;
    }
  }

  // Caller must hold mutex_.
  void start_initial_output_locked()
  {
    const auto & target = sources_[static_cast<std::size_t>(active_source_)];
    if (!target.complete()) {
      return;
    }
    if (!smooth_initial_output_) {
      initial_output_pending_ = false;
      output_ = target;
      publish_snapshot(output_);
      return;
    }
    if (feedback_fresh_locked()) {
      initial_output_pending_ = false;
      begin_blend_locked(feedback_snapshot_locked(), "initial output");
      return;
    }
    if (require_initial_feedback_) {
      RCLCPP_WARN_THROTTLE(get_logger(), *get_clock(), 2000,
        "Waiting for %s before initial joint command mux blend", "fresh joint feedback");
      return;
    }
    RCLCPP_WARN(get_logger(),
      "No joint feedback or previous command available for initial blend; seeding mux output "
      "from active source");
    initial_output_pending_ = false;
    output_ = target;
    publish_snapshot(output_);
  }

  // Caller must hold mutex_.
  void begin_blend_locked(const CommandSnapshot & from, const std::string & reason)
  {
    blend_from_ = from;
    blend_start_ = now();
    blending_ = transition_duration_ > 0.0;
    blend_reason_ = reason;
    publish_seed(from);
    if (blending_) {
      RCLCPP_INFO(get_logger(), "Blending joint command mux output for %.3f s (%s)",
        transition_duration_, blend_reason_.c_str());
    } else {
      output_ = sources_[static_cast<std::size_t>(active_source_)];
      publish_snapshot(output_);
    }
  }

  // Caller must hold mutex_.
  void begin_transition_to_active_source_locked(int old_source)
  {
    if (active_source_ == kIdle) {
      blending_ = false;
      return;
    }
    const auto & target = sources_[static_cast<std::size_t>(active_source_)];
    std::optional<CommandSnapshot> from;
    if (output_.complete()) {
      from = output_;
    } else if (feedback_) {
      from = feedback_snapshot_locked();
    }
    const std::string reason = source_label(old_source) + " -> " + source_label(active_source_);
    if (!from) {
      initial_output_pending_ = true;
      start_initial_output_locked();
      return;
    }
    if (!smooth_on_switch_) {
      publish_seed(*from);
      if (publish_cached_on_switch_ && target.complete()) {
        output_ = target;
        publish_snapshot(output_);
      }
      return;
    }
    initial_output_pending_ = false;
    begin_blend_locked(*from, reason);
  }

  void transition_tick()
  {
    std::lock_guard<std::mutex> lock(mutex_);
    if (initial_output_pending_ && active_source_ != kIdle) {
      start_initial_output_locked();
    }
    if (!blending_ || active_source_ == kIdle) {
      return;
    }
    const auto & target = sources_[static_cast<std::size_t>(active_source_)];
    const double t = std::clamp((now() - blend_start_).seconds() / transition_duration_, 0.0, 1.0);
    const double s = t * t * (3.0 - 2.0 * t);
    CommandSnapshot out = blend_from_;
    if (target.a_valid) {out.a = blend(blend_from_.a, target.a, s);}
    if (target.b_valid) {out.b = blend(blend_from_.b, target.b, s);}
    if (target.body_valid) {out.body = blend(blend_from_.body, target.body, s);}
    if (target.head_valid) {out.head = blend(blend_from_.head, target.head, s);}
    output_ = out;
    output_.a_valid = output_.b_valid = output_.body_valid = true;
    output_.head_valid = blend_from_.head_valid || target.head_valid;
    publish_snapshot(output_);
    if (t >= 1.0) {
      blending_ = false;
      RCLCPP_INFO(get_logger(), "Finished joint command mux blend (%s)", blend_reason_.c_str());
    }
  }

  void handle_switch(
    const std::shared_ptr<rmw_request_id_t> & header,
    const std::shared_ptr<marvin_msgs::srv::Int::Request> & req,
    const std::shared_ptr<marvin_msgs::srv::Int::Response> & res,
    const std::string & service)
  {
    int old_source;
    bool changed = false;
    {
      std::lock_guard<std::mutex> lock(mutex_);
      old_source = active_source_;
      const int64_t data = req->data;
      const bool valid = data >= kIdle && data < static_cast<int64_t>(sources_.size());
      RCLCPP_INFO(get_logger(),
        "[control_trace] event=joint_switch_request service=%s %s data=%lld "
        "normalized_source=%lld old_source=%d(%s)",
        service.c_str(), marvin_qp_controller::service_request_identity(header).c_str(),
        static_cast<long long>(data), static_cast<long long>(valid ? data : -2), old_source,
        source_label(old_source).c_str());
      if (!valid) {
        res->success = false;
        res->error_code = 1;
        res->message = "Invalid source. Valid range is -1 idle or 0.." +
          std::to_string(sources_.size() - 1) + ". Active source remains " +
          std::to_string(active_source_) + " (" + source_label(active_source_) + ")";
      } else if (data != kIdle && old_source == kIdle && !feedback_fresh_locked()) {
        res->success = false;
        res->error_code = 2;
        res->message = "Fresh robot feedback required to leave idle";
      } else if (data != kIdle && data != old_source && !motion_ready_locked()) {
        res->success = false;
        res->error_code = 3;
        res->message = "Movable robot and fresh feedback required to select joint input";
      } else {
        changed = data != old_source;
        active_source_ = static_cast<int>(data);
        if (changed) {
          begin_transition_to_active_source_locked(old_source);
        }
        res->success = true;
        res->error_code = 0;
        res->message = "Active joint command source set to " + std::to_string(active_source_) +
          " (" + source_label(active_source_) + ")";
      }
      RCLCPP_INFO(get_logger(),
        "[control_trace] event=joint_switch_result service=%s %s success=%s old_source=%d "
        "new_source=%d(%s) changed=%s returned_code=%lld waiting=%s blending=%s message='%s'",
        service.c_str(), marvin_qp_controller::service_request_identity(header).c_str(),
        res->success ? "true" : "false", old_source, active_source_,
        source_label(active_source_).c_str(), changed ? "true" : "false",
        static_cast<long long>(res->error_code), initial_output_pending_ ? "true" : "false",
        blending_ ? "true" : "false", res->message.c_str());
    }
    publish_active_source();
  }

  void publish_active_source()
  {
    std_msgs::msg::Int32 msg;
    {
      std::lock_guard<std::mutex> lock(mutex_);
      msg.data = active_source_;
    }
    active_pub_->publish(msg);
    if (input_mode_pub_) {
      input_mode_pub_->publish(msg);
    }
  }

  sensor_msgs::msg::JointState snapshot_to_joint_state(const CommandSnapshot & s) const
  {
    sensor_msgs::msg::JointState js;
    js.header.stamp = now();
    for (int i = 0; i < body_joint_count_; ++i) {
      js.position.push_back(s.body[i]);
    }
    for (int i = 0; i < head_joint_count_; ++i) {
      js.position.push_back(s.head_valid ? s.head[i] : 0.0);
    }
    js.position.insert(js.position.end(), s.a.begin(), s.a.end());
    js.position.insert(js.position.end(), s.b.begin(), s.b.end());
    return js;
  }

  void publish_latest()
  {
    std::lock_guard<std::mutex> lock(mutex_);
    if (!output_.complete()) {
      return;
    }
    latest_pub_->publish(snapshot_to_joint_state(output_));
  }

  void publish_seed(const CommandSnapshot & s) {seed_pub_->publish(snapshot_to_joint_state(s));}

  void publish_a(const std::array<double, 7> & p)
  {
    JointcmdArm m;
    m.header.stamp = now();
    m.positions = p;
    pub_a_->publish(m);
  }
  void publish_b(const std::array<double, 7> & p)
  {
    JointcmdArm m;
    m.header.stamp = now();
    m.positions = p;
    pub_b_->publish(m);
  }
  void publish_body(const std::array<double, 6> & p)
  {
    JointcmdBody m;
    m.header.stamp = now();
    m.positions = p;
    pub_body_->publish(m);
  }
  void publish_head(const std::array<double, 3> & p)
  {
    JointcmdHead m;
    m.header.stamp = now();
    m.positions = p;
    pub_head_->publish(m);
  }
  void publish_snapshot(const CommandSnapshot & s)
  {
    if (s.a_valid) {publish_a(s.a);}
    if (s.b_valid) {publish_b(s.b);}
    if (s.body_valid) {publish_body(s.body);}
    if (s.head_valid && head_joint_count_ > 0) {publish_head(s.head);}
  }

  std::vector<std::string> source_names_;
  std::vector<std::string> source_prefixes_;
  std::string output_prefix_;
  int body_joint_count_{6};
  int head_joint_count_{2};
  bool publish_cached_on_switch_{true};
  double transition_duration_{2.0};
  bool smooth_initial_output_{true};
  bool smooth_on_switch_{true};
  bool require_initial_feedback_{true};
  bool require_robot_movable_{true};
  bool robot_body_active_{true};
  bool robot_lift_active_{false};
  std::vector<int64_t> robot_body_movable_modes_;
  std::vector<int64_t> robot_lift_movable_modes_;
  double feedback_timeout_{0.5};

  std::mutex mutex_;
  int active_source_{kIdle};
  int ik_active_source_{-1};
  std::vector<CommandSnapshot> sources_;
  CommandSnapshot output_;
  bool initial_output_pending_{false};
  bool blending_{false};
  CommandSnapshot blend_from_;
  rclcpp::Time blend_start_{0, 0, RCL_ROS_TIME};
  std::string blend_reason_;
  marvin_qp_controller::FeedbackValidation validator_;
  std::optional<marvin_msgs::msg::Jointfeedback> feedback_;
  std::optional<rclcpp::Time> feedback_stamp_;
  std::optional<std_msgs::msg::Int16MultiArray> robot_state_;
  std::optional<rclcpp::Time> robot_state_stamp_;

  rclcpp::Publisher<JointcmdArm>::SharedPtr pub_a_, pub_b_;
  rclcpp::Publisher<JointcmdBody>::SharedPtr pub_body_;
  rclcpp::Publisher<JointcmdHead>::SharedPtr pub_head_;
  rclcpp::Publisher<sensor_msgs::msg::JointState>::SharedPtr latest_pub_, seed_pub_;
  rclcpp::Publisher<std_msgs::msg::Int32>::SharedPtr active_pub_, input_mode_pub_;
  std::vector<rclcpp::SubscriptionBase::SharedPtr> subs_;
  rclcpp::Subscription<marvin_msgs::msg::Jointfeedback>::SharedPtr feedback_sub_;
  rclcpp::Subscription<std_msgs::msg::Int16MultiArray>::SharedPtr robot_state_sub_;
  rclcpp::Subscription<std_msgs::msg::Int32>::SharedPtr ik_active_sub_;
  rclcpp::Service<marvin_msgs::srv::Int>::SharedPtr switch_srv_, compat_srv_;
  rclcpp::TimerBase::SharedPtr transition_timer_, latest_timer_, status_timer_;
};

int main(int argc, char ** argv)
{
  rclcpp::init(argc, argv);
  rclcpp::spin(std::make_shared<JointCmdMuxNode>());
  rclcpp::shutdown();
  return 0;
}
