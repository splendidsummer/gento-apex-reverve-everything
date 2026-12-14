// rea decompile_all
// name: MarvinRobot::open_can_socket
// address: 0x1aa7f4
// body: available
// range: 0x1aa7f4-0x1ab2c3 inclusive
// non_contiguous: false
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Ghidra Listing reports a terminal call at 0x1ab2c0 to 0x120ec0 <EXTERNAL>::__stack_chk_fail (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an analyzable body return null; other decompiler failures remain explicit.
// pseudocode: provider-specific; not original source


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* MarvinRobot::open_can_socket(std::__cxx11::string const&) */

int __thiscall MarvinRobot::open_can_socket(MarvinRobot *this,string *param_1)

{
  long *plVar1;
  char cVar2;
  int iVar3;
  int iVar4;
  undefined8 uVar5;
  char *pcVar6;
  size_t sVar7;
  undefined8 *local_858;
  long *local_850;
  undefined8 local_848;
  long *local_840;
  undefined8 local_838;
  undefined8 local_830;
  undefined8 uStack_828;
  undefined8 local_820;
  undefined8 uStack_818;
  undefined8 local_810;
  undefined1 auStack_808 [1024];
  undefined2 *local_408;
  undefined8 local_400;
  undefined2 local_3f8;
  undefined1 uStack_3f6;
  undefined1 uStack_3f5;
  undefined4 uStack_3f4;
  long local_8;
  
  local_8 = ___stack_chk_guard;
  iVar3 = socket(0x1d,3,1);
  if (iVar3 < 0) {
    if (g_rcutils_logging_initialized == '\0') {
      iVar3 = rcutils_logging_initialize();
      if (iVar3 != 0) {
        fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_ros2_control/src/marvin_robot.cpp:912] error initializing logging: "
               ,1,0x8e,_stderr);
        rcutils_get_error_string(auStack_808);
        rcutils_get_error_string(&local_408);
        sVar7 = strlen((char *)&local_408);
        fwrite(auStack_808,1,sVar7,_stderr);
        fwrite("\n",1,1,_stderr);
        rcutils_reset_error();
      }
    }
    local_3f8 = 0x4143;
    uStack_3f6 = 0x4e;
    local_400 = 3;
    uStack_3f5 = 0;
    local_408 = &local_3f8;
    rclcpp::get_logger((string *)&local_408);
    uVar5 = 0;
    if (local_848 != (undefined8 *)0x0) {
      uVar5 = *local_848;
    }
    cVar2 = rcutils_logging_logger_is_enabled_for(uVar5,0x28);
    plVar1 = local_840;
    if (local_840 != (long *)0x0) {
      if (__libc_single_threaded == '\0') {
        iVar3 = __aarch64_ldadd4_acq_rel(0xffffffff,local_840 + 1);
      }
      else {
        iVar3 = (int)local_840[1];
        *(int *)(local_840 + 1) = iVar3 + -1;
      }
      if (iVar3 == 1) {
        (**(code **)(*plVar1 + 0x10))(plVar1);
        if (__libc_single_threaded == '\0') {
          iVar3 = __aarch64_ldadd4_acq_rel(0xffffffff,(long)plVar1 + 0xc);
        }
        else {
          iVar3 = *(int *)((long)plVar1 + 0xc);
          *(int *)((long)plVar1 + 0xc) = iVar3 + -1;
        }
        if (iVar3 == 1) {
          (**(code **)(*plVar1 + 0x18))(plVar1);
        }
      }
    }
    if (local_408 != &local_3f8) {
      operator_delete(local_408,
                      CONCAT44(uStack_3f4,CONCAT13(uStack_3f5,CONCAT12(uStack_3f6,local_3f8))) + 1);
    }
    iVar3 = -1;
    if (cVar2 != '\0') {
      local_3f8 = 0x4143;
      uStack_3f6 = 0x4e;
      local_400 = 3;
      uStack_3f5 = 0;
      local_408 = &local_3f8;
      rclcpp::get_logger((string *)&local_408);
      uVar5 = 0;
      if (local_848 != (undefined8 *)0x0) {
        uVar5 = *local_848;
      }
      rcutils_log(&open_can_socket(std::__cxx11::string_const&)::__rcutils_logging_location,0x28,
                  uVar5,"Failed to create CAN socket for interface %s",*(undefined8 *)param_1);
      plVar1 = local_840;
      if (local_840 != (long *)0x0) {
        if (__libc_single_threaded == '\0') {
          iVar3 = __aarch64_ldadd4_acq_rel(0xffffffff,local_840 + 1);
        }
        else {
          iVar3 = (int)local_840[1];
          *(int *)(local_840 + 1) = iVar3 + -1;
        }
        if (iVar3 == 1) {
          (**(code **)(*plVar1 + 0x10))(plVar1);
          if (__libc_single_threaded == '\0') {
            iVar3 = __aarch64_ldadd4_acq_rel(0xffffffff,(long)plVar1 + 0xc);
          }
          else {
            iVar3 = *(int *)((long)plVar1 + 0xc);
            *(int *)((long)plVar1 + 0xc) = iVar3 + -1;
          }
          if (iVar3 == 1) {
            (**(code **)(*plVar1 + 0x18))(plVar1);
          }
        }
      }
      if (local_408 != &local_3f8) {
        operator_delete(local_408,
                        CONCAT44(uStack_3f4,CONCAT13(uStack_3f5,CONCAT12(uStack_3f6,local_3f8))) + 1
                       );
      }
      iVar3 = -1;
    }
    goto LAB_001aa8f0;
  }
  local_830 = 0;
  uStack_828 = 0;
  local_820 = 0;
  uStack_818 = 0;
  local_810 = 0;
  pcVar6 = strncpy((char *)&local_830,*(char **)param_1,0xf);
  iVar4 = ioctl(iVar3,0x8933,pcVar6);
  if (iVar4 < 0) {
    if (g_rcutils_logging_initialized == '\0') {
      iVar4 = rcutils_logging_initialize();
      if (iVar4 != 0) {
        fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_ros2_control/src/marvin_robot.cpp:922] error initializing logging: "
               ,1,0x8e,_stderr);
        rcutils_get_error_string(auStack_808);
        rcutils_get_error_string(&local_408);
        sVar7 = strlen((char *)&local_408);
        fwrite(auStack_808,1,sVar7,_stderr);
        fwrite("\n",1,1,_stderr);
        rcutils_reset_error();
      }
    }
    local_3f8 = 0x4143;
    uStack_3f6 = 0x4e;
    local_400 = 3;
    uStack_3f5 = 0;
    local_408 = &local_3f8;
    rclcpp::get_logger((string *)&local_408);
    uVar5 = 0;
    if (local_848 != (undefined8 *)0x0) {
      uVar5 = *local_848;
    }
    cVar2 = rcutils_logging_logger_is_enabled_for(uVar5,0x28);
    plVar1 = local_840;
    if (local_840 != (long *)0x0) {
      if (__libc_single_threaded == '\0') {
        iVar4 = __aarch64_ldadd4_acq_rel(0xffffffff,local_840 + 1);
      }
      else {
        iVar4 = (int)local_840[1];
        *(int *)(local_840 + 1) = iVar4 + -1;
      }
      if (iVar4 == 1) {
        (**(code **)(*plVar1 + 0x10))(plVar1);
        if (__libc_single_threaded == '\0') {
          iVar4 = __aarch64_ldadd4_acq_rel(0xffffffff,(long)plVar1 + 0xc);
        }
        else {
          iVar4 = *(int *)((long)plVar1 + 0xc);
          *(int *)((long)plVar1 + 0xc) = iVar4 + -1;
        }
        if (iVar4 == 1) {
          (**(code **)(*plVar1 + 0x18))(plVar1);
        }
      }
    }
    if (local_408 != &local_3f8) {
      operator_delete(local_408,
                      CONCAT44(uStack_3f4,CONCAT13(uStack_3f5,CONCAT12(uStack_3f6,local_3f8))) + 1);
    }
    if (cVar2 != '\0') {
      local_3f8 = 0x4143;
      uStack_3f6 = 0x4e;
      local_400 = 3;
      uStack_3f5 = 0;
      local_408 = &local_3f8;
      rclcpp::get_logger((string *)&local_408);
      uVar5 = 0;
      if (local_848 != (undefined8 *)0x0) {
        uVar5 = *local_848;
      }
      rcutils_log(open_can_socket(std::__cxx11::string_const&)::__rcutils_logging_location,0x28,
                  uVar5,"No such interface: %s",*(undefined8 *)param_1);
      local_850 = local_840;
joined_r0x001aae3c:
      if (local_850 != (long *)0x0) {
        if (__libc_single_threaded == '\0') {
          iVar4 = __aarch64_ldadd4_acq_rel(0xffffffff,local_850 + 1);
        }
        else {
          iVar4 = (int)local_850[1];
          *(int *)(local_850 + 1) = iVar4 + -1;
        }
        if (iVar4 == 1) {
          (**(code **)(*local_850 + 0x10))(local_850);
          if (__libc_single_threaded == '\0') {
            iVar4 = __aarch64_ldadd4_acq_rel(0xffffffff,(long)local_850 + 0xc);
          }
          else {
            iVar4 = *(int *)((long)local_850 + 0xc);
            *(int *)((long)local_850 + 0xc) = iVar4 + -1;
          }
          if (iVar4 == 1) {
            (**(code **)(*local_850 + 0x18))(local_850);
          }
        }
      }
      if (local_408 != &local_3f8) {
        operator_delete(local_408,
                        CONCAT44(uStack_3f4,CONCAT13(uStack_3f5,CONCAT12(uStack_3f6,local_3f8))) + 1
                       );
      }
    }
  }
  else {
    local_840 = (long *)0x0;
    local_848 = (undefined8 *)CONCAT44((undefined4)local_820,0x1d);
    local_838 = 0;
    iVar4 = bind(iVar3,(sockaddr *)&local_848,0x18);
    if (-1 < iVar4) {
      if (g_rcutils_logging_initialized == '\0') {
        iVar4 = rcutils_logging_initialize();
        if (iVar4 != 0) {
          fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_ros2_control/src/marvin_robot.cpp:938] error initializing logging: "
                 ,1,0x8e,_stderr);
          rcutils_get_error_string(auStack_808);
          rcutils_get_error_string(&local_408);
          sVar7 = strlen((char *)&local_408);
          fwrite(auStack_808,1,sVar7,_stderr);
          fwrite("\n",1,1,_stderr);
          rcutils_reset_error();
        }
      }
      local_3f8 = 0x4143;
      uStack_3f6 = 0x4e;
      local_400 = 3;
      uStack_3f5 = 0;
      local_408 = &local_3f8;
      rclcpp::get_logger((string *)&local_408);
      uVar5 = 0;
      if (local_858 != (undefined8 *)0x0) {
        uVar5 = *local_858;
      }
      cVar2 = rcutils_logging_logger_is_enabled_for(uVar5,0x14);
      if (local_850 != (long *)0x0) {
        if (__libc_single_threaded == '\0') {
          iVar4 = __aarch64_ldadd4_acq_rel(0xffffffff,local_850 + 1);
        }
        else {
          iVar4 = (int)local_850[1];
          *(int *)(local_850 + 1) = iVar4 + -1;
        }
        if (iVar4 == 1) {
          (**(code **)(*local_850 + 0x10))(local_850);
          if (__libc_single_threaded == '\0') {
            iVar4 = __aarch64_ldadd4_acq_rel(0xffffffff,(long)local_850 + 0xc);
          }
          else {
            iVar4 = *(int *)((long)local_850 + 0xc);
            *(int *)((long)local_850 + 0xc) = iVar4 + -1;
          }
          if (iVar4 == 1) {
            (**(code **)(*local_850 + 0x18))(local_850);
          }
        }
      }
      if (local_408 != &local_3f8) {
        operator_delete(local_408,
                        CONCAT44(uStack_3f4,CONCAT13(uStack_3f5,CONCAT12(uStack_3f6,local_3f8))) + 1
                       );
      }
      if (cVar2 != '\0') {
        local_3f8 = 0x4143;
        uStack_3f6 = 0x4e;
        local_400 = 3;
        uStack_3f5 = 0;
        local_408 = &local_3f8;
        rclcpp::get_logger((string *)&local_408);
        uVar5 = 0;
        if (local_858 != (undefined8 *)0x0) {
          uVar5 = *local_858;
        }
        rcutils_log(open_can_socket(std::__cxx11::string_const&)::__rcutils_logging_location,0x14,
                    uVar5,"Successfully opened CAN socket on interface %s",*(undefined8 *)param_1);
        if (local_850 != (long *)0x0) {
          if (__libc_single_threaded == '\0') {
            iVar4 = __aarch64_ldadd4_acq_rel(0xffffffff,local_850 + 1);
          }
          else {
            iVar4 = (int)local_850[1];
            *(int *)(local_850 + 1) = iVar4 + -1;
          }
          if (iVar4 == 1) {
            (**(code **)(*local_850 + 0x10))(local_850);
            if (__libc_single_threaded == '\0') {
              iVar4 = __aarch64_ldadd4_acq_rel(0xffffffff,(long)local_850 + 0xc);
            }
            else {
              iVar4 = *(int *)((long)local_850 + 0xc);
              *(int *)((long)local_850 + 0xc) = iVar4 + -1;
            }
            if (iVar4 == 1) {
              (**(code **)(*local_850 + 0x18))(local_850);
            }
          }
        }
        if (local_408 != &local_3f8) {
          operator_delete(local_408,
                          CONCAT44(uStack_3f4,CONCAT13(uStack_3f5,CONCAT12(uStack_3f6,local_3f8))) +
                          1);
        }
      }
      goto LAB_001aa8f0;
    }
    if (g_rcutils_logging_initialized == '\0') {
      iVar4 = rcutils_logging_initialize();
      if (iVar4 != 0) {
        fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_ros2_control/src/marvin_robot.cpp:933] error initializing logging: "
               ,1,0x8e,_stderr);
        rcutils_get_error_string(auStack_808);
        rcutils_get_error_string(&local_408);
        sVar7 = strlen((char *)&local_408);
        fwrite(auStack_808,1,sVar7,_stderr);
        fwrite("\n",1,1,_stderr);
        rcutils_reset_error();
      }
    }
    local_3f8 = 0x4143;
    uStack_3f6 = 0x4e;
    local_400 = 3;
    uStack_3f5 = 0;
    local_408 = &local_3f8;
    rclcpp::get_logger((string *)&local_408);
    uVar5 = 0;
    if (local_858 != (undefined8 *)0x0) {
      uVar5 = *local_858;
    }
    cVar2 = rcutils_logging_logger_is_enabled_for(uVar5,0x28);
    if (local_850 != (long *)0x0) {
      if (__libc_single_threaded == '\0') {
        iVar4 = __aarch64_ldadd4_acq_rel(0xffffffff,local_850 + 1);
      }
      else {
        iVar4 = (int)local_850[1];
        *(int *)(local_850 + 1) = iVar4 + -1;
      }
      if (iVar4 == 1) {
        (**(code **)(*local_850 + 0x10))(local_850);
        if (__libc_single_threaded == '\0') {
          iVar4 = __aarch64_ldadd4_acq_rel(0xffffffff,(long)local_850 + 0xc);
        }
        else {
          iVar4 = *(int *)((long)local_850 + 0xc);
          *(int *)((long)local_850 + 0xc) = iVar4 + -1;
        }
        if (iVar4 == 1) {
          (**(code **)(*local_850 + 0x18))(local_850);
        }
      }
    }
    if (local_408 != &local_3f8) {
      operator_delete(local_408,
                      CONCAT44(uStack_3f4,CONCAT13(uStack_3f5,CONCAT12(uStack_3f6,local_3f8))) + 1);
    }
    if (cVar2 != '\0') {
      local_3f8 = 0x4143;
      uStack_3f6 = 0x4e;
      local_400 = 3;
      uStack_3f5 = 0;
      local_408 = &local_3f8;
      rclcpp::get_logger((string *)&local_408);
      uVar5 = 0;
      if (local_858 != (undefined8 *)0x0) {
        uVar5 = *local_858;
      }
      rcutils_log(open_can_socket(std::__cxx11::string_const&)::__rcutils_logging_location,0x28,
                  uVar5,"Failed to bind to CAN interface: %s",*(undefined8 *)param_1);
      goto joined_r0x001aae3c;
    }
  }
  close(iVar3);
  iVar3 = -1;
LAB_001aa8f0:
  if (local_8 - ___stack_chk_guard == 0) {
    return iVar3;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
}

