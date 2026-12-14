// generated from rosidl_generator_cpp/resource/idl__builder.hpp.em
// with input from marvin_msgs:msg/RobotInfo.idl
// generated code does not contain a copyright notice

#ifndef MARVIN_MSGS__MSG__DETAIL__ROBOT_INFO__BUILDER_HPP_
#define MARVIN_MSGS__MSG__DETAIL__ROBOT_INFO__BUILDER_HPP_

#include <algorithm>
#include <utility>

#include "marvin_msgs/msg/detail/robot_info__struct.hpp"
#include "rosidl_runtime_cpp/message_initialization.hpp"


namespace marvin_msgs
{

namespace msg
{

namespace builder
{

class Init_RobotInfo_controller_version_text
{
public:
  explicit Init_RobotInfo_controller_version_text(::marvin_msgs::msg::RobotInfo & msg)
  : msg_(msg)
  {}
  ::marvin_msgs::msg::RobotInfo controller_version_text(::marvin_msgs::msg::RobotInfo::_controller_version_text_type arg)
  {
    msg_.controller_version_text = std::move(arg);
    return std::move(msg_);
  }

private:
  ::marvin_msgs::msg::RobotInfo msg_;
};

class Init_RobotInfo_controller_version
{
public:
  explicit Init_RobotInfo_controller_version(::marvin_msgs::msg::RobotInfo & msg)
  : msg_(msg)
  {}
  Init_RobotInfo_controller_version_text controller_version(::marvin_msgs::msg::RobotInfo::_controller_version_type arg)
  {
    msg_.controller_version = std::move(arg);
    return Init_RobotInfo_controller_version_text(msg_);
  }

private:
  ::marvin_msgs::msg::RobotInfo msg_;
};

class Init_RobotInfo_robot_type
{
public:
  explicit Init_RobotInfo_robot_type(::marvin_msgs::msg::RobotInfo & msg)
  : msg_(msg)
  {}
  Init_RobotInfo_controller_version robot_type(::marvin_msgs::msg::RobotInfo::_robot_type_type arg)
  {
    msg_.robot_type = std::move(arg);
    return Init_RobotInfo_controller_version(msg_);
  }

private:
  ::marvin_msgs::msg::RobotInfo msg_;
};

class Init_RobotInfo_header
{
public:
  Init_RobotInfo_header()
  : msg_(::rosidl_runtime_cpp::MessageInitialization::SKIP)
  {}
  Init_RobotInfo_robot_type header(::marvin_msgs::msg::RobotInfo::_header_type arg)
  {
    msg_.header = std::move(arg);
    return Init_RobotInfo_robot_type(msg_);
  }

private:
  ::marvin_msgs::msg::RobotInfo msg_;
};

}  // namespace builder

}  // namespace msg

template<typename MessageType>
auto build();

template<>
inline
auto build<::marvin_msgs::msg::RobotInfo>()
{
  return marvin_msgs::msg::builder::Init_RobotInfo_header();
}

}  // namespace marvin_msgs

#endif  // MARVIN_MSGS__MSG__DETAIL__ROBOT_INFO__BUILDER_HPP_
