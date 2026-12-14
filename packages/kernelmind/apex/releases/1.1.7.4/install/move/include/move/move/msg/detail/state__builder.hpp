// generated from rosidl_generator_cpp/resource/idl__builder.hpp.em
// with input from move:msg/State.idl
// generated code does not contain a copyright notice

#ifndef MOVE__MSG__DETAIL__STATE__BUILDER_HPP_
#define MOVE__MSG__DETAIL__STATE__BUILDER_HPP_

#include <algorithm>
#include <utility>

#include "move/msg/detail/state__struct.hpp"
#include "rosidl_runtime_cpp/message_initialization.hpp"


namespace move
{

namespace msg
{

namespace builder
{

class Init_State_avoid_points
{
public:
  explicit Init_State_avoid_points(::move::msg::State & msg)
  : msg_(msg)
  {}
  ::move::msg::State avoid_points(::move::msg::State::_avoid_points_type arg)
  {
    msg_.avoid_points = std::move(arg);
    return std::move(msg_);
  }

private:
  ::move::msg::State msg_;
};

class Init_State_is_avoid
{
public:
  explicit Init_State_is_avoid(::move::msg::State & msg)
  : msg_(msg)
  {}
  Init_State_avoid_points is_avoid(::move::msg::State::_is_avoid_type arg)
  {
    msg_.is_avoid = std::move(arg);
    return Init_State_avoid_points(msg_);
  }

private:
  ::move::msg::State msg_;
};

class Init_State_is_parking_mode
{
public:
  explicit Init_State_is_parking_mode(::move::msg::State & msg)
  : msg_(msg)
  {}
  Init_State_is_avoid is_parking_mode(::move::msg::State::_is_parking_mode_type arg)
  {
    msg_.is_parking_mode = std::move(arg);
    return Init_State_is_avoid(msg_);
  }

private:
  ::move::msg::State msg_;
};

class Init_State_is_handle_on
{
public:
  explicit Init_State_is_handle_on(::move::msg::State & msg)
  : msg_(msg)
  {}
  Init_State_is_parking_mode is_handle_on(::move::msg::State::_is_handle_on_type arg)
  {
    msg_.is_handle_on = std::move(arg);
    return Init_State_is_parking_mode(msg_);
  }

private:
  ::move::msg::State msg_;
};

class Init_State_is_joystick_on
{
public:
  explicit Init_State_is_joystick_on(::move::msg::State & msg)
  : msg_(msg)
  {}
  Init_State_is_handle_on is_joystick_on(::move::msg::State::_is_joystick_on_type arg)
  {
    msg_.is_joystick_on = std::move(arg);
    return Init_State_is_handle_on(msg_);
  }

private:
  ::move::msg::State msg_;
};

class Init_State_is_hard_auto
{
public:
  explicit Init_State_is_hard_auto(::move::msg::State & msg)
  : msg_(msg)
  {}
  Init_State_is_joystick_on is_hard_auto(::move::msg::State::_is_hard_auto_type arg)
  {
    msg_.is_hard_auto = std::move(arg);
    return Init_State_is_joystick_on(msg_);
  }

private:
  ::move::msg::State msg_;
};

class Init_State_is_soft_auto
{
public:
  explicit Init_State_is_soft_auto(::move::msg::State & msg)
  : msg_(msg)
  {}
  Init_State_is_hard_auto is_soft_auto(::move::msg::State::_is_soft_auto_type arg)
  {
    msg_.is_soft_auto = std::move(arg);
    return Init_State_is_hard_auto(msg_);
  }

private:
  ::move::msg::State msg_;
};

class Init_State_odometry
{
public:
  explicit Init_State_odometry(::move::msg::State & msg)
  : msg_(msg)
  {}
  Init_State_is_soft_auto odometry(::move::msg::State::_odometry_type arg)
  {
    msg_.odometry = std::move(arg);
    return Init_State_is_soft_auto(msg_);
  }

private:
  ::move::msg::State msg_;
};

class Init_State_speed
{
public:
  explicit Init_State_speed(::move::msg::State & msg)
  : msg_(msg)
  {}
  Init_State_odometry speed(::move::msg::State::_speed_type arg)
  {
    msg_.speed = std::move(arg);
    return Init_State_odometry(msg_);
  }

private:
  ::move::msg::State msg_;
};

class Init_State_header
{
public:
  Init_State_header()
  : msg_(::rosidl_runtime_cpp::MessageInitialization::SKIP)
  {}
  Init_State_speed header(::move::msg::State::_header_type arg)
  {
    msg_.header = std::move(arg);
    return Init_State_speed(msg_);
  }

private:
  ::move::msg::State msg_;
};

}  // namespace builder

}  // namespace msg

template<typename MessageType>
auto build();

template<>
inline
auto build<::move::msg::State>()
{
  return move::msg::builder::Init_State_header();
}

}  // namespace move

#endif  // MOVE__MSG__DETAIL__STATE__BUILDER_HPP_
