// generated from rosidl_generator_c/resource/idl__functions.h.em
// with input from wujihand_msgs:msg/HandDiagnostics.idl
// generated code does not contain a copyright notice

#ifndef WUJIHAND_MSGS__MSG__DETAIL__HAND_DIAGNOSTICS__FUNCTIONS_H_
#define WUJIHAND_MSGS__MSG__DETAIL__HAND_DIAGNOSTICS__FUNCTIONS_H_

#ifdef __cplusplus
extern "C"
{
#endif

#include <stdbool.h>
#include <stdlib.h>

#include "rosidl_runtime_c/visibility_control.h"
#include "wujihand_msgs/msg/rosidl_generator_c__visibility_control.h"

#include "wujihand_msgs/msg/detail/hand_diagnostics__struct.h"

/// Initialize msg/HandDiagnostics message.
/**
 * If the init function is called twice for the same message without
 * calling fini inbetween previously allocated memory will be leaked.
 * \param[in,out] msg The previously allocated message pointer.
 * Fields without a default value will not be initialized by this function.
 * You might want to call memset(msg, 0, sizeof(
 * wujihand_msgs__msg__HandDiagnostics
 * )) before or use
 * wujihand_msgs__msg__HandDiagnostics__create()
 * to allocate and initialize the message.
 * \return true if initialization was successful, otherwise false
 */
ROSIDL_GENERATOR_C_PUBLIC_wujihand_msgs
bool
wujihand_msgs__msg__HandDiagnostics__init(wujihand_msgs__msg__HandDiagnostics * msg);

/// Finalize msg/HandDiagnostics message.
/**
 * \param[in,out] msg The allocated message pointer.
 */
ROSIDL_GENERATOR_C_PUBLIC_wujihand_msgs
void
wujihand_msgs__msg__HandDiagnostics__fini(wujihand_msgs__msg__HandDiagnostics * msg);

/// Create msg/HandDiagnostics message.
/**
 * It allocates the memory for the message, sets the memory to zero, and
 * calls
 * wujihand_msgs__msg__HandDiagnostics__init().
 * \return The pointer to the initialized message if successful,
 * otherwise NULL
 */
ROSIDL_GENERATOR_C_PUBLIC_wujihand_msgs
wujihand_msgs__msg__HandDiagnostics *
wujihand_msgs__msg__HandDiagnostics__create();

/// Destroy msg/HandDiagnostics message.
/**
 * It calls
 * wujihand_msgs__msg__HandDiagnostics__fini()
 * and frees the memory of the message.
 * \param[in,out] msg The allocated message pointer.
 */
ROSIDL_GENERATOR_C_PUBLIC_wujihand_msgs
void
wujihand_msgs__msg__HandDiagnostics__destroy(wujihand_msgs__msg__HandDiagnostics * msg);

/// Check for msg/HandDiagnostics message equality.
/**
 * \param[in] lhs The message on the left hand size of the equality operator.
 * \param[in] rhs The message on the right hand size of the equality operator.
 * \return true if messages are equal, otherwise false.
 */
ROSIDL_GENERATOR_C_PUBLIC_wujihand_msgs
bool
wujihand_msgs__msg__HandDiagnostics__are_equal(const wujihand_msgs__msg__HandDiagnostics * lhs, const wujihand_msgs__msg__HandDiagnostics * rhs);

/// Copy a msg/HandDiagnostics message.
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
ROSIDL_GENERATOR_C_PUBLIC_wujihand_msgs
bool
wujihand_msgs__msg__HandDiagnostics__copy(
  const wujihand_msgs__msg__HandDiagnostics * input,
  wujihand_msgs__msg__HandDiagnostics * output);

/// Initialize array of msg/HandDiagnostics messages.
/**
 * It allocates the memory for the number of elements and calls
 * wujihand_msgs__msg__HandDiagnostics__init()
 * for each element of the array.
 * \param[in,out] array The allocated array pointer.
 * \param[in] size The size / capacity of the array.
 * \return true if initialization was successful, otherwise false
 * If the array pointer is valid and the size is zero it is guaranteed
 # to return true.
 */
ROSIDL_GENERATOR_C_PUBLIC_wujihand_msgs
bool
wujihand_msgs__msg__HandDiagnostics__Sequence__init(wujihand_msgs__msg__HandDiagnostics__Sequence * array, size_t size);

/// Finalize array of msg/HandDiagnostics messages.
/**
 * It calls
 * wujihand_msgs__msg__HandDiagnostics__fini()
 * for each element of the array and frees the memory for the number of
 * elements.
 * \param[in,out] array The initialized array pointer.
 */
ROSIDL_GENERATOR_C_PUBLIC_wujihand_msgs
void
wujihand_msgs__msg__HandDiagnostics__Sequence__fini(wujihand_msgs__msg__HandDiagnostics__Sequence * array);

/// Create array of msg/HandDiagnostics messages.
/**
 * It allocates the memory for the array and calls
 * wujihand_msgs__msg__HandDiagnostics__Sequence__init().
 * \param[in] size The size / capacity of the array.
 * \return The pointer to the initialized array if successful, otherwise NULL
 */
ROSIDL_GENERATOR_C_PUBLIC_wujihand_msgs
wujihand_msgs__msg__HandDiagnostics__Sequence *
wujihand_msgs__msg__HandDiagnostics__Sequence__create(size_t size);

/// Destroy array of msg/HandDiagnostics messages.
/**
 * It calls
 * wujihand_msgs__msg__HandDiagnostics__Sequence__fini()
 * on the array,
 * and frees the memory of the array.
 * \param[in,out] array The initialized array pointer.
 */
ROSIDL_GENERATOR_C_PUBLIC_wujihand_msgs
void
wujihand_msgs__msg__HandDiagnostics__Sequence__destroy(wujihand_msgs__msg__HandDiagnostics__Sequence * array);

/// Check for msg/HandDiagnostics message array equality.
/**
 * \param[in] lhs The message array on the left hand size of the equality operator.
 * \param[in] rhs The message array on the right hand size of the equality operator.
 * \return true if message arrays are equal in size and content, otherwise false.
 */
ROSIDL_GENERATOR_C_PUBLIC_wujihand_msgs
bool
wujihand_msgs__msg__HandDiagnostics__Sequence__are_equal(const wujihand_msgs__msg__HandDiagnostics__Sequence * lhs, const wujihand_msgs__msg__HandDiagnostics__Sequence * rhs);

/// Copy an array of msg/HandDiagnostics messages.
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
ROSIDL_GENERATOR_C_PUBLIC_wujihand_msgs
bool
wujihand_msgs__msg__HandDiagnostics__Sequence__copy(
  const wujihand_msgs__msg__HandDiagnostics__Sequence * input,
  wujihand_msgs__msg__HandDiagnostics__Sequence * output);

#ifdef __cplusplus
}
#endif

#endif  // WUJIHAND_MSGS__MSG__DETAIL__HAND_DIAGNOSTICS__FUNCTIONS_H_
