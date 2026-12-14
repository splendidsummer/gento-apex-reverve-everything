// generated from rosidl_typesupport_introspection_c/resource/idl__type_support.c.em
// with input from marvin_msgs:msg/IKResult.idl
// generated code does not contain a copyright notice

#include <stddef.h>
#include "marvin_msgs/msg/detail/ik_result__rosidl_typesupport_introspection_c.h"
#include "marvin_msgs/msg/rosidl_typesupport_introspection_c__visibility_control.h"
#include "rosidl_typesupport_introspection_c/field_types.h"
#include "rosidl_typesupport_introspection_c/identifier.h"
#include "rosidl_typesupport_introspection_c/message_introspection.h"
#include "marvin_msgs/msg/detail/ik_result__functions.h"
#include "marvin_msgs/msg/detail/ik_result__struct.h"


// Include directives for member types
// Member `header`
#include "std_msgs/msg/header.h"
// Member `header`
#include "std_msgs/msg/detail/header__rosidl_typesupport_introspection_c.h"
// Member `joint_state`
#include "sensor_msgs/msg/joint_state.h"
// Member `joint_state`
#include "sensor_msgs/msg/detail/joint_state__rosidl_typesupport_introspection_c.h"

#ifdef __cplusplus
extern "C"
{
#endif

void marvin_msgs__msg__IKResult__rosidl_typesupport_introspection_c__IKResult_init_function(
  void * message_memory, enum rosidl_runtime_c__message_initialization _init)
{
  // TODO(karsten1987): initializers are not yet implemented for typesupport c
  // see https://github.com/ros2/ros2/issues/397
  (void) _init;
  marvin_msgs__msg__IKResult__init(message_memory);
}

void marvin_msgs__msg__IKResult__rosidl_typesupport_introspection_c__IKResult_fini_function(void * message_memory)
{
  marvin_msgs__msg__IKResult__fini(message_memory);
}

size_t marvin_msgs__msg__IKResult__rosidl_typesupport_introspection_c__size_function__IKResult__available(
  const void * untyped_member)
{
  (void)untyped_member;
  return 11;
}

const void * marvin_msgs__msg__IKResult__rosidl_typesupport_introspection_c__get_const_function__IKResult__available(
  const void * untyped_member, size_t index)
{
  const bool * member =
    (const bool *)(untyped_member);
  return &member[index];
}

void * marvin_msgs__msg__IKResult__rosidl_typesupport_introspection_c__get_function__IKResult__available(
  void * untyped_member, size_t index)
{
  bool * member =
    (bool *)(untyped_member);
  return &member[index];
}

void marvin_msgs__msg__IKResult__rosidl_typesupport_introspection_c__fetch_function__IKResult__available(
  const void * untyped_member, size_t index, void * untyped_value)
{
  const bool * item =
    ((const bool *)
    marvin_msgs__msg__IKResult__rosidl_typesupport_introspection_c__get_const_function__IKResult__available(untyped_member, index));
  bool * value =
    (bool *)(untyped_value);
  *value = *item;
}

void marvin_msgs__msg__IKResult__rosidl_typesupport_introspection_c__assign_function__IKResult__available(
  void * untyped_member, size_t index, const void * untyped_value)
{
  bool * item =
    ((bool *)
    marvin_msgs__msg__IKResult__rosidl_typesupport_introspection_c__get_function__IKResult__available(untyped_member, index));
  const bool * value =
    (const bool *)(untyped_value);
  *item = *value;
}

static rosidl_typesupport_introspection_c__MessageMember marvin_msgs__msg__IKResult__rosidl_typesupport_introspection_c__IKResult_message_member_array[3] = {
  {
    "header",  // name
    rosidl_typesupport_introspection_c__ROS_TYPE_MESSAGE,  // type
    0,  // upper bound of string
    NULL,  // members of sub message (initialized later)
    false,  // is array
    0,  // array size
    false,  // is upper bound
    offsetof(marvin_msgs__msg__IKResult, header),  // bytes offset in struct
    NULL,  // default value
    NULL,  // size() function pointer
    NULL,  // get_const(index) function pointer
    NULL,  // get(index) function pointer
    NULL,  // fetch(index, &value) function pointer
    NULL,  // assign(index, value) function pointer
    NULL  // resize(index) function pointer
  },
  {
    "available",  // name
    rosidl_typesupport_introspection_c__ROS_TYPE_BOOLEAN,  // type
    0,  // upper bound of string
    NULL,  // members of sub message
    true,  // is array
    11,  // array size
    false,  // is upper bound
    offsetof(marvin_msgs__msg__IKResult, available),  // bytes offset in struct
    NULL,  // default value
    marvin_msgs__msg__IKResult__rosidl_typesupport_introspection_c__size_function__IKResult__available,  // size() function pointer
    marvin_msgs__msg__IKResult__rosidl_typesupport_introspection_c__get_const_function__IKResult__available,  // get_const(index) function pointer
    marvin_msgs__msg__IKResult__rosidl_typesupport_introspection_c__get_function__IKResult__available,  // get(index) function pointer
    marvin_msgs__msg__IKResult__rosidl_typesupport_introspection_c__fetch_function__IKResult__available,  // fetch(index, &value) function pointer
    marvin_msgs__msg__IKResult__rosidl_typesupport_introspection_c__assign_function__IKResult__available,  // assign(index, value) function pointer
    NULL  // resize(index) function pointer
  },
  {
    "joint_state",  // name
    rosidl_typesupport_introspection_c__ROS_TYPE_MESSAGE,  // type
    0,  // upper bound of string
    NULL,  // members of sub message (initialized later)
    false,  // is array
    0,  // array size
    false,  // is upper bound
    offsetof(marvin_msgs__msg__IKResult, joint_state),  // bytes offset in struct
    NULL,  // default value
    NULL,  // size() function pointer
    NULL,  // get_const(index) function pointer
    NULL,  // get(index) function pointer
    NULL,  // fetch(index, &value) function pointer
    NULL,  // assign(index, value) function pointer
    NULL  // resize(index) function pointer
  }
};

static const rosidl_typesupport_introspection_c__MessageMembers marvin_msgs__msg__IKResult__rosidl_typesupport_introspection_c__IKResult_message_members = {
  "marvin_msgs__msg",  // message namespace
  "IKResult",  // message name
  3,  // number of fields
  sizeof(marvin_msgs__msg__IKResult),
  marvin_msgs__msg__IKResult__rosidl_typesupport_introspection_c__IKResult_message_member_array,  // message members
  marvin_msgs__msg__IKResult__rosidl_typesupport_introspection_c__IKResult_init_function,  // function to initialize message memory (memory has to be allocated)
  marvin_msgs__msg__IKResult__rosidl_typesupport_introspection_c__IKResult_fini_function  // function to terminate message instance (will not free memory)
};

// this is not const since it must be initialized on first access
// since C does not allow non-integral compile-time constants
static rosidl_message_type_support_t marvin_msgs__msg__IKResult__rosidl_typesupport_introspection_c__IKResult_message_type_support_handle = {
  0,
  &marvin_msgs__msg__IKResult__rosidl_typesupport_introspection_c__IKResult_message_members,
  get_message_typesupport_handle_function,
};

ROSIDL_TYPESUPPORT_INTROSPECTION_C_EXPORT_marvin_msgs
const rosidl_message_type_support_t *
ROSIDL_TYPESUPPORT_INTERFACE__MESSAGE_SYMBOL_NAME(rosidl_typesupport_introspection_c, marvin_msgs, msg, IKResult)() {
  marvin_msgs__msg__IKResult__rosidl_typesupport_introspection_c__IKResult_message_member_array[0].members_ =
    ROSIDL_TYPESUPPORT_INTERFACE__MESSAGE_SYMBOL_NAME(rosidl_typesupport_introspection_c, std_msgs, msg, Header)();
  marvin_msgs__msg__IKResult__rosidl_typesupport_introspection_c__IKResult_message_member_array[2].members_ =
    ROSIDL_TYPESUPPORT_INTERFACE__MESSAGE_SYMBOL_NAME(rosidl_typesupport_introspection_c, sensor_msgs, msg, JointState)();
  if (!marvin_msgs__msg__IKResult__rosidl_typesupport_introspection_c__IKResult_message_type_support_handle.typesupport_identifier) {
    marvin_msgs__msg__IKResult__rosidl_typesupport_introspection_c__IKResult_message_type_support_handle.typesupport_identifier =
      rosidl_typesupport_introspection_c__identifier;
  }
  return &marvin_msgs__msg__IKResult__rosidl_typesupport_introspection_c__IKResult_message_type_support_handle;
}
#ifdef __cplusplus
}
#endif
