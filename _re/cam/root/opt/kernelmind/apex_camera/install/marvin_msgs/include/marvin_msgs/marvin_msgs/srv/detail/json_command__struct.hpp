// generated from rosidl_generator_cpp/resource/idl__struct.hpp.em
// with input from marvin_msgs:srv/JsonCommand.idl
// generated code does not contain a copyright notice

#ifndef MARVIN_MSGS__SRV__DETAIL__JSON_COMMAND__STRUCT_HPP_
#define MARVIN_MSGS__SRV__DETAIL__JSON_COMMAND__STRUCT_HPP_

#include <algorithm>
#include <array>
#include <cstdint>
#include <memory>
#include <string>
#include <vector>

#include "rosidl_runtime_cpp/bounded_vector.hpp"
#include "rosidl_runtime_cpp/message_initialization.hpp"


#ifndef _WIN32
# define DEPRECATED__marvin_msgs__srv__JsonCommand_Request __attribute__((deprecated))
#else
# define DEPRECATED__marvin_msgs__srv__JsonCommand_Request __declspec(deprecated)
#endif

namespace marvin_msgs
{

namespace srv
{

// message struct
template<class ContainerAllocator>
struct JsonCommand_Request_
{
  using Type = JsonCommand_Request_<ContainerAllocator>;

  explicit JsonCommand_Request_(rosidl_runtime_cpp::MessageInitialization _init = rosidl_runtime_cpp::MessageInitialization::ALL)
  {
    if (rosidl_runtime_cpp::MessageInitialization::ALL == _init ||
      rosidl_runtime_cpp::MessageInitialization::ZERO == _init)
    {
      this->command_json = "";
    }
  }

  explicit JsonCommand_Request_(const ContainerAllocator & _alloc, rosidl_runtime_cpp::MessageInitialization _init = rosidl_runtime_cpp::MessageInitialization::ALL)
  : command_json(_alloc)
  {
    if (rosidl_runtime_cpp::MessageInitialization::ALL == _init ||
      rosidl_runtime_cpp::MessageInitialization::ZERO == _init)
    {
      this->command_json = "";
    }
  }

  // field types and members
  using _command_json_type =
    std::basic_string<char, std::char_traits<char>, typename std::allocator_traits<ContainerAllocator>::template rebind_alloc<char>>;
  _command_json_type command_json;

  // setters for named parameter idiom
  Type & set__command_json(
    const std::basic_string<char, std::char_traits<char>, typename std::allocator_traits<ContainerAllocator>::template rebind_alloc<char>> & _arg)
  {
    this->command_json = _arg;
    return *this;
  }

  // constant declarations

  // pointer types
  using RawPtr =
    marvin_msgs::srv::JsonCommand_Request_<ContainerAllocator> *;
  using ConstRawPtr =
    const marvin_msgs::srv::JsonCommand_Request_<ContainerAllocator> *;
  using SharedPtr =
    std::shared_ptr<marvin_msgs::srv::JsonCommand_Request_<ContainerAllocator>>;
  using ConstSharedPtr =
    std::shared_ptr<marvin_msgs::srv::JsonCommand_Request_<ContainerAllocator> const>;

  template<typename Deleter = std::default_delete<
      marvin_msgs::srv::JsonCommand_Request_<ContainerAllocator>>>
  using UniquePtrWithDeleter =
    std::unique_ptr<marvin_msgs::srv::JsonCommand_Request_<ContainerAllocator>, Deleter>;

  using UniquePtr = UniquePtrWithDeleter<>;

  template<typename Deleter = std::default_delete<
      marvin_msgs::srv::JsonCommand_Request_<ContainerAllocator>>>
  using ConstUniquePtrWithDeleter =
    std::unique_ptr<marvin_msgs::srv::JsonCommand_Request_<ContainerAllocator> const, Deleter>;
  using ConstUniquePtr = ConstUniquePtrWithDeleter<>;

  using WeakPtr =
    std::weak_ptr<marvin_msgs::srv::JsonCommand_Request_<ContainerAllocator>>;
  using ConstWeakPtr =
    std::weak_ptr<marvin_msgs::srv::JsonCommand_Request_<ContainerAllocator> const>;

  // pointer types similar to ROS 1, use SharedPtr / ConstSharedPtr instead
  // NOTE: Can't use 'using' here because GNU C++ can't parse attributes properly
  typedef DEPRECATED__marvin_msgs__srv__JsonCommand_Request
    std::shared_ptr<marvin_msgs::srv::JsonCommand_Request_<ContainerAllocator>>
    Ptr;
  typedef DEPRECATED__marvin_msgs__srv__JsonCommand_Request
    std::shared_ptr<marvin_msgs::srv::JsonCommand_Request_<ContainerAllocator> const>
    ConstPtr;

  // comparison operators
  bool operator==(const JsonCommand_Request_ & other) const
  {
    if (this->command_json != other.command_json) {
      return false;
    }
    return true;
  }
  bool operator!=(const JsonCommand_Request_ & other) const
  {
    return !this->operator==(other);
  }
};  // struct JsonCommand_Request_

// alias to use template instance with default allocator
using JsonCommand_Request =
  marvin_msgs::srv::JsonCommand_Request_<std::allocator<void>>;

// constant definitions

}  // namespace srv

}  // namespace marvin_msgs


#ifndef _WIN32
# define DEPRECATED__marvin_msgs__srv__JsonCommand_Response __attribute__((deprecated))
#else
# define DEPRECATED__marvin_msgs__srv__JsonCommand_Response __declspec(deprecated)
#endif

