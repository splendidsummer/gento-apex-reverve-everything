#include "marvin_qp_controller/qp_controller_ros2_wrapper.hpp"

#include <algorithm>
#include <array>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <memory>
#include <optional>
#include <string>
#include <vector>

#include <ament_index_cpp/get_package_share_directory.hpp>
#include <geometry_msgs/msg/point_stamped.hpp>
#include <geometry_msgs/msg/pose_array.hpp>
#include <geometry_msgs/msg/pose_stamped.hpp>
#include <geometry_msgs/msg/vector3_stamped.hpp>
#include <nav_msgs/msg/odometry.hpp>
#include <rclcpp/rclcpp.hpp>
#include <sensor_msgs/msg/joint_state.hpp>
#include <std_msgs/msg/bool.hpp>
#include <std_msgs/msg/int16_multi_array.hpp>
#include <std_msgs/msg/int32.hpp>
#include <std_srvs/srv/trigger.hpp>
#include <visualization_msgs/msg/marker_array.hpp>

#include "marvin_msgs/msg/ik_request.hpp"
#include "marvin_msgs/msg/ik_result.hpp"
#include "marvin_msgs/msg/jointcmd_arm.hpp"
#include "marvin_msgs/msg/jointcmd_body.hpp"
#include "marvin_msgs/msg/jointcmd_head.hpp"
#include "marvin_msgs/msg/jointfeedback.hpp"
#include "marvin_qp_controller/feedback_validation.hpp"
#include "marvin_qp_controller/ik_request_base_offset.hpp"
#include "marvin_qp_controller/qp_controller_core.hpp"
#include "marvin_qp_controller/wrapper_kinematics_view.hpp"

namespace marvin_qp_controller
{
namespace
{

using marvin_msgs::msg::IKRequest;

constexpr std::array<const char *, 11> kRequestSlots{
  "left_hand", "right_hand", "left_elbow", "right_elbow", "torso", "head", "pelvis",
  "left_foot", "right_foot", "left_knee", "right_knee"};
constexpr std::size_t kSlotLeftHand = 0;
constexpr std::size_t kSlotRightHand = 1;
constexpr std::size_t kSlotLeftElbow = 2;
constexpr std::size_t kSlotRightElbow = 3;
constexpr std::size_t kSlotTorso = 4;
constexpr std::size_t kSlotHead = 5;
constexpr std::size_t kSlotPelvis = 6;
constexpr std::size_t kRobotStateBody = 3;
constexpr std::size_t kRobotStateLift = 4;
constexpr int kArmDof = 7;

double smoothstep(double t)
{
  t = std::clamp(t, 0.0, 1.0);
  return t * t * (3.0 - 2.0 * t);
}

pinocchio::SE3 pose_to_se3(const geometry_msgs::msg::Pose & p)
{
  Eigen::Quaterniond q(p.orientation.w, p.orientation.x, p.orientation.y, p.orientation.z);
  if (q.norm() < 1e-9) {
    q = Eigen::Quaterniond::Identity();
  }
  return pinocchio::SE3(
    q.normalized().toRotationMatrix(), Eigen::Vector3d(p.position.x, p.position.y, p.position.z));
}

geometry_msgs::msg::Pose se3_to_pose(const pinocchio::SE3 & T)
{
  geometry_msgs::msg::Pose p;
  p.position.x = T.translation().x();
  p.position.y = T.translation().y();
  p.position.z = T.translation().z();
  const Eigen::Quaterniond q(T.rotation());
  p.orientation.w = q.w();
  p.orientation.x = q.x();
  p.orientation.y = q.y();
  p.orientation.z = q.z();
  return p;
}

double quat_yaw(const geometry_msgs::msg::Quaternion & q)
{
  return std::atan2(2.0 * (q.w * q.z + q.x * q.y), 1.0 - 2.0 * (q.y * q.y + q.z * q.z));
}

double wrap_angle(double a) {return std::atan2(std::sin(a), std::cos(a));}

}  // namespace

class QPControllerNode : public rclcpp::Node
{
public:
  explicit QPControllerNode(const rclcpp::NodeOptions & options)
  : Node("qp_controller", options)
  {
    declare_parameters();
    QpControllerCore::Options core_options;
    core_options.package_path = ament_index_cpp::get_package_share_directory("marvin_qp_controller");
    core_options.scene_file = mink_scene_file_;
    core_options.ik_tasks_file = ik_tasks_file_;
    core_options.collision_pairs_file = collision_pairs_file_;
    core_options.velocity_limits_file = velocity_limits_file_;
    core_options.dt = 1.0 / control_frequency_hz_;
    core_options.posture_cost = get_parameter("posture_cost").as_double();
    core_options.damping_cost = get_parameter("damping_cost").as_double();
    core_options.kinetic_cost = get_parameter("kinetic_cost").as_double();
    core_options.qp_damping = get_parameter("qp_damping").as_double();
    core_options.qp_solver = get_parameter("qp_solver").as_string();
    core_options.collision_minimum_distance =
      get_parameter("collision_minimum_distance").as_double();
    core_options.collision_detection_distance =
      get_parameter("collision_detection_distance").as_double();
    core_ = std::make_unique<QpControllerCore>(core_options);

    nq_ = core_->model().nq;
    nv_ = core_->model().nv;
    head_joint_count_ = ik_head_joint_count_ >= 0 ?
      ik_head_joint_count_ : nv_ - body_joint_num_ - 2 * kArmDof;
    if (body_joint_num_ < 0 || head_joint_count_ < 0 ||
      body_joint_num_ + head_joint_count_ + 2 * kArmDof != nq_ || nq_ != nv_)
    {
      throw std::runtime_error(
              "model layout mismatch: nq=" + std::to_string(nq_) + " body=" +
              std::to_string(body_joint_num_) + " head=" + std::to_string(head_joint_count_));
    }
    arm_a_begin_ = body_joint_num_ + head_joint_count_;
    arm_b_begin_ = arm_a_begin_ + kArmDof;

    std::string view_error;
    std::vector<std::string> tracked(kRequestSlots.begin(), kRequestSlots.end());
    if (!view_.initialize(mink_scene_file_, core_options.package_path, ik_tasks_file_, tracked,
      &view_error))
    {
      throw std::runtime_error("kinematics view: " + view_error);
    }

    base_offset_.configure(
      support_frame_enabled_, support_frame_filter_alpha_, support_frame_use_z_,
      ik_request_default_frame_, support_frame_source_, support_frame_use_yaw_);
    base_offset_.configure_closure(base_closure_enabled_);

    output_q_.assign(core_->q().data(), core_->q().data() + nq_);
    smoother_q_ = output_q_;
    smoother_v_.assign(nq_, 0.0);
    hold_mask_.assign(nv_, false);
    group_engaged_since_.fill(std::nullopt);

    create_interfaces();
    RCLCPP_INFO(get_logger(),
      "QP controller: nq=%d body=%d head=%d, %.1f Hz, output prefix '%s', go_home %s",
      nq_, body_joint_num_, head_joint_count_, control_frequency_hz_,
      joint_cmd_output_prefix_.c_str(), require_go_home_on_startup_ ? "required" : "optional");
  }

private:
  enum Group { kGroupLeft = 0, kGroupRight, kGroupBody, kGroupHead, kGroupCount };

