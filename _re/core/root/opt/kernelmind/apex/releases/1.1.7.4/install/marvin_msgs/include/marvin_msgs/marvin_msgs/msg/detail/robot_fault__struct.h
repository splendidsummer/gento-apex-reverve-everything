// generated from rosidl_generator_c/resource/idl__struct.h.em
// with input from marvin_msgs:msg/RobotFault.idl
// generated code does not contain a copyright notice

#ifndef MARVIN_MSGS__MSG__DETAIL__ROBOT_FAULT__STRUCT_H_
#define MARVIN_MSGS__MSG__DETAIL__ROBOT_FAULT__STRUCT_H_

#ifdef __cplusplus
extern "C"
{
#endif

#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>


// Constants defined in the message

// Include directives for member types
// Member 'component'
#include "rosidl_runtime_c/string.h"
// Member 'servo_error_codes'
#include "rosidl_runtime_c/primitives_sequence.h"

/// Struct defined in msg/RobotFault in the package marvin_msgs.
typedef struct marvin_msgs__msg__RobotFault
{
  rosidl_runtime_c__String component;
  uint16_t current_state;
  uint16_t commanded_state;
  uint32_t state_error_code;
  rosidl_runtime_c__uint32__Sequence servo_error_codes;
  bool has_fault;
} marvin_msgs__msg__RobotFault;

// Struct for a sequence of marvin_msgs__msg__RobotFault.
typedef struct marvin_msgs__msg__RobotFault__Sequence
{
  marvin_msgs__msg__RobotFault * data;
  /// The number of valid items in data
  size_t size;
  /// The number of allocated items in data
  size_t capacity;
} marvin_msgs__msg__RobotFault__Sequence;

#ifdef __cplusplus
}
#endif

#endif  // MARVIN_MSGS__MSG__DETAIL__ROBOT_FAULT__STRUCT_H_
