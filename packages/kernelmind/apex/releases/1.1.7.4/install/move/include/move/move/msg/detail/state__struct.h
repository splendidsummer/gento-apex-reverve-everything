// generated from rosidl_generator_c/resource/idl__struct.h.em
// with input from move:msg/State.idl
// generated code does not contain a copyright notice

#ifndef MOVE__MSG__DETAIL__STATE__STRUCT_H_
#define MOVE__MSG__DETAIL__STATE__STRUCT_H_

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
// Member 'speed'
#include "geometry_msgs/msg/detail/twist__struct.h"
// Member 'odometry'
#include "geometry_msgs/msg/detail/pose__struct.h"
// Member 'avoid_points'
#include "geometry_msgs/msg/detail/point__struct.h"

/// Struct defined in msg/State in the package move.
typedef struct move__msg__State
{
  std_msgs__msg__Header header;
  geometry_msgs__msg__Twist speed;
  geometry_msgs__msg__Pose odometry;
  bool is_soft_auto;
  bool is_hard_auto;
  bool is_joystick_on;
  bool is_handle_on;
  bool is_parking_mode;
  bool is_avoid;
  geometry_msgs__msg__Point__Sequence avoid_points;
} move__msg__State;

// Struct for a sequence of move__msg__State.
typedef struct move__msg__State__Sequence
{
  move__msg__State * data;
  /// The number of valid items in data
  size_t size;
  /// The number of allocated items in data
  size_t capacity;
} move__msg__State__Sequence;

#ifdef __cplusplus
}
#endif

#endif  // MOVE__MSG__DETAIL__STATE__STRUCT_H_