  void declare_parameters()
  {
    declare_parameter<bool>("enable_viewer", false);
    debug_ = declare_parameter<bool>("debug", false);
    declare_parameter<std::string>("collision_pairs", "");
    collision_pairs_file_ = declare_parameter<std::string>("collision_pairs_file", "");
    velocity_limits_file_ = declare_parameter<std::string>("velocity_limits_file", "");
    mink_scene_file_ = declare_parameter<std::string>("mink_scene_file", "scene_teleop_ultra.xml");
    ik_tasks_file_ = declare_parameter<std::string>("ik_tasks_file", "ik_tasks.yaml");
    declare_parameter<std::string>("left_hand_target", "left_tool_target");
    declare_parameter<std::string>("right_hand_target", "right_tool_target");
    declare_parameter<std::string>("torso_target", "torso_target");
    declare_parameter<std::string>("pelvis_target", "pelvis_target");
    declare_parameter<std::string>("head_target", "head_target");
    declare_parameter<std::string>("com_target", "com_marker");

    ik_request_topic_ = declare_parameter<std::string>("ik_request_topic", "control/ik_request");
    ik_result_topic_ = declare_parameter<std::string>("ik_result_topic", "control/ik_result");
    publish_ik_result_ = declare_parameter<bool>("publish_ik_result", false);
    publish_joint_cmd_ = declare_parameter<bool>("publish_joint_cmd", true);
    control_frequency_hz_ = std::max(declare_parameter<double>("control_frequency_hz", 500.0), 1.0);
    joint_cmd_output_prefix_ =
      declare_parameter<std::string>("joint_cmd_output_prefix", "control/qp_controller");

    ik_mux_active_topic_ = declare_parameter<std::string>(
      "ik_request_mux_active_source_topic", "info/ik_request_mux/active_source");
    vr_connected_topic_ = declare_parameter<std::string>("vr_connected_topic", "info/vr_connected");
    require_vr_connected_ = declare_parameter<bool>("require_vr_connected_for_teleop", false);
    teleop_mode_topic_ = declare_parameter<std::string>("teleop_mode_topic", "info/teleop_motion_mode");
    body_pose_mode_topic_ = declare_parameter<std::string>("body_pose_mode_topic", "info/body_pose_mode");
    mode_full_body_ = declare_parameter<int64_t>("teleop_full_body_mode_value", 0);
    mode_arms_only_ = declare_parameter<int64_t>("teleop_arms_only_mode_value", 1);
    mode_arms_head_ = declare_parameter<int64_t>("teleop_arms_head_mode_value", 2);
    mode_arms_body_ = declare_parameter<int64_t>("teleop_arms_body_mode_value", 3);
    teleop_ik_source_index_ = declare_parameter<int64_t>("teleop_ik_source_index", 1);
    body_height_only_ = declare_parameter<bool>("body_height_only", false);
    declare_parameter<bool>("use_incremental_hand_targets", false);
    full_body_transition_ = declare_parameter<double>("teleop_full_body_transition_duration", 1.0);
    ik_request_timeout_ = declare_parameter<double>("ik_request_timeout", 0.2);
    teleop_hold_disarm_delay_ = declare_parameter<double>("teleop_hold_disarm_delay", 0.3);
    output_ramp_duration_ = declare_parameter<double>("joint_cmd_output_ramp_duration", 2.0);

    go_home_joint_speed_ = declare_parameter<double>("go_home_joint_speed", 0.3);
    go_home_min_duration_ = declare_parameter<double>("go_home_min_duration", 1.0);
    require_go_home_on_startup_ = declare_parameter<bool>("require_go_home_on_startup", true);
    smoother_w_ = declare_parameter<double>("joint_smoother_w", 0.0);
    smoother_z_ = declare_parameter<double>("joint_smoother_z", 1.0);

    feedback_topic_ = declare_parameter<std::string>("robot_joint_feedback_topic", "info/joint_feedback");
    sync_from_feedback_on_startup_ = declare_parameter<bool>("sync_from_robot_feedback_on_startup", true);
    require_robot_movable_ = declare_parameter<bool>("require_robot_movable_for_ik_request", false);
    joint_mux_active_topic_ = declare_parameter<std::string>(
      "joint_cmd_mux_active_source_topic", "info/joint_cmd_mux/active_source");
    joint_mux_latest_topic_ = declare_parameter<std::string>(
      "joint_cmd_mux_latest_joint_cmd_topic", "info/joint_cmd_mux/latest_joint_cmd");
    joint_mux_seed_topic_ = declare_parameter<std::string>(
      "joint_cmd_mux_switch_seed_joint_cmd_topic", "info/joint_cmd_mux/switch_seed_joint_cmd");
    joint_mux_qp_source_ = declare_parameter<int64_t>("joint_cmd_mux_qp_source_index", 0);
    sync_from_latest_on_startup_ = declare_parameter<bool>("sync_from_latest_joint_cmd_on_startup", true);
    sync_on_qp_mux_switch_ = declare_parameter<bool>("sync_on_qp_mux_switch", true);

    body_joint_num_ = static_cast<int>(declare_parameter<int64_t>("body_joint_num", 6));
    robot_body_active_ = declare_parameter<bool>("robot_body_active", true);
    robot_lift_active_ = declare_parameter<bool>("robot_lift_active", false);
    body_movable_modes_ = declare_parameter<std::vector<int64_t>>("robot_body_movable_modes", {1, 2});
    lift_movable_modes_ = declare_parameter<std::vector<int64_t>>("robot_lift_movable_modes", {1});
    require_joint_cmd_mux_ = declare_parameter<bool>("require_joint_cmd_mux", false);
    robot_feedback_timeout_ = declare_parameter<double>("robot_feedback_timeout", 0.5);
    ik_head_joint_count_ = static_cast<int>(declare_parameter<int64_t>("ik_head_joint_count", -1));

    support_frame_enabled_ = declare_parameter<bool>("support_frame_enabled", true);
    support_frame_filter_alpha_ = declare_parameter<double>("support_frame_filter_alpha", 0.2);
    support_frame_use_z_ = declare_parameter<bool>("support_frame_use_z", false);
    support_frame_use_yaw_ = declare_parameter<bool>("support_frame_use_yaw", false);
    base_teleop_mode_topic_ =
      declare_parameter<std::string>("base_teleop_mode_topic", "/info/base_teleop/active_mode");
    base_teleop_reanchor_topic_ =
      declare_parameter<std::string>("base_teleop_reanchor_topic", "/info/base_teleop/reanchor_seq");

    base_closure_enabled_ = declare_parameter<bool>("base_closure_enabled", false);
    base_odom_topic_ = declare_parameter<std::string>("base_local_odom_topic", "/info/base_local_odom");
    base_closure_error_topic_ =
      declare_parameter<std::string>("base_closure_error_topic", "info/base_closure_error");
    base_odom_filter_alpha_ = declare_parameter<double>("base_odom_filter_alpha", 0.35);
    base_odom_timeout_ = declare_parameter<double>("base_odom_timeout", 0.3);
    base_odom_extrapolation_limit_ = declare_parameter<double>("base_odom_extrapolation_limit", 0.01);
    base_closure_fade_time_ = declare_parameter<double>("base_closure_fade_time", 0.5);
    base_closure_max_radius_ = declare_parameter<double>("base_closure_max_radius", 0.25);
    base_closure_max_yaw_ = declare_parameter<double>("base_closure_max_yaw", M_PI_2);
    base_odom_jump_translation_ = declare_parameter<double>("base_odom_jump_translation", 0.5);
    base_odom_jump_yaw_ = declare_parameter<double>("base_odom_jump_yaw", M_PI_4);
    base_closure_body_energy_scale_ = declare_parameter<double>("base_closure_body_energy_scale", 0.25);

    support_frame_source_ = declare_parameter<std::string>("support_frame_source", "foot_midpoint");
    ik_request_default_frame_ = declare_parameter<std::string>("ik_request_default_frame", "base_link");

    marker_topic_ = declare_parameter<std::string>("support_frame_marker_topic", "info/collision_marker");
    visual_output_frame_ = declare_parameter<std::string>("visual_output_frame", "base_link");
    base_pose_frame_ = declare_parameter<std::string>("base_pose_frame", "tracking_base_link");
    base_pose_topic_ = declare_parameter<std::string>("base_pose_topic", "info/base_pose");
    upper_body_result_topic_ =
      declare_parameter<std::string>("upper_body_ik_result_topic", "info/upper_body_ik_result");
    upper_body_markers_topic_ =
      declare_parameter<std::string>("upper_body_ik_markers_topic", "info/upper_body_ik_markers");
    visual_debug_rate_hz_ = declare_parameter<double>("visual_debug_rate_hz", 20.0);
    publish_zmp_debug_ = declare_parameter<bool>("publish_zmp_debug", false);

    declare_parameter<double>("posture_cost", 0.5);
    declare_parameter<double>("damping_cost", 0.2);
    declare_parameter<double>("kinetic_cost", 1.0e-4);
    declare_parameter<double>("qp_damping", 1.0e-6);
    declare_parameter<std::string>("qp_solver", "daqp");
    declare_parameter<double>("collision_minimum_distance", 0.005);
    declare_parameter<double>("collision_detection_distance", 0.15);
  }

