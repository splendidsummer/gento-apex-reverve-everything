// generated from rosidl_generator_cpp/resource/idl__struct.hpp.em
// with input from move:action/MoveRelative.idl
// generated code does not contain a copyright notice

#ifndef MOVE__ACTION__DETAIL__MOVE_RELATIVE__STRUCT_HPP_
#define MOVE__ACTION__DETAIL__MOVE_RELATIVE__STRUCT_HPP_

#include <algorithm>
#include <array>
#include <cstdint>
#include <memory>
#include <string>
#include <vector>

#include "rosidl_runtime_cpp/bounded_vector.hpp"
#include "rosidl_runtime_cpp/message_initialization.hpp"


// Include directives for member types
// Member 'relative_pose'
#include "geometry_msgs/msg/detail/pose__struct.hpp"

#ifndef _WIN32
# define DEPRECATED__move__action__MoveRelative_Goal __attribute__((deprecated))
#else
# define DEPRECATED__move__action__MoveRelative_Goal __declspec(deprecated)
#endif

namespace move
{

namespace action
{

// message struct
template<class ContainerAllocator>
struct MoveRelative_Goal_
{
  using Type = MoveRelative_Goal_<ContainerAllocator>;

  explicit MoveRelative_Goal_(rosidl_runtime_cpp::MessageInitialization _init = rosidl_runtime_cpp::MessageInitialization::ALL)
  : relative_pose(_init)
  {
    (void)_init;
  }

  explicit MoveRelative_Goal_(const ContainerAllocator & _alloc, rosidl_runtime_cpp::MessageInitialization _init = rosidl_runtime_cpp::MessageInitialization::ALL)
  : relative_pose(_alloc, _init)
  {
    (void)_init;
  }

  // field types and members
  using _relative_pose_type =
    geometry_msgs::msg::Pose_<ContainerAllocator>;
  _relative_pose_type relative_pose;

  // setters for named parameter idiom
  Type & set__relative_pose(
    const geometry_msgs::msg::Pose_<ContainerAllocator> & _arg)
  {
    this->relative_pose = _arg;
    return *this;
  }

  // constant declarations

  // pointer types
  using RawPtr =
    move::action::MoveRelative_Goal_<ContainerAllocator> *;
  using ConstRawPtr =
    const move::action::MoveRelative_Goal_<ContainerAllocator> *;
  using SharedPtr =
    std::shared_ptr<move::action::MoveRelative_Goal_<ContainerAllocator>>;
  using ConstSharedPtr =
    std::shared_ptr<move::action::MoveRelative_Goal_<ContainerAllocator> const>;

  template<typename Deleter = std::default_delete<
      move::action::MoveRelative_Goal_<ContainerAllocator>>>
  using UniquePtrWithDeleter =
    std::unique_ptr<move::action::MoveRelative_Goal_<ContainerAllocator>, Deleter>;

  using UniquePtr = UniquePtrWithDeleter<>;

  template<typename Deleter = std::default_delete<
      move::action::MoveRelative_Goal_<ContainerAllocator>>>
  using ConstUniquePtrWithDeleter =
    std::unique_ptr<move::action::MoveRelative_Goal_<ContainerAllocator> const, Deleter>;
  using ConstUniquePtr = ConstUniquePtrWithDeleter<>;

  using WeakPtr =
    std::weak_ptr<move::action::MoveRelative_Goal_<ContainerAllocator>>;
  using ConstWeakPtr =
    std::weak_ptr<move::action::MoveRelative_Goal_<ContainerAllocator> const>;

  // pointer types similar to ROS 1, use SharedPtr / ConstSharedPtr instead
  // NOTE: Can't use 'using' here because GNU C++ can't parse attributes properly
  typedef DEPRECATED__move__action__MoveRelative_Goal
    std::shared_ptr<move::action::MoveRelative_Goal_<ContainerAllocator>>
    Ptr;
  typedef DEPRECATED__move__action__MoveRelative_Goal
    std::shared_ptr<move::action::MoveRelative_Goal_<ContainerAllocator> const>
    ConstPtr;

  // comparison operators
  bool operator==(const MoveRelative_Goal_ & other) const
  {
    if (this->relative_pose != other.relative_pose) {
      return false;
    }
    return true;
  }
  bool operator!=(const MoveRelative_Goal_ & other) const
  {
    return !this->operator==(other);
  }
};  // struct MoveRelative_Goal_

// alias to use template instance with default allocator
using MoveRelative_Goal =
  move::action::MoveRelative_Goal_<std::allocator<void>>;

// constant definitions

}  // namespace action

}  // namespace move


