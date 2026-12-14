// ControllerUdpNode::tcp_session_loop

/* WARNING: Type propagation algorithm not settling */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* ControllerUdpNode::tcp_session_loop() */

undefined * __thiscall ControllerUdpNode::tcp_session_loop(ControllerUdpNode *this)

{
  ControllerUdpNode *pCVar1;
  ulong uVar2;
  char *__src;
  uchar uVar3;
  ushort uVar4;
  undefined2 uVar5;
  char cVar6;
  uint uVar7;
  int iVar8;
  int iVar9;
  undefined8 uVar10;
  undefined *puVar11;
  runtime_error *prVar12;
  int *piVar13;
  char *pcVar14;
  ulong uVar15;
  size_t sVar16;
  undefined *puVar17;
  string *extraout_x1;
  string *extraout_x1_00;
  allocator *paVar18;
  long lVar19;
  void *__dest;
  char *pcVar20;
  char *pcVar21;
  ulong uVar22;
  char *pcVar23;
  ulong uVar24;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Var25;
  long local_18f0;
  long local_18e8;
  ulong local_18e0;
  ulong local_18d8;
  socklen_t local_1874;
  pollfd local_1870;
  pollfd local_1868;
  undefined8 *local_1860;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_1858;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_1850;
  sockaddr local_1848;
  long *local_1838 [2];
  long local_1828 [2];
  allocator *local_1818 [2];
  long local_1808 [126];
  long *local_1418 [2];
  long local_1408 [126];
  sockaddr local_1018;
  long local_1008 [510];
  char local_18 [16];
  long local_8;
  
  local_8 = ___stack_chk_guard;
  uVar7 = socket(2,1,0);
  if ((int)uVar7 < 0) {
    if ((g_rcutils_logging_initialized == '\0') &&
       (iVar9 = rcutils_logging_initialize(), iVar9 != 0)) {
      fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_teleop/src/controller_udp_node.cpp:1227] error initializing logging: "
             ,1,0x90,_stderr);
      rcutils_get_error_string(local_1418);
      rcutils_get_error_string(&local_1018);
      sVar16 = strlen((char *)&local_1018);
      fwrite(local_1418,1,sVar16,_stderr);
      fwrite("\n",1,1,_stderr);
      rcutils_reset_error();
    }
    rclcpp::Node::get_logger();
    uVar10 = 0;
    if (local_1860 != (undefined8 *)0x0) {
      uVar10 = *local_1860;
    }
    cVar6 = rcutils_logging_logger_is_enabled_for(uVar10,0x28);
    if (local_1858 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_1858);
    }
    if (cVar6 != '\0') {
      rclcpp::Node::get_logger();
      uVar10 = 0;
      if (local_1860 != (undefined8 *)0x0) {
        uVar10 = *local_1860;
      }
      piVar13 = __errno_location();
      pcVar14 = strerror(*piVar13);
      rcutils_log(&tcp_session_loop()::__rcutils_logging_location,0x28,uVar10,
                  "[TCP] Session manager error: %s",pcVar14);
      if (local_1858 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_1858);
      }
    }
LAB_0017fb24:
    puVar11 = &__stack_chk_guard;
    lVar19 = local_8 - ___stack_chk_guard;
    puVar17 = (undefined *)0x0;
    if (lVar19 == 0) {
      return puVar11;
    }
