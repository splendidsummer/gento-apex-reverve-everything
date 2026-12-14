// generated from rosidl_typesupport_introspection_c/resource/idl__type_support.c.em
// with input from marvin_msgs:srv/GetRobotFaults.idl
// generated code does not contain a copyright notice

#include <stddef.h>
#include "marvin_msgs/srv/detail/get_robot_faults__rosidl_typesupport_introspection_c.h"
#include "marvin_msgs/msg/rosidl_typesupport_introspection_c__visibility_control.h"
#include "rosidl_typesupport_introspection_c/field_types.h"
#include "rosidl_typesupport_introspection_c/identifier.h"
#include "rosidl_typesupport_introspection_c/message_introspection.h"
#include "marvin_msgs/srv/detail/get_robot_faults__functions.h"
#include "marvin_msgs/srv/detail/get_robot_faults__struct.h"


#ifdef __cplusplus
extern "C"
{
#endif

void marvin_msgs__srv__GetRobotFaults_Request__rosidl_typesupport_introspection_c__GetRobotFaults_Request_init_function(
  void * message_memory, enum rosidl_runtime_c__message_initialization _init)
{
  // TODO(karsten1987): initializers are not yet implemented for typesupport c
  // see https://github.com/ros2/ros2/issues/397
  (void) _init;
  marvin_msgs__srv__GetRobotFaults_Request__init(message_memory);
}

void marvin_msgs__srv__GetRobotFaults_Request__rosidl_typesupport_introspection_c__GetRobotFaults_Request_fini_function(void * message_memory)
{
  marvin_msgs__srv__GetRobotFaults_Request__fini(message_memory);
}

static rosidl_typesupport_introspection_c__MessageMember marvin_msgs__srv__GetRobotFaults_Request__rosidl_typesupport_introspection_c__GetRobotFaults_Request_message_member_array[1] = {
  {
    "structure_needs_at_least_one_member",  // name
    rosidl_typesupport_introspection_c__ROS_TYPE_UINT8,  // type
    0,  // upper bound of string
    NULL,  // members of sub message
    false,  // is array
    0,  // array size
    false,  // is upper bound
    offsetof(marvin_msgs__srv__GetRobotFaults_Request, structure_needs_at_least_one_member),  // bytes offset in struct
    NULL,  // default value
    NULL,  // size() function pointer
    NULL,  // get_const(index) function pointer
    NULL,  // get(index) function pointer
    NULL,  // fetch(index, &value) function pointer
    NULL,  // assign(index, value) function pointer
    NULL  // resize(index) function pointer
  }
};

static const rosidl_typesupport_introspection_c__MessageMembers marvin_msgs__srv__GetRobotFaults_Request__rosidl_typesupport_introspection_c__GetRobotFaults_Request_message_members = {
  "marvin_msgs__srv",  // message namespace
  "GetRobotFaults_Request",  // message name
  1,  // number of fields
  sizeof(marvin_msgs__srv__GetRobotFaults_Request),
  marvin_msgs__srv__GetRobotFaults_Request__rosidl_typesupport_introspection_c__GetRobotFaults_Request_message_member_array,  // message members
  marvin_msgs__srv__GetRobotFaults_Request__rosidl_typesupport_introspection_c__GetRobotFaults_Request_init_function,  // function to initialize message memory (memory has to be allocated)
  marvin_msgs__srv__GetRobotFaults_Request__rosidl_typesupport_introspection_c__GetRobotFaults_Request_fini_function  // function to terminate message instance (will not free memory)
};

// this is not const since it must be initialized on first access
// since C does not allow non-integral compile-time constants
static rosidl_message_type_support_t marvin_msgs__srv__GetRobotFaults_Request__rosidl_typesupport_introspection_c__GetRobotFaults_Request_message_type_support_handle = {
  0,
  &marvin_msgs__srv__GetRobotFaults_Request__rosidl_typesupport_introspection_c__GetRobotFaults_Request_message_members,
  get_message_typesupport_handle_function,
};

ROSIDL_TYPESUPPORT_INTROSPECTION_C_EXPORT_marvin_msgs
const rosidl_message_type_support_t *
ROSIDL_TYPESUPPORT_INTERFACE__MESSAGE_SYMBOL_NAME(rosidl_typesupport_introspection_c, marvin_msgs, srv, GetRobotFaults_Request)() {
  if (!marvin_msgs__srv__GetRobotFaults_Request__rosidl_typesupport_introspection_c__GetRobotFaults_Request_message_type_support_handle.typesupport_identifier) {
    marvin_msgs__srv__GetRobotFaults_Request__rosidl_typesupport_introspection_c__GetRobotFaults_Request_message_type_support_handle.typesupport_identifier =
      rosidl_typesupport_introspection_c__identifier;
  }
  return &marvin_msgs__srv__GetRobotFaults_Request__rosidl_typesupport_introspection_c__GetRobotFaults_Request_message_type_support_handle;
}
#ifdef __cplusplus
}
#endif

