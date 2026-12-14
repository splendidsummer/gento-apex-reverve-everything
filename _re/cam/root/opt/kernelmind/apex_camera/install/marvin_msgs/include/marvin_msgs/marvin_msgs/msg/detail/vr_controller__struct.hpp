// generated from rosidl_generator_cpp/resource/idl__struct.hpp.em
// with input from marvin_msgs:msg/VrController.idl
// generated code does not contain a copyright notice

#ifndef MARVIN_MSGS__MSG__DETAIL__VR_CONTROLLER__STRUCT_HPP_
#define MARVIN_MSGS__MSG__DETAIL__VR_CONTROLLER__STRUCT_HPP_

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
// Member 'left_hand_pose'
// Member 'right_hand_pose'
#include "geometry_msgs/msg/detail/pose__struct.hpp"

#ifndef _WIN32
# define DEPRECATED__marvin_msgs__msg__VrController __attribute__((deprecated))
#else
# define DEPRECATED__marvin_msgs__msg__VrController __declspec(deprecated)
#endif

namespace marvin_msgs
{

namespace msg
{

// message struct
template<class ContainerAllocator>
struct VrController_
{
  using Type = VrController_<ContainerAllocator>;

  explicit VrController_(rosidl_runtime_cpp::MessageInitialization _init = rosidl_runtime_cpp::MessageInitialization::ALL)
  : header(_init),
    left_hand_pose(_init),
    right_hand_pose(_init)
  {
    (void)_init;
  }

  explicit VrController_(const ContainerAllocator & _alloc, rosidl_runtime_cpp::MessageInitialization _init = rosidl_runtime_cpp::MessageInitialization::ALL)
  : header(_alloc, _init),
    left_hand_pose(_alloc, _init),
    right_hand_pose(_alloc, _init)
  {
    (void)_init;
  }

  // field types and members
  using _header_type =
    std_msgs::msg::Header_<ContainerAllocator>;
  _header_type header;
  using _left_hand_pose_type =
    geometry_msgs::msg::Pose_<ContainerAllocator>;
  _left_hand_pose_type left_hand_pose;
  using _right_hand_pose_type =
    geometry_msgs::msg::Pose_<ContainerAllocator>;
  _right_hand_pose_type right_hand_pose;
  using _left_con_axes_type =
    std::vector<float, typename std::allocator_traits<ContainerAllocator>::template rebind_alloc<float>>;
  _left_con_axes_type left_con_axes;
  using _left_con_buttons_type =
    std::vector<int32_t, typename std::allocator_traits<ContainerAllocator>::template rebind_alloc<int32_t>>;
  _left_con_buttons_type left_con_buttons;
  using _right_con_axes_type =
    std::vector<float, typename std::allocator_traits<ContainerAllocator>::template rebind_alloc<float>>;
  _right_con_axes_type right_con_axes;
  using _right_con_buttons_type =
    std::vector<int32_t, typename std::allocator_traits<ContainerAllocator>::template rebind_alloc<int32_t>>;
  _right_con_buttons_type right_con_buttons;

  // setters for named parameter idiom
  Type & set__header(
    const std_msgs::msg::Header_<ContainerAllocator> & _arg)
  {
    this->header = _arg;
    return *this;
  }
  Type & set__left_hand_pose(
    const geometry_msgs::msg::Pose_<ContainerAllocator> & _arg)
  {
    this->left_hand_pose = _arg;
    return *this;
  }
  Type & set__right_hand_pose(
    const geometry_msgs::msg::Pose_<ContainerAllocator> & _arg)
  {
    this->right_hand_pose = _arg;
    return *this;
  }
  Type & set__left_con_axes(
    const std::vector<float, typename std::allocator_traits<ContainerAllocator>::template rebind_alloc<float>> & _arg)
  {
    this->left_con_axes = _arg;
    return *this;
  }
  Type & set__left_con_buttons(
    const std::vector<int32_t, typename std::allocator_traits<ContainerAllocator>::template rebind_alloc<int32_t>> & _arg)
  {
    this->left_con_buttons = _arg;
    return *this;
  }
  Type & set__right_con_axes(
    const std::vector<float, typename std::allocator_traits<ContainerAllocator>::template rebind_alloc<float>> & _arg)
  {
    this->right_con_axes = _arg;
    return *this;
  }
  Type & set__right_con_buttons(
    const std::vector<int32_t, typename std::allocator_traits<ContainerAllocator>::template rebind_alloc<int32_t>> & _arg)
  {
    this->right_con_buttons = _arg;
    return *this;
  }

  // constant declarations

  // pointer types
  using RawPtr =
    marvin_msgs::msg::VrController_<ContainerAllocator> *;
  using ConstRawPtr =
    const marvin_msgs::msg::VrController_<ContainerAllocator> *;
  using SharedPtr =
    std::shared_ptr<marvin_msgs::msg::VrController_<ContainerAllocator>>;
  using ConstSharedPtr =
    std::shared_ptr<marvin_msgs::msg::VrController_<ContainerAllocator> const>;

  template<typename Deleter = std::default_delete<
      marvin_msgs::msg::VrController_<ContainerAllocator>>>
  using UniquePtrWithDeleter =
    std::unique_ptr<marvin_msgs::msg::VrController_<ContainerAllocator>, Deleter>;

  using UniquePtr = UniquePtrWithDeleter<>;

  template<typename Deleter = std::default_delete<
      marvin_msgs::msg::VrController_<ContainerAllocator>>>
  using ConstUniquePtrWithDeleter =
    std::unique_ptr<marvin_msgs::msg::VrController_<ContainerAllocator> const, Deleter>;
  using ConstUniquePtr = ConstUniquePtrWithDeleter<>;

  using WeakPtr =
    std::weak_ptr<marvin_msgs::msg::VrController_<ContainerAllocator>>;
  using ConstWeakPtr =
    std::weak_ptr<marvin_msgs::msg::VrController_<ContainerAllocator> const>;

  // pointer types similar to ROS 1, use SharedPtr / ConstSharedPtr instead
  // NOTE: Can't use 'using' here because GNU C++ can't parse attributes properly
  typedef DEPRECATED__marvin_msgs__msg__VrController
    std::shared_ptr<marvin_msgs::msg::VrController_<ContainerAllocator>>
    Ptr;
  typedef DEPRECATED__marvin_msgs__msg__VrController
    std::shared_ptr<marvin_msgs::msg::VrController_<ContainerAllocator> const>
    ConstPtr;

  // comparison operators
  bool operator==(const VrController_ & other) const
  {
    if (this->header != other.header) {
      return false;
    }
    if (this->left_hand_pose != other.left_hand_pose) {
      return false;
    }
    if (this->right_hand_pose != other.right_hand_pose) {
      return false;
    }
    if (this->left_con_axes != other.left_con_axes) {
      return false;
    }
    if (this->left_con_buttons != other.left_con_buttons) {
      return false;
    }
    if (this->right_con_axes != other.right_con_axes) {
      return false;
    }
    if (this->right_con_buttons != other.right_con_buttons) {
      return false;
    }
    return true;
  }
  bool operator!=(const VrController_ & other) const
  {
    return !this->operator==(other);
  }
};  // struct VrController_

// alias to use template instance with default allocator
using VrController =
  marvin_msgs::msg::VrController_<std::allocator<void>>;

// constant definitions

}  // namespace msg

}  // namespace marvin_msgs

#endif  // MARVIN_MSGS__MSG__DETAIL__VR_CONTROLLER__STRUCT_HPP_
