// generated from rosidl_generator_cpp/resource/idl__builder.hpp.em
// with input from move:action/MoveRelative.idl
// generated code does not contain a copyright notice

#ifndef MOVE__ACTION__DETAIL__MOVE_RELATIVE__BUILDER_HPP_
#define MOVE__ACTION__DETAIL__MOVE_RELATIVE__BUILDER_HPP_

#include <algorithm>
#include <utility>

#include "move/action/detail/move_relative__struct.hpp"
#include "rosidl_runtime_cpp/message_initialization.hpp"


namespace move
{

namespace action
{

namespace builder
{

class Init_MoveRelative_Goal_relative_pose
{
public:
  Init_MoveRelative_Goal_relative_pose()
  : msg_(::rosidl_runtime_cpp::MessageInitialization::SKIP)
  {}
  ::move::action::MoveRelative_Goal relative_pose(::move::action::MoveRelative_Goal::_relative_pose_type arg)
  {
    msg_.relative_pose = std::move(arg);
    return std::move(msg_);
  }

private:
  ::move::action::MoveRelative_Goal msg_;
};

}  // namespace builder

}  // namespace action

template<typename MessageType>
auto build();

template<>
inline
auto build<::move::action::MoveRelative_Goal>()
{
  return move::action::builder::Init_MoveRelative_Goal_relative_pose();
}

}  // namespace move


namespace move
{

namespace action
{

namespace builder
{

class Init_MoveRelative_Result_error_msg
{
public:
  explicit Init_MoveRelative_Result_error_msg(::move::action::MoveRelative_Result & msg)
  : msg_(msg)
  {}
  ::move::action::MoveRelative_Result error_msg(::move::action::MoveRelative_Result::_error_msg_type arg)
  {
    msg_.error_msg = std::move(arg);
    return std::move(msg_);
  }

private:
  ::move::action::MoveRelative_Result msg_;
};

class Init_MoveRelative_Result_error_code
{
public:
  Init_MoveRelative_Result_error_code()
  : msg_(::rosidl_runtime_cpp::MessageInitialization::SKIP)
  {}
  Init_MoveRelative_Result_error_msg error_code(::move::action::MoveRelative_Result::_error_code_type arg)
  {
    msg_.error_code = std::move(arg);
    return Init_MoveRelative_Result_error_msg(msg_);
  }

private:
  ::move::action::MoveRelative_Result msg_;
};

}  // namespace builder

}  // namespace action

template<typename MessageType>
auto build();

template<>
inline
auto build<::move::action::MoveRelative_Result>()
{
  return move::action::builder::Init_MoveRelative_Result_error_code();
}

}  // namespace move


namespace move
{

namespace action
{

namespace builder
{

class Init_MoveRelative_Feedback_progress
{
public:
  Init_MoveRelative_Feedback_progress()
  : msg_(::rosidl_runtime_cpp::MessageInitialization::SKIP)
  {}
  ::move::action::MoveRelative_Feedback progress(::move::action::MoveRelative_Feedback::_progress_type arg)
  {
    msg_.progress = std::move(arg);
    return std::move(msg_);
  }

private:
  ::move::action::MoveRelative_Feedback msg_;
};

}  // namespace builder

}  // namespace action

template<typename MessageType>
auto build();

template<>
inline
auto build<::move::action::MoveRelative_Feedback>()
{
  return move::action::builder::Init_MoveRelative_Feedback_progress();
}

}  // namespace move


namespace move
{

namespace action
{

namespace builder
{

class Init_MoveRelative_SendGoal_Request_goal
{
public:
  explicit Init_MoveRelative_SendGoal_Request_goal(::move::action::MoveRelative_SendGoal_Request & msg)
  : msg_(msg)
  {}
  ::move::action::MoveRelative_SendGoal_Request goal(::move::action::MoveRelative_SendGoal_Request::_goal_type arg)
  {
    msg_.goal = std::move(arg);
    return std::move(msg_);
  }

private:
  ::move::action::MoveRelative_SendGoal_Request msg_;
};

class Init_MoveRelative_SendGoal_Request_goal_id
{
public:
  Init_MoveRelative_SendGoal_Request_goal_id()
  : msg_(::rosidl_runtime_cpp::MessageInitialization::SKIP)
  {}
  Init_MoveRelative_SendGoal_Request_goal goal_id(::move::action::MoveRelative_SendGoal_Request::_goal_id_type arg)
  {
    msg_.goal_id = std::move(arg);
    return Init_MoveRelative_SendGoal_Request_goal(msg_);
  }

private:
  ::move::action::MoveRelative_SendGoal_Request msg_;
};

}  // namespace builder

}  // namespace action

template<typename MessageType>
auto build();

template<>
inline
auto build<::move::action::MoveRelative_SendGoal_Request>()
{
  return move::action::builder::Init_MoveRelative_SendGoal_Request_goal_id();
}

}  // namespace move


