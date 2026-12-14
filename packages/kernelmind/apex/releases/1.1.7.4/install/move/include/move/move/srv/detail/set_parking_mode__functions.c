// generated from rosidl_generator_c/resource/idl__functions.c.em
// with input from move:srv/SetParkingMode.idl
// generated code does not contain a copyright notice
#include "move/srv/detail/set_parking_mode__functions.h"

#include <assert.h>
#include <stdbool.h>
#include <stdlib.h>
#include <string.h>

#include "rcutils/allocator.h"

bool
move__srv__SetParkingMode_Request__init(move__srv__SetParkingMode_Request * msg)
{
  if (!msg) {
    return false;
  }
  // enable
  return true;
}

void
move__srv__SetParkingMode_Request__fini(move__srv__SetParkingMode_Request * msg)
{
  if (!msg) {
    return;
  }
  // enable
}

bool
move__srv__SetParkingMode_Request__are_equal(const move__srv__SetParkingMode_Request * lhs, const move__srv__SetParkingMode_Request * rhs)
{
  if (!lhs || !rhs) {
    return false;
  }
  // enable
  if (lhs->enable != rhs->enable) {
    return false;
  }
  return true;
}

bool
move__srv__SetParkingMode_Request__copy(
  const move__srv__SetParkingMode_Request * input,
  move__srv__SetParkingMode_Request * output)
{
  if (!input || !output) {
    return false;
  }
  // enable
  output->enable = input->enable;
  return true;
}

move__srv__SetParkingMode_Request *
move__srv__SetParkingMode_Request__create()
{
  rcutils_allocator_t allocator = rcutils_get_default_allocator();
  move__srv__SetParkingMode_Request * msg = (move__srv__SetParkingMode_Request *)allocator.allocate(sizeof(move__srv__SetParkingMode_Request), allocator.state);
  if (!msg) {
    return NULL;
  }
  memset(msg, 0, sizeof(move__srv__SetParkingMode_Request));
  bool success = move__srv__SetParkingMode_Request__init(msg);
  if (!success) {
    allocator.deallocate(msg, allocator.state);
    return NULL;
  }
  return msg;
}

void
move__srv__SetParkingMode_Request__destroy(move__srv__SetParkingMode_Request * msg)
{
  rcutils_allocator_t allocator = rcutils_get_default_allocator();
  if (msg) {
    move__srv__SetParkingMode_Request__fini(msg);
  }
  allocator.deallocate(msg, allocator.state);
}


