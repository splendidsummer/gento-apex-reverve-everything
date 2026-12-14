// marvin_qp_controller::IkRequestBaseOffset::apply

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* marvin_qp_controller::IkRequestBaseOffset::apply(pinocchio::SE3Tpl<double, 0> const&) const */

void marvin_qp_controller::IkRequestBaseOffset::apply(SE3Tpl *param_1)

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
  double local_f8;
  double dStack_f0;
  double local_e8;
  double local_e0;
  double dStack_d8;
  double local_d0;
  double local_c8;
  double dStack_c0;
  double local_b8;
  double local_68;
  double dStack_60;
  double local_58;
  double dStack_50;
  double local_48;
  double dStack_40;
  double local_38;
  double dStack_30;
  double local_28;
  double local_20;
  double dStack_18;
  double local_10;
  
  lVar1 = ___stack_chk_guard;
  if ((*param_1 == (SE3Tpl)0x0) || (param_1[3] == (SE3Tpl)0x0)) {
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
    local_10 = in_x1[0xb];
  }
  else {
    dStack_60 = in_x1[1];
    local_68 = *in_x1;
    dStack_50 = in_x1[3];
    local_58 = in_x1[2];
    dStack_40 = in_x1[5];
    local_48 = in_x1[4];
    dStack_30 = in_x1[7];
    local_38 = in_x1[6];
    local_28 = in_x1[8];
    if ((param_1[4] == (SE3Tpl)0x0) || ((param_1[5] == (SE3Tpl)0x0 || (param_1[10] == (SE3Tpl)0x0)))
       ) {
      local_20 = in_x1[9] - *(double *)(param_1 + 0x90);
      dStack_18 = in_x1[10] - *(double *)(param_1 + 0x98);
      local_10 = in_x1[0xb] - *(double *)(param_1 + 0xa0);
    }
    else {
      Eigen::AngleAxis<double>::toRotationMatrix();
      dVar9 = in_x1[2];
      dVar2 = in_x1[9] - *(double *)(param_1 + 0x90);
      dVar3 = in_x1[10] - *(double *)(param_1 + 0x98);
      dVar8 = in_x1[5];
      dVar5 = in_x1[0xb] - *(double *)(param_1 + 0xa0);
      dVar12 = *in_x1;
      dVar11 = in_x1[1];
      dVar4 = in_x1[3];
      dVar10 = in_x1[4];
      dVar6 = in_x1[6];
      local_58 = local_b8 * dVar9 + dVar11 * local_d0 + dVar12 * local_e8;
      local_10 = local_b8 * dVar5 + dVar3 * local_d0 + dVar2 * local_e8;
      dStack_40 = local_b8 * dVar8 + dVar10 * local_d0 + local_e8 * dVar4;
      dVar7 = in_x1[7];
      local_20 = local_f8 * dVar2 + local_e0 * dVar3 + local_c8 * dVar5;
      dStack_18 = dStack_f0 * dVar2 + dStack_d8 * dVar3 + dStack_c0 * dVar5;
      local_68 = local_f8 * dVar12 + local_e0 * dVar11 + local_c8 * dVar9;
      dStack_60 = dStack_f0 * dVar12 + dStack_d8 * dVar11 + dStack_c0 * dVar9;
      dStack_50 = local_f8 * dVar4 + local_e0 * dVar10 + local_c8 * dVar8;
      local_48 = dStack_f0 * dVar4 + dStack_d8 * dVar10 + dStack_c0 * dVar8;
      dVar2 = in_x1[8];
      local_38 = local_f8 * dVar6 + local_e0 * dVar7 + local_c8 * dVar2;
      dStack_30 = dStack_f0 * dVar6 + dStack_d8 * dVar7 + dStack_c0 * dVar2;
      local_28 = local_b8 * dVar2 + dVar7 * local_d0 + dVar6 * local_e8;
    }
    in_x8[1] = dStack_60;
    *in_x8 = local_68;
    in_x8[3] = dStack_50;
    in_x8[2] = local_58;
    in_x8[5] = dStack_40;
    in_x8[4] = local_48;
    in_x8[7] = dStack_30;
    in_x8[6] = local_38;
    in_x8[8] = local_28;
    in_x8[10] = dStack_18;
    in_x8[9] = local_20;
  }
  in_x8[0xb] = local_10;
  if (lVar1 - ___stack_chk_guard == 0) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(&__stack_chk_guard,0,lVar1 - ___stack_chk_guard);
}

