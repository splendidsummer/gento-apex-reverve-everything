// generated from rosidl_generator_c/resource/idl__functions.c.em
// with input from marvin_msgs:msg/RobotInfo.idl
// generated code does not contain a copyright notice
#include "marvin_msgs/msg/detail/robot_info__functions.h"

#include <assert.h>
#include <stdbool.h>
#include <stdlib.h>
#include <string.h>

#include "rcutils/allocator.h"


// Include directives for member types
// Member `header`
#include "std_msgs/msg/detail/header__functions.h"
// Member `robot_type`
// Member `controller_version_text`
#include "rosidl_runtime_c/string_functions.h"

bool
marvin_msgs__msg__RobotInfo__init(marvin_msgs__msg__RobotInfo * msg)
{
  if (!msg) {
    return false;
  }
  // header
  if (!std_msgs__msg__Header__init(&msg->header)) {
    marvin_msgs__msg__RobotInfo__fini(msg);
    return false;
  }
  // robot_type
  if (!rosidl_runtime_c__String__init(&msg->robot_type)) {
    marvin_msgs__msg__RobotInfo__fini(msg);
    return false;
  }
  // controller_version
  // controller_version_text
  if (!rosidl_runtime_c__String__init(&msg->controller_version_text)) {
    marvin_msgs__msg__RobotInfo__fini(msg);
    return false;
  }
  return true;
}

void
marvin_msgs__msg__RobotInfo__fini(marvin_msgs__msg__RobotInfo * msg)
{
  if (!msg) {
    return;
  }
  // header
  std_msgs__msg__Header__fini(&msg->header);
  // robot_type
  rosidl_runtime_c__String__fini(&msg->robot_type);
  // controller_version
  // controller_version_text
  rosidl_runtime_c__String__fini(&msg->controller_version_text);
}

bool
marvin_msgs__msg__RobotInfo__are_equal(const marvin_msgs__msg__RobotInfo * lhs, const marvin_msgs__msg__RobotInfo * rhs)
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
  // robot_type
  if (!rosidl_runtime_c__String__are_equal(
      &(lhs->robot_type), &(rhs->robot_type)))
  {
    return false;
  }
  // controller_version
  if (lhs->controller_version != rhs->controller_version) {
    return false;
  }
  // controller_version_text
  if (!rosidl_runtime_c__String__are_equal(
      &(lhs->controller_version_text), &(rhs->controller_version_text)))
  {
    return false;
  }
  return true;
}

bool
marvin_msgs__msg__RobotInfo__copy(
  const marvin_msgs__msg__RobotInfo * input,
  marvin_msgs__msg__RobotInfo * output)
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
  // robot_type
  if (!rosidl_runtime_c__String__copy(
      &(input->robot_type), &(output->robot_type)))
  {
    return false;
  }
  // controller_version
  output->controller_version = input->controller_version;
  // controller_version_text
  if (!rosidl_runtime_c__String__copy(
      &(input->controller_version_text), &(output->controller_version_text)))
  {
    return false;
  }
  return true;
}

marvin_msgs__msg__RobotInfo *
marvin_msgs__msg__RobotInfo__create()
{
  rcutils_allocator_t allocator = rcutils_get_default_allocator();
  marvin_msgs__msg__RobotInfo * msg = (marvin_msgs__msg__RobotInfo *)allocator.allocate(sizeof(marvin_msgs__msg__RobotInfo), allocator.state);
  if (!msg) {
    return NULL;
  }
  memset(msg, 0, sizeof(marvin_msgs__msg__RobotInfo));
  bool success = marvin_msgs__msg__RobotInfo__init(msg);
  if (!success) {
    allocator.deallocate(msg, allocator.state);
    return NULL;
  }
  return msg;
}

void
marvin_msgs__msg__RobotInfo__destroy(marvin_msgs__msg__RobotInfo * msg)
{
  rcutils_allocator_t allocator = rcutils_get_default_allocator();
  if (msg) {
    marvin_msgs__msg__RobotInfo__fini(msg);
  }
  allocator.deallocate(msg, allocator.state);
}