// already included above
// #include <stddef.h>
// already included above
// #include "marvin_msgs/srv/detail/get_robot_faults__rosidl_typesupport_introspection_c.h"
// already included above
// #include "marvin_msgs/msg/rosidl_typesupport_introspection_c__visibility_control.h"
// already included above
// #include "rosidl_typesupport_introspection_c/field_types.h"
// already included above
// #include "rosidl_typesupport_introspection_c/identifier.h"
// already included above
// #include "rosidl_typesupport_introspection_c/message_introspection.h"
// already included above
// #include "marvin_msgs/srv/detail/get_robot_faults__functions.h"
// already included above
// #include "marvin_msgs/srv/detail/get_robot_faults__struct.h"


// Include directives for member types
// Member `message`
#include "rosidl_runtime_c/string_functions.h"
// Member `faults`
#include "marvin_msgs/msg/robot_fault.h"
// Member `faults`
#include "marvin_msgs/msg/detail/robot_fault__rosidl_typesupport_introspection_c.h"

#ifdef __cplusplus
extern "C"
{
#endif

void marvin_msgs__srv__GetRobotFaults_Response__rosidl_typesupport_introspection_c__GetRobotFaults_Response_init_function(
  void * message_memory, enum rosidl_runtime_c__message_initialization _init)
{
  // TODO(karsten1987): initializers are not yet implemented for typesupport c
  // see https://github.com/ros2/ros2/issues/397
  (void) _init;
  marvin_msgs__srv__GetRobotFaults_Response__init(message_memory);
}

void marvin_msgs__srv__GetRobotFaults_Response__rosidl_typesupport_introspection_c__GetRobotFaults_Response_fini_function(void * message_memory)
{
  marvin_msgs__srv__GetRobotFaults_Response__fini(message_memory);
}

size_t marvin_msgs__srv__GetRobotFaults_Response__rosidl_typesupport_introspection_c__size_function__GetRobotFaults_Response__faults(
  const void * untyped_member)
{
  const marvin_msgs__msg__RobotFault__Sequence * member =
    (const marvin_msgs__msg__RobotFault__Sequence *)(untyped_member);
  return member->size;
}

const void * marvin_msgs__srv__GetRobotFaults_Response__rosidl_typesupport_introspection_c__get_const_function__GetRobotFaults_Response__faults(
  const void * untyped_member, size_t index)
{
  const marvin_msgs__msg__RobotFault__Sequence * member =
    (const marvin_msgs__msg__RobotFault__Sequence *)(untyped_member);
  return &member->data[index];
}

void * marvin_msgs__srv__GetRobotFaults_Response__rosidl_typesupport_introspection_c__get_function__GetRobotFaults_Response__faults(
  void * untyped_member, size_t index)
{
  marvin_msgs__msg__RobotFault__Sequence * member =
    (marvin_msgs__msg__RobotFault__Sequence *)(untyped_member);
  return &member->data[index];
}

void marvin_msgs__srv__GetRobotFaults_Response__rosidl_typesupport_introspection_c__fetch_function__GetRobotFaults_Response__faults(
  const void * untyped_member, size_t index, void * untyped_value)
{
  const marvin_msgs__msg__RobotFault * item =
    ((const marvin_msgs__msg__RobotFault *)
    marvin_msgs__srv__GetRobotFaults_Response__rosidl_typesupport_introspection_c__get_const_function__GetRobotFaults_Response__faults(untyped_member, index));
  marvin_msgs__msg__RobotFault * value =
    (marvin_msgs__msg__RobotFault *)(untyped_value);
  *value = *item;
}

void marvin_msgs__srv__GetRobotFaults_Response__rosidl_typesupport_introspection_c__assign_function__GetRobotFaults_Response__faults(
  void * untyped_member, size_t index, const void * untyped_value)
{
  marvin_msgs__msg__RobotFault * item =
    ((marvin_msgs__msg__RobotFault *)
    marvin_msgs__srv__GetRobotFaults_Response__rosidl_typesupport_introspection_c__get_function__GetRobotFaults_Response__faults(untyped_member, index));
  const marvin_msgs__msg__RobotFault * value =
    (const marvin_msgs__msg__RobotFault *)(untyped_value);
  *item = *value;
}

bool marvin_msgs__srv__GetRobotFaults_Response__rosidl_typesupport_introspection_c__resize_function__GetRobotFaults_Response__faults(
  void * untyped_member, size_t size)
{
  marvin_msgs__msg__RobotFault__Sequence * member =
    (marvin_msgs__msg__RobotFault__Sequence *)(untyped_member);
  marvin_msgs__msg__RobotFault__Sequence__fini(member);
  return marvin_msgs__msg__RobotFault__Sequence__init(member, size);
}

static rosidl_typesupport_introspection_c__MessageMember marvin_msgs__srv__GetRobotFaults_Response__rosidl_typesupport_introspection_c__GetRobotFaults_Response_message_member_array[4] = {
  {
    "success",  // name
    rosidl_typesupport_introspection_c__ROS_TYPE_BOOLEAN,  // type
    0,  // upper bound of string
    NULL,  // members of sub message
    false,  // is array
    0,  // array size
    false,  // is upper bound
    offsetof(marvin_msgs__srv__GetRobotFaults_Response, success),  // bytes offset in struct
    NULL,  // default value
    NULL,  // size() function pointer
    NULL,  // get_const(index) function pointer
    NULL,  // get(index) function pointer
    NULL,  // fetch(index, &value) function pointer
    NULL,  // assign(index, value) function pointer
    NULL  // resize(index) function pointer
  },
  {
    "error_code",  // name
    rosidl_typesupport_introspection_c__ROS_TYPE_INT64,  // type
    0,  // upper bound of string
    NULL,  // members of sub message
    false,  // is array
    0,  // array size
    false,  // is upper bound
    offsetof(marvin_msgs__srv__GetRobotFaults_Response, error_code),  // bytes offset in struct
    NULL,  // default value
    NULL,  // size() function pointer
    NULL,  // get_const(index) function pointer
    NULL,  // get(index) function pointer
    NULL,  // fetch(index, &value) function pointer
    NULL,  // assign(index, value) function pointer
    NULL  // resize(index) function pointer
  },
  {
    "message",  // name
    rosidl_typesupport_introspection_c__ROS_TYPE_STRING,  // type
    0,  // upper bound of string
    NULL,  // members of sub message
    false,  // is array
    0,  // array size
    false,  // is upper bound
    offsetof(marvin_msgs__srv__GetRobotFaults_Response, message),  // bytes offset in struct
    NULL,  // default value
    NULL,  // size() function pointer
    NULL,  // get_const(index) function pointer
    NULL,  // get(index) function pointer
    NULL,  // fetch(index, &value) function pointer
    NULL,  // assign(index, value) function pointer
    NULL  // resize(index) function pointer
  },
  {
    "faults",  // name
    rosidl_typesupport_introspection_c__ROS_TYPE_MESSAGE,  // type
    0,  // upper bound of string
    NULL,  // members of sub message (initialized later)
    true,  // is array
    0,  // array size
    false,  // is upper bound
    offsetof(marvin_msgs__srv__GetRobotFaults_Response, faults),  // bytes offset in struct
    NULL,  // default value
    marvin_msgs__srv__GetRobotFaults_Response__rosidl_typesupport_introspection_c__size_function__GetRobotFaults_Response__faults,  // size() function pointer
    marvin_msgs__srv__GetRobotFaults_Response__rosidl_typesupport_introspection_c__get_const_function__GetRobotFaults_Response__faults,  // get_const(index) function pointer
    marvin_msgs__srv__GetRobotFaults_Response__rosidl_typesupport_introspection_c__get_function__GetRobotFaults_Response__faults,  // get(index) function pointer
    marvin_msgs__srv__GetRobotFaults_Response__rosidl_typesupport_introspection_c__fetch_function__GetRobotFaults_Response__faults,  // fetch(index, &value) function pointer
    marvin_msgs__srv__GetRobotFaults_Response__rosidl_typesupport_introspection_c__assign_function__GetRobotFaults_Response__faults,  // assign(index, value) function pointer
    marvin_msgs__srv__GetRobotFaults_Response__rosidl_typesupport_introspection_c__resize_function__GetRobotFaults_Response__faults  // resize(index) function pointer
  }
};

static const rosidl_typesupport_introspection_c__MessageMembers marvin_msgs__srv__GetRobotFaults_Response__rosidl_typesupport_introspection_c__GetRobotFaults_Response_message_members = {
  "marvin_msgs__srv",  // message namespace
  "GetRobotFaults_Response",  // message name
  4,  // number of fields
  sizeof(marvin_msgs__srv__GetRobotFaults_Response),
  marvin_msgs__srv__GetRobotFaults_Response__rosidl_typesupport_introspection_c__GetRobotFaults_Response_message_member_array,  // message members
  marvin_msgs__srv__GetRobotFaults_Response__rosidl_typesupport_introspection_c__GetRobotFaults_Response_init_function,  // function to initialize message memory (memory has to be allocated)
  marvin_msgs__srv__GetRobotFaults_Response__rosidl_typesupport_introspection_c__GetRobotFaults_Response_fini_function  // function to terminate message instance (will not free memory)
};

// this is not const since it must be initialized on first access
// since C does not allow non-integral compile-time constants
static rosidl_message_type_support_t marvin_msgs__srv__GetRobotFaults_Response__rosidl_typesupport_introspection_c__GetRobotFaults_Response_message_type_support_handle = {
  0,
  &marvin_msgs__srv__GetRobotFaults_Response__rosidl_typesupport_introspection_c__GetRobotFaults_Response_message_members,
  get_message_typesupport_handle_function,
};

ROSIDL_TYPESUPPORT_INTROSPECTION_C_EXPORT_marvin_msgs
const rosidl_message_type_support_t *
ROSIDL_TYPESUPPORT_INTERFACE__MESSAGE_SYMBOL_NAME(rosidl_typesupport_introspection_c, marvin_msgs, srv, GetRobotFaults_Response)() {
  marvin_msgs__srv__GetRobotFaults_Response__rosidl_typesupport_introspection_c__GetRobotFaults_Response_message_member_array[3].members_ =
    ROSIDL_TYPESUPPORT_INTERFACE__MESSAGE_SYMBOL_NAME(rosidl_typesupport_introspection_c, marvin_msgs, msg, RobotFault)();
  if (!marvin_msgs__srv__GetRobotFaults_Response__rosidl_typesupport_introspection_c__GetRobotFaults_Response_message_type_support_handle.typesupport_identifier) {
    marvin_msgs__srv__GetRobotFaults_Response__rosidl_typesupport_introspection_c__GetRobotFaults_Response_message_type_support_handle.typesupport_identifier =
      rosidl_typesupport_introspection_c__identifier;
  }
  return &marvin_msgs__srv__GetRobotFaults_Response__rosidl_typesupport_introspection_c__GetRobotFaults_Response_message_type_support_handle;
}
#ifdef __cplusplus
}
#endif

