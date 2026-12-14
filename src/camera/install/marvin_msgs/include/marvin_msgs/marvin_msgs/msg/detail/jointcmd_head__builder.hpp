// generated from rosidl_generator_cpp/resource/idl__builder.hpp.em
// with input from marvin_msgs:msg/JointcmdHead.idl
// generated code does not contain a copyright notice

#ifndef MARVIN_MSGS__MSG__DETAIL__JOINTCMD_HEAD__BUILDER_HPP_
#define MARVIN_MSGS__MSG__DETAIL__JOINTCMD_HEAD__BUILDER_HPP_

#include <algorithm>
#include <utility>

#include "marvin_msgs/msg/detail/jointcmd_head__struct.hpp"
#include "rosidl_runtime_cpp/message_initialization.hpp"


namespace marvin_msgs
{

namespace msg
{

namespace builder
{

class Init_JointcmdHead_positions
{
public:
  explicit Init_JointcmdHead_positions(::marvin_msgs::msg::JointcmdHead & msg)
  : msg_(msg)
  {}
  ::marvin_msgs::msg::JointcmdHead positions(::marvin_msgs::msg::JointcmdHead::_positions_type arg)
  {
    msg_.positions = std::move(arg);
    return std::move(msg_);
  }

private:
  ::marvin_msgs::msg::JointcmdHead msg_;
};

class Init_JointcmdHead_header
{
public:
  Init_JointcmdHead_header()
  : msg_(::rosidl_runtime_cpp::MessageInitialization::SKIP)
  {}
  Init_JointcmdHead_positions header(::marvin_msgs::msg::JointcmdHead::_header_type arg)
  {
    msg_.header = std::move(arg);
    return Init_JointcmdHead_positions(msg_);
  }

private:
  ::marvin_msgs::msg::JointcmdHead msg_;
};

}  // namespace builder

}  // namespace msg

template<typename MessageType>
auto build();

template<>
inline
auto build<::marvin_msgs::msg::JointcmdHead>()
{
  return marvin_msgs::msg::builder::Init_JointcmdHead_header();
}

}  // namespace marvin_msgs

#endif  // MARVIN_MSGS__MSG__DETAIL__JOINTCMD_HEAD__BUILDER_HPP_
