// ControllerUdpNode::listen_udp_body

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* WARNING: Restarted to delay deadcode elimination for space: stack */
/* ControllerUdpNode::listen_udp_body() */

void __thiscall ControllerUdpNode::listen_udp_body(ControllerUdpNode *this)

{
  void *pvVar1;
  ulong uVar2;
  ulong uVar3;
  long lVar4;
  size_t sVar5;
  _Rb_tree_node_base _Var6;
  long *plVar7;
  allocator **ppaVar8;
  ulong *__n;
  bool bVar9;
  int iVar10;
  uint uVar11;
  byte extraout_var;
  byte extraout_var_00;
  char *pcVar12;
  ulong uVar13;
  _Rb_tree_node_base *p_Var14;
  undefined8 *puVar15;
  long lVar16;
  basic_json *pbVar17;
  _Rb_tree_node_base *p_Var18;
  _Rb_tree_node_base *p_Var19;
  _Rb_tree_node_base *p_Var20;
  allocator *paVar21;
  string *psVar22;
  _Rb_tree_node_base *p_Var23;
  _Rb_tree_node_base *p_Var24;
  _Rb_tree_node *p_Var25;
  undefined8 *puVar26;
  allocator *paVar27;
  allocator *paVar28;
  undefined8 uVar29;
  undefined8 uVar30;
  undefined8 uVar31;
  undefined8 uVar32;
  double dVar33;
  double dVar34;
  double dVar35;
  double dVar36;
  double dVar37;
  double dVar38;
  undefined8 uVar39;
  undefined8 uVar40;
  undefined8 uVar41;
  undefined1 auVar42 [16];
  _Rb_tree_node_base *local_a08;
  undefined4 *local_9f0;
  _Rb_tree *local_9e0;
  _Rb_tree_node_base local_988 [8];
  long *local_980;
  iter_impl<nlohmann::basic_json<nlohmann::ordered_map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>const>
  aiStack_978 [8];
  undefined8 *local_970;
  _Rb_tree_node_base *local_958;
  undefined8 *local_950;
  long local_948;
  undefined8 local_940;
  _Rb_tree_node_base *local_938;
  long local_930;
  long local_928;
  undefined8 local_920;
  double local_918;
  undefined4 local_910 [2];
  _Rb_tree_node *local_908;
  _Rb_tree_node_base *local_900;
  _Rb_tree_node_base *p_Stack_8f8;
  undefined8 local_8f0;
  _Rb_tree a_Stack_8e8 [8];
  undefined4 local_8e0 [2];
  allocator *local_8d8;
  allocator *local_8d0;
  allocator *paStack_8c8;
  undefined8 local_8c0;
  _Rb_tree_node_base *local_8b8;
  undefined8 *local_8b0;
  _Rb_tree_node_base *local_8a8;
  _Rb_tree_node_base *local_8a0;
  _Rb_tree_node_base *local_898;
  long local_890;
  _Rb_tree_node_base *local_888;
  ulong local_880;
  _Rb_tree_node *local_878;
  _Rb_tree_node_base *local_870;
  _Rb_tree_node_base *local_868;
  long local_860;
  undefined8 local_858;
  undefined1 local_850;
  allocator **local_848;
  ulong *local_840;
  allocator *local_838 [2];
  undefined8 local_828;
  undefined8 uStack_820;
  char local_818;
  allocator **local_810;
  ulong *local_808;
  allocator *local_800;
  ulong local_7f8;
  undefined8 local_7f0;
  undefined8 local_7e8;
  ulong uStack_7e0;
  undefined8 local_7d8;
  undefined8 uStack_7d0;
  undefined8 local_7c8;
  undefined8 uStack_7c0;
  undefined8 local_7b8;
  allocator **local_410;
  ulong *local_408;
  allocator *local_400;
  ulong local_3f8;
  undefined8 local_3f0;
  undefined8 local_3e8;
  ulong uStack_3e0;
  undefined8 local_3d8;
  undefined8 uStack_3d0;
  undefined8 local_3c8;
  undefined8 uStack_3c0;
  undefined8 local_3b8;
  undefined8 uStack_3b0;
  ulong local_3a8;
  undefined8 uStack_3a0;
  undefined8 uStack_398;
  undefined8 uStack_390;
  undefined8 local_388;
  undefined8 uStack_380;
  undefined8 local_378;
  undefined8 uStack_370;
  undefined8 local_368;
  undefined8 uStack_360;
  undefined8 local_358;
  undefined8 uStack_350;
  undefined8 local_348;
  undefined8 uStack_340;
  undefined8 local_338;
  undefined8 uStack_330;
  undefined8 local_328;
  undefined8 uStack_320;
  undefined8 local_318;
  undefined8 uStack_310;
  undefined8 local_308;
  undefined8 uStack_300;
  undefined8 local_2f8;
  undefined8 uStack_2f0;
  undefined8 local_2e8;
  undefined8 uStack_2e0;
  undefined8 local_2d8;
  undefined8 uStack_2d0;
  undefined8 uStack_2c8;
  undefined8 uStack_2c0;
  undefined8 local_2b8;
  undefined8 uStack_2b0;
  undefined8 uStack_2a8;
  undefined8 local_2a0;
  undefined8 local_298;
  undefined8 uStack_290;
  undefined8 uStack_288;
  undefined8 uStack_280;
  undefined8 local_278;
  undefined8 uStack_270;
  undefined8 local_268;
  undefined8 uStack_260;
  undefined8 local_258;
  undefined8 uStack_250;
  undefined8 uStack_248;
  undefined8 uStack_240;
  undefined8 local_238;
  undefined8 uStack_230;
  undefined8 local_228;
  undefined8 uStack_220;
  undefined8 local_218;
  undefined8 uStack_210;
  undefined8 local_208;
  undefined8 uStack_200;
  undefined8 local_1f8;
  undefined8 local_1f0;
  undefined1 local_1e8;
  long local_8;
  
  local_8 = ___stack_chk_guard;
  if ((this[900] == (ControllerUdpNode)0x0) || (this[0x678] != (ControllerUdpNode)0x0)) {
    uVar11 = *(uint *)(this + 0x65c);
    receive_datagram_abi_cxx11_((int)this,(ulong)uVar11);
    if ((char)uStack_7e0 != '\0') {
      while( true ) {
        receive_datagram_abi_cxx11_((int)this,(ulong)uVar11);
        paVar21 = local_800;
        ppaVar8 = local_810;
        if ((char)uStack_3e0 == '\0') break;
        if ((char)uStack_7e0 == '\0') {
          if (local_410 == &local_400) {
            local_7f8 = local_3f8;
            local_810 = &local_800;
          }
          else {
            local_810 = local_410;
          }
          local_800 = local_400;
          local_7f0 = local_3f0;
          local_7e8 = local_3e8;
          uStack_7e0 = CONCAT71(uStack_7e0._1_7_,1);
          local_808 = local_408;
        }
        else {
          if (local_410 == &local_400) {
            if (local_408 != (ulong *)0x0) {
              if (local_408 == (ulong *)0x1) {
                *(undefined1 *)local_810 = local_400._0_1_;
              }
              else {
                memcpy(local_810,&local_400,(size_t)local_408);
              }
            }
            *(undefined1 *)((long)local_810 + (long)local_408) = 0;
          }
          else {
            local_810 = local_410;
            if ((ppaVar8 == &local_800) || (local_800 = local_400, ppaVar8 == (allocator **)0x0)) {
              local_800 = local_400;
              local_410 = &local_400;
            }
            else {
              local_410 = ppaVar8;
              local_400 = paVar21;
            }
          }
          local_808 = local_408;
          local_408 = (ulong *)0x0;
          *(undefined1 *)local_410 = 0;
          local_7f0 = local_3f0;
          local_7e8 = local_3e8;
          if (((char)uStack_3e0 != '\0') &&
             (uStack_3e0 = uStack_3e0 & 0xffffffffffffff00, local_410 != &local_400)) {
            operator_delete(local_410,(ulong)(local_400 + 1));
          }
        }
      }
      local_818 = '\0';
      if ((char)uStack_7e0 != '\0') {
        local_848 = local_838;
        if (local_810 != &local_800) {
          local_848 = local_810;
        }
        local_838[0] = local_800;
        local_840 = local_808;
        paVar21 = (allocator *)0x1;
        local_828 = local_7f0;
        uStack_820 = local_7e8;
        local_410 = (allocator **)0x0;
        local_408 = (ulong *)0x0;
        local_818 = '\x01';
        local_808 = (ulong *)0x0;
        local_800 = (allocator *)((ulong)local_800 & 0xffffffffffffff00);
        uStack_7e0 = (ulong)uStack_7e0._1_7_ << 8;
        local_400 = (allocator *)0x0;
        local_3f8 = 0;
        local_810 = &local_800;
        nlohmann::
        basic_json<nlohmann::ordered_map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
        ::parse<std::__cxx11::string_const&>
                  ((basic_json<nlohmann::ordered_map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
                    *)&local_848,(string *)&local_410,1,0);
        if (local_400 != (allocator *)0x0) {
          paVar21 = (allocator *)0x3;
          (*(code *)local_400)((string *)&local_410,(string *)&local_410);
        }
        nlohmann::
        basic_json<nlohmann::ordered_map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
        ::cend();
        plVar7 = local_980;
        if (local_988[0] == (_Rb_tree_node_base)0x1) {
          std::__cxx11::string::string<std::allocator<char>>
                    ((string *)&local_410,"user_height",paVar21);
          __n = local_408;
          ppaVar8 = local_410;
          puVar15 = (undefined8 *)*plVar7;
          puVar26 = (undefined8 *)plVar7[1];
          local_970 = puVar15;
          while ((puVar15 != puVar26 &&
                 (((ulong *)puVar15[1] != __n ||
                  ((local_970 = puVar15, __n != (ulong *)0x0 &&
                   (iVar10 = memcmp((void *)*puVar15,ppaVar8,(size_t)__n), iVar10 != 0))))))) {
            puVar15 = puVar15 + 6;
            local_970 = puVar26;
          }
          if (ppaVar8 != &local_400) {
            operator_delete(ppaVar8,(ulong)(local_400 + 1));
          }
        }
        nlohmann::
        basic_json<nlohmann::ordered_map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
        ::cend();
        bVar9 = nlohmann::detail::
                iter_impl<nlohmann::basic_json<nlohmann::ordered_map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>const>
                ::operator==(aiStack_978,(iter_impl *)&local_888);
        if ((!bVar9) &&
           (pcVar12 = (char *)nlohmann::detail::
                              iter_impl<nlohmann::basic_json<nlohmann::ordered_map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>const>
                              ::operator->(aiStack_978), (byte)(*pcVar12 - 5U) < 3)) {
          pbVar17 = (basic_json *)
                    nlohmann::detail::
                    iter_impl<nlohmann::basic_json<nlohmann::ordered_map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>const>
                    ::operator->(aiStack_978);
          local_938 = (_Rb_tree_node_base *)0x0;
          nlohmann::detail::
          get_arithmetic_value<nlohmann::basic_json<nlohmann::ordered_map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>,double,0>
                    (pbVar17,(double *)&local_938);
          if (*(double *)(this + 0x548) < (double)local_938) {
            pbVar17 = (basic_json *)
                      nlohmann::detail::
                      iter_impl<nlohmann::basic_json<nlohmann::ordered_map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>const>
                      ::operator->(aiStack_978);
            local_918 = 0.0;
            nlohmann::detail::
            get_arithmetic_value<nlohmann::basic_json<nlohmann::ordered_map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>,double,0>
                      (pbVar17,&local_918);
            *(double *)(this + 0x398) = local_918;
            dVar33 = *(double *)(this + 0x3a0) / local_918;
            if (*(double *)(this + 0x558) <= *(double *)(this + 0x3a0) / local_918) {
              dVar33 = *(double *)(this + 0x558);
            }
            if (dVar33 <= *(double *)(this + 0x550)) {
              dVar33 = *(double *)(this + 0x550);
            }
            *(double *)(this + 0x390) = dVar33;
          }
        }
        psVar22 = (string *)&(anonymous_namespace)::kTrackedKeypoints;
        local_910[0] = 0;
        local_908 = (_Rb_tree_node *)0x0;
        local_8f0 = 0;
        local_900 = (_Rb_tree_node_base *)local_910;
        p_Stack_8f8 = (_Rb_tree_node_base *)local_910;
        do {
          plVar7 = local_980;
          local_8b0 = (undefined8 *)0x0;
          local_8a8 = (_Rb_tree_node_base *)0x0;
          local_8a0 = (_Rb_tree_node_base *)0x8000000000000000;
          local_8b8 = local_988;
          if (local_988[0] == (_Rb_tree_node_base)0x1) {
            puVar26 = (undefined8 *)local_980[1];
            puVar15 = (undefined8 *)*local_980;
            if (puVar26 != puVar15) {
              pvVar1 = *(void **)psVar22;
              sVar5 = *(size_t *)(psVar22 + 8);
              local_8b0 = puVar26;
              do {
                if ((puVar15[1] == sVar5) &&
                   ((sVar5 == 0 || (iVar10 = memcmp((void *)*puVar15,pvVar1,sVar5), iVar10 == 0))))
                break;
                puVar15 = puVar15 + 6;
              } while (puVar26 != puVar15);
            }
            local_880 = plVar7[1];
            local_878 = (_Rb_tree_node *)0x0;
            local_870 = (_Rb_tree_node_base *)0x8000000000000000;
            local_8b0 = puVar15;
          }
          else if (local_988[0] == (_Rb_tree_node_base)0x2) {
            local_8a8 = (_Rb_tree_node_base *)local_980[1];
            local_880 = 0;
            local_878 = (_Rb_tree_node *)local_980[1];
            local_870 = (_Rb_tree_node_base *)0x8000000000000000;
          }
          else {
            local_8a0 = (_Rb_tree_node_base *)0x1;
            local_880 = 0;
            local_878 = (_Rb_tree_node *)0x0;
            local_870 = (_Rb_tree_node_base *)0x1;
          }
          local_888 = local_988;
          bVar9 = nlohmann::detail::
                  iter_impl<nlohmann::basic_json<nlohmann::ordered_map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>const>
                  ::operator==((iter_impl<nlohmann::basic_json<nlohmann::ordered_map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>const>
                                *)&local_8b8,(iter_impl *)&local_888);
          if ((!bVar9) &&
             (pcVar12 = (char *)nlohmann::detail::
                                iter_impl<nlohmann::basic_json<nlohmann::ordered_map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>const>
                                ::operator->((iter_impl<nlohmann::basic_json<nlohmann::ordered_map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>const>
                                              *)&local_8b8), *pcVar12 == '\x01')) {
            pbVar17 = (basic_json *)
                      nlohmann::detail::
                      iter_impl<nlohmann::basic_json<nlohmann::ordered_map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>const>
                      ::operator*((iter_impl<nlohmann::basic_json<nlohmann::ordered_map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>const>
                                   *)&local_8b8);
            uVar29 = (anonymous_namespace)::json_number(pbVar17,"px",0.0);
            uVar30 = (anonymous_namespace)::json_number(pbVar17,"py",0.0);
            uVar31 = (anonymous_namespace)::json_number(pbVar17,"pz",0.0);
            puVar15 = (undefined8 *)
                      std::
                      map<std::__cxx11::string,std::array<double,3ul>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,std::array<double,3ul>>>>
                      ::operator[]((map<std::__cxx11::string,std::array<double,3ul>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,std::array<double,3ul>>>>
                                    *)&local_918,psVar22);
            *puVar15 = uVar29;
            puVar15[1] = uVar30;
            puVar15[2] = uVar31;
          }
          psVar22 = psVar22 + 0x20;
        } while (psVar22 != (string *)&std::__ioinit);
        iVar10 = std::__cxx11::string::compare((char *)(this + 0x3b8));
        if (iVar10 == 0) {
          retarget_per_segment((map *)this);
        }
        else {
          local_8e0[0] = 0;
          local_8d8 = (allocator *)0x0;
          local_8c0 = 0;
          local_8d0 = (allocator *)local_8e0;
          paStack_8c8 = (allocator *)local_8e0;
          std::__cxx11::string::string<std::allocator<char>>
                    ((string *)&local_410,"pelvis",(allocator *)local_8e0);
          p_Var18 = (_Rb_tree_node_base *)
                    std::
                    _Rb_tree<std::__cxx11::string,std::pair<std::__cxx11::string_const,std::array<double,3ul>>,std::_Select1st<std::pair<std::__cxx11::string_const,std::array<double,3ul>>>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,std::array<double,3ul>>>>
                    ::find((_Rb_tree<std::__cxx11::string,std::pair<std::__cxx11::string_const,std::array<double,3ul>>,std::_Select1st<std::pair<std::__cxx11::string_const,std::array<double,3ul>>>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,std::array<double,3ul>>>>
                            *)&local_918,(string *)&local_410);
          if (local_410 != &local_400) {
            operator_delete(local_410,(ulong)(local_400 + 1));
          }
          if (local_900 != (_Rb_tree_node_base *)local_910) {
            p_Var19 = local_900;
joined_r0x001af40c:
            do {
              paVar21 = (allocator *)local_8e0;
              if (local_8d8 == (allocator *)0x0) {
LAB_001af498:
                local_8b8 = p_Var19 + 0x20;
                paVar21 = (allocator *)
                          std::
                          _Rb_tree<std::__cxx11::string,std::pair<std::__cxx11::string_const,std::array<double,3ul>>,std::_Select1st<std::pair<std::__cxx11::string_const,std::array<double,3ul>>>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,std::array<double,3ul>>>>
                          ::
                          _M_emplace_hint_unique<std::piecewise_construct_t_const&,std::tuple<std::__cxx11::string_const&>,std::tuple<>>
                                    (a_Stack_8e8,paVar21,
                                     (iter_impl<nlohmann::basic_json<nlohmann::ordered_map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>const>
                                      *)&local_8b8);
              }
              else {
                pvVar1 = *(void **)(p_Var19 + 0x20);
                uVar2 = *(ulong *)(p_Var19 + 0x28);
                paVar27 = local_8d8;
                do {
                  uVar3 = *(ulong *)(paVar27 + 0x28);
                  sVar5 = uVar3;
                  if (uVar2 < uVar3) {
                    sVar5 = uVar2;
                  }
                  if (sVar5 == 0) {
LAB_001af434:
                    uVar13 = uVar3 - uVar2;
                    if ((long)uVar13 < 0x80000000) {
                      if (-0x80000001 < (long)uVar13) goto LAB_001af448;
                      goto LAB_001af520;
                    }
LAB_001af44c:
                    paVar28 = *(allocator **)(paVar27 + 0x10);
                    paVar21 = paVar27;
                  }
                  else {
                    uVar11 = memcmp(*(void **)(paVar27 + 0x20),pvVar1,sVar5);
                    uVar13 = (ulong)uVar11;
                    if (uVar11 == 0) goto LAB_001af434;
LAB_001af448:
                    if (-1 < (int)uVar13) goto LAB_001af44c;
LAB_001af520:
                    paVar28 = *(allocator **)(paVar27 + 0x18);
                  }
                  paVar27 = paVar28;
                } while (paVar28 != (allocator *)0x0);
                if (paVar21 == (allocator *)local_8e0) goto LAB_001af498;
                uVar3 = *(ulong *)(paVar21 + 0x28);
                sVar5 = uVar3;
                if (uVar2 < uVar3) {
                  sVar5 = uVar2;
                }
                if (sVar5 == 0) {
LAB_001af480:
                  uVar13 = uVar2 - uVar3;
                  if ((long)uVar13 < 0x80000000) {
                    if ((long)uVar13 < -0x80000000) goto LAB_001af498;
                    goto LAB_001af494;
                  }
                }
                else {
                  uVar11 = memcmp(pvVar1,*(void **)(paVar21 + 0x20),sVar5);
                  uVar13 = (ulong)uVar11;
                  if (uVar11 == 0) goto LAB_001af480;
LAB_001af494:
                  if ((int)uVar13 < 0) goto LAB_001af498;
                }
              }
              dVar34 = *(double *)(p_Var19 + 0x48);
              dVar33 = *(double *)(p_Var19 + 0x40);
              dVar36 = *(double *)(this + 0x390);
              dVar35 = *(double *)(p_Var19 + 0x50);
              if (p_Var18 != (_Rb_tree_node_base *)local_910) {
                dVar37 = *(double *)(p_Var18 + 0x50);
                dVar38 = *(double *)(p_Var18 + 0x40);
                *(double *)(paVar21 + 0x48) =
                     *(double *)(p_Var18 + 0x48) + dVar36 * (dVar34 - *(double *)(p_Var18 + 0x48));
                *(double *)(paVar21 + 0x40) = dVar38 + dVar36 * (dVar33 - dVar38);
                *(double *)(paVar21 + 0x50) = dVar37 + (dVar35 - dVar37) * dVar36;
                p_Var19 = (_Rb_tree_node_base *)std::_Rb_tree_increment(p_Var19);
                if (p_Var19 == (_Rb_tree_node_base *)local_910) break;
                goto joined_r0x001af40c;
              }
              *(double *)(paVar21 + 0x40) = dVar36 * dVar33;
              *(double *)(paVar21 + 0x48) = dVar36 * dVar34;
              *(double *)(paVar21 + 0x50) = dVar35 * dVar36;
              p_Var19 = (_Rb_tree_node_base *)std::_Rb_tree_increment(p_Var19);
            } while (p_Var19 != p_Var18);
          }
        }
        local_9e0 = (_Rb_tree *)&local_918;
        std::mutex::lock((mutex *)&((pthread_mutex_t *)(this + 0x408))->__data);
        std::
        _Rb_tree<std::__cxx11::string,std::pair<std::__cxx11::string_const,std::array<double,3ul>>,std::_Select1st<std::pair<std::__cxx11::string_const,std::array<double,3ul>>>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,std::array<double,3ul>>>>
        ::operator=((_Rb_tree<std::__cxx11::string,std::pair<std::__cxx11::string_const,std::array<double,3ul>>,std::_Select1st<std::pair<std::__cxx11::string_const,std::array<double,3ul>>>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,std::array<double,3ul>>>>
                     *)(this + 0x438),local_9e0);
        std::
        _Rb_tree<std::__cxx11::string,std::pair<std::__cxx11::string_const,std::array<double,3ul>>,std::_Select1st<std::pair<std::__cxx11::string_const,std::array<double,3ul>>>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,std::array<double,3ul>>>>
        ::operator=((_Rb_tree<std::__cxx11::string,std::pair<std::__cxx11::string_const,std::array<double,3ul>>,std::_Select1st<std::pair<std::__cxx11::string_const,std::array<double,3ul>>>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,std::array<double,3ul>>>>
                     *)(this + 0x468),a_Stack_8e8);
        local_a08 = (_Rb_tree_node_base *)&local_858;
        pthread_mutex_unlock((pthread_mutex_t *)(this + 0x408));
        local_8b0 = (undefined8 *)((ulong)local_8b0 & 0xffffffff00000000);
        p_Var18 = (_Rb_tree_node_base *)&local_8b0;
        psVar22 = (string *)&(anonymous_namespace)::kBodyKeypoints;
        local_8a8 = (_Rb_tree_node_base *)0x0;
        local_890 = 0;
        p_Var19 = (_Rb_tree_node_base *)&local_880;
        local_880 = local_880 & 0xffffffff00000000;
        local_878 = (_Rb_tree_node *)0x0;
        local_860 = 0;
        local_858 = 0;
        local_850 = 0;
        local_8a0 = p_Var18;
        local_898 = p_Var18;
        local_870 = p_Var19;
        local_868 = p_Var19;
        do {
          plVar7 = local_980;
          local_950 = (undefined8 *)0x0;
          local_948 = 0;
          local_940 = 0x8000000000000000;
          local_958 = local_988;
          if (local_988[0] == (_Rb_tree_node_base)0x1) {
            puVar26 = (undefined8 *)local_980[1];
            puVar15 = (undefined8 *)*local_980;
            if (puVar26 != puVar15) {
              pvVar1 = *(void **)psVar22;
              sVar5 = *(size_t *)(psVar22 + 8);
              local_950 = puVar26;
              do {
                if ((puVar15[1] == sVar5) &&
                   ((sVar5 == 0 || (iVar10 = memcmp((void *)*puVar15,pvVar1,sVar5), iVar10 == 0))))
                break;
                puVar15 = puVar15 + 6;
              } while (puVar15 != puVar26);
            }
            local_950 = puVar15;
            local_9f0 = (undefined4 *)
                        std::
                        _Rb_tree<std::__cxx11::string,std::pair<std::__cxx11::string_const,std::array<double,3ul>>,std::_Select1st<std::pair<std::__cxx11::string_const,std::array<double,3ul>>>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,std::array<double,3ul>>>>
                        ::find((_Rb_tree<std::__cxx11::string,std::pair<std::__cxx11::string_const,std::array<double,3ul>>,std::_Select1st<std::pair<std::__cxx11::string_const,std::array<double,3ul>>>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,std::array<double,3ul>>>>
                                *)a_Stack_8e8,psVar22);
            local_930 = plVar7[1];
            local_928 = 0;
            local_920 = 0x8000000000000000;
          }
          else if (local_988[0] == (_Rb_tree_node_base)0x2) {
            local_948 = local_980[1];
            local_9f0 = (undefined4 *)
                        std::
                        _Rb_tree<std::__cxx11::string,std::pair<std::__cxx11::string_const,std::array<double,3ul>>,std::_Select1st<std::pair<std::__cxx11::string_const,std::array<double,3ul>>>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,std::array<double,3ul>>>>
                        ::find((_Rb_tree<std::__cxx11::string,std::pair<std::__cxx11::string_const,std::array<double,3ul>>,std::_Select1st<std::pair<std::__cxx11::string_const,std::array<double,3ul>>>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,std::array<double,3ul>>>>
                                *)a_Stack_8e8,psVar22);
            local_930 = 0;
            local_928 = plVar7[1];
            local_920 = 0x8000000000000000;
          }
          else {
            local_940 = 1;
            local_9f0 = (undefined4 *)
                        std::
                        _Rb_tree<std::__cxx11::string,std::pair<std::__cxx11::string_const,std::array<double,3ul>>,std::_Select1st<std::pair<std::__cxx11::string_const,std::array<double,3ul>>>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,std::array<double,3ul>>>>
                        ::find((_Rb_tree<std::__cxx11::string,std::pair<std::__cxx11::string_const,std::array<double,3ul>>,std::_Select1st<std::pair<std::__cxx11::string_const,std::array<double,3ul>>>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,std::array<double,3ul>>>>
                                *)a_Stack_8e8,psVar22);
            local_930 = 0;
            local_928 = 0;
            local_920 = 1;
          }
          local_938 = local_988;
          bVar9 = nlohmann::detail::
                  iter_impl<nlohmann::basic_json<nlohmann::ordered_map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>const>
                  ::operator==((iter_impl<nlohmann::basic_json<nlohmann::ordered_map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>const>
                                *)&local_958,(iter_impl *)&local_938);
          p_Var23 = p_Var18;
          if (bVar9) {
            _Var6 = (_Rb_tree_node_base)0x0;
            *local_a08 = (_Rb_tree_node_base)0x0;
            if (local_8a8 != (_Rb_tree_node_base *)0x0) goto LAB_001ae818;
LAB_001ae89c:
            p_Var14 = operator_new(0x48);
            lVar16 = *(long *)psVar22;
            lVar4 = *(long *)(psVar22 + 8);
            p_Var24 = p_Var14 + 0x20;
            *(_Rb_tree_node_base **)(p_Var14 + 0x20) = p_Var14 + 0x30;
            std::__cxx11::string::_M_construct<char*>(p_Var24,lVar16,lVar16 + lVar4);
            p_Var14[0x40] = (_Rb_tree_node_base)0x0;
            auVar42 = std::
                      _Rb_tree<std::__cxx11::string,std::pair<std::__cxx11::string_const,bool>,std::_Select1st<std::pair<std::__cxx11::string_const,bool>>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,bool>>>
                      ::_M_get_insert_hint_unique_pos
                                ((_Rb_tree<std::__cxx11::string,std::pair<std::__cxx11::string_const,bool>,std::_Select1st<std::pair<std::__cxx11::string_const,bool>>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,bool>>>
                                  *)&local_8b8,p_Var23,p_Var24);
            p_Var23 = auVar42._8_8_;
            lVar16 = auVar42._0_8_;
            if (p_Var23 != (_Rb_tree_node_base *)0x0) {
              bVar9 = p_Var23 == p_Var18 || lVar16 != 0;
              if (p_Var23 != p_Var18 && lVar16 == 0) {
                std::__cxx11::string::compare(*(string **)(p_Var14 + 0x20));
                bVar9 = (bool)(extraout_var >> 7);
              }
              std::_Rb_tree_insert_and_rebalance(bVar9,p_Var14,p_Var23,p_Var18);
              local_890 = local_890 + 1;
              goto LAB_001ae91c;
            }
            if (p_Var14 + 0x30 != *(_Rb_tree_node_base **)p_Var24) {
              operator_delete(*(_Rb_tree_node_base **)p_Var24,*(long *)(p_Var14 + 0x30) + 1);
            }
            operator_delete(p_Var14,0x48);
            *(_Rb_tree_node_base *)(lVar16 + 0x40) = _Var6;
            p_Var23 = p_Var19;
            if (local_878 != (_Rb_tree_node *)0x0) goto LAB_001ae928;
LAB_001ae9b0:
            p_Var24 = operator_new(0x78);
            lVar16 = *(long *)psVar22;
            lVar4 = *(long *)(psVar22 + 8);
            p_Var14 = p_Var24 + 0x20;
            *(_Rb_tree_node_base **)(p_Var24 + 0x20) = p_Var24 + 0x30;
            std::__cxx11::string::_M_construct<char*>(p_Var14,lVar16,lVar16 + lVar4);
            *(undefined8 *)(p_Var24 + 0x48) = 0;
            *(undefined8 *)(p_Var24 + 0x40) = 0;
            *(undefined8 *)(p_Var24 + 0x58) = 0;
            *(undefined8 *)(p_Var24 + 0x50) = 0;
            *(undefined8 *)(p_Var24 + 0x68) = 0;
            *(undefined8 *)(p_Var24 + 0x60) = 0;
            *(undefined8 *)(p_Var24 + 0x70) = 0x3ff0000000000000;
            auVar42 = std::
                      _Rb_tree<std::__cxx11::string,std::pair<std::__cxx11::string_const,geometry_msgs::msg::Pose_<std::allocator<void>>>,std::_Select1st<std::pair<std::__cxx11::string_const,geometry_msgs::msg::Pose_<std::allocator<void>>>>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,geometry_msgs::msg::Pose_<std::allocator<void>>>>>
                      ::_M_get_insert_hint_unique_pos
                                ((_Rb_tree<std::__cxx11::string,std::pair<std::__cxx11::string_const,geometry_msgs::msg::Pose_<std::allocator<void>>>,std::_Select1st<std::pair<std::__cxx11::string_const,geometry_msgs::msg::Pose_<std::allocator<void>>>>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,geometry_msgs::msg::Pose_<std::allocator<void>>>>>
                                  *)&local_888,p_Var23,p_Var14);
            p_Var20 = auVar42._8_8_;
            p_Var23 = auVar42._0_8_;
            if (p_Var20 == (_Rb_tree_node_base *)0x0) {
              if (p_Var24 + 0x30 != *(_Rb_tree_node_base **)p_Var14) {
                operator_delete(*(_Rb_tree_node_base **)p_Var14,*(long *)(p_Var24 + 0x30) + 1);
              }
              operator_delete(p_Var24,0x78);
            }
            else {
              bVar9 = p_Var23 != (_Rb_tree_node_base *)0x0 || p_Var20 == p_Var19;
              if (p_Var23 == (_Rb_tree_node_base *)0x0 && p_Var20 != p_Var19) {
                std::__cxx11::string::compare(*(string **)(p_Var24 + 0x20));
                bVar9 = (bool)(extraout_var_00 >> 7);
              }
              std::_Rb_tree_insert_and_rebalance(bVar9,p_Var24,p_Var20,p_Var19);
              local_860 = local_860 + 1;
              p_Var23 = p_Var24;
            }
          }
          else {
            pcVar12 = (char *)nlohmann::detail::
                              iter_impl<nlohmann::basic_json<nlohmann::ordered_map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>const>
                              ::operator->((iter_impl<nlohmann::basic_json<nlohmann::ordered_map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>const>
                                            *)&local_958);
            _Var6 = (_Rb_tree_node_base)(*pcVar12 == '\x01' && local_9f0 != local_8e0);
            *local_a08 = _Var6;
            if (local_8a8 == (_Rb_tree_node_base *)0x0) goto LAB_001ae89c;
LAB_001ae818:
            pvVar1 = *(void **)psVar22;
            uVar2 = *(ulong *)(psVar22 + 8);
            p_Var14 = p_Var18;
            p_Var23 = local_8a8;
            do {
              uVar3 = *(ulong *)(p_Var23 + 0x28);
              sVar5 = uVar3;
              if (uVar2 < uVar3) {
                sVar5 = uVar2;
              }
              if (sVar5 == 0) {
LAB_001ae83c:
                uVar13 = uVar3 - uVar2;
                if ((long)uVar13 < 0x80000000) {
                  if (-0x80000001 < (long)uVar13) goto LAB_001ae850;
                  goto LAB_001af194;
                }
LAB_001ae854:
                p_Var24 = *(_Rb_tree_node_base **)(p_Var23 + 0x10);
                p_Var14 = p_Var23;
              }
              else {
                uVar11 = memcmp(*(void **)(p_Var23 + 0x20),pvVar1,sVar5);
                uVar13 = (ulong)uVar11;
                if (uVar11 == 0) goto LAB_001ae83c;
LAB_001ae850:
                if (-1 < (int)uVar13) goto LAB_001ae854;
LAB_001af194:
                p_Var24 = *(_Rb_tree_node_base **)(p_Var23 + 0x18);
              }
              p_Var23 = p_Var24;
            } while (p_Var24 != (_Rb_tree_node_base *)0x0);
            p_Var23 = p_Var14;
            if (p_Var14 == p_Var18) goto LAB_001ae89c;
            uVar3 = *(ulong *)(p_Var14 + 0x28);
            sVar5 = uVar3;
            if (uVar2 < uVar3) {
              sVar5 = uVar2;
            }
            if (sVar5 == 0) {
LAB_001ae884:
              uVar13 = uVar2 - uVar3;
              if ((long)uVar13 < 0x80000000) {
                if ((long)uVar13 < -0x80000000) goto LAB_001ae89c;
                goto LAB_001ae898;
              }
            }
            else {
              uVar11 = memcmp(pvVar1,*(void **)(p_Var14 + 0x20),sVar5);
              uVar13 = (ulong)uVar11;
              if (uVar11 == 0) goto LAB_001ae884;
LAB_001ae898:
              if ((int)uVar13 < 0) goto LAB_001ae89c;
            }
LAB_001ae91c:
            p_Var14[0x40] = _Var6;
            p_Var23 = p_Var19;
            if (local_878 == (_Rb_tree_node *)0x0) goto LAB_001ae9b0;
LAB_001ae928:
            pvVar1 = *(void **)psVar22;
            uVar2 = *(ulong *)(psVar22 + 8);
            p_Var23 = p_Var19;
            p_Var25 = local_878;
            do {
              uVar3 = *(ulong *)(p_Var25 + 0x28);
              sVar5 = uVar3;
              if (uVar2 < uVar3) {
                sVar5 = uVar2;
              }
              if (sVar5 == 0) {
LAB_001ae94c:
                uVar13 = uVar3 - uVar2;
                if ((long)uVar13 < 0x80000000) {
                  if (-0x80000001 < (long)uVar13) goto LAB_001ae960;
                  goto LAB_001af19c;
                }
LAB_001ae964:
                p_Var14 = *(_Rb_tree_node_base **)(p_Var25 + 0x10);
                p_Var23 = (_Rb_tree_node_base *)p_Var25;
              }
              else {
                uVar11 = memcmp(*(void **)(p_Var25 + 0x20),pvVar1,sVar5);
                uVar13 = (ulong)uVar11;
                if (uVar11 == 0) goto LAB_001ae94c;
LAB_001ae960:
                if (-1 < (int)uVar13) goto LAB_001ae964;
LAB_001af19c:
                p_Var14 = *(_Rb_tree_node_base **)(p_Var25 + 0x18);
              }
              p_Var25 = (_Rb_tree_node *)p_Var14;
            } while (p_Var14 != (_Rb_tree_node_base *)0x0);
            if (p_Var23 == p_Var19) goto LAB_001ae9b0;
            uVar3 = *(ulong *)(p_Var23 + 0x28);
            sVar5 = uVar3;
            if (uVar2 < uVar3) {
              sVar5 = uVar2;
            }
            if (sVar5 == 0) {
LAB_001ae998:
              uVar13 = uVar2 - uVar3;
              if ((long)uVar13 < 0x80000000) {
                if ((long)uVar13 < -0x80000000) goto LAB_001ae9b0;
                goto LAB_001ae9ac;
              }
            }
            else {
              uVar11 = memcmp(pvVar1,*(void **)(p_Var23 + 0x20),sVar5);
              uVar13 = (ulong)uVar11;
              if (uVar11 == 0) goto LAB_001ae998;
LAB_001ae9ac:
              if ((int)uVar13 < 0) goto LAB_001ae9b0;
            }
          }
          if ((bool)_Var6) {
            pbVar17 = (basic_json *)
                      nlohmann::detail::
                      iter_impl<nlohmann::basic_json<nlohmann::ordered_map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>const>
                      ::operator*((iter_impl<nlohmann::basic_json<nlohmann::ordered_map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>const>
                                   *)&local_958);
            uVar41 = *(undefined8 *)(local_9f0 + 0x10);
            uVar40 = *(undefined8 *)(local_9f0 + 0x12);
            uVar39 = *(undefined8 *)(local_9f0 + 0x14);
            uVar29 = (anonymous_namespace)::json_number(pbVar17,"qx",0.0);
            uVar30 = (anonymous_namespace)::json_number(pbVar17,"qy",0.0);
            uVar31 = (anonymous_namespace)::json_number(pbVar17,"qz",0.0);
            uVar32 = (anonymous_namespace)::json_number(pbVar17,"qw",1.0);
            *(undefined8 *)(p_Var23 + 0x40) = uVar41;
            *(undefined8 *)(p_Var23 + 0x48) = uVar40;
            *(undefined8 *)(p_Var23 + 0x50) = uVar39;
            *(undefined8 *)(p_Var23 + 0x58) = uVar29;
            *(undefined8 *)(p_Var23 + 0x60) = uVar30;
            *(undefined8 *)(p_Var23 + 0x68) = uVar31;
            *(undefined8 *)(p_Var23 + 0x70) = uVar32;
          }
          else {
            *(undefined8 *)(p_Var23 + 0x70) = 0x3ff0000000000000;
            *(undefined8 *)(p_Var23 + 0x48) = 0;
            *(undefined8 *)(p_Var23 + 0x40) = 0;
            *(undefined8 *)(p_Var23 + 0x58) = 0;
            *(undefined8 *)(p_Var23 + 0x50) = 0;
            *(undefined8 *)(p_Var23 + 0x68) = 0;
            *(undefined8 *)(p_Var23 + 0x60) = 0;
          }
          psVar22 = psVar22 + 0x20;
          local_a08 = local_a08 + 1;
        } while (psVar22 != (string *)&(anonymous_namespace)::kBodySkeletonEdges);
        local_410 = (allocator **)0x0;
        local_400 = (allocator *)0x0;
        local_3f8 = local_3f8 & 0xffffffffffffff00;
        local_408 = &local_3f8;
        std::__cxx11::string::_M_replace((ulong)&local_408,0,(char *)0x0,0x1c2958);
        uStack_3e0 = 0;
        local_3e8 = 0;
        uStack_3d0 = 0;
        local_3d8 = 0;
        uStack_3c0 = 0;
        local_3c8 = 0;
        uStack_3b0 = 0;
        local_3b8 = 0x3ff0000000000000;
        uStack_3a0 = 0;
        local_3a8 = 0;
        uStack_390 = 0;
        uStack_398 = 0;
        uStack_380 = 0x3ff0000000000000;
        local_388 = 0;
        uStack_370 = 0;
        local_378 = 0;
        uStack_360 = 0;
        local_368 = 0;
        uStack_350 = 0;
        local_358 = 0;
        uStack_340 = 0;
        local_348 = 0x3ff0000000000000;
        uStack_330 = 0;
        local_338 = 0;
        uStack_320 = 0;
        local_328 = 0;
        uStack_310 = 0x3ff0000000000000;
        local_318 = 0;
        uStack_300 = 0;
        local_308 = 0;
        uStack_2f0 = 0;
        local_2f8 = 0;
        uStack_2e0 = 0;
        local_2e8 = 0;
        uStack_2d0 = 0;
        local_2d8 = 0x3ff0000000000000;
        uStack_2c0 = 0;
        uStack_2c8 = 0;
        uStack_2b0 = 0;
        local_2b8 = 0;
        local_2a0 = 0x3ff0000000000000;
        uStack_2a8 = 0;
        uStack_290 = 0;
        local_298 = 0;
        uStack_280 = 0;
        uStack_288 = 0;
        uStack_270 = 0;
        local_278 = 0;
        uStack_260 = 0;
        local_268 = 0x3ff0000000000000;
        uStack_250 = 0;
        local_258 = 0;
        uStack_240 = 0;
        uStack_248 = 0;
        uStack_230 = 0x3ff0000000000000;
        local_238 = 0;
        uStack_220 = 0;
        local_228 = 0;
        uStack_210 = 0;
        local_218 = 0;
        uStack_200 = 0;
        local_208 = 0;
        local_1f8 = 0x3ff0000000000000;
        local_1f0 = 0;
        local_1e8 = 0;
        rclcpp::Node::now();
        local_410 = (allocator **)rclcpp::Time::operator_cast_to_Time_((iter_impl *)&local_938);
        rclcpp::Time::~Time((iter_impl *)&local_938);
        paVar21 = local_400;
        std::__cxx11::string::_M_replace((ulong)&local_408,0,(char *)local_400,0x1c4888);
        std::__cxx11::string::string<std::allocator<char>>
                  ((string *)&local_810,"left_elbow",paVar21);
        puVar15 = (undefined8 *)
                  std::
                  map<std::__cxx11::string,geometry_msgs::msg::Pose_<std::allocator<void>>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,geometry_msgs::msg::Pose_<std::allocator<void>>>>>
                  ::at((map<std::__cxx11::string,geometry_msgs::msg::Pose_<std::allocator<void>>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,geometry_msgs::msg::Pose_<std::allocator<void>>>>>
                        *)&local_888,(string *)&local_810);
        uStack_3e0 = puVar15[1];
        local_3e8 = *puVar15;
        uStack_3d0 = puVar15[3];
        local_3d8 = puVar15[2];
        uStack_3c0 = puVar15[5];
        local_3c8 = puVar15[4];
        local_3b8 = puVar15[6];
        if (local_810 != &local_800) {
          operator_delete(local_810,(ulong)(local_800 + 1));
        }
        std::__cxx11::string::string<std::allocator<char>>
                  ((string *)&local_810,"right_elbow",paVar21);
        puVar15 = (undefined8 *)
                  std::
                  map<std::__cxx11::string,geometry_msgs::msg::Pose_<std::allocator<void>>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,geometry_msgs::msg::Pose_<std::allocator<void>>>>>
                  ::at((map<std::__cxx11::string,geometry_msgs::msg::Pose_<std::allocator<void>>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,geometry_msgs::msg::Pose_<std::allocator<void>>>>>
                        *)&local_888,(string *)&local_810);
        local_3a8 = puVar15[1];
        uStack_3b0 = *puVar15;
        uStack_398 = puVar15[3];
        uStack_3a0 = puVar15[2];
        local_388 = puVar15[5];
        uStack_390 = puVar15[4];
        uStack_380 = puVar15[6];
        if (local_810 != &local_800) {
          operator_delete(local_810,(ulong)(local_800 + 1));
        }
        std::__cxx11::string::string<std::allocator<char>>((string *)&local_810,"torso",paVar21);
        puVar15 = (undefined8 *)
                  std::
                  map<std::__cxx11::string,geometry_msgs::msg::Pose_<std::allocator<void>>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,geometry_msgs::msg::Pose_<std::allocator<void>>>>>
                  ::at((map<std::__cxx11::string,geometry_msgs::msg::Pose_<std::allocator<void>>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,geometry_msgs::msg::Pose_<std::allocator<void>>>>>
                        *)&local_888,(string *)&local_810);
        uStack_370 = puVar15[1];
        local_378 = *puVar15;
        uStack_360 = puVar15[3];
        local_368 = puVar15[2];
        paVar21 = (allocator *)&local_378;
        uStack_350 = puVar15[5];
        local_358 = puVar15[4];
        local_348 = puVar15[6];
        if (local_810 != &local_800) {
          operator_delete(local_810,(ulong)(local_800 + 1));
        }
        std::__cxx11::string::string<std::allocator<char>>((string *)&local_810,"head",paVar21);
        puVar15 = (undefined8 *)
                  std::
                  map<std::__cxx11::string,geometry_msgs::msg::Pose_<std::allocator<void>>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,geometry_msgs::msg::Pose_<std::allocator<void>>>>>
                  ::at((map<std::__cxx11::string,geometry_msgs::msg::Pose_<std::allocator<void>>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,geometry_msgs::msg::Pose_<std::allocator<void>>>>>
                        *)&local_888,(string *)&local_810);
        local_338 = puVar15[1];
        uStack_340 = *puVar15;
        local_328 = puVar15[3];
        uStack_330 = puVar15[2];
        paVar21 = (allocator *)&uStack_340;
        local_318 = puVar15[5];
        uStack_320 = puVar15[4];
        uStack_310 = puVar15[6];
        if (local_810 != &local_800) {
          operator_delete(local_810,(ulong)(local_800 + 1));
        }
        std::__cxx11::string::string<std::allocator<char>>((string *)&local_810,"pelvis",paVar21);
        puVar15 = (undefined8 *)
                  std::
                  map<std::__cxx11::string,geometry_msgs::msg::Pose_<std::allocator<void>>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,geometry_msgs::msg::Pose_<std::allocator<void>>>>>
                  ::at((map<std::__cxx11::string,geometry_msgs::msg::Pose_<std::allocator<void>>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,geometry_msgs::msg::Pose_<std::allocator<void>>>>>
                        *)&local_888,(string *)&local_810);
        uStack_300 = puVar15[1];
        local_308 = *puVar15;
        uStack_2f0 = puVar15[3];
        local_2f8 = puVar15[2];
        paVar21 = (allocator *)&local_308;
        uStack_2e0 = puVar15[5];
        local_2e8 = puVar15[4];
        local_2d8 = puVar15[6];
        if (local_810 != &local_800) {
          operator_delete(local_810,(ulong)(local_800 + 1));
        }
        std::__cxx11::string::string<std::allocator<char>>((string *)&local_810,"left_foot",paVar21)
        ;
        puVar15 = (undefined8 *)
                  std::
                  map<std::__cxx11::string,geometry_msgs::msg::Pose_<std::allocator<void>>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,geometry_msgs::msg::Pose_<std::allocator<void>>>>>
                  ::at((map<std::__cxx11::string,geometry_msgs::msg::Pose_<std::allocator<void>>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,geometry_msgs::msg::Pose_<std::allocator<void>>>>>
                        *)&local_888,(string *)&local_810);
        uStack_2c8 = puVar15[1];
        uStack_2d0 = *puVar15;
        local_2b8 = puVar15[3];
        uStack_2c0 = puVar15[2];
        paVar21 = (allocator *)&uStack_2d0;
        uStack_2a8 = puVar15[5];
        uStack_2b0 = puVar15[4];
        local_2a0 = puVar15[6];
        if (local_810 != &local_800) {
          operator_delete(local_810,(ulong)(local_800 + 1));
        }
        std::__cxx11::string::string<std::allocator<char>>
                  ((string *)&local_810,"right_foot",paVar21);
        puVar15 = (undefined8 *)
                  std::
                  map<std::__cxx11::string,geometry_msgs::msg::Pose_<std::allocator<void>>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,geometry_msgs::msg::Pose_<std::allocator<void>>>>>
                  ::at((map<std::__cxx11::string,geometry_msgs::msg::Pose_<std::allocator<void>>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,geometry_msgs::msg::Pose_<std::allocator<void>>>>>
                        *)&local_888,(string *)&local_810);
        uStack_290 = puVar15[1];
        local_298 = *puVar15;
        uStack_280 = puVar15[3];
        uStack_288 = puVar15[2];
        paVar21 = (allocator *)&local_298;
        uStack_270 = puVar15[5];
        local_278 = puVar15[4];
        local_268 = puVar15[6];
        if (local_810 != &local_800) {
          operator_delete(local_810,(ulong)(local_800 + 1));
        }
        std::__cxx11::string::string<std::allocator<char>>((string *)&local_810,"left_knee",paVar21)
        ;
        puVar15 = (undefined8 *)
                  std::
                  map<std::__cxx11::string,geometry_msgs::msg::Pose_<std::allocator<void>>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,geometry_msgs::msg::Pose_<std::allocator<void>>>>>
                  ::at((map<std::__cxx11::string,geometry_msgs::msg::Pose_<std::allocator<void>>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,geometry_msgs::msg::Pose_<std::allocator<void>>>>>
                        *)&local_888,(string *)&local_810);
        local_258 = puVar15[1];
        uStack_260 = *puVar15;
        uStack_248 = puVar15[3];
        uStack_250 = puVar15[2];
        paVar21 = (allocator *)&uStack_260;
        local_238 = puVar15[5];
        uStack_240 = puVar15[4];
        uStack_230 = puVar15[6];
        if (local_810 != &local_800) {
          operator_delete(local_810,(ulong)(local_800 + 1));
        }
        std::__cxx11::string::string<std::allocator<char>>
                  ((string *)&local_810,"right_knee",paVar21);
        puVar15 = (undefined8 *)
                  std::
                  map<std::__cxx11::string,geometry_msgs::msg::Pose_<std::allocator<void>>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,geometry_msgs::msg::Pose_<std::allocator<void>>>>>
                  ::at((map<std::__cxx11::string,geometry_msgs::msg::Pose_<std::allocator<void>>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,geometry_msgs::msg::Pose_<std::allocator<void>>>>>
                        *)&local_888,(string *)&local_810);
        uStack_220 = puVar15[1];
        local_228 = *puVar15;
        uStack_210 = puVar15[3];
        local_218 = puVar15[2];
        uStack_200 = puVar15[5];
        local_208 = puVar15[4];
        local_1f8 = puVar15[6];
        if (local_810 != &local_800) {
          operator_delete(local_810,(ulong)(local_800 + 1));
        }
        local_1f0 = local_858;
        local_1e8 = local_850;
        rclcpp::Publisher<marvin_msgs::msg::VrBody_<std::allocator<void>>,std::allocator<void>>::
        publish<marvin_msgs::msg::VrBody_<std::allocator<void>>>
                  (*(Publisher<marvin_msgs::msg::VrBody_<std::allocator<void>>,std::allocator<void>>
                     **)(this + 0x808),(VrBody_ *)&local_410);
        local_810 = (allocator **)0x0;
        local_800 = (allocator *)0x0;
        local_7f8 = local_7f8 & 0xffffffffffffff00;
        local_808 = &local_7f8;
        std::__cxx11::string::_M_replace((ulong)&local_808,0,(char *)0x0,0x1c2958);
        local_810 = local_410;
        uStack_7e0 = 0;
        local_7e8 = 0;
        uStack_7d0 = 0;
        local_7d8 = 0;
        uStack_7c0 = 0;
        local_7c8 = 0;
        local_7b8 = 0x3ff0000000000000;
        std::__cxx11::string::_M_assign((string *)&local_808);
        if (local_858._0_1_ != (_Rb_tree_node_base)0x0) {
          local_7b8 = local_3b8;
          uStack_7e0 = uStack_3e0;
          local_7e8 = local_3e8;
          uStack_7d0 = uStack_3d0;
          local_7d8 = local_3d8;
          uStack_7c0 = uStack_3c0;
          local_7c8 = local_3c8;
          rclcpp::
          Publisher<geometry_msgs::msg::PoseStamped_<std::allocator<void>>,std::allocator<void>>::
          publish<geometry_msgs::msg::PoseStamped_<std::allocator<void>>>
                    (*(Publisher<geometry_msgs::msg::PoseStamped_<std::allocator<void>>,std::allocator<void>>
                       **)(this + 0x7e8),(PoseStamped_ *)&local_810);
        }
        if (local_858._1_1_ != '\0') {
          local_7b8 = uStack_380;
          uStack_7e0 = local_3a8;
          local_7e8 = uStack_3b0;
          uStack_7d0 = uStack_398;
          local_7d8 = uStack_3a0;
          uStack_7c0 = local_388;
          local_7c8 = uStack_390;
          rclcpp::
          Publisher<geometry_msgs::msg::PoseStamped_<std::allocator<void>>,std::allocator<void>>::
          publish<geometry_msgs::msg::PoseStamped_<std::allocator<void>>>
                    (*(Publisher<geometry_msgs::msg::PoseStamped_<std::allocator<void>>,std::allocator<void>>
                       **)(this + 0x7f8),(PoseStamped_ *)&local_810);
        }
        if ((0.0 < *(double *)(this + 0x3b0)) &&
           (lVar16 = rclcpp::PublisherBase::get_subscription_count(), lVar16 != 0)) {
          lVar16 = std::chrono::_V2::steady_clock::now();
          if ((*(long *)(this + 0x538) == 0) ||
             ((1.0 / *(double *)(this + 0x3b0)) * 1000000000.0 <=
              (double)(lVar16 - *(long *)(this + 0x538)))) {
            *(long *)(this + 0x538) = lVar16;
            publish_body_markers(this,(map *)&local_888,(map *)&local_8b8,(Time_ *)&local_410);
          }
        }
        if (local_808 != &local_7f8) {
          operator_delete(local_808,local_7f8 + 1);
        }
        if (local_408 != &local_3f8) {
          operator_delete(local_408,local_3f8 + 1);
        }
        std::
        _Rb_tree<std::__cxx11::string,std::pair<std::__cxx11::string_const,geometry_msgs::msg::Pose_<std::allocator<void>>>,std::_Select1st<std::pair<std::__cxx11::string_const,geometry_msgs::msg::Pose_<std::allocator<void>>>>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,geometry_msgs::msg::Pose_<std::allocator<void>>>>>
        ::_M_erase(local_878);
        std::
        _Rb_tree<std::__cxx11::string,std::pair<std::__cxx11::string_const,bool>,std::_Select1st<std::pair<std::__cxx11::string_const,bool>>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,bool>>>
        ::_M_erase((_Rb_tree_node *)local_8a8);
        std::
        _Rb_tree<std::__cxx11::string,std::pair<std::__cxx11::string_const,std::array<double,3ul>>,std::_Select1st<std::pair<std::__cxx11::string_const,std::array<double,3ul>>>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,std::array<double,3ul>>>>
        ::_M_erase((_Rb_tree_node *)local_8d8);
        std::
        _Rb_tree<std::__cxx11::string,std::pair<std::__cxx11::string_const,std::array<double,3ul>>,std::_Select1st<std::pair<std::__cxx11::string_const,std::array<double,3ul>>>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,std::array<double,3ul>>>>
        ::_M_erase(local_908);
        nlohmann::
        basic_json<nlohmann::ordered_map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
        ::json_value::destroy((json_value *)&local_980,local_988[0]);
        if ((local_818 != '\0') && (local_818 = '\0', local_848 != local_838)) {
          operator_delete(local_848,(ulong)(local_838[0] + 1));
        }
      }
    }
  }
  if (local_8 - ___stack_chk_guard == 0) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
}

