// generated from rosidl_generator_cpp/resource/idl__traits.hpp.em
// with input from marvin_msgs:msg/Jointfeedback.idl
// generated code does not contain a copyright notice

#ifndef MARVIN_MSGS__MSG__DETAIL__JOINTFEEDBACK__TRAITS_HPP_
#define MARVIN_MSGS__MSG__DETAIL__JOINTFEEDBACK__TRAITS_HPP_

#include <stdint.h>

#include <sstream>
#include <string>
#include <type_traits>

#include "marvin_msgs/msg/detail/jointfeedback__struct.hpp"
#include "rosidl_runtime_cpp/traits.hpp"

// Include directives for member types
// Member 'header'
#include "std_msgs/msg/detail/header__traits.hpp"

namespace marvin_msgs
{

namespace msg
{

inline void to_flow_style_yaml(
  const Jointfeedback & msg,
  std::ostream & out)
{
  out << "{";
  // member: header
  {
    out << "header: ";
    to_flow_style_yaml(msg.header, out);
    out << ", ";
  }

  // member: arm_positions
  {
    if (msg.arm_positions.size() == 0) {
      out << "arm_positions: []";
    } else {
      out << "arm_positions: [";
      size_t pending_items = msg.arm_positions.size();
      for (auto item : msg.arm_positions) {
        rosidl_generator_traits::value_to_yaml(item, out);
        if (--pending_items > 0) {
          out << ", ";
        }
      }
      out << "]";
    }
    out << ", ";
  }

  // member: arm_velocities
  {
    if (msg.arm_velocities.size() == 0) {
      out << "arm_velocities: []";
    } else {
      out << "arm_velocities: [";
      size_t pending_items = msg.arm_velocities.size();
      for (auto item : msg.arm_velocities) {
        rosidl_generator_traits::value_to_yaml(item, out);
        if (--pending_items > 0) {
          out << ", ";
        }
      }
      out << "]";
    }
    out << ", ";
  }

  // member: arm_efforts
  {
    if (msg.arm_efforts.size() == 0) {
      out << "arm_efforts: []";
    } else {
      out << "arm_efforts: [";
      size_t pending_items = msg.arm_efforts.size();
      for (auto item : msg.arm_efforts) {
        rosidl_generator_traits::value_to_yaml(item, out);
        if (--pending_items > 0) {
          out << ", ";
        }
      }
      out << "]";
    }
    out << ", ";
  }

  // member: body_positions
  {
    if (msg.body_positions.size() == 0) {
      out << "body_positions: []";
    } else {
      out << "body_positions: [";
      size_t pending_items = msg.body_positions.size();
      for (auto item : msg.body_positions) {
        rosidl_generator_traits::value_to_yaml(item, out);
        if (--pending_items > 0) {
          out << ", ";
        }
      }
      out << "]";
    }
    out << ", ";
  }

  // member: body_velocities
  {
    if (msg.body_velocities.size() == 0) {
      out << "body_velocities: []";
    } else {
      out << "body_velocities: [";
      size_t pending_items = msg.body_velocities.size();
      for (auto item : msg.body_velocities) {
        rosidl_generator_traits::value_to_yaml(item, out);
        if (--pending_items > 0) {
          out << ", ";
        }
      }
      out << "]";
    }
    out << ", ";
  }

  // member: body_efforts
  {
    if (msg.body_efforts.size() == 0) {
      out << "body_efforts: []";
    } else {
      out << "body_efforts: [";
      size_t pending_items = msg.body_efforts.size();
      for (auto item : msg.body_efforts) {
        rosidl_generator_traits::value_to_yaml(item, out);
        if (--pending_items > 0) {
          out << ", ";
        }
      }
      out << "]";
    }
    out << ", ";
  }

  // member: head_positions
  {
    if (msg.head_positions.size() == 0) {
      out << "head_positions: []";
    } else {
      out << "head_positions: [";
      size_t pending_items = msg.head_positions.size();
      for (auto item : msg.head_positions) {
        rosidl_generator_traits::value_to_yaml(item, out);
        if (--pending_items > 0) {
          out << ", ";
        }
      }
      out << "]";
    }
    out << ", ";
  }

  // member: head_velocities
  {
    if (msg.head_velocities.size() == 0) {
      out << "head_velocities: []";
    } else {
      out << "head_velocities: [";
      size_t pending_items = msg.head_velocities.size();
      for (auto item : msg.head_velocities) {
        rosidl_generator_traits::value_to_yaml(item, out);
        if (--pending_items > 0) {
          out << ", ";
        }
      }
      out << "]";
    }
    out << ", ";
  }

  // member: head_efforts
  {
    if (msg.head_efforts.size() == 0) {
      out << "head_efforts: []";
    } else {
      out << "head_efforts: [";
      size_t pending_items = msg.head_efforts.size();
      for (auto item : msg.head_efforts) {
        rosidl_generator_traits::value_to_yaml(item, out);
        if (--pending_items > 0) {
          out << ", ";
        }
      }
      out << "]";
    }
  }
  out << "}";
}  // NOLINT(readability/fn_size)

inline void to_block_style_yaml(
  const Jointfeedback & msg,
  std::ostream & out, size_t indentation = 0)
{
  // member: header
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    out << "header:\n";
    to_block_style_yaml(msg.header, out, indentation + 2);
  }

