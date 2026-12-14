// marvin_qp_controller::QpControllerCore::add_least_squares

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* marvin_qp_controller::QpControllerCore::add_least_squares(Eigen::Matrix<double, -1, -1, 0, -1,
   -1>&, Eigen::Matrix<double, -1, 1, 0, -1, 1>&, Eigen::Matrix<double, -1, -1, 0, -1, -1> const&,
   Eigen::Matrix<double, -1, 1, 0, -1, 1> const&, Eigen::Matrix<double, -1, 1, 0, -1, 1> const&) */

void __thiscall
marvin_qp_controller::QpControllerCore::add_least_squares
          (QpControllerCore *this,Matrix *param_1,Matrix *param_2,Matrix *param_3,Matrix *param_4,
          Matrix *param_5)

{
  long lVar1;
  long lVar2;
  PlainObjectBase<Eigen::Matrix<double,_1,_1,0,_1,_1>> *pPVar3;
  ulong uVar4;
  long lVar5;
  PlainObjectBase<Eigen::Matrix<double,_1,_1,0,_1,_1>> *pPVar6;
  undefined8 *puVar7;
  undefined8 *puVar8;
  undefined8 *puVar9;
  long lVar11;
  Matrix *pMVar12;
  Matrix *pMVar13;
  long lVar14;
  double *pdVar15;
  double *pdVar16;
  double *pdVar17;
  PlainObjectBase<Eigen::Matrix<double,_1,_1,0,_1,_1>> *pPVar18;
  size_t __n;
  double *pdVar19;
  long lVar20;
  long lVar21;
  ulong uVar22;
  ulong uVar23;
  long lVar24;
  ulong uVar25;
  double dVar26;
  double dVar27;
  undefined8 *local_190;
  PlainObjectBase<Eigen::Matrix<double,_1,_1,0,_1,_1>> *local_188;
  PlainObjectBase<Eigen::Matrix<double,_1,_1,0,_1,_1>> *pPStack_180;
  Matrix *local_170;
  PlainObjectBase<Eigen::Matrix<double,_1,_1,0,_1,_1>> *local_168;
  long local_160;
  Matrix *local_158;
  PlainObjectBase<Eigen::Matrix<double,_1,_1,0,_1,_1>> *local_150;
  Matrix *local_148;
  Matrix *local_140;
  PlainObjectBase<Eigen::Matrix<double,_1,_1,0,_1,_1>> *pPStack_138;
  undefined8 local_130;
  undefined8 uStack_128;
  Matrix *local_120;
  PlainObjectBase<Eigen::Matrix<double,_1,_1,0,_1,_1>> *pPStack_118;
  Matrix *local_110;
  PlainObjectBase<Eigen::Matrix<double,_1,_1,0,_1,_1>> *pPStack_108;
  Matrix *local_100;
  undefined8 uStack_f8;
  Matrix *local_f0;
  PlainObjectBase<Eigen::Matrix<double,_1,_1,0,_1,_1>> *pPStack_e8;
  Matrix *local_e0;
  PlainObjectBase<Eigen::Matrix<double,_1,_1,0,_1,_1>> *local_d8;
  Matrix *local_d0;
  void *local_c8;
  Matrix *local_80;
  PlainObjectBase<Eigen::Matrix<double,_1,_1,0,_1,_1>> *pPStack_78;
  long local_70;
  Matrix *local_68;
  Matrix *local_60;
  PlainObjectBase<Eigen::Matrix<double,_1,_1,0,_1,_1>> *pPStack_58;
  double *local_50;
  long local_48;
  long local_40;
  Matrix *local_38;
  undefined8 uStack_30;
  long local_20;
  long local_8;
  undefined8 *puVar10;
  
  local_8 = ___stack_chk_guard;
  if (*(long *)(param_3 + 8) == 0) goto LAB_00249824;
  pPVar18 = *(PlainObjectBase<Eigen::Matrix<double,_1,_1,0,_1,_1>> **)(param_5 + 8);
  local_190 = (undefined8 *)0x0;
  local_188 = (PlainObjectBase<Eigen::Matrix<double,_1,_1,0,_1,_1>> *)0x0;
  pPStack_180 = (PlainObjectBase<Eigen::Matrix<double,_1,_1,0,_1,_1>> *)0x0;
  puVar7 = local_190;
  if (pPVar18 != (PlainObjectBase<Eigen::Matrix<double,_1,_1,0,_1,_1>> *)0x0) {
    lVar14 = 0;
    if (pPVar18 != (PlainObjectBase<Eigen::Matrix<double,_1,_1,0,_1,_1>> *)0x0) {
      lVar14 = 0x7fffffffffffffff / (long)pPVar18;
    }
    if (lVar14 < (long)pPVar18) {
                    /* WARNING: Subroutine does not return */
      Eigen::internal::throw_std_bad_alloc();
    }
    if (0x1fffffffffffffff < (long)pPVar18 * (long)pPVar18) {
                    /* WARNING: Subroutine does not return */
      Eigen::internal::throw_std_bad_alloc();
    }
    puVar7 = malloc((long)pPVar18 * (long)pPVar18 * 8);
    if (puVar7 == (undefined8 *)0x0) {
                    /* WARNING: Subroutine does not return */
      Eigen::internal::throw_std_bad_alloc();
    }
  }
  local_190 = puVar7;
  local_188 = pPVar18;
  pPStack_180 = pPVar18;
  Eigen::PlainObjectBase<Eigen::Matrix<double,-1,-1,0,-1,-1>>::resize
            ((PlainObjectBase<Eigen::Matrix<double,_1,_1,0,_1,_1>> *)&local_190,(long)pPVar18,
             (long)pPVar18);
  pPVar18 = *(PlainObjectBase<Eigen::Matrix<double,_1,_1,0,_1,_1>> **)(param_5 + 8);
  if ((pPVar18 != local_188) || (pPVar18 != pPStack_180)) {
    Eigen::PlainObjectBase<Eigen::Matrix<double,-1,-1,0,-1,-1>>::resize
              ((PlainObjectBase<Eigen::Matrix<double,_1,_1,0,_1,_1>> *)&local_190,(long)pPVar18,
               (long)pPVar18);
  }
  pPVar6 = pPStack_180;
  pPVar18 = local_188;
  puVar7 = local_190;
  if ((0 < (long)pPStack_180 * (long)local_188) &&
     (__n = (long)pPStack_180 * (long)local_188 * 8, __n != 0)) {
    puVar7 = memset(local_190,0,__n);
  }
  pPVar3 = pPVar6;
  if ((long)pPVar18 < (long)pPVar6) {
    pPVar3 = pPVar18;
  }
  puVar8 = *(undefined8 **)param_5;
  if (0 < (long)pPVar3) {
    puVar9 = puVar8;
    do {
      puVar10 = puVar9 + 1;
      *puVar7 = *puVar9;
      puVar7 = puVar7 + (long)(pPVar18 + 1);
      puVar9 = puVar10;
    } while (puVar8 + (long)pPVar3 != puVar10);
  }
  local_150 = (PlainObjectBase<Eigen::Matrix<double,_1,_1,0,_1,_1>> *)&local_190;
  local_148 = param_4;
  local_e0 = param_3;
  local_d8 = (PlainObjectBase<Eigen::Matrix<double,_1,_1,0,_1,_1>> *)&local_190;
  local_d0 = param_3;
  if (*(long *)(param_3 + 8) < 1 ||
      0x13 < *(long *)(param_3 + 8) + *(long *)(param_1 + 8) + *(long *)(param_1 + 0x10)) {
    local_158 = (Matrix *)0x3ff0000000000000;
    Eigen::internal::
    generic_product_impl<Eigen::Product<Eigen::Transpose<Eigen::Matrix<double,-1,-1,0,-1,-1>const>,Eigen::Matrix<double,-1,-1,0,-1,-1>,0>,Eigen::Matrix<double,-1,-1,0,-1,-1>,Eigen::DenseShape,Eigen::DenseShape,8>
    ::scaleAndAddTo<Eigen::Matrix<double,_1,_1,0,_1,_1>>
              (param_1,(Product *)&local_e0,param_3,(double *)&local_158);
    lVar14 = *(long *)(param_3 + 0x10);
    if (lVar14 != 1) goto LAB_002499bc;
LAB_00249c9c:
    pPStack_118 = pPStack_180;
    uStack_128 = 0;
    local_130 = 0;
    dVar27 = 0.0;
    local_f0 = local_120;
    pPStack_e8 = pPStack_180;
    local_50 = *(double **)param_4;
    uStack_f8 = 0;
    local_100 = (Matrix *)0x0;
    uStack_30 = 0;
    local_48 = *(long *)(param_4 + 8);
    local_68 = (Matrix *)0x0;
    local_70 = 0;
    pPStack_58 = pPStack_180;
    local_60 = local_120;
    local_158 = param_3;
    local_140 = param_3;
    pPStack_138 = (PlainObjectBase<Eigen::Matrix<double,_1,_1,0,_1,_1>> *)&local_190;
    local_110 = param_3;
    pPStack_108 = (PlainObjectBase<Eigen::Matrix<double,_1,_1,0,_1,_1>> *)&local_190;
    local_80 = param_3;
    pPStack_78 = (PlainObjectBase<Eigen::Matrix<double,_1,_1,0,_1,_1>> *)&local_190;
    local_38 = param_4;
    local_20 = local_48;
    if (local_48 != 0) {
      Eigen::internal::
      product_evaluator<Eigen::Product<Eigen::Transpose<Eigen::Matrix<double,-1,-1,0,-1,-1>const>,Eigen::Matrix<double,-1,-1,0,-1,-1>,0>,8,Eigen::DenseShape,Eigen::DenseShape,double,double>
      ::product_evaluator((product_evaluator<Eigen::Product<Eigen::Transpose<Eigen::Matrix<double,_1,_1,0,_1,_1>const>,Eigen::Matrix<double,_1,_1,0,_1,_1>,0>,8,Eigen::DenseShape,Eigen::DenseShape,double,double>
                           *)&local_d8,(Product *)&local_80);
      lVar14 = local_70 + (long)local_d0 * (long)local_68;
      dVar27 = *(double *)(local_d8 + lVar14 * 8) * *local_50;
      if (1 < local_48) {
        lVar24 = 1;
        if (local_d0 == (Matrix *)0x1) {
          do {
            pdVar17 = local_50 + lVar24;
            lVar21 = lVar24 * 8;
            lVar24 = lVar24 + 1;
            dVar27 = dVar27 + *(double *)(local_d8 + lVar21 + lVar14 * 8) * *pdVar17;
          } while (local_48 != lVar24);
        }
        else {
          pPVar18 = local_d8 + (long)(local_d0 + local_70 + (long)local_d0 * (long)local_68) * 8;
          pdVar17 = local_50 + 1;
          do {
            dVar26 = *(double *)pPVar18;
            pPVar18 = pPVar18 + (long)local_d0 * 8;
            pdVar19 = pdVar17 + 1;
            dVar27 = dVar27 + *pdVar17 * dVar26;
            pdVar17 = pdVar19;
          } while (pdVar19 != local_50 + local_48);
        }
      }
      free(local_c8);
    }
    **(double **)param_2 = **(double **)param_2 - dVar27;
  }
  else {
    local_80 = (Matrix *)0x0;
    pPStack_78 = (PlainObjectBase<Eigen::Matrix<double,_1,_1,0,_1,_1>> *)0x0;
    local_70 = 0;
    local_110 = param_3;
    pPStack_108 = (PlainObjectBase<Eigen::Matrix<double,_1,_1,0,_1,_1>> *)&local_190;
    local_100 = param_3;
    if (*(long *)(param_3 + 0x10) != 0 ||
        pPVar6 != (PlainObjectBase<Eigen::Matrix<double,_1,_1,0,_1,_1>> *)0x0) {
      Eigen::PlainObjectBase<Eigen::Matrix<double,-1,-1,0,-1,-1>>::resize
                ((PlainObjectBase<Eigen::Matrix<double,_1,_1,0,_1,_1>> *)&local_80,
                 *(long *)(param_3 + 0x10),(long)pPVar6);
    }
    Eigen::internal::
    generic_product_impl<Eigen::Transpose<Eigen::Matrix<double,-1,-1,0,-1,-1>const>,Eigen::Matrix<double,-1,-1,0,-1,-1>,Eigen::DenseShape,Eigen::DenseShape,8>
    ::evalTo<Eigen::Matrix<double,_1,_1,0,_1,_1>>
              ((Matrix *)&local_80,(Transpose *)&local_110,(Matrix *)pPStack_108);
    lVar14 = *(long *)param_1;
    uVar4 = *(ulong *)(param_1 + 8);
    lVar24 = *(long *)(param_1 + 0x10);
    local_50 = *(double **)local_100;
    local_68 = local_100;
    local_60 = local_80;
    pPStack_58 = pPStack_78;
    local_48 = *(long *)(local_100 + 8);
    local_40 = *(long *)(pPStack_108 + 0x10);
    if (0 < lVar24) {
      uVar25 = uVar4 & 0xfffffffffffffffe;
      lVar1 = lVar14 + uVar4 * 8;
      lVar20 = 0;
      lVar21 = 0;
      uVar22 = 0;
      while( true ) {
        if ((long)uVar22 < (long)uVar25) {
          uVar23 = uVar22;
          pdVar17 = (double *)(lVar14 + (lVar20 + uVar22) * 8);
          do {
            if (local_40 < 1) {
              dVar27 = 0.0;
              dVar26 = dVar27;
            }
            else {
              lVar11 = 0;
              dVar27 = 0.0;
              dVar26 = 0.0;
              do {
                lVar5 = lVar11 * (long)pPStack_78;
                lVar2 = lVar21 * local_48 + lVar11;
                lVar11 = lVar11 + 1;
                dVar27 = dVar27 + *(double *)(local_80 + (uVar23 + lVar5) * 8) * local_50[lVar2];
                dVar26 = dVar26 + *(double *)(local_80 + (uVar23 + lVar5) * 8 + 8) * local_50[lVar2]
                ;
              } while (local_40 != lVar11);
            }
            uVar23 = uVar23 + 2;
            pdVar17[1] = pdVar17[1] + dVar26;
            *pdVar17 = *pdVar17 + dVar27;
            pdVar17 = pdVar17 + 2;
          } while ((long)uVar23 < (long)uVar25);
        }
        if ((long)uVar25 < (long)uVar4) {
          lVar11 = *(long *)(local_100 + 8);
          pMVar13 = local_80 + uVar25 * 8;
          pdVar17 = (double *)(*(long *)local_100 + lVar21 * lVar11 * 8);
          pdVar19 = (double *)(lVar14 + (lVar20 + uVar25) * 8);
          do {
            dVar27 = 0.0;
            if ((lVar11 != 0) && (dVar27 = *(double *)pMVar13 * *pdVar17, 1 < lVar11)) {
              pdVar15 = pdVar17 + 1;
              pMVar12 = pMVar13;
              do {
                pMVar12 = pMVar12 + (long)pPStack_78 * 8;
                pdVar16 = pdVar15 + 1;
                dVar27 = dVar27 + *pdVar15 * *(double *)pMVar12;
                pdVar15 = pdVar16;
              } while (pdVar17 + lVar11 != pdVar16);
            }
            pMVar13 = pMVar13 + 8;
            *pdVar19 = *pdVar19 + dVar27;
            pdVar19 = pdVar19 + 1;
          } while (local_80 + uVar4 * 8 != pMVar13);
        }
        uVar25 = (uVar4 & 1) + uVar22;
        lVar21 = lVar21 + 1;
        uVar23 = uVar25 & 1;
        uVar22 = -uVar23;
        if (-1 < (long)uVar25) {
          uVar22 = uVar23;
        }
        if ((long)uVar4 < (long)uVar22) {
          uVar22 = uVar4;
        }
        if (lVar24 == lVar21) break;
        uVar25 = (uVar4 - uVar22 & 0xfffffffffffffffe) + uVar22;
        if (uVar22 == 1) {
          dVar27 = 0.0;
          lVar2 = *(long *)(local_100 + 8);
          lVar11 = *(long *)local_100 + lVar21 * lVar2 * 8;
          if ((lVar2 != 0) &&
             (dVar27 = *(double *)local_80 * *(double *)(*(long *)local_100 + lVar21 * lVar2 * 8),
             1 < lVar2)) {
            pdVar17 = (double *)(lVar11 + 8);
            pMVar13 = local_80;
            do {
              pMVar13 = pMVar13 + (long)pPStack_78 * 8;
              pdVar19 = pdVar17 + 1;
              dVar27 = dVar27 + *pdVar17 * *(double *)pMVar13;
              pdVar17 = pdVar19;
            } while (pdVar19 != (double *)(lVar11 + lVar2 * 8));
          }
          *(double *)(lVar1 + lVar20 * 8) = *(double *)(lVar1 + lVar20 * 8) + dVar27;
        }
        lVar20 = lVar20 + uVar4;
      }
    }
    free(local_80);
    lVar14 = *(long *)(param_3 + 0x10);
    if (lVar14 == 1) goto LAB_00249c9c;
LAB_002499bc:
    local_170 = (Matrix *)0x0;
    local_168 = (PlainObjectBase<Eigen::Matrix<double,_1,_1,0,_1,_1>> *)0x0;
    local_160 = 0;
    local_158 = param_3;
    if (lVar14 != 0 || pPStack_180 != (PlainObjectBase<Eigen::Matrix<double,_1,_1,0,_1,_1>> *)0x0) {
      Eigen::PlainObjectBase<Eigen::Matrix<double,-1,-1,0,-1,-1>>::resize
                ((PlainObjectBase<Eigen::Matrix<double,_1,_1,0,_1,_1>> *)&local_170,lVar14,
                 (long)pPStack_180);
    }
    Eigen::internal::
    generic_product_impl<Eigen::Transpose<Eigen::Matrix<double,-1,-1,0,-1,-1>const>,Eigen::Matrix<double,-1,-1,0,-1,-1>,Eigen::DenseShape,Eigen::DenseShape,8>
    ::evalTo<Eigen::Matrix<double,_1,_1,0,_1,_1>>
              ((Matrix *)&local_170,(Transpose *)&local_158,(Matrix *)local_150);
    local_80 = *(Matrix **)param_4;
    local_e0 = local_170;
    local_d8 = local_168;
    pPStack_78 = (PlainObjectBase<Eigen::Matrix<double,_1,_1,0,_1,_1>> *)0x1;
    Eigen::internal::
    general_matrix_vector_product<long,double,Eigen::internal::const_blas_data_mapper<double,long,0>,0,false,double,Eigen::internal::const_blas_data_mapper<double,long,1>,false,0>
    ::run((long)local_168,local_160,(const_blas_data_mapper *)&local_e0,
          (const_blas_data_mapper *)&local_80,*(double **)param_2,1,-1.0);
    free(local_170);
  }
  free(local_190);
LAB_00249824:
  if (local_8 - ___stack_chk_guard == 0) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
}

