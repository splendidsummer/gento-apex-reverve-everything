// Pilot_arm_node::update_teleop_hook_state

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* Pilot_arm_node::update_teleop_hook_state() */

Pilot_arm_node __thiscall Pilot_arm_node::update_teleop_hook_state(Pilot_arm_node *this)

{
  Pilot_arm_node PVar1;
  int iVar2;
  undefined8 uVar3;
  size_t __n;
  Pilot_arm_node PVar4;
  undefined8 *local_820;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_818;
  undefined1 auStack_808 [1024];
  char acStack_408 [1024];
  long local_8;
  
  local_8 = ___stack_chk_guard;
  this[0x2d21] = (Pilot_arm_node)0x0;
  if ((this[0x2d1c] == (Pilot_arm_node)0x0) || (PVar4 = this[0x2d1d], PVar4 == (Pilot_arm_node)0x0))
  {
    this[0x2d20] = (Pilot_arm_node)0x0;
    PVar4 = (Pilot_arm_node)0x0;
  }
  else if (this[0x2d20] == (Pilot_arm_node)0x0) {
    *(undefined2 *)(this + 0x2d20) = 0x101;
    rclcpp::Node::now();
    uVar3 = rclcpp::Time::nanoseconds();
    *(undefined8 *)(this + 0x3130) = uVar3;
    rclcpp::Time::~Time(&local_820);
    this[0x3138] = (Pilot_arm_node)0x0;
    if ((g_rcutils_logging_initialized == '\0') &&
       (iVar2 = rcutils_logging_initialize(), iVar2 != 0)) {
      fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_teleop/src/IK_node.cpp:1154] error initializing logging: "
             ,1,0x84,_stderr);
      rcutils_get_error_string(auStack_808);
      rcutils_get_error_string(acStack_408);
      __n = strlen(acStack_408);
      fwrite(auStack_808,1,__n,_stderr);
      fwrite("\n",1,1,_stderr);
      rcutils_reset_error();
    }
    rclcpp::Node::get_logger();
    uVar3 = 0;
    if (local_820 != (undefined8 *)0x0) {
      uVar3 = *local_820;
    }
    PVar1 = (Pilot_arm_node)rcutils_logging_logger_is_enabled_for(uVar3,0x14);
    if (local_818 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_818);
    }
    if (PVar1 != (Pilot_arm_node)0x0) {
      rclcpp::Node::get_logger();
      uVar3 = 0;
      if (local_820 != (undefined8 *)0x0) {
        uVar3 = *local_820;
      }
      rcutils_log(&update_teleop_hook_state()::__rcutils_logging_location,0x14,uVar3,
                  "Teleoperation hooked by both hands");
      PVar4 = PVar1;
      if (local_818 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_818);
      }
    }
  }
  if (local_8 - ___stack_chk_guard != 0) {
                    /* WARNING: Subroutine does not return */
    __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
  }
  return PVar4;
}

