// rea decompile_all
// name: MarvinRobotNode::clearfault_callback
// address: 0x14c500
// body: available
// range: 0x14c500-0x14c7f3 inclusive
// non_contiguous: false
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Ghidra Listing reports a terminal call at 0x14c7f0 to 0x120ec0 <EXTERNAL>::__stack_chk_fail (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an analyzable body return null; other decompiler failures remain explicit.
// pseudocode: provider-specific; not original source


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* MarvinRobotNode::clearfault_callback(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void>
   > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >) */

void __thiscall
MarvinRobotNode::clearfault_callback(MarvinRobotNode *this,undefined8 param_2,long *param_3)

{
  char cVar1;
  int iVar2;
  undefined8 uVar3;
  size_t sVar4;
  char *pcVar5;
  undefined8 *local_818;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_810;
  undefined1 auStack_808 [1024];
  char acStack_408 [1024];
  long local_8;
  
  local_8 = ___stack_chk_guard;
  cVar1 = MarvinRobot::ClearFault(*(MarvinRobot **)(this + 0x428));
  pcVar5 = (char *)*param_3;
  *pcVar5 = cVar1;
  if (cVar1 == '\0') {
    std::__cxx11::string::_M_replace((ulong)(pcVar5 + 8),0,*(char **)(pcVar5 + 0x10),0x1af600);
    if (*(char *)*param_3 != '\0') goto LAB_0014c570;
LAB_0014c614:
    if ((g_rcutils_logging_initialized == '\0') &&
       (iVar2 = rcutils_logging_initialize(), iVar2 != 0)) {
      fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_ros2_control/src/marvin_robot_node.cpp:1032] error initializing logging: "
             ,1,0x94,_stderr);
      rcutils_get_error_string(auStack_808);
      rcutils_get_error_string(acStack_408);
      sVar4 = strlen(acStack_408);
      fwrite(auStack_808,1,sVar4,_stderr);
      fwrite("\n",1,1,_stderr);
      rcutils_reset_error();
    }
    rclcpp::Node::get_logger();
    uVar3 = 0;
    if (local_818 != (undefined8 *)0x0) {
      uVar3 = *local_818;
    }
    cVar1 = rcutils_logging_logger_is_enabled_for(uVar3,0x28);
    if (local_810 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_810);
    }
    if (cVar1 == '\0') goto LAB_0014c5bc;
    rclcpp::Node::get_logger();
    uVar3 = 0;
    if (local_818 != (undefined8 *)0x0) {
      uVar3 = *local_818;
    }
    rcutils_log(&clearfault_callback(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void>>>,std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void>>>)
                 ::__rcutils_logging_location,0x28,uVar3,&DAT_001af6c8,*(undefined8 *)(*param_3 + 8)
               );
  }
  else {
    std::__cxx11::string::_M_replace((ulong)(pcVar5 + 8),0,*(char **)(pcVar5 + 0x10),0x1af5d8);
    if (*(char *)*param_3 == '\0') goto LAB_0014c614;
LAB_0014c570:
    if ((g_rcutils_logging_initialized == '\0') &&
       (iVar2 = rcutils_logging_initialize(), iVar2 != 0)) {
      fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_ros2_control/src/marvin_robot_node.cpp:1028] error initializing logging: "
             ,1,0x94,_stderr);
      rcutils_get_error_string(auStack_808);
      rcutils_get_error_string(acStack_408);
      sVar4 = strlen(acStack_408);
      fwrite(auStack_808,1,sVar4,_stderr);
      fwrite("\n",1,1,_stderr);
      rcutils_reset_error();
    }
    rclcpp::Node::get_logger();
    uVar3 = 0;
    if (local_818 != (undefined8 *)0x0) {
      uVar3 = *local_818;
    }
    cVar1 = rcutils_logging_logger_is_enabled_for(uVar3,0x14);
    if (local_810 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_810);
    }
    if (cVar1 == '\0') goto LAB_0014c5bc;
    rclcpp::Node::get_logger();
    uVar3 = 0;
    if (local_818 != (undefined8 *)0x0) {
      uVar3 = *local_818;
    }
    rcutils_log(&clearfault_callback(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void>>>,std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void>>>)
                 ::__rcutils_logging_location,0x14,uVar3,&DAT_001af6c8,*(undefined8 *)(*param_3 + 8)
               );
  }
  if (local_810 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_810);
  }
LAB_0014c5bc:
  if (local_8 - ___stack_chk_guard == 0) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
}

