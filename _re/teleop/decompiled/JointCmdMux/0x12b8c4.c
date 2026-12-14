// JointCmdMuxNode::set_motion_ready

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* JointCmdMuxNode::set_motion_ready(bool) [clone .part.0] */

void JointCmdMuxNode::set_motion_ready(bool param_1)

{
  ulong *puVar1;
  ulong *puVar2;
  ulong uVar3;
  ulong *puVar4;
  long lVar5;
  ulong *puVar6;
  ulong *puVar7;
  long lVar8;
  SourceState aSStack_180 [8];
  long *local_178;
  long local_168 [9];
  char local_120;
  ulong local_118;
  ulong *local_110;
  size_t local_108;
  ulong local_100;
  ulong uStack_f8;
  ulong local_f0;
  ulong uStack_e8;
  ulong uStack_e0;
  ulong uStack_d8;
  ulong local_d0;
  ulong uStack_c8;
  ulong local_c0;
  char local_b8;
  ulong local_b0;
  ulong *local_a8;
  size_t local_a0;
  ulong local_98;
  ulong uStack_90;
  ulong local_88;
  ulong uStack_80;
  ulong uStack_78;
  ulong uStack_70;
  ulong local_68;
  ulong uStack_60;
  char local_58;
  ulong local_50;
  ulong *local_48;
  ulong local_40;
  ulong local_38;
  ulong uStack_30;
  ulong local_28;
  ulong uStack_20;
  ulong local_18;
  char local_10;
  long local_8;
  
  uVar3 = (ulong)param_1;
  local_8 = ___stack_chk_guard;
  *(undefined1 *)(uVar3 + 0x88a) = 1;
  *(undefined1 *)(uVar3 + 0x913) = 1;
  *(undefined2 *)(uVar3 + 0x914) = 0;
  memset(aSStack_180,0,0x178);
  if (*(char *)(uVar3 + 0x998) == '\0') {
LAB_0012bcb8:
    if (*(char *)(uVar3 + 0xa00) == '\0') goto LAB_0012b990;
LAB_0012bcc4:
    *(undefined1 *)(uVar3 + 0xa00) = 0;
    if (*(void **)(uVar3 + 0x9a8) == (void *)(uVar3 + 0x9b8)) goto LAB_0012b990;
    operator_delete(*(void **)(uVar3 + 0x9a8),*(long *)(uVar3 + 0x9b8) + 1);
    if (*(char *)(uVar3 + 0xa60) != '\0') goto LAB_0012b9a0;
LAB_0012bcf8:
    if (local_58 == '\0') goto LAB_0012b9c8;
    *(ulong *)(uVar3 + 0xa08) = local_b0;
    *(ulong *)(uVar3 + 0xa10) = uVar3 + 0xa20;
    if (local_a8 == &local_98) {
      *(ulong *)(uVar3 + 0xa20) = local_98;
      *(ulong *)(uVar3 + 0xa28) = uStack_90;
    }
    else {
      *(ulong **)(uVar3 + 0xa10) = local_a8;
      *(ulong *)(uVar3 + 0xa20) = local_98;
    }
    *(size_t *)(uVar3 + 0xa18) = local_a0;
    local_a0 = 0;
    *(ulong *)(uVar3 + 0xa38) = uStack_80;
    *(ulong *)(uVar3 + 0xa30) = local_88;
    *(ulong *)(uVar3 + 0xa48) = uStack_70;
    *(ulong *)(uVar3 + 0xa40) = uStack_78;
    *(ulong *)(uVar3 + 0xa58) = uStack_60;
    *(ulong *)(uVar3 + 0xa50) = local_68;
    *(undefined1 *)(uVar3 + 0xa60) = 1;
    local_98 = local_98 & 0xffffffffffffff00;
    local_a8 = &local_98;
    if (*(char *)(uVar3 + 0xaa8) == '\0') goto LAB_0012bd68;
LAB_0012b9d8:
    if (local_10 == '\0') {
      *(undefined1 *)(uVar3 + 0xaa8) = 0;
      if (*(void **)(uVar3 + 0xa70) != (void *)(uVar3 + 0xa80)) {
        operator_delete(*(void **)(uVar3 + 0xa70),*(long *)(uVar3 + 0xa80) + 1);
      }
    }
    else {
      *(ulong *)(uVar3 + 0xa68) = local_50;
      std::__cxx11::string::operator=((string *)(uVar3 + 0xa70),(string *)&local_48);
      *(ulong *)(uVar3 + 0xa90) = local_28;
      *(ulong *)(uVar3 + 0xa98) = uStack_20;
      *(ulong *)(uVar3 + 0xaa0) = local_18;
    }
LAB_0012ba00:
    SourceState::~SourceState(aSStack_180);
    lVar5 = *(long *)(uVar3 + 0x920);
    *(undefined1 *)(uVar3 + 0x916) = 0;
    lVar8 = *(long *)(uVar3 + 0x928);
    if (lVar5 == lVar8) goto LAB_0012bde8;
  }
  else {
    *(undefined1 *)(uVar3 + 0x998) = 0;
    if (*(void **)(uVar3 + 0x940) == (void *)(uVar3 + 0x950)) goto LAB_0012bcb8;
    operator_delete(*(void **)(uVar3 + 0x940),*(long *)(uVar3 + 0x950) + 1);
    if (*(char *)(uVar3 + 0xa00) != '\0') {
      if (local_b8 != '\0') {
        *(ulong *)(uVar3 + 0x9a0) = local_118;
        std::__cxx11::string::operator=((string *)(uVar3 + 0x9a8),(string *)&local_110);
        *(ulong *)(uVar3 + 0x9f8) = local_c0;
        *(ulong *)(uVar3 + 0x9d0) = uStack_e8;
        *(ulong *)(uVar3 + 0x9c8) = local_f0;
        *(ulong *)(uVar3 + 0x9e0) = uStack_d8;
        *(ulong *)(uVar3 + 0x9d8) = uStack_e0;
        *(ulong *)(uVar3 + 0x9f0) = uStack_c8;
        *(ulong *)(uVar3 + 0x9e8) = local_d0;
        goto LAB_0012b990;
      }
      goto LAB_0012bcc4;
    }
    if (local_b8 != '\0') {
      *(ulong *)(uVar3 + 0x9a0) = local_118;
      *(ulong *)(uVar3 + 0x9a8) = uVar3 + 0x9b8;
      if (local_110 == &local_100) {
        *(ulong *)(uVar3 + 0x9b8) = local_100;
        *(ulong *)(uVar3 + 0x9c0) = uStack_f8;
      }
      else {
        *(ulong **)(uVar3 + 0x9a8) = local_110;
        *(ulong *)(uVar3 + 0x9b8) = local_100;
      }
      *(size_t *)(uVar3 + 0x9b0) = local_108;
      *(ulong *)(uVar3 + 0x9d0) = uStack_e8;
      *(ulong *)(uVar3 + 0x9c8) = local_f0;
      *(ulong *)(uVar3 + 0x9e0) = uStack_d8;
      *(ulong *)(uVar3 + 0x9d8) = uStack_e0;
      *(ulong *)(uVar3 + 0x9f0) = uStack_c8;
      *(ulong *)(uVar3 + 0x9e8) = local_d0;
      *(ulong *)(uVar3 + 0x9f8) = local_c0;
      *(undefined1 *)(uVar3 + 0xa00) = 1;
      local_108 = 0;
      local_100 = local_100 & 0xffffffffffffff00;
      local_110 = &local_100;
    }
LAB_0012b990:
    if (*(char *)(uVar3 + 0xa60) == '\0') goto LAB_0012bcf8;
LAB_0012b9a0:
    if (local_58 == '\0') {
      *(undefined1 *)(uVar3 + 0xa60) = 0;
      if (*(void **)(uVar3 + 0xa10) != (void *)(uVar3 + 0xa20)) {
        operator_delete(*(void **)(uVar3 + 0xa10),*(long *)(uVar3 + 0xa20) + 1);
      }
    }
    else {
      *(ulong *)(uVar3 + 0xa08) = local_b0;
      std::__cxx11::string::operator=((string *)(uVar3 + 0xa10),(string *)&local_a8);
      *(ulong *)(uVar3 + 0xa38) = uStack_80;
      *(ulong *)(uVar3 + 0xa30) = local_88;
      *(ulong *)(uVar3 + 0xa48) = uStack_70;
      *(ulong *)(uVar3 + 0xa40) = uStack_78;
      *(ulong *)(uVar3 + 0xa58) = uStack_60;
      *(ulong *)(uVar3 + 0xa50) = local_68;
    }
LAB_0012b9c8:
    if (*(char *)(uVar3 + 0xaa8) != '\0') goto LAB_0012b9d8;
LAB_0012bd68:
    if (local_10 == '\0') goto LAB_0012ba00;
    *(ulong *)(uVar3 + 0xa68) = local_50;
    *(ulong *)(uVar3 + 0xa70) = uVar3 + 0xa80;
    if (local_48 == &local_38) {
      *(ulong *)(uVar3 + 0xa80) = local_38;
      *(ulong *)(uVar3 + 0xa88) = uStack_30;
    }
    else {
      *(ulong **)(uVar3 + 0xa70) = local_48;
      *(ulong *)(uVar3 + 0xa80) = local_38;
    }
    *(ulong *)(uVar3 + 0xa78) = local_40;
    *(ulong *)(uVar3 + 0xa90) = local_28;
    *(ulong *)(uVar3 + 0xa98) = uStack_20;
    *(ulong *)(uVar3 + 0xaa0) = local_18;
    *(undefined1 *)(uVar3 + 0xaa8) = 1;
    local_40 = 0;
    local_38 = local_38 & 0xffffffffffffff00;
    local_48 = &local_38;
    SourceState::~SourceState(aSStack_180);
    lVar5 = *(long *)(uVar3 + 0x920);
    *(undefined1 *)(uVar3 + 0x916) = 0;
    lVar8 = *(long *)(uVar3 + 0x928);
    if (lVar5 == lVar8) goto LAB_0012bde8;
  }
  puVar4 = (ulong *)(lVar5 + 0xe8);
  puVar7 = (ulong *)(lVar5 + 0x80);
  puVar6 = (ulong *)(lVar5 + 0x148);
  do {
    memset(aSStack_180,0,0x178);
    if ((char)puVar4[-0x11] == '\0') {
      if ((char)puVar4[-4] != '\0') {
        puVar1 = (ulong *)puVar4[-0xf];
LAB_0012be24:
        *(undefined1 *)(puVar4 + -4) = 0;
        if (puVar1 != puVar7) {
          operator_delete(puVar1,puVar4[-0xd] + 1);
        }
      }
    }
    else {
      *(undefined1 *)(puVar4 + -0x11) = 0;
      if ((void *)puVar4[-0x1c] != (void *)(lVar5 + 0x18)) {
        operator_delete((void *)puVar4[-0x1c],puVar4[-0x1a] + 1);
      }
      if ((char)puVar4[-4] == '\0') {
        if (local_b8 != '\0') {
          puVar4[-0x10] = local_118;
          puVar4[-0xf] = (ulong)puVar7;
          if (local_110 == &local_100) {
            puVar4[-0xd] = local_100;
            puVar4[-0xc] = uStack_f8;
          }
          else {
            puVar4[-0xf] = (ulong)local_110;
            puVar4[-0xd] = local_100;
          }
          puVar4[-0xe] = local_108;
          local_108 = 0;
          local_100 = local_100 & 0xffffffffffffff00;
          puVar4[-10] = uStack_e8;
          puVar4[-0xb] = local_f0;
          puVar4[-8] = uStack_d8;
          puVar4[-9] = uStack_e0;
          puVar4[-6] = uStack_c8;
          puVar4[-7] = local_d0;
          puVar4[-5] = local_c0;
          *(undefined1 *)(puVar4 + -4) = 1;
          local_110 = &local_100;
        }
      }
      else {
        puVar1 = (ulong *)puVar4[-0xf];
        if (local_b8 == '\0') goto LAB_0012be24;
        puVar4[-0x10] = local_118;
        if (local_110 == &local_100) {
          puVar2 = &local_100;
          uVar3 = local_100;
          if (&local_110 != (ulong **)(lVar5 + 0x70)) {
            if (local_108 != 0) {
              if (local_108 == 1) {
                *(undefined1 *)puVar1 = (undefined1)local_100;
                puVar1 = (ulong *)puVar4[-0xf];
              }
              else {
                memcpy(puVar1,&local_100,local_108);
                puVar1 = (ulong *)puVar4[-0xf];
              }
            }
            puVar4[-0xe] = local_108;
            *(undefined1 *)((long)puVar1 + local_108) = 0;
            puVar2 = local_110;
            uVar3 = local_100;
          }
        }
        else {
          puVar4[-0xf] = (ulong)local_110;
          puVar4[-0xe] = local_108;
          if (puVar1 == puVar7) {
            puVar4[-0xd] = local_100;
          }
          else {
            uVar3 = puVar4[-0xd];
            puVar4[-0xd] = local_100;
            puVar2 = puVar1;
            local_110 = puVar1;
            if (puVar1 != (ulong *)0x0) goto LAB_0012bbd0;
          }
          puVar2 = &local_100;
          local_110 = &local_100;
          uVar3 = local_100;
        }
LAB_0012bbd0:
        local_100 = uVar3;
        local_108 = 0;
        *(undefined1 *)puVar2 = 0;
        puVar4[-10] = uStack_e8;
        puVar4[-0xb] = local_f0;
        puVar4[-8] = uStack_d8;
        puVar4[-9] = uStack_e0;
        puVar4[-6] = uStack_c8;
        puVar4[-7] = local_d0;
        puVar4[-5] = local_c0;
      }
    }
    if ((char)puVar4[8] == '\0') {
      if (local_58 == '\0') goto LAB_0012ba68;
      puVar4[-3] = local_b0;
      puVar4[-2] = (ulong)puVar4;
      if (local_a8 == &local_98) {
        *puVar4 = local_98;
        puVar4[1] = uStack_90;
      }
      else {
        puVar4[-2] = (ulong)local_a8;
        *puVar4 = local_98;
      }
      puVar4[-1] = local_a0;
      local_a0 = 0;
      local_98 = local_98 & 0xffffffffffffff00;
      puVar4[3] = uStack_80;
      puVar4[2] = local_88;
      puVar4[5] = uStack_70;
      puVar4[4] = uStack_78;
      puVar4[7] = uStack_60;
      puVar4[6] = local_68;
      *(undefined1 *)(puVar4 + 8) = 1;
      local_a8 = &local_98;
      if ((char)puVar4[0x11] != '\0') goto LAB_0012ba74;
LAB_0012bc64:
      if (local_10 != '\0') {
        puVar4[9] = local_50;
        puVar4[10] = (ulong)puVar6;
        if (local_48 == &local_38) {
          puVar4[0xc] = local_38;
          puVar4[0xd] = uStack_30;
        }
        else {
          puVar4[10] = (ulong)local_48;
          puVar4[0xc] = local_38;
        }
        puVar4[0xb] = local_40;
        local_38 = local_38 & 0xffffffffffffff00;
        local_40 = 0;
        puVar4[0xe] = local_28;
        puVar4[0xf] = uStack_20;
        puVar4[0x10] = local_18;
        *(undefined1 *)(puVar4 + 0x11) = 1;
        local_48 = &local_38;
        goto LAB_0012ba98;
      }
    }
    else {
      puVar1 = (ulong *)puVar4[-2];
      if (local_58 == '\0') {
        *(undefined1 *)(puVar4 + 8) = 0;
        if (puVar1 != puVar4) {
          operator_delete(puVar1,*puVar4 + 1);
        }
      }
      else {
        puVar4[-3] = local_b0;
        if (local_a8 == &local_98) {
          uVar3 = local_98;
          if (&local_a8 != (ulong **)(lVar5 + 0xd8)) {
            if (local_a0 != 0) {
              if (local_a0 == 1) {
                *(undefined1 *)puVar1 = (undefined1)local_98;
                puVar1 = (ulong *)puVar4[-2];
              }
              else {
                memcpy(puVar1,local_a8,local_a0);
                puVar1 = (ulong *)puVar4[-2];
              }
            }
            puVar4[-1] = local_a0;
            *(undefined1 *)((long)puVar1 + local_a0) = 0;
            uVar3 = local_98;
          }
        }
        else {
          puVar4[-2] = (ulong)local_a8;
          puVar4[-1] = local_a0;
          if (puVar1 == puVar4) {
            *puVar4 = local_98;
          }
          else {
            uVar3 = *puVar4;
            *puVar4 = local_98;
            local_a8 = puVar1;
            if (puVar1 != (ulong *)0x0) goto LAB_0012bed4;
          }
          local_a8 = &local_98;
          uVar3 = local_98;
        }
LAB_0012bed4:
        local_98 = uVar3;
        local_a0 = 0;
        *(undefined1 *)local_a8 = 0;
        puVar4[3] = uStack_80;
        puVar4[2] = local_88;
        puVar4[5] = uStack_70;
        puVar4[4] = uStack_78;
        puVar4[7] = uStack_60;
        puVar4[6] = local_68;
      }
LAB_0012ba68:
      if ((char)puVar4[0x11] == '\0') goto LAB_0012bc64;
LAB_0012ba74:
      puVar1 = (ulong *)puVar4[10];
      if (local_10 == '\0') {
        *(undefined1 *)(puVar4 + 0x11) = 0;
        if (puVar1 != puVar6) {
          operator_delete(puVar1,puVar4[0xc] + 1);
        }
      }
      else {
        puVar4[9] = local_50;
        if (local_48 == &local_38) {
          uVar3 = local_38;
          if (&local_48 != (ulong **)(lVar5 + 0x138)) {
            if (local_40 != 0) {
              if (local_40 == 1) {
                *(undefined1 *)puVar1 = (undefined1)local_38;
                puVar1 = (ulong *)puVar4[10];
              }
              else {
                memcpy(puVar1,local_48,local_40);
                puVar1 = (ulong *)puVar4[10];
              }
            }
            puVar4[0xb] = local_40;
            *(undefined1 *)((long)puVar1 + local_40) = 0;
            uVar3 = local_38;
          }
        }
        else {
          puVar4[10] = (ulong)local_48;
          puVar4[0xb] = local_40;
          if (puVar1 == puVar6) {
            puVar4[0xc] = local_38;
          }
          else {
            uVar3 = puVar4[0xc];
            puVar4[0xc] = local_38;
            local_48 = puVar1;
            if (puVar1 != (ulong *)0x0) goto LAB_0012bf34;
          }
          local_48 = &local_38;
          uVar3 = local_38;
        }
LAB_0012bf34:
        local_38 = uVar3;
        local_40 = 0;
        *(undefined1 *)local_48 = 0;
        puVar4[0xe] = local_28;
        puVar4[0xf] = uStack_20;
        puVar4[0x10] = local_18;
      }
LAB_0012ba98:
      if ((local_10 != '\0') && (local_10 = '\0', local_48 != &local_38)) {
        operator_delete(local_48,local_38 + 1);
      }
    }
    if ((local_58 != '\0') && (local_58 = '\0', local_a8 != &local_98)) {
      operator_delete(local_a8,local_98 + 1);
    }
    if ((local_b8 != '\0') && (local_b8 = '\0', local_110 != &local_100)) {
      operator_delete(local_110,local_100 + 1);
    }
    if ((local_120 != '\0') && (local_120 = '\0', local_178 != local_168)) {
      operator_delete(local_178,local_168[0] + 1);
    }
    lVar5 = lVar5 + 0x178;
    puVar4 = puVar4 + 0x2f;
    puVar7 = puVar7 + 0x2f;
    puVar6 = puVar6 + 0x2f;
  } while (lVar8 != lVar5);
LAB_0012bde8:
  if (local_8 - ___stack_chk_guard != 0) {
                    /* WARNING: Subroutine does not return */
    __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
  }
  return;
}

