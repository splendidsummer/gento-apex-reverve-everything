// Pilot_arm_node::feedback_ready

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* Pilot_arm_node::feedback_ready() const */

bool __thiscall Pilot_arm_node::feedback_ready(Pilot_arm_node *this)

{
  bool bVar1;
  long lVar2;
  undefined1 auStack_20 [24];
  long local_8;
  
  local_8 = ___stack_chk_guard;
  bVar1 = false;
  if ((this[0x2cc0] != (Pilot_arm_node)0x0) && (bVar1 = false, this[0x2ce5] != (Pilot_arm_node)0x0))
  {
    rclcpp::Node::now();
    lVar2 = rclcpp::Time::nanoseconds();
    bVar1 = false;
    if (lVar2 - *(long *)(this + 0x2cf0) < 500000000) {
      bVar1 = *(long *)(this + 0x2d08) == *(long *)(this + 0x2d10);
    }
    rclcpp::Time::~Time(auStack_20);
  }
  if (local_8 - ___stack_chk_guard == 0) {
    return bVar1;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
}

