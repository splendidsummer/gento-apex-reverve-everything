// generated from rosidl_generator_c/resource/idl__struct.h.em
// with input from marvin_msgs:srv/JsonCommand.idl
// generated code does not contain a copyright notice

#ifndef MARVIN_MSGS__SRV__DETAIL__JSON_COMMAND__STRUCT_H_
#define MARVIN_MSGS__SRV__DETAIL__JSON_COMMAND__STRUCT_H_

#ifdef __cplusplus
extern "C"
{
#endif

#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>


// Constants defined in the message

// Include directives for member types
// Member 'command_json'
#include "rosidl_runtime_c/string.h"

/// Struct defined in srv/JsonCommand in the package marvin_msgs.
typedef struct marvin_msgs__srv__JsonCommand_Request
{
  rosidl_runtime_c__String command_json;
} marvin_msgs__srv__JsonCommand_Request;

// Struct for a sequence of marvin_msgs__srv__JsonCommand_Request.
typedef struct marvin_msgs__srv__JsonCommand_Request__Sequence
{
  marvin_msgs__srv__JsonCommand_Request * data;
  /// The number of valid items in data
  size_t size;
  /// The number of allocated items in data
  size_t capacity;
} marvin_msgs__srv__JsonCommand_Request__Sequence;


// Constants defined in the message

// Include directives for member types
// Member 'message'
// Member 'result_json'
// already included above
// #include "rosidl_runtime_c/string.h"

/// Struct defined in srv/JsonCommand in the package marvin_msgs.
typedef struct marvin_msgs__srv__JsonCommand_Response
{
  bool success;
  rosidl_runtime_c__String message;
  rosidl_runtime_c__String result_json;
} marvin_msgs__srv__JsonCommand_Response;

// Struct for a sequence of marvin_msgs__srv__JsonCommand_Response.
typedef struct marvin_msgs__srv__JsonCommand_Response__Sequence
{
  marvin_msgs__srv__JsonCommand_Response * data;
  /// The number of valid items in data
  size_t size;
  /// The number of allocated items in data
  size_t capacity;
} marvin_msgs__srv__JsonCommand_Response__Sequence;

#ifdef __cplusplus
}
#endif

#endif  // MARVIN_MSGS__SRV__DETAIL__JSON_COMMAND__STRUCT_H_
