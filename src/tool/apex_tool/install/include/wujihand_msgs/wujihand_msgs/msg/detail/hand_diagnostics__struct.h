// generated from rosidl_generator_c/resource/idl__struct.h.em
// with input from wujihand_msgs:msg/HandDiagnostics.idl
// generated code does not contain a copyright notice

#ifndef WUJIHAND_MSGS__MSG__DETAIL__HAND_DIAGNOSTICS__STRUCT_H_
#define WUJIHAND_MSGS__MSG__DETAIL__HAND_DIAGNOSTICS__STRUCT_H_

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
// Member 'handedness'
#include "rosidl_runtime_c/string.h"

/// Struct defined in msg/HandDiagnostics in the package wujihand_msgs.
typedef struct wujihand_msgs__msg__HandDiagnostics
{
  std_msgs__msg__Header header;
  /// Hand identification
  /// "left" or "right"
  rosidl_runtime_c__String handedness;
  /// System status
  float system_temperature;
  float input_voltage;
  /// Joint diagnostics (20 joints: 5 fingers x 4 joints)
  /// Order: thumb(0-3), index(4-7), middle(8-11), ring(12-15), little(16-19)
  /// Each finger: mcp_abd, mcp_flex, pip, dip
  float joint_temperatures[20];
  uint32_t error_codes[20];
  /// Last successful enable request, NOT measured hardware state
  bool enabled[20];
  /// Current effort limit settings (A)
  float effort_limits[20];
} wujihand_msgs__msg__HandDiagnostics;

// Struct for a sequence of wujihand_msgs__msg__HandDiagnostics.
typedef struct wujihand_msgs__msg__HandDiagnostics__Sequence
{
  wujihand_msgs__msg__HandDiagnostics * data;
  /// The number of valid items in data
  size_t size;
  /// The number of allocated items in data
  size_t capacity;
} wujihand_msgs__msg__HandDiagnostics__Sequence;

#ifdef __cplusplus
}
#endif

#endif  // WUJIHAND_MSGS__MSG__DETAIL__HAND_DIAGNOSTICS__STRUCT_H_