bool
move__srv__SetParkingMode_Request__Sequence__init(move__srv__SetParkingMode_Request__Sequence * array, size_t size)
{
  if (!array) {
    return false;
  }
  rcutils_allocator_t allocator = rcutils_get_default_allocator();
  move__srv__SetParkingMode_Request * data = NULL;

  if (size) {
    data = (move__srv__SetParkingMode_Request *)allocator.zero_allocate(size, sizeof(move__srv__SetParkingMode_Request), allocator.state);
    if (!data) {
      return false;
    }
    // initialize all array elements
    size_t i;
    for (i = 0; i < size; ++i) {
      bool success = move__srv__SetParkingMode_Request__init(&data[i]);
      if (!success) {
        break;
      }
    }
    if (i < size) {
      // if initialization failed finalize the already initialized array elements
      for (; i > 0; --i) {
        move__srv__SetParkingMode_Request__fini(&data[i - 1]);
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
move__srv__SetParkingMode_Request__Sequence__fini(move__srv__SetParkingMode_Request__Sequence * array)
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
      move__srv__SetParkingMode_Request__fini(&array->data[i]);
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

move__srv__SetParkingMode_Request__Sequence *
move__srv__SetParkingMode_Request__Sequence__create(size_t size)
{
  rcutils_allocator_t allocator = rcutils_get_default_allocator();
  move__srv__SetParkingMode_Request__Sequence * array = (move__srv__SetParkingMode_Request__Sequence *)allocator.allocate(sizeof(move__srv__SetParkingMode_Request__Sequence), allocator.state);
  if (!array) {
    return NULL;
  }
  bool success = move__srv__SetParkingMode_Request__Sequence__init(array, size);
  if (!success) {
    allocator.deallocate(array, allocator.state);
    return NULL;
  }
  return array;
}

void
move__srv__SetParkingMode_Request__Sequence__destroy(move__srv__SetParkingMode_Request__Sequence * array)
{
  rcutils_allocator_t allocator = rcutils_get_default_allocator();
  if (array) {
    move__srv__SetParkingMode_Request__Sequence__fini(array);
  }
  allocator.deallocate(array, allocator.state);
}

bool
move__srv__SetParkingMode_Request__Sequence__are_equal(const move__srv__SetParkingMode_Request__Sequence * lhs, const move__srv__SetParkingMode_Request__Sequence * rhs)
{
  if (!lhs || !rhs) {
    return false;
  }
  if (lhs->size != rhs->size) {
    return false;
  }
  for (size_t i = 0; i < lhs->size; ++i) {
    if (!move__srv__SetParkingMode_Request__are_equal(&(lhs->data[i]), &(rhs->data[i]))) {
      return false;
    }
  }
  return true;
}

bool
move__srv__SetParkingMode_Request__Sequence__copy(
  const move__srv__SetParkingMode_Request__Sequence * input,
  move__srv__SetParkingMode_Request__Sequence * output)
{
  if (!input || !output) {
    return false;
  }
  if (output->capacity < input->size) {
    const size_t allocation_size =
      input->size * sizeof(move__srv__SetParkingMode_Request);
    rcutils_allocator_t allocator = rcutils_get_default_allocator();
    move__srv__SetParkingMode_Request * data =
      (move__srv__SetParkingMode_Request *)allocator.reallocate(
      output->data, allocation_size, allocator.state);
    if (!data) {
      return false;
    }
    // If reallocation succeeded, memory may or may not have been moved
    // to fulfill the allocation request, invalidating output->data.
    output->data = data;
    for (size_t i = output->capacity; i < input->size; ++i) {
      if (!move__srv__SetParkingMode_Request__init(&output->data[i])) {
        // If initialization of any new item fails, roll back
        // all previously initialized items. Existing items
        // in output are to be left unmodified.
        for (; i-- > output->capacity; ) {
          move__srv__SetParkingMode_Request__fini(&output->data[i]);
        }
        return false;
      }
    }
    output->capacity = input->size;
  }
  output->size = input->size;
  for (size_t i = 0; i < input->size; ++i) {
    if (!move__srv__SetParkingMode_Request__copy(
        &(input->data[i]), &(output->data[i])))
    {
      return false;
    }
  }
  return true;
}


// Include directives for member types
// Member `error_msg`
#include "rosidl_runtime_c/string_functions.h"

bool
move__srv__SetParkingMode_Response__init(move__srv__SetParkingMode_Response * msg)
{
  if (!msg) {
    return false;
  }
  // error_code
  // error_msg
  if (!rosidl_runtime_c__String__init(&msg->error_msg)) {
    move__srv__SetParkingMode_Response__fini(msg);
    return false;
  }
  return true;
}

void
move__srv__SetParkingMode_Response__fini(move__srv__SetParkingMode_Response * msg)
{
  if (!msg) {
    return;
  }
  // error_code
  // error_msg
  rosidl_runtime_c__String__fini(&msg->error_msg);
}

bool
move__srv__SetParkingMode_Response__are_equal(const move__srv__SetParkingMode_Response * lhs, const move__srv__SetParkingMode_Response * rhs)
{
  if (!lhs || !rhs) {
    return false;
  }
  // error_code
  if (lhs->error_code != rhs->error_code) {
    return false;
  }
  // error_msg
  if (!rosidl_runtime_c__String__are_equal(
      &(lhs->error_msg), &(rhs->error_msg)))
  {
    return false;
  }
  return true;
}

bool
move__srv__SetParkingMode_Response__copy(
  const move__srv__SetParkingMode_Response * input,
  move__srv__SetParkingMode_Response * output)
{
  if (!input || !output) {
    return false;
  }
  // error_code
  output->error_code = input->error_code;
  // error_msg
  if (!rosidl_runtime_c__String__copy(
      &(input->error_msg), &(output->error_msg)))
  {
    return false;
  }
  return true;
}

move__srv__SetParkingMode_Response *
move__srv__SetParkingMode_Response__create()
{
  rcutils_allocator_t allocator = rcutils_get_default_allocator();
  move__srv__SetParkingMode_Response * msg = (move__srv__SetParkingMode_Response *)allocator.allocate(sizeof(move__srv__SetParkingMode_Response), allocator.state);
  if (!msg) {
    return NULL;
  }
  memset(msg, 0, sizeof(move__srv__SetParkingMode_Response));
  bool success = move__srv__SetParkingMode_Response__init(msg);
  if (!success) {
    allocator.deallocate(msg, allocator.state);
    return NULL;
  }
  return msg;
}

void
move__srv__SetParkingMode_Response__destroy(move__srv__SetParkingMode_Response * msg)
{
  rcutils_allocator_t allocator = rcutils_get_default_allocator();
  if (msg) {
    move__srv__SetParkingMode_Response__fini(msg);
  }
  allocator.deallocate(msg, allocator.state);
}


bool
move__srv__SetParkingMode_Response__Sequence__init(move__srv__SetParkingMode_Response__Sequence * array, size_t size)
{
  if (!array) {
    return false;
  }
  rcutils_allocator_t allocator = rcutils_get_default_allocator();
  move__srv__SetParkingMode_Response * data = NULL;

  if (size) {
    data = (move__srv__SetParkingMode_Response *)allocator.zero_allocate(size, sizeof(move__srv__SetParkingMode_Response), allocator.state);
    if (!data) {
      return false;
    }
    // initialize all array elements
    size_t i;
    for (i = 0; i < size; ++i) {
      bool success = move__srv__SetParkingMode_Response__init(&data[i]);
      if (!success) {
        break;
      }
    }
    if (i < size) {
      // if initialization failed finalize the already initialized array elements
      for (; i > 0; --i) {
        move__srv__SetParkingMode_Response__fini(&data[i - 1]);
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
move__srv__SetParkingMode_Response__Sequence__fini(move__srv__SetParkingMode_Response__Sequence * array)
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
      move__srv__SetParkingMode_Response__fini(&array->data[i]);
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

move__srv__SetParkingMode_Response__Sequence *
move__srv__SetParkingMode_Response__Sequence__create(size_t size)
{
  rcutils_allocator_t allocator = rcutils_get_default_allocator();
  move__srv__SetParkingMode_Response__Sequence * array = (move__srv__SetParkingMode_Response__Sequence *)allocator.allocate(sizeof(move__srv__SetParkingMode_Response__Sequence), allocator.state);
  if (!array) {
    return NULL;
  }
  bool success = move__srv__SetParkingMode_Response__Sequence__init(array, size);
  if (!success) {
    allocator.deallocate(array, allocator.state);
    return NULL;
  }
  return array;
}

void
move__srv__SetParkingMode_Response__Sequence__destroy(move__srv__SetParkingMode_Response__Sequence * array)
{
  rcutils_allocator_t allocator = rcutils_get_default_allocator();
  if (array) {
    move__srv__SetParkingMode_Response__Sequence__fini(array);
  }
  allocator.deallocate(array, allocator.state);
}

bool
move__srv__SetParkingMode_Response__Sequence__are_equal(const move__srv__SetParkingMode_Response__Sequence * lhs, const move__srv__SetParkingMode_Response__Sequence * rhs)
{
  if (!lhs || !rhs) {
    return false;
  }
  if (lhs->size != rhs->size) {
    return false;
  }
  for (size_t i = 0; i < lhs->size; ++i) {
    if (!move__srv__SetParkingMode_Response__are_equal(&(lhs->data[i]), &(rhs->data[i]))) {
      return false;
    }
  }
  return true;
}

bool
move__srv__SetParkingMode_Response__Sequence__copy(
  const move__srv__SetParkingMode_Response__Sequence * input,
  move__srv__SetParkingMode_Response__Sequence * output)
{
  if (!input || !output) {
    return false;
  }
  if (output->capacity < input->size) {
    const size_t allocation_size =
      input->size * sizeof(move__srv__SetParkingMode_Response);
    rcutils_allocator_t allocator = rcutils_get_default_allocator();
    move__srv__SetParkingMode_Response * data =
      (move__srv__SetParkingMode_Response *)allocator.reallocate(
      output->data, allocation_size, allocator.state);
    if (!data) {
      return false;
    }
    // If reallocation succeeded, memory may or may not have been moved
    // to fulfill the allocation request, invalidating output->data.
    output->data = data;
    for (size_t i = output->capacity; i < input->size; ++i) {
      if (!move__srv__SetParkingMode_Response__init(&output->data[i])) {
        // If initialization of any new item fails, roll back
        // all previously initialized items. Existing items
        // in output are to be left unmodified.
        for (; i-- > output->capacity; ) {
          move__srv__SetParkingMode_Response__fini(&output->data[i]);
        }
        return false;
      }
    }
    output->capacity = input->size;
  }
  output->size = input->size;
  for (size_t i = 0; i < input->size; ++i) {
    if (!move__srv__SetParkingMode_Response__copy(
        &(input->data[i]), &(output->data[i])))
    {
      return false;
    }
  }
  return true;
}