LAB_00180bbc:
                    /* WARNING: Subroutine does not return */
    __stack_chk_fail(puVar11,puVar17,lVar19);
  }
  paVar18 = (allocator *)(ulong)uVar7;
  *(uint *)(this + 0x67c) = uVar7;
  set_socket_option(uVar7,2);
  std::__cxx11::string::string<std::allocator<char>>((string *)local_1818,"0.0.0.0",paVar18);
  uVar4 = (ushort)(*(uint *)(this + 0x638) >> 8) & 0xff |
          (ushort)((*(uint *)(this + 0x638) & 0xff00ff) << 8);
  local_1018.sa_data[6] = '\0';
  local_1018.sa_data[7] = '\0';
  local_1018.sa_data[8] = '\0';
  local_1018.sa_data[9] = '\0';
  local_1018.sa_data[10] = '\0';
  local_1018.sa_data[0xb] = '\0';
  local_1018.sa_data[0xc] = '\0';
  local_1018.sa_data[0xd] = '\0';
  local_1018.sa_data[0] = (char)uVar4;
  local_1018.sa_data[1] = (char)(uVar4 >> 8);
  local_1018.sa_family = 2;
  local_1018.sa_data[2] = '\0';
  local_1018.sa_data[3] = '\0';
  local_1018.sa_data[4] = '\0';
  local_1018.sa_data[5] = '\0';
  iVar9 = inet_pton(2,(char *)local_1818[0],(void *)((long)&local_1018 + 4));
  if (iVar9 == 1) {
    iVar9 = bind(uVar7,&local_1018,0x10);
    paVar18 = local_1818[0];
    if (local_1818[0] != (allocator *)local_1808) {
      operator_delete(local_1818[0],local_1808[0] + 1);
      paVar18 = local_1818[0];
    }
    if (iVar9 == 0) {
      iVar9 = listen(uVar7,1);
      if (iVar9 < 0) {
        prVar12 = (runtime_error *)__cxa_allocate_exception(0x10);
        std::__cxx11::string::string<std::allocator<char>>((string *)local_1418,"listen",paVar18);
        (anonymous_namespace)::socket_error((_anonymous_namespace_ *)local_1418,extraout_x1_00);
        std::runtime_error::runtime_error(prVar12,(string *)&local_1018);
        if ((long *)local_1018._0_8_ != local_1008) {
          operator_delete((void *)local_1018._0_8_,local_1008[0] + 1);
        }
        if (local_1418[0] != local_1408) {
          operator_delete(local_1418[0],local_1408[0] + 1);
        }
                    /* WARNING: Subroutine does not return */
        __cxa_throw(prVar12,&std::runtime_error::typeinfo,std::runtime_error::~runtime_error);
      }
      set_nonblocking(uVar7);
      pCVar1 = this + 0x679;
LAB_0017fd40:
      if (*pCVar1 == (ControllerUdpNode)0x0) {
        do {
          if ((g_rcutils_logging_initialized == '\0') &&
             (iVar9 = rcutils_logging_initialize(), iVar9 != 0)) {
            fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_teleop/src/controller_udp_node.cpp:1249] error initializing logging: "
                   ,1,0x90,_stderr);
            rcutils_get_error_string(local_1418);
            rcutils_get_error_string(&local_1018);
            sVar16 = strlen((char *)&local_1018);
            fwrite(local_1418,1,sVar16,_stderr);
            fwrite("\n",1,1,_stderr);
            rcutils_reset_error();
          }
          rclcpp::Node::get_logger();
          uVar10 = 0;
          if (local_1860 != (undefined8 *)0x0) {
            uVar10 = *local_1860;
          }
          cVar6 = rcutils_logging_logger_is_enabled_for(uVar10,0x14);
          if (local_1858 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
            std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_1858);
          }
          if (cVar6 != '\0') {
            rclcpp::Node::get_logger();
            uVar10 = 0;
            if (local_1860 != (undefined8 *)0x0) {
              uVar10 = *local_1860;
            }
            rcutils_log(&tcp_session_loop()::__rcutils_logging_location,0x14,uVar10,
                        "[TCP] Waiting for headset on port %d...",*(undefined4 *)(this + 0x638));
            if (local_1858 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
              std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_1858);
            }
          }
          local_1870.events = 1;
          local_1870.revents = 0;
          local_1870.fd = uVar7;
          do {
            while( true ) {
              if (*pCVar1 != (ControllerUdpNode)0x0) goto LAB_0017fdd4;
              iVar9 = poll(&local_1870,1,200);
              if (iVar9 < 1) break;
              if ((local_1870._4_4_ & 0x10000) != 0) goto LAB_0017fdd4;
            }
          } while ((iVar9 == 0) || (piVar13 = __errno_location(), *piVar13 == 4));
          if ((g_rcutils_logging_initialized == '\0') &&
             (iVar9 = rcutils_logging_initialize(), iVar9 != 0)) {
            fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_teleop/src/controller_udp_node.cpp:1257] error initializing logging: "
                   ,1,0x90,_stderr);
            rcutils_get_error_string(local_1418);
            rcutils_get_error_string(&local_1018);
            sVar16 = strlen((char *)&local_1018);
            fwrite(local_1418,1,sVar16,_stderr);
            fwrite("\n",1,1,_stderr);
            rcutils_reset_error();
          }
          rclcpp::Node::get_logger();
          uVar10 = 0;
          if (local_1860 != (undefined8 *)0x0) {
            uVar10 = *local_1860;
          }
          cVar6 = rcutils_logging_logger_is_enabled_for(uVar10,0x28);
          if (local_1858 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
            std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_1858);
          }
          if (cVar6 != '\0') {
            rclcpp::Node::get_logger();
            uVar10 = 0;
            if (local_1860 != (undefined8 *)0x0) {
              uVar10 = *local_1860;
            }
            pcVar14 = strerror(*piVar13);
            rcutils_log(&tcp_session_loop()::__rcutils_logging_location,0x28,uVar10,
                        "[TCP] Session manager error: %s",pcVar14);
            if (local_1858 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
              std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_1858);
            }
          }
