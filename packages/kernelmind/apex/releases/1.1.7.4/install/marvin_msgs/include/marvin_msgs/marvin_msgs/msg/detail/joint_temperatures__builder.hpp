// generated from rosidl_generator_cpp/resource/idl__builder.hpp.em
// with input from marvin_msgs:msg/JointTemperatures.idl
// generated code does not contain a copyright notice

#ifndef MARVIN_MSGS__MSG__DETAIL__JOINT_TEMPERATURES__BUILDER_HPP_
#define MARVIN_MSGS__MSG__DETAIL__JOINT_TEMPERATURES__BUILDER_HPP_

#include <algorithm>
#include <utility>

#include "marvin_msgs/msg/detail/joint_temperatures__struct.hpp"
#include "rosidl_runtime_cpp/message_initialization.hpp"


namespace marvin_msgs
{

namespace msg
{

namespace builder
{

class Init_JointTemperatures_temperature
{
public:
  explicit Init_JointTemperatures_temperature(::marvin_msgs::msg::JointTemperatures & msg)
  : msg_(msg)
  {}
  ::marvin_msgs::msg::JointTemperatures temperature(::marvin_msgs::msg::JointTemperatures::_temperature_type arg)
  {
    msg_.temperature = std::move(arg);
    return std::move(msg_);
  }

private:
  ::marvin_msgs::msg::JointTemperatures msg_;
};

class Init_JointTemperatures_name
{
public:
  explicit Init_JointTemperatures_name(::marvin_msgs::msg::JointTemperatures & msg)
  : msg_(msg)
  {}
  Init_JointTemperatures_temperature name(::marvin_msgs::msg::JointTemperatures::_name_type arg)
  {
    msg_.name = std::move(arg);
    return Init_JointTemperatures_temperature(msg_);
  }

private:
  ::marvin_msgs::msg::JointTemperatures msg_;
};

class Init_JointTemperatures_header
{
public:
  Init_JointTemperatures_header()
  : msg_(::rosidl_runtime_cpp::MessageInitialization::SKIP)
  {}
  Init_JointTemperatures_name header(::marvin_msgs::msg::JointTemperatures::_header_type arg)
  {
    msg_.header = std::move(arg);
    return Init_JointTemperatures_name(msg_);
  }

private:
  ::marvin_msgs::msg::JointTemperatures msg_;
};

}  // namespace builder

}  // namespace msg

template<typename MessageType>
auto build();

template<>
inline
auto build<::marvin_msgs::msg::JointTemperatures>()
{
  return marvin_msgs::msg::builder::Init_JointTemperatures_header();
}

}  // namespace marvin_msgs

#endif  // MARVIN_MSGS__MSG__DETAIL__JOINT_TEMPERATURES__BUILDER_HPP_
