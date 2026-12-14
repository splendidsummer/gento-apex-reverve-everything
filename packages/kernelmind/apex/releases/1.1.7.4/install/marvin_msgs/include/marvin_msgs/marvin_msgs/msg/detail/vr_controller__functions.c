// generated from rosidl_generator_c/resource/idl__functions.c.em
// with input from marvin_msgs:msg/VrController.idl
// generated code does not contain a copyright notice
#include "marvin_msgs/msg/detail/vr_controller__functions.h"

#include <assert.h>
#include <stdbool.h>
#include <stdlib.h>
#include <string.h>

#include "rcutils/allocator.h"


// Include directives for member types
// Member `header`
#include "std_msgs/msg/detail/header__functions.h"
// Member `left_hand_pose`
// Member `right_hand_pose`
#include "geometry_msgs/msg/detail/pose__functions.h"
// Member `left_con_axes`
// Member `left_con_buttons`
// Member `right_con_axes`
// Member `right_con_buttons`
#include "rosidl_runtime_c/primitives_sequence_functions.h"

bool
marvin_msgs__msg__VrController__init(marvin_msgs__msg__VrController * msg)
{
  if (!msg) {
    return false;
  }
  // header
  if (!std_msgs__msg__Header__init(&msg->header)) {
    marvin_msgs__msg__VrController__fini(msg);
    return false;
  }
  // left_hand_pose
  if (!geometry_msgs__msg__Pose__init(&msg->left_hand_pose)) {
    marvin_msgs__msg__VrController__fini(msg);
    return false;
  }
  // right_hand_pose
  if (!geometry_msgs__msg__Pose__init(&msg->right_hand_pose)) {
    marvin_msgs__msg__VrController__fini(msg);
    return false;
  }
  // left_con_axes
  if (!rosidl_runtime_c__float__Sequence__init(&msg->left_con_axes, 0)) {
    marvin_msgs__msg__VrController__fini(msg);
    return false;
  }
  // left_con_buttons
  if (!rosidl_runtime_c__int32__Sequence__init(&msg->left_con_buttons, 0)) {
    marvin_msgs__msg__VrController__fini(msg);
    return false;
  }
  // right_con_axes
  if (!rosidl_runtime_c__float__Sequence__init(&msg->right_con_axes, 0)) {
    marvin_msgs__msg__VrController__fini(msg);
    return false;
  }
  // right_con_buttons
  if (!rosidl_runtime_c__int32__Sequence__init(&msg->right_con_buttons, 0)) {
    marvin_msgs__msg__VrController__fini(msg);
    return false;
  }
  return true;
}

void
marvin_msgs__msg__VrController__fini(marvin_msgs__msg__VrController * msg)
{
  if (!msg) {
    return;
  }
  // header
  std_msgs__msg__Header__fini(&msg->header);
  // left_hand_pose
  geometry_msgs__msg__Pose__fini(&msg->left_hand_pose);
  // right_hand_pose
  geometry_msgs__msg__Pose__fini(&msg->right_hand_pose);
  // left_con_axes
  rosidl_runtime_c__float__Sequence__fini(&msg->left_con_axes);
  // left_con_buttons
  rosidl_runtime_c__int32__Sequence__fini(&msg->left_con_buttons);
  // right_con_axes
  rosidl_runtime_c__float__Sequence__fini(&msg->right_con_axes);
  // right_con_buttons
  rosidl_runtime_c__int32__Sequence__fini(&msg->right_con_buttons);
}