namespace marvin_msgs
{

namespace srv
{

// message struct
template<class ContainerAllocator>
struct JsonCommand_Response_
{
  using Type = JsonCommand_Response_<ContainerAllocator>;

  explicit JsonCommand_Response_(rosidl_runtime_cpp::MessageInitialization _init = rosidl_runtime_cpp::MessageInitialization::ALL)
  {
    if (rosidl_runtime_cpp::MessageInitialization::ALL == _init ||
      rosidl_runtime_cpp::MessageInitialization::ZERO == _init)
    {
      this->success = false;
      this->message = "";
      this->result_json = "";
    }
  }

  explicit JsonCommand_Response_(const ContainerAllocator & _alloc, rosidl_runtime_cpp::MessageInitialization _init = rosidl_runtime_cpp::MessageInitialization::ALL)
  : message(_alloc),
    result_json(_alloc)
  {
    if (rosidl_runtime_cpp::MessageInitialization::ALL == _init ||
      rosidl_runtime_cpp::MessageInitialization::ZERO == _init)
    {
      this->success = false;
      this->message = "";
      this->result_json = "";
    }
  }

  // field types and members
  using _success_type =
    bool;
  _success_type success;
  using _message_type =
    std::basic_string<char, std::char_traits<char>, typename std::allocator_traits<ContainerAllocator>::template rebind_alloc<char>>;
  _message_type message;
  using _result_json_type =
    std::basic_string<char, std::char_traits<char>, typename std::allocator_traits<ContainerAllocator>::template rebind_alloc<char>>;
  _result_json_type result_json;

  // setters for named parameter idiom
  Type & set__success(
    const bool & _arg)
  {
    this->success = _arg;
    return *this;
  }
  Type & set__message(
    const std::basic_string<char, std::char_traits<char>, typename std::allocator_traits<ContainerAllocator>::template rebind_alloc<char>> & _arg)
  {
    this->message = _arg;
    return *this;
  }
  Type & set__result_json(
    const std::basic_string<char, std::char_traits<char>, typename std::allocator_traits<ContainerAllocator>::template rebind_alloc<char>> & _arg)
  {
    this->result_json = _arg;
    return *this;
  }

  // constant declarations

  // pointer types
  using RawPtr =
    marvin_msgs::srv::JsonCommand_Response_<ContainerAllocator> *;
  using ConstRawPtr =
    const marvin_msgs::srv::JsonCommand_Response_<ContainerAllocator> *;
  using SharedPtr =
    std::shared_ptr<marvin_msgs::srv::JsonCommand_Response_<ContainerAllocator>>;
  using ConstSharedPtr =
    std::shared_ptr<marvin_msgs::srv::JsonCommand_Response_<ContainerAllocator> const>;

  template<typename Deleter = std::default_delete<
      marvin_msgs::srv::JsonCommand_Response_<ContainerAllocator>>>
  using UniquePtrWithDeleter =
    std::unique_ptr<marvin_msgs::srv::JsonCommand_Response_<ContainerAllocator>, Deleter>;

  using UniquePtr = UniquePtrWithDeleter<>;

  template<typename Deleter = std::default_delete<
      marvin_msgs::srv::JsonCommand_Response_<ContainerAllocator>>>
  using ConstUniquePtrWithDeleter =
    std::unique_ptr<marvin_msgs::srv::JsonCommand_Response_<ContainerAllocator> const, Deleter>;
  using ConstUniquePtr = ConstUniquePtrWithDeleter<>;

  using WeakPtr =
    std::weak_ptr<marvin_msgs::srv::JsonCommand_Response_<ContainerAllocator>>;
  using ConstWeakPtr =
    std::weak_ptr<marvin_msgs::srv::JsonCommand_Response_<ContainerAllocator> const>;

  // pointer types similar to ROS 1, use SharedPtr / ConstSharedPtr instead
  // NOTE: Can't use 'using' here because GNU C++ can't parse attributes properly
  typedef DEPRECATED__marvin_msgs__srv__JsonCommand_Response
    std::shared_ptr<marvin_msgs::srv::JsonCommand_Response_<ContainerAllocator>>
    Ptr;
  typedef DEPRECATED__marvin_msgs__srv__JsonCommand_Response
    std::shared_ptr<marvin_msgs::srv::JsonCommand_Response_<ContainerAllocator> const>
    ConstPtr;

  // comparison operators
  bool operator==(const JsonCommand_Response_ & other) const
  {
    if (this->success != other.success) {
      return false;
    }
    if (this->message != other.message) {
      return false;
    }
    if (this->result_json != other.result_json) {
      return false;
    }
    return true;
  }
  bool operator!=(const JsonCommand_Response_ & other) const
  {
    return !this->operator==(other);
  }
};  // struct JsonCommand_Response_

// alias to use template instance with default allocator
using JsonCommand_Response =
  marvin_msgs::srv::JsonCommand_Response_<std::allocator<void>>;

// constant definitions

}  // namespace srv

}  // namespace marvin_msgs

namespace marvin_msgs
{

namespace srv
{

struct JsonCommand
{
  using Request = marvin_msgs::srv::JsonCommand_Request;
  using Response = marvin_msgs::srv::JsonCommand_Response;
};

}  // namespace srv

}  // namespace marvin_msgs

#endif  // MARVIN_MSGS__SRV__DETAIL__JSON_COMMAND__STRUCT_HPP_
