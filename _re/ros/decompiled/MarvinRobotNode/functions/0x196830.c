// rea decompile_all
// name: MarvinRobotNode::PublishCmdPositions
// address: 0x196830
// body: available
// range: 0x196830-0x196f2b inclusive
// non_contiguous: false
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Ghidra Listing reports a terminal call at 0x196f28 to 0x120ec0 <EXTERNAL>::__stack_chk_fail (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an analyzable body return null; other decompiler failures remain explicit.
// pseudocode: provider-specific; not original source


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* MarvinRobotNode::PublishCmdPositions() */

void __thiscall MarvinRobotNode::PublishCmdPositions(MarvinRobotNode *this)

{
  long lVar1;
  long lVar2;
  default_delete<marvin_msgs::msg::JointcmdBody_<std::allocator<void>>> *pdVar3;
  default_delete<marvin_msgs::msg::JointcmdHead_<std::allocator<void>>> *pdVar4;
  long lVar5;
  JointcmdBody_ *extraout_x1;
  JointcmdHead_ *extraout_x1_00;
  Publisher<marvin_msgs::msg::JointcmdHead_<std::allocator<void>>,std::allocator<void>> *this_00;
  Publisher<marvin_msgs::msg::JointcmdBody_<std::allocator<void>>,std::allocator<void>> *this_01;
  default_delete<marvin_msgs::msg::JointcmdBody_<std::allocator<void>>> *local_218;
  undefined8 *local_210;
  long lStack_208;
  long local_200;
  undefined8 *local_1f0;
  long lStack_1e8;
  long local_1e0;
  undefined8 *local_1d0;
  long lStack_1c8;
  long local_1c0;
  undefined8 *local_1b0;
  long lStack_1a8;
  long local_1a0;
  undefined8 *local_190;
  long lStack_188;
  long local_180;
  undefined1 auStack_178 [24];
  undefined8 local_160;
  undefined1 *local_158;
  long local_150;
  undefined1 local_148;
  undefined7 uStack_147;
  undefined8 local_138;
  undefined8 local_130;
  undefined8 local_128;
  undefined8 local_120;
  undefined1 *local_118;
  long local_110;
  undefined1 local_108;
  undefined7 uStack_107;
  undefined8 local_f8 [6];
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
  if ((((*(long *)(this + 0x560) == 0) || (*(long *)(this + 0x570) == 0)) ||
      (*(long *)(this + 0x5a0) == 0)) || (*(long *)(this + 0x5b0) == 0)) goto LAB_00196da8;
  lStack_208 = 0;
  local_210 = (undefined8 *)0x0;
  local_200 = 0;
  lStack_1e8 = 0;
  local_1f0 = (undefined8 *)0x0;
  local_1e0 = 0;
  lStack_1c8 = 0;
  local_1d0 = (undefined8 *)0x0;
  local_1c0 = 0;
  lStack_1a8 = 0;
  local_1b0 = (undefined8 *)0x0;
  local_1a0 = 0;
  lStack_188 = 0;
  local_190 = (undefined8 *)0x0;
  local_180 = 0;
  MarvinRobot::ReadCmdPos_arm
            (*(MarvinRobot **)(this + 0x428),(vector *)&local_210,(vector *)&local_1f0);
  MarvinRobot::ReadCmdPos_body(*(MarvinRobot **)(this + 0x428),(vector *)&local_1d0);
  MarvinRobot::ReadCmdPos_lift(*(MarvinRobot **)(this + 0x428),(vector *)&local_1b0);
  MarvinRobot::ReadCmdPos_head(*(MarvinRobot **)(this + 0x428),(vector *)&local_190);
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
  local_120 = 0;
  local_110 = 0;
  local_108 = 0;
  local_118 = &local_108;
  std::__cxx11::string::_M_replace((ulong)&local_118,0,(char *)0x0,0x1af9d8);
  local_f8[0] = 0;
  local_f8[1] = 0;
  local_f8[2] = 0;
  local_f8[3] = 0;
  local_f8[4] = 0;
  local_f8[5] = 0;
  local_160 = 0;
  local_150 = 0;
  local_148 = 0;
  local_158 = &local_148;
  std::__cxx11::string::_M_replace((ulong)&local_158,0,(char *)0x0,0x1af9d8);
  local_128 = 0;
  local_138 = 0;
  local_130 = 0;
  rclcpp::Node::now();
  local_c8 = rclcpp::Time::operator_cast_to_Time_(auStack_178);
  local_68 = rclcpp::Time::operator_cast_to_Time_(auStack_178);
  local_120 = rclcpp::Time::operator_cast_to_Time_(auStack_178);
  local_160 = rclcpp::Time::operator_cast_to_Time_(auStack_178);
  lVar1 = lStack_208 - (long)local_210 >> 3;
  if (((((lVar1 != 0) && (local_a0 = *local_210, lVar1 != 1)) &&
       ((uStack_98 = local_210[1], lVar1 != 2 &&
        ((local_90 = local_210[2], lVar1 != 3 && (local_88 = local_210[3], lVar1 != 4)))))) &&
      (local_80 = local_210[4], lVar1 != 5)) && (uStack_78 = local_210[5], lVar1 != 6)) {
    local_70 = local_210[6];
  }
  lVar1 = lStack_1e8 - (long)local_1f0 >> 3;
  if ((((((lVar1 != 0) && (local_40 = *local_1f0, lVar1 != 1)) &&
        (uStack_38 = local_1f0[1], lVar1 != 2)) &&
       ((local_30 = local_1f0[2], lVar1 != 3 && (local_28 = local_1f0[3], lVar1 != 4)))) &&
      (local_20 = local_1f0[4], lVar1 != 5)) && (uStack_18 = local_1f0[5], lVar1 != 6)) {
    local_10 = local_1f0[6];
  }
  lVar5 = lStack_1a8 - (long)local_1b0 >> 3;
  lVar2 = *(long *)(this + 0x400) - *(long *)(this + 0x3f8) >> 5;
  lVar1 = lVar2;
  if (lVar2 == 0) {
LAB_00196dd8:
    lVar5 = lStack_1c8 - (long)local_1d0 >> 3;
    lVar2 = *(long *)(this + 1000) - *(long *)(this + 0x3e0) >> 5;
    if ((lVar2 != 0) && (lVar5 != 0)) {
      local_f8[lVar1] = *local_1d0;
      if (((lVar1 != 5) && (lVar2 != 1)) && (lVar5 != 1)) {
        local_f8[lVar1 + 1] = local_1d0[1];
        if (((lVar1 != 4) && (lVar2 != 2)) && (lVar5 != 2)) {
          local_f8[lVar1 + 2] = local_1d0[2];
          if (((lVar1 != 3) && (lVar2 != 3)) && (lVar5 != 3)) {
            local_f8[lVar1 + 3] = local_1d0[3];
            if (((lVar1 != 2) && (lVar2 != 4)) &&
               ((lVar5 != 4 &&
                (((local_f8[lVar1 + 4] = local_1d0[4], lVar1 + 4 == 4 && (lVar2 != 5)) &&
                 (lVar5 != 5)))))) {
              local_f8[5] = local_1d0[5];
            }
          }
        }
      }
    }
  }
  else {
    if (lVar5 == 0) {
      lVar1 = 0;
      goto LAB_00196dd8;
    }
    local_f8[0] = *local_1b0;
    if ((((lVar2 == 1) || (lVar1 = lVar5, lVar5 == 1)) ||
        ((local_f8[1] = local_1b0[1], lVar1 = lVar2, lVar2 == 2 ||
         (((lVar1 = lVar5, lVar5 == 2 || (local_f8[2] = local_1b0[2], lVar1 = lVar2, lVar2 == 3)) ||
          (lVar1 = lVar5, lVar5 == 3)))))) ||
       (local_f8[3] = local_1b0[3], lVar1 = lVar2, lVar2 == 4)) goto LAB_00196dd8;
    if (lVar5 == 4) {
      lVar1 = 4;
      goto LAB_00196dd8;
    }
    local_f8[4] = local_1b0[4];
    if ((lVar2 == 5) || (lVar1 = lVar5, lVar5 == 5)) goto LAB_00196dd8;
    local_f8[5] = local_1b0[5];
  }
  lVar1 = lStack_188 - (long)local_190 >> 3;
  if (((lVar1 != 0) && (local_138 = *local_190, lVar1 != 1)) &&
     (local_130 = local_190[1], lVar1 != 2)) {
    local_128 = local_190[2];
  }
  rclcpp::Publisher<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>>::
  publish<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>>
            (*(Publisher<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>>
               **)(this + 0x560),(JointcmdArm_ *)&local_c8);
  rclcpp::Publisher<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>>::
  publish<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>>
            (*(Publisher<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>>
               **)(this + 0x570),(JointcmdArm_ *)&local_68);
  this_01 = *(Publisher<marvin_msgs::msg::JointcmdBody_<std::allocator<void>>,std::allocator<void>>
              **)(this + 0x5a0);
  if (this_01[0x70] ==
      (Publisher<marvin_msgs::msg::JointcmdBody_<std::allocator<void>>,std::allocator<void>>)0x0) {
    rclcpp::Publisher<marvin_msgs::msg::JointcmdBody_<std::allocator<void>>,std::allocator<void>>::
    do_inter_process_publish(this_01,(JointcmdBody_ *)&local_120);
    this_00 = *(Publisher<marvin_msgs::msg::JointcmdHead_<std::allocator<void>>,std::allocator<void>>
                **)(this + 0x5b0);
    if (this_00[0x70] ==
        (Publisher<marvin_msgs::msg::JointcmdHead_<std::allocator<void>>,std::allocator<void>>)0x0)
    goto LAB_00196ee4;
LAB_00196c70:
    pdVar4 = operator_new(0x40);
    *(undefined8 *)pdVar4 = local_160;
    *(default_delete<marvin_msgs::msg::JointcmdHead_<std::allocator<void>>> **)(pdVar4 + 8) =
         pdVar4 + 0x18;
    std::__cxx11::string::_M_construct<char*>(pdVar4 + 8,local_158,local_158 + local_150);
    *(undefined8 *)(pdVar4 + 0x38) = local_128;
    *(undefined8 *)(pdVar4 + 0x28) = local_138;
    *(undefined8 *)(pdVar4 + 0x30) = local_130;
    local_218 = (default_delete<marvin_msgs::msg::JointcmdBody_<std::allocator<void>>> *)pdVar4;
    rclcpp::Publisher<marvin_msgs::msg::JointcmdHead_<std::allocator<void>>,std::allocator<void>>::
    publish<marvin_msgs::msg::JointcmdHead_<std::allocator<void>>>(this_00,&local_218);
    if (local_218 != (default_delete<marvin_msgs::msg::JointcmdBody_<std::allocator<void>>> *)0x0) {
      std::default_delete<marvin_msgs::msg::JointcmdHead_<std::allocator<void>>>::operator()
                ((default_delete<marvin_msgs::msg::JointcmdHead_<std::allocator<void>>> *)local_218,
                 extraout_x1_00);
    }
    rclcpp::Time::~Time(auStack_178);
  }
  else {
    pdVar3 = operator_new(0x58);
    *(undefined8 *)pdVar3 = local_120;
    *(default_delete<marvin_msgs::msg::JointcmdBody_<std::allocator<void>>> **)(pdVar3 + 8) =
         pdVar3 + 0x18;
    std::__cxx11::string::_M_construct<char*>(pdVar3 + 8,local_118,local_118 + local_110);
    *(undefined8 *)(pdVar3 + 0x30) = local_f8[1];
    *(undefined8 *)(pdVar3 + 0x28) = local_f8[0];
    *(undefined8 *)(pdVar3 + 0x40) = local_f8[3];
    *(undefined8 *)(pdVar3 + 0x38) = local_f8[2];
    *(undefined8 *)(pdVar3 + 0x50) = local_f8[5];
    *(undefined8 *)(pdVar3 + 0x48) = local_f8[4];
    local_218 = pdVar3;
    rclcpp::Publisher<marvin_msgs::msg::JointcmdBody_<std::allocator<void>>,std::allocator<void>>::
    publish<marvin_msgs::msg::JointcmdBody_<std::allocator<void>>>(this_01,&local_218);
    if (local_218 != (default_delete<marvin_msgs::msg::JointcmdBody_<std::allocator<void>>> *)0x0) {
      std::default_delete<marvin_msgs::msg::JointcmdBody_<std::allocator<void>>>::operator()
                (local_218,extraout_x1);
    }
    this_00 = *(Publisher<marvin_msgs::msg::JointcmdHead_<std::allocator<void>>,std::allocator<void>>
                **)(this + 0x5b0);
    if (this_00[0x70] !=
        (Publisher<marvin_msgs::msg::JointcmdHead_<std::allocator<void>>,std::allocator<void>>)0x0)
    goto LAB_00196c70;
LAB_00196ee4:
    rclcpp::Publisher<marvin_msgs::msg::JointcmdHead_<std::allocator<void>>,std::allocator<void>>::
    do_inter_process_publish(this_00,(JointcmdHead_ *)&local_160);
    rclcpp::Time::~Time(auStack_178);
  }
  if (local_158 != &local_148) {
    operator_delete(local_158,CONCAT71(uStack_147,local_148) + 1);
  }
  if (local_118 != &local_108) {
    operator_delete(local_118,CONCAT71(uStack_107,local_108) + 1);
  }
  if (local_60 != &local_50) {
    operator_delete(local_60,CONCAT71(uStack_4f,local_50) + 1);
  }
  if (local_c0 != &local_b0) {
    operator_delete(local_c0,CONCAT71(uStack_af,local_b0) + 1);
  }
  if (local_190 != (undefined8 *)0x0) {
    operator_delete(local_190,local_180 - (long)local_190);
  }
  if (local_1b0 != (undefined8 *)0x0) {
    operator_delete(local_1b0,local_1a0 - (long)local_1b0);
  }
  if (local_1d0 != (undefined8 *)0x0) {
    operator_delete(local_1d0,local_1c0 - (long)local_1d0);
  }
  if (local_1f0 != (undefined8 *)0x0) {
    operator_delete(local_1f0,local_1e0 - (long)local_1f0);
  }
  if (local_210 != (undefined8 *)0x0) {
    operator_delete(local_210,local_200 - (long)local_210);
  }
LAB_00196da8:
  if (local_8 - ___stack_chk_guard == 0) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
}