bool
marvin_msgs__msg__VrController__are_equal(const marvin_msgs__msg__VrController * lhs, const marvin_msgs__msg__VrController * rhs)
{
  if (!lhs || !rhs) {
    return false;
  }
  // header
  if (!std_msgs__msg__Header__are_equal(
      &(lhs->header), &(rhs->header)))
  {
    return false;
  }
  // left_hand_pose
  if (!geometry_msgs__msg__Pose__are_equal(
      &(lhs->left_hand_pose), &(rhs->left_hand_pose)))
  {
    return false;
  }
  // right_hand_pose
  if (!geometry_msgs__msg__Pose__are_equal(
      &(lhs->right_hand_pose), &(rhs->right_hand_pose)))
  {
    return false;
  }
  // left_con_axes
  if (!rosidl_runtime_c__float__Sequence__are_equal(
      &(lhs->left_con_axes), &(rhs->left_con_axes)))
  {
    return false;
  }
  // left_con_buttons
  if (!rosidl_runtime_c__int32__Sequence__are_equal(
      &(lhs->left_con_buttons), &(rhs->left_con_buttons)))
  {
    return false;
  }
  // right_con_axes
  if (!rosidl_runtime_c__float__Sequence__are_equal(
      &(lhs->right_con_axes), &(rhs->right_con_axes)))
  {
    return false;
  }
  // right_con_buttons
  if (!rosidl_runtime_c__int32__Sequence__are_equal(
      &(lhs->right_con_buttons), &(rhs->right_con_buttons)))
  {
    return false;
  }
  return true;
}

bool
marvin_msgs__msg__VrController__copy(
  const marvin_msgs__msg__VrController * input,
  marvin_msgs__msg__VrController * output)
{
  if (!input || !output) {
    return false;
  }
  // header
  if (!std_msgs__msg__Header__copy(
      &(input->header), &(output->header)))
  {
    return false;
  }
  // left_hand_pose
  if (!geometry_msgs__msg__Pose__copy(
      &(input->left_hand_pose), &(output->left_hand_pose)))
  {
    return false;
  }
  // right_hand_pose
  if (!geometry_msgs__msg__Pose__copy(
      &(input->right_hand_pose), &(output->right_hand_pose)))
  {
    return false;
  }
  // left_con_axes
  if (!rosidl_runtime_c__float__Sequence__copy(
      &(input->left_con_axes), &(output->left_con_axes)))
  {
    return false;
  }
  // left_con_buttons
  if (!rosidl_runtime_c__int32__Sequence__copy(
      &(input->left_con_buttons), &(output->left_con_buttons)))
  {
    return false;
  }
  // right_con_axes
  if (!rosidl_runtime_c__float__Sequence__copy(
      &(input->right_con_axes), &(output->right_con_axes)))
  {
    return false;
  }
  // right_con_buttons
  if (!rosidl_runtime_c__int32__Sequence__copy(
      &(input->right_con_buttons), &(output->right_con_buttons)))
  {
    return false;
  }
  return true;
}

marvin_msgs__msg__VrController *
marvin_msgs__msg__VrController__create()
{
  rcutils_allocator_t allocator = rcutils_get_default_allocator();
  marvin_msgs__msg__VrController * msg = (marvin_msgs__msg__VrController *)allocator.allocate(sizeof(marvin_msgs__msg__VrController), allocator.state);
  if (!msg) {
    return NULL;
  }
  memset(msg, 0, sizeof(marvin_msgs__msg__VrController));
  bool success = marvin_msgs__msg__VrController__init(msg);
  if (!success) {
    allocator.deallocate(msg, allocator.state);
    return NULL;
  }
  return msg;
}

void
marvin_msgs__msg__VrController__destroy(marvin_msgs__msg__VrController * msg)
{
  rcutils_allocator_t allocator = rcutils_get_default_allocator();
  if (msg) {
    marvin_msgs__msg__VrController__fini(msg);
  }
  allocator.deallocate(msg, allocator.state);
}


bool
marvin_msgs__msg__VrController__Sequence__init(marvin_msgs__msg__VrController__Sequence * array, size_t size)
{
  if (!array) {
    return false;
  }
  rcutils_allocator_t allocator = rcutils_get_default_allocator();
  marvin_msgs__msg__VrController * data = NULL;

  if (size) {
    data = (marvin_msgs__msg__VrController *)allocator.zero_allocate(size, sizeof(marvin_msgs__msg__VrController), allocator.state);
    if (!data) {
      return false;
    }
    // initialize all array elements
    size_t i;
    for (i = 0; i < size; ++i) {
      bool success = marvin_msgs__msg__VrController__init(&data[i]);
      if (!success) {
        break;
      }
    }
    if (i < size) {
      // if initialization failed finalize the already initialized array elements
      for (; i > 0; --i) {
        marvin_msgs__msg__VrController__fini(&data[i - 1]);
      }
      allocator.deallocate(data, allocator.state);
      return false;
    }
  }
  array->data = data;
  array->size = size;
  array->capacity = size;
  return true;
}