bool
marvin_msgs__msg__RobotInfo__Sequence__init(marvin_msgs__msg__RobotInfo__Sequence * array, size_t size)
{
  if (!array) {
    return false;
  }
  rcutils_allocator_t allocator = rcutils_get_default_allocator();
  marvin_msgs__msg__RobotInfo * data = NULL;

  if (size) {
    data = (marvin_msgs__msg__RobotInfo *)allocator.zero_allocate(size, sizeof(marvin_msgs__msg__RobotInfo), allocator.state);
    if (!data) {
      return false;
    }
    // initialize all array elements
    size_t i;
    for (i = 0; i < size; ++i) {
      bool success = marvin_msgs__msg__RobotInfo__init(&data[i]);
      if (!success) {
        break;
      }
    }
    if (i < size) {
      // if initialization failed finalize the already initialized array elements
      for (; i > 0; --i) {
        marvin_msgs__msg__RobotInfo__fini(&data[i - 1]);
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
marvin_msgs__msg__RobotInfo__Sequence__fini(marvin_msgs__msg__RobotInfo__Sequence * array)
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
      marvin_msgs__msg__RobotInfo__fini(&array->data[i]);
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

marvin_msgs__msg__RobotInfo__Sequence *
marvin_msgs__msg__RobotInfo__Sequence__create(size_t size)
{
  rcutils_allocator_t allocator = rcutils_get_default_allocator();
  marvin_msgs__msg__RobotInfo__Sequence * array = (marvin_msgs__msg__RobotInfo__Sequence *)allocator.allocate(sizeof(marvin_msgs__msg__RobotInfo__Sequence), allocator.state);
  if (!array) {
    return NULL;
  }
  bool success = marvin_msgs__msg__RobotInfo__Sequence__init(array, size);
  if (!success) {
    allocator.deallocate(array, allocator.state);
    return NULL;
  }
  return array;
}

void
marvin_msgs__msg__RobotInfo__Sequence__destroy(marvin_msgs__msg__RobotInfo__Sequence * array)
{
  rcutils_allocator_t allocator = rcutils_get_default_allocator();
  if (array) {
    marvin_msgs__msg__RobotInfo__Sequence__fini(array);
  }
  allocator.deallocate(array, allocator.state);
}

bool
marvin_msgs__msg__RobotInfo__Sequence__are_equal(const marvin_msgs__msg__RobotInfo__Sequence * lhs, const marvin_msgs__msg__RobotInfo__Sequence * rhs)
{
  if (!lhs || !rhs) {
    return false;
  }
  if (lhs->size != rhs->size) {
    return false;
  }
  for (size_t i = 0; i < lhs->size; ++i) {
    if (!marvin_msgs__msg__RobotInfo__are_equal(&(lhs->data[i]), &(rhs->data[i]))) {
      return false;
    }
  }
  return true;
}

bool
marvin_msgs__msg__RobotInfo__Sequence__copy(
  const marvin_msgs__msg__RobotInfo__Sequence * input,
  marvin_msgs__msg__RobotInfo__Sequence * output)
{
  if (!input || !output) {
    return false;
  }
  if (output->capacity < input->size) {
    const size_t allocation_size =
      input->size * sizeof(marvin_msgs__msg__RobotInfo);
    rcutils_allocator_t allocator = rcutils_get_default_allocator();
    marvin_msgs__msg__RobotInfo * data =
      (marvin_msgs__msg__RobotInfo *)allocator.reallocate(
      output->data, allocation_size, allocator.state);
    if (!data) {
      return false;
    }
    // If reallocation succeeded, memory may or may not have been moved
    // to fulfill the allocation request, invalidating output->data.
    output->data = data;
    for (size_t i = output->capacity; i < input->size; ++i) {
      if (!marvin_msgs__msg__RobotInfo__init(&output->data[i])) {
        // If initialization of any new item fails, roll back
        // all previously initialized items. Existing items
        // in output are to be left unmodified.
        for (; i-- > output->capacity; ) {
          marvin_msgs__msg__RobotInfo__fini(&output->data[i]);
        }
        return false;
      }
    }
    output->capacity = input->size;
  }
  output->size = input->size;
  for (size_t i = 0; i < input->size; ++i) {
    if (!marvin_msgs__msg__RobotInfo__copy(
        &(input->data[i]), &(output->data[i])))
    {
      return false;
    }
  }
  return true;
}