#include "rosidl_runtime_c/service_type_support_struct.h"
// already included above
// #include "marvin_msgs/msg/rosidl_typesupport_introspection_c__visibility_control.h"
// already included above
// #include "marvin_msgs/srv/detail/get_robot_faults__rosidl_typesupport_introspection_c.h"
// already included above
// #include "rosidl_typesupport_introspection_c/identifier.h"
#include "rosidl_typesupport_introspection_c/service_introspection.h"

// this is intentionally not const to allow initialization later to prevent an initialization race
static rosidl_typesupport_introspection_c__ServiceMembers marvin_msgs__srv__detail__get_robot_faults__rosidl_typesupport_introspection_c__GetRobotFaults_service_members = {
  "marvin_msgs__srv",  // service namespace
  "GetRobotFaults",  // service name
  // these two fields are initialized below on the first access
  NULL,  // request message
  // marvin_msgs__srv__detail__get_robot_faults__rosidl_typesupport_introspection_c__GetRobotFaults_Request_message_type_support_handle,
  NULL  // response message
  // marvin_msgs__srv__detail__get_robot_faults__rosidl_typesupport_introspection_c__GetRobotFaults_Response_message_type_support_handle
};

static rosidl_service_type_support_t marvin_msgs__srv__detail__get_robot_faults__rosidl_typesupport_introspection_c__GetRobotFaults_service_type_support_handle = {
  0,
  &marvin_msgs__srv__detail__get_robot_faults__rosidl_typesupport_introspection_c__GetRobotFaults_service_members,
  get_service_typesupport_handle_function,
};

