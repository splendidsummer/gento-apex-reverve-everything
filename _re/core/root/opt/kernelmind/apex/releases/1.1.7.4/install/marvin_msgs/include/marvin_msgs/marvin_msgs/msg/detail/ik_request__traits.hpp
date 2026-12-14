// generated from rosidl_generator_cpp/resource/idl__traits.hpp.em
// with input from marvin_msgs:msg/IKRequest.idl
// generated code does not contain a copyright notice

#ifndef MARVIN_MSGS__MSG__DETAIL__IK_REQUEST__TRAITS_HPP_
#define MARVIN_MSGS__MSG__DETAIL__IK_REQUEST__TRAITS_HPP_

#include <stdint.h>

#include <sstream>
#include <string>
#include <type_traits>

#include "marvin_msgs/msg/detail/ik_request__struct.hpp"
#include "rosidl_runtime_cpp/traits.hpp"

// Include directives for member types
// Member 'header'
#include "std_msgs/msg/detail/header__traits.hpp"
// Member 'left_hand_pose'
// Member 'right_hand_pose'
// Member 'left_elbow_pose'
// Member 'right_elbow_pose'
// Member 'torso_pose'
// Member 'head_pose'
// Member 'pelvis_pose'
// Member 'left_foot_pose'
// Member 'right_foot_pose'
// Member 'left_knee_pose'
// Member 'right_knee_pose'
#include "geometry_msgs/msg/detail/pose__traits.hpp"
// Member 'joint_state'
#include "sensor_msgs/msg/detail/joint_state__traits.hpp"

namespace marvin_msgs
{

namespace msg
{

inline void to_flow_style_yaml(
  const IKRequest & msg,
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

  // member: left_elbow_pose
  {
    out << "left_elbow_pose: ";
    to_flow_style_yaml(msg.left_elbow_pose, out);
    out << ", ";
  }

  // member: right_elbow_pose
  {
    out << "right_elbow_pose: ";
    to_flow_style_yaml(msg.right_elbow_pose, out);
    out << ", ";
  }

  // member: torso_pose
  {
    out << "torso_pose: ";
    to_flow_style_yaml(msg.torso_pose, out);
    out << ", ";
  }

  // member: head_pose
  {
    out << "head_pose: ";
    to_flow_style_yaml(msg.head_pose, out);
    out << ", ";
  }

  // member: pelvis_pose
  {
    out << "pelvis_pose: ";
    to_flow_style_yaml(msg.pelvis_pose, out);
    out << ", ";
  }

  // member: left_foot_pose
  {
    out << "left_foot_pose: ";
    to_flow_style_yaml(msg.left_foot_pose, out);
    out << ", ";
  }

  // member: right_foot_pose
  {
    out << "right_foot_pose: ";
    to_flow_style_yaml(msg.right_foot_pose, out);
    out << ", ";
  }

  // member: left_knee_pose
  {
    out << "left_knee_pose: ";
    to_flow_style_yaml(msg.left_knee_pose, out);
    out << ", ";
  }

  // member: right_knee_pose
  {
    out << "right_knee_pose: ";
    to_flow_style_yaml(msg.right_knee_pose, out);
    out << ", ";
  }

  // member: available
  {
    if (msg.available.size() == 0) {
      out << "available: []";
    } else {
      out << "available: [";
      size_t pending_items = msg.available.size();
      for (auto item : msg.available) {
        rosidl_generator_traits::value_to_yaml(item, out);
        if (--pending_items > 0) {
          out << ", ";
        }
      }
      out << "]";
    }
    out << ", ";
  }

  // member: joint_state
  {
    out << "joint_state: ";
    to_flow_style_yaml(msg.joint_state, out);
  }
  out << "}";
}  // NOLINT(readability/fn_size)

inline void to_block_style_yaml(
  const IKRequest & msg,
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

  // member: left_elbow_pose
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    out << "left_elbow_pose:\n";
    to_block_style_yaml(msg.left_elbow_pose, out, indentation + 2);
  }

  // member: right_elbow_pose
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    out << "right_elbow_pose:\n";
    to_block_style_yaml(msg.right_elbow_pose, out, indentation + 2);
  }

  // member: torso_pose
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    out << "torso_pose:\n";
    to_block_style_yaml(msg.torso_pose, out, indentation + 2);
  }

  // member: head_pose
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    out << "head_pose:\n";
    to_block_style_yaml(msg.head_pose, out, indentation + 2);
  }

  // member: pelvis_pose
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    out << "pelvis_pose:\n";
    to_block_style_yaml(msg.pelvis_pose, out, indentation + 2);
  }

  // member: left_foot_pose
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    out << "left_foot_pose:\n";
    to_block_style_yaml(msg.left_foot_pose, out, indentation + 2);
  }

  // member: right_foot_pose
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    out << "right_foot_pose:\n";
    to_block_style_yaml(msg.right_foot_pose, out, indentation + 2);
  }

  // member: left_knee_pose
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    out << "left_knee_pose:\n";
    to_block_style_yaml(msg.left_knee_pose, out, indentation + 2);
  }

  // member: right_knee_pose
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    out << "right_knee_pose:\n";
    to_block_style_yaml(msg.right_knee_pose, out, indentation + 2);
  }

  // member: available
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    if (msg.available.size() == 0) {
      out << "available: []\n";
    } else {
      out << "available:\n";
      for (auto item : msg.available) {
        if (indentation > 0) {
          out << std::string(indentation, ' ');
        }
        out << "- ";
        rosidl_generator_traits::value_to_yaml(item, out);
        out << "\n";
      }
    }
  }

  // member: joint_state
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    out << "joint_state:\n";
    to_block_style_yaml(msg.joint_state, out, indentation + 2);
  }
}  // NOLINT(readability/fn_size)

inline std::string to_yaml(const IKRequest & msg, bool use_flow_style = false)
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
  const marvin_msgs::msg::IKRequest & msg,
  std::ostream & out, size_t indentation = 0)
{
  marvin_msgs::msg::to_block_style_yaml(msg, out, indentation);
}

[[deprecated("use marvin_msgs::msg::to_yaml() instead")]]
inline std::string to_yaml(const marvin_msgs::msg::IKRequest & msg)
{
  return marvin_msgs::msg::to_yaml(msg);
}

template<>
inline const char * data_type<marvin_msgs::msg::IKRequest>()
{
  return "marvin_msgs::msg::IKRequest";
}

template<>
inline const char * name<marvin_msgs::msg::IKRequest>()
{
  return "marvin_msgs/msg/IKRequest";
}

template<>
struct has_fixed_size<marvin_msgs::msg::IKRequest>
  : std::integral_constant<bool, has_fixed_size<geometry_msgs::msg::Pose>::value && has_fixed_size<sensor_msgs::msg::JointState>::value && has_fixed_size<std_msgs::msg::Header>::value> {};

template<>
struct has_bounded_size<marvin_msgs::msg::IKRequest>
  : std::integral_constant<bool, has_bounded_size<geometry_msgs::msg::Pose>::value && has_bounded_size<sensor_msgs::msg::JointState>::value && has_bounded_size<std_msgs::msg::Header>::value> {};

template<>
struct is_message<marvin_msgs::msg::IKRequest>
  : std::true_type {};

}  // namespace rosidl_generator_traits

#endif  // MARVIN_MSGS__MSG__DETAIL__IK_REQUEST__TRAITS_HPP_