LAB_0017fdd4:
          if (*pCVar1 != (ControllerUdpNode)0x0) break;
          local_1848.sa_family = 0;
          local_1848.sa_data[0] = '\0';
          local_1848.sa_data[1] = '\0';
          local_1848.sa_data[2] = '\0';
          local_1848.sa_data[3] = '\0';
          local_1848.sa_data[4] = '\0';
          local_1848.sa_data[5] = '\0';
          local_1848.sa_data[6] = '\0';
          local_1848.sa_data[7] = '\0';
          local_1848.sa_data[8] = '\0';
          local_1848.sa_data[9] = '\0';
          local_1848.sa_data[10] = '\0';
          local_1848.sa_data[0xb] = '\0';
          local_1848.sa_data[0xc] = '\0';
          local_1848.sa_data[0xd] = '\0';
          local_1874 = 0x10;
          iVar9 = accept(uVar7,&local_1848,&local_1874);
          if (-1 < iVar9) {
            *(int *)(this + 0x680) = iVar9;
            local_18[0] = '\0';
            local_18[1] = '\0';
            local_18[2] = '\0';
            local_18[3] = '\0';
            local_18[4] = '\0';
            local_18[5] = '\0';
            local_18[6] = '\0';
            local_18[7] = '\0';
            local_18[8] = '\0';
            local_18[9] = '\0';
            local_18[10] = '\0';
            local_18[0xb] = '\0';
            local_18[0xc] = '\0';
            local_18[0xd] = '\0';
            local_18[0xe] = '\0';
            local_18[0xf] = '\0';
            inet_ntop(2,local_1848.sa_data + 2,local_18,0x10);
            paVar18 = (allocator *)(this + 0x678);
            std::__cxx11::string::string<std::allocator<char>>
                      ((string *)local_1838,local_18,paVar18);
            uVar5 = local_1848.sa_data._0_2_;
            *paVar18 = (allocator)0x1;
            if ((g_rcutils_logging_initialized == '\0') &&
               (iVar8 = rcutils_logging_initialize(), iVar8 != 0)) {
              fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_teleop/src/controller_udp_node.cpp:1281] error initializing logging: "
                     ,1,0x90,_stderr);
              rcutils_get_error_string(local_1418);
              rcutils_get_error_string(&local_1018);
              sVar16 = strlen((char *)&local_1018);
              fwrite(local_1418,1,sVar16,_stderr);
              fwrite("\n",1,1,_stderr);
              rcutils_reset_error();
            }
            rclcpp::Node::get_logger();
            uVar10 = 0;
            if (local_1860 != (undefined8 *)0x0) {
              uVar10 = *local_1860;
            }
            cVar6 = rcutils_logging_logger_is_enabled_for(uVar10,0x14);
            if (local_1858 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
              std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_1858);
            }
            if (cVar6 != '\0') {
              rclcpp::Node::get_logger();
              uVar10 = 0;
              if (local_1860 != (undefined8 *)0x0) {
                uVar10 = *local_1860;
              }
              rcutils_log(&tcp_session_loop()::__rcutils_logging_location,0x14,uVar10,
                          "[TCP] Headset connected from %s:%d",local_1838[0],
                          (ushort)uVar5 >> 8 | uVar5 << 8);
              if (local_1858 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
                std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_1858);
              }
            }
            update_vr_ip(this,(string *)local_1838,"TCP");
            refresh_discovery_table(this,true);
            local_18e8 = std::chrono::_V2::steady_clock::now();
            if (*pCVar1 == (ControllerUdpNode)0x0) {
              pcVar21 = (char *)0x0;
              local_18f0 = 0;
              pcVar20 = (char *)0x0;
              goto LAB_00180108;
            }
            pcVar14 = (char *)0x0;
            local_18e0 = 0;
            goto LAB_00180170;
          }
          piVar13 = __errno_location();
          if (*piVar13 == 0xb || *piVar13 == 4) goto LAB_0017fd40;
          if ((g_rcutils_logging_initialized == '\0') &&
             (iVar9 = rcutils_logging_initialize(), iVar9 != 0)) {
            fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_teleop/src/controller_udp_node.cpp:1271] error initializing logging: "
                   ,1,0x90,_stderr);
            rcutils_get_error_string(local_1418);
            rcutils_get_error_string(&local_1018);
            sVar16 = strlen((char *)&local_1018);
            fwrite(local_1418,1,sVar16,_stderr);
            fwrite("\n",1,1,_stderr);
            rcutils_reset_error();
          }
          rclcpp::Node::get_logger();
          uVar10 = 0;
          if (local_1860 != (undefined8 *)0x0) {
            uVar10 = *local_1860;
          }
          cVar6 = rcutils_logging_logger_is_enabled_for(uVar10,0x28);
          if (local_1858 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
            std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_1858);
          }
          if (cVar6 == '\0') goto LAB_0017fd40;
          rclcpp::Node::get_logger();
          uVar10 = 0;
          if (local_1860 != (undefined8 *)0x0) {
            uVar10 = *local_1860;
          }
          pcVar14 = strerror(*piVar13);
          rcutils_log(&tcp_session_loop()::__rcutils_logging_location,0x28,uVar10,
                      "[TCP] Session manager error: %s",pcVar14);
          if (local_1858 == (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) goto LAB_0017fd40;
          std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_1858);
          if (*pCVar1 != (ControllerUdpNode)0x0) break;
        } while( true );
      }
      puVar11 = (undefined *)__aarch64_swp4_acq_rel(0xffffffff,this + 0x67c);
      if (uVar7 == (uint)puVar11) {
        puVar17 = &__stack_chk_guard;
        lVar19 = 0;
        if (local_8 == ___stack_chk_guard) {
          uVar7 = close((uint)puVar11);
          return (undefined *)(ulong)uVar7;
        }
        goto LAB_00180bbc;
      }
      goto LAB_0017fb24;
    }
  }
  else {
    piVar13 = __errno_location();
    *piVar13 = 0x16;
    paVar18 = local_1818[0];
    if (local_1818[0] != (allocator *)local_1808) {
      operator_delete(local_1818[0],local_1808[0] + 1);
      paVar18 = local_1818[0];
    }
  }
  prVar12 = (runtime_error *)__cxa_allocate_exception(0x10);
  std::__cxx11::string::string<std::allocator<char>>((string *)local_1418,"bind TCP port",paVar18);
  (anonymous_namespace)::socket_error((_anonymous_namespace_ *)local_1418,extraout_x1);
  std::runtime_error::runtime_error(prVar12,(string *)&local_1018);
  if ((long *)local_1018._0_8_ != local_1008) {
    operator_delete((void *)local_1018._0_8_,local_1008[0] + 1);
  }
  if (local_1418[0] != local_1408) {
    operator_delete(local_1418[0],local_1408[0] + 1);
  }
                    /* WARNING: Subroutine does not return */
  __cxa_throw(prVar12,&std::runtime_error::typeinfo,std::runtime_error::~runtime_error);
