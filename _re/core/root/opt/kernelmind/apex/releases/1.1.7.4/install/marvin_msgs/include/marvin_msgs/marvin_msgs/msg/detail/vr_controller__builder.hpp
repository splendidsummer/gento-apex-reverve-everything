// generated from rosidl_generator_cpp/resource/idl__builder.hpp.em
// with input from marvin_msgs:msg/VrController.idl
// generated code does not contain a copyright notice

#ifndef MARVIN_MSGS__MSG__DETAIL__VR_CONTROLLER__BUILDER_HPP_
#define MARVIN_MSGS__MSG__DETAIL__VR_CONTROLLER__BUILDER_HPP_

#include <algorithm>
#include <utility>

#include "marvin_msgs/msg/detail/vr_controller__struct.hpp"
#include "rosidl_runtime_cpp/message_initialization.hpp"


namespace marvin_msgs
{

namespace msg
{

namespace builder
{

class Init_VrController_right_con_buttons
{
public:
  explicit Init_VrController_right_con_buttons(::marvin_msgs::msg::VrController & msg)
  : msg_(msg)
  {}
  ::marvin_msgs::msg::VrController right_con_buttons(::marvin_msgs::msg::VrController::_right_con_buttons_type arg)
  {
    msg_.right_con_buttons = std::move(arg);
    return std::move(msg_);
  }

private:
  ::marvin_msgs::msg::VrController msg_;
};

class Init_VrController_right_con_axes
{
public:
  explicit Init_VrController_right_con_axes(::marvin_msgs::msg::VrController & msg)
  : msg_(msg)
  {}
  Init_VrController_right_con_buttons right_con_axes(::marvin_msgs::msg::VrController::_right_con_axes_type arg)
  {
    msg_.right_con_axes = std::move(arg);
    return Init_VrController_right_con_buttons(msg_);
  }

private:
  ::marvin_msgs::msg::VrController msg_;
};

class Init_VrController_left_con_buttons
{
public:
  explicit Init_VrController_left_con_buttons(::marvin_msgs::msg::VrController & msg)
  : msg_(msg)
  {}
  Init_VrController_right_con_axes left_con_buttons(::marvin_msgs::msg::VrController::_left_con_buttons_type arg)
  {
    msg_.left_con_buttons = std::move(arg);
    return Init_VrController_right_con_axes(msg_);
  }

private:
  ::marvin_msgs::msg::VrController msg_;
};

class Init_VrController_left_con_axes
{
public:
  explicit Init_VrController_left_con_axes(::marvin_msgs::msg::VrController & msg)
  : msg_(msg)
  {}
  Init_VrController_left_con_buttons left_con_axes(::marvin_msgs::msg::VrController::_left_con_axes_type arg)
  {
    msg_.left_con_axes = std::move(arg);
    return Init_VrController_left_con_buttons(msg_);
  }

private:
  ::marvin_msgs::msg::VrController msg_;
};

class Init_VrController_right_hand_pose
{
public:
  explicit Init_VrController_right_hand_pose(::marvin_msgs::msg::VrController & msg)
  : msg_(msg)
  {}
  Init_VrController_left_con_axes right_hand_pose(::marvin_msgs::msg::VrController::_right_hand_pose_type arg)
  {
    msg_.right_hand_pose = std::move(arg);
    return Init_VrController_left_con_axes(msg_);
  }

private:
  ::marvin_msgs::msg::VrController msg_;
};

class Init_VrController_left_hand_pose
{
public:
  explicit Init_VrController_left_hand_pose(::marvin_msgs::msg::VrController & msg)
  : msg_(msg)
  {}
  Init_VrController_right_hand_pose left_hand_pose(::marvin_msgs::msg::VrController::_left_hand_pose_type arg)
  {
    msg_.left_hand_pose = std::move(arg);
    return Init_VrController_right_hand_pose(msg_);
  }

private:
  ::marvin_msgs::msg::VrController msg_;
};

class Init_VrController_header
{
public:
  Init_VrController_header()
  : msg_(::rosidl_runtime_cpp::MessageInitialization::SKIP)
  {}
  Init_VrController_left_hand_pose header(::marvin_msgs::msg::VrController::_header_type arg)
  {
    msg_.header = std::move(arg);
    return Init_VrController_left_hand_pose(msg_);
  }

private:
  ::marvin_msgs::msg::VrController msg_;
};

}  // namespace builder

}  // namespace msg

template<typename MessageType>
auto build();

template<>
inline
auto build<::marvin_msgs::msg::VrController>()
{
  return marvin_msgs::msg::builder::Init_VrController_header();
}

}  // namespace marvin_msgs

#endif  // MARVIN_MSGS__MSG__DETAIL__VR_CONTROLLER__BUILDER_HPP_
