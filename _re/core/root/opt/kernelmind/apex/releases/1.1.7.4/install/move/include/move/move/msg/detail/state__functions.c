// generated from rosidl_generator_c/resource/idl__functions.c.em
// with input from move:msg/State.idl
// generated code does not contain a copyright notice
#include "move/msg/detail/state__functions.h"

#include <assert.h>
#include <stdbool.h>
#include <stdlib.h>
#include <string.h>

#include "rcutils/allocator.h"


// Include directives for member types
// Member `header`
#include "std_msgs/msg/detail/header__functions.h"
// Member `speed`
#include "geometry_msgs/msg/detail/twist__functions.h"
// Member `odometry`
#include "geometry_msgs/msg/detail/pose__functions.h"
// Member `avoid_points`
#include "geometry_msgs/msg/detail/point__functions.h"

bool
move__msg__State__init(move__msg__State * msg)
{
  if (!msg) {
    return false;
  }
  // header
  if (!std_msgs__msg__Header__init(&msg->header)) {
    move__msg__State__fini(msg);
    return false;
  }
  // speed
  if (!geometry_msgs__msg__Twist__init(&msg->speed)) {
    move__msg__State__fini(msg);
    return false;
  }
  // odometry
  if (!geometry_msgs__msg__Pose__init(&msg->odometry)) {
    move__msg__State__fini(msg);
    return false;
  }
  // is_soft_auto
  // is_hard_auto
  // is_joystick_on
  // is_handle_on
  // is_parking_mode
  // is_avoid
  // avoid_points
  if (!geometry_msgs__msg__Point__Sequence__init(&msg->avoid_points, 0)) {
    move__msg__State__fini(msg);
    return false;
  }
  return true;
}

void
move__msg__State__fini(move__msg__State * msg)
{
  if (!msg) {
    return;
  }
  // header
  std_msgs__msg__Header__fini(&msg->header);
  // speed
  geometry_msgs__msg__Twist__fini(&msg->speed);
  // odometry
  geometry_msgs__msg__Pose__fini(&msg->odometry);
  // is_soft_auto
  // is_hard_auto
  // is_joystick_on
  // is_handle_on
  // is_parking_mode
  // is_avoid
  // avoid_points
  geometry_msgs__msg__Point__Sequence__fini(&msg->avoid_points);
}

bool
move__msg__State__are_equal(const move__msg__State * lhs, const move__msg__State * rhs)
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
  // speed
  if (!geometry_msgs__msg__Twist__are_equal(
      &(lhs->speed), &(rhs->speed)))
  {
    return false;
  }
  // odometry
  if (!geometry_msgs__msg__Pose__are_equal(
      &(lhs->odometry), &(rhs->odometry)))
  {
    return false;
  }
  // is_soft_auto
  if (lhs->is_soft_auto != rhs->is_soft_auto) {
    return false;
  }
  // is_hard_auto
  if (lhs->is_hard_auto != rhs->is_hard_auto) {
    return false;
  }
  // is_joystick_on
  if (lhs->is_joystick_on != rhs->is_joystick_on) {
    return false;
  }
  // is_handle_on
  if (lhs->is_handle_on != rhs->is_handle_on) {
    return false;
  }
  // is_parking_mode
  if (lhs->is_parking_mode != rhs->is_parking_mode) {
    return false;
  }
  // is_avoid
  if (lhs->is_avoid != rhs->is_avoid) {
    return false;
  }
  // avoid_points
  if (!geometry_msgs__msg__Point__Sequence__are_equal(
      &(lhs->avoid_points), &(rhs->avoid_points)))
  {
    return false;
  }
  return true;
}

bool
move__msg__State__copy(
  const move__msg__State * input,
  move__msg__State * output)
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
  // speed
  if (!geometry_msgs__msg__Twist__copy(
      &(input->speed), &(output->speed)))
  {
    return false;
  }
  // odometry
  if (!geometry_msgs__msg__Pose__copy(
      &(input->odometry), &(output->odometry)))
  {
    return false;
  }
  // is_soft_auto
  output->is_soft_auto = input->is_soft_auto;
  // is_hard_auto
  output->is_hard_auto = input->is_hard_auto;
  // is_joystick_on
  output->is_joystick_on = input->is_joystick_on;
  // is_handle_on
  output->is_handle_on = input->is_handle_on;
  // is_parking_mode
  output->is_parking_mode = input->is_parking_mode;
  // is_avoid
  output->is_avoid = input->is_avoid;
  // avoid_points
  if (!geometry_msgs__msg__Point__Sequence__copy(
      &(input->avoid_points), &(output->avoid_points)))
  {
    return false;
  }
  return true;
}

