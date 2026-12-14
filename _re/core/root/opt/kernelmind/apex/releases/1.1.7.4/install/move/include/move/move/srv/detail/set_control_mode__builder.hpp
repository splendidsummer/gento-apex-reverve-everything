// generated from rosidl_generator_cpp/resource/idl__builder.hpp.em
// with input from move:srv/SetControlMode.idl
// generated code does not contain a copyright notice

#ifndef MOVE__SRV__DETAIL__SET_CONTROL_MODE__BUILDER_HPP_
#define MOVE__SRV__DETAIL__SET_CONTROL_MODE__BUILDER_HPP_

#include <algorithm>
#include <utility>

#include "move/srv/detail/set_control_mode__struct.hpp"
#include "rosidl_runtime_cpp/message_initialization.hpp"


namespace move
{

namespace srv
{

namespace builder
{

class Init_SetControlMode_Request_mode
{
public:
  Init_SetControlMode_Request_mode()
  : msg_(::rosidl_runtime_cpp::MessageInitialization::SKIP)
  {}
  ::move::srv::SetControlMode_Request mode(::move::srv::SetControlMode_Request::_mode_type arg)
  {
    msg_.mode = std::move(arg);
    return std::move(msg_);
  }

private:
  ::move::srv::SetControlMode_Request msg_;
};

}  // namespace builder

}  // namespace srv

template<typename MessageType>
auto build();

template<>
inline
auto build<::move::srv::SetControlMode_Request>()
{
  return move::srv::builder::Init_SetControlMode_Request_mode();
}

}  // namespace move


namespace move
{

namespace srv
{

namespace builder
{

class Init_SetControlMode_Response_error_msg
{
public:
  explicit Init_SetControlMode_Response_error_msg(::move::srv::SetControlMode_Response & msg)
  : msg_(msg)
  {}
  ::move::srv::SetControlMode_Response error_msg(::move::srv::SetControlMode_Response::_error_msg_type arg)
  {
    msg_.error_msg = std::move(arg);
    return std::move(msg_);
  }

private:
  ::move::srv::SetControlMode_Response msg_;
};

class Init_SetControlMode_Response_error_code
{
public:
  Init_SetControlMode_Response_error_code()
  : msg_(::rosidl_runtime_cpp::MessageInitialization::SKIP)
  {}
  Init_SetControlMode_Response_error_msg error_code(::move::srv::SetControlMode_Response::_error_code_type arg)
  {
    msg_.error_code = std::move(arg);
    return Init_SetControlMode_Response_error_msg(msg_);
  }

private:
  ::move::srv::SetControlMode_Response msg_;
};

}  // namespace builder

}  // namespace srv

template<typename MessageType>
auto build();

template<>
inline
auto build<::move::srv::SetControlMode_Response>()
{
  return move::srv::builder::Init_SetControlMode_Response_error_code();
}

}  // namespace move

#endif  // MOVE__SRV__DETAIL__SET_CONTROL_MODE__BUILDER_HPP_
