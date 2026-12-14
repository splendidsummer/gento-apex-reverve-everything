// generated from rosidl_generator_cpp/resource/idl__builder.hpp.em
// with input from marvin_msgs:msg/Jointfeedback.idl
// generated code does not contain a copyright notice

#ifndef MARVIN_MSGS__MSG__DETAIL__JOINTFEEDBACK__BUILDER_HPP_
#define MARVIN_MSGS__MSG__DETAIL__JOINTFEEDBACK__BUILDER_HPP_

#include <algorithm>
#include <utility>

#include "marvin_msgs/msg/detail/jointfeedback__struct.hpp"
#include "rosidl_runtime_cpp/message_initialization.hpp"


namespace marvin_msgs
{

namespace msg
{

namespace builder
{

class Init_Jointfeedback_head_efforts
{
public:
  explicit Init_Jointfeedback_head_efforts(::marvin_msgs::msg::Jointfeedback & msg)
  : msg_(msg)
  {}
  ::marvin_msgs::msg::Jointfeedback head_efforts(::marvin_msgs::msg::Jointfeedback::_head_efforts_type arg)
  {
    msg_.head_efforts = std::move(arg);
    return std::move(msg_);
  }

private:
  ::marvin_msgs::msg::Jointfeedback msg_;
};

class Init_Jointfeedback_head_velocities
{
public:
  explicit Init_Jointfeedback_head_velocities(::marvin_msgs::msg::Jointfeedback & msg)
  : msg_(msg)
  {}
  Init_Jointfeedback_head_efforts head_velocities(::marvin_msgs::msg::Jointfeedback::_head_velocities_type arg)
  {
    msg_.head_velocities = std::move(arg);
    return Init_Jointfeedback_head_efforts(msg_);
  }

private:
  ::marvin_msgs::msg::Jointfeedback msg_;
};

class Init_Jointfeedback_head_positions
{
public:
  explicit Init_Jointfeedback_head_positions(::marvin_msgs::msg::Jointfeedback & msg)
  : msg_(msg)
  {}
  Init_Jointfeedback_head_velocities head_positions(::marvin_msgs::msg::Jointfeedback::_head_positions_type arg)
  {
    msg_.head_positions = std::move(arg);
    return Init_Jointfeedback_head_velocities(msg_);
  }

private:
  ::marvin_msgs::msg::Jointfeedback msg_;
};

class Init_Jointfeedback_body_efforts
{
public:
  explicit Init_Jointfeedback_body_efforts(::marvin_msgs::msg::Jointfeedback & msg)
  : msg_(msg)
  {}
  Init_Jointfeedback_head_positions body_efforts(::marvin_msgs::msg::Jointfeedback::_body_efforts_type arg)
  {
    msg_.body_efforts = std::move(arg);
    return Init_Jointfeedback_head_positions(msg_);
  }

private:
  ::marvin_msgs::msg::Jointfeedback msg_;
};

class Init_Jointfeedback_body_velocities
{
public:
  explicit Init_Jointfeedback_body_velocities(::marvin_msgs::msg::Jointfeedback & msg)
  : msg_(msg)
  {}
  Init_Jointfeedback_body_efforts body_velocities(::marvin_msgs::msg::Jointfeedback::_body_velocities_type arg)
  {
    msg_.body_velocities = std::move(arg);
    return Init_Jointfeedback_body_efforts(msg_);
  }

private:
  ::marvin_msgs::msg::Jointfeedback msg_;
};

class Init_Jointfeedback_body_positions
{
public:
  explicit Init_Jointfeedback_body_positions(::marvin_msgs::msg::Jointfeedback & msg)
  : msg_(msg)
  {}
  Init_Jointfeedback_body_velocities body_positions(::marvin_msgs::msg::Jointfeedback::_body_positions_type arg)
  {
    msg_.body_positions = std::move(arg);
    return Init_Jointfeedback_body_velocities(msg_);
  }

private:
  ::marvin_msgs::msg::Jointfeedback msg_;
};

class Init_Jointfeedback_arm_efforts
{
public:
  explicit Init_Jointfeedback_arm_efforts(::marvin_msgs::msg::Jointfeedback & msg)
  : msg_(msg)
  {}
  Init_Jointfeedback_body_positions arm_efforts(::marvin_msgs::msg::Jointfeedback::_arm_efforts_type arg)
  {
    msg_.arm_efforts = std::move(arg);
    return Init_Jointfeedback_body_positions(msg_);
  }

private:
  ::marvin_msgs::msg::Jointfeedback msg_;
};

class Init_Jointfeedback_arm_velocities
{
public:
  explicit Init_Jointfeedback_arm_velocities(::marvin_msgs::msg::Jointfeedback & msg)
  : msg_(msg)
  {}
  Init_Jointfeedback_arm_efforts arm_velocities(::marvin_msgs::msg::Jointfeedback::_arm_velocities_type arg)
  {
    msg_.arm_velocities = std::move(arg);
    return Init_Jointfeedback_arm_efforts(msg_);
  }

private:
  ::marvin_msgs::msg::Jointfeedback msg_;
};

class Init_Jointfeedback_arm_positions
{
public:
  explicit Init_Jointfeedback_arm_positions(::marvin_msgs::msg::Jointfeedback & msg)
  : msg_(msg)
  {}
  Init_Jointfeedback_arm_velocities arm_positions(::marvin_msgs::msg::Jointfeedback::_arm_positions_type arg)
  {
    msg_.arm_positions = std::move(arg);
    return Init_Jointfeedback_arm_velocities(msg_);
  }

private:
  ::marvin_msgs::msg::Jointfeedback msg_;
};

class Init_Jointfeedback_header
{
public:
  Init_Jointfeedback_header()
  : msg_(::rosidl_runtime_cpp::MessageInitialization::SKIP)
  {}
  Init_Jointfeedback_arm_positions header(::marvin_msgs::msg::Jointfeedback::_header_type arg)
  {
    msg_.header = std::move(arg);
    return Init_Jointfeedback_arm_positions(msg_);
  }

private:
  ::marvin_msgs::msg::Jointfeedback msg_;
};

}  // namespace builder

}  // namespace msg

template<typename MessageType>
auto build();

template<>
inline
auto build<::marvin_msgs::msg::Jointfeedback>()
{
  return marvin_msgs::msg::builder::Init_Jointfeedback_header();
}

}  // namespace marvin_msgs

#endif  // MARVIN_MSGS__MSG__DETAIL__JOINTFEEDBACK__BUILDER_HPP_
