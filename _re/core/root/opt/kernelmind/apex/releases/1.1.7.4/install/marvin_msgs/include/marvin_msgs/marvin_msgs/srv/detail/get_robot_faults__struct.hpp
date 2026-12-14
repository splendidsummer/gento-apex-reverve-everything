// generated from rosidl_generator_cpp/resource/idl__struct.hpp.em
// with input from marvin_msgs:srv/GetRobotFaults.idl
// generated code does not contain a copyright notice

#ifndef MARVIN_MSGS__SRV__DETAIL__GET_ROBOT_FAULTS__STRUCT_HPP_
#define MARVIN_MSGS__SRV__DETAIL__GET_ROBOT_FAULTS__STRUCT_HPP_

#include <algorithm>
#include <array>
#include <cstdint>
#include <memory>
#include <string>
#include <vector>

#include "rosidl_runtime_cpp/bounded_vector.hpp"
#include "rosidl_runtime_cpp/message_initialization.hpp"


#ifndef _WIN32
# define DEPRECATED__marvin_msgs__srv__GetRobotFaults_Request __attribute__((deprecated))
#else
# define DEPRECATED__marvin_msgs__srv__GetRobotFaults_Request __declspec(deprecated)
#endif

namespace marvin_msgs
{

namespace srv
{

// message struct
template<class ContainerAllocator>
struct GetRobotFaults_Request_
{
  using Type = GetRobotFaults_Request_<ContainerAllocator>;

  explicit GetRobotFaults_Request_(rosidl_runtime_cpp::MessageInitialization _init = rosidl_runtime_cpp::MessageInitialization::ALL)
  {
    if (rosidl_runtime_cpp::MessageInitialization::ALL == _init ||
      rosidl_runtime_cpp::MessageInitialization::ZERO == _init)
    {
      this->structure_needs_at_least_one_member = 0;
    }
  }

  explicit GetRobotFaults_Request_(const ContainerAllocator & _alloc, rosidl_runtime_cpp::MessageInitialization _init = rosidl_runtime_cpp::MessageInitialization::ALL)
  {
    (void)_alloc;
    if (rosidl_runtime_cpp::MessageInitialization::ALL == _init ||
      rosidl_runtime_cpp::MessageInitialization::ZERO == _init)
    {
      this->structure_needs_at_least_one_member = 0;
    }
  }

  // field types and members
  using _structure_needs_at_least_one_member_type =
    uint8_t;
  _structure_needs_at_least_one_member_type structure_needs_at_least_one_member;


  // constant declarations

  // pointer types
  using RawPtr =
    marvin_msgs::srv::GetRobotFaults_Request_<ContainerAllocator> *;
  using ConstRawPtr =
    const marvin_msgs::srv::GetRobotFaults_Request_<ContainerAllocator> *;
  using SharedPtr =
    std::shared_ptr<marvin_msgs::srv::GetRobotFaults_Request_<ContainerAllocator>>;
  using ConstSharedPtr =
    std::shared_ptr<marvin_msgs::srv::GetRobotFaults_Request_<ContainerAllocator> const>;

  template<typename Deleter = std::default_delete<
      marvin_msgs::srv::GetRobotFaults_Request_<ContainerAllocator>>>
  using UniquePtrWithDeleter =
    std::unique_ptr<marvin_msgs::srv::GetRobotFaults_Request_<ContainerAllocator>, Deleter>;

  using UniquePtr = UniquePtrWithDeleter<>;

  template<typename Deleter = std::default_delete<
      marvin_msgs::srv::GetRobotFaults_Request_<ContainerAllocator>>>
  using ConstUniquePtrWithDeleter =
    std::unique_ptr<marvin_msgs::srv::GetRobotFaults_Request_<ContainerAllocator> const, Deleter>;
  using ConstUniquePtr = ConstUniquePtrWithDeleter<>;

