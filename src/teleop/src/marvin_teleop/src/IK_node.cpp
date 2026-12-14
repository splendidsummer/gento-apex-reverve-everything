#include <algorithm>
#include <array>
#include <chrono>
#include <cmath>
#include <filesystem>
#include <memory>
#include <optional>
#include <string>
#include <vector>

#include <ament_index_cpp/get_package_share_directory.hpp>
#include <geometry_msgs/msg/pose_stamped.hpp>
#include <pinocchio/algorithm/frames.hpp>
#include <pinocchio/algorithm/joint-configuration.hpp>
#include <pinocchio/algorithm/kinematics.hpp>
#include <pinocchio/multibody/data.hpp>
#include <pinocchio/multibody/model.hpp>
#include <pinocchio/parsers/mjcf.hpp>
#include <rclcpp/rclcpp.hpp>
#include <std_msgs/msg/bool.hpp>
#include <std_msgs/msg/int32.hpp>
#include <visualization_msgs/msg/marker_array.hpp>

#include "marvin_msgs/msg/ik_request.hpp"
#include "marvin_msgs/msg/jointfeedback.hpp"
#include "marvin_msgs/msg/vr_body.hpp"
#include "marvin_msgs/srv/int.hpp"

using namespace std::chrono_literals;
using marvin_msgs::msg::IKRequest;

namespace
{

constexpr int kArmDof = 7;
constexpr double kHandPoseTimeout = 0.3;
constexpr double kBodyPoseTimeout = 0.5;
constexpr double kFeedbackTimeout = 0.5;
constexpr int kModeFullBody = 0;
constexpr int kModeArmsOnly = 1;
constexpr int kModeArmsHead = 2;
constexpr int kModeArmsBody = 3;
constexpr int kBodyPoseSkeleton = 0;
constexpr int kBodyPoseNeckHead = 1;
// VrBody slot order: left_elbow, right_elbow, torso, head, pelvis, left_foot,
// right_foot, left_knee, right_knee.
constexpr std::size_t kVrTorso = 2;
constexpr std::size_t kVrHead = 3;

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

}  // namespace

pinocchio::SE3 transform_pose(const pinocchio::SE3 & frame, const pinocchio::SE3 & pose)
{
  return frame.actInv(pose);
}

