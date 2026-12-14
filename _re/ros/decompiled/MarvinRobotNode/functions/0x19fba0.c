// rea decompile_all
// name: MarvinRobotNode::set_mode_callback
// address: 0x19fba0
// body: available
// range: 0x19fba0-0x1a0853 inclusive
// non_contiguous: false
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Ghidra Listing reports a terminal call at 0x1a0850 to 0x120ec0 <EXTERNAL>::__stack_chk_fail (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an analyzable body return null; other decompiler failures remain explicit.
// pseudocode: provider-specific; not original source


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* MarvinRobotNode::set_mode_callback(std::shared_ptr<marvin_msgs::srv::Int_Request_<std::allocator<void>
   > >, std::shared_ptr<marvin_msgs::srv::Int_Response_<std::allocator<void> > >) */

void __thiscall
MarvinRobotNode::set_mode_callback(MarvinRobotNode *this,undefined8 *param_2,long *param_3)

{
  MarvinRobotNode *pMVar1;
  char cVar2;
  int iVar3;
  undefined8 uVar4;
  ostream *poVar5;
  size_t sVar6;
  long *plVar7;
  undefined8 *puVar8;
  uint uVar9;
  ulong uVar10;
  int local_9dc;
  undefined8 *local_9d8;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_9d0;
  int local_9c8;
  int local_9c4;
  int local_9c0;
  int local_9bc;
  int local_9b8;
  int local_9b0;
  int local_9ac;
  int local_9a8;
  int local_9a4;
  int local_9a0;
  int local_998;
  int local_994;
  int local_990;
  int local_98c;
  int local_988;
  ostringstream aoStack_980 [376];
  undefined1 auStack_808 [1024];
  long *local_408 [2];
  long local_3f8 [126];
  long local_8;
  
  puVar8 = (undefined8 *)*param_3;
  pMVar1 = this + 0xc50;
  local_8 = ___stack_chk_guard;
  *(undefined1 *)(puVar8 + 1) = 0;
  *puVar8 = 0xffffffffffffffff;
  puVar8[3] = 0;
  *(undefined1 *)puVar8[2] = 0;
  *pMVar1 = (MarvinRobotNode)0x0;
  if (this[3000] != (MarvinRobotNode)0x0) {
    this[3000] = (MarvinRobotNode)0x0;
    if ((g_rcutils_logging_initialized == '\0') &&
       (iVar3 = rcutils_logging_initialize(), iVar3 != 0)) {
      fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_ros2_control/src/marvin_robot_node.cpp:921] error initializing logging: "
             ,1,0x93,_stderr);
      rcutils_get_error_string(auStack_808);
      rcutils_get_error_string(local_408);
      sVar6 = strlen((char *)local_408);
      fwrite(auStack_808,1,sVar6,_stderr);
      fwrite("\n",1,1,_stderr);
      rcutils_reset_error();
    }
    rclcpp::Node::get_logger();
    uVar4 = 0;
    if (local_9d8 != (undefined8 *)0x0) {
      uVar4 = *local_9d8;
    }
    cVar2 = rcutils_logging_logger_is_enabled_for(uVar4,0x14);
    if (local_9d0 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_9d0);
    }
    if (cVar2 != '\0') {
      rclcpp::Node::get_logger();
      uVar4 = 0;
      if (local_9d8 != (undefined8 *)0x0) {
        uVar4 = *local_9d8;
      }
      rcutils_log(&set_mode_callback(std::shared_ptr<marvin_msgs::srv::Int_Request_<std::allocator<void>>>,std::shared_ptr<marvin_msgs::srv::Int_Response_<std::allocator<void>>>)
                   ::__rcutils_logging_location,0x14,uVar4,
                  "Tool communication channel closed for mode change.");
      if (local_9d0 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_9d0);
      }
    }
  }
  cVar2 = MarvinRobot::is_connected(*(MarvinRobot **)(this + 0x428));
  if (cVar2 == '\0') {
    puVar8 = (undefined8 *)*param_3;
    *(undefined1 *)(puVar8 + 1) = 0;
    cVar2 = g_rcutils_logging_initialized;
    *puVar8 = 0xffffffffffffffe5;
    if ((cVar2 == '\0') && (iVar3 = rcutils_logging_initialize(), iVar3 != 0)) {
      fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_ros2_control/src/marvin_robot_node.cpp:1007] error initializing logging: "
             ,1,0x94,_stderr);
      rcutils_get_error_string(auStack_808);
      rcutils_get_error_string(local_408);
      sVar6 = strlen((char *)local_408);
      fwrite(auStack_808,1,sVar6,_stderr);
      fwrite("\n",1,1,_stderr);
      rcutils_reset_error();
    }
    rclcpp::Node::get_logger();
    uVar4 = 0;
    if (local_9d8 != (undefined8 *)0x0) {
      uVar4 = *local_9d8;
    }
    cVar2 = rcutils_logging_logger_is_enabled_for(uVar4,0x1e);
    if (local_9d0 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_9d0);
    }
    if (cVar2 != '\0') {
      rclcpp::Node::get_logger();
      uVar4 = 0;
      if (local_9d8 != (undefined8 *)0x0) {
        uVar4 = *local_9d8;
      }
      rcutils_log(&set_mode_callback(std::shared_ptr<marvin_msgs::srv::Int_Request_<std::allocator<void>>>,std::shared_ptr<marvin_msgs::srv::Int_Response_<std::allocator<void>>>)
                   ::__rcutils_logging_location,0x1e,uVar4,"Robot not connected. Cannot set mode.");
LAB_0019fdc4:
      if (local_9d0 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_9d0);
      }
    }
  }
  else if (this[0x788] == (MarvinRobotNode)0x0) {
    puVar8 = (undefined8 *)*param_3;
    *(undefined1 *)(puVar8 + 1) = 0;
    *puVar8 = 0xfffffffffffffffa;
    std::__cxx11::string::assign((string *)(puVar8 + 2),"Robot not ready. Cannot set mode.");
    if ((g_rcutils_logging_initialized == '\0') &&
       (iVar3 = rcutils_logging_initialize(), iVar3 != 0)) {
      fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_ros2_control/src/marvin_robot_node.cpp:930] error initializing logging: "
             ,1,0x93,_stderr);
      rcutils_get_error_string(auStack_808);
      rcutils_get_error_string(local_408);
      sVar6 = strlen((char *)local_408);
      fwrite(auStack_808,1,sVar6,_stderr);
      fwrite("\n",1,1,_stderr);
      rcutils_reset_error();
    }
    rclcpp::Node::get_logger();
    uVar4 = 0;
    if (local_9d8 != (undefined8 *)0x0) {
      uVar4 = *local_9d8;
    }
    cVar2 = rcutils_logging_logger_is_enabled_for(uVar4,0x1e);
    if (local_9d0 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_9d0);
    }
    if (cVar2 != '\0') {
      rclcpp::Node::get_logger();
      uVar4 = 0;
      if (local_9d8 != (undefined8 *)0x0) {
        uVar4 = *local_9d8;
      }
      rcutils_log(&set_mode_callback(std::shared_ptr<marvin_msgs::srv::Int_Request_<std::allocator<void>>>,std::shared_ptr<marvin_msgs::srv::Int_Response_<std::allocator<void>>>)
                   ::__rcutils_logging_location,0x1e,uVar4,"Robot not ready. Cannot set mode.");
      goto LAB_0019fdc4;
    }
  }
  else {
    uVar10 = *(ulong *)*param_2;
    uVar9 = (uint)uVar10;
    if (uVar9 < 2 || uVar9 == 3) {
      local_9dc = -1;
      if (uVar9 == 0) {
LAB_0019fc90:
        cVar2 = MarvinRobot::SetMode(*(MarvinRobot **)(this + 0x428),uVar9,&local_9dc);
        if (cVar2 == '\0') {
          *(undefined1 *)(*param_3 + 8) = 0;
          ReadRobotState(this);
          MarvinRobot::GetState(*(MarvinRobot **)(this + 0x428),&local_9c8,&local_9b0,&local_998);
          plVar7 = (long *)*param_3;
          iVar3 = local_994;
          if (local_998 != 0) {
            iVar3 = local_998;
          }
          *plVar7 = (long)iVar3;
          if ((long)iVar3 == 0) {
            *plVar7 = (long)local_9dc;
          }
          std::__cxx11::ostringstream::ostringstream(aoStack_980);
          std::__ostream_insert<char,std::char_traits<char>>
                    ((ostream *)aoStack_980,"Failed to set mode to ",0x16);
          poVar5 = (ostream *)std::ostream::operator<<((ostream *)aoStack_980,uVar9);
          std::__ostream_insert<char,std::char_traits<char>>(poVar5,"; current=[",0xb);
          poVar5 = (ostream *)std::ostream::operator<<(poVar5,local_9c8);
          std::__ostream_insert<char,std::char_traits<char>>(poVar5,",",1);
          poVar5 = (ostream *)std::ostream::operator<<(poVar5,local_9c4);
          std::__ostream_insert<char,std::char_traits<char>>(poVar5,",",1);
          poVar5 = (ostream *)std::ostream::operator<<(poVar5,local_9c0);
          std::__ostream_insert<char,std::char_traits<char>>(poVar5,",",1);
          poVar5 = (ostream *)std::ostream::operator<<(poVar5,local_9bc);
          std::__ostream_insert<char,std::char_traits<char>>(poVar5,",",1);
          poVar5 = (ostream *)std::ostream::operator<<(poVar5,local_9b8);
          std::__ostream_insert<char,std::char_traits<char>>(poVar5,"]",1);
          std::__ostream_insert<char,std::char_traits<char>>(poVar5,", commanded=[",0xd);
          poVar5 = (ostream *)std::ostream::operator<<(poVar5,local_9b0);
          std::__ostream_insert<char,std::char_traits<char>>(poVar5,",",1);
          poVar5 = (ostream *)std::ostream::operator<<(poVar5,local_9ac);
          std::__ostream_insert<char,std::char_traits<char>>(poVar5,",",1);
          poVar5 = (ostream *)std::ostream::operator<<(poVar5,local_9a8);
          std::__ostream_insert<char,std::char_traits<char>>(poVar5,",",1);
          poVar5 = (ostream *)std::ostream::operator<<(poVar5,local_9a4);
          std::__ostream_insert<char,std::char_traits<char>>(poVar5,",",1);
          poVar5 = (ostream *)std::ostream::operator<<(poVar5,local_9a0);
          std::__ostream_insert<char,std::char_traits<char>>(poVar5,"]",1);
          std::__ostream_insert<char,std::char_traits<char>>(poVar5,", errors=[",10);
          poVar5 = (ostream *)std::ostream::operator<<(poVar5,local_998);
          std::__ostream_insert<char,std::char_traits<char>>(poVar5,",",1);
          poVar5 = (ostream *)std::ostream::operator<<(poVar5,local_994);
          std::__ostream_insert<char,std::char_traits<char>>(poVar5,",",1);
          poVar5 = (ostream *)std::ostream::operator<<(poVar5,local_990);
          std::__ostream_insert<char,std::char_traits<char>>(poVar5,",",1);
          poVar5 = (ostream *)std::ostream::operator<<(poVar5,local_98c);
          std::__ostream_insert<char,std::char_traits<char>>(poVar5,",",1);
          poVar5 = (ostream *)std::ostream::operator<<(poVar5,local_988);
          std::__ostream_insert<char,std::char_traits<char>>(poVar5,"]",1);
          std::__cxx11::stringbuf::str();
          std::__cxx11::string::operator=((string *)(*param_3 + 0x10),(string *)local_408);
          if (local_408[0] != local_3f8) {
            operator_delete(local_408[0],local_3f8[0] + 1);
          }
          if ((g_rcutils_logging_initialized == '\0') &&
             (iVar3 = rcutils_logging_initialize(), iVar3 != 0)) {
            fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_ros2_control/src/marvin_robot_node.cpp:999] error initializing logging: "
                   ,1,0x93,_stderr);
            rcutils_get_error_string(auStack_808);
            rcutils_get_error_string((string *)local_408);
            sVar6 = strlen((char *)local_408);
            fwrite(auStack_808,1,sVar6,_stderr);
            fwrite("\n",1,1,_stderr);
            rcutils_reset_error();
          }
          rclcpp::Node::get_logger();
          uVar4 = 0;
          if (local_9d8 != (undefined8 *)0x0) {
            uVar4 = *local_9d8;
          }
          cVar2 = rcutils_logging_logger_is_enabled_for(uVar4,0x28);
          if (local_9d0 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
            std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_9d0);
          }
          if (cVar2 != '\0') {
            rclcpp::Node::get_logger();
            uVar4 = 0;
            if (local_9d8 != (undefined8 *)0x0) {
              uVar4 = *local_9d8;
            }
            rcutils_log(&set_mode_callback(std::shared_ptr<marvin_msgs::srv::Int_Request_<std::allocator<void>>>,std::shared_ptr<marvin_msgs::srv::Int_Response_<std::allocator<void>>>)
                         ::__rcutils_logging_location,0x28,uVar4,&DAT_001af6c8,
                        *(undefined8 *)(*param_3 + 0x10));
            if (local_9d0 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
              std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_9d0);
            }
          }
          *pMVar1 = (MarvinRobotNode)0x1;
          std::__cxx11::ostringstream::~ostringstream(aoStack_980);
          goto LAB_0019fdd8;
        }
        *(undefined1 *)(*param_3 + 8) = 1;
        if ((g_rcutils_logging_initialized == '\0') &&
           (iVar3 = rcutils_logging_initialize(), iVar3 != 0)) {
          fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_ros2_control/src/marvin_robot_node.cpp:971] error initializing logging: "
                 ,1,0x93,_stderr);
          rcutils_get_error_string(auStack_808);
          rcutils_get_error_string(local_408);
          sVar6 = strlen((char *)local_408);
          fwrite(auStack_808,1,sVar6,_stderr);
          fwrite("\n",1,1,_stderr);
          rcutils_reset_error();
        }
        rclcpp::Node::get_logger();
        uVar4 = 0;
        if (local_9d8 != (undefined8 *)0x0) {
          uVar4 = *local_9d8;
        }
        cVar2 = rcutils_logging_logger_is_enabled_for(uVar4,0x14);
        if (local_9d0 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
          std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_9d0);
        }
        if (cVar2 != '\0') {
          rclcpp::Node::get_logger();
          uVar4 = 0;
          if (local_9d8 != (undefined8 *)0x0) {
            uVar4 = *local_9d8;
          }
          rcutils_log(&set_mode_callback(std::shared_ptr<marvin_msgs::srv::Int_Request_<std::allocator<void>>>,std::shared_ptr<marvin_msgs::srv::Int_Response_<std::allocator<void>>>)
                       ::__rcutils_logging_location,0x14,uVar4,"Mode set to %d successfully.",
                      uVar10 & 0xffffffff);
          goto LAB_0019fdc4;
        }
      }
      else {
        cVar2 = sync_command_targets_to_feedback(this);
        if (cVar2 == '\0') {
          puVar8 = (undefined8 *)*param_3;
          this[0x788] = (MarvinRobotNode)0x0;
          *(undefined1 *)(puVar8 + 1) = 0;
          *puVar8 = 0xfffffffffffffffa;
          std::__cxx11::string::assign
                    ((string *)(puVar8 + 2),"Robot feedback unavailable. Cannot switch mode safely."
                    );
          if ((g_rcutils_logging_initialized == '\0') &&
             (iVar3 = rcutils_logging_initialize(), iVar3 != 0)) {
            fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_ros2_control/src/marvin_robot_node.cpp:952] error initializing logging: "
                   ,1,0x93,_stderr);
            rcutils_get_error_string(auStack_808);
            rcutils_get_error_string(local_408);
            sVar6 = strlen((char *)local_408);
            fwrite(auStack_808,1,sVar6,_stderr);
            fwrite("\n",1,1,_stderr);
            rcutils_reset_error();
          }
          rclcpp::Node::get_logger();
          uVar4 = 0;
          if (local_9d8 != (undefined8 *)0x0) {
            uVar4 = *local_9d8;
          }
          cVar2 = rcutils_logging_logger_is_enabled_for(uVar4,0x1e);
          if (local_9d0 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
            std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_9d0);
          }
          if (cVar2 != '\0') {
            rclcpp::Node::get_logger();
            uVar4 = 0;
            if (local_9d8 != (undefined8 *)0x0) {
              uVar4 = *local_9d8;
            }
            rcutils_log(&set_mode_callback(std::shared_ptr<marvin_msgs::srv::Int_Request_<std::allocator<void>>>,std::shared_ptr<marvin_msgs::srv::Int_Response_<std::allocator<void>>>)
                         ::__rcutils_logging_location,0x1e,uVar4,&DAT_001af6c8,
                        *(undefined8 *)(*param_3 + 0x10));
            goto LAB_0019fdc4;
          }
        }
        else {
          cVar2 = MarvinRobot::PosCmd(*(MarvinRobot **)(this + 0x428),(array *)(this + 0x688),
                                      (array *)(this + 0x6c0),(array *)(this + 0x6f8),
                                      (vector *)(this + 0x710),(vector *)(this + 0x728));
          if (cVar2 != '\0') goto LAB_0019fc90;
          puVar8 = (undefined8 *)*param_3;
          this[0x788] = (MarvinRobotNode)0x0;
          *(undefined1 *)(puVar8 + 1) = 0;
          *puVar8 = 0xffffffffffffffff;
          std::__cxx11::string::assign
                    ((string *)(puVar8 + 2),"Failed to seed the current pose before switching mode."
                    );
          if ((g_rcutils_logging_initialized == '\0') &&
             (iVar3 = rcutils_logging_initialize(), iVar3 != 0)) {
            fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_ros2_control/src/marvin_robot_node.cpp:964] error initializing logging: "
                   ,1,0x93,_stderr);
            rcutils_get_error_string(auStack_808);
            rcutils_get_error_string(local_408);
            sVar6 = strlen((char *)local_408);
            fwrite(auStack_808,1,sVar6,_stderr);
            fwrite("\n",1,1,_stderr);
            rcutils_reset_error();
          }
          rclcpp::Node::get_logger();
          uVar4 = 0;
          if (local_9d8 != (undefined8 *)0x0) {
            uVar4 = *local_9d8;
          }
          cVar2 = rcutils_logging_logger_is_enabled_for(uVar4,0x1e);
          if (local_9d0 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
            std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_9d0);
          }
          if (cVar2 != '\0') {
            rclcpp::Node::get_logger();
            uVar4 = 0;
            if (local_9d8 != (undefined8 *)0x0) {
              uVar4 = *local_9d8;
            }
            rcutils_log(&set_mode_callback(std::shared_ptr<marvin_msgs::srv::Int_Request_<std::allocator<void>>>,std::shared_ptr<marvin_msgs::srv::Int_Response_<std::allocator<void>>>)
                         ::__rcutils_logging_location,0x1e,uVar4,&DAT_001af6c8,
                        *(undefined8 *)(*param_3 + 0x10));
            goto LAB_0019fdc4;
          }
        }
      }
    }
    else {
      puVar8 = (undefined8 *)*param_3;
      *(undefined1 *)(puVar8 + 1) = 0;
      *puVar8 = 0xfffffffffffffffb;
      std::__cxx11::string::assign
                ((string *)(puVar8 + 2),
                 "Invalid mode requested. Valid modes are 0, 1, or 3. 2 is not used");
      if ((g_rcutils_logging_initialized == '\0') &&
         (iVar3 = rcutils_logging_initialize(), iVar3 != 0)) {
        fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_ros2_control/src/marvin_robot_node.cpp:940] error initializing logging: "
               ,1,0x93,_stderr);
        rcutils_get_error_string(auStack_808);
        rcutils_get_error_string(local_408);
        sVar6 = strlen((char *)local_408);
        fwrite(auStack_808,1,sVar6,_stderr);
        fwrite("\n",1,1,_stderr);
        rcutils_reset_error();
      }
      rclcpp::Node::get_logger();
      uVar4 = 0;
      if (local_9d8 != (undefined8 *)0x0) {
        uVar4 = *local_9d8;
      }
      cVar2 = rcutils_logging_logger_is_enabled_for(uVar4,0x28);
      if (local_9d0 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_9d0);
      }
      if (cVar2 != '\0') {
        rclcpp::Node::get_logger();
        uVar4 = 0;
        if (local_9d8 != (undefined8 *)0x0) {
          uVar4 = *local_9d8;
        }
        rcutils_log(&set_mode_callback(std::shared_ptr<marvin_msgs::srv::Int_Request_<std::allocator<void>>>,std::shared_ptr<marvin_msgs::srv::Int_Response_<std::allocator<void>>>)
                     ::__rcutils_logging_location,0x28,uVar4,
                    "Invalid mode requested: %d. Valid modes are 0, 1, or 3. 2 is not used",
                    uVar10 & 0xffffffff);
        goto LAB_0019fdc4;
      }
    }
  }
  *pMVar1 = (MarvinRobotNode)0x1;
LAB_0019fdd8:
  if (local_8 - ___stack_chk_guard == 0) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
}

