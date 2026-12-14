#include "marvin_qp_controller/ik_request_base_offset.hpp"

#include <algorithm>
#include <cmath>

#include <Eigen/Geometry>

namespace marvin_qp_controller
{
namespace
{

constexpr std::size_t kPelvis = 6;
constexpr std::size_t kLeftFoot = 7;
constexpr std::size_t kRightFoot = 8;

double wrap_angle(double a)
{
  return std::atan2(std::sin(a), std::cos(a));
}

double pose_yaw(const geometry_msgs::msg::Pose & p)
{
  const auto & q = p.orientation;
  return std::atan2(2.0 * (q.w * q.z + q.x * q.y), 1.0 - 2.0 * (q.y * q.y + q.z * q.z));
}

Eigen::Matrix3d rot_z(double yaw)
{
  return Eigen::AngleAxisd(yaw, Eigen::Vector3d::UnitZ()).toRotationMatrix();
}

}  // namespace

void IkRequestBaseOffset::configure(
  bool enabled, double filter_alpha, bool use_z, std::string default_frame, std::string source,
  bool use_yaw)
{
  enabled_ = enabled;
  use_z_ = use_z;
  filter_alpha_ = std::clamp(filter_alpha, 0.0, 1.0);
  default_frame_ = std::move(default_frame);
  source_ = std::move(source);
  use_yaw_ = use_yaw;
}

void IkRequestBaseOffset::reset()
{
  reset_closure_reference();
  last_request_frame_.clear();
}

void IkRequestBaseOffset::reset_yaw_reference()
{
  yaw_initialized_ = false;
  yaw_reference_ = 0.0;
  yaw_filtered_ = 0.0;
  yaw_delta_ = 0.0;
}

void IkRequestBaseOffset::reset_closure_reference()
{
  initialized_ = false;
  valid_ = false;
  closure_reference_valid_ = false;
  measured_base_pose_valid_ = false;
  measured_base_pose_ = pinocchio::SE3::Identity();
  origin_.setZero();
  reset_yaw_reference();
}

void IkRequestBaseOffset::configure_closure(bool enabled)
{
  if (!enabled && closure_active_) {
    closure_active_ = false;
    reset_closure_reference();
  }
  closure_enabled_ = enabled;
}

void IkRequestBaseOffset::set_closure_active(bool active)
{
  const bool next = active && closure_enabled_;
  if (next != closure_active_) {
    closure_active_ = next;
    reset_closure_reference();
  }
}

std::string IkRequestBaseOffset::resolve_request_frame(
  const marvin_msgs::msg::IKRequest & msg) const
{
  return msg.header.frame_id.empty() ? default_frame_ : msg.header.frame_id;
}

void IkRequestBaseOffset::set_yaw_active(bool active)
{
  if (active != yaw_active_) {
    yaw_active_ = active;
    reset_yaw_reference();
  }
}

void IkRequestBaseOffset::reset_if_frame_changed(const std::string & request_frame)
{
  if (!last_request_frame_.empty() && last_request_frame_ != request_frame) {
    reset_closure_reference();
  }
  last_request_frame_ = request_frame;
}

void IkRequestBaseOffset::update_from_request(
  const marvin_msgs::msg::IKRequest & msg, const std::string & request_frame)
{
  reset_if_frame_changed(request_frame);
  if (!enabled_ || source_ == "none") {
    return;
  }
  const bool feet = msg.available[kLeftFoot] && msg.available[kRightFoot];
  Eigen::Vector3d sample;
  if (source_ == "pelvis") {
    if (!msg.available[kPelvis]) {
      return;
    }
    sample << msg.pelvis_pose.position.x, msg.pelvis_pose.position.y, 0.0;
  } else {
    if (!feet) {
      return;
    }
    const auto & l = msg.left_foot_pose.position;
    const auto & r = msg.right_foot_pose.position;
    sample << 0.5 * (l.x + r.x), 0.5 * (l.y + r.y), use_z_ ? 0.5 * (l.z + r.z) : 0.0;
  }

  if (!initialized_) {
    origin_ = sample;
    initialized_ = true;
  } else if (!closure_active_) {
    origin_ = filter_alpha_ * sample + (1.0 - filter_alpha_) * origin_;
  }
  valid_ = true;

  if (use_yaw_ && yaw_active_ && feet) {
    const double yaw_l = pose_yaw(msg.left_foot_pose);
    const double yaw_r = pose_yaw(msg.right_foot_pose);
    const double d = wrap_angle(yaw_r - yaw_l);
    if (std::abs(std::abs(d) - M_PI) >= 1e-6) {
      const double mid = wrap_angle(yaw_l + 0.5 * d);
      if (!yaw_initialized_) {
        yaw_reference_ = mid;
        yaw_filtered_ = mid;
        yaw_initialized_ = true;
      } else if (!closure_active_) {
        yaw_filtered_ = wrap_angle(yaw_filtered_ + wrap_angle(mid - yaw_filtered_));
      }
      yaw_delta_ = wrap_angle(yaw_filtered_ - yaw_reference_);
    }
  }

  if (closure_active_) {
    closure_reference_valid_ = true;
  }
}

pinocchio::SE3 IkRequestBaseOffset::apply(const pinocchio::SE3 & target) const
{
  if (!enabled_ || !valid_) {
    return target;
  }
  pinocchio::SE3 out = target;
  out.translation() = target.translation() - origin_;
  if (use_yaw_ && yaw_active_ && yaw_initialized_) {
    const Eigen::Matrix3d R = rot_z(-yaw_delta_);
    out.rotation() = R * out.rotation();
    out.translation() = R * out.translation();
  }
  return out;
}

pinocchio::SE3 IkRequestBaseOffset::request_to_session(const pinocchio::SE3 & target) const
{
  if (!closure_ready()) {
    return apply(target);
  }
  pinocchio::SE3 out = target;
  out.translation() = target.translation() - origin_;
  if (use_yaw_ && yaw_active_ && yaw_initialized_) {
    const Eigen::Matrix3d R = rot_z(-yaw_delta_);
    out.rotation() = R * out.rotation();
    out.translation() = R * out.translation();
  }
  return out;
}

void IkRequestBaseOffset::set_measured_base_pose(double x, double y, double yaw)
{
  if (!std::isfinite(x) || !std::isfinite(y) || !std::isfinite(yaw)) {
    measured_base_pose_valid_ = false;
    return;
  }
  measured_base_pose_ = pinocchio::SE3(rot_z(yaw), Eigen::Vector3d(x, y, 0.0));
  measured_base_pose_valid_ = true;
}

pinocchio::SE3 IkRequestBaseOffset::session_to_control(const pinocchio::SE3 & target) const
{
  if (!closure_ready() || !measured_base_pose_valid_) {
    return target;
  }
  return measured_base_pose_.actInv(target);
}

}  // namespace marvin_qp_controller