  void create_interfaces()
  {
    const auto latched = rclcpp::QoS(1).reliable().transient_local();
    const std::string p = joint_cmd_output_prefix_;
    pub_a_ = create_publisher<marvin_msgs::msg::JointcmdArm>(p + "/joint_cmd_A", 10);
    pub_b_ = create_publisher<marvin_msgs::msg::JointcmdArm>(p + "/joint_cmd_B", 10);
    pub_body_ = create_publisher<marvin_msgs::msg::JointcmdBody>(p + "/joint_cmd_body", 10);
    pub_head_ = create_publisher<marvin_msgs::msg::JointcmdHead>(p + "/joint_cmd_head", 10);
    if (publish_ik_result_) {
      ik_result_pub_ = create_publisher<marvin_msgs::msg::IKResult>(ik_result_topic_, 10);
    }
    base_pose_pub_ = create_publisher<geometry_msgs::msg::PoseStamped>(base_pose_topic_, 10);
    upper_body_pub_ = create_publisher<geometry_msgs::msg::PoseArray>(upper_body_result_topic_, 10);
    upper_body_markers_pub_ =
      create_publisher<visualization_msgs::msg::MarkerArray>(upper_body_markers_topic_, 10);
    marker_pub_ = create_publisher<visualization_msgs::msg::MarkerArray>(marker_topic_, 10);
    closure_error_pub_ =
      create_publisher<geometry_msgs::msg::Vector3Stamped>(base_closure_error_topic_, 10);
    if (publish_zmp_debug_) {
      zmp_pub_ = create_publisher<geometry_msgs::msg::PointStamped>("info/zmp", 10);
    }

    ik_sub_ = create_subscription<IKRequest>(ik_request_topic_, 10,
        [this](IKRequest::ConstSharedPtr m) {
          pending_request_ = *m;
          last_request_time_ = now();
        });
    feedback_sub_ = create_subscription<marvin_msgs::msg::Jointfeedback>(
      feedback_topic_, rclcpp::SensorDataQoS(),
      [this](marvin_msgs::msg::Jointfeedback::ConstSharedPtr m) {on_feedback(*m);});
    robot_state_sub_ = create_subscription<std_msgs::msg::Int16MultiArray>(
      "info/robot_state", 10, [this](std_msgs::msg::Int16MultiArray::ConstSharedPtr m) {
        robot_state_ = *m;
        robot_state_time_ = now();
      });
    ik_mux_sub_ = create_subscription<std_msgs::msg::Int32>(ik_mux_active_topic_, latched,
        [this](std_msgs::msg::Int32::ConstSharedPtr m) {ik_mux_active_ = m->data;});
    joint_mux_sub_ = create_subscription<std_msgs::msg::Int32>(joint_mux_active_topic_, latched,
        [this](std_msgs::msg::Int32::ConstSharedPtr m) {on_joint_mux_active(m->data);});
    latest_cmd_sub_ = create_subscription<sensor_msgs::msg::JointState>(joint_mux_latest_topic_, 10,
        [this](sensor_msgs::msg::JointState::ConstSharedPtr m) {latest_joint_cmd_ = m->position;});
    seed_sub_ = create_subscription<sensor_msgs::msg::JointState>(joint_mux_seed_topic_, latched,
        [this](sensor_msgs::msg::JointState::ConstSharedPtr m) {switch_seed_ = m->position;});
    vr_sub_ = create_subscription<std_msgs::msg::Bool>(vr_connected_topic_, latched,
        [this](std_msgs::msg::Bool::ConstSharedPtr m) {vr_connected_ = m->data;});
    teleop_mode_sub_ = create_subscription<std_msgs::msg::Int32>(teleop_mode_topic_, latched,
        [this](std_msgs::msg::Int32::ConstSharedPtr m) {teleop_mode_ = m->data;});
    body_pose_mode_sub_ = create_subscription<std_msgs::msg::Int32>(body_pose_mode_topic_, latched,
        [this](std_msgs::msg::Int32::ConstSharedPtr m) {body_pose_mode_ = m->data;});
    base_mode_sub_ = create_subscription<std_msgs::msg::Int32>(base_teleop_mode_topic_, latched,
        [this](std_msgs::msg::Int32::ConstSharedPtr m) {base_teleop_mode_ = m->data;});
    base_reanchor_sub_ = create_subscription<std_msgs::msg::Int32>(base_teleop_reanchor_topic_, 10,
        [this](std_msgs::msg::Int32::ConstSharedPtr m) {
          if (m->data != base_reanchor_seq_) {
            base_reanchor_seq_ = m->data;
            reset_base_closure();
          }
        });
    if (base_closure_enabled_) {
      odom_sub_ = create_subscription<nav_msgs::msg::Odometry>(base_odom_topic_,
          rclcpp::SensorDataQoS(),
          [this](nav_msgs::msg::Odometry::ConstSharedPtr m) {on_base_odom(*m);});
    }
    go_home_srv_ = create_service<std_srvs::srv::Trigger>("control/go_home",
        [this](const std::shared_ptr<std_srvs::srv::Trigger::Request>,
        std::shared_ptr<std_srvs::srv::Trigger::Response> res) {handle_go_home(res);});

    timer_ = create_wall_timer(
      std::chrono::nanoseconds(static_cast<int64_t>(1e9 / control_frequency_hz_)),
      [this]() {ik_step();});
  }

