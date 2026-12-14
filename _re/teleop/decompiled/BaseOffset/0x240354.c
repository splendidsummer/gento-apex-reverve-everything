// marvin_qp_controller::QpControllerCore::load_com_constraint

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* marvin_qp_controller::QpControllerCore::load_com_constraint(YAML::Node const&) */

void __thiscall
marvin_qp_controller::QpControllerCore::load_com_constraint(QpControllerCore *this,Node *param_1)

{
  undefined8 *puVar1;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Var2;
  ulong uVar3;
  ulong uVar4;
  ulong uVar5;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *this_00;
  char cVar6;
  int iVar7;
  ulong uVar8;
  long lVar9;
  void *pvVar10;
  ostream *poVar11;
  ulong uVar12;
  double *pdVar13;
  double *pdVar14;
  double *pdVar15;
  double *pdVar16;
  double *pdVar17;
  double *pdVar18;
  double dVar19;
  double dVar20;
  undefined8 *local_250;
  double *local_248;
  double *local_240;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_230;
  undefined8 *local_228;
  undefined8 *local_220;
  void *local_200;
  undefined8 *puStack_1f8;
  undefined8 *puStack_1f0;
  undefined8 *puStack_1e8;
  int local_1e0;
  undefined8 *puStack_1d8;
  undefined8 *local_1d0;
  undefined8 local_1c0;
  undefined8 *puStack_1b8;
  undefined8 *puStack_1b0;
  undefined8 *local_1a8;
  undefined8 uStack_1a0;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_198;
  Node local_190 [40];
  undefined8 local_168;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_160;
  undefined8 *local_158;
  long *local_150;
  double dStack_148;
  long *local_110;
  long *plStack_108;
  long local_100 [5];
  Node *local_d8;
  long *local_d0;
  long *plStack_c8;
  long local_b8 [3];
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_a0;
  Node *local_98;
  long *local_88;
  long local_78 [3];
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_60;
  long *local_48;
  long local_38 [3];
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_20;
  long local_8;
  
  local_8 = ___stack_chk_guard;
  this[0x2098] = (QpControllerCore)0x0;
  if (*(long *)(this + 0x20a0) != *(long *)(this + 0x20a8)) {
    *(long *)(this + 0x20a8) = *(long *)(this + 0x20a0);
  }
  if (*(long *)(this + 0x20c0) != *(long *)(this + 0x20b8)) {
    *(long *)(this + 0x20c0) = *(long *)(this + 0x20b8);
  }
  if ((*param_1 == (Node)0x0) ||
     ((*(undefined8 **)(param_1 + 0x38) != (undefined8 *)0x0 &&
      (**(char **)**(undefined8 **)(param_1 + 0x38) == '\0')))) {
LAB_0024043c:
    if (local_8 - ___stack_chk_guard != 0) {
                    /* WARNING: Subroutine does not return */
      __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
    }
    return;
  }
  YAML::Node::operator[]<char[11]>((char *)param_1);
  if ((local_190[0] == (Node)0x0) ||
     ((((local_158 != (undefined8 *)0x0 && (**(char **)*local_158 == '\0')) ||
       (iVar7 = YAML::Node::Type(local_190), iVar7 != 3)) ||
      (uVar8 = YAML::Node::size(local_190), uVar8 < 3)))) {
    std::__ostream_insert<char,std::char_traits<char>>
              ((ostream *)&std::cerr,
               "com_constraint: polygon_xy needs at least 3 [x, y] vertices; disabled\n",0x46);
LAB_00240434:
    YAML::Node::~Node(local_190);
    goto LAB_0024043c;
  }
  if (local_190[0] == (Node)0x0) {
    local_1c0 = (void *)((ulong)local_1c0._4_4_ << 0x20);
    local_198 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    puStack_1b0 = (undefined8 *)0x0;
    puStack_1b8 = (undefined8 *)0x0;
    uStack_1a0 = 0;
    local_1a8 = (undefined8 *)0x0;
    iVar7 = 0;
LAB_002404b0:
    local_1e0 = 0;
    local_230 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    local_228 = (undefined8 *)0x0;
    local_220 = (undefined8 *)0x0;
    goto LAB_002404bc;
  }
  if (local_158 == (undefined8 *)0x0) {
                    /* catch() { ... } // from try @ 00240a24 with catch @ 00240d04
                       catch() { ... } // from try @ 00240c38 with catch @ 00240d04 */
    local_1c0 = (void *)((ulong)local_1c0._4_4_ << 0x20);
    local_198 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    puStack_1b0 = (undefined8 *)0x0;
    puStack_1b8 = (undefined8 *)0x0;
    uStack_1a0 = 0;
    local_1a8 = (undefined8 *)0x0;
  }
  else {
                    /* try { // try from 00240934 to 00340937 has its CatchHandler @ 00240d68 */
    YAML::detail::node_data::begin();
    this_00 = local_160;
    uStack_1a0 = local_168;
    if (local_160 == (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      puStack_1b8 = puStack_1f8;
      local_1c0 = local_200;
      local_1a8 = puStack_1e8;
      puStack_1b0 = puStack_1f0;
      local_198 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    }
    else {
      p_Var2 = local_160 + 8;
                    /* try { // try from 0024095c to 0034095f has its CatchHandler @ 00240d2c */
      if (__libc_single_threaded == '\0') {
        __aarch64_ldadd4_acq_rel(1,p_Var2);
        local_198 = this_00;
                    /* try { // try from 00240e2c to 00340e87 has its CatchHandler @ 0024113c */
        puStack_1b8 = puStack_1f8;
        local_1c0 = local_200;
        local_1a8 = puStack_1e8;
        puStack_1b0 = puStack_1f0;
        if (__libc_single_threaded != '\0') goto LAB_0024097c;
        __aarch64_ldadd4_acq_rel(1,p_Var2);
      }
      else {
                    /* try { // try from 0024096c to 0034096f has its CatchHandler @ 00240d50 */
        *(int *)(local_160 + 8) = *(int *)(local_160 + 8) + 1;
LAB_0024097c:
        local_1a8 = puStack_1e8;
        puStack_1b0 = puStack_1f0;
        puStack_1b8 = puStack_1f8;
        local_1c0 = local_200;
        local_198 = this_00;
                    /* try { // try from 00240980 to 00340983 has its CatchHandler @ 00240d58 */
        *(int *)(this_00 + 8) = *(int *)(this_00 + 8) + 1;
      }
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(this_00);
    }
    local_1d0 = puStack_1f0;
    puStack_1d8 = puStack_1f8;
    local_1e0 = (int)local_200;
    if (local_190[0] == (Node)0x0) {
      iVar7 = (int)local_1c0;
      goto LAB_002404b0;
    }
  }
  if (local_158 == (undefined8 *)0x0) {
    local_1e0 = 0;
    local_230 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
                    /* try { // try from 00240cf8 to 00340cfb has its CatchHandler @ 002408a4 */
    local_220 = (undefined8 *)0x0;
    local_228 = (undefined8 *)0x0;
    iVar7 = (int)local_1c0;
                    /* catch() { ... } // from try @ 002409a4 with catch @ 00240cfc
                       catch() { ... } // from try @ 00240c2c with catch @ 00240cfc */
    goto LAB_002404bc;
  }
                    /* try { // try from 002409a4 to 003409a7 has its CatchHandler @ 00240cfc */
  YAML::detail::node_data::end();
  local_230 = local_160;
  local_228 = puStack_1d8;
  local_220 = local_1d0;
  if (local_160 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    if (__libc_single_threaded == '\0') {
      __aarch64_ldadd4_acq_rel(1,local_160 + 8);
      if (__libc_single_threaded != '\0') goto LAB_002409f0;
      __aarch64_ldadd4_acq_rel(1,local_160 + 8);
    }
    else {
                    /* try { // try from 002409ec to 003409ef has its CatchHandler @ 00240d60 */
      *(int *)(local_160 + 8) = *(int *)(local_160 + 8) + 1;
LAB_002409f0:
      *(int *)(local_160 + 8) = *(int *)(local_160 + 8) + 1;
    }
                    /* try { // try from 00240a00 to 00340a03 has its CatchHandler @ 00240c54 */
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_160);
  }
  iVar7 = (int)local_1c0;
LAB_002404bc:
  pdVar17 = (double *)0x0;
  pdVar15 = (double *)0x0;
  local_248 = (double *)0x0;
LAB_002404d8:
  pdVar16 = pdVar15;
  pdVar18 = pdVar17;
LAB_002404dc:
  if (local_1e0 != iVar7) {
LAB_00240698:
    YAML::detail::iterator_base<YAML::detail::iterator_value_const>::operator*
              ((iterator_base<YAML::detail::iterator_value_const> *)&local_1c0);
                    /* catch() { ... } // from try @ 00240654 with catch @ 002406a4 */
    iVar7 = YAML::Node::Type((Node *)&local_d0);
    if ((iVar7 == 3) && (lVar9 = YAML::Node::size((Node *)&local_d0), lVar9 == 2)) {
      YAML::Node::operator[]<int>((int *)&local_d0);
      dVar20 = YAML::Node::as<double>((Node *)&local_150);
      YAML::Node::operator[]<int>((int *)&local_d0);
      dVar19 = YAML::Node::as<double>((Node *)&local_110);
                    /* try { // try from 00240720 to 00340723 has its CatchHandler @ 002405e0 */
      if (pdVar18 == local_248) {
        uVar8 = (long)pdVar18 - (long)pdVar16;
        uVar12 = (long)uVar8 >> 4;
        if (uVar12 == 0x7ffffffffffffff) {
                    /* WARNING: Subroutine does not return */
          std::__throw_length_error("vector::_M_realloc_insert");
        }
        uVar3 = uVar12;
        if (uVar12 == 0) {
          uVar3 = 1;
        }
        uVar4 = uVar3 + uVar12;
        if (CARRY8(uVar3,uVar12)) {
          local_248 = (double *)0x7ffffffffffffff0;
LAB_002408ac:
          pdVar15 = operator_new((ulong)local_248);
          pdVar17 = pdVar15 + 2;
          local_248 = (double *)((long)pdVar15 + (long)local_248);
        }
        else {
          if (uVar4 != 0) {
            if (0x7ffffffffffffff < uVar4) {
              uVar4 = 0x7ffffffffffffff;
            }
                    /* catch() { ... } // from try @ 00240bd4 with catch @ 002408a4
                       catch() { ... } // from try @ 00240cf8 with catch @ 002408a4 */
            local_248 = (double *)(uVar4 << 4);
            goto LAB_002408ac;
          }
          pdVar17 = (double *)&DAT_00000010;
          local_248 = (double *)0x0;
          pdVar15 = (double *)0x0;
        }
        *(double *)((long)pdVar15 + uVar8) = dVar20;
        *(double *)((long)pdVar15 + uVar8 + 8) = dVar19;
        pdVar13 = pdVar16;
        pdVar14 = pdVar15;
        if (pdVar18 != pdVar16) {
          do {
            pdVar17 = pdVar13 + 2;
            dVar20 = pdVar13[1];
            *pdVar14 = *pdVar13;
            pdVar14[1] = dVar20;
            pdVar13 = pdVar17;
            pdVar14 = pdVar14 + 2;
          } while (pdVar18 != pdVar17);
          pdVar17 = (double *)((long)pdVar15 + (long)((long)pdVar18 + (0x10 - (long)pdVar16)));
        }
        if (pdVar16 != (double *)0x0) {
          operator_delete(pdVar16,uVar8);
        }
      }
      else {
        *pdVar18 = dVar20;
        pdVar18[1] = dVar19;
        pdVar17 = pdVar18 + 2;
        pdVar15 = pdVar16;
      }
      YAML::Node::~Node((Node *)&local_110);
      YAML::Node::~Node((Node *)&local_150);
      if (local_20 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_20);
      }
      if (local_48 != local_38) {
        operator_delete(local_48,local_38[0] + 1);
      }
      if (local_60 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_60);
      }
      if (local_88 != local_78) {
        operator_delete(local_88,local_78[0] + 1);
      }
      if (local_a0 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_a0);
      }
      if (plStack_c8 != local_b8) {
        operator_delete(plStack_c8,local_b8[0] + 1);
      }
      iVar7 = (int)local_1c0;
      if ((int)local_1c0 != 1) goto code_r0x002407c0;
      puStack_1b8 = puStack_1b8 + 1;
      goto LAB_002404d8;
    }
                    /* catch() { ... } // from try @ 0024096c with catch @ 00240d50 */
                    /* catch() { ... } // from try @ 00240980 with catch @ 00240d58 */
                    /* catch() { ... } // from try @ 002409ec with catch @ 00240d60 */
    std::operator<<((ostream *)&std::cerr,
                    "com_constraint: each polygon_xy entry must be [x, y]; disabled\n");
                    /* catch() { ... } // from try @ 00240934 with catch @ 00240d68
                       catch() { ... } // from try @ 00240b6c with catch @ 00240d68
                       catch() { ... } // from try @ 00240c50 with catch @ 00240d68 */
    YAML::detail::iterator_value::~iterator_value((iterator_value *)&local_d0);
                    /* catch() { ... } // from try @ 002410f0 with catch @ 00240d70 */
    if (local_230 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_230);
    }
    if (local_198 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_198);
    }
    goto LAB_00240a38;
  }
  if (local_1e0 == 1) {
    if (puStack_1b8 != local_228) goto LAB_00240698;
  }
  else if ((local_1e0 == 2) && (puStack_1b0 != local_220)) goto LAB_00240698;
  if (local_230 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_230);
  }
  if (local_198 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_198);
  }
  uVar8 = (long)pdVar18 - (long)pdVar16 >> 4;
  if (uVar8 == 0) goto LAB_00240db8;
  dVar20 = 0.0;
  uVar12 = 0;
  pdVar17 = pdVar16;
  do {
    uVar12 = uVar12 + 1;
    uVar3 = 0;
    if (uVar8 != 0) {
      uVar3 = uVar12 / uVar8;
    }
    lVar9 = uVar12 - uVar3 * uVar8;
    dVar20 = dVar20 + (*pdVar17 * pdVar16[lVar9 * 2 + 1] - pdVar16[lVar9 * 2] * pdVar17[1]);
    pdVar17 = pdVar17 + 2;
  } while (uVar12 != uVar8);
  if (ABS(dVar20) < 1e-12) {
LAB_00240db8:
    std::operator<<((ostream *)&std::cerr,"com_constraint: polygon_xy is degenerate; disabled\n");
LAB_00240a38:
    if (pdVar16 != (double *)0x0) {
      operator_delete(pdVar16,(long)local_248 - (long)pdVar16);
    }
    goto LAB_00240434;
  }
  if ((pdVar18 != pdVar16 && dVar20 < 0.0) &&
     (pdVar17 = pdVar18 + -2, pdVar15 = pdVar16, pdVar16 < pdVar17)) {
    do {
      dVar20 = pdVar17[1];
      local_d0 = (long *)*pdVar15;
      plStack_c8 = (long *)pdVar15[1];
      pdVar14 = pdVar15 + 2;
      *pdVar15 = *pdVar17;
      pdVar15[1] = dVar20;
      pdVar13 = pdVar17 + -2;
      *pdVar17 = (double)local_d0;
      pdVar17[1] = (double)plStack_c8;
      pdVar17 = pdVar13;
      pdVar15 = pdVar14;
    } while (pdVar14 < pdVar13);
  }
  uVar12 = 0;
  local_1c0 = (void *)0x0;
  puStack_1b8 = (undefined8 *)0x0;
  puStack_1b0 = (undefined8 *)0x0;
  pdVar17 = pdVar16;
  do {
    local_250 = puStack_1b0;
                    /* catch() { ... } // from try @ 00240720 with catch @ 002405e0 */
    uVar12 = uVar12 + 1;
    uVar3 = 0;
    if (uVar8 != 0) {
      uVar3 = uVar12 / uVar8;
    }
    local_150 = (long *)(pdVar16[(uVar12 - uVar3 * uVar8) * 2] - *pdVar17);
    dStack_148 = (pdVar16 + (uVar12 - uVar3 * uVar8) * 2)[1] - pdVar17[1];
    dVar20 = (double)local_150 * (double)local_150 + dStack_148 * dStack_148;
    if (0.0 <= dVar20) {
      dVar20 = SQRT(dVar20);
    }
    else {
      dVar20 = sqrt(dVar20);
    }
    if (dVar20 < 1e-09) {
      std::operator<<((ostream *)&std::cerr,
                      "com_constraint: polygon_xy has a zero-length edge; disabled\n");
      goto LAB_00240a24;
    }
    local_110 = (long *)-dStack_148;
    plStack_108 = local_150;
    dVar20 = (double)local_110 * (double)local_110 + (double)local_150 * (double)local_150;
    if (0.0 < dVar20) {
      if (0.0 <= dVar20) {
        dVar20 = SQRT(dVar20);
      }
      else {
        dVar20 = sqrt(dVar20);
      }
      local_d0 = (long *)((double)local_110 / dVar20);
      plStack_c8 = (long *)((double)plStack_108 / dVar20);
    }
    else {
                    /* try { // try from 00240654 to 0034068b has its CatchHandler @ 002406a4 */
      plStack_c8 = local_150;
      local_d0 = local_110;
    }
    if (puStack_1b8 == local_250) {
      std::vector<Eigen::Matrix<double,2,1,0,2,1>,std::allocator<Eigen::Matrix<double,2,1,0,2,1>>>::
      _M_realloc_insert<Eigen::Matrix<double,2,1,0,2,1>const&>
                ((vector<Eigen::Matrix<double,2,1,0,2,1>,std::allocator<Eigen::Matrix<double,2,1,0,2,1>>>
                  *)&local_1c0,local_250,&local_d0);
    }
    else {
      *puStack_1b8 = local_d0;
      puStack_1b8[1] = plStack_c8;
      puStack_1b8 = puStack_1b8 + 2;
    }
    pdVar17 = pdVar17 + 2;
  } while (uVar12 != uVar8);
  uVar12 = 0;
  local_240 = pdVar16;
  while( true ) {
    uVar3 = uVar12 + (uVar8 - 1);
    uVar12 = uVar12 + 1;
    uVar4 = 0;
    if (uVar8 != 0) {
      uVar4 = uVar3 / uVar8;
    }
    uVar5 = 0;
    if (uVar8 != 0) {
      uVar5 = uVar12 / uVar8;
    }
    local_110 = (long *)(*local_240 - pdVar16[(uVar3 - uVar4 * uVar8) * 2]);
    plStack_108 = (long *)(local_240[1] - (pdVar16 + (uVar3 - uVar4 * uVar8) * 2)[1]);
    local_d0 = (long *)(pdVar16[(uVar12 - uVar5 * uVar8) * 2] - *local_240);
    plStack_c8 = (long *)((pdVar16 + (uVar12 - uVar5 * uVar8) * 2)[1] - local_240[1]);
    if ((double)local_110 * (double)plStack_c8 - (double)plStack_108 * (double)local_d0 < 0.0)
    break;
    local_240 = local_240 + 2;
    if (uVar12 == uVar8) {
      YAML::Node::operator[]<char[7]>((char *)param_1);
      if ((local_110._0_1_ == (Node)0x0) || (cVar6 = YAML::Node::IsDefined(local_d8), cVar6 == '\0')
         ) {
        *(undefined8 *)(this + 0x20d0) = 0;
      }
      else {
        YAML::Node::operator[]<char[7]>((char *)param_1);
        dVar20 = YAML::Node::as<double>((Node *)&local_d0);
        *(double *)(this + 0x20d0) = dVar20;
        YAML::Node::~Node((Node *)&local_d0);
      }
      YAML::Node::~Node((Node *)&local_110);
      YAML::Node::operator[]<char[15]>((char *)param_1);
      if ((local_110._0_1_ == (Node)0x0) || (cVar6 = YAML::Node::IsDefined(local_d8), cVar6 == '\0')
         ) {
        *(undefined8 *)(this + 0x20d8) = 0x3fa999999999999a;
      }
      else {
        YAML::Node::operator[]<char[15]>((char *)param_1);
        dVar20 = YAML::Node::as<double>((Node *)&local_d0);
        *(double *)(this + 0x20d8) = dVar20;
        YAML::Node::~Node((Node *)&local_d0);
      }
      YAML::Node::~Node((Node *)&local_110);
      *(undefined4 *)(this + 0x20e0) = 0;
                    /* try { // try from 00240b6c to 00340bbf has its CatchHandler @ 00240d68 */
      YAML::Node::operator[]<char[5]>((char *)param_1);
      if (local_d0._0_1_ == (Node)0x0) {
        YAML::Node::~Node((Node *)&local_d0);
      }
      else {
        cVar6 = YAML::Node::IsDefined(local_98);
        YAML::Node::~Node((Node *)&local_d0);
        if (cVar6 != '\0') {
          YAML::Node::operator[]<char[5]>((char *)param_1);
          YAML::Node::as<std::__cxx11::string>();
          YAML::Node::~Node((Node *)&local_d0);
          iVar7 = std::__cxx11::string::compare((char *)&local_110);
                    /* try { // try from 00240bd4 to 00340bd7 has its CatchHandler @ 002408a4 */
          if (iVar7 == 0) {
            *(undefined4 *)(this + 0x20e0) = 1;
          }
          else {
            iVar7 = std::__cxx11::string::compare((char *)&local_110);
            if (iVar7 != 0) {
                    /* try { // try from 00240e98 to 00340e9b has its CatchHandler @ 0024116c */
              std::__ostream_insert<char,std::char_traits<char>>
                        ((ostream *)&std::cerr,"com_constraint: unknown mode \'",0x1e);
              poVar11 = std::__ostream_insert<char,std::char_traits<char>>
                                  ((ostream *)&std::cerr,(char *)local_110,(long)plStack_108);
                    /* try { // try from 00240ebc to 00340ebf has its CatchHandler @ 0024113c */
              std::operator<<(poVar11,"\'; using \'com\'\n");
            }
          }
          if (local_110 != local_100) {
            operator_delete(local_110,local_100[0] + 1);
          }
        }
      }
      YAML::Node::operator[]<char[23]>((char *)param_1);
      if ((local_110._0_1_ == (Node)0x0) || (cVar6 = YAML::Node::IsDefined(local_d8), cVar6 == '\0')
         ) {
        *(undefined8 *)(this + 0x20e8) = 0;
      }
      else {
        YAML::Node::operator[]<char[23]>((char *)param_1);
        dVar20 = YAML::Node::as<double>((Node *)&local_d0);
        *(double *)(this + 0x20e8) = dVar20;
        YAML::Node::~Node((Node *)&local_d0);
      }
                    /* try { // try from 00240c2c to 00340c2f has its CatchHandler @ 00240cfc */
      YAML::Node::~Node((Node *)&local_110);
      pvVar10 = *(void **)(this + 0x20a0);
                    /* try { // try from 00240c38 to 00340c3b has its CatchHandler @ 00240d04 */
      lVar9 = *(long *)(this + 0x20b0);
      *(double **)(this + 0x20a0) = pdVar16;
                    /* try { // try from 00240c44 to 00340c47 has its CatchHandler @ 00240d2c */
      *(double **)(this + 0x20a8) = pdVar18;
      *(double **)(this + 0x20b0) = local_248;
      if (pvVar10 != (void *)0x0) {
                    /* try { // try from 00240c50 to 00340c53 has its CatchHandler @ 00240d68 */
        operator_delete(pvVar10,lVar9 - (long)pvVar10);
      }
                    /* catch() { ... } // from try @ 00240a00 with catch @ 00240c54 */
      pvVar10 = *(void **)(this + 0x20b8);
      *(undefined8 **)(this + 0x20c0) = puStack_1b8;
      *(void **)(this + 0x20b8) = local_1c0;
      lVar9 = *(long *)(this + 0x20c8);
      *(undefined8 **)(this + 0x20c8) = puStack_1b0;
      if (pvVar10 != (void *)0x0) {
        operator_delete(pvVar10,lVar9 - (long)pvVar10);
      }
      this[0x2098] = (QpControllerCore)0x1;
      YAML::Node::~Node(local_190);
      goto LAB_0024043c;
    }
  }
  std::operator<<((ostream *)&std::cerr,"com_constraint: polygon_xy must be convex; disabled\n");
  local_250 = puStack_1b0;
LAB_00240a24:
                    /* try { // try from 00240a24 to 00340a27 has its CatchHandler @ 00240d04 */
  if (local_1c0 != (void *)0x0) {
    operator_delete(local_1c0,(long)local_250 - (long)local_1c0);
  }
  goto LAB_00240a38;
code_r0x002407c0:
  pdVar16 = pdVar15;
  pdVar18 = pdVar17;
  if ((int)local_1c0 == 2) goto code_r0x002407c8;
  goto LAB_002404dc;
code_r0x002407c8:
  puVar1 = puStack_1b0 + 2;
  puStack_1b0 = puVar1;
  while ((puVar1 != local_1a8 &&
         ((*(char *)**(undefined8 **)*puVar1 == '\0' ||
          (puStack_1b0 = puVar1, *(char *)**(undefined8 **)puVar1[1] == '\0'))))) {
    puVar1 = puVar1 + 2;
    puStack_1b0 = local_1a8;
  }
  goto LAB_002404d8;
}

