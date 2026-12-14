// generated from rosidl_typesupport_introspection_c/resource/idl__type_support.c.em
// with input from marvin_msgs:srv/MoveJ.idl
// generated code does not contain a copyright notice

#include <stddef.h>
#include "marvin_msgs/srv/detail/move_j__rosidl_typesupport_introspection_c.h"
#include "marvin_msgs/msg/rosidl_typesupport_introspection_c__visibility_control.h"
#include "rosidl_typesupport_introspection_c/field_types.h"
#include "rosidl_typesupport_introspection_c/identifier.h"
#include "rosidl_typesupport_introspection_c/message_introspection.h"
#include "marvin_msgs/srv/detail/move_j__functions.h"
#include "marvin_msgs/srv/detail/move_j__struct.h"


#ifdef __cplusplus
extern "C"
{
#endif

void marvin_msgs__srv__MoveJ_Request__rosidl_typesupport_introspection_c__MoveJ_Request_init_function(
  void * message_memory, enum rosidl_runtime_c__message_initialization _init)
{
  // TODO(karsten1987): initializers are not yet implemented for typesupport c
  // see https://github.com/ros2/ros2/issues/397
  (void) _init;
  marvin_msgs__srv__MoveJ_Request__init(message_memory);
}

void marvin_msgs__srv__MoveJ_Request__rosidl_typesupport_introspection_c__MoveJ_Request_fini_function(void * message_memory)
{
  marvin_msgs__srv__MoveJ_Request__fini(message_memory);
}

size_t marvin_msgs__srv__MoveJ_Request__rosidl_typesupport_introspection_c__size_function__MoveJ_Request__joint_values(
  const void * untyped_member)
{
  (void)untyped_member;
  return 14;
}

const void * marvin_msgs__srv__MoveJ_Request__rosidl_typesupport_introspection_c__get_const_function__MoveJ_Request__joint_values(
  const void * untyped_member, size_t index)
{
  const double * member =
    (const double *)(untyped_member);
  return &member[index];
}

void * marvin_msgs__srv__MoveJ_Request__rosidl_typesupport_introspection_c__get_function__MoveJ_Request__joint_values(
  void * untyped_member, size_t index)
{
  double * member =
    (double *)(untyped_member);
  return &member[index];
}

void marvin_msgs__srv__MoveJ_Request__rosidl_typesupport_introspection_c__fetch_function__MoveJ_Request__joint_values(
  const void * untyped_member, size_t index, void * untyped_value)
{
  const double * item =
    ((const double *)
    marvin_msgs__srv__MoveJ_Request__rosidl_typesupport_introspection_c__get_const_function__MoveJ_Request__joint_values(untyped_member, index));
  double * value =
    (double *)(untyped_value);
  *value = *item;
}

void marvin_msgs__srv__MoveJ_Request__rosidl_typesupport_introspection_c__assign_function__MoveJ_Request__joint_values(
  void * untyped_member, size_t index, const void * untyped_value)
{
  double * item =
    ((double *)
    marvin_msgs__srv__MoveJ_Request__rosidl_typesupport_introspection_c__get_function__MoveJ_Request__joint_values(untyped_member, index));
  const double * value =
    (const double *)(untyped_value);
  *item = *value;
}

static rosidl_typesupport_introspection_c__MessageMember marvin_msgs__srv__MoveJ_Request__rosidl_typesupport_introspection_c__MoveJ_Request_message_member_array[1] = {
  {
    "joint_values",  // name
    rosidl_typesupport_introspection_c__ROS_TYPE_DOUBLE,  // type
    0,  // upper bound of string
    NULL,  // members of sub message
    true,  // is array
    14,  // array size
    false,  // is upper bound
    offsetof(marvin_msgs__srv__MoveJ_Request, joint_values),  // bytes offset in struct
    NULL,  // default value
    marvin_msgs__srv__MoveJ_Request__rosidl_typesupport_introspection_c__size_function__MoveJ_Request__joint_values,  // size() function pointer
    marvin_msgs__srv__MoveJ_Request__rosidl_typesupport_introspection_c__get_const_function__MoveJ_Request__joint_values,  // get_const(index) function pointer
    marvin_msgs__srv__MoveJ_Request__rosidl_typesupport_introspection_c__get_function__MoveJ_Request__joint_values,  // get(index) function pointer
    marvin_msgs__srv__MoveJ_Request__rosidl_typesupport_introspection_c__fetch_function__MoveJ_Request__joint_values,  // fetch(index, &value) function pointer
    marvin_msgs__srv__MoveJ_Request__rosidl_typesupport_introspection_c__assign_function__MoveJ_Request__joint_values,  // assign(index, value) function pointer
    NULL  // resize(index) function pointer
  }
};

static const rosidl_typesupport_introspection_c__MessageMembers marvin_msgs__srv__MoveJ_Request__rosidl_typesupport_introspection_c__MoveJ_Request_message_members = {
  "marvin_msgs__srv",  // message namespace
  "MoveJ_Request",  // message name
  1,  // number of fields
  sizeof(marvin_msgs__srv__MoveJ_Request),
  marvin_msgs__srv__MoveJ_Request__rosidl_typesupport_introspection_c__MoveJ_Request_message_member_array,  // message members
  marvin_msgs__srv__MoveJ_Request__rosidl_typesupport_introspection_c__MoveJ_Request_init_function,  // function to initialize message memory (memory has to be allocated)
  marvin_msgs__srv__MoveJ_Request__rosidl_typesupport_introspection_c__MoveJ_Request_fini_function  // function to terminate message instance (will not free memory)
};

// this is not const since it must be initialized on first access
// since C does not allow non-integral compile-time constants
static rosidl_message_type_support_t marvin_msgs__srv__MoveJ_Request__rosidl_typesupport_introspection_c__MoveJ_Request_message_type_support_handle = {
  0,
  &marvin_msgs__srv__MoveJ_Request__rosidl_typesupport_introspection_c__MoveJ_Request_message_members,
  get_message_typesupport_handle_function,
};

ROSIDL_TYPESUPPORT_INTROSPECTION_C_EXPORT_marvin_msgs
const rosidl_message_type_support_t *
ROSIDL_TYPESUPPORT_INTERFACE__MESSAGE_SYMBOL_NAME(rosidl_typesupport_introspection_c, marvin_msgs, srv, MoveJ_Request)() {
  if (!marvin_msgs__srv__MoveJ_Request__rosidl_typesupport_introspection_c__MoveJ_Request_message_type_support_handle.typesupport_identifier) {
    marvin_msgs__srv__MoveJ_Request__rosidl_typesupport_introspection_c__MoveJ_Request_message_type_support_handle.typesupport_identifier =
      rosidl_typesupport_introspection_c__identifier;
  }
  return &marvin_msgs__srv__MoveJ_Request__rosidl_typesupport_introspection_c__MoveJ_Request_message_type_support_handle;
}
#ifdef __cplusplus
}
#endif