class Pilot_arm_node : public rclcpp::Node
{
public:
  Pilot_arm_node()
  : Node("pilot_arm_node")
  {
    declare_parameter<std::vector<std::string>>("left_joints", std::vector<std::string>{});
    declare_parameter<std::vector<std::string>>("right_joints", std::vector<std::string>{});
    declare_parameter<std::string>("config_file", "ccs_m6.MvKDCfg");
    declare_parameter<std::string>("urdf_file", "");
    declare_parameter<std::string>("srdf_file", "");
    mjcf_file_ = declare_parameter<std::string>("mjcf_file", "marvin_pro_mink.xml");
    eef_name_[0] = declare_parameter<std::string>("eef_name_left", "left_tool");
    eef_name_[1] = declare_parameter<std::string>("eef_name_right", "right_tool");
    declare_parameter<std::string>("elbow_name_left", "");
    declare_parameter<std::string>("elbow_name_right", "");
    base_name_ = declare_parameter<std::string>("base_name", "base_link");
    declare_parameter<std::string>("left_base_name", "base_L");
    declare_parameter<std::string>("right_base_name", "base_R");
    declare_parameter<std::string>("left_base_nameJ", "base_to_left_arm");
    declare_parameter<std::string>("right_base_nameJ", "base_to_right_arm");
    declare_parameter<std::vector<double>>("elbow_ref_dir", {0.0, 0.0, -1.0});
    tcp_hook_thres_ = declare_parameter<double>("tcp_hook_thres", 0.35);
    ik_request_topic_ = declare_parameter<std::string>("ik_request_topic", "control/ik_request");
    ik_request_frame_ = declare_parameter<std::string>("ik_request_frame", "tracking_base_link");
    const auto vr_connected_topic =
      declare_parameter<std::string>("vr_connected_topic", "info/vr_connected");
    require_vr_connected_ = declare_parameter<bool>("require_vr_connected_for_teleop", false);
    require_ik_request_mux_ = declare_parameter<bool>("require_ik_request_mux", false);
    teleop_ik_source_index_ = static_cast<int>(declare_parameter<int64_t>("teleop_ik_source_index", 1));
    teleop_mode_ = static_cast<int>(declare_parameter<int64_t>("teleop_mode", kModeFullBody));
    const auto teleop_mode_service =
      declare_parameter<std::string>("teleop_mode_service", "control/set_teleop_motion_mode");
    const auto teleop_mode_topic =
      declare_parameter<std::string>("teleop_mode_topic", "info/teleop_motion_mode");
    use_incremental_ = declare_parameter<bool>("use_incremental_hand_targets", false);
    const auto hook_relative = declare_parameter<std::vector<bool>>(
      "absolute_hand_hook_relative_to_torso", {false, false});
    declare_parameter<std::string>("body_pose_mode", "skeleton");
    const bool neck_default = declare_parameter<bool>("neck_mode_default", false);
    const auto body_pose_mode_service =
      declare_parameter<std::string>("body_pose_mode_service", "control/set_body_pose_mode");
    const auto body_pose_mode_topic =
      declare_parameter<std::string>("body_pose_mode_topic", "info/body_pose_mode");
    torso_frame_name_ = declare_parameter<std::string>("torso_frame_name", "torso_link");
    head_frame_name_ = declare_parameter<std::string>("head_frame_name", "eyes_link");
    body_joint_num_ = static_cast<int>(declare_parameter<int64_t>("body_joint_num", 6));
    head_joint_num_ = static_cast<int>(declare_parameter<int64_t>("head_joint_num", 2));
    visual_debug_rate_hz_ = declare_parameter<double>("visual_debug_rate_hz", 10.0);

    if (hook_relative.size() == 2) {
      hook_relative_to_torso_ = {hook_relative[0], hook_relative[1]};
    } else {
      RCLCPP_WARN(get_logger(), "absolute_hand_hook_relative_to_torso requires [left, right]");
    }
    body_pose_mode_ = neck_default ? kBodyPoseNeckHead : kBodyPoseSkeleton;

    pin_init();

    RCLCPP_INFO(get_logger(), "eef_name_left: %s", eef_name_[0].c_str());
    RCLCPP_INFO(get_logger(), "eef_name_right: %s", eef_name_[1].c_str());
    RCLCPP_INFO(get_logger(), "ik_request_topic: %s", ik_request_topic_.c_str());
    RCLCPP_INFO(get_logger(), "ik_request_frame: %s", ik_request_frame_.c_str());
    RCLCPP_INFO(get_logger(), "VR connection gate: %s (topic: %s)",
      require_vr_connected_ ? "enabled" : "disabled", vr_connected_topic.c_str());
    RCLCPP_INFO(get_logger(), "incremental hand targets: %s", use_incremental_ ? "enabled" : "disabled");
    RCLCPP_INFO(get_logger(), "body pose mode: %s",
      body_pose_mode_ == kBodyPoseNeckHead ? "neck_head_pose" : "skeleton");

    const auto latched = rclcpp::QoS(1).reliable().transient_local();
    ik_pub_ = create_publisher<IKRequest>(ik_request_topic_, 10);
    eef_pub_[0] = create_publisher<geometry_msgs::msg::PoseStamped>("info/eef_left", 10);
    eef_pub_[1] = create_publisher<geometry_msgs::msg::PoseStamped>("info/eef_right", 10);
    teleop_eef_pub_[0] = create_publisher<geometry_msgs::msg::PoseStamped>("info/teleop_eef_left", 10);
    teleop_eef_pub_[1] = create_publisher<geometry_msgs::msg::PoseStamped>("info/teleop_eef_right", 10);
    eef_cmd_pub_[0] = create_publisher<geometry_msgs::msg::PoseStamped>("control/eef_cmd_A", 10);
    eef_cmd_pub_[1] = create_publisher<geometry_msgs::msg::PoseStamped>("control/eef_cmd_B", 10);
    collision_pub_[0] = create_publisher<std_msgs::msg::Bool>("info/collision_statusA", 10);
    collision_pub_[1] = create_publisher<std_msgs::msg::Bool>("info/collision_statusB", 10);
    marker_pub_ = create_publisher<visualization_msgs::msg::MarkerArray>("info/collision_marker", 10);
    teleop_mode_pub_ = create_publisher<std_msgs::msg::Int32>(teleop_mode_topic, latched);
    body_pose_mode_pub_ = create_publisher<std_msgs::msg::Int32>(body_pose_mode_topic, latched);

    feedback_sub_ = create_subscription<marvin_msgs::msg::Jointfeedback>("info/joint_feedback",
        rclcpp::SensorDataQoS(),
        [this](marvin_msgs::msg::Jointfeedback::ConstSharedPtr m) {joint_feedback_callback(*m);});
    pose_sub_[0] = create_subscription<geometry_msgs::msg::PoseStamped>("control/target_poseL", 10,
        [this](geometry_msgs::msg::PoseStamped::ConstSharedPtr m) {pose_callback(0, *m);});
    pose_sub_[1] = create_subscription<geometry_msgs::msg::PoseStamped>("control/target_poseR", 10,
        [this](geometry_msgs::msg::PoseStamped::ConstSharedPtr m) {pose_callback(1, *m);});
    enable_sub_[0] = create_subscription<std_msgs::msg::Bool>("control/enableL", 10,
        [this](std_msgs::msg::Bool::ConstSharedPtr m) {enable_[0] = m->data;});
    enable_sub_[1] = create_subscription<std_msgs::msg::Bool>("control/enableR", 10,
        [this](std_msgs::msg::Bool::ConstSharedPtr m) {enable_[1] = m->data;});
    body_sub_ = create_subscription<marvin_msgs::msg::VrBody>("control/vr_body", 10,
        [this](marvin_msgs::msg::VrBody::ConstSharedPtr m) {
          vr_body_ = *m;
          vr_body_time_ = now();
        });
    vr_sub_ = create_subscription<std_msgs::msg::Bool>(vr_connected_topic, latched,
        [this](std_msgs::msg::Bool::ConstSharedPtr m) {vr_connected_ = m->data;});
    mux_sub_ = create_subscription<std_msgs::msg::Int32>("info/ik_request_mux/active_source", latched,
        [this](std_msgs::msg::Int32::ConstSharedPtr m) {mux_active_source_ = m->data;});

    teleop_mode_srv_ = create_service<marvin_msgs::srv::Int>(teleop_mode_service,
        [this](const std::shared_ptr<marvin_msgs::srv::Int::Request> req,
        std::shared_ptr<marvin_msgs::srv::Int::Response> res) {set_teleop_mode_callback(req, res);});
    body_pose_mode_srv_ = create_service<marvin_msgs::srv::Int>(body_pose_mode_service,
        [this](const std::shared_ptr<marvin_msgs::srv::Int::Request> req,
        std::shared_ptr<marvin_msgs::srv::Int::Response> res) {set_body_pose_mode_callback(req, res);});

    publish_modes();
    ik_timer_ = create_wall_timer(2ms, [this]() {process_ik_request();});
    RCLCPP_INFO(get_logger(), "IK loop: 500 Hz; visual debug: %.1f Hz", visual_debug_rate_hz_);
  }

private:
  // ------------------------------------------------------------ model

