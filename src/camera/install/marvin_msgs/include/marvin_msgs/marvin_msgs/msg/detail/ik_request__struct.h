// generated from rosidl_generator_c/resource/idl__struct.h.em
// with input from marvin_msgs:msg/IKRequest.idl
// generated code does not contain a copyright notice

#ifndef MARVIN_MSGS__MSG__DETAIL__IK_REQUEST__STRUCT_H_
#define MARVIN_MSGS__MSG__DETAIL__IK_REQUEST__STRUCT_H_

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
// Member 'left_elbow_pose'
// Member 'right_elbow_pose'
// Member 'torso_pose'
// Member 'head_pose'
// Member 'pelvis_pose'
// Member 'left_foot_pose'
// Member 'right_foot_pose'
// Member 'left_knee_pose'
// Member 'right_knee_pose'
#include "geometry_msgs/msg/detail/pose__struct.h"
// Member 'joint_state'
#include "sensor_msgs/msg/detail/joint_state__struct.h"

/// Struct defined in msg/IKRequest in the package marvin_msgs.
typedef struct marvin_msgs__msg__IKRequest
{
  std_msgs__msg__Header header;
  geometry_msgs__msg__Pose left_hand_pose;
  geometry_msgs__msg__Pose right_hand_pose;
  geometry_msgs__msg__Pose left_elbow_pose;
  geometry_msgs__msg__Pose right_elbow_pose;
  geometry_msgs__msg__Pose torso_pose;
  geometry_msgs__msg__Pose head_pose;
  geometry_msgs__msg__Pose pelvis_pose;
  geometry_msgs__msg__Pose left_foot_pose;
  geometry_msgs__msg__Pose right_foot_pose;
  geometry_msgs__msg__Pose left_knee_pose;
  geometry_msgs__msg__Pose right_knee_pose;
  bool available[11];
  sensor_msgs__msg__JointState joint_state;
} marvin_msgs__msg__IKRequest;

// Struct for a sequence of marvin_msgs__msg__IKRequest.
typedef struct marvin_msgs__msg__IKRequest__Sequence
{
  marvin_msgs__msg__IKRequest * data;
  /// The number of valid items in data
  size_t size;
  /// The number of allocated items in data
  size_t capacity;
} marvin_msgs__msg__IKRequest__Sequence;

#ifdef __cplusplus
}
#endif

#endif  // MARVIN_MSGS__MSG__DETAIL__IK_REQUEST__STRUCT_H_
