// generated from rosidl_generator_cpp/resource/idl__struct.hpp.em
// with input from marvin_msgs:msg/Jointfeedback.idl
// generated code does not contain a copyright notice

#ifndef MARVIN_MSGS__MSG__DETAIL__JOINTFEEDBACK__STRUCT_HPP_
#define MARVIN_MSGS__MSG__DETAIL__JOINTFEEDBACK__STRUCT_HPP_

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

#ifndef _WIN32
# define DEPRECATED__marvin_msgs__msg__Jointfeedback __attribute__((deprecated))
#else
# define DEPRECATED__marvin_msgs__msg__Jointfeedback __declspec(deprecated)
#endif

namespace marvin_msgs
{

namespace msg
{

// message struct
template<class ContainerAllocator>
struct Jointfeedback_
{
  using Type = Jointfeedback_<ContainerAllocator>;

  explicit Jointfeedback_(rosidl_runtime_cpp::MessageInitialization _init = rosidl_runtime_cpp::MessageInitialization::ALL)
  : header(_init)
  {
    if (rosidl_runtime_cpp::MessageInitialization::ALL == _init ||
      rosidl_runtime_cpp::MessageInitialization::ZERO == _init)
    {
      std::fill<typename std::array<double, 14>::iterator, double>(this->arm_positions.begin(), this->arm_positions.end(), 0.0);
      std::fill<typename std::array<double, 14>::iterator, double>(this->arm_velocities.begin(), this->arm_velocities.end(), 0.0);
      std::fill<typename std::array<double, 14>::iterator, double>(this->arm_efforts.begin(), this->arm_efforts.end(), 0.0);
      std::fill<typename std::array<double, 6>::iterator, double>(this->body_positions.begin(), this->body_positions.end(), 0.0);
      std::fill<typename std::array<double, 6>::iterator, double>(this->body_velocities.begin(), this->body_velocities.end(), 0.0);
      std::fill<typename std::array<double, 6>::iterator, double>(this->body_efforts.begin(), this->body_efforts.end(), 0.0);
      std::fill<typename std::array<double, 3>::iterator, double>(this->head_positions.begin(), this->head_positions.end(), 0.0);
      std::fill<typename std::array<double, 3>::iterator, double>(this->head_velocities.begin(), this->head_velocities.end(), 0.0);
      std::fill<typename std::array<double, 3>::iterator, double>(this->head_efforts.begin(), this->head_efforts.end(), 0.0);
    }
  }

  explicit Jointfeedback_(const ContainerAllocator & _alloc, rosidl_runtime_cpp::MessageInitialization _init = rosidl_runtime_cpp::MessageInitialization::ALL)
  : header(_alloc, _init),
    arm_positions(_alloc),
    arm_velocities(_alloc),
    arm_efforts(_alloc),
    body_positions(_alloc),
    body_velocities(_alloc),
    body_efforts(_alloc),
    head_positions(_alloc),
    head_velocities(_alloc),
    head_efforts(_alloc)
  {
    if (rosidl_runtime_cpp::MessageInitialization::ALL == _init ||
      rosidl_runtime_cpp::MessageInitialization::ZERO == _init)
    {
      std::fill<typename std::array<double, 14>::iterator, double>(this->arm_positions.begin(), this->arm_positions.end(), 0.0);
      std::fill<typename std::array<double, 14>::iterator, double>(this->arm_velocities.begin(), this->arm_velocities.end(), 0.0);
      std::fill<typename std::array<double, 14>::iterator, double>(this->arm_efforts.begin(), this->arm_efforts.end(), 0.0);
      std::fill<typename std::array<double, 6>::iterator, double>(this->body_positions.begin(), this->body_positions.end(), 0.0);
      std::fill<typename std::array<double, 6>::iterator, double>(this->body_velocities.begin(), this->body_velocities.end(), 0.0);
      std::fill<typename std::array<double, 6>::iterator, double>(this->body_efforts.begin(), this->body_efforts.end(), 0.0);
      std::fill<typename std::array<double, 3>::iterator, double>(this->head_positions.begin(), this->head_positions.end(), 0.0);
      std::fill<typename std::array<double, 3>::iterator, double>(this->head_velocities.begin(), this->head_velocities.end(), 0.0);
      std::fill<typename std::array<double, 3>::iterator, double>(this->head_efforts.begin(), this->head_efforts.end(), 0.0);
    }
  }

  // field types and members
  using _header_type =
    std_msgs::msg::Header_<ContainerAllocator>;
  _header_type header;
  using _arm_positions_type =
    std::array<double, 14>;
  _arm_positions_type arm_positions;
  using _arm_velocities_type =
    std::array<double, 14>;
  _arm_velocities_type arm_velocities;
  using _arm_efforts_type =
    std::array<double, 14>;
  _arm_efforts_type arm_efforts;
  using _body_positions_type =
    std::array<double, 6>;
  _body_positions_type body_positions;
  using _body_velocities_type =
    std::array<double, 6>;
  _body_velocities_type body_velocities;
  using _body_efforts_type =
    std::array<double, 6>;
  _body_efforts_type body_efforts;
  using _head_positions_type =
    std::array<double, 3>;
  _head_positions_type head_positions;
  using _head_velocities_type =
    std::array<double, 3>;
  _head_velocities_type head_velocities;
  using _head_efforts_type =
    std::array<double, 3>;
  _head_efforts_type head_efforts;