  void pin_init()
  {
    std::string path = mjcf_file_;
    if (!std::filesystem::path(path).is_absolute()) {
      path = ament_index_cpp::get_package_share_directory("marvin_description") + "/mjcf/" + path;
    }
    RCLCPP_INFO(get_logger(), "MJCF: %s", path.c_str());
    pinocchio::mjcf::buildModel(path, model_);
    data_ = pinocchio::Data(model_);
    q_ = pinocchio::neutral(model_);
    RCLCPP_INFO(get_logger(), "model.nq = %d, model.nv = %d", model_.nq, model_.nv);
    for (int s = 0; s < 2; ++s) {
      if (!model_.existFrame(eef_name_[s])) {
        RCLCPP_ERROR(get_logger(),
          "End-effector frame '%s' not found in the Pinocchio model (%zu frames); check "
          "eef_name_left/eef_name_right against the MJCF", eef_name_[s].c_str(), model_.frames.size());
        throw std::runtime_error("invalid end-effector frame name");
      }
      eef_id_[s] = model_.getFrameId(eef_name_[s]);
    }
    RCLCPP_INFO(get_logger(), "ee_idL: %zu, ee_idR: %zu", eef_id_[0], eef_id_[1]);
    if ((hook_relative_to_torso_[0] || hook_relative_to_torso_[1]) &&
      !model_.existFrame(torso_frame_name_))
    {
      throw std::runtime_error("absolute hand hook torso frame is missing from the model");
    }
    if (model_.existFrame(torso_frame_name_)) {
      torso_id_ = model_.getFrameId(torso_frame_name_);
    } else {
      RCLCPP_ERROR(get_logger(),
        "torso_frame_name '%s' does not exist in the Pinocchio model; neck mode cannot calibrate",
        torso_frame_name_.c_str());
    }
    if (model_.existFrame(head_frame_name_)) {
      head_id_ = model_.getFrameId(head_frame_name_);
    } else {
      RCLCPP_ERROR(get_logger(),
        "Robot head frame '%s' does not exist in the Pinocchio model; neck mode cannot calibrate",
        head_frame_name_.c_str());
    }
    if (model_.existFrame(ik_request_frame_)) {
      request_frame_id_ = model_.getFrameId(ik_request_frame_);
    }
    if (body_joint_num_ + head_joint_num_ + 2 * kArmDof != model_.nq) {
      throw std::runtime_error("body_joint_num + head_joint_num + 14 != model.nq");
    }
    for (std::size_t j = 1; j < model_.names.size(); ++j) {
      RCLCPP_DEBUG(get_logger(), "joint name: %s", model_.names[j].c_str());
      joint_names_.push_back(model_.names[j]);
    }
    pinocchio::forwardKinematics(model_, data_, q_);
    pinocchio::updateFramePlacements(model_, data_);
  }

