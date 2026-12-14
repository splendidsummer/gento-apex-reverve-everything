// ControllerUdpNode::publish_footkey_enable

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* ControllerUdpNode::publish_footkey_enable() */

void __thiscall ControllerUdpNode::publish_footkey_enable(ControllerUdpNode *this)

{
  ControllerUdpNode local_10 [8];
  long local_8;
  
  local_8 = ___stack_chk_guard;
  if ((this[0x380] != (ControllerUdpNode)0x0) && (*(int *)(this + 0x38c) == *(int *)(this + 0x388)))
  {
    local_10[0] = this[0x381];
    rclcpp::Publisher<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>>::
    publish<std_msgs::msg::Bool_<std::allocator<void>>>
              (*(Publisher<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>> **)
                (this + 0x738),(Bool_ *)local_10);
    rclcpp::Publisher<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>>::
    publish<std_msgs::msg::Bool_<std::allocator<void>>>
              (*(Publisher<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>> **)
                (this + 0x758),(Bool_ *)local_10);
  }
  if (local_8 - ___stack_chk_guard == 0) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
}

