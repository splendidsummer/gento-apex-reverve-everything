// generated from rosidl_generator_c/resource/idl__functions.c.em
// with input from marvin_msgs:msg/IKRequest.idl
// generated code does not contain a copyright notice
#include "marvin_msgs/msg/detail/ik_request__functions.h"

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
// Member `left_elbow_pose`
// Member `right_elbow_pose`
// Member `torso_pose`
// Member `head_pose`
// Member `pelvis_pose`
// Member `left_foot_pose`
// Member `right_foot_pose`
// Member `left_knee_pose`
// Member `right_knee_pose`
#include "geometry_msgs/msg/detail/pose__functions.h"
// Member `joint_state`
#include "sensor_msgs/msg/detail/joint_state__functions.h"

bool
marvin_msgs__msg__IKRequest__init(marvin_msgs__msg__IKRequest * msg)
{
  if (!msg) {
    return false;
  }
  // header
  if (!std_msgs__msg__Header__init(&msg->header)) {
    marvin_msgs__msg__IKRequest__fini(msg);
    return false;
  }
  // left_hand_pose
  if (!geometry_msgs__msg__Pose__init(&msg->left_hand_pose)) {
    marvin_msgs__msg__IKRequest__fini(msg);
    return false;
  }
  // right_hand_pose
  if (!geometry_msgs__msg__Pose__init(&msg->right_hand_pose)) {
    marvin_msgs__msg__IKRequest__fini(msg);
    return false;
  }
  // left_elbow_pose
  if (!geometry_msgs__msg__Pose__init(&msg->left_elbow_pose)) {
    marvin_msgs__msg__IKRequest__fini(msg);
    return false;
  }
  // right_elbow_pose
  if (!geometry_msgs__msg__Pose__init(&msg->right_elbow_pose)) {
    marvin_msgs__msg__IKRequest__fini(msg);
    return false;
  }
  // torso_pose
  if (!geometry_msgs__msg__Pose__init(&msg->torso_pose)) {
    marvin_msgs__msg__IKRequest__fini(msg);
    return false;
  }
  // head_pose
  if (!geometry_msgs__msg__Pose__init(&msg->head_pose)) {
    marvin_msgs__msg__IKRequest__fini(msg);
    return false;
  }
  // pelvis_pose
  if (!geometry_msgs__msg__Pose__init(&msg->pelvis_pose)) {
    marvin_msgs__msg__IKRequest__fini(msg);
    return false;
  }
  // left_foot_pose
  if (!geometry_msgs__msg__Pose__init(&msg->left_foot_pose)) {
    marvin_msgs__msg__IKRequest__fini(msg);
    return false;
  }
  // right_foot_pose
  if (!geometry_msgs__msg__Pose__init(&msg->right_foot_pose)) {
    marvin_msgs__msg__IKRequest__fini(msg);
    return false;
  }
  // left_knee_pose
  if (!geometry_msgs__msg__Pose__init(&msg->left_knee_pose)) {
    marvin_msgs__msg__IKRequest__fini(msg);
    return false;
  }
  // right_knee_pose
  if (!geometry_msgs__msg__Pose__init(&msg->right_knee_pose)) {
    marvin_msgs__msg__IKRequest__fini(msg);
    return false;
  }
  // available
  // joint_state
  if (!sensor_msgs__msg__JointState__init(&msg->joint_state)) {
    marvin_msgs__msg__IKRequest__fini(msg);
    return false;
  }
  return true;
}

void
marvin_msgs__msg__IKRequest__fini(marvin_msgs__msg__IKRequest * msg)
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
  // left_elbow_pose
  geometry_msgs__msg__Pose__fini(&msg->left_elbow_pose);
  // right_elbow_pose
  geometry_msgs__msg__Pose__fini(&msg->right_elbow_pose);
  // torso_pose
  geometry_msgs__msg__Pose__fini(&msg->torso_pose);
  // head_pose
  geometry_msgs__msg__Pose__fini(&msg->head_pose);
  // pelvis_pose
  geometry_msgs__msg__Pose__fini(&msg->pelvis_pose);
  // left_foot_pose
  geometry_msgs__msg__Pose__fini(&msg->left_foot_pose);
  // right_foot_pose
  geometry_msgs__msg__Pose__fini(&msg->right_foot_pose);
  // left_knee_pose
  geometry_msgs__msg__Pose__fini(&msg->left_knee_pose);
  // right_knee_pose
  geometry_msgs__msg__Pose__fini(&msg->right_knee_pose);
  // available
  // joint_state
  sensor_msgs__msg__JointState__fini(&msg->joint_state);
}

