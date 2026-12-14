#pragma once

#include <optional>
#include <string>

#include <Eigen/Core>
#include <marvin_msgs/msg/ik_request.hpp>
#include <pinocchio/spatial/se3.hpp>

namespace marvin_qp_controller
{

class IkRequestBaseOffset
{
public:
  // source selects where the moving local origin comes from:
  //   "foot_midpoint" — midpoint of the two foot targets (z per use_z)
  //   "pelvis"        — ground projection (xy, z=0) of the pelvis target
  //   "none"          — disable the offset entirely; apply() is a no-op and no
  //                     keypoint is ever shifted (origin stays invalid)
  void configure(
    bool enabled, double filter_alpha, bool use_z, std::string default_frame,
    std::string source = "foot_midpoint", bool use_yaw = false);
  void reset();
  void reset_yaw_reference();
  void configure_closure(bool enabled);
  void set_closure_active(bool active);
  void reset_closure_reference();
  std::string resolve_request_frame(const marvin_msgs::msg::IKRequest & msg) const;
  void set_yaw_active(bool active);
  void update_from_request(const marvin_msgs::msg::IKRequest & msg, const std::string & request_frame);
  pinocchio::SE3 apply(const pinocchio::SE3 & target) const;
  pinocchio::SE3 request_to_session(const pinocchio::SE3 & target) const;
  void set_measured_base_pose(double x, double y, double yaw);
  pinocchio::SE3 session_to_control(const pinocchio::SE3 & target) const;

  bool visible() const { return enabled_ && valid_; }
  bool closure_active() const { return closure_enabled_ && closure_active_; }
  bool closure_ready() const { return closure_active() && closure_reference_valid_; }
  const Eigen::Vector3d & origin() const { return origin_; }
  double yaw_delta() const { return yaw_delta_; }
  const std::string & last_request_frame() const { return last_request_frame_; }

private:
  void reset_if_frame_changed(const std::string & request_frame);

  bool enabled_{true};
  bool use_z_{true};
  bool initialized_{false};
  bool valid_{false};
  bool use_yaw_{false};
  bool yaw_active_{false};
  bool closure_enabled_{false};
  bool closure_active_{false};
  bool closure_reference_valid_{false};
  bool measured_base_pose_valid_{false};
  bool yaw_initialized_{false};
  double filter_alpha_{0.2};
  double yaw_reference_{0.0};
  double yaw_filtered_{0.0};
  double yaw_delta_{0.0};
  std::string source_{"foot_midpoint"};
  std::string default_frame_{"base_link"};
  std::string last_request_frame_;
  Eigen::Vector3d origin_{Eigen::Vector3d::Zero()};
  pinocchio::SE3 measured_base_pose_{pinocchio::SE3::Identity()};
};

}  // namespace marvin_qp_controller
