// IkRequestMuxNode::handle_switch_request

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* IkRequestMuxNode::handle_switch_request(char const*, std::shared_ptr<rmw_request_id_s>,
   std::shared_ptr<marvin_msgs::srv::Int_Request_<std::allocator<void> > >,
   std::shared_ptr<marvin_msgs::srv::Int_Response_<std::allocator<void> > >) */

void __thiscall
IkRequestMuxNode::handle_switch_request
          (IkRequestMuxNode *this,char *param_1,long *param_3,undefined8 *param_4,ulong *param_5)

{
  bool bVar1;
  byte *pbVar2;
  IKRequest_ *pIVar3;
  byte bVar4;
  undefined1 uVar5;
  uint uVar6;
  char cVar7;
  int iVar8;
  int iVar9;
  ulong uVar10;
  long lVar11;
  long lVar12;
  undefined8 uVar13;
  long *plVar14;
  undefined8 *puVar15;
  IKRequest_<std::allocator<void>> *this_00;
  size_t sVar16;
  ulong uVar17;
  ulong uVar18;
  ulong extraout_x1;
  byte *pbVar19;
  uint uVar20;
  undefined8 *local_918;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_910;
  long *local_900 [2];
  long local_8f0 [2];
  long *local_8e0 [2];
  long local_8d0 [2];
  long *local_8c0 [2];
  long local_8b0 [2];
  long *local_8a0 [2];
  long local_890 [2];
  long *local_880 [2];
  long local_870 [2];
  undefined1 *local_860;
  ulong local_858;
  undefined1 local_850;
  undefined7 uStack_84f;
  long *local_840 [2];
  long local_830 [2];
  long *local_820;
  undefined8 local_818;
  long local_810;
  undefined8 uStack_808;
  long *local_420;
  ulong *local_418;
  long local_410;
  ulong local_408 [2];
  undefined8 local_3f8;
  undefined8 uStack_3f0;
  undefined8 local_3e8;
  undefined8 uStack_3e0;
  undefined8 local_3d8;
  undefined8 uStack_3d0;
  undefined8 uStack_3c8;
  undefined8 uStack_3c0;
  undefined8 local_3b8;
  undefined8 uStack_3b0;
  undefined8 uStack_3a8;
  undefined8 uStack_3a0;
  undefined8 local_398;
  undefined8 uStack_390;
  undefined8 local_388;
  undefined8 uStack_380;
  undefined8 uStack_378;
  undefined8 uStack_370;
  undefined8 local_368;
  undefined8 uStack_360;
  undefined8 uStack_358;
  undefined8 uStack_350;
  undefined8 local_348;
  undefined8 uStack_340;
  undefined8 uStack_338;
  undefined8 uStack_330;
  undefined8 local_328;
  undefined8 uStack_320;
  undefined8 uStack_318;
  undefined8 uStack_310;
  undefined8 local_308;
  undefined8 uStack_300;
  undefined8 uStack_2f8;
  undefined8 uStack_2f0;
  undefined8 local_2e8;
  undefined8 uStack_2e0;
  undefined8 uStack_2d8;
  undefined8 uStack_2d0;
  undefined8 local_2c8;
  undefined8 uStack_2c0;
  undefined8 uStack_2b8;
  undefined8 uStack_2b0;
  undefined8 local_2a8;
  undefined8 uStack_2a0;
  undefined8 uStack_298;
  undefined8 uStack_290;
  undefined8 local_288;
  undefined8 uStack_280;
  undefined8 uStack_278;
  undefined8 uStack_270;
  undefined8 local_268;
  undefined8 uStack_260;
  undefined8 uStack_258;
  undefined8 uStack_250;
  undefined8 local_248;
  undefined8 uStack_240;
  undefined8 uStack_238;
  undefined8 uStack_230;
  undefined8 local_228;
  undefined8 uStack_220;
  undefined8 uStack_218;
  undefined8 uStack_210;
  undefined8 local_208;
  undefined8 uStack_200;
  undefined8 uStack_1f8;
  undefined8 uStack_1f0;
  undefined8 local_1e8;
  undefined8 uStack_1e0;
  undefined8 uStack_1d8;
  undefined8 uStack_1d0;
  undefined8 local_1c8;
  undefined8 uStack_1c0;
  undefined8 local_1b8;
  undefined8 uStack_1b0;
  undefined8 local_1a8;
  undefined8 uStack_1a0;
  undefined8 local_198;
  undefined8 local_190;
  undefined2 local_188;
  undefined1 local_186;
  undefined4 local_180;
  undefined4 local_17c;
  undefined1 *local_178;
  undefined8 local_170;
  undefined1 local_168 [16];
  undefined8 local_158;
  undefined8 uStack_150;
  undefined8 uStack_148;
  undefined8 uStack_140;
  undefined8 local_138;
  undefined8 uStack_130;
  undefined8 uStack_128;
  undefined8 uStack_120;
  undefined8 local_118;
  undefined8 uStack_110;
  undefined8 local_108;
  undefined8 uStack_100;
  char local_20 [24];
  long local_8;
  
  local_8 = ___stack_chk_guard;
  if (*param_3 == 0) {
    std::__cxx11::string::string<std::allocator<char>>
              ((string *)local_900,"writer_guid=unavailable request_seq=unavailable",
               (allocator *)0x0);
    uVar18 = *(ulong *)(this + 0x480);
    iVar9 = (int)*(undefined8 *)*param_4;
  }
  else {
    builtin_strncpy(local_20,"0123456789abcdef",0x11);
    local_858 = 0;
    local_850 = 0;
    local_860 = &local_850;
    std::__cxx11::string::reserve((ulong)&local_860);
    pbVar19 = (byte *)*param_3;
    pbVar2 = pbVar19 + 0x10;
    do {
      while( true ) {
        uVar18 = local_858;
        bVar4 = *pbVar19;
        uVar17 = CONCAT71(uStack_84f,local_850);
        uVar10 = local_858 + 1;
        if (local_860 == &local_850) {
          uVar17 = 0xf;
        }
        cVar7 = local_20[(int)(uint)(bVar4 >> 4)];
        if (uVar17 < uVar10) {
          std::__cxx11::string::_M_mutate((ulong)&local_860,local_858,(char *)0x0,0);
        }
        local_860[uVar18] = cVar7;
        cVar7 = local_20[(int)(bVar4 & 0xf)];
        local_860[uVar10] = 0;
        uVar17 = CONCAT71(uStack_84f,local_850);
        uVar18 = uVar18 + 2;
        if (local_860 == &local_850) {
          uVar17 = 0xf;
        }
        if (uVar17 < uVar18) break;
        local_860[uVar10] = cVar7;
        pbVar19 = pbVar19 + 1;
        local_860[uVar18] = 0;
        local_858 = uVar18;
        if (pbVar2 == pbVar19) goto LAB_00162308;
      }
      local_858 = uVar10;
      std::__cxx11::string::_M_mutate((ulong)&local_860,uVar10,(char *)0x0,0);
      pbVar19 = pbVar19 + 1;
      local_860[uVar10] = cVar7;
      local_860[uVar18] = 0;
      local_858 = uVar18;
    } while (pbVar2 != pbVar19);
LAB_00162308:
    local_858 = uVar18;
    std::operator+("writer_guid=",(string *)&local_860);
    std::operator+((string *)&local_820," request_seq=");
    uVar10 = *(ulong *)(*param_3 + 0x10);
    uVar18 = -uVar10;
    if (-1 < (long)uVar10) {
      uVar18 = uVar10;
    }
    lVar11 = -((long)uVar10 >> 0x3f);
    if (uVar18 < 10) {
      iVar9 = 1;
    }
    else if (uVar18 < 100) {
      iVar9 = 2;
    }
    else if (uVar18 < 1000) {
      iVar9 = 3;
    }
    else if (uVar18 < 10000) {
      iVar9 = 4;
    }
    else {
      uVar17 = uVar18;
      iVar9 = 1;
      do {
        iVar8 = iVar9;
        iVar9 = iVar8 + 4;
        if (uVar17 < 100000) goto LAB_001623e8;
        if (uVar17 < 1000000) {
          iVar9 = iVar8 + 5;
          goto LAB_001623e8;
        }
        if (uVar17 < 10000000) {
          iVar9 = iVar8 + 6;
          goto LAB_001623e8;
        }
        bVar1 = 99999999 < uVar17;
        uVar17 = uVar17 / 10000;
      } while (bVar1);
      iVar9 = iVar8 + 7;
    }
LAB_001623e8:
    local_840[0] = local_830;
    std::__cxx11::string::_M_construct((ulong)local_840,(char)iVar9 - (char)((long)uVar10 >> 0x3f));
    uVar20 = iVar9 - 1;
    uVar10 = uVar18;
    if (99 < uVar18) {
      do {
        uVar6 = uVar20 - 1;
        uVar18 = uVar10 / 100;
        lVar12 = (uVar10 % 100) * 2;
        uVar5 = (&std::__detail::__to_chars_10_impl<unsigned_long>(char*,unsigned_int,unsigned_long)
                  ::__digits)[lVar12];
        *(char *)((long)local_840[0] + (ulong)uVar20 + lVar11) =
             "0010203040506070809101112131415161718192021222324252627282930313233343536373839404142434445464748495051525354555657585960616263646566676869707172737475767778798081828384858687888990919293949596979899"
             [lVar12];
        uVar20 = uVar20 - 2;
        *(undefined1 *)((long)local_840[0] + (ulong)uVar6 + lVar11) = uVar5;
        bVar1 = 9999 < uVar10;
        uVar10 = uVar18;
      } while (bVar1);
    }
    if (uVar18 < 10) {
      cVar7 = (char)uVar18 + '0';
    }
    else {
      cVar7 = (&std::__detail::__to_chars_10_impl<unsigned_long>(char*,unsigned_int,unsigned_long)::
                __digits)[uVar18 * 2];
      *(char *)((long)local_840[0] + lVar11 + 1) =
           "0010203040506070809101112131415161718192021222324252627282930313233343536373839404142434445464748495051525354555657585960616263646566676869707172737475767778798081828384858687888990919293949596979899"
           [uVar18 * 2];
    }
    *(char *)((long)local_840[0] + lVar11) = cVar7;
    std::operator+((string *)&local_420,(string *)local_840);
    if (local_840[0] != local_830) {
      operator_delete(local_840[0],local_830[0] + 1);
    }
    if (local_420 != &local_410) {
      operator_delete(local_420,local_410 + 1);
    }
    if (local_820 != &local_810) {
      operator_delete(local_820,local_810 + 1);
    }
    if (local_860 != &local_850) {
      operator_delete(local_860,CONCAT71(uStack_84f,local_850) + 1);
    }
    uVar18 = *(ulong *)(this + 0x480);
    iVar9 = (int)*(undefined8 *)*param_4;
  }
  if ((g_rcutils_logging_initialized == '\0') && (iVar8 = rcutils_logging_initialize(), iVar8 != 0))
  {
    fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_qp_controller/src/ik_request_mux_node.cpp:207] error initializing logging: "
           ,1,0x96,_stderr);
    rcutils_get_error_string(&local_820);
    rcutils_get_error_string(&local_420);
    sVar16 = strlen((char *)&local_420);
    fwrite(&local_820,1,sVar16,_stderr);
    fwrite(&DAT_00167cb8,1,1,_stderr);
    rcutils_reset_error();
  }
  rclcpp::Node::get_logger();
  uVar13 = 0;
  if (local_918 != (undefined8 *)0x0) {
    uVar13 = *local_918;
  }
  cVar7 = rcutils_logging_logger_is_enabled_for(uVar13,0x14);
  if (local_910 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_910);
  }
  if (cVar7 != '\0') {
    rclcpp::Node::get_logger();
    uVar13 = 0;
    if (local_918 != (undefined8 *)0x0) {
      uVar13 = *local_918;
    }
    rcutils_log(&handle_switch_request(char_const*,std::shared_ptr<rmw_request_id_s>,std::shared_ptr<marvin_msgs::srv::Int_Request_<std::allocator<void>>>,std::shared_ptr<marvin_msgs::srv::Int_Response_<std::allocator<void>>>)
                 ::__rcutils_logging_location,0x14,uVar13,
                "[control_trace] event=ik_switch_request service=%s %s data=%lld normalized_source=%d old_source=%zu(%s)"
                ,param_1,local_900[0],*(undefined8 *)*param_4,iVar9,*(long *)(this + 0x480),
                *(undefined8 *)(*(long *)(this + 1000) + *(long *)(this + 0x480) * 0x20));
    if (local_910 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_910);
    }
  }
  lVar11 = *(long *)(this + 0x408) - *(long *)(this + 0x400) >> 5;
  if ((iVar9 < 0) || ((int)lVar11 <= iVar9)) {
    puVar15 = (undefined8 *)*param_5;
    *puVar15 = *(undefined8 *)(this + 0x480);
    *(undefined1 *)(puVar15 + 1) = 0;
    std::__cxx11::to_string((__cxx11 *)(lVar11 + -1),(ulong)puVar15);
    std::operator+("Invalid source. Valid range is 0..",(string *)local_8e0);
    std::operator+((string *)local_8c0,". Active source remains ");
    std::__cxx11::to_string(*(__cxx11 **)(this + 0x480),extraout_x1);
    std::operator+((string *)local_8a0,(string *)local_880);
    std::operator+((string *)&local_860," (");
    puVar15 = (undefined8 *)
              std::__cxx11::string::_M_append
                        ((char *)local_840,
                         *(ulong *)(*(long *)(this + 1000) + *(long *)(this + 0x480) * 0x20));
    if ((long *)*puVar15 == puVar15 + 2) {
      local_410 = puVar15[2];
      local_408[0] = puVar15[3];
      local_420 = &local_410;
    }
    else {
      local_410 = puVar15[2];
      local_420 = (long *)*puVar15;
    }
    local_418 = (ulong *)puVar15[1];
    *puVar15 = puVar15 + 2;
    puVar15[1] = 0;
    *(undefined1 *)(puVar15 + 2) = 0;
    std::operator+((string *)&local_420,")");
    std::__cxx11::string::operator=((string *)(*param_5 + 0x10),(string *)&local_820);
    if (local_820 != &local_810) {
      operator_delete(local_820,local_810 + 1);
    }
    if (local_420 != &local_410) {
      operator_delete(local_420,local_410 + 1);
    }
    if (local_840[0] != local_830) {
      operator_delete(local_840[0],local_830[0] + 1);
    }
    if (local_860 != &local_850) {
      operator_delete(local_860,CONCAT71(uStack_84f,local_850) + 1);
    }
    if (local_880[0] != local_870) {
      operator_delete(local_880[0],local_870[0] + 1);
    }
    if (local_8a0[0] != local_890) {
      operator_delete(local_8a0[0],local_890[0] + 1);
    }
    if (local_8c0[0] != local_8b0) {
      operator_delete(local_8c0[0],local_8b0[0] + 1);
    }
    if (local_8e0[0] != local_8d0) {
      operator_delete(local_8e0[0],local_8d0[0] + 1);
    }
    if ((g_rcutils_logging_initialized == '\0') &&
       (iVar9 = rcutils_logging_initialize(), iVar9 != 0)) {
      fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_qp_controller/src/ik_request_mux_node.cpp:220] error initializing logging: "
             ,1,0x96,_stderr);
      rcutils_get_error_string((string *)&local_820);
      rcutils_get_error_string((string *)&local_420);
      sVar16 = strlen((char *)&local_420);
      fwrite((string *)&local_820,1,sVar16,_stderr);
      fwrite(&DAT_00167cb8,1,1,_stderr);
      rcutils_reset_error();
    }
    rclcpp::Node::get_logger();
    uVar13 = 0;
    if (local_918 != (undefined8 *)0x0) {
      uVar13 = *local_918;
    }
    cVar7 = rcutils_logging_logger_is_enabled_for(uVar13,0x1e);
    if (local_910 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_910);
    }
    if (cVar7 != '\0') {
      rclcpp::Node::get_logger();
      uVar13 = 0;
      if (local_918 != (undefined8 *)0x0) {
        uVar13 = *local_918;
      }
      rcutils_log(&handle_switch_request(char_const*,std::shared_ptr<rmw_request_id_s>,std::shared_ptr<marvin_msgs::srv::Int_Request_<std::allocator<void>>>,std::shared_ptr<marvin_msgs::srv::Int_Response_<std::allocator<void>>>)
                   ::__rcutils_logging_location,0x1e,uVar13,&DAT_00167e30,
                  *(undefined8 *)(*param_5 + 0x10));
      if (local_910 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_910);
      }
    }
  }
  else {
    *(undefined8 *)(this + 0x3b0) = 0;
    *(long *)(this + 0x3a0) = *(long *)(this + 0x3a0) + 1;
    lVar12 = (long)iVar9;
    **(undefined1 **)(this + 0x3a8) = 0;
    lVar11 = *(long *)(this + 0x480);
    if (((lVar11 != iVar9) && (this[0x479] != (IkRequestMuxNode)0x0)) &&
       (this_00 = (IKRequest_<std::allocator<void>> *)
                  (*(long *)(this + 0x488) + (long)iVar9 * 0x330),
       this_00[0x328] != (IKRequest_<std::allocator<void>>)0x0)) {
      this_00[0x328] = (IKRequest_<std::allocator<void>>)0x0;
      marvin_msgs::msg::IKRequest_<std::allocator<void>>::~IKRequest_(this_00);
    }
    plVar14 = (long *)*param_5;
    *(long *)(this + 0x480) = lVar12;
    *plVar14 = lVar12;
    *(undefined1 *)(plVar14 + 1) = 1;
    std::__cxx11::to_string(*(__cxx11 **)(this + 0x480),1);
    std::operator+("Active IK request source set to ",(string *)local_880);
    std::operator+((string *)&local_860," (");
    puVar15 = (undefined8 *)
              std::__cxx11::string::_M_append
                        ((char *)local_840,
                         *(ulong *)(*(long *)(this + 1000) + *(long *)(this + 0x480) * 0x20));
    if ((long *)*puVar15 == puVar15 + 2) {
      local_810 = puVar15[2];
      uStack_808 = puVar15[3];
      local_820 = &local_810;
    }
    else {
      local_810 = puVar15[2];
      local_820 = (long *)*puVar15;
    }
    local_818 = puVar15[1];
    *puVar15 = puVar15 + 2;
    puVar15[1] = 0;
    *(undefined1 *)(puVar15 + 2) = 0;
    std::operator+((string *)&local_820,")");
    std::__cxx11::string::operator=((string *)(*param_5 + 0x10),(string *)&local_420);
    if (local_420 != &local_410) {
      operator_delete(local_420,local_410 + 1);
    }
    if (local_820 != &local_810) {
      operator_delete(local_820,local_810 + 1);
    }
    if (local_840[0] != local_830) {
      operator_delete(local_840[0],local_830[0] + 1);
    }
    if (local_860 != &local_850) {
      operator_delete(local_860,CONCAT71(uStack_84f,local_850) + 1);
    }
    if (local_880[0] != local_870) {
      operator_delete(local_880[0],local_870[0] + 1);
    }
    if ((g_rcutils_logging_initialized == '\0') &&
       (iVar9 = rcutils_logging_initialize(), iVar9 != 0)) {
      fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_qp_controller/src/ik_request_mux_node.cpp:240] error initializing logging: "
             ,1,0x96,_stderr);
      rcutils_get_error_string((string *)&local_820);
      rcutils_get_error_string((IKRequest_ *)&local_420);
      sVar16 = strlen((char *)&local_420);
      fwrite((string *)&local_820,1,sVar16,_stderr);
      fwrite(&DAT_00167cb8,1,1,_stderr);
      rcutils_reset_error();
    }
    rclcpp::Node::get_logger();
    uVar13 = 0;
    if (local_918 != (undefined8 *)0x0) {
      uVar13 = *local_918;
    }
    cVar7 = rcutils_logging_logger_is_enabled_for(uVar13,0x14);
    if (local_910 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_910);
    }
    if (cVar7 != '\0') {
      rclcpp::Node::get_logger();
      uVar13 = 0;
      if (local_918 != (undefined8 *)0x0) {
        uVar13 = *local_918;
      }
      rcutils_log(&handle_switch_request(char_const*,std::shared_ptr<rmw_request_id_s>,std::shared_ptr<marvin_msgs::srv::Int_Request_<std::allocator<void>>>,std::shared_ptr<marvin_msgs::srv::Int_Response_<std::allocator<void>>>)
                   ::__rcutils_logging_location,0x14,uVar13,&DAT_00167e30,
                  *(undefined8 *)(*param_5 + 0x10));
      if (local_910 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_910);
      }
    }
    publish_active_source(this);
    if ((lVar12 == lVar11) || (this[0x47a] == (IkRequestMuxNode)0x0)) {
      if ((this[0x478] != (IkRequestMuxNode)0x0) &&
         (pIVar3 = (IKRequest_ *)(*(long *)(this + 0x488) + *(long *)(this + 0x480) * 0x330),
         pIVar3[0x328] != (IKRequest_)0x0)) {
        rclcpp::Publisher<marvin_msgs::msg::IKRequest_<std::allocator<void>>,std::allocator<void>>::
        publish<marvin_msgs::msg::IKRequest_<std::allocator<void>>>
                  (*(Publisher<marvin_msgs::msg::IKRequest_<std::allocator<void>>,std::allocator<void>>
                     **)(this + 0x4a0),pIVar3);
      }
    }
    else {
      local_418 = local_408;
      local_420 = (long *)0x0;
      local_410 = 0;
      local_408[0] = local_408[0] & 0xffffffffffffff00;
      std::__cxx11::string::assign((string *)&local_418,"");
      local_178 = local_168;
      uStack_3f0 = 0;
      local_3f8 = 0;
      uStack_3e0 = 0;
      local_3e8 = 0;
      uStack_3d0 = 0;
      local_3d8 = 0;
      uStack_3c0 = 0;
      uStack_3c8 = 0x3ff0000000000000;
      uStack_3b0 = 0;
      local_3b8 = 0;
      uStack_3a0 = 0;
      uStack_3a8 = 0;
      uStack_390 = 0x3ff0000000000000;
      local_398 = 0;
      uStack_380 = 0;
      local_388 = 0;
      uStack_370 = 0;
      uStack_378 = 0;
      uStack_360 = 0;
      local_368 = 0;
      uStack_350 = 0;
      uStack_358 = 0x3ff0000000000000;
      uStack_340 = 0;
      local_348 = 0;
      uStack_330 = 0;
      uStack_338 = 0;
      uStack_320 = 0x3ff0000000000000;
      local_328 = 0;
      uStack_310 = 0;
      uStack_318 = 0;
      uStack_300 = 0;
      local_308 = 0;
      uStack_2f0 = 0;
      uStack_2f8 = 0;
      uStack_2e0 = 0;
      local_2e8 = 0x3ff0000000000000;
      uStack_2d0 = 0;
      uStack_2d8 = 0;
      uStack_2c0 = 0;
      local_2c8 = 0;
      uStack_2b0 = 0x3ff0000000000000;
      uStack_2b8 = 0;
      uStack_2a0 = 0;
      local_2a8 = 0;
      uStack_290 = 0;
      uStack_298 = 0;
      uStack_280 = 0;
      local_288 = 0;
      uStack_270 = 0;
      uStack_278 = 0x3ff0000000000000;
      uStack_260 = 0;
      local_268 = 0;
      uStack_250 = 0;
      uStack_258 = 0;
      uStack_240 = 0x3ff0000000000000;
      local_248 = 0;
      uStack_230 = 0;
      uStack_238 = 0;
      uStack_220 = 0;
      local_228 = 0;
      uStack_210 = 0;
      uStack_218 = 0;
      uStack_200 = 0;
      local_208 = 0x3ff0000000000000;
      uStack_1f0 = 0;
      uStack_1f8 = 0;
      uStack_1e0 = 0;
      local_1e8 = 0;
      uStack_1d0 = 0x3ff0000000000000;
      uStack_1d8 = 0;
      uStack_1c0 = 0;
      local_1c8 = 0;
      uStack_1b0 = 0;
      local_1b8 = 0;
      uStack_1a0 = 0;
      local_1a8 = 0;
      local_198 = 0x3ff0000000000000;
      local_180 = 0;
      local_17c = 0;
      local_170 = 0;
      local_168[0] = 0;
      std::__cxx11::string::assign((string *)&local_178,"");
      local_190 = 0;
      local_188 = 0;
      uStack_150 = 0;
      local_158 = 0;
      uStack_140 = 0;
      uStack_148 = 0;
      uStack_130 = 0;
      local_138 = 0;
      uStack_120 = 0;
      uStack_128 = 0;
      local_186 = 0;
      uStack_110 = 0;
      local_118 = 0;
      uStack_100 = 0;
      local_108 = 0;
      rclcpp::Node::now();
      local_420 = (long *)rclcpp::Time::operator_cast_to_Time_(&local_918);
      rclcpp::Time::~Time(&local_918);
      local_190 = 0;
      local_188 = 0;
      local_186 = 0;
      rclcpp::Publisher<marvin_msgs::msg::IKRequest_<std::allocator<void>>,std::allocator<void>>::
      publish<marvin_msgs::msg::IKRequest_<std::allocator<void>>>
                (*(Publisher<marvin_msgs::msg::IKRequest_<std::allocator<void>>,std::allocator<void>>
                   **)(this + 0x4a0),(IKRequest_ *)&local_420);
      marvin_msgs::msg::IKRequest_<std::allocator<void>>::~IKRequest_
                ((IKRequest_<std::allocator<void>> *)&local_420);
    }
  }
  trace_switch_result(this,param_1,(string *)local_900,uVar18,(Int_Response_ *)*param_5);
  if (local_900[0] != local_8f0) {
    operator_delete(local_900[0],local_8f0[0] + 1);
  }
  if (local_8 - ___stack_chk_guard == 0) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
}

