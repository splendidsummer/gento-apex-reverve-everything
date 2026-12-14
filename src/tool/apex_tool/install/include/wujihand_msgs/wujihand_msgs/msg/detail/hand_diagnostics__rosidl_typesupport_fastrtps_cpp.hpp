// generated from rosidl_typesupport_fastrtps_cpp/resource/idl__rosidl_typesupport_fastrtps_cpp.hpp.em
// with input from wujihand_msgs:msg/HandDiagnostics.idl
// generated code does not contain a copyright notice

#ifndef WUJIHAND_MSGS__MSG__DETAIL__HAND_DIAGNOSTICS__ROSIDL_TYPESUPPORT_FASTRTPS_CPP_HPP_
#define WUJIHAND_MSGS__MSG__DETAIL__HAND_DIAGNOSTICS__ROSIDL_TYPESUPPORT_FASTRTPS_CPP_HPP_

#include "rosidl_runtime_c/message_type_support_struct.h"
#include "rosidl_typesupport_interface/macros.h"
#include "wujihand_msgs/msg/rosidl_typesupport_fastrtps_cpp__visibility_control.h"
#include "wujihand_msgs/msg/detail/hand_diagnostics__struct.hpp"

#ifndef _WIN32
# pragma GCC diagnostic push
# pragma GCC diagnostic ignored "-Wunused-parameter"
# ifdef __clang__
#  pragma clang diagnostic ignored "-Wdeprecated-register"
#  pragma clang diagnostic ignored "-Wreturn-type-c-linkage"
# endif
#endif
#ifndef _WIN32
# pragma GCC diagnostic pop
#endif

#include "fastcdr/Cdr.h"

namespace wujihand_msgs
{

namespace msg
{

namespace typesupport_fastrtps_cpp
{

bool
ROSIDL_TYPESUPPORT_FASTRTPS_CPP_PUBLIC_wujihand_msgs
cdr_serialize(
  const wujihand_msgs::msg::HandDiagnostics & ros_message,
  eprosima::fastcdr::Cdr & cdr);

bool
ROSIDL_TYPESUPPORT_FASTRTPS_CPP_PUBLIC_wujihand_msgs
cdr_deserialize(
  eprosima::fastcdr::Cdr & cdr,
  wujihand_msgs::msg::HandDiagnostics & ros_message);

size_t
ROSIDL_TYPESUPPORT_FASTRTPS_CPP_PUBLIC_wujihand_msgs
get_serialized_size(
  const wujihand_msgs::msg::HandDiagnostics & ros_message,
  size_t current_alignment);

size_t
ROSIDL_TYPESUPPORT_FASTRTPS_CPP_PUBLIC_wujihand_msgs
max_serialized_size_HandDiagnostics(
  bool & full_bounded,
  bool & is_plain,
  size_t current_alignment);

}  // namespace typesupport_fastrtps_cpp

}  // namespace msg

}  // namespace wujihand_msgs

#ifdef __cplusplus
extern "C"
{
#endif

ROSIDL_TYPESUPPORT_FASTRTPS_CPP_PUBLIC_wujihand_msgs
const rosidl_message_type_support_t *
  ROSIDL_TYPESUPPORT_INTERFACE__MESSAGE_SYMBOL_NAME(rosidl_typesupport_fastrtps_cpp, wujihand_msgs, msg, HandDiagnostics)();

#ifdef __cplusplus
}
#endif

#endif  // WUJIHAND_MSGS__MSG__DETAIL__HAND_DIAGNOSTICS__ROSIDL_TYPESUPPORT_FASTRTPS_CPP_HPP_
