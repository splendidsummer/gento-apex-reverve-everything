// generated from rosidl_generator_cpp/resource/idl__builder.hpp.em
// with input from wujihand_msgs:srv/SetEnabled.idl
// generated code does not contain a copyright notice

#ifndef WUJIHAND_MSGS__SRV__DETAIL__SET_ENABLED__BUILDER_HPP_
#define WUJIHAND_MSGS__SRV__DETAIL__SET_ENABLED__BUILDER_HPP_

#include <algorithm>
#include <utility>

#include "wujihand_msgs/srv/detail/set_enabled__struct.hpp"
#include "rosidl_runtime_cpp/message_initialization.hpp"


namespace wujihand_msgs
{

namespace srv
{

namespace builder
{

class Init_SetEnabled_Request_enabled
{
public:
  explicit Init_SetEnabled_Request_enabled(::wujihand_msgs::srv::SetEnabled_Request & msg)
  : msg_(msg)
  {}
  ::wujihand_msgs::srv::SetEnabled_Request enabled(::wujihand_msgs::srv::SetEnabled_Request::_enabled_type arg)
  {
    msg_.enabled = std::move(arg);
    return std::move(msg_);
  }

private:
  ::wujihand_msgs::srv::SetEnabled_Request msg_;
};

class Init_SetEnabled_Request_joint_id
{
public:
  explicit Init_SetEnabled_Request_joint_id(::wujihand_msgs::srv::SetEnabled_Request & msg)
  : msg_(msg)
  {}
  Init_SetEnabled_Request_enabled joint_id(::wujihand_msgs::srv::SetEnabled_Request::_joint_id_type arg)
  {
    msg_.joint_id = std::move(arg);
    return Init_SetEnabled_Request_enabled(msg_);
  }

private:
  ::wujihand_msgs::srv::SetEnabled_Request msg_;
};

class Init_SetEnabled_Request_finger_id
{
public:
  Init_SetEnabled_Request_finger_id()
  : msg_(::rosidl_runtime_cpp::MessageInitialization::SKIP)
  {}
  Init_SetEnabled_Request_joint_id finger_id(::wujihand_msgs::srv::SetEnabled_Request::_finger_id_type arg)
  {
    msg_.finger_id = std::move(arg);
    return Init_SetEnabled_Request_joint_id(msg_);
  }

private:
  ::wujihand_msgs::srv::SetEnabled_Request msg_;
};

}  // namespace builder

}  // namespace srv

template<typename MessageType>
auto build();

template<>
inline
auto build<::wujihand_msgs::srv::SetEnabled_Request>()
{
  return wujihand_msgs::srv::builder::Init_SetEnabled_Request_finger_id();
}

}  // namespace wujihand_msgs


namespace wujihand_msgs
{

namespace srv
{

namespace builder
{

class Init_SetEnabled_Response_message
{
public:
  explicit Init_SetEnabled_Response_message(::wujihand_msgs::srv::SetEnabled_Response & msg)
  : msg_(msg)
  {}
  ::wujihand_msgs::srv::SetEnabled_Response message(::wujihand_msgs::srv::SetEnabled_Response::_message_type arg)
  {
    msg_.message = std::move(arg);
    return std::move(msg_);
  }

private:
  ::wujihand_msgs::srv::SetEnabled_Response msg_;
};

class Init_SetEnabled_Response_success
{
public:
  Init_SetEnabled_Response_success()
  : msg_(::rosidl_runtime_cpp::MessageInitialization::SKIP)
  {}
  Init_SetEnabled_Response_message success(::wujihand_msgs::srv::SetEnabled_Response::_success_type arg)
  {
    msg_.success = std::move(arg);
    return Init_SetEnabled_Response_message(msg_);
  }

private:
  ::wujihand_msgs::srv::SetEnabled_Response msg_;
};

}  // namespace builder

}  // namespace srv

template<typename MessageType>
auto build();

template<>
inline
auto build<::wujihand_msgs::srv::SetEnabled_Response>()
{
  return wujihand_msgs::srv::builder::Init_SetEnabled_Response_success();
}

}  // namespace wujihand_msgs

#endif  // WUJIHAND_MSGS__SRV__DETAIL__SET_ENABLED__BUILDER_HPP_
