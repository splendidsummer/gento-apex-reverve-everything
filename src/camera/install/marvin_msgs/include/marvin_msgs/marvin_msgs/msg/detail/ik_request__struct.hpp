// generated from rosidl_generator_cpp/resource/idl__struct.hpp.em
// with input from marvin_msgs:msg/IKRequest.idl
// generated code does not contain a copyright notice

#ifndef MARVIN_MSGS__MSG__DETAIL__IK_REQUEST__STRUCT_HPP_
#define MARVIN_MSGS__MSG__DETAIL__IK_REQUEST__STRUCT_HPP_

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
// Member 'left_elbow_pose'
// Member 'right_elbow_pose'
// Member 'torso_pose'
// Member 'head_pose'
// Member 'pelvis_pose'
// Member 'left_foot_pose'
// Member 'right_foot_pose'
// Member 'left_knee_pose'
// Member 'right_knee_pose'
#include "geometry_msgs/msg/detail/pose__struct.hpp"
// Member 'joint_state'
#include "sensor_msgs/msg/detail/joint_state__struct.hpp"

#ifndef _WIN32
# define DEPRECATED__marvin_msgs__msg__IKRequest __attribute__((deprecated))
#else
# define DEPRECATED__marvin_msgs__msg__IKRequest __declspec(deprecated)
#endif

namespace marvin_msgs
{

namespace msg
{

// message struct
template<class ContainerAllocator>
struct IKRequest_
{
  using Type = IKRequest_<ContainerAllocator>;

  explicit IKRequest_(rosidl_runtime_cpp::MessageInitialization _init = rosidl_runtime_cpp::MessageInitialization::ALL)
  : header(_init),
    left_hand_pose(_init),
    right_hand_pose(_init),
    left_elbow_pose(_init),
    right_elbow_pose(_init),
    torso_pose(_init),
    head_pose(_init),
    pelvis_pose(_init),
    left_foot_pose(_init),
    right_foot_pose(_init),
    left_knee_pose(_init),
    right_knee_pose(_init),
    joint_state(_init)
  {
    if (rosidl_runtime_cpp::MessageInitialization::ALL == _init ||
      rosidl_runtime_cpp::MessageInitialization::ZERO == _init)
    {
      std::fill<typename std::array<bool, 11>::iterator, bool>(this->available.begin(), this->available.end(), false);
    }
  }

