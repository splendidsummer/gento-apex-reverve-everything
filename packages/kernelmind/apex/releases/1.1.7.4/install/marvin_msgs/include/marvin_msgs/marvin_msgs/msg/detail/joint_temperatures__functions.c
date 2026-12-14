// generated from rosidl_generator_c/resource/idl__functions.c.em
// with input from marvin_msgs:msg/JointTemperatures.idl
// generated code does not contain a copyright notice
#include "marvin_msgs/msg/detail/joint_temperatures__functions.h"

#include <assert.h>
#include <stdbool.h>
#include <stdlib.h>
#include <string.h>

#include "rcutils/allocator.h"


// Include directives for member types
// Member `header`
#include "std_msgs/msg/detail/header__functions.h"
// Member `name`
#include "rosidl_runtime_c/string_functions.h"
// Member `temperature`
#include "rosidl_runtime_c/primitives_sequence_functions.h"

bool
marvin_msgs__msg__JointTemperatures__init(marvin_msgs__msg__JointTemperatures * msg)
{
  if (!msg) {
    return false;
  }
  // header
  if (!std_msgs__msg__Header__init(&msg->header)) {
    marvin_msgs__msg__JointTemperatures__fini(msg);
    return false;
  }
  // name
  if (!rosidl_runtime_c__String__Sequence__init(&msg->name, 0)) {
    marvin_msgs__msg__JointTemperatures__fini(msg);
    return false;
  }
  // temperature
  if (!rosidl_runtime_c__int8__Sequence__init(&msg->temperature, 0)) {
    marvin_msgs__msg__JointTemperatures__fini(msg);
    return false;
  }
  return true;
}

void
marvin_msgs__msg__JointTemperatures__fini(marvin_msgs__msg__JointTemperatures * msg)
{
  if (!msg) {
    return;
  }
  // header
  std_msgs__msg__Header__fini(&msg->header);
  // name
  rosidl_runtime_c__String__Sequence__fini(&msg->name);
  // temperature
  rosidl_runtime_c__int8__Sequence__fini(&msg->temperature);
}

bool
marvin_msgs__msg__JointTemperatures__are_equal(const marvin_msgs__msg__JointTemperatures * lhs, const marvin_msgs__msg__JointTemperatures * rhs)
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
  // name
  if (!rosidl_runtime_c__String__Sequence__are_equal(
      &(lhs->name), &(rhs->name)))
  {
    return false;
  }
  // temperature
  if (!rosidl_runtime_c__int8__Sequence__are_equal(
      &(lhs->temperature), &(rhs->temperature)))
  {
    return false;
  }
  return true;
}

bool
marvin_msgs__msg__JointTemperatures__copy(
  const marvin_msgs__msg__JointTemperatures * input,
  marvin_msgs__msg__JointTemperatures * output)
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
  // name
  if (!rosidl_runtime_c__String__Sequence__copy(
      &(input->name), &(output->name)))
  {
    return false;
  }
  // temperature
  if (!rosidl_runtime_c__int8__Sequence__copy(
      &(input->temperature), &(output->temperature)))
  {
    return false;
  }
  return true;
}

marvin_msgs__msg__JointTemperatures *
marvin_msgs__msg__JointTemperatures__create()
{
  rcutils_allocator_t allocator = rcutils_get_default_allocator();
  marvin_msgs__msg__JointTemperatures * msg = (marvin_msgs__msg__JointTemperatures *)allocator.allocate(sizeof(marvin_msgs__msg__JointTemperatures), allocator.state);
  if (!msg) {
    return NULL;
  }
  memset(msg, 0, sizeof(marvin_msgs__msg__JointTemperatures));
  bool success = marvin_msgs__msg__JointTemperatures__init(msg);
  if (!success) {
    allocator.deallocate(msg, allocator.state);
    return NULL;
  }
  return msg;
}

void
marvin_msgs__msg__JointTemperatures__destroy(marvin_msgs__msg__JointTemperatures * msg)
{
  rcutils_allocator_t allocator = rcutils_get_default_allocator();
  if (msg) {
    marvin_msgs__msg__JointTemperatures__fini(msg);
  }
  allocator.deallocate(msg, allocator.state);
}