  // setters for named parameter idiom
  Type & set__header(
    const std_msgs::msg::Header_<ContainerAllocator> & _arg)
  {
    this->header = _arg;
    return *this;
  }
  Type & set__arm_positions(
    const std::array<double, 14> & _arg)
  {
    this->arm_positions = _arg;
    return *this;
  }
  Type & set__arm_velocities(
    const std::array<double, 14> & _arg)
  {
    this->arm_velocities = _arg;
    return *this;
  }
  Type & set__arm_efforts(
    const std::array<double, 14> & _arg)
  {
    this->arm_efforts = _arg;
    return *this;
  }
  Type & set__body_positions(
    const std::array<double, 6> & _arg)
  {
    this->body_positions = _arg;
    return *this;
  }
  Type & set__body_velocities(
    const std::array<double, 6> & _arg)
  {
    this->body_velocities = _arg;
    return *this;
  }
  Type & set__body_efforts(
    const std::array<double, 6> & _arg)
  {
    this->body_efforts = _arg;
    return *this;
  }
  Type & set__head_positions(
    const std::array<double, 3> & _arg)
  {
    this->head_positions = _arg;
    return *this;
  }
  Type & set__head_velocities(
    const std::array<double, 3> & _arg)
  {
    this->head_velocities = _arg;
    return *this;
  }
  Type & set__head_efforts(
    const std::array<double, 3> & _arg)
  {
    this->head_efforts = _arg;
    return *this;
  }

  // constant declarations

  // pointer types
  using RawPtr =
    marvin_msgs::msg::Jointfeedback_<ContainerAllocator> *;
  using ConstRawPtr =
    const marvin_msgs::msg::Jointfeedback_<ContainerAllocator> *;
  using SharedPtr =
    std::shared_ptr<marvin_msgs::msg::Jointfeedback_<ContainerAllocator>>;
  using ConstSharedPtr =
    std::shared_ptr<marvin_msgs::msg::Jointfeedback_<ContainerAllocator> const>;

  template<typename Deleter = std::default_delete<
      marvin_msgs::msg::Jointfeedback_<ContainerAllocator>>>
  using UniquePtrWithDeleter =
    std::unique_ptr<marvin_msgs::msg::Jointfeedback_<ContainerAllocator>, Deleter>;

  using UniquePtr = UniquePtrWithDeleter<>;

  template<typename Deleter = std::default_delete<
      marvin_msgs::msg::Jointfeedback_<ContainerAllocator>>>
  using ConstUniquePtrWithDeleter =
    std::unique_ptr<marvin_msgs::msg::Jointfeedback_<ContainerAllocator> const, Deleter>;
  using ConstUniquePtr = ConstUniquePtrWithDeleter<>;

  using WeakPtr =
    std::weak_ptr<marvin_msgs::msg::Jointfeedback_<ContainerAllocator>>;
  using ConstWeakPtr =
    std::weak_ptr<marvin_msgs::msg::Jointfeedback_<ContainerAllocator> const>;

  // pointer types similar to ROS 1, use SharedPtr / ConstSharedPtr instead
  // NOTE: Can't use 'using' here because GNU C++ can't parse attributes properly
  typedef DEPRECATED__marvin_msgs__msg__Jointfeedback
    std::shared_ptr<marvin_msgs::msg::Jointfeedback_<ContainerAllocator>>
    Ptr;
  typedef DEPRECATED__marvin_msgs__msg__Jointfeedback
    std::shared_ptr<marvin_msgs::msg::Jointfeedback_<ContainerAllocator> const>
    ConstPtr;

  // comparison operators
  bool operator==(const Jointfeedback_ & other) const
  {
    if (this->header != other.header) {
      return false;
    }
    if (this->arm_positions != other.arm_positions) {
      return false;
    }
    if (this->arm_velocities != other.arm_velocities) {
      return false;
    }
    if (this->arm_efforts != other.arm_efforts) {
      return false;
    }
    if (this->body_positions != other.body_positions) {
      return false;
    }
    if (this->body_velocities != other.body_velocities) {
      return false;
    }
    if (this->body_efforts != other.body_efforts) {
      return false;
    }
    if (this->head_positions != other.head_positions) {
      return false;
    }
    if (this->head_velocities != other.head_velocities) {
      return false;
    }
    if (this->head_efforts != other.head_efforts) {
      return false;
    }
    return true;
  }
  bool operator!=(const Jointfeedback_ & other) const
  {
    return !this->operator==(other);
  }
};  // struct Jointfeedback_

// alias to use template instance with default allocator
using Jointfeedback =
  marvin_msgs::msg::Jointfeedback_<std::allocator<void>>;

// constant definitions

}  // namespace msg

}  // namespace marvin_msgs

#endif  // MARVIN_MSGS__MSG__DETAIL__JOINTFEEDBACK__STRUCT_HPP_