  // member: arm_positions
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    if (msg.arm_positions.size() == 0) {
      out << "arm_positions: []\n";
    } else {
      out << "arm_positions:\n";
      for (auto item : msg.arm_positions) {
        if (indentation > 0) {
          out << std::string(indentation, ' ');
        }
        out << "- ";
        rosidl_generator_traits::value_to_yaml(item, out);
        out << "\n";
      }
    }
  }

  // member: arm_velocities
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    if (msg.arm_velocities.size() == 0) {
      out << "arm_velocities: []\n";
    } else {
      out << "arm_velocities:\n";
      for (auto item : msg.arm_velocities) {
        if (indentation > 0) {
          out << std::string(indentation, ' ');
        }
        out << "- ";
        rosidl_generator_traits::value_to_yaml(item, out);
        out << "\n";
      }
    }
  }

  // member: arm_efforts
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    if (msg.arm_efforts.size() == 0) {
      out << "arm_efforts: []\n";
    } else {
      out << "arm_efforts:\n";
      for (auto item : msg.arm_efforts) {
        if (indentation > 0) {
          out << std::string(indentation, ' ');
        }
        out << "- ";
        rosidl_generator_traits::value_to_yaml(item, out);
        out << "\n";
      }
    }
  }

  // member: body_positions
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    if (msg.body_positions.size() == 0) {
      out << "body_positions: []\n";
    } else {
      out << "body_positions:\n";
      for (auto item : msg.body_positions) {
        if (indentation > 0) {
          out << std::string(indentation, ' ');
        }
        out << "- ";
        rosidl_generator_traits::value_to_yaml(item, out);
        out << "\n";
      }
    }
  }

  // member: body_velocities
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    if (msg.body_velocities.size() == 0) {
      out << "body_velocities: []\n";
    } else {
      out << "body_velocities:\n";
      for (auto item : msg.body_velocities) {
        if (indentation > 0) {
          out << std::string(indentation, ' ');
        }
        out << "- ";
        rosidl_generator_traits::value_to_yaml(item, out);
        out << "\n";
      }
    }
  }

  // member: body_efforts
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    if (msg.body_efforts.size() == 0) {
      out << "body_efforts: []\n";
    } else {
      out << "body_efforts:\n";
      for (auto item : msg.body_efforts) {
        if (indentation > 0) {
          out << std::string(indentation, ' ');
        }
        out << "- ";
        rosidl_generator_traits::value_to_yaml(item, out);
        out << "\n";
      }
    }
  }

  // member: head_positions
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    if (msg.head_positions.size() == 0) {
      out << "head_positions: []\n";
    } else {
      out << "head_positions:\n";
      for (auto item : msg.head_positions) {
        if (indentation > 0) {
          out << std::string(indentation, ' ');
        }
        out << "- ";
        rosidl_generator_traits::value_to_yaml(item, out);
        out << "\n";
      }
    }
  }

  // member: head_velocities
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    if (msg.head_velocities.size() == 0) {
      out << "head_velocities: []\n";
    } else {
      out << "head_velocities:\n";
      for (auto item : msg.head_velocities) {
        if (indentation > 0) {
          out << std::string(indentation, ' ');
        }
        out << "- ";
        rosidl_generator_traits::value_to_yaml(item, out);
        out << "\n";
      }
    }
  }

  // member: head_efforts
  {
    if (indentation > 0) {
      out << std::string(indentation, ' ');
    }
    if (msg.head_efforts.size() == 0) {
      out << "head_efforts: []\n";
    } else {
      out << "head_efforts:\n";
      for (auto item : msg.head_efforts) {
        if (indentation > 0) {
          out << std::string(indentation, ' ');
        }
        out << "- ";
        rosidl_generator_traits::value_to_yaml(item, out);
        out << "\n";
      }
    }
  }
}  // NOLINT(readability/fn_size)

inline std::string to_yaml(const Jointfeedback & msg, bool use_flow_style = false)
{
  std::ostringstream out;
  if (use_flow_style) {
    to_flow_style_yaml(msg, out);
  } else {
    to_block_style_yaml(msg, out);
  }
  return out.str();
}

}  // namespace msg

}  // namespace marvin_msgs

namespace rosidl_generator_traits
{

[[deprecated("use marvin_msgs::msg::to_block_style_yaml() instead")]]
inline void to_yaml(
  const marvin_msgs::msg::Jointfeedback & msg,
  std::ostream & out, size_t indentation = 0)
{
  marvin_msgs::msg::to_block_style_yaml(msg, out, indentation);
}

[[deprecated("use marvin_msgs::msg::to_yaml() instead")]]
inline std::string to_yaml(const marvin_msgs::msg::Jointfeedback & msg)
{
  return marvin_msgs::msg::to_yaml(msg);
}

template<>
inline const char * data_type<marvin_msgs::msg::Jointfeedback>()
{
  return "marvin_msgs::msg::Jointfeedback";
}

template<>
inline const char * name<marvin_msgs::msg::Jointfeedback>()
{
  return "marvin_msgs/msg/Jointfeedback";
}

template<>
struct has_fixed_size<marvin_msgs::msg::Jointfeedback>
  : std::integral_constant<bool, has_fixed_size<std_msgs::msg::Header>::value> {};

template<>
struct has_bounded_size<marvin_msgs::msg::Jointfeedback>
  : std::integral_constant<bool, has_bounded_size<std_msgs::msg::Header>::value> {};

template<>
struct is_message<marvin_msgs::msg::Jointfeedback>
  : std::true_type {};

}  // namespace rosidl_generator_traits

#endif  // MARVIN_MSGS__MSG__DETAIL__JOINTFEEDBACK__TRAITS_HPP_