  using WeakPtr =
    std::weak_ptr<marvin_msgs::srv::GetRobotFaults_Request_<ContainerAllocator>>;
  using ConstWeakPtr =
    std::weak_ptr<marvin_msgs::srv::GetRobotFaults_Request_<ContainerAllocator> const>;

  // pointer types similar to ROS 1, use SharedPtr / ConstSharedPtr instead
  // NOTE: Can't use 'using' here because GNU C++ can't parse attributes properly
  typedef DEPRECATED__marvin_msgs__srv__GetRobotFaults_Request
    std::shared_ptr<marvin_msgs::srv::GetRobotFaults_Request_<ContainerAllocator>>
    Ptr;
  typedef DEPRECATED__marvin_msgs__srv__GetRobotFaults_Request
    std::shared_ptr<marvin_msgs::srv::GetRobotFaults_Request_<ContainerAllocator> const>
    ConstPtr;

  // comparison operators
  bool operator==(const GetRobotFaults_Request_ & other) const
  {
    if (this->structure_needs_at_least_one_member != other.structure_needs_at_least_one_member) {
      return false;
    }
    return true;
  }
  bool operator!=(const GetRobotFaults_Request_ & other) const
  {
    return !this->operator==(other);
  }
};  // struct GetRobotFaults_Request_

// alias to use template instance with default allocator
using GetRobotFaults_Request =
  marvin_msgs::srv::GetRobotFaults_Request_<std::allocator<void>>;

// constant definitions

}  // namespace srv

}  // namespace marvin_msgs


// Include directives for member types
// Member 'faults'
#include "marvin_msgs/msg/detail/robot_fault__struct.hpp"

#ifndef _WIN32
# define DEPRECATED__marvin_msgs__srv__GetRobotFaults_Response __attribute__((deprecated))
#else
# define DEPRECATED__marvin_msgs__srv__GetRobotFaults_Response __declspec(deprecated)
#endif

namespace marvin_msgs
{

namespace srv
{

// message struct
template<class ContainerAllocator>
struct GetRobotFaults_Response_
{
  using Type = GetRobotFaults_Response_<ContainerAllocator>;

  explicit GetRobotFaults_Response_(rosidl_runtime_cpp::MessageInitialization _init = rosidl_runtime_cpp::MessageInitialization::ALL)
  {
    if (rosidl_runtime_cpp::MessageInitialization::ALL == _init ||
      rosidl_runtime_cpp::MessageInitialization::ZERO == _init)
    {
      this->success = false;
      this->error_code = 0ll;
      this->message = "";
    }
  }

  explicit GetRobotFaults_Response_(const ContainerAllocator & _alloc, rosidl_runtime_cpp::MessageInitialization _init = rosidl_runtime_cpp::MessageInitialization::ALL)
  : message(_alloc)
  {
    if (rosidl_runtime_cpp::MessageInitialization::ALL == _init ||
      rosidl_runtime_cpp::MessageInitialization::ZERO == _init)
    {
      this->success = false;
      this->error_code = 0ll;
      this->message = "";
    }
  }

  // field types and members
  using _success_type =
    bool;
  _success_type success;
  using _error_code_type =
    int64_t;
  _error_code_type error_code;
  using _message_type =
    std::basic_string<char, std::char_traits<char>, typename std::allocator_traits<ContainerAllocator>::template rebind_alloc<char>>;
  _message_type message;
  using _faults_type =
    std::vector<marvin_msgs::msg::RobotFault_<ContainerAllocator>, typename std::allocator_traits<ContainerAllocator>::template rebind_alloc<marvin_msgs::msg::RobotFault_<ContainerAllocator>>>;
  _faults_type faults;

