// QPControllerNode::go_home_step

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* QPControllerNode::go_home_step() */

void __thiscall QPControllerNode::go_home_step(QPControllerNode *this)

{
  uint uVar1;
  uint uVar2;
  pthread_mutex_t *__mutex;
  void *pvVar3;
  QPControllerNode QVar4;
  char cVar5;
  int iVar6;
  long lVar7;
  ulong uVar8;
  void *__s;
  void *pvVar9;
  undefined8 uVar10;
  undefined8 uVar11;
  long lVar12;
  long lVar13;
  char *pcVar14;
  ulong uVar15;
  long lVar16;
  size_t sVar17;
  ulong __n;
  undefined8 uVar18;
  QPControllerNode *unaff_x28;
  double dVar19;
  double dVar20;
  double dVar21;
  double dVar22;
  double dVar23;
  double dVar24;
  undefined8 *local_830;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_828;
  void *local_820;
  void *pvStack_818;
  void *local_810;
  undefined1 auStack_808 [1024];
  long *local_408 [2];
  long local_3f8 [126];
  long local_8;
  
  lVar16 = *(long *)(this + 0x690);
  local_8 = ___stack_chk_guard;
  uVar15 = *(ulong *)(this + 0x3030);
  if ((long)*(ulong *)(lVar16 + 0x2090) < (long)*(ulong *)(this + 0x3030)) {
    uVar15 = *(ulong *)(lVar16 + 0x2090);
  }
  rclcpp::Node::now();
  lVar7 = rclcpp::Time::nanoseconds();
  uVar1 = (uint)uVar15;
  dVar21 = (double)(lVar7 - *(long *)(this + 0x3038)) / 1000000000.0;
  rclcpp::Time::~Time((vector *)&local_820);
  dVar22 = dVar21 / *(double *)(this + 0x3060);
  if (dVar22 < 0.0) {
    dVar23 = 0.0;
    dVar24 = 0.0;
  }
  else {
    dVar23 = 1.0;
    dVar24 = dVar23;
    if (dVar22 <= 1.0) {
      dVar23 = dVar22;
      dVar24 = dVar22 * dVar22 * (3.0 - dVar22 * 2.0);
    }
  }
  uVar8 = (ulong)*(int *)(*(long *)(this + 0x690) + 0x100);
  if (0xfffffffffffffff < uVar8) {
                    /* WARNING: Subroutine does not return */
    std::__throw_length_error("cannot create std::vector larger than max_size()");
  }
  local_820 = (void *)0x0;
  pvStack_818 = (void *)0x0;
  __n = uVar8 * 8;
  local_810 = (void *)0x0;
  if (uVar8 == 0) {
    local_820 = (void *)0x0;
    local_810 = (void *)0x0;
    pvVar9 = local_810;
    pvStack_818 = local_810;
  }
  else {
    __s = operator_new(__n);
    pvVar3 = (void *)((long)__s + __n);
    pvVar9 = pvVar3;
    local_820 = __s;
    pvStack_818 = pvVar3;
    local_810 = pvVar3;
    if (__s != pvVar3) {
      pvStack_818 = __s;
      memset(__s,0,__n);
      uVar2 = (uint)((long)__n >> 3);
      pvVar9 = __s;
      pvStack_818 = pvVar3;
      if (__n != 0) {
        lVar7 = *(long *)(*(long *)(this + 0x690) + 0x1f48);
        if ((void *)(lVar7 + 8) == __s || uVar2 - 1 < 7) {
          lVar12 = 0;
          do {
            *(undefined8 *)((long)__s + lVar12 * 8) = *(undefined8 *)(lVar7 + lVar12 * 8);
            lVar12 = lVar12 + 1;
          } while ((int)lVar12 < (int)uVar2);
        }
        else {
          lVar12 = 0;
          do {
            uVar10 = *(undefined8 *)(lVar7 + lVar12);
            ((undefined8 *)((long)__s + lVar12))[1] = ((undefined8 *)(lVar7 + lVar12))[1];
            *(undefined8 *)((long)__s + lVar12) = uVar10;
            lVar12 = lVar12 + 0x10;
          } while ((ulong)(uVar2 >> 1) * 0x10 - lVar12 != 0);
          if (((long)__n >> 3 & 1U) != 0) {
            *(undefined8 *)((long)__s + (ulong)(uVar2 & 0xfffffffe) * 8) =
                 *(undefined8 *)(lVar7 + (ulong)(uVar2 & 0xfffffffe) * 8);
          }
        }
      }
    }
  }
  if (0 < (int)uVar1) {
    lVar7 = *(long *)(this + 0x3028);
    lVar12 = *(long *)(lVar16 + 0x2088);
    if (((void *)(lVar7 + 8) == pvVar9 || (void *)(lVar12 + 8) == pvVar9) || uVar1 - 1 < 3) {
      lVar13 = 0;
      do {
        dVar22 = *(double *)(lVar7 + lVar13 * 8);
        *(double *)((long)pvVar9 + lVar13 * 8) =
             dVar22 + (*(double *)(lVar12 + lVar13 * 8) - dVar22) * dVar24;
        lVar13 = lVar13 + 1;
      } while ((int)lVar13 < (int)uVar1);
    }
    else {
      lVar13 = 0;
      do {
        dVar19 = ((double *)(lVar7 + lVar13))[1];
        dVar22 = *(double *)(lVar7 + lVar13);
        dVar20 = *(double *)(lVar12 + lVar13);
        ((double *)((long)pvVar9 + lVar13))[1] =
             dVar19 + dVar24 * (((double *)(lVar12 + lVar13))[1] - dVar19);
        *(double *)((long)pvVar9 + lVar13) = dVar22 + dVar24 * (dVar20 - dVar22);
        lVar13 = lVar13 + 0x10;
      } while ((ulong)(uVar1 >> 1) * 0x10 - lVar13 != 0);
      if ((uVar15 & 1) != 0) {
        lVar13 = (long)(int)(uVar1 & 0xfffffffe);
        dVar22 = *(double *)(lVar7 + lVar13 * 8);
        *(double *)((long)pvVar9 + lVar13 * 8) =
             dVar22 + dVar24 * (*(double *)(lVar12 + lVar13 * 8) - dVar22);
      }
    }
  }
  __mutex = (pthread_mutex_t *)(this + 0x380);
  iVar6 = pthread_mutex_lock(__mutex);
  if (iVar6 != 0) {
                    /* WARNING: Subroutine does not return */
    std::__throw_system_error(iVar6);
  }
  marvin_qp_controller::QpControllerCore::sync_configuration_from_positions
            (*(QpControllerCore **)(this + 0x690),(vector *)&local_820);
  pthread_mutex_unlock(__mutex);
  publish_joint_commands(this,(vector *)&local_820);
  if (this[0x2ea8] == (QPControllerNode)0x0) {
    *(undefined8 *)(this + 0x2e90) = 0;
    *(undefined8 *)(this + 0x2e98) = 0;
    *(undefined8 *)(this + 0x2ea0) = 0;
    uVar15 = (long)pvStack_818 - (long)local_820;
    if (uVar15 == 0) {
      sVar17 = 0;
      pvVar9 = (void *)0x0;
LAB_00205bdc:
      *(void **)(this + 0x2e98) = pvVar9;
      *(void **)(this + 0x2e90) = pvVar9;
      *(ulong *)(this + 0x2ea0) = (long)pvVar9 + uVar15;
      if (local_820 != pvStack_818) {
        pvVar9 = memmove(pvVar9,local_820,sVar17);
      }
      *(size_t *)(this + 0x2e98) = (long)pvVar9 + sVar17;
      this[0x2ea8] = (QPControllerNode)0x1;
      goto LAB_00205c1c;
    }
    if (uVar15 < 0x7ffffffffffffff9) {
      pvVar9 = operator_new(uVar15);
      sVar17 = (long)pvStack_818 - (long)local_820;
      goto LAB_00205bdc;
    }
    if (-1 < (long)uVar15) {
                    /* WARNING: Subroutine does not return */
      std::__throw_bad_alloc();
    }
    std::__throw_bad_array_new_length();
LAB_00206214:
    iVar6 = rcutils_logging_initialize();
    if (iVar6 != 0) {
      fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_qp_controller/src/qp_controller_ros2_wrapper.cpp:2565] error initializing logging: "
             ,1,0x9e,_stderr);
      rcutils_get_error_string(auStack_808);
      rcutils_get_error_string(local_408);
      sVar17 = strlen((char *)local_408);
      fwrite(auStack_808,1,sVar17,_stderr);
      fwrite("\n",1,1,_stderr);
      rcutils_reset_error();
    }
