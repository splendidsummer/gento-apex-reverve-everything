// marvin_qp_controller::QpControllerCore::add_frame_task

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* marvin_qp_controller::QpControllerCore::add_frame_task(marvin_qp_controller::QpControllerCore::FrameTask&,
   Eigen::Matrix<double, -1, -1, 0, -1, -1>&, Eigen::Matrix<double, -1, 1, 0, -1, 1>&) */

void __thiscall
marvin_qp_controller::QpControllerCore::add_frame_task
          (QpControllerCore *this,FrameTask *param_1,Matrix *param_2,Matrix *param_3)

{
  double *pdVar1;
  double *pdVar2;
  QuaternionBase *pQVar3;
  long lVar4;
  QuaternionBase *pQVar5;
  double *pdVar6;
  ulong uVar7;
  long lVar8;
  ulong uVar9;
  double *pdVar10;
  ulong uVar12;
  long lVar13;
  double dVar14;
  double dVar15;
  double dVar16;
  double dVar17;
  double dVar18;
  double dVar19;
  double local_130;
  double local_128;
  double local_120;
  double *local_118;
  ulong local_110;
  double *local_108;
  FrameTask *local_100;
  double *local_f8;
  long lStack_f0;
  long local_e8;
  QuaternionBase *local_e0;
  ulong local_d8;
  QuaternionBase *local_d0;
  undefined8 uStack_c8;
  undefined8 local_b8;
  double local_b0;
  double dStack_a8;
  double local_a0;
  double local_98;
  double local_90;
  double dStack_88;
  double local_80;
  double local_78;
  double local_68;
  double dStack_60;
  double local_58;
  double local_50;
  double dStack_48;
  double local_40;
  double local_38;
  double dStack_30;
  double local_28;
  double local_20;
  double dStack_18;
  double local_10;
  long local_8;
  double *pdVar11;
  
  local_8 = ___stack_chk_guard;
  if (param_1[0x99] != (FrameTask)0x0) {
    pdVar2 = *(double **)(this + 0x1158);
    local_68 = *(double *)(param_1 + 0x188);
    dStack_60 = *(double *)(param_1 + 400);
    local_90 = *(double *)(param_1 + 0x170) - *pdVar2;
    dStack_88 = *(double *)(param_1 + 0x178) - pdVar2[1];
    local_58 = *(double *)(param_1 + 0x198);
    local_80 = *(double *)(param_1 + 0x180) - pdVar2[2];
    if (0.0 < local_68) {
      local_68 = local_68 * local_68;
    }
    else {
      local_68 = 0.0;
    }
    if (0.0 < dStack_60) {
      dStack_60 = dStack_60 * dStack_60;
    }
    else {
      dStack_60 = 0.0;
    }
    if (0.0 < local_58) {
      local_58 = local_58 * local_58;
    }
    else {
      local_58 = 0.0;
    }
    dVar19 = *(double *)(this + 0xa0);
    local_f8 = (double *)0x0;
    lStack_f0 = 0;
    pdVar2 = malloc(0x18);
    if (pdVar2 == (double *)0x0) {
                    /* WARNING: Subroutine does not return */
      Eigen::internal::throw_std_bad_alloc();
    }
    lStack_f0 = 3;
    local_d8 = 0;
    pdVar2[2] = local_80 / dVar19;
    pdVar2[1] = dStack_88 / dVar19;
    *pdVar2 = local_90 / dVar19;
    local_f8 = pdVar2;
    local_e0 = malloc(0x18);
    if (local_e0 == (QuaternionBase *)0x0) {
                    /* WARNING: Subroutine does not return */
      Eigen::internal::throw_std_bad_alloc();
    }
    local_d8 = 3;
    *(double *)(local_e0 + 0x10) = local_58;
    *(double *)(local_e0 + 8) = dStack_60;
    *(double *)local_e0 = local_68;
    add_least_squares(this,param_2,param_3,(Matrix *)(this + 0x2108),(Matrix *)&local_f8,
                      (Matrix *)&local_e0);
    free(local_e0);
    free(local_f8);
    goto LAB_00249f68;
  }
  current_task_placement((FrameTask *)this);
  frame_jacobian((ulong)this);
  if (param_1[0x98] != (FrameTask)0x0) {
    frame_jacobian((ulong)this);
    uVar12 = lStack_f0 * local_e8;
    uVar9 = uVar12 - ((long)uVar12 >> 0x3f) & 0xfffffffffffffffe;
    if (0 < (long)uVar9) {
      pdVar2 = local_f8;
      pQVar5 = local_e0;
      do {
        pQVar3 = pQVar5 + 0x10;
        dVar19 = *(double *)pQVar5;
        pdVar2[1] = pdVar2[1] - *(double *)(pQVar5 + 8);
        *pdVar2 = *pdVar2 - dVar19;
        pdVar2 = pdVar2 + 2;
        pQVar5 = pQVar3;
      } while (local_e0 + uVar9 * 8 != pQVar3);
    }
    if ((long)uVar12 % 2 != 0 && (long)uVar12 % 2 < 0 == SBORROW8(uVar12,uVar9)) {
      lVar4 = ((long)uVar12 / 2) * 0x10;
      uVar7 = -(uVar12 & 1);
      if (-1 < (long)uVar12) {
        uVar7 = uVar12 & 1;
      }
      pQVar5 = (QuaternionBase *)(local_f8 + ((long)uVar12 / 2) * 2);
      if (local_e0 + lVar4 + 8 == pQVar5 || uVar7 - 1 < 4) {
        do {
          local_f8[uVar9] = local_f8[uVar9] - *(double *)(local_e0 + uVar9 * 8);
          lVar4 = uVar9 + 1;
          if (uVar12 - lVar4 == 0) break;
          local_f8[lVar4] = local_f8[lVar4] - *(double *)(local_e0 + lVar4 * 8);
          uVar9 = uVar9 + 2;
        } while (uVar12 - uVar9 != 0);
      }
      else {
        lVar13 = 0;
        do {
          dVar19 = *(double *)(pQVar5 + lVar13);
          dVar14 = *(double *)(local_e0 + lVar13 + lVar4);
          *(double *)(pQVar5 + lVar13 + 8) =
               *(double *)(pQVar5 + lVar13 + 8) - *(double *)(local_e0 + lVar13 + lVar4 + 8);
          *(double *)(pQVar5 + lVar13) = dVar19 - dVar14;
          lVar13 = lVar13 + 0x10;
        } while ((uVar7 >> 1) * 0x10 - lVar13 != 0);
        lVar4 = (uVar7 & 0xfffffffffffffffe) + uVar9;
        if ((uVar7 & 0xfffffffffffffffe) != uVar7) {
          local_f8[lVar4] = local_f8[lVar4] - *(double *)(local_e0 + lVar4 * 8);
        }
      }
    }
    free(local_e0);
  }
  local_118 = (double *)0x0;
  local_110 = 0;
  pdVar2 = malloc(0x30);
  if (pdVar2 == (double *)0x0) {
                    /* WARNING: Subroutine does not return */
    Eigen::internal::throw_std_bad_alloc();
  }
  dVar15 = *(double *)(this + 0xa0);
  local_100 = param_1 + 0x110;
  dVar14 = *(double *)(param_1 + 0x158);
  dVar19 = *(double *)(param_1 + 0x168);
  local_110 = 6;
  pdVar2[1] = (*(double *)(param_1 + 0x160) - dStack_18) / dVar15;
  *pdVar2 = (dVar14 - local_20) / dVar15;
  pdVar2[2] = (dVar19 - local_10) / dVar15;
  local_118 = pdVar2;
  local_108 = &local_68;
  Eigen::internal::
  quaternionbase_assign_impl<Eigen::Product<Eigen::Transpose<Eigen::Matrix<double,3,3,0,3,3>const>,Eigen::Matrix<double,3,3,0,3,3>,0>,3,3>
  ::run<Eigen::Quaternion<double,0>>((QuaternionBase *)&local_90,(Product *)&local_108);
  dVar19 = local_90 * local_90 + dStack_88 * dStack_88 + local_80 * local_80;
  if (0.0 <= dVar19) {
    dVar19 = SQRT(dVar19);
  }
  else {
    dVar19 = sqrt(dVar19);
  }
  if (dVar19 < 2.220446049250313e-16) {
    local_130 = 0.0;
    local_128 = 1.0;
    local_120 = 0.0;
    uStack_c8 = 0;
    local_b8 = 4;
    local_e0 = (QuaternionBase *)&local_90;
    local_d0 = (QuaternionBase *)&local_90;
    Eigen::internal::
    stable_norm_impl_inner_step<Eigen::Block<Eigen::Matrix<double,4,1,0,4,1>const,3,1,false>,double>
              ((Block *)&local_e0,&local_120,&local_130,&local_128);
    if (0.0 <= local_120) {
      dVar19 = SQRT(local_120);
    }
    else {
      dVar19 = sqrt(local_120);
    }
    dVar19 = dVar19 * local_130;
  }
  if (dVar19 == 0.0) {
LAB_0024a19c:
    local_90 = 0.0;
    dStack_88 = 0.0;
    local_80 = 0.0;
  }
  else {
    local_98 = atan2(dVar19,ABS(local_78));
    local_98 = local_98 + local_98;
    if (local_78 < 0.0) {
      dVar19 = -dVar19;
    }
    local_a0 = local_80 / dVar19;
    local_b0 = local_90 / dVar19;
    dStack_a8 = dStack_88 / dVar19;
    if (ABS(local_98) < 1e-09) goto LAB_0024a19c;
    dVar19 = local_98 * local_a0;
    dVar15 = local_98 * local_b0;
    dVar14 = local_98 * dStack_a8;
    local_80 = dVar19 * local_28 + dVar14 * local_40 + dVar15 * local_58;
    local_90 = local_68 * dVar15 + local_50 * dVar14 + local_38 * dVar19;
    dStack_88 = dStack_60 * dVar15 + dStack_48 * dVar14 + dStack_30 * dVar19;
  }
  dVar19 = *(double *)(this + 0xa0);
  (local_118 + (local_110 - 3))[1] = dStack_88 / dVar19;
  local_118[local_110 - 3] = local_90 / dVar19;
  local_100 = (FrameTask *)0x0;
  local_118[local_110 - 1] = local_80 / dVar19;
  pdVar2 = malloc(0x30);
  uVar9 = local_110;
  if (pdVar2 == (double *)0x0) {
                    /* WARNING: Subroutine does not return */
    Eigen::internal::throw_std_bad_alloc();
  }
  dVar19 = *(double *)(param_1 + 0x80);
  local_100 = (FrameTask *)0x6;
  if (0.0 < dVar19) {
    dVar19 = dVar19 * dVar19;
  }
  else {
    dVar19 = 0.0;
  }
  dVar14 = *(double *)(param_1 + 0x88);
  pdVar2[2] = dVar19;
  pdVar2[1] = dVar19;
  *pdVar2 = dVar19;
  if (0.0 < dVar14) {
    dVar14 = dVar14 * dVar14;
  }
  else {
    dVar14 = 0.0;
  }
  dVar19 = *(double *)(param_1 + 0x90);
  pdVar2[5] = dVar14;
  pdVar2[4] = dVar14;
  pdVar2[3] = dVar14;
  local_108 = pdVar2;
  if (0.0 < dVar19) {
    dVar19 = *(double *)(this + 0xa0);
    local_e0 = (QuaternionBase *)0x0;
    local_d8 = 0;
    Eigen::PlainObjectBase<Eigen::Matrix<double,-1,1,0,-1,1>>::resize((long)&local_e0,local_110);
    pdVar6 = local_118;
    if (uVar9 != local_d8) {
      Eigen::PlainObjectBase<Eigen::Matrix<double,-1,1,0,-1,1>>::resize((long)&local_e0,uVar9);
    }
    uVar9 = local_d8 - ((long)local_d8 >> 0x3f) & 0xfffffffffffffffe;
    if (0 < (long)uVar9) {
      pQVar5 = local_e0;
      pdVar10 = pdVar6;
      do {
        pdVar11 = pdVar10 + 2;
        dVar14 = *pdVar10;
        *(double *)(pQVar5 + 8) = dVar19 * pdVar10[1];
        *(double *)pQVar5 = dVar19 * dVar14;
        pQVar5 = pQVar5 + 0x10;
        pdVar10 = pdVar11;
      } while (pdVar6 + uVar9 != pdVar11);
    }
    if (local_d8 != uVar9 && (long)local_d8 % 2 < 0 == SBORROW8(local_d8,uVar9)) {
      lVar4 = ((long)local_d8 / 2) * 0x10;
      uVar12 = -(local_d8 & 1);
      if (-1 < (long)local_d8) {
        uVar12 = local_d8 & 1;
      }
      pQVar5 = local_e0 + lVar4;
      uVar7 = uVar9;
      if ((QuaternionBase *)(pdVar6 + ((long)local_d8 / 2) * 2 + 1) == pQVar5 || uVar12 - 1 < 5) {
        do {
          *(double *)(local_e0 + uVar7 * 8) = pdVar6[uVar7] * dVar19;
          uVar7 = uVar7 + 1;
        } while (local_d8 != uVar7);
      }
      else {
        lVar13 = 0;
        do {
          pdVar10 = (double *)((long)pdVar6 + lVar13 + lVar4);
          dVar14 = *pdVar10;
          *(double *)(pQVar5 + lVar13 + 8) = pdVar10[1] * dVar19;
          *(double *)(pQVar5 + lVar13) = dVar14 * dVar19;
          lVar13 = lVar13 + 0x10;
        } while (lVar13 != (uVar12 >> 1) * 0x10);
        lVar4 = (uVar12 & 0xfffffffffffffffe) + uVar9;
        if (uVar12 != (uVar12 & 0xfffffffffffffffe)) {
          *(double *)(local_e0 + lVar4 * 8) = pdVar6[lVar4] * dVar19;
        }
      }
    }
    dVar19 = 0.0;
    dVar14 = *(double *)(param_1 + 0x90);
    if (local_d8 != 0) {
      if (local_d8 + 1 < 3) {
        dVar19 = *(double *)local_e0 * *(double *)local_e0 * *pdVar2;
      }
      else {
        dVar19 = *(double *)local_e0 * *(double *)local_e0 * *pdVar2;
        dVar15 = *(double *)(local_e0 + 8) * *(double *)(local_e0 + 8) * pdVar2[1];
        if (2 < (long)uVar9) {
          uVar12 = local_d8 + 3;
          if (-1 < (long)local_d8) {
            uVar12 = local_d8;
          }
          uVar12 = uVar12 & 0xfffffffffffffffc;
          dVar16 = *(double *)(local_e0 + 0x10) * *(double *)(local_e0 + 0x10) * pdVar2[2];
          dVar17 = *(double *)(local_e0 + 0x18) * *(double *)(local_e0 + 0x18) * pdVar2[3];
          if (4 < (long)uVar12) {
            pdVar6 = pdVar2 + 4;
            pQVar5 = local_e0 + 0x30;
            do {
              pdVar1 = pdVar6 + 1;
              dVar18 = *pdVar6;
              pdVar10 = pdVar6 + 2;
              pdVar11 = pdVar6 + 3;
              pdVar6 = pdVar6 + 4;
              dVar19 = dVar19 + dVar18 * *(double *)(pQVar5 + -0x10) * *(double *)(pQVar5 + -0x10);
              dVar15 = dVar15 + *pdVar1 * *(double *)(pQVar5 + -8) * *(double *)(pQVar5 + -8);
              dVar16 = dVar16 + *pdVar10 * *(double *)pQVar5 * *(double *)pQVar5;
              dVar17 = dVar17 + *pdVar11 * *(double *)(pQVar5 + 8) * *(double *)(pQVar5 + 8);
              pQVar5 = pQVar5 + 0x20;
            } while (pdVar2 + uVar12 != pdVar6);
          }
          dVar19 = dVar19 + dVar16;
          dVar15 = dVar15 + dVar17;
          if ((long)uVar12 < (long)uVar9) {
            dVar17 = *(double *)(local_e0 + uVar12 * 8 + 8);
            dVar16 = *(double *)(local_e0 + uVar12 * 8);
            dVar19 = dVar19 + pdVar2[uVar12] * dVar16 * dVar16;
            dVar15 = dVar15 + (pdVar2 + uVar12)[1] * dVar17 * dVar17;
          }
        }
        dVar19 = dVar19 + dVar15;
        if (local_d8 != uVar9 && (long)local_d8 % 2 < 0 == SBORROW8(local_d8,uVar9)) {
          do {
            lVar4 = uVar9 * 8;
            pdVar6 = pdVar2 + uVar9;
            uVar9 = uVar9 + 1;
            dVar19 = dVar19 + *pdVar6 * *(double *)(local_e0 + lVar4) *
                                        *(double *)(local_e0 + lVar4);
          } while (local_d8 != uVar9);
        }
      }
    }
    if (0.0 < dVar14 * dVar19) {
      pdVar2 = *(double **)param_2;
      lVar13 = *(long *)(param_2 + 8);
      lVar4 = *(long *)(param_2 + 0x10);
      if (lVar13 < *(long *)(param_2 + 0x10)) {
        lVar4 = lVar13;
      }
      if (0 < lVar4) {
        lVar8 = 0;
        do {
          lVar8 = lVar8 + 1;
          *pdVar2 = *pdVar2 + dVar14 * dVar19;
          pdVar2 = pdVar2 + lVar13 + 1;
        } while (lVar4 != lVar8);
        free(local_e0);
        goto LAB_0024a234;
      }
    }
    free(local_e0);
  }
LAB_0024a234:
  add_least_squares(this,param_2,param_3,(Matrix *)&local_f8,(Matrix *)&local_118,
                    (Matrix *)&local_108);
  free(local_108);
  free(local_118);
  free(local_f8);
LAB_00249f68:
  if (local_8 - ___stack_chk_guard == 0) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
}

