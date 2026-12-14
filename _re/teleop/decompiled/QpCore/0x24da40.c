// marvin_qp_controller::QpControllerCore::solve_qp

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* marvin_qp_controller::QpControllerCore::solve_qp(Eigen::Matrix<double, -1, 1, 0, -1, 1>&) */

ulong __thiscall
marvin_qp_controller::QpControllerCore::solve_qp(QpControllerCore *this,Matrix *param_1)

{
  ModelTpl *pMVar1;
  DataTpl *pDVar2;
  bad_get *pbVar3;
  void *pvVar4;
  bool bVar5;
  int iVar6;
  uint uVar7;
  double *pdVar8;
  long lVar9;
  ostream *poVar10;
  invalid_argument *this_00;
  ulong uVar11;
  double *pdVar12;
  double *pdVar13;
  ulong uVar14;
  ulong uVar15;
  double *pdVar16;
  JointDataBase *pJVar17;
  long lVar18;
  long lVar19;
  long lVar20;
  ulong uVar21;
  FrameTask *pFVar22;
  FrameTask *pFVar23;
  void *pvVar24;
  double dVar25;
  double dVar26;
  double dVar27;
  double dVar28;
  void *local_3b0;
  ulong local_3a8;
  double *local_3a0;
  ulong local_398;
  ulong uStack_390;
  ulong local_388;
  ModelTpl *pMStack_380;
  DataTpl *local_378;
  undefined **local_370;
  ModelTpl *pMStack_368;
  DataTpl *local_360;
  void **local_358;
  void *local_350;
  long local_348;
  undefined8 uStack_340;
  void *local_338;
  undefined8 uStack_330;
  long *local_328;
  long lStack_320;
  long local_318 [2];
  ostringstream aoStack_308 [376];
  stringstream asStack_190 [16];
  ostream aoStack_180 [376];
  long local_8;
  
  local_8 = ___stack_chk_guard;
  update_kinematics(this);
  iVar6 = *(int *)(this + 0x104);
  local_3a0 = (double *)0x0;
  uVar21 = (ulong)iVar6;
  local_398 = 0;
  uStack_390 = 0;
  dVar27 = *(double *)(this + 0xc0);
  if (*(double *)(this + 0xc0) <= 1e-09) {
    dVar27 = 1e-09;
  }
  if (uVar21 == 0) {
    local_3b0 = (void *)0x0;
    local_3a8 = 0;
    local_398 = uVar21;
    uStack_390 = uVar21;
  }
  else {
    lVar18 = 0;
    if (uVar21 != 0) {
      lVar18 = 0x7fffffffffffffff / (long)uVar21;
    }
    if (lVar18 < (long)uVar21) {
                    /* WARNING: Subroutine does not return */
      Eigen::internal::throw_std_bad_alloc();
    }
    lVar18 = (long)iVar6 * (long)iVar6;
    pdVar8 = local_3a0;
    if (0 < lVar18) {
      if (0x1fffffffffffffff < lVar18) {
                    /* WARNING: Subroutine does not return */
        Eigen::internal::throw_std_bad_alloc();
      }
      pdVar8 = malloc(lVar18 * 8);
      if (pdVar8 == (double *)0x0) {
                    /* WARNING: Subroutine does not return */
        Eigen::internal::throw_std_bad_alloc();
      }
    }
    local_3a0 = pdVar8;
    pdVar8 = local_3a0;
    if ((long)uVar21 < 1) {
      local_3b0 = (void *)0x0;
      local_3a8 = uVar21;
      local_398 = uVar21;
      uStack_390 = uVar21;
    }
    else {
      uVar15 = 0;
      pdVar12 = local_3a0;
      do {
        uVar14 = 0;
        do {
          uVar11 = uVar14;
          dVar28 = dVar27;
          if (uVar11 != uVar15) {
            dVar28 = dVar27 * 0.0;
          }
          pdVar12[uVar11] = dVar28;
          uVar14 = uVar11 + 1;
        } while (uVar21 != uVar11 + 1);
        pdVar12 = pdVar12 + uVar21;
        bVar5 = uVar11 != uVar15;
        uVar15 = uVar15 + 1;
      } while (bVar5);
      local_3a8 = 0;
      local_398 = uVar21;
      uStack_390 = uVar21;
      local_3b0 = calloc(uVar21 * 8,1);
      if (local_3b0 == (void *)0x0) {
                    /* WARNING: Subroutine does not return */
        Eigen::internal::throw_std_bad_alloc();
      }
      dVar27 = *(double *)(this + 0xb0);
      uVar15 = 0;
      pdVar12 = pdVar8;
      do {
        uVar15 = uVar15 + 1;
        *pdVar12 = *pdVar12 + dVar27 * dVar27;
        pdVar12 = pdVar12 + uVar21 + 1;
      } while (uVar21 != uVar15);
      lVar19 = *(long *)(this + 0x2038);
      lVar18 = 0;
      do {
        dVar27 = *(double *)(lVar19 + lVar18 * 8);
        if (0.0 < dVar27) {
          lVar9 = *(long *)(this + 0x2028);
          *pdVar8 = *pdVar8 + dVar27 * dVar27;
          *(double *)((long)local_3b0 + lVar18 * 8) =
               *(double *)((long)local_3b0 + lVar18 * 8) -
               dVar27 * dVar27 * *(double *)(lVar9 + lVar18 * 8);
        }
        lVar18 = lVar18 + 1;
        pdVar8 = pdVar8 + uVar21 + 1;
      } while ((int)lVar18 < iVar6);
      lVar18 = 0;
      do {
        local_3a8 = uVar21;
        if (0.0 < *(double *)(*(long *)(this + 0x2050) + lVar18 * 8)) goto LAB_0024dd2c;
        lVar18 = lVar18 + 1;
      } while ((int)lVar18 < iVar6);
    }
  }
  pvVar24 = local_3b0;
  if (0.0 < *(double *)(this + 0xb8)) {
LAB_0024dd2c:
    pvVar24 = local_3b0;
    local_348 = *(long *)(this + 0x1f50);
    local_338 = (void *)0x0;
    uStack_330 = 0;
    local_350 = *(void **)(this + 0x1f48);
    pMVar1 = (ModelTpl *)(this + 0x100);
    pDVar2 = (DataTpl *)(this + 0x460);
    if (local_348 != *(int *)(this + 0x100)) {
      std::__cxx11::ostringstream::ostringstream(aoStack_308);
      std::__ostream_insert<char,std::char_traits<char>>
                ((ostream *)aoStack_308,"wrong argument size: expected ",0x1e);
      poVar10 = (ostream *)std::ostream::operator<<((ostream *)aoStack_308,*(int *)(this + 0x100));
      std::__ostream_insert<char,std::char_traits<char>>(poVar10,", got ",6);
      poVar10 = std::ostream::_M_insert<long>((long)poVar10);
      std::endl<char,std::char_traits<char>>(poVar10);
      std::__ostream_insert<char,std::char_traits<char>>((ostream *)aoStack_308,"hint: ",6);
      std::__ostream_insert<char,std::char_traits<char>>
                ((ostream *)aoStack_308,"The configuration vector is not equal to model.nq.",0x32);
      std::endl<char,std::char_traits<char>>((ostream *)aoStack_308);
      std::__cxx11::stringstream::stringstream(asStack_190);
      std::__ostream_insert<char,std::char_traits<char>>(aoStack_180,"From file: ",0xb);
      std::__ostream_insert<char,std::char_traits<char>>
                (aoStack_180,"/opt/ros/humble/include/pinocchio/src/algorithm/crba.hxx",0x38);
      std::operator<<(aoStack_180,"\n");
      std::__ostream_insert<char,std::char_traits<char>>(aoStack_180,"in function: ",0xd);
      std::__ostream_insert<char,std::char_traits<char>>
                (aoStack_180,
                 "const typename pinocchio::DataTpl<_Scalar, _Options, JointCollectionTpl>::MatrixXs& pinocchio::impl::crbaLocalConvention(const pinocchio::ModelTpl<Scalar, Options, JointCollectionTpl>&, pinocchio::DataTpl<Scalar, Options, JointCollectionTpl>&, const Eigen::MatrixBase<Res>&) [with Scalar = double; int Options = 0; JointCollectionTpl = pinocchio::JointCollectionDefaultTpl; ConfigVectorType = Eigen::Ref<const Eigen::Matrix<double, -1, 1> >; typename pinocchio::DataTpl<_Scalar, _Options, JointCollectionTpl>::MatrixXs = Eigen::Matrix<double, -1, -1>]"
                 ,0x227);
      std::operator<<(aoStack_180,"\n");
      std::__ostream_insert<char,std::char_traits<char>>(aoStack_180,"at line: ",9);
      poVar10 = (ostream *)std::ostream::operator<<(aoStack_180,0x1d2);
      std::operator<<(poVar10,"\n");
      std::__ostream_insert<char,std::char_traits<char>>(aoStack_180,"message:\n",9);
      std::__cxx11::stringbuf::str();
      poVar10 = std::__ostream_insert<char,std::char_traits<char>>
                          (aoStack_180,(char *)local_328,lStack_320);
      std::operator<<(poVar10,"\n");
      if (local_328 != local_318) {
        operator_delete(local_328,local_318[0] + 1);
      }
      this_00 = (invalid_argument *)__cxa_allocate_exception(0x10);
      std::__cxx11::stringbuf::str();
      std::invalid_argument::invalid_argument(this_00,(string *)&local_328);
      if (local_328 != local_318) {
        operator_delete(local_328,local_318[0] + 1);
      }
                    /* WARNING: Subroutine does not return */
      __cxa_throw(this_00,&std::invalid_argument::typeinfo,std::invalid_argument::~invalid_argument)
      ;
    }
    uVar7 = *(uint *)(this + 0x10c);
    if (1 < uVar7) {
      lVar19 = 0x5b0;
      lVar18 = 0x68;
      uVar15 = 1;
      do {
        local_370 = (undefined **)(*(long *)pDVar2 + lVar19);
        pMStack_368 = pMVar1;
        local_360 = pDVar2;
        local_358 = &local_350;
        _ZNKR5boost7variantIN9pinocchio21JointModelRevoluteTplIdLi0ELi0EEEJNS2_IdLi0ELi1EEENS2_IdLi0ELi2EEENS1_22JointModelFreeFlyerTplIdLi0EEENS1_19JointModelPlanarTplIdLi0EEENS1_30JointModelRevoluteUnalignedTplIdLi0EEENS1_22JointModelSphericalTplIdLi0EEENS1_25JointModelSphericalZYXTplIdLi0EEENS1_22JointModelEllipsoidTplIdLi0EEENS1_22JointModelPrismaticTplIdLi0ELi0EEENSI_IdLi0ELi1EEENSI_IdLi0ELi2EEENS1_31JointModelPrismaticUnalignedTplIdLi0EEENS1_24JointModelTranslationTplIdLi0EEENS1_30JointModelRevoluteUnboundedTplIdLi0ELi0EEENSQ_IdLi0ELi1EEENSQ_IdLi0ELi2EEENS1_39JointModelRevoluteUnboundedUnalignedTplIdLi0EEENS1_20JointModelHelicalTplIdLi0ELi0EEENSW_IdLi0ELi1EEENSW_IdLi0ELi2EEENS1_29JointModelHelicalUnalignedTplIdLi0EEENS1_22JointModelUniversalTplIdLi0EEENS_17recursive_wrapperINS1_22JointModelCompositeTplIdLi0ENS1_25JointCollectionDefaultTplEEEEENS14_INS1_18JointModelMimicTplIdLi0ES16_EEEEEE13apply_visitorINS1_6fusion21JointUnaryVisitorBaseINS1_4impl30CrbaLocalConventionForwardStepIdLi0ES16_N5Eigen3RefIKNS1I_6MatrixIdLin1ELi1ELi0ELin1ELi1EEELi0ENS1I_11InnerStrideILi1EEEEEEEvE27InternalVisitorModelAndDataINS1_13JointModelTplIdLi0ES16_EENS1_12JointDataTplIdLi0ES16_EENS_6fusion6vectorIJRKNS1_8ModelTplIdLi0ES16_EERNS1_7DataTplIdLi0ES16_EERKS1P_EEEEEEENT_11result_typeERS2A_
                  (*(long *)(this + 0x148) + lVar18 + 0x18,&local_370);
        uVar7 = *(uint *)(this + 0x10c);
        uVar15 = uVar15 + 1;
        lVar18 = lVar18 + 0x68;
        lVar19 = lVar19 + 0x5b0;
      } while (uVar15 < (ulong)(long)(int)uVar7);
    }
    iVar6 = uVar7 - 1;
    lVar18 = (long)iVar6;
    if (iVar6 != 0) {
      lVar9 = (long)iVar6 * 0x68;
      lVar19 = (long)iVar6 * 0x5b0;
      do {
        local_388 = *(long *)pDVar2 + lVar19;
        pMStack_380 = pMVar1;
        local_378 = pDVar2;
        _ZNKR5boost7variantIN9pinocchio21JointModelRevoluteTplIdLi0ELi0EEEJNS2_IdLi0ELi1EEENS2_IdLi0ELi2EEENS1_22JointModelFreeFlyerTplIdLi0EEENS1_19JointModelPlanarTplIdLi0EEENS1_30JointModelRevoluteUnalignedTplIdLi0EEENS1_22JointModelSphericalTplIdLi0EEENS1_25JointModelSphericalZYXTplIdLi0EEENS1_22JointModelEllipsoidTplIdLi0EEENS1_22JointModelPrismaticTplIdLi0ELi0EEENSI_IdLi0ELi1EEENSI_IdLi0ELi2EEENS1_31JointModelPrismaticUnalignedTplIdLi0EEENS1_24JointModelTranslationTplIdLi0EEENS1_30JointModelRevoluteUnboundedTplIdLi0ELi0EEENSQ_IdLi0ELi1EEENSQ_IdLi0ELi2EEENS1_39JointModelRevoluteUnboundedUnalignedTplIdLi0EEENS1_20JointModelHelicalTplIdLi0ELi0EEENSW_IdLi0ELi1EEENSW_IdLi0ELi2EEENS1_29JointModelHelicalUnalignedTplIdLi0EEENS1_22JointModelUniversalTplIdLi0EEENS_17recursive_wrapperINS1_22JointModelCompositeTplIdLi0ENS1_25JointCollectionDefaultTplEEEEENS14_INS1_18JointModelMimicTplIdLi0ES16_EEEEEE13apply_visitorINS1_6fusion21JointUnaryVisitorBaseINS1_4impl31CrbaLocalConventionBackwardStepIdLi0ES16_EEvE27InternalVisitorModelAndDataINS1_13JointModelTplIdLi0ES16_EENS1_12JointDataTplIdLi0ES16_EENS_6fusion6vectorIJRKNS1_8ModelTplIdLi0ES16_EERNS1_7DataTplIdLi0ES16_EEEEEEEEENT_11result_typeERS20_
                  (*(long *)(this + 0x148) + lVar9 + 0x18,&local_388);
        lVar9 = lVar9 + -0x68;
        lVar19 = lVar19 + -0x5b0;
        lVar18 = lVar18 + -1;
      } while (lVar18 != 0);
    }
    lVar18 = *(long *)(this + 0x220);
    local_388 = 0;
    if (*(long *)(this + 0x228) != lVar18) {
      do {
        uVar15 = local_388;
        lVar18 = *(long *)(lVar18 + local_388 * 8);
        lVar19 = lVar18 * 0x5b0;
        lVar18 = *(long *)(this + 0x148) + lVar18 * 0x68;
        pbVar3 = (bad_get *)(*(long *)pDVar2 + lVar19);
        uVar7 = *(uint *)(lVar18 + 0x18);
        uVar7 = uVar7 ^ (int)uVar7 >> 0x1f;
        uVar14 = (ulong)uVar7;
        if (uVar7 < 0x19) {
LAB_0024dea4:
                    /* WARNING: Could not recover jumptable at 0x0024deb0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
          uVar21 = (*(code *)(&UNK_0024deb4 +
                             (long)*(short *)(&DAT_002cf6f8 + (uVar14 & 0xffffffff) * 2) * 4))();
          return uVar21;
        }
        uVar7 = *(uint *)(*(long *)pDVar2 + lVar19);
        uVar7 = uVar7 ^ (int)uVar7 >> 0x1f;
        uVar14 = (ulong)uVar7;
        if (((int)uVar7 < 0x18) ||
           (pJVar17 = *(JointDataBase **)(pbVar3 + 0x10), pJVar17 == (JointDataBase *)0x0)) {
          local_370 = &PTR__bad_get_0032f068;
          boost::throw_exception<boost::bad_get>(pbVar3);
          goto LAB_0024dea4;
        }
        pinocchio::impl::CrbaLocalConventionMimicStep<double,0,pinocchio::JointCollectionDefaultTpl>
        ::algo_impl(*(JointModelBase **)(lVar18 + 0x20),pJVar17,pMVar1,pDVar2,&local_388);
        lVar18 = *(long *)(this + 0x220);
        local_388 = uVar15 + 1;
      } while (local_388 < (ulong)(*(long *)(this + 0x228) - lVar18 >> 3));
    }
    pdVar12 = *(double **)(this + 0x298);
    lVar19 = *(long *)(this + 0x6b8);
    pdVar8 = *(double **)(this + 0x6b0);
    lVar18 = *(long *)(this + 0x6c0);
    if (lVar19 < *(long *)(this + 0x6c0)) {
      lVar18 = lVar19;
    }
    if (0 < lVar18) {
      pdVar16 = pdVar12;
      do {
        pdVar13 = pdVar16 + 1;
        *pdVar8 = *pdVar8 + *pdVar16;
        pdVar8 = pdVar8 + lVar19 + 1;
        pdVar16 = pdVar13;
      } while (pdVar12 + lVar18 != pdVar13);
    }
    free(local_338);
    lVar18 = *(long *)(this + 0x6b8);
    pdVar8 = *(double **)(this + 0x6b0);
    if ((0 < *(long *)(this + 0x6c0)) && (-1 < lVar18)) {
      lVar19 = *(long *)(this + 0x6c0) + -1;
      if (lVar18 < lVar19) {
        lVar19 = lVar18;
      }
      pdVar12 = pdVar8 + lVar18;
      pdVar16 = pdVar8;
      lVar9 = 0;
      do {
        lVar20 = lVar9 + 1;
        if ((lVar9 < lVar18) && (lVar9 = lVar20, pdVar13 = pdVar12, lVar20 < lVar18)) {
          do {
            pdVar16[lVar9] = *pdVar13;
            lVar9 = lVar9 + 1;
            pdVar13 = pdVar13 + lVar18;
          } while (lVar18 != lVar9);
        }
        pdVar12 = pdVar12 + lVar18 + 1;
        pdVar16 = pdVar16 + lVar18;
        lVar9 = lVar20;
      } while (lVar20 <= lVar19);
    }
    dVar27 = 1.0 / (*(double *)(this + 0xa0) * *(double *)(this + 0xa0));
    if (0.0 < *(double *)(this + 0xb8)) {
      dVar28 = *(double *)(this + 0xb8) * dVar27;
      uVar14 = local_398 * uStack_390;
      uVar15 = uVar14 - ((long)uVar14 >> 0x3f) & 0xfffffffffffffffe;
      lVar18 = (long)uVar14 / 2;
      if (0 < (long)uVar15) {
        pdVar12 = local_3a0;
        pdVar16 = pdVar8;
        do {
          pdVar13 = pdVar16 + 2;
          dVar25 = *pdVar16;
          pdVar12[1] = pdVar12[1] + dVar28 * pdVar16[1];
          *pdVar12 = *pdVar12 + dVar28 * dVar25;
          pdVar12 = pdVar12 + 2;
          pdVar16 = pdVar13;
        } while (pdVar13 != pdVar8 + ((uVar15 - 1 >> 1) + 1) * 2);
      }
      if ((long)uVar14 % 2 != 0 && (long)uVar14 % 2 < 0 == SBORROW8(uVar14,uVar15)) {
        uVar11 = -(uVar14 & 1);
        if (-1 < (long)uVar14) {
          uVar11 = uVar14 & 1;
        }
        pdVar12 = local_3a0 + lVar18 * 2;
        if (pdVar8 + lVar18 * 2 + 1 == pdVar12 || uVar11 - 1 < 3) {
          do {
            local_3a0[uVar15] = local_3a0[uVar15] + pdVar8[uVar15] * dVar28;
            lVar18 = uVar15 + 1;
            if (uVar14 - lVar18 == 0) break;
            local_3a0[lVar18] = local_3a0[lVar18] + pdVar8[lVar18] * dVar28;
            uVar15 = uVar15 + 2;
          } while (uVar14 - uVar15 != 0);
        }
        else {
          lVar19 = 0;
          do {
            pdVar16 = (double *)((long)pdVar8 + lVar19 + lVar18 * 0x10);
            dVar26 = *pdVar16;
            dVar25 = *(double *)((long)pdVar12 + lVar19);
            ((double *)((long)pdVar12 + lVar19))[1] =
                 ((double *)((long)pdVar12 + lVar19))[1] + dVar28 * pdVar16[1];
            *(double *)((long)pdVar12 + lVar19) = dVar25 + dVar28 * dVar26;
            lVar19 = lVar19 + 0x10;
          } while ((uVar11 >> 1) * 0x10 - lVar19 != 0);
          lVar18 = (uVar11 & 0xfffffffffffffffe) + uVar15;
          if ((uVar11 & 0xfffffffffffffffe) != uVar11) {
            local_3a0[lVar18] = local_3a0[lVar18] + pdVar8[lVar18] * dVar28;
          }
        }
      }
    }
    iVar6 = *(int *)(this + 0x104);
    if (iVar6 < 1) goto LAB_0024dac8;
    lVar18 = 0;
    lVar19 = *(long *)(this + 0x2050);
    pdVar8 = local_3a0;
    do {
      dVar28 = *(double *)(lVar19 + lVar18 * 8);
      if (0.0 < dVar28) {
        *pdVar8 = *pdVar8 + dVar27 * dVar28 * *(double *)
                                               (*(long *)(this + 0x6b0) +
                                               (lVar18 + lVar18 * *(long *)(this + 0x6b8)) * 8);
      }
      lVar18 = lVar18 + 1;
      pdVar8 = pdVar8 + local_398 + 1;
    } while ((int)lVar18 < iVar6);
    if (*(int *)(this + 0x100) != iVar6) goto LAB_0024dad4;
  }
  else {
LAB_0024dac8:
    if (*(int *)(this + 0x100) != iVar6) goto LAB_0024dad4;
  }
  uVar15 = uStack_390;
  if ((long)local_398 < (long)uStack_390) {
    uVar15 = local_398;
  }
  dVar27 = *(double *)(this + 0xa8) * *(double *)(this + 0xa8);
  uVar14 = 0;
  pdVar8 = local_3a0;
  if (0 < (long)uVar15) {
    do {
      uVar14 = uVar14 + 1;
      *pdVar8 = *pdVar8 + dVar27;
      pdVar8 = pdVar8 + local_398 + 1;
    } while (uVar15 != uVar14);
  }
  dVar28 = *(double *)(this + 0xa0);
  uVar15 = uVar21 - ((long)uVar21 >> 0x3f) & 0xfffffffffffffffe;
  lVar18 = *(long *)(this + 0x1f48);
  lVar19 = *(long *)(this + 0x1f58);
  if (0 < (long)uVar15) {
    lVar9 = 0;
    do {
      dVar26 = ((double *)((long)pvVar24 + lVar9))[1];
      dVar25 = *(double *)((long)pvVar24 + lVar9);
      ((double *)((long)pvVar24 + lVar9))[1] = dVar26 - dVar27 * dVar26;
      *(double *)((long)pvVar24 + lVar9) = dVar25 - dVar27 * dVar25;
      lVar9 = lVar9 + 0x10;
    } while (((uVar15 - 1 >> 1) + 1) * 0x10 - lVar9 != 0);
  }
  if (uVar21 != uVar15 && (long)uVar21 % 2 < 0 == SBORROW8(uVar21,uVar15)) {
    lVar20 = ((long)uVar21 / 2) * 0x10;
    uVar14 = (long)uVar21 % 2;
    lVar9 = lVar20 + 8;
    pvVar4 = (void *)((long)pvVar24 + lVar20);
    if (((void *)(lVar19 + lVar9) == pvVar4 || (void *)(lVar18 + lVar9) == pvVar4) || uVar14 - 1 < 3
       ) {
      do {
        *(double *)((long)pvVar24 + uVar15 * 8) =
             *(double *)((long)pvVar24 + uVar15 * 8) -
             ((*(double *)(lVar19 + uVar15 * 8) - *(double *)(lVar18 + uVar15 * 8)) / dVar28) *
             dVar27;
        uVar15 = uVar15 + 1;
      } while (uVar21 != uVar15);
    }
    else {
      lVar9 = 0;
      do {
        dVar26 = ((double *)((long)pvVar4 + lVar9))[1];
        dVar25 = *(double *)((long)pvVar4 + lVar9);
        ((double *)((long)pvVar4 + lVar9))[1] = dVar26 - dVar27 * dVar26;
        *(double *)((long)pvVar4 + lVar9) = dVar25 - dVar27 * dVar25;
        lVar9 = lVar9 + 0x10;
      } while ((uVar14 >> 1) * 0x10 - lVar9 != 0);
      lVar9 = (uVar14 & 0xfffffffffffffffe) + uVar15;
      if (uVar14 != (uVar14 & 0xfffffffffffffffe)) {
        *(double *)((long)pvVar24 + lVar9 * 8) =
             *(double *)((long)pvVar24 + lVar9 * 8) -
             ((*(double *)(lVar19 + lVar9 * 8) - *(double *)(lVar18 + lVar9 * 8)) / dVar28) * dVar27
        ;
      }
    }
  }
LAB_0024dad4:
  pFVar23 = *(FrameTask **)(this + 0x1f70);
  for (pFVar22 = *(FrameTask **)(this + 0x1f68); pFVar23 != pFVar22; pFVar22 = pFVar22 + 0x1a0) {
    add_frame_task(this,pFVar22,(Matrix *)&local_3a0,(Matrix *)&local_3b0);
  }
  local_370 = (undefined **)0x0;
  pMStack_368 = (ModelTpl *)0x0;
  local_350 = (void *)0x0;
  local_348 = 0;
  uStack_340 = 0;
  build_constraints(this,(Matrix *)&local_350,(Matrix *)&local_370);
  iVar6 = std::__cxx11::string::compare((char *)(this + 0xd8));
  if ((iVar6 != 0) && (this[0xf8] == (QpControllerCore)0x0)) {
    std::__ostream_insert<char,std::char_traits<char>>
              ((ostream *)&std::cerr,"[WARN] qp_solver \'",0x12);
    poVar10 = std::__ostream_insert<char,std::char_traits<char>>
                        ((ostream *)&std::cerr,*(char **)(this + 0xd8),*(long *)(this + 0xe0));
    std::__ostream_insert<char,std::char_traits<char>>
              (poVar10,"\' is not supported anymore, using daqp\n",0x27);
    this[0xf8] = (QpControllerCore)0x1;
  }
  uVar21 = solve_qp_daqp(this,(Matrix *)&local_3a0,(Matrix *)&local_3b0,(Matrix *)&local_350,
                         (Matrix *)&local_370,param_1);
  free(local_370);
  free(local_350);
  free(local_3b0);
  free(local_3a0);
  if (local_8 - ___stack_chk_guard != 0) {
                    /* WARNING: Subroutine does not return */
    __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
  }
  return uVar21 & 0xffffffff;
}