LAB_00180108:
  do {
    local_1868.events = 1;
    local_1868.revents = 0;
    local_1868.fd = iVar9;
    iVar8 = poll(&local_1868,1,100);
    local_18e0 = local_18f0 - (long)pcVar20;
    pcVar14 = pcVar20;
    if (iVar8 < 1) {
      if ((iVar8 != 0) && (piVar13 = __errno_location(), *piVar13 != 4)) {
        if ((g_rcutils_logging_initialized == '\0') &&
           (iVar9 = rcutils_logging_initialize(), iVar9 != 0)) {
          fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_teleop/src/controller_udp_node.cpp:1304] error initializing logging: "
                 ,1,0x90,_stderr);
          rcutils_get_error_string(local_1418);
          rcutils_get_error_string(&local_1018);
          sVar16 = strlen((char *)&local_1018);
          fwrite(local_1418,1,sVar16,_stderr);
          fwrite("\n",1,1,_stderr);
          rcutils_reset_error();
        }
        rclcpp::Node::get_logger();
        uVar10 = 0;
        if (local_1860 != (undefined8 *)0x0) {
          uVar10 = *local_1860;
        }
        cVar6 = rcutils_logging_logger_is_enabled_for(uVar10,0x1e);
        if (local_1858 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
          std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_1858);
        }
        if (cVar6 != '\0') {
          rclcpp::Node::get_logger();
          uVar10 = 0;
          if (local_1860 != (undefined8 *)0x0) {
            uVar10 = *local_1860;
          }
          pcVar21 = strerror(*piVar13);
          rcutils_log(&tcp_session_loop()::__rcutils_logging_location,0x1e,uVar10,
                      "[TCP] Connection lost: %s",pcVar21);
LAB_001803a8:
          if (local_1858 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
            std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_1858);
          }
        }
        break;
      }
    }
    else if ((local_1868._4_4_ & 0x190000) != 0) {
      memset(&local_1018,0,0x1000);
      uVar15 = recv(iVar9,&local_1018,0x1000,0);
      if ((long)uVar15 < 1) {
        if ((g_rcutils_logging_initialized == '\0') &&
           (iVar9 = rcutils_logging_initialize(), iVar9 != 0)) {
          fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_teleop/src/controller_udp_node.cpp:1296] error initializing logging: "
                 ,1,0x90,_stderr);
          rcutils_get_error_string((string *)local_1818);
          rcutils_get_error_string(local_1418);
          sVar16 = strlen((char *)local_1418);
          fwrite((string *)local_1818,1,sVar16,_stderr);
          fwrite("\n",1,1,_stderr);
          rcutils_reset_error();
        }
        rclcpp::Node::get_logger();
        uVar10 = 0;
        if (local_1860 != (undefined8 *)0x0) {
          uVar10 = *local_1860;
        }
        cVar6 = rcutils_logging_logger_is_enabled_for(uVar10,0x1e);
        if (local_1858 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
          std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_1858);
        }
        if (cVar6 != '\0') {
          rclcpp::Node::get_logger();
          uVar10 = 0;
          if (local_1860 != (undefined8 *)0x0) {
            uVar10 = *local_1860;
          }
          rcutils_log(&tcp_session_loop()::__rcutils_logging_location,0x1e,uVar10,
                      "[TCP] Connection lost: remote closed connection");
          goto LAB_001803a8;
        }
        break;
      }
      local_18e8 = std::chrono::_V2::steady_clock::now();
      if ((ulong)(local_18f0 - (long)pcVar21) < uVar15) {
        uVar22 = (long)pcVar21 - (long)pcVar20;
        if (0x7fffffffffffffff - uVar22 < uVar15) {
                    /* WARNING: Subroutine does not return */
          std::__throw_length_error("vector::_M_range_insert");
        }
        uVar24 = uVar15;
        if (uVar15 < uVar22) {
          uVar24 = uVar22;
        }
        local_18d8 = uVar24 + uVar22;
        if (CARRY8(uVar24,uVar22)) {
          local_18d8 = 0x7fffffffffffffff;
LAB_00180778:
          __dest = operator_new(local_18d8);
          local_18f0 = (long)__dest + local_18d8;
        }
        else {
          if (local_18d8 != 0) {
            if (0x7fffffffffffffff < local_18d8) {
              local_18d8 = 0x7fffffffffffffff;
            }
            goto LAB_00180778;
          }
          __dest = (void *)0x0;
          local_18f0 = 0;
        }
        if (uVar22 == 0) {
          pcVar23 = (char *)((long)__dest + uVar15);
          pcVar14 = memcpy(__dest,&local_1018,uVar15);
          uVar24 = uVar15;
          if (pcVar20 != (char *)0x0) goto LAB_001806dc;
        }
        else {
          pcVar14 = memmove(__dest,pcVar20,uVar22);
          pcVar23 = (char *)((long)((long)__dest + uVar22) + uVar15);
          uVar24 = (long)pcVar23 - (long)pcVar14;
          memcpy((void *)((long)__dest + uVar22),&local_1018,uVar15);
LAB_001806dc:
          operator_delete(pcVar20,local_18e0);
        }
        local_18e0 = local_18d8;
      }
      else {
        pcVar23 = pcVar21 + uVar15;
        uVar24 = (long)pcVar23 - (long)pcVar20;
        memcpy(pcVar21,&local_1018,uVar15);
      }
      pcVar21 = pcVar23;
      if (6 < uVar24) {
        pcVar20 = pcVar14 + 1;
        do {
          if (*pcVar14 == '?') {
            uVar3 = pcVar14[1];
            uVar15 = (ulong)*(uint *)(pcVar14 + 2);
            if (0x100000 < uVar15) goto LAB_00180498;
            uVar22 = uVar15 + 0xf;
            uVar2 = uVar15 + 7;
            if ((uVar24 < uVar2) || (pcVar14[uVar15 + 6] != -0x5b)) {
              pcVar21 = pcVar23;
              if (uVar24 < uVar15 + 0xf) break;
              local_18d8 = uVar22;
              if (pcVar14[uVar15 + 0xe] != -0x5b) goto LAB_00180498;
            }
            else {
              local_18d8 = uVar2;
              if ((uVar22 <= uVar24) && (local_18d8 = uVar22, pcVar14[uVar15 + 0xe] != -0x5b)) {
                local_18d8 = uVar2;
              }
            }
            local_1860 = (undefined8 *)0x0;
            local_1858 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
            local_1850 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
            if (uVar15 == 0) {
              p_Var25 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
              local_1860 = (undefined8 *)0x0;
              local_1850 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
            }
            else {
              local_1860 = operator_new(uVar15);
              p_Var25 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)((long)local_1860 + uVar15);
              local_1850 = p_Var25;
              memcpy(local_1860,pcVar14 + 6,uVar15);
            }
            __src = pcVar14 + local_18d8;
            pcVar21 = pcVar14 + ((long)pcVar23 - (long)__src);
            local_1858 = p_Var25;
            if (pcVar23 != __src) {
              memmove(pcVar14,__src,(long)pcVar23 - (long)__src);
            }
            handle_tcp_packet(this,iVar9,uVar3,(vector *)&local_1860);
            if (local_1860 != (undefined8 *)0x0) {
              operator_delete(local_1860,(long)local_1850 - (long)local_1860);
            }
          }
          else {
LAB_00180498:
            if (pcVar23 != pcVar20) {
              memmove(pcVar14,pcVar20,(long)pcVar23 - (long)pcVar20);
            }
            pcVar21 = pcVar23 + -1;
          }
          uVar24 = (long)pcVar21 - (long)pcVar14;
          pcVar23 = pcVar21;
        } while (6 < uVar24);
      }
    }
    lVar19 = std::chrono::_V2::steady_clock::now();
    if (*(double *)(this + 0x540) <= (double)(lVar19 - local_18e8) / 1000000000.0) {
      if ((g_rcutils_logging_initialized == '\0') &&
         (iVar9 = rcutils_logging_initialize(), iVar9 != 0)) {
        fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_teleop/src/controller_udp_node.cpp:1311] error initializing logging: "
               ,1,0x90,_stderr);
        rcutils_get_error_string(local_1418);
        rcutils_get_error_string(&local_1018);
        sVar16 = strlen((char *)&local_1018);
        fwrite(local_1418,1,sVar16,_stderr);
        fwrite("\n",1,1,_stderr);
        rcutils_reset_error();
      }
      rclcpp::Node::get_logger();
      uVar10 = 0;
      if (local_1860 != (undefined8 *)0x0) {
        uVar10 = *local_1860;
      }
      cVar6 = rcutils_logging_logger_is_enabled_for(uVar10,0x1e);
      if (local_1858 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_1858);
      }
      if (cVar6 != '\0') {
        rclcpp::Node::get_logger();
        uVar10 = 0;
        if (local_1860 != (undefined8 *)0x0) {
          uVar10 = *local_1860;
        }
        rcutils_log(*(undefined8 *)(this + 0x540),&tcp_session_loop()::__rcutils_logging_location,
                    0x1e,uVar10,
                    "[TCP] Heartbeat timeout (%.1fs) - headset %s considered disconnected",
                    local_1838[0]);
        if (local_1858 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
          std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_1858);
        }
      }
      break;
    }
    pcVar20 = pcVar14;
  } while (*pCVar1 == (ControllerUdpNode)0x0);
