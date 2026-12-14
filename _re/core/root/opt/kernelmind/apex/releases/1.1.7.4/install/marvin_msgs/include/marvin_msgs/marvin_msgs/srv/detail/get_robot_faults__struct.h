// generated from rosidl_generator_c/resource/idl__struct.h.em
// with input from marvin_msgs:srv/GetRobotFaults.idl
// generated code does not contain a copyright notice

#ifndef MARVIN_MSGS__SRV__DETAIL__GET_ROBOT_FAULTS__STRUCT_H_
#define MARVIN_MSGS__SRV__DETAIL__GET_ROBOT_FAULTS__STRUCT_H_

#ifdef __cplusplus
extern "C"
{
#endif

#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>


// Constants defined in the message

/// Struct defined in srv/GetRobotFaults in the package marvin_msgs.
typedef struct marvin_msgs__srv__GetRobotFaults_Request
{
  uint8_t structure_needs_at_least_one_member;
} marvin_msgs__srv__GetRobotFaults_Request;

// Struct for a sequence of marvin_msgs__srv__GetRobotFaults_Request.
typedef struct marvin_msgs__srv__GetRobotFaults_Request__Sequence
{
  marvin_msgs__srv__GetRobotFaults_Request * data;
  /// The number of valid items in data
  size_t size;
  /// The number of allocated items in data
  size_t capacity;
} marvin_msgs__srv__GetRobotFaults_Request__Sequence;


// Constants defined in the message

// Include directives for member types
// Member 'message'
#include "rosidl_runtime_c/string.h"
// Member 'faults'
#include "marvin_msgs/msg/detail/robot_fault__struct.h"

/// Struct defined in srv/GetRobotFaults in the package marvin_msgs.
typedef struct marvin_msgs__srv__GetRobotFaults_Response
{
  bool success;
  int64_t error_code;
  rosidl_runtime_c__String message;
  marvin_msgs__msg__RobotFault__Sequence faults;
} marvin_msgs__srv__GetRobotFaults_Response;

// Struct for a sequence of marvin_msgs__srv__GetRobotFaults_Response.
typedef struct marvin_msgs__srv__GetRobotFaults_Response__Sequence
{
  marvin_msgs__srv__GetRobotFaults_Response * data;
  /// The number of valid items in data
  size_t size;
  /// The number of allocated items in data
  size_t capacity;
} marvin_msgs__srv__GetRobotFaults_Response__Sequence;

#ifdef __cplusplus
}
#endif

#endif  // MARVIN_MSGS__SRV__DETAIL__GET_ROBOT_FAULTS__STRUCT_H_
