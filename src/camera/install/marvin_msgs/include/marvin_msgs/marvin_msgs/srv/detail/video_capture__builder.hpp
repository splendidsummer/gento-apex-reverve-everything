// generated from rosidl_generator_cpp/resource/idl__builder.hpp.em
// with input from marvin_msgs:srv/VideoCapture.idl
// generated code does not contain a copyright notice

#ifndef MARVIN_MSGS__SRV__DETAIL__VIDEO_CAPTURE__BUILDER_HPP_
#define MARVIN_MSGS__SRV__DETAIL__VIDEO_CAPTURE__BUILDER_HPP_

#include <algorithm>
#include <utility>

#include "marvin_msgs/srv/detail/video_capture__struct.hpp"
#include "rosidl_runtime_cpp/message_initialization.hpp"


namespace marvin_msgs
{

namespace srv
{

namespace builder
{

class Init_VideoCapture_Request_save_dir
{
public:
  explicit Init_VideoCapture_Request_save_dir(::marvin_msgs::srv::VideoCapture_Request & msg)
  : msg_(msg)
  {}
  ::marvin_msgs::srv::VideoCapture_Request save_dir(::marvin_msgs::srv::VideoCapture_Request::_save_dir_type arg)
  {
    msg_.save_dir = std::move(arg);
    return std::move(msg_);
  }

private:
  ::marvin_msgs::srv::VideoCapture_Request msg_;
};

class Init_VideoCapture_Request_start_stop
{
public:
  Init_VideoCapture_Request_start_stop()
  : msg_(::rosidl_runtime_cpp::MessageInitialization::SKIP)
  {}
  Init_VideoCapture_Request_save_dir start_stop(::marvin_msgs::srv::VideoCapture_Request::_start_stop_type arg)
  {
    msg_.start_stop = std::move(arg);
    return Init_VideoCapture_Request_save_dir(msg_);
  }

private:
  ::marvin_msgs::srv::VideoCapture_Request msg_;
};

}  // namespace builder

}  // namespace srv

template<typename MessageType>
auto build();

template<>
inline
auto build<::marvin_msgs::srv::VideoCapture_Request>()
{
  return marvin_msgs::srv::builder::Init_VideoCapture_Request_start_stop();
}

}  // namespace marvin_msgs


namespace marvin_msgs
{

namespace srv
{

namespace builder
{

class Init_VideoCapture_Response_message
{
public:
  explicit Init_VideoCapture_Response_message(::marvin_msgs::srv::VideoCapture_Response & msg)
  : msg_(msg)
  {}
  ::marvin_msgs::srv::VideoCapture_Response message(::marvin_msgs::srv::VideoCapture_Response::_message_type arg)
  {
    msg_.message = std::move(arg);
    return std::move(msg_);
  }

private:
  ::marvin_msgs::srv::VideoCapture_Response msg_;
};

class Init_VideoCapture_Response_success
{
public:
  Init_VideoCapture_Response_success()
  : msg_(::rosidl_runtime_cpp::MessageInitialization::SKIP)
  {}
  Init_VideoCapture_Response_message success(::marvin_msgs::srv::VideoCapture_Response::_success_type arg)
  {
    msg_.success = std::move(arg);
    return Init_VideoCapture_Response_message(msg_);
  }

private:
  ::marvin_msgs::srv::VideoCapture_Response msg_;
};

}  // namespace builder

}  // namespace srv

template<typename MessageType>
auto build();

template<>
inline
auto build<::marvin_msgs::srv::VideoCapture_Response>()
{
  return marvin_msgs::srv::builder::Init_VideoCapture_Response_success();
}

}  // namespace marvin_msgs

#endif  // MARVIN_MSGS__SRV__DETAIL__VIDEO_CAPTURE__BUILDER_HPP_
