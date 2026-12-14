// JointCmdMuxNode::make_latest_joint_cmd_q_msg

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* JointCmdMuxNode::make_latest_joint_cmd_q_msg() */

void JointCmdMuxNode::make_latest_joint_cmd_q_msg(void)

{
  undefined8 uVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  long in_x0;
  ulong uVar5;
  void *pvVar6;
  int iVar7;
  size_t __n;
  undefined8 *puVar8;
  undefined8 *puVar9;
  void *pvVar10;
  undefined8 *in_x8;
  undefined8 *puVar11;
  size_t sVar12;
  undefined8 *puVar13;
  ulong uVar14;
  ulong uVar15;
  undefined8 uVar16;
  undefined8 local_b0;
  undefined8 local_a8 [3];
  undefined8 local_90;
  undefined1 *local_88;
  undefined8 local_80;
  undefined1 local_78;
  undefined7 uStack_77;
  undefined8 uStack_70;
  undefined8 local_68;
  undefined8 uStack_60;
  undefined8 local_58;
  void *pvStack_50;
  undefined8 *local_48;
  undefined8 *puStack_40;
  undefined8 local_38;
  undefined8 uStack_30;
  undefined8 local_28;
  undefined8 uStack_20;
  undefined8 local_18;
  undefined8 uStack_10;
  long local_8;
  
  local_8 = ___stack_chk_guard;
  if ((*(char *)(in_x0 + 0x998) == '\0') || (*(char *)(in_x0 + 0xa00) == '\0')) {
    *(undefined1 *)(in_x8 + 0x11) = 0;
    goto LAB_001acff8;
  }
  local_90 = 0;
  local_80 = 0;
  local_78 = 0;
  local_88 = &local_78;
  std::__cxx11::string::_M_replace((ulong)&local_88,0,(char *)0x0,0x1c1a78);
  uStack_30 = 0;
  local_38 = 0;
  uStack_20 = 0;
  local_28 = 0;
  uStack_60 = 0;
  local_68 = 0;
  uStack_10 = 0;
  local_18 = 0;
  pvStack_50 = (void *)0x0;
  local_58 = 0;
  puStack_40 = (undefined8 *)0x0;
  local_48 = (undefined8 *)0x0;
  rclcpp::Node::now();
  local_90 = rclcpp::Time::operator_cast_to_Time_(local_a8);
  rclcpp::Time::~Time(local_a8);
  iVar7 = *(int *)(in_x0 + 0x490);
  uVar5 = (ulong)(iVar7 + *(int *)(in_x0 + 0x494) + 0xe);
  if (0xfffffffffffffff < uVar5) {
                    /* WARNING: Subroutine does not return */
    std::__throw_length_error("vector::reserve");
  }
  uVar14 = (long)puStack_40 - (long)pvStack_50;
  if ((ulong)((long)uVar14 >> 3) < uVar5) {
    sVar12 = (long)local_48 - (long)pvStack_50;
    if (uVar5 == 0) {
      pvVar6 = (void *)0x0;
      __n = sVar12;
    }
    else {
      pvVar6 = operator_new(uVar5 * 8);
      uVar14 = (long)puStack_40 - (long)pvStack_50;
      __n = (long)local_48 - (long)pvStack_50;
    }
    pvVar10 = pvStack_50;
    if ((long)__n < 1) {
      if (pvStack_50 != (void *)0x0) goto LAB_001ad55c;
    }
    else {
      pvVar6 = memmove(pvVar6,pvStack_50,__n);
LAB_001ad55c:
      operator_delete(pvVar10,uVar14);
    }
    iVar7 = *(int *)(in_x0 + 0x490);
    local_48 = (undefined8 *)((long)pvVar6 + sVar12);
    puStack_40 = (undefined8 *)((long)pvVar6 + uVar5 * 8);
    pvStack_50 = pvVar6;
  }
  puVar8 = puStack_40;
  if (iVar7 != 0) {
    uVar5 = 0;
    do {
      while (local_b0 = 0, (uVar5 < 6 & *(byte *)(in_x0 + 0xa60)) != 0) {
        local_b0 = *(undefined8 *)(in_x0 + 0xa30 + uVar5 * 8);
        if (puVar8 != local_48) goto LAB_001ad164;
LAB_001ad1a8:
        std::vector<double,std::allocator<double>>::_M_realloc_insert<double_const&>
                  ((vector<double,std::allocator<double>> *)&pvStack_50,puVar8,&local_b0);
        uVar5 = uVar5 + 1;
        puVar8 = puStack_40;
        if ((long)iVar7 == uVar5) goto LAB_001ad1c8;
      }
      if (puVar8 == local_48) goto LAB_001ad1a8;
LAB_001ad164:
      uVar5 = uVar5 + 1;
      puVar11 = local_48 + 1;
      *local_48 = local_b0;
      local_48 = puVar11;
    } while ((long)iVar7 != uVar5);
  }
LAB_001ad1c8:
  uVar5 = (ulong)*(int *)(in_x0 + 0x494);
  if (uVar5 != 0) {
    local_a8[0] = 0;
    if (*(char *)(in_x0 + 0xaa8) != '\0') {
      local_a8[0] = *(undefined8 *)(in_x0 + 0xa90);
    }
    if (local_48 == puVar8) {
      std::vector<double,std::allocator<double>>::_M_realloc_insert<double_const&>
                ((vector<double,std::allocator<double>> *)&pvStack_50,local_48,local_a8);
      puVar8 = puStack_40;
    }
    else {
      *local_48 = local_a8[0];
      local_48 = local_48 + 1;
    }
    if (uVar5 != 1) {
      local_a8[0] = 0;
      if (*(char *)(in_x0 + 0xaa8) != '\0') {
        local_a8[0] = *(undefined8 *)(in_x0 + 0xa98);
      }
      if (local_48 == puVar8) {
        std::vector<double,std::allocator<double>>::_M_realloc_insert<double_const&>
                  ((vector<double,std::allocator<double>> *)&pvStack_50,local_48,local_a8);
        puVar8 = puStack_40;
      }
      else {
        *local_48 = local_a8[0];
        local_48 = local_48 + 1;
      }
      if (uVar5 != 2) {
        local_a8[0] = 0;
        if (*(char *)(in_x0 + 0xaa8) != '\0') {
          local_a8[0] = *(undefined8 *)(in_x0 + 0xaa0);
        }
        if (local_48 == puVar8) {
          std::vector<double,std::allocator<double>>::_M_realloc_insert<double_const&>
                    ((vector<double,std::allocator<double>> *)&pvStack_50,local_48,local_a8);
          puVar8 = puStack_40;
        }
        else {
          *local_48 = local_a8[0];
          local_48 = local_48 + 1;
        }
        if (uVar5 != 3) {
          local_a8[0] = 0;
          if (local_48 == puVar8) {
            std::vector<double,std::allocator<double>>::_M_realloc_insert<double_const&>
                      ((vector<double,std::allocator<double>> *)&pvStack_50,local_48,local_a8);
            puVar8 = puStack_40;
          }
          else {
            *local_48 = 0;
            local_48 = local_48 + 1;
          }
          if (uVar5 != 4) {
            uVar14 = 4;
            do {
              local_a8[0] = 0;
              if (puVar8 == local_48) {
                std::vector<double,std::allocator<double>>::_M_realloc_insert<double_const&>
                          ((vector<double,std::allocator<double>> *)&pvStack_50,puVar8,local_a8);
                puVar8 = puStack_40;
              }
              else {
                *local_48 = 0;
                local_48 = local_48 + 1;
              }
              uVar14 = uVar14 + 1;
            } while (uVar14 < uVar5);
          }
        }
      }
    }
  }
  puVar11 = (undefined8 *)(in_x0 + 0x960);
  pvVar6 = pvStack_50;
  do {
    while( true ) {
      uVar16 = 0;
      if (*(char *)(in_x0 + 0x998) != '\0') {
        uVar16 = *puVar11;
      }
      if (local_48 != puVar8) break;
      sVar12 = (long)local_48 - (long)pvVar6;
      uVar5 = (long)sVar12 >> 3;
      if (uVar5 == 0xfffffffffffffff) {
                    /* WARNING: Subroutine does not return */
        std::__throw_length_error("vector::_M_realloc_insert");
      }
      uVar14 = uVar5;
      if (uVar5 == 0) {
        uVar14 = 1;
      }
      uVar15 = uVar5 + uVar14;
      if (CARRY8(uVar5,uVar14)) {
        uVar15 = 0x7ffffffffffffff8;
LAB_001ad604:
        pvVar10 = operator_new(uVar15);
        puVar8 = (undefined8 *)((long)pvVar10 + uVar15);
        puVar9 = puStack_40;
      }
      else {
        if (uVar15 != 0) {
          if (0xfffffffffffffff < uVar15) {
            uVar15 = 0xfffffffffffffff;
          }
          uVar15 = uVar15 << 3;
          goto LAB_001ad604;
        }
        pvVar10 = (void *)0x0;
        puVar9 = puVar8;
        puVar8 = (undefined8 *)0x0;
      }
      *(undefined8 *)((long)pvVar10 + sVar12) = uVar16;
      puVar13 = (undefined8 *)((long)pvVar10 + sVar12 + 8);
      if ((long)sVar12 < 1) {
        if (pvVar6 != (void *)0x0) goto LAB_001ad4d0;
      }
      else {
        pvVar10 = memmove(pvVar10,pvVar6,sVar12);
LAB_001ad4d0:
        operator_delete(pvVar6,(long)puVar9 - (long)pvVar6);
      }
      puVar11 = puVar11 + 1;
      pvVar6 = pvVar10;
      pvStack_50 = pvVar10;
      local_48 = puVar13;
      puStack_40 = puVar8;
      if ((undefined8 *)(in_x0 + 0x998) == puVar11) goto LAB_001ad338;
    }
    puVar11 = puVar11 + 1;
    puVar13 = local_48 + 1;
    *local_48 = uVar16;
    local_48 = puVar13;
  } while ((undefined8 *)(in_x0 + 0x998) != puVar11);
LAB_001ad338:
  puVar11 = (undefined8 *)(in_x0 + 0x9c8);
  local_48 = puVar13;
  do {
    while( true ) {
      uVar16 = 0;
      if (*(char *)(in_x0 + 0xa00) != '\0') {
        uVar16 = *puVar11;
      }
      if (local_48 != puVar8) break;
      sVar12 = (long)local_48 - (long)pvVar6;
      uVar5 = (long)sVar12 >> 3;
      if (uVar5 == 0xfffffffffffffff) {
                    /* WARNING: Subroutine does not return */
        std::__throw_length_error("vector::_M_realloc_insert");
      }
      uVar14 = uVar5;
      if (uVar5 == 0) {
        uVar14 = 1;
      }
      uVar15 = uVar5 + uVar14;
      if (CARRY8(uVar5,uVar14)) {
        uVar15 = 0x7ffffffffffffff8;
LAB_001ad628:
        pvVar10 = operator_new(uVar15);
        puVar8 = (undefined8 *)((long)pvVar10 + uVar15);
        puVar9 = puStack_40;
      }
      else {
        if (uVar15 != 0) {
          if (0xfffffffffffffff < uVar15) {
            uVar15 = 0xfffffffffffffff;
          }
          uVar15 = uVar15 << 3;
          goto LAB_001ad628;
        }
        pvVar10 = (void *)0x0;
        puVar9 = puVar8;
        puVar8 = (undefined8 *)0x0;
      }
      *(undefined8 *)((long)pvVar10 + sVar12) = uVar16;
      puVar13 = (undefined8 *)((long)pvVar10 + sVar12 + 8);
      if ((long)sVar12 < 1) {
        if (pvVar6 != (void *)0x0) goto LAB_001ad504;
      }
      else {
        pvVar10 = memmove(pvVar10,pvVar6,sVar12);
LAB_001ad504:
        operator_delete(pvVar6,(long)puVar9 - (long)pvVar6);
      }
      puVar11 = puVar11 + 1;
      pvVar6 = pvVar10;
      pvStack_50 = pvVar10;
      local_48 = puVar13;
      puStack_40 = puVar8;
      if ((undefined8 *)(in_x0 + 0xa00) == puVar11) goto LAB_001ad3d8;
    }
    puVar11 = puVar11 + 1;
    puVar13 = local_48 + 1;
    *local_48 = uVar16;
    local_48 = puVar13;
  } while ((undefined8 *)(in_x0 + 0xa00) != puVar11);
LAB_001ad3d8:
  uVar4 = uStack_10;
  uVar3 = local_18;
  uVar2 = uStack_20;
  uVar1 = local_28;
  uVar16 = uStack_30;
  *in_x8 = local_90;
  in_x8[1] = in_x8 + 3;
  if (local_88 == &local_78) {
    in_x8[3] = CONCAT71(uStack_77,local_78);
    in_x8[4] = uStack_70;
  }
  else {
    in_x8[1] = local_88;
    in_x8[3] = CONCAT71(uStack_77,local_78);
  }
  in_x8[2] = local_80;
  in_x8[5] = local_68;
  in_x8[6] = uStack_60;
  in_x8[7] = local_58;
  in_x8[0xb] = local_38;
  uStack_30 = 0;
  local_38 = 0;
  in_x8[0xc] = uVar16;
  in_x8[10] = puVar8;
  uStack_20 = 0;
  local_28 = 0;
  in_x8[0xe] = uVar2;
  in_x8[8] = pvVar6;
  in_x8[9] = puVar13;
  in_x8[0xd] = uVar1;
  uStack_10 = 0;
  local_18 = 0;
  in_x8[0xf] = uVar3;
  local_80 = 0;
  local_78 = 0;
  uStack_60 = 0;
  local_68 = 0;
  pvStack_50 = (void *)0x0;
  local_58 = 0;
  puStack_40 = (undefined8 *)0x0;
  local_48 = (undefined8 *)0x0;
  in_x8[0x10] = uVar4;
  *(undefined1 *)(in_x8 + 0x11) = 1;
  local_88 = &local_78;
  sensor_msgs::msg::JointState_<std::allocator<void>>::~JointState_
            ((JointState_<std::allocator<void>> *)&local_90);
LAB_001acff8:
  if (local_8 - ___stack_chk_guard != 0) {
                    /* WARNING: Subroutine does not return */
    __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
  }
  return;
}

