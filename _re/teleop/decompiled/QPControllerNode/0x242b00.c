// marvin_qp_controller::QpControllerCore::solve_qp_daqp

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* marvin_qp_controller::QpControllerCore::solve_qp_daqp(Eigen::Matrix<double, -1, -1, 0, -1, -1>&,
   Eigen::Matrix<double, -1, 1, 0, -1, 1>&, Eigen::Matrix<double, -1, -1, 0, -1, -1> const&,
   Eigen::Matrix<double, -1, 1, 0, -1, 1> const&, Eigen::Matrix<double, -1, 1, 0, -1, 1>&) */

undefined8 __thiscall
marvin_qp_controller::QpControllerCore::solve_qp_daqp
          (QpControllerCore *this,Matrix *param_1,Matrix *param_2,Matrix *param_3,Matrix *param_4,
          Matrix *param_5)

{
  undefined1 (*pauVar1) [16];
  undefined1 (*pauVar2) [16];
  double *pdVar3;
  undefined1 auVar4 [16];
  long lVar5;
  undefined8 *puVar6;
  undefined8 *puVar7;
  double *pdVar8;
  char *pcVar9;
  ostream *poVar10;
  double *__ptr;
  void *pvVar11;
  double *pdVar12;
  undefined8 *puVar13;
  undefined8 *puVar14;
  ulong uVar15;
  undefined1 (*pauVar16) [16];
  double *pdVar17;
  undefined8 *puVar18;
  ulong uVar19;
  double *pdVar20;
  long lVar21;
  long lVar22;
  size_t __size;
  ulong uVar23;
  undefined8 *__ptr_00;
  void *__ptr_01;
  undefined8 uVar24;
  double dVar25;
  double dVar26;
  undefined1 auVar27 [16];
  double dVar28;
  undefined1 auVar29 [16];
  double dVar30;
  double dVar31;
  char local_139;
  QpControllerCore *local_138;
  void *local_130;
  long local_128;
  void *local_120;
  void *pvStack_118;
  undefined8 local_110;
  undefined8 uStack_108;
  undefined8 local_100;
  undefined8 uStack_f8;
  undefined8 local_f0;
  undefined8 uStack_e8;
  undefined4 local_e0;
  undefined4 uStack_dc;
  undefined8 local_d8;
  undefined8 uStack_d0;
  undefined8 uStack_c8;
  undefined8 *local_c0;
  undefined8 *local_b8;
  double *pdStack_b0;
  undefined8 uStack_a8;
  undefined8 uStack_a0;
  undefined8 local_98;
  undefined1 auStack_90 [44];
  undefined4 local_64;
  double local_20;
  double dStack_18;
  long local_8;
  
  lVar21 = *(long *)(param_3 + 8);
  local_8 = ___stack_chk_guard;
  lVar22 = *(long *)(param_3 + 0x10);
  if (lVar21 != 0 && lVar22 != 0) {
    lVar5 = 0;
    if (lVar22 != 0) {
      lVar5 = 0x7fffffffffffffff / lVar22;
    }
    if (lVar5 < lVar21) goto LAB_00243040;
  }
  lVar5 = lVar21 * lVar22;
  __ptr_00 = (undefined8 *)0x0;
  if ((0 < lVar5) &&
     ((0x1fffffffffffffff < lVar5 || (__ptr_00 = malloc(lVar5 * 8), __ptr_00 == (undefined8 *)0x0)))
     ) {
LAB_00243040:
                    /* WARNING: Subroutine does not return */
    Eigen::internal::throw_std_bad_alloc();
  }
  puVar18 = *(undefined8 **)param_3;
  if (lVar21 < 1) {
    puVar18 = (undefined8 *)0x0;
    uVar23 = *(ulong *)(param_4 + 8);
  }
  else {
    if (0 < lVar22) {
      lVar5 = 0;
      puVar7 = __ptr_00;
      do {
        puVar7 = puVar7 + lVar22;
        puVar6 = puVar18;
        puVar13 = puVar7 + -lVar22;
        do {
          uVar24 = *puVar6;
          puVar6 = puVar6 + lVar21;
          puVar14 = puVar13 + 1;
                    /* try { // try from 00242bb0 to 00342bb3 has its CatchHandler @ 00243644 */
          *puVar13 = uVar24;
          puVar13 = puVar14;
        } while (puVar7 != puVar14);
                    /* try { // try from 00242bbc to 00342bbf has its CatchHandler @ 00243578 */
        lVar5 = lVar5 + 1;
        puVar18 = puVar18 + 1;
                    /* try { // try from 00242bc8 to 00342be7 has its CatchHandler @ 00243570 */
      } while (lVar21 != lVar5);
    }
    if (0x1fffffffffffffff < lVar21) {
                    /* WARNING: Subroutine does not return */
                    /* try { // try from 002432d8 to 003432db has its CatchHandler @ 0024363c */
      Eigen::internal::throw_std_bad_alloc();
    }
    __size = lVar21 * 8;
    puVar18 = malloc(__size);
    if (puVar18 == (undefined8 *)0x0) {
                    /* WARNING: Subroutine does not return */
      Eigen::internal::throw_std_bad_alloc();
    }
    uVar23 = (__size - 8 >> 3) + 1;
    puVar7 = puVar18;
    if (__size == 8) {
LAB_00242c34:
      *puVar7 = 0x46293e5939a08cea;
    }
    else {
      do {
        puVar6 = puVar7 + 2;
        puVar7[1] = 0x46293e5939a08cea;
        *puVar7 = 0x46293e5939a08cea;
        puVar7 = puVar6;
      } while (puVar18 + (uVar23 & 0xfffffffffffffffe) != puVar6);
      puVar7 = puVar18 + (uVar23 & 0xfffffffffffffffe);
      if ((uVar23 & 0xfffffffffffffffe) != uVar23) goto LAB_00242c34;
    }
    uVar23 = *(ulong *)(param_4 + 8);
  }
  __ptr = (double *)0x0;
  if (0 < (long)uVar23) {
                    /* try { // try from 00242fc8 to 00342fcb has its CatchHandler @ 00243404 */
    if (0x1fffffffffffffff < (long)uVar23) {
                    /* WARNING: Subroutine does not return */
      Eigen::internal::throw_std_bad_alloc();
    }
    __ptr = malloc(uVar23 << 3);
    if (__ptr == (double *)0x0) {
                    /* WARNING: Subroutine does not return */
      Eigen::internal::throw_std_bad_alloc();
    }
  }
  uVar15 = uVar23 - ((long)uVar23 >> 0x3f) & 0xfffffffffffffffe;
                    /* try { // try from 00242c5c to 00342c5f has its CatchHandler @ 00243534 */
  lVar22 = (long)uVar23 / 2;
  pdVar20 = *(double **)param_4;
  if (0 < (long)uVar15) {
    pdVar12 = pdVar20;
    pdVar17 = __ptr;
    do {
      pdVar8 = pdVar12 + 2;
      dVar25 = *pdVar12;
      pdVar17[1] = -pdVar12[1];
      *pdVar17 = -dVar25;
      pdVar12 = pdVar8;
      pdVar17 = pdVar17 + 2;
    } while (pdVar20 + uVar15 != pdVar8);
  }
  if (uVar23 != uVar15 && (long)uVar23 % 2 < 0 == SBORROW8(uVar23,uVar15)) {
    uVar19 = -(uVar23 & 1);
    if (-1 < (long)uVar23) {
      uVar19 = uVar23 & 1;
    }
    if (pdVar20 + lVar22 * 2 + 1 == __ptr + lVar22 * 2 || uVar19 - 1 < 5) {
      do {
        __ptr[uVar15] = -pdVar20[uVar15];
        uVar19 = uVar15 + 1;
        if (uVar23 == uVar19) break;
                    /* try { // try from 00242e60 to 00342e63 has its CatchHandler @ 002435f0 */
        __ptr[uVar19] = -pdVar20[uVar19];
        uVar15 = uVar15 + 2;
                    /* try { // try from 00242e70 to 00342e73 has its CatchHandler @ 002435e8 */
      } while (uVar23 != uVar15);
    }
    else {
      lVar5 = 0;
      do {
        pdVar12 = (double *)((long)pdVar20 + lVar5 + lVar22 * 0x10);
        dVar25 = *pdVar12;
        pdVar17 = (double *)((long)(__ptr + lVar22 * 2) + lVar5);
        pdVar17[1] = -pdVar12[1];
        *pdVar17 = -dVar25;
        lVar5 = lVar5 + 0x10;
      } while ((uVar19 >> 1) * 0x10 - lVar5 != 0);
      lVar22 = (uVar19 & 0xfffffffffffffffe) + uVar15;
      if ((uVar19 & 0xfffffffffffffffe) != uVar19) {
                    /* try { // try from 00242d0c to 00342d0f has its CatchHandler @ 002436ec */
        __ptr[lVar22] = -pdVar20[lVar22];
      }
    }
  }
  lVar5 = (long)*(int *)(this + 0x104);
                    /* try { // try from 00242d18 to 00342d1b has its CatchHandler @ 002436cc */
  local_130 = (void *)0x0;
  local_128 = 0;
  pvVar11 = local_130;
  lVar22 = local_128;
  if (((lVar5 != 0) && (lVar22 = lVar5, 0 < lVar5)) &&
     (pvVar11 = calloc(lVar5 << 3,1), pvVar11 == (void *)0x0)) {
                    /* WARNING: Subroutine does not return */
                    /* try { // try from 002432f4 to 003432f7 has its CatchHandler @ 00243570 */
    Eigen::internal::throw_std_bad_alloc();
  }
  local_128 = lVar22;
  local_130 = pvVar11;
  pvVar11 = local_130;
  lVar22 = *(long *)(param_3 + 8);
                    /* try { // try from 00242d3c to 00342d73 has its CatchHandler @ 0024363c */
  __ptr_01 = (void *)0x0;
  if (0 < lVar22) {
    if (0x1fffffffffffffff < lVar22) {
                    /* WARNING: Subroutine does not return */
      Eigen::internal::throw_std_bad_alloc();
    }
    __ptr_01 = calloc(lVar22 << 3,1);
    if (__ptr_01 == (void *)0x0) {
                    /* WARNING: Subroutine does not return */
      Eigen::internal::throw_std_bad_alloc();
    }
  }
  local_110 = 0;
  uStack_108 = 0;
  local_100 = 0;
  uStack_f8 = 0;
  local_f0 = 0;
  uStack_e8 = 0;
  local_120 = pvVar11;
  pvStack_118 = __ptr_01;
  daqp_default_settings(auStack_90);
  local_c0 = __ptr_00;
  if (lVar21 == 0) {
    local_c0 = (undefined8 *)0x0;
  }
  uStack_d0 = *(undefined8 *)param_1;
  uStack_c8 = *(undefined8 *)param_2;
  local_98 = 0;
  local_d8 = 0;
  local_e0 = *(undefined4 *)(this + 0x104);
  uStack_a0 = 0;
  uStack_a8 = 0;
  uStack_dc = (undefined4)*(undefined8 *)(param_3 + 8);
                    /* try { // try from 00242db4 to 00342db7 has its CatchHandler @ 00243618 */
  local_64 = 100;
  local_b8 = puVar18;
  pdStack_b0 = __ptr;
  daqp_quadprog(&local_120,&local_e0,auStack_90);
  if (0 < (int)local_100) {
    Eigen::internal::
    call_dense_assignment_loop<Eigen::Matrix<double,_1,1,0,_1,1>,Eigen::Matrix<double,_1,1,0,_1,1>,Eigen::internal::assign_op<double,double>>
              (param_5,(Matrix *)&local_130,(assign_op *)&local_138);
    uVar24 = 1;
    pvVar11 = local_130;
    goto LAB_00242de0;
  }
  pcVar9 = getenv("QP_DEBUG_SOLVE");
  if (pcVar9 == (char *)0x0) {
    uVar24 = 0;
    goto LAB_00242de0;
  }
                    /* try { // try from 00242e94 to 00342e97 has its CatchHandler @ 00243694 */
  std::__ostream_insert<char,std::char_traits<char>>
            ((ostream *)&std::cerr,"[DBG] daqp exitflag=",0x14);
  poVar10 = (ostream *)std::ostream::operator<<((ostream *)&std::cerr,(int)local_100);
  std::__ostream_insert<char,std::char_traits<char>>(poVar10," H_norm=",8);
                    /* try { // try from 00242ec0 to 00342ec3 has its CatchHandler @ 0024368c */
  dVar25 = 0.0;
  uVar23 = *(long *)(param_1 + 8) * *(long *)(param_1 + 0x10);
  if (uVar23 == 0) {
LAB_00242ed0:
    dVar25 = SQRT(dVar25);
  }
  else {
    pdVar20 = *(double **)param_1;
    if (uVar23 + 1 < 3) {
      dVar25 = *pdVar20 * *pdVar20;
    }
    else {
      uVar15 = uVar23 - ((long)uVar23 >> 0x3f) & 0xfffffffffffffffe;
      dVar25 = *pdVar20 * *pdVar20;
      dVar30 = pdVar20[1] * pdVar20[1];
      if (2 < (long)uVar15) {
        uVar19 = uVar23 + 3;
        if (-1 < (long)uVar23) {
          uVar19 = uVar23;
        }
        dVar26 = pdVar20[2] * pdVar20[2];
        dVar28 = pdVar20[3] * pdVar20[3];
        uVar19 = uVar19 & 0xfffffffffffffffc;
        if (4 < (long)uVar19) {
          pdVar12 = pdVar20 + 4;
          do {
            pdVar3 = pdVar12 + 1;
            dVar31 = *pdVar12;
            pdVar17 = pdVar12 + 2;
            pdVar8 = pdVar12 + 3;
            pdVar12 = pdVar12 + 4;
            dVar25 = dVar25 + dVar31 * dVar31;
            dVar30 = dVar30 + *pdVar3 * *pdVar3;
            dVar26 = dVar26 + *pdVar17 * *pdVar17;
            dVar28 = dVar28 + *pdVar8 * *pdVar8;
          } while (pdVar20 + uVar19 != pdVar12);
        }
        dVar25 = dVar25 + dVar26;
        dVar30 = dVar30 + dVar28;
        if ((long)uVar19 < (long)uVar15) {
          dVar28 = (pdVar20 + uVar19)[1];
          dVar26 = pdVar20[uVar19];
          dVar25 = dVar25 + dVar26 * dVar26;
          dVar30 = dVar30 + dVar28 * dVar28;
        }
      }
      dVar25 = dVar25 + dVar30;
      if ((long)uVar23 % 2 != 0 && (long)uVar23 % 2 < 0 == SBORROW8(uVar23,uVar15)) {
        pdVar12 = pdVar20 + uVar15;
        do {
          pdVar17 = pdVar12 + 1;
          dVar25 = dVar25 + *pdVar12 * *pdVar12;
          pdVar12 = pdVar17;
        } while (pdVar20 + uVar23 != pdVar17);
      }
    }
    if (0.0 <= dVar25) goto LAB_00242ed0;
    dVar25 = sqrt(dVar25);
  }
  poVar10 = std::ostream::_M_insert<double>(dVar25);
                    /* try { // try from 00242ee0 to 00342ee3 has its CatchHandler @ 002436c4 */
  std::__ostream_insert<char,std::char_traits<char>>(poVar10," g_norm=",8);
  dVar25 = 0.0;
  uVar23 = *(ulong *)(param_2 + 8);
  if (uVar23 == 0) {
LAB_00242f00:
    dVar25 = SQRT(dVar25);
  }
  else {
    pdVar20 = *(double **)param_2;
    if (uVar23 + 1 < 3) {
                    /* try { // try from 00243268 to 0034326b has its CatchHandler @ 0024383c */
      dVar25 = *pdVar20 * *pdVar20;
    }
    else {
      uVar15 = uVar23 - ((long)uVar23 >> 0x3f) & 0xfffffffffffffffe;
      dVar25 = *pdVar20 * *pdVar20;
      dVar30 = pdVar20[1] * pdVar20[1];
      if (2 < (long)uVar15) {
        uVar19 = uVar23 + 3;
        if (-1 < (long)uVar23) {
          uVar19 = uVar23;
        }
        dVar26 = pdVar20[2] * pdVar20[2];
        dVar28 = pdVar20[3] * pdVar20[3];
        uVar19 = uVar19 & 0xfffffffffffffffc;
        if (4 < (long)uVar19) {
          pdVar12 = pdVar20 + 4;
          do {
            pdVar3 = pdVar12 + 1;
            dVar31 = *pdVar12;
            pdVar17 = pdVar12 + 2;
            pdVar8 = pdVar12 + 3;
            pdVar12 = pdVar12 + 4;
            dVar25 = dVar25 + dVar31 * dVar31;
            dVar30 = dVar30 + *pdVar3 * *pdVar3;
            dVar26 = dVar26 + *pdVar17 * *pdVar17;
            dVar28 = dVar28 + *pdVar8 * *pdVar8;
          } while (pdVar20 + uVar19 != pdVar12);
        }
        dVar25 = dVar25 + dVar26;
        dVar30 = dVar30 + dVar28;
        if ((long)uVar19 < (long)uVar15) {
          dVar28 = (pdVar20 + uVar19)[1];
          dVar26 = pdVar20[uVar19];
          dVar25 = dVar25 + dVar26 * dVar26;
          dVar30 = dVar30 + dVar28 * dVar28;
        }
      }
      dVar25 = dVar25 + dVar30;
      if (uVar23 != uVar15 && (long)uVar23 % 2 < 0 == SBORROW8(uVar23,uVar15)) {
        pdVar12 = pdVar20 + uVar15;
        do {
          pdVar17 = pdVar12 + 1;
          dVar25 = dVar25 + *pdVar12 * *pdVar12;
          pdVar12 = pdVar17;
        } while (pdVar20 + uVar23 != pdVar17);
      }
    }
    if (0.0 <= dVar25) goto LAB_00242f00;
    dVar25 = sqrt(dVar25);
  }
  poVar10 = std::ostream::_M_insert<double>(dVar25);
                    /* try { // try from 00242f18 to 00342f1b has its CatchHandler @ 0024352c */
  std::__ostream_insert<char,std::char_traits<char>>(poVar10," CI_rows=",9);
  poVar10 = std::ostream::_M_insert<long>((long)poVar10);
  std::__ostream_insert<char,std::char_traits<char>>(poVar10," ci0_min=",9);
  pauVar1 = *(undefined1 (**) [16])param_4;
  uVar23 = *(ulong *)(param_4 + 8);
  if (uVar23 + 1 < 3) {
    dVar25 = *(double *)*pauVar1;
  }
  else {
    uVar15 = uVar23 - ((long)uVar23 >> 0x3f) & 0xfffffffffffffffe;
    auVar27 = *pauVar1;
    if (2 < (long)uVar15) {
      uVar19 = uVar23 + 3;
      if (-1 < (long)uVar23) {
        uVar19 = uVar23;
      }
      uVar19 = uVar19 & 0xfffffffffffffffc;
      auVar29 = pauVar1[1];
                    /* try { // try from 0024306c to 0034307f has its CatchHandler @ 002433b8 */
      if (4 < (long)uVar19) {
        pauVar16 = pauVar1 + 2;
        do {
          auVar4 = *pauVar16;
          pauVar2 = pauVar16 + 1;
          pauVar16 = pauVar16 + 2;
          auVar27 = NEON_fmin(auVar27,auVar4,8);
          auVar29 = NEON_fmin(auVar29,*pauVar2,8);
        } while ((undefined1 (*) [16])(*pauVar1 + uVar19 * 8) != pauVar16);
      }
      auVar27 = NEON_fmin(auVar27,auVar29,8);
      if ((long)uVar19 < (long)uVar15) {
        auVar27 = NEON_fmin(auVar27,*(undefined1 (*) [16])(*pauVar1 + uVar19 * 8),8);
      }
    }
    dStack_18 = auVar27._8_8_;
    local_20 = auVar27._0_8_;
    dVar25 = local_20;
    if (dStack_18 < local_20) {
      dVar25 = dStack_18;
    }
    if ((long)uVar15 < (long)uVar23) {
                    /* try { // try from 002430b8 to 003430bb has its CatchHandler @ 002436b4 */
      pdVar20 = (double *)(*pauVar1 + uVar15 * 8);
      do {
                    /* try { // try from 002430c8 to 003430cb has its CatchHandler @ 0024369c */
        if (*pdVar20 < dVar25) {
          dVar25 = *pdVar20;
        }
        pdVar20 = pdVar20 + 1;
      } while (pdVar20 != (double *)(*pauVar1 + uVar23 * 8));
    }
  }
  poVar10 = std::ostream::_M_insert<double>(dVar25);
  std::__ostream_insert<char,std::char_traits<char>>(poVar10," q_=",4);
  local_138 = this + 0x1f48;
  poVar10 = Eigen::operator<<(poVar10,(DenseBase *)&local_138);
  local_139 = '\n';
  std::__ostream_insert<char,std::char_traits<char>>(poVar10,&local_139,1);
  uVar24 = 0;
  pvVar11 = local_130;
LAB_00242de0:
  free(__ptr_01);
  free(pvVar11);
  free(__ptr);
  free(puVar18);
  free(__ptr_00);
  if (local_8 - ___stack_chk_guard != 0) {
                    /* WARNING: Subroutine does not return */
    __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
  }
  return uVar24;
}