void
marvin_msgs__msg__VrController__Sequence__fini(marvin_msgs__msg__VrController__Sequence * array)
{
  if (!array) {
    return;
  }
  rcutils_allocator_t allocator = rcutils_get_default_allocator();

  if (array->data) {
    // ensure that data and capacity values are consistent
    assert(array->capacity > 0);
    // finalize all array elements
    for (size_t i = 0; i < array->capacity; ++i) {
      marvin_msgs__msg__VrController__fini(&array->data[i]);
    }
    allocator.deallocate(array->data, allocator.state);
    array->data = NULL;
    array->size = 0;
    array->capacity = 0;
  } else {
    // ensure that data, size, and capacity values are consistent
    assert(0 == array->size);
    assert(0 == array->capacity);
  }
}

marvin_msgs__msg__VrController__Sequence *
marvin_msgs__msg__VrController__Sequence__create(size_t size)
{
  rcutils_allocator_t allocator = rcutils_get_default_allocator();
  marvin_msgs__msg__VrController__Sequence * array = (marvin_msgs__msg__VrController__Sequence *)allocator.allocate(sizeof(marvin_msgs__msg__VrController__Sequence), allocator.state);
  if (!array) {
    return NULL;
  }
  bool success = marvin_msgs__msg__VrController__Sequence__init(array, size);
  if (!success) {
    allocator.deallocate(array, allocator.state);
    return NULL;
  }
  return array;
}

void
marvin_msgs__msg__VrController__Sequence__destroy(marvin_msgs__msg__VrController__Sequence * array)
{
  rcutils_allocator_t allocator = rcutils_get_default_allocator();
  if (array) {
    marvin_msgs__msg__VrController__Sequence__fini(array);
  }
  allocator.deallocate(array, allocator.state);
}

bool
marvin_msgs__msg__VrController__Sequence__are_equal(const marvin_msgs__msg__VrController__Sequence * lhs, const marvin_msgs__msg__VrController__Sequence * rhs)
{
  if (!lhs || !rhs) {
    return false;
  }
  if (lhs->size != rhs->size) {
    return false;
  }
  for (size_t i = 0; i < lhs->size; ++i) {
    if (!marvin_msgs__msg__VrController__are_equal(&(lhs->data[i]), &(rhs->data[i]))) {
      return false;
    }
  }
  return true;
}

bool
marvin_msgs__msg__VrController__Sequence__copy(
  const marvin_msgs__msg__VrController__Sequence * input,
  marvin_msgs__msg__VrController__Sequence * output)
{
  if (!input || !output) {
    return false;
  }
  if (output->capacity < input->size) {
    const size_t allocation_size =
      input->size * sizeof(marvin_msgs__msg__VrController);
    rcutils_allocator_t allocator = rcutils_get_default_allocator();
    marvin_msgs__msg__VrController * data =
      (marvin_msgs__msg__VrController *)allocator.reallocate(
      output->data, allocation_size, allocator.state);
    if (!data) {
      return false;
    }
    // If reallocation succeeded, memory may or may not have been moved
    // to fulfill the allocation request, invalidating output->data.
    output->data = data;
    for (size_t i = output->capacity; i < input->size; ++i) {
      if (!marvin_msgs__msg__VrController__init(&output->data[i])) {
        // If initialization of any new item fails, roll back
        // all previously initialized items. Existing items
        // in output are to be left unmodified.
        for (; i-- > output->capacity; ) {
          marvin_msgs__msg__VrController__fini(&output->data[i]);
        }
        return false;
      }
    }
    output->capacity = input->size;
  }
  output->size = input->size;
  for (size_t i = 0; i < input->size; ++i) {
    if (!marvin_msgs__msg__VrController__copy(
        &(input->data[i]), &(output->data[i])))
    {
      return false;
    }
  }
  return true;
}