  pinocchio::SE3 request_frame_world() const
  {
    return request_frame_id_ ? data_.oMf[*request_frame_id_] : pinocchio::SE3::Identity();
  }

  // ------------------------------------------------------------ inputs

  void joint_feedback_callback(const marvin_msgs::msg::Jointfeedback & msg)
  {
    int k = 0;
    for (int i = 0; i < body_joint_num_; ++i) {
      q_[k++] = msg.body_positions[i];
    }
    for (int i = 0; i < head_joint_num_; ++i) {
      q_[k++] = msg.head_positions[i];
    }
    for (int i = 0; i < 2 * kArmDof; ++i) {
      q_[k++] = msg.arm_positions[i];
    }
    feedback_time_ = now();
    pin_tick();
  }

  void pin_tick()
  {
    pinocchio::forwardKinematics(model_, data_, q_);
    pinocchio::updateFramePlacements(model_, data_);
    const auto stamp = now();
    const pinocchio::SE3 track = request_frame_world();
    for (int s = 0; s < 2; ++s) {
      robot_eef_world_[s] = data_.oMf[eef_id_[s]];
      geometry_msgs::msg::PoseStamped world;
      world.header.stamp = stamp;
      world.header.frame_id = base_name_;
      world.pose = se3_to_pose(robot_eef_world_[s]);
      eef_pub_[s]->publish(world);
    }
    publish_teleop_eef_feedback(track, stamp);
  }

  void publish_teleop_eef_feedback(const pinocchio::SE3 & track, const rclcpp::Time & stamp)
  {
    for (int s = 0; s < 2; ++s) {
      geometry_msgs::msg::PoseStamped msg;
      msg.header.stamp = stamp;
      msg.header.frame_id = ik_request_frame_;
      msg.pose = se3_to_pose(transform_pose(track, robot_eef_world_[s]));
      teleop_eef_pub_[s]->publish(msg);
    }
  }