#ifndef _WIN32
# define DEPRECATED__move__action__MoveRelative_Result __attribute__((deprecated))
#else
# define DEPRECATED__move__action__MoveRelative_Result __declspec(deprecated)
#endif

namespace move
{

namespace action
{

// message struct
template<class ContainerAllocator>
struct MoveRelative_Result_
{
  using Type = MoveRelative_Result_<ContainerAllocator>;

  explicit MoveRelative_Result_(rosidl_runtime_cpp::MessageInitialization _init = rosidl_runtime_cpp::MessageInitialization::ALL)
  {
    if (rosidl_runtime_cpp::MessageInitialization::ALL == _init ||
      rosidl_runtime_cpp::MessageInitialization::ZERO == _init)
    {
      this->error_code = 0ul;
      this->error_msg = "";
    }
  }

  explicit MoveRelative_Result_(const ContainerAllocator & _alloc, rosidl_runtime_cpp::MessageInitialization _init = rosidl_runtime_cpp::MessageInitialization::ALL)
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
    move::action::MoveRelative_Result_<ContainerAllocator> *;
  using ConstRawPtr =
    const move::action::MoveRelative_Result_<ContainerAllocator> *;
  using SharedPtr =
    std::shared_ptr<move::action::MoveRelative_Result_<ContainerAllocator>>;
  using ConstSharedPtr =
    std::shared_ptr<move::action::MoveRelative_Result_<ContainerAllocator> const>;

  template<typename Deleter = std::default_delete<
      move::action::MoveRelative_Result_<ContainerAllocator>>>
  using UniquePtrWithDeleter =
    std::unique_ptr<move::action::MoveRelative_Result_<ContainerAllocator>, Deleter>;

  using UniquePtr = UniquePtrWithDeleter<>;

  template<typename Deleter = std::default_delete<
      move::action::MoveRelative_Result_<ContainerAllocator>>>
  using ConstUniquePtrWithDeleter =
    std::unique_ptr<move::action::MoveRelative_Result_<ContainerAllocator> const, Deleter>;
  using ConstUniquePtr = ConstUniquePtrWithDeleter<>;

  using WeakPtr =
    std::weak_ptr<move::action::MoveRelative_Result_<ContainerAllocator>>;
  using ConstWeakPtr =
    std::weak_ptr<move::action::MoveRelative_Result_<ContainerAllocator> const>;

  // pointer types similar to ROS 1, use SharedPtr / ConstSharedPtr instead
  // NOTE: Can't use 'using' here because GNU C++ can't parse attributes properly
  typedef DEPRECATED__move__action__MoveRelative_Result
    std::shared_ptr<move::action::MoveRelative_Result_<ContainerAllocator>>
    Ptr;
  typedef DEPRECATED__move__action__MoveRelative_Result
    std::shared_ptr<move::action::MoveRelative_Result_<ContainerAllocator> const>
    ConstPtr;

  // comparison operators
  bool operator==(const MoveRelative_Result_ & other) const
  {
    if (this->error_code != other.error_code) {
      return false;
    }
    if (this->error_msg != other.error_msg) {
      return false;
    }
    return true;
  }
  bool operator!=(const MoveRelative_Result_ & other) const
  {
    return !this->operator==(other);
  }
};  // struct MoveRelative_Result_

// alias to use template instance with default allocator
using MoveRelative_Result =
  move::action::MoveRelative_Result_<std::allocator<void>>;

// constant definitions

}  // namespace action

}  // namespace move


#ifndef _WIN32
# define DEPRECATED__move__action__MoveRelative_Feedback __attribute__((deprecated))
#else
# define DEPRECATED__move__action__MoveRelative_Feedback __declspec(deprecated)
#endif

namespace move
{

namespace action
{

// message struct
template<class ContainerAllocator>
struct MoveRelative_Feedback_
{
  using Type = MoveRelative_Feedback_<ContainerAllocator>;

  explicit MoveRelative_Feedback_(rosidl_runtime_cpp::MessageInitialization _init = rosidl_runtime_cpp::MessageInitialization::ALL)
  {
    if (rosidl_runtime_cpp::MessageInitialization::ALL == _init ||
      rosidl_runtime_cpp::MessageInitialization::ZERO == _init)
    {
      this->progress = 0.0;
    }
  }

  explicit MoveRelative_Feedback_(const ContainerAllocator & _alloc, rosidl_runtime_cpp::MessageInitialization _init = rosidl_runtime_cpp::MessageInitialization::ALL)
  {
    (void)_alloc;
    if (rosidl_runtime_cpp::MessageInitialization::ALL == _init ||
      rosidl_runtime_cpp::MessageInitialization::ZERO == _init)
    {
      this->progress = 0.0;
    }
  }

