// generated from rosidl_generator_cpp/resource/idl__struct.hpp.em
// with input from move:msg/State.idl
// generated code does not contain a copyright notice

#ifndef MOVE__MSG__DETAIL__STATE__STRUCT_HPP_
#define MOVE__MSG__DETAIL__STATE__STRUCT_HPP_

#include <algorithm>
#include <array>
#include <cstdint>
#include <memory>
#include <string>
#include <vector>

#include "rosidl_runtime_cpp/bounded_vector.hpp"
#include "rosidl_runtime_cpp/message_initialization.hpp"


// Include directives for member types
// Member 'header'
#include "std_msgs/msg/detail/header__struct.hpp"
// Member 'speed'
#include "geometry_msgs/msg/detail/twist__struct.hpp"
// Member 'odometry'
#include "geometry_msgs/msg/detail/pose__struct.hpp"
// Member 'avoid_points'
#include "geometry_msgs/msg/detail/point__struct.hpp"

#ifndef _WIN32
# define DEPRECATED__move__msg__State __attribute__((deprecated))
#else
# define DEPRECATED__move__msg__State __declspec(deprecated)
#endif

namespace move
{

namespace msg
{

// message struct
template<class ContainerAllocator>
struct State_
{
  using Type = State_<ContainerAllocator>;

  explicit State_(rosidl_runtime_cpp::MessageInitialization _init = rosidl_runtime_cpp::MessageInitialization::ALL)
  : header(_init),
    speed(_init),
    odometry(_init)
  {
    if (rosidl_runtime_cpp::MessageInitialization::ALL == _init ||
      rosidl_runtime_cpp::MessageInitialization::ZERO == _init)
    {
      this->is_soft_auto = false;
      this->is_hard_auto = false;
      this->is_joystick_on = false;
      this->is_handle_on = false;
      this->is_parking_mode = false;
      this->is_avoid = false;
    }
  }

  explicit State_(const ContainerAllocator & _alloc, rosidl_runtime_cpp::MessageInitialization _init = rosidl_runtime_cpp::MessageInitialization::ALL)
  : header(_alloc, _init),
    speed(_alloc, _init),
    odometry(_alloc, _init)
  {
    if (rosidl_runtime_cpp::MessageInitialization::ALL == _init ||
      rosidl_runtime_cpp::MessageInitialization::ZERO == _init)
    {
      this->is_soft_auto = false;
      this->is_hard_auto = false;
      this->is_joystick_on = false;
      this->is_handle_on = false;
      this->is_parking_mode = false;
      this->is_avoid = false;
    }
  }

  // field types and members
  using _header_type =
    std_msgs::msg::Header_<ContainerAllocator>;
  _header_type header;
  using _speed_type =
    geometry_msgs::msg::Twist_<ContainerAllocator>;
  _speed_type speed;
  using _odometry_type =
    geometry_msgs::msg::Pose_<ContainerAllocator>;
  _odometry_type odometry;
  using _is_soft_auto_type =
    bool;
  _is_soft_auto_type is_soft_auto;
  using _is_hard_auto_type =
    bool;
  _is_hard_auto_type is_hard_auto;
  using _is_joystick_on_type =
    bool;
  _is_joystick_on_type is_joystick_on;
  using _is_handle_on_type =
    bool;
  _is_handle_on_type is_handle_on;
  using _is_parking_mode_type =
    bool;
  _is_parking_mode_type is_parking_mode;
  using _is_avoid_type =
    bool;
  _is_avoid_type is_avoid;
  using _avoid_points_type =
    std::vector<geometry_msgs::msg::Point_<ContainerAllocator>, typename std::allocator_traits<ContainerAllocator>::template rebind_alloc<geometry_msgs::msg::Point_<ContainerAllocator>>>;
  _avoid_points_type avoid_points;