  // setters for named parameter idiom
  Type & set__success(
    const bool & _arg)
  {
    this->success = _arg;
    return *this;
  }
  Type & set__error_code(
    const int64_t & _arg)
  {
    this->error_code = _arg;
    return *this;
  }
  Type & set__message(
    const std::basic_string<char, std::char_traits<char>, typename std::allocator_traits<ContainerAllocator>::template rebind_alloc<char>> & _arg)
  {
    this->message = _arg;
    return *this;
  }
  Type & set__faults(
    const std::vector<marvin_msgs::msg::RobotFault_<ContainerAllocator>, typename std::allocator_traits<ContainerAllocator>::template rebind_alloc<marvin_msgs::msg::RobotFault_<ContainerAllocator>>> & _arg)
  {
    this->faults = _arg;
    return *this;
  }

  // constant declarations

  // pointer types
  using RawPtr =
    marvin_msgs::srv::GetRobotFaults_Response_<ContainerAllocator> *;
  using ConstRawPtr =
    const marvin_msgs::srv::GetRobotFaults_Response_<ContainerAllocator> *;
  using SharedPtr =
    std::shared_ptr<marvin_msgs::srv::GetRobotFaults_Response_<ContainerAllocator>>;
  using ConstSharedPtr =
    std::shared_ptr<marvin_msgs::srv::GetRobotFaults_Response_<ContainerAllocator> const>;

  template<typename Deleter = std::default_delete<
      marvin_msgs::srv::GetRobotFaults_Response_<ContainerAllocator>>>
  using UniquePtrWithDeleter =
    std::unique_ptr<marvin_msgs::srv::GetRobotFaults_Response_<ContainerAllocator>, Deleter>;

  using UniquePtr = UniquePtrWithDeleter<>;

  template<typename Deleter = std::default_delete<
      marvin_msgs::srv::GetRobotFaults_Response_<ContainerAllocator>>>
  using ConstUniquePtrWithDeleter =
    std::unique_ptr<marvin_msgs::srv::GetRobotFaults_Response_<ContainerAllocator> const, Deleter>;
  using ConstUniquePtr = ConstUniquePtrWithDeleter<>;

  using WeakPtr =
    std::weak_ptr<marvin_msgs::srv::GetRobotFaults_Response_<ContainerAllocator>>;
  using ConstWeakPtr =
    std::weak_ptr<marvin_msgs::srv::GetRobotFaults_Response_<ContainerAllocator> const>;

  // pointer types similar to ROS 1, use SharedPtr / ConstSharedPtr instead
  // NOTE: Can't use 'using' here because GNU C++ can't parse attributes properly
  typedef DEPRECATED__marvin_msgs__srv__GetRobotFaults_Response
    std::shared_ptr<marvin_msgs::srv::GetRobotFaults_Response_<ContainerAllocator>>
    Ptr;
  typedef DEPRECATED__marvin_msgs__srv__GetRobotFaults_Response
    std::shared_ptr<marvin_msgs::srv::GetRobotFaults_Response_<ContainerAllocator> const>
    ConstPtr;

  // comparison operators
  bool operator==(const GetRobotFaults_Response_ & other) const
  {
    if (this->success != other.success) {
      return false;
    }
    if (this->error_code != other.error_code) {
      return false;
    }
    if (this->message != other.message) {
      return false;
    }
    if (this->faults != other.faults) {
      return false;
    }
    return true;
  }
  bool operator!=(const GetRobotFaults_Response_ & other) const
  {
    return !this->operator==(other);
  }
};  // struct GetRobotFaults_Response_

// alias to use template instance with default allocator
using GetRobotFaults_Response =
  marvin_msgs::srv::GetRobotFaults_Response_<std::allocator<void>>;

// constant definitions

}  // namespace srv

}  // namespace marvin_msgs

namespace marvin_msgs
{

namespace srv
{

struct GetRobotFaults
{
  using Request = marvin_msgs::srv::GetRobotFaults_Request;
  using Response = marvin_msgs::srv::GetRobotFaults_Response;
};

}  // namespace srv

}  // namespace marvin_msgs

#endif  // MARVIN_MSGS__SRV__DETAIL__GET_ROBOT_FAULTS__STRUCT_HPP_
