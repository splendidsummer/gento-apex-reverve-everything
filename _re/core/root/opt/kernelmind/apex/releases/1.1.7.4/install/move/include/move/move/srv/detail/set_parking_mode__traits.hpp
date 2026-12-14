// generated from rosidl_generator_cpp/resource/idl__traits.hpp.em
// with input from move:srv/SetParkingMode.idl
// generated code does not contain a copyright notice

#ifndef MOVE__SRV__DETAIL__SET_PARKING_MODE__TRAITS_HPP_
#define MOVE__SRV__DETAIL__SET_PARKING_MODE__TRAITS_HPP_

#include <stdint.h>

#include <sstream>
#include <string>
#include <type_traits>

#include "move/srv/detail/set_parking_mode__struct.hpp"
#include "rosidl_runtime_cpp/traits.hpp"

namespace move
{

namespace srv
{

inline void to_flow_style_yaml(
  const SetParkingMode_Request & msg,
  std::ostream & out)
{
  out << "{";
  // member: enable
  {
    out << "enable: ";
    rosidl_generator_traits::value_to_yaml(msg.enable, out);
  }
  out << "}";
}  // NOLINT(readability/fn_size)

inline void to_block_style_yaml(
  const SetParkingMode_Request & msg,
  std::ostream & out, size_t indentation = 0)
{
  // member: enable
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    out << "enable: ";
    rosidl_generator_traits::value_to_yaml(msg.enable, out);
    out << "\n";
  }
}  // NOLINT(readability/fn_size)

inline std::string to_yaml(const SetParkingMode_Request & msg, bool use_flow_style = false)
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

}  // namespace move

namespace rosidl_generator_traits
{

[[deprecated("use move::srv::to_block_style_yaml() instead")]]
inline void to_yaml(
  const move::srv::SetParkingMode_Request & msg,
  std::ostream & out, size_t indentation = 0)
{
  move::srv::to_block_style_yaml(msg, out, indentation);
}

[[deprecated("use move::srv::to_yaml() instead")]]
inline std::string to_yaml(const move::srv::SetParkingMode_Request & msg)
{
  return move::srv::to_yaml(msg);
}

template<>
inline const char * data_type<move::srv::SetParkingMode_Request>()
{
  return "move::srv::SetParkingMode_Request";
}

template<>
inline const char * name<move::srv::SetParkingMode_Request>()
{
  return "move/srv/SetParkingMode_Request";
}

template<>
struct has_fixed_size<move::srv::SetParkingMode_Request>
  : std::integral_constant<bool, true> {};

template<>
struct has_bounded_size<move::srv::SetParkingMode_Request>
  : std::integral_constant<bool, true> {};

template<>
struct is_message<move::srv::SetParkingMode_Request>
  : std::true_type {};

}  // namespace rosidl_generator_traits

namespace move
{

namespace srv
{

inline void to_flow_style_yaml(
  const SetParkingMode_Response & msg,
  std::ostream & out)
{
  out << "{";
  // member: error_code
  {
    out << "error_code: ";
    rosidl_generator_traits::value_to_yaml(msg.error_code, out);
    out << ", ";
  }

  // member: error_msg
  {
    out << "error_msg: ";
    rosidl_generator_traits::value_to_yaml(msg.error_msg, out);
  }
  out << "}";
}  // NOLINT(readability/fn_size)

inline void to_block_style_yaml(
  const SetParkingMode_Response & msg,
  std::ostream & out, size_t indentation = 0)
{
  // member: error_code
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    out << "error_code: ";
    rosidl_generator_traits::value_to_yaml(msg.error_code, out);
    out << "\n";
  }

  // member: error_msg
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    out << "error_msg: ";
    rosidl_generator_traits::value_to_yaml(msg.error_msg, out);
    out << "\n";
  }
}  // NOLINT(readability/fn_size)

inline std::string to_yaml(const SetParkingMode_Response & msg, bool use_flow_style = false)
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

}  // namespace move

namespace rosidl_generator_traits
{

[[deprecated("use move::srv::to_block_style_yaml() instead")]]
inline void to_yaml(
  const move::srv::SetParkingMode_Response & msg,
  std::ostream & out, size_t indentation = 0)
{
  move::srv::to_block_style_yaml(msg, out, indentation);
}

[[deprecated("use move::srv::to_yaml() instead")]]
inline std::string to_yaml(const move::srv::SetParkingMode_Response & msg)
{
  return move::srv::to_yaml(msg);
}

template<>
inline const char * data_type<move::srv::SetParkingMode_Response>()
{
  return "move::srv::SetParkingMode_Response";
}

template<>
inline const char * name<move::srv::SetParkingMode_Response>()
{
  return "move/srv/SetParkingMode_Response";
}

template<>
struct has_fixed_size<move::srv::SetParkingMode_Response>
  : std::integral_constant<bool, false> {};

template<>
struct has_bounded_size<move::srv::SetParkingMode_Response>
  : std::integral_constant<bool, false> {};

template<>
struct is_message<move::srv::SetParkingMode_Response>
  : std::true_type {};

}  // namespace rosidl_generator_traits

namespace rosidl_generator_traits
{

template<>
inline const char * data_type<move::srv::SetParkingMode>()
{
  return "move::srv::SetParkingMode";
}

template<>
inline const char * name<move::srv::SetParkingMode>()
{
  return "move/srv/SetParkingMode";
}

template<>
struct has_fixed_size<move::srv::SetParkingMode>
  : std::integral_constant<
    bool,
    has_fixed_size<move::srv::SetParkingMode_Request>::value &&
    has_fixed_size<move::srv::SetParkingMode_Response>::value
  >
{
};

template<>
struct has_bounded_size<move::srv::SetParkingMode>
  : std::integral_constant<
    bool,
    has_bounded_size<move::srv::SetParkingMode_Request>::value &&
    has_bounded_size<move::srv::SetParkingMode_Response>::value
  >
{
};

template<>
struct is_service<move::srv::SetParkingMode>
  : std::true_type
{
};

template<>
struct is_service_request<move::srv::SetParkingMode_Request>
  : std::true_type
{
};

template<>
struct is_service_response<move::srv::SetParkingMode_Response>
  : std::true_type
{
};

}  // namespace rosidl_generator_traits

#endif  // MOVE__SRV__DETAIL__SET_PARKING_MODE__TRAITS_HPP_