  void pose_callback(int side, const geometry_msgs::msg::PoseStamped & msg)
  {
    hand_pose_[side] = pose_to_se3(msg.pose);
    hand_pose_time_[side] = now();
  }

  void publish_modes()
  {
    std_msgs::msg::Int32 m;
    m.data = teleop_mode_;
    teleop_mode_pub_->publish(m);
    m.data = body_pose_mode_;
    body_pose_mode_pub_->publish(m);
  }

  void set_teleop_mode_callback(
    const std::shared_ptr<marvin_msgs::srv::Int::Request> & req,
    const std::shared_ptr<marvin_msgs::srv::Int::Response> & res)
  {
    if (req->data < kModeFullBody || req->data > kModeArmsBody) {
      res->success = false;
      res->error_code = 1;
      res->message = "teleop mode must be 0..3";
      return;
    }
    teleop_mode_ = static_cast<int>(req->data);
    res->success = true;
    res->error_code = 0;
    res->message = "Teleop mode set to " + std::to_string(teleop_mode_);
    RCLCPP_INFO(get_logger(), "%s", res->message.c_str());
    publish_modes();
  }

  void set_body_pose_mode_callback(
    const std::shared_ptr<marvin_msgs::srv::Int::Request> & req,
    const std::shared_ptr<marvin_msgs::srv::Int::Response> & res)
  {
    if (req->data != kBodyPoseSkeleton && req->data != kBodyPoseNeckHead) {
      res->success = false;
      res->error_code = 1;
      res->message = "body pose mode must be 0 (skeleton) or 1 (neck_head_pose)";
      return;
    }
    body_pose_mode_ = static_cast<int>(req->data);
    invalidate_neck_head_state();
    res->success = true;
    res->error_code = 0;
    res->message = std::string("body pose mode: ") +
      (body_pose_mode_ == kBodyPoseNeckHead ? "neck_head_pose" : "skeleton");
    RCLCPP_INFO(get_logger(), "%s", res->message.c_str());
    publish_modes();
  }

  // ------------------------------------------------------------ gates

  bool fresh(const std::optional<rclcpp::Time> & t, double timeout) const
  {
    return t && (now() - *t).seconds() <= timeout;
  }

  bool feedback_ready() const {return fresh(feedback_time_, kFeedbackTimeout);}

  bool hand_pose_fresh(int side) const {return fresh(hand_pose_time_[side], kHandPoseTimeout);}

  bool body_fresh() const {return vr_body_ && fresh(vr_body_time_, kBodyPoseTimeout);}

  // ------------------------------------------------------------ hooks

  double hand_hook_distance(int side) const
  {
    if (hook_relative_to_torso_[side] && torso_id_ && body_fresh() && vr_body_->available[kVrTorso]) {
      const pinocchio::SE3 robot = transform_pose(data_.oMf[*torso_id_], robot_eef_world_[side]);
      const pinocchio::SE3 human =
        transform_pose(pose_to_se3(vr_body_->torso_pose), hand_pose_[side]);
      return (robot.translation() - human.translation()).norm();
    }
    const pinocchio::SE3 robot = transform_pose(request_frame_world(), robot_eef_world_[side]);
    return (robot.translation() - hand_pose_[side].translation()).norm();
  }

  void hook(int side)
  {
    const bool enable = enable_[side] && hand_pose_fresh(side);
    if (!enable) {
      if (hooked_[side]) {
        RCLCPP_INFO(get_logger(), "%s hand released", side == 0 ? "left" : "right");
      }
      hooked_[side] = false;
      return;
    }
    if (hooked_[side]) {
      return;
    }
    if (use_incremental_) {
      vr_anchor_[side] = hand_pose_[side];
      robot_anchor_[side] = transform_pose(request_frame_world(), robot_eef_world_[side]);
      hooked_[side] = true;
      return;
    }
    const double d = hand_hook_distance(side);
    if (d < tcp_hook_thres_) {
      hooked_[side] = true;
      RCLCPP_INFO(get_logger(), "%s hand hooked (distance %.3f m)", side == 0 ? "left" : "right", d);
    } else {
      RCLCPP_INFO_THROTTLE(get_logger(), *get_clock(), 2000,
        "%s hand enable pending: %.3f m from robot TCP (threshold %.2f m)",
        side == 0 ? "left" : "right", d, tcp_hook_thres_);
    }
  }

