// generated from rosidl_generator_cpp/resource/idl__builder.hpp.em
// with input from marvin_msgs:msg/JointcmdBody.idl
// generated code does not contain a copyright notice

#ifndef MARVIN_MSGS__MSG__DETAIL__JOINTCMD_BODY__BUILDER_HPP_
#define MARVIN_MSGS__MSG__DETAIL__JOINTCMD_BODY__BUILDER_HPP_

#include <algorithm>
#include <utility>

#include "marvin_msgs/msg/detail/jointcmd_body__struct.hpp"
#include "rosidl_runtime_cpp/message_initialization.hpp"


namespace marvin_msgs
{

namespace msg
{

namespace builder
{

class Init_JointcmdBody_positions
{
public:
  explicit Init_JointcmdBody_positions(::marvin_msgs::msg::JointcmdBody & msg)
  : msg_(msg)
  {}
  ::marvin_msgs::msg::JointcmdBody positions(::marvin_msgs::msg::JointcmdBody::_positions_type arg)
  {
    msg_.positions = std::move(arg);
    return std::move(msg_);
  }

private:
  ::marvin_msgs::msg::JointcmdBody msg_;
};

class Init_JointcmdBody_header
{
public:
  Init_JointcmdBody_header()
  : msg_(::rosidl_runtime_cpp::MessageInitialization::SKIP)
  {}
  Init_JointcmdBody_positions header(::marvin_msgs::msg::JointcmdBody::_header_type arg)
  {
    msg_.header = std::move(arg);
    return Init_JointcmdBody_positions(msg_);
  }

private:
  ::marvin_msgs::msg::JointcmdBody msg_;
};

}  // namespace builder

}  // namespace msg

template<typename MessageType>
auto build();

template<>
inline
auto build<::marvin_msgs::msg::JointcmdBody>()
{
  return marvin_msgs::msg::builder::Init_JointcmdBody_header();
}

}  // namespace marvin_msgs

#endif  // MARVIN_MSGS__MSG__DETAIL__JOINTCMD_BODY__BUILDER_HPP_
