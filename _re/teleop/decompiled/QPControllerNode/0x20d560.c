// QPControllerNode::ik_step

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* QPControllerNode::ik_step() */

QPControllerNode * QPControllerNode::ik_step(void)

{
  pthread_mutex_t *__mutex;
  bool bVar1;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Var2;
  long lVar3;
  QPControllerNode QVar4;
  char cVar5;
  int iVar6;
  uint uVar7;
  QPControllerNode *in_x0;
  long lVar8;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Var9;
  QPControllerNode *pQVar10;
  undefined8 uVar11;
  size_t sVar12;
  undefined8 *puVar13;
  ulong uVar14;
  allocator *in_x2;
  ulong *puVar15;
  ulong uVar16;
  allocator *paVar17;
  double dVar18;
  allocator *paVar19;
  undefined8 uVar20;
  void *local_880 [2];
  long local_870;
  void *local_868;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_860;
  long local_858;
  shared_ptr local_850;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_848;
  undefined8 uStack_840;
  long local_838;
  undefined8 *local_830;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_828;
  undefined8 uStack_820;
  long local_818;
  allocator *local_810;
  long *local_808 [2];
  long local_7f8 [2];
  allocator *local_7e8;
  allocator *paStack_7e0;
  undefined8 local_7d8;
  allocator *local_410;
  allocator *local_408;
  long local_400;
  allocator local_3f8;
  undefined7 uStack_3f7;
  undefined7 local_3e8;
  undefined1 uStack_3e1;
  undefined2 uStack_3e0;
  undefined1 uStack_3de;
  undefined5 uStack_3dd;
  undefined8 local_3d8;
  undefined1 *local_3d0;
  undefined8 local_3c8;
  undefined1 local_3c0 [16];
  undefined8 local_3b0;
  undefined8 uStack_3a8;
  undefined8 uStack_3a0;
  undefined8 uStack_398;
  undefined8 local_390;
  undefined8 uStack_388;
  undefined8 uStack_380;
  undefined8 uStack_378;
  undefined8 local_370;
  undefined8 uStack_368;
  undefined8 local_360;
  undefined8 uStack_358;
  long local_8;
  
  paVar17 = (allocator *)0x0;
  local_8 = ___stack_chk_guard;
  lVar8 = std::chrono::_V2::steady_clock::now();
  dVar18 = *(double *)(in_x0 + 0x2c98);
  if (0.0 < dVar18) {
    paVar17 = (allocator *)(ulong)(byte)in_x0[0x30a0];
    if (in_x0[0x30a0] == (QPControllerNode)0x0) {
      in_x2 = (allocator *)0x1;
      paVar17 = (allocator *)0x1;
      *(long *)(in_x0 + 0x3098) = (long)((1.0 / dVar18) * 1000000000.0) + lVar8;
      in_x0[0x30a0] = (QPControllerNode)0x1;
    }
    else if (lVar8 < *(long *)(in_x0 + 0x3098)) {
      paVar17 = (allocator *)0x0;
    }
    else {
      *(long *)(in_x0 + 0x3098) = (long)((1.0 / dVar18) * 1000000000.0) + lVar8;
    }
  }
  if (*(int *)(in_x0 + 0x2dc0) == 1) {
    if (in_x0[0x2ec4] == (QPControllerNode)0x0) {
      if (in_x0[0x2bea] == (QPControllerNode)0x0) goto LAB_0020d6b8;
      goto LAB_0020d5f8;
    }
    if (*(int *)(in_x0 + 0x2d00) != *(int *)(in_x0 + 0x2ec0)) goto LAB_0020d5f8;
LAB_0020d6b8:
    cVar5 = robot_feedback_fresh(in_x0);
    if (cVar5 == '\0') goto LAB_0020d5f8;
    in_x0[0x2a5a] = (QPControllerNode)0x1;
    if (in_x0[0x2a59] != (QPControllerNode)0x0) {
      std::mutex::lock((mutex *)&((pthread_mutex_t *)(in_x0 + 0x380))->__data);
      std::__cxx11::string::string<std::allocator<char>>
                ((string *)&local_410,"IK source takeover",in_x2);
      cVar5 = sync_configuration_from_latest_robot_feedback(in_x0,(string *)&local_410,true);
      in_x2 = local_410;
      if (local_410 != (allocator *)&local_400) {
        operator_delete(local_410,local_400 + 1);
      }
      if (cVar5 != '\0') {
        std::optional<std::vector<double,std::allocator<double>>>::operator=
                  ((optional<std::vector<double,std::allocator<double>>> *)(in_x0 + 0x2ba8),
                   (vector *)(in_x0 + 0x2e30));
        in_x0[0x2a59] = (QPControllerNode)0x0;
        pthread_mutex_unlock((pthread_mutex_t *)(in_x0 + 0x380));
        goto LAB_0020d6dc;
      }
LAB_0020d9e0:
      pQVar10 = in_x0 + 0x380;
      lVar8 = local_8 - ___stack_chk_guard;
      if (lVar8 != 0) goto LAB_0020d7fc;
      goto LAB_0020d688;
    }
LAB_0020d6dc:
    puVar13 = *(undefined8 **)(in_x0 + 0x2eb0);
    if (puVar13 != (undefined8 *)0x0) {
      local_828 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(in_x0 + 0x2eb8);
      *(undefined8 *)(in_x0 + 0x2eb0) = 0;
      *(undefined8 *)(in_x0 + 0x2eb8) = 0;
      local_830 = puVar13;
      std::mutex::lock((mutex *)&((pthread_mutex_t *)(in_x0 + 0x380))->__data);
      in_x2 = paVar17;
      apply_ik_request_locked(in_x0,(shared_ptr *)&local_830,SUB81(paVar17,0));
      pthread_mutex_unlock((pthread_mutex_t *)(in_x0 + 0x380));
      if (local_828 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_828);
      }
    }
    if (in_x0[0x2ec4] != (QPControllerNode)0x0) {
      if (*(int *)(in_x0 + 0x2d00) == *(int *)(in_x0 + 0x2ec0)) goto LAB_0020d748;
LAB_0020d88c:
      std::mutex::lock((mutex *)(in_x0 + 0x380));
      if (in_x0[0x3020] != (QPControllerNode)0x0) {
        cancel_go_home_locked(in_x0,"control authority or robot feedback unavailable");
      }
      goto LAB_0020d660;
    }
    if (in_x0[0x2bea] != (QPControllerNode)0x0) goto LAB_0020d88c;
LAB_0020d748:
    cVar5 = robot_feedback_fresh(in_x0);
    if (cVar5 == '\0') goto LAB_0020d88c;
    if (in_x0[0x2dd4] != (QPControllerNode)0x0) {
      std::mutex::lock((mutex *)&((pthread_mutex_t *)(in_x0 + 0x380))->__data);
      std::__cxx11::string::string<std::allocator<char>>
                ((string *)&local_410,"QP authority restored",in_x2);
      cVar5 = sync_configuration_from_latest_robot_feedback(in_x0,(string *)&local_410,false);
      in_x2 = local_410;
      if (local_410 != (allocator *)&local_400) {
        operator_delete(local_410,local_400 + 1);
      }
      if (cVar5 == '\0') goto LAB_0020d9e0;
      in_x0[0x2dd4] = (QPControllerNode)0x0;
      pthread_mutex_unlock((pthread_mutex_t *)(in_x0 + 0x380));
    }
    if (*(int *)(in_x0 + 0x2dc0) == 1) {
      if (in_x0[0x2dd1] == (QPControllerNode)0x0) {
        std::mutex::lock((mutex *)&((pthread_mutex_t *)(in_x0 + 0x380))->__data);
        std::__cxx11::string::string<std::allocator<char>>
                  ((string *)&local_410,"robot feedback before IK output",in_x2);
        in_x2 = (allocator *)0x0;
        cVar5 = sync_configuration_from_latest_robot_feedback(in_x0,(string *)&local_410,false);
        if (local_410 != (allocator *)&local_400) {
          operator_delete(local_410,local_400 + 1);
        }
        if (cVar5 == '\0') {
          if (in_x0[0x2dd8] == (QPControllerNode)0x0) {
            if ((g_rcutils_logging_initialized == '\0') &&
               (iVar6 = rcutils_logging_initialize(), iVar6 != 0)) {
              fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_qp_controller/src/qp_controller_ros2_wrapper.cpp:2699] error initializing logging: "
                     ,1,0x9e,_stderr);
              rcutils_get_error_string(&local_810);
              rcutils_get_error_string((string *)&local_410);
              sVar12 = strlen((char *)&local_410);
              fwrite(&local_810,1,sVar12,_stderr);
              fwrite("\n",1,1,_stderr);
              rcutils_reset_error();
            }
            rclcpp::Node::get_logger();
            uVar11 = 0;
            if (local_830 != (undefined8 *)0x0) {
              uVar11 = *local_830;
            }
            cVar5 = rcutils_logging_logger_is_enabled_for(uVar11,0x1e);
            if (local_828 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
              std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_828);
            }
            if (cVar5 != '\0') {
              rclcpp::Node::get_logger();
              uVar11 = 0;
              if (local_830 != (undefined8 *)0x0) {
                uVar11 = *local_830;
              }
              rcutils_log(&ik_step()::__rcutils_logging_location,0x1e,uVar11,&LAB_002b3ab0);
              if (local_828 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
                std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_828);
              }
            }
            in_x0[0x2dd8] = (QPControllerNode)0x1;
          }
          goto LAB_0020d9e0;
        }
        pthread_mutex_unlock((pthread_mutex_t *)(in_x0 + 0x380));
      }
      if (in_x0[0x3020] != (QPControllerNode)0x0) {
        pQVar10 = (QPControllerNode *)&__stack_chk_guard;
        lVar8 = local_8 - ___stack_chk_guard;
        if (lVar8 == 0) {
          pQVar10 = (QPControllerNode *)go_home_step(in_x0);
          return pQVar10;
        }
        goto LAB_0020d7fc;
      }
      if (in_x0[0x2a70] == (QPControllerNode)0x0) {
        if (in_x0[0x3021] == (QPControllerNode)0x0) {
          if ((g_rcutils_logging_initialized == '\0') &&
             (iVar6 = rcutils_logging_initialize(), iVar6 != 0)) {
            fwrite(&DAT_002b3b20,1,0x9e,_stderr);
            rcutils_get_error_string(&local_810);
            rcutils_get_error_string(&local_410);
            sVar12 = strlen((char *)&local_410);
            fwrite(&local_810,1,sVar12,_stderr);
            fwrite("\n",1,1,_stderr);
            rcutils_reset_error();
          }
          rclcpp::Node::get_logger();
          uVar11 = 0;
          if (local_830 != (undefined8 *)0x0) {
            uVar11 = *local_830;
          }
          cVar5 = rcutils_logging_logger_is_enabled_for(uVar11,0x14);
          if (local_828 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
            std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_828);
          }
          if ((cVar5 != '\0') && (ik_step()::__rcutils_logging_once == 0)) {
            ik_step()::__rcutils_logging_once = 1;
            rclcpp::Node::get_logger();
            uVar11 = 0;
            if (local_830 != (undefined8 *)0x0) {
              uVar11 = *local_830;
            }
            rcutils_log(&ik_step()::__rcutils_logging_location,0x14,uVar11,
                        "Waiting for control/go_home before starting QP output");
            if (local_828 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
              std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_828);
            }
          }
        }
        else {
          cVar5 = ik_request_stream_active(in_x0);
          if (cVar5 != '\0') {
            local_850 = (shared_ptr)0x0;
            local_848 = (void *)0x0;
            uStack_840 = 0;
            local_838 = 0;
            iVar6 = (int)paVar17;
            if (iVar6 == 0) {
LAB_0020de18:
              QVar4 = (QPControllerNode)0x0;
            }
            else {
              QVar4 = in_x0[0x25e3];
              if (QVar4 != (QPControllerNode)0x0) {
                if ((*(long *)(in_x0 + 0x3148) == 0) || (*(long *)(in_x0 + 0x3158) == 0))
                goto LAB_0020de18;
                lVar8 = rclcpp::PublisherBase::get_subscription_count();
                if (lVar8 == 0) {
                  lVar8 = rclcpp::PublisherBase::get_subscription_count();
                  QVar4 = (QPControllerNode)(lVar8 != 0);
                }
              }
            }
            __mutex = (pthread_mutex_t *)(in_x0 + 0x380);
            std::mutex::lock((mutex *)&__mutex->__data);
            update_motion_unlock_transition(in_x0);
            update_teleop_engagement_limits_locked(in_x0);
            update_base_closure_weight_transition_locked(in_x0);
            refresh_base_closure_targets_locked(in_x0,SUB81(paVar17,0));
            marvin_qp_controller::QpControllerCore::step();
            lVar3 = local_818;
            uStack_840 = uStack_820;
            p_Var2 = local_828;
            lVar8 = local_838;
            p_Var9 = local_848;
            local_828 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
            uStack_820 = 0;
            local_850 = local_830._0_1_;
            local_818 = 0;
            local_838 = lVar3;
            local_848 = p_Var2;
            if (p_Var9 != (void *)0x0) {
              operator_delete(p_Var9,lVar8 - (long)p_Var9);
              if (local_828 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
                operator_delete(local_828,local_818 - (long)local_828);
              }
            }
            if (local_850 == (shared_ptr)0x0) {
              rclcpp::Node::get_clock();
              if (p_Stack_860 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
                std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_860);
              }
              if ((g_rcutils_logging_initialized == '\0') &&
                 (iVar6 = rcutils_logging_initialize(), iVar6 != 0)) {
                fwrite(&DAT_002b3bf8,1,0x9e,_stderr);
                rcutils_get_error_string(&local_810);
                rcutils_get_error_string(&local_410);
                sVar12 = strlen((char *)&local_410);
                fwrite(&local_810,1,sVar12,_stderr);
                fwrite("\n",1,1,_stderr);
                rcutils_reset_error();
              }
              rclcpp::Node::get_logger();
              uVar11 = 0;
              if (local_830 != (undefined8 *)0x0) {
                uVar11 = *local_830;
              }
              cVar5 = rcutils_logging_logger_is_enabled_for(uVar11,0x1e);
              if (local_828 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
                std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_828);
              }
              if (cVar5 != '\0') {
                rclcpp::Clock::now();
                lVar8 = rclcpp::Time::nanoseconds();
                rclcpp::Time::~Time(&local_830);
                if (ik_step()::__rcutils_logging_last_logged + ik_step()::__rcutils_logging_duration
                    <= lVar8) {
                  ik_step()::__rcutils_logging_last_logged = lVar8;
                  rclcpp::Node::get_logger();
                  uVar11 = 0;
                  if (local_830 != (undefined8 *)0x0) {
                    uVar11 = *local_830;
                  }
                  rcutils_log(&ik_step()::__rcutils_logging_location,0x1e,uVar11,
                              "%s core step failed",*(undefined8 *)(in_x0 + 0x590));
                  if (local_828 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
                    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_828);
                  }
                }
              }
              pthread_mutex_unlock(__mutex);
            }
            else {
              if (QVar4 == (QPControllerNode)0x0) {
                if (iVar6 == 0) {
                  pthread_mutex_unlock(__mutex);
                }
                else {
                  uVar11 = 0;
                  bVar1 = false;
                  uVar20 = 0;
                  paVar17 = (allocator *)0x0;
                  paVar19 = (allocator *)0x0;
LAB_0020daf0:
                  rclcpp::Node::now();
                  publish_base_pose(in_x0,(Time *)&local_830);
                  publish_upper_body_ik_result(in_x0,(Time *)&local_830);
                  rclcpp::Time::~Time(&local_830);
                  pthread_mutex_unlock(__mutex);
                  if (QVar4 != (QPControllerNode)0x0) goto LAB_0020db28;
                }
              }
              else {
                marvin_qp_controller::QpControllerCore::last_zmp();
                paVar17 = local_408;
                paVar19 = local_410;
                if (local_3f8 == (allocator)0x0) {
                  paVar17 = (allocator *)0x0;
                  paVar19 = (allocator *)0x0;
                }
                bVar1 = local_3f8 != (allocator)0x0;
                uVar20 = **(undefined8 **)(*(long *)(in_x0 + 0x690) + 0x1158);
                uVar11 = (*(undefined8 **)(*(long *)(in_x0 + 0x690) + 0x1158))[1];
                if (iVar6 != 0) goto LAB_0020daf0;
                pthread_mutex_unlock(__mutex);
LAB_0020db28:
                if (bVar1) {
                  std_msgs::msg::Header_<std::allocator<void>>::Header_((PointStamped_ *)&local_810)
                  ;
                  local_7e8 = (allocator *)0x0;
                  paStack_7e0 = (allocator *)0x0;
                  local_7d8 = 0;
                  rclcpp::Node::now();
                  local_810 = (allocator *)rclcpp::Time::operator_cast_to_Time_(&local_830);
                  rclcpp::Time::~Time(&local_830);
                  std::__cxx11::string::assign((string *)local_808,"world");
                  local_7d8 = 0;
                  local_7e8 = paVar19;
                  paStack_7e0 = paVar17;
                  rclcpp::
                  Publisher<geometry_msgs::msg::PointStamped_<std::allocator<void>>,std::allocator<void>>
                  ::publish<geometry_msgs::msg::PointStamped_<std::allocator<void>>>
                            (*(Publisher<geometry_msgs::msg::PointStamped_<std::allocator<void>>,std::allocator<void>>
                               **)(in_x0 + 0x3148),(PointStamped_ *)&local_810);
                  std_msgs::msg::Header_<std::allocator<void>>::Header_((PointStamped_ *)&local_410)
                  ;
                  local_410 = local_810;
                  local_3e8 = 0;
                  uStack_3e1 = 0;
                  uStack_3e0 = 0;
                  uStack_3de = 0;
                  uStack_3dd = 0;
                  local_3d8 = 0;
                  std::__cxx11::string::_M_assign((string *)&local_408);
                  local_3e8 = (undefined7)uVar20;
                  uStack_3e1 = (undefined1)((ulong)uVar20 >> 0x38);
                  uStack_3e0 = (undefined2)uVar11;
                  uStack_3de = (undefined1)((ulong)uVar11 >> 0x10);
                  uStack_3dd = (undefined5)((ulong)uVar11 >> 0x18);
                  local_3d8 = 0;
                  rclcpp::
                  Publisher<geometry_msgs::msg::PointStamped_<std::allocator<void>>,std::allocator<void>>
                  ::publish<geometry_msgs::msg::PointStamped_<std::allocator<void>>>
                            (*(Publisher<geometry_msgs::msg::PointStamped_<std::allocator<void>>,std::allocator<void>>
                               **)(in_x0 + 0x3158),(PointStamped_ *)&local_410);
                  if (local_408 != &local_3f8) {
                    operator_delete(local_408,CONCAT71(uStack_3f7,local_3f8) + 1);
                  }
                  if (local_808[0] != local_7f8) {
                    operator_delete(local_808[0],local_7f8[0] + 1);
                  }
                }
              }
              if (*(int *)(in_x0 + 0x2dc0) == 1) {
                smoothed_joint_cmd_positions((vector *)in_x0);
                ramped_joint_cmd_positions((vector *)in_x0);
                ramp_new_teleop_groups(in_x0,(vector *)&local_868,(vector *)local_880);
                if ((in_x0[0x2ecc] == (QPControllerNode)0x0) ||
                   (*(int *)(in_x0 + 0x2ec8) == *(int *)(in_x0 + 0x2d14))) {
                  for (uVar14 = 0; uVar14 != (long)p_Stack_860 - (long)local_868 >> 3;
                      uVar14 = uVar14 + 1) {
                    uVar16 = uVar14 & 0x3f;
                    if (-1 < (long)-uVar14) {
                      uVar16 = -(-uVar14 & 0x3f);
                    }
                    puVar15 = (ulong *)(*(long *)(in_x0 + 0x2b60) + ((long)uVar14 / 0x40) * 8);
                    if ((long)uVar16 < 0) {
                      uVar16 = uVar16 + 0x40;
                      puVar15 = puVar15 + -1;
                    }
                    if ((1L << (uVar16 & 0x3f) & *puVar15) != 0) {
                      *(undefined8 *)((long)local_868 + uVar14 * 8) =
                           *(undefined8 *)(*(long *)(in_x0 + 0x2b88) + uVar14 * 8);
                    }
                  }
                }
                local_408 = &local_3f8;
                local_410 = (allocator *)0x0;
                local_400 = 0;
                local_3f8 = (allocator)0x0;
                std::__cxx11::string::_M_replace((ulong)&local_408,0,(char *)0x0,0x2cc428);
                local_3d0 = local_3c0;
                local_3d8 = 0;
                local_3c8 = 0;
                local_3c0[0] = 0;
                std::__cxx11::string::_M_replace((ulong)&local_3d0,0,(char *)0x0,0x2cc428);
                local_3e8 = 0;
                uStack_3e1 = 0;
                uStack_3e0 = 0;
                uStack_3a8 = 0;
                local_3b0 = 0;
                uStack_398 = 0;
                uStack_3a0 = 0;
                uStack_388 = 0;
                local_390 = 0;
                uStack_378 = 0;
                uStack_380 = 0;
                uStack_368 = 0;
                local_370 = 0;
                uStack_358 = 0;
                local_360 = 0;
                uStack_3de = 0;
                rclcpp::Node::now();
                local_410 = (allocator *)rclcpp::Time::operator_cast_to_Time_(&local_830);
                rclcpp::Time::~Time(&local_830);
                local_3e8 = 0x1010101010101;
                uStack_3e1 = 1;
                uStack_3e0 = 0x101;
                uStack_3de = 1;
                std::vector<double,std::allocator<double>>::operator=
                          ((vector<double,std::allocator<double>> *)&uStack_398,(vector *)&local_868
                          );
                if (in_x0[0x25e1] != (QPControllerNode)0x0) {
                  rclcpp::
                  Publisher<marvin_msgs::msg::IKResult_<std::allocator<void>>,std::allocator<void>>
                  ::publish<marvin_msgs::msg::IKResult_<std::allocator<void>>>
                            (*(Publisher<marvin_msgs::msg::IKResult_<std::allocator<void>>,std::allocator<void>>
                               **)(in_x0 + 0x30f8),(IKResult_ *)&local_410);
                }
                if (in_x0[0x25e2] != (QPControllerNode)0x0) {
                  publish_joint_commands(in_x0,(vector *)&local_868);
                }
                marvin_msgs::msg::IKResult_<std::allocator<void>>::~IKResult_
                          ((IKResult_<std::allocator<void>> *)&local_410);
                if (local_868 != (void *)0x0) {
                  operator_delete(local_868,local_858 - (long)local_868);
                }
                if (local_880[0] != (void *)0x0) {
                  operator_delete(local_880[0],local_870 - (long)local_880[0]);
                }
              }
            }
            if (local_848 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
              operator_delete(local_848,local_838 - (long)local_848);
            }
          }
        }
      }
      else {
        if (in_x0[0x2bc0] == (QPControllerNode)0x0) {
          std::mutex::lock((mutex *)&((pthread_mutex_t *)(in_x0 + 0x380))->__data);
          std::__cxx11::string::string<std::allocator<char>>
                    ((string *)&local_410,"teleop takeover hold",in_x2);
          sync_configuration_from_latest_robot_feedback(in_x0,(string *)&local_410,true);
          if (local_410 != (allocator *)&local_400) {
            operator_delete(local_410,local_400 + 1);
          }
          std::optional<std::vector<double,std::allocator<double>>>::operator=
                    ((optional<std::vector<double,std::allocator<double>>> *)(in_x0 + 0x2ba8),
                     (vector *)(in_x0 + 0x2e30));
          pthread_mutex_unlock((pthread_mutex_t *)(in_x0 + 0x380));
        }
        if (in_x0[0x25e2] != (QPControllerNode)0x0) {
          pQVar10 = (QPControllerNode *)&__stack_chk_guard;
          lVar8 = local_8 - ___stack_chk_guard;
          if (lVar8 == 0) {
            pQVar10 = (QPControllerNode *)publish_joint_commands(in_x0,(vector *)(in_x0 + 0x2ba8));
            return pQVar10;
          }
          goto LAB_0020d7fc;
        }
      }
