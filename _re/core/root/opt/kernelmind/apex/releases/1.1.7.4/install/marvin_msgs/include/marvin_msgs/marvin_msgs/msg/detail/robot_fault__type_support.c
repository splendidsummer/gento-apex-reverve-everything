// generated from rosidl_typesupport_introspection_c/resource/idl__type_support.c.em
// with input from marvin_msgs:msg/RobotFault.idl
// generated code does not contain a copyright notice

#include <stddef.h>
#include "marvin_msgs/msg/detail/robot_fault__rosidl_typesupport_introspection_c.h"
#include "marvin_msgs/msg/rosidl_typesupport_introspection_c__visibility_control.h"
#include "rosidl_typesupport_introspection_c/field_types.h"
#include "rosidl_typesupport_introspection_c/identifier.h"
#include "rosidl_typesupport_introspection_c/message_introspection.h"
#include "marvin_msgs/msg/detail/robot_fault__functions.h"
#include "marvin_msgs/msg/detail/robot_fault__struct.h"


// Include directives for member types
// Member `component`
#include "rosidl_runtime_c/string_functions.h"
// Member `servo_error_codes`
#include "rosidl_runtime_c/primitives_sequence_functions.h"

#ifdef __cplusplus
extern "C"
{
#endif

void marvin_msgs__msg__RobotFault__rosidl_typesupport_introspection_c__RobotFault_init_function(
  void * message_memory, enum rosidl_runtime_c__message_initialization _init)
{
  // TODO(karsten1987): initializers are not yet implemented for typesupport c
  // see https://github.com/ros2/ros2/issues/397
  (void) _init;
  marvin_msgs__msg__RobotFault__init(message_memory);
}

void marvin_msgs__msg__RobotFault__rosidl_typesupport_introspection_c__RobotFault_fini_function(void * message_memory)
{
  marvin_msgs__msg__RobotFault__fini(message_memory);
}

size_t marvin_msgs__msg__RobotFault__rosidl_typesupport_introspection_c__size_function__RobotFault__servo_error_codes(
  const void * untyped_member)
{
  const rosidl_runtime_c__uint32__Sequence * member =
    (const rosidl_runtime_c__uint32__Sequence *)(untyped_member);
  return member->size;
}

const void * marvin_msgs__msg__RobotFault__rosidl_typesupport_introspection_c__get_const_function__RobotFault__servo_error_codes(
  const void * untyped_member, size_t index)
{
  const rosidl_runtime_c__uint32__Sequence * member =
    (const rosidl_runtime_c__uint32__Sequence *)(untyped_member);
  return &member->data[index];
}

void * marvin_msgs__msg__RobotFault__rosidl_typesupport_introspection_c__get_function__RobotFault__servo_error_codes(
  void * untyped_member, size_t index)
{
  rosidl_runtime_c__uint32__Sequence * member =
    (rosidl_runtime_c__uint32__Sequence *)(untyped_member);
  return &member->data[index];
}

void marvin_msgs__msg__RobotFault__rosidl_typesupport_introspection_c__fetch_function__RobotFault__servo_error_codes(
  const void * untyped_member, size_t index, void * untyped_value)
{
  const uint32_t * item =
    ((const uint32_t *)
    marvin_msgs__msg__RobotFault__rosidl_typesupport_introspection_c__get_const_function__RobotFault__servo_error_codes(untyped_member, index));
  uint32_t * value =
    (uint32_t *)(untyped_value);
  *value = *item;
}

void marvin_msgs__msg__RobotFault__rosidl_typesupport_introspection_c__assign_function__RobotFault__servo_error_codes(
  void * untyped_member, size_t index, const void * untyped_value)
{
  uint32_t * item =
    ((uint32_t *)
    marvin_msgs__msg__RobotFault__rosidl_typesupport_introspection_c__get_function__RobotFault__servo_error_codes(untyped_member, index));
  const uint32_t * value =
    (const uint32_t *)(untyped_value);
  *item = *value;
}

bool marvin_msgs__msg__RobotFault__rosidl_typesupport_introspection_c__resize_function__RobotFault__servo_error_codes(
  void * untyped_member, size_t size)
{
  rosidl_runtime_c__uint32__Sequence * member =
    (rosidl_runtime_c__uint32__Sequence *)(untyped_member);
  rosidl_runtime_c__uint32__Sequence__fini(member);
  return rosidl_runtime_c__uint32__Sequence__init(member, size);
}

static rosidl_typesupport_introspection_c__MessageMember marvin_msgs__msg__RobotFault__rosidl_typesupport_introspection_c__RobotFault_message_member_array[6] = {
  {
    "component",  // name
    rosidl_typesupport_introspection_c__ROS_TYPE_STRING,  // type
    0,  // upper bound of string
    NULL,  // members of sub message
    false,  // is array
    0,  // array size
    false,  // is upper bound
    offsetof(marvin_msgs__msg__RobotFault, component),  // bytes offset in struct
    NULL,  // default value
    NULL,  // size() function pointer
    NULL,  // get_const(index) function pointer
    NULL,  // get(index) function pointer
    NULL,  // fetch(index, &value) function pointer
    NULL,  // assign(index, value) function pointer
    NULL  // resize(index) function pointer
  },
  {
    "current_state",  // name
    rosidl_typesupport_introspection_c__ROS_TYPE_UINT16,  // type
    0,  // upper bound of string
    NULL,  // members of sub message
    false,  // is array
    0,  // array size
    false,  // is upper bound
    offsetof(marvin_msgs__msg__RobotFault, current_state),  // bytes offset in struct
    NULL,  // default value
    NULL,  // size() function pointer
    NULL,  // get_const(index) function pointer
    NULL,  // get(index) function pointer
    NULL,  // fetch(index, &value) function pointer
    NULL,  // assign(index, value) function pointer
    NULL  // resize(index) function pointer
  },
  {
    "commanded_state",  // name
    rosidl_typesupport_introspection_c__ROS_TYPE_UINT16,  // type
    0,  // upper bound of string
    NULL,  // members of sub message
    false,  // is array
    0,  // array size
    false,  // is upper bound
    offsetof(marvin_msgs__msg__RobotFault, commanded_state),  // bytes offset in struct
    NULL,  // default value
    NULL,  // size() function pointer
    NULL,  // get_const(index) function pointer
    NULL,  // get(index) function pointer
    NULL,  // fetch(index, &value) function pointer
    NULL,  // assign(index, value) function pointer
    NULL  // resize(index) function pointer
  },
  {
    "state_error_code",  // name
    rosidl_typesupport_introspection_c__ROS_TYPE_UINT32,  // type
    0,  // upper bound of string
    NULL,  // members of sub message
    false,  // is array
    0,  // array size
    false,  // is upper bound
    offsetof(marvin_msgs__msg__RobotFault, state_error_code),  // bytes offset in struct
    NULL,  // default value
    NULL,  // size() function pointer
    NULL,  // get_const(index) function pointer
    NULL,  // get(index) function pointer
    NULL,  // fetch(index, &value) function pointer
    NULL,  // assign(index, value) function pointer
    NULL  // resize(index) function pointer
  },
  {
    "servo_error_codes",  // name
    rosidl_typesupport_introspection_c__ROS_TYPE_UINT32,  // type
    0,  // upper bound of string
    NULL,  // members of sub message
    true,  // is array
    0,  // array size
    false,  // is upper bound
    offsetof(marvin_msgs__msg__RobotFault, servo_error_codes),  // bytes offset in struct
    NULL,  // default value
    marvin_msgs__msg__RobotFault__rosidl_typesupport_introspection_c__size_function__RobotFault__servo_error_codes,  // size() function pointer
    marvin_msgs__msg__RobotFault__rosidl_typesupport_introspection_c__get_const_function__RobotFault__servo_error_codes,  // get_const(index) function pointer
    marvin_msgs__msg__RobotFault__rosidl_typesupport_introspection_c__get_function__RobotFault__servo_error_codes,  // get(index) function pointer
    marvin_msgs__msg__RobotFault__rosidl_typesupport_introspection_c__fetch_function__RobotFault__servo_error_codes,  // fetch(index, &value) function pointer
    marvin_msgs__msg__RobotFault__rosidl_typesupport_introspection_c__assign_function__RobotFault__servo_error_codes,  // assign(index, value) function pointer
    marvin_msgs__msg__RobotFault__rosidl_typesupport_introspection_c__resize_function__RobotFault__servo_error_codes  // resize(index) function pointer
  },
  {
    "has_fault",  // name
    rosidl_typesupport_introspection_c__ROS_TYPE_BOOLEAN,  // type
    0,  // upper bound of string
    NULL,  // members of sub message
    false,  // is array
    0,  // array size
    false,  // is upper bound
    offsetof(marvin_msgs__msg__RobotFault, has_fault),  // bytes offset in struct
    NULL,  // default value
    NULL,  // size() function pointer
    NULL,  // get_const(index) function pointer
    NULL,  // get(index) function pointer
    NULL,  // fetch(index, &value) function pointer
    NULL,  // assign(index, value) function pointer
    NULL  // resize(index) function pointer
  }
};

static const rosidl_typesupport_introspection_c__MessageMembers marvin_msgs__msg__RobotFault__rosidl_typesupport_introspection_c__RobotFault_message_members = {
  "marvin_msgs__msg",  // message namespace
  "RobotFault",  // message name
  6,  // number of fields
  sizeof(marvin_msgs__msg__RobotFault),
  marvin_msgs__msg__RobotFault__rosidl_typesupport_introspection_c__RobotFault_message_member_array,  // message members
  marvin_msgs__msg__RobotFault__rosidl_typesupport_introspection_c__RobotFault_init_function,  // function to initialize message memory (memory has to be allocated)
  marvin_msgs__msg__RobotFault__rosidl_typesupport_introspection_c__RobotFault_fini_function  // function to terminate message instance (will not free memory)
};

// this is not const since it must be initialized on first access
// since C does not allow non-integral compile-time constants
static rosidl_message_type_support_t marvin_msgs__msg__RobotFault__rosidl_typesupport_introspection_c__RobotFault_message_type_support_handle = {
  0,
  &marvin_msgs__msg__RobotFault__rosidl_typesupport_introspection_c__RobotFault_message_members,
  get_message_typesupport_handle_function,
};

ROSIDL_TYPESUPPORT_INTROSPECTION_C_EXPORT_marvin_msgs
const rosidl_message_type_support_t *
ROSIDL_TYPESUPPORT_INTERFACE__MESSAGE_SYMBOL_NAME(rosidl_typesupport_introspection_c, marvin_msgs, msg, RobotFault)() {
  if (!marvin_msgs__msg__RobotFault__rosidl_typesupport_introspection_c__RobotFault_message_type_support_handle.typesupport_identifier) {
    marvin_msgs__msg__RobotFault__rosidl_typesupport_introspection_c__RobotFault_message_type_support_handle.typesupport_identifier =
      rosidl_typesupport_introspection_c__identifier;
  }
  return &marvin_msgs__msg__RobotFault__rosidl_typesupport_introspection_c__RobotFault_message_type_support_handle;
}
#ifdef __cplusplus
}
#endif
