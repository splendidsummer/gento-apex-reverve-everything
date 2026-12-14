// generated from rosidl_generator_c/resource/idl__functions.h.em
// with input from move:action/MoveRelative.idl
// generated code does not contain a copyright notice

#ifndef MOVE__ACTION__DETAIL__MOVE_RELATIVE__FUNCTIONS_H_
#define MOVE__ACTION__DETAIL__MOVE_RELATIVE__FUNCTIONS_H_

#ifdef __cplusplus
extern "C"
{
#endif

#include <stdbool.h>
#include <stdlib.h>

#include "rosidl_runtime_c/visibility_control.h"
#include "move/msg/rosidl_generator_c__visibility_control.h"

#include "move/action/detail/move_relative__struct.h"

/// Initialize action/MoveRelative message.
/**
 * If the init function is called twice for the same message without
 * calling fini inbetween previously allocated memory will be leaked.
 * \param[in,out] msg The previously allocated message pointer.
 * Fields without a default value will not be initialized by this function.
 * You might want to call memset(msg, 0, sizeof(
 * move__action__MoveRelative_Goal
 * )) before or use
 * move__action__MoveRelative_Goal__create()
 * to allocate and initialize the message.
 * \return true if initialization was successful, otherwise false
 */
ROSIDL_GENERATOR_C_PUBLIC_move
bool
move__action__MoveRelative_Goal__init(move__action__MoveRelative_Goal * msg);

/// Finalize action/MoveRelative message.
/**
 * \param[in,out] msg The allocated message pointer.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
void
move__action__MoveRelative_Goal__fini(move__action__MoveRelative_Goal * msg);

/// Create action/MoveRelative message.
/**
 * It allocates the memory for the message, sets the memory to zero, and
 * calls
 * move__action__MoveRelative_Goal__init().
 * \return The pointer to the initialized message if successful,
 * otherwise NULL
 */
ROSIDL_GENERATOR_C_PUBLIC_move
move__action__MoveRelative_Goal *
move__action__MoveRelative_Goal__create();

/// Destroy action/MoveRelative message.
/**
 * It calls
 * move__action__MoveRelative_Goal__fini()
 * and frees the memory of the message.
 * \param[in,out] msg The allocated message pointer.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
void
move__action__MoveRelative_Goal__destroy(move__action__MoveRelative_Goal * msg);

/// Check for action/MoveRelative message equality.
/**
 * \param[in] lhs The message on the left hand size of the equality operator.
 * \param[in] rhs The message on the right hand size of the equality operator.
 * \return true if messages are equal, otherwise false.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
bool
move__action__MoveRelative_Goal__are_equal(const move__action__MoveRelative_Goal * lhs, const move__action__MoveRelative_Goal * rhs);

/// Copy a action/MoveRelative message.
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
ROSIDL_GENERATOR_C_PUBLIC_move
bool
move__action__MoveRelative_Goal__copy(
  const move__action__MoveRelative_Goal * input,
  move__action__MoveRelative_Goal * output);

/// Initialize array of action/MoveRelative messages.
/**
 * It allocates the memory for the number of elements and calls
 * move__action__MoveRelative_Goal__init()
 * for each element of the array.
 * \param[in,out] array The allocated array pointer.
 * \param[in] size The size / capacity of the array.
 * \return true if initialization was successful, otherwise false
 * If the array pointer is valid and the size is zero it is guaranteed
 # to return true.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
bool
move__action__MoveRelative_Goal__Sequence__init(move__action__MoveRelative_Goal__Sequence * array, size_t size);

/// Finalize array of action/MoveRelative messages.
/**
 * It calls
 * move__action__MoveRelative_Goal__fini()
 * for each element of the array and frees the memory for the number of
 * elements.
 * \param[in,out] array The initialized array pointer.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
void
move__action__MoveRelative_Goal__Sequence__fini(move__action__MoveRelative_Goal__Sequence * array);

/// Create array of action/MoveRelative messages.
/**
 * It allocates the memory for the array and calls
 * move__action__MoveRelative_Goal__Sequence__init().
 * \param[in] size The size / capacity of the array.
 * \return The pointer to the initialized array if successful, otherwise NULL
 */
ROSIDL_GENERATOR_C_PUBLIC_move
move__action__MoveRelative_Goal__Sequence *
move__action__MoveRelative_Goal__Sequence__create(size_t size);

/// Destroy array of action/MoveRelative messages.
/**
 * It calls
 * move__action__MoveRelative_Goal__Sequence__fini()
 * on the array,
 * and frees the memory of the array.
 * \param[in,out] array The initialized array pointer.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
void
move__action__MoveRelative_Goal__Sequence__destroy(move__action__MoveRelative_Goal__Sequence * array);

/// Check for action/MoveRelative message array equality.
/**
 * \param[in] lhs The message array on the left hand size of the equality operator.
 * \param[in] rhs The message array on the right hand size of the equality operator.
 * \return true if message arrays are equal in size and content, otherwise false.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
bool
move__action__MoveRelative_Goal__Sequence__are_equal(const move__action__MoveRelative_Goal__Sequence * lhs, const move__action__MoveRelative_Goal__Sequence * rhs);

/// Copy an array of action/MoveRelative messages.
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
ROSIDL_GENERATOR_C_PUBLIC_move
bool
move__action__MoveRelative_Goal__Sequence__copy(
  const move__action__MoveRelative_Goal__Sequence * input,
  move__action__MoveRelative_Goal__Sequence * output);

/// Initialize action/MoveRelative message.
/**
 * If the init function is called twice for the same message without
 * calling fini inbetween previously allocated memory will be leaked.
 * \param[in,out] msg The previously allocated message pointer.
 * Fields without a default value will not be initialized by this function.
 * You might want to call memset(msg, 0, sizeof(
 * move__action__MoveRelative_Result
 * )) before or use
 * move__action__MoveRelative_Result__create()
 * to allocate and initialize the message.
 * \return true if initialization was successful, otherwise false
 */
ROSIDL_GENERATOR_C_PUBLIC_move
bool
move__action__MoveRelative_Result__init(move__action__MoveRelative_Result * msg);

/// Finalize action/MoveRelative message.
/**
 * \param[in,out] msg The allocated message pointer.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
void
move__action__MoveRelative_Result__fini(move__action__MoveRelative_Result * msg);

/// Create action/MoveRelative message.
/**
 * It allocates the memory for the message, sets the memory to zero, and
 * calls
 * move__action__MoveRelative_Result__init().
 * \return The pointer to the initialized message if successful,
 * otherwise NULL
 */
ROSIDL_GENERATOR_C_PUBLIC_move
move__action__MoveRelative_Result *
move__action__MoveRelative_Result__create();

/// Destroy action/MoveRelative message.
/**
 * It calls
 * move__action__MoveRelative_Result__fini()
 * and frees the memory of the message.
 * \param[in,out] msg The allocated message pointer.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
void
move__action__MoveRelative_Result__destroy(move__action__MoveRelative_Result * msg);

/// Check for action/MoveRelative message equality.
/**
 * \param[in] lhs The message on the left hand size of the equality operator.
 * \param[in] rhs The message on the right hand size of the equality operator.
 * \return true if messages are equal, otherwise false.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
bool
move__action__MoveRelative_Result__are_equal(const move__action__MoveRelative_Result * lhs, const move__action__MoveRelative_Result * rhs);

/// Copy a action/MoveRelative message.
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
ROSIDL_GENERATOR_C_PUBLIC_move
bool
move__action__MoveRelative_Result__copy(
  const move__action__MoveRelative_Result * input,
  move__action__MoveRelative_Result * output);

/// Initialize array of action/MoveRelative messages.
/**
 * It allocates the memory for the number of elements and calls
 * move__action__MoveRelative_Result__init()
 * for each element of the array.
 * \param[in,out] array The allocated array pointer.
 * \param[in] size The size / capacity of the array.
 * \return true if initialization was successful, otherwise false
 * If the array pointer is valid and the size is zero it is guaranteed
 # to return true.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
bool
move__action__MoveRelative_Result__Sequence__init(move__action__MoveRelative_Result__Sequence * array, size_t size);

/// Finalize array of action/MoveRelative messages.
/**
 * It calls
 * move__action__MoveRelative_Result__fini()
 * for each element of the array and frees the memory for the number of
 * elements.
 * \param[in,out] array The initialized array pointer.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
void
move__action__MoveRelative_Result__Sequence__fini(move__action__MoveRelative_Result__Sequence * array);

/// Create array of action/MoveRelative messages.
/**
 * It allocates the memory for the array and calls
 * move__action__MoveRelative_Result__Sequence__init().
 * \param[in] size The size / capacity of the array.
 * \return The pointer to the initialized array if successful, otherwise NULL
 */
ROSIDL_GENERATOR_C_PUBLIC_move
move__action__MoveRelative_Result__Sequence *
move__action__MoveRelative_Result__Sequence__create(size_t size);

/// Destroy array of action/MoveRelative messages.
/**
 * It calls
 * move__action__MoveRelative_Result__Sequence__fini()
 * on the array,
 * and frees the memory of the array.
 * \param[in,out] array The initialized array pointer.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
void
move__action__MoveRelative_Result__Sequence__destroy(move__action__MoveRelative_Result__Sequence * array);

/// Check for action/MoveRelative message array equality.
/**
 * \param[in] lhs The message array on the left hand size of the equality operator.
 * \param[in] rhs The message array on the right hand size of the equality operator.
 * \return true if message arrays are equal in size and content, otherwise false.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
bool
move__action__MoveRelative_Result__Sequence__are_equal(const move__action__MoveRelative_Result__Sequence * lhs, const move__action__MoveRelative_Result__Sequence * rhs);

/// Copy an array of action/MoveRelative messages.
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
ROSIDL_GENERATOR_C_PUBLIC_move
bool
move__action__MoveRelative_Result__Sequence__copy(
  const move__action__MoveRelative_Result__Sequence * input,
  move__action__MoveRelative_Result__Sequence * output);

/// Initialize action/MoveRelative message.
/**
 * If the init function is called twice for the same message without
 * calling fini inbetween previously allocated memory will be leaked.
 * \param[in,out] msg The previously allocated message pointer.
 * Fields without a default value will not be initialized by this function.
 * You might want to call memset(msg, 0, sizeof(
 * move__action__MoveRelative_Feedback
 * )) before or use
 * move__action__MoveRelative_Feedback__create()
 * to allocate and initialize the message.
 * \return true if initialization was successful, otherwise false
 */
ROSIDL_GENERATOR_C_PUBLIC_move
bool
move__action__MoveRelative_Feedback__init(move__action__MoveRelative_Feedback * msg);

/// Finalize action/MoveRelative message.
/**
 * \param[in,out] msg The allocated message pointer.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
void
move__action__MoveRelative_Feedback__fini(move__action__MoveRelative_Feedback * msg);

/// Create action/MoveRelative message.
/**
 * It allocates the memory for the message, sets the memory to zero, and
 * calls
 * move__action__MoveRelative_Feedback__init().
 * \return The pointer to the initialized message if successful,
 * otherwise NULL
 */
ROSIDL_GENERATOR_C_PUBLIC_move
move__action__MoveRelative_Feedback *
move__action__MoveRelative_Feedback__create();

/// Destroy action/MoveRelative message.
/**
 * It calls
 * move__action__MoveRelative_Feedback__fini()
 * and frees the memory of the message.
 * \param[in,out] msg The allocated message pointer.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
void
move__action__MoveRelative_Feedback__destroy(move__action__MoveRelative_Feedback * msg);

/// Check for action/MoveRelative message equality.
/**
 * \param[in] lhs The message on the left hand size of the equality operator.
 * \param[in] rhs The message on the right hand size of the equality operator.
 * \return true if messages are equal, otherwise false.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
bool
move__action__MoveRelative_Feedback__are_equal(const move__action__MoveRelative_Feedback * lhs, const move__action__MoveRelative_Feedback * rhs);

/// Copy a action/MoveRelative message.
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
ROSIDL_GENERATOR_C_PUBLIC_move
bool
move__action__MoveRelative_Feedback__copy(
  const move__action__MoveRelative_Feedback * input,
  move__action__MoveRelative_Feedback * output);

/// Initialize array of action/MoveRelative messages.
/**
 * It allocates the memory for the number of elements and calls
 * move__action__MoveRelative_Feedback__init()
 * for each element of the array.
 * \param[in,out] array The allocated array pointer.
 * \param[in] size The size / capacity of the array.
 * \return true if initialization was successful, otherwise false
 * If the array pointer is valid and the size is zero it is guaranteed
 # to return true.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
bool
move__action__MoveRelative_Feedback__Sequence__init(move__action__MoveRelative_Feedback__Sequence * array, size_t size);

/// Finalize array of action/MoveRelative messages.
/**
 * It calls
 * move__action__MoveRelative_Feedback__fini()
 * for each element of the array and frees the memory for the number of
 * elements.
 * \param[in,out] array The initialized array pointer.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
void
move__action__MoveRelative_Feedback__Sequence__fini(move__action__MoveRelative_Feedback__Sequence * array);

/// Create array of action/MoveRelative messages.
/**
 * It allocates the memory for the array and calls
 * move__action__MoveRelative_Feedback__Sequence__init().
 * \param[in] size The size / capacity of the array.
 * \return The pointer to the initialized array if successful, otherwise NULL
 */
ROSIDL_GENERATOR_C_PUBLIC_move
move__action__MoveRelative_Feedback__Sequence *
move__action__MoveRelative_Feedback__Sequence__create(size_t size);

/// Destroy array of action/MoveRelative messages.
/**
 * It calls
 * move__action__MoveRelative_Feedback__Sequence__fini()
 * on the array,
 * and frees the memory of the array.
 * \param[in,out] array The initialized array pointer.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
void
move__action__MoveRelative_Feedback__Sequence__destroy(move__action__MoveRelative_Feedback__Sequence * array);

/// Check for action/MoveRelative message array equality.
/**
 * \param[in] lhs The message array on the left hand size of the equality operator.
 * \param[in] rhs The message array on the right hand size of the equality operator.
 * \return true if message arrays are equal in size and content, otherwise false.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
bool
move__action__MoveRelative_Feedback__Sequence__are_equal(const move__action__MoveRelative_Feedback__Sequence * lhs, const move__action__MoveRelative_Feedback__Sequence * rhs);

/// Copy an array of action/MoveRelative messages.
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
ROSIDL_GENERATOR_C_PUBLIC_move
bool
move__action__MoveRelative_Feedback__Sequence__copy(
  const move__action__MoveRelative_Feedback__Sequence * input,
  move__action__MoveRelative_Feedback__Sequence * output);

/// Initialize action/MoveRelative message.
/**
 * If the init function is called twice for the same message without
 * calling fini inbetween previously allocated memory will be leaked.
 * \param[in,out] msg The previously allocated message pointer.
 * Fields without a default value will not be initialized by this function.
 * You might want to call memset(msg, 0, sizeof(
 * move__action__MoveRelative_SendGoal_Request
 * )) before or use
 * move__action__MoveRelative_SendGoal_Request__create()
 * to allocate and initialize the message.
 * \return true if initialization was successful, otherwise false
 */
ROSIDL_GENERATOR_C_PUBLIC_move
bool
move__action__MoveRelative_SendGoal_Request__init(move__action__MoveRelative_SendGoal_Request * msg);

/// Finalize action/MoveRelative message.
/**
 * \param[in,out] msg The allocated message pointer.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
void
move__action__MoveRelative_SendGoal_Request__fini(move__action__MoveRelative_SendGoal_Request * msg);

/// Create action/MoveRelative message.
/**
 * It allocates the memory for the message, sets the memory to zero, and
 * calls
 * move__action__MoveRelative_SendGoal_Request__init().
 * \return The pointer to the initialized message if successful,
 * otherwise NULL
 */
ROSIDL_GENERATOR_C_PUBLIC_move
move__action__MoveRelative_SendGoal_Request *
move__action__MoveRelative_SendGoal_Request__create();

/// Destroy action/MoveRelative message.
/**
 * It calls
 * move__action__MoveRelative_SendGoal_Request__fini()
 * and frees the memory of the message.
 * \param[in,out] msg The allocated message pointer.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
void
move__action__MoveRelative_SendGoal_Request__destroy(move__action__MoveRelative_SendGoal_Request * msg);

/// Check for action/MoveRelative message equality.
/**
 * \param[in] lhs The message on the left hand size of the equality operator.
 * \param[in] rhs The message on the right hand size of the equality operator.
 * \return true if messages are equal, otherwise false.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
bool
move__action__MoveRelative_SendGoal_Request__are_equal(const move__action__MoveRelative_SendGoal_Request * lhs, const move__action__MoveRelative_SendGoal_Request * rhs);

/// Copy a action/MoveRelative message.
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
ROSIDL_GENERATOR_C_PUBLIC_move
bool
move__action__MoveRelative_SendGoal_Request__copy(
  const move__action__MoveRelative_SendGoal_Request * input,
  move__action__MoveRelative_SendGoal_Request * output);

/// Initialize array of action/MoveRelative messages.
/**
 * It allocates the memory for the number of elements and calls
 * move__action__MoveRelative_SendGoal_Request__init()
 * for each element of the array.
 * \param[in,out] array The allocated array pointer.
 * \param[in] size The size / capacity of the array.
 * \return true if initialization was successful, otherwise false
 * If the array pointer is valid and the size is zero it is guaranteed
 # to return true.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
bool
move__action__MoveRelative_SendGoal_Request__Sequence__init(move__action__MoveRelative_SendGoal_Request__Sequence * array, size_t size);

/// Finalize array of action/MoveRelative messages.
/**
 * It calls
 * move__action__MoveRelative_SendGoal_Request__fini()
 * for each element of the array and frees the memory for the number of
 * elements.
 * \param[in,out] array The initialized array pointer.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
void
move__action__MoveRelative_SendGoal_Request__Sequence__fini(move__action__MoveRelative_SendGoal_Request__Sequence * array);

/// Create array of action/MoveRelative messages.
/**
 * It allocates the memory for the array and calls
 * move__action__MoveRelative_SendGoal_Request__Sequence__init().
 * \param[in] size The size / capacity of the array.
 * \return The pointer to the initialized array if successful, otherwise NULL
 */
ROSIDL_GENERATOR_C_PUBLIC_move
move__action__MoveRelative_SendGoal_Request__Sequence *
move__action__MoveRelative_SendGoal_Request__Sequence__create(size_t size);

/// Destroy array of action/MoveRelative messages.
/**
 * It calls
 * move__action__MoveRelative_SendGoal_Request__Sequence__fini()
 * on the array,
 * and frees the memory of the array.
 * \param[in,out] array The initialized array pointer.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
void
move__action__MoveRelative_SendGoal_Request__Sequence__destroy(move__action__MoveRelative_SendGoal_Request__Sequence * array);

/// Check for action/MoveRelative message array equality.
/**
 * \param[in] lhs The message array on the left hand size of the equality operator.
 * \param[in] rhs The message array on the right hand size of the equality operator.
 * \return true if message arrays are equal in size and content, otherwise false.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
bool
move__action__MoveRelative_SendGoal_Request__Sequence__are_equal(const move__action__MoveRelative_SendGoal_Request__Sequence * lhs, const move__action__MoveRelative_SendGoal_Request__Sequence * rhs);

/// Copy an array of action/MoveRelative messages.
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
ROSIDL_GENERATOR_C_PUBLIC_move
bool
move__action__MoveRelative_SendGoal_Request__Sequence__copy(
  const move__action__MoveRelative_SendGoal_Request__Sequence * input,
  move__action__MoveRelative_SendGoal_Request__Sequence * output);

/// Initialize action/MoveRelative message.
/**
 * If the init function is called twice for the same message without
 * calling fini inbetween previously allocated memory will be leaked.
 * \param[in,out] msg The previously allocated message pointer.
 * Fields without a default value will not be initialized by this function.
 * You might want to call memset(msg, 0, sizeof(
 * move__action__MoveRelative_SendGoal_Response
 * )) before or use
 * move__action__MoveRelative_SendGoal_Response__create()
 * to allocate and initialize the message.
 * \return true if initialization was successful, otherwise false
 */
ROSIDL_GENERATOR_C_PUBLIC_move
bool
move__action__MoveRelative_SendGoal_Response__init(move__action__MoveRelative_SendGoal_Response * msg);

/// Finalize action/MoveRelative message.
/**
 * \param[in,out] msg The allocated message pointer.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
void
move__action__MoveRelative_SendGoal_Response__fini(move__action__MoveRelative_SendGoal_Response * msg);

/// Create action/MoveRelative message.
/**
 * It allocates the memory for the message, sets the memory to zero, and
 * calls
 * move__action__MoveRelative_SendGoal_Response__init().
 * \return The pointer to the initialized message if successful,
 * otherwise NULL
 */
ROSIDL_GENERATOR_C_PUBLIC_move
move__action__MoveRelative_SendGoal_Response *
move__action__MoveRelative_SendGoal_Response__create();

/// Destroy action/MoveRelative message.
/**
 * It calls
 * move__action__MoveRelative_SendGoal_Response__fini()
 * and frees the memory of the message.
 * \param[in,out] msg The allocated message pointer.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
void
move__action__MoveRelative_SendGoal_Response__destroy(move__action__MoveRelative_SendGoal_Response * msg);

/// Check for action/MoveRelative message equality.
/**
 * \param[in] lhs The message on the left hand size of the equality operator.
 * \param[in] rhs The message on the right hand size of the equality operator.
 * \return true if messages are equal, otherwise false.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
bool
move__action__MoveRelative_SendGoal_Response__are_equal(const move__action__MoveRelative_SendGoal_Response * lhs, const move__action__MoveRelative_SendGoal_Response * rhs);

/// Copy a action/MoveRelative message.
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
ROSIDL_GENERATOR_C_PUBLIC_move
bool
move__action__MoveRelative_SendGoal_Response__copy(
  const move__action__MoveRelative_SendGoal_Response * input,
  move__action__MoveRelative_SendGoal_Response * output);

/// Initialize array of action/MoveRelative messages.
/**
 * It allocates the memory for the number of elements and calls
 * move__action__MoveRelative_SendGoal_Response__init()
 * for each element of the array.
 * \param[in,out] array The allocated array pointer.
 * \param[in] size The size / capacity of the array.
 * \return true if initialization was successful, otherwise false
 * If the array pointer is valid and the size is zero it is guaranteed
 # to return true.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
bool
move__action__MoveRelative_SendGoal_Response__Sequence__init(move__action__MoveRelative_SendGoal_Response__Sequence * array, size_t size);

/// Finalize array of action/MoveRelative messages.
/**
 * It calls
 * move__action__MoveRelative_SendGoal_Response__fini()
 * for each element of the array and frees the memory for the number of
 * elements.
 * \param[in,out] array The initialized array pointer.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
void
move__action__MoveRelative_SendGoal_Response__Sequence__fini(move__action__MoveRelative_SendGoal_Response__Sequence * array);

/// Create array of action/MoveRelative messages.
/**
 * It allocates the memory for the array and calls
 * move__action__MoveRelative_SendGoal_Response__Sequence__init().
 * \param[in] size The size / capacity of the array.
 * \return The pointer to the initialized array if successful, otherwise NULL
 */
ROSIDL_GENERATOR_C_PUBLIC_move
move__action__MoveRelative_SendGoal_Response__Sequence *
move__action__MoveRelative_SendGoal_Response__Sequence__create(size_t size);

/// Destroy array of action/MoveRelative messages.
/**
 * It calls
 * move__action__MoveRelative_SendGoal_Response__Sequence__fini()
 * on the array,
 * and frees the memory of the array.
 * \param[in,out] array The initialized array pointer.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
void
move__action__MoveRelative_SendGoal_Response__Sequence__destroy(move__action__MoveRelative_SendGoal_Response__Sequence * array);

/// Check for action/MoveRelative message array equality.
/**
 * \param[in] lhs The message array on the left hand size of the equality operator.
 * \param[in] rhs The message array on the right hand size of the equality operator.
 * \return true if message arrays are equal in size and content, otherwise false.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
bool
move__action__MoveRelative_SendGoal_Response__Sequence__are_equal(const move__action__MoveRelative_SendGoal_Response__Sequence * lhs, const move__action__MoveRelative_SendGoal_Response__Sequence * rhs);

/// Copy an array of action/MoveRelative messages.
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
ROSIDL_GENERATOR_C_PUBLIC_move
bool
move__action__MoveRelative_SendGoal_Response__Sequence__copy(
  const move__action__MoveRelative_SendGoal_Response__Sequence * input,
  move__action__MoveRelative_SendGoal_Response__Sequence * output);

/// Initialize action/MoveRelative message.
/**
 * If the init function is called twice for the same message without
 * calling fini inbetween previously allocated memory will be leaked.
 * \param[in,out] msg The previously allocated message pointer.
 * Fields without a default value will not be initialized by this function.
 * You might want to call memset(msg, 0, sizeof(
 * move__action__MoveRelative_GetResult_Request
 * )) before or use
 * move__action__MoveRelative_GetResult_Request__create()
 * to allocate and initialize the message.
 * \return true if initialization was successful, otherwise false
 */
ROSIDL_GENERATOR_C_PUBLIC_move
bool
move__action__MoveRelative_GetResult_Request__init(move__action__MoveRelative_GetResult_Request * msg);

/// Finalize action/MoveRelative message.
/**
 * \param[in,out] msg The allocated message pointer.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
void
move__action__MoveRelative_GetResult_Request__fini(move__action__MoveRelative_GetResult_Request * msg);

/// Create action/MoveRelative message.
/**
 * It allocates the memory for the message, sets the memory to zero, and
 * calls
 * move__action__MoveRelative_GetResult_Request__init().
 * \return The pointer to the initialized message if successful,
 * otherwise NULL
 */
ROSIDL_GENERATOR_C_PUBLIC_move
move__action__MoveRelative_GetResult_Request *
move__action__MoveRelative_GetResult_Request__create();

/// Destroy action/MoveRelative message.
/**
 * It calls
 * move__action__MoveRelative_GetResult_Request__fini()
 * and frees the memory of the message.
 * \param[in,out] msg The allocated message pointer.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
void
move__action__MoveRelative_GetResult_Request__destroy(move__action__MoveRelative_GetResult_Request * msg);

/// Check for action/MoveRelative message equality.
/**
 * \param[in] lhs The message on the left hand size of the equality operator.
 * \param[in] rhs The message on the right hand size of the equality operator.
 * \return true if messages are equal, otherwise false.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
bool
move__action__MoveRelative_GetResult_Request__are_equal(const move__action__MoveRelative_GetResult_Request * lhs, const move__action__MoveRelative_GetResult_Request * rhs);

/// Copy a action/MoveRelative message.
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
ROSIDL_GENERATOR_C_PUBLIC_move
bool
move__action__MoveRelative_GetResult_Request__copy(
  const move__action__MoveRelative_GetResult_Request * input,
  move__action__MoveRelative_GetResult_Request * output);

/// Initialize array of action/MoveRelative messages.
/**
 * It allocates the memory for the number of elements and calls
 * move__action__MoveRelative_GetResult_Request__init()
 * for each element of the array.
 * \param[in,out] array The allocated array pointer.
 * \param[in] size The size / capacity of the array.
 * \return true if initialization was successful, otherwise false
 * If the array pointer is valid and the size is zero it is guaranteed
 # to return true.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
bool
move__action__MoveRelative_GetResult_Request__Sequence__init(move__action__MoveRelative_GetResult_Request__Sequence * array, size_t size);

/// Finalize array of action/MoveRelative messages.
/**
 * It calls
 * move__action__MoveRelative_GetResult_Request__fini()
 * for each element of the array and frees the memory for the number of
 * elements.
 * \param[in,out] array The initialized array pointer.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
void
move__action__MoveRelative_GetResult_Request__Sequence__fini(move__action__MoveRelative_GetResult_Request__Sequence * array);

/// Create array of action/MoveRelative messages.
/**
 * It allocates the memory for the array and calls
 * move__action__MoveRelative_GetResult_Request__Sequence__init().
 * \param[in] size The size / capacity of the array.
 * \return The pointer to the initialized array if successful, otherwise NULL
 */
ROSIDL_GENERATOR_C_PUBLIC_move
move__action__MoveRelative_GetResult_Request__Sequence *
move__action__MoveRelative_GetResult_Request__Sequence__create(size_t size);

/// Destroy array of action/MoveRelative messages.
/**
 * It calls
 * move__action__MoveRelative_GetResult_Request__Sequence__fini()
 * on the array,
 * and frees the memory of the array.
 * \param[in,out] array The initialized array pointer.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
void
move__action__MoveRelative_GetResult_Request__Sequence__destroy(move__action__MoveRelative_GetResult_Request__Sequence * array);

/// Check for action/MoveRelative message array equality.
/**
 * \param[in] lhs The message array on the left hand size of the equality operator.
 * \param[in] rhs The message array on the right hand size of the equality operator.
 * \return true if message arrays are equal in size and content, otherwise false.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
bool
move__action__MoveRelative_GetResult_Request__Sequence__are_equal(const move__action__MoveRelative_GetResult_Request__Sequence * lhs, const move__action__MoveRelative_GetResult_Request__Sequence * rhs);

/// Copy an array of action/MoveRelative messages.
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
ROSIDL_GENERATOR_C_PUBLIC_move
bool
move__action__MoveRelative_GetResult_Request__Sequence__copy(
  const move__action__MoveRelative_GetResult_Request__Sequence * input,
  move__action__MoveRelative_GetResult_Request__Sequence * output);

/// Initialize action/MoveRelative message.
/**
 * If the init function is called twice for the same message without
 * calling fini inbetween previously allocated memory will be leaked.
 * \param[in,out] msg The previously allocated message pointer.
 * Fields without a default value will not be initialized by this function.
 * You might want to call memset(msg, 0, sizeof(
 * move__action__MoveRelative_GetResult_Response
 * )) before or use
 * move__action__MoveRelative_GetResult_Response__create()
 * to allocate and initialize the message.
 * \return true if initialization was successful, otherwise false
 */
ROSIDL_GENERATOR_C_PUBLIC_move
bool
move__action__MoveRelative_GetResult_Response__init(move__action__MoveRelative_GetResult_Response * msg);

/// Finalize action/MoveRelative message.
/**
 * \param[in,out] msg The allocated message pointer.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
void
move__action__MoveRelative_GetResult_Response__fini(move__action__MoveRelative_GetResult_Response * msg);

/// Create action/MoveRelative message.
/**
 * It allocates the memory for the message, sets the memory to zero, and
 * calls
 * move__action__MoveRelative_GetResult_Response__init().
 * \return The pointer to the initialized message if successful,
 * otherwise NULL
 */
ROSIDL_GENERATOR_C_PUBLIC_move
move__action__MoveRelative_GetResult_Response *
move__action__MoveRelative_GetResult_Response__create();

/// Destroy action/MoveRelative message.
/**
 * It calls
 * move__action__MoveRelative_GetResult_Response__fini()
 * and frees the memory of the message.
 * \param[in,out] msg The allocated message pointer.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
void
move__action__MoveRelative_GetResult_Response__destroy(move__action__MoveRelative_GetResult_Response * msg);

/// Check for action/MoveRelative message equality.
/**
 * \param[in] lhs The message on the left hand size of the equality operator.
 * \param[in] rhs The message on the right hand size of the equality operator.
 * \return true if messages are equal, otherwise false.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
bool
move__action__MoveRelative_GetResult_Response__are_equal(const move__action__MoveRelative_GetResult_Response * lhs, const move__action__MoveRelative_GetResult_Response * rhs);

/// Copy a action/MoveRelative message.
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
ROSIDL_GENERATOR_C_PUBLIC_move
bool
move__action__MoveRelative_GetResult_Response__copy(
  const move__action__MoveRelative_GetResult_Response * input,
  move__action__MoveRelative_GetResult_Response * output);

/// Initialize array of action/MoveRelative messages.
/**
 * It allocates the memory for the number of elements and calls
 * move__action__MoveRelative_GetResult_Response__init()
 * for each element of the array.
 * \param[in,out] array The allocated array pointer.
 * \param[in] size The size / capacity of the array.
 * \return true if initialization was successful, otherwise false
 * If the array pointer is valid and the size is zero it is guaranteed
 # to return true.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
bool
move__action__MoveRelative_GetResult_Response__Sequence__init(move__action__MoveRelative_GetResult_Response__Sequence * array, size_t size);

/// Finalize array of action/MoveRelative messages.
/**
 * It calls
 * move__action__MoveRelative_GetResult_Response__fini()
 * for each element of the array and frees the memory for the number of
 * elements.
 * \param[in,out] array The initialized array pointer.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
void
move__action__MoveRelative_GetResult_Response__Sequence__fini(move__action__MoveRelative_GetResult_Response__Sequence * array);

/// Create array of action/MoveRelative messages.
/**
 * It allocates the memory for the array and calls
 * move__action__MoveRelative_GetResult_Response__Sequence__init().
 * \param[in] size The size / capacity of the array.
 * \return The pointer to the initialized array if successful, otherwise NULL
 */
ROSIDL_GENERATOR_C_PUBLIC_move
move__action__MoveRelative_GetResult_Response__Sequence *
move__action__MoveRelative_GetResult_Response__Sequence__create(size_t size);

/// Destroy array of action/MoveRelative messages.
/**
 * It calls
 * move__action__MoveRelative_GetResult_Response__Sequence__fini()
 * on the array,
 * and frees the memory of the array.
 * \param[in,out] array The initialized array pointer.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
void
move__action__MoveRelative_GetResult_Response__Sequence__destroy(move__action__MoveRelative_GetResult_Response__Sequence * array);

/// Check for action/MoveRelative message array equality.
/**
 * \param[in] lhs The message array on the left hand size of the equality operator.
 * \param[in] rhs The message array on the right hand size of the equality operator.
 * \return true if message arrays are equal in size and content, otherwise false.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
bool
move__action__MoveRelative_GetResult_Response__Sequence__are_equal(const move__action__MoveRelative_GetResult_Response__Sequence * lhs, const move__action__MoveRelative_GetResult_Response__Sequence * rhs);

/// Copy an array of action/MoveRelative messages.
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
ROSIDL_GENERATOR_C_PUBLIC_move
bool
move__action__MoveRelative_GetResult_Response__Sequence__copy(
  const move__action__MoveRelative_GetResult_Response__Sequence * input,
  move__action__MoveRelative_GetResult_Response__Sequence * output);

/// Initialize action/MoveRelative message.
/**
 * If the init function is called twice for the same message without
 * calling fini inbetween previously allocated memory will be leaked.
 * \param[in,out] msg The previously allocated message pointer.
 * Fields without a default value will not be initialized by this function.
 * You might want to call memset(msg, 0, sizeof(
 * move__action__MoveRelative_FeedbackMessage
 * )) before or use
 * move__action__MoveRelative_FeedbackMessage__create()
 * to allocate and initialize the message.
 * \return true if initialization was successful, otherwise false
 */
ROSIDL_GENERATOR_C_PUBLIC_move
bool
move__action__MoveRelative_FeedbackMessage__init(move__action__MoveRelative_FeedbackMessage * msg);

/// Finalize action/MoveRelative message.
/**
 * \param[in,out] msg The allocated message pointer.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
void
move__action__MoveRelative_FeedbackMessage__fini(move__action__MoveRelative_FeedbackMessage * msg);

/// Create action/MoveRelative message.
/**
 * It allocates the memory for the message, sets the memory to zero, and
 * calls
 * move__action__MoveRelative_FeedbackMessage__init().
 * \return The pointer to the initialized message if successful,
 * otherwise NULL
 */
ROSIDL_GENERATOR_C_PUBLIC_move
move__action__MoveRelative_FeedbackMessage *
move__action__MoveRelative_FeedbackMessage__create();

/// Destroy action/MoveRelative message.
/**
 * It calls
 * move__action__MoveRelative_FeedbackMessage__fini()
 * and frees the memory of the message.
 * \param[in,out] msg The allocated message pointer.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
void
move__action__MoveRelative_FeedbackMessage__destroy(move__action__MoveRelative_FeedbackMessage * msg);

/// Check for action/MoveRelative message equality.
/**
 * \param[in] lhs The message on the left hand size of the equality operator.
 * \param[in] rhs The message on the right hand size of the equality operator.
 * \return true if messages are equal, otherwise false.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
bool
move__action__MoveRelative_FeedbackMessage__are_equal(const move__action__MoveRelative_FeedbackMessage * lhs, const move__action__MoveRelative_FeedbackMessage * rhs);

/// Copy a action/MoveRelative message.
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
ROSIDL_GENERATOR_C_PUBLIC_move
bool
move__action__MoveRelative_FeedbackMessage__copy(
  const move__action__MoveRelative_FeedbackMessage * input,
  move__action__MoveRelative_FeedbackMessage * output);

/// Initialize array of action/MoveRelative messages.
/**
 * It allocates the memory for the number of elements and calls
 * move__action__MoveRelative_FeedbackMessage__init()
 * for each element of the array.
 * \param[in,out] array The allocated array pointer.
 * \param[in] size The size / capacity of the array.
 * \return true if initialization was successful, otherwise false
 * If the array pointer is valid and the size is zero it is guaranteed
 # to return true.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
bool
move__action__MoveRelative_FeedbackMessage__Sequence__init(move__action__MoveRelative_FeedbackMessage__Sequence * array, size_t size);

/// Finalize array of action/MoveRelative messages.
/**
 * It calls
 * move__action__MoveRelative_FeedbackMessage__fini()
 * for each element of the array and frees the memory for the number of
 * elements.
 * \param[in,out] array The initialized array pointer.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
void
move__action__MoveRelative_FeedbackMessage__Sequence__fini(move__action__MoveRelative_FeedbackMessage__Sequence * array);

/// Create array of action/MoveRelative messages.
/**
 * It allocates the memory for the array and calls
 * move__action__MoveRelative_FeedbackMessage__Sequence__init().
 * \param[in] size The size / capacity of the array.
 * \return The pointer to the initialized array if successful, otherwise NULL
 */
ROSIDL_GENERATOR_C_PUBLIC_move
move__action__MoveRelative_FeedbackMessage__Sequence *
move__action__MoveRelative_FeedbackMessage__Sequence__create(size_t size);

/// Destroy array of action/MoveRelative messages.
/**
 * It calls
 * move__action__MoveRelative_FeedbackMessage__Sequence__fini()
 * on the array,
 * and frees the memory of the array.
 * \param[in,out] array The initialized array pointer.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
void
move__action__MoveRelative_FeedbackMessage__Sequence__destroy(move__action__MoveRelative_FeedbackMessage__Sequence * array);

/// Check for action/MoveRelative message array equality.
/**
 * \param[in] lhs The message array on the left hand size of the equality operator.
 * \param[in] rhs The message array on the right hand size of the equality operator.
 * \return true if message arrays are equal in size and content, otherwise false.
 */
ROSIDL_GENERATOR_C_PUBLIC_move
bool
move__action__MoveRelative_FeedbackMessage__Sequence__are_equal(const move__action__MoveRelative_FeedbackMessage__Sequence * lhs, const move__action__MoveRelative_FeedbackMessage__Sequence * rhs);

/// Copy an array of action/MoveRelative messages.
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
ROSIDL_GENERATOR_C_PUBLIC_move
bool
move__action__MoveRelative_FeedbackMessage__Sequence__copy(
  const move__action__MoveRelative_FeedbackMessage__Sequence * input,
  move__action__MoveRelative_FeedbackMessage__Sequence * output);

#ifdef __cplusplus
}
#endif

#endif  // MOVE__ACTION__DETAIL__MOVE_RELATIVE__FUNCTIONS_H_