// already included above
// #include <stddef.h>
// already included above
// #include "marvin_msgs/srv/detail/move_j__rosidl_typesupport_introspection_c.h"
// already included above
// #include "marvin_msgs/msg/rosidl_typesupport_introspection_c__visibility_control.h"
// already included above
// #include "rosidl_typesupport_introspection_c/field_types.h"
// already included above
// #include "rosidl_typesupport_introspection_c/identifier.h"
// already included above
// #include "rosidl_typesupport_introspection_c/message_introspection.h"
// already included above
// #include "marvin_msgs/srv/detail/move_j__functions.h"
// already included above
// #include "marvin_msgs/srv/detail/move_j__struct.h"


#ifdef __cplusplus
extern "C"
{
#endif

void marvin_msgs__srv__MoveJ_Response__rosidl_typesupport_introspection_c__MoveJ_Response_init_function(
  void * message_memory, enum rosidl_runtime_c__message_initialization _init)
{
  // TODO(karsten1987): initializers are not yet implemented for typesupport c
  // see https://github.com/ros2/ros2/issues/397
  (void) _init;
  marvin_msgs__srv__MoveJ_Response__init(message_memory);
}

void marvin_msgs__srv__MoveJ_Response__rosidl_typesupport_introspection_c__MoveJ_Response_fini_function(void * message_memory)
{
  marvin_msgs__srv__MoveJ_Response__fini(message_memory);
}

static rosidl_typesupport_introspection_c__MessageMember marvin_msgs__srv__MoveJ_Response__rosidl_typesupport_introspection_c__MoveJ_Response_message_member_array[1] = {
  {
    "success",  // name
    rosidl_typesupport_introspection_c__ROS_TYPE_BOOLEAN,  // type
    0,  // upper bound of string
    NULL,  // members of sub message
    false,  // is array
    0,  // array size
    false,  // is upper bound
    offsetof(marvin_msgs__srv__MoveJ_Response, success),  // bytes offset in struct
    NULL,  // default value
    NULL,  // size() function pointer
    NULL,  // get_const(index) function pointer
    NULL,  // get(index) function pointer
    NULL,  // fetch(index, &value) function pointer
    NULL,  // assign(index, value) function pointer
    NULL  // resize(index) function pointer
  }
};

static const rosidl_typesupport_introspection_c__MessageMembers marvin_msgs__srv__MoveJ_Response__rosidl_typesupport_introspection_c__MoveJ_Response_message_members = {
  "marvin_msgs__srv",  // message namespace
  "MoveJ_Response",  // message name
  1,  // number of fields
  sizeof(marvin_msgs__srv__MoveJ_Response),
  marvin_msgs__srv__MoveJ_Response__rosidl_typesupport_introspection_c__MoveJ_Response_message_member_array,  // message members
  marvin_msgs__srv__MoveJ_Response__rosidl_typesupport_introspection_c__MoveJ_Response_init_function,  // function to initialize message memory (memory has to be allocated)
  marvin_msgs__srv__MoveJ_Response__rosidl_typesupport_introspection_c__MoveJ_Response_fini_function  // function to terminate message instance (will not free memory)
};

// this is not const since it must be initialized on first access
// since C does not allow non-integral compile-time constants
static rosidl_message_type_support_t marvin_msgs__srv__MoveJ_Response__rosidl_typesupport_introspection_c__MoveJ_Response_message_type_support_handle = {
  0,
  &marvin_msgs__srv__MoveJ_Response__rosidl_typesupport_introspection_c__MoveJ_Response_message_members,
  get_message_typesupport_handle_function,
};

ROSIDL_TYPESUPPORT_INTROSPECTION_C_EXPORT_marvin_msgs
const rosidl_message_type_support_t *
ROSIDL_TYPESUPPORT_INTERFACE__MESSAGE_SYMBOL_NAME(rosidl_typesupport_introspection_c, marvin_msgs, srv, MoveJ_Response)() {
  if (!marvin_msgs__srv__MoveJ_Response__rosidl_typesupport_introspection_c__MoveJ_Response_message_type_support_handle.typesupport_identifier) {
    marvin_msgs__srv__MoveJ_Response__rosidl_typesupport_introspection_c__MoveJ_Response_message_type_support_handle.typesupport_identifier =
      rosidl_typesupport_introspection_c__identifier;
  }
  return &marvin_msgs__srv__MoveJ_Response__rosidl_typesupport_introspection_c__MoveJ_Response_message_type_support_handle;
}
#ifdef __cplusplus
}
#endif

