// generated from rosidl_generator_cpp/resource/idl__traits.hpp.em
// with input from marvin_msgs:srv/JsonCommand.idl
// generated code does not contain a copyright notice

#ifndef MARVIN_MSGS__SRV__DETAIL__JSON_COMMAND__TRAITS_HPP_
#define MARVIN_MSGS__SRV__DETAIL__JSON_COMMAND__TRAITS_HPP_

#include <stdint.h>

#include <sstream>
#include <string>
#include <type_traits>

#include "marvin_msgs/srv/detail/json_command__struct.hpp"
#include "rosidl_runtime_cpp/traits.hpp"

namespace marvin_msgs
{

namespace srv
{

inline void to_flow_style_yaml(
  const JsonCommand_Request & msg,
  std::ostream & out)
{
  out << "{";
  // member: command_json
  {
    out << "command_json: ";
    rosidl_generator_traits::value_to_yaml(msg.command_json, out);
  }
  out << "}";
}  // NOLINT(readability/fn_size)

inline void to_block_style_yaml(
  const JsonCommand_Request & msg,
  std::ostream & out, size_t indentation = 0)
{
  // member: command_json
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    out << "command_json: ";
    rosidl_generator_traits::value_to_yaml(msg.command_json, out);
    out << "\n";
  }
}  // NOLINT(readability/fn_size)

inline std::string to_yaml(const JsonCommand_Request & msg, bool use_flow_style = false)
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
  const marvin_msgs::srv::JsonCommand_Request & msg,
  std::ostream & out, size_t indentation = 0)
{
  marvin_msgs::srv::to_block_style_yaml(msg, out, indentation);
}

[[deprecated("use marvin_msgs::srv::to_yaml() instead")]]
inline std::string to_yaml(const marvin_msgs::srv::JsonCommand_Request & msg)
{
  return marvin_msgs::srv::to_yaml(msg);
}

template<>
inline const char * data_type<marvin_msgs::srv::JsonCommand_Request>()
{
  return "marvin_msgs::srv::JsonCommand_Request";
}

template<>
inline const char * name<marvin_msgs::srv::JsonCommand_Request>()
{
  return "marvin_msgs/srv/JsonCommand_Request";
}

template<>
struct has_fixed_size<marvin_msgs::srv::JsonCommand_Request>
  : std::integral_constant<bool, false> {};

template<>
struct has_bounded_size<marvin_msgs::srv::JsonCommand_Request>
  : std::integral_constant<bool, false> {};

template<>
struct is_message<marvin_msgs::srv::JsonCommand_Request>
  : std::true_type {};

}  // namespace rosidl_generator_traits

namespace marvin_msgs
{

namespace srv
{

inline void to_flow_style_yaml(
  const JsonCommand_Response & msg,
  std::ostream & out)
{
  out << "{";
  // member: success
  {
    out << "success: ";
    rosidl_generator_traits::value_to_yaml(msg.success, out);
    out << ", ";
  }

  // member: message
  {
    out << "message: ";
    rosidl_generator_traits::value_to_yaml(msg.message, out);
    out << ", ";
  }

  // member: result_json
  {
    out << "result_json: ";
    rosidl_generator_traits::value_to_yaml(msg.result_json, out);
  }
  out << "}";
}  // NOLINT(readability/fn_size)

inline void to_block_style_yaml(
  const JsonCommand_Response & msg,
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

  // member: message
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    out << "message: ";
    rosidl_generator_traits::value_to_yaml(msg.message, out);
    out << "\n";
  }

  // member: result_json
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    out << "result_json: ";
    rosidl_generator_traits::value_to_yaml(msg.result_json, out);
    out << "\n";
  }
}  // NOLINT(readability/fn_size)

inline std::string to_yaml(const JsonCommand_Response & msg, bool use_flow_style = false)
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
  const marvin_msgs::srv::JsonCommand_Response & msg,
  std::ostream & out, size_t indentation = 0)
{
  marvin_msgs::srv::to_block_style_yaml(msg, out, indentation);
}

[[deprecated("use marvin_msgs::srv::to_yaml() instead")]]
inline std::string to_yaml(const marvin_msgs::srv::JsonCommand_Response & msg)
{
  return marvin_msgs::srv::to_yaml(msg);
}

template<>
inline const char * data_type<marvin_msgs::srv::JsonCommand_Response>()
{
  return "marvin_msgs::srv::JsonCommand_Response";
}

template<>
inline const char * name<marvin_msgs::srv::JsonCommand_Response>()
{
  return "marvin_msgs/srv/JsonCommand_Response";
}

template<>
struct has_fixed_size<marvin_msgs::srv::JsonCommand_Response>
  : std::integral_constant<bool, false> {};

template<>
struct has_bounded_size<marvin_msgs::srv::JsonCommand_Response>
  : std::integral_constant<bool, false> {};

template<>
struct is_message<marvin_msgs::srv::JsonCommand_Response>
  : std::true_type {};

}  // namespace rosidl_generator_traits

namespace rosidl_generator_traits
{

template<>
inline const char * data_type<marvin_msgs::srv::JsonCommand>()
{
  return "marvin_msgs::srv::JsonCommand";
}

template<>
inline const char * name<marvin_msgs::srv::JsonCommand>()
{
  return "marvin_msgs/srv/JsonCommand";
}

template<>
struct has_fixed_size<marvin_msgs::srv::JsonCommand>
  : std::integral_constant<
    bool,
    has_fixed_size<marvin_msgs::srv::JsonCommand_Request>::value &&
    has_fixed_size<marvin_msgs::srv::JsonCommand_Response>::value
  >
{
};

template<>
struct has_bounded_size<marvin_msgs::srv::JsonCommand>
  : std::integral_constant<
    bool,
    has_bounded_size<marvin_msgs::srv::JsonCommand_Request>::value &&
    has_bounded_size<marvin_msgs::srv::JsonCommand_Response>::value
  >
{
};

template<>
struct is_service<marvin_msgs::srv::JsonCommand>
  : std::true_type
{
};

template<>
struct is_service_request<marvin_msgs::srv::JsonCommand_Request>
  : std::true_type
{
};

template<>
struct is_service_response<marvin_msgs::srv::JsonCommand_Response>
  : std::true_type
{
};

}  // namespace rosidl_generator_traits

#endif  // MARVIN_MSGS__SRV__DETAIL__JSON_COMMAND__TRAITS_HPP_