  // field types and members
  using _progress_type =
    double;
  _progress_type progress;

  // setters for named parameter idiom
  Type & set__progress(
    const double & _arg)
  {
    this->progress = _arg;
    return *this;
  }

  // constant declarations

  // pointer types
  using RawPtr =
    move::action::MoveRelative_Feedback_<ContainerAllocator> *;
  using ConstRawPtr =
    const move::action::MoveRelative_Feedback_<ContainerAllocator> *;
  using SharedPtr =
    std::shared_ptr<move::action::MoveRelative_Feedback_<ContainerAllocator>>;
  using ConstSharedPtr =
    std::shared_ptr<move::action::MoveRelative_Feedback_<ContainerAllocator> const>;

  template<typename Deleter = std::default_delete<
      move::action::MoveRelative_Feedback_<ContainerAllocator>>>
  using UniquePtrWithDeleter =
    std::unique_ptr<move::action::MoveRelative_Feedback_<ContainerAllocator>, Deleter>;

  using UniquePtr = UniquePtrWithDeleter<>;

  template<typename Deleter = std::default_delete<
      move::action::MoveRelative_Feedback_<ContainerAllocator>>>
  using ConstUniquePtrWithDeleter =
    std::unique_ptr<move::action::MoveRelative_Feedback_<ContainerAllocator> const, Deleter>;
  using ConstUniquePtr = ConstUniquePtrWithDeleter<>;

  using WeakPtr =
    std::weak_ptr<move::action::MoveRelative_Feedback_<ContainerAllocator>>;
  using ConstWeakPtr =
    std::weak_ptr<move::action::MoveRelative_Feedback_<ContainerAllocator> const>;

  // pointer types similar to ROS 1, use SharedPtr / ConstSharedPtr instead
  // NOTE: Can't use 'using' here because GNU C++ can't parse attributes properly
  typedef DEPRECATED__move__action__MoveRelative_Feedback
    std::shared_ptr<move::action::MoveRelative_Feedback_<ContainerAllocator>>
    Ptr;
  typedef DEPRECATED__move__action__MoveRelative_Feedback
    std::shared_ptr<move::action::MoveRelative_Feedback_<ContainerAllocator> const>
    ConstPtr;

  // comparison operators
  bool operator==(const MoveRelative_Feedback_ & other) const
  {
    if (this->progress != other.progress) {
      return false;
    }
    return true;
  }
  bool operator!=(const MoveRelative_Feedback_ & other) const
  {
    return !this->operator==(other);
  }
};  // struct MoveRelative_Feedback_

// alias to use template instance with default allocator
using MoveRelative_Feedback =
  move::action::MoveRelative_Feedback_<std::allocator<void>>;

// constant definitions

}  // namespace action

}  // namespace move


// Include directives for member types
// Member 'goal_id'
#include "unique_identifier_msgs/msg/detail/uuid__struct.hpp"
// Member 'goal'
#include "move/action/detail/move_relative__struct.hpp"

#ifndef _WIN32
# define DEPRECATED__move__action__MoveRelative_SendGoal_Request __attribute__((deprecated))
#else
# define DEPRECATED__move__action__MoveRelative_SendGoal_Request __declspec(deprecated)
#endif

namespace move
{

namespace action
{

// message struct
template<class ContainerAllocator>
struct MoveRelative_SendGoal_Request_
{
  using Type = MoveRelative_SendGoal_Request_<ContainerAllocator>;

  explicit MoveRelative_SendGoal_Request_(rosidl_runtime_cpp::MessageInitialization _init = rosidl_runtime_cpp::MessageInitialization::ALL)
  : goal_id(_init),
    goal(_init)
  {
    (void)_init;
  }

  explicit MoveRelative_SendGoal_Request_(const ContainerAllocator & _alloc, rosidl_runtime_cpp::MessageInitialization _init = rosidl_runtime_cpp::MessageInitialization::ALL)
  : goal_id(_alloc, _init),
    goal(_alloc, _init)
  {
    (void)_init;
  }

  // field types and members
  using _goal_id_type =
    unique_identifier_msgs::msg::UUID_<ContainerAllocator>;
  _goal_id_type goal_id;
  using _goal_type =
    move::action::MoveRelative_Goal_<ContainerAllocator>;
  _goal_type goal;

  // setters for named parameter idiom
  Type & set__goal_id(
    const unique_identifier_msgs::msg::UUID_<ContainerAllocator> & _arg)
  {
    this->goal_id = _arg;
    return *this;
  }
  Type & set__goal(
    const move::action::MoveRelative_Goal_<ContainerAllocator> & _arg)
  {
    this->goal = _arg;
    return *this;
  }

