// generated from rosidl_typesupport_introspection_c/resource/idl__type_support.c.em
// with input from move:srv/SetParkingMode.idl
// generated code does not contain a copyright notice

#include <stddef.h>
#include "move/srv/detail/set_parking_mode__rosidl_typesupport_introspection_c.h"
#include "move/msg/rosidl_typesupport_introspection_c__visibility_control.h"
#include "rosidl_typesupport_introspection_c/field_types.h"
#include "rosidl_typesupport_introspection_c/identifier.h"
#include "rosidl_typesupport_introspection_c/message_introspection.h"
#include "move/srv/detail/set_parking_mode__functions.h"
#include "move/srv/detail/set_parking_mode__struct.h"


#ifdef __cplusplus
extern "C"
{
#endif

void move__srv__SetParkingMode_Request__rosidl_typesupport_introspection_c__SetParkingMode_Request_init_function(
  void * message_memory, enum rosidl_runtime_c__message_initialization _init)
{
  // TODO(karsten1987): initializers are not yet implemented for typesupport c
  // see https://github.com/ros2/ros2/issues/397
  (void) _init;
  move__srv__SetParkingMode_Request__init(message_memory);
}

void move__srv__SetParkingMode_Request__rosidl_typesupport_introspection_c__SetParkingMode_Request_fini_function(void * message_memory)
{
  move__srv__SetParkingMode_Request__fini(message_memory);
}

static rosidl_typesupport_introspection_c__MessageMember move__srv__SetParkingMode_Request__rosidl_typesupport_introspection_c__SetParkingMode_Request_message_member_array[1] = {
  {
    "enable",  // name
    rosidl_typesupport_introspection_c__ROS_TYPE_BOOLEAN,  // type
    0,  // upper bound of string
    NULL,  // members of sub message
    false,  // is array
    0,  // array size
    false,  // is upper bound
    offsetof(move__srv__SetParkingMode_Request, enable),  // bytes offset in struct
    NULL,  // default value
    NULL,  // size() function pointer
    NULL,  // get_const(index) function pointer
    NULL,  // get(index) function pointer
    NULL,  // fetch(index, &value) function pointer
    NULL,  // assign(index, value) function pointer
    NULL  // resize(index) function pointer
  }
};

static const rosidl_typesupport_introspection_c__MessageMembers move__srv__SetParkingMode_Request__rosidl_typesupport_introspection_c__SetParkingMode_Request_message_members = {
  "move__srv",  // message namespace
  "SetParkingMode_Request",  // message name
  1,  // number of fields
  sizeof(move__srv__SetParkingMode_Request),
  move__srv__SetParkingMode_Request__rosidl_typesupport_introspection_c__SetParkingMode_Request_message_member_array,  // message members
  move__srv__SetParkingMode_Request__rosidl_typesupport_introspection_c__SetParkingMode_Request_init_function,  // function to initialize message memory (memory has to be allocated)
  move__srv__SetParkingMode_Request__rosidl_typesupport_introspection_c__SetParkingMode_Request_fini_function  // function to terminate message instance (will not free memory)
};

// this is not const since it must be initialized on first access
// since C does not allow non-integral compile-time constants
static rosidl_message_type_support_t move__srv__SetParkingMode_Request__rosidl_typesupport_introspection_c__SetParkingMode_Request_message_type_support_handle = {
  0,
  &move__srv__SetParkingMode_Request__rosidl_typesupport_introspection_c__SetParkingMode_Request_message_members,
  get_message_typesupport_handle_function,
};

ROSIDL_TYPESUPPORT_INTROSPECTION_C_EXPORT_move
const rosidl_message_type_support_t *
ROSIDL_TYPESUPPORT_INTERFACE__MESSAGE_SYMBOL_NAME(rosidl_typesupport_introspection_c, move, srv, SetParkingMode_Request)() {
  if (!move__srv__SetParkingMode_Request__rosidl_typesupport_introspection_c__SetParkingMode_Request_message_type_support_handle.typesupport_identifier) {
    move__srv__SetParkingMode_Request__rosidl_typesupport_introspection_c__SetParkingMode_Request_message_type_support_handle.typesupport_identifier =
      rosidl_typesupport_introspection_c__identifier;
  }
  return &move__srv__SetParkingMode_Request__rosidl_typesupport_introspection_c__SetParkingMode_Request_message_type_support_handle;
}
#ifdef __cplusplus
}
#endif

