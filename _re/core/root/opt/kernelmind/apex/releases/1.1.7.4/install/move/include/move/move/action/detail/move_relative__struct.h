// generated from rosidl_generator_c/resource/idl__struct.h.em
// with input from move:action/MoveRelative.idl
// generated code does not contain a copyright notice

#ifndef MOVE__ACTION__DETAIL__MOVE_RELATIVE__STRUCT_H_
#define MOVE__ACTION__DETAIL__MOVE_RELATIVE__STRUCT_H_

#ifdef __cplusplus
extern "C"
{
#endif

#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>


// Constants defined in the message

// Include directives for member types
// Member 'relative_pose'
#include "geometry_msgs/msg/detail/pose__struct.h"

/// Struct defined in action/MoveRelative in the package move.
typedef struct move__action__MoveRelative_Goal
{
  geometry_msgs__msg__Pose relative_pose;
} move__action__MoveRelative_Goal;

// Struct for a sequence of move__action__MoveRelative_Goal.
typedef struct move__action__MoveRelative_Goal__Sequence
{
  move__action__MoveRelative_Goal * data;
  /// The number of valid items in data
  size_t size;
  /// The number of allocated items in data
  size_t capacity;
} move__action__MoveRelative_Goal__Sequence;


// Constants defined in the message

// Include directives for member types
// Member 'error_msg'
#include "rosidl_runtime_c/string.h"

/// Struct defined in action/MoveRelative in the package move.
typedef struct move__action__MoveRelative_Result
{
  uint32_t error_code;
  rosidl_runtime_c__String error_msg;
} move__action__MoveRelative_Result;

// Struct for a sequence of move__action__MoveRelative_Result.
typedef struct move__action__MoveRelative_Result__Sequence
{
  move__action__MoveRelative_Result * data;
  /// The number of valid items in data
  size_t size;
  /// The number of allocated items in data
  size_t capacity;
} move__action__MoveRelative_Result__Sequence;


// Constants defined in the message

/// Struct defined in action/MoveRelative in the package move.
typedef struct move__action__MoveRelative_Feedback
{
  double progress;
} move__action__MoveRelative_Feedback;

// Struct for a sequence of move__action__MoveRelative_Feedback.
typedef struct move__action__MoveRelative_Feedback__Sequence
{
  move__action__MoveRelative_Feedback * data;
  /// The number of valid items in data
  size_t size;
  /// The number of allocated items in data
  size_t capacity;
} move__action__MoveRelative_Feedback__Sequence;


// Constants defined in the message

// Include directives for member types
// Member 'goal_id'
#include "unique_identifier_msgs/msg/detail/uuid__struct.h"
// Member 'goal'
#include "move/action/detail/move_relative__struct.h"

/// Struct defined in action/MoveRelative in the package move.
typedef struct move__action__MoveRelative_SendGoal_Request
{
  unique_identifier_msgs__msg__UUID goal_id;
  move__action__MoveRelative_Goal goal;
} move__action__MoveRelative_SendGoal_Request;

// Struct for a sequence of move__action__MoveRelative_SendGoal_Request.
typedef struct move__action__MoveRelative_SendGoal_Request__Sequence
{
  move__action__MoveRelative_SendGoal_Request * data;
  /// The number of valid items in data
  size_t size;
  /// The number of allocated items in data
  size_t capacity;
} move__action__MoveRelative_SendGoal_Request__Sequence;


// Constants defined in the message

// Include directives for member types
// Member 'stamp'
#include "builtin_interfaces/msg/detail/time__struct.h"

/// Struct defined in action/MoveRelative in the package move.
typedef struct move__action__MoveRelative_SendGoal_Response
{
  bool accepted;
  builtin_interfaces__msg__Time stamp;
} move__action__MoveRelative_SendGoal_Response;

// Struct for a sequence of move__action__MoveRelative_SendGoal_Response.
typedef struct move__action__MoveRelative_SendGoal_Response__Sequence
{
  move__action__MoveRelative_SendGoal_Response * data;
  /// The number of valid items in data
  size_t size;
  /// The number of allocated items in data
  size_t capacity;
} move__action__MoveRelative_SendGoal_Response__Sequence;


// Constants defined in the message

// Include directives for member types
// Member 'goal_id'
// already included above
// #include "unique_identifier_msgs/msg/detail/uuid__struct.h"

/// Struct defined in action/MoveRelative in the package move.
typedef struct move__action__MoveRelative_GetResult_Request
{
  unique_identifier_msgs__msg__UUID goal_id;
} move__action__MoveRelative_GetResult_Request;

// Struct for a sequence of move__action__MoveRelative_GetResult_Request.
typedef struct move__action__MoveRelative_GetResult_Request__Sequence
{
  move__action__MoveRelative_GetResult_Request * data;
  /// The number of valid items in data
  size_t size;
  /// The number of allocated items in data
  size_t capacity;
} move__action__MoveRelative_GetResult_Request__Sequence;


// Constants defined in the message

// Include directives for member types
// Member 'result'
// already included above
// #include "move/action/detail/move_relative__struct.h"

/// Struct defined in action/MoveRelative in the package move.
typedef struct move__action__MoveRelative_GetResult_Response
{
  int8_t status;
  move__action__MoveRelative_Result result;
} move__action__MoveRelative_GetResult_Response;

// Struct for a sequence of move__action__MoveRelative_GetResult_Response.
typedef struct move__action__MoveRelative_GetResult_Response__Sequence
{
  move__action__MoveRelative_GetResult_Response * data;
  /// The number of valid items in data
  size_t size;
  /// The number of allocated items in data
  size_t capacity;
} move__action__MoveRelative_GetResult_Response__Sequence;


// Constants defined in the message

// Include directives for member types
// Member 'goal_id'
// already included above
// #include "unique_identifier_msgs/msg/detail/uuid__struct.h"
// Member 'feedback'
// already included above
// #include "move/action/detail/move_relative__struct.h"

/// Struct defined in action/MoveRelative in the package move.
typedef struct move__action__MoveRelative_FeedbackMessage
{
  unique_identifier_msgs__msg__UUID goal_id;
  move__action__MoveRelative_Feedback feedback;
} move__action__MoveRelative_FeedbackMessage;

// Struct for a sequence of move__action__MoveRelative_FeedbackMessage.
typedef struct move__action__MoveRelative_FeedbackMessage__Sequence
{
  move__action__MoveRelative_FeedbackMessage * data;
  /// The number of valid items in data
  size_t size;
  /// The number of allocated items in data
  size_t capacity;
} move__action__MoveRelative_FeedbackMessage__Sequence;

#ifdef __cplusplus
}
#endif

#endif  // MOVE__ACTION__DETAIL__MOVE_RELATIVE__STRUCT_H_