  void update_teleop_hook_state()
  {
    const bool both = hooked_[0] && hooked_[1];
    if (both && !both_hooked_) {
      RCLCPP_INFO(get_logger(), "Teleoperation hooked by both hands");
    }
    both_hooked_ = both;
  }

  pinocchio::SE3 hand_target(int side) const
  {
    if (!use_incremental_) {
      return hand_pose_[side];
    }
    pinocchio::SE3 out;
    out.translation() = robot_anchor_[side].translation() +
      (hand_pose_[side].translation() - vr_anchor_[side].translation());
    out.rotation() = hand_pose_[side].rotation() * vr_anchor_[side].rotation().transpose() *
      robot_anchor_[side].rotation();
    return out;
  }

  // ------------------------------------------------------------ neck mode

  void invalidate_neck_head_state()
  {
    neck_calibrated_ = false;
    neck_enable_time_.reset();
  }

  void update_neck_head_sample()
  {
    if (!neck_enable_time_) {
      neck_enable_time_ = now();
    }
    if (neck_calibrated_ || !body_fresh() || !vr_body_->available[kVrHead] ||
      !vr_body_->available[kVrTorso])
    {
      if (!neck_calibrated_ && !body_fresh()) {
        RCLCPP_WARN_THROTTLE(get_logger(), *get_clock(), 2000,
          "head_pose or skeleton torso_pose timed out");
      }
      return;
    }
    calibrate_neck_head_to_torso();
  }

  void calibrate_neck_head_to_torso()
  {
    if (!torso_id_ || !head_id_) {
      return;
    }
    neck_head_cal_ = pose_to_se3(vr_body_->head_pose);
    neck_torso_cal_ = pose_to_se3(vr_body_->torso_pose);
    const pinocchio::SE3 track = request_frame_world();
    robot_head_cal_ = transform_pose(track, data_.oMf[*head_id_]);
    robot_torso_cal_ = transform_pose(track, data_.oMf[*torso_id_]);
    neck_calibrated_ = true;
    RCLCPP_INFO(get_logger(),
      "Neck mode calibrated %.3f s after enable: head pose and skeleton torso orientation are "
      "zeroed against robot %s and head poses",
      (now() - *neck_enable_time_).seconds(), torso_frame_name_.c_str());
  }

  pinocchio::SE3 neck_robot_head_target() const
  {
    pinocchio::SE3 out = robot_head_cal_;
    out.rotation() = pose_to_se3(vr_body_->head_pose).rotation() *
      neck_head_cal_.rotation().transpose() * robot_head_cal_.rotation();
    return out;
  }

  pinocchio::SE3 neck_torso_target() const {return robot_torso_cal_;}

  // ------------------------------------------------------------ main loop

