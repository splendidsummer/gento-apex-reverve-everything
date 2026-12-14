// generated from rosidl_generator_cpp/resource/idl__traits.hpp.em
// with input from move:msg/State.idl
// generated code does not contain a copyright notice

#ifndef MOVE__MSG__DETAIL__STATE__TRAITS_HPP_
#define MOVE__MSG__DETAIL__STATE__TRAITS_HPP_

#include <stdint.h>

#include <sstream>
#include <string>
#include <type_traits>

#include "move/msg/detail/state__struct.hpp"
#include "rosidl_runtime_cpp/traits.hpp"

// Include directives for member types
// Member 'header'
#include "std_msgs/msg/detail/header__traits.hpp"
// Member 'speed'
#include "geometry_msgs/msg/detail/twist__traits.hpp"
// Member 'odometry'
#include "geometry_msgs/msg/detail/pose__traits.hpp"
// Member 'avoid_points'
#include "geometry_msgs/msg/detail/point__traits.hpp"

namespace move
{

namespace msg
{

inline void to_flow_style_yaml(
  const State & msg,
  std::ostream & out)
{
  out << "{";
  // member: header
  {
    out << "header: ";
    to_flow_style_yaml(msg.header, out);
    out << ", ";
  }

  // member: speed
  {
    out << "speed: ";
    to_flow_style_yaml(msg.speed, out);
    out << ", ";
  }

  // member: odometry
  {
    out << "odometry: ";
    to_flow_style_yaml(msg.odometry, out);
    out << ", ";
  }

  // member: is_soft_auto
  {
    out << "is_soft_auto: ";
    rosidl_generator_traits::value_to_yaml(msg.is_soft_auto, out);
    out << ", ";
  }

  // member: is_hard_auto
  {
    out << "is_hard_auto: ";
    rosidl_generator_traits::value_to_yaml(msg.is_hard_auto, out);
    out << ", ";
  }

  // member: is_joystick_on
  {
    out << "is_joystick_on: ";
    rosidl_generator_traits::value_to_yaml(msg.is_joystick_on, out);
    out << ", ";
  }

  // member: is_handle_on
  {
    out << "is_handle_on: ";
    rosidl_generator_traits::value_to_yaml(msg.is_handle_on, out);
    out << ", ";
  }

  // member: is_parking_mode
  {
    out << "is_parking_mode: ";
    rosidl_generator_traits::value_to_yaml(msg.is_parking_mode, out);
    out << ", ";
  }

  // member: is_avoid
  {
    out << "is_avoid: ";
    rosidl_generator_traits::value_to_yaml(msg.is_avoid, out);
    out << ", ";
  }

  // member: avoid_points
  {
    if (msg.avoid_points.size() == 0) {
      out << "avoid_points: []";
    } else {
      out << "avoid_points: [";
      size_t pending_items = msg.avoid_points.size();
      for (auto item : msg.avoid_points) {
        to_flow_style_yaml(item, out);
        if (--pending_items > 0) {
          out << ", ";
        }
      }
      out << "]";
    }
  }
  out << "}";
}  // NOLINT(readability/fn_size)

inline void to_block_style_yaml(
  const State & msg,
  std::ostream & out, size_t indentation = 0)
{
  // member: header
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    out << "header:\n";
    to_block_style_yaml(msg.header, out, indentation + 2);
  }

  // member: speed
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    out << "speed:\n";
    to_block_style_yaml(msg.speed, out, indentation + 2);
  }

  // member: odometry
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    out << "odometry:\n";
    to_block_style_yaml(msg.odometry, out, indentation + 2);
  }

  // member: is_soft_auto
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    out << "is_soft_auto: ";
    rosidl_generator_traits::value_to_yaml(msg.is_soft_auto, out);
    out << "\n";
  }

  // member: is_hard_auto
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    out << "is_hard_auto: ";
    rosidl_generator_traits::value_to_yaml(msg.is_hard_auto, out);
    out << "\n";
  }

  // member: is_joystick_on
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    out << "is_joystick_on: ";
    rosidl_generator_traits::value_to_yaml(msg.is_joystick_on, out);
    out << "\n";
  }

  // member: is_handle_on
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    out << "is_handle_on: ";
    rosidl_generator_traits::value_to_yaml(msg.is_handle_on, out);
    out << "\n";
  }

  // member: is_parking_mode
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    out << "is_parking_mode: ";
    rosidl_generator_traits::value_to_yaml(msg.is_parking_mode, out);
    out << "\n";
  }

  // member: is_avoid
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    out << "is_avoid: ";
    rosidl_generator_traits::value_to_yaml(msg.is_avoid, out);
    out << "\n";
  }

  // member: avoid_points
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    if (msg.avoid_points.size() == 0) {
      out << "avoid_points: []\n";
    } else {
      out << "avoid_points:\n";
      for (auto item : msg.avoid_points) {
        if (indentation > 0) {
          out << std::string(indentation, ' ');
        }
        out << "-\n";
        to_block_style_yaml(item, out, indentation + 2);
      }
    }
  }
}  // NOLINT(readability/fn_size)

inline std::string to_yaml(const State & msg, bool use_flow_style = false)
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

}  // namespace move

namespace rosidl_generator_traits
{

[[deprecated("use move::msg::to_block_style_yaml() instead")]]
inline void to_yaml(
  const move::msg::State & msg,
  std::ostream & out, size_t indentation = 0)
{
  move::msg::to_block_style_yaml(msg, out, indentation);
}

[[deprecated("use move::msg::to_yaml() instead")]]
inline std::string to_yaml(const move::msg::State & msg)
{
  return move::msg::to_yaml(msg);
}

template<>
inline const char * data_type<move::msg::State>()
{
  return "move::msg::State";
}

template<>
inline const char * name<move::msg::State>()
{
  return "move/msg/State";
}

template<>
struct has_fixed_size<move::msg::State>
  : std::integral_constant<bool, false> {};

template<>
struct has_bounded_size<move::msg::State>
  : std::integral_constant<bool, false> {};

template<>
struct is_message<move::msg::State>
  : std::true_type {};

}  // namespace rosidl_generator_traits

#endif  // MOVE__MSG__DETAIL__STATE__TRAITS_HPP_
