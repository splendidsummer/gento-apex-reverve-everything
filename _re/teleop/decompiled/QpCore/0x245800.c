// marvin_qp_controller::QpControllerCore::build_constraints

/* WARNING: Removing unreachable block (ram,0x00245ed4) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* marvin_qp_controller::QpControllerCore::build_constraints(Eigen::Matrix<double, -1, -1, 0, -1,
   -1>&, Eigen::Matrix<double, -1, 1, 0, -1, 1>&) */

void __thiscall
marvin_qp_controller::QpControllerCore::build_constraints
          (QpControllerCore *this,Matrix *param_1,Matrix *param_2)

{
  ulong uVar1;
  QpControllerCore QVar2;
  int iVar3;
  undefined8 *puVar4;
  undefined8 *puVar5;
  double *pdVar6;
  void *pvVar7;
  long lVar8;
  double *pdVar9;
  invalid_argument *piVar10;
  ulong uVar11;
  ulong *puVar12;
  double *pdVar13;
  undefined8 *puVar15;
  undefined8 *puVar16;
  undefined8 *puVar18;
  double *pdVar19;
  long lVar20;
  double *pdVar21;
  ulong *puVar22;
  long lVar23;
  long lVar24;
  ulong uVar25;
  undefined8 *puVar26;
  long *plVar27;
  undefined8 *puVar28;
  ulong *puVar29;
  ulong *puVar30;
  double *pdVar31;
  size_t sVar32;
  long lVar33;
  ulong uVar34;
  long lVar35;
  double *pdVar36;
  QpControllerCore *pQVar37;
  double *pdVar38;
  double dVar39;
  undefined8 uVar40;
  double dVar41;
  void *pvVar42;
  void *pvVar43;
  double dVar44;
  double *local_348;
  double local_2f8;
  void *local_2f0;
  double *local_2e8;
  double *local_2e0;
  double *local_2d8;
  undefined8 *local_2d0;
  undefined8 *puStack_2c8;
  undefined8 *local_2c0;
  void *local_2b0;
  double *pdStack_2a8;
  double *local_2a0;
  double *local_290;
  double *local_288;
  long local_280;
  double local_250;
  double dStack_248;
  double local_240;
  undefined8 uStack_238;
  undefined8 local_230;
  undefined8 uStack_228;
  undefined8 uStack_220;
  undefined8 uStack_218;
  undefined8 local_210;
  undefined8 local_208;
  undefined8 uStack_200;
  undefined8 local_1f8;
  double local_1f0;
  double dStack_1e8;
  double local_1e0;
  undefined8 uStack_1d8;
  undefined8 local_1d0;
  undefined8 uStack_1c8;
  undefined8 uStack_1c0;
  undefined8 uStack_1b8;
  undefined8 local_1b0;
  undefined8 local_1a8;
  undefined8 uStack_1a0;
  undefined8 local_198;
  double local_190;
  double dStack_188;
  double local_180;
  undefined8 uStack_178;
  undefined8 local_170;
  undefined8 uStack_168;
  undefined8 local_160;
  undefined8 uStack_158;
  undefined8 local_150;
  undefined8 local_148;
  undefined8 uStack_140;
  undefined8 local_138;
  long local_8;
  double *pdVar14;
  undefined8 *puVar17;
  
                    /* try { // try from 0024582c to 0034585b has its CatchHandler @ 002459f4 */
  uVar11 = (ulong)*(uint *)(this + 0x104);
  local_8 = ___stack_chk_guard;
  puStack_2c8 = (undefined8 *)0x0;
  local_2d0 = (undefined8 *)0x0;
  local_2c0 = (undefined8 *)0x0;
  pdStack_2a8 = (double *)0x0;
  local_2b0 = (void *)0x0;
  local_2a0 = (double *)0x0;
  if (0 < (int)*(uint *)(this + 0x104)) {
    puVar26 = (undefined8 *)0x0;
                    /* try { // try from 00245880 to 00345883 has its CatchHandler @ 002459f0 */
    uVar25 = 0;
    do {
      dVar41 = 0.0;
      iVar3 = (int)uVar25;
      lVar20 = *(long *)(this + 0x1f50);
      if (iVar3 < (int)(*(long *)(this + 0x1fc0) - *(long *)(this + 0x1fb8) >> 3)) {
        dVar41 = *(double *)(*(long *)(this + 0x1fb8) + (long)puVar26) * *(double *)(this + 0x2080);
      }
                    /* try { // try from 002458c0 to 003458c3 has its CatchHandler @ 002459d8 */
                    /* try { // try from 002458cc to 003458cf has its CatchHandler @ 002459e8 */
      if (((iVar3 < *(int *)(this + 0x1fe8)) || (*(int *)(this + 0x1fec) <= iVar3)) &&
         ((1L << (uVar25 & 0x3f) & *(ulong *)(*(long *)(this + 0x1ff0) + ((long)uVar25 >> 6) * 8))
          == 0)) {
                    /* try { // try from 00245eb4 to 00345ef3 has its CatchHandler @ 00246144 */
        if (0.0 < dVar41) {
          if ((*(int *)(this + 0x2018) <= iVar3) && (iVar3 < *(int *)(this + 0x201c))) {
            dVar41 = dVar41 * *(double *)(this + 0x2020);
          }
          pvVar43 = (void *)(dVar41 * *(double *)(*(long *)(this + 0x1fd0) + (long)puVar26));
          if ((double)pvVar43 <= 1.79769313486232e+308) {
            pvVar7 = (void *)-(double)pvVar43;
          }
          else if ((double)pvVar43 <= 1.79769313486232e+308) {
            pvVar7 = (void *)-(double)pvVar43;
            pvVar43 = (void *)0x7ff0000000000000;
          }
          else {
            pvVar7 = (void *)0xfff0000000000000;
            pvVar43 = (void *)0x7ff0000000000000;
          }
          pvVar42 = pvVar7;
          if ((long)uVar25 < lVar20) goto LAB_002458e8;
LAB_00245920:
          pvVar42 = pvVar43;
          if ((double)pvVar7 <= (double)pvVar43) {
            pvVar42 = pvVar7;
          }
          if (ABS((double)pvVar43) <= 1.79769313486232e+308) goto LAB_00245940;
          goto LAB_002459c4;
        }
        if ((long)uVar25 < lVar20) {
          pvVar43 = (void *)0x7ff0000000000000;
          pvVar42 = (void *)0xfff0000000000000;
LAB_002458e8:
                    /* try { // try from 002458f0 to 003458f3 has its CatchHandler @ 0024599c */
          dVar41 = ABS(*(double *)(*(long *)(this + 0x360) + (long)puVar26));
          pvVar7 = pvVar43;
          if (((dVar41 <= 1.79769313486232e+308) && (dVar41 < 1e+20)) &&
             (pvVar7 = (void *)((*(double *)(*(long *)(this + 0x360) + (long)puVar26) -
                                *(double *)(*(long *)(this + 0x1f48) + (long)puVar26)) /
                               *(double *)(this + 0xa0)), (double)pvVar43 <= (double)pvVar7)) {
            pvVar7 = pvVar43;
          }
          pvVar43 = pvVar7;
          dVar41 = ABS(*(double *)(*(long *)(this + 0x350) + (long)puVar26));
          pvVar7 = pvVar42;
          if (((dVar41 <= 1.79769313486232e+308) && (dVar41 < 1e+20)) &&
             (pvVar7 = (void *)-((*(double *)(*(long *)(this + 0x1f48) + (long)puVar26) -
                                 *(double *)(*(long *)(this + 0x350) + (long)puVar26)) /
                                *(double *)(this + 0xa0)), (double)pvVar7 <= (double)pvVar42)) {
            pvVar7 = pvVar42;
          }
          goto LAB_00245920;
        }
      }
      else {
        pvVar42 = (void *)0x0;
        pvVar43 = (void *)0x0;
        if ((long)uVar25 < lVar20) goto LAB_002458e8;
LAB_00245940:
        uVar34 = -(uVar11 >> 0x1f) & 0xfffffff800000000 | uVar11 << 3;
        pdVar36 = (double *)(long)(int)uVar11;
        local_288 = (double *)0x0;
                    /* try { // try from 00245954 to 00345957 has its CatchHandler @ 002459f4 */
        pdVar6 = calloc(uVar34,1);
        puVar28 = puStack_2c8;
                    /* catch() { ... } // from try @ 0024593c with catch @ 00245958 */
        if (pdVar6 == (double *)0x0) {
                    /* WARNING: Subroutine does not return */
          Eigen::internal::throw_std_bad_alloc();
        }
        *(undefined8 *)((long)pdVar6 + (long)puVar26) = 0xbff0000000000000;
        local_2f0 = pvVar43;
        local_290 = pdVar6;
        local_288 = pdVar36;
        if (puStack_2c8 == local_2c0) {
          std::
          vector<Eigen::Matrix<double,-1,1,0,-1,1>,std::allocator<Eigen::Matrix<double,-1,1,0,-1,1>>>
          ::_M_realloc_insert<Eigen::Matrix<double,_1,1,0,_1,1>const&>
                    ((vector<Eigen::Matrix<double,_1,1,0,_1,1>,std::allocator<Eigen::Matrix<double,_1,1,0,_1,1>>>
                      *)&local_2d0,puStack_2c8,&local_290);
          pdVar6 = local_290;
          if (pdStack_2a8 == local_2a0) goto LAB_0024660c;
LAB_002459b0:
          *pdStack_2a8 = (double)pvVar43;
                    /* catch() { ... } // from try @ 0024573c with catch @ 002459b4 */
          pdStack_2a8 = pdStack_2a8 + 1;
        }
        else {
                    /* try { // try from 00245980 to 0034599b has its CatchHandler @ 00245470 */
          pvVar7 = malloc(uVar34);
                    /* catch() { ... } // from try @ 00245530 with catch @ 00245984 */
          if (pvVar7 == (void *)0x0) {
                    /* WARNING: Subroutine does not return */
                    /* catch() { ... } // from try @ 00246994 with catch @ 00246ce8
                       catch() { ... } // from try @ 00246c84 with catch @ 00246ce8 */
            Eigen::internal::throw_std_bad_alloc();
          }
          *puVar28 = pvVar7;
          puVar28[1] = pdVar36;
          memcpy(pvVar7,pdVar6,uVar34);
                    /* catch() { ... } // from try @ 002458f0 with catch @ 0024599c */
          puStack_2c8 = puVar28 + 2;
          if (pdStack_2a8 != local_2a0) goto LAB_002459b0;
LAB_0024660c:
          std::vector<double,std::allocator<double>>::_M_realloc_insert<double_const&>
                    ((vector<double,std::allocator<double>> *)&local_2b0,pdStack_2a8,&local_2f0);
        }
        free(pdVar6);
        uVar11 = (ulong)*(uint *)(this + 0x104);
LAB_002459c4:
        if (ABS((double)pvVar42) <= 1.79769313486232e+308) {
          local_290 = (double *)0x0;
          local_288 = (double *)0x0;
          pdVar6 = (double *)(long)(int)uVar11;
                    /* catch() { ... } // from try @ 00245700 with catch @ 002459d8
                       catch() { ... } // from try @ 002458c0 with catch @ 002459d8 */
          puVar28 = local_2c0;
          if (pdVar6 == (double *)0x0) {
                    /* catch() { ... } // from try @ 002456b0 with catch @ 002459e4 */
            local_2e0 = (double *)-(double)pvVar42;
                    /* catch() { ... } // from try @ 0024565c with catch @ 002459e8
                       catch() { ... } // from try @ 0024578c with catch @ 002459e8
                       catch() { ... } // from try @ 002458cc with catch @ 002459e8 */
            *puVar26 = 0x3ff0000000000000;
                    /* catch() { ... } // from try @ 00245880 with catch @ 002459f0 */
                    /* catch() { ... } // from try @ 0024582c with catch @ 002459f4
                       catch() { ... } // from try @ 00245954 with catch @ 002459f4 */
            if (puStack_2c8 == local_2c0) goto LAB_002459fc;
                    /* catch() { ... } // from try @ 00246628 with catch @ 00246798 */
                    /* catch() { ... } // from try @ 002465c4 with catch @ 0024679c
                       catch() { ... } // from try @ 002466fc with catch @ 0024679c */
            *puStack_2c8 = 0;
            puStack_2c8[1] = 0;
            puVar28 = puStack_2c8;
                    /* catch() { ... } // from try @ 0024687c with catch @ 002467a4
                       catch() { ... } // from try @ 00246d08 with catch @ 002467a4
                       catch() { ... } // from try @ 00246e44 with catch @ 002467a4 */
LAB_00246680:
            puStack_2c8 = puVar28 + 2;
            if (pdStack_2a8 == local_2a0) goto LAB_00246694;
LAB_00245a1c:
            *pdStack_2a8 = -(double)pvVar42;
            pdVar6 = local_290;
            pdStack_2a8 = pdStack_2a8 + 1;
          }
          else {
            if ((long)pdVar6 < 1) {
              local_2e0 = (double *)-(double)pvVar42;
                    /* try { // try from 00246498 to 003464a3 has its CatchHandler @ 00246780 */
              *puVar26 = 0x3ff0000000000000;
              local_288 = pdVar6;
              if (puStack_2c8 != local_2c0) {
                    /* WARNING: Subroutine does not return */
                Eigen::internal::throw_std_bad_alloc();
              }
            }
            else {
              sVar32 = (long)pdVar6 << 3;
                    /* try { // try from 00246628 to 0034662b has its CatchHandler @ 00246798 */
              pdVar36 = calloc(sVar32,1);
              puVar28 = puStack_2c8;
              if (pdVar36 == (double *)0x0) {
                    /* WARNING: Subroutine does not return */
                    /* catch() { ... } // from try @ 00246c20 with catch @ 00246d50 */
                Eigen::internal::throw_std_bad_alloc();
              }
              local_2e0 = (double *)-(double)pvVar42;
              *(undefined8 *)((long)pdVar36 + (long)puVar26) = 0x3ff0000000000000;
              local_290 = pdVar36;
              local_288 = pdVar6;
              if (local_2c0 != puStack_2c8) {
                pvVar43 = malloc(sVar32);
                    /* try { // try from 00246668 to 0034666b has its CatchHandler @ 00246780 */
                if (pvVar43 == (void *)0x0) {
                    /* WARNING: Subroutine does not return */
                  Eigen::internal::throw_std_bad_alloc();
                }
                *puVar28 = pvVar43;
                puVar28[1] = pdVar6;
                    /* try { // try from 00246674 to 00346677 has its CatchHandler @ 00246790 */
                memcpy(pvVar43,pdVar36,sVar32);
                goto LAB_00246680;
              }
            }
LAB_002459fc:
            local_2e0 = (double *)-(double)pvVar42;
                    /* catch() { ... } // from try @ 00245ad8 with catch @ 00245a00
                       catch() { ... } // from try @ 002460ec with catch @ 00245a00
                       catch() { ... } // from try @ 002461f0 with catch @ 00245a00 */
            std::
            vector<Eigen::Matrix<double,-1,1,0,-1,1>,std::allocator<Eigen::Matrix<double,-1,1,0,-1,1>>>
            ::_M_realloc_insert<Eigen::Matrix<double,_1,1,0,_1,1>const&>
                      ((vector<Eigen::Matrix<double,_1,1,0,_1,1>,std::allocator<Eigen::Matrix<double,_1,1,0,_1,1>>>
                        *)&local_2d0,puVar28,&local_290);
            if (pdStack_2a8 != local_2a0) goto LAB_00245a1c;
LAB_00246694:
            pdVar6 = local_290;
                    /* try { // try from 00246698 to 0034669b has its CatchHandler @ 00246744 */
            std::vector<double,std::allocator<double>>::_M_realloc_insert<double_const&>
                      ((vector<double,std::allocator<double>> *)&local_2b0,pdStack_2a8,&local_2e0);
          }
          free(pdVar6);
          uVar11 = (ulong)*(uint *)(this + 0x104);
        }
      }
      uVar25 = uVar25 + 1;
      puVar26 = puVar26 + 1;
    } while ((int)uVar25 < (int)uVar11);
  }
  plVar27 = *(long **)(this + 8000);
  if (plVar27 != (long *)0x0) {
    puVar29 = *(ulong **)(this + 0x1f10);
    puVar22 = *(ulong **)(this + 0x1f18);
    if (puVar29 != puVar22) {
      pQVar37 = this + 0x1ef0;
      if (*(long *)pQVar37 == 0) {
        uVar11 = (long)puVar22 - (long)puVar29 >> 4;
                    /* try { // try from 00246c20 to 00346c23 has its CatchHandler @ 00246d50 */
      }
      else {
        lVar33 = 0;
        lVar20 = 0;
        uVar11 = 0;
        do {
          while( true ) {
            lVar8 = *(long *)(this + 0x1ef8) + lVar20;
            if (*(long *)(lVar8 + 0x20) == 0) break;
            local_2e0 = (double *)(*(long *)(this + 0x608) + *(long *)(lVar8 + 0x20) * 0x60);
            local_290 = local_2e0 + 9;
                    /* try { // try from 00245ac0 to 00345ac3 has its CatchHandler @ 002461dc */
            uVar11 = uVar11 + 1;
            lVar20 = lVar20 + 0x1a0;
            local_2d8 = (double *)(lVar8 + 0x30);
            local_288 = local_2e0;
            local_280 = lVar8 + 0x78;
            pinocchio::SE3Tpl<double,0>::
            SE3Tpl<Eigen::Product<Eigen::Matrix<double,3,3,0,3,3>,Eigen::Matrix<double,3,3,0,3,3>,0>,Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double,double>,Eigen::Matrix<double,3,1,0,3,1>const,Eigen::Product<Eigen::Matrix<double,3,3,0,3,3>,Eigen::Matrix<double,3,1,0,3,1>,0>const>>
                      ((SE3Tpl<double,0> *)&local_190,(MatrixBase *)&local_2e0,
                       (MatrixBase *)&local_290);
                    /* try { // try from 00245ad8 to 00345adb has its CatchHandler @ 00245a00 */
            lVar8 = *plVar27 + lVar33;
            pdVar6 = (double *)(*plVar27 + lVar33);
            pdVar6[1] = dStack_188;
            *pdVar6 = local_190;
            lVar33 = lVar33 + 0x60;
            *(undefined8 *)(lVar8 + 0x18) = uStack_178;
            *(double *)(lVar8 + 0x10) = local_180;
            *(undefined8 *)(lVar8 + 0x28) = uStack_168;
            *(undefined8 *)(lVar8 + 0x20) = local_170;
            *(undefined8 *)(lVar8 + 0x38) = uStack_158;
            *(undefined8 *)(lVar8 + 0x30) = local_160;
            *(undefined8 *)(lVar8 + 0x40) = local_150;
            *(undefined8 *)(lVar8 + 0x50) = uStack_140;
            *(undefined8 *)(lVar8 + 0x48) = local_148;
            uVar25 = *(ulong *)pQVar37;
            *(undefined8 *)(lVar8 + 0x58) = local_138;
            if (uVar25 <= uVar11) {
              puVar22 = *(ulong **)(this + 0x1f18);
              puVar29 = *(ulong **)(this + 0x1f10);
              plVar27 = *(long **)(this + 8000);
              uVar11 = (long)puVar22 - (long)puVar29 >> 4;
              if (puVar29 != puVar22) goto LAB_00245b44;
              goto LAB_00245db8;
            }
          }
          uVar11 = uVar11 + 1;
          uVar40 = *(undefined8 *)(lVar8 + 0x30);
          lVar35 = *plVar27 + lVar33;
          lVar20 = lVar20 + 0x1a0;
          puVar26 = (undefined8 *)(*plVar27 + lVar33);
          puVar26[1] = *(undefined8 *)(lVar8 + 0x38);
          *puVar26 = uVar40;
          lVar33 = lVar33 + 0x60;
          uVar40 = *(undefined8 *)(lVar8 + 0x40);
          *(undefined8 *)(lVar35 + 0x18) = *(undefined8 *)(lVar8 + 0x48);
          *(undefined8 *)(lVar35 + 0x10) = uVar40;
          uVar40 = *(undefined8 *)(lVar8 + 0x50);
                    /* try { // try from 002463e4 to 00346413 has its CatchHandler @ 00246790 */
          *(undefined8 *)(lVar35 + 0x28) = *(undefined8 *)(lVar8 + 0x58);
          *(undefined8 *)(lVar35 + 0x20) = uVar40;
          uVar40 = *(undefined8 *)(lVar8 + 0x60);
          *(undefined8 *)(lVar35 + 0x38) = *(undefined8 *)(lVar8 + 0x68);
          *(undefined8 *)(lVar35 + 0x30) = uVar40;
          *(undefined8 *)(lVar35 + 0x40) = *(undefined8 *)(lVar8 + 0x70);
          uVar40 = *(undefined8 *)(lVar8 + 0x78);
          *(undefined8 *)(lVar35 + 0x50) = *(undefined8 *)(lVar8 + 0x80);
          *(undefined8 *)(lVar35 + 0x48) = uVar40;
          uVar25 = *(ulong *)pQVar37;
          *(undefined8 *)(lVar35 + 0x58) = *(undefined8 *)(lVar8 + 0x88);
        } while (uVar11 < uVar25);
        puVar22 = *(ulong **)(this + 0x1f18);
        puVar29 = *(ulong **)(this + 0x1f10);
        plVar27 = *(long **)(this + 8000);
        uVar11 = (long)puVar22 - (long)puVar29 >> 4;
        if (puVar29 == puVar22) goto LAB_00245db8;
      }
LAB_00245b44:
      puVar12 = (ulong *)plVar27[3];
      uVar25 = 0;
      uVar34 = 0;
      puVar30 = puVar29;
      dVar41 = INFINITY;
      while( true ) {
        dVar44 = dVar41;
        if ((1L << (uVar25 & 0x3f) & *puVar12) != 0) {
          if ((*(char *)(*(long *)(this + 0x1ef8) + *puVar30 * 0x1a0 + 0x180) == '\0') &&
             (*(char *)(*(long *)(this + 0x1ef8) + puVar30[1] * 0x1a0 + 0x180) == '\0')) {
            if (uVar11 != (plVar27[0x12] - plVar27[0x11] >> 5) * -0x3333333333333333) {
              piVar10 = (invalid_argument *)__cxa_allocate_exception(0x10);
                    /* catch() { ... } // from try @ 00246a60 with catch @ 00246d2c
                       catch() { ... } // from try @ 00246c70 with catch @ 00246d2c */
                    /* catch() { ... } // from try @ 00246b88 with catch @ 00246d34
                       catch() { ... } // from try @ 00246c90 with catch @ 00246d34
                       catch() { ... } // from try @ 00246cd0 with catch @ 00246d34
                       catch() { ... } // from try @ 00246e28 with catch @ 00246d34 */
              std::invalid_argument::invalid_argument
                        (piVar10,
                         "The following check on the input argument has failed: geom_model.collisionPairs.size() == geom_data.collisionResults.size()"
                        );
                    /* catch() { ... } // from try @ 00246ad4 with catch @ 00246d48
                       catch() { ... } // from try @ 00246c64 with catch @ 00246d48 */
                    /* WARNING: Subroutine does not return */
              __cxa_throw(piVar10,&std::invalid_argument::typeinfo,
                          std::invalid_argument::~invalid_argument);
            }
            if (*(ulong *)(this + 0x1ef0) <= *puVar30) {
              piVar10 = (invalid_argument *)__cxa_allocate_exception(0x10);
                    /* try { // try from 00246f20 to 00346f23 has its CatchHandler @ 00247374 */
              std::invalid_argument::invalid_argument
                        (piVar10,
                         "The following check on the input argument has failed: pair.first < geom_model.ngeoms"
                        );
                    /* try { // try from 00246f38 to 00346f3b has its CatchHandler @ 00246e60 */
                    /* WARNING: Subroutine does not return */
              __cxa_throw(piVar10,&std::invalid_argument::typeinfo,
                          std::invalid_argument::~invalid_argument);
            }
            if (*(ulong *)(this + 0x1ef0) <= puVar30[1]) {
              piVar10 = (invalid_argument *)__cxa_allocate_exception(0x10);
                    /* catch() { ... } // from try @ 00246bf0 with catch @ 00246d64 */
              std::invalid_argument::invalid_argument
                        (piVar10,
                         "The following check on the input argument has failed: pair.second < geom_model.ngeoms"
                        );
                    /* WARNING: Subroutine does not return */
                    /* try { // try from 00246d80 to 00346d83 has its CatchHandler @ 00246d84 */
              __cxa_throw(piVar10,&std::invalid_argument::typeinfo,
                          std::invalid_argument::~invalid_argument);
            }
            lVar20 = plVar27[0xb] + uVar34 * 0xa0;
            lVar33 = plVar27[8];
            *(undefined8 *)(lVar20 + 0x88) = 0;
            *(undefined8 *)(lVar20 + 0x90) = 0;
            *(undefined8 *)(lVar20 + 0x38) = 0x7fefffffffffffff;
            *(undefined8 *)(lVar20 + 0x98) = 0xffffffffffffffff;
            *(undefined8 *)(lVar20 + 0x48) = 0x7ff8000000000000;
            *(undefined8 *)(lVar20 + 0x40) = 0x7ff8000000000000;
            *(undefined8 *)(lVar20 + 0x20) = 0;
            *(undefined8 *)(lVar20 + 0x28) = 0;
            *(undefined8 *)(lVar20 + 0x30) = 0;
            *(undefined8 *)(lVar20 + 0x60) = *(undefined8 *)(lVar20 + 0x48);
            *(undefined8 *)(lVar20 + 0x58) = *(undefined8 *)(lVar20 + 0x40);
            *(undefined8 *)(lVar20 + 0x78) = *(undefined8 *)(lVar20 + 0x48);
            *(undefined8 *)(lVar20 + 0x70) = *(undefined8 *)(lVar20 + 0x40);
            uVar11 = *puVar30;
            *(undefined8 *)(lVar20 + 0x50) = 0x7ff8000000000000;
            lVar8 = *plVar27;
            *(undefined8 *)(lVar20 + 0x68) = 0x7ff8000000000000;
            *(undefined8 *)(lVar20 + 0x80) = 0x7ff8000000000000;
            lVar20 = lVar8 + uVar11 * 0x60;
            pdVar6 = (double *)(lVar8 + uVar11 * 0x60);
            dStack_248 = pdVar6[1];
            local_250 = *pdVar6;
            uStack_238 = *(undefined8 *)(lVar20 + 0x18);
            local_240 = *(double *)(lVar20 + 0x10);
            uStack_228 = *(undefined8 *)(lVar20 + 0x28);
            local_230 = *(undefined8 *)(lVar20 + 0x20);
            uStack_218 = *(undefined8 *)(lVar20 + 0x38);
            uStack_220 = *(undefined8 *)(lVar20 + 0x30);
                    /* try { // try from 00246994 to 003469cf has its CatchHandler @ 00246ce8 */
            local_210 = *(undefined8 *)(lVar20 + 0x40);
            uStack_200 = *(undefined8 *)(lVar20 + 0x50);
            local_208 = *(undefined8 *)(lVar20 + 0x48);
            local_1f8 = *(undefined8 *)(lVar20 + 0x58);
            lVar20 = *plVar27 + puVar30[1] * 0x60;
            pdVar6 = (double *)(*plVar27 + puVar30[1] * 0x60);
            dStack_1e8 = pdVar6[1];
            local_1f0 = *pdVar6;
            uStack_1d8 = *(undefined8 *)(lVar20 + 0x18);
            local_1e0 = *(double *)(lVar20 + 0x10);
            uStack_1c8 = *(undefined8 *)(lVar20 + 0x28);
            local_1d0 = *(undefined8 *)(lVar20 + 0x20);
            uStack_1b8 = *(undefined8 *)(lVar20 + 0x38);
            uStack_1c0 = *(undefined8 *)(lVar20 + 0x30);
            local_1b0 = *(undefined8 *)(lVar20 + 0x40);
            uStack_1a0 = *(undefined8 *)(lVar20 + 0x50);
            local_1a8 = *(undefined8 *)(lVar20 + 0x48);
                    /* try { // try from 00246a08 to 00346a0b has its CatchHandler @ 00246da4 */
            local_198 = *(undefined8 *)(lVar20 + 0x58);
            local_190 = local_1f0;
            dStack_188 = dStack_1e8;
            local_180 = local_1e0;
            uStack_178 = uStack_1d8;
            local_170 = local_1d0;
            uStack_168 = uStack_1c8;
            local_160 = uStack_1c0;
            uStack_158 = uStack_1b8;
            local_150 = local_1b0;
            local_148 = local_1a8;
            uStack_140 = uStack_1a0;
            local_138 = local_198;
            coal::ComputeDistance::operator()
                      ((Transform3s *)(plVar27[0x24] + uVar34 * 0x4a0),(Transform3s *)&local_250,
                       (DistanceRequest *)&local_1f0,(DistanceResult *)(lVar33 + uVar34 * 0x80));
            puVar29 = *(ulong **)(this + 0x1f10);
            puVar22 = *(ulong **)(this + 0x1f18);
                    /* try { // try from 00246a38 to 00346a3b has its CatchHandler @ 00246d0c */
            dVar44 = *(double *)(plVar27[0xb] + uVar34 * 0xa0 + 0x38);
            if (dVar41 <= dVar44) {
              dVar44 = dVar41;
            }
          }
        }
        lVar20 = (long)puVar22 - (long)puVar29;
        uVar1 = uVar34 + 1;
        uVar11 = lVar20 >> 4;
        if (uVar11 <= uVar1) break;
        uVar34 = uVar34 + 0x40;
        if (-1 < (long)uVar1) {
          uVar34 = uVar1;
        }
                    /* try { // try from 00245bec to 00345c2b has its CatchHandler @ 002461c0 */
        uVar25 = uVar1 & 0x3f;
        if (-1 < (long)-uVar1) {
          uVar25 = -(-uVar1 & 0x3f);
        }
        puVar30 = puVar29 + uVar1 * 2;
        puVar12 = (ulong *)(plVar27[3] + ((long)uVar34 >> 6) * 8);
        uVar34 = uVar1;
        dVar41 = dVar44;
        if ((long)uVar25 < 0) {
          uVar25 = uVar25 + 0x40;
          puVar12 = puVar12 + -1;
        }
      }
      if (puVar29 != puVar22) {
        uVar11 = 0;
        do {
                    /* try { // try from 002466e4 to 003466e7 has its CatchHandler @ 00246700 */
          lVar33 = *(long *)(*(long *)(this + 8000) + 0x58) + uVar11 * 0xa0;
                    /* try { // try from 002466fc to 003466ff has its CatchHandler @ 0024679c */
                    /* catch() { ... } // from try @ 002466e4 with catch @ 00246700 */
          if ((ABS(*(double *)(lVar33 + 0x38)) <= 1.79769313486232e+308) &&
             (*(double *)(lVar33 + 0x38) <= *(double *)(this + 0xd0))) {
            local_250 = *(double *)(lVar33 + 0x58);
            dStack_248 = *(double *)(lVar33 + 0x60);
            uVar25 = puVar29[uVar11 * 2];
            uVar34 = puVar29[uVar11 * 2 + 1];
            local_240 = *(double *)(lVar33 + 0x68);
                    /* try { // try from 00246728 to 00346743 has its CatchHandler @ 002461f4 */
                    /* catch() { ... } // from try @ 002462b4 with catch @ 0024672c */
            local_1f0 = *(double *)(lVar33 + 0x70);
            dStack_1e8 = *(double *)(lVar33 + 0x78);
            local_1e0 = *(double *)(lVar33 + 0x80);
                    /* catch() { ... } // from try @ 00246698 with catch @ 00246744 */
            local_190 = local_1f0 - local_250;
            dStack_188 = dStack_1e8 - dStack_248;
            lVar20 = *(long *)(this + 0x1ef8);
            local_180 = local_1e0 - local_240;
                    /* catch() { ... } // from try @ 002464d4 with catch @ 0024675c */
            dVar41 = local_190 * local_190 + dStack_188 * dStack_188 + local_180 * local_180;
            if (0.0 <= dVar41) {
              dVar41 = SQRT(dVar41);
            }
            else {
              dVar41 = sqrt(dVar41);
                    /* catch() { ... } // from try @ 00246498 with catch @ 00246780
                       catch() { ... } // from try @ 00246668 with catch @ 00246780 */
            }
            if (1e-09 <= dVar41) {
              dVar41 = local_190 * local_190 + dStack_188 * dStack_188 + local_180 * local_180;
              if (0.0 < dVar41) {
                if (0.0 <= dVar41) {
                  dVar41 = SQRT(dVar41);
                }
                else {
                  dVar41 = sqrt(dVar41);
                }
                local_180 = local_180 / dVar41;
                local_190 = local_190 / dVar41;
                dStack_188 = dStack_188 / dVar41;
              }
                    /* try { // try from 00245c58 to 00345c5b has its CatchHandler @ 0024615c */
              point_jacobian((GeometryObject *)this,(Matrix *)(lVar20 + uVar25 * 0x1a0));
              point_jacobian((GeometryObject *)this,(Matrix *)(lVar20 + uVar34 * 0x1a0));
              pdVar6 = local_2e8;
              local_290 = (double *)0x0;
              local_288 = (double *)0x0;
              dVar41 = *(double *)(this + 0xa0);
              if ((long)local_2e8 < 1) {
                local_288 = local_2e8;
                if (local_2e8 != (double *)0x0) {
                    /* WARNING: Subroutine does not return */
                  Eigen::internal::throw_std_bad_alloc();
                }
                pdVar38 = (double *)0x0;
                pdVar6 = (double *)0x0;
                pdVar31 = (double *)0x0;
                pdVar36 = (double *)0x0;
                lVar20 = 0;
              }
              else {
                if (0x1fffffffffffffff < (long)local_2e8) {
                    /* WARNING: Subroutine does not return */
                  Eigen::internal::throw_std_bad_alloc();
                }
                sVar32 = (long)local_2e8 << 3;
                pdVar36 = malloc(sVar32);
                if (pdVar36 == (double *)0x0) {
                    /* WARNING: Subroutine does not return */
                  Eigen::internal::throw_std_bad_alloc();
                }
                local_288 = pdVar6;
                local_290 = pdVar36;
                pdVar31 = malloc(sVar32);
                if (pdVar31 == (double *)0x0) {
                    /* WARNING: Subroutine does not return */
                  Eigen::internal::throw_std_bad_alloc();
                }
                lVar20 = 0;
                pdVar38 = (double *)0x0;
                do {
                  pdVar9 = (double *)((long)local_2f0 + lVar20);
                  lVar8 = lVar20 + 0x10;
                  pdVar19 = (double *)((long)local_2e0 + lVar20);
                  lVar20 = lVar20 + 0x18;
                    /* try { // try from 00246b88 to 00346bc3 has its CatchHandler @ 00246d34 */
                  pdVar31[(long)pdVar38] =
                       (*pdVar19 - *pdVar9) * local_190 + (pdVar19[1] - pdVar9[1]) * dStack_188 +
                       (*(double *)((long)local_2e0 + lVar8) - *(double *)((long)local_2f0 + lVar8))
                       * local_180;
                  pdVar38 = (double *)((long)pdVar38 + 1);
                } while (pdVar6 != pdVar38);
                pdVar38 = local_2e8;
                if (pdVar6 != local_2e8) {
                  Eigen::PlainObjectBase<Eigen::Matrix<double,-1,1,0,-1,1>>::resize
                            ((long)&local_290,(long)local_2e8);
                  pdVar36 = local_290;
                  pdVar38 = local_288;
                }
                pdVar6 = (double *)((long)pdVar38 - ((long)pdVar38 >> 0x3f) & 0xfffffffffffffffe);
                lVar20 = (long)pdVar38 / 2;
                if (0 < (long)pdVar6) {
                    /* try { // try from 00246bf0 to 00346bf3 has its CatchHandler @ 00246d64 */
                  pdVar9 = pdVar31;
                  pdVar19 = pdVar36;
                  do {
                    pdVar13 = pdVar9 + 2;
                    dVar44 = *pdVar9;
                    pdVar19[1] = pdVar9[1] * dVar41;
                    *pdVar19 = dVar44 * dVar41;
                    pdVar9 = pdVar13;
                    pdVar19 = pdVar19 + 2;
                  } while (pdVar13 != pdVar31 + (long)pdVar6);
                }
              }
              if ((long)pdVar6 < (long)pdVar38) {
                uVar25 = (long)pdVar38 - (long)pdVar6;
                if (pdVar31 + lVar20 * 2 + 1 == pdVar36 + lVar20 * 2 || uVar25 - 1 < 5) {
                  do {
                    pdVar36[(long)pdVar6] = pdVar31[(long)pdVar6] * dVar41;
                    pdVar9 = (double *)((long)pdVar6 + 1);
                    /* try { // try from 00246aac to 00346aaf has its CatchHandler @ 00246e2c */
                    if (pdVar38 == pdVar9) break;
                    pdVar36[(long)pdVar9] = pdVar31[(long)pdVar9] * dVar41;
                    pdVar6 = (double *)((long)pdVar6 + 2);
                  } while (pdVar38 != pdVar6);
                }
                else {
                  lVar8 = 0;
                  do {
                    pdVar9 = (double *)((long)pdVar31 + lVar8 + lVar20 * 0x10);
                    dVar44 = *pdVar9;
                    pdVar19 = (double *)((long)(pdVar36 + lVar20 * 2) + lVar8);
                    pdVar19[1] = dVar41 * pdVar9[1];
                    *pdVar19 = dVar41 * dVar44;
                    lVar8 = lVar8 + 0x10;
                  } while (lVar8 != (uVar25 >> 1) * 0x10);
                    /* try { // try from 00245d00 to 00345d03 has its CatchHandler @ 0024618c */
                  lVar20 = (uVar25 & 0xfffffffffffffffe) + (long)pdVar6;
                  if ((uVar25 & 0xfffffffffffffffe) != uVar25) {
                    pdVar36[lVar20] = pdVar31[lVar20] * dVar41;
                  }
                }
              }
              free(pdVar31);
              puVar26 = puStack_2c8;
              dVar41 = *(double *)(lVar33 + 0x38) - *(double *)(this + 200);
              local_2f8 = dVar41;
              if (puStack_2c8 == local_2c0) {
                std::
                vector<Eigen::Matrix<double,-1,1,0,-1,1>,std::allocator<Eigen::Matrix<double,-1,1,0,-1,1>>>
                ::_M_realloc_insert<Eigen::Matrix<double,_1,1,0,_1,1>const&>
                          ((vector<Eigen::Matrix<double,_1,1,0,_1,1>,std::allocator<Eigen::Matrix<double,_1,1,0,_1,1>>>
                            *)&local_2d0,puStack_2c8,&local_290);
                pdVar36 = local_290;
                if (pdStack_2a8 == local_2a0) goto LAB_00246af8;
LAB_00245d84:
                *pdStack_2a8 = dVar41;
                pdStack_2a8 = pdStack_2a8 + 1;
              }
              else {
                if (pdVar38 == (double *)0x0) {
                  *puStack_2c8 = 0;
                  puStack_2c8[1] = 0;
                }
                else {
                  if ((double *)0x1fffffffffffffff < pdVar38) {
                    /* WARNING: Subroutine does not return */
                    Eigen::internal::throw_std_bad_alloc();
                  }
                  pvVar42 = malloc((long)pdVar38 << 3);
                  if (pvVar42 == (void *)0x0) {
                    /* WARNING: Subroutine does not return */
                    Eigen::internal::throw_std_bad_alloc();
                  }
                  *puVar26 = pvVar42;
                  puVar26[1] = pdVar38;
                    /* try { // try from 00245d64 to 00345d6f has its CatchHandler @ 002461cc */
                  memcpy(pvVar42,pdVar36,(long)pdVar38 << 3);
                }
                puStack_2c8 = puVar26 + 2;
                if (pdStack_2a8 != local_2a0) goto LAB_00245d84;
LAB_00246af8:
                std::vector<double,std::allocator<double>>::_M_realloc_insert<double_const&>
                          ((vector<double,std::allocator<double>> *)&local_2b0,pdStack_2a8,
                           &local_2f8);
              }
              free(pdVar36);
              free(local_2e0);
              free(local_2f0);
            }
            puVar29 = *(ulong **)(this + 0x1f10);
                    /* try { // try from 00245da8 to 00345dab has its CatchHandler @ 002460bc */
            lVar20 = *(long *)(this + 0x1f18) - (long)puVar29;
          }
          uVar11 = uVar11 + 1;
        } while (uVar11 < (ulong)(lVar20 >> 4));
      }
    }
  }
LAB_00245db8:
  puVar26 = puStack_2c8;
  puVar28 = local_2c0;
  if (this[0x2098] == (QpControllerCore)0x0) {
    local_348 = local_2a0;
  }
  else {
    pdVar6 = *(double **)(this + 0x1158);
    QVar2 = (QpControllerCore)0x0;
    dVar41 = *(double *)(this + 0xa0);
    dStack_188 = pdVar6[1];
    local_190 = *pdVar6;
    if (*(int *)(this + 0x20e0) == 1) {
      dVar44 = pdVar6[2];
      QVar2 = this[0x2100];
    }
    else {
      dVar44 = pdVar6[2];
    }
    if (dVar44 < 0.1) {
      dVar44 = 0.1;
    }
    lVar20 = *(long *)(this + 0x20a0);
    local_348 = local_2a0;
                    /* try { // try from 00245e0c to 00345e17 has its CatchHandler @ 002461d4 */
    if (lVar20 != *(long *)(this + 0x20a8)) {
      uVar11 = 0;
      do {
        lVar8 = uVar11 * 0x10;
        lVar35 = *(long *)(this + 0x20b8);
        local_2e0 = (double *)0x0;
        local_2d8 = (double *)0x0;
        pdVar36 = *(double **)(this + 0x2118);
        lVar33 = *(long *)(this + 0x2108);
        pdVar31 = (double *)
                  (((local_190 - *(double *)(lVar20 + lVar8)) * *(double *)(lVar35 + lVar8) +
                   (dStack_188 - ((double *)(lVar20 + lVar8))[1]) * ((double *)(lVar35 + lVar8))[1])
                  - *(double *)(this + 0x20d0));
        pdVar6 = (double *)-(*(double *)(this + 0x20d8) * dVar41);
        if (-(*(double *)(this + 0x20d8) * dVar41) <= (double)pdVar31) {
          pdVar6 = pdVar31;
        }
        if (pdVar36 == (double *)0x0) {
          pdVar38 = (double *)0x0;
          pdVar9 = (double *)0x0;
        }
        else {
          if ((long)pdVar36 < 1) {
                    /* WARNING: Subroutine does not return */
            Eigen::internal::throw_std_bad_alloc();
          }
          if (0x1fffffffffffffff < (long)pdVar36) {
                    /* WARNING: Subroutine does not return */
            Eigen::internal::throw_std_bad_alloc();
          }
          pdVar38 = malloc((long)pdVar36 << 3);
          if (pdVar38 == (double *)0x0) {
                    /* WARNING: Subroutine does not return */
            Eigen::internal::throw_std_bad_alloc();
          }
          local_2e0 = pdVar38;
          local_2d8 = pdVar36;
                    /* try { // try from 00246524 to 0034652f has its CatchHandler @ 00246790 */
          pdVar9 = malloc((long)pdVar36 << 3);
          if (pdVar9 == (double *)0x0) {
                    /* WARNING: Subroutine does not return */
            Eigen::internal::throw_std_bad_alloc();
          }
          pdVar19 = (double *)0x0;
          do {
            pdVar13 = (double *)(lVar33 + (long)pdVar19 * *(long *)(this + 0x2110) * 8);
            pdVar9[(long)pdVar19] =
                 *(double *)(lVar35 + lVar8) * *pdVar13 +
                 ((double *)(lVar35 + lVar8))[1] * pdVar13[1];
            pdVar19 = (double *)((long)pdVar19 + 1);
          } while (pdVar36 != pdVar19);
        }
        pdVar19 = (double *)((long)pdVar36 - ((long)pdVar36 >> 0x3f) & 0xfffffffffffffffe);
        lVar20 = (long)pdVar36 / 2;
        if (0 < (long)pdVar19) {
          pdVar13 = pdVar9;
          pdVar21 = pdVar38;
          do {
            pdVar14 = pdVar13 + 2;
            dVar39 = *pdVar13;
            pdVar21[1] = pdVar13[1] * dVar41;
            *pdVar21 = dVar39 * dVar41;
                    /* try { // try from 00245f20 to 00345f23 has its CatchHandler @ 00246190 */
            pdVar13 = pdVar14;
            pdVar21 = pdVar21 + 2;
          } while (pdVar14 != pdVar9 + (((long)pdVar19 - 1U >> 1) + 1) * 2);
        }
        if (pdVar36 != pdVar19 && (long)pdVar36 % 2 < 0 == SBORROW8((long)pdVar36,(long)pdVar19)) {
          uVar25 = -((ulong)pdVar36 & 1);
          if (-1 < (long)pdVar36) {
            uVar25 = (ulong)pdVar36 & 1;
          }
          if (pdVar9 + lVar20 * 2 + 1 == pdVar38 + lVar20 * 2 || uVar25 - 1 < 5) {
            do {
              pdVar38[(long)pdVar19] = pdVar9[(long)pdVar19] * dVar41;
              pdVar13 = (double *)((long)pdVar19 + 1);
              if (pdVar36 == pdVar13) break;
              pdVar38[(long)pdVar13] = pdVar9[(long)pdVar13] * dVar41;
              pdVar19 = (double *)((long)pdVar19 + 2);
            } while (pdVar36 != pdVar19);
          }
          else {
            lVar33 = 0;
            do {
              pdVar13 = (double *)((long)pdVar9 + lVar33 + lVar20 * 0x10);
              dVar39 = *pdVar13;
              pdVar21 = (double *)((long)(pdVar38 + lVar20 * 2) + lVar33);
              pdVar21[1] = dVar41 * pdVar13[1];
              *pdVar21 = dVar41 * dVar39;
              lVar33 = lVar33 + 0x10;
            } while (lVar33 != (uVar25 >> 1) * 0x10);
            lVar20 = (uVar25 & 0xfffffffffffffffe) + (long)pdVar19;
            if ((uVar25 & 0xfffffffffffffffe) != uVar25) {
              pdVar38[lVar20] = pdVar9[lVar20] * dVar41;
            }
          }
        }
        free(pdVar9);
        local_290 = pdVar6;
        if (puVar26 == puVar28) {
          std::
          vector<Eigen::Matrix<double,-1,1,0,-1,1>,std::allocator<Eigen::Matrix<double,-1,1,0,-1,1>>>
          ::_M_realloc_insert<Eigen::Matrix<double,_1,1,0,_1,1>const&>
                    ((vector<Eigen::Matrix<double,_1,1,0,_1,1>,std::allocator<Eigen::Matrix<double,_1,1,0,_1,1>>>
                      *)&local_2d0,puVar26,&local_2e0);
                    /* try { // try from 00246448 to 0034644b has its CatchHandler @ 0024678c */
          pdVar38 = local_2e0;
          puVar28 = local_2c0;
          if (local_348 == pdStack_2a8) goto LAB_00246458;
LAB_00246004:
          pdVar36 = pdStack_2a8 + 1;
          *pdStack_2a8 = (double)pdVar6;
          puVar26 = puStack_2c8;
          pdStack_2a8 = pdVar36;
          if (QVar2 != (QpControllerCore)0x0) goto LAB_00246014;
LAB_00246478:
          free(pdVar38);
        }
        else {
          if (pdVar36 == (double *)0x0) {
            *puVar26 = 0;
            puVar26[1] = 0;
          }
          else {
            if ((double *)0x1fffffffffffffff < pdVar36) {
                    /* WARNING: Subroutine does not return */
              Eigen::internal::throw_std_bad_alloc();
            }
                    /* try { // try from 00245fc8 to 00345fcb has its CatchHandler @ 00246124 */
            pvVar42 = malloc((long)pdVar36 << 3);
            if (pvVar42 == (void *)0x0) {
                    /* WARNING: Subroutine does not return */
              Eigen::internal::throw_std_bad_alloc();
            }
            *puVar26 = pvVar42;
            puVar26[1] = pdVar36;
            memcpy(pvVar42,pdVar38,(long)pdVar36 << 3);
          }
          puStack_2c8 = puVar26 + 2;
          if (local_348 != pdStack_2a8) goto LAB_00246004;
LAB_00246458:
          puVar26 = puStack_2c8;
          std::vector<double,std::allocator<double>>::_M_realloc_insert<double_const&>
                    ((vector<double,std::allocator<double>> *)&local_2b0,local_348,&local_290);
          local_348 = local_2a0;
          if (QVar2 == (QpControllerCore)0x0) goto LAB_00246478;
LAB_00246014:
          pdVar36 = local_2d8;
          local_290 = (double *)0x0;
          local_288 = (double *)0x0;
                    /* try { // try from 00246040 to 00346043 has its CatchHandler @ 002461d4 */
                    /* try { // try from 0024604c to 0034604f has its CatchHandler @ 002461cc */
          pvVar43 = (void *)(*(double *)(lVar35 + lVar8) * *(double *)(this + 0x20f0) +
                             ((double *)(lVar35 + lVar8))[1] * *(double *)(this + 0x20f8) +
                            ((dVar41 * 9.81) / dVar44) * (double)pdVar31);
          pvVar42 = (void *)(-(double)pdVar6 / dVar41);
          if (-(double)pdVar6 / dVar41 <= (double)pvVar43) {
            pvVar42 = pvVar43;
          }
                    /* try { // try from 00246058 to 0034605f has its CatchHandler @ 0024615c */
          pdVar6 = local_290;
          if (0 < (long)local_2d8) {
                    /* try { // try from 002465c4 to 003465f3 has its CatchHandler @ 0024679c */
            if (0x1fffffffffffffff < (long)local_2d8) {
                    /* WARNING: Subroutine does not return */
              Eigen::internal::throw_std_bad_alloc();
            }
            pdVar6 = malloc((long)local_2d8 << 3);
            if (pdVar6 == (double *)0x0) {
                    /* WARNING: Subroutine does not return */
              Eigen::internal::throw_std_bad_alloc();
            }
          }
          local_290 = pdVar6;
          pdVar31 = local_290;
                    /* try { // try from 00246064 to 00346067 has its CatchHandler @ 00246190 */
          local_288 = pdVar36;
          pdVar6 = (double *)((long)pdVar36 - ((long)pdVar36 >> 0x3f) & 0xfffffffffffffffe);
          lVar20 = (long)pdVar36 / 2;
          if (0 < (long)pdVar6) {
                    /* try { // try from 0024608c to 0034608f has its CatchHandler @ 002461bc */
            pdVar9 = pdVar38;
            pdVar19 = local_290;
            do {
              pdVar13 = pdVar9 + 2;
              dVar39 = *pdVar9;
              pdVar19[1] = -pdVar9[1] / dVar41;
              *pdVar19 = -dVar39 / dVar41;
                    /* try { // try from 002460a4 to 003460a7 has its CatchHandler @ 00246190 */
              pdVar9 = pdVar13;
              pdVar19 = pdVar19 + 2;
            } while (pdVar13 != pdVar38 + (((long)pdVar6 - 1U >> 1) + 1) * 2);
          }
          if (pdVar36 != pdVar6 && (long)pdVar36 % 2 < 0 == SBORROW8((long)pdVar36,(long)pdVar6)) {
                    /* catch() { ... } // from try @ 00245da8 with catch @ 002460bc */
            uVar25 = -((ulong)pdVar36 & 1);
            if (-1 < (long)pdVar36) {
              uVar25 = (ulong)pdVar36 & 1;
            }
            if (pdVar38 + lVar20 * 2 + 1 == local_290 + lVar20 * 2 || uVar25 - 1 < 4) {
              do {
                local_290[(long)pdVar6] = -pdVar38[(long)pdVar6] / dVar41;
                pdVar9 = (double *)((long)pdVar6 + 1);
                if (pdVar36 == pdVar9) break;
                local_290[(long)pdVar9] = -pdVar38[(long)pdVar9] / dVar41;
                pdVar6 = (double *)((long)pdVar6 + 2);
              } while (pdVar36 != pdVar6);
            }
            else {
              lVar33 = 0;
                    /* try { // try from 002460ec to 003460ef has its CatchHandler @ 00245a00 */
              do {
                pdVar9 = (double *)((long)pdVar38 + lVar33 + lVar20 * 0x10);
                dVar39 = *pdVar9;
                pdVar19 = (double *)((long)(local_290 + lVar20 * 2) + lVar33);
                pdVar19[1] = -pdVar9[1] / dVar41;
                *pdVar19 = -dVar39 / dVar41;
                lVar33 = lVar33 + 0x10;
                    /* try { // try from 00246108 to 0034610b has its CatchHandler @ 0024614c */
              } while (lVar33 != (uVar25 >> 1) * 0x10);
              lVar20 = (uVar25 & 0xfffffffffffffffe) + (long)pdVar6;
              if (uVar25 != (uVar25 & 0xfffffffffffffffe)) {
                    /* try { // try from 00246120 to 00346123 has its CatchHandler @ 00246144 */
                    /* catch() { ... } // from try @ 00245fc8 with catch @ 00246124 */
                local_290[lVar20] = -pdVar38[lVar20] / dVar41;
              }
            }
          }
          local_2f0 = pvVar42;
          if (puVar26 == puVar28) {
            std::
            vector<Eigen::Matrix<double,-1,1,0,-1,1>,std::allocator<Eigen::Matrix<double,-1,1,0,-1,1>>>
            ::_M_realloc_insert<Eigen::Matrix<double,_1,1,0,_1,1>const&>
                      ((vector<Eigen::Matrix<double,_1,1,0,_1,1>,std::allocator<Eigen::Matrix<double,_1,1,0,_1,1>>>
                        *)&local_2d0,puVar26,&local_290);
            pdVar31 = local_290;
            if (local_348 == pdStack_2a8) goto LAB_002464d0;
LAB_00246184:
            *pdStack_2a8 = (double)pvVar42;
            pdStack_2a8 = pdStack_2a8 + 1;
          }
          else {
            if (pdVar36 == (double *)0x0) {
              *puVar26 = 0;
              puVar26[1] = 0;
            }
            else {
                    /* catch() { ... } // from try @ 00245eb4 with catch @ 00246144
                       catch() { ... } // from try @ 00246120 with catch @ 00246144 */
              if ((double *)0x1fffffffffffffff < pdVar36) {
                    /* WARNING: Subroutine does not return */
                Eigen::internal::throw_std_bad_alloc();
              }
                    /* catch() { ... } // from try @ 00246108 with catch @ 0024614c */
              pvVar43 = malloc((long)pdVar36 << 3);
              if (pvVar43 == (void *)0x0) {
                    /* WARNING: Subroutine does not return */
                Eigen::internal::throw_std_bad_alloc();
              }
                    /* catch() { ... } // from try @ 00245c58 with catch @ 0024615c
                       catch() { ... } // from try @ 00246058 with catch @ 0024615c */
              *puVar26 = pvVar43;
              puVar26[1] = pdVar36;
              memcpy(pvVar43,pdVar31,(long)pdVar36 << 3);
            }
            puStack_2c8 = puVar26 + 2;
            if (local_348 != pdStack_2a8) goto LAB_00246184;
LAB_002464d0:
                    /* try { // try from 002464d4 to 003464d7 has its CatchHandler @ 0024675c */
            std::vector<double,std::allocator<double>>::_M_realloc_insert<double_const&>
                      ((vector<double,std::allocator<double>> *)&local_2b0,local_348,&local_2f0);
            local_348 = local_2a0;
          }
                    /* catch() { ... } // from try @ 00245d00 with catch @ 0024618c */
                    /* catch() { ... } // from try @ 00245f20 with catch @ 00246190
                       catch() { ... } // from try @ 00246064 with catch @ 00246190
                       catch() { ... } // from try @ 002460a4 with catch @ 00246190 */
          free(pdVar31);
          free(pdVar38);
          puVar26 = puStack_2c8;
          puVar28 = local_2c0;
        }
        uVar11 = uVar11 + 1;
        lVar20 = *(long *)(this + 0x20a0);
      } while (uVar11 < (ulong)(*(long *)(this + 0x20a8) - lVar20 >> 4));
    }
  }
  puVar5 = local_2d0;
  lVar33 = (long)*(int *)(this + 0x104);
                    /* catch() { ... } // from try @ 0024608c with catch @ 002461bc */
  lVar8 = (long)puVar26 - (long)local_2d0;
                    /* catch() { ... } // from try @ 00245bec with catch @ 002461c0 */
  lVar20 = lVar8 >> 4;
                    /* catch() { ... } // from try @ 00245d64 with catch @ 002461cc
                       catch() { ... } // from try @ 0024604c with catch @ 002461cc */
  if (lVar33 != 0 && local_2d0 != puVar26) {
                    /* catch() { ... } // from try @ 00245e0c with catch @ 002461d4
                       catch() { ... } // from try @ 00246040 with catch @ 002461d4 */
    lVar35 = 0;
    if (lVar33 != 0) {
      lVar35 = 0x7fffffffffffffff / lVar33;
    }
                    /* catch() { ... } // from try @ 00245ac0 with catch @ 002461dc */
    if (lVar35 < lVar20) {
                    /* WARNING: Subroutine does not return */
      Eigen::internal::throw_std_bad_alloc();
    }
  }
  lVar35 = lVar33 * lVar20;
                    /* try { // try from 002461f0 to 003461f3 has its CatchHandler @ 00245a00 */
  puVar4 = puVar5;
                    /* catch() { ... } // from try @ 002462cc with catch @ 002461f4
                       catch() { ... } // from try @ 00246728 with catch @ 002461f4 */
  if (lVar35 - *(long *)(param_1 + 8) * *(long *)(param_1 + 0x10) == 0) {
LAB_002461f8:
    lVar35 = *(long *)(param_2 + 8);
    *(long *)(param_1 + 8) = lVar20;
    *(long *)(param_1 + 0x10) = lVar33;
    if (lVar20 == lVar35) goto LAB_0024620c;
LAB_00246838:
    free(*(void **)param_2);
    if (0 < lVar8) {
      if (lVar20 == 0) {
        pvVar42 = (void *)0x0;
      }
      else {
        pvVar42 = malloc(lVar20 << 3);
        if (pvVar42 == (void *)0x0) {
                    /* WARNING: Subroutine does not return */
          Eigen::internal::throw_std_bad_alloc();
        }
      }
      *(void **)param_2 = pvVar42;
      goto LAB_0024620c;
    }
    *(undefined8 *)param_2 = 0;
    *(long *)(param_2 + 8) = lVar20;
    if (lVar20 == 0) goto LAB_00246860;
LAB_0024621c:
    lVar33 = 0;
    lVar8 = *(long *)param_1;
    lVar35 = *(long *)(param_1 + 8);
    lVar23 = *(long *)(param_1 + 0x10);
    lVar24 = *(long *)param_2;
    do {
      puVar18 = (undefined8 *)(lVar8 + lVar33);
      puVar15 = *(undefined8 **)((long)puVar5 + lVar33 * 2);
      puVar16 = puVar15;
      if (0 < lVar23) {
        do {
          puVar17 = puVar16 + 1;
          *puVar18 = *puVar16;
          puVar18 = puVar18 + lVar35;
          puVar16 = puVar17;
        } while (puVar17 != puVar15 + lVar23);
      }
      *(undefined8 *)(lVar24 + lVar33) = *(undefined8 *)((long)local_2b0 + lVar33);
      lVar33 = lVar33 + 8;
    } while (lVar33 != lVar20 * 8);
  }
  else {
    free(*(void **)param_1);
    if (0 < lVar35) {
                    /* try { // try from 00246a60 to 00346a6b has its CatchHandler @ 00246d2c */
      if (0x1fffffffffffffff < lVar35) {
                    /* WARNING: Subroutine does not return */
        Eigen::internal::throw_std_bad_alloc();
      }
      pvVar42 = malloc(lVar35 * 8);
      if (pvVar42 == (void *)0x0) {
                    /* WARNING: Subroutine does not return */
        Eigen::internal::throw_std_bad_alloc();
      }
      *(void **)param_1 = pvVar42;
      goto LAB_002461f8;
    }
    *(undefined8 *)param_1 = 0;
    lVar35 = *(long *)(param_2 + 8);
    *(long *)(param_1 + 8) = lVar20;
    *(long *)(param_1 + 0x10) = lVar33;
    if (lVar20 != lVar35) goto LAB_00246838;
LAB_0024620c:
    *(long *)(param_2 + 8) = lVar20;
    if (lVar20 != 0) goto LAB_0024621c;
LAB_00246860:
    if (local_2b0 == (void *)0x0) goto joined_r0x00246294;
  }
  operator_delete(local_2b0,(long)local_348 - (long)local_2b0);
joined_r0x00246294:
  for (; puVar4 != puVar26; puVar4 = puVar4 + 2) {
    free((void *)*puVar4);
  }
  if (puVar5 == (undefined8 *)0x0) {
    lVar20 = local_8 - ___stack_chk_guard;
                    /* try { // try from 0024687c to 0034687f has its CatchHandler @ 002467a4 */
    if (lVar20 == 0) {
      return;
    }
  }
  else {
                    /* try { // try from 002462b4 to 003462b7 has its CatchHandler @ 0024672c */
    lVar20 = local_8 - ___stack_chk_guard;
    if (lVar20 == 0) {
                    /* try { // try from 002462cc to 003462cf has its CatchHandler @ 002461f4 */
      operator_delete(puVar5,(long)puVar28 - (long)puVar5);
      return;
    }
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(&__stack_chk_guard,0,lVar20);
}

