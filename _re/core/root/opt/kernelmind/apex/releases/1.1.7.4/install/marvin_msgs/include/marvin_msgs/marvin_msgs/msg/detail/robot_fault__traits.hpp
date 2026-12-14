// generated from rosidl_generator_cpp/resource/idl__traits.hpp.em
// with input from marvin_msgs:msg/RobotFault.idl
// generated code does not contain a copyright notice

#ifndef MARVIN_MSGS__MSG__DETAIL__ROBOT_FAULT__TRAITS_HPP_
#define MARVIN_MSGS__MSG__DETAIL__ROBOT_FAULT__TRAITS_HPP_

#include <stdint.h>

#include <sstream>
#include <string>
#include <type_traits>

#include "marvin_msgs/msg/detail/robot_fault__struct.hpp"
#include "rosidl_runtime_cpp/traits.hpp"

namespace marvin_msgs
{

namespace msg
{

inline void to_flow_style_yaml(
  const RobotFault & msg,
  std::ostream & out)
{
  out << "{";
  // member: component
  {
    out << "component: ";
    rosidl_generator_traits::value_to_yaml(msg.component, out);
    out << ", ";
  }

  // member: current_state
  {
    out << "current_state: ";
    rosidl_generator_traits::value_to_yaml(msg.current_state, out);
    out << ", ";
  }

  // member: commanded_state
  {
    out << "commanded_state: ";
    rosidl_generator_traits::value_to_yaml(msg.commanded_state, out);
    out << ", ";
  }

  // member: state_error_code
  {
    out << "state_error_code: ";
    rosidl_generator_traits::value_to_yaml(msg.state_error_code, out);
    out << ", ";
  }

  // member: servo_error_codes
  {
    if (msg.servo_error_codes.size() == 0) {
      out << "servo_error_codes: []";
    } else {
      out << "servo_error_codes: [";
      size_t pending_items = msg.servo_error_codes.size();
      for (auto item : msg.servo_error_codes) {
        rosidl_generator_traits::value_to_yaml(item, out);
        if (--pending_items > 0) {
          out << ", ";
        }
      }
      out << "]";
    }
    out << ", ";
  }

  // member: has_fault
  {
    out << "has_fault: ";
    rosidl_generator_traits::value_to_yaml(msg.has_fault, out);
  }
  out << "}";
}  // NOLINT(readability/fn_size)

inline void to_block_style_yaml(
  const RobotFault & msg,
  std::ostream & out, size_t indentation = 0)
{
  // member: component
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    out << "component: ";
    rosidl_generator_traits::value_to_yaml(msg.component, out);
    out << "\n";
  }

  // member: current_state
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    out << "current_state: ";
    rosidl_generator_traits::value_to_yaml(msg.current_state, out);
    out << "\n";
  }

  // member: commanded_state
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    out << "commanded_state: ";
    rosidl_generator_traits::value_to_yaml(msg.commanded_state, out);
    out << "\n";
  }

  // member: state_error_code
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    out << "state_error_code: ";
    rosidl_generator_traits::value_to_yaml(msg.state_error_code, out);
    out << "\n";
  }

  // member: servo_error_codes
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    if (msg.servo_error_codes.size() == 0) {
      out << "servo_error_codes: []\n";
    } else {
      out << "servo_error_codes:\n";
      for (auto item : msg.servo_error_codes) {
        if (indentation > 0) {
          out << std::string(indentation, ' ');
        }
        out << "- ";
        rosidl_generator_traits::value_to_yaml(item, out);
        out << "\n";
      }
    }
  }

  // member: has_fault
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    out << "has_fault: ";
    rosidl_generator_traits::value_to_yaml(msg.has_fault, out);
    out << "\n";
  }
}  // NOLINT(readability/fn_size)

inline std::string to_yaml(const RobotFault & msg, bool use_flow_style = false)
{
  std::ostringstream out;
  if (use_flow_style) {
    to_flow_style_yaml(msg, out);
  } else {
    to_block_style_yaml(msg, out);
  }
  return out.str();
}

}  // namespace msg

}  // namespace marvin_msgs

namespace rosidl_generator_traits
{

[[deprecated("use marvin_msgs::msg::to_block_style_yaml() instead")]]
inline void to_yaml(
  const marvin_msgs::msg::RobotFault & msg,
  std::ostream & out, size_t indentation = 0)
{
  marvin_msgs::msg::to_block_style_yaml(msg, out, indentation);
}

[[deprecated("use marvin_msgs::msg::to_yaml() instead")]]
inline std::string to_yaml(const marvin_msgs::msg::RobotFault & msg)
{
  return marvin_msgs::msg::to_yaml(msg);
}

template<>
inline const char * data_type<marvin_msgs::msg::RobotFault>()
{
  return "marvin_msgs::msg::RobotFault";
}

template<>
inline const char * name<marvin_msgs::msg::RobotFault>()
{
  return "marvin_msgs/msg/RobotFault";
}

template<>
struct has_fixed_size<marvin_msgs::msg::RobotFault>
  : std::integral_constant<bool, false> {};

template<>
struct has_bounded_size<marvin_msgs::msg::RobotFault>
  : std::integral_constant<bool, false> {};

template<>
struct is_message<marvin_msgs::msg::RobotFault>
  : std::true_type {};

}  // namespace rosidl_generator_traits

#endif  // MARVIN_MSGS__MSG__DETAIL__ROBOT_FAULT__TRAITS_HPP_