// already included above
// #include <stddef.h>
// already included above
// #include "move/srv/detail/set_parking_mode__rosidl_typesupport_introspection_c.h"
// already included above
// #include "move/msg/rosidl_typesupport_introspection_c__visibility_control.h"
// already included above
// #include "rosidl_typesupport_introspection_c/field_types.h"
// already included above
// #include "rosidl_typesupport_introspection_c/identifier.h"
// already included above
// #include "rosidl_typesupport_introspection_c/message_introspection.h"
// already included above
// #include "move/srv/detail/set_parking_mode__functions.h"
// already included above
// #include "move/srv/detail/set_parking_mode__struct.h"


// Include directives for member types
// Member `error_msg`
#include "rosidl_runtime_c/string_functions.h"

#ifdef __cplusplus
extern "C"
{
#endif

void move__srv__SetParkingMode_Response__rosidl_typesupport_introspection_c__SetParkingMode_Response_init_function(
  void * message_memory, enum rosidl_runtime_c__message_initialization _init)
{
  // TODO(karsten1987): initializers are not yet implemented for typesupport c
  // see https://github.com/ros2/ros2/issues/397
  (void) _init;
  move__srv__SetParkingMode_Response__init(message_memory);
}

void move__srv__SetParkingMode_Response__rosidl_typesupport_introspection_c__SetParkingMode_Response_fini_function(void * message_memory)
{
  move__srv__SetParkingMode_Response__fini(message_memory);
}

static rosidl_typesupport_introspection_c__MessageMember move__srv__SetParkingMode_Response__rosidl_typesupport_introspection_c__SetParkingMode_Response_message_member_array[2] = {
  {
    "error_code",  // name
    rosidl_typesupport_introspection_c__ROS_TYPE_UINT32,  // type
    0,  // upper bound of string
    NULL,  // members of sub message
    false,  // is array
    0,  // array size
    false,  // is upper bound
    offsetof(move__srv__SetParkingMode_Response, error_code),  // bytes offset in struct
    NULL,  // default value
    NULL,  // size() function pointer
    NULL,  // get_const(index) function pointer
    NULL,  // get(index) function pointer
    NULL,  // fetch(index, &value) function pointer
    NULL,  // assign(index, value) function pointer
    NULL  // resize(index) function pointer
  },
  {
    "error_msg",  // name
    rosidl_typesupport_introspection_c__ROS_TYPE_STRING,  // type
    0,  // upper bound of string
    NULL,  // members of sub message
    false,  // is array
    0,  // array size
    false,  // is upper bound
    offsetof(move__srv__SetParkingMode_Response, error_msg),  // bytes offset in struct
    NULL,  // default value
    NULL,  // size() function pointer
    NULL,  // get_const(index) function pointer
    NULL,  // get(index) function pointer
    NULL,  // fetch(index, &value) function pointer
    NULL,  // assign(index, value) function pointer
    NULL  // resize(index) function pointer
  }
};

static const rosidl_typesupport_introspection_c__MessageMembers move__srv__SetParkingMode_Response__rosidl_typesupport_introspection_c__SetParkingMode_Response_message_members = {
  "move__srv",  // message namespace
  "SetParkingMode_Response",  // message name
  2,  // number of fields
  sizeof(move__srv__SetParkingMode_Response),
  move__srv__SetParkingMode_Response__rosidl_typesupport_introspection_c__SetParkingMode_Response_message_member_array,  // message members
  move__srv__SetParkingMode_Response__rosidl_typesupport_introspection_c__SetParkingMode_Response_init_function,  // function to initialize message memory (memory has to be allocated)
  move__srv__SetParkingMode_Response__rosidl_typesupport_introspection_c__SetParkingMode_Response_fini_function  // function to terminate message instance (will not free memory)
};

// this is not const since it must be initialized on first access
// since C does not allow non-integral compile-time constants
static rosidl_message_type_support_t move__srv__SetParkingMode_Response__rosidl_typesupport_introspection_c__SetParkingMode_Response_message_type_support_handle = {
  0,
  &move__srv__SetParkingMode_Response__rosidl_typesupport_introspection_c__SetParkingMode_Response_message_members,
  get_message_typesupport_handle_function,
};

ROSIDL_TYPESUPPORT_INTROSPECTION_C_EXPORT_move
const rosidl_message_type_support_t *
ROSIDL_TYPESUPPORT_INTERFACE__MESSAGE_SYMBOL_NAME(rosidl_typesupport_introspection_c, move, srv, SetParkingMode_Response)() {
  if (!move__srv__SetParkingMode_Response__rosidl_typesupport_introspection_c__SetParkingMode_Response_message_type_support_handle.typesupport_identifier) {
    move__srv__SetParkingMode_Response__rosidl_typesupport_introspection_c__SetParkingMode_Response_message_type_support_handle.typesupport_identifier =
      rosidl_typesupport_introspection_c__identifier;
  }
  return &move__srv__SetParkingMode_Response__rosidl_typesupport_introspection_c__SetParkingMode_Response_message_type_support_handle;
}
#ifdef __cplusplus
}
#endif