move__msg__State *
move__msg__State__create()
{
  rcutils_allocator_t allocator = rcutils_get_default_allocator();
  move__msg__State * msg = (move__msg__State *)allocator.allocate(sizeof(move__msg__State), allocator.state);
  if (!msg) {
    return NULL;
  }
  memset(msg, 0, sizeof(move__msg__State));
  bool success = move__msg__State__init(msg);
  if (!success) {
    allocator.deallocate(msg, allocator.state);
    return NULL;
  }
  return msg;
}

void
move__msg__State__destroy(move__msg__State * msg)
{
  rcutils_allocator_t allocator = rcutils_get_default_allocator();
  if (msg) {
    move__msg__State__fini(msg);
  }
  allocator.deallocate(msg, allocator.state);
}


bool
move__msg__State__Sequence__init(move__msg__State__Sequence * array, size_t size)
{
  if (!array) {
    return false;
  }
  rcutils_allocator_t allocator = rcutils_get_default_allocator();
  move__msg__State * data = NULL;

  if (size) {
    data = (move__msg__State *)allocator.zero_allocate(size, sizeof(move__msg__State), allocator.state);
    if (!data) {
      return false;
    }
    // initialize all array elements
    size_t i;
    for (i = 0; i < size; ++i) {
      bool success = move__msg__State__init(&data[i]);
      if (!success) {
        break;
      }
    }
    if (i < size) {
      // if initialization failed finalize the already initialized array elements
      for (; i > 0; --i) {
        move__msg__State__fini(&data[i - 1]);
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
move__msg__State__Sequence__fini(move__msg__State__Sequence * array)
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
      move__msg__State__fini(&array->data[i]);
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

move__msg__State__Sequence *
move__msg__State__Sequence__create(size_t size)
{
  rcutils_allocator_t allocator = rcutils_get_default_allocator();
  move__msg__State__Sequence * array = (move__msg__State__Sequence *)allocator.allocate(sizeof(move__msg__State__Sequence), allocator.state);
  if (!array) {
    return NULL;
  }
  bool success = move__msg__State__Sequence__init(array, size);
  if (!success) {
    allocator.deallocate(array, allocator.state);
    return NULL;
  }
  return array;
}

void
move__msg__State__Sequence__destroy(move__msg__State__Sequence * array)
{
  rcutils_allocator_t allocator = rcutils_get_default_allocator();
  if (array) {
    move__msg__State__Sequence__fini(array);
  }
  allocator.deallocate(array, allocator.state);
}

bool
move__msg__State__Sequence__are_equal(const move__msg__State__Sequence * lhs, const move__msg__State__Sequence * rhs)
{
  if (!lhs || !rhs) {
    return false;
  }
  if (lhs->size != rhs->size) {
    return false;
  }
  for (size_t i = 0; i < lhs->size; ++i) {
    if (!move__msg__State__are_equal(&(lhs->data[i]), &(rhs->data[i]))) {
      return false;
    }
  }
  return true;
}

bool
move__msg__State__Sequence__copy(
  const move__msg__State__Sequence * input,
  move__msg__State__Sequence * output)
{
  if (!input || !output) {
    return false;
  }
  if (output->capacity < input->size) {
    const size_t allocation_size =
      input->size * sizeof(move__msg__State);
    rcutils_allocator_t allocator = rcutils_get_default_allocator();
    move__msg__State * data =
      (move__msg__State *)allocator.reallocate(
      output->data, allocation_size, allocator.state);
    if (!data) {
      return false;
    }
    // If reallocation succeeded, memory may or may not have been moved
    // to fulfill the allocation request, invalidating output->data.
    output->data = data;
    for (size_t i = output->capacity; i < input->size; ++i) {
      if (!move__msg__State__init(&output->data[i])) {
        // If initialization of any new item fails, roll back
        // all previously initialized items. Existing items
        // in output are to be left unmodified.
        for (; i-- > output->capacity; ) {
          move__msg__State__fini(&output->data[i]);
        }
        return false;
      }
    }
    output->capacity = input->size;
  }
  output->size = input->size;
  for (size_t i = 0; i < input->size; ++i) {
    if (!move__msg__State__copy(
        &(input->data[i]), &(output->data[i])))
    {
      return false;
    }
  }
  return true;
}