LAB_00180170:
  iVar9 = __aarch64_swp4_acq_rel(0xffffffff,this + 0x680);
  if (-1 < iVar9) {
    shutdown(iVar9,2);
    close(iVar9);
  }
  *paVar18 = (allocator)0x0;
  if (*pCVar1 == (ControllerUdpNode)0x0) {
    if ((g_rcutils_logging_initialized == '\0') &&
       (iVar9 = rcutils_logging_initialize(), iVar9 != 0)) {
      fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_teleop/src/controller_udp_node.cpp:1325] error initializing logging: "
             ,1,0x90,_stderr);
      rcutils_get_error_string(local_1418);
      rcutils_get_error_string(&local_1018);
      sVar16 = strlen((char *)&local_1018);
      fwrite(local_1418,1,sVar16,_stderr);
      fwrite("\n",1,1,_stderr);
      rcutils_reset_error();
    }
    rclcpp::Node::get_logger();
    uVar10 = 0;
    if (local_1860 != (undefined8 *)0x0) {
      uVar10 = *local_1860;
    }
    cVar6 = rcutils_logging_logger_is_enabled_for(uVar10,0x1e);
    if (local_1858 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_1858);
    }
    if (cVar6 != '\0') {
      rclcpp::Node::get_logger();
      uVar10 = 0;
      if (local_1860 != (undefined8 *)0x0) {
        uVar10 = *local_1860;
      }
      rcutils_log(&tcp_session_loop()::__rcutils_logging_location,0x1e,uVar10,
                  "[TCP] Headset disconnected - JSON pose UDP suspended; RTUDP XYAB remains active")
      ;
      if (local_1858 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_1858);
      }
    }
    refresh_discovery_table(this,true);
  }
  if (pcVar14 != (char *)0x0) {
    operator_delete(pcVar14,local_18e0);
  }
  if (local_1838[0] != local_1828) {
    operator_delete(local_1838[0],local_1828[0] + 1);
  }
  goto LAB_0017fd40;
}

