// generated from rosidl_generator_c/resource/idl__struct.h.em
// with input from marvin_msgs:msg/JointcmdHead.idl
// generated code does not contain a copyright notice

#ifndef MARVIN_MSGS__MSG__DETAIL__JOINTCMD_HEAD__STRUCT_H_
#define MARVIN_MSGS__MSG__DETAIL__JOINTCMD_HEAD__STRUCT_H_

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

/// Struct defined in msg/JointcmdHead in the package marvin_msgs.
typedef struct marvin_msgs__msg__JointcmdHead
{
  std_msgs__msg__Header header;
  double positions[3];
} marvin_msgs__msg__JointcmdHead;

// Struct for a sequence of marvin_msgs__msg__JointcmdHead.
typedef struct marvin_msgs__msg__JointcmdHead__Sequence
{
  marvin_msgs__msg__JointcmdHead * data;
  /// The number of valid items in data
  size_t size;
  /// The number of allocated items in data
  size_t capacity;
} marvin_msgs__msg__JointcmdHead__Sequence;

#ifdef __cplusplus
}
#endif

#endif  // MARVIN_MSGS__MSG__DETAIL__JOINTCMD_HEAD__STRUCT_H_
