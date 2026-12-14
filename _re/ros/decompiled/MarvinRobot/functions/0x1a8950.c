// rea decompile_all
// name: MarvinRobot::SetMode
// address: 0x1a8950
// body: available
// range: 0x1a8950-0x1a8e1b inclusive
// non_contiguous: false
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Ghidra Listing reports a terminal call at 0x1a8e14 to 0x120ec0 <EXTERNAL>::__stack_chk_fail (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Ghidra Listing reports a terminal call at 0x1a8e18 to 0x1218b0 <EXTERNAL>::std::__throw_bad_cast (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an analyzable body return null; other decompiler failures remain explicit.
// pseudocode: provider-specific; not original source


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* MarvinRobot::SetMode(int, int&) */

byte __thiscall MarvinRobot::SetMode(MarvinRobot *this,int param_1,int *param_2)

{
  MarvinRobot MVar1;
  byte bVar2;
  byte bVar3;
  char cVar4;
  char cVar5;
  int iVar6;
  int iVar7;
  long *plVar8;
  bool bVar9;
  undefined8 local_80;
  undefined8 uStack_78;
  undefined8 uStack_70;
  undefined8 uStack_68;
  undefined8 local_60;
  undefined8 uStack_58;
  undefined8 local_50;
  undefined8 local_40;
  undefined8 uStack_38;
  undefined8 uStack_30;
  undefined8 uStack_28;
  undefined8 local_20;
  undefined8 uStack_18;
  undefined8 local_10;
  long local_8;
  
  uStack_78 = *(undefined8 *)(this + 0x4d8);
  local_80 = *(undefined8 *)(this + 0x4d0);
  local_8 = ___stack_chk_guard;
  local_50 = 0;
  local_10 = 0;
  uStack_68 = *(undefined8 *)(this + 0x4e8);
  uStack_70 = *(undefined8 *)(this + 0x4e0);
  uStack_58 = *(undefined8 *)(this + 0x4f8);
  local_60 = *(undefined8 *)(this + 0x4f0);
  uStack_38 = *(undefined8 *)(this + 0x508);
  local_40 = *(undefined8 *)(this + 0x500);
  uStack_28 = *(undefined8 *)(this + 0x518);
  uStack_30 = *(undefined8 *)(this + 0x510);
  uStack_18 = *(undefined8 *)(this + 0x528);
  local_20 = *(undefined8 *)(this + 0x520);
  *param_2 = 0;
  if (param_1 == 0) {
    bVar2 = true;
    if (this[0x630] == (MarvinRobot)0x0) {
      bVar9 = true;
      if (this[0x632] != (MarvinRobot)0x0) goto LAB_001a8b94;
LAB_001a89c4:
      if (this[0x633] != (MarvinRobot)0x0) goto LAB_001a8b38;
LAB_001a89cc:
      MVar1 = this[0x631];
    }
    else {
      iVar7 = FX_L1_State_SwitchToIdle(0,2000);
      if ((iVar7 != 0) && (*param_2 == 0)) {
        *param_2 = iVar7;
      }
      iVar6 = FX_L1_State_SwitchToIdle(1,2000);
      if ((iVar6 != 0) && (*param_2 == 0)) {
        *param_2 = iVar6;
      }
      bVar2 = iVar6 == 0 && iVar7 == 0;
      bVar9 = (bool)bVar2;
      if (this[0x632] == (MarvinRobot)0x0) goto LAB_001a89c4;
LAB_001a8b94:
      iVar7 = FX_L1_State_SwitchToIdle(3,2000);
      if ((iVar7 != 0) && (*param_2 == 0)) {
        *param_2 = iVar7;
      }
      bVar2 = bVar9 & iVar7 == 0;
      if (this[0x633] == (MarvinRobot)0x0) goto LAB_001a89cc;
LAB_001a8b38:
      iVar7 = FX_L1_State_SwitchToIdle(4,2000);
      if ((iVar7 != 0) && (*param_2 == 0)) {
        *param_2 = iVar7;
      }
      bVar2 = bVar2 & iVar7 == 0;
      MVar1 = this[0x631];
    }
    if (MVar1 != (MarvinRobot)0x0) {
      iVar7 = FX_L1_State_SwitchToIdle(2,2000);
      if ((iVar7 != 0) && (*param_2 == 0)) {
        *param_2 = iVar7;
      }
      bVar2 = bVar2 & iVar7 == 0;
    }
  }
  else if (param_1 == 1) {
    bVar2 = 1;
    if (this[0x630] != (MarvinRobot)0x0) {
      bVar2 = (anonymous_namespace)::switch_obj_to_target
                        (0x4024000000000000,0,*(undefined4 *)(this + 0x610),this + 0x3f0,
                         this + 0x428,param_2);
      bVar3 = (anonymous_namespace)::switch_obj_to_target
                        (0x4024000000000000,1,*(undefined4 *)(this + 0x610),this + 0x460,
                         this + 0x498,param_2);
      bVar2 = bVar2 & bVar3;
    }
    usleep(500000);
    if (this[0x632] != (MarvinRobot)0x0) {
      bVar3 = (anonymous_namespace)::switch_obj_to_target
                        (0x4024000000000000,3,*(undefined4 *)(this + 0x618),&local_80,&local_40,
                         param_2);
      bVar2 = bVar2 & bVar3;
    }
    if (this[0x633] != (MarvinRobot)0x0) {
      bVar3 = (anonymous_namespace)::switch_obj_to_target
                        (0x4024000000000000,4,*(undefined4 *)(this + 0x61c),&local_80,&local_40,
                         param_2);
      bVar2 = bVar2 & bVar3;
    }
    if (this[0x631] != (MarvinRobot)0x0) {
      bVar3 = (anonymous_namespace)::switch_obj_to_target
                        (0x4024000000000000,2,*(undefined4 *)(this + 0x614),&local_80,&local_40,
                         param_2);
      bVar2 = bVar2 & bVar3;
    }
  }
  else {
    if (param_1 != 3) {
      std::__ostream_insert<char,std::char_traits<char>>
                ((ostream *)&std::cout,"[ERROR] marvin_robot: Invalid mode.",0x23);
      plVar8 = *(long **)(close + *(long *)(std::cout + -0x18));
      if (plVar8 == (long *)0x0) {
                    /* WARNING: Subroutine does not return */
        std::__throw_bad_cast();
      }
      if ((char)plVar8[7] == '\0') {
        std::ctype<char>::_M_widen_init();
        if (*(code **)(*plVar8 + 0x30) != std::ctype<char>::do_widen) {
          (**(code **)(*plVar8 + 0x30))(plVar8,10);
        }
      }
      bVar2 = 0;
      std::ostream::put(-0x10);
      std::ostream::flush();
      *param_2 = -5;
      goto LAB_001a89e0;
    }
    bVar2 = true;
    if (this[0x630] != (MarvinRobot)0x0) {
      iVar7 = FX_L1_Runtime_SetJointKD(1,0,this + 0x3f0,this + 0x428);
      iVar6 = FX_L1_Runtime_SetJointKD(1,1,this + 0x460,this + 0x498);
      if (iVar7 == 0) {
        if ((iVar6 != 0) && (*param_2 == 0)) {
          *param_2 = iVar6;
        }
      }
      else if (*param_2 == 0) {
        *param_2 = iVar7;
      }
      bVar2 = iVar7 == 0 && iVar6 == 0;
    }
    usleep(100000);
    if (this[0x630] != (MarvinRobot)0x0) {
      cVar4 = (anonymous_namespace)::switch_obj_to_target
                        (0x4059000000000000,0x4059000000000000,0,*(undefined4 *)(this + 0x620),
                         this + 0x3f0,this + 0x428,param_2);
      cVar5 = (anonymous_namespace)::switch_obj_to_target
                        (0x4059000000000000,0x4059000000000000,1,*(undefined4 *)(this + 0x620),
                         this + 0x460,this + 0x498,param_2);
      bVar2 = bVar2 & (cVar4 != '\0' && cVar5 != '\0');
    }
    usleep(500000);
    if (this[0x632] != (MarvinRobot)0x0) {
      bVar3 = (anonymous_namespace)::switch_obj_to_target
                        (0x4059000000000000,0x4059000000000000,3,*(undefined4 *)(this + 0x628),
                         &local_80,&local_40,param_2);
      bVar2 = bVar2 & bVar3;
    }
    if (this[0x633] != (MarvinRobot)0x0) {
      bVar3 = (anonymous_namespace)::switch_obj_to_target
                        (0x4059000000000000,0x4059000000000000,4,*(undefined4 *)(this + 0x62c),
                         &local_80,&local_40,param_2);
      bVar2 = bVar2 & bVar3;
    }
    if (this[0x631] != (MarvinRobot)0x0) {
      bVar3 = (anonymous_namespace)::switch_obj_to_target
                        (0x4059000000000000,0x4059000000000000,2,*(undefined4 *)(this + 0x624),
                         &local_80,&local_40,param_2);
      bVar2 = bVar2 & bVar3;
    }
  }
  usleep(100000);
LAB_001a89e0:
  if (local_8 - ___stack_chk_guard != 0) {
                    /* WARNING: Subroutine does not return */
    __stack_chk_fail(local_8 - ___stack_chk_guard,&__stack_chk_guard,0);
  }
  return bVar2;
}