  // constant declarations

  // pointer types
  using RawPtr =
    move::action::MoveRelative_SendGoal_Request_<ContainerAllocator> *;
  using ConstRawPtr =
    const move::action::MoveRelative_SendGoal_Request_<ContainerAllocator> *;
  using SharedPtr =
    std::shared_ptr<move::action::MoveRelative_SendGoal_Request_<ContainerAllocator>>;
  using ConstSharedPtr =
    std::shared_ptr<move::action::MoveRelative_SendGoal_Request_<ContainerAllocator> const>;

  template<typename Deleter = std::default_delete<
      move::action::MoveRelative_SendGoal_Request_<ContainerAllocator>>>
  using UniquePtrWithDeleter =
    std::unique_ptr<move::action::MoveRelative_SendGoal_Request_<ContainerAllocator>, Deleter>;

  using UniquePtr = UniquePtrWithDeleter<>;

  template<typename Deleter = std::default_delete<
      move::action::MoveRelative_SendGoal_Request_<ContainerAllocator>>>
  using ConstUniquePtrWithDeleter =
    std::unique_ptr<move::action::MoveRelative_SendGoal_Request_<ContainerAllocator> const, Deleter>;
  using ConstUniquePtr = ConstUniquePtrWithDeleter<>;

  using WeakPtr =
    std::weak_ptr<move::action::MoveRelative_SendGoal_Request_<ContainerAllocator>>;
  using ConstWeakPtr =
    std::weak_ptr<move::action::MoveRelative_SendGoal_Request_<ContainerAllocator> const>;

  // pointer types similar to ROS 1, use SharedPtr / ConstSharedPtr instead
  // NOTE: Can't use 'using' here because GNU C++ can't parse attributes properly
  typedef DEPRECATED__move__action__MoveRelative_SendGoal_Request
    std::shared_ptr<move::action::MoveRelative_SendGoal_Request_<ContainerAllocator>>
    Ptr;
  typedef DEPRECATED__move__action__MoveRelative_SendGoal_Request
    std::shared_ptr<move::action::MoveRelative_SendGoal_Request_<ContainerAllocator> const>
    ConstPtr;

  // comparison operators
  bool operator==(const MoveRelative_SendGoal_Request_ & other) const
  {
    if (this->goal_id != other.goal_id) {
      return false;
    }
    if (this->goal != other.goal) {
      return false;
    }
    return true;
  }
  bool operator!=(const MoveRelative_SendGoal_Request_ & other) const
  {
    return !this->operator==(other);
  }
};  // struct MoveRelative_SendGoal_Request_

// alias to use template instance with default allocator
using MoveRelative_SendGoal_Request =
  move::action::MoveRelative_SendGoal_Request_<std::allocator<void>>;

// constant definitions

}  // namespace action

}  // namespace move


// Include directives for member types
// Member 'stamp'
#include "builtin_interfaces/msg/detail/time__struct.hpp"

#ifndef _WIN32
# define DEPRECATED__move__action__MoveRelative_SendGoal_Response __attribute__((deprecated))
#else
# define DEPRECATED__move__action__MoveRelative_SendGoal_Response __declspec(deprecated)
#endif

namespace move
{

namespace action
{

// message struct
template<class ContainerAllocator>
struct MoveRelative_SendGoal_Response_
{
  using Type = MoveRelative_SendGoal_Response_<ContainerAllocator>;

  explicit MoveRelative_SendGoal_Response_(rosidl_runtime_cpp::MessageInitialization _init = rosidl_runtime_cpp::MessageInitialization::ALL)
  : stamp(_init)
  {
    if (rosidl_runtime_cpp::MessageInitialization::ALL == _init ||
      rosidl_runtime_cpp::MessageInitialization::ZERO == _init)
    {
      this->accepted = false;
    }
  }

  explicit MoveRelative_SendGoal_Response_(const ContainerAllocator & _alloc, rosidl_runtime_cpp::MessageInitialization _init = rosidl_runtime_cpp::MessageInitialization::ALL)
  : stamp(_alloc, _init)
  {
    if (rosidl_runtime_cpp::MessageInitialization::ALL == _init ||
      rosidl_runtime_cpp::MessageInitialization::ZERO == _init)
    {
      this->accepted = false;
    }
  }

  // field types and members
  using _accepted_type =
    bool;
  _accepted_type accepted;
  using _stamp_type =
    builtin_interfaces::msg::Time_<ContainerAllocator>;
  _stamp_type stamp;

