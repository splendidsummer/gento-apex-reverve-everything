// generated from rosidl_generator_cpp/resource/idl__struct.hpp.em
// with input from move:srv/SetParkingMode.idl
// generated code does not contain a copyright notice

#ifndef MOVE__SRV__DETAIL__SET_PARKING_MODE__STRUCT_HPP_
#define MOVE__SRV__DETAIL__SET_PARKING_MODE__STRUCT_HPP_

#include <algorithm>
#include <array>
#include <cstdint>
#include <memory>
#include <string>
#include <vector>

#include "rosidl_runtime_cpp/bounded_vector.hpp"
#include "rosidl_runtime_cpp/message_initialization.hpp"


#ifndef _WIN32
# define DEPRECATED__move__srv__SetParkingMode_Request __attribute__((deprecated))
#else
# define DEPRECATED__move__srv__SetParkingMode_Request __declspec(deprecated)
#endif

namespace move
{

namespace srv
{

// message struct
template<class ContainerAllocator>
struct SetParkingMode_Request_
{
  using Type = SetParkingMode_Request_<ContainerAllocator>;

  explicit SetParkingMode_Request_(rosidl_runtime_cpp::MessageInitialization _init = rosidl_runtime_cpp::MessageInitialization::ALL)
  {
    if (rosidl_runtime_cpp::MessageInitialization::ALL == _init ||
      rosidl_runtime_cpp::MessageInitialization::ZERO == _init)
    {
      this->enable = false;
    }
  }

  explicit SetParkingMode_Request_(const ContainerAllocator & _alloc, rosidl_runtime_cpp::MessageInitialization _init = rosidl_runtime_cpp::MessageInitialization::ALL)
  {
    (void)_alloc;
    if (rosidl_runtime_cpp::MessageInitialization::ALL == _init ||
      rosidl_runtime_cpp::MessageInitialization::ZERO == _init)
    {
      this->enable = false;
    }
  }

  // field types and members
  using _enable_type =
    bool;
  _enable_type enable;

  // setters for named parameter idiom
  Type & set__enable(
    const bool & _arg)
  {
    this->enable = _arg;
    return *this;
  }

  // constant declarations

  // pointer types
  using RawPtr =
    move::srv::SetParkingMode_Request_<ContainerAllocator> *;
  using ConstRawPtr =
    const move::srv::SetParkingMode_Request_<ContainerAllocator> *;
  using SharedPtr =
    std::shared_ptr<move::srv::SetParkingMode_Request_<ContainerAllocator>>;
  using ConstSharedPtr =
    std::shared_ptr<move::srv::SetParkingMode_Request_<ContainerAllocator> const>;

  template<typename Deleter = std::default_delete<
      move::srv::SetParkingMode_Request_<ContainerAllocator>>>
  using UniquePtrWithDeleter =
    std::unique_ptr<move::srv::SetParkingMode_Request_<ContainerAllocator>, Deleter>;

  using UniquePtr = UniquePtrWithDeleter<>;

  template<typename Deleter = std::default_delete<
      move::srv::SetParkingMode_Request_<ContainerAllocator>>>
  using ConstUniquePtrWithDeleter =
    std::unique_ptr<move::srv::SetParkingMode_Request_<ContainerAllocator> const, Deleter>;
  using ConstUniquePtr = ConstUniquePtrWithDeleter<>;

  using WeakPtr =
    std::weak_ptr<move::srv::SetParkingMode_Request_<ContainerAllocator>>;
  using ConstWeakPtr =
    std::weak_ptr<move::srv::SetParkingMode_Request_<ContainerAllocator> const>;

  // pointer types similar to ROS 1, use SharedPtr / ConstSharedPtr instead
  // NOTE: Can't use 'using' here because GNU C++ can't parse attributes properly
  typedef DEPRECATED__move__srv__SetParkingMode_Request
    std::shared_ptr<move::srv::SetParkingMode_Request_<ContainerAllocator>>
    Ptr;
  typedef DEPRECATED__move__srv__SetParkingMode_Request
    std::shared_ptr<move::srv::SetParkingMode_Request_<ContainerAllocator> const>
    ConstPtr;

  // comparison operators
  bool operator==(const SetParkingMode_Request_ & other) const
  {
    if (this->enable != other.enable) {
      return false;
    }
    return true;
  }
  bool operator!=(const SetParkingMode_Request_ & other) const
  {
    return !this->operator==(other);
  }
};  // struct SetParkingMode_Request_

// alias to use template instance with default allocator
using SetParkingMode_Request =
  move::srv::SetParkingMode_Request_<std::allocator<void>>;

// constant definitions

}  // namespace srv

}  // namespace move


#ifndef _WIN32
# define DEPRECATED__move__srv__SetParkingMode_Response __attribute__((deprecated))
#else
# define DEPRECATED__move__srv__SetParkingMode_Response __declspec(deprecated)
#endif