  // ---------------------------------------------------------------- inputs

  void on_feedback(const marvin_msgs::msg::Jointfeedback & msg)
  {
    const int64_t steady_ns = std::chrono::duration_cast<std::chrono::nanoseconds>(
      std::chrono::steady_clock::now().time_since_epoch()).count();
    if (!feedback_validation_.accept(msg, steady_ns)) {
      RCLCPP_WARN_THROTTLE(get_logger(), *get_clock(), 2000, "Ignoring robot feedback: %s",
        feedback_validation_.reason());
      return;
    }
    feedback_ = msg;
    feedback_time_ = now();
  }

  void on_joint_mux_active(int source)
  {
    const bool was_qp = joint_mux_active_ == joint_mux_qp_source_;
    joint_mux_active_ = source;
    if (!was_qp && source == joint_mux_qp_source_ && sync_on_qp_mux_switch_ && output_started_) {
      pending_mux_switch_sync_ = true;
    }
  }

  void on_base_odom(const nav_msgs::msg::Odometry & msg)
  {
    const double x = msg.pose.pose.position.x;
    const double y = msg.pose.pose.position.y;
    const double yaw = quat_yaw(msg.pose.pose.orientation);
    if (odom_filtered_) {
      const double dx = x - (*odom_filtered_)[0];
      const double dy = y - (*odom_filtered_)[1];
      const double dyaw = wrap_angle(yaw - (*odom_filtered_)[2]);
      if (std::hypot(dx, dy) > base_odom_jump_translation_ || std::abs(dyaw) > base_odom_jump_yaw_) {
        RCLCPP_WARN(get_logger(), "base odometry jump (%.3f m, %.3f rad); re-anchoring closure",
          std::hypot(dx, dy), dyaw);
        reset_base_closure();
        odom_filtered_ = std::array<double, 3>{x, y, yaw};
      } else {
        const double a = std::clamp(base_odom_filter_alpha_, 0.0, 1.0);
        (*odom_filtered_)[0] += a * dx;
        (*odom_filtered_)[1] += a * dy;
        (*odom_filtered_)[2] = wrap_angle((*odom_filtered_)[2] + a * dyaw);
      }
    } else {
      odom_filtered_ = std::array<double, 3>{x, y, yaw};
    }
    odom_time_ = now();
  }

  // ---------------------------------------------------------------- gates

  bool feedback_fresh() const
  {
    return feedback_ && feedback_time_ &&
           (now() - *feedback_time_).seconds() <= robot_feedback_timeout_;
  }

  bool robot_movable() const
  {
    if (!robot_state_ || !robot_state_time_ ||
      (now() - *robot_state_time_).seconds() > robot_feedback_timeout_)
    {
      return false;
    }
    const auto & d = robot_state_->data;
    const auto in = [](int64_t v, const std::vector<int64_t> & modes) {
        return std::find(modes.begin(), modes.end(), v) != modes.end();
      };
    if (robot_body_active_ && (d.size() <= kRobotStateBody || !in(d[kRobotStateBody], body_movable_modes_))) {
      return false;
    }
    if (robot_lift_active_ && (d.size() <= kRobotStateLift || !in(d[kRobotStateLift], lift_movable_modes_))) {
      return false;
    }
    return true;
  }

  bool control_authority() const
  {
    if (require_joint_cmd_mux_ && joint_mux_active_ != joint_mux_qp_source_) {
      return false;
    }
    if (!feedback_fresh()) {
      return false;
    }
    return !require_robot_movable_ || robot_movable();
  }

  bool ik_source_selected() const
  {
    return ik_mux_active_ < 0 || ik_mux_active_ == teleop_ik_source_index_;
  }

  // ---------------------------------------------------------------- sync

  std::vector<double> feedback_positions() const
  {
    std::vector<double> q;
    q.reserve(nq_);
    for (int i = 0; i < body_joint_num_; ++i) {
      q.push_back(feedback_->body_positions[i]);
    }
    for (int i = 0; i < head_joint_count_; ++i) {
      q.push_back(feedback_->head_positions[i]);
    }
    q.insert(q.end(), feedback_->arm_positions.begin(), feedback_->arm_positions.end());
    return q;
  }

  void sync_core(const std::vector<double> & q, const char * reason)
  {
    if (static_cast<int>(q.size()) < nq_ || !core_->sync_configuration_from_positions(q)) {
      return;
    }
    output_q_.assign(core_->q().data(), core_->q().data() + nq_);
    smoother_q_ = output_q_;
    smoother_v_.assign(nq_, 0.0);
    core_->anchor_tasks_to_configuration(false);
    hold_mask_.assign(nv_, false);
    core_->set_joint_hold_mask(hold_mask_, output_q_);
    output_ramp_start_ = now();
    group_engaged_since_.fill(std::nullopt);
    base_offset_.reset();
    RCLCPP_INFO(get_logger(), "Synced QP configuration from %s", reason);
  }

  void sync_from_robot(const char * reason)
  {
    if (feedback_) {
      sync_core(feedback_positions(), reason);
    }
  }

  // ---------------------------------------------------------------- go home

  void handle_go_home(const std::shared_ptr<std_srvs::srv::Trigger::Response> & res)
  {
    if (!control_authority()) {
      res->success = false;
      res->message = "control/go_home: control authority or robot feedback unavailable";
      return;
    }
    if (!output_started_) {
      sync_from_robot("robot feedback before go_home");
      output_started_ = true;
    }
    go_home_from_ = output_q_;
    double max_delta = 0.0;
    for (int i = 0; i < nq_; ++i) {
      max_delta = std::max(max_delta, std::abs(core_->home_q()[i] - go_home_from_[i]));
    }
    go_home_duration_ = std::max(go_home_min_duration_,
        go_home_joint_speed_ > 0.0 ? max_delta / go_home_joint_speed_ : 0.0);
    go_home_start_ = now();
    go_home_active_ = true;
    res->success = true;
    res->message = "control/go_home: moving to home in " + std::to_string(go_home_duration_) + " s";
    RCLCPP_INFO(get_logger(), "%s", res->message.c_str());
  }

