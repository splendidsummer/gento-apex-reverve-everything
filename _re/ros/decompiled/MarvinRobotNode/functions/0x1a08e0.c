// rea decompile_all
// name: MarvinRobotNode::timer_ctrl_callback
// address: 0x1a08e0
// body: available
// range: 0x1a08e0-0x1a0ae7 inclusive
// non_contiguous: false
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Ghidra Listing reports a terminal call at 0x1a09d8 to 0x121850 <EXTERNAL>::usleep (external=false, thunk=true, hasNoReturn=false); fallthrough is excluded by Ghidra's flow model. The reason for the terminal flow is not established by this observation.; Ghidra Listing reports a terminal call at 0x1a0a34 to 0x1a8560 MarvinRobot::PosCmd (external=false, thunk=false, hasNoReturn=false); fallthrough is excluded by Ghidra's flow model. The reason for the terminal flow is not established by this observation.; Ghidra Listing reports a terminal call at 0x1a0ae4 to 0x120ec0 <EXTERNAL>::__stack_chk_fail (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an analyzable body return null; other decompiler failures remain explicit.
// pseudocode: provider-specific; not original source


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* MarvinRobotNode::timer_ctrl_callback() */

undefined * __thiscall MarvinRobotNode::timer_ctrl_callback(MarvinRobotNode *this)

{
  char cVar1;
  uint uVar2;
  int iVar3;
  undefined8 uVar4;
  undefined *puVar5;
  size_t __n;
  long lVar6;
  undefined8 *local_818;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_810;
  undefined1 auStack_808 [1024];
  char acStack_408 [1024];
  long local_8;
  
  local_8 = ___stack_chk_guard;
  cVar1 = MarvinRobot::is_connected(*(MarvinRobot **)(this + 0x428));
  if (cVar1 == '\0') {
    if ((g_rcutils_logging_initialized == '\0') &&
       (iVar3 = rcutils_logging_initialize(), iVar3 != 0)) {
      fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_ros2_control/src/marvin_robot_node.cpp:343] error initializing logging: "
             ,1,0x93,_stderr);
      rcutils_get_error_string(auStack_808);
      rcutils_get_error_string(acStack_408);
      __n = strlen(acStack_408);
      fwrite(auStack_808,1,__n,_stderr);
      fwrite("\n",1,1,_stderr);
      rcutils_reset_error();
    }
    rclcpp::Node::get_logger();
    uVar4 = 0;
    if (local_818 != (undefined8 *)0x0) {
      uVar4 = *local_818;
    }
    cVar1 = rcutils_logging_logger_is_enabled_for(uVar4,0x1e);
    if (local_810 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_810);
    }
    if (cVar1 != '\0') {
      rclcpp::Node::get_logger();
      uVar4 = 0;
      if (local_818 != (undefined8 *)0x0) {
        uVar4 = *local_818;
      }
      rcutils_log(&timer_ctrl_callback()::__rcutils_logging_location,0x1e,uVar4,
                  "Robot not connected. Skipping state retrieval.");
      if (local_810 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_810);
      }
    }
    lVar6 = local_8 - ___stack_chk_guard;
    if (lVar6 == 0) {
      uVar2 = usleep(5000000);
      return (undefined *)(ulong)uVar2;
    }
  }
  else {
    ReadRobotState(this);
    if ((this[0x789] == (MarvinRobotNode)0x0) || (this[0x788] == (MarvinRobotNode)0x0)) {
      lVar6 = local_8 - ___stack_chk_guard;
      if (lVar6 == 0) {
        return &__stack_chk_guard;
      }
    }
    else {
      lVar6 = local_8 - ___stack_chk_guard;
      if (lVar6 == 0) {
        puVar5 = (undefined *)
                 MarvinRobot::PosCmd(*(MarvinRobot **)(this + 0x428),(array *)(this + 0x688),
                                     (array *)(this + 0x6c0),(array *)(this + 0x6f8),
                                     (vector *)(this + 0x710),(vector *)(this + 0x728));
        return puVar5;
      }
    }
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(&__stack_chk_guard,0,lVar6);
}

