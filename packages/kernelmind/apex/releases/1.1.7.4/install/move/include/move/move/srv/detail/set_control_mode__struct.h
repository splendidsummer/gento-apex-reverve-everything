// generated from rosidl_generator_c/resource/idl__struct.h.em
// with input from move:srv/SetControlMode.idl
// generated code does not contain a copyright notice

#ifndef MOVE__SRV__DETAIL__SET_CONTROL_MODE__STRUCT_H_
#define MOVE__SRV__DETAIL__SET_CONTROL_MODE__STRUCT_H_

#ifdef __cplusplus
extern "C"
{
#endif

#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>


// Constants defined in the message

/// Struct defined in srv/SetControlMode in the package move.
typedef struct move__srv__SetControlMode_Request
{
  uint8_t mode;
} move__srv__SetControlMode_Request;

// Struct for a sequence of move__srv__SetControlMode_Request.
typedef struct move__srv__SetControlMode_Request__Sequence
{
  move__srv__SetControlMode_Request * data;
  /// The number of valid items in data
  size_t size;
  /// The number of allocated items in data
  size_t capacity;
} move__srv__SetControlMode_Request__Sequence;


// Constants defined in the message

// Include directives for member types
// Member 'error_msg'
#include "rosidl_runtime_c/string.h"

/// Struct defined in srv/SetControlMode in the package move.
typedef struct move__srv__SetControlMode_Response
{
  uint32_t error_code;
  rosidl_runtime_c__String error_msg;
} move__srv__SetControlMode_Response;

// Struct for a sequence of move__srv__SetControlMode_Response.
typedef struct move__srv__SetControlMode_Response__Sequence
{
  move__srv__SetControlMode_Response * data;
  /// The number of valid items in data
  size_t size;
  /// The number of allocated items in data
  size_t capacity;
} move__srv__SetControlMode_Response__Sequence;

#ifdef __cplusplus
}
#endif

#endif  // MOVE__SRV__DETAIL__SET_CONTROL_MODE__STRUCT_H_