  // setters for named parameter idiom
  Type & set__accepted(
    const bool & _arg)
  {
    this->accepted = _arg;
    return *this;
  }
  Type & set__stamp(
    const builtin_interfaces::msg::Time_<ContainerAllocator> & _arg)
  {
    this->stamp = _arg;
    return *this;
  }

  // constant declarations

  // pointer types
  using RawPtr =
    move::action::MoveRelative_SendGoal_Response_<ContainerAllocator> *;
  using ConstRawPtr =
    const move::action::MoveRelative_SendGoal_Response_<ContainerAllocator> *;
  using SharedPtr =
    std::shared_ptr<move::action::MoveRelative_SendGoal_Response_<ContainerAllocator>>;
  using ConstSharedPtr =
    std::shared_ptr<move::action::MoveRelative_SendGoal_Response_<ContainerAllocator> const>;

  template<typename Deleter = std::default_delete<
      move::action::MoveRelative_SendGoal_Response_<ContainerAllocator>>>
  using UniquePtrWithDeleter =
    std::unique_ptr<move::action::MoveRelative_SendGoal_Response_<ContainerAllocator>, Deleter>;

  using UniquePtr = UniquePtrWithDeleter<>;

  template<typename Deleter = std::default_delete<
      move::action::MoveRelative_SendGoal_Response_<ContainerAllocator>>>
  using ConstUniquePtrWithDeleter =
    std::unique_ptr<move::action::MoveRelative_SendGoal_Response_<ContainerAllocator> const, Deleter>;
  using ConstUniquePtr = ConstUniquePtrWithDeleter<>;

  using WeakPtr =
    std::weak_ptr<move::action::MoveRelative_SendGoal_Response_<ContainerAllocator>>;
  using ConstWeakPtr =
    std::weak_ptr<move::action::MoveRelative_SendGoal_Response_<ContainerAllocator> const>;

  // pointer types similar to ROS 1, use SharedPtr / ConstSharedPtr instead
  // NOTE: Can't use 'using' here because GNU C++ can't parse attributes properly
  typedef DEPRECATED__move__action__MoveRelative_SendGoal_Response
    std::shared_ptr<move::action::MoveRelative_SendGoal_Response_<ContainerAllocator>>
    Ptr;
  typedef DEPRECATED__move__action__MoveRelative_SendGoal_Response
    std::shared_ptr<move::action::MoveRelative_SendGoal_Response_<ContainerAllocator> const>
    ConstPtr;

  // comparison operators
  bool operator==(const MoveRelative_SendGoal_Response_ & other) const
  {
    if (this->accepted != other.accepted) {
      return false;
    }
    if (this->stamp != other.stamp) {
      return false;
    }
    return true;
  }
  bool operator!=(const MoveRelative_SendGoal_Response_ & other) const
  {
    return !this->operator==(other);
  }
};  // struct MoveRelative_SendGoal_Response_

// alias to use template instance with default allocator
using MoveRelative_SendGoal_Response =
  move::action::MoveRelative_SendGoal_Response_<std::allocator<void>>;

// constant definitions

}  // namespace action

}  // namespace move

namespace move
{

namespace action
{

struct MoveRelative_SendGoal
{
  using Request = move::action::MoveRelative_SendGoal_Request;
  using Response = move::action::MoveRelative_SendGoal_Response;
};

}  // namespace action

}  // namespace move


// Include directives for member types
// Member 'goal_id'
// already included above
// #include "unique_identifier_msgs/msg/detail/uuid__struct.hpp"

#ifndef _WIN32
# define DEPRECATED__move__action__MoveRelative_GetResult_Request __attribute__((deprecated))
#else
# define DEPRECATED__move__action__MoveRelative_GetResult_Request __declspec(deprecated)
#endif

namespace move
{

namespace action
{

// message struct
template<class ContainerAllocator>
struct MoveRelative_GetResult_Request_
{
  using Type = MoveRelative_GetResult_Request_<ContainerAllocator>;

  explicit MoveRelative_GetResult_Request_(rosidl_runtime_cpp::MessageInitialization _init = rosidl_runtime_cpp::MessageInitialization::ALL)
  : goal_id(_init)
  {
    (void)_init;
  }

  explicit MoveRelative_GetResult_Request_(const ContainerAllocator & _alloc, rosidl_runtime_cpp::MessageInitialization _init = rosidl_runtime_cpp::MessageInitialization::ALL)
  : goal_id(_alloc, _init)
  {
    (void)_init;
  }

  // field types and members
  using _goal_id_type =
    unique_identifier_msgs::msg::UUID_<ContainerAllocator>;
  _goal_id_type goal_id;

