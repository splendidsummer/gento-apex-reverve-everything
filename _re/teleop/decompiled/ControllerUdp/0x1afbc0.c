// ControllerUdpNode::listen_udp_arm

/* WARNING: Type propagation algorithm not settling */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* ControllerUdpNode::listen_udp_arm(int, bool) */

void __thiscall ControllerUdpNode::listen_udp_arm(ControllerUdpNode *this,int param_1,bool param_2)

{
  unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
  *puVar1;
  float fVar2;
  undefined8 *puVar3;
  long *plVar4;
  char cVar5;
  undefined1 uVar6;
  int iVar7;
  uint uVar8;
  undefined8 uVar9;
  ControllerUdpNode *pCVar10;
  double *pdVar11;
  double *pdVar12;
  undefined8 *puVar13;
  float *pfVar14;
  Joy_<std::allocator<void>> *this_00;
  ulong uVar15;
  ulong uVar16;
  void *pvVar17;
  size_t sVar18;
  runtime_error *prVar19;
  char *pcVar20;
  unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
  **ppuVar21;
  unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
  *puVar22;
  undefined8 *puVar23;
  Publisher<sensor_msgs::msg::Joy_<std::allocator<void>>,std::allocator<void>> *this_01;
  ControllerUdpNode *pCVar24;
  unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
  *puVar25;
  double dVar26;
  double dVar27;
  double dVar28;
  double dVar29;
  ControllerUdpNode *local_18d0;
  Joy_<std::allocator<void>> *local_1890;
  Joy_<std::allocator<void>> *local_1888;
  basic_json local_1880 [8];
  long *local_1878;
  Joy_<std::allocator<void>> *local_1870;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_1868;
  float local_1860;
  undefined4 uStack_185c;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_1858;
  unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
  **local_1848;
  unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
  *local_1840;
  unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
  *local_1838 [2];
  undefined8 local_1828;
  undefined8 *puStack_1820;
  char local_1818;
  unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
  **local_1410;
  undefined1 *local_1408;
  allocator *local_1400;
  undefined1 local_13f8;
  undefined7 uStack_13f7;
  double local_13e8;
  double dStack_13e0;
  double local_13d8;
  undefined8 uStack_13d0;
  undefined8 local_13c8;
  undefined8 uStack_13c0;
  undefined8 local_13b8;
  char acStack_1010 [1024];
  float local_c10;
  float fStack_c0c;
  unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
  auStack_c08 [1016];
  unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
  **local_810;
  unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
  *local_808;
  unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
  *local_800 [2];
  undefined8 local_7f0;
  undefined8 *puStack_7e8;
  char local_7e0;
  unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
  **local_410;
  unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
  *local_408;
  unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
  *local_400;
  ulong local_3f8;
  char local_3f0;
  undefined7 uStack_3ef;
  undefined8 *local_3e8;
  unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
  *puStack_3e0;
  unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
  *local_3d8;
  float *pfStack_3d0;
  unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
  *local_3c8;
  unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
  *puStack_3c0;
  unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
  auStack_320 [792];
  long local_8;
  
  local_8 = ___stack_chk_guard;
  if ((this[900] != (ControllerUdpNode)0x0) && (this[0x678] == (ControllerUdpNode)0x0))
  goto LAB_001afd58;
  receive_datagram_abi_cxx11_((int)this,(ulong)(uint)param_1);
  if (local_7e0 == '\0') goto LAB_001afd58;
  while( true ) {
    receive_datagram_abi_cxx11_((int)this,(ulong)(uint)param_1);
    puVar22 = local_800[0];
    ppuVar21 = local_810;
    if ((char)puStack_3e0 == '\0') break;
    if (local_7e0 == '\0') {
      local_810 = local_800;
      if (local_410 != &local_400) {
        local_810 = local_410;
      }
      local_800[0] = local_400;
      local_7f0 = CONCAT71(uStack_3ef,local_3f0);
      puStack_7e8 = local_3e8;
      local_7e0 = '\x01';
      local_808 = local_408;
    }
    else {
      if (local_410 == &local_400) {
        if (local_408 !=
            (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
             *)0x0) {
          if (local_408 ==
              (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
               *)0x1) {
            *(undefined1 *)local_810 = local_400._0_1_;
          }
          else {
            memcpy(local_810,&local_400,(size_t)local_408);
          }
        }
        *(unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
          *)((long)local_810 + (long)local_408) =
             (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
              )0x0;
        local_808 = local_408;
      }
      else {
        local_810 = local_410;
        local_808 = local_408;
        if ((ppuVar21 == local_800) ||
           (local_800[0] = local_400,
           ppuVar21 ==
           (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
            **)0x0)) {
          local_800[0] = local_400;
          local_410 = &local_400;
        }
        else {
          local_410 = ppuVar21;
          local_400 = puVar22;
        }
      }
      local_408 = (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
                   *)0x0;
      *(undefined1 *)local_410 = 0;
      local_7f0 = CONCAT71(uStack_3ef,local_3f0);
      puStack_7e8 = local_3e8;
      if (((char)puStack_3e0 != '\0') &&
         (puStack_3e0 = (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
                         *)((ulong)puStack_3e0 & 0xffffffffffffff00), local_410 != &local_400)) {
        operator_delete(local_410,(ulong)(local_400 + 1));
      }
    }
  }
  local_1818 = '\0';
  if (local_7e0 == '\0') goto LAB_001afd58;
  local_1848 = local_1838;
  if (local_810 != local_800) {
    local_1848 = local_810;
  }
  local_1838[0] = local_800[0];
  local_1840 = local_808;
  local_808 = (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
               *)0x0;
  local_1828 = local_7f0;
  puStack_1820 = puStack_7e8;
  local_800[0] = (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
                  *)((ulong)local_800[0] & 0xffffffffffffff00);
  local_7e0 = '\0';
  local_1818 = '\x01';
  local_410 = (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
               **)0x0;
  local_408 = (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
               *)0x0;
  local_400 = (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
               *)0x0;
  local_3f8 = 0;
  local_810 = local_800;
  nlohmann::
  basic_json<nlohmann::ordered_map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
  ::parse<std::__cxx11::string_const&>
            ((basic_json<nlohmann::ordered_map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
              *)local_1880,&local_1848,(string *)&local_410,1,0);
  if (local_400 !=
      (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
       *)0x0) {
    (*(code *)local_400)((string *)&local_410,(string *)&local_410,3);
  }
  if (param_2) {
    pCVar10 = this + 0x382;
    pCVar24 = this + 0x738;
    local_18d0 = (ControllerUdpNode *)&DAT_001c4ee8;
  }
  else {
    pCVar10 = this + 899;
    pCVar24 = this + 0x758;
    local_18d0 = (ControllerUdpNode *)0x1c4ef0;
  }
  dVar26 = (double)(anonymous_namespace)::json_number(local_1880,"px",0.0);
  if (((*(double *)(this + 0x560) < ABS(dVar26)) ||
      (dVar26 = (double)(anonymous_namespace)::json_number(local_1880,"py",0.0),
      *(double *)(this + 0x560) < ABS(dVar26))) ||
     (dVar26 = (double)(anonymous_namespace)::json_number(local_1880,"pz",0.0),
     *(double *)(this + 0x560) < ABS(dVar26))) {
    if (*pCVar10 != (ControllerUdpNode)0x0) {
      if ((g_rcutils_logging_initialized == '\0') &&
         (iVar7 = rcutils_logging_initialize(), iVar7 != 0)) {
        fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_teleop/src/controller_udp_node.cpp:755] error initializing logging: "
               ,1,0x8f,_stderr);
        rcutils_get_error_string((string *)&local_410);
        rcutils_get_error_string((string *)&local_810);
        sVar18 = strlen((char *)&local_810);
        fwrite((string *)&local_410,1,sVar18,_stderr);
        fwrite("\n",1,1,_stderr);
        rcutils_reset_error();
      }
      rclcpp::Node::get_logger();
      uVar9 = 0;
      if ((undefined8 *)CONCAT44(uStack_185c,local_1860) != (undefined8 *)0x0) {
        uVar9 = *(undefined8 *)CONCAT44(uStack_185c,local_1860);
      }
      cVar5 = rcutils_logging_logger_is_enabled_for(uVar9,0x14);
      if (local_1858 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_1858);
      }
      if (cVar5 != '\0') {
        rclcpp::Node::get_logger();
        uVar9 = 0;
        if ((undefined8 *)CONCAT44(uStack_185c,local_1860) != (undefined8 *)0x0) {
          uVar9 = *(undefined8 *)CONCAT44(uStack_185c,local_1860);
        }
        rcutils_log(&clear_zero_target(char_const*,bool&)::__rcutils_logging_location,0x14,uVar9,
                    "%s target_pose position recovered",local_18d0);
        if (local_1858 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
          std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_1858);
        }
      }
    }
    *pCVar10 = (ControllerUdpNode)0x0;
    dVar27 = (double)(anonymous_namespace)::json_number(local_1880,"px",0.0);
    dVar26 = *(double *)(this + 0x568);
    if (*(double *)(this + 0x568) <= dVar27) {
      dVar26 = dVar27;
    }
    dVar28 = (double)(anonymous_namespace)::json_number(local_1880,"py",0.0);
    dVar27 = *(double *)(this + 0x570);
    if (dVar28 <= *(double *)(this + 0x570)) {
      dVar27 = dVar28;
    }
    dVar28 = (double)(anonymous_namespace)::json_number(local_1880,"pz",0.0);
    if (*(double *)(this + 0x578) <= dVar28) {
      dVar28 = *(double *)(this + 0x578);
    }
    if (dVar28 <= *(double *)(this + 0x580)) {
      dVar28 = *(double *)(this + 0x580);
    }
    std::mutex::lock((mutex *)&((pthread_mutex_t *)(this + 0x408))->__data);
    pcVar20 = "left_hand";
    if (!param_2) {
      pcVar20 = "right_hand";
    }
    std::__cxx11::string::string<std::allocator<char>>
              ((string *)&local_810,pcVar20,(allocator *)"right_hand");
    pCVar10 = (ControllerUdpNode *)
              std::
              _Rb_tree<std::__cxx11::string,std::pair<std::__cxx11::string_const,double>,std::_Select1st<std::pair<std::__cxx11::string_const,double>>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,double>>>
              ::find((_Rb_tree<std::__cxx11::string,std::pair<std::__cxx11::string_const,double>,std::_Select1st<std::pair<std::__cxx11::string_const,double>>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,double>>>
                      *)(this + 0x3d8),(string *)&local_810);
    dVar29 = 1.0;
    if (pCVar10 != this + 0x3e0) {
      dVar29 = *(double *)(pCVar10 + 0x40);
    }
    if (local_810 != local_800) {
      operator_delete(local_810,(ulong)(local_800[0] + 1));
    }
    hand_reference_abi_cxx11_(SUB81(this,0));
    if (local_3f0 == '\0') {
      dVar26 = dVar26 * dVar29;
      dVar27 = dVar27 * dVar29;
      dVar28 = dVar28 * dVar29;
    }
    else {
      pdVar11 = (double *)
                std::
                map<std::__cxx11::string,std::array<double,3ul>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,std::array<double,3ul>>>>
                ::at((map<std::__cxx11::string,std::array<double,3ul>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,std::array<double,3ul>>>>
                      *)(this + 0x468),(string *)&local_410);
      pdVar12 = (double *)
                std::
                map<std::__cxx11::string,std::array<double,3ul>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,std::array<double,3ul>>>>
                ::at((map<std::__cxx11::string,std::array<double,3ul>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,std::array<double,3ul>>>>
                      *)(this + 0x438),(string *)&local_410);
      dVar26 = *pdVar11 + (dVar26 - *pdVar12) * dVar29;
      dVar27 = pdVar11[1] + (dVar27 - pdVar12[1]) * dVar29;
      dVar28 = pdVar11[2] + (dVar28 - pdVar12[2]) * dVar29;
      if ((local_3f0 != '\0') && (local_3f0 = '\0', local_410 != &local_400)) {
        operator_delete(local_410,(ulong)(local_400 + 1));
      }
    }
    pthread_mutex_unlock((pthread_mutex_t *)(this + 0x408));
    local_1410 = (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
                  **)0x0;
    local_1408 = &local_13f8;
    local_1400 = (allocator *)0x0;
    local_13f8 = 0;
    std::__cxx11::string::_M_replace((ulong)&local_1408,0,(char *)0x0,0x1c2958);
    local_13b8 = 0x3ff0000000000000;
    dStack_13e0 = 0.0;
    local_13e8 = 0.0;
    uStack_13d0 = 0;
    local_13d8 = 0.0;
    uStack_13c0 = 0;
    local_13c8 = 0;
    rclcpp::Node::now();
    local_1410 = (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
                  **)rclcpp::Time::operator_cast_to_Time_((Float32_ *)&local_1860);
    rclcpp::Time::~Time((Float32_ *)&local_1860);
    puVar22 = (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
               *)local_1400;
    std::__cxx11::string::_M_replace((ulong)&local_1408,0,(char *)local_1400,0x1c4888);
    if (param_2) {
      pcVar20 = "vr_controller_left";
      local_18d0 = this + 0x788;
    }
    else {
      local_18d0 = this + 0x798;
      pcVar20 = "vr_controller_right";
    }
    std::__cxx11::string::string<std::allocator<char>>
              ((string *)&local_810,pcVar20,(allocator *)puVar22);
    plVar4 = local_1878;
    if (local_1880[0] == (basic_json)0x1) {
      std::__cxx11::string::string<std::allocator<char>>
                ((string *)&local_410,"joystickX",(allocator *)puVar22);
      puVar1 = local_408;
      ppuVar21 = local_410;
      puVar13 = (undefined8 *)*plVar4;
      puVar3 = (undefined8 *)plVar4[1];
      puVar23 = puVar13;
      while ((puVar13 != puVar3 &&
             ((puVar22 = puVar1,
              (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
               *)puVar13[1] != puVar1 ||
              ((puVar23 = puVar13,
               puVar1 != (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
                          *)0x0 &&
               (iVar7 = memcmp((void *)*puVar13,ppuVar21,(size_t)puVar1), iVar7 != 0))))))) {
        puVar13 = puVar13 + 6;
        puVar23 = puVar3;
      }
      if (puVar23 == (undefined8 *)local_1878[1]) {
        if (ppuVar21 != &local_400) {
          puVar22 = local_400;
          operator_delete(ppuVar21,(ulong)(local_400 + 1));
        }
        plVar4 = local_1878;
        if (local_1880[0] == (basic_json)0x1) {
          std::__cxx11::string::string<std::allocator<char>>
                    ((string *)&local_410,"joystickY",(allocator *)puVar22);
          puVar1 = local_408;
          ppuVar21 = local_410;
          puVar13 = (undefined8 *)*plVar4;
          puVar3 = (undefined8 *)plVar4[1];
          puVar23 = puVar13;
          while ((puVar13 != puVar3 &&
                 ((puVar22 = puVar1,
                  (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
                   *)puVar13[1] != puVar1 ||
                  ((puVar23 = puVar13,
                   puVar1 != (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
                              *)0x0 &&
                   (iVar7 = memcmp((void *)*puVar13,ppuVar21,(size_t)puVar1), iVar7 != 0))))))) {
            puVar13 = puVar13 + 6;
            puVar23 = puVar3;
          }
          if (puVar23 != (undefined8 *)local_1878[1]) {
LAB_001b0a74:
            if (ppuVar21 != &local_400) goto LAB_001b0a80;
            goto LAB_001b0520;
          }
          if (ppuVar21 != &local_400) {
            puVar22 = local_400;
            operator_delete(ppuVar21,(ulong)(local_400 + 1));
          }
          plVar4 = local_1878;
          if (local_1880[0] == (basic_json)0x1) {
            std::__cxx11::string::string<std::allocator<char>>
                      ((string *)&local_410,"joystickClick",(allocator *)puVar22);
            puVar1 = local_408;
            ppuVar21 = local_410;
            puVar13 = (undefined8 *)*plVar4;
            puVar3 = (undefined8 *)plVar4[1];
            while ((puVar3 != puVar13 &&
                   ((puVar22 = puVar1,
                    (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
                     *)puVar13[1] != puVar1 ||
                    ((puVar1 != (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
                                 *)0x0 &&
                     (iVar7 = memcmp((void *)*puVar13,ppuVar21,(size_t)puVar1), iVar7 != 0))))))) {
              puVar13 = puVar13 + 6;
            }
            if (puVar13 != (undefined8 *)local_1878[1]) goto LAB_001b0a74;
            if (ppuVar21 != &local_400) {
              puVar22 = local_400;
              operator_delete(ppuVar21,(ulong)(local_400 + 1));
            }
          }
        }
      }
      else {
        if (ppuVar21 != &local_400) {
LAB_001b0a80:
          operator_delete(ppuVar21,(ulong)(local_400 + 1));
        }
LAB_001b0520:
        local_410 = (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
                     **)0x0;
        local_400 = (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
                     *)0x0;
        local_3f8 = local_3f8 & 0xffffffffffffff00;
        local_408 = (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
                     *)&local_3f8;
        std::__cxx11::string::_M_replace((ulong)&local_408,0,(char *)0x0,0x1c2958);
        local_410 = local_1410;
        puVar22 = auStack_320;
        puStack_3e0 = (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
                       *)0x0;
        local_3e8 = (undefined8 *)0x0;
        pfStack_3d0 = (float *)0x0;
        local_3d8 = (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
                     *)0x0;
        puStack_3c0 = (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
                       *)0x0;
        local_3c8 = (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
                     *)0x0;
        std::__cxx11::string::_M_assign((string *)&local_408);
        dVar29 = (double)(anonymous_namespace)::json_number(local_1880,"joystickX",0.0);
        local_c10 = (float)dVar29;
        dVar29 = (double)(anonymous_namespace)::json_number(local_1880,"joystickY",0.0);
        fStack_c0c = (float)dVar29;
        if ((ulong)((long)local_3d8 - (long)local_3e8) < 8) {
          puVar13 = operator_new(8);
          *puVar13 = CONCAT44(fStack_c0c,local_c10);
          if (local_3e8 != (undefined8 *)0x0) {
            operator_delete(local_3e8,(long)local_3d8 - (long)local_3e8);
          }
          local_3d8 = (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
                       *)(puVar13 + 1);
          local_3e8 = puVar13;
          puStack_3e0 = local_3d8;
        }
        else {
          puVar22 = puStack_3e0 + -(long)local_3e8;
          if (puVar22 < (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
                         *)0x8) {
            puVar25 = (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
                       *)0x8;
            puVar1 = (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
                      *)&local_c10 + (long)puVar22;
            if (puVar1 == (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
                           *)&local_c10) {
LAB_001b07b4:
              puVar22 = puVar25;
              puStack_3e0 = memcpy(puStack_3e0,puVar1,(size_t)puVar25);
            }
            else {
              memcpy(local_3e8,
                     (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
                      *)&local_c10,(size_t)puVar22);
              puVar25 = auStack_c08 + -(long)puVar1;
              if (puVar1 != auStack_c08) goto LAB_001b07b4;
            }
            puStack_3e0 = puStack_3e0 + (long)puVar25;
          }
          else {
            *local_3e8 = CONCAT44(fStack_c0c,local_c10);
            if ((unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
                 *)(local_3e8 + 1) != puStack_3e0) {
              puStack_3e0 = (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
                             *)(local_3e8 + 1);
            }
          }
        }
        uVar8 = (anonymous_namespace)::json_bool(local_1880,"joystickClick",SUB81(puVar22,0));
        fVar2 = (float)(uVar8 & 0xff);
        local_c10 = fVar2;
        if ((ulong)((long)puStack_3c0 - (long)pfStack_3d0) < 4) {
          pfVar14 = operator_new(4);
          *pfVar14 = fVar2;
          if (pfStack_3d0 != (float *)0x0) {
            operator_delete(pfStack_3d0,(long)puStack_3c0 - (long)pfStack_3d0);
          }
          puStack_3c0 = (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
                         *)(pfVar14 + 1);
          pfStack_3d0 = pfVar14;
          local_3c8 = puStack_3c0;
        }
        else {
          puVar22 = local_3c8 + -(long)pfStack_3d0;
          if (puVar22 < (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
                         *)0x4) {
            puVar25 = (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
                       *)0x4;
            puVar1 = (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
                      *)&local_c10 + (long)puVar22;
            if (puVar1 == (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
                           *)&local_c10) {
LAB_001b07f8:
              puVar22 = puVar25;
              local_3c8 = memcpy(local_3c8,puVar1,(size_t)puVar25);
            }
            else {
              memcpy(pfStack_3d0,
                     (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
                      *)&local_c10,(size_t)puVar22);
              puVar25 = (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
                         *)&fStack_c0c + -(long)puVar1;
              if (puVar1 != (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
                             *)&fStack_c0c) goto LAB_001b07f8;
            }
            local_3c8 = local_3c8 + (long)puVar25;
          }
          else {
            *pfStack_3d0 = fVar2;
            if ((unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
                 *)(pfStack_3d0 + 1) != local_3c8) {
              local_3c8 = (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
                           *)(pfStack_3d0 + 1);
            }
          }
        }
        this_01 = *(Publisher<sensor_msgs::msg::Joy_<std::allocator<void>>,std::allocator<void>> **)
                   local_18d0;
        if (this_01[0x70] ==
            (Publisher<sensor_msgs::msg::Joy_<std::allocator<void>>,std::allocator<void>>)0x0) {
          rclcpp::Publisher<sensor_msgs::msg::Joy_<std::allocator<void>>,std::allocator<void>>::
          do_inter_process_publish(this_01,(Joy_ *)&local_410);
        }
        else {
          this_00 = operator_new(0x58);
          sensor_msgs::msg::Joy_<std::allocator<void>>::Joy_(this_00,(Joy_ *)&local_410);
          if (this_01[0x70] ==
              (Publisher<sensor_msgs::msg::Joy_<std::allocator<void>>,std::allocator<void>>)0x0) {
            rclcpp::Publisher<sensor_msgs::msg::Joy_<std::allocator<void>>,std::allocator<void>>::
            do_inter_process_publish(this_01,(Joy_ *)this_00);
            if (this_00 != (Joy_<std::allocator<void>> *)0x0) {
              pvVar17 = *(void **)(this_00 + 0x40);
              if (pvVar17 != (void *)0x0) {
                operator_delete(pvVar17,*(long *)(this_00 + 0x50) - (long)pvVar17);
              }
              pvVar17 = *(void **)(this_00 + 0x28);
              if (pvVar17 != (void *)0x0) {
                operator_delete(pvVar17,*(long *)(this_00 + 0x38) - (long)pvVar17);
              }
              if (*(Joy_<std::allocator<void>> **)(this_00 + 8) != this_00 + 0x18) {
                operator_delete(*(Joy_<std::allocator<void>> **)(this_00 + 8),
                                *(long *)(this_00 + 0x18) + 1);
              }
              operator_delete(this_00,0x58);
            }
          }
          else {
            uVar15 = rclcpp::PublisherBase::get_subscription_count();
            uVar16 = rclcpp::PublisherBase::get_intra_process_subscription_count();
            if (uVar16 < uVar15) {
              local_1890 = this_00;
              std::
              __shared_ptr<rclcpp::experimental::IntraProcessManager,(__gnu_cxx::_Lock_policy)2>::
              __shared_ptr((Float32_ *)&local_1860,this_01 + 0x78);
              local_1888 = local_1890;
              if (CONCAT44(uStack_185c,local_1860) == 0) {
                prVar19 = (runtime_error *)__cxa_allocate_exception(0x10);
                std::runtime_error::runtime_error
                          (prVar19,
                           "intra process publish called after destruction of intra process manager"
                          );
                    /* WARNING: Subroutine does not return */
                __cxa_throw(prVar19,&std::runtime_error::typeinfo,std::runtime_error::~runtime_error
                           );
              }
              if (local_1890 == (Joy_<std::allocator<void>> *)0x0) {
                prVar19 = (runtime_error *)__cxa_allocate_exception(0x10);
                std::runtime_error::runtime_error
                          (prVar19,"cannot publish msg which is a null pointer");
                    /* WARNING: Subroutine does not return */
                __cxa_throw(prVar19,&std::runtime_error::typeinfo,std::runtime_error::~runtime_error
                           );
              }
              local_1890 = (Joy_<std::allocator<void>> *)0x0;
              puVar22 = (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
                         *)&local_1888;
              rclcpp::experimental::IntraProcessManager::
              do_intra_process_publish_and_return_shared<sensor_msgs::msg::Joy_<std::allocator<void>>,sensor_msgs::msg::Joy_<std::allocator<void>>,std::allocator<void>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
                        ((IntraProcessManager *)&local_1870,CONCAT44(uStack_185c,local_1860),
                         *(undefined8 *)(this_01 + 0x88),
                         (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
                          *)&local_1888,this_01 + 0x1e2);
              std::
              unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
              ::~unique_ptr((unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
                             *)&local_1888);
              if (local_1858 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
                std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_1858);
              }
              std::
              unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
              ::~unique_ptr((unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
                             *)&local_1890);
              rclcpp::Publisher<sensor_msgs::msg::Joy_<std::allocator<void>>,std::allocator<void>>::
              do_inter_process_publish(this_01,(Joy_ *)local_1870);
              if (local_1868 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
                std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_1868);
              }
            }
            else {
              local_1888 = this_00;
              std::
              __shared_ptr<rclcpp::experimental::IntraProcessManager,(__gnu_cxx::_Lock_policy)2>::
              __shared_ptr((Float32_ *)&local_1860,this_01 + 0x78);
              local_1870 = local_1888;
              if (CONCAT44(uStack_185c,local_1860) == 0) {
                prVar19 = (runtime_error *)__cxa_allocate_exception(0x10);
                std::runtime_error::runtime_error
                          (prVar19,
                           "intra process publish called after destruction of intra process manager"
                          );
                    /* WARNING: Subroutine does not return */
                __cxa_throw(prVar19,&std::runtime_error::typeinfo,std::runtime_error::~runtime_error
                           );
              }
              if (local_1888 == (Joy_<std::allocator<void>> *)0x0) {
                prVar19 = (runtime_error *)__cxa_allocate_exception(0x10);
                std::runtime_error::runtime_error
                          (prVar19,"cannot publish msg which is a null pointer");
                    /* WARNING: Subroutine does not return */
                __cxa_throw(prVar19,&std::runtime_error::typeinfo,std::runtime_error::~runtime_error
                           );
              }
              local_1888 = (Joy_<std::allocator<void>> *)0x0;
              puVar22 = (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
                         *)&local_1870;
              rclcpp::experimental::IntraProcessManager::
              do_intra_process_publish<sensor_msgs::msg::Joy_<std::allocator<void>>,sensor_msgs::msg::Joy_<std::allocator<void>>,std::allocator<void>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
                        (CONCAT44(uStack_185c,local_1860),*(undefined8 *)(this_01 + 0x88),
                         (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
                          *)&local_1870,this_01 + 0x1e2);
              std::
              unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
              ::~unique_ptr((unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
                             *)&local_1870);
              if (local_1858 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
                std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_1858);
              }
              std::
              unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
              ::~unique_ptr((unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
                             *)&local_1888);
            }
          }
        }
        if (pfStack_3d0 != (float *)0x0) {
          operator_delete(pfStack_3d0,(long)puStack_3c0 - (long)pfStack_3d0);
        }
        if (local_3e8 != (undefined8 *)0x0) {
          operator_delete(local_3e8,(long)local_3d8 - (long)local_3e8);
        }
        if (local_408 !=
            (unique_ptr<sensor_msgs::msg::Joy_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::Joy_<std::allocator<void>>>>
             *)&local_3f8) {
          operator_delete(local_408,local_3f8 + 1);
        }
      }
    }
    uVar6 = SUB81(puVar22,0);
    if (local_810 != local_800) {
      operator_delete(local_810,(ulong)(local_800[0] + 1));
    }
    local_13e8 = dVar26;
    dStack_13e0 = dVar27;
    local_13d8 = dVar28;
    uStack_13d0 = (anonymous_namespace)::json_number(local_1880,"qx",0.0);
    local_13c8 = (anonymous_namespace)::json_number(local_1880,"qy",0.0);
    uStack_13c0 = (anonymous_namespace)::json_number(local_1880,"qz",0.0);
    local_13b8 = (anonymous_namespace)::json_number(local_1880,"qw",1.0);
    local_1870 = (Joy_<std::allocator<void>> *)((ulong)local_1870 & 0xffffffffffffff00);
    uVar6 = (anonymous_namespace)::json_bool(local_1880,"grip",(bool)uVar6);
    local_1870 = (Joy_<std::allocator<void>> *)CONCAT71(local_1870._1_7_,uVar6);
    local_1860 = 0.0;
    dVar26 = (double)(anonymous_namespace)::json_number(local_1880,"triggerValue",0.0);
    local_1860 = (float)dVar26;
    if (param_2) {
      rclcpp::Publisher<geometry_msgs::msg::PoseStamped_<std::allocator<void>>,std::allocator<void>>
      ::publish<geometry_msgs::msg::PoseStamped_<std::allocator<void>>>
                (*(Publisher<geometry_msgs::msg::PoseStamped_<std::allocator<void>>,std::allocator<void>>
                   **)(this + 0x728),(PoseStamped_ *)&local_1410);
      if (*(int *)(this + 0x38c) == *(int *)(this + 0x388)) {
        if (this[0x380] == (ControllerUdpNode)0x0) {
          rclcpp::Publisher<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>>::
          publish<std_msgs::msg::Bool_<std::allocator<void>>>
                    (*(Publisher<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>> **
                      )(this + 0x738),(Bool_ *)&local_1870);
        }
        rclcpp::Publisher<std_msgs::msg::Float32_<std::allocator<void>>,std::allocator<void>>::
        publish<std_msgs::msg::Float32_<std::allocator<void>>>
                  (*(Publisher<std_msgs::msg::Float32_<std::allocator<void>>,std::allocator<void>>
                     **)(this + 0x768),(Float32_ *)&local_1860);
      }
    }
    else {
      rclcpp::Publisher<geometry_msgs::msg::PoseStamped_<std::allocator<void>>,std::allocator<void>>
      ::publish<geometry_msgs::msg::PoseStamped_<std::allocator<void>>>
                (*(Publisher<geometry_msgs::msg::PoseStamped_<std::allocator<void>>,std::allocator<void>>
                   **)(this + 0x748),(PoseStamped_ *)&local_1410);
      if (*(int *)(this + 0x38c) == *(int *)(this + 0x388)) {
        if (this[0x380] == (ControllerUdpNode)0x0) {
          rclcpp::Publisher<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>>::
          publish<std_msgs::msg::Bool_<std::allocator<void>>>
                    (*(Publisher<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>> **
                      )(this + 0x758),(Bool_ *)&local_1870);
        }
        rclcpp::Publisher<std_msgs::msg::Float32_<std::allocator<void>>,std::allocator<void>>::
        publish<std_msgs::msg::Float32_<std::allocator<void>>>
                  (*(Publisher<std_msgs::msg::Float32_<std::allocator<void>>,std::allocator<void>>
                     **)(this + 0x778),(Float32_ *)&local_1860);
      }
    }
    if (local_1408 != &local_13f8) {
      operator_delete(local_1408,CONCAT71(uStack_13f7,local_13f8) + 1);
    }
    nlohmann::
    basic_json<nlohmann::ordered_map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
    ::json_value::destroy((json_value *)&local_1878,local_1880[0]);
  }
  else {
    if (*(int *)(this + 0x388) == *(int *)(this + 0x38c)) {
      local_1870 = (Joy_<std::allocator<void>> *)((ulong)local_1870 & 0xffffffffffffff00);
      rclcpp::Publisher<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>>::
      publish<std_msgs::msg::Bool_<std::allocator<void>>>
                (*(Publisher<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>> **)
                  pCVar24,(Bool_ *)&local_1870);
      if (*pCVar10 == (ControllerUdpNode)0x0) {
        if ((g_rcutils_logging_initialized == '\0') &&
           (iVar7 = rcutils_logging_initialize(), iVar7 != 0)) {
          fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_teleop/src/controller_udp_node.cpp:746] error initializing logging: "
                 ,1,0x8f,_stderr);
          rcutils_get_error_string(&local_c10);
          rcutils_get_error_string(acStack_1010);
          sVar18 = strlen(acStack_1010);
          fwrite(&local_c10,1,sVar18,_stderr);
          fwrite("\n",1,1,_stderr);
          rcutils_reset_error();
        }
        rclcpp::Node::get_logger();
        uVar9 = 0;
        if ((undefined8 *)CONCAT44(uStack_185c,local_1860) != (undefined8 *)0x0) {
          uVar9 = *(undefined8 *)CONCAT44(uStack_185c,local_1860);
        }
        cVar5 = rcutils_logging_logger_is_enabled_for(uVar9,0x1e);
        if (local_1858 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
          std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_1858);
        }
        if (cVar5 != '\0') {
          rclcpp::Node::get_logger();
          uVar9 = 0;
          if ((undefined8 *)CONCAT44(uStack_185c,local_1860) != (undefined8 *)0x0) {
            uVar9 = *(undefined8 *)CONCAT44(uStack_185c,local_1860);
          }
          rcutils_log(&publish_disable(std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>>>const&,char_const*,bool&)
                       ::__rcutils_logging_location,0x1e,uVar9,
                      "%s target_pose position is all zero; disabling teleop enable",local_18d0);
          if (local_1858 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
            std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_1858);
          }
        }
      }
      *pCVar10 = (ControllerUdpNode)0x1;
    }
    nlohmann::
    basic_json<nlohmann::ordered_map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
    ::json_value::destroy((json_value *)&local_1878,local_1880[0]);
  }
  if ((local_1818 != '\0') && (local_1818 = '\0', local_1848 != local_1838)) {
    operator_delete(local_1848,(ulong)(local_1838[0] + 1));
  }
LAB_001afd58:
  if (local_8 - ___stack_chk_guard != 0) {
                    /* WARNING: Subroutine does not return */
    __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
  }
  return;
}

