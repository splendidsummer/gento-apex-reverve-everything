// generated from rosidl_generator_cpp/resource/idl__builder.hpp.em
// with input from marvin_msgs:srv/MoveJ.idl
// generated code does not contain a copyright notice

#ifndef MARVIN_MSGS__SRV__DETAIL__MOVE_J__BUILDER_HPP_
#define MARVIN_MSGS__SRV__DETAIL__MOVE_J__BUILDER_HPP_

#include <algorithm>
#include <utility>

#include "marvin_msgs/srv/detail/move_j__struct.hpp"
#include "rosidl_runtime_cpp/message_initialization.hpp"


namespace marvin_msgs
{

namespace srv
{

namespace builder
{

class Init_MoveJ_Request_joint_values
{
public:
  Init_MoveJ_Request_joint_values()
  : msg_(::rosidl_runtime_cpp::MessageInitialization::SKIP)
  {}
  ::marvin_msgs::srv::MoveJ_Request joint_values(::marvin_msgs::srv::MoveJ_Request::_joint_values_type arg)
  {
    msg_.joint_values = std::move(arg);
    return std::move(msg_);
  }

private:
  ::marvin_msgs::srv::MoveJ_Request msg_;
};

}  // namespace builder

}  // namespace srv

template<typename MessageType>
auto build();

template<>
inline
auto build<::marvin_msgs::srv::MoveJ_Request>()
{
  return marvin_msgs::srv::builder::Init_MoveJ_Request_joint_values();
}

}  // namespace marvin_msgs


namespace marvin_msgs
{

namespace srv
{

namespace builder
{

class Init_MoveJ_Response_success
{
public:
  Init_MoveJ_Response_success()
  : msg_(::rosidl_runtime_cpp::MessageInitialization::SKIP)
  {}
  ::marvin_msgs::srv::MoveJ_Response success(::marvin_msgs::srv::MoveJ_Response::_success_type arg)
  {
    msg_.success = std::move(arg);
    return std::move(msg_);
  }

private:
  ::marvin_msgs::srv::MoveJ_Response msg_;
};

}  // namespace builder

}  // namespace srv

template<typename MessageType>
auto build();

template<>
inline
auto build<::marvin_msgs::srv::MoveJ_Response>()
{
  return marvin_msgs::srv::builder::Init_MoveJ_Response_success();
}

}  // namespace marvin_msgs

#endif  // MARVIN_MSGS__SRV__DETAIL__MOVE_J__BUILDER_HPP_
