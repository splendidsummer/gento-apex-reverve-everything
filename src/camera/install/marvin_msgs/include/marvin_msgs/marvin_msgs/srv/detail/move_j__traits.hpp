// generated from rosidl_generator_cpp/resource/idl__traits.hpp.em
// with input from marvin_msgs:srv/MoveJ.idl
// generated code does not contain a copyright notice

#ifndef MARVIN_MSGS__SRV__DETAIL__MOVE_J__TRAITS_HPP_
#define MARVIN_MSGS__SRV__DETAIL__MOVE_J__TRAITS_HPP_

#include <stdint.h>

#include <sstream>
#include <string>
#include <type_traits>

#include "marvin_msgs/srv/detail/move_j__struct.hpp"
#include "rosidl_runtime_cpp/traits.hpp"

namespace marvin_msgs
{

namespace srv
{

inline void to_flow_style_yaml(
  const MoveJ_Request & msg,
  std::ostream & out)
{
  out << "{";
  // member: joint_values
  {
    if (msg.joint_values.size() == 0) {
      out << "joint_values: []";
    } else {
      out << "joint_values: [";
      size_t pending_items = msg.joint_values.size();
      for (auto item : msg.joint_values) {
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
  const MoveJ_Request & msg,
  std::ostream & out, size_t indentation = 0)
{
  // member: joint_values
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    if (msg.joint_values.size() == 0) {
      out << "joint_values: []\n";
    } else {
      out << "joint_values:\n";
      for (auto item : msg.joint_values) {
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

inline std::string to_yaml(const MoveJ_Request & msg, bool use_flow_style = false)
{
  std::ostringstream out;
  if (use_flow_style) {
    to_flow_style_yaml(msg, out);
  } else {
    to_block_style_yaml(msg, out);
  }
  return out.str();
}

}  // namespace srv

}  // namespace marvin_msgs

namespace rosidl_generator_traits
{

[[deprecated("use marvin_msgs::srv::to_block_style_yaml() instead")]]
inline void to_yaml(
  const marvin_msgs::srv::MoveJ_Request & msg,
  std::ostream & out, size_t indentation = 0)
{
  marvin_msgs::srv::to_block_style_yaml(msg, out, indentation);
}

[[deprecated("use marvin_msgs::srv::to_yaml() instead")]]
inline std::string to_yaml(const marvin_msgs::srv::MoveJ_Request & msg)
{
  return marvin_msgs::srv::to_yaml(msg);
}

template<>
inline const char * data_type<marvin_msgs::srv::MoveJ_Request>()
{
  return "marvin_msgs::srv::MoveJ_Request";
}

template<>
inline const char * name<marvin_msgs::srv::MoveJ_Request>()
{
  return "marvin_msgs/srv/MoveJ_Request";
}

template<>
struct has_fixed_size<marvin_msgs::srv::MoveJ_Request>
  : std::integral_constant<bool, true> {};

template<>
struct has_bounded_size<marvin_msgs::srv::MoveJ_Request>
  : std::integral_constant<bool, true> {};

template<>
struct is_message<marvin_msgs::srv::MoveJ_Request>
  : std::true_type {};

}  // namespace rosidl_generator_traits

namespace marvin_msgs
{

namespace srv
{

inline void to_flow_style_yaml(
  const MoveJ_Response & msg,
  std::ostream & out)
{
  out << "{";
  // member: success
  {
    out << "success: ";
    rosidl_generator_traits::value_to_yaml(msg.success, out);
  }
  out << "}";
}  // NOLINT(readability/fn_size)

inline void to_block_style_yaml(
  const MoveJ_Response & msg,
  std::ostream & out, size_t indentation = 0)
{
  // member: success
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    out << "success: ";
    rosidl_generator_traits::value_to_yaml(msg.success, out);
    out << "\n";
  }
}  // NOLINT(readability/fn_size)

inline std::string to_yaml(const MoveJ_Response & msg, bool use_flow_style = false)
{
  std::ostringstream out;
  if (use_flow_style) {
    to_flow_style_yaml(msg, out);
  } else {
    to_block_style_yaml(msg, out);
  }
  return out.str();
}

}  // namespace srv

}  // namespace marvin_msgs

namespace rosidl_generator_traits
{

[[deprecated("use marvin_msgs::srv::to_block_style_yaml() instead")]]
inline void to_yaml(
  const marvin_msgs::srv::MoveJ_Response & msg,
  std::ostream & out, size_t indentation = 0)
{
  marvin_msgs::srv::to_block_style_yaml(msg, out, indentation);
}

[[deprecated("use marvin_msgs::srv::to_yaml() instead")]]
inline std::string to_yaml(const marvin_msgs::srv::MoveJ_Response & msg)
{
  return marvin_msgs::srv::to_yaml(msg);
}

template<>
inline const char * data_type<marvin_msgs::srv::MoveJ_Response>()
{
  return "marvin_msgs::srv::MoveJ_Response";
}

template<>
inline const char * name<marvin_msgs::srv::MoveJ_Response>()
{
  return "marvin_msgs/srv/MoveJ_Response";
}

template<>
struct has_fixed_size<marvin_msgs::srv::MoveJ_Response>
  : std::integral_constant<bool, true> {};

template<>
struct has_bounded_size<marvin_msgs::srv::MoveJ_Response>
  : std::integral_constant<bool, true> {};

template<>
struct is_message<marvin_msgs::srv::MoveJ_Response>
  : std::true_type {};

}  // namespace rosidl_generator_traits

namespace rosidl_generator_traits
{

template<>
inline const char * data_type<marvin_msgs::srv::MoveJ>()
{
  return "marvin_msgs::srv::MoveJ";
}

template<>
inline const char * name<marvin_msgs::srv::MoveJ>()
{
  return "marvin_msgs/srv/MoveJ";
}

template<>
struct has_fixed_size<marvin_msgs::srv::MoveJ>
  : std::integral_constant<
    bool,
    has_fixed_size<marvin_msgs::srv::MoveJ_Request>::value &&
    has_fixed_size<marvin_msgs::srv::MoveJ_Response>::value
  >
{
};

template<>
struct has_bounded_size<marvin_msgs::srv::MoveJ>
  : std::integral_constant<
    bool,
    has_bounded_size<marvin_msgs::srv::MoveJ_Request>::value &&
    has_bounded_size<marvin_msgs::srv::MoveJ_Response>::value
  >
{
};

template<>
struct is_service<marvin_msgs::srv::MoveJ>
  : std::true_type
{
};

template<>
struct is_service_request<marvin_msgs::srv::MoveJ_Request>
  : std::true_type
{
};

template<>
struct is_service_response<marvin_msgs::srv::MoveJ_Response>
  : std::true_type
{
};

}  // namespace rosidl_generator_traits

#endif  // MARVIN_MSGS__SRV__DETAIL__MOVE_J__TRAITS_HPP_
