// generated from rosidl_generator_c/resource/idl__functions.c.em
// with input from marvin_msgs:msg/RobotFault.idl
// generated code does not contain a copyright notice
#include "marvin_msgs/msg/detail/robot_fault__functions.h"

#include <assert.h>
#include <stdbool.h>
#include <stdlib.h>
#include <string.h>

#include "rcutils/allocator.h"


// Include directives for member types
// Member `component`
#include "rosidl_runtime_c/string_functions.h"
// Member `servo_error_codes`
#include "rosidl_runtime_c/primitives_sequence_functions.h"

bool
marvin_msgs__msg__RobotFault__init(marvin_msgs__msg__RobotFault * msg)
{
  if (!msg) {
    return false;
  }
  // component
  if (!rosidl_runtime_c__String__init(&msg->component)) {
    marvin_msgs__msg__RobotFault__fini(msg);
    return false;
  }
  // current_state
  // commanded_state
  // state_error_code
  // servo_error_codes
  if (!rosidl_runtime_c__uint32__Sequence__init(&msg->servo_error_codes, 0)) {
    marvin_msgs__msg__RobotFault__fini(msg);
    return false;
  }
  // has_fault
  return true;
}

void
marvin_msgs__msg__RobotFault__fini(marvin_msgs__msg__RobotFault * msg)
{
  if (!msg) {
    return;
  }
  // component
  rosidl_runtime_c__String__fini(&msg->component);
  // current_state
  // commanded_state
  // state_error_code
  // servo_error_codes
  rosidl_runtime_c__uint32__Sequence__fini(&msg->servo_error_codes);
  // has_fault
}

bool
marvin_msgs__msg__RobotFault__are_equal(const marvin_msgs__msg__RobotFault * lhs, const marvin_msgs__msg__RobotFault * rhs)
{
  if (!lhs || !rhs) {
    return false;
  }
  // component
  if (!rosidl_runtime_c__String__are_equal(
      &(lhs->component), &(rhs->component)))
  {
    return false;
  }
  // current_state
  if (lhs->current_state != rhs->current_state) {
    return false;
  }
  // commanded_state
  if (lhs->commanded_state != rhs->commanded_state) {
    return false;
  }
  // state_error_code
  if (lhs->state_error_code != rhs->state_error_code) {
    return false;
  }
  // servo_error_codes
  if (!rosidl_runtime_c__uint32__Sequence__are_equal(
      &(lhs->servo_error_codes), &(rhs->servo_error_codes)))
  {
    return false;
  }
  // has_fault
  if (lhs->has_fault != rhs->has_fault) {
    return false;
  }
  return true;
}

bool
marvin_msgs__msg__RobotFault__copy(
  const marvin_msgs__msg__RobotFault * input,
  marvin_msgs__msg__RobotFault * output)
{
  if (!input || !output) {
    return false;
  }
  // component
  if (!rosidl_runtime_c__String__copy(
      &(input->component), &(output->component)))
  {
    return false;
  }
  // current_state
  output->current_state = input->current_state;
  // commanded_state
  output->commanded_state = input->commanded_state;
  // state_error_code
  output->state_error_code = input->state_error_code;
  // servo_error_codes
  if (!rosidl_runtime_c__uint32__Sequence__copy(
      &(input->servo_error_codes), &(output->servo_error_codes)))
  {
    return false;
  }
  // has_fault
  output->has_fault = input->has_fault;
  return true;
}

marvin_msgs__msg__RobotFault *
marvin_msgs__msg__RobotFault__create()
{
  rcutils_allocator_t allocator = rcutils_get_default_allocator();
  marvin_msgs__msg__RobotFault * msg = (marvin_msgs__msg__RobotFault *)allocator.allocate(sizeof(marvin_msgs__msg__RobotFault), allocator.state);
  if (!msg) {
    return NULL;
  }
  memset(msg, 0, sizeof(marvin_msgs__msg__RobotFault));
  bool success = marvin_msgs__msg__RobotFault__init(msg);
  if (!success) {
    allocator.deallocate(msg, allocator.state);
    return NULL;
  }
  return msg;
}

void
marvin_msgs__msg__RobotFault__destroy(marvin_msgs__msg__RobotFault * msg)
{
  rcutils_allocator_t allocator = rcutils_get_default_allocator();
  if (msg) {
    marvin_msgs__msg__RobotFault__fini(msg);
  }
  allocator.deallocate(msg, allocator.state);
}


