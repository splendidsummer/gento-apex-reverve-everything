// generated from rosidl_generator_c/resource/idl__struct.h.em
// with input from marvin_msgs:msg/VrController.idl
// generated code does not contain a copyright notice

#ifndef MARVIN_MSGS__MSG__DETAIL__VR_CONTROLLER__STRUCT_H_
#define MARVIN_MSGS__MSG__DETAIL__VR_CONTROLLER__STRUCT_H_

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
// Member 'left_hand_pose'
// Member 'right_hand_pose'
#include "geometry_msgs/msg/detail/pose__struct.h"
// Member 'left_con_axes'
// Member 'left_con_buttons'
// Member 'right_con_axes'
// Member 'right_con_buttons'
#include "rosidl_runtime_c/primitives_sequence.h"

/// Struct defined in msg/VrController in the package marvin_msgs.
typedef struct marvin_msgs__msg__VrController
{
  std_msgs__msg__Header header;
  geometry_msgs__msg__Pose left_hand_pose;
  geometry_msgs__msg__Pose right_hand_pose;
  /// trigger,joy_x,joy_y
  rosidl_runtime_c__float__Sequence left_con_axes;
  /// sqz,A,B
  rosidl_runtime_c__int32__Sequence left_con_buttons;
  /// trigger,joy_x,joy_y
  rosidl_runtime_c__float__Sequence right_con_axes;
  /// sqz,A,B
  rosidl_runtime_c__int32__Sequence right_con_buttons;
} marvin_msgs__msg__VrController;

// Struct for a sequence of marvin_msgs__msg__VrController.
typedef struct marvin_msgs__msg__VrController__Sequence
{
  marvin_msgs__msg__VrController * data;
  /// The number of valid items in data
  size_t size;
  /// The number of allocated items in data
  size_t capacity;
} marvin_msgs__msg__VrController__Sequence;

#ifdef __cplusplus
}
#endif

#endif  // MARVIN_MSGS__MSG__DETAIL__VR_CONTROLLER__STRUCT_H_
