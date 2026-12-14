// Pilot_arm_node::process_ik_request

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* Pilot_arm_node::process_ik_request() */

void __thiscall Pilot_arm_node::process_ik_request(Pilot_arm_node *this)

{
  void *pvVar1;
  undefined4 uVar2;
  undefined8 *puVar3;
  undefined8 *puVar4;
  char cVar5;
  char cVar6;
  char cVar7;
  int iVar8;
  undefined8 uVar9;
  IKRequest_<std::allocator<void>> *this_00;
  size_t sVar10;
  runtime_error *prVar11;
  code *pcVar12;
  ulong uVar13;
  SE3Tpl *extraout_x1;
  Pilot_arm_node *pPVar14;
  Pilot_arm_node PVar15;
  SE3Tpl<double,0> *pSVar16;
  ulong uVar17;
  long lVar18;
  SE3Tpl *pSVar19;
  long lVar20;
  double *pdVar21;
  long extraout_x11;
  Publisher<marvin_msgs::msg::IKRequest_<std::allocator<void>>,std::allocator<void>> *this_01;
  undefined8 *puVar22;
  uint uVar23;
  uint uVar24;
  undefined8 *puVar25;
  double dVar26;
  double dVar27;
  double dVar28;
  double dVar29;
  double dVar30;
  double dVar31;
  double dVar32;
  double dVar33;
  double dVar34;
  double dVar35;
  double dVar36;
  double dVar37;
  double dVar38;
  double dVar39;
  double dVar40;
  double dVar41;
  double dVar42;
  double dVar43;
  double dVar44;
  double dVar45;
  double dVar46;
  undefined8 local_1008;
  undefined8 local_1000;
  IKRequest_<std::allocator<void>> *local_ff8;
  IKRequest_<std::allocator<void>> *local_ff0;
  IKRequest_<std::allocator<void>> *local_fe8;
  IKRequest_<std::allocator<void>> *local_fe0;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_fd8;
  long **local_fd0;
  Pilot_arm_node *pPStack_fc8;
  undefined8 *local_fc0;
  undefined8 *local_fb8;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_fb0;
  long *local_fa0;
  size_t sStack_f98;
  long local_f90 [2];
  SE3Tpl<double,0> aSStack_f80 [72];
  undefined8 local_f38;
  undefined8 uStack_f30;
  undefined8 local_f28;
  SE3Tpl<double,0> aSStack_f20 [72];
  undefined8 local_ed8;
  undefined8 uStack_ed0;
  undefined8 local_ec8;
  Matrix aMStack_ec0 [72];
  undefined8 local_e78;
  undefined8 uStack_e70;
  undefined8 local_e68;
  Matrix aMStack_e60 [72];
  undefined8 local_e18;
  undefined8 uStack_e10;
  undefined8 local_e08;
  Matrix aMStack_e00 [72];
  undefined8 local_db8;
  undefined8 uStack_db0;
  undefined8 local_da8;
  Matrix aMStack_da0 [72];
  undefined8 local_d58;
  undefined8 uStack_d50;
  undefined8 local_d48;
  Matrix aMStack_d40 [72];
  undefined8 local_cf8;
  undefined8 uStack_cf0;
  undefined8 local_ce8;
  Matrix aMStack_ce0 [72];
  undefined8 local_c98;
  undefined8 uStack_c90;
  undefined8 local_c88;
  Matrix aMStack_c80 [72];
  undefined8 local_c38;
  undefined8 uStack_c30;
  undefined8 local_c28;
  Matrix aMStack_c20 [72];
  undefined8 local_bd8;
  undefined8 uStack_bd0;
  undefined8 local_bc8;
  Matrix aMStack_bc0 [72];
  undefined8 local_b78;
  undefined8 uStack_b70;
  undefined8 local_b68;
  SE3Tpl<double,0> aSStack_b58 [96];
  SE3Tpl<double,0> aSStack_af8 [96];
  SE3Tpl<double,0> aSStack_a98 [96];
  SE3Tpl<double,0> aSStack_a38 [96];
  SE3Tpl aSStack_9d8 [96];
  optional aoStack_978 [96];
  Pilot_arm_node local_918;
  undefined8 local_910;
  undefined1 *local_908;
  undefined8 local_900;
  undefined1 local_8f8;
  undefined7 uStack_8f7;
  undefined1 *local_8e8;
  undefined8 local_8e0;
  undefined1 local_8d8;
  undefined7 uStack_8d7;
  undefined8 local_8c8;
  undefined8 uStack_8c0;
  undefined8 local_8b8;
  undefined8 uStack_8b0;
  undefined8 local_8a8;
  undefined8 uStack_8a0;
  undefined8 local_898;
  undefined8 local_890;
  long *local_888 [2];
  long local_878 [2];
  long *local_868 [2];
  long local_858 [2];
  undefined8 local_848;
  undefined8 uStack_840;
  undefined8 uStack_838;
  undefined8 uStack_830;
  undefined8 local_828;
  undefined8 uStack_820;
  undefined8 local_818;
  double local_810;
  double dStack_808;
  double local_800;
  double local_7f8;
  double dStack_7f0;
  double local_7e8;
  double local_7e0;
  double dStack_7d8;
  double local_7d0;
  double local_7c8;
  double dStack_7c0;
  double local_7b8;
  double local_410;
  double *pdStack_408;
  double local_400;
  double local_3f8;
  double dStack_3f0;
  double local_3e8;
  double dStack_3e0;
  double local_3d8;
  double local_3d0;
  Pilot_arm_node *local_3c8;
  double *pdStack_3c0;
  Pilot_arm_node *local_3b8;
  undefined8 local_3b0;
  undefined8 local_3a8;
  undefined8 uStack_3a0;
  double local_398;
  double dStack_390;
  double local_388;
  double dStack_380;
  undefined8 local_378;
  undefined8 uStack_370;
  undefined8 local_368;
  double dStack_360;
  double local_358;
  double dStack_350;
  double local_348;
  undefined8 uStack_340;
  undefined8 local_338;
  undefined8 uStack_330;
  double local_328;
  double dStack_320;
  double local_318;
  double dStack_310;
  undefined8 local_308;
  undefined8 uStack_300;
  undefined8 local_2f8;
  double dStack_2f0;
  double dStack_2e8;
  double local_2e0;
  double local_2d8;
  undefined8 uStack_2d0;
  undefined8 uStack_2c8;
  undefined8 local_2c0;
  double local_2b8;
  double dStack_2b0;
  double local_2a8;
  double local_2a0;
  undefined8 local_298;
  undefined8 uStack_290;
  undefined8 local_288;
  double dStack_280;
  double local_278;
  double dStack_270;
  double local_268;
  undefined8 uStack_260;
  undefined8 local_258;
  undefined8 uStack_250;
  double local_248;
  double dStack_240;
  double local_238;
  double dStack_230;
  undefined8 local_228;
  undefined8 uStack_220;
  undefined8 local_218;
  double dStack_210;
  double dStack_208;
  double local_200;
  double local_1f8;
  undefined8 uStack_1f0;
  undefined8 uStack_1e8;
  undefined8 local_1e0;
  double local_1d8;
  double dStack_1d0;
  double local_1c8;
  double local_1c0;
  undefined8 local_1b8;
  undefined8 uStack_1b0;
  undefined8 local_1a8;
  double dStack_1a0;
  double local_198;
  double dStack_190;
  double local_188;
  char local_180;
  char cStack_17f;
  Pilot_arm_node PStack_17e;
  Pilot_arm_node PStack_17d;
  ushort uStack_17c;
  undefined1 uStack_17a;
  undefined1 uStack_179;
  undefined2 uStack_178;
  undefined1 uStack_176;
  undefined1 auStack_170 [8];
  long *local_168;
  long local_158 [2];
  undefined8 *local_148;
  undefined8 *puStack_140;
  long local_138;
  void *local_130;
  void *local_128;
  long lStack_120;
  void *local_118;
  undefined8 uStack_110;
  long local_108;
  void *pvStack_100;
  undefined8 local_f8;
  long lStack_f0;
  long local_8;
  
  local_8 = ___stack_chk_guard;
  if (this[0x2ccc] == (Pilot_arm_node)0x0) {
    if (this[0x2cc1] == (Pilot_arm_node)0x0) goto LAB_001c11bc;
LAB_001c0998:
    cVar5 = '\0';
    cVar6 = '\0';
  }
  else {
    if (*(int *)(this + 0x2cc4) != *(int *)(this + 0x2cc8)) goto LAB_001c0998;
LAB_001c11bc:
    if ((((this[0x2d22] != (Pilot_arm_node)0x0) &&
         ((this[0x2d23] == (Pilot_arm_node)0x0 || (this[0x2d24] == (Pilot_arm_node)0x0)))) ||
        (this[0x2ce0] != (Pilot_arm_node)0x0)) || (cVar5 = feedback_ready(this), cVar5 == '\0'))
    goto LAB_001c0998;
    cVar6 = update_teleop_hook_state(this);
  }
  pSVar16 = aSStack_af8;
  pinocchio::SE3Tpl<double,0>::operator=(aSStack_b58,(SE3Tpl *)(this + 0x598));
  pinocchio::SE3Tpl<double,0>::operator=(pSVar16,(SE3Tpl *)(this + 0x538));
  if (*(int *)(this + 0x300c) == 1) {
    rclcpp::Node::now();
    lVar18 = rclcpp::Time::nanoseconds();
    rclcpp::Time::~Time(&local_fb8);
    if (((this[0x3110] != (Pilot_arm_node)0x0) &&
        (((*(long *)(this + 0x3118) == 0 ||
          (dVar26 = (double)(lVar18 - *(long *)(this + 0x3118)) * 1e-09, dVar26 < 0.0)) ||
         (0.25 < dVar26)))) ||
       ((this[0x3111] != (Pilot_arm_node)0x0 &&
        (((*(long *)(this + 0x3120) == 0 ||
          (dVar26 = (double)(lVar18 - *(long *)(this + 0x3120)) * 1e-09, dVar26 < 0.0)) ||
         (0.25 < dVar26)))))) {
      invalidate_neck_head_state(this,"head_pose or skeleton torso_pose timed out");
    }
    if (this[0x2d21] != (Pilot_arm_node)0x0) {
      this[0x3114] = (Pilot_arm_node)0x0;
    }
    dVar26 = 0.0;
    if (0 < *(long *)(this + 0x3130)) {
      dVar26 = (double)(lVar18 - *(long *)(this + 0x3130)) * 1e-09;
    }
    if (cVar6 == '\0') {
LAB_001c1948:
      local_918 = (Pilot_arm_node)0x0;
      this[0x3139] = (Pilot_arm_node)0x0;
      if (this[0x2db0] != (Pilot_arm_node)0x0) goto LAB_001c1818;
      uVar24 = 0;
      if (*(int *)(this + 0x300c) != 1) goto LAB_001c09e0;
    }
    else {
      if (this[0x3114] == (Pilot_arm_node)0x0) {
        if ((dVar26 <= 6.0) || (this[0x3115] != (Pilot_arm_node)0x0)) {
          cVar6 = calibrate_neck_head_to_torso(this);
          if (cVar6 == '\0') {
            if (this[0x2d21] != (Pilot_arm_node)0x0) {
              if ((g_rcutils_logging_initialized == '\0') &&
                 (iVar8 = rcutils_logging_initialize(), iVar8 != 0)) {
                fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_teleop/src/IK_node.cpp:1403] error initializing logging: "
                       ,1,0x84,_stderr);
                rcutils_get_error_string(&local_810);
                rcutils_get_error_string(&local_410);
                sVar10 = strlen((char *)&local_410);
                fwrite(&local_810,1,sVar10,_stderr);
                fwrite("\n",1,1,_stderr);
                rcutils_reset_error();
              }
              rclcpp::Node::get_logger();
              uVar9 = 0;
              if (local_fb8 != (undefined8 *)0x0) {
                uVar9 = *local_fb8;
              }
              cVar6 = rcutils_logging_logger_is_enabled_for(uVar9,0x14);
              if (local_fb0 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
                std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_fb0);
              }
              if (cVar6 != '\0') {
                rclcpp::Node::get_logger();
                uVar9 = 0;
                if (local_fb8 != (undefined8 *)0x0) {
                  uVar9 = *local_fb8;
                }
                rcutils_log(0x3fe0000000000000,0x4018000000000000,
                            &process_ik_request()::__rcutils_logging_location,0x14,uVar9,
                            "Neck mode calibration pending: waiting for fresh head and torso data with %.2f s of stable head motion (auto-retry for %.1f s; keep the head still, no need to release the enable controls)"
                           );
                goto LAB_001c1ce4;
              }
            }
          }
          else {
            this[0x3139] = (Pilot_arm_node)0x1;
            *(long *)(this + 0x3140) = lVar18;
            if ((g_rcutils_logging_initialized == '\0') &&
               (iVar8 = rcutils_logging_initialize(), iVar8 != 0)) {
              fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_teleop/src/IK_node.cpp:1395] error initializing logging: "
                     ,1,0x84,_stderr);
              rcutils_get_error_string(&local_810);
              rcutils_get_error_string(&local_410);
              sVar10 = strlen((char *)&local_410);
              fwrite(&local_810,1,sVar10,_stderr);
              fwrite("\n",1,1,_stderr);
              rcutils_reset_error();
            }
            rclcpp::Node::get_logger();
            uVar9 = 0;
            if (local_fb8 != (undefined8 *)0x0) {
              uVar9 = *local_fb8;
            }
            cVar6 = rcutils_logging_logger_is_enabled_for(uVar9,0x14);
            if (local_fb0 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
              std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_fb0);
            }
            if (cVar6 != '\0') {
              rclcpp::Node::get_logger();
              uVar9 = 0;
              if (local_fb8 != (undefined8 *)0x0) {
                uVar9 = *local_fb8;
              }
              rcutils_log(dVar26,&process_ik_request()::__rcutils_logging_location,0x14,uVar9,
                          "Neck mode calibrated %.3f s after enable: head pose and skeleton torso orientation are zeroed against robot %s and head poses"
                          ,*(undefined8 *)(this + 0x3090));
LAB_001c1ce4:
              if (local_fb0 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
                std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_fb0);
              }
            }
          }
        }
        else {
          if ((((((this[0x3110] == (Pilot_arm_node)0x0) || (this[0x3111] == (Pilot_arm_node)0x0)) ||
                (*(long *)(this + 0x3118) == 0)) ||
               ((dVar27 = (double)(lVar18 - *(long *)(this + 0x3118)) * 1e-09, dVar27 < 0.0 ||
                (0.25 < dVar27)))) ||
              ((*(long *)(this + 0x3120) == 0 ||
               ((dVar27 = (double)(lVar18 - *(long *)(this + 0x3120)) * 1e-09, dVar27 < 0.0 ||
                (0.25 < dVar27)))))) || (this[0x3138] != (Pilot_arm_node)0x0)) goto LAB_001c1948;
          this[0x3138] = (Pilot_arm_node)0x1;
          if ((g_rcutils_logging_initialized == '\0') &&
             (iVar8 = rcutils_logging_initialize(), iVar8 != 0)) {
            fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_teleop/src/IK_node.cpp:1420] error initializing logging: "
                   ,1,0x84,_stderr);
            rcutils_get_error_string(&local_810);
            rcutils_get_error_string(&local_410);
            sVar10 = strlen((char *)&local_410);
            fwrite(&local_810,1,sVar10,_stderr);
            fwrite("\n",1,1,_stderr);
            rcutils_reset_error();
          }
          rclcpp::Node::get_logger();
          uVar9 = 0;
          if (local_fb8 != (undefined8 *)0x0) {
            uVar9 = *local_fb8;
          }
          cVar6 = rcutils_logging_logger_is_enabled_for(uVar9,0x1e);
          if (local_fb0 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
            std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_fb0);
          }
          if (cVar6 != '\0') {
            rclcpp::Node::get_logger();
            uVar9 = 0;
            if (local_fb8 != (undefined8 *)0x0) {
              uVar9 = *local_fb8;
            }
            rcutils_log(dVar26,&process_ik_request()::__rcutils_logging_location,0x1e,uVar9,
                        "Neck mode still not calibrated %.1f s after enable; torso/head stay frozen. Release both enable controls, keep the head still, then enable again"
                       );
            goto LAB_001c1ce4;
          }
        }
        if (this[0x3114] == (Pilot_arm_node)0x0) goto LAB_001c1948;
      }
      if ((((this[0x3110] == (Pilot_arm_node)0x0) || (*(long *)(this + 0x3118) == 0)) ||
          (dVar26 = (double)(lVar18 - *(long *)(this + 0x3118)) * 1e-09, dVar26 < 0.0)) ||
         (((0.25 < dVar26 || (uVar23 = (uint)(byte)this[0x3111], uVar23 == 0)) ||
          ((*(long *)(this + 0x3120) == 0 ||
           ((dVar26 = (double)(lVar18 - *(long *)(this + 0x3120)) * 1e-09, dVar26 < 0.0 ||
            (0.25 < dVar26)))))))) goto LAB_001c1948;
      neck_torso_target();
      pinocchio::SE3Tpl<double,0>::operator=(aSStack_b58,(SE3Tpl *)&local_410);
      neck_robot_head_target();
      pinocchio::SE3Tpl<double,0>::operator=(aSStack_af8,(SE3Tpl *)&local_410);
      if (this[0x3139] != (Pilot_arm_node)0x0) {
        dVar26 = (double)(lVar18 - *(long *)(this + 0x3140)) * 1e-09;
        if (dVar26 < 0.0) {
          dVar26 = 0.0;
        }
        dVar26 = exp(-(dVar26 * 4.0));
        dVar26 = 1.0 - dVar26;
        pPVar14 = (Pilot_arm_node *)aSStack_b58;
        if (this[0x3148] != (Pilot_arm_node)0x0) {
          pPVar14 = this + 0x3150;
        }
        pSVar16 = (SE3Tpl<double,0> *)&local_890;
        pinocchio::SE3Tpl<double,0>::operator=(pSVar16,(SE3Tpl *)pPVar14);
        pPVar14 = (Pilot_arm_node *)aSStack_af8;
        if (this[0x3148] != (Pilot_arm_node)0x0) {
          pPVar14 = this + 0x31b0;
        }
        pinocchio::SE3Tpl<double,0>::operator=((SE3Tpl<double,0> *)&local_810,(SE3Tpl *)pPVar14);
        se3_interpolate((SE3Tpl *)pSVar16,(SE3Tpl *)aSStack_b58,dVar26);
        pinocchio::SE3Tpl<double,0>::operator=(aSStack_b58,(SE3Tpl *)&local_410);
        se3_interpolate((SE3Tpl *)&local_810,(SE3Tpl *)aSStack_af8,dVar26);
        pinocchio::SE3Tpl<double,0>::operator=(aSStack_af8,(SE3Tpl *)&local_410);
        if (0.999999 <= dVar26) {
          this[0x3139] = (Pilot_arm_node)0x0;
        }
      }
      pinocchio::SE3Tpl<double,0>::operator=
                ((SE3Tpl<double,0> *)(this + 0x3150),(SE3Tpl *)aSStack_b58);
      PVar15 = (Pilot_arm_node)0x1;
      pinocchio::SE3Tpl<double,0>::operator=
                ((SE3Tpl<double,0> *)(this + 0x31b0),(SE3Tpl *)aSStack_af8);
      local_918 = (Pilot_arm_node)0x0;
      uVar24 = (uint)(byte)this[0x2db0];
      this[0x3148] = PVar15;
      *(long *)(this + 0x3140) = lVar18;
      if (uVar24 == 0) {
        uVar24 = uVar23;
        if (*(int *)(this + 0x300c) != 1) goto LAB_001c09e0;
        goto LAB_001c1aa8;
      }
      pinocchio::SE3Tpl<double,0>::operator=
                ((SE3Tpl<double,0> *)aoStack_978,(SE3Tpl *)(this + 0x2d50));
      local_918 = PVar15;
      if (*(int *)(this + 0x300c) != 1) goto LAB_001c1844;
