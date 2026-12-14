// generated from rosidl_generator_c/resource/idl__functions.h.em
// with input from wujihand_msgs:srv/SetEnabled.idl
// generated code does not contain a copyright notice

#ifndef WUJIHAND_MSGS__SRV__DETAIL__SET_ENABLED__FUNCTIONS_H_
#define WUJIHAND_MSGS__SRV__DETAIL__SET_ENABLED__FUNCTIONS_H_

#ifdef __cplusplus
extern "C"
{
#endif

#include <stdbool.h>
#include <stdlib.h>

#include "rosidl_runtime_c/visibility_control.h"
#include "wujihand_msgs/msg/rosidl_generator_c__visibility_control.h"

#include "wujihand_msgs/srv/detail/set_enabled__struct.h"

/// Initialize srv/SetEnabled message.
/**
 * If the init function is called twice for the same message without
 * calling fini inbetween previously allocated memory will be leaked.
 * \param[in,out] msg The previously allocated message pointer.
 * Fields without a default value will not be initialized by this function.
 * You might want to call memset(msg, 0, sizeof(
 * wujihand_msgs__srv__SetEnabled_Request
 * )) before or use
 * wujihand_msgs__srv__SetEnabled_Request__create()
 * to allocate and initialize the message.
 * \return true if initialization was successful, otherwise false
 */
ROSIDL_GENERATOR_C_PUBLIC_wujihand_msgs
bool
wujihand_msgs__srv__SetEnabled_Request__init(wujihand_msgs__srv__SetEnabled_Request * msg);

/// Finalize srv/SetEnabled message.
/**
 * \param[in,out] msg The allocated message pointer.
 */
ROSIDL_GENERATOR_C_PUBLIC_wujihand_msgs
void
wujihand_msgs__srv__SetEnabled_Request__fini(wujihand_msgs__srv__SetEnabled_Request * msg);

/// Create srv/SetEnabled message.
/**
 * It allocates the memory for the message, sets the memory to zero, and
 * calls
 * wujihand_msgs__srv__SetEnabled_Request__init().
 * \return The pointer to the initialized message if successful,
 * otherwise NULL
 */
ROSIDL_GENERATOR_C_PUBLIC_wujihand_msgs
wujihand_msgs__srv__SetEnabled_Request *
wujihand_msgs__srv__SetEnabled_Request__create();

/// Destroy srv/SetEnabled message.
/**
 * It calls
 * wujihand_msgs__srv__SetEnabled_Request__fini()
 * and frees the memory of the message.
 * \param[in,out] msg The allocated message pointer.
 */
ROSIDL_GENERATOR_C_PUBLIC_wujihand_msgs
void
wujihand_msgs__srv__SetEnabled_Request__destroy(wujihand_msgs__srv__SetEnabled_Request * msg);

/// Check for srv/SetEnabled message equality.
/**
 * \param[in] lhs The message on the left hand size of the equality operator.
 * \param[in] rhs The message on the right hand size of the equality operator.
 * \return true if messages are equal, otherwise false.
 */
ROSIDL_GENERATOR_C_PUBLIC_wujihand_msgs
bool
wujihand_msgs__srv__SetEnabled_Request__are_equal(const wujihand_msgs__srv__SetEnabled_Request * lhs, const wujihand_msgs__srv__SetEnabled_Request * rhs);

/// Copy a srv/SetEnabled message.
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
wujihand_msgs__srv__SetEnabled_Request__copy(
  const wujihand_msgs__srv__SetEnabled_Request * input,
  wujihand_msgs__srv__SetEnabled_Request * output);

/// Initialize array of srv/SetEnabled messages.
/**
 * It allocates the memory for the number of elements and calls
 * wujihand_msgs__srv__SetEnabled_Request__init()
 * for each element of the array.
 * \param[in,out] array The allocated array pointer.
 * \param[in] size The size / capacity of the array.
 * \return true if initialization was successful, otherwise false
 * If the array pointer is valid and the size is zero it is guaranteed
 # to return true.
 */
ROSIDL_GENERATOR_C_PUBLIC_wujihand_msgs
bool
wujihand_msgs__srv__SetEnabled_Request__Sequence__init(wujihand_msgs__srv__SetEnabled_Request__Sequence * array, size_t size);

/// Finalize array of srv/SetEnabled messages.
/**
 * It calls
 * wujihand_msgs__srv__SetEnabled_Request__fini()
 * for each element of the array and frees the memory for the number of
 * elements.
 * \param[in,out] array The initialized array pointer.
 */
ROSIDL_GENERATOR_C_PUBLIC_wujihand_msgs
void
wujihand_msgs__srv__SetEnabled_Request__Sequence__fini(wujihand_msgs__srv__SetEnabled_Request__Sequence * array);

/// Create array of srv/SetEnabled messages.
/**
 * It allocates the memory for the array and calls
 * wujihand_msgs__srv__SetEnabled_Request__Sequence__init().
 * \param[in] size The size / capacity of the array.
 * \return The pointer to the initialized array if successful, otherwise NULL
 */
ROSIDL_GENERATOR_C_PUBLIC_wujihand_msgs
wujihand_msgs__srv__SetEnabled_Request__Sequence *
wujihand_msgs__srv__SetEnabled_Request__Sequence__create(size_t size);

/// Destroy array of srv/SetEnabled messages.
/**
 * It calls
 * wujihand_msgs__srv__SetEnabled_Request__Sequence__fini()
 * on the array,
 * and frees the memory of the array.
 * \param[in,out] array The initialized array pointer.
 */
ROSIDL_GENERATOR_C_PUBLIC_wujihand_msgs
void
wujihand_msgs__srv__SetEnabled_Request__Sequence__destroy(wujihand_msgs__srv__SetEnabled_Request__Sequence * array);

/// Check for srv/SetEnabled message array equality.
/**
 * \param[in] lhs The message array on the left hand size of the equality operator.
 * \param[in] rhs The message array on the right hand size of the equality operator.
 * \return true if message arrays are equal in size and content, otherwise false.
 */
ROSIDL_GENERATOR_C_PUBLIC_wujihand_msgs
bool
wujihand_msgs__srv__SetEnabled_Request__Sequence__are_equal(const wujihand_msgs__srv__SetEnabled_Request__Sequence * lhs, const wujihand_msgs__srv__SetEnabled_Request__Sequence * rhs);

/// Copy an array of srv/SetEnabled messages.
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
wujihand_msgs__srv__SetEnabled_Request__Sequence__copy(
  const wujihand_msgs__srv__SetEnabled_Request__Sequence * input,
  wujihand_msgs__srv__SetEnabled_Request__Sequence * output);

/// Initialize srv/SetEnabled message.
/**
 * If the init function is called twice for the same message without
 * calling fini inbetween previously allocated memory will be leaked.
 * \param[in,out] msg The previously allocated message pointer.
 * Fields without a default value will not be initialized by this function.
 * You might want to call memset(msg, 0, sizeof(
 * wujihand_msgs__srv__SetEnabled_Response
 * )) before or use
 * wujihand_msgs__srv__SetEnabled_Response__create()
 * to allocate and initialize the message.
 * \return true if initialization was successful, otherwise false
 */
ROSIDL_GENERATOR_C_PUBLIC_wujihand_msgs
bool
wujihand_msgs__srv__SetEnabled_Response__init(wujihand_msgs__srv__SetEnabled_Response * msg);

/// Finalize srv/SetEnabled message.
/**
 * \param[in,out] msg The allocated message pointer.
 */
ROSIDL_GENERATOR_C_PUBLIC_wujihand_msgs
void
wujihand_msgs__srv__SetEnabled_Response__fini(wujihand_msgs__srv__SetEnabled_Response * msg);

/// Create srv/SetEnabled message.
/**
 * It allocates the memory for the message, sets the memory to zero, and
 * calls
 * wujihand_msgs__srv__SetEnabled_Response__init().
 * \return The pointer to the initialized message if successful,
 * otherwise NULL
 */
ROSIDL_GENERATOR_C_PUBLIC_wujihand_msgs
wujihand_msgs__srv__SetEnabled_Response *
wujihand_msgs__srv__SetEnabled_Response__create();

/// Destroy srv/SetEnabled message.
/**
 * It calls
 * wujihand_msgs__srv__SetEnabled_Response__fini()
 * and frees the memory of the message.
 * \param[in,out] msg The allocated message pointer.
 */
ROSIDL_GENERATOR_C_PUBLIC_wujihand_msgs
void
wujihand_msgs__srv__SetEnabled_Response__destroy(wujihand_msgs__srv__SetEnabled_Response * msg);

/// Check for srv/SetEnabled message equality.
/**
 * \param[in] lhs The message on the left hand size of the equality operator.
 * \param[in] rhs The message on the right hand size of the equality operator.
 * \return true if messages are equal, otherwise false.
 */
ROSIDL_GENERATOR_C_PUBLIC_wujihand_msgs
bool
wujihand_msgs__srv__SetEnabled_Response__are_equal(const wujihand_msgs__srv__SetEnabled_Response * lhs, const wujihand_msgs__srv__SetEnabled_Response * rhs);

/// Copy a srv/SetEnabled message.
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
wujihand_msgs__srv__SetEnabled_Response__copy(
  const wujihand_msgs__srv__SetEnabled_Response * input,
  wujihand_msgs__srv__SetEnabled_Response * output);

/// Initialize array of srv/SetEnabled messages.
/**
 * It allocates the memory for the number of elements and calls
 * wujihand_msgs__srv__SetEnabled_Response__init()
 * for each element of the array.
 * \param[in,out] array The allocated array pointer.
 * \param[in] size The size / capacity of the array.
 * \return true if initialization was successful, otherwise false
 * If the array pointer is valid and the size is zero it is guaranteed
 # to return true.
 */
ROSIDL_GENERATOR_C_PUBLIC_wujihand_msgs
bool
wujihand_msgs__srv__SetEnabled_Response__Sequence__init(wujihand_msgs__srv__SetEnabled_Response__Sequence * array, size_t size);

/// Finalize array of srv/SetEnabled messages.
/**
 * It calls
 * wujihand_msgs__srv__SetEnabled_Response__fini()
 * for each element of the array and frees the memory for the number of
 * elements.
 * \param[in,out] array The initialized array pointer.
 */
ROSIDL_GENERATOR_C_PUBLIC_wujihand_msgs
void
wujihand_msgs__srv__SetEnabled_Response__Sequence__fini(wujihand_msgs__srv__SetEnabled_Response__Sequence * array);

/// Create array of srv/SetEnabled messages.
/**
 * It allocates the memory for the array and calls
 * wujihand_msgs__srv__SetEnabled_Response__Sequence__init().
 * \param[in] size The size / capacity of the array.
 * \return The pointer to the initialized array if successful, otherwise NULL
 */
ROSIDL_GENERATOR_C_PUBLIC_wujihand_msgs
wujihand_msgs__srv__SetEnabled_Response__Sequence *
wujihand_msgs__srv__SetEnabled_Response__Sequence__create(size_t size);

/// Destroy array of srv/SetEnabled messages.
/**
 * It calls
 * wujihand_msgs__srv__SetEnabled_Response__Sequence__fini()
 * on the array,
 * and frees the memory of the array.
 * \param[in,out] array The initialized array pointer.
 */
ROSIDL_GENERATOR_C_PUBLIC_wujihand_msgs
void
wujihand_msgs__srv__SetEnabled_Response__Sequence__destroy(wujihand_msgs__srv__SetEnabled_Response__Sequence * array);

/// Check for srv/SetEnabled message array equality.
/**
 * \param[in] lhs The message array on the left hand size of the equality operator.
 * \param[in] rhs The message array on the right hand size of the equality operator.
 * \return true if message arrays are equal in size and content, otherwise false.
 */
ROSIDL_GENERATOR_C_PUBLIC_wujihand_msgs
bool
wujihand_msgs__srv__SetEnabled_Response__Sequence__are_equal(const wujihand_msgs__srv__SetEnabled_Response__Sequence * lhs, const wujihand_msgs__srv__SetEnabled_Response__Sequence * rhs);

/// Copy an array of srv/SetEnabled messages.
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
wujihand_msgs__srv__SetEnabled_Response__Sequence__copy(
  const wujihand_msgs__srv__SetEnabled_Response__Sequence * input,
  wujihand_msgs__srv__SetEnabled_Response__Sequence * output);

#ifdef __cplusplus
}
#endif

#endif  // WUJIHAND_MSGS__SRV__DETAIL__SET_ENABLED__FUNCTIONS_H_
