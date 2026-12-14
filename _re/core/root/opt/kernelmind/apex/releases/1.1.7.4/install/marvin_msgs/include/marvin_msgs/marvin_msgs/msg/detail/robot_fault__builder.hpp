// generated from rosidl_generator_cpp/resource/idl__builder.hpp.em
// with input from marvin_msgs:msg/RobotFault.idl
// generated code does not contain a copyright notice

#ifndef MARVIN_MSGS__MSG__DETAIL__ROBOT_FAULT__BUILDER_HPP_
#define MARVIN_MSGS__MSG__DETAIL__ROBOT_FAULT__BUILDER_HPP_

#include <algorithm>
#include <utility>

#include "marvin_msgs/msg/detail/robot_fault__struct.hpp"
#include "rosidl_runtime_cpp/message_initialization.hpp"


namespace marvin_msgs
{

namespace msg
{

namespace builder
{

class Init_RobotFault_has_fault
{
public:
  explicit Init_RobotFault_has_fault(::marvin_msgs::msg::RobotFault & msg)
  : msg_(msg)
  {}
  ::marvin_msgs::msg::RobotFault has_fault(::marvin_msgs::msg::RobotFault::_has_fault_type arg)
  {
    msg_.has_fault = std::move(arg);
    return std::move(msg_);
  }

private:
  ::marvin_msgs::msg::RobotFault msg_;
};

class Init_RobotFault_servo_error_codes
{
public:
  explicit Init_RobotFault_servo_error_codes(::marvin_msgs::msg::RobotFault & msg)
  : msg_(msg)
  {}
  Init_RobotFault_has_fault servo_error_codes(::marvin_msgs::msg::RobotFault::_servo_error_codes_type arg)
  {
    msg_.servo_error_codes = std::move(arg);
    return Init_RobotFault_has_fault(msg_);
  }

private:
  ::marvin_msgs::msg::RobotFault msg_;
};

class Init_RobotFault_state_error_code
{
public:
  explicit Init_RobotFault_state_error_code(::marvin_msgs::msg::RobotFault & msg)
  : msg_(msg)
  {}
  Init_RobotFault_servo_error_codes state_error_code(::marvin_msgs::msg::RobotFault::_state_error_code_type arg)
  {
    msg_.state_error_code = std::move(arg);
    return Init_RobotFault_servo_error_codes(msg_);
  }

private:
  ::marvin_msgs::msg::RobotFault msg_;
};

class Init_RobotFault_commanded_state
{
public:
  explicit Init_RobotFault_commanded_state(::marvin_msgs::msg::RobotFault & msg)
  : msg_(msg)
  {}
  Init_RobotFault_state_error_code commanded_state(::marvin_msgs::msg::RobotFault::_commanded_state_type arg)
  {
    msg_.commanded_state = std::move(arg);
    return Init_RobotFault_state_error_code(msg_);
  }

private:
  ::marvin_msgs::msg::RobotFault msg_;
};

class Init_RobotFault_current_state
{
public:
  explicit Init_RobotFault_current_state(::marvin_msgs::msg::RobotFault & msg)
  : msg_(msg)
  {}
  Init_RobotFault_commanded_state current_state(::marvin_msgs::msg::RobotFault::_current_state_type arg)
  {
    msg_.current_state = std::move(arg);
    return Init_RobotFault_commanded_state(msg_);
  }

private:
  ::marvin_msgs::msg::RobotFault msg_;
};

class Init_RobotFault_component
{
public:
  Init_RobotFault_component()
  : msg_(::rosidl_runtime_cpp::MessageInitialization::SKIP)
  {}
  Init_RobotFault_current_state component(::marvin_msgs::msg::RobotFault::_component_type arg)
  {
    msg_.component = std::move(arg);
    return Init_RobotFault_current_state(msg_);
  }

private:
  ::marvin_msgs::msg::RobotFault msg_;
};

}  // namespace builder

}  // namespace msg

template<typename MessageType>
auto build();

template<>
inline
auto build<::marvin_msgs::msg::RobotFault>()
{
  return marvin_msgs::msg::builder::Init_RobotFault_component();
}

}  // namespace marvin_msgs

#endif  // MARVIN_MSGS__MSG__DETAIL__ROBOT_FAULT__BUILDER_HPP_
