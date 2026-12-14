// rea decompile_all
// name: MarvinRobotNode::joint_cmd_callback_body
// address: 0x197490
// body: available
// range: 0x197490-0x1977eb inclusive
// non_contiguous: false
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Ghidra Listing reports a terminal call at 0x1977e8 to 0x120ec0 <EXTERNAL>::__stack_chk_fail (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an analyzable body return null; other decompiler failures remain explicit.
// pseudocode: provider-specific; not original source


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* MarvinRobotNode::joint_cmd_callback_body(std::shared_ptr<marvin_msgs::msg::JointcmdBody_<std::allocator<void>
   > >) */

void __thiscall MarvinRobotNode::joint_cmd_callback_body(MarvinRobotNode *this,long *param_2)

{
  char cVar1;
  int iVar2;
  size_t __n;
  undefined8 uVar3;
  undefined8 *puVar4;
  undefined8 extraout_x1;
  long lVar5;
  long lVar6;
  long lVar7;
  double dVar8;
  undefined1 auStack_838 [24];
  undefined8 *local_820;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_818;
  undefined1 auStack_808 [1024];
  char acStack_408 [1024];
  long local_8;
  
  local_8 = ___stack_chk_guard;
  uVar3 = 0;
  lVar7 = *param_2;
  if (this[0xbdb] != (MarvinRobotNode)0x0) {
    rclcpp::Node::now();
    rclcpp::Time::Time(&local_820,lVar7,1);
    rclcpp::Time::operator-(auStack_838,(Time *)&local_820);
    dVar8 = (double)rclcpp::Duration::seconds();
    rclcpp::Time::~Time(&local_820);
    rclcpp::Time::~Time(auStack_838);
    uVar3 = extraout_x1;
    if (0.1 < dVar8) goto LAB_00197528;
  }
  if (this[0x789] == (MarvinRobotNode)0x0) {
    if ((g_rcutils_logging_initialized == '\0') &&
       (iVar2 = rcutils_logging_initialize(0,uVar3), iVar2 != 0)) {
      fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_ros2_control/src/marvin_robot_node.cpp:862] error initializing logging: "
             ,1,0x93,_stderr);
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
    cVar1 = rcutils_logging_logger_is_enabled_for(uVar3,0x1e);
    if (local_818 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_818);
    }
    if (cVar1 != '\0') {
      rclcpp::Node::get_logger();
      uVar3 = 0;
      if (local_820 != (undefined8 *)0x0) {
        uVar3 = *local_820;
      }
      rcutils_log(&joint_cmd_callback_body(std::shared_ptr<marvin_msgs::msg::JointcmdBody_<std::allocator<void>>>)
                   ::__rcutils_logging_location,0x1e,uVar3,
                  "Robot not in position or impedance mode.");
      if (local_818 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_818);
      }
    }
  }
  else {
    puVar4 = *(undefined8 **)(this + 0x728);
    lVar7 = *(long *)(this + 0x730) - (long)puVar4 >> 3;
    if (lVar7 != 0) {
      lVar5 = *param_2;
      *puVar4 = *(undefined8 *)(lVar5 + 0x28);
      if ((((lVar7 != 1) && (puVar4[1] = *(undefined8 *)(lVar5 + 0x30), lVar7 != 2)) &&
          (puVar4[2] = *(undefined8 *)(lVar5 + 0x38), lVar7 != 3)) &&
         (((puVar4[3] = *(undefined8 *)(lVar5 + 0x40), lVar7 != 4 &&
           (puVar4[4] = *(undefined8 *)(lVar5 + 0x48), lVar7 != 5)) &&
          ((puVar4[5] = *(undefined8 *)(lVar5 + 0x50), lVar7 != 6 &&
           (puVar4[6] = *(undefined8 *)(lVar5 + 0x58), lVar7 != 7)))))) {
        lVar6 = 7;
        do {
          puVar4[lVar6] = *(undefined8 *)(lVar5 + 0x28 + lVar6 * 8);
          lVar6 = lVar6 + 1;
        } while (lVar7 != lVar6);
      }
    }
    puVar4 = *(undefined8 **)(this + 0x710);
    lVar5 = *(long *)(this + 0x718) - (long)puVar4 >> 3;
    if (lVar5 != 0) {
      lVar7 = *param_2 + lVar7 * 8;
      *puVar4 = *(undefined8 *)(lVar7 + 0x28);
      if (((lVar5 != 1) && (puVar4[1] = *(undefined8 *)(lVar7 + 0x30), lVar5 != 2)) &&
         ((puVar4[2] = *(undefined8 *)(lVar7 + 0x38), lVar5 != 3 &&
          ((((puVar4[3] = *(undefined8 *)(lVar7 + 0x40), lVar5 != 4 &&
             (puVar4[4] = *(undefined8 *)(lVar7 + 0x48), lVar5 != 5)) &&
            (puVar4[5] = *(undefined8 *)(lVar7 + 0x50), lVar5 != 6)) &&
           (puVar4[6] = *(undefined8 *)(lVar7 + 0x58), lVar5 != 7)))))) {
        lVar6 = 7;
        do {
          puVar4[lVar6] = *(undefined8 *)(lVar7 + 0x28 + lVar6 * 8);
          lVar6 = lVar6 + 1;
        } while (lVar5 != lVar6);
      }
    }
  }
LAB_00197528:
  if (local_8 - ___stack_chk_guard == 0) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
}

