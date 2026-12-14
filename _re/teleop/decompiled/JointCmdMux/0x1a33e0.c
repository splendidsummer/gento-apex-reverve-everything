// JointCmdMuxNode::transition_timer_callback

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* JointCmdMuxNode::transition_timer_callback() */

void __thiscall JointCmdMuxNode::transition_timer_callback(JointCmdMuxNode *this)

{
  JointCmdMuxNode JVar1;
  char cVar2;
  int iVar3;
  long lVar4;
  undefined8 uVar5;
  size_t __n;
  double dVar6;
  double dVar7;
  undefined8 *local_820;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_818;
  undefined1 auStack_810 [1024];
  double local_410;
  double dStack_408;
  double local_400;
  double dStack_3f8;
  double local_3f0;
  double dStack_3e8;
  double local_3e0;
  double local_3d8;
  double dStack_3d0;
  double local_3c8;
  double dStack_3c0;
  double local_3b8;
  double dStack_3b0;
  double local_3a8;
  double local_3a0;
  double dStack_398;
  double local_390;
  double dStack_388;
  double local_380;
  double dStack_378;
  double local_370;
  double dStack_368;
  double local_360;
  long local_8;
  
  local_8 = ___stack_chk_guard;
  if (this[0x860] != (JointCmdMuxNode)0x0) {
    if (this[0x888] != (JointCmdMuxNode)0x0) {
      lVar4 = std::chrono::_V2::steady_clock::now();
      if (((((this[0x8c8] != (JointCmdMuxNode)0x0) && (this[0x8f0] != (JointCmdMuxNode)0x0)) &&
           ((double)(lVar4 - *(long *)(this + 0x8c0)) / 1000000000.0 <= *(double *)(this + 0x8e0)))
          && ((double)(lVar4 - *(long *)(this + 0x8e8)) / 1000000000.0 <= *(double *)(this + 0x8e0))
          ) || (this[0x888] == (JointCmdMuxNode)0x0)) {
        JVar1 = this[0x889];
      }
      else {
        this[0x889] = (JointCmdMuxNode)0x0;
        set_motion_ready(SUB81(this,0));
        JVar1 = this[0x889];
      }
      if (JVar1 == (JointCmdMuxNode)0x0) goto LAB_001a35b8;
    }
    if ((this[0x88a] == (JointCmdMuxNode)0x0) && (this[0x915] != (JointCmdMuxNode)0x0)) {
      lVar4 = std::chrono::_V2::steady_clock::now();
      if ((*(double *)(this + 0x8f8) <= 0.0) ||
         (dVar7 = ((double)(lVar4 - *(long *)(this + 0xce0)) / 1000000000.0) /
                  *(double *)(this + 0x8f8), 1.0 < dVar7)) {
        dVar6 = 1.0;
        dVar7 = dVar6;
      }
      else if (0.0 < dVar7) {
        dVar6 = dVar7 * dVar7 * (3.0 - dVar7 * 2.0);
      }
      else {
        dVar6 = 0.0;
        dVar7 = 0.0;
      }
      local_3e0 = *(double *)(this + 0xba0) +
                  (*(double *)(this + 0xc58) - *(double *)(this + 0xba0)) * dVar6;
      local_3a8 = *(double *)(this + 0xbd8) +
                  dVar6 * (*(double *)(this + 0xc90) - *(double *)(this + 0xbd8));
      local_410 = *(double *)(this + 0xb70) +
                  (*(double *)(this + 0xc28) - *(double *)(this + 0xb70)) * dVar6;
      dStack_408 = *(double *)(this + 0xb78) +
                   (*(double *)(this + 0xc30) - *(double *)(this + 0xb78)) * dVar6;
      local_400 = *(double *)(this + 0xb80) +
                  (*(double *)(this + 0xc38) - *(double *)(this + 0xb80)) * dVar6;
      dStack_3f8 = *(double *)(this + 0xb88) +
                   (*(double *)(this + 0xc40) - *(double *)(this + 0xb88)) * dVar6;
      local_3f0 = *(double *)(this + 0xb90) +
                  (*(double *)(this + 0xc48) - *(double *)(this + 0xb90)) * dVar6;
      dStack_3e8 = *(double *)(this + 0xb98) +
                   (*(double *)(this + 0xc50) - *(double *)(this + 0xb98)) * dVar6;
      local_3b8 = *(double *)(this + 0xbc8) +
                  (*(double *)(this + 0xc80) - *(double *)(this + 0xbc8)) * dVar6;
      dStack_3b0 = *(double *)(this + 0xbd0) +
                   (*(double *)(this + 0xc88) - *(double *)(this + 0xbd0)) * dVar6;
      local_3d8 = *(double *)(this + 0xba8) +
                  (*(double *)(this + 0xc60) - *(double *)(this + 0xba8)) * dVar6;
      dStack_3d0 = *(double *)(this + 0xbb0) +
                   (*(double *)(this + 0xc68) - *(double *)(this + 0xbb0)) * dVar6;
      local_3c8 = *(double *)(this + 3000) +
                  (*(double *)(this + 0xc70) - *(double *)(this + 3000)) * dVar6;
      dStack_3c0 = *(double *)(this + 0xbc0) +
                   (*(double *)(this + 0xc78) - *(double *)(this + 0xbc0)) * dVar6;
      local_3a0 = *(double *)(this + 0xbe0) +
                  (*(double *)(this + 0xc98) - *(double *)(this + 0xbe0)) * dVar6;
      dStack_398 = *(double *)(this + 0xbe8) +
                   (*(double *)(this + 0xca0) - *(double *)(this + 0xbe8)) * dVar6;
      local_390 = *(double *)(this + 0xbf0) +
                  (*(double *)(this + 0xca8) - *(double *)(this + 0xbf0)) * dVar6;
      dStack_388 = *(double *)(this + 0xbf8) +
                   (*(double *)(this + 0xcb0) - *(double *)(this + 0xbf8)) * dVar6;
      local_380 = *(double *)(this + 0xc00) +
                  (*(double *)(this + 0xcb8) - *(double *)(this + 0xc00)) * dVar6;
      dStack_378 = *(double *)(this + 0xc08) +
                   (*(double *)(this + 0xcc0) - *(double *)(this + 0xc08)) * dVar6;
      local_360 = *(double *)(this + 0xc20) +
                  (*(double *)(this + 0xcd8) - *(double *)(this + 0xc20)) * dVar6;
      local_370 = *(double *)(this + 0xc10) +
                  (*(double *)(this + 0xcc8) - *(double *)(this + 0xc10)) * dVar6;
      dStack_368 = *(double *)(this + 0xc18) +
                   (*(double *)(this + 0xcd0) - *(double *)(this + 0xc18)) * dVar6;
      publish_snapshot(this,(CommandSnapshot *)&local_410);
      if (1.0 <= dVar7) {
        this[0x915] = (JointCmdMuxNode)0x0;
        publish_snapshot(this,(CommandSnapshot *)(this + 0xc28));
        if ((g_rcutils_logging_initialized == '\0') &&
           (iVar3 = rcutils_logging_initialize(), iVar3 != 0)) {
          fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_qp_controller/src/joint_cmd_mux_node.cpp:762] error initializing logging: "
                 ,1,0x95,_stderr);
          rcutils_get_error_string(auStack_810);
          rcutils_get_error_string((CommandSnapshot *)&local_410);
          __n = strlen((char *)&local_410);
          fwrite(auStack_810,1,__n,_stderr);
          fwrite(&DAT_001c0788,1,1,_stderr);
          rcutils_reset_error();
        }
        rclcpp::Node::get_logger();
        uVar5 = 0;
        if (local_820 != (undefined8 *)0x0) {
          uVar5 = *local_820;
        }
        cVar2 = rcutils_logging_logger_is_enabled_for(uVar5,0x14);
        if (local_818 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
          std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_818);
        }
        if (cVar2 != '\0') {
          rclcpp::Node::get_logger();
          uVar5 = 0;
          if (local_820 != (undefined8 *)0x0) {
            uVar5 = *local_820;
          }
          rcutils_log(&transition_timer_callback()::__rcutils_logging_location,0x14,uVar5,
                      "Finished joint command mux blend (%s)",*(undefined8 *)(this + 0xce8));
          if (local_818 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
            std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_818);
          }
        }
      }
    }
  }
LAB_001a35b8:
  if (local_8 - ___stack_chk_guard == 0) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
}