LAB_00205d68:
    rclcpp::Node::get_logger();
    uVar10 = 0;
    if (local_830 != (undefined8 *)0x0) {
      uVar10 = *local_830;
    }
    cVar5 = rcutils_logging_logger_is_enabled_for(uVar10,0x14);
    if (local_828 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_828);
    }
    if (cVar5 != '\0') {
      rclcpp::Node::get_logger();
      uVar10 = 0;
      if (local_830 != (undefined8 *)0x0) {
        uVar10 = *local_830;
      }
      rcutils_log(&go_home_step()::__rcutils_logging_location,0x14,uVar10,
                  "Go home completed: teleop requires a fresh disarm/re-arm sequence");
      if (local_828 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_828);
      }
    }
  }
  else {
    std::vector<double,std::allocator<double>>::operator=
              ((vector<double,std::allocator<double>> *)(this + 0x2e90),(vector *)&local_820);
LAB_00205c1c:
    if (dVar23 < 1.0) goto LAB_00205c28;
    uVar15 = 0x335000;
    if ((g_rcutils_logging_initialized == '\0') &&
       (iVar6 = rcutils_logging_initialize(), iVar6 != 0)) {
      fwrite(&DAT_002b2550,1,0x9e,_stderr);
      rcutils_get_error_string(auStack_808);
      rcutils_get_error_string(local_408);
      sVar17 = strlen((char *)local_408);
      fwrite(auStack_808,1,sVar17,_stderr);
      fwrite("\n",1,1,_stderr);
      rcutils_reset_error();
    }
    rclcpp::Node::get_logger();
    uVar10 = 0;
    if (local_830 != (undefined8 *)0x0) {
      uVar10 = *local_830;
    }
    cVar5 = rcutils_logging_logger_is_enabled_for(uVar10,0x14);
    if (local_828 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_828);
    }
    if (cVar5 != '\0') {
      rclcpp::Node::get_logger();
      uVar10 = 0;
      if (local_830 != (undefined8 *)0x0) {
        uVar10 = *local_830;
      }
      uVar11 = rclcpp::ServiceBase::get_service_name();
      uVar18 = *(undefined8 *)(this + 0x3040);
      QVar4 = this[0x2ec4];
      if (QVar4 == (QPControllerNode)0x0) {
        pcVar14 = "unknown";
      }
      else {
        std::__cxx11::to_string((__cxx11 *)(ulong)*(uint *)(this + 0x2ec0),(int)this + 0x2ec0);
        pcVar14 = (char *)local_408[0];
      }
      rcutils_log(dVar21,&go_home_step()::__rcutils_logging_location,0x14,uVar10,
                  "[control_trace] event=go_home_trajectory_completed service=%s %s elapsed_s=%.6f joint_source_native=%s qp_source_native=%d"
                  ,uVar11,uVar18,pcVar14,*(undefined4 *)(this + 0x2d00));
      if ((QVar4 != (QPControllerNode)0x0) && (local_408[0] != local_3f8)) {
        operator_delete(local_408[0],local_3f8[0] + 1);
      }
      if (local_828 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_828);
      }
    }
    unaff_x28 = this + 0x2000;
    *(undefined2 *)(this + 0x3020) = 0x100;
    if (this[0x2bc0] != (QPControllerNode)0x0) {
      pvVar9 = *(void **)(this + 0x2ba8);
      this[0x2bc0] = (QPControllerNode)0x0;
      if (pvVar9 != (void *)0x0) {
        operator_delete(pvVar9,*(long *)(this + 0x2bb8) - (long)pvVar9);
      }
    }
    if (this[0x2ee8] != (QPControllerNode)0x0) {
      this[0x2ee8] = (QPControllerNode)0x0;
    }
    this[0x2dd5] = (QPControllerNode)0x0;
    if ((this[0x268f] != (QPControllerNode)0x0) &&
       ((this[0x2ecc] == (QPControllerNode)0x0 ||
        (*(int *)(this + 0x2ec8) == *(int *)(this + 0x2d14))))) {
      this[0x2dd6] = (QPControllerNode)0x0;
      *(undefined2 *)(this + 0x2dda) = 1;
      cVar5 = g_rcutils_logging_initialized;
      this[0x2ddd] = (QPControllerNode)0x0;
      if (cVar5 == '\0') goto LAB_00206214;
      goto LAB_00205d68;
    }
  }
  iVar6 = pthread_mutex_lock(__mutex);
  if (iVar6 != 0) {
                    /* WARNING: Subroutine does not return */
    std::__throw_system_error(iVar6);
  }
  marvin_qp_controller::QpControllerCore::anchor_tasks_to_configuration
            (*(QpControllerCore **)(this + 0x690),false);
  pthread_mutex_unlock(__mutex);
  iVar6 = *(int *)(this + 0x2dbc);
  *(undefined2 *)(unaff_x28 + 0xdd0) = 0x100;
  uVar1 = *(int *)(this + 0x2db8) + iVar6 + 5;
  uVar2 = *(int *)(this + 0x2db8) + iVar6 + 0xc;
  if ((int)uVar2 < (int)uVar1) {
    uVar2 = uVar1;
  }
  if ((int)uVar2 < (int)((long)pvStack_818 - (long)local_820 >> 3)) {
    if ((**(char **)(uVar15 + 4000) == '\0') && (iVar6 = rcutils_logging_initialize(), iVar6 != 0))
    {
      fwrite(&DAT_002b2758,1,0x9e,_stderr);
      rcutils_get_error_string(auStack_808);
      rcutils_get_error_string(local_408);
      sVar17 = strlen((char *)local_408);
      fwrite(auStack_808,1,sVar17,_stderr);
      fwrite("\n",1,1,_stderr);
      rcutils_reset_error();
    }
    rclcpp::Node::get_logger();
    uVar10 = 0;
    if (local_830 != (undefined8 *)0x0) {
      uVar10 = *local_830;
    }
    cVar5 = rcutils_logging_logger_is_enabled_for(uVar10,0x14);
    if (local_828 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_828);
    }
    if (cVar5 == '\0') goto LAB_00205c28;
    rclcpp::Node::get_logger();
    uVar10 = 0;
    if (local_830 != (undefined8 *)0x0) {
      uVar10 = *local_830;
    }
    lVar7 = (-(ulong)(uVar1 >> 0x1f) & 0xfffffff800000000 | (ulong)uVar1 << 3) + 0x38;
    rcutils_log(*(undefined8 *)((long)local_820 + (long)(int)uVar1 * 8),
                *(undefined8 *)((long)local_820 + lVar7),
                *(undefined8 *)(*(long *)(lVar16 + 0x2088) + (long)(int)uVar1 * 8),
                *(undefined8 *)(*(long *)(lVar16 + 0x2088) + lVar7),
                &go_home_step()::__rcutils_logging_location,0x14,uVar10,&DAT_002b27f8);
  }
  else {
    if ((**(char **)(uVar15 + 4000) == '\0') && (iVar6 = rcutils_logging_initialize(), iVar6 != 0))
    {
      fwrite(&DAT_002b2848,1,0x9e,_stderr);
      rcutils_get_error_string(auStack_808);
      rcutils_get_error_string(local_408);
      sVar17 = strlen((char *)local_408);
      fwrite(auStack_808,1,sVar17,_stderr);
      fwrite("\n",1,1,_stderr);
      rcutils_reset_error();
    }
    rclcpp::Node::get_logger();
    uVar10 = 0;
    if (local_830 != (undefined8 *)0x0) {
      uVar10 = *local_830;
    }
    cVar5 = rcutils_logging_logger_is_enabled_for(uVar10,0x14);
    if (local_828 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_828);
    }
    if (cVar5 == '\0') goto LAB_00205c28;
    rclcpp::Node::get_logger();
    uVar10 = 0;
    if (local_830 != (undefined8 *)0x0) {
      uVar10 = *local_830;
    }
    rcutils_log(&go_home_step()::__rcutils_logging_location,0x14,uVar10,
                "control/go_home: completed, QP output enabled, waiting for IK stream");
  }
  if (local_828 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_828);
  }
LAB_00205c28:
  if (local_820 != (void *)0x0) {
    operator_delete(local_820,(long)local_810 - (long)local_820);
  }
  if (local_8 - ___stack_chk_guard == 0) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
}