LAB_001c184c:
      pinocchio::SE3Tpl<double,0>::operator=((SE3Tpl<double,0> *)aoStack_978,(SE3Tpl *)aSStack_b58);
    }
  }
  else {
    uVar24 = (uint)(byte)this[0x2db0];
    if (this[0x2db0] == (Pilot_arm_node)0x0) {
LAB_001c09e0:
      local_918 = (Pilot_arm_node)0x0;
      if (this[0x7da] != (Pilot_arm_node)0x0) {
LAB_001c1aa8:
        local_918 = (Pilot_arm_node)0x0;
        pinocchio::SE3Tpl<double,0>::operator=
                  ((SE3Tpl<double,0> *)aoStack_978,(SE3Tpl *)aSStack_b58);
        local_918 = (Pilot_arm_node)0x1;
      }
    }
    else {
LAB_001c1818:
      local_918 = (Pilot_arm_node)0x0;
      pinocchio::SE3Tpl<double,0>::operator=
                ((SE3Tpl<double,0> *)aoStack_978,(SE3Tpl *)(this + 0x2d50));
      local_918 = (Pilot_arm_node)0x1;
      uVar24 = 0;
      if (*(int *)(this + 0x300c) != 1) {
LAB_001c1844:
        if (this[0x7da] != (Pilot_arm_node)0x0) goto LAB_001c184c;
      }
    }
  }
  cVar6 = '\0';
  publish_teleop_eef_feedback(this,aoStack_978);
  hook_left(this,aoStack_978);
  hook_right(this,aoStack_978);
  cVar7 = '\0';
  if (cVar5 != '\0') {
    if (this[0x2d1c] == (Pilot_arm_node)0x0) {
      PVar15 = this[0x2d1d];
      cVar6 = '\0';
    }
    else {
      cVar6 = hand_pose_fresh(this,true);
      PVar15 = this[0x2d1d];
    }
    cVar7 = '\0';
    if (PVar15 != (Pilot_arm_node)0x0) {
      cVar7 = hand_pose_fresh(this,false);
    }
  }
  local_fa0 = local_f90;
  std::__cxx11::string::_M_construct<char*>
            (&local_fa0,*(long *)(this + 0x8c8),*(long *)(this + 0x8c8) + *(long *)(this + 0x8d0));
  local_910 = 0;
  local_900 = 0;
  local_8f8 = 0;
  local_908 = &local_8f8;
  std::__cxx11::string::assign((string *)&local_908,"");
  local_8e0 = 0;
  uStack_8c0 = 0;
  local_8c8 = 0;
  uStack_8b0 = 0;
  local_8b8 = 0;
  uStack_8a0 = 0;
  local_8a8 = 0;
  local_8d8 = 0;
  local_898 = 0x3ff0000000000000;
  local_8e8 = &local_8d8;
  std::__cxx11::string::assign((string *)&local_8e8,"");
  if ((sStack_f98 != *(size_t *)(this + 0x830)) ||
     ((sStack_f98 != 0 &&
      (iVar8 = memcmp(local_fa0,*(void **)(this + 0x828),sStack_f98), iVar8 != 0)))) {
    puVar25 = *(undefined8 **)(this + 0x390);
    rclcpp::Time::Time(&local_fb8,0,2);
    rclcpp::Duration::from_nanoseconds(0);
    pcVar12 = *(code **)*puVar25;
    local_1008 = rclcpp::Time::nanoseconds();
    uVar9 = rclcpp::Duration::nanoseconds();
    (*pcVar12)(&local_890,puVar25,&local_fa0,this + 0x828,&local_1008,uVar9);
    local_910 = local_890;
    std::__cxx11::string::operator=((string *)&local_908,(string *)local_888);
    std::__cxx11::string::operator=((string *)&local_8e8,(string *)local_868);
    uStack_8c0 = uStack_840;
    local_8c8 = local_848;
    uStack_8b0 = uStack_830;
    local_8b8 = uStack_838;
    uStack_8a0 = uStack_820;
    local_8a8 = local_828;
    local_898 = local_818;
    if (local_868[0] != local_858) {
      operator_delete(local_868[0],local_858[0] + 1);
    }
    if (local_888[0] != local_878) {
      operator_delete(local_888[0],local_878[0] + 1);
    }
    rclcpp::Time::~Time(&local_fb8);
  }
  pSVar16 = aSStack_a98;
  lVar20 = 0x2f48;
  pSVar19 = (SE3Tpl *)(this + 0x2f48);
  local_fc0 = &local_910;
  lVar18 = 0x2fa8;
  pPVar14 = this + 0x2fa8;
  local_fd0 = &local_fa0;
  pPStack_fc8 = this;
  pinocchio::SE3Tpl<double,0>::operator=(pSVar16,pSVar19);
  pinocchio::SE3Tpl<double,0>::operator=(aSStack_a38,(SE3Tpl *)pPVar14);
  if (this[0x2db8] != (Pilot_arm_node)0x0) {
    dVar37 = *(double *)(this + 0x2e18);
    dVar26 = *(double *)(this + 0x2f88);
    dVar33 = *(double *)(this + lVar20 + 8);
    dVar32 = *(double *)(this + lVar20);
    local_3c8 = this + 0x2e98;
    dVar40 = *(double *)(this + 0x2e00);
    dVar38 = *(double *)(this + 0x2e10);
    pdVar21 = &local_410;
    dVar34 = *(double *)(this + 0x2f70);
    dVar42 = *(double *)(this + 0x2dd8);
    dVar44 = *(double *)(this + 0x2df8);
    dVar27 = *(double *)(this + 0x2de8);
    dVar43 = *(double *)(this + 0x2e08);
    dVar31 = *(double *)(this + 0x2f58);
    dVar30 = *(double *)(this + 0x2f68);
    dVar29 = *(double *)(this + 0x2f60);
    dVar28 = *(double *)(this + 0x2de0);
    local_3d0 = dVar26 * dVar37 + dVar40 * dVar34 + dVar27 * dVar31;
    dVar45 = *(double *)(this + 0x2df0);
    dVar41 = *(double *)(this + 0x2f80);
    dVar39 = *(double *)(this + 0x2f78);
    local_3e8 = dVar38 * dVar26 + dVar44 * dVar34 + dVar31 * dVar28;
    dVar36 = *(double *)(this + 0x2ea8);
    dVar35 = *(double *)(this + 0x2e98);
    dVar46 = *(double *)(this + 0x2ea0);
    local_400 = dVar43 * dVar26 + dVar45 * dVar34 + dVar42 * dVar31;
    local_410 = dVar32 * dVar42 + dVar29 * dVar45 + dVar39 * dVar43;
    pdStack_408 = (double *)(dVar33 * dVar42 + dVar30 * dVar45 + dVar41 * dVar43);
    dVar31 = *(double *)(this + 0x2eb0);
    local_3f8 = dVar32 * dVar28 + dVar29 * dVar44 + dVar39 * dVar38;
    dStack_3f0 = dVar33 * dVar28 + dVar30 * dVar44 + dVar41 * dVar38;
    dStack_3e0 = dVar32 * dVar27 + dVar29 * dVar40 + dVar39 * dVar37;
    local_3d8 = dVar33 * dVar27 + dVar30 * dVar40 + dVar41 * dVar37;
    local_800 = dVar36 * local_3d0 + local_3e8 * dVar46 + local_400 * dVar35;
    local_810 = local_410 * dVar35 + local_3f8 * dVar46 + dStack_3e0 * dVar36;
    dStack_808 = (double)pdStack_408 * dVar35 + dStack_3f0 * dVar46 + local_3d8 * dVar36;
    local_3b0 = 3;
    dVar39 = *(double *)(this + 0x2eb8);
    dVar27 = *(double *)(this + 0x2ec0);
    dVar41 = *(double *)(this + 0x2ec8);
    dVar26 = *(double *)(this + 0x2ed8);
    dVar28 = *(double *)(this + 0x2ed0);
    local_7e8 = local_3d0 * dVar27 + dVar39 * local_3e8 + local_400 * dVar31;
    local_7d0 = local_3d0 * dVar26 + dVar28 * local_3e8 + dVar41 * local_400;
    local_7b8 = (*(double *)(this + 0x2fa0) - *(double *)(this + 0x2dd0)) +
                *(double *)(this + 0x2e90);
    lVar20 = 0x2fd8;
    local_7e0 = local_410 * dVar41 + local_3f8 * dVar28 + dStack_3e0 * dVar26;
    dStack_7d8 = (double)pdStack_408 * dVar41 + dStack_3f0 * dVar28 + local_3d8 * dVar26;
    local_7f8 = local_410 * dVar31 + local_3f8 * dVar39 + dStack_3e0 * dVar27;
    dStack_7f0 = (double)pdStack_408 * dVar31 + dStack_3f0 * dVar39 + local_3d8 * dVar27;
    local_7c8 = (*(double *)(pSVar19 + 0x48) - *(double *)(this + 0x2dc0)) +
                *(double *)(this + 0x2e80);
    dStack_7c0 = (*(double *)(pSVar19 + 0x50) - *(double *)(this + 0x2dc8)) +
                 *(double *)(this + 0x2e88);
    pdStack_3c0 = pdVar21;
    local_3b8 = local_3c8;
    pinocchio::SE3Tpl<double,0>::operator=(pSVar16,(SE3Tpl *)&local_810);
    dVar36 = *(double *)(this + 0x2e78);
    dVar26 = *(double *)(this + 0x2fe8);
    local_3c8 = this + extraout_x11;
    dVar31 = *(double *)(this + lVar18 + 8);
    dVar30 = *(double *)(this + lVar18);
    dVar42 = *(double *)(this + 0x2e60);
    dVar40 = *(double *)(this + 0x2e70);
    dVar32 = *(double *)(this + 0x2fd0);
    dVar43 = *(double *)(this + 0x2e38);
    dVar45 = *(double *)(this + 0x2e58);
    dVar27 = *(double *)(this + 0x2e48);
    dVar44 = *(double *)(this + 0x2e68);
    dVar29 = *(double *)(this + 0x2fb8);
    dVar41 = *(double *)(this + 0x2fc8);
    dVar39 = *(double *)(this + 0x2fc0);
    dVar28 = *(double *)(this + 0x2e40);
    local_3d0 = dVar26 * dVar36 + dVar42 * dVar32 + dVar27 * dVar29;
    dVar37 = *(double *)(this + 0x2e50);
    dVar34 = *(double *)(this + lVar20 + 8);
    dVar33 = *(double *)(this + lVar20);
    local_3e8 = dVar40 * dVar26 + dVar32 * dVar45 + dVar29 * dVar28;
    dVar35 = *(double *)(this + 0x2f08);
    dVar38 = *(double *)(this + 0x2ef8);
    dVar46 = *(double *)(this + 0x2f00);
    local_400 = dVar44 * dVar26 + dVar32 * dVar37 + dVar29 * dVar43;
    local_410 = dVar30 * dVar43 + dVar39 * dVar37 + dVar33 * dVar44;
    pdStack_408 = (double *)(dVar31 * dVar43 + dVar41 * dVar37 + dVar34 * dVar44);
    dVar29 = *(double *)(this + 0x2f10);
    local_3f8 = dVar30 * dVar28 + dVar39 * dVar45 + dVar33 * dVar40;
    dStack_3f0 = dVar31 * dVar28 + dVar41 * dVar45 + dVar34 * dVar40;
    dStack_3e0 = dVar30 * dVar27 + dVar39 * dVar42 + dVar33 * dVar36;
    local_3d8 = dVar31 * dVar27 + dVar41 * dVar42 + dVar34 * dVar36;
    local_800 = dVar35 * local_3d0 + local_3e8 * dVar46 + local_400 * dVar38;
    local_810 = local_410 * dVar38 + local_3f8 * dVar46 + dStack_3e0 * dVar35;
    dStack_808 = (double)pdStack_408 * dVar38 + dStack_3f0 * dVar46 + local_3d8 * dVar35;
    dVar39 = *(double *)(this + 0x2f18);
    dVar27 = *(double *)(this + 0x2f20);
    dVar41 = *(double *)(this + 0x2f28);
    dVar26 = *(double *)(this + 0x2f38);
    dVar28 = *(double *)(this + 0x2f30);
    local_7e8 = dVar27 * local_3d0 + local_3e8 * dVar39 + local_400 * dVar29;
    local_7d0 = local_3d0 * dVar26 + dVar28 * local_3e8 + dVar41 * local_400;
    local_7b8 = (*(double *)(this + 0x3000) - *(double *)(this + 0x2e30)) +
                *(double *)(this + 0x2ef0);
    local_7e0 = local_410 * dVar41 + local_3f8 * dVar28 + dStack_3e0 * dVar26;
    dStack_7d8 = (double)pdStack_408 * dVar41 + dStack_3f0 * dVar28 + local_3d8 * dVar26;
    local_7f8 = local_410 * dVar29 + local_3f8 * dVar39 + dStack_3e0 * dVar27;
    dStack_7f0 = (double)pdStack_408 * dVar29 + dStack_3f0 * dVar39 + local_3d8 * dVar27;
    local_7c8 = (*(double *)(pPVar14 + 0x48) - *(double *)(this + 0x2e20)) +
                *(double *)(this + 12000);
    dStack_7c0 = (*(double *)(pPVar14 + 0x50) - *(double *)(this + 0x2e28)) +
                 *(double *)(this + 0x2ee8);
    pdStack_3c0 = pdVar21;
    local_3b8 = local_3c8;
    pinocchio::SE3Tpl<double,0>::operator=(aSStack_a38,extraout_x1);
  }
  process_ik_request()::{lambda(pinocchio::SE3Tpl<double,0>const&)#2}::operator()
            ((_lambda_pinocchio__SE3Tpl<double,0>const___2_ *)&local_fd0,(SE3Tpl *)pSVar16);
  pinocchio::SE3Tpl<double,0>::operator=(aSStack_f80,aSStack_9d8);
  process_ik_request()::{lambda(pinocchio::SE3Tpl<double,0>const&)#2}::operator()
            ((_lambda_pinocchio__SE3Tpl<double,0>const___2_ *)&local_fd0,(SE3Tpl *)aSStack_a38);
  pinocchio::SE3Tpl<double,0>::operator=(aSStack_f20,(SE3Tpl *)&local_810);
  std_msgs::msg::Header_<std::allocator<void>>::Header_((IKRequest_ *)&local_410);
  dStack_3e0 = 0.0;
  local_3e8 = 0.0;
  local_3d0 = 0.0;
  local_3d8 = 0.0;
  pdStack_3c0 = (double *)0x0;
  local_3c8 = (Pilot_arm_node *)0x0;
  local_3b0 = 0;
  local_3b8 = (Pilot_arm_node *)0x3ff0000000000000;
  uStack_3a0 = 0;
  local_3a8 = 0;
  dStack_390 = 0.0;
  local_398 = 0.0;
  dStack_380 = 1.0;
  local_388 = 0.0;
  uStack_370 = 0;
  local_378 = 0;
  dStack_360 = 0.0;
  local_368 = 0;
  dStack_350 = 0.0;
  local_358 = 0.0;
  uStack_340 = 0;
  local_348 = 1.0;
  uStack_330 = 0;
  local_338 = 0;
  dStack_320 = 0.0;
  local_328 = 0.0;
  dStack_310 = 1.0;
  local_318 = 0.0;
  uStack_300 = 0;
  local_308 = 0;
  dStack_2f0 = 0.0;
  local_2f8 = 0;
  local_2e0 = 0.0;
  dStack_2e8 = 0.0;
  uStack_2d0 = 0;
  local_2d8 = 1.0;
  local_2c0 = 0;
  uStack_2c8 = 0;
  dStack_2b0 = 0.0;
  local_2b8 = 0.0;
  local_2a0 = 1.0;
  local_2a8 = 0.0;
  uStack_290 = 0;
  local_298 = 0;
  dStack_280 = 0.0;
  local_288 = 0;
  dStack_270 = 0.0;
  local_278 = 0.0;
  uStack_260 = 0;
  local_268 = 1.0;
  uStack_250 = 0;
  local_258 = 0;
  dStack_240 = 0.0;
  local_248 = 0.0;
  dStack_230 = 1.0;
  local_238 = 0.0;
  uStack_220 = 0;
  local_228 = 0;
  dStack_210 = 0.0;
  local_218 = 0;
  local_200 = 0.0;
  dStack_208 = 0.0;
  uStack_1f0 = 0;
  local_1f8 = 1.0;
  local_1e0 = 0;
  uStack_1e8 = 0;
  dStack_1d0 = 0.0;
  local_1d8 = 0.0;
  local_1c0 = 1.0;
  local_1c8 = 0.0;
  uStack_1b0 = 0;
  local_1b8 = 0;
  dStack_1a0 = 0.0;
  local_1a8 = 0;
  dStack_190 = 0.0;
  local_198 = 0.0;
  local_188 = 1.0;
  std_msgs::msg::Header_<std::allocator<void>>::Header_(auStack_170);
  local_180 = 0;
  cStack_17f = 0;
  PStack_17e = (Pilot_arm_node)0x0;
  PStack_17d = (Pilot_arm_node)0x0;
  uStack_17c = 0;
  uStack_17a = 0;
  uStack_179 = 0;
  uStack_178 = 0;
  puStack_140 = (undefined8 *)0x0;
  local_148 = (undefined8 *)0x0;
  local_130 = (void *)0x0;
  local_138 = 0;
  lStack_120 = 0;
  local_128 = (void *)0x0;
  uStack_110 = 0;
  local_118 = (void *)0x0;
  pvStack_100 = (void *)0x0;
  local_108 = 0;
  lStack_f0 = 0;
  local_f8 = 0;
  uStack_176 = 0;
  rclcpp::Node::now();
  local_410 = (double)rclcpp::Time::operator_cast_to_Time_(&local_fb8);
  rclcpp::Time::~Time(&local_fb8);
  std::__cxx11::string::_M_assign((string *)&pdStack_408);
  local_180 = '\0';
  cStack_17f = '\0';
  PStack_17e = (Pilot_arm_node)0x0;
  PStack_17d = (Pilot_arm_node)0x0;
  uStack_17c = 0;
  uStack_17a = 0;
  uStack_179 = 0;
  uStack_178 = 0;
  uStack_176 = 0;
  Eigen::internal::quaternionbase_assign_impl<Eigen::Matrix<double,3,3,0,3,3>,3,3>::
  run<Eigen::Quaternion<double,0>>((QuaternionBase *)&local_810,(Matrix *)aSStack_f80);
  dStack_3e0 = (double)uStack_f30;
  local_3e8 = (double)local_f38;
  local_3d8 = (double)local_f28;
  local_3c8 = (Pilot_arm_node *)dStack_808;
  local_3d0 = local_810;
  pdStack_3c0 = (double *)local_800;
  local_3b8 = (Pilot_arm_node *)local_7f8;
  Eigen::internal::quaternionbase_assign_impl<Eigen::Matrix<double,3,3,0,3,3>,3,3>::
  run<Eigen::Quaternion<double,0>>((QuaternionBase *)&local_810,(Matrix *)aSStack_f20);
  uStack_3a0 = local_ec8;
  local_3a8 = uStack_ed0;
  local_3b0 = local_ed8;
  dStack_390 = dStack_808;
  local_398 = local_810;
  local_388 = local_800;
  dStack_380 = local_7f8;
  process_ik_request()::{lambda(pinocchio::SE3Tpl<double,0>const&)#2}::operator()
            ((_lambda_pinocchio__SE3Tpl<double,0>const___2_ *)&local_fd0,(SE3Tpl *)aSStack_b58);
  Eigen::internal::quaternionbase_assign_impl<Eigen::Matrix<double,3,3,0,3,3>,3,3>::
  run<Eigen::Quaternion<double,0>>((QuaternionBase *)&local_810,aMStack_ec0);
  uStack_300 = uStack_e70;
  local_308 = local_e78;
  local_2f8 = local_e68;
  dStack_2e8 = dStack_808;
  dStack_2f0 = local_810;
  local_2e0 = local_800;
  local_2d8 = local_7f8;
  process_ik_request()::{lambda(pinocchio::SE3Tpl<double,0>const&)#2}::operator()
            ((_lambda_pinocchio__SE3Tpl<double,0>const___2_ *)&local_fd0,(SE3Tpl *)aSStack_af8);
  Eigen::internal::quaternionbase_assign_impl<Eigen::Matrix<double,3,3,0,3,3>,3,3>::
  run<Eigen::Quaternion<double,0>>((QuaternionBase *)&local_810,aMStack_e60);
  local_2c0 = local_e08;
  uStack_2c8 = uStack_e10;
  uStack_2d0 = local_e18;
  dStack_2b0 = dStack_808;
  local_2b8 = local_810;
  local_2a8 = local_800;
  local_2a0 = local_7f8;
  process_ik_request()::{lambda(pinocchio::SE3Tpl<double,0>const&)#2}::operator()
            ((_lambda_pinocchio__SE3Tpl<double,0>const___2_ *)&local_fd0,(SE3Tpl *)(this + 0x5f8));
  Eigen::internal::quaternionbase_assign_impl<Eigen::Matrix<double,3,3,0,3,3>,3,3>::
  run<Eigen::Quaternion<double,0>>((QuaternionBase *)&local_810,aMStack_e00);
  uStack_290 = uStack_db0;
  local_298 = local_db8;
  local_288 = local_da8;
  local_278 = dStack_808;
  dStack_280 = local_810;
  dStack_270 = local_800;
  local_268 = local_7f8;
  process_ik_request()::{lambda(pinocchio::SE3Tpl<double,0>const&)#2}::operator()
            ((_lambda_pinocchio__SE3Tpl<double,0>const___2_ *)&local_fd0,(SE3Tpl *)(this + 0x478));
  Eigen::internal::quaternionbase_assign_impl<Eigen::Matrix<double,3,3,0,3,3>,3,3>::
  run<Eigen::Quaternion<double,0>>((QuaternionBase *)&local_810,aMStack_da0);
  uStack_370 = uStack_d50;
  local_378 = local_d58;
  local_368 = local_d48;
  local_358 = dStack_808;
  dStack_360 = local_810;
  dStack_350 = local_800;
  local_348 = local_7f8;
  process_ik_request()::{lambda(pinocchio::SE3Tpl<double,0>const&)#2}::operator()
            ((_lambda_pinocchio__SE3Tpl<double,0>const___2_ *)&local_fd0,(SE3Tpl *)(this + 0x4d8));
  Eigen::internal::quaternionbase_assign_impl<Eigen::Matrix<double,3,3,0,3,3>,3,3>::
  run<Eigen::Quaternion<double,0>>((QuaternionBase *)&local_810,aMStack_d40);
  uStack_330 = local_ce8;
  local_338 = uStack_cf0;
  uStack_340 = local_cf8;
  dStack_320 = dStack_808;
  local_328 = local_810;
  local_318 = local_800;
  dStack_310 = local_7f8;
  process_ik_request()::{lambda(pinocchio::SE3Tpl<double,0>const&)#2}::operator()
            ((_lambda_pinocchio__SE3Tpl<double,0>const___2_ *)&local_fd0,(SE3Tpl *)(this + 0x718));
  Eigen::internal::quaternionbase_assign_impl<Eigen::Matrix<double,3,3,0,3,3>,3,3>::
  run<Eigen::Quaternion<double,0>>((QuaternionBase *)&local_810,aMStack_ce0);
  uStack_250 = local_c88;
  local_258 = uStack_c90;
  uStack_260 = local_c98;
  dStack_240 = dStack_808;
  local_248 = local_810;
  local_238 = local_800;
  dStack_230 = local_7f8;
  process_ik_request()::{lambda(pinocchio::SE3Tpl<double,0>const&)#2}::operator()
            ((_lambda_pinocchio__SE3Tpl<double,0>const___2_ *)&local_fd0,(SE3Tpl *)(this + 0x778));
  Eigen::internal::quaternionbase_assign_impl<Eigen::Matrix<double,3,3,0,3,3>,3,3>::
  run<Eigen::Quaternion<double,0>>((QuaternionBase *)&local_810,aMStack_c80);
  uStack_220 = uStack_c30;
  local_228 = local_c38;
  local_218 = local_c28;
  dStack_208 = dStack_808;
  dStack_210 = local_810;
  local_200 = local_800;
  local_1f8 = local_7f8;
  process_ik_request()::{lambda(pinocchio::SE3Tpl<double,0>const&)#2}::operator()
            ((_lambda_pinocchio__SE3Tpl<double,0>const___2_ *)&local_fd0,(SE3Tpl *)(this + 0x658));
  Eigen::internal::quaternionbase_assign_impl<Eigen::Matrix<double,3,3,0,3,3>,3,3>::
  run<Eigen::Quaternion<double,0>>((QuaternionBase *)&local_810,aMStack_c20);
  local_1e0 = local_bc8;
  uStack_1e8 = uStack_bd0;
  uStack_1f0 = local_bd8;
  dStack_1d0 = dStack_808;
  local_1d8 = local_810;
  local_1c8 = local_800;
  local_1c0 = local_7f8;
  process_ik_request()::{lambda(pinocchio::SE3Tpl<double,0>const&)#2}::operator()
            ((_lambda_pinocchio__SE3Tpl<double,0>const___2_ *)&local_fd0,(SE3Tpl *)(this + 0x6b8));
  Eigen::internal::quaternionbase_assign_impl<Eigen::Matrix<double,3,3,0,3,3>,3,3>::
  run<Eigen::Quaternion<double,0>>((QuaternionBase *)&local_810,aMStack_bc0);
  uStack_1b0 = uStack_b70;
  local_1b8 = local_b78;
  local_1a8 = local_b68;
  local_198 = dStack_808;
  dStack_1a0 = local_810;
  dStack_190 = local_800;
  local_188 = local_7f8;
  if (cVar7 == '\0' && cVar6 == '\0') {
    if (this[0x2db0] != (Pilot_arm_node)0x0) {
      this[0x2db0] = (Pilot_arm_node)0x0;
    }
    goto LAB_001c1214;
  }
  uStack_17c = (ushort)uVar24 | (ushort)(uVar24 << 8);
  if (*(int *)(this + 0x300c) != 1) {
    if (cVar6 == '\0') {
      PStack_17e = (Pilot_arm_node)0x0;
LAB_001c1160:
      PStack_17d = this[0x7d9];
    }
    else {
      PStack_17e = this[0x7d8];
      PStack_17d = (Pilot_arm_node)0x0;
      if (cVar7 != '\0') goto LAB_001c1160;
    }
    uVar24 = *(uint *)(this + 0x7da);
    uStack_17c = (ushort)uVar24;
    uStack_17a = (undefined1)(uVar24 >> 0x10);
    uVar24 = uVar24 & 0xff;
    uVar2 = *(undefined4 *)(this + 0x7dd);
    uStack_179 = (undefined1)uVar2;
    uStack_178 = (undefined2)((uint)uVar2 >> 8);
    uStack_176 = (undefined1)((uint)uVar2 >> 0x18);
  }
  local_180 = cVar6;
  cStack_17f = cVar7;
  if (uVar24 != 0) {
    pPVar14 = this + 0x2d50;
    if (this[0x2db0] == (Pilot_arm_node)0x0) {
      pinocchio::SE3Tpl<double,0>::operator=
                ((SE3Tpl<double,0> *)(this + 0x2d50),(SE3Tpl *)aSStack_b58);
      pPVar14[0x60] = (Pilot_arm_node)0x1;
    }
    else {
      pinocchio::SE3Tpl<double,0>::operator=
                ((SE3Tpl<double,0> *)(this + 0x2d50),(SE3Tpl *)aSStack_b58);
    }
  }
LAB_001c1214:
  uVar17 = (ulong)*(int *)(this + 0x940);
  uVar13 = (long)local_128 - (long)local_130 >> 3;
  if (uVar13 < uVar17) {
    std::vector<double,std::allocator<double>>::_M_default_append
              ((vector<double,std::allocator<double>> *)&local_130,uVar17 - uVar13);
    uVar17 = (ulong)*(int *)(this + 0x940);
  }
  else if ((uVar17 < uVar13) &&
          (pvVar1 = (void *)((long)local_130 + uVar17 * 8), local_128 != pvVar1)) {
    local_128 = pvVar1;
  }
  if (uVar17 != 0) {
    lVar18 = *(long *)(this + 0x2730);
    if ((void *)(lVar18 + 8) == local_130 || uVar17 - 1 < 7) {
      uVar13 = 0;
      do {
        *(undefined8 *)((long)local_130 + uVar13 * 8) = *(undefined8 *)(lVar18 + uVar13 * 8);
        uVar13 = uVar13 + 1;
      } while (uVar13 != uVar17);
    }
    else {
      lVar20 = 0;
      do {
        uVar9 = *(undefined8 *)(lVar18 + lVar20);
        ((undefined8 *)((long)local_130 + lVar20))[1] = ((undefined8 *)(lVar18 + lVar20))[1];
        *(undefined8 *)((long)local_130 + lVar20) = uVar9;
        lVar20 = lVar20 + 0x10;
      } while ((uVar17 >> 1) * 0x10 - lVar20 != 0);
      if ((uVar17 & 1) != 0) {
        *(undefined8 *)((long)local_130 + (uVar17 & 0xfffffffffffffffe) * 8) =
             *(undefined8 *)(lVar18 + (uVar17 & 0xfffffffffffffffe) * 8);
      }
    }
  }
  this_01 = *(Publisher<marvin_msgs::msg::IKRequest_<std::allocator<void>>,std::allocator<void>> **)
             (this + 0x2820);
  if (this_01[0x70] ==
      (Publisher<marvin_msgs::msg::IKRequest_<std::allocator<void>>,std::allocator<void>>)0x0) {
    rclcpp::Publisher<marvin_msgs::msg::IKRequest_<std::allocator<void>>,std::allocator<void>>::
    do_inter_process_publish(this_01,(IKRequest_ *)&local_410);
  }
  else {
    this_00 = operator_new(0x328);
    marvin_msgs::msg::IKRequest_<std::allocator<void>>::IKRequest_(this_00,(IKRequest_ *)&local_410)
    ;
    local_1000 = 0;
    local_ff8 = this_00;
    if (this_01[0x70] ==
        (Publisher<marvin_msgs::msg::IKRequest_<std::allocator<void>>,std::allocator<void>>)0x0) {
      rclcpp::Publisher<marvin_msgs::msg::IKRequest_<std::allocator<void>>,std::allocator<void>>::
      do_inter_process_publish(this_01,(IKRequest_ *)this_00);
    }
    else {
      uVar13 = rclcpp::PublisherBase::get_subscription_count();
      uVar17 = rclcpp::PublisherBase::get_intra_process_subscription_count();
      local_fe8 = local_ff8;
      local_ff8 = (IKRequest_<std::allocator<void>> *)0x0;
      if (uVar17 < uVar13) {
        local_ff0 = local_fe8;
        std::__shared_ptr<rclcpp::experimental::IntraProcessManager,(__gnu_cxx::_Lock_policy)2>::
        __shared_ptr(&local_fb8,this_01 + 0x78);
        local_fe8 = local_ff0;
        if (local_fb8 == (undefined8 *)0x0) {
          prVar11 = (runtime_error *)__cxa_allocate_exception(0x10);
          std::runtime_error::runtime_error
                    (prVar11,
                     "intra process publish called after destruction of intra process manager");
                    /* WARNING: Subroutine does not return */
          __cxa_throw(prVar11,&std::runtime_error::typeinfo,std::runtime_error::~runtime_error);
        }
        if (local_ff0 == (IKRequest_<std::allocator<void>> *)0x0) {
          prVar11 = (runtime_error *)__cxa_allocate_exception(0x10);
          std::runtime_error::runtime_error(prVar11,"cannot publish msg which is a null pointer");
                    /* WARNING: Subroutine does not return */
          __cxa_throw(prVar11,&std::runtime_error::typeinfo,std::runtime_error::~runtime_error);
        }
        local_ff0 = (IKRequest_<std::allocator<void>> *)0x0;
        rclcpp::experimental::IntraProcessManager::
        do_intra_process_publish_and_return_shared<marvin_msgs::msg::IKRequest_<std::allocator<void>>,marvin_msgs::msg::IKRequest_<std::allocator<void>>,std::allocator<void>,std::default_delete<marvin_msgs::msg::IKRequest_<std::allocator<void>>>>
                  ((IntraProcessManager *)&local_fe0,local_fb8,*(undefined8 *)(this_01 + 0x88),
                   (unique_ptr<marvin_msgs::msg::IKRequest_<std::allocator<void>>,std::default_delete<marvin_msgs::msg::IKRequest_<std::allocator<void>>>>
                    *)&local_fe8,this_01 + 0x1e2);
        std::
        unique_ptr<marvin_msgs::msg::IKRequest_<std::allocator<void>>,std::default_delete<marvin_msgs::msg::IKRequest_<std::allocator<void>>>>
        ::~unique_ptr((unique_ptr<marvin_msgs::msg::IKRequest_<std::allocator<void>>,std::default_delete<marvin_msgs::msg::IKRequest_<std::allocator<void>>>>
                       *)&local_fe8);
        if (local_fb0 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
          std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_fb0);
        }
        std::
        unique_ptr<marvin_msgs::msg::IKRequest_<std::allocator<void>>,std::default_delete<marvin_msgs::msg::IKRequest_<std::allocator<void>>>>
        ::~unique_ptr((unique_ptr<marvin_msgs::msg::IKRequest_<std::allocator<void>>,std::default_delete<marvin_msgs::msg::IKRequest_<std::allocator<void>>>>
                       *)&local_ff0);
        rclcpp::Publisher<marvin_msgs::msg::IKRequest_<std::allocator<void>>,std::allocator<void>>::
        do_inter_process_publish(this_01,(IKRequest_ *)local_fe0);
        if (local_fd8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
          std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_fd8);
        }
      }
      else {
        std::__shared_ptr<rclcpp::experimental::IntraProcessManager,(__gnu_cxx::_Lock_policy)2>::
        __shared_ptr(&local_fb8,this_01 + 0x78);
        local_fe0 = local_fe8;
        if (local_fb8 == (undefined8 *)0x0) {
          prVar11 = (runtime_error *)__cxa_allocate_exception(0x10);
          std::runtime_error::runtime_error
                    (prVar11,
                     "intra process publish called after destruction of intra process manager");
                    /* WARNING: Subroutine does not return */
          __cxa_throw(prVar11,&std::runtime_error::typeinfo,std::runtime_error::~runtime_error);
        }
        if (local_fe8 == (IKRequest_<std::allocator<void>> *)0x0) {
          prVar11 = (runtime_error *)__cxa_allocate_exception(0x10);
          std::runtime_error::runtime_error(prVar11,"cannot publish msg which is a null pointer");
                    /* WARNING: Subroutine does not return */
          __cxa_throw(prVar11,&std::runtime_error::typeinfo,std::runtime_error::~runtime_error);
        }
        local_fe8 = (IKRequest_<std::allocator<void>> *)0x0;
        rclcpp::experimental::IntraProcessManager::
        do_intra_process_publish<marvin_msgs::msg::IKRequest_<std::allocator<void>>,marvin_msgs::msg::IKRequest_<std::allocator<void>>,std::allocator<void>,std::default_delete<marvin_msgs::msg::IKRequest_<std::allocator<void>>>>
                  (local_fb8,*(undefined8 *)(this_01 + 0x88),
                   (unique_ptr<marvin_msgs::msg::IKRequest_<std::allocator<void>>,std::default_delete<marvin_msgs::msg::IKRequest_<std::allocator<void>>>>
                    *)&local_fe0,this_01 + 0x1e2);
        std::
        unique_ptr<marvin_msgs::msg::IKRequest_<std::allocator<void>>,std::default_delete<marvin_msgs::msg::IKRequest_<std::allocator<void>>>>
        ::~unique_ptr((unique_ptr<marvin_msgs::msg::IKRequest_<std::allocator<void>>,std::default_delete<marvin_msgs::msg::IKRequest_<std::allocator<void>>>>
                       *)&local_fe0);
        if (local_fb0 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
          std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_fb0);
        }
        std::
        unique_ptr<marvin_msgs::msg::IKRequest_<std::allocator<void>>,std::default_delete<marvin_msgs::msg::IKRequest_<std::allocator<void>>>>
        ::~unique_ptr((unique_ptr<marvin_msgs::msg::IKRequest_<std::allocator<void>>,std::default_delete<marvin_msgs::msg::IKRequest_<std::allocator<void>>>>
                       *)&local_fe8);
      }
    }
    std::
    unique_ptr<marvin_msgs::msg::IKRequest_<std::allocator<void>>,std::default_delete<marvin_msgs::msg::IKRequest_<std::allocator<void>>>>
    ::~unique_ptr((unique_ptr<marvin_msgs::msg::IKRequest_<std::allocator<void>>,std::default_delete<marvin_msgs::msg::IKRequest_<std::allocator<void>>>>
                   *)&local_ff8);
    std::
    unique_ptr<marvin_msgs::msg::IKRequest_<std::allocator<void>>,std::default_delete<marvin_msgs::msg::IKRequest_<std::allocator<void>>>>
    ::~unique_ptr((unique_ptr<marvin_msgs::msg::IKRequest_<std::allocator<void>>,std::default_delete<marvin_msgs::msg::IKRequest_<std::allocator<void>>>>
                   *)&local_1000);
  }
  if (pvStack_100 != (void *)0x0) {
    operator_delete(pvStack_100,lStack_f0 - (long)pvStack_100);
  }
  if (local_118 != (void *)0x0) {
    operator_delete(local_118,local_108 - (long)local_118);
  }
  puVar25 = local_148;
  puVar22 = puStack_140;
  puVar3 = puStack_140;
  if (local_130 != (void *)0x0) {
    operator_delete(local_130,lStack_120 - (long)local_130);
    puVar25 = local_148;
    puVar22 = puStack_140;
    puVar3 = puStack_140;
  }
  for (; puVar4 = puStack_140, puVar25 != puStack_140; puVar25 = puVar25 + 4) {
    while ((undefined8 *)*puVar25 == puVar25 + 2) {
      puVar25 = puVar25 + 4;
      puVar22 = local_148;
      if (puStack_140 == puVar25) goto LAB_001c13fc;
    }
    puStack_140 = puVar3;
    operator_delete((undefined8 *)*puVar25,puVar25[2] + 1);
    puVar22 = local_148;
    puVar3 = puStack_140;
    puStack_140 = puVar4;
  }
LAB_001c13fc:
  puStack_140 = puVar3;
  if (puVar22 != (undefined8 *)0x0) {
    operator_delete(puVar22,local_138 - (long)puVar22);
  }
  if (local_168 != local_158) {
    operator_delete(local_168,local_158[0] + 1);
  }
  if (pdStack_408 != &local_3f8) {
    operator_delete(pdStack_408,(long)local_3f8 + 1);
  }
  if (local_8e8 != &local_8d8) {
    operator_delete(local_8e8,CONCAT71(uStack_8d7,local_8d8) + 1);
  }
  if (local_908 != &local_8f8) {
    operator_delete(local_908,CONCAT71(uStack_8f7,local_8f8) + 1);
  }
  if (local_fa0 != local_f90) {
    operator_delete(local_fa0,local_f90[0] + 1);
  }
  if (local_8 - ___stack_chk_guard != 0) {
                    /* WARNING: Subroutine does not return */
    __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
  }
  return;
}

