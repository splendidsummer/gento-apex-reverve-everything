// JointCmdMuxNode::publish_latest_joint_cmd_q

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* JointCmdMuxNode::publish_latest_joint_cmd_q() */

void __thiscall JointCmdMuxNode::publish_latest_joint_cmd_q(JointCmdMuxNode *this)

{
  JointState_ aJStack_98 [136];
  char local_10;
  long local_8;
  
  local_8 = ___stack_chk_guard;
  if (this[0x916] != (JointCmdMuxNode)0x0) {
    make_latest_joint_cmd_q_msg();
    if (local_10 != '\0') {
      rclcpp::Publisher<sensor_msgs::msg::JointState_<std::allocator<void>>,std::allocator<void>>::
      publish<sensor_msgs::msg::JointState_<std::allocator<void>>>
                (*(Publisher<sensor_msgs::msg::JointState_<std::allocator<void>>,std::allocator<void>>
                   **)(this + 0xd88),aJStack_98);
      this[0x916] = (JointCmdMuxNode)0x0;
      if (local_10 != '\0') {
        local_10 = '\0';
        sensor_msgs::msg::JointState_<std::allocator<void>>::~JointState_
                  ((JointState_<std::allocator<void>> *)aJStack_98);
      }
    }
  }
  if (local_8 - ___stack_chk_guard != 0) {
                    /* WARNING: Subroutine does not return */
    __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
  }
  return;
}