  // setters for named parameter idiom
  Type & set__goal_id(
    const unique_identifier_msgs::msg::UUID_<ContainerAllocator> & _arg)
  {
    this->goal_id = _arg;
    return *this;
  }

  // constant declarations

  // pointer types
  using RawPtr =
    move::action::MoveRelative_GetResult_Request_<ContainerAllocator> *;
  using ConstRawPtr =
    const move::action::MoveRelative_GetResult_Request_<ContainerAllocator> *;
  using SharedPtr =
    std::shared_ptr<move::action::MoveRelative_GetResult_Request_<ContainerAllocator>>;
  using ConstSharedPtr =
    std::shared_ptr<move::action::MoveRelative_GetResult_Request_<ContainerAllocator> const>;

  template<typename Deleter = std::default_delete<
      move::action::MoveRelative_GetResult_Request_<ContainerAllocator>>>
  using UniquePtrWithDeleter =
    std::unique_ptr<move::action::MoveRelative_GetResult_Request_<ContainerAllocator>, Deleter>;

  using UniquePtr = UniquePtrWithDeleter<>;

  template<typename Deleter = std::default_delete<
      move::action::MoveRelative_GetResult_Request_<ContainerAllocator>>>
  using ConstUniquePtrWithDeleter =
    std::unique_ptr<move::action::MoveRelative_GetResult_Request_<ContainerAllocator> const, Deleter>;
  using ConstUniquePtr = ConstUniquePtrWithDeleter<>;

  using WeakPtr =
    std::weak_ptr<move::action::MoveRelative_GetResult_Request_<ContainerAllocator>>;
  using ConstWeakPtr =
    std::weak_ptr<move::action::MoveRelative_GetResult_Request_<ContainerAllocator> const>;

  // pointer types similar to ROS 1, use SharedPtr / ConstSharedPtr instead
  // NOTE: Can't use 'using' here because GNU C++ can't parse attributes properly
  typedef DEPRECATED__move__action__MoveRelative_GetResult_Request
    std::shared_ptr<move::action::MoveRelative_GetResult_Request_<ContainerAllocator>>
    Ptr;
  typedef DEPRECATED__move__action__MoveRelative_GetResult_Request
    std::shared_ptr<move::action::MoveRelative_GetResult_Request_<ContainerAllocator> const>
    ConstPtr;

  // comparison operators
  bool operator==(const MoveRelative_GetResult_Request_ & other) const
  {
    if (this->goal_id != other.goal_id) {
      return false;
    }
    return true;
  }
  bool operator!=(const MoveRelative_GetResult_Request_ & other) const
  {
    return !this->operator==(other);
  }
};  // struct MoveRelative_GetResult_Request_

// alias to use template instance with default allocator
using MoveRelative_GetResult_Request =
  move::action::MoveRelative_GetResult_Request_<std::allocator<void>>;

// constant definitions

}  // namespace action

}  // namespace move


// Include directives for member types
// Member 'result'
// already included above
// #include "move/action/detail/move_relative__struct.hpp"

#ifndef _WIN32
# define DEPRECATED__move__action__MoveRelative_GetResult_Response __attribute__((deprecated))
#else
# define DEPRECATED__move__action__MoveRelative_GetResult_Response __declspec(deprecated)
#endif

namespace move
{

namespace action
{

// message struct
template<class ContainerAllocator>
struct MoveRelative_GetResult_Response_
{
  using Type = MoveRelative_GetResult_Response_<ContainerAllocator>;

  explicit MoveRelative_GetResult_Response_(rosidl_runtime_cpp::MessageInitialization _init = rosidl_runtime_cpp::MessageInitialization::ALL)
  : result(_init)
  {
    if (rosidl_runtime_cpp::MessageInitialization::ALL == _init ||
      rosidl_runtime_cpp::MessageInitialization::ZERO == _init)
    {
      this->status = 0;
    }
  }

  explicit MoveRelative_GetResult_Response_(const ContainerAllocator & _alloc, rosidl_runtime_cpp::MessageInitialization _init = rosidl_runtime_cpp::MessageInitialization::ALL)
  : result(_alloc, _init)
  {
    if (rosidl_runtime_cpp::MessageInitialization::ALL == _init ||
      rosidl_runtime_cpp::MessageInitialization::ZERO == _init)
    {
      this->status = 0;
    }
  }

  // field types and members
  using _status_type =
    int8_t;
  _status_type status;
  using _result_type =
    move::action::MoveRelative_Result_<ContainerAllocator>;
  _result_type result;

  // setters for named parameter idiom
  Type & set__status(
    const int8_t & _arg)
  {
    this->status = _arg;
    return *this;
  }
  Type & set__result(
    const move::action::MoveRelative_Result_<ContainerAllocator> & _arg)
  {
    this->result = _arg;
    return *this;
  }

