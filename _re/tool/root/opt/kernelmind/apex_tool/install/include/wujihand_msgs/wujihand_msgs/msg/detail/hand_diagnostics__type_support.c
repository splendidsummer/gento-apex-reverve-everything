// generated from rosidl_typesupport_introspection_c/resource/idl__type_support.c.em
// with input from wujihand_msgs:msg/HandDiagnostics.idl
// generated code does not contain a copyright notice

#include <stddef.h>
#include "wujihand_msgs/msg/detail/hand_diagnostics__rosidl_typesupport_introspection_c.h"
#include "wujihand_msgs/msg/rosidl_typesupport_introspection_c__visibility_control.h"
#include "rosidl_typesupport_introspection_c/field_types.h"
#include "rosidl_typesupport_introspection_c/identifier.h"
#include "rosidl_typesupport_introspection_c/message_introspection.h"
#include "wujihand_msgs/msg/detail/hand_diagnostics__functions.h"
#include "wujihand_msgs/msg/detail/hand_diagnostics__struct.h"


// Include directives for member types
// Member `header`
#include "std_msgs/msg/header.h"
// Member `header`
#include "std_msgs/msg/detail/header__rosidl_typesupport_introspection_c.h"
// Member `handedness`
#include "rosidl_runtime_c/string_functions.h"

