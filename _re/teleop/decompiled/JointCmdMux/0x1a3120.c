// JointCmdMuxNode::update_transition_target_if_ready

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* JointCmdMuxNode::update_transition_target_if_ready() */

void __thiscall JointCmdMuxNode::update_transition_target_if_ready(JointCmdMuxNode *this)

{
  long lVar1;
  undefined8 local_248;
  undefined8 uStack_240;
  undefined8 uStack_238;
  undefined8 uStack_230;
  undefined8 local_228;
  undefined8 uStack_220;
  undefined8 uStack_218;
  undefined8 uStack_210;
  undefined8 local_208;
  undefined8 uStack_200;
  undefined8 uStack_1f8;
  undefined8 uStack_1f0;
  undefined8 local_1e8;
  undefined8 uStack_1e0;
  undefined8 uStack_1d8;
  undefined8 uStack_1d0;
  undefined8 local_1c8;
  undefined8 uStack_1c0;
  undefined8 uStack_1b8;
  undefined8 uStack_1b0;
  undefined8 local_1a8;
  undefined8 uStack_1a0;
  undefined8 local_198;
  undefined1 local_190;
  undefined8 local_188;
  undefined8 uStack_180;
  undefined8 uStack_178;
  undefined8 uStack_170;
  undefined8 local_168;
  undefined8 uStack_160;
  undefined8 local_158;
  undefined8 uStack_150;
  undefined8 local_148;
  undefined8 uStack_140;
  undefined8 uStack_138;
  undefined8 uStack_130;
  undefined8 local_128;
  undefined8 uStack_120;
  undefined8 local_118;
  undefined8 uStack_110;
  undefined8 local_108;
  undefined8 uStack_100;
  undefined8 local_f8;
  undefined8 uStack_f0;
  undefined8 local_e8;
  undefined8 uStack_e0;
  undefined8 uStack_d8;
  undefined8 local_d0;
  undefined8 local_c8;
  undefined8 uStack_c0;
  undefined8 uStack_b8;
  undefined8 uStack_b0;
  undefined8 local_a8;
  undefined8 uStack_a0;
  undefined8 local_98;
  undefined8 local_90;
  undefined8 uStack_88;
  undefined8 uStack_80;
  undefined8 uStack_78;
  undefined8 local_70;
  undefined8 uStack_68;
  undefined8 local_60;
  undefined8 local_58;
  undefined8 uStack_50;
  undefined8 local_48;
  undefined8 uStack_40;
  undefined8 local_38;
  undefined8 uStack_30;
  undefined8 local_28;
  undefined8 uStack_20;
  undefined8 local_18;
  undefined1 local_10;
  undefined7 uStack_f;
  long local_8;
  
  local_8 = ___stack_chk_guard;
  if ((((-1 < *(int *)(this + 0x918)) &&
       (lVar1 = *(long *)(this + 0x920) + (long)*(int *)(this + 0x918) * 0x178,
       *(char *)(lVar1 + 0x60) != '\0')) && (*(char *)(lVar1 + 200) != '\0')) &&
     ((*(char *)(lVar1 + 0x128) != '\0' && (*(char *)(lVar1 + 0x170) != '\0')))) {
    uStack_218 = *(undefined8 *)(lVar1 + 0x58);
    local_208 = *(undefined8 *)(lVar1 + 0x98);
    uStack_210 = *(undefined8 *)(lVar1 + 0x90);
    uStack_1f8 = *(undefined8 *)(lVar1 + 0xa8);
    uStack_200 = *(undefined8 *)(lVar1 + 0xa0);
    uStack_220 = *(undefined8 *)(lVar1 + 0x50);
    local_228 = *(undefined8 *)(lVar1 + 0x48);
    uStack_240 = *(undefined8 *)(lVar1 + 0x30);
    local_248 = *(undefined8 *)(lVar1 + 0x28);
    uStack_230 = *(undefined8 *)(lVar1 + 0x40);
    uStack_238 = *(undefined8 *)(lVar1 + 0x38);
    uStack_1d0 = *(undefined8 *)(lVar1 + 0x100);
    uStack_1d8 = *(undefined8 *)(lVar1 + 0xf8);
    uStack_1c0 = *(undefined8 *)(lVar1 + 0x110);
    local_1c8 = *(undefined8 *)(lVar1 + 0x108);
    uStack_1a0 = *(undefined8 *)(lVar1 + 0x160);
    local_1a8 = *(undefined8 *)(lVar1 + 0x158);
    local_1e8 = *(undefined8 *)(lVar1 + 0xb8);
    uStack_1f0 = *(undefined8 *)(lVar1 + 0xb0);
    uStack_1b0 = *(undefined8 *)(lVar1 + 0x120);
    uStack_1b8 = *(undefined8 *)(lVar1 + 0x118);
    local_198 = *(undefined8 *)(lVar1 + 0x168);
    uStack_1e0 = *(undefined8 *)(lVar1 + 0xc0);
    local_190 = 1;
    local_c8 = local_248;
    uStack_c0 = uStack_240;
    uStack_b8 = uStack_238;
    uStack_b0 = uStack_230;
    local_a8 = local_228;
    uStack_a0 = uStack_220;
    local_98 = uStack_218;
    local_90 = uStack_210;
    uStack_88 = local_208;
    uStack_80 = uStack_200;
    uStack_78 = uStack_1f8;
    local_70 = uStack_1f0;
    uStack_68 = local_1e8;
    local_60 = uStack_1e0;
    local_58 = uStack_1d8;
    uStack_50 = uStack_1d0;
    local_48 = local_1c8;
    uStack_40 = uStack_1c0;
    local_38 = uStack_1b8;
    uStack_30 = uStack_1b0;
    local_28 = local_1a8;
    uStack_20 = uStack_1a0;
    local_18 = local_198;
    if (this[0x915] == (JointCmdMuxNode)0x0) {
      if (this[0x914] != (JointCmdMuxNode)0x0) {
        this[0x914] = (JointCmdMuxNode)0x0;
        if (((this[0x998] == (JointCmdMuxNode)0x0) || (this[0xa00] == (JointCmdMuxNode)0x0)) ||
           ((this[0xa60] == (JointCmdMuxNode)0x0 || (this[0xaa8] == (JointCmdMuxNode)0x0)))) {
          uStack_180 = *(undefined8 *)(this + 0xab8);
          local_188 = *(undefined8 *)(this + 0xab0);
          uStack_170 = *(undefined8 *)(this + 0xac8);
          uStack_178 = *(undefined8 *)(this + 0xac0);
          uStack_160 = *(undefined8 *)(this + 0xad8);
          local_168 = *(undefined8 *)(this + 0xad0);
          uStack_150 = *(undefined8 *)(this + 0xae8);
          local_158 = *(undefined8 *)(this + 0xae0);
          uStack_140 = *(undefined8 *)(this + 0xaf8);
          local_148 = *(undefined8 *)(this + 0xaf0);
          uStack_130 = *(undefined8 *)(this + 0xb08);
          uStack_138 = *(undefined8 *)(this + 0xb00);
          uStack_120 = *(undefined8 *)(this + 0xb18);
          local_128 = *(undefined8 *)(this + 0xb10);
          uStack_110 = *(undefined8 *)(this + 0xb28);
          local_118 = *(undefined8 *)(this + 0xb20);
          uStack_100 = *(undefined8 *)(this + 0xb38);
          local_108 = *(undefined8 *)(this + 0xb30);
          uStack_f0 = *(undefined8 *)(this + 0xb48);
          local_f8 = *(undefined8 *)(this + 0xb40);
          uStack_e0 = *(undefined8 *)(this + 0xb58);
          local_e8 = *(undefined8 *)(this + 0xb50);
          local_d0 = *(undefined8 *)(this + 0xb68);
          uStack_d8 = *(undefined8 *)(this + 0xb60);
        }
        else {
          uStack_160 = *(undefined8 *)(this + 0x988);
          local_168 = *(undefined8 *)(this + 0x980);
          uStack_180 = *(undefined8 *)(this + 0x968);
          local_188 = *(undefined8 *)(this + 0x960);
          uStack_170 = *(undefined8 *)(this + 0x978);
          uStack_178 = *(undefined8 *)(this + 0x970);
          local_148 = *(undefined8 *)(this + 0x9d0);
          uStack_150 = *(undefined8 *)(this + 0x9c8);
          uStack_138 = *(undefined8 *)(this + 0x9e0);
          uStack_140 = *(undefined8 *)(this + 0x9d8);
          local_158 = *(undefined8 *)(this + 0x990);
          uStack_110 = *(undefined8 *)(this + 0xa38);
          local_118 = *(undefined8 *)(this + 0xa30);
          uStack_100 = *(undefined8 *)(this + 0xa48);
          local_108 = *(undefined8 *)(this + 0xa40);
          local_128 = *(undefined8 *)(this + 0x9f0);
          uStack_130 = *(undefined8 *)(this + 0x9e8);
          uStack_120 = *(undefined8 *)(this + 0x9f8);
          uStack_f0 = *(undefined8 *)(this + 0xa58);
          local_f8 = *(undefined8 *)(this + 0xa50);
          uStack_e0 = *(undefined8 *)(this + 0xa98);
          local_e8 = *(undefined8 *)(this + 0xa90);
          uStack_d8 = *(undefined8 *)(this + 0xaa0);
          local_10 = 1;
          local_d0 = CONCAT71(uStack_f,1);
          local_c8 = local_188;
          uStack_c0 = uStack_180;
          uStack_b8 = uStack_178;
          uStack_b0 = uStack_170;
          local_a8 = local_168;
          uStack_a0 = uStack_160;
          local_98 = local_158;
          local_90 = uStack_150;
          uStack_88 = local_148;
          uStack_80 = uStack_140;
          uStack_78 = uStack_138;
          local_70 = uStack_130;
          uStack_68 = local_128;
          local_60 = uStack_120;
          local_58 = local_118;
          uStack_50 = uStack_110;
          local_48 = local_108;
          uStack_40 = uStack_100;
          local_38 = local_f8;
          uStack_30 = uStack_f0;
          local_28 = local_e8;
          uStack_20 = uStack_e0;
          local_18 = uStack_d8;
        }
        if ((char)local_d0 == '\0') {
          if (this[0x912] != (JointCmdMuxNode)0x0) {
            this[0x914] = (JointCmdMuxNode)0x1;
            goto LAB_001a315c;
          }
        }
        else if (0.0 < *(double *)(this + 0x8f8)) {
          start_transition(this,(CommandSnapshot *)&local_188,(CommandSnapshot *)&local_248,
                           (string *)(this + 0xd08));
          goto LAB_001a315c;
        }
        publish_snapshot(this,(CommandSnapshot *)&local_248);
      }
    }
    else {
      *(undefined8 *)(this + 0xcd8) = local_198;
      *(undefined8 *)(this + 0xc30) = uStack_240;
      *(undefined8 *)(this + 0xc28) = local_248;
      *(undefined8 *)(this + 0xc40) = uStack_230;
      *(undefined8 *)(this + 0xc38) = uStack_238;
      *(undefined8 *)(this + 0xc50) = uStack_220;
      *(undefined8 *)(this + 0xc48) = local_228;
      *(undefined8 *)(this + 0xc60) = uStack_210;
      *(undefined8 *)(this + 0xc58) = uStack_218;
      *(undefined8 *)(this + 0xc70) = uStack_200;
      *(undefined8 *)(this + 0xc68) = local_208;
      *(undefined8 *)(this + 0xc80) = uStack_1f0;
      *(undefined8 *)(this + 0xc78) = uStack_1f8;
      *(undefined8 *)(this + 0xc90) = uStack_1e0;
      *(undefined8 *)(this + 0xc88) = local_1e8;
      *(undefined8 *)(this + 0xca0) = uStack_1d0;
      *(undefined8 *)(this + 0xc98) = uStack_1d8;
      *(undefined8 *)(this + 0xcb0) = uStack_1c0;
      *(undefined8 *)(this + 0xca8) = local_1c8;
      *(undefined8 *)(this + 0xcc0) = uStack_1b0;
      *(undefined8 *)(this + 0xcb8) = uStack_1b8;
      *(undefined8 *)(this + 0xcd0) = uStack_1a0;
      *(undefined8 *)(this + 0xcc8) = local_1a8;
    }
  }
LAB_001a315c:
  if (local_8 - ___stack_chk_guard == 0) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
}