namespace move
{

namespace srv
{

// message struct
template<class ContainerAllocator>
struct SetParkingMode_Response_
{
  using Type = SetParkingMode_Response_<ContainerAllocator>;

  explicit SetParkingMode_Response_(rosidl_runtime_cpp::MessageInitialization _init = rosidl_runtime_cpp::MessageInitialization::ALL)
  {
    if (rosidl_runtime_cpp::MessageInitialization::ALL == _init ||
      rosidl_runtime_cpp::MessageInitialization::ZERO == _init)
    {
      this->error_code = 0ul;
      this->error_msg = "";
    }
  }

  explicit SetParkingMode_Response_(const ContainerAllocator & _alloc, rosidl_runtime_cpp::MessageInitialization _init = rosidl_runtime_cpp::MessageInitialization::ALL)
  : error_msg(_alloc)
  {
    if (rosidl_runtime_cpp::MessageInitialization::ALL == _init ||
      rosidl_runtime_cpp::MessageInitialization::ZERO == _init)
    {
      this->error_code = 0ul;
      this->error_msg = "";
    }
  }

  // field types and members
  using _error_code_type =
    uint32_t;
  _error_code_type error_code;
  using _error_msg_type =
    std::basic_string<char, std::char_traits<char>, typename std::allocator_traits<ContainerAllocator>::template rebind_alloc<char>>;
  _error_msg_type error_msg;

  // setters for named parameter idiom
  Type & set__error_code(
    const uint32_t & _arg)
  {
    this->error_code = _arg;
    return *this;
  }
  Type & set__error_msg(
    const std::basic_string<char, std::char_traits<char>, typename std::allocator_traits<ContainerAllocator>::template rebind_alloc<char>> & _arg)
  {
    this->error_msg = _arg;
    return *this;
  }

  // constant declarations

  // pointer types
  using RawPtr =
    move::srv::SetParkingMode_Response_<ContainerAllocator> *;
  using ConstRawPtr =
    const move::srv::SetParkingMode_Response_<ContainerAllocator> *;
  using SharedPtr =
    std::shared_ptr<move::srv::SetParkingMode_Response_<ContainerAllocator>>;
  using ConstSharedPtr =
    std::shared_ptr<move::srv::SetParkingMode_Response_<ContainerAllocator> const>;

  template<typename Deleter = std::default_delete<
      move::srv::SetParkingMode_Response_<ContainerAllocator>>>
  using UniquePtrWithDeleter =
    std::unique_ptr<move::srv::SetParkingMode_Response_<ContainerAllocator>, Deleter>;

  using UniquePtr = UniquePtrWithDeleter<>;

  template<typename Deleter = std::default_delete<
      move::srv::SetParkingMode_Response_<ContainerAllocator>>>
  using ConstUniquePtrWithDeleter =
    std::unique_ptr<move::srv::SetParkingMode_Response_<ContainerAllocator> const, Deleter>;
  using ConstUniquePtr = ConstUniquePtrWithDeleter<>;

  using WeakPtr =
    std::weak_ptr<move::srv::SetParkingMode_Response_<ContainerAllocator>>;
  using ConstWeakPtr =
    std::weak_ptr<move::srv::SetParkingMode_Response_<ContainerAllocator> const>;

  // pointer types similar to ROS 1, use SharedPtr / ConstSharedPtr instead
  // NOTE: Can't use 'using' here because GNU C++ can't parse attributes properly
  typedef DEPRECATED__move__srv__SetParkingMode_Response
    std::shared_ptr<move::srv::SetParkingMode_Response_<ContainerAllocator>>
    Ptr;
  typedef DEPRECATED__move__srv__SetParkingMode_Response
    std::shared_ptr<move::srv::SetParkingMode_Response_<ContainerAllocator> const>
    ConstPtr;

  // comparison operators
  bool operator==(const SetParkingMode_Response_ & other) const
  {
    if (this->error_code != other.error_code) {
      return false;
    }
    if (this->error_msg != other.error_msg) {
      return false;
    }
    return true;
  }
  bool operator!=(const SetParkingMode_Response_ & other) const
  {
    return !this->operator==(other);
  }
};  // struct SetParkingMode_Response_

// alias to use template instance with default allocator
using SetParkingMode_Response =
  move::srv::SetParkingMode_Response_<std::allocator<void>>;

// constant definitions

}  // namespace srv

}  // namespace move

namespace move
{

namespace srv
{

struct SetParkingMode
{
  using Request = move::srv::SetParkingMode_Request;
  using Response = move::srv::SetParkingMode_Response;
};

}  // namespace srv

}  // namespace move

#endif  // MOVE__SRV__DETAIL__SET_PARKING_MODE__STRUCT_HPP_
