// generated from rosidl_generator_c/resource/idl__struct.h.em
// with input from marvin_msgs:msg/IKResult.idl
// generated code does not contain a copyright notice

#ifndef MARVIN_MSGS__MSG__DETAIL__IK_RESULT__STRUCT_H_
#define MARVIN_MSGS__MSG__DETAIL__IK_RESULT__STRUCT_H_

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
// Member 'joint_state'
#include "sensor_msgs/msg/detail/joint_state__struct.h"

/// Struct defined in msg/IKResult in the package marvin_msgs.
typedef struct marvin_msgs__msg__IKResult
{
  std_msgs__msg__Header header;
  bool available[11];
  sensor_msgs__msg__JointState joint_state;
} marvin_msgs__msg__IKResult;

// Struct for a sequence of marvin_msgs__msg__IKResult.
typedef struct marvin_msgs__msg__IKResult__Sequence
{
  marvin_msgs__msg__IKResult * data;
  /// The number of valid items in data
  size_t size;
  /// The number of allocated items in data
  size_t capacity;
} marvin_msgs__msg__IKResult__Sequence;

#ifdef __cplusplus
}
#endif

#endif  // MARVIN_MSGS__MSG__DETAIL__IK_RESULT__STRUCT_H_