  // constant declarations

  // pointer types
  using RawPtr =
    move::action::MoveRelative_GetResult_Response_<ContainerAllocator> *;
  using ConstRawPtr =
    const move::action::MoveRelative_GetResult_Response_<ContainerAllocator> *;
  using SharedPtr =
    std::shared_ptr<move::action::MoveRelative_GetResult_Response_<ContainerAllocator>>;
  using ConstSharedPtr =
    std::shared_ptr<move::action::MoveRelative_GetResult_Response_<ContainerAllocator> const>;

  template<typename Deleter = std::default_delete<
      move::action::MoveRelative_GetResult_Response_<ContainerAllocator>>>
  using UniquePtrWithDeleter =
    std::unique_ptr<move::action::MoveRelative_GetResult_Response_<ContainerAllocator>, Deleter>;

  using UniquePtr = UniquePtrWithDeleter<>;

  template<typename Deleter = std::default_delete<
      move::action::MoveRelative_GetResult_Response_<ContainerAllocator>>>
  using ConstUniquePtrWithDeleter =
    std::unique_ptr<move::action::MoveRelative_GetResult_Response_<ContainerAllocator> const, Deleter>;
  using ConstUniquePtr = ConstUniquePtrWithDeleter<>;

  using WeakPtr =
    std::weak_ptr<move::action::MoveRelative_GetResult_Response_<ContainerAllocator>>;
  using ConstWeakPtr =
    std::weak_ptr<move::action::MoveRelative_GetResult_Response_<ContainerAllocator> const>;

  // pointer types similar to ROS 1, use SharedPtr / ConstSharedPtr instead
  // NOTE: Can't use 'using' here because GNU C++ can't parse attributes properly
  typedef DEPRECATED__move__action__MoveRelative_GetResult_Response
    std::shared_ptr<move::action::MoveRelative_GetResult_Response_<ContainerAllocator>>
    Ptr;
  typedef DEPRECATED__move__action__MoveRelative_GetResult_Response
    std::shared_ptr<move::action::MoveRelative_GetResult_Response_<ContainerAllocator> const>
    ConstPtr;

  // comparison operators
  bool operator==(const MoveRelative_GetResult_Response_ & other) const
  {
    if (this->status != other.status) {
      return false;
    }
    if (this->result != other.result) {
      return false;
    }
    return true;
  }
  bool operator!=(const MoveRelative_GetResult_Response_ & other) const
  {
    return !this->operator==(other);
  }
};  // struct MoveRelative_GetResult_Response_

// alias to use template instance with default allocator
using MoveRelative_GetResult_Response =
  move::action::MoveRelative_GetResult_Response_<std::allocator<void>>;

// constant definitions

}  // namespace action

}  // namespace move

namespace move
{

namespace action
{

struct MoveRelative_GetResult
{
  using Request = move::action::MoveRelative_GetResult_Request;
  using Response = move::action::MoveRelative_GetResult_Response;
};

}  // namespace action

}  // namespace move


// Include directives for member types
// Member 'goal_id'
// already included above
// #include "unique_identifier_msgs/msg/detail/uuid__struct.hpp"
// Member 'feedback'
// already included above
// #include "move/action/detail/move_relative__struct.hpp"

#ifndef _WIN32
# define DEPRECATED__move__action__MoveRelative_FeedbackMessage __attribute__((deprecated))
#else
# define DEPRECATED__move__action__MoveRelative_FeedbackMessage __declspec(deprecated)
#endif

namespace move
{

namespace action
{

// message struct
template<class ContainerAllocator>
struct MoveRelative_FeedbackMessage_
{
  using Type = MoveRelative_FeedbackMessage_<ContainerAllocator>;

  explicit MoveRelative_FeedbackMessage_(rosidl_runtime_cpp::MessageInitialization _init = rosidl_runtime_cpp::MessageInitialization::ALL)
  : goal_id(_init),
    feedback(_init)
  {
    (void)_init;
  }

  explicit MoveRelative_FeedbackMessage_(const ContainerAllocator & _alloc, rosidl_runtime_cpp::MessageInitialization _init = rosidl_runtime_cpp::MessageInitialization::ALL)
  : goal_id(_alloc, _init),
    feedback(_alloc, _init)
  {
    (void)_init;
  }

  // field types and members
  using _goal_id_type =
    unique_identifier_msgs::msg::UUID_<ContainerAllocator>;
  _goal_id_type goal_id;
  using _feedback_type =
    move::action::MoveRelative_Feedback_<ContainerAllocator>;
  _feedback_type feedback;

