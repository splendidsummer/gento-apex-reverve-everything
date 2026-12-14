// generated from rosidl_generator_c/resource/idl__functions.h.em
// with input from marvin_msgs:msg/RobotFault.idl
// generated code does not contain a copyright notice

#ifndef MARVIN_MSGS__MSG__DETAIL__ROBOT_FAULT__FUNCTIONS_H_
#define MARVIN_MSGS__MSG__DETAIL__ROBOT_FAULT__FUNCTIONS_H_

#ifdef __cplusplus
extern "C"
{
#endif

#include <stdbool.h>
#include <stdlib.h>

#include "rosidl_runtime_c/visibility_control.h"
#include "marvin_msgs/msg/rosidl_generator_c__visibility_control.h"

#include "marvin_msgs/msg/detail/robot_fault__struct.h"

/// Initialize msg/RobotFault message.
/**
 * If the init function is called twice for the same message without
 * calling fini inbetween previously allocated memory will be leaked.
 * \param[in,out] msg The previously allocated message pointer.
 * Fields without a default value will not be initialized by this function.
 * You might want to call memset(msg, 0, sizeof(
 * marvin_msgs__msg__RobotFault
 * )) before or use
 * marvin_msgs__msg__RobotFault__create()
 * to allocate and initialize the message.
 * \return true if initialization was successful, otherwise false
 */
ROSIDL_GENERATOR_C_PUBLIC_marvin_msgs
bool
marvin_msgs__msg__RobotFault__init(marvin_msgs__msg__RobotFault * msg);

/// Finalize msg/RobotFault message.
/**
 * \param[in,out] msg The allocated message pointer.
 */
ROSIDL_GENERATOR_C_PUBLIC_marvin_msgs
void
marvin_msgs__msg__RobotFault__fini(marvin_msgs__msg__RobotFault * msg);

/// Create msg/RobotFault message.
/**
 * It allocates the memory for the message, sets the memory to zero, and
 * calls
 * marvin_msgs__msg__RobotFault__init().
 * \return The pointer to the initialized message if successful,
 * otherwise NULL
 */
ROSIDL_GENERATOR_C_PUBLIC_marvin_msgs
marvin_msgs__msg__RobotFault *
marvin_msgs__msg__RobotFault__create();

/// Destroy msg/RobotFault message.
/**
 * It calls
 * marvin_msgs__msg__RobotFault__fini()
 * and frees the memory of the message.
 * \param[in,out] msg The allocated message pointer.
 */
ROSIDL_GENERATOR_C_PUBLIC_marvin_msgs
void
marvin_msgs__msg__RobotFault__destroy(marvin_msgs__msg__RobotFault * msg);

/// Check for msg/RobotFault message equality.
/**
 * \param[in] lhs The message on the left hand size of the equality operator.
 * \param[in] rhs The message on the right hand size of the equality operator.
 * \return true if messages are equal, otherwise false.
 */
ROSIDL_GENERATOR_C_PUBLIC_marvin_msgs
bool
marvin_msgs__msg__RobotFault__are_equal(const marvin_msgs__msg__RobotFault * lhs, const marvin_msgs__msg__RobotFault * rhs);

/// Copy a msg/RobotFault message.
/**
 * This functions performs a deep copy, as opposed to the shallow copy that
 * plain assignment yields.
 *
 * \param[in] input The source message pointer.
 * \param[out] output The target message pointer, which must
 *   have been initialized before calling this function.
 * \return true if successful, or false if either pointer is null
 *   or memory allocation fails.
 */
ROSIDL_GENERATOR_C_PUBLIC_marvin_msgs
bool
marvin_msgs__msg__RobotFault__copy(
  const marvin_msgs__msg__RobotFault * input,
  marvin_msgs__msg__RobotFault * output);

/// Initialize array of msg/RobotFault messages.
/**
 * It allocates the memory for the number of elements and calls
 * marvin_msgs__msg__RobotFault__init()
 * for each element of the array.
 * \param[in,out] array The allocated array pointer.
 * \param[in] size The size / capacity of the array.
 * \return true if initialization was successful, otherwise false
 * If the array pointer is valid and the size is zero it is guaranteed
 # to return true.
 */
ROSIDL_GENERATOR_C_PUBLIC_marvin_msgs
bool
marvin_msgs__msg__RobotFault__Sequence__init(marvin_msgs__msg__RobotFault__Sequence * array, size_t size);

/// Finalize array of msg/RobotFault messages.
/**
 * It calls
 * marvin_msgs__msg__RobotFault__fini()
 * for each element of the array and frees the memory for the number of
 * elements.
 * \param[in,out] array The initialized array pointer.
 */
ROSIDL_GENERATOR_C_PUBLIC_marvin_msgs
void
marvin_msgs__msg__RobotFault__Sequence__fini(marvin_msgs__msg__RobotFault__Sequence * array);

/// Create array of msg/RobotFault messages.
/**
 * It allocates the memory for the array and calls
 * marvin_msgs__msg__RobotFault__Sequence__init().
 * \param[in] size The size / capacity of the array.
 * \return The pointer to the initialized array if successful, otherwise NULL
 */
ROSIDL_GENERATOR_C_PUBLIC_marvin_msgs
marvin_msgs__msg__RobotFault__Sequence *
marvin_msgs__msg__RobotFault__Sequence__create(size_t size);

/// Destroy array of msg/RobotFault messages.
/**
 * It calls
 * marvin_msgs__msg__RobotFault__Sequence__fini()
 * on the array,
 * and frees the memory of the array.
 * \param[in,out] array The initialized array pointer.
 */
ROSIDL_GENERATOR_C_PUBLIC_marvin_msgs
void
marvin_msgs__msg__RobotFault__Sequence__destroy(marvin_msgs__msg__RobotFault__Sequence * array);

/// Check for msg/RobotFault message array equality.
/**
 * \param[in] lhs The message array on the left hand size of the equality operator.
 * \param[in] rhs The message array on the right hand size of the equality operator.
 * \return true if message arrays are equal in size and content, otherwise false.
 */
ROSIDL_GENERATOR_C_PUBLIC_marvin_msgs
bool
marvin_msgs__msg__RobotFault__Sequence__are_equal(const marvin_msgs__msg__RobotFault__Sequence * lhs, const marvin_msgs__msg__RobotFault__Sequence * rhs);

/// Copy an array of msg/RobotFault messages.
/**
 * This functions performs a deep copy, as opposed to the shallow copy that
 * plain assignment yields.
 *
 * \param[in] input The source array pointer.
 * \param[out] output The target array pointer, which must
 *   have been initialized before calling this function.
 * \return true if successful, or false if either pointer
 *   is null or memory allocation fails.
 */
ROSIDL_GENERATOR_C_PUBLIC_marvin_msgs
bool
marvin_msgs__msg__RobotFault__Sequence__copy(
  const marvin_msgs__msg__RobotFault__Sequence * input,
  marvin_msgs__msg__RobotFault__Sequence * output);

#ifdef __cplusplus
}
#endif

#endif  // MARVIN_MSGS__MSG__DETAIL__ROBOT_FAULT__FUNCTIONS_H_
