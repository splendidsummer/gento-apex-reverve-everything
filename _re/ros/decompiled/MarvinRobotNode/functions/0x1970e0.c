// rea decompile_all
// name: MarvinRobotNode::PublishControllerCmdPositions
// address: 0x1970e0
// body: available
// range: 0x1970e0-0x1973bb inclusive
// non_contiguous: false
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Ghidra Listing reports a terminal call at 0x1973b8 to 0x120ec0 <EXTERNAL>::__stack_chk_fail (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an analyzable body return null; other decompiler failures remain explicit.
// pseudocode: provider-specific; not original source


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* MarvinRobotNode::PublishControllerCmdPositions() */

void __thiscall MarvinRobotNode::PublishControllerCmdPositions(MarvinRobotNode *this)

{
  char cVar1;
  long lVar2;
  undefined8 *local_120;
  long lStack_118;
  long local_110;
  undefined8 *local_100;
  long lStack_f8;
  long local_f0;
  undefined1 auStack_e0 [24];
  undefined8 local_c8;
  undefined1 *local_c0;
  undefined8 local_b8;
  undefined1 local_b0;
  undefined7 uStack_af;
  undefined8 local_a0;
  undefined8 uStack_98;
  undefined8 local_90;
  undefined8 local_88;
  undefined8 local_80;
  undefined8 uStack_78;
  undefined8 local_70;
  undefined8 local_68;
  undefined1 *local_60;
  undefined8 local_58;
  undefined1 local_50;
  undefined7 uStack_4f;
  undefined8 local_40;
  undefined8 uStack_38;
  undefined8 local_30;
  undefined8 local_28;
  undefined8 local_20;
  undefined8 uStack_18;
  undefined8 local_10;
  long local_8;
  
  local_8 = ___stack_chk_guard;
  if ((*(long *)(this + 0x580) != 0) && (*(long *)(this + 0x590) != 0)) {
    local_110 = 0;
    lStack_118 = 0;
    local_120 = (undefined8 *)0x0;
    lStack_f8 = 0;
    local_100 = (undefined8 *)0x0;
    local_f0 = 0;
    cVar1 = MarvinRobot::ReadControllerCmdPos_arm
                      (*(MarvinRobot **)(this + 0x428),(vector *)&local_120,(vector *)&local_100);
    if (cVar1 == '\0') {
      if (local_100 != (undefined8 *)0x0) {
        operator_delete(local_100,local_f0 - (long)local_100);
      }
      if (local_120 != (undefined8 *)0x0) {
        operator_delete(local_120,local_110 - (long)local_120);
      }
    }
    else {
      local_c8 = 0;
      local_b8 = 0;
      local_b0 = 0;
      local_c0 = &local_b0;
      std::__cxx11::string::_M_replace((ulong)&local_c0,0,(char *)0x0,0x1af9d8);
      local_70 = 0;
      uStack_98 = 0;
      local_a0 = 0;
      local_88 = 0;
      local_90 = 0;
      uStack_78 = 0;
      local_80 = 0;
      local_68 = 0;
      local_58 = 0;
      local_50 = 0;
      local_60 = &local_50;
      std::__cxx11::string::_M_replace((ulong)&local_60,0,(char *)0x0,0x1af9d8);
      local_10 = 0;
      uStack_38 = 0;
      local_40 = 0;
      local_28 = 0;
      local_30 = 0;
      uStack_18 = 0;
      local_20 = 0;
      rclcpp::Node::now();
      local_c8 = rclcpp::Time::operator_cast_to_Time_(auStack_e0);
      local_68 = rclcpp::Time::operator_cast_to_Time_(auStack_e0);
      lVar2 = lStack_118 - (long)local_120 >> 3;
      if ((((lVar2 != 0) && (local_a0 = *local_120, lVar2 != 1)) &&
          (uStack_98 = local_120[1], lVar2 != 2)) &&
         (((local_90 = local_120[2], lVar2 != 3 && (local_88 = local_120[3], lVar2 != 4)) &&
          ((local_80 = local_120[4], lVar2 != 5 && (uStack_78 = local_120[5], lVar2 != 6)))))) {
        local_70 = local_120[6];
      }
      lVar2 = lStack_f8 - (long)local_100 >> 3;
      if ((((lVar2 != 0) && (local_40 = *local_100, lVar2 != 1)) &&
          ((uStack_38 = local_100[1], lVar2 != 2 &&
           (((local_30 = local_100[2], lVar2 != 3 && (local_28 = local_100[3], lVar2 != 4)) &&
            (local_20 = local_100[4], lVar2 != 5)))))) && (uStack_18 = local_100[5], lVar2 != 6)) {
        local_10 = local_100[6];
      }
      rclcpp::Publisher<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>>::
      publish<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>>
                (*(Publisher<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>>
                   **)(this + 0x580),(JointcmdArm_ *)&local_c8);
      rclcpp::Publisher<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>>::
      publish<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>>
                (*(Publisher<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>>
                   **)(this + 0x590),(JointcmdArm_ *)&local_68);
      rclcpp::Time::~Time(auStack_e0);
      if (local_60 != &local_50) {
        operator_delete(local_60,CONCAT71(uStack_4f,local_50) + 1);
      }
      if (local_c0 != &local_b0) {
        operator_delete(local_c0,CONCAT71(uStack_af,local_b0) + 1);
      }
      if (local_100 != (undefined8 *)0x0) {
        operator_delete(local_100,local_f0 - (long)local_100);
      }
      if (local_120 != (undefined8 *)0x0) {
        operator_delete(local_120,local_110 - (long)local_120);
      }
    }
  }
  if (local_8 - ___stack_chk_guard != 0) {
                    /* WARNING: Subroutine does not return */
    __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
  }
  return;
}

