// generated from rosidl_generator_cpp/resource/idl__struct.hpp.em
// with input from marvin_msgs:msg/RobotFault.idl
// generated code does not contain a copyright notice

#ifndef MARVIN_MSGS__MSG__DETAIL__ROBOT_FAULT__STRUCT_HPP_
#define MARVIN_MSGS__MSG__DETAIL__ROBOT_FAULT__STRUCT_HPP_

#include <algorithm>
#include <array>
#include <cstdint>
#include <memory>
#include <string>
#include <vector>

#include "rosidl_runtime_cpp/bounded_vector.hpp"
#include "rosidl_runtime_cpp/message_initialization.hpp"


#ifndef _WIN32
# define DEPRECATED__marvin_msgs__msg__RobotFault __attribute__((deprecated))
#else
# define DEPRECATED__marvin_msgs__msg__RobotFault __declspec(deprecated)
#endif

namespace marvin_msgs
{

namespace msg
{

// message struct
template<class ContainerAllocator>
struct RobotFault_
{
  using Type = RobotFault_<ContainerAllocator>;

  explicit RobotFault_(rosidl_runtime_cpp::MessageInitialization _init = rosidl_runtime_cpp::MessageInitialization::ALL)
  {
    if (rosidl_runtime_cpp::MessageInitialization::ALL == _init ||
      rosidl_runtime_cpp::MessageInitialization::ZERO == _init)
    {
      this->component = "";
      this->current_state = 0;
      this->commanded_state = 0;
      this->state_error_code = 0ul;
      this->has_fault = false;
    }
  }

  explicit RobotFault_(const ContainerAllocator & _alloc, rosidl_runtime_cpp::MessageInitialization _init = rosidl_runtime_cpp::MessageInitialization::ALL)
  : component(_alloc)
  {
    if (rosidl_runtime_cpp::MessageInitialization::ALL == _init ||
      rosidl_runtime_cpp::MessageInitialization::ZERO == _init)
    {
      this->component = "";
      this->current_state = 0;
      this->commanded_state = 0;
      this->state_error_code = 0ul;
      this->has_fault = false;
    }
  }

  // field types and members
  using _component_type =
    std::basic_string<char, std::char_traits<char>, typename std::allocator_traits<ContainerAllocator>::template rebind_alloc<char>>;
  _component_type component;
  using _current_state_type =
    uint16_t;
  _current_state_type current_state;
  using _commanded_state_type =
    uint16_t;
  _commanded_state_type commanded_state;
  using _state_error_code_type =
    uint32_t;
  _state_error_code_type state_error_code;
  using _servo_error_codes_type =
    std::vector<uint32_t, typename std::allocator_traits<ContainerAllocator>::template rebind_alloc<uint32_t>>;
  _servo_error_codes_type servo_error_codes;
  using _has_fault_type =
    bool;
  _has_fault_type has_fault;

  // setters for named parameter idiom
  Type & set__component(
    const std::basic_string<char, std::char_traits<char>, typename std::allocator_traits<ContainerAllocator>::template rebind_alloc<char>> & _arg)
  {
    this->component = _arg;
    return *this;
  }
  Type & set__current_state(
    const uint16_t & _arg)
  {
    this->current_state = _arg;
    return *this;
  }
  Type & set__commanded_state(
    const uint16_t & _arg)
  {
    this->commanded_state = _arg;
    return *this;
  }
  Type & set__state_error_code(
    const uint32_t & _arg)
  {
    this->state_error_code = _arg;
    return *this;
  }
  Type & set__servo_error_codes(
    const std::vector<uint32_t, typename std::allocator_traits<ContainerAllocator>::template rebind_alloc<uint32_t>> & _arg)
  {
    this->servo_error_codes = _arg;
    return *this;
  }
  Type & set__has_fault(
    const bool & _arg)
  {
    this->has_fault = _arg;
    return *this;
  }

  // constant declarations

  // pointer types
  using RawPtr =
    marvin_msgs::msg::RobotFault_<ContainerAllocator> *;
  using ConstRawPtr =
    const marvin_msgs::msg::RobotFault_<ContainerAllocator> *;
  using SharedPtr =
    std::shared_ptr<marvin_msgs::msg::RobotFault_<ContainerAllocator>>;
  using ConstSharedPtr =
    std::shared_ptr<marvin_msgs::msg::RobotFault_<ContainerAllocator> const>;

  template<typename Deleter = std::default_delete<
      marvin_msgs::msg::RobotFault_<ContainerAllocator>>>
  using UniquePtrWithDeleter =
    std::unique_ptr<marvin_msgs::msg::RobotFault_<ContainerAllocator>, Deleter>;

  using UniquePtr = UniquePtrWithDeleter<>;

  template<typename Deleter = std::default_delete<
      marvin_msgs::msg::RobotFault_<ContainerAllocator>>>
  using ConstUniquePtrWithDeleter =
    std::unique_ptr<marvin_msgs::msg::RobotFault_<ContainerAllocator> const, Deleter>;
  using ConstUniquePtr = ConstUniquePtrWithDeleter<>;

  using WeakPtr =
    std::weak_ptr<marvin_msgs::msg::RobotFault_<ContainerAllocator>>;
  using ConstWeakPtr =
    std::weak_ptr<marvin_msgs::msg::RobotFault_<ContainerAllocator> const>;

  // pointer types similar to ROS 1, use SharedPtr / ConstSharedPtr instead
  // NOTE: Can't use 'using' here because GNU C++ can't parse attributes properly
  typedef DEPRECATED__marvin_msgs__msg__RobotFault
    std::shared_ptr<marvin_msgs::msg::RobotFault_<ContainerAllocator>>
    Ptr;
  typedef DEPRECATED__marvin_msgs__msg__RobotFault
    std::shared_ptr<marvin_msgs::msg::RobotFault_<ContainerAllocator> const>
    ConstPtr;

  // comparison operators
  bool operator==(const RobotFault_ & other) const
  {
    if (this->component != other.component) {
      return false;
    }
    if (this->current_state != other.current_state) {
      return false;
    }
    if (this->commanded_state != other.commanded_state) {
      return false;
    }
    if (this->state_error_code != other.state_error_code) {
      return false;
    }
    if (this->servo_error_codes != other.servo_error_codes) {
      return false;
    }
    if (this->has_fault != other.has_fault) {
      return false;
    }
    return true;
  }
  bool operator!=(const RobotFault_ & other) const
  {
    return !this->operator==(other);
  }
};  // struct RobotFault_

// alias to use template instance with default allocator
using RobotFault =
  marvin_msgs::msg::RobotFault_<std::allocator<void>>;

// constant definitions

}  // namespace msg

}  // namespace marvin_msgs

#endif  // MARVIN_MSGS__MSG__DETAIL__ROBOT_FAULT__STRUCT_HPP_