#include "rosidl_runtime_c/service_type_support_struct.h"
// already included above
// #include "move/msg/rosidl_typesupport_introspection_c__visibility_control.h"
// already included above
// #include "move/srv/detail/set_parking_mode__rosidl_typesupport_introspection_c.h"
// already included above
// #include "rosidl_typesupport_introspection_c/identifier.h"
#include "rosidl_typesupport_introspection_c/service_introspection.h"

// this is intentionally not const to allow initialization later to prevent an initialization race
static rosidl_typesupport_introspection_c__ServiceMembers move__srv__detail__set_parking_mode__rosidl_typesupport_introspection_c__SetParkingMode_service_members = {
  "move__srv",  // service namespace
  "SetParkingMode",  // service name
  // these two fields are initialized below on the first access
  NULL,  // request message
  // move__srv__detail__set_parking_mode__rosidl_typesupport_introspection_c__SetParkingMode_Request_message_type_support_handle,
  NULL  // response message
  // move__srv__detail__set_parking_mode__rosidl_typesupport_introspection_c__SetParkingMode_Response_message_type_support_handle
};

static rosidl_service_type_support_t move__srv__detail__set_parking_mode__rosidl_typesupport_introspection_c__SetParkingMode_service_type_support_handle = {
  0,
  &move__srv__detail__set_parking_mode__rosidl_typesupport_introspection_c__SetParkingMode_service_members,
  get_service_typesupport_handle_function,
};

// Forward declaration of request/response type support functions
const rosidl_message_type_support_t *
ROSIDL_TYPESUPPORT_INTERFACE__MESSAGE_SYMBOL_NAME(rosidl_typesupport_introspection_c, move, srv, SetParkingMode_Request)();

const rosidl_message_type_support_t *
ROSIDL_TYPESUPPORT_INTERFACE__MESSAGE_SYMBOL_NAME(rosidl_typesupport_introspection_c, move, srv, SetParkingMode_Response)();

ROSIDL_TYPESUPPORT_INTROSPECTION_C_EXPORT_move
const rosidl_service_type_support_t *
ROSIDL_TYPESUPPORT_INTERFACE__SERVICE_SYMBOL_NAME(rosidl_typesupport_introspection_c, move, srv, SetParkingMode)() {
  if (!move__srv__detail__set_parking_mode__rosidl_typesupport_introspection_c__SetParkingMode_service_type_support_handle.typesupport_identifier) {
    move__srv__detail__set_parking_mode__rosidl_typesupport_introspection_c__SetParkingMode_service_type_support_handle.typesupport_identifier =
      rosidl_typesupport_introspection_c__identifier;
  }
  rosidl_typesupport_introspection_c__ServiceMembers * service_members =
    (rosidl_typesupport_introspection_c__ServiceMembers *)move__srv__detail__set_parking_mode__rosidl_typesupport_introspection_c__SetParkingMode_service_type_support_handle.data;

  if (!service_members->request_members_) {
    service_members->request_members_ =
      (const rosidl_typesupport_introspection_c__MessageMembers *)
      ROSIDL_TYPESUPPORT_INTERFACE__MESSAGE_SYMBOL_NAME(rosidl_typesupport_introspection_c, move, srv, SetParkingMode_Request)()->data;
  }
  if (!service_members->response_members_) {
    service_members->response_members_ =
      (const rosidl_typesupport_introspection_c__MessageMembers *)
      ROSIDL_TYPESUPPORT_INTERFACE__MESSAGE_SYMBOL_NAME(rosidl_typesupport_introspection_c, move, srv, SetParkingMode_Response)()->data;
  }

  return &move__srv__detail__set_parking_mode__rosidl_typesupport_introspection_c__SetParkingMode_service_type_support_handle;
}
