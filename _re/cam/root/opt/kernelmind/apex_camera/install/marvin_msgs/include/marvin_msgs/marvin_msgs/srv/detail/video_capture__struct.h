// generated from rosidl_generator_c/resource/idl__struct.h.em
// with input from marvin_msgs:srv/VideoCapture.idl
// generated code does not contain a copyright notice

#ifndef MARVIN_MSGS__SRV__DETAIL__VIDEO_CAPTURE__STRUCT_H_
#define MARVIN_MSGS__SRV__DETAIL__VIDEO_CAPTURE__STRUCT_H_

#ifdef __cplusplus
extern "C"
{
#endif

#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>


// Constants defined in the message

// Include directives for member types
// Member 'save_dir'
#include "rosidl_runtime_c/string.h"

/// Struct defined in srv/VideoCapture in the package marvin_msgs.
typedef struct marvin_msgs__srv__VideoCapture_Request
{
  bool start_stop;
  rosidl_runtime_c__String save_dir;
} marvin_msgs__srv__VideoCapture_Request;

// Struct for a sequence of marvin_msgs__srv__VideoCapture_Request.
typedef struct marvin_msgs__srv__VideoCapture_Request__Sequence
{
  marvin_msgs__srv__VideoCapture_Request * data;
  /// The number of valid items in data
  size_t size;
  /// The number of allocated items in data
  size_t capacity;
} marvin_msgs__srv__VideoCapture_Request__Sequence;


// Constants defined in the message

// Include directives for member types
// Member 'message'
// already included above
// #include "rosidl_runtime_c/string.h"

/// Struct defined in srv/VideoCapture in the package marvin_msgs.
typedef struct marvin_msgs__srv__VideoCapture_Response
{
  bool success;
  rosidl_runtime_c__String message;
} marvin_msgs__srv__VideoCapture_Response;

// Struct for a sequence of marvin_msgs__srv__VideoCapture_Response.
typedef struct marvin_msgs__srv__VideoCapture_Response__Sequence
{
  marvin_msgs__srv__VideoCapture_Response * data;
  /// The number of valid items in data
  size_t size;
  /// The number of allocated items in data
  size_t capacity;
} marvin_msgs__srv__VideoCapture_Response__Sequence;

#ifdef __cplusplus
}
#endif

#endif  // MARVIN_MSGS__SRV__DETAIL__VIDEO_CAPTURE__STRUCT_H_