bool
marvin_msgs__msg__IKRequest__are_equal(const marvin_msgs__msg__IKRequest * lhs, const marvin_msgs__msg__IKRequest * rhs)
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
  // left_elbow_pose
  if (!geometry_msgs__msg__Pose__are_equal(
      &(lhs->left_elbow_pose), &(rhs->left_elbow_pose)))
  {
    return false;
  }
  // right_elbow_pose
  if (!geometry_msgs__msg__Pose__are_equal(
      &(lhs->right_elbow_pose), &(rhs->right_elbow_pose)))
  {
    return false;
  }
  // torso_pose
  if (!geometry_msgs__msg__Pose__are_equal(
      &(lhs->torso_pose), &(rhs->torso_pose)))
  {
    return false;
  }
  // head_pose
  if (!geometry_msgs__msg__Pose__are_equal(
      &(lhs->head_pose), &(rhs->head_pose)))
  {
    return false;
  }
  // pelvis_pose
  if (!geometry_msgs__msg__Pose__are_equal(
      &(lhs->pelvis_pose), &(rhs->pelvis_pose)))
  {
    return false;
  }
  // left_foot_pose
  if (!geometry_msgs__msg__Pose__are_equal(
      &(lhs->left_foot_pose), &(rhs->left_foot_pose)))
  {
    return false;
  }
  // right_foot_pose
  if (!geometry_msgs__msg__Pose__are_equal(
      &(lhs->right_foot_pose), &(rhs->right_foot_pose)))
  {
    return false;
  }
  // left_knee_pose
  if (!geometry_msgs__msg__Pose__are_equal(
      &(lhs->left_knee_pose), &(rhs->left_knee_pose)))
  {
    return false;
  }
  // right_knee_pose
  if (!geometry_msgs__msg__Pose__are_equal(
      &(lhs->right_knee_pose), &(rhs->right_knee_pose)))
  {
    return false;
  }
  // available
  for (size_t i = 0; i < 11; ++i) {
    if (lhs->available[i] != rhs->available[i]) {
      return false;
    }
  }
  // joint_state
  if (!sensor_msgs__msg__JointState__are_equal(
      &(lhs->joint_state), &(rhs->joint_state)))
  {
    return false;
  }
  return true;
}

bool
marvin_msgs__msg__IKRequest__copy(
  const marvin_msgs__msg__IKRequest * input,
  marvin_msgs__msg__IKRequest * output)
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
  // left_elbow_pose
  if (!geometry_msgs__msg__Pose__copy(
      &(input->left_elbow_pose), &(output->left_elbow_pose)))
  {
    return false;
  }
  // right_elbow_pose
  if (!geometry_msgs__msg__Pose__copy(
      &(input->right_elbow_pose), &(output->right_elbow_pose)))
  {
    return false;
  }
  // torso_pose
  if (!geometry_msgs__msg__Pose__copy(
      &(input->torso_pose), &(output->torso_pose)))
  {
    return false;
  }
  // head_pose
  if (!geometry_msgs__msg__Pose__copy(
      &(input->head_pose), &(output->head_pose)))
  {
    return false;
  }
  // pelvis_pose
  if (!geometry_msgs__msg__Pose__copy(
      &(input->pelvis_pose), &(output->pelvis_pose)))
  {
    return false;
  }
  // left_foot_pose
  if (!geometry_msgs__msg__Pose__copy(
      &(input->left_foot_pose), &(output->left_foot_pose)))
  {
    return false;
  }
  // right_foot_pose
  if (!geometry_msgs__msg__Pose__copy(
      &(input->right_foot_pose), &(output->right_foot_pose)))
  {
    return false;
  }
  // left_knee_pose
  if (!geometry_msgs__msg__Pose__copy(
      &(input->left_knee_pose), &(output->left_knee_pose)))
  {
    return false;
  }
  // right_knee_pose
  if (!geometry_msgs__msg__Pose__copy(
      &(input->right_knee_pose), &(output->right_knee_pose)))
  {
    return false;
  }
  // available
  for (size_t i = 0; i < 11; ++i) {
    output->available[i] = input->available[i];
  }
  // joint_state
  if (!sensor_msgs__msg__JointState__copy(
      &(input->joint_state), &(output->joint_state)))
  {
    return false;
  }
  return true;
}

marvin_msgs__msg__IKRequest *
marvin_msgs__msg__IKRequest__create()
{
  rcutils_allocator_t allocator = rcutils_get_default_allocator();
  marvin_msgs__msg__IKRequest * msg = (marvin_msgs__msg__IKRequest *)allocator.allocate(sizeof(marvin_msgs__msg__IKRequest), allocator.state);
  if (!msg) {
    return NULL;
  }
  memset(msg, 0, sizeof(marvin_msgs__msg__IKRequest));
  bool success = marvin_msgs__msg__IKRequest__init(msg);
  if (!success) {
    allocator.deallocate(msg, allocator.state);
    return NULL;
  }
  return msg;
}