  void cancel_go_home(const char * reason)
  {
    if (go_home_active_) {
      go_home_active_ = false;
      RCLCPP_WARN(get_logger(), "control/go_home cancelled: %s", reason);
    }
  }

  void go_home_step()
  {
    const double t = (now() - go_home_start_).seconds() / std::max(go_home_duration_, 1e-6);
    const double s = smoothstep(t);
    std::vector<double> q(nq_);
    for (int i = 0; i < nq_; ++i) {
      q[i] = go_home_from_[i] + (core_->home_q()[i] - go_home_from_[i]) * s;
    }
    output_q_ = q;
    smoother_q_ = q;
    smoother_v_.assign(nq_, 0.0);
    publish_joint_commands(q);
    if (t >= 1.0) {
      go_home_active_ = false;
      go_home_done_ = true;
      core_->sync_configuration_from_positions(q);
      core_->anchor_tasks_to_configuration(false);
      teleop_rearm_required_ = true;
      RCLCPP_INFO(get_logger(), "control/go_home: completed, QP output enabled, waiting for IK stream");
      RCLCPP_INFO(get_logger(), "Go home completed: teleop requires a fresh disarm/re-arm sequence");
    }
  }

  // ---------------------------------------------------------------- requests

  bool scope_allows_slot(std::size_t slot) const
  {
    const int64_t m = teleop_mode_;
    const bool body_locked = m == mode_arms_only_ || m == mode_arms_head_;
    const bool head_locked = m == mode_arms_only_ || m == mode_arms_body_;
    if (slot == kSlotHead) {
      return !head_locked;
    }
    if (slot == kSlotTorso || slot == kSlotPelvis || slot > kSlotPelvis) {
      return !body_locked;
    }
    return true;
  }

  pinocchio::SE3 request_frame_to_world(const std::string & frame) const
  {
    if (frame.empty() || frame == "world") {
      return pinocchio::SE3::Identity();
    }
    const auto T = view_.frame_world_pose(frame);
    return T ? *T : pinocchio::SE3::Identity();
  }

  void apply_ik_request_locked(const IKRequest & msg)
  {
    const bool armed = msg.available[kSlotLeftHand] || msg.available[kSlotRightHand];
    if (!armed) {
      teleop_rearm_required_ = false;
    }
    request_armed_ = armed && !teleop_rearm_required_;
    hand_armed_[0] = request_armed_ && msg.available[kSlotLeftHand];
    hand_armed_[1] = request_armed_ && msg.available[kSlotRightHand];
    if (!request_armed_) {
      return;
    }

    const std::string frame = base_offset_.resolve_request_frame(msg);
    base_offset_.set_yaw_active(support_frame_use_yaw_);
    base_offset_.update_from_request(msg, frame);
    const pinocchio::SE3 T_world_frame = request_frame_to_world(frame);
    const geometry_msgs::msg::Pose * poses[11] = {
      &msg.left_hand_pose, &msg.right_hand_pose, &msg.left_elbow_pose, &msg.right_elbow_pose,
      &msg.torso_pose, &msg.head_pose, &msg.pelvis_pose, &msg.left_foot_pose,
      &msg.right_foot_pose, &msg.left_knee_pose, &msg.right_knee_pose};

    std::optional<pinocchio::SE3> torso_world;
    if (msg.available[kSlotTorso] && scope_allows_slot(kSlotTorso)) {
      torso_world = T_world_frame * base_offset_.session_to_control(
        base_offset_.request_to_session(pose_to_se3(msg.torso_pose)));
    }
    const auto torso_frame = core_->task_frame_name("torso");

    for (std::size_t slot = 0; slot < kRequestSlots.size(); ++slot) {
      const std::string name = kRequestSlots[slot];
      if (!core_->task_frame_name(name)) {
        continue;
      }
      if ((slot == kSlotLeftHand || slot == kSlotLeftElbow) && !hand_armed_[0]) {
        continue;
      }
      if ((slot == kSlotRightHand || slot == kSlotRightElbow) && !hand_armed_[1]) {
        continue;
      }
      if (!msg.available[slot] || !scope_allows_slot(slot)) {
        continue;
      }
      const pinocchio::SE3 session = base_offset_.request_to_session(pose_to_se3(*poses[slot]));
      pinocchio::SE3 world = T_world_frame * base_offset_.session_to_control(session);
      if (body_height_only_ && (slot == kSlotTorso || slot == kSlotPelvis)) {
        const auto current = view_.task_world_pose(name);
        if (current) {
          const double z = world.translation().z();
          world = *current;
          world.translation().z() = z;
        }
      }
      const auto root = core_->task_root_name(name);
      if (torso_world && root && !root->empty() && torso_frame && *root == *torso_frame) {
        core_->set_named_task_relative_target(name, torso_world->actInv(world));
      } else {
        core_->set_named_task_target(name, world, true);
      }
    }
  }

  // ------------------------------------------------------- engagement limits

  std::pair<int, int> group_range(int group) const
  {
    switch (group) {
      case kGroupLeft: return {arm_a_begin_, arm_a_begin_ + kArmDof};
      case kGroupRight: return {arm_b_begin_, arm_b_begin_ + kArmDof};
      case kGroupBody: return {0, body_joint_num_};
      default: return {body_joint_num_, body_joint_num_ + head_joint_count_};
    }
  }

  void update_motion_scope_locked()
  {
    const int64_t m = teleop_mode_;
    int begin = 0;
    int end = 0;
    if (m == mode_arms_only_) {
      end = body_joint_num_ + head_joint_count_;
    } else if (m == mode_arms_head_) {
      end = body_joint_num_;
    } else if (m == mode_arms_body_) {
      begin = body_joint_num_;
      end = body_joint_num_ + head_joint_count_;
    }
    if (m != applied_teleop_mode_) {
      const int old_begin = locked_begin_;
      const int old_end = locked_end_;
      core_->set_locked_velocity_range(begin, end);
      locked_begin_ = begin;
      locked_end_ = end;
      applied_teleop_mode_ = m;
      if (old_end > old_begin && !(begin <= old_begin && end >= old_end)) {
        unlock_begin_ = old_begin;
        unlock_end_ = old_end;
        unlock_start_ = now();
      }
      if (m != mode_full_body_) {
        for (const char * name : {"torso", "pelvis", "head", "com"}) {
          core_->anchor_named_task_to_configuration(name);
        }
      }
    }
    if (unlock_start_) {
      const double t = full_body_transition_ > 0.0 ?
        (now() - *unlock_start_).seconds() / full_body_transition_ : 1.0;
      core_->set_velocity_limit_range_scale(unlock_begin_, unlock_end_, smoothstep(t));
      if (t >= 1.0) {
        core_->set_velocity_limit_range_scale(0, 0, 1.0);
        unlock_start_.reset();
      }
    }
  }

