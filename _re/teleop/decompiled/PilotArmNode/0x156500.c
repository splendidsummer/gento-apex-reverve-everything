// Pilot_arm_node::neck_torso_target

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* Pilot_arm_node::neck_torso_target() const */

void Pilot_arm_node::neck_torso_target(void)

{
  long lVar1;
  long in_x0;
  undefined8 uVar2;
  long lVar3;
  SE3Tpl<double,0> *in_x8;
  double *extraout_x8;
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
  double dVar27;
  
  lVar1 = ___stack_chk_guard;
  lVar3 = 0x3408;
  dVar6 = (*(double *)(in_x0 + 13000) - *(double *)(in_x0 + 0x3328)) * DAT_0021c7b0;
  dVar4 = (*(double *)(in_x0 + 0x32b8) - *(double *)(in_x0 + 0x3318)) * _kNeckHeadTranslationScale;
  dVar5 = (*(double *)(in_x0 + 0x32c0) - *(double *)(in_x0 + 0x3320)) * dRam000000000021c7a8;
  uVar2 = pinocchio::SE3Tpl<double,0>::operator=(in_x8,(SE3Tpl *)(in_x0 + 0x3330));
  dVar8 = *(double *)(in_x0 + 0x3378);
  extraout_x8[10] = *(double *)(in_x0 + 0x3380) + dVar5;
  extraout_x8[9] = dVar8 + dVar4;
  extraout_x8[0xb] = *(double *)(in_x0 + 0x3388) + dVar6;
  dVar8 = *(double *)(in_x0 + 0x3430);
  dVar17 = *(double *)(in_x0 + 0x3478);
  dVar23 = *(double *)(in_x0 + 0x33f8);
  dVar21 = *(double *)(in_x0 + 0x33f0);
  dVar11 = *(double *)(in_x0 + 0x3418);
  dVar24 = *(double *)(in_x0 + 0x3460);
  dVar22 = *(double *)(in_x0 + 0x3470);
  dVar26 = *(double *)(in_x0 + 0x3438);
  dVar25 = *(double *)(in_x0 + 0x3458);
  dVar5 = *(double *)(in_x0 + 0x3400);
  dVar6 = *(double *)(in_x0 + 0x3448);
  dVar27 = *(double *)(in_x0 + 0x3468);
  dVar13 = ((double *)(in_x0 + lVar3))[1];
  dVar10 = *(double *)(in_x0 + lVar3);
  dVar4 = dVar8 * dVar17 + dVar24 * dVar11 + dVar6 * dVar5;
  dVar7 = *(double *)(in_x0 + 0x3440);
  dVar19 = *(double *)(in_x0 + 0x3450);
  dVar18 = *(double *)(in_x0 + 0x3428);
  dVar16 = *(double *)(in_x0 + 0x3420);
  dVar14 = dVar22 * dVar8 + dVar25 * dVar11 + dVar7 * dVar5;
  dVar15 = *(double *)(in_x0 + 0x3340);
  dVar20 = *(double *)(in_x0 + 0x3330);
  dVar12 = *(double *)(in_x0 + 0x3338);
  dVar9 = dVar8 * dVar27 + dVar19 * dVar11 + dVar26 * dVar5;
  dVar8 = dVar21 * dVar26 + dVar10 * dVar19 + dVar16 * dVar27;
  dVar5 = dVar23 * dVar26 + dVar13 * dVar19 + dVar18 * dVar27;
  dVar11 = dVar21 * dVar7 + dVar10 * dVar25 + dVar16 * dVar22;
  dVar19 = dVar23 * dVar7 + dVar13 * dVar25 + dVar18 * dVar22;
  dVar7 = dVar21 * dVar6 + dVar10 * dVar24 + dVar16 * dVar17;
  dVar6 = dVar23 * dVar6 + dVar13 * dVar24 + dVar18 * dVar17;
  dVar21 = *(double *)(in_x0 + 0x3348);
  dVar13 = *(double *)(in_x0 + 0x3358);
  dVar10 = *(double *)(in_x0 + 0x3370);
  dVar23 = *(double *)(in_x0 + 0x3350);
  dVar18 = *(double *)(in_x0 + 0x3360);
  dVar16 = *(double *)(in_x0 + 0x3368);
  extraout_x8[1] = dVar5 * dVar20 + dVar19 * dVar12 + dVar6 * dVar15;
  *extraout_x8 = dVar8 * dVar20 + dVar11 * dVar12 + dVar7 * dVar15;
  extraout_x8[3] = dVar8 * dVar21 + dVar11 * dVar23 + dVar7 * dVar13;
  extraout_x8[2] = dVar15 * dVar4 + dVar14 * dVar12 + dVar9 * dVar20;
  extraout_x8[5] = dVar4 * dVar13 + dVar23 * dVar14 + dVar21 * dVar9;
  extraout_x8[4] = dVar5 * dVar21 + dVar19 * dVar23 + dVar6 * dVar13;
  extraout_x8[7] = dVar5 * dVar18 + dVar19 * dVar16 + dVar6 * dVar10;
  extraout_x8[6] = dVar8 * dVar18 + dVar11 * dVar16 + dVar7 * dVar10;
  extraout_x8[8] = dVar4 * dVar10 + dVar16 * dVar14 + dVar18 * dVar9;
  if (lVar1 - ___stack_chk_guard == 0) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(uVar2,&__stack_chk_guard,0,lVar1 - ___stack_chk_guard);
}

