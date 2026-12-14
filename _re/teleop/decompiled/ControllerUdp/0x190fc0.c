// ControllerUdpNode::publish_vr_connected

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* ControllerUdpNode::publish_vr_connected() */

void __thiscall ControllerUdpNode::publish_vr_connected(ControllerUdpNode *this)

{
  Bool_ local_10 [8];
  long local_8;
  
  local_10[0] = (Bool_)0x1;
  local_8 = ___stack_chk_guard;
  if (this[900] != (ControllerUdpNode)0x0) {
    local_10[0] = (Bool_)(this[0x678] != (ControllerUdpNode)0x0);
  }
  rclcpp::Publisher<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>>::
  publish<std_msgs::msg::Bool_<std::allocator<void>>>
            (*(Publisher<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>> **)
              (this + 0x828),local_10);
  if (local_8 - ___stack_chk_guard == 0) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
}