  void update_teleop_engagement_limits_locked()
  {
    const rclcpp::Time t_now = now();
    const bool engaged[kGroupCount] = {hand_armed_[0], hand_armed_[1], request_armed_, request_armed_};
    bool hold_changed = false;
    for (int g = 0; g < kGroupCount; ++g) {
      const auto [b, e] = group_range(g);
      if (engaged[g]) {
        if (!group_engaged_since_[g]) {
          group_engaged_since_[g] = t_now;
          if (g == kGroupLeft || g == kGroupRight) {
            RCLCPP_INFO(get_logger(), "teleop takeover: %s arm engaged", g == kGroupLeft ? "left" : "right");
          }
        }
        group_disengaged_since_[g].reset();
        const double t = output_ramp_duration_ > 0.0 ?
          (t_now - *group_engaged_since_[g]).seconds() / output_ramp_duration_ : 1.0;
        const double s = smoothstep(t);
        for (int i = b; i < e; ++i) {
          core_->set_joint_velocity_limit_scale(i, std::max(s, 1e-3));
          if (hold_mask_[i]) {
            hold_mask_[i] = false;
            hold_changed = true;
          }
        }
      } else {
        group_engaged_since_[g].reset();
        if (!group_disengaged_since_[g]) {
          group_disengaged_since_[g] = t_now;
        }
        if ((g == kGroupLeft || g == kGroupRight) &&
          (t_now - *group_disengaged_since_[g]).seconds() >= teleop_hold_disarm_delay_)
        {
          for (int i = b; i < e; ++i) {
            if (!hold_mask_[i]) {
              hold_mask_[i] = true;
              hold_changed = true;
            }
          }
          core_->anchor_named_task_to_configuration(g == kGroupLeft ? "left_hand" : "right_hand");
          core_->anchor_named_task_to_configuration(g == kGroupLeft ? "left_elbow" : "right_elbow");
        }
      }
    }
    if (hold_changed) {
      core_->set_joint_hold_mask(hold_mask_, output_q_);
      RCLCPP_INFO(get_logger(), "teleop takeover hold: left=%s right=%s",
        hold_mask_[arm_a_begin_] ? "held" : "free", hold_mask_[arm_b_begin_] ? "held" : "free");
    }
  }

  // ------------------------------------------------------------ base closure

  void reset_base_closure()
  {
    odom_reference_.reset();
    base_offset_.reset_closure_reference();
  }

  void update_base_closure_weight_transition_locked()
  {
    const bool want = base_closure_enabled_ && base_teleop_mode_ != 0 && request_armed_ &&
      odom_filtered_ && odom_time_ && (now() - *odom_time_).seconds() <= base_odom_timeout_;
    if (want != closure_active_) {
      closure_active_ = want;
      closure_transition_start_ = now();
      base_offset_.set_closure_active(want);
      if (want) {
        odom_reference_ = odom_filtered_;
      } else {
        odom_reference_.reset();
      }
    }
    const double t = base_closure_fade_time_ > 0.0 ?
      (now() - closure_transition_start_).seconds() / base_closure_fade_time_ : 1.0;
    const double s = smoothstep(t);
    const double w = closure_active_ ? s : 1.0 - s;
    core_->set_mechanical_energy_prefix_scale(
      body_joint_num_, 1.0 + (base_closure_body_energy_scale_ - 1.0) * w);
  }

  void refresh_base_closure_targets_locked()
  {
    if (!closure_active_ || !odom_reference_ || !odom_filtered_) {
      return;
    }
    const auto & ref = *odom_reference_;
    const auto & cur = *odom_filtered_;
    const double c = std::cos(ref[2]);
    const double s = std::sin(ref[2]);
    double dx = c * (cur[0] - ref[0]) + s * (cur[1] - ref[1]);
    double dy = -s * (cur[0] - ref[0]) + c * (cur[1] - ref[1]);
    double dyaw = wrap_angle(cur[2] - ref[2]);
    const double r = std::hypot(dx, dy);
    if (r > base_closure_max_radius_ && r > 0.0) {
      dx *= base_closure_max_radius_ / r;
      dy *= base_closure_max_radius_ / r;
    }
    dyaw = std::clamp(dyaw, -base_closure_max_yaw_, base_closure_max_yaw_);
    base_offset_.set_measured_base_pose(dx, dy, dyaw);
    geometry_msgs::msg::Vector3Stamped err;
    err.header.stamp = now();
    err.header.frame_id = visual_output_frame_;
    err.vector.x = dx;
    err.vector.y = dy;
    err.vector.z = dyaw;
    closure_error_pub_->publish(err);
  }

  // ---------------------------------------------------------------- output

  std::vector<double> smooth_output(const std::vector<double> & q)
  {
    if (smoother_w_ <= 0.0) {
      smoother_q_ = q;
      return q;
    }
    const double dt = 1.0 / control_frequency_hz_;
    const double w = smoother_w_;
    for (int i = 0; i < nq_; ++i) {
      const double acc = w * w * (q[i] - smoother_q_[i]) - 2.0 * smoother_z_ * w * smoother_v_[i];
      smoother_v_[i] += acc * dt;
      smoother_q_[i] += smoother_v_[i] * dt;
    }
    return smoother_q_;
  }

  void publish_joint_commands(const std::vector<double> & q_raw)
  {
    if (!publish_joint_cmd_) {
      return;
    }
    // The QP keeps q within limits only up to solver tolerance; a joint resting
    // on a limit (Skye waist_joint_2 at home is at its upper bound 0) would
    // otherwise trip marvin_robot_node's exact range check every cycle.
    std::vector<double> q = q_raw;
    const auto & model = core_->model();
    for (int i = 0; i < nq_ && i < model.nq; ++i) {
      const double lo = model.lowerPositionLimit[i];
      const double hi = model.upperPositionLimit[i];
      if (std::isfinite(lo) && std::isfinite(hi) && lo <= hi) {
        q[i] = std::clamp(q[i], lo, hi);
      }
    }
    const auto stamp = now();
    marvin_msgs::msg::JointcmdArm a, b;
    marvin_msgs::msg::JointcmdBody body;
    marvin_msgs::msg::JointcmdHead head;
    a.header.stamp = b.header.stamp = body.header.stamp = head.header.stamp = stamp;
    for (int i = 0; i < kArmDof; ++i) {
      a.positions[i] = q[arm_a_begin_ + i];
      b.positions[i] = q[arm_b_begin_ + i];
    }
    for (int i = 0; i < body_joint_num_ && i < 6; ++i) {
      body.positions[i] = q[i];
    }
    for (int i = 0; i < head_joint_count_ && i < 3; ++i) {
      head.positions[i] = q[body_joint_num_ + i];
    }
    pub_a_->publish(a);
    pub_b_->publish(b);
    if (body_joint_num_ > 0) {
      pub_body_->publish(body);
    }
    if (head_joint_count_ > 0) {
      pub_head_->publish(head);
    }
  }

