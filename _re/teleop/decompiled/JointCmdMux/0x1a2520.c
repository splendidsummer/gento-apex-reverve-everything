// JointCmdMuxNode::publish_snapshot

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* WARNING: Restarted to delay deadcode elimination for space: stack */
/* JointCmdMuxNode::publish_snapshot(JointCmdMuxNode::CommandSnapshot const&) */

void __thiscall JointCmdMuxNode::publish_snapshot(JointCmdMuxNode *this,CommandSnapshot *param_1)

{
  undefined1 auStack_178 [24];
  undefined8 local_160;
  undefined1 *local_158;
  long local_150;
  undefined1 local_148;
  undefined7 uStack_147;
  undefined8 local_138;
  undefined8 uStack_130;
  undefined8 local_128;
  undefined8 local_120;
  undefined1 *local_118;
  long local_110;
  undefined1 local_108;
  undefined7 uStack_107;
  undefined8 local_f8;
  undefined8 uStack_f0;
  undefined8 local_e8;
  undefined8 uStack_e0;
  undefined8 local_d8;
  undefined8 uStack_d0;
  undefined8 local_c8;
  undefined1 *local_c0;
  long local_b8;
  undefined1 local_b0;
  undefined7 uStack_af;
  undefined8 local_a0;
  undefined8 uStack_98;
  undefined8 uStack_90;
  undefined8 uStack_88;
  undefined8 local_80;
  undefined8 uStack_78;
  undefined8 local_70;
  undefined8 local_68;
  undefined1 *local_60;
  long local_58;
  undefined1 local_50;
  undefined7 uStack_4f;
  undefined8 local_40;
  undefined8 uStack_38;
  undefined8 uStack_30;
  undefined8 uStack_28;
  undefined8 local_20;
  undefined8 uStack_18;
  undefined8 local_10;
  long local_8;
  
  local_8 = ___stack_chk_guard;
  rclcpp::Node::now();
  local_b8 = 0;
  local_c8 = 0;
  local_b0 = 0;
  local_c0 = &local_b0;
  std::__cxx11::string::_M_replace((ulong)&local_c0,0,(char *)0x0,0x1c1a78);
  local_70 = 0;
  uStack_98 = 0;
  local_a0 = 0;
  uStack_88 = 0;
  uStack_90 = 0;
  uStack_78 = 0;
  local_80 = 0;
  local_c8 = rclcpp::Time::operator_cast_to_Time_(auStack_178);
  uStack_98 = *(undefined8 *)(param_1 + 8);
  local_a0 = *(undefined8 *)param_1;
  uStack_88 = *(undefined8 *)(param_1 + 0x18);
  uStack_90 = *(undefined8 *)(param_1 + 0x10);
  uStack_78 = *(undefined8 *)(param_1 + 0x28);
  local_80 = *(undefined8 *)(param_1 + 0x20);
  local_70 = *(undefined8 *)(param_1 + 0x30);
  local_68 = 0;
  local_58 = 0;
  local_50 = 0;
  local_60 = &local_50;
  std::__cxx11::string::_M_replace((ulong)&local_60,0,(char *)0x0,0x1c1a78);
  local_10 = 0;
  uStack_38 = 0;
  local_40 = 0;
  uStack_28 = 0;
  uStack_30 = 0;
  uStack_18 = 0;
  local_20 = 0;
  local_68 = rclcpp::Time::operator_cast_to_Time_(auStack_178);
  uStack_18 = *(undefined8 *)(param_1 + 0x60);
  local_20 = *(undefined8 *)(param_1 + 0x58);
  uStack_38 = *(undefined8 *)(param_1 + 0x40);
  local_40 = *(undefined8 *)(param_1 + 0x38);
  uStack_28 = *(undefined8 *)(param_1 + 0x50);
  uStack_30 = *(undefined8 *)(param_1 + 0x48);
  local_10 = *(undefined8 *)(param_1 + 0x68);
  local_120 = 0;
  local_110 = 0;
  local_108 = 0;
  local_118 = &local_108;
  std::__cxx11::string::_M_replace((ulong)&local_118,0,(char *)0x0,0x1c1a78);
  local_f8 = 0;
  uStack_f0 = 0;
  local_e8 = 0;
  uStack_e0 = 0;
  local_d8 = 0;
  uStack_d0 = 0;
  local_120 = rclcpp::Time::operator_cast_to_Time_(auStack_178);
  uStack_d0 = *(undefined8 *)(param_1 + 0x98);
  local_d8 = *(undefined8 *)(param_1 + 0x90);
  uStack_f0 = *(undefined8 *)(param_1 + 0x78);
  local_f8 = *(undefined8 *)(param_1 + 0x70);
  uStack_e0 = *(undefined8 *)(param_1 + 0x88);
  local_e8 = *(undefined8 *)(param_1 + 0x80);
  local_160 = 0;
  local_150 = 0;
  local_148 = 0;
  local_158 = &local_148;
  std::__cxx11::string::_M_replace((ulong)&local_158,0,(char *)0x0,0x1c1a78);
  local_138 = 0;
  uStack_130 = 0;
  local_128 = 0;
  local_160 = rclcpp::Time::operator_cast_to_Time_(auStack_178);
  local_138 = *(undefined8 *)(param_1 + 0xa0);
  uStack_130 = *(undefined8 *)(param_1 + 0xa8);
  local_128 = *(undefined8 *)(param_1 + 0xb0);
  if (this[0x998] == (JointCmdMuxNode)0x0) {
    *(undefined8 *)(this + 0x938) = local_c8;
    *(JointCmdMuxNode **)(this + 0x940) = this + 0x950;
    std::__cxx11::string::_M_construct<char*>((string *)(this + 0x940),local_c0,local_c0 + local_b8)
    ;
    *(undefined8 *)(this + 0x968) = uStack_98;
    *(undefined8 *)(this + 0x960) = local_a0;
    *(undefined8 *)(this + 0x978) = uStack_88;
    *(undefined8 *)(this + 0x970) = uStack_90;
    *(undefined8 *)(this + 0x988) = uStack_78;
    *(undefined8 *)(this + 0x980) = local_80;
    *(undefined8 *)(this + 0x990) = local_70;
    this[0x998] = (JointCmdMuxNode)0x1;
  }
  else {
    *(undefined8 *)(this + 0x938) = local_c8;
    std::__cxx11::string::_M_assign((string *)(this + 0x940));
    *(undefined8 *)(this + 0x990) = local_70;
    *(undefined8 *)(this + 0x968) = uStack_98;
    *(undefined8 *)(this + 0x960) = local_a0;
    *(undefined8 *)(this + 0x978) = uStack_88;
    *(undefined8 *)(this + 0x970) = uStack_90;
    *(undefined8 *)(this + 0x988) = uStack_78;
    *(undefined8 *)(this + 0x980) = local_80;
  }
  if (this[0xa00] == (JointCmdMuxNode)0x0) {
    *(undefined8 *)(this + 0x9a0) = local_68;
    *(JointCmdMuxNode **)(this + 0x9a8) = this + 0x9b8;
    std::__cxx11::string::_M_construct<char*>((string *)(this + 0x9a8),local_60,local_60 + local_58)
    ;
    *(undefined8 *)(this + 0x9d0) = uStack_38;
    *(undefined8 *)(this + 0x9c8) = local_40;
    *(undefined8 *)(this + 0x9e0) = uStack_28;
    *(undefined8 *)(this + 0x9d8) = uStack_30;
    *(undefined8 *)(this + 0x9f0) = uStack_18;
    *(undefined8 *)(this + 0x9e8) = local_20;
    *(undefined8 *)(this + 0x9f8) = local_10;
    this[0xa00] = (JointCmdMuxNode)0x1;
  }
  else {
    *(undefined8 *)(this + 0x9a0) = local_68;
    std::__cxx11::string::_M_assign((string *)(this + 0x9a8));
    *(undefined8 *)(this + 0x9f8) = local_10;
    *(undefined8 *)(this + 0x9d0) = uStack_38;
    *(undefined8 *)(this + 0x9c8) = local_40;
    *(undefined8 *)(this + 0x9e0) = uStack_28;
    *(undefined8 *)(this + 0x9d8) = uStack_30;
    *(undefined8 *)(this + 0x9f0) = uStack_18;
    *(undefined8 *)(this + 0x9e8) = local_20;
  }
  if (this[0xa60] == (JointCmdMuxNode)0x0) {
    *(undefined8 *)(this + 0xa08) = local_120;
    *(JointCmdMuxNode **)(this + 0xa10) = this + 0xa20;
    std::__cxx11::string::_M_construct<char*>
              ((string *)(this + 0xa10),local_118,local_118 + local_110);
    *(undefined8 *)(this + 0xa38) = uStack_f0;
    *(undefined8 *)(this + 0xa30) = local_f8;
    *(undefined8 *)(this + 0xa48) = uStack_e0;
    *(undefined8 *)(this + 0xa40) = local_e8;
    *(undefined8 *)(this + 0xa58) = uStack_d0;
    *(undefined8 *)(this + 0xa50) = local_d8;
    this[0xa60] = (JointCmdMuxNode)0x1;
  }
  else {
    *(undefined8 *)(this + 0xa08) = local_120;
    std::__cxx11::string::_M_assign((string *)(this + 0xa10));
    *(undefined8 *)(this + 0xa38) = uStack_f0;
    *(undefined8 *)(this + 0xa30) = local_f8;
    *(undefined8 *)(this + 0xa48) = uStack_e0;
    *(undefined8 *)(this + 0xa40) = local_e8;
    *(undefined8 *)(this + 0xa58) = uStack_d0;
    *(undefined8 *)(this + 0xa50) = local_d8;
  }
  if (this[0xaa8] == (JointCmdMuxNode)0x0) {
    *(undefined8 *)(this + 0xa68) = local_160;
    *(JointCmdMuxNode **)(this + 0xa70) = this + 0xa80;
    std::__cxx11::string::_M_construct<char*>
              ((string *)(this + 0xa70),local_158,local_158 + local_150);
    *(undefined8 *)(this + 0xa90) = local_138;
    *(undefined8 *)(this + 0xa98) = uStack_130;
    *(undefined8 *)(this + 0xaa0) = local_128;
    this[0xaa8] = (JointCmdMuxNode)0x1;
  }
  else {
    *(undefined8 *)(this + 0xa68) = local_160;
    std::__cxx11::string::_M_assign((string *)(this + 0xa70));
    *(undefined8 *)(this + 0xa90) = local_138;
    *(undefined8 *)(this + 0xa98) = uStack_130;
    *(undefined8 *)(this + 0xaa0) = local_128;
  }
  rclcpp::Publisher<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>>::
  publish<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>>
            (*(Publisher<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>>
               **)(this + 0xd28),(JointcmdArm_ *)&local_c8);
  rclcpp::Publisher<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>>::
  publish<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>>
            (*(Publisher<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>>
               **)(this + 0xd38),(JointcmdArm_ *)&local_68);
  rclcpp::Publisher<marvin_msgs::msg::JointcmdBody_<std::allocator<void>>,std::allocator<void>>::
  publish<marvin_msgs::msg::JointcmdBody_<std::allocator<void>>>
            (*(Publisher<marvin_msgs::msg::JointcmdBody_<std::allocator<void>>,std::allocator<void>>
               **)(this + 0xd48),(JointcmdBody_ *)&local_120);
  rclcpp::Publisher<marvin_msgs::msg::JointcmdHead_<std::allocator<void>>,std::allocator<void>>::
  publish<marvin_msgs::msg::JointcmdHead_<std::allocator<void>>>
            (*(Publisher<marvin_msgs::msg::JointcmdHead_<std::allocator<void>>,std::allocator<void>>
               **)(this + 0xd58),(JointcmdHead_ *)&local_160);
  this[0x916] = (JointCmdMuxNode)0x1;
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
  rclcpp::Time::~Time(auStack_178);
  if (local_8 - ___stack_chk_guard == 0) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
}

