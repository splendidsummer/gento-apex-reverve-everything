// generated from rosidl_generator_cpp/resource/idl__builder.hpp.em
// with input from move:srv/SetParkingMode.idl
// generated code does not contain a copyright notice

#ifndef MOVE__SRV__DETAIL__SET_PARKING_MODE__BUILDER_HPP_
#define MOVE__SRV__DETAIL__SET_PARKING_MODE__BUILDER_HPP_

#include <algorithm>
#include <utility>

#include "move/srv/detail/set_parking_mode__struct.hpp"
#include "rosidl_runtime_cpp/message_initialization.hpp"


namespace move
{

namespace srv
{

namespace builder
{

class Init_SetParkingMode_Request_enable
{
public:
  Init_SetParkingMode_Request_enable()
  : msg_(::rosidl_runtime_cpp::MessageInitialization::SKIP)
  {}
  ::move::srv::SetParkingMode_Request enable(::move::srv::SetParkingMode_Request::_enable_type arg)
  {
    msg_.enable = std::move(arg);
    return std::move(msg_);
  }

private:
  ::move::srv::SetParkingMode_Request msg_;
};

}  // namespace builder

}  // namespace srv

template<typename MessageType>
auto build();

template<>
inline
auto build<::move::srv::SetParkingMode_Request>()
{
  return move::srv::builder::Init_SetParkingMode_Request_enable();
}

}  // namespace move


namespace move
{

namespace srv
{

namespace builder
{

class Init_SetParkingMode_Response_error_msg
{
public:
  explicit Init_SetParkingMode_Response_error_msg(::move::srv::SetParkingMode_Response & msg)
  : msg_(msg)
  {}
  ::move::srv::SetParkingMode_Response error_msg(::move::srv::SetParkingMode_Response::_error_msg_type arg)
  {
    msg_.error_msg = std::move(arg);
    return std::move(msg_);
  }

private:
  ::move::srv::SetParkingMode_Response msg_;
};

class Init_SetParkingMode_Response_error_code
{
public:
  Init_SetParkingMode_Response_error_code()
  : msg_(::rosidl_runtime_cpp::MessageInitialization::SKIP)
  {}
  Init_SetParkingMode_Response_error_msg error_code(::move::srv::SetParkingMode_Response::_error_code_type arg)
  {
    msg_.error_code = std::move(arg);
    return Init_SetParkingMode_Response_error_msg(msg_);
  }

private:
  ::move::srv::SetParkingMode_Response msg_;
};

}  // namespace builder

}  // namespace srv

template<typename MessageType>
auto build();

template<>
inline
auto build<::move::srv::SetParkingMode_Response>()
{
  return move::srv::builder::Init_SetParkingMode_Response_error_code();
}

}  // namespace move

#endif  // MOVE__SRV__DETAIL__SET_PARKING_MODE__BUILDER_HPP_