  void publish_ik_result(const std::vector<double> & q, bool ok)
  {
    if (!ik_result_pub_) {
      return;
    }
    marvin_msgs::msg::IKResult r;
    r.header.stamp = now();
    r.header.frame_id = visual_output_frame_;
    r.available.fill(ok);
    for (std::size_t j = 1; j < core_->model().names.size(); ++j) {
      r.joint_state.name.push_back(core_->model().names[j]);
    }
    r.joint_state.position = q;
    ik_result_pub_->publish(r);
  }

  void publish_visual_debug()
  {
    if (visual_debug_rate_hz_ <= 0.0) {
      return;
    }
    const auto t_now = now();
    if (last_visual_time_ && (t_now - *last_visual_time_).seconds() < 1.0 / visual_debug_rate_hz_) {
      return;
    }
    last_visual_time_ = t_now;
    view_.sync_configuration(output_q_);

    geometry_msgs::msg::PoseStamped base_pose;
    base_pose.header.stamp = t_now;
    base_pose.header.frame_id = base_pose_frame_;
    pinocchio::SE3 origin = pinocchio::SE3::Identity();
    if (base_offset_.visible()) {
      origin.translation() = base_offset_.origin();
      origin.rotation() = Eigen::AngleAxisd(base_offset_.yaw_delta(), Eigen::Vector3d::UnitZ())
        .toRotationMatrix();
    }
    base_pose.pose = se3_to_pose(origin);
    base_pose_pub_->publish(base_pose);

    geometry_msgs::msg::PoseArray upper;
    upper.header.stamp = t_now;
    upper.header.frame_id = visual_output_frame_;
    visualization_msgs::msg::MarkerArray markers;
    int id = 0;
    for (const char * name : {"left_hand", "right_hand", "left_elbow", "right_elbow", "torso", "head"}) {
      const auto T = view_.task_world_pose(name);
      if (!T) {
        continue;
      }
      upper.poses.push_back(se3_to_pose(*T));
      visualization_msgs::msg::Marker m;
      m.header = upper.header;
      m.ns = "upper_body_ik";
      m.id = id++;
      m.type = visualization_msgs::msg::Marker::SPHERE;
      m.action = visualization_msgs::msg::Marker::ADD;
      m.pose = upper.poses.back();
      m.scale.x = m.scale.y = m.scale.z = 0.04;
      m.color.a = 0.8;
      m.color.g = 1.0;
      markers.markers.push_back(m);
    }
    upper_body_pub_->publish(upper);
    upper_body_markers_pub_->publish(markers);

    if (zmp_pub_) {
      if (const auto zmp = core_->last_zmp()) {
        geometry_msgs::msg::PointStamped p;
        p.header.stamp = t_now;
        p.header.frame_id = "world";
        p.point.x = zmp->x();
        p.point.y = zmp->y();
        p.point.z = zmp->z();
        zmp_pub_->publish(p);
      }
    }
  }

  // ---------------------------------------------------------------- loop

  void ik_step()
  {
    if (pending_request_) {
      const IKRequest msg = *pending_request_;
      pending_request_.reset();
      apply_ik_request_locked(msg);
    }

    const bool authority = control_authority();
    if (!authority) {
      cancel_go_home("control authority or robot feedback unavailable");
      authority_lost_ = true;
      RCLCPP_WARN_THROTTLE(get_logger(), *get_clock(), 5000,
        "QP output paused: control authority or robot feedback unavailable");
      return;
    }
    if (authority_lost_ && output_started_) {
      sync_from_robot("QP authority restored");
    }
    authority_lost_ = false;

    if (pending_mux_switch_sync_) {
      pending_mux_switch_sync_ = false;
      if (static_cast<int>(switch_seed_.size()) >= nq_) {
        sync_core(switch_seed_, "joint_cmd_mux switch seed");
      } else {
        sync_from_robot("QP authority restored");
      }
    }

    if (!output_started_) {
      if (sync_from_latest_on_startup_ && static_cast<int>(latest_joint_cmd_.size()) >= nq_ &&
        joint_mux_active_ == joint_mux_qp_source_)
      {
        sync_core(latest_joint_cmd_, "joint_cmd_mux latest_joint_cmd");
      } else if (sync_from_feedback_on_startup_) {
        sync_from_robot("robot feedback before IK output");
      }
      output_started_ = true;
    }

    if (go_home_active_) {
      go_home_step();
      return;
    }
    if (require_go_home_on_startup_ && !go_home_done_) {
      RCLCPP_INFO_THROTTLE(get_logger(), *get_clock(), 5000,
        "Waiting for control/go_home before starting QP output");
      return;
    }

    const bool stream_fresh = last_request_time_ &&
      (now() - *last_request_time_).seconds() <= ik_request_timeout_;
    const bool vr_ok = !require_vr_connected_ || vr_connected_;
    const bool ik_active = stream_fresh && vr_ok && ik_source_selected() &&
      (!require_robot_movable_ || robot_movable());
    if (!ik_active) {
      if (request_armed_ && !stream_fresh) {
        RCLCPP_INFO(get_logger(), "IK stream timed out; holding current configuration");
      }
      request_armed_ = false;
      hand_armed_ = {false, false};
    }

    if (ik_active && request_armed_) {
      update_motion_scope_locked();
      update_teleop_engagement_limits_locked();
      update_base_closure_weight_transition_locked();
      refresh_base_closure_targets_locked();
      const auto result = core_->step();
      if (!result.ok) {
        RCLCPP_WARN_THROTTLE(get_logger(), *get_clock(), 1000, "%s core step failed",
          core_->model().name.c_str());
        publish_joint_commands(output_q_);
        return;
      }
      output_q_ = result.q;
      publish_ik_result(output_q_, true);
    } else if (was_armed_) {
      core_->anchor_tasks_to_configuration(false);
      update_teleop_engagement_limits_locked();
    }
    was_armed_ = ik_active && request_armed_;

    publish_joint_commands(smooth_output(output_q_));
    publish_visual_debug();
  }

  // ------------------------------------------------------------ parameters

