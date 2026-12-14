// generated from rosidl_generator_cpp/resource/idl__traits.hpp.em
// with input from marvin_msgs:msg/VrController.idl
// generated code does not contain a copyright notice

#ifndef MARVIN_MSGS__MSG__DETAIL__VR_CONTROLLER__TRAITS_HPP_
#define MARVIN_MSGS__MSG__DETAIL__VR_CONTROLLER__TRAITS_HPP_

#include <stdint.h>

#include <sstream>
#include <string>
#include <type_traits>

#include "marvin_msgs/msg/detail/vr_controller__struct.hpp"
#include "rosidl_runtime_cpp/traits.hpp"

// Include directives for member types
// Member 'header'
#include "std_msgs/msg/detail/header__traits.hpp"
// Member 'left_hand_pose'
// Member 'right_hand_pose'
#include "geometry_msgs/msg/detail/pose__traits.hpp"

namespace marvin_msgs
{

namespace msg
{

inline void to_flow_style_yaml(
  const VrController & msg,
  std::ostream & out)
{
  out << "{";
  // member: header
  {
    out << "header: ";
    to_flow_style_yaml(msg.header, out);
    out << ", ";
  }

  // member: left_hand_pose
  {
    out << "left_hand_pose: ";
    to_flow_style_yaml(msg.left_hand_pose, out);
    out << ", ";
  }

  // member: right_hand_pose
  {
    out << "right_hand_pose: ";
    to_flow_style_yaml(msg.right_hand_pose, out);
    out << ", ";
  }

  // member: left_con_axes
  {
    if (msg.left_con_axes.size() == 0) {
      out << "left_con_axes: []";
    } else {
      out << "left_con_axes: [";
      size_t pending_items = msg.left_con_axes.size();
      for (auto item : msg.left_con_axes) {
        rosidl_generator_traits::value_to_yaml(item, out);
        if (--pending_items > 0) {
          out << ", ";
        }
      }
      out << "]";
    }
    out << ", ";
  }

  // member: left_con_buttons
  {
    if (msg.left_con_buttons.size() == 0) {
      out << "left_con_buttons: []";
    } else {
      out << "left_con_buttons: [";
      size_t pending_items = msg.left_con_buttons.size();
      for (auto item : msg.left_con_buttons) {
        rosidl_generator_traits::value_to_yaml(item, out);
        if (--pending_items > 0) {
          out << ", ";
        }
      }
      out << "]";
    }
    out << ", ";
  }

  // member: right_con_axes
  {
    if (msg.right_con_axes.size() == 0) {
      out << "right_con_axes: []";
    } else {
      out << "right_con_axes: [";
      size_t pending_items = msg.right_con_axes.size();
      for (auto item : msg.right_con_axes) {
        rosidl_generator_traits::value_to_yaml(item, out);
        if (--pending_items > 0) {
          out << ", ";
        }
      }
      out << "]";
    }
    out << ", ";
  }

  // member: right_con_buttons
  {
    if (msg.right_con_buttons.size() == 0) {
      out << "right_con_buttons: []";
    } else {
      out << "right_con_buttons: [";
      size_t pending_items = msg.right_con_buttons.size();
      for (auto item : msg.right_con_buttons) {
        rosidl_generator_traits::value_to_yaml(item, out);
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
  const VrController & msg,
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

  // member: left_hand_pose
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    out << "left_hand_pose:\n";
    to_block_style_yaml(msg.left_hand_pose, out, indentation + 2);
  }

  // member: right_hand_pose
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    out << "right_hand_pose:\n";
    to_block_style_yaml(msg.right_hand_pose, out, indentation + 2);
  }

  // member: left_con_axes
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    if (msg.left_con_axes.size() == 0) {
      out << "left_con_axes: []\n";
    } else {
      out << "left_con_axes:\n";
      for (auto item : msg.left_con_axes) {
        if (indentation > 0) {
          out << std::string(indentation, ' ');
        }
        out << "- ";
        rosidl_generator_traits::value_to_yaml(item, out);
        out << "\n";
      }
    }
  }

  // member: left_con_buttons
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    if (msg.left_con_buttons.size() == 0) {
      out << "left_con_buttons: []\n";
    } else {
      out << "left_con_buttons:\n";
      for (auto item : msg.left_con_buttons) {
        if (indentation > 0) {
          out << std::string(indentation, ' ');
        }
        out << "- ";
        rosidl_generator_traits::value_to_yaml(item, out);
        out << "\n";
      }
    }
  }

  // member: right_con_axes
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    if (msg.right_con_axes.size() == 0) {
      out << "right_con_axes: []\n";
    } else {
      out << "right_con_axes:\n";
      for (auto item : msg.right_con_axes) {
        if (indentation > 0) {
          out << std::string(indentation, ' ');
        }
        out << "- ";
        rosidl_generator_traits::value_to_yaml(item, out);
        out << "\n";
      }
    }
  }

  // member: right_con_buttons
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    if (msg.right_con_buttons.size() == 0) {
      out << "right_con_buttons: []\n";
    } else {
      out << "right_con_buttons:\n";
      for (auto item : msg.right_con_buttons) {
        if (indentation > 0) {
          out << std::string(indentation, ' ');
        }
        out << "- ";
        rosidl_generator_traits::value_to_yaml(item, out);
        out << "\n";
      }
    }
  }
}  // NOLINT(readability/fn_size)

inline std::string to_yaml(const VrController & msg, bool use_flow_style = false)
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
  const marvin_msgs::msg::VrController & msg,
  std::ostream & out, size_t indentation = 0)
{
  marvin_msgs::msg::to_block_style_yaml(msg, out, indentation);
}

[[deprecated("use marvin_msgs::msg::to_yaml() instead")]]
inline std::string to_yaml(const marvin_msgs::msg::VrController & msg)
{
  return marvin_msgs::msg::to_yaml(msg);
}

template<>
inline const char * data_type<marvin_msgs::msg::VrController>()
{
  return "marvin_msgs::msg::VrController";
}

template<>
inline const char * name<marvin_msgs::msg::VrController>()
{
  return "marvin_msgs/msg/VrController";
}

template<>
struct has_fixed_size<marvin_msgs::msg::VrController>
  : std::integral_constant<bool, false> {};

template<>
struct has_bounded_size<marvin_msgs::msg::VrController>
  : std::integral_constant<bool, false> {};

template<>
struct is_message<marvin_msgs::msg::VrController>
  : std::true_type {};

}  // namespace rosidl_generator_traits

#endif  // MARVIN_MSGS__MSG__DETAIL__VR_CONTROLLER__TRAITS_HPP_