  void process_ik_request()
  {
    const bool gates = feedback_ready() && (!require_vr_connected_ || vr_connected_) &&
      (!require_ik_request_mux_ || mux_active_source_ == teleop_ik_source_index_);
    if (!gates) {
      hooked_ = {false, false};
      update_teleop_hook_state();
      if (published_armed_) {
        publish_request(IKRequest());
        published_armed_ = false;
      }
      return;
    }
    hook(0);
    hook(1);
    update_teleop_hook_state();

    IKRequest req;
    req.available.fill(false);
    if (hooked_[0]) {
      req.left_hand_pose = se3_to_pose(hand_target(0));
      req.available[0] = true;
    }
    if (hooked_[1]) {
      req.right_hand_pose = se3_to_pose(hand_target(1));
      req.available[1] = true;
    }
    const bool armed = hooked_[0] || hooked_[1];
    if (armed && teleop_mode_ != kModeArmsOnly && body_fresh()) {
      const auto & b = *vr_body_;
      req.left_elbow_pose = b.left_elbow_pose;
      req.right_elbow_pose = b.right_elbow_pose;
      req.torso_pose = b.torso_pose;
      req.head_pose = b.head_pose;
      req.pelvis_pose = b.pelvis_pose;
      req.left_foot_pose = b.left_foot_pose;
      req.right_foot_pose = b.right_foot_pose;
      req.left_knee_pose = b.left_knee_pose;
      req.right_knee_pose = b.right_knee_pose;
      req.available[2] = hooked_[0] && b.available[0];
      req.available[3] = hooked_[1] && b.available[1];
      for (std::size_t i = 2; i < b.available.size(); ++i) {
        req.available[i + 2] = b.available[i];
      }
      if (body_pose_mode_ == kBodyPoseNeckHead) {
        update_neck_head_sample();
        if (neck_calibrated_) {
          req.head_pose = se3_to_pose(neck_robot_head_target());
          req.torso_pose = se3_to_pose(neck_torso_target());
        } else {
          req.available[4] = false;
          req.available[5] = false;
          if (neck_enable_time_ && (now() - *neck_enable_time_).seconds() > 5.0) {
            RCLCPP_WARN_THROTTLE(get_logger(), *get_clock(), 5000,
              "Neck mode still not calibrated %.1f s after enable; torso/head stay frozen. "
              "Release both enable controls, keep the head still, then enable again",
              (now() - *neck_enable_time_).seconds());
          }
        }
      }
    }
    if (!armed) {
      invalidate_neck_head_state();
    }
    for (std::size_t i = 0; i < joint_names_.size(); ++i) {
      req.joint_state.name.push_back(joint_names_[i]);
      req.joint_state.position.push_back(q_[static_cast<Eigen::Index>(i)]);
    }
    publish_request(req);
    published_armed_ = armed;
    pub_eef_pose(req);
    publishMarkerArray(req);
  }

  void publish_request(IKRequest req)
  {
    req.header.stamp = now();
    req.header.frame_id = ik_request_frame_;
    ik_pub_->publish(req);
  }

  void pub_eef_pose(const IKRequest & req)
  {
    for (int s = 0; s < 2; ++s) {
      if (!req.available[s]) {
        continue;
      }
      geometry_msgs::msg::PoseStamped cmd;
      cmd.header = req.header;
      cmd.pose = s == 0 ? req.left_hand_pose : req.right_hand_pose;
      eef_cmd_pub_[s]->publish(cmd);
    }
  }

  void publishMarkerArray(const IKRequest & req)
  {
    if (visual_debug_rate_hz_ <= 0.0) {
      return;
    }
    const auto t = now();
    if (last_marker_time_ && (t - *last_marker_time_).seconds() < 1.0 / visual_debug_rate_hz_) {
      return;
    }
    last_marker_time_ = t;
    for (int s = 0; s < 2; ++s) {
      std_msgs::msg::Bool c;
      c.data = false;
      collision_pub_[s]->publish(c);
    }
    visualization_msgs::msg::MarkerArray arr;
    for (int s = 0; s < 2; ++s) {
      visualization_msgs::msg::Marker m;
      m.header = req.header;
      m.ns = "teleop_hand_target";
      m.id = s;
      m.type = visualization_msgs::msg::Marker::SPHERE;
      m.action = req.available[s] ? visualization_msgs::msg::Marker::ADD :
        visualization_msgs::msg::Marker::DELETE;
      m.pose = s == 0 ? req.left_hand_pose : req.right_hand_pose;
      m.scale.x = m.scale.y = m.scale.z = 0.05;
      m.color.a = 0.8;
      m.color.b = 1.0;
      arr.markers.push_back(m);
    }
    marker_pub_->publish(arr);
  }

  // ------------------------------------------------------------ state

