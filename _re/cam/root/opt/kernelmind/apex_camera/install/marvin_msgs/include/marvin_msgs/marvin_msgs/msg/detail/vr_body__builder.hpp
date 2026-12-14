// generated from rosidl_generator_cpp/resource/idl__builder.hpp.em
// with input from marvin_msgs:msg/VrBody.idl
// generated code does not contain a copyright notice

#ifndef MARVIN_MSGS__MSG__DETAIL__VR_BODY__BUILDER_HPP_
#define MARVIN_MSGS__MSG__DETAIL__VR_BODY__BUILDER_HPP_

#include <algorithm>
#include <utility>

#include "marvin_msgs/msg/detail/vr_body__struct.hpp"
#include "rosidl_runtime_cpp/message_initialization.hpp"


namespace marvin_msgs
{

namespace msg
{

namespace builder
{

class Init_VrBody_available
{
public:
  explicit Init_VrBody_available(::marvin_msgs::msg::VrBody & msg)
  : msg_(msg)
  {}
  ::marvin_msgs::msg::VrBody available(::marvin_msgs::msg::VrBody::_available_type arg)
  {
    msg_.available = std::move(arg);
    return std::move(msg_);
  }

private:
  ::marvin_msgs::msg::VrBody msg_;
};

class Init_VrBody_right_knee_pose
{
public:
  explicit Init_VrBody_right_knee_pose(::marvin_msgs::msg::VrBody & msg)
  : msg_(msg)
  {}
  Init_VrBody_available right_knee_pose(::marvin_msgs::msg::VrBody::_right_knee_pose_type arg)
  {
    msg_.right_knee_pose = std::move(arg);
    return Init_VrBody_available(msg_);
  }

private:
  ::marvin_msgs::msg::VrBody msg_;
};

class Init_VrBody_left_knee_pose
{
public:
  explicit Init_VrBody_left_knee_pose(::marvin_msgs::msg::VrBody & msg)
  : msg_(msg)
  {}
  Init_VrBody_right_knee_pose left_knee_pose(::marvin_msgs::msg::VrBody::_left_knee_pose_type arg)
  {
    msg_.left_knee_pose = std::move(arg);
    return Init_VrBody_right_knee_pose(msg_);
  }

private:
  ::marvin_msgs::msg::VrBody msg_;
};

class Init_VrBody_right_foot_pose
{
public:
  explicit Init_VrBody_right_foot_pose(::marvin_msgs::msg::VrBody & msg)
  : msg_(msg)
  {}
  Init_VrBody_left_knee_pose right_foot_pose(::marvin_msgs::msg::VrBody::_right_foot_pose_type arg)
  {
    msg_.right_foot_pose = std::move(arg);
    return Init_VrBody_left_knee_pose(msg_);
  }

private:
  ::marvin_msgs::msg::VrBody msg_;
};

class Init_VrBody_left_foot_pose
{
public:
  explicit Init_VrBody_left_foot_pose(::marvin_msgs::msg::VrBody & msg)
  : msg_(msg)
  {}
  Init_VrBody_right_foot_pose left_foot_pose(::marvin_msgs::msg::VrBody::_left_foot_pose_type arg)
  {
    msg_.left_foot_pose = std::move(arg);
    return Init_VrBody_right_foot_pose(msg_);
  }

private:
  ::marvin_msgs::msg::VrBody msg_;
};

class Init_VrBody_pelvis_pose
{
public:
  explicit Init_VrBody_pelvis_pose(::marvin_msgs::msg::VrBody & msg)
  : msg_(msg)
  {}
  Init_VrBody_left_foot_pose pelvis_pose(::marvin_msgs::msg::VrBody::_pelvis_pose_type arg)
  {
    msg_.pelvis_pose = std::move(arg);
    return Init_VrBody_left_foot_pose(msg_);
  }

private:
  ::marvin_msgs::msg::VrBody msg_;
};

class Init_VrBody_head_pose
{
public:
  explicit Init_VrBody_head_pose(::marvin_msgs::msg::VrBody & msg)
  : msg_(msg)
  {}
  Init_VrBody_pelvis_pose head_pose(::marvin_msgs::msg::VrBody::_head_pose_type arg)
  {
    msg_.head_pose = std::move(arg);
    return Init_VrBody_pelvis_pose(msg_);
  }

private:
  ::marvin_msgs::msg::VrBody msg_;
};

class Init_VrBody_torso_pose
{
public:
  explicit Init_VrBody_torso_pose(::marvin_msgs::msg::VrBody & msg)
  : msg_(msg)
  {}
  Init_VrBody_head_pose torso_pose(::marvin_msgs::msg::VrBody::_torso_pose_type arg)
  {
    msg_.torso_pose = std::move(arg);
    return Init_VrBody_head_pose(msg_);
  }

private:
  ::marvin_msgs::msg::VrBody msg_;
};

class Init_VrBody_right_elbow_pose
{
public:
  explicit Init_VrBody_right_elbow_pose(::marvin_msgs::msg::VrBody & msg)
  : msg_(msg)
  {}
  Init_VrBody_torso_pose right_elbow_pose(::marvin_msgs::msg::VrBody::_right_elbow_pose_type arg)
  {
    msg_.right_elbow_pose = std::move(arg);
    return Init_VrBody_torso_pose(msg_);
  }

private:
  ::marvin_msgs::msg::VrBody msg_;
};

class Init_VrBody_left_elbow_pose
{
public:
  explicit Init_VrBody_left_elbow_pose(::marvin_msgs::msg::VrBody & msg)
  : msg_(msg)
  {}
  Init_VrBody_right_elbow_pose left_elbow_pose(::marvin_msgs::msg::VrBody::_left_elbow_pose_type arg)
  {
    msg_.left_elbow_pose = std::move(arg);
    return Init_VrBody_right_elbow_pose(msg_);
  }

private:
  ::marvin_msgs::msg::VrBody msg_;
};

class Init_VrBody_header
{
public:
  Init_VrBody_header()
  : msg_(::rosidl_runtime_cpp::MessageInitialization::SKIP)
  {}
  Init_VrBody_left_elbow_pose header(::marvin_msgs::msg::VrBody::_header_type arg)
  {
    msg_.header = std::move(arg);
    return Init_VrBody_left_elbow_pose(msg_);
  }

private:
  ::marvin_msgs::msg::VrBody msg_;
};

}  // namespace builder

}  // namespace msg

template<typename MessageType>
auto build();

template<>
inline
auto build<::marvin_msgs::msg::VrBody>()
{
  return marvin_msgs::msg::builder::Init_VrBody_header();
}

}  // namespace marvin_msgs

#endif  // MARVIN_MSGS__MSG__DETAIL__VR_BODY__BUILDER_HPP_
