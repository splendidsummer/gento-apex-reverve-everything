// JointCmdMuxNode::maybe_publish_initial_output

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* JointCmdMuxNode::maybe_publish_initial_output() */

void __thiscall JointCmdMuxNode::maybe_publish_initial_output(JointCmdMuxNode *this)

{
  JointCmdMuxNode *pJVar1;
  JointCmdMuxNode JVar2;
  long *plVar3;
  char cVar4;
  int iVar5;
  long lVar6;
  undefined8 uVar7;
  size_t sVar8;
  undefined8 *local_a58;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_a50;
  long *local_a48;
  undefined8 uStack_a40;
  long lStack_a38;
  undefined8 uStack_a30;
  undefined8 local_a28;
  undefined8 uStack_a20;
  undefined8 uStack_a18;
  undefined8 uStack_a10;
  undefined8 local_a08;
  undefined8 uStack_a00;
  undefined8 uStack_9f8;
  undefined8 uStack_9f0;
  undefined8 local_9e8;
  undefined8 uStack_9e0;
  undefined8 uStack_9d8;
  undefined8 uStack_9d0;
  undefined8 local_9c8;
  undefined8 uStack_9c0;
  undefined8 uStack_9b8;
  undefined8 uStack_9b0;
  undefined8 local_9a8;
  undefined8 uStack_9a0;
  undefined8 local_998;
  undefined1 local_990;
  long *local_988;
  undefined8 uStack_980;
  long lStack_978;
  undefined8 uStack_970;
  undefined8 local_968;
  undefined8 uStack_960;
  undefined8 uStack_958;
  undefined8 uStack_950;
  undefined8 local_948;
  undefined8 uStack_940;
  undefined8 uStack_938;
  undefined8 uStack_930;
  undefined8 local_928;
  undefined8 uStack_920;
  undefined8 uStack_918;
  undefined8 uStack_910;
  undefined8 local_908;
  undefined8 uStack_900;
  undefined8 uStack_8f8;
  undefined8 uStack_8f0;
  undefined8 local_8e8;
  undefined8 uStack_8e0;
  undefined8 local_8d8;
  undefined1 local_8d0;
  long *local_8c8;
  long *plStack_8c0;
  long *plStack_8b8;
  long *plStack_8b0;
  long *local_8a8;
  long *plStack_8a0;
  long *plStack_898;
  long *plStack_890;
  long *local_888;
  long *plStack_880;
  long *plStack_878;
  long *plStack_870;
  long *local_868;
  long *plStack_860;
  long *plStack_858;
  long *plStack_850;
  long *local_848;
  long *plStack_840;
  long *plStack_838;
  long *plStack_830;
  long *local_828;
  long *plStack_820;
  long *plStack_818;
  long *local_810;
  undefined1 auStack_808 [1024];
  long *local_408;
  undefined8 uStack_400;
  long local_3f8;
  undefined8 uStack_3f0;
  undefined8 local_3e8;
  undefined8 uStack_3e0;
  undefined8 local_3d8;
  undefined8 local_3d0;
  undefined8 uStack_3c8;
  undefined8 uStack_3c0;
  undefined8 uStack_3b8;
  undefined8 local_3b0;
  undefined8 uStack_3a8;
  undefined8 local_3a0;
  undefined8 local_398;
  undefined8 uStack_390;
  undefined8 local_388;
  undefined8 uStack_380;
  undefined8 local_378;
  undefined8 uStack_370;
  undefined8 local_368;
  undefined8 uStack_360;
  undefined8 local_358;
  long local_8;
  
  local_8 = ___stack_chk_guard;
  if (this[0x860] != (JointCmdMuxNode)0x0) {
    if (this[0x888] != (JointCmdMuxNode)0x0) {
      lVar6 = std::chrono::_V2::steady_clock::now();
      if (((((this[0x8c8] != (JointCmdMuxNode)0x0) && (this[0x8f0] != (JointCmdMuxNode)0x0)) &&
           ((double)(lVar6 - *(long *)(this + 0x8c0)) / 1000000000.0 <= *(double *)(this + 0x8e0)))
          && ((double)(lVar6 - *(long *)(this + 0x8e8)) / 1000000000.0 <= *(double *)(this + 0x8e0))
          ) || (this[0x888] == (JointCmdMuxNode)0x0)) {
        JVar2 = this[0x889];
      }
      else {
        this[0x889] = (JointCmdMuxNode)0x0;
        set_motion_ready(SUB81(this,0));
        JVar2 = this[0x889];
      }
      if (JVar2 == (JointCmdMuxNode)0x0) goto LAB_001a2b60;
    }
    if (this[0x88a] == (JointCmdMuxNode)0x0) {
      if (*(int *)(this + 0x918) < 0) {
        this[0x913] = (JointCmdMuxNode)0x0;
      }
      else {
        lVar6 = *(long *)(this + 0x920) + (long)*(int *)(this + 0x918) * 0x178;
        if (((*(char *)(lVar6 + 0x60) != '\0') && (*(char *)(lVar6 + 200) != '\0')) &&
           ((*(char *)(lVar6 + 0x128) != '\0' && (*(char *)(lVar6 + 0x170) != '\0')))) {
          uStack_a40 = *(undefined8 *)(lVar6 + 0x30);
          local_a48 = *(long **)(lVar6 + 0x28);
          uStack_a30 = *(undefined8 *)(lVar6 + 0x40);
          lStack_a38 = *(long *)(lVar6 + 0x38);
          uStack_9d0 = *(undefined8 *)(lVar6 + 0x100);
          uStack_9d8 = *(undefined8 *)(lVar6 + 0xf8);
          uStack_9c0 = *(undefined8 *)(lVar6 + 0x110);
          local_9c8 = *(undefined8 *)(lVar6 + 0x108);
          uStack_400 = uStack_a40;
          local_408 = local_a48;
          uStack_3f0 = uStack_a30;
          local_3f8 = lStack_a38;
          uStack_a20 = *(undefined8 *)(lVar6 + 0x50);
          local_a28 = *(undefined8 *)(lVar6 + 0x48);
          local_9a8 = *(undefined8 *)(lVar6 + 0x158);
          uStack_9a0 = *(undefined8 *)(lVar6 + 0x160);
          uStack_3e0 = uStack_a20;
          local_3e8 = local_a28;
          uStack_a18 = *(undefined8 *)(lVar6 + 0x58);
          local_3d8 = uStack_a18;
          local_a08 = *(undefined8 *)(lVar6 + 0x98);
          uStack_a10 = *(undefined8 *)(lVar6 + 0x90);
          uStack_9f8 = *(undefined8 *)(lVar6 + 0xa8);
          uStack_a00 = *(undefined8 *)(lVar6 + 0xa0);
          uStack_3c8 = local_a08;
          local_3d0 = uStack_a10;
          uStack_3b8 = uStack_9f8;
          uStack_3c0 = uStack_a00;
          local_9e8 = *(undefined8 *)(lVar6 + 0xb8);
          uStack_9f0 = *(undefined8 *)(lVar6 + 0xb0);
          uStack_3a8 = local_9e8;
          local_3b0 = uStack_9f0;
          uStack_9e0 = *(undefined8 *)(lVar6 + 0xc0);
          uStack_390 = uStack_9d0;
          local_398 = uStack_9d8;
          uStack_380 = uStack_9c0;
          local_388 = local_9c8;
          uStack_9b0 = *(undefined8 *)(lVar6 + 0x120);
          uStack_9b8 = *(undefined8 *)(lVar6 + 0x118);
          local_368 = local_9a8;
          uStack_360 = uStack_9a0;
          local_998 = *(undefined8 *)(lVar6 + 0x168);
          local_358 = local_998;
          uStack_370 = uStack_9b0;
          local_378 = uStack_9b8;
          local_3a0 = uStack_9e0;
          local_990 = 1;
          JVar2 = this[0x910];
          if (((JVar2 == (JointCmdMuxNode)0x0) || (this[0x912] == (JointCmdMuxNode)0x0)) ||
             (this[0xb68] != (JointCmdMuxNode)0x0)) {
            this[0x913] = (JointCmdMuxNode)0x0;
            if ((((this[0x998] == (JointCmdMuxNode)0x0) || (this[0xa00] == (JointCmdMuxNode)0x0)) ||
                (this[0xa60] == (JointCmdMuxNode)0x0)) || (this[0xaa8] == (JointCmdMuxNode)0x0)) {
              local_8d0 = 0;
            }
            else {
              local_3d8 = *(undefined8 *)(this + 0x990);
              uStack_3c8 = *(undefined8 *)(this + 0x9d0);
              local_3d0 = *(undefined8 *)(this + 0x9c8);
              uStack_3b8 = *(undefined8 *)(this + 0x9e0);
              uStack_3c0 = *(undefined8 *)(this + 0x9d8);
              uStack_3e0 = *(undefined8 *)(this + 0x988);
              local_3e8 = *(undefined8 *)(this + 0x980);
              uStack_400 = *(undefined8 *)(this + 0x968);
              local_408 = *(long **)(this + 0x960);
              uStack_3f0 = *(undefined8 *)(this + 0x978);
              local_3f8 = *(long *)(this + 0x970);
              uStack_980 = *(undefined8 *)(this + 0x968);
              local_988 = *(long **)(this + 0x960);
              uStack_970 = *(undefined8 *)(this + 0x978);
              lStack_978 = *(long *)(this + 0x970);
              uStack_390 = *(undefined8 *)(this + 0xa38);
              local_398 = *(undefined8 *)(this + 0xa30);
              uStack_380 = *(undefined8 *)(this + 0xa48);
              local_388 = *(undefined8 *)(this + 0xa40);
              uStack_360 = *(undefined8 *)(this + 0xa98);
              local_368 = *(undefined8 *)(this + 0xa90);
              local_358 = *(undefined8 *)(this + 0xaa0);
              uStack_3a8 = *(undefined8 *)(this + 0x9f0);
              local_3b0 = *(undefined8 *)(this + 0x9e8);
              uStack_370 = *(undefined8 *)(this + 0xa58);
              local_378 = *(undefined8 *)(this + 0xa50);
              local_3a0 = *(undefined8 *)(this + 0x9f8);
              uStack_960 = *(undefined8 *)(this + 0x988);
              local_968 = *(undefined8 *)(this + 0x980);
              uStack_950 = *(undefined8 *)(this + 0x9c8);
              uStack_958 = *(undefined8 *)(this + 0x990);
              local_8d8 = *(undefined8 *)(this + 0xaa0);
              local_8d0 = 1;
              uStack_940 = *(undefined8 *)(this + 0x9d8);
              local_948 = *(undefined8 *)(this + 0x9d0);
              uStack_930 = *(undefined8 *)(this + 0x9e8);
              uStack_938 = *(undefined8 *)(this + 0x9e0);
              uStack_920 = *(undefined8 *)(this + 0x9f8);
              local_928 = *(undefined8 *)(this + 0x9f0);
              uStack_910 = *(undefined8 *)(this + 0xa38);
              uStack_918 = *(undefined8 *)(this + 0xa30);
              uStack_900 = *(undefined8 *)(this + 0xa48);
              local_908 = *(undefined8 *)(this + 0xa40);
              uStack_8f0 = *(undefined8 *)(this + 0xa58);
              uStack_8f8 = *(undefined8 *)(this + 0xa50);
              uStack_8e0 = *(undefined8 *)(this + 0xa98);
              local_8e8 = *(undefined8 *)(this + 0xa90);
            }
            pJVar1 = (JointCmdMuxNode *)&local_988;
            if (this[0xb68] != (JointCmdMuxNode)0x0) {
              pJVar1 = this + 0xab0;
            }
            plStack_820 = *(long **)(pJVar1 + 0xa8);
            local_828 = *(long **)(pJVar1 + 0xa0);
            local_810 = *(long **)(pJVar1 + 0xb8);
            plVar3 = local_810;
            plStack_818 = *(long **)(pJVar1 + 0xb0);
            local_810._0_1_ = (char)*(long **)(pJVar1 + 0xb8);
            plStack_8c0 = *(long **)(pJVar1 + 8);
            local_8c8 = *(long **)pJVar1;
            plStack_8b0 = *(long **)(pJVar1 + 0x18);
            plStack_8b8 = *(long **)(pJVar1 + 0x10);
            plStack_8a0 = *(long **)(pJVar1 + 0x28);
            local_8a8 = *(long **)(pJVar1 + 0x20);
            plStack_890 = *(long **)(pJVar1 + 0x38);
            plStack_898 = *(long **)(pJVar1 + 0x30);
            plStack_880 = *(long **)(pJVar1 + 0x48);
            local_888 = *(long **)(pJVar1 + 0x40);
            plStack_870 = *(long **)(pJVar1 + 0x58);
            plStack_878 = *(long **)(pJVar1 + 0x50);
            plStack_860 = *(long **)(pJVar1 + 0x68);
            local_868 = *(long **)(pJVar1 + 0x60);
            plStack_850 = *(long **)(pJVar1 + 0x78);
            plStack_858 = *(long **)(pJVar1 + 0x70);
            plStack_840 = *(long **)(pJVar1 + 0x88);
            local_848 = *(long **)(pJVar1 + 0x80);
            plStack_830 = *(long **)(pJVar1 + 0x98);
            plStack_838 = *(long **)(pJVar1 + 0x90);
            local_810 = plVar3;
            if ((char)local_810 == '\0') {
              if ((g_rcutils_logging_initialized == '\0') &&
                 (iVar5 = rcutils_logging_initialize(), iVar5 != 0)) {
                fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_qp_controller/src/joint_cmd_mux_node.cpp:639] error initializing logging: "
                       ,1,0x95,_stderr);
                rcutils_get_error_string(auStack_808);
                rcutils_get_error_string((string *)&local_408);
                sVar8 = strlen((char *)&local_408);
                fwrite(auStack_808,1,sVar8,_stderr);
                fwrite(&DAT_001c0788,1,1,_stderr);
                rcutils_reset_error();
              }
              rclcpp::Node::get_logger();
              uVar7 = 0;
              if (local_a58 != (undefined8 *)0x0) {
                uVar7 = *local_a58;
              }
              cVar4 = rcutils_logging_logger_is_enabled_for(uVar7,0x1e);
              if (local_a50 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
                std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_a50);
              }
              if (cVar4 != '\0') {
                rclcpp::Node::get_logger();
                uVar7 = 0;
                if (local_a58 != (undefined8 *)0x0) {
                  uVar7 = *local_a58;
                }
                rcutils_log(&maybe_publish_initial_output()::__rcutils_logging_location,0x1e,uVar7,
                            "No joint feedback or previous command available for initial blend; seeding mux output from active source"
                           );
                if (local_a50 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
                  std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_a50);
                }
              }
            }
            else if (((JVar2 != (JointCmdMuxNode)0x0) || (this[0x888] != (JointCmdMuxNode)0x0)) &&
                    (0.0 < *(double *)(this + 0x8f8))) {
              std::__cxx11::string::string<std::allocator<char>>
                        ((string *)&local_408,"initial output",(allocator *)(ulong)(byte)JVar2);
              start_transition(this,(CommandSnapshot *)&local_8c8,(CommandSnapshot *)&local_a48,
                               (string *)&local_408);
              if (local_408 != &local_3f8) {
                operator_delete(local_408,local_3f8 + 1);
              }
              goto LAB_001a2b60;
            }
            publish_snapshot(this,(CommandSnapshot *)&local_a48);
          }
          else if (this[0x917] == (JointCmdMuxNode)0x0) {
            if ((g_rcutils_logging_initialized == '\0') &&
               (iVar5 = rcutils_logging_initialize(), iVar5 != 0)) {
              fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_qp_controller/src/joint_cmd_mux_node.cpp:617] error initializing logging: "
                     ,1,0x95,_stderr);
              rcutils_get_error_string(auStack_808);
              rcutils_get_error_string((string *)&local_408);
              sVar8 = strlen((char *)&local_408);
              fwrite(auStack_808,1,sVar8,_stderr);
              fwrite(&DAT_001c0788,1,1,_stderr);
              rcutils_reset_error();
            }
            rclcpp::Node::get_logger();
            uVar7 = 0;
            if (local_a58 != (undefined8 *)0x0) {
              uVar7 = *local_a58;
            }
            cVar4 = rcutils_logging_logger_is_enabled_for(uVar7,0x1e);
            if (local_a50 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
              std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_a50);
            }
            if (cVar4 != '\0') {
              rclcpp::Node::get_logger();
              uVar7 = 0;
              if (local_a58 != (undefined8 *)0x0) {
                uVar7 = *local_a58;
              }
              rcutils_log(&maybe_publish_initial_output()::__rcutils_logging_location,0x1e,uVar7,
                          "Waiting for %s before initial joint command mux blend",
                          *(undefined8 *)(this + 0x470));
              if (local_a50 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
                std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_a50);
              }
            }
            this[0x917] = (JointCmdMuxNode)0x1;
          }
        }
      }
    }
  }
LAB_001a2b60:
  if (local_8 - ___stack_chk_guard == 0) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
}