  std::string mjcf_file_;
  std::array<std::string, 2> eef_name_;
  std::string base_name_;
  double tcp_hook_thres_{0.35};
  std::string ik_request_topic_, ik_request_frame_;
  bool require_vr_connected_{false}, require_ik_request_mux_{false};
  int teleop_ik_source_index_{1};
  int teleop_mode_{kModeFullBody};
  bool use_incremental_{false};
  std::array<bool, 2> hook_relative_to_torso_{false, false};
  int body_pose_mode_{kBodyPoseSkeleton};
  std::string torso_frame_name_, head_frame_name_;
  int body_joint_num_{6}, head_joint_num_{2};
  double visual_debug_rate_hz_{10.0};

  pinocchio::Model model_;
  pinocchio::Data data_{model_};
  Eigen::VectorXd q_;
  std::array<pinocchio::FrameIndex, 2> eef_id_{0, 0};
  std::optional<pinocchio::FrameIndex> torso_id_, head_id_, request_frame_id_;
  std::vector<std::string> joint_names_;
  std::array<pinocchio::SE3, 2> robot_eef_world_{pinocchio::SE3::Identity(), pinocchio::SE3::Identity()};

  std::optional<rclcpp::Time> feedback_time_;
  std::array<pinocchio::SE3, 2> hand_pose_{pinocchio::SE3::Identity(), pinocchio::SE3::Identity()};
  std::array<std::optional<rclcpp::Time>, 2> hand_pose_time_;
  std::array<bool, 2> enable_{false, false};
  std::optional<marvin_msgs::msg::VrBody> vr_body_;
  std::optional<rclcpp::Time> vr_body_time_;
  bool vr_connected_{false};
  int mux_active_source_{-1};

  std::array<bool, 2> hooked_{false, false};
  bool both_hooked_{false};
  bool published_armed_{false};
  std::array<pinocchio::SE3, 2> vr_anchor_{pinocchio::SE3::Identity(), pinocchio::SE3::Identity()};
  std::array<pinocchio::SE3, 2> robot_anchor_{pinocchio::SE3::Identity(), pinocchio::SE3::Identity()};

  bool neck_calibrated_{false};
  std::optional<rclcpp::Time> neck_enable_time_;
  pinocchio::SE3 neck_head_cal_{pinocchio::SE3::Identity()}, neck_torso_cal_{pinocchio::SE3::Identity()};
  pinocchio::SE3 robot_head_cal_{pinocchio::SE3::Identity()}, robot_torso_cal_{pinocchio::SE3::Identity()};
  std::optional<rclcpp::Time> last_marker_time_;

  rclcpp::Publisher<IKRequest>::SharedPtr ik_pub_;
  rclcpp::Publisher<geometry_msgs::msg::PoseStamped>::SharedPtr eef_pub_[2], teleop_eef_pub_[2],
    eef_cmd_pub_[2];
  rclcpp::Publisher<std_msgs::msg::Bool>::SharedPtr collision_pub_[2];
  rclcpp::Publisher<visualization_msgs::msg::MarkerArray>::SharedPtr marker_pub_;
  rclcpp::Publisher<std_msgs::msg::Int32>::SharedPtr teleop_mode_pub_, body_pose_mode_pub_;
  rclcpp::Subscription<marvin_msgs::msg::Jointfeedback>::SharedPtr feedback_sub_;
  rclcpp::Subscription<geometry_msgs::msg::PoseStamped>::SharedPtr pose_sub_[2];
  rclcpp::Subscription<std_msgs::msg::Bool>::SharedPtr enable_sub_[2], vr_sub_;
  rclcpp::Subscription<marvin_msgs::msg::VrBody>::SharedPtr body_sub_;
  rclcpp::Subscription<std_msgs::msg::Int32>::SharedPtr mux_sub_;
  rclcpp::Service<marvin_msgs::srv::Int>::SharedPtr teleop_mode_srv_, body_pose_mode_srv_;
  rclcpp::TimerBase::SharedPtr ik_timer_;
};

int main(int argc, char ** argv)
{
  rclcpp::init(argc, argv);
  int code = 0;
  try {
    rclcpp::spin(std::make_shared<Pilot_arm_node>());
  } catch (const std::exception & e) {
    RCLCPP_FATAL(rclcpp::get_logger("pilot_arm_node"), "%s", e.what());
    code = 1;
  }
  rclcpp::shutdown();
  return code;
}
