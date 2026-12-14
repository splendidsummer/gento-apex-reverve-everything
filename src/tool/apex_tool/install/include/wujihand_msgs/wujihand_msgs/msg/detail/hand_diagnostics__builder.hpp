// generated from rosidl_generator_cpp/resource/idl__builder.hpp.em
// with input from wujihand_msgs:msg/HandDiagnostics.idl
// generated code does not contain a copyright notice

#ifndef WUJIHAND_MSGS__MSG__DETAIL__HAND_DIAGNOSTICS__BUILDER_HPP_
#define WUJIHAND_MSGS__MSG__DETAIL__HAND_DIAGNOSTICS__BUILDER_HPP_

#include <algorithm>
#include <utility>

#include "wujihand_msgs/msg/detail/hand_diagnostics__struct.hpp"
#include "rosidl_runtime_cpp/message_initialization.hpp"


namespace wujihand_msgs
{

namespace msg
{

namespace builder
{

class Init_HandDiagnostics_effort_limits
{
public:
  explicit Init_HandDiagnostics_effort_limits(::wujihand_msgs::msg::HandDiagnostics & msg)
  : msg_(msg)
  {}
  ::wujihand_msgs::msg::HandDiagnostics effort_limits(::wujihand_msgs::msg::HandDiagnostics::_effort_limits_type arg)
  {
    msg_.effort_limits = std::move(arg);
    return std::move(msg_);
  }

private:
  ::wujihand_msgs::msg::HandDiagnostics msg_;
};

class Init_HandDiagnostics_enabled
{
public:
  explicit Init_HandDiagnostics_enabled(::wujihand_msgs::msg::HandDiagnostics & msg)
  : msg_(msg)
  {}
  Init_HandDiagnostics_effort_limits enabled(::wujihand_msgs::msg::HandDiagnostics::_enabled_type arg)
  {
    msg_.enabled = std::move(arg);
    return Init_HandDiagnostics_effort_limits(msg_);
  }

private:
  ::wujihand_msgs::msg::HandDiagnostics msg_;
};

class Init_HandDiagnostics_error_codes
{
public:
  explicit Init_HandDiagnostics_error_codes(::wujihand_msgs::msg::HandDiagnostics & msg)
  : msg_(msg)
  {}
  Init_HandDiagnostics_enabled error_codes(::wujihand_msgs::msg::HandDiagnostics::_error_codes_type arg)
  {
    msg_.error_codes = std::move(arg);
    return Init_HandDiagnostics_enabled(msg_);
  }

private:
  ::wujihand_msgs::msg::HandDiagnostics msg_;
};

class Init_HandDiagnostics_joint_temperatures
{
public:
  explicit Init_HandDiagnostics_joint_temperatures(::wujihand_msgs::msg::HandDiagnostics & msg)
  : msg_(msg)
  {}
  Init_HandDiagnostics_error_codes joint_temperatures(::wujihand_msgs::msg::HandDiagnostics::_joint_temperatures_type arg)
  {
    msg_.joint_temperatures = std::move(arg);
    return Init_HandDiagnostics_error_codes(msg_);
  }

private:
  ::wujihand_msgs::msg::HandDiagnostics msg_;
};

class Init_HandDiagnostics_input_voltage
{
public:
  explicit Init_HandDiagnostics_input_voltage(::wujihand_msgs::msg::HandDiagnostics & msg)
  : msg_(msg)
  {}
  Init_HandDiagnostics_joint_temperatures input_voltage(::wujihand_msgs::msg::HandDiagnostics::_input_voltage_type arg)
  {
    msg_.input_voltage = std::move(arg);
    return Init_HandDiagnostics_joint_temperatures(msg_);
  }

private:
  ::wujihand_msgs::msg::HandDiagnostics msg_;
};

class Init_HandDiagnostics_system_temperature
{
public:
  explicit Init_HandDiagnostics_system_temperature(::wujihand_msgs::msg::HandDiagnostics & msg)
  : msg_(msg)
  {}
  Init_HandDiagnostics_input_voltage system_temperature(::wujihand_msgs::msg::HandDiagnostics::_system_temperature_type arg)
  {
    msg_.system_temperature = std::move(arg);
    return Init_HandDiagnostics_input_voltage(msg_);
  }

private:
  ::wujihand_msgs::msg::HandDiagnostics msg_;
};

class Init_HandDiagnostics_handedness
{
public:
  explicit Init_HandDiagnostics_handedness(::wujihand_msgs::msg::HandDiagnostics & msg)
  : msg_(msg)
  {}
  Init_HandDiagnostics_system_temperature handedness(::wujihand_msgs::msg::HandDiagnostics::_handedness_type arg)
  {
    msg_.handedness = std::move(arg);
    return Init_HandDiagnostics_system_temperature(msg_);
  }

private:
  ::wujihand_msgs::msg::HandDiagnostics msg_;
};

class Init_HandDiagnostics_header
{
public:
  Init_HandDiagnostics_header()
  : msg_(::rosidl_runtime_cpp::MessageInitialization::SKIP)
  {}
  Init_HandDiagnostics_handedness header(::wujihand_msgs::msg::HandDiagnostics::_header_type arg)
  {
    msg_.header = std::move(arg);
    return Init_HandDiagnostics_handedness(msg_);
  }

private:
  ::wujihand_msgs::msg::HandDiagnostics msg_;
};

}  // namespace builder

}  // namespace msg

template<typename MessageType>
auto build();

template<>
inline
auto build<::wujihand_msgs::msg::HandDiagnostics>()
{
  return wujihand_msgs::msg::builder::Init_HandDiagnostics_header();
}

}  // namespace wujihand_msgs

#endif  // WUJIHAND_MSGS__MSG__DETAIL__HAND_DIAGNOSTICS__BUILDER_HPP_
