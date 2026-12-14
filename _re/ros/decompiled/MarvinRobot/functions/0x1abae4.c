// rea decompile_all
// name: MarvinRobot::init
// address: 0x1abae4
// body: available
// range: 0x1abae4-0x1ac0b7 inclusive
// non_contiguous: false
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Ghidra Listing reports a terminal call at 0x1ac09c to 0x1218b0 <EXTERNAL>::std::__throw_bad_cast (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Ghidra Listing reports a terminal call at 0x1ac0a0 to 0x120ec0 <EXTERNAL>::__stack_chk_fail (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Ghidra Listing reports a terminal call at 0x1ac0a4 to 0x1218b0 <EXTERNAL>::std::__throw_bad_cast (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Ghidra Listing reports a terminal call at 0x1ac0a8 to 0x1218b0 <EXTERNAL>::std::__throw_bad_cast (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Ghidra Listing reports a terminal call at 0x1ac0ac to 0x1218b0 <EXTERNAL>::std::__throw_bad_cast (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Ghidra Listing reports a terminal call at 0x1ac0b0 to 0x1218b0 <EXTERNAL>::std::__throw_bad_cast (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Ghidra Listing reports a terminal call at 0x1ac0b4 to 0x1218b0 <EXTERNAL>::std::__throw_bad_cast (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an analyzable body return null; other decompiler failures remain explicit.
// pseudocode: provider-specific; not original source


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* MarvinRobot::init(std::__cxx11::string const&, int) */

undefined8 __thiscall MarvinRobot::init(MarvinRobot *this,string *param_1,int param_2)

{
  uint uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  ostream *poVar5;
  int extraout_w1;
  int extraout_w1_00;
  long *plVar6;
  undefined8 uVar7;
  undefined1 *local_60;
  long lStack_58;
  long local_50;
  char *local_48;
  long lStack_40;
  undefined4 local_38;
  undefined1 uStack_34;
  undefined1 uStack_33;
  undefined2 uStack_32;
  char *local_28;
  long lStack_20;
  undefined4 local_18;
  undefined1 uStack_14;
  undefined1 uStack_13;
  undefined2 uStack_12;
  long local_8;
  
  local_8 = ___stack_chk_guard;
  uVar1 = FX_L1_System_GetSDKVersion(0);
  if (uVar1 != 0x40701) {
    std::__ostream_insert<char,std::char_traits<char>>
              ((ostream *)&std::cout,"[ERROR] marvin_robot: Gento SDK version mismatch. ",0x32);
    std::__ostream_insert<char,std::char_traits<char>>((ostream *)&std::cout,"Compiled with ",0xe);
    (anonymous_namespace)::format_sdk_version((_anonymous_namespace_ *)0x40701,extraout_w1);
    poVar5 = std::__ostream_insert<char,std::char_traits<char>>
                       ((ostream *)&std::cout,local_48,lStack_40);
    std::__ostream_insert<char,std::char_traits<char>>(poVar5,", loaded library version ",0x19);
    (anonymous_namespace)::format_sdk_version((_anonymous_namespace_ *)(ulong)uVar1,extraout_w1_00);
    poVar5 = std::__ostream_insert<char,std::char_traits<char>>(poVar5,local_28,lStack_20);
    std::__ostream_insert<char,std::char_traits<char>>(poVar5,"; Gento SDK 4.7.1 is required.",0x1e)
    ;
    plVar6 = *(long **)(poVar5 + *(long *)(*(long *)poVar5 + -0x18) + 0xf0);
    if (plVar6 == (long *)0x0) {
                    /* WARNING: Subroutine does not return */
      std::__throw_bad_cast();
    }
    if ((char)plVar6[7] == '\0') {
      std::ctype<char>::_M_widen_init();
      if (*(code **)(*plVar6 + 0x30) != std::ctype<char>::do_widen) {
        (**(code **)(*plVar6 + 0x30))(plVar6,10);
      }
    }
    std::ostream::put((char)poVar5);
    std::ostream::flush();
    if (local_28 != (char *)&local_18) {
      operator_delete(local_28,CONCAT26(uStack_12,CONCAT15(uStack_13,CONCAT14(uStack_14,local_18)))
                               + 1);
    }
    if (local_48 != (char *)&local_38) {
      operator_delete(local_48,CONCAT26(uStack_32,CONCAT15(uStack_33,CONCAT14(uStack_34,local_38)))
                               + 1);
    }
    uVar7 = 0;
    goto LAB_001abc24;
  }
  parse_ip((string *)this);
  if (lStack_58 - (long)local_60 == 0x10) {
    iVar2 = FX_L1_System_Link(*local_60,local_60[4],local_60[8],local_60[0xc],0);
    std::__ostream_insert<char,std::char_traits<char>>((ostream *)&std::cout,"Link ms: ",9);
    poVar5 = std::ostream::_M_insert<long>((long)&std::cout);
    plVar6 = *(long **)(poVar5 + *(long *)(*(long *)poVar5 + -0x18) + 0xf0);
    if (plVar6 == (long *)0x0) {
                    /* WARNING: Subroutine does not return */
      std::__throw_bad_cast();
    }
    if ((char)plVar6[7] == '\0') {
      std::ctype<char>::_M_widen_init();
      if (*(code **)(*plVar6 + 0x30) != std::ctype<char>::do_widen) {
        (**(code **)(*plVar6 + 0x30))(plVar6,10);
      }
    }
    std::ostream::put((char)poVar5);
    std::ostream::flush();
    if (iVar2 < 0) {
      std::__ostream_insert<char,std::char_traits<char>>
                ((ostream *)&std::cout,"[ERROR] marvin_robot: Failed to link to robot at IP: ",0x35)
      ;
      poVar5 = std::__ostream_insert<char,std::char_traits<char>>
                         ((ostream *)&std::cout,*(char **)param_1,*(long *)(param_1 + 8));
      plVar6 = *(long **)(poVar5 + *(long *)(*(long *)poVar5 + -0x18) + 0xf0);
      if (plVar6 == (long *)0x0) {
                    /* WARNING: Subroutine does not return */
        std::__throw_bad_cast();
      }
      if ((char)plVar6[7] == '\0') {
        std::ctype<char>::_M_widen_init();
        if (*(code **)(*plVar6 + 0x30) != std::ctype<char>::do_widen) {
          (**(code **)(*plVar6 + 0x30))(plVar6,10);
        }
      }
      std::ostream::put((char)poVar5);
      std::ostream::flush();
      uVar7 = 0;
      this[0x350] = (MarvinRobot)0x0;
    }
    else {
      this[0x350] = (MarvinRobot)0x1;
      std::__ostream_insert<char,std::char_traits<char>>
                ((ostream *)&std::cout,"[INFO] marvin_robot: Successfully linked to robot at IP: ",
                 0x39);
      poVar5 = std::__ostream_insert<char,std::char_traits<char>>
                         ((ostream *)&std::cout,*(char **)param_1,*(long *)(param_1 + 8));
      std::__ostream_insert<char,std::char_traits<char>>(poVar5,", latency: ",0xb);
      poVar5 = std::ostream::_M_insert<long>((long)poVar5);
      std::__ostream_insert<char,std::char_traits<char>>(poVar5," ms",3);
      plVar6 = *(long **)(poVar5 + *(long *)(*(long *)poVar5 + -0x18) + 0xf0);
      if (plVar6 == (long *)0x0) {
                    /* WARNING: Subroutine does not return */
        std::__throw_bad_cast();
      }
      if ((char)plVar6[7] == '\0') {
        std::ctype<char>::_M_widen_init();
        if (*(code **)(*plVar6 + 0x30) != std::ctype<char>::do_widen) {
          (**(code **)(*plVar6 + 0x30))(plVar6,10);
        }
      }
      std::ostream::put((char)poVar5);
      std::ostream::flush();
      iVar2 = FX_L1_Runtime_SetJointKD(1,0,this + 0x3f0,this + 0x428);
      iVar3 = FX_L1_Runtime_SetJointKD(1,1,this + 0x460,this + 0x498);
      iVar4 = FX_L1_Config_SetPDCmdCycleTime(param_2);
      if ((iVar2 != 0 || iVar3 != 0) || iVar4 != 0) {
        std::__ostream_insert<char,std::char_traits<char>>
                  ((ostream *)&std::cout,
                   "[ERROR] marvin_robot: Failed to apply initial SDK runtime configuration.",0x48);
        plVar6 = *(long **)(close + *(long *)(std::cout + -0x18));
        if (plVar6 == (long *)0x0) {
                    /* WARNING: Subroutine does not return */
          std::__throw_bad_cast();
        }
        if ((char)plVar6[7] == '\0') {
          std::ctype<char>::_M_widen_init();
          if (*(code **)(*plVar6 + 0x30) != std::ctype<char>::do_widen) {
            (**(code **)(*plVar6 + 0x30))(plVar6,10);
          }
        }
        std::ostream::put(-0x10);
        std::ostream::flush();
        disconnect(this);
        goto LAB_001abe08;
      }
      usleep(5000);
      lStack_40 = 5;
      local_38 = 0x6e616376;
      uStack_33 = 0;
      lStack_20 = 5;
      local_18 = 0x6e616376;
      uStack_13 = 0;
      uStack_34 = 0x30;
      uStack_14 = 0x31;
      local_48 = (char *)&local_38;
      local_28 = (char *)&local_18;
      init_can(this,(string *)&local_48,(string *)&local_28);
      if (local_28 != (char *)&local_18) {
        operator_delete(local_28,CONCAT26(uStack_12,CONCAT15(uStack_13,CONCAT14(uStack_14,local_18))
                                         ) + 1);
      }
      if (local_48 != (char *)&local_38) {
        operator_delete(local_48,CONCAT26(uStack_32,CONCAT15(uStack_33,CONCAT14(uStack_34,local_38))
                                         ) + 1);
      }
      uVar7 = 1;
    }
  }
  else {
    std::__ostream_insert<char,std::char_traits<char>>
              ((ostream *)&std::cout,"[ERROR] marvin_robot: Invalid IP address format.",0x30);
    plVar6 = *(long **)(close + *(long *)(std::cout + -0x18));
    if (plVar6 == (long *)0x0) {
                    /* WARNING: Subroutine does not return */
      std::__throw_bad_cast();
    }
    if ((char)plVar6[7] == '\0') {
      std::ctype<char>::_M_widen_init();
      if (*(code **)(*plVar6 + 0x30) != std::ctype<char>::do_widen) {
        (**(code **)(*plVar6 + 0x30))(plVar6,10);
      }
    }
    std::ostream::put(-0x10);
    std::ostream::flush();
LAB_001abe08:
    uVar7 = 0;
  }
  if (local_60 != (undefined1 *)0x0) {
    operator_delete(local_60,local_50 - (long)local_60);
  }
LAB_001abc24:
  if (local_8 - ___stack_chk_guard != 0) {
                    /* WARNING: Subroutine does not return */
    __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
  }
  return uVar7;
}

