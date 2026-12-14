// generated from rosidl_generator_cpp/resource/idl__builder.hpp.em
// with input from marvin_msgs:srv/GetRobotFaults.idl
// generated code does not contain a copyright notice

#ifndef MARVIN_MSGS__SRV__DETAIL__GET_ROBOT_FAULTS__BUILDER_HPP_
#define MARVIN_MSGS__SRV__DETAIL__GET_ROBOT_FAULTS__BUILDER_HPP_

#include <algorithm>
#include <utility>

#include "marvin_msgs/srv/detail/get_robot_faults__struct.hpp"
#include "rosidl_runtime_cpp/message_initialization.hpp"


namespace marvin_msgs
{

namespace srv
{


}  // namespace srv

template<typename MessageType>
auto build();

template<>
inline
auto build<::marvin_msgs::srv::GetRobotFaults_Request>()
{
  return ::marvin_msgs::srv::GetRobotFaults_Request(rosidl_runtime_cpp::MessageInitialization::ZERO);
}

}  // namespace marvin_msgs


namespace marvin_msgs
{

namespace srv
{

namespace builder
{

class Init_GetRobotFaults_Response_faults
{
public:
  explicit Init_GetRobotFaults_Response_faults(::marvin_msgs::srv::GetRobotFaults_Response & msg)
  : msg_(msg)
  {}
  ::marvin_msgs::srv::GetRobotFaults_Response faults(::marvin_msgs::srv::GetRobotFaults_Response::_faults_type arg)
  {
    msg_.faults = std::move(arg);
    return std::move(msg_);
  }

private:
  ::marvin_msgs::srv::GetRobotFaults_Response msg_;
};

class Init_GetRobotFaults_Response_message
{
public:
  explicit Init_GetRobotFaults_Response_message(::marvin_msgs::srv::GetRobotFaults_Response & msg)
  : msg_(msg)
  {}
  Init_GetRobotFaults_Response_faults message(::marvin_msgs::srv::GetRobotFaults_Response::_message_type arg)
  {
    msg_.message = std::move(arg);
    return Init_GetRobotFaults_Response_faults(msg_);
  }

private:
  ::marvin_msgs::srv::GetRobotFaults_Response msg_;
};

class Init_GetRobotFaults_Response_error_code
{
public:
  explicit Init_GetRobotFaults_Response_error_code(::marvin_msgs::srv::GetRobotFaults_Response & msg)
  : msg_(msg)
  {}
  Init_GetRobotFaults_Response_message error_code(::marvin_msgs::srv::GetRobotFaults_Response::_error_code_type arg)
  {
    msg_.error_code = std::move(arg);
    return Init_GetRobotFaults_Response_message(msg_);
  }

private:
  ::marvin_msgs::srv::GetRobotFaults_Response msg_;
};

class Init_GetRobotFaults_Response_success
{
public:
  Init_GetRobotFaults_Response_success()
  : msg_(::rosidl_runtime_cpp::MessageInitialization::SKIP)
  {}
  Init_GetRobotFaults_Response_error_code success(::marvin_msgs::srv::GetRobotFaults_Response::_success_type arg)
  {
    msg_.success = std::move(arg);
    return Init_GetRobotFaults_Response_error_code(msg_);
  }

private:
  ::marvin_msgs::srv::GetRobotFaults_Response msg_;
};

}  // namespace builder

}  // namespace srv

template<typename MessageType>
auto build();

template<>
inline
auto build<::marvin_msgs::srv::GetRobotFaults_Response>()
{
  return marvin_msgs::srv::builder::Init_GetRobotFaults_Response_success();
}

}  // namespace marvin_msgs

#endif  // MARVIN_MSGS__SRV__DETAIL__GET_ROBOT_FAULTS__BUILDER_HPP_
