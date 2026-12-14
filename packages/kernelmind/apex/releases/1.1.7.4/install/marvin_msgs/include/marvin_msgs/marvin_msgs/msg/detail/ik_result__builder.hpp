// generated from rosidl_generator_cpp/resource/idl__builder.hpp.em
// with input from marvin_msgs:msg/IKResult.idl
// generated code does not contain a copyright notice

#ifndef MARVIN_MSGS__MSG__DETAIL__IK_RESULT__BUILDER_HPP_
#define MARVIN_MSGS__MSG__DETAIL__IK_RESULT__BUILDER_HPP_

#include <algorithm>
#include <utility>

#include "marvin_msgs/msg/detail/ik_result__struct.hpp"
#include "rosidl_runtime_cpp/message_initialization.hpp"


namespace marvin_msgs
{

namespace msg
{

namespace builder
{

class Init_IKResult_joint_state
{
public:
  explicit Init_IKResult_joint_state(::marvin_msgs::msg::IKResult & msg)
  : msg_(msg)
  {}
  ::marvin_msgs::msg::IKResult joint_state(::marvin_msgs::msg::IKResult::_joint_state_type arg)
  {
    msg_.joint_state = std::move(arg);
    return std::move(msg_);
  }

private:
  ::marvin_msgs::msg::IKResult msg_;
};

class Init_IKResult_available
{
public:
  explicit Init_IKResult_available(::marvin_msgs::msg::IKResult & msg)
  : msg_(msg)
  {}
  Init_IKResult_joint_state available(::marvin_msgs::msg::IKResult::_available_type arg)
  {
    msg_.available = std::move(arg);
    return Init_IKResult_joint_state(msg_);
  }

private:
  ::marvin_msgs::msg::IKResult msg_;
};

class Init_IKResult_header
{
public:
  Init_IKResult_header()
  : msg_(::rosidl_runtime_cpp::MessageInitialization::SKIP)
  {}
  Init_IKResult_available header(::marvin_msgs::msg::IKResult::_header_type arg)
  {
    msg_.header = std::move(arg);
    return Init_IKResult_available(msg_);
  }

private:
  ::marvin_msgs::msg::IKResult msg_;
};

}  // namespace builder

}  // namespace msg

template<typename MessageType>
auto build();

template<>
inline
auto build<::marvin_msgs::msg::IKResult>()
{
  return marvin_msgs::msg::builder::Init_IKResult_header();
}

}  // namespace marvin_msgs

#endif  // MARVIN_MSGS__MSG__DETAIL__IK_RESULT__BUILDER_HPP_