  explicit IKRequest_(const ContainerAllocator & _alloc, rosidl_runtime_cpp::MessageInitialization _init = rosidl_runtime_cpp::MessageInitialization::ALL)
  : header(_alloc, _init),
    left_hand_pose(_alloc, _init),
    right_hand_pose(_alloc, _init),
    left_elbow_pose(_alloc, _init),
    right_elbow_pose(_alloc, _init),
    torso_pose(_alloc, _init),
    head_pose(_alloc, _init),
    pelvis_pose(_alloc, _init),
    left_foot_pose(_alloc, _init),
    right_foot_pose(_alloc, _init),
    left_knee_pose(_alloc, _init),
    right_knee_pose(_alloc, _init),
    available(_alloc),
    joint_state(_alloc, _init)
  {
    if (rosidl_runtime_cpp::MessageInitialization::ALL == _init ||
      rosidl_runtime_cpp::MessageInitialization::ZERO == _init)
    {
      std::fill<typename std::array<bool, 11>::iterator, bool>(this->available.begin(), this->available.end(), false);
    }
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
  using _left_elbow_pose_type =
    geometry_msgs::msg::Pose_<ContainerAllocator>;
  _left_elbow_pose_type left_elbow_pose;
  using _right_elbow_pose_type =
    geometry_msgs::msg::Pose_<ContainerAllocator>;
  _right_elbow_pose_type right_elbow_pose;
  using _torso_pose_type =
    geometry_msgs::msg::Pose_<ContainerAllocator>;
  _torso_pose_type torso_pose;
  using _head_pose_type =
    geometry_msgs::msg::Pose_<ContainerAllocator>;
  _head_pose_type head_pose;
  using _pelvis_pose_type =
    geometry_msgs::msg::Pose_<ContainerAllocator>;
  _pelvis_pose_type pelvis_pose;
  using _left_foot_pose_type =
    geometry_msgs::msg::Pose_<ContainerAllocator>;
  _left_foot_pose_type left_foot_pose;
  using _right_foot_pose_type =
    geometry_msgs::msg::Pose_<ContainerAllocator>;
  _right_foot_pose_type right_foot_pose;
  using _left_knee_pose_type =
    geometry_msgs::msg::Pose_<ContainerAllocator>;
  _left_knee_pose_type left_knee_pose;
  using _right_knee_pose_type =
    geometry_msgs::msg::Pose_<ContainerAllocator>;
  _right_knee_pose_type right_knee_pose;
  using _available_type =
    std::array<bool, 11>;
  _available_type available;
  using _joint_state_type =
    sensor_msgs::msg::JointState_<ContainerAllocator>;
  _joint_state_type joint_state;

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
  Type & set__left_elbow_pose(
    const geometry_msgs::msg::Pose_<ContainerAllocator> & _arg)
  {
    this->left_elbow_pose = _arg;
    return *this;
  }
  Type & set__right_elbow_pose(
    const geometry_msgs::msg::Pose_<ContainerAllocator> & _arg)
  {
    this->right_elbow_pose = _arg;
    return *this;
  }
  Type & set__torso_pose(
    const geometry_msgs::msg::Pose_<ContainerAllocator> & _arg)
  {
    this->torso_pose = _arg;
    return *this;
  }
  Type & set__head_pose(
    const geometry_msgs::msg::Pose_<ContainerAllocator> & _arg)
  {
    this->head_pose = _arg;
    return *this;
  }
  Type & set__pelvis_pose(
    const geometry_msgs::msg::Pose_<ContainerAllocator> & _arg)
  {
    this->pelvis_pose = _arg;
    return *this;
  }
  Type & set__left_foot_pose(
    const geometry_msgs::msg::Pose_<ContainerAllocator> & _arg)
  {
    this->left_foot_pose = _arg;
    return *this;
  }
  Type & set__right_foot_pose(
    const geometry_msgs::msg::Pose_<ContainerAllocator> & _arg)
  {
    this->right_foot_pose = _arg;
    return *this;
  }
  Type & set__left_knee_pose(
    const geometry_msgs::msg::Pose_<ContainerAllocator> & _arg)
  {
    this->left_knee_pose = _arg;
    return *this;
  }
  Type & set__right_knee_pose(
    const geometry_msgs::msg::Pose_<ContainerAllocator> & _arg)
  {
    this->right_knee_pose = _arg;
    return *this;
  }
  Type & set__available(
    const std::array<bool, 11> & _arg)
  {
    this->available = _arg;
    return *this;
  }
  Type & set__joint_state(
    const sensor_msgs::msg::JointState_<ContainerAllocator> & _arg)
  {
    this->joint_state = _arg;
    return *this;
  }

  // constant declarations

  // pointer types
  using RawPtr =
    marvin_msgs::msg::IKRequest_<ContainerAllocator> *;
  using ConstRawPtr =
    const marvin_msgs::msg::IKRequest_<ContainerAllocator> *;
  using SharedPtr =
    std::shared_ptr<marvin_msgs::msg::IKRequest_<ContainerAllocator>>;
  using ConstSharedPtr =
    std::shared_ptr<marvin_msgs::msg::IKRequest_<ContainerAllocator> const>;

  template<typename Deleter = std::default_delete<
      marvin_msgs::msg::IKRequest_<ContainerAllocator>>>
  using UniquePtrWithDeleter =
    std::unique_ptr<marvin_msgs::msg::IKRequest_<ContainerAllocator>, Deleter>;

  using UniquePtr = UniquePtrWithDeleter<>;

  template<typename Deleter = std::default_delete<
      marvin_msgs::msg::IKRequest_<ContainerAllocator>>>
  using ConstUniquePtrWithDeleter =
    std::unique_ptr<marvin_msgs::msg::IKRequest_<ContainerAllocator> const, Deleter>;
  using ConstUniquePtr = ConstUniquePtrWithDeleter<>;

  using WeakPtr =
    std::weak_ptr<marvin_msgs::msg::IKRequest_<ContainerAllocator>>;
  using ConstWeakPtr =
    std::weak_ptr<marvin_msgs::msg::IKRequest_<ContainerAllocator> const>;

  // pointer types similar to ROS 1, use SharedPtr / ConstSharedPtr instead
  // NOTE: Can't use 'using' here because GNU C++ can't parse attributes properly
  typedef DEPRECATED__marvin_msgs__msg__IKRequest
    std::shared_ptr<marvin_msgs::msg::IKRequest_<ContainerAllocator>>
    Ptr;
  typedef DEPRECATED__marvin_msgs__msg__IKRequest
    std::shared_ptr<marvin_msgs::msg::IKRequest_<ContainerAllocator> const>
    ConstPtr;

  // comparison operators
  bool operator==(const IKRequest_ & other) const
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
    if (this->left_elbow_pose != other.left_elbow_pose) {
      return false;
    }
    if (this->right_elbow_pose != other.right_elbow_pose) {
      return false;
    }
    if (this->torso_pose != other.torso_pose) {
      return false;
    }
    if (this->head_pose != other.head_pose) {
      return false;
    }
    if (this->pelvis_pose != other.pelvis_pose) {
      return false;
    }
    if (this->left_foot_pose != other.left_foot_pose) {
      return false;
    }
    if (this->right_foot_pose != other.right_foot_pose) {
      return false;
    }
    if (this->left_knee_pose != other.left_knee_pose) {
      return false;
    }
    if (this->right_knee_pose != other.right_knee_pose) {
      return false;
    }
    if (this->available != other.available) {
      return false;
    }
    if (this->joint_state != other.joint_state) {
      return false;
    }
    return true;
  }
  bool operator!=(const IKRequest_ & other) const
  {
    return !this->operator==(other);
  }
};  // struct IKRequest_

// alias to use template instance with default allocator
using IKRequest =
  marvin_msgs::msg::IKRequest_<std::allocator<void>>;

// constant definitions

}  // namespace msg

}  // namespace marvin_msgs

#endif  // MARVIN_MSGS__MSG__DETAIL__IK_REQUEST__STRUCT_HPP_
