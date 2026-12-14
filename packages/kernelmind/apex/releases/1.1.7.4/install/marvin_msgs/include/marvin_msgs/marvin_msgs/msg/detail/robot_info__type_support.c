// generated from rosidl_typesupport_introspection_c/resource/idl__type_support.c.em
// with input from marvin_msgs:msg/RobotInfo.idl
// generated code does not contain a copyright notice

#include <stddef.h>
#include "marvin_msgs/msg/detail/robot_info__rosidl_typesupport_introspection_c.h"
#include "marvin_msgs/msg/rosidl_typesupport_introspection_c__visibility_control.h"
#include "rosidl_typesupport_introspection_c/field_types.h"
#include "rosidl_typesupport_introspection_c/identifier.h"
#include "rosidl_typesupport_introspection_c/message_introspection.h"
#include "marvin_msgs/msg/detail/robot_info__functions.h"
#include "marvin_msgs/msg/detail/robot_info__struct.h"


// Include directives for member types
// Member `header`
#include "std_msgs/msg/header.h"
// Member `header`
#include "std_msgs/msg/detail/header__rosidl_typesupport_introspection_c.h"
// Member `robot_type`
// Member `controller_version_text`
#include "rosidl_runtime_c/string_functions.h"

#ifdef __cplusplus
extern "C"
{
#endif

void marvin_msgs__msg__RobotInfo__rosidl_typesupport_introspection_c__RobotInfo_init_function(
  void * message_memory, enum rosidl_runtime_c__message_initialization _init)
{
  // TODO(karsten1987): initializers are not yet implemented for typesupport c
  // see https://github.com/ros2/ros2/issues/397
  (void) _init;
  marvin_msgs__msg__RobotInfo__init(message_memory);
}

void marvin_msgs__msg__RobotInfo__rosidl_typesupport_introspection_c__RobotInfo_fini_function(void * message_memory)
{
  marvin_msgs__msg__RobotInfo__fini(message_memory);
}

static rosidl_typesupport_introspection_c__MessageMember marvin_msgs__msg__RobotInfo__rosidl_typesupport_introspection_c__RobotInfo_message_member_array[4] = {
  {
    "header",  // name
    rosidl_typesupport_introspection_c__ROS_TYPE_MESSAGE,  // type
    0,  // upper bound of string
    NULL,  // members of sub message (initialized later)
    false,  // is array
    0,  // array size
    false,  // is upper bound
    offsetof(marvin_msgs__msg__RobotInfo, header),  // bytes offset in struct
    NULL,  // default value
    NULL,  // size() function pointer
    NULL,  // get_const(index) function pointer
    NULL,  // get(index) function pointer
    NULL,  // fetch(index, &value) function pointer
    NULL,  // assign(index, value) function pointer
    NULL  // resize(index) function pointer
  },
  {
    "robot_type",  // name
    rosidl_typesupport_introspection_c__ROS_TYPE_STRING,  // type
    0,  // upper bound of string
    NULL,  // members of sub message
    false,  // is array
    0,  // array size
    false,  // is upper bound
    offsetof(marvin_msgs__msg__RobotInfo, robot_type),  // bytes offset in struct
    NULL,  // default value
    NULL,  // size() function pointer
    NULL,  // get_const(index) function pointer
    NULL,  // get(index) function pointer
    NULL,  // fetch(index, &value) function pointer
    NULL,  // assign(index, value) function pointer
    NULL  // resize(index) function pointer
  },
  {
    "controller_version",  // name
    rosidl_typesupport_introspection_c__ROS_TYPE_INT32,  // type
    0,  // upper bound of string
    NULL,  // members of sub message
    false,  // is array
    0,  // array size
    false,  // is upper bound
    offsetof(marvin_msgs__msg__RobotInfo, controller_version),  // bytes offset in struct
    NULL,  // default value
    NULL,  // size() function pointer
    NULL,  // get_const(index) function pointer
    NULL,  // get(index) function pointer
    NULL,  // fetch(index, &value) function pointer
    NULL,  // assign(index, value) function pointer
    NULL  // resize(index) function pointer
  },
  {
    "controller_version_text",  // name
    rosidl_typesupport_introspection_c__ROS_TYPE_STRING,  // type
    0,  // upper bound of string
    NULL,  // members of sub message
    false,  // is array
    0,  // array size
    false,  // is upper bound
    offsetof(marvin_msgs__msg__RobotInfo, controller_version_text),  // bytes offset in struct
    NULL,  // default value
    NULL,  // size() function pointer
    NULL,  // get_const(index) function pointer
    NULL,  // get(index) function pointer
    NULL,  // fetch(index, &value) function pointer
    NULL,  // assign(index, value) function pointer
    NULL  // resize(index) function pointer
  }
};

static const rosidl_typesupport_introspection_c__MessageMembers marvin_msgs__msg__RobotInfo__rosidl_typesupport_introspection_c__RobotInfo_message_members = {
  "marvin_msgs__msg",  // message namespace
  "RobotInfo",  // message name
  4,  // number of fields
  sizeof(marvin_msgs__msg__RobotInfo),
  marvin_msgs__msg__RobotInfo__rosidl_typesupport_introspection_c__RobotInfo_message_member_array,  // message members
  marvin_msgs__msg__RobotInfo__rosidl_typesupport_introspection_c__RobotInfo_init_function,  // function to initialize message memory (memory has to be allocated)
  marvin_msgs__msg__RobotInfo__rosidl_typesupport_introspection_c__RobotInfo_fini_function  // function to terminate message instance (will not free memory)
};

// this is not const since it must be initialized on first access
// since C does not allow non-integral compile-time constants
static rosidl_message_type_support_t marvin_msgs__msg__RobotInfo__rosidl_typesupport_introspection_c__RobotInfo_message_type_support_handle = {
  0,
  &marvin_msgs__msg__RobotInfo__rosidl_typesupport_introspection_c__RobotInfo_message_members,
  get_message_typesupport_handle_function,
};

ROSIDL_TYPESUPPORT_INTROSPECTION_C_EXPORT_marvin_msgs
const rosidl_message_type_support_t *
ROSIDL_TYPESUPPORT_INTERFACE__MESSAGE_SYMBOL_NAME(rosidl_typesupport_introspection_c, marvin_msgs, msg, RobotInfo)() {
  marvin_msgs__msg__RobotInfo__rosidl_typesupport_introspection_c__RobotInfo_message_member_array[0].members_ =
    ROSIDL_TYPESUPPORT_INTERFACE__MESSAGE_SYMBOL_NAME(rosidl_typesupport_introspection_c, std_msgs, msg, Header)();
  if (!marvin_msgs__msg__RobotInfo__rosidl_typesupport_introspection_c__RobotInfo_message_type_support_handle.typesupport_identifier) {
    marvin_msgs__msg__RobotInfo__rosidl_typesupport_introspection_c__RobotInfo_message_type_support_handle.typesupport_identifier =
      rosidl_typesupport_introspection_c__identifier;
  }
  return &marvin_msgs__msg__RobotInfo__rosidl_typesupport_introspection_c__RobotInfo_message_type_support_handle;
}
#ifdef __cplusplus
}
#endif