bool
marvin_msgs__msg__JointTemperatures__Sequence__init(marvin_msgs__msg__JointTemperatures__Sequence * array, size_t size)
{
  if (!array) {
    return false;
  }
  rcutils_allocator_t allocator = rcutils_get_default_allocator();
  marvin_msgs__msg__JointTemperatures * data = NULL;

  if (size) {
    data = (marvin_msgs__msg__JointTemperatures *)allocator.zero_allocate(size, sizeof(marvin_msgs__msg__JointTemperatures), allocator.state);
    if (!data) {
      return false;
    }
    // initialize all array elements
    size_t i;
    for (i = 0; i < size; ++i) {
      bool success = marvin_msgs__msg__JointTemperatures__init(&data[i]);
      if (!success) {
        break;
      }
    }
    if (i < size) {
      // if initialization failed finalize the already initialized array elements
      for (; i > 0; --i) {
        marvin_msgs__msg__JointTemperatures__fini(&data[i - 1]);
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
marvin_msgs__msg__JointTemperatures__Sequence__fini(marvin_msgs__msg__JointTemperatures__Sequence * array)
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
      marvin_msgs__msg__JointTemperatures__fini(&array->data[i]);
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

marvin_msgs__msg__JointTemperatures__Sequence *
marvin_msgs__msg__JointTemperatures__Sequence__create(size_t size)
{
  rcutils_allocator_t allocator = rcutils_get_default_allocator();
  marvin_msgs__msg__JointTemperatures__Sequence * array = (marvin_msgs__msg__JointTemperatures__Sequence *)allocator.allocate(sizeof(marvin_msgs__msg__JointTemperatures__Sequence), allocator.state);
  if (!array) {
    return NULL;
  }
  bool success = marvin_msgs__msg__JointTemperatures__Sequence__init(array, size);
  if (!success) {
    allocator.deallocate(array, allocator.state);
    return NULL;
  }
  return array;
}

void
marvin_msgs__msg__JointTemperatures__Sequence__destroy(marvin_msgs__msg__JointTemperatures__Sequence * array)
{
  rcutils_allocator_t allocator = rcutils_get_default_allocator();
  if (array) {
    marvin_msgs__msg__JointTemperatures__Sequence__fini(array);
  }
  allocator.deallocate(array, allocator.state);
}

bool
marvin_msgs__msg__JointTemperatures__Sequence__are_equal(const marvin_msgs__msg__JointTemperatures__Sequence * lhs, const marvin_msgs__msg__JointTemperatures__Sequence * rhs)
{
  if (!lhs || !rhs) {
    return false;
  }
  if (lhs->size != rhs->size) {
    return false;
  }
  for (size_t i = 0; i < lhs->size; ++i) {
    if (!marvin_msgs__msg__JointTemperatures__are_equal(&(lhs->data[i]), &(rhs->data[i]))) {
      return false;
    }
  }
  return true;
}

bool
marvin_msgs__msg__JointTemperatures__Sequence__copy(
  const marvin_msgs__msg__JointTemperatures__Sequence * input,
  marvin_msgs__msg__JointTemperatures__Sequence * output)
{
  if (!input || !output) {
    return false;
  }
  if (output->capacity < input->size) {
    const size_t allocation_size =
      input->size * sizeof(marvin_msgs__msg__JointTemperatures);
    rcutils_allocator_t allocator = rcutils_get_default_allocator();
    marvin_msgs__msg__JointTemperatures * data =
      (marvin_msgs__msg__JointTemperatures *)allocator.reallocate(
      output->data, allocation_size, allocator.state);
    if (!data) {
      return false;
    }
    // If reallocation succeeded, memory may or may not have been moved
    // to fulfill the allocation request, invalidating output->data.
    output->data = data;
    for (size_t i = output->capacity; i < input->size; ++i) {
      if (!marvin_msgs__msg__JointTemperatures__init(&output->data[i])) {
        // If initialization of any new item fails, roll back
        // all previously initialized items. Existing items
        // in output are to be left unmodified.
        for (; i-- > output->capacity; ) {
          marvin_msgs__msg__JointTemperatures__fini(&output->data[i]);
        }
        return false;
      }
    }
    output->capacity = input->size;
  }
  output->size = input->size;
  for (size_t i = 0; i < input->size; ++i) {
    if (!marvin_msgs__msg__JointTemperatures__copy(
        &(input->data[i]), &(output->data[i])))
    {
      return false;
    }
  }
  return true;
}
