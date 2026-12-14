// generated from rosidl_generator_cpp/resource/idl__builder.hpp.em
// with input from marvin_msgs:srv/JsonCommand.idl
// generated code does not contain a copyright notice

#ifndef MARVIN_MSGS__SRV__DETAIL__JSON_COMMAND__BUILDER_HPP_
#define MARVIN_MSGS__SRV__DETAIL__JSON_COMMAND__BUILDER_HPP_

#include <algorithm>
#include <utility>

#include "marvin_msgs/srv/detail/json_command__struct.hpp"
#include "rosidl_runtime_cpp/message_initialization.hpp"


namespace marvin_msgs
{

namespace srv
{

namespace builder
{

class Init_JsonCommand_Request_command_json
{
public:
  Init_JsonCommand_Request_command_json()
  : msg_(::rosidl_runtime_cpp::MessageInitialization::SKIP)
  {}
  ::marvin_msgs::srv::JsonCommand_Request command_json(::marvin_msgs::srv::JsonCommand_Request::_command_json_type arg)
  {
    msg_.command_json = std::move(arg);
    return std::move(msg_);
  }

private:
  ::marvin_msgs::srv::JsonCommand_Request msg_;
};

}  // namespace builder

}  // namespace srv

template<typename MessageType>
auto build();

template<>
inline
auto build<::marvin_msgs::srv::JsonCommand_Request>()
{
  return marvin_msgs::srv::builder::Init_JsonCommand_Request_command_json();
}

}  // namespace marvin_msgs


namespace marvin_msgs
{

namespace srv
{

namespace builder
{

class Init_JsonCommand_Response_result_json
{
public:
  explicit Init_JsonCommand_Response_result_json(::marvin_msgs::srv::JsonCommand_Response & msg)
  : msg_(msg)
  {}
  ::marvin_msgs::srv::JsonCommand_Response result_json(::marvin_msgs::srv::JsonCommand_Response::_result_json_type arg)
  {
    msg_.result_json = std::move(arg);
    return std::move(msg_);
  }

private:
  ::marvin_msgs::srv::JsonCommand_Response msg_;
};

class Init_JsonCommand_Response_message
{
public:
  explicit Init_JsonCommand_Response_message(::marvin_msgs::srv::JsonCommand_Response & msg)
  : msg_(msg)
  {}
  Init_JsonCommand_Response_result_json message(::marvin_msgs::srv::JsonCommand_Response::_message_type arg)
  {
    msg_.message = std::move(arg);
    return Init_JsonCommand_Response_result_json(msg_);
  }

private:
  ::marvin_msgs::srv::JsonCommand_Response msg_;
};

class Init_JsonCommand_Response_success
{
public:
  Init_JsonCommand_Response_success()
  : msg_(::rosidl_runtime_cpp::MessageInitialization::SKIP)
  {}
  Init_JsonCommand_Response_message success(::marvin_msgs::srv::JsonCommand_Response::_success_type arg)
  {
    msg_.success = std::move(arg);
    return Init_JsonCommand_Response_message(msg_);
  }

private:
  ::marvin_msgs::srv::JsonCommand_Response msg_;
};

}  // namespace builder

}  // namespace srv

template<typename MessageType>
auto build();

template<>
inline
auto build<::marvin_msgs::srv::JsonCommand_Response>()
{
  return marvin_msgs::srv::builder::Init_JsonCommand_Response_success();
}

}  // namespace marvin_msgs

#endif  // MARVIN_MSGS__SRV__DETAIL__JSON_COMMAND__BUILDER_HPP_
