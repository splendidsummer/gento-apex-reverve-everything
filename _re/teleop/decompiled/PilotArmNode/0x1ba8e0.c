// Pilot_arm_node::hand_pose_fresh

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* Pilot_arm_node::hand_pose_fresh(bool) const */

void __thiscall Pilot_arm_node::hand_pose_fresh(Pilot_arm_node *this,bool param_1)

{
  bool bVar1;
  long lVar2;
  long lVar3;
  undefined1 auStack_20 [24];
  long local_8;
  
  local_8 = ___stack_chk_guard;
  rclcpp::Node::now();
  lVar2 = rclcpp::Time::nanoseconds();
  rclcpp::Time::~Time(auStack_20);
  if (param_1) {
    bVar1 = false;
    if (this[0x2ce3] == (Pilot_arm_node)0x0) goto LAB_001ba940;
    lVar3 = *(long *)(this + 0x2cf8);
  }
  else {
    bVar1 = false;
    if (this[0x2ce4] == (Pilot_arm_node)0x0) goto LAB_001ba940;
    lVar3 = *(long *)(this + 0x2d00);
  }
  bVar1 = false;
  if (lVar3 <= lVar2) {
    bVar1 = lVar2 - lVar3 < 500000000;
  }
LAB_001ba940:
  if (local_8 - ___stack_chk_guard == 0) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(bVar1,&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
}