  // setters for named parameter idiom
  Type & set__header(
    const std_msgs::msg::Header_<ContainerAllocator> & _arg)
  {
    this->header = _arg;
    return *this;
  }
  Type & set__speed(
    const geometry_msgs::msg::Twist_<ContainerAllocator> & _arg)
  {
    this->speed = _arg;
    return *this;
  }
  Type & set__odometry(
    const geometry_msgs::msg::Pose_<ContainerAllocator> & _arg)
  {
    this->odometry = _arg;
    return *this;
  }
  Type & set__is_soft_auto(
    const bool & _arg)
  {
    this->is_soft_auto = _arg;
    return *this;
  }
  Type & set__is_hard_auto(
    const bool & _arg)
  {
    this->is_hard_auto = _arg;
    return *this;
  }
  Type & set__is_joystick_on(
    const bool & _arg)
  {
    this->is_joystick_on = _arg;
    return *this;
  }
  Type & set__is_handle_on(
    const bool & _arg)
  {
    this->is_handle_on = _arg;
    return *this;
  }
  Type & set__is_parking_mode(
    const bool & _arg)
  {
    this->is_parking_mode = _arg;
    return *this;
  }
  Type & set__is_avoid(
    const bool & _arg)
  {
    this->is_avoid = _arg;
    return *this;
  }
  Type & set__avoid_points(
    const std::vector<geometry_msgs::msg::Point_<ContainerAllocator>, typename std::allocator_traits<ContainerAllocator>::template rebind_alloc<geometry_msgs::msg::Point_<ContainerAllocator>>> & _arg)
  {
    this->avoid_points = _arg;
    return *this;
  }

  // constant declarations

  // pointer types
  using RawPtr =
    move::msg::State_<ContainerAllocator> *;
  using ConstRawPtr =
    const move::msg::State_<ContainerAllocator> *;
  using SharedPtr =
    std::shared_ptr<move::msg::State_<ContainerAllocator>>;
  using ConstSharedPtr =
    std::shared_ptr<move::msg::State_<ContainerAllocator> const>;

  template<typename Deleter = std::default_delete<
      move::msg::State_<ContainerAllocator>>>
  using UniquePtrWithDeleter =
    std::unique_ptr<move::msg::State_<ContainerAllocator>, Deleter>;

  using UniquePtr = UniquePtrWithDeleter<>;

  template<typename Deleter = std::default_delete<
      move::msg::State_<ContainerAllocator>>>
  using ConstUniquePtrWithDeleter =
    std::unique_ptr<move::msg::State_<ContainerAllocator> const, Deleter>;
  using ConstUniquePtr = ConstUniquePtrWithDeleter<>;

  using WeakPtr =
    std::weak_ptr<move::msg::State_<ContainerAllocator>>;
  using ConstWeakPtr =
    std::weak_ptr<move::msg::State_<ContainerAllocator> const>;

  // pointer types similar to ROS 1, use SharedPtr / ConstSharedPtr instead
  // NOTE: Can't use 'using' here because GNU C++ can't parse attributes properly
  typedef DEPRECATED__move__msg__State
    std::shared_ptr<move::msg::State_<ContainerAllocator>>
    Ptr;
  typedef DEPRECATED__move__msg__State
    std::shared_ptr<move::msg::State_<ContainerAllocator> const>
    ConstPtr;

  // comparison operators
  bool operator==(const State_ & other) const
  {
    if (this->header != other.header) {
      return false;
    }
    if (this->speed != other.speed) {
      return false;
    }
    if (this->odometry != other.odometry) {
      return false;
    }
    if (this->is_soft_auto != other.is_soft_auto) {
      return false;
    }
    if (this->is_hard_auto != other.is_hard_auto) {
      return false;
    }
    if (this->is_joystick_on != other.is_joystick_on) {
      return false;
    }
    if (this->is_handle_on != other.is_handle_on) {
      return false;
    }
    if (this->is_parking_mode != other.is_parking_mode) {
      return false;
    }
    if (this->is_avoid != other.is_avoid) {
      return false;
    }
    if (this->avoid_points != other.avoid_points) {
      return false;
    }
    return true;
  }
  bool operator!=(const State_ & other) const
  {
    return !this->operator==(other);
  }
};  // struct State_

// alias to use template instance with default allocator
using State =
  move::msg::State_<std::allocator<void>>;

// constant definitions

}  // namespace msg

}  // namespace move

#endif  // MOVE__MSG__DETAIL__STATE__STRUCT_HPP_
