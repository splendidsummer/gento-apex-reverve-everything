// generated from rosidl_generator_cpp/resource/idl__builder.hpp.em
// with input from marvin_msgs:msg/IKRequest.idl
// generated code does not contain a copyright notice

#ifndef MARVIN_MSGS__MSG__DETAIL__IK_REQUEST__BUILDER_HPP_
#define MARVIN_MSGS__MSG__DETAIL__IK_REQUEST__BUILDER_HPP_

#include <algorithm>
#include <utility>

#include "marvin_msgs/msg/detail/ik_request__struct.hpp"
#include "rosidl_runtime_cpp/message_initialization.hpp"


namespace marvin_msgs
{

namespace msg
{

namespace builder
{

class Init_IKRequest_joint_state
{
public:
  explicit Init_IKRequest_joint_state(::marvin_msgs::msg::IKRequest & msg)
  : msg_(msg)
  {}
  ::marvin_msgs::msg::IKRequest joint_state(::marvin_msgs::msg::IKRequest::_joint_state_type arg)
  {
    msg_.joint_state = std::move(arg);
    return std::move(msg_);
  }

private:
  ::marvin_msgs::msg::IKRequest msg_;
};

class Init_IKRequest_available
{
public:
  explicit Init_IKRequest_available(::marvin_msgs::msg::IKRequest & msg)
  : msg_(msg)
  {}
  Init_IKRequest_joint_state available(::marvin_msgs::msg::IKRequest::_available_type arg)
  {
    msg_.available = std::move(arg);
    return Init_IKRequest_joint_state(msg_);
  }

private:
  ::marvin_msgs::msg::IKRequest msg_;
};

class Init_IKRequest_right_knee_pose
{
public:
  explicit Init_IKRequest_right_knee_pose(::marvin_msgs::msg::IKRequest & msg)
  : msg_(msg)
  {}
  Init_IKRequest_available right_knee_pose(::marvin_msgs::msg::IKRequest::_right_knee_pose_type arg)
  {
    msg_.right_knee_pose = std::move(arg);
    return Init_IKRequest_available(msg_);
  }

private:
  ::marvin_msgs::msg::IKRequest msg_;
};

class Init_IKRequest_left_knee_pose
{
public:
  explicit Init_IKRequest_left_knee_pose(::marvin_msgs::msg::IKRequest & msg)
  : msg_(msg)
  {}
  Init_IKRequest_right_knee_pose left_knee_pose(::marvin_msgs::msg::IKRequest::_left_knee_pose_type arg)
  {
    msg_.left_knee_pose = std::move(arg);
    return Init_IKRequest_right_knee_pose(msg_);
  }

private:
  ::marvin_msgs::msg::IKRequest msg_;
};

class Init_IKRequest_right_foot_pose
{
public:
  explicit Init_IKRequest_right_foot_pose(::marvin_msgs::msg::IKRequest & msg)
  : msg_(msg)
  {}
  Init_IKRequest_left_knee_pose right_foot_pose(::marvin_msgs::msg::IKRequest::_right_foot_pose_type arg)
  {
    msg_.right_foot_pose = std::move(arg);
    return Init_IKRequest_left_knee_pose(msg_);
  }

private:
  ::marvin_msgs::msg::IKRequest msg_;
};

class Init_IKRequest_left_foot_pose
{
public:
  explicit Init_IKRequest_left_foot_pose(::marvin_msgs::msg::IKRequest & msg)
  : msg_(msg)
  {}
  Init_IKRequest_right_foot_pose left_foot_pose(::marvin_msgs::msg::IKRequest::_left_foot_pose_type arg)
  {
    msg_.left_foot_pose = std::move(arg);
    return Init_IKRequest_right_foot_pose(msg_);
  }

private:
  ::marvin_msgs::msg::IKRequest msg_;
};

class Init_IKRequest_pelvis_pose
{
public:
  explicit Init_IKRequest_pelvis_pose(::marvin_msgs::msg::IKRequest & msg)
  : msg_(msg)
  {}
  Init_IKRequest_left_foot_pose pelvis_pose(::marvin_msgs::msg::IKRequest::_pelvis_pose_type arg)
  {
    msg_.pelvis_pose = std::move(arg);
    return Init_IKRequest_left_foot_pose(msg_);
  }

private:
  ::marvin_msgs::msg::IKRequest msg_;
};

class Init_IKRequest_head_pose
{
public:
  explicit Init_IKRequest_head_pose(::marvin_msgs::msg::IKRequest & msg)
  : msg_(msg)
  {}
  Init_IKRequest_pelvis_pose head_pose(::marvin_msgs::msg::IKRequest::_head_pose_type arg)
  {
    msg_.head_pose = std::move(arg);
    return Init_IKRequest_pelvis_pose(msg_);
  }

private:
  ::marvin_msgs::msg::IKRequest msg_;
};

class Init_IKRequest_torso_pose
{
public:
  explicit Init_IKRequest_torso_pose(::marvin_msgs::msg::IKRequest & msg)
  : msg_(msg)
  {}
  Init_IKRequest_head_pose torso_pose(::marvin_msgs::msg::IKRequest::_torso_pose_type arg)
  {
    msg_.torso_pose = std::move(arg);
    return Init_IKRequest_head_pose(msg_);
  }

private:
  ::marvin_msgs::msg::IKRequest msg_;
};

class Init_IKRequest_right_elbow_pose
{
public:
  explicit Init_IKRequest_right_elbow_pose(::marvin_msgs::msg::IKRequest & msg)
  : msg_(msg)
  {}
  Init_IKRequest_torso_pose right_elbow_pose(::marvin_msgs::msg::IKRequest::_right_elbow_pose_type arg)
  {
    msg_.right_elbow_pose = std::move(arg);
    return Init_IKRequest_torso_pose(msg_);
  }

private:
  ::marvin_msgs::msg::IKRequest msg_;
};

class Init_IKRequest_left_elbow_pose
{
public:
  explicit Init_IKRequest_left_elbow_pose(::marvin_msgs::msg::IKRequest & msg)
  : msg_(msg)
  {}
  Init_IKRequest_right_elbow_pose left_elbow_pose(::marvin_msgs::msg::IKRequest::_left_elbow_pose_type arg)
  {
    msg_.left_elbow_pose = std::move(arg);
    return Init_IKRequest_right_elbow_pose(msg_);
  }

private:
  ::marvin_msgs::msg::IKRequest msg_;
};

class Init_IKRequest_right_hand_pose
{
public:
  explicit Init_IKRequest_right_hand_pose(::marvin_msgs::msg::IKRequest & msg)
  : msg_(msg)
  {}
  Init_IKRequest_left_elbow_pose right_hand_pose(::marvin_msgs::msg::IKRequest::_right_hand_pose_type arg)
  {
    msg_.right_hand_pose = std::move(arg);
    return Init_IKRequest_left_elbow_pose(msg_);
  }

private:
  ::marvin_msgs::msg::IKRequest msg_;
};

class Init_IKRequest_left_hand_pose
{
public:
  explicit Init_IKRequest_left_hand_pose(::marvin_msgs::msg::IKRequest & msg)
  : msg_(msg)
  {}
  Init_IKRequest_right_hand_pose left_hand_pose(::marvin_msgs::msg::IKRequest::_left_hand_pose_type arg)
  {
    msg_.left_hand_pose = std::move(arg);
    return Init_IKRequest_right_hand_pose(msg_);
  }

private:
  ::marvin_msgs::msg::IKRequest msg_;
};

class Init_IKRequest_header
{
public:
  Init_IKRequest_header()
  : msg_(::rosidl_runtime_cpp::MessageInitialization::SKIP)
  {}
  Init_IKRequest_left_hand_pose header(::marvin_msgs::msg::IKRequest::_header_type arg)
  {
    msg_.header = std::move(arg);
    return Init_IKRequest_left_hand_pose(msg_);
  }

private:
  ::marvin_msgs::msg::IKRequest msg_;
};

}  // namespace builder

}  // namespace msg

template<typename MessageType>
auto build();

template<>
inline
auto build<::marvin_msgs::msg::IKRequest>()
{
  return marvin_msgs::msg::builder::Init_IKRequest_header();
}

}  // namespace marvin_msgs

#endif  // MARVIN_MSGS__MSG__DETAIL__IK_REQUEST__BUILDER_HPP_
