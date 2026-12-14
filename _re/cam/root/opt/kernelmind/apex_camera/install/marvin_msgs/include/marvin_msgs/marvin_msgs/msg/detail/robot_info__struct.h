// generated from rosidl_generator_c/resource/idl__struct.h.em
// with input from marvin_msgs:msg/RobotInfo.idl
// generated code does not contain a copyright notice

#ifndef MARVIN_MSGS__MSG__DETAIL__ROBOT_INFO__STRUCT_H_
#define MARVIN_MSGS__MSG__DETAIL__ROBOT_INFO__STRUCT_H_

#ifdef __cplusplus
extern "C"
{
#endif

#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>


// Constants defined in the message

// Include directives for member types
// Member 'header'
#include "std_msgs/msg/detail/header__struct.h"
// Member 'robot_type'
// Member 'controller_version_text'
#include "rosidl_runtime_c/string.h"

/// Struct defined in msg/RobotInfo in the package marvin_msgs.
typedef struct marvin_msgs__msg__RobotInfo
{
  std_msgs__msg__Header header;
  rosidl_runtime_c__String robot_type;
  int32_t controller_version;
  rosidl_runtime_c__String controller_version_text;
} marvin_msgs__msg__RobotInfo;

// Struct for a sequence of marvin_msgs__msg__RobotInfo.
typedef struct marvin_msgs__msg__RobotInfo__Sequence
{
  marvin_msgs__msg__RobotInfo * data;
  /// The number of valid items in data
  size_t size;
  /// The number of allocated items in data
  size_t capacity;
} marvin_msgs__msg__RobotInfo__Sequence;

#ifdef __cplusplus
}
#endif

#endif  // MARVIN_MSGS__MSG__DETAIL__ROBOT_INFO__STRUCT_H_
