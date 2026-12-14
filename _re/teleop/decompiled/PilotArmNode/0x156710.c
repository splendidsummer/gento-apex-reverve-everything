// Pilot_arm_node::neck_robot_head_target

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* Pilot_arm_node::neck_robot_head_target() const */

void Pilot_arm_node::neck_robot_head_target(void)

{
  long lVar1;
  long in_x0;
  double *in_x8;
  double dVar2;
  double dVar3;
  double dVar4;
  double dVar5;
  double dVar6;
  double dVar7;
  double dVar8;
  double dVar9;
  double dVar10;
  double dVar11;
  double dVar12;
  double dVar13;
  double dVar14;
  double dVar15;
  double dVar16;
  double dVar17;
  double dVar18;
  double dVar19;
  double dVar20;
  double dVar21;
  double dVar22;
  double dVar23;
  double dVar24;
  double dVar25;
  double dVar26;
  
  lVar1 = ___stack_chk_guard;
  dVar12 = *(double *)(in_x0 + 0x3390);
  in_x8[1] = *(double *)(in_x0 + 0x3398);
  *in_x8 = dVar12;
  dVar12 = *(double *)(in_x0 + 0x33a0);
  in_x8[3] = *(double *)(in_x0 + 0x33a8);
  in_x8[2] = dVar12;
  dVar12 = *(double *)(in_x0 + 0x33b0);
  in_x8[5] = *(double *)(in_x0 + 0x33b8);
  in_x8[4] = dVar12;
  dVar12 = *(double *)(in_x0 + 0x33c0);
  in_x8[7] = *(double *)(in_x0 + 0x33c8);
  in_x8[6] = dVar12;
  in_x8[8] = *(double *)(in_x0 + 0x33d0);
  dVar12 = *(double *)(in_x0 + 0x33d8);
  in_x8[10] = *(double *)(in_x0 + 0x33e0);
  in_x8[9] = dVar12;
  in_x8[0xb] = *(double *)(in_x0 + 0x33e8);
  dVar3 = *(double *)(in_x0 + 0x3278);
  dVar2 = *(double *)(in_x0 + 0x3270);
  dVar4 = *(double *)(in_x0 + 0x32b0);
  dVar13 = *(double *)(in_x0 + 0x3300);
  dVar11 = *(double *)(in_x0 + 0x3298);
  dVar14 = *(double *)(in_x0 + 0x32d0);
  dVar17 = *(double *)(in_x0 + 0x32d8);
  dVar20 = *(double *)(in_x0 + 0x32e8);
  dVar10 = *(double *)(in_x0 + 0x3280);
  dVar18 = *(double *)(in_x0 + 0x32f0);
  dVar12 = *(double *)(in_x0 + 0x3308);
  dVar9 = *(double *)(in_x0 + 0x3290);
  dVar8 = *(double *)(in_x0 + 0x3288);
  dVar6 = dVar13 * dVar4 + dVar20 * dVar11 + dVar14 * dVar10;
  dVar16 = *(double *)(in_x0 + 0x32a8);
  dVar15 = *(double *)(in_x0 + 0x32a0);
  dVar7 = dVar4 * dVar12 + dVar11 * dVar18 + dVar17 * dVar10;
  dVar5 = dVar2 * dVar17 + dVar8 * dVar18 + dVar15 * dVar12;
  dVar17 = dVar3 * dVar17 + dVar9 * dVar18 + dVar16 * dVar12;
  dVar12 = dVar2 * dVar14 + dVar8 * dVar20 + dVar15 * dVar13;
  dVar13 = dVar3 * dVar14 + dVar9 * dVar20 + dVar16 * dVar13;
  dVar23 = *(double *)(in_x0 + 0x3310);
  dVar14 = *(double *)(in_x0 + 0x32f8);
  dVar18 = *(double *)(in_x0 + 0x32e0);
  dVar21 = *(double *)(in_x0 + 0x33a0);
  dVar19 = *(double *)(in_x0 + 0x33b8);
  dVar20 = *(double *)(in_x0 + 0x33d0);
  dVar25 = *(double *)(in_x0 + 0x3390);
  dVar26 = *(double *)(in_x0 + 0x3398);
  dVar4 = dVar4 * dVar23 + dVar14 * dVar11 + dVar18 * dVar10;
  dVar24 = *(double *)(in_x0 + 0x33a8);
  dVar11 = *(double *)(in_x0 + 0x33b0);
  dVar10 = *(double *)(in_x0 + 0x33c8);
  dVar22 = *(double *)(in_x0 + 0x33c0);
  dVar2 = dVar2 * dVar18 + dVar8 * dVar14 + dVar15 * dVar23;
  dVar3 = dVar3 * dVar18 + dVar9 * dVar14 + dVar16 * dVar23;
  in_x8[1] = dVar13 * dVar25 + dVar17 * dVar26 + dVar3 * dVar21;
  *in_x8 = dVar12 * dVar25 + dVar5 * dVar26 + dVar2 * dVar21;
  in_x8[3] = dVar12 * dVar24 + dVar5 * dVar11 + dVar2 * dVar19;
  in_x8[2] = dVar21 * dVar4 + dVar7 * dVar26 + dVar6 * dVar25;
  in_x8[5] = dVar4 * dVar19 + dVar11 * dVar7 + dVar24 * dVar6;
  in_x8[4] = dVar13 * dVar24 + dVar17 * dVar11 + dVar3 * dVar19;
  in_x8[7] = dVar13 * dVar22 + dVar17 * dVar10 + dVar3 * dVar20;
  in_x8[6] = dVar12 * dVar22 + dVar5 * dVar10 + dVar2 * dVar20;
  in_x8[8] = dVar4 * dVar20 + dVar10 * dVar7 + dVar22 * dVar6;
  if (lVar1 - ___stack_chk_guard == 0) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(in_x0,&__stack_chk_guard,0,lVar1 - ___stack_chk_guard);
}

