// marvin_qp_controller::IkRequestBaseOffset::session_to_control

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* marvin_qp_controller::IkRequestBaseOffset::session_to_control(pinocchio::SE3Tpl<double, 0>
   const&) const */

void marvin_qp_controller::IkRequestBaseOffset::session_to_control(SE3Tpl *param_1)

{
  long lVar1;
  double *in_x1;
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
  
  lVar1 = ___stack_chk_guard;
  if ((((param_1[6] == (SE3Tpl)0x0) || (param_1[7] == (SE3Tpl)0x0)) || (param_1[8] == (SE3Tpl)0x0))
     || (param_1[9] == (SE3Tpl)0x0)) {
    dVar2 = *in_x1;
    in_x8[1] = in_x1[1];
    *in_x8 = dVar2;
    dVar2 = in_x1[2];
    in_x8[3] = in_x1[3];
    in_x8[2] = dVar2;
    dVar2 = in_x1[4];
    in_x8[5] = in_x1[5];
    in_x8[4] = dVar2;
    dVar2 = in_x1[6];
    in_x8[7] = in_x1[7];
    in_x8[6] = dVar2;
    in_x8[8] = in_x1[8];
    dVar2 = in_x1[9];
    in_x8[10] = in_x1[10];
    in_x8[9] = dVar2;
    in_x8[0xb] = in_x1[0xb];
  }
  else {
    dVar6 = *(double *)(param_1 + 0xb0);
    dVar4 = *(double *)(param_1 + 0xa8);
    dVar13 = *(double *)(param_1 + 0xe0);
    dVar12 = *(double *)(param_1 + 0xd8);
    dVar2 = *in_x1;
    dVar15 = *(double *)(param_1 + 0xd0);
    dVar14 = *(double *)(param_1 + 200);
    dVar5 = *(double *)(param_1 + 0xf8);
    dVar3 = *(double *)(param_1 + 0xf0);
    dVar16 = *(double *)(param_1 + 0xe8);
    dVar11 = *(double *)(param_1 + 0x100);
    dVar10 = *(double *)(param_1 + 0xc0);
    dVar9 = *(double *)(param_1 + 0xb8);
    dVar7 = (-*(double *)(param_1 + 0xc0) * dVar3 + -*(double *)(param_1 + 200) * dVar5) -
            dVar11 * *(double *)(param_1 + 0xd0);
    dVar8 = (-dVar4 * dVar3 + -dVar6 * dVar5) - dVar11 * *(double *)(param_1 + 0xb8);
    dVar18 = in_x1[1];
    dVar17 = in_x1[2];
    dVar3 = (-dVar12 * dVar3 + -dVar13 * dVar5) - dVar11 * dVar16;
    in_x8[1] = dVar2 * dVar10 + dVar14 * dVar18 + dVar15 * dVar17;
    *in_x8 = dVar2 * dVar4 + dVar6 * dVar18 + dVar9 * dVar17;
    in_x8[2] = dVar16 * in_x1[2] + in_x1[1] * dVar13 + *in_x1 * dVar12;
    dVar2 = in_x1[3];
    dVar11 = in_x1[4];
    dVar5 = in_x1[5];
    in_x8[4] = dVar10 * dVar2 + dVar14 * dVar11 + dVar15 * dVar5;
    in_x8[3] = dVar4 * dVar2 + dVar6 * dVar11 + dVar9 * dVar5;
    in_x8[5] = dVar16 * in_x1[5] + in_x1[4] * dVar13 + in_x1[3] * dVar12;
    dVar2 = in_x1[6];
    dVar11 = in_x1[7];
    dVar5 = in_x1[8];
    in_x8[7] = dVar10 * dVar2 + dVar14 * dVar11 + dVar15 * dVar5;
    in_x8[6] = dVar4 * dVar2 + dVar6 * dVar11 + dVar9 * dVar5;
    in_x8[8] = dVar16 * in_x1[8] + in_x1[7] * dVar13 + in_x1[6] * dVar12;
    in_x8[10] = dVar7;
    in_x8[9] = dVar8;
    in_x8[0xb] = dVar3;
    dVar2 = in_x1[9];
    dVar11 = in_x1[10];
    dVar5 = in_x1[0xb];
    in_x8[10] = dVar10 * dVar2 + dVar14 * dVar11 + dVar15 * dVar5 + dVar7;
    in_x8[9] = dVar4 * dVar2 + dVar6 * dVar11 + dVar9 * dVar5 + dVar8;
    in_x8[0xb] = dVar3 + dVar16 * in_x1[0xb] + in_x1[10] * dVar13 + in_x1[9] * dVar12;
  }
  if (lVar1 == ___stack_chk_guard) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail();
}