namespace move
{

namespace action
{

namespace builder
{

class Init_MoveRelative_SendGoal_Response_stamp
{
public:
  explicit Init_MoveRelative_SendGoal_Response_stamp(::move::action::MoveRelative_SendGoal_Response & msg)
  : msg_(msg)
  {}
  ::move::action::MoveRelative_SendGoal_Response stamp(::move::action::MoveRelative_SendGoal_Response::_stamp_type arg)
  {
    msg_.stamp = std::move(arg);
    return std::move(msg_);
  }

private:
  ::move::action::MoveRelative_SendGoal_Response msg_;
};

class Init_MoveRelative_SendGoal_Response_accepted
{
public:
  Init_MoveRelative_SendGoal_Response_accepted()
  : msg_(::rosidl_runtime_cpp::MessageInitialization::SKIP)
  {}
  Init_MoveRelative_SendGoal_Response_stamp accepted(::move::action::MoveRelative_SendGoal_Response::_accepted_type arg)
  {
    msg_.accepted = std::move(arg);
    return Init_MoveRelative_SendGoal_Response_stamp(msg_);
  }

private:
  ::move::action::MoveRelative_SendGoal_Response msg_;
};

}  // namespace builder

}  // namespace action

template<typename MessageType>
auto build();

template<>
inline
auto build<::move::action::MoveRelative_SendGoal_Response>()
{
  return move::action::builder::Init_MoveRelative_SendGoal_Response_accepted();
}

}  // namespace move


namespace move
{

namespace action
{

namespace builder
{

class Init_MoveRelative_GetResult_Request_goal_id
{
public:
  Init_MoveRelative_GetResult_Request_goal_id()
  : msg_(::rosidl_runtime_cpp::MessageInitialization::SKIP)
  {}
  ::move::action::MoveRelative_GetResult_Request goal_id(::move::action::MoveRelative_GetResult_Request::_goal_id_type arg)
  {
    msg_.goal_id = std::move(arg);
    return std::move(msg_);
  }

private:
  ::move::action::MoveRelative_GetResult_Request msg_;
};

}  // namespace builder

}  // namespace action

template<typename MessageType>
auto build();

template<>
inline
auto build<::move::action::MoveRelative_GetResult_Request>()
{
  return move::action::builder::Init_MoveRelative_GetResult_Request_goal_id();
}

}  // namespace move


namespace move
{

namespace action
{

namespace builder
{

class Init_MoveRelative_GetResult_Response_result
{
public:
  explicit Init_MoveRelative_GetResult_Response_result(::move::action::MoveRelative_GetResult_Response & msg)
  : msg_(msg)
  {}
  ::move::action::MoveRelative_GetResult_Response result(::move::action::MoveRelative_GetResult_Response::_result_type arg)
  {
    msg_.result = std::move(arg);
    return std::move(msg_);
  }

private:
  ::move::action::MoveRelative_GetResult_Response msg_;
};

class Init_MoveRelative_GetResult_Response_status
{
public:
  Init_MoveRelative_GetResult_Response_status()
  : msg_(::rosidl_runtime_cpp::MessageInitialization::SKIP)
  {}
  Init_MoveRelative_GetResult_Response_result status(::move::action::MoveRelative_GetResult_Response::_status_type arg)
  {
    msg_.status = std::move(arg);
    return Init_MoveRelative_GetResult_Response_result(msg_);
  }

private:
  ::move::action::MoveRelative_GetResult_Response msg_;
};

}  // namespace builder

}  // namespace action

template<typename MessageType>
auto build();

template<>
inline
auto build<::move::action::MoveRelative_GetResult_Response>()
{
  return move::action::builder::Init_MoveRelative_GetResult_Response_status();
}

}  // namespace move


namespace move
{

namespace action
{

namespace builder
{

class Init_MoveRelative_FeedbackMessage_feedback
{
public:
  explicit Init_MoveRelative_FeedbackMessage_feedback(::move::action::MoveRelative_FeedbackMessage & msg)
  : msg_(msg)
  {}
  ::move::action::MoveRelative_FeedbackMessage feedback(::move::action::MoveRelative_FeedbackMessage::_feedback_type arg)
  {
    msg_.feedback = std::move(arg);
    return std::move(msg_);
  }

private:
  ::move::action::MoveRelative_FeedbackMessage msg_;
};

class Init_MoveRelative_FeedbackMessage_goal_id
{
public:
  Init_MoveRelative_FeedbackMessage_goal_id()
  : msg_(::rosidl_runtime_cpp::MessageInitialization::SKIP)
  {}
  Init_MoveRelative_FeedbackMessage_feedback goal_id(::move::action::MoveRelative_FeedbackMessage::_goal_id_type arg)
  {
    msg_.goal_id = std::move(arg);
    return Init_MoveRelative_FeedbackMessage_feedback(msg_);
  }

private:
  ::move::action::MoveRelative_FeedbackMessage msg_;
};

}  // namespace builder

}  // namespace action

template<typename MessageType>
auto build();

template<>
inline
auto build<::move::action::MoveRelative_FeedbackMessage>()
{
  return move::action::builder::Init_MoveRelative_FeedbackMessage_goal_id();
}

}  // namespace move

#endif  // MOVE__ACTION__DETAIL__MOVE_RELATIVE__BUILDER_HPP_