LAB_0020db50:
      pQVar10 = (QPControllerNode *)&__stack_chk_guard;
      lVar8 = local_8 - ___stack_chk_guard;
      if (lVar8 == 0) {
        return pQVar10;
      }
      goto LAB_0020d7fc;
    }
    if (((in_x0[0x268d] == (QPControllerNode)0x0) || (in_x0[0x2e48] == (QPControllerNode)0x0)) ||
       ((in_x0[0x2dd0] == (QPControllerNode)0x0 && (in_x0[0x2dd1] != (QPControllerNode)0x0))))
    goto LAB_0020db50;
    std::mutex::lock((mutex *)(in_x0 + 0x380));
    std::__cxx11::string::string<std::allocator<char>>
              ((string *)&local_410,"robot feedback while not movable",in_x2);
    sync_configuration_from_latest_robot_feedback(in_x0,(string *)&local_410,false);
    if (local_410 != (allocator *)&local_400) {
      operator_delete(local_410,local_400 + 1);
    }
    lVar8 = local_8 - ___stack_chk_guard;
  }
  else {
LAB_0020d5f8:
    iVar6 = pthread_mutex_lock((pthread_mutex_t *)(in_x0 + 0x380));
    if (iVar6 != 0) {
                    /* WARNING: Subroutine does not return */
      std::__throw_system_error(iVar6);
    }
    if (((in_x0[0x2a5a] != (QPControllerNode)0x0) && (in_x0[0x2ecc] != (QPControllerNode)0x0)) &&
       (*(int *)(in_x0 + 0x2d14) == *(int *)(in_x0 + 0x2ec8))) {
      begin_teleop_takeover_locked(in_x0);
    }
    in_x0[0x2a5a] = (QPControllerNode)0x0;
    if (in_x0[0x3020] != (QPControllerNode)0x0) {
      cancel_go_home_locked(in_x0,"control authority or robot feedback unavailable");
    }
    p_Var9 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(in_x0 + 0x2eb8);
    *(undefined8 *)(in_x0 + 0x2eb0) = 0;
    *(undefined8 *)(in_x0 + 0x2eb8) = 0;
    if (p_Var9 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var9);
    }
LAB_0020d660:
    *(undefined2 *)(in_x0 + 0x2dd0) = 1;
    lVar8 = local_8 - ___stack_chk_guard;
  }
  pQVar10 = in_x0 + 0x380;
  if (lVar8 == 0) {
LAB_0020d688:
    uVar7 = pthread_mutex_unlock((pthread_mutex_t *)(in_x0 + 0x380));
    return (QPControllerNode *)(ulong)uVar7;
  }
LAB_0020d7fc:
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(pQVar10,0,lVar8);
}