// Forward declaration of request/response type support functions
const rosidl_message_type_support_t *
ROSIDL_TYPESUPPORT_INTERFACE__MESSAGE_SYMBOL_NAME(rosidl_typesupport_introspection_c, marvin_msgs, srv, GetRobotFaults_Request)();

const rosidl_message_type_support_t *
ROSIDL_TYPESUPPORT_INTERFACE__MESSAGE_SYMBOL_NAME(rosidl_typesupport_introspection_c, marvin_msgs, srv, GetRobotFaults_Response)();

ROSIDL_TYPESUPPORT_INTROSPECTION_C_EXPORT_marvin_msgs
const rosidl_service_type_support_t *
ROSIDL_TYPESUPPORT_INTERFACE__SERVICE_SYMBOL_NAME(rosidl_typesupport_introspection_c, marvin_msgs, srv, GetRobotFaults)() {
  if (!marvin_msgs__srv__detail__get_robot_faults__rosidl_typesupport_introspection_c__GetRobotFaults_service_type_support_handle.typesupport_identifier) {
    marvin_msgs__srv__detail__get_robot_faults__rosidl_typesupport_introspection_c__GetRobotFaults_service_type_support_handle.typesupport_identifier =
      rosidl_typesupport_introspection_c__identifier;
  }
  rosidl_typesupport_introspection_c__ServiceMembers * service_members =
    (rosidl_typesupport_introspection_c__ServiceMembers *)marvin_msgs__srv__detail__get_robot_faults__rosidl_typesupport_introspection_c__GetRobotFaults_service_type_support_handle.data;

  if (!service_members->request_members_) {
    service_members->request_members_ =
      (const rosidl_typesupport_introspection_c__MessageMembers *)
      ROSIDL_TYPESUPPORT_INTERFACE__MESSAGE_SYMBOL_NAME(rosidl_typesupport_introspection_c, marvin_msgs, srv, GetRobotFaults_Request)()->data;
  }
  if (!service_members->response_members_) {
    service_members->response_members_ =
      (const rosidl_typesupport_introspection_c__MessageMembers *)
      ROSIDL_TYPESUPPORT_INTERFACE__MESSAGE_SYMBOL_NAME(rosidl_typesupport_introspection_c, marvin_msgs, srv, GetRobotFaults_Response)()->data;
  }

  return &marvin_msgs__srv__detail__get_robot_faults__rosidl_typesupport_introspection_c__GetRobotFaults_service_type_support_handle;
}