void
marvin_msgs__msg__IKRequest__destroy(marvin_msgs__msg__IKRequest * msg)
{
  rcutils_allocator_t allocator = rcutils_get_default_allocator();
  if (msg) {
    marvin_msgs__msg__IKRequest__fini(msg);
  }
  allocator.deallocate(msg, allocator.state);
}


bool
marvin_msgs__msg__IKRequest__Sequence__init(marvin_msgs__msg__IKRequest__Sequence * array, size_t size)
{
  if (!array) {
    return false;
  }
  rcutils_allocator_t allocator = rcutils_get_default_allocator();
  marvin_msgs__msg__IKRequest * data = NULL;

  if (size) {
    data = (marvin_msgs__msg__IKRequest *)allocator.zero_allocate(size, sizeof(marvin_msgs__msg__IKRequest), allocator.state);
    if (!data) {
      return false;
    }
    // initialize all array elements
    size_t i;
    for (i = 0; i < size; ++i) {
      bool success = marvin_msgs__msg__IKRequest__init(&data[i]);
      if (!success) {
        break;
      }
    }
    if (i < size) {
      // if initialization failed finalize the already initialized array elements
      for (; i > 0; --i) {
        marvin_msgs__msg__IKRequest__fini(&data[i - 1]);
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
marvin_msgs__msg__IKRequest__Sequence__fini(marvin_msgs__msg__IKRequest__Sequence * array)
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
      marvin_msgs__msg__IKRequest__fini(&array->data[i]);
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

marvin_msgs__msg__IKRequest__Sequence *
marvin_msgs__msg__IKRequest__Sequence__create(size_t size)
{
  rcutils_allocator_t allocator = rcutils_get_default_allocator();
  marvin_msgs__msg__IKRequest__Sequence * array = (marvin_msgs__msg__IKRequest__Sequence *)allocator.allocate(sizeof(marvin_msgs__msg__IKRequest__Sequence), allocator.state);
  if (!array) {
    return NULL;
  }
  bool success = marvin_msgs__msg__IKRequest__Sequence__init(array, size);
  if (!success) {
    allocator.deallocate(array, allocator.state);
    return NULL;
  }
  return array;
}

void
marvin_msgs__msg__IKRequest__Sequence__destroy(marvin_msgs__msg__IKRequest__Sequence * array)
{
  rcutils_allocator_t allocator = rcutils_get_default_allocator();
  if (array) {
    marvin_msgs__msg__IKRequest__Sequence__fini(array);
  }
  allocator.deallocate(array, allocator.state);
}

bool
marvin_msgs__msg__IKRequest__Sequence__are_equal(const marvin_msgs__msg__IKRequest__Sequence * lhs, const marvin_msgs__msg__IKRequest__Sequence * rhs)
{
  if (!lhs || !rhs) {
    return false;
  }
  if (lhs->size != rhs->size) {
    return false;
  }
  for (size_t i = 0; i < lhs->size; ++i) {
    if (!marvin_msgs__msg__IKRequest__are_equal(&(lhs->data[i]), &(rhs->data[i]))) {
      return false;
    }
  }
  return true;
}

bool
marvin_msgs__msg__IKRequest__Sequence__copy(
  const marvin_msgs__msg__IKRequest__Sequence * input,
  marvin_msgs__msg__IKRequest__Sequence * output)
{
  if (!input || !output) {
    return false;
  }
  if (output->capacity < input->size) {
    const size_t allocation_size =
      input->size * sizeof(marvin_msgs__msg__IKRequest);
    rcutils_allocator_t allocator = rcutils_get_default_allocator();
    marvin_msgs__msg__IKRequest * data =
      (marvin_msgs__msg__IKRequest *)allocator.reallocate(
      output->data, allocation_size, allocator.state);
    if (!data) {
      return false;
    }
    // If reallocation succeeded, memory may or may not have been moved
    // to fulfill the allocation request, invalidating output->data.
    output->data = data;
    for (size_t i = output->capacity; i < input->size; ++i) {
      if (!marvin_msgs__msg__IKRequest__init(&output->data[i])) {
        // If initialization of any new item fails, roll back
        // all previously initialized items. Existing items
        // in output are to be left unmodified.
        for (; i-- > output->capacity; ) {
          marvin_msgs__msg__IKRequest__fini(&output->data[i]);
        }
        return false;
      }
    }
    output->capacity = input->size;
  }
  output->size = input->size;
  for (size_t i = 0; i < input->size; ++i) {
    if (!marvin_msgs__msg__IKRequest__copy(
        &(input->data[i]), &(output->data[i])))
    {
      return false;
    }
  }
  return true;
}