  bool debug_{false};
  std::string collision_pairs_file_, velocity_limits_file_, mink_scene_file_, ik_tasks_file_;
  std::string ik_request_topic_, ik_result_topic_, joint_cmd_output_prefix_;
  bool publish_ik_result_{false}, publish_joint_cmd_{true};
  double control_frequency_hz_{500.0};
  std::string ik_mux_active_topic_, vr_connected_topic_, teleop_mode_topic_, body_pose_mode_topic_;
  bool require_vr_connected_{false};
  int64_t mode_full_body_{0}, mode_arms_only_{1}, mode_arms_head_{2}, mode_arms_body_{3};
  int64_t teleop_ik_source_index_{1};
  bool body_height_only_{false};
  double full_body_transition_{1.0}, ik_request_timeout_{0.2}, teleop_hold_disarm_delay_{0.3};
  double output_ramp_duration_{2.0};
  double go_home_joint_speed_{0.3}, go_home_min_duration_{1.0};
  bool require_go_home_on_startup_{true};
  double smoother_w_{0.0}, smoother_z_{1.0};
  std::string feedback_topic_, joint_mux_active_topic_, joint_mux_latest_topic_, joint_mux_seed_topic_;
  bool sync_from_feedback_on_startup_{true}, require_robot_movable_{false};
  int64_t joint_mux_qp_source_{0};
  bool sync_from_latest_on_startup_{true}, sync_on_qp_mux_switch_{true};
  int body_joint_num_{6};
  bool robot_body_active_{true}, robot_lift_active_{false};
  std::vector<int64_t> body_movable_modes_, lift_movable_modes_;
  bool require_joint_cmd_mux_{false};
  double robot_feedback_timeout_{0.5};
  int ik_head_joint_count_{-1};
  bool support_frame_enabled_{true}, support_frame_use_z_{false}, support_frame_use_yaw_{false};
  double support_frame_filter_alpha_{0.2};
  std::string base_teleop_mode_topic_, base_teleop_reanchor_topic_;
  bool base_closure_enabled_{false};
  std::string base_odom_topic_, base_closure_error_topic_;
  double base_odom_filter_alpha_{0.35}, base_odom_timeout_{0.3}, base_odom_extrapolation_limit_{0.01};
  double base_closure_fade_time_{0.5}, base_closure_max_radius_{0.25}, base_closure_max_yaw_{M_PI_2};
  double base_odom_jump_translation_{0.5}, base_odom_jump_yaw_{M_PI_4};
  double base_closure_body_energy_scale_{0.25};
  std::string support_frame_source_, ik_request_default_frame_;
  std::string marker_topic_, visual_output_frame_, base_pose_frame_, base_pose_topic_;
  std::string upper_body_result_topic_, upper_body_markers_topic_;
  double visual_debug_rate_hz_{20.0};
  bool publish_zmp_debug_{false};

  // ----------------------------------------------------------------- state

  std::unique_ptr<QpControllerCore> core_;
  WrapperKinematicsView view_;
  IkRequestBaseOffset base_offset_;
  FeedbackValidation feedback_validation_;
  int nq_{0}, nv_{0}, head_joint_count_{0}, arm_a_begin_{0}, arm_b_begin_{0};

  std::optional<IKRequest> pending_request_;
  std::optional<rclcpp::Time> last_request_time_;
  std::optional<marvin_msgs::msg::Jointfeedback> feedback_;
  std::optional<rclcpp::Time> feedback_time_;
  std::optional<std_msgs::msg::Int16MultiArray> robot_state_;
  std::optional<rclcpp::Time> robot_state_time_;
  int ik_mux_active_{-1};
  int joint_mux_active_{-1};
  bool vr_connected_{false};
  int64_t teleop_mode_{0};
  int64_t applied_teleop_mode_{0};
  int body_pose_mode_{0};
  int base_teleop_mode_{0};
  int base_reanchor_seq_{0};
  std::vector<double> latest_joint_cmd_, switch_seed_;

  bool output_started_{false};
  bool authority_lost_{false};
  bool pending_mux_switch_sync_{false};
  bool go_home_active_{false}, go_home_done_{false};
  std::vector<double> go_home_from_;
  rclcpp::Time go_home_start_{0, 0, RCL_ROS_TIME};
  double go_home_duration_{1.0};
  bool teleop_rearm_required_{false};
  bool request_armed_{false}, was_armed_{false};
  std::array<bool, 2> hand_armed_{false, false};

  std::vector<double> output_q_, smoother_q_, smoother_v_;
  std::vector<bool> hold_mask_;
  std::optional<rclcpp::Time> output_ramp_start_;
  std::array<std::optional<rclcpp::Time>, kGroupCount> group_engaged_since_;
  std::array<std::optional<rclcpp::Time>, kGroupCount> group_disengaged_since_;
  int locked_begin_{0}, locked_end_{0}, unlock_begin_{0}, unlock_end_{0};
  std::optional<rclcpp::Time> unlock_start_;

  std::optional<std::array<double, 3>> odom_filtered_, odom_reference_;
  std::optional<rclcpp::Time> odom_time_;
  bool closure_active_{false};
  rclcpp::Time closure_transition_start_{0, 0, RCL_ROS_TIME};
  std::optional<rclcpp::Time> last_visual_time_;

  rclcpp::Publisher<marvin_msgs::msg::JointcmdArm>::SharedPtr pub_a_, pub_b_;
  rclcpp::Publisher<marvin_msgs::msg::JointcmdBody>::SharedPtr pub_body_;
  rclcpp::Publisher<marvin_msgs::msg::JointcmdHead>::SharedPtr pub_head_;
  rclcpp::Publisher<marvin_msgs::msg::IKResult>::SharedPtr ik_result_pub_;
  rclcpp::Publisher<geometry_msgs::msg::PoseStamped>::SharedPtr base_pose_pub_;
  rclcpp::Publisher<geometry_msgs::msg::PoseArray>::SharedPtr upper_body_pub_;
  rclcpp::Publisher<visualization_msgs::msg::MarkerArray>::SharedPtr upper_body_markers_pub_, marker_pub_;
  rclcpp::Publisher<geometry_msgs::msg::Vector3Stamped>::SharedPtr closure_error_pub_;
  rclcpp::Publisher<geometry_msgs::msg::PointStamped>::SharedPtr zmp_pub_;
  rclcpp::Subscription<IKRequest>::SharedPtr ik_sub_;
  rclcpp::Subscription<marvin_msgs::msg::Jointfeedback>::SharedPtr feedback_sub_;
  rclcpp::Subscription<std_msgs::msg::Int16MultiArray>::SharedPtr robot_state_sub_;
  rclcpp::Subscription<std_msgs::msg::Int32>::SharedPtr ik_mux_sub_, joint_mux_sub_, teleop_mode_sub_,
    body_pose_mode_sub_, base_mode_sub_, base_reanchor_sub_;
  rclcpp::Subscription<sensor_msgs::msg::JointState>::SharedPtr latest_cmd_sub_, seed_sub_;
  rclcpp::Subscription<std_msgs::msg::Bool>::SharedPtr vr_sub_;
  rclcpp::Subscription<nav_msgs::msg::Odometry>::SharedPtr odom_sub_;
  rclcpp::Service<std_srvs::srv::Trigger>::SharedPtr go_home_srv_;
  rclcpp::TimerBase::SharedPtr timer_;
};

std::shared_ptr<rclcpp::Node> make_qp_controller_node(const rclcpp::NodeOptions & options)
{
  return std::make_shared<QPControllerNode>(options);
}

}  // namespace marvin_qp_controller
