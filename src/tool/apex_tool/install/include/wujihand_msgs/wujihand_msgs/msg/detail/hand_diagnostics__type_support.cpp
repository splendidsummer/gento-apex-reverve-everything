// generated from rosidl_typesupport_introspection_cpp/resource/idl__type_support.cpp.em
// with input from wujihand_msgs:msg/HandDiagnostics.idl
// generated code does not contain a copyright notice

#include "array"
#include "cstddef"
#include "string"
#include "vector"
#include "rosidl_runtime_c/message_type_support_struct.h"
#include "rosidl_typesupport_cpp/message_type_support.hpp"
#include "rosidl_typesupport_interface/macros.h"
#include "wujihand_msgs/msg/detail/hand_diagnostics__struct.hpp"
#include "rosidl_typesupport_introspection_cpp/field_types.hpp"
#include "rosidl_typesupport_introspection_cpp/identifier.hpp"
#include "rosidl_typesupport_introspection_cpp/message_introspection.hpp"
#include "rosidl_typesupport_introspection_cpp/message_type_support_decl.hpp"
#include "rosidl_typesupport_introspection_cpp/visibility_control.h"

namespace wujihand_msgs
{

namespace msg
{

namespace rosidl_typesupport_introspection_cpp
{

void HandDiagnostics_init_function(
  void * message_memory, rosidl_runtime_cpp::MessageInitialization _init)
{
  new (message_memory) wujihand_msgs::msg::HandDiagnostics(_init);
}

void HandDiagnostics_fini_function(void * message_memory)
{
  auto typed_message = static_cast<wujihand_msgs::msg::HandDiagnostics *>(message_memory);
  typed_message->~HandDiagnostics();
}

size_t size_function__HandDiagnostics__joint_temperatures(const void * untyped_member)
{
  (void)untyped_member;
  return 20;
}

const void * get_const_function__HandDiagnostics__joint_temperatures(const void * untyped_member, size_t index)
{
  const auto & member =
    *reinterpret_cast<const std::array<float, 20> *>(untyped_member);
  return &member[index];
}

void * get_function__HandDiagnostics__joint_temperatures(void * untyped_member, size_t index)
{
  auto & member =
    *reinterpret_cast<std::array<float, 20> *>(untyped_member);
  return &member[index];
}

void fetch_function__HandDiagnostics__joint_temperatures(
  const void * untyped_member, size_t index, void * untyped_value)
{
  const auto & item = *reinterpret_cast<const float *>(
    get_const_function__HandDiagnostics__joint_temperatures(untyped_member, index));
  auto & value = *reinterpret_cast<float *>(untyped_value);
  value = item;
}

void assign_function__HandDiagnostics__joint_temperatures(
  void * untyped_member, size_t index, const void * untyped_value)
{
  auto & item = *reinterpret_cast<float *>(
    get_function__HandDiagnostics__joint_temperatures(untyped_member, index));
  const auto & value = *reinterpret_cast<const float *>(untyped_value);
  item = value;
}

size_t size_function__HandDiagnostics__error_codes(const void * untyped_member)
{
  (void)untyped_member;
  return 20;
}

const void * get_const_function__HandDiagnostics__error_codes(const void * untyped_member, size_t index)
{
  const auto & member =
    *reinterpret_cast<const std::array<uint32_t, 20> *>(untyped_member);
  return &member[index];
}

void * get_function__HandDiagnostics__error_codes(void * untyped_member, size_t index)
{
  auto & member =
    *reinterpret_cast<std::array<uint32_t, 20> *>(untyped_member);
  return &member[index];
}

void fetch_function__HandDiagnostics__error_codes(
  const void * untyped_member, size_t index, void * untyped_value)
{
  const auto & item = *reinterpret_cast<const uint32_t *>(
    get_const_function__HandDiagnostics__error_codes(untyped_member, index));
  auto & value = *reinterpret_cast<uint32_t *>(untyped_value);
  value = item;
}

void assign_function__HandDiagnostics__error_codes(
  void * untyped_member, size_t index, const void * untyped_value)
{
  auto & item = *reinterpret_cast<uint32_t *>(
    get_function__HandDiagnostics__error_codes(untyped_member, index));
  const auto & value = *reinterpret_cast<const uint32_t *>(untyped_value);
  item = value;
}

size_t size_function__HandDiagnostics__enabled(const void * untyped_member)
{
  (void)untyped_member;
  return 20;
}

const void * get_const_function__HandDiagnostics__enabled(const void * untyped_member, size_t index)
{
  const auto & member =
    *reinterpret_cast<const std::array<bool, 20> *>(untyped_member);
  return &member[index];
}

void * get_function__HandDiagnostics__enabled(void * untyped_member, size_t index)
{
  auto & member =
    *reinterpret_cast<std::array<bool, 20> *>(untyped_member);
  return &member[index];
}

void fetch_function__HandDiagnostics__enabled(
  const void * untyped_member, size_t index, void * untyped_value)
{
  const auto & item = *reinterpret_cast<const bool *>(
    get_const_function__HandDiagnostics__enabled(untyped_member, index));
  auto & value = *reinterpret_cast<bool *>(untyped_value);
  value = item;
}

void assign_function__HandDiagnostics__enabled(
  void * untyped_member, size_t index, const void * untyped_value)
{
  auto & item = *reinterpret_cast<bool *>(
    get_function__HandDiagnostics__enabled(untyped_member, index));
  const auto & value = *reinterpret_cast<const bool *>(untyped_value);
  item = value;
}

size_t size_function__HandDiagnostics__effort_limits(const void * untyped_member)
{
  (void)untyped_member;
  return 20;
}

const void * get_const_function__HandDiagnostics__effort_limits(const void * untyped_member, size_t index)
{
  const auto & member =
    *reinterpret_cast<const std::array<float, 20> *>(untyped_member);
  return &member[index];
}

void * get_function__HandDiagnostics__effort_limits(void * untyped_member, size_t index)
{
  auto & member =
    *reinterpret_cast<std::array<float, 20> *>(untyped_member);
  return &member[index];
}

void fetch_function__HandDiagnostics__effort_limits(
  const void * untyped_member, size_t index, void * untyped_value)
{
  const auto & item = *reinterpret_cast<const float *>(
    get_const_function__HandDiagnostics__effort_limits(untyped_member, index));
  auto & value = *reinterpret_cast<float *>(untyped_value);
  value = item;
}

void assign_function__HandDiagnostics__effort_limits(
  void * untyped_member, size_t index, const void * untyped_value)
{
  auto & item = *reinterpret_cast<float *>(
    get_function__HandDiagnostics__effort_limits(untyped_member, index));
  const auto & value = *reinterpret_cast<const float *>(untyped_value);
  item = value;
}

static const ::rosidl_typesupport_introspection_cpp::MessageMember HandDiagnostics_message_member_array[8] = {
  {
    "header",  // name
    ::rosidl_typesupport_introspection_cpp::ROS_TYPE_MESSAGE,  // type
    0,  // upper bound of string
    ::rosidl_typesupport_introspection_cpp::get_message_type_support_handle<std_msgs::msg::Header>(),  // members of sub message
    false,  // is array
    0,  // array size
    false,  // is upper bound
    offsetof(wujihand_msgs::msg::HandDiagnostics, header),  // bytes offset in struct
    nullptr,  // default value
    nullptr,  // size() function pointer
    nullptr,  // get_const(index) function pointer
    nullptr,  // get(index) function pointer
    nullptr,  // fetch(index, &value) function pointer
    nullptr,  // assign(index, value) function pointer
    nullptr  // resize(index) function pointer
  },
  {
    "handedness",  // name
    ::rosidl_typesupport_introspection_cpp::ROS_TYPE_STRING,  // type
    0,  // upper bound of string
    nullptr,  // members of sub message
    false,  // is array
    0,  // array size
    false,  // is upper bound
    offsetof(wujihand_msgs::msg::HandDiagnostics, handedness),  // bytes offset in struct
    nullptr,  // default value
    nullptr,  // size() function pointer
    nullptr,  // get_const(index) function pointer
    nullptr,  // get(index) function pointer
    nullptr,  // fetch(index, &value) function pointer
    nullptr,  // assign(index, value) function pointer
    nullptr  // resize(index) function pointer
  },
  {
    "system_temperature",  // name
    ::rosidl_typesupport_introspection_cpp::ROS_TYPE_FLOAT,  // type
    0,  // upper bound of string
    nullptr,  // members of sub message
    false,  // is array
    0,  // array size
    false,  // is upper bound
    offsetof(wujihand_msgs::msg::HandDiagnostics, system_temperature),  // bytes offset in struct
    nullptr,  // default value
    nullptr,  // size() function pointer
    nullptr,  // get_const(index) function pointer
    nullptr,  // get(index) function pointer
    nullptr,  // fetch(index, &value) function pointer
    nullptr,  // assign(index, value) function pointer
    nullptr  // resize(index) function pointer
  },
  {
    "input_voltage",  // name
    ::rosidl_typesupport_introspection_cpp::ROS_TYPE_FLOAT,  // type
    0,  // upper bound of string
    nullptr,  // members of sub message
    false,  // is array
    0,  // array size
    false,  // is upper bound
    offsetof(wujihand_msgs::msg::HandDiagnostics, input_voltage),  // bytes offset in struct
    nullptr,  // default value
    nullptr,  // size() function pointer
    nullptr,  // get_const(index) function pointer
    nullptr,  // get(index) function pointer
    nullptr,  // fetch(index, &value) function pointer
    nullptr,  // assign(index, value) function pointer
    nullptr  // resize(index) function pointer
  },
  {
    "joint_temperatures",  // name
    ::rosidl_typesupport_introspection_cpp::ROS_TYPE_FLOAT,  // type
    0,  // upper bound of string
    nullptr,  // members of sub message
    true,  // is array
    20,  // array size
    false,  // is upper bound
    offsetof(wujihand_msgs::msg::HandDiagnostics, joint_temperatures),  // bytes offset in struct
    nullptr,  // default value
    size_function__HandDiagnostics__joint_temperatures,  // size() function pointer
    get_const_function__HandDiagnostics__joint_temperatures,  // get_const(index) function pointer
    get_function__HandDiagnostics__joint_temperatures,  // get(index) function pointer
    fetch_function__HandDiagnostics__joint_temperatures,  // fetch(index, &value) function pointer
    assign_function__HandDiagnostics__joint_temperatures,  // assign(index, value) function pointer
    nullptr  // resize(index) function pointer
  },
  {
    "error_codes",  // name
    ::rosidl_typesupport_introspection_cpp::ROS_TYPE_UINT32,  // type
    0,  // upper bound of string
    nullptr,  // members of sub message
    true,  // is array
    20,  // array size
    false,  // is upper bound
    offsetof(wujihand_msgs::msg::HandDiagnostics, error_codes),  // bytes offset in struct
    nullptr,  // default value
    size_function__HandDiagnostics__error_codes,  // size() function pointer
    get_const_function__HandDiagnostics__error_codes,  // get_const(index) function pointer
    get_function__HandDiagnostics__error_codes,  // get(index) function pointer
    fetch_function__HandDiagnostics__error_codes,  // fetch(index, &value) function pointer
    assign_function__HandDiagnostics__error_codes,  // assign(index, value) function pointer
    nullptr  // resize(index) function pointer
  },
  {
    "enabled",  // name
    ::rosidl_typesupport_introspection_cpp::ROS_TYPE_BOOLEAN,  // type
    0,  // upper bound of string
    nullptr,  // members of sub message
    true,  // is array
    20,  // array size
    false,  // is upper bound
    offsetof(wujihand_msgs::msg::HandDiagnostics, enabled),  // bytes offset in struct
    nullptr,  // default value
    size_function__HandDiagnostics__enabled,  // size() function pointer
    get_const_function__HandDiagnostics__enabled,  // get_const(index) function pointer
    get_function__HandDiagnostics__enabled,  // get(index) function pointer
    fetch_function__HandDiagnostics__enabled,  // fetch(index, &value) function pointer
    assign_function__HandDiagnostics__enabled,  // assign(index, value) function pointer
    nullptr  // resize(index) function pointer
  },
  {
    "effort_limits",  // name
    ::rosidl_typesupport_introspection_cpp::ROS_TYPE_FLOAT,  // type
    0,  // upper bound of string
    nullptr,  // members of sub message
    true,  // is array
    20,  // array size
    false,  // is upper bound
    offsetof(wujihand_msgs::msg::HandDiagnostics, effort_limits),  // bytes offset in struct
    nullptr,  // default value
    size_function__HandDiagnostics__effort_limits,  // size() function pointer
    get_const_function__HandDiagnostics__effort_limits,  // get_const(index) function pointer
    get_function__HandDiagnostics__effort_limits,  // get(index) function pointer
    fetch_function__HandDiagnostics__effort_limits,  // fetch(index, &value) function pointer
    assign_function__HandDiagnostics__effort_limits,  // assign(index, value) function pointer
    nullptr  // resize(index) function pointer
  }
};

static const ::rosidl_typesupport_introspection_cpp::MessageMembers HandDiagnostics_message_members = {
  "wujihand_msgs::msg",  // message namespace
  "HandDiagnostics",  // message name
  8,  // number of fields
  sizeof(wujihand_msgs::msg::HandDiagnostics),
  HandDiagnostics_message_member_array,  // message members
  HandDiagnostics_init_function,  // function to initialize message memory (memory has to be allocated)
  HandDiagnostics_fini_function  // function to terminate message instance (will not free memory)
};

static const rosidl_message_type_support_t HandDiagnostics_message_type_support_handle = {
  ::rosidl_typesupport_introspection_cpp::typesupport_identifier,
  &HandDiagnostics_message_members,
  get_message_typesupport_handle_function,
};

}  // namespace rosidl_typesupport_introspection_cpp

}  // namespace msg

}  // namespace wujihand_msgs


namespace rosidl_typesupport_introspection_cpp
{

template<>
ROSIDL_TYPESUPPORT_INTROSPECTION_CPP_PUBLIC
const rosidl_message_type_support_t *
get_message_type_support_handle<wujihand_msgs::msg::HandDiagnostics>()
{
  return &::wujihand_msgs::msg::rosidl_typesupport_introspection_cpp::HandDiagnostics_message_type_support_handle;
}

}  // namespace rosidl_typesupport_introspection_cpp

#ifdef __cplusplus
extern "C"
{
#endif

ROSIDL_TYPESUPPORT_INTROSPECTION_CPP_PUBLIC
const rosidl_message_type_support_t *
ROSIDL_TYPESUPPORT_INTERFACE__MESSAGE_SYMBOL_NAME(rosidl_typesupport_introspection_cpp, wujihand_msgs, msg, HandDiagnostics)() {
  return &::wujihand_msgs::msg::rosidl_typesupport_introspection_cpp::HandDiagnostics_message_type_support_handle;
}

#ifdef __cplusplus
}
#endif