bool
marvin_msgs__msg__RobotFault__Sequence__init(marvin_msgs__msg__RobotFault__Sequence * array, size_t size)
{
  if (!array) {
    return false;
  }
  rcutils_allocator_t allocator = rcutils_get_default_allocator();
  marvin_msgs__msg__RobotFault * data = NULL;

  if (size) {
    data = (marvin_msgs__msg__RobotFault *)allocator.zero_allocate(size, sizeof(marvin_msgs__msg__RobotFault), allocator.state);
    if (!data) {
      return false;
    }
    // initialize all array elements
    size_t i;
    for (i = 0; i < size; ++i) {
      bool success = marvin_msgs__msg__RobotFault__init(&data[i]);
      if (!success) {
        break;
      }
    }
    if (i < size) {
      // if initialization failed finalize the already initialized array elements
      for (; i > 0; --i) {
        marvin_msgs__msg__RobotFault__fini(&data[i - 1]);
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
marvin_msgs__msg__RobotFault__Sequence__fini(marvin_msgs__msg__RobotFault__Sequence * array)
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
      marvin_msgs__msg__RobotFault__fini(&array->data[i]);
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

marvin_msgs__msg__RobotFault__Sequence *
marvin_msgs__msg__RobotFault__Sequence__create(size_t size)
{
  rcutils_allocator_t allocator = rcutils_get_default_allocator();
  marvin_msgs__msg__RobotFault__Sequence * array = (marvin_msgs__msg__RobotFault__Sequence *)allocator.allocate(sizeof(marvin_msgs__msg__RobotFault__Sequence), allocator.state);
  if (!array) {
    return NULL;
  }
  bool success = marvin_msgs__msg__RobotFault__Sequence__init(array, size);
  if (!success) {
    allocator.deallocate(array, allocator.state);
    return NULL;
  }
  return array;
}

void
marvin_msgs__msg__RobotFault__Sequence__destroy(marvin_msgs__msg__RobotFault__Sequence * array)
{
  rcutils_allocator_t allocator = rcutils_get_default_allocator();
  if (array) {
    marvin_msgs__msg__RobotFault__Sequence__fini(array);
  }
  allocator.deallocate(array, allocator.state);
}

bool
marvin_msgs__msg__RobotFault__Sequence__are_equal(const marvin_msgs__msg__RobotFault__Sequence * lhs, const marvin_msgs__msg__RobotFault__Sequence * rhs)
{
  if (!lhs || !rhs) {
    return false;
  }
  if (lhs->size != rhs->size) {
    return false;
  }
  for (size_t i = 0; i < lhs->size; ++i) {
    if (!marvin_msgs__msg__RobotFault__are_equal(&(lhs->data[i]), &(rhs->data[i]))) {
      return false;
    }
  }
  return true;
}

bool
marvin_msgs__msg__RobotFault__Sequence__copy(
  const marvin_msgs__msg__RobotFault__Sequence * input,
  marvin_msgs__msg__RobotFault__Sequence * output)
{
  if (!input || !output) {
    return false;
  }
  if (output->capacity < input->size) {
    const size_t allocation_size =
      input->size * sizeof(marvin_msgs__msg__RobotFault);
    rcutils_allocator_t allocator = rcutils_get_default_allocator();
    marvin_msgs__msg__RobotFault * data =
      (marvin_msgs__msg__RobotFault *)allocator.reallocate(
      output->data, allocation_size, allocator.state);
    if (!data) {
      return false;
    }
    // If reallocation succeeded, memory may or may not have been moved
    // to fulfill the allocation request, invalidating output->data.
    output->data = data;
    for (size_t i = output->capacity; i < input->size; ++i) {
      if (!marvin_msgs__msg__RobotFault__init(&output->data[i])) {
        // If initialization of any new item fails, roll back
        // all previously initialized items. Existing items
        // in output are to be left unmodified.
        for (; i-- > output->capacity; ) {
          marvin_msgs__msg__RobotFault__fini(&output->data[i]);
        }
        return false;
      }
    }
    output->capacity = input->size;
  }
  output->size = input->size;
  for (size_t i = 0; i < input->size; ++i) {
    if (!marvin_msgs__msg__RobotFault__copy(
        &(input->data[i]), &(output->data[i])))
    {
      return false;
    }
  }
  return true;
}
