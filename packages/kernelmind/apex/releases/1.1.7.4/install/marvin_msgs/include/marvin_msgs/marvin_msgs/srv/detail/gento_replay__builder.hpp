// generated from rosidl_generator_cpp/resource/idl__builder.hpp.em
// with input from marvin_msgs:srv/GentoReplay.idl
// generated code does not contain a copyright notice

#ifndef MARVIN_MSGS__SRV__DETAIL__GENTO_REPLAY__BUILDER_HPP_
#define MARVIN_MSGS__SRV__DETAIL__GENTO_REPLAY__BUILDER_HPP_

#include <algorithm>
#include <utility>

#include "marvin_msgs/srv/detail/gento_replay__struct.hpp"
#include "rosidl_runtime_cpp/message_initialization.hpp"


namespace marvin_msgs
{

namespace srv
{

namespace builder
{

class Init_GentoReplay_Request_name
{
public:
  explicit Init_GentoReplay_Request_name(::marvin_msgs::srv::GentoReplay_Request & msg)
  : msg_(msg)
  {}
  ::marvin_msgs::srv::GentoReplay_Request name(::marvin_msgs::srv::GentoReplay_Request::_name_type arg)
  {
    msg_.name = std::move(arg);
    return std::move(msg_);
  }

private:
  ::marvin_msgs::srv::GentoReplay_Request msg_;
};

class Init_GentoReplay_Request_data
{
public:
  Init_GentoReplay_Request_data()
  : msg_(::rosidl_runtime_cpp::MessageInitialization::SKIP)
  {}
  Init_GentoReplay_Request_name data(::marvin_msgs::srv::GentoReplay_Request::_data_type arg)
  {
    msg_.data = std::move(arg);
    return Init_GentoReplay_Request_name(msg_);
  }

private:
  ::marvin_msgs::srv::GentoReplay_Request msg_;
};

}  // namespace builder

}  // namespace srv

template<typename MessageType>
auto build();

template<>
inline
auto build<::marvin_msgs::srv::GentoReplay_Request>()
{
  return marvin_msgs::srv::builder::Init_GentoReplay_Request_data();
}

}  // namespace marvin_msgs


namespace marvin_msgs
{

namespace srv
{

namespace builder
{

class Init_GentoReplay_Response_message
{
public:
  explicit Init_GentoReplay_Response_message(::marvin_msgs::srv::GentoReplay_Response & msg)
  : msg_(msg)
  {}
  ::marvin_msgs::srv::GentoReplay_Response message(::marvin_msgs::srv::GentoReplay_Response::_message_type arg)
  {
    msg_.message = std::move(arg);
    return std::move(msg_);
  }

private:
  ::marvin_msgs::srv::GentoReplay_Response msg_;
};

class Init_GentoReplay_Response_success
{
public:
  explicit Init_GentoReplay_Response_success(::marvin_msgs::srv::GentoReplay_Response & msg)
  : msg_(msg)
  {}
  Init_GentoReplay_Response_message success(::marvin_msgs::srv::GentoReplay_Response::_success_type arg)
  {
    msg_.success = std::move(arg);
    return Init_GentoReplay_Response_message(msg_);
  }

private:
  ::marvin_msgs::srv::GentoReplay_Response msg_;
};

class Init_GentoReplay_Response_error_code
{
public:
  Init_GentoReplay_Response_error_code()
  : msg_(::rosidl_runtime_cpp::MessageInitialization::SKIP)
  {}
  Init_GentoReplay_Response_success error_code(::marvin_msgs::srv::GentoReplay_Response::_error_code_type arg)
  {
    msg_.error_code = std::move(arg);
    return Init_GentoReplay_Response_success(msg_);
  }

private:
  ::marvin_msgs::srv::GentoReplay_Response msg_;
};

}  // namespace builder

}  // namespace srv

template<typename MessageType>
auto build();

template<>
inline
auto build<::marvin_msgs::srv::GentoReplay_Response>()
{
  return marvin_msgs::srv::builder::Init_GentoReplay_Response_error_code();
}

}  // namespace marvin_msgs

#endif  // MARVIN_MSGS__SRV__DETAIL__GENTO_REPLAY__BUILDER_HPP_