#include "rosidl_runtime_c/service_type_support_struct.h"
// already included above
// #include "marvin_msgs/msg/rosidl_typesupport_introspection_c__visibility_control.h"
// already included above
// #include "marvin_msgs/srv/detail/move_j__rosidl_typesupport_introspection_c.h"
// already included above
// #include "rosidl_typesupport_introspection_c/identifier.h"
#include "rosidl_typesupport_introspection_c/service_introspection.h"

// this is intentionally not const to allow initialization later to prevent an initialization race
static rosidl_typesupport_introspection_c__ServiceMembers marvin_msgs__srv__detail__move_j__rosidl_typesupport_introspection_c__MoveJ_service_members = {
  "marvin_msgs__srv",  // service namespace
  "MoveJ",  // service name
  // these two fields are initialized below on the first access
  NULL,  // request message
  // marvin_msgs__srv__detail__move_j__rosidl_typesupport_introspection_c__MoveJ_Request_message_type_support_handle,
  NULL  // response message
  // marvin_msgs__srv__detail__move_j__rosidl_typesupport_introspection_c__MoveJ_Response_message_type_support_handle
};

static rosidl_service_type_support_t marvin_msgs__srv__detail__move_j__rosidl_typesupport_introspection_c__MoveJ_service_type_support_handle = {
  0,
  &marvin_msgs__srv__detail__move_j__rosidl_typesupport_introspection_c__MoveJ_service_members,
  get_service_typesupport_handle_function,
};

// Forward declaration of request/response type support functions
const rosidl_message_type_support_t *
ROSIDL_TYPESUPPORT_INTERFACE__MESSAGE_SYMBOL_NAME(rosidl_typesupport_introspection_c, marvin_msgs, srv, MoveJ_Request)();

const rosidl_message_type_support_t *
ROSIDL_TYPESUPPORT_INTERFACE__MESSAGE_SYMBOL_NAME(rosidl_typesupport_introspection_c, marvin_msgs, srv, MoveJ_Response)();

ROSIDL_TYPESUPPORT_INTROSPECTION_C_EXPORT_marvin_msgs
const rosidl_service_type_support_t *
ROSIDL_TYPESUPPORT_INTERFACE__SERVICE_SYMBOL_NAME(rosidl_typesupport_introspection_c, marvin_msgs, srv, MoveJ)() {
  if (!marvin_msgs__srv__detail__move_j__rosidl_typesupport_introspection_c__MoveJ_service_type_support_handle.typesupport_identifier) {
    marvin_msgs__srv__detail__move_j__rosidl_typesupport_introspection_c__MoveJ_service_type_support_handle.typesupport_identifier =
      rosidl_typesupport_introspection_c__identifier;
  }
  rosidl_typesupport_introspection_c__ServiceMembers * service_members =
    (rosidl_typesupport_introspection_c__ServiceMembers *)marvin_msgs__srv__detail__move_j__rosidl_typesupport_introspection_c__MoveJ_service_type_support_handle.data;

  if (!service_members->request_members_) {
    service_members->request_members_ =
      (const rosidl_typesupport_introspection_c__MessageMembers *)
      ROSIDL_TYPESUPPORT_INTERFACE__MESSAGE_SYMBOL_NAME(rosidl_typesupport_introspection_c, marvin_msgs, srv, MoveJ_Request)()->data;
  }
  if (!service_members->response_members_) {
    service_members->response_members_ =
      (const rosidl_typesupport_introspection_c__MessageMembers *)
      ROSIDL_TYPESUPPORT_INTERFACE__MESSAGE_SYMBOL_NAME(rosidl_typesupport_introspection_c, marvin_msgs, srv, MoveJ_Response)()->data;
  }

  return &marvin_msgs__srv__detail__move_j__rosidl_typesupport_introspection_c__MoveJ_service_type_support_handle;
}
