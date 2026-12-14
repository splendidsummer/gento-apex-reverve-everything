// generated from rosidl_typesupport_introspection_cpp/resource/idl__type_support.cpp.em
// with input from marvin_msgs:msg/Jointfeedback.idl
// generated code does not contain a copyright notice

#include "array"
#include "cstddef"
#include "string"
#include "vector"
#include "rosidl_runtime_c/message_type_support_struct.h"
#include "rosidl_typesupport_cpp/message_type_support.hpp"
#include "rosidl_typesupport_interface/macros.h"
#include "marvin_msgs/msg/detail/jointfeedback__struct.hpp"
#include "rosidl_typesupport_introspection_cpp/field_types.hpp"
#include "rosidl_typesupport_introspection_cpp/identifier.hpp"
#include "rosidl_typesupport_introspection_cpp/message_introspection.hpp"
#include "rosidl_typesupport_introspection_cpp/message_type_support_decl.hpp"
#include "rosidl_typesupport_introspection_cpp/visibility_control.h"

namespace marvin_msgs
{

namespace msg
{

namespace rosidl_typesupport_introspection_cpp
{

void Jointfeedback_init_function(
  void * message_memory, rosidl_runtime_cpp::MessageInitialization _init)
{
  new (message_memory) marvin_msgs::msg::Jointfeedback(_init);
}

void Jointfeedback_fini_function(void * message_memory)
{
  auto typed_message = static_cast<marvin_msgs::msg::Jointfeedback *>(message_memory);
  typed_message->~Jointfeedback();
}

size_t size_function__Jointfeedback__arm_positions(const void * untyped_member)
{
  (void)untyped_member;
  return 14;
}

const void * get_const_function__Jointfeedback__arm_positions(const void * untyped_member, size_t index)
{
  const auto & member =
    *reinterpret_cast<const std::array<double, 14> *>(untyped_member);
  return &member[index];
}

void * get_function__Jointfeedback__arm_positions(void * untyped_member, size_t index)
{
  auto & member =
    *reinterpret_cast<std::array<double, 14> *>(untyped_member);
  return &member[index];
}

void fetch_function__Jointfeedback__arm_positions(
  const void * untyped_member, size_t index, void * untyped_value)
{
  const auto & item = *reinterpret_cast<const double *>(
    get_const_function__Jointfeedback__arm_positions(untyped_member, index));
  auto & value = *reinterpret_cast<double *>(untyped_value);
  value = item;
}

void assign_function__Jointfeedback__arm_positions(
  void * untyped_member, size_t index, const void * untyped_value)
{
  auto & item = *reinterpret_cast<double *>(
    get_function__Jointfeedback__arm_positions(untyped_member, index));
  const auto & value = *reinterpret_cast<const double *>(untyped_value);
  item = value;
}

size_t size_function__Jointfeedback__arm_velocities(const void * untyped_member)
{
  (void)untyped_member;
  return 14;
}

const void * get_const_function__Jointfeedback__arm_velocities(const void * untyped_member, size_t index)
{
  const auto & member =
    *reinterpret_cast<const std::array<double, 14> *>(untyped_member);
  return &member[index];
}

void * get_function__Jointfeedback__arm_velocities(void * untyped_member, size_t index)
{
  auto & member =
    *reinterpret_cast<std::array<double, 14> *>(untyped_member);
  return &member[index];
}

void fetch_function__Jointfeedback__arm_velocities(
  const void * untyped_member, size_t index, void * untyped_value)
{
  const auto & item = *reinterpret_cast<const double *>(
    get_const_function__Jointfeedback__arm_velocities(untyped_member, index));
  auto & value = *reinterpret_cast<double *>(untyped_value);
  value = item;
}

void assign_function__Jointfeedback__arm_velocities(
  void * untyped_member, size_t index, const void * untyped_value)
{
  auto & item = *reinterpret_cast<double *>(
    get_function__Jointfeedback__arm_velocities(untyped_member, index));
  const auto & value = *reinterpret_cast<const double *>(untyped_value);
  item = value;
}

size_t size_function__Jointfeedback__arm_efforts(const void * untyped_member)
{
  (void)untyped_member;
  return 14;
}

const void * get_const_function__Jointfeedback__arm_efforts(const void * untyped_member, size_t index)
{
  const auto & member =
    *reinterpret_cast<const std::array<double, 14> *>(untyped_member);
  return &member[index];
}

void * get_function__Jointfeedback__arm_efforts(void * untyped_member, size_t index)
{
  auto & member =
    *reinterpret_cast<std::array<double, 14> *>(untyped_member);
  return &member[index];
}

void fetch_function__Jointfeedback__arm_efforts(
  const void * untyped_member, size_t index, void * untyped_value)
{
  const auto & item = *reinterpret_cast<const double *>(
    get_const_function__Jointfeedback__arm_efforts(untyped_member, index));
  auto & value = *reinterpret_cast<double *>(untyped_value);
  value = item;
}

void assign_function__Jointfeedback__arm_efforts(
  void * untyped_member, size_t index, const void * untyped_value)
{
  auto & item = *reinterpret_cast<double *>(
    get_function__Jointfeedback__arm_efforts(untyped_member, index));
  const auto & value = *reinterpret_cast<const double *>(untyped_value);
  item = value;
}

size_t size_function__Jointfeedback__body_positions(const void * untyped_member)
{
  (void)untyped_member;
  return 6;
}

const void * get_const_function__Jointfeedback__body_positions(const void * untyped_member, size_t index)
{
  const auto & member =
    *reinterpret_cast<const std::array<double, 6> *>(untyped_member);
  return &member[index];
}

void * get_function__Jointfeedback__body_positions(void * untyped_member, size_t index)
{
  auto & member =
    *reinterpret_cast<std::array<double, 6> *>(untyped_member);
  return &member[index];
}

void fetch_function__Jointfeedback__body_positions(
  const void * untyped_member, size_t index, void * untyped_value)
{
  const auto & item = *reinterpret_cast<const double *>(
    get_const_function__Jointfeedback__body_positions(untyped_member, index));
  auto & value = *reinterpret_cast<double *>(untyped_value);
  value = item;
}

void assign_function__Jointfeedback__body_positions(
  void * untyped_member, size_t index, const void * untyped_value)
{
  auto & item = *reinterpret_cast<double *>(
    get_function__Jointfeedback__body_positions(untyped_member, index));
  const auto & value = *reinterpret_cast<const double *>(untyped_value);
  item = value;
}

size_t size_function__Jointfeedback__body_velocities(const void * untyped_member)
{
  (void)untyped_member;
  return 6;
}

const void * get_const_function__Jointfeedback__body_velocities(const void * untyped_member, size_t index)
{
  const auto & member =
    *reinterpret_cast<const std::array<double, 6> *>(untyped_member);
  return &member[index];
}

void * get_function__Jointfeedback__body_velocities(void * untyped_member, size_t index)
{
  auto & member =
    *reinterpret_cast<std::array<double, 6> *>(untyped_member);
  return &member[index];
}

void fetch_function__Jointfeedback__body_velocities(
  const void * untyped_member, size_t index, void * untyped_value)
{
  const auto & item = *reinterpret_cast<const double *>(
    get_const_function__Jointfeedback__body_velocities(untyped_member, index));
  auto & value = *reinterpret_cast<double *>(untyped_value);
  value = item;
}

void assign_function__Jointfeedback__body_velocities(
  void * untyped_member, size_t index, const void * untyped_value)
{
  auto & item = *reinterpret_cast<double *>(
    get_function__Jointfeedback__body_velocities(untyped_member, index));
  const auto & value = *reinterpret_cast<const double *>(untyped_value);
  item = value;
}

size_t size_function__Jointfeedback__body_efforts(const void * untyped_member)
{
  (void)untyped_member;
  return 6;
}

const void * get_const_function__Jointfeedback__body_efforts(const void * untyped_member, size_t index)
{
  const auto & member =
    *reinterpret_cast<const std::array<double, 6> *>(untyped_member);
  return &member[index];
}

void * get_function__Jointfeedback__body_efforts(void * untyped_member, size_t index)
{
  auto & member =
    *reinterpret_cast<std::array<double, 6> *>(untyped_member);
  return &member[index];
}

void fetch_function__Jointfeedback__body_efforts(
  const void * untyped_member, size_t index, void * untyped_value)
{
  const auto & item = *reinterpret_cast<const double *>(
    get_const_function__Jointfeedback__body_efforts(untyped_member, index));
  auto & value = *reinterpret_cast<double *>(untyped_value);
  value = item;
}

void assign_function__Jointfeedback__body_efforts(
  void * untyped_member, size_t index, const void * untyped_value)
{
  auto & item = *reinterpret_cast<double *>(
    get_function__Jointfeedback__body_efforts(untyped_member, index));
  const auto & value = *reinterpret_cast<const double *>(untyped_value);
  item = value;
}

size_t size_function__Jointfeedback__head_positions(const void * untyped_member)
{
  (void)untyped_member;
  return 3;
}

const void * get_const_function__Jointfeedback__head_positions(const void * untyped_member, size_t index)
{
  const auto & member =
    *reinterpret_cast<const std::array<double, 3> *>(untyped_member);
  return &member[index];
}

void * get_function__Jointfeedback__head_positions(void * untyped_member, size_t index)
{
  auto & member =
    *reinterpret_cast<std::array<double, 3> *>(untyped_member);
  return &member[index];
}

void fetch_function__Jointfeedback__head_positions(
  const void * untyped_member, size_t index, void * untyped_value)
{
  const auto & item = *reinterpret_cast<const double *>(
    get_const_function__Jointfeedback__head_positions(untyped_member, index));
  auto & value = *reinterpret_cast<double *>(untyped_value);
  value = item;
}

void assign_function__Jointfeedback__head_positions(
  void * untyped_member, size_t index, const void * untyped_value)
{
  auto & item = *reinterpret_cast<double *>(
    get_function__Jointfeedback__head_positions(untyped_member, index));
  const auto & value = *reinterpret_cast<const double *>(untyped_value);
  item = value;
}

size_t size_function__Jointfeedback__head_velocities(const void * untyped_member)
{
  (void)untyped_member;
  return 3;
}

const void * get_const_function__Jointfeedback__head_velocities(const void * untyped_member, size_t index)
{
  const auto & member =
    *reinterpret_cast<const std::array<double, 3> *>(untyped_member);
  return &member[index];
}

void * get_function__Jointfeedback__head_velocities(void * untyped_member, size_t index)
{
  auto & member =
    *reinterpret_cast<std::array<double, 3> *>(untyped_member);
  return &member[index];
}

void fetch_function__Jointfeedback__head_velocities(
  const void * untyped_member, size_t index, void * untyped_value)
{
  const auto & item = *reinterpret_cast<const double *>(
    get_const_function__Jointfeedback__head_velocities(untyped_member, index));
  auto & value = *reinterpret_cast<double *>(untyped_value);
  value = item;
}

void assign_function__Jointfeedback__head_velocities(
  void * untyped_member, size_t index, const void * untyped_value)
{
  auto & item = *reinterpret_cast<double *>(
    get_function__Jointfeedback__head_velocities(untyped_member, index));
  const auto & value = *reinterpret_cast<const double *>(untyped_value);
  item = value;
}

size_t size_function__Jointfeedback__head_efforts(const void * untyped_member)
{
  (void)untyped_member;
  return 3;
}

const void * get_const_function__Jointfeedback__head_efforts(const void * untyped_member, size_t index)
{
  const auto & member =
    *reinterpret_cast<const std::array<double, 3> *>(untyped_member);
  return &member[index];
}

void * get_function__Jointfeedback__head_efforts(void * untyped_member, size_t index)
{
  auto & member =
    *reinterpret_cast<std::array<double, 3> *>(untyped_member);
  return &member[index];
}

void fetch_function__Jointfeedback__head_efforts(
  const void * untyped_member, size_t index, void * untyped_value)
{
  const auto & item = *reinterpret_cast<const double *>(
    get_const_function__Jointfeedback__head_efforts(untyped_member, index));
  auto & value = *reinterpret_cast<double *>(untyped_value);
  value = item;
}

void assign_function__Jointfeedback__head_efforts(
  void * untyped_member, size_t index, const void * untyped_value)
{
  auto & item = *reinterpret_cast<double *>(
    get_function__Jointfeedback__head_efforts(untyped_member, index));
  const auto & value = *reinterpret_cast<const double *>(untyped_value);
  item = value;
}

static const ::rosidl_typesupport_introspection_cpp::MessageMember Jointfeedback_message_member_array[10] = {
  {
    "header",  // name
    ::rosidl_typesupport_introspection_cpp::ROS_TYPE_MESSAGE,  // type
    0,  // upper bound of string
    ::rosidl_typesupport_introspection_cpp::get_message_type_support_handle<std_msgs::msg::Header>(),  // members of sub message
    false,  // is array
    0,  // array size
    false,  // is upper bound
    offsetof(marvin_msgs::msg::Jointfeedback, header),  // bytes offset in struct
    nullptr,  // default value
    nullptr,  // size() function pointer
    nullptr,  // get_const(index) function pointer
    nullptr,  // get(index) function pointer
    nullptr,  // fetch(index, &value) function pointer
    nullptr,  // assign(index, value) function pointer
    nullptr  // resize(index) function pointer
  },
  {
    "arm_positions",  // name
    ::rosidl_typesupport_introspection_cpp::ROS_TYPE_DOUBLE,  // type
    0,  // upper bound of string
    nullptr,  // members of sub message
    true,  // is array
    14,  // array size
    false,  // is upper bound
    offsetof(marvin_msgs::msg::Jointfeedback, arm_positions),  // bytes offset in struct
    nullptr,  // default value
    size_function__Jointfeedback__arm_positions,  // size() function pointer
    get_const_function__Jointfeedback__arm_positions,  // get_const(index) function pointer
    get_function__Jointfeedback__arm_positions,  // get(index) function pointer
    fetch_function__Jointfeedback__arm_positions,  // fetch(index, &value) function pointer
    assign_function__Jointfeedback__arm_positions,  // assign(index, value) function pointer
    nullptr  // resize(index) function pointer
  },
  {
    "arm_velocities",  // name
    ::rosidl_typesupport_introspection_cpp::ROS_TYPE_DOUBLE,  // type
    0,  // upper bound of string
    nullptr,  // members of sub message
    true,  // is array
    14,  // array size
    false,  // is upper bound
    offsetof(marvin_msgs::msg::Jointfeedback, arm_velocities),  // bytes offset in struct
    nullptr,  // default value
    size_function__Jointfeedback__arm_velocities,  // size() function pointer
    get_const_function__Jointfeedback__arm_velocities,  // get_const(index) function pointer
    get_function__Jointfeedback__arm_velocities,  // get(index) function pointer
    fetch_function__Jointfeedback__arm_velocities,  // fetch(index, &value) function pointer
    assign_function__Jointfeedback__arm_velocities,  // assign(index, value) function pointer
    nullptr  // resize(index) function pointer
  },
  {
    "arm_efforts",  // name
    ::rosidl_typesupport_introspection_cpp::ROS_TYPE_DOUBLE,  // type
    0,  // upper bound of string
    nullptr,  // members of sub message
    true,  // is array
    14,  // array size
    false,  // is upper bound
    offsetof(marvin_msgs::msg::Jointfeedback, arm_efforts),  // bytes offset in struct
    nullptr,  // default value
    size_function__Jointfeedback__arm_efforts,  // size() function pointer
    get_const_function__Jointfeedback__arm_efforts,  // get_const(index) function pointer
    get_function__Jointfeedback__arm_efforts,  // get(index) function pointer
    fetch_function__Jointfeedback__arm_efforts,  // fetch(index, &value) function pointer
    assign_function__Jointfeedback__arm_efforts,  // assign(index, value) function pointer
    nullptr  // resize(index) function pointer
  },
  {
    "body_positions",  // name
    ::rosidl_typesupport_introspection_cpp::ROS_TYPE_DOUBLE,  // type
    0,  // upper bound of string
    nullptr,  // members of sub message
    true,  // is array
    6,  // array size
    false,  // is upper bound
    offsetof(marvin_msgs::msg::Jointfeedback, body_positions),  // bytes offset in struct
    nullptr,  // default value
    size_function__Jointfeedback__body_positions,  // size() function pointer
    get_const_function__Jointfeedback__body_positions,  // get_const(index) function pointer
    get_function__Jointfeedback__body_positions,  // get(index) function pointer
    fetch_function__Jointfeedback__body_positions,  // fetch(index, &value) function pointer
    assign_function__Jointfeedback__body_positions,  // assign(index, value) function pointer
    nullptr  // resize(index) function pointer
  },
  {
    "body_velocities",  // name
    ::rosidl_typesupport_introspection_cpp::ROS_TYPE_DOUBLE,  // type
    0,  // upper bound of string
    nullptr,  // members of sub message
    true,  // is array
    6,  // array size
    false,  // is upper bound
    offsetof(marvin_msgs::msg::Jointfeedback, body_velocities),  // bytes offset in struct
    nullptr,  // default value
    size_function__Jointfeedback__body_velocities,  // size() function pointer
    get_const_function__Jointfeedback__body_velocities,  // get_const(index) function pointer
    get_function__Jointfeedback__body_velocities,  // get(index) function pointer
    fetch_function__Jointfeedback__body_velocities,  // fetch(index, &value) function pointer
    assign_function__Jointfeedback__body_velocities,  // assign(index, value) function pointer
    nullptr  // resize(index) function pointer
  },
  {
    "body_efforts",  // name
    ::rosidl_typesupport_introspection_cpp::ROS_TYPE_DOUBLE,  // type
    0,  // upper bound of string
    nullptr,  // members of sub message
    true,  // is array
    6,  // array size
    false,  // is upper bound
    offsetof(marvin_msgs::msg::Jointfeedback, body_efforts),  // bytes offset in struct
    nullptr,  // default value
    size_function__Jointfeedback__body_efforts,  // size() function pointer
    get_const_function__Jointfeedback__body_efforts,  // get_const(index) function pointer
    get_function__Jointfeedback__body_efforts,  // get(index) function pointer
    fetch_function__Jointfeedback__body_efforts,  // fetch(index, &value) function pointer
    assign_function__Jointfeedback__body_efforts,  // assign(index, value) function pointer
    nullptr  // resize(index) function pointer
  },
  {
    "head_positions",  // name
    ::rosidl_typesupport_introspection_cpp::ROS_TYPE_DOUBLE,  // type
    0,  // upper bound of string
    nullptr,  // members of sub message
    true,  // is array
    3,  // array size
    false,  // is upper bound
    offsetof(marvin_msgs::msg::Jointfeedback, head_positions),  // bytes offset in struct
    nullptr,  // default value
    size_function__Jointfeedback__head_positions,  // size() function pointer
    get_const_function__Jointfeedback__head_positions,  // get_const(index) function pointer
    get_function__Jointfeedback__head_positions,  // get(index) function pointer
    fetch_function__Jointfeedback__head_positions,  // fetch(index, &value) function pointer
    assign_function__Jointfeedback__head_positions,  // assign(index, value) function pointer
    nullptr  // resize(index) function pointer
  },
  {
    "head_velocities",  // name
    ::rosidl_typesupport_introspection_cpp::ROS_TYPE_DOUBLE,  // type
    0,  // upper bound of string
    nullptr,  // members of sub message
    true,  // is array
    3,  // array size
    false,  // is upper bound
    offsetof(marvin_msgs::msg::Jointfeedback, head_velocities),  // bytes offset in struct
    nullptr,  // default value
    size_function__Jointfeedback__head_velocities,  // size() function pointer
    get_const_function__Jointfeedback__head_velocities,  // get_const(index) function pointer
    get_function__Jointfeedback__head_velocities,  // get(index) function pointer
    fetch_function__Jointfeedback__head_velocities,  // fetch(index, &value) function pointer
    assign_function__Jointfeedback__head_velocities,  // assign(index, value) function pointer
    nullptr  // resize(index) function pointer
  },
  {
    "head_efforts",  // name
    ::rosidl_typesupport_introspection_cpp::ROS_TYPE_DOUBLE,  // type
    0,  // upper bound of string
    nullptr,  // members of sub message
    true,  // is array
    3,  // array size
    false,  // is upper bound
    offsetof(marvin_msgs::msg::Jointfeedback, head_efforts),  // bytes offset in struct
    nullptr,  // default value
    size_function__Jointfeedback__head_efforts,  // size() function pointer
    get_const_function__Jointfeedback__head_efforts,  // get_const(index) function pointer
    get_function__Jointfeedback__head_efforts,  // get(index) function pointer
    fetch_function__Jointfeedback__head_efforts,  // fetch(index, &value) function pointer
    assign_function__Jointfeedback__head_efforts,  // assign(index, value) function pointer
    nullptr  // resize(index) function pointer
  }
};

static const ::rosidl_typesupport_introspection_cpp::MessageMembers Jointfeedback_message_members = {
  "marvin_msgs::msg",  // message namespace
  "Jointfeedback",  // message name
  10,  // number of fields
  sizeof(marvin_msgs::msg::Jointfeedback),
  Jointfeedback_message_member_array,  // message members
  Jointfeedback_init_function,  // function to initialize message memory (memory has to be allocated)
  Jointfeedback_fini_function  // function to terminate message instance (will not free memory)
};

static const rosidl_message_type_support_t Jointfeedback_message_type_support_handle = {
  ::rosidl_typesupport_introspection_cpp::typesupport_identifier,
  &Jointfeedback_message_members,
  get_message_typesupport_handle_function,
};

}  // namespace rosidl_typesupport_introspection_cpp

}  // namespace msg

}  // namespace marvin_msgs


namespace rosidl_typesupport_introspection_cpp
{

template<>
ROSIDL_TYPESUPPORT_INTROSPECTION_CPP_PUBLIC
const rosidl_message_type_support_t *
get_message_type_support_handle<marvin_msgs::msg::Jointfeedback>()
{
  return &::marvin_msgs::msg::rosidl_typesupport_introspection_cpp::Jointfeedback_message_type_support_handle;
}

}  // namespace rosidl_typesupport_introspection_cpp

#ifdef __cplusplus
extern "C"
{
#endif

ROSIDL_TYPESUPPORT_INTROSPECTION_CPP_PUBLIC
const rosidl_message_type_support_t *
ROSIDL_TYPESUPPORT_INTERFACE__MESSAGE_SYMBOL_NAME(rosidl_typesupport_introspection_cpp, marvin_msgs, msg, Jointfeedback)() {
  return &::marvin_msgs::msg::rosidl_typesupport_introspection_cpp::Jointfeedback_message_type_support_handle;
}

#ifdef __cplusplus
}
#endif