#ifdef __cplusplus
extern "C"
{
#endif

void wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__HandDiagnostics_init_function(
  void * message_memory, enum rosidl_runtime_c__message_initialization _init)
{
  // TODO(karsten1987): initializers are not yet implemented for typesupport c
  // see https://github.com/ros2/ros2/issues/397
  (void) _init;
  wujihand_msgs__msg__HandDiagnostics__init(message_memory);
}

void wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__HandDiagnostics_fini_function(void * message_memory)
{
  wujihand_msgs__msg__HandDiagnostics__fini(message_memory);
}

size_t wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__size_function__HandDiagnostics__joint_temperatures(
  const void * untyped_member)
{
  (void)untyped_member;
  return 20;
}

const void * wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__get_const_function__HandDiagnostics__joint_temperatures(
  const void * untyped_member, size_t index)
{
  const float * member =
    (const float *)(untyped_member);
  return &member[index];
}

void * wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__get_function__HandDiagnostics__joint_temperatures(
  void * untyped_member, size_t index)
{
  float * member =
    (float *)(untyped_member);
  return &member[index];
}

void wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__fetch_function__HandDiagnostics__joint_temperatures(
  const void * untyped_member, size_t index, void * untyped_value)
{
  const float * item =
    ((const float *)
    wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__get_const_function__HandDiagnostics__joint_temperatures(untyped_member, index));
  float * value =
    (float *)(untyped_value);
  *value = *item;
}

void wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__assign_function__HandDiagnostics__joint_temperatures(
  void * untyped_member, size_t index, const void * untyped_value)
{
  float * item =
    ((float *)
    wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__get_function__HandDiagnostics__joint_temperatures(untyped_member, index));
  const float * value =
    (const float *)(untyped_value);
  *item = *value;
}

size_t wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__size_function__HandDiagnostics__error_codes(
  const void * untyped_member)
{
  (void)untyped_member;
  return 20;
}

const void * wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__get_const_function__HandDiagnostics__error_codes(
  const void * untyped_member, size_t index)
{
  const uint32_t * member =
    (const uint32_t *)(untyped_member);
  return &member[index];
}

void * wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__get_function__HandDiagnostics__error_codes(
  void * untyped_member, size_t index)
{
  uint32_t * member =
    (uint32_t *)(untyped_member);
  return &member[index];
}

void wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__fetch_function__HandDiagnostics__error_codes(
  const void * untyped_member, size_t index, void * untyped_value)
{
  const uint32_t * item =
    ((const uint32_t *)
    wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__get_const_function__HandDiagnostics__error_codes(untyped_member, index));
  uint32_t * value =
    (uint32_t *)(untyped_value);
  *value = *item;
}

void wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__assign_function__HandDiagnostics__error_codes(
  void * untyped_member, size_t index, const void * untyped_value)
{
  uint32_t * item =
    ((uint32_t *)
    wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__get_function__HandDiagnostics__error_codes(untyped_member, index));
  const uint32_t * value =
    (const uint32_t *)(untyped_value);
  *item = *value;
}

size_t wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__size_function__HandDiagnostics__enabled(
  const void * untyped_member)
{
  (void)untyped_member;
  return 20;
}

const void * wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__get_const_function__HandDiagnostics__enabled(
  const void * untyped_member, size_t index)
{
  const bool * member =
    (const bool *)(untyped_member);
  return &member[index];
}

void * wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__get_function__HandDiagnostics__enabled(
  void * untyped_member, size_t index)
{
  bool * member =
    (bool *)(untyped_member);
  return &member[index];
}

void wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__fetch_function__HandDiagnostics__enabled(
  const void * untyped_member, size_t index, void * untyped_value)
{
  const bool * item =
    ((const bool *)
    wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__get_const_function__HandDiagnostics__enabled(untyped_member, index));
  bool * value =
    (bool *)(untyped_value);
  *value = *item;
}

void wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__assign_function__HandDiagnostics__enabled(
  void * untyped_member, size_t index, const void * untyped_value)
{
  bool * item =
    ((bool *)
    wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__get_function__HandDiagnostics__enabled(untyped_member, index));
  const bool * value =
    (const bool *)(untyped_value);
  *item = *value;
}

size_t wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__size_function__HandDiagnostics__effort_limits(
  const void * untyped_member)
{
  (void)untyped_member;
  return 20;
}

const void * wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__get_const_function__HandDiagnostics__effort_limits(
  const void * untyped_member, size_t index)
{
  const float * member =
    (const float *)(untyped_member);
  return &member[index];
}

void * wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__get_function__HandDiagnostics__effort_limits(
  void * untyped_member, size_t index)
{
  float * member =
    (float *)(untyped_member);
  return &member[index];
}

void wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__fetch_function__HandDiagnostics__effort_limits(
  const void * untyped_member, size_t index, void * untyped_value)
{
  const float * item =
    ((const float *)
    wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__get_const_function__HandDiagnostics__effort_limits(untyped_member, index));
  float * value =
    (float *)(untyped_value);
  *value = *item;
}

void wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__assign_function__HandDiagnostics__effort_limits(
  void * untyped_member, size_t index, const void * untyped_value)
{
  float * item =
    ((float *)
    wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__get_function__HandDiagnostics__effort_limits(untyped_member, index));
  const float * value =
    (const float *)(untyped_value);
  *item = *value;
}

static rosidl_typesupport_introspection_c__MessageMember wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__HandDiagnostics_message_member_array[8] = {
  {
    "header",  // name
    rosidl_typesupport_introspection_c__ROS_TYPE_MESSAGE,  // type
    0,  // upper bound of string
    NULL,  // members of sub message (initialized later)
    false,  // is array
    0,  // array size
    false,  // is upper bound
    offsetof(wujihand_msgs__msg__HandDiagnostics, header),  // bytes offset in struct
    NULL,  // default value
    NULL,  // size() function pointer
    NULL,  // get_const(index) function pointer
    NULL,  // get(index) function pointer
    NULL,  // fetch(index, &value) function pointer
    NULL,  // assign(index, value) function pointer
    NULL  // resize(index) function pointer
  },
  {
    "handedness",  // name
    rosidl_typesupport_introspection_c__ROS_TYPE_STRING,  // type
    0,  // upper bound of string
    NULL,  // members of sub message
    false,  // is array
    0,  // array size
    false,  // is upper bound
    offsetof(wujihand_msgs__msg__HandDiagnostics, handedness),  // bytes offset in struct
    NULL,  // default value
    NULL,  // size() function pointer
    NULL,  // get_const(index) function pointer
    NULL,  // get(index) function pointer
    NULL,  // fetch(index, &value) function pointer
    NULL,  // assign(index, value) function pointer
    NULL  // resize(index) function pointer
  },
  {
    "system_temperature",  // name
    rosidl_typesupport_introspection_c__ROS_TYPE_FLOAT,  // type
    0,  // upper bound of string
    NULL,  // members of sub message
    false,  // is array
    0,  // array size
    false,  // is upper bound
    offsetof(wujihand_msgs__msg__HandDiagnostics, system_temperature),  // bytes offset in struct
    NULL,  // default value
    NULL,  // size() function pointer
    NULL,  // get_const(index) function pointer
    NULL,  // get(index) function pointer
    NULL,  // fetch(index, &value) function pointer
    NULL,  // assign(index, value) function pointer
    NULL  // resize(index) function pointer
  },
  {
    "input_voltage",  // name
    rosidl_typesupport_introspection_c__ROS_TYPE_FLOAT,  // type
    0,  // upper bound of string
    NULL,  // members of sub message
    false,  // is array
    0,  // array size
    false,  // is upper bound
    offsetof(wujihand_msgs__msg__HandDiagnostics, input_voltage),  // bytes offset in struct
    NULL,  // default value
    NULL,  // size() function pointer
    NULL,  // get_const(index) function pointer
    NULL,  // get(index) function pointer
    NULL,  // fetch(index, &value) function pointer
    NULL,  // assign(index, value) function pointer
    NULL  // resize(index) function pointer
  },
  {
    "joint_temperatures",  // name
    rosidl_typesupport_introspection_c__ROS_TYPE_FLOAT,  // type
    0,  // upper bound of string
    NULL,  // members of sub message
    true,  // is array
    20,  // array size
    false,  // is upper bound
    offsetof(wujihand_msgs__msg__HandDiagnostics, joint_temperatures),  // bytes offset in struct
    NULL,  // default value
    wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__size_function__HandDiagnostics__joint_temperatures,  // size() function pointer
    wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__get_const_function__HandDiagnostics__joint_temperatures,  // get_const(index) function pointer
    wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__get_function__HandDiagnostics__joint_temperatures,  // get(index) function pointer
    wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__fetch_function__HandDiagnostics__joint_temperatures,  // fetch(index, &value) function pointer
    wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__assign_function__HandDiagnostics__joint_temperatures,  // assign(index, value) function pointer
    NULL  // resize(index) function pointer
  },
  {
    "error_codes",  // name
    rosidl_typesupport_introspection_c__ROS_TYPE_UINT32,  // type
    0,  // upper bound of string
    NULL,  // members of sub message
    true,  // is array
    20,  // array size
    false,  // is upper bound
    offsetof(wujihand_msgs__msg__HandDiagnostics, error_codes),  // bytes offset in struct
    NULL,  // default value
    wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__size_function__HandDiagnostics__error_codes,  // size() function pointer
    wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__get_const_function__HandDiagnostics__error_codes,  // get_const(index) function pointer
    wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__get_function__HandDiagnostics__error_codes,  // get(index) function pointer
    wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__fetch_function__HandDiagnostics__error_codes,  // fetch(index, &value) function pointer
    wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__assign_function__HandDiagnostics__error_codes,  // assign(index, value) function pointer
    NULL  // resize(index) function pointer
  },
  {
    "enabled",  // name
    rosidl_typesupport_introspection_c__ROS_TYPE_BOOLEAN,  // type
    0,  // upper bound of string
    NULL,  // members of sub message
    true,  // is array
    20,  // array size
    false,  // is upper bound
    offsetof(wujihand_msgs__msg__HandDiagnostics, enabled),  // bytes offset in struct
    NULL,  // default value
    wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__size_function__HandDiagnostics__enabled,  // size() function pointer
    wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__get_const_function__HandDiagnostics__enabled,  // get_const(index) function pointer
    wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__get_function__HandDiagnostics__enabled,  // get(index) function pointer
    wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__fetch_function__HandDiagnostics__enabled,  // fetch(index, &value) function pointer
    wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__assign_function__HandDiagnostics__enabled,  // assign(index, value) function pointer
    NULL  // resize(index) function pointer
  },
  {
    "effort_limits",  // name
    rosidl_typesupport_introspection_c__ROS_TYPE_FLOAT,  // type
    0,  // upper bound of string
    NULL,  // members of sub message
    true,  // is array
    20,  // array size
    false,  // is upper bound
    offsetof(wujihand_msgs__msg__HandDiagnostics, effort_limits),  // bytes offset in struct
    NULL,  // default value
    wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__size_function__HandDiagnostics__effort_limits,  // size() function pointer
    wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__get_const_function__HandDiagnostics__effort_limits,  // get_const(index) function pointer
    wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__get_function__HandDiagnostics__effort_limits,  // get(index) function pointer
    wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__fetch_function__HandDiagnostics__effort_limits,  // fetch(index, &value) function pointer
    wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__assign_function__HandDiagnostics__effort_limits,  // assign(index, value) function pointer
    NULL  // resize(index) function pointer
  }
};

static const rosidl_typesupport_introspection_c__MessageMembers wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__HandDiagnostics_message_members = {
  "wujihand_msgs__msg",  // message namespace
  "HandDiagnostics",  // message name
  8,  // number of fields
  sizeof(wujihand_msgs__msg__HandDiagnostics),
  wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__HandDiagnostics_message_member_array,  // message members
  wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__HandDiagnostics_init_function,  // function to initialize message memory (memory has to be allocated)
  wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__HandDiagnostics_fini_function  // function to terminate message instance (will not free memory)
};

// this is not const since it must be initialized on first access
// since C does not allow non-integral compile-time constants
static rosidl_message_type_support_t wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__HandDiagnostics_message_type_support_handle = {
  0,
  &wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__HandDiagnostics_message_members,
  get_message_typesupport_handle_function,
};

ROSIDL_TYPESUPPORT_INTROSPECTION_C_EXPORT_wujihand_msgs
const rosidl_message_type_support_t *
ROSIDL_TYPESUPPORT_INTERFACE__MESSAGE_SYMBOL_NAME(rosidl_typesupport_introspection_c, wujihand_msgs, msg, HandDiagnostics)() {
  wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__HandDiagnostics_message_member_array[0].members_ =
    ROSIDL_TYPESUPPORT_INTERFACE__MESSAGE_SYMBOL_NAME(rosidl_typesupport_introspection_c, std_msgs, msg, Header)();
  if (!wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__HandDiagnostics_message_type_support_handle.typesupport_identifier) {
    wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__HandDiagnostics_message_type_support_handle.typesupport_identifier =
      rosidl_typesupport_introspection_c__identifier;
  }
  return &wujihand_msgs__msg__HandDiagnostics__rosidl_typesupport_introspection_c__HandDiagnostics_message_type_support_handle;
}
#ifdef __cplusplus
}
#endif