  // setters for named parameter idiom
  Type & set__goal_id(
    const unique_identifier_msgs::msg::UUID_<ContainerAllocator> & _arg)
  {
    this->goal_id = _arg;
    return *this;
  }
  Type & set__feedback(
    const move::action::MoveRelative_Feedback_<ContainerAllocator> & _arg)
  {
    this->feedback = _arg;
    return *this;
  }

  // constant declarations

  // pointer types
  using RawPtr =
    move::action::MoveRelative_FeedbackMessage_<ContainerAllocator> *;
  using ConstRawPtr =
    const move::action::MoveRelative_FeedbackMessage_<ContainerAllocator> *;
  using SharedPtr =
    std::shared_ptr<move::action::MoveRelative_FeedbackMessage_<ContainerAllocator>>;
  using ConstSharedPtr =
    std::shared_ptr<move::action::MoveRelative_FeedbackMessage_<ContainerAllocator> const>;

  template<typename Deleter = std::default_delete<
      move::action::MoveRelative_FeedbackMessage_<ContainerAllocator>>>
  using UniquePtrWithDeleter =
    std::unique_ptr<move::action::MoveRelative_FeedbackMessage_<ContainerAllocator>, Deleter>;

  using UniquePtr = UniquePtrWithDeleter<>;

  template<typename Deleter = std::default_delete<
      move::action::MoveRelative_FeedbackMessage_<ContainerAllocator>>>
  using ConstUniquePtrWithDeleter =
    std::unique_ptr<move::action::MoveRelative_FeedbackMessage_<ContainerAllocator> const, Deleter>;
  using ConstUniquePtr = ConstUniquePtrWithDeleter<>;

  using WeakPtr =
    std::weak_ptr<move::action::MoveRelative_FeedbackMessage_<ContainerAllocator>>;
  using ConstWeakPtr =
    std::weak_ptr<move::action::MoveRelative_FeedbackMessage_<ContainerAllocator> const>;

  // pointer types similar to ROS 1, use SharedPtr / ConstSharedPtr instead
  // NOTE: Can't use 'using' here because GNU C++ can't parse attributes properly
  typedef DEPRECATED__move__action__MoveRelative_FeedbackMessage
    std::shared_ptr<move::action::MoveRelative_FeedbackMessage_<ContainerAllocator>>
    Ptr;
  typedef DEPRECATED__move__action__MoveRelative_FeedbackMessage
    std::shared_ptr<move::action::MoveRelative_FeedbackMessage_<ContainerAllocator> const>
    ConstPtr;

  // comparison operators
  bool operator==(const MoveRelative_FeedbackMessage_ & other) const
  {
    if (this->goal_id != other.goal_id) {
      return false;
    }
    if (this->feedback != other.feedback) {
      return false;
    }
    return true;
  }
  bool operator!=(const MoveRelative_FeedbackMessage_ & other) const
  {
    return !this->operator==(other);
  }
};  // struct MoveRelative_FeedbackMessage_

// alias to use template instance with default allocator
using MoveRelative_FeedbackMessage =
  move::action::MoveRelative_FeedbackMessage_<std::allocator<void>>;

// constant definitions

}  // namespace action

}  // namespace move

#include "action_msgs/srv/cancel_goal.hpp"
#include "action_msgs/msg/goal_info.hpp"
#include "action_msgs/msg/goal_status_array.hpp"

namespace move
{

namespace action
{

struct MoveRelative
{
  /// The goal message defined in the action definition.
  using Goal = move::action::MoveRelative_Goal;
  /// The result message defined in the action definition.
  using Result = move::action::MoveRelative_Result;
  /// The feedback message defined in the action definition.
  using Feedback = move::action::MoveRelative_Feedback;

  struct Impl
  {
    /// The send_goal service using a wrapped version of the goal message as a request.
    using SendGoalService = move::action::MoveRelative_SendGoal;
    /// The get_result service using a wrapped version of the result message as a response.
    using GetResultService = move::action::MoveRelative_GetResult;
    /// The feedback message with generic fields which wraps the feedback message.
    using FeedbackMessage = move::action::MoveRelative_FeedbackMessage;

    /// The generic service to cancel a goal.
    using CancelGoalService = action_msgs::srv::CancelGoal;
    /// The generic message for the status of a goal.
    using GoalStatusMessage = action_msgs::msg::GoalStatusArray;
  };
};

typedef struct MoveRelative MoveRelative;

}  // namespace action

}  // namespace move

#endif  // MOVE__ACTION__DETAIL__MOVE_RELATIVE__STRUCT_HPP_
