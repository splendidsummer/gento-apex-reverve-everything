// rea decompile_all
// name: MarvinRobot::SetKDL
// address: 0x1a9620
// body: available
// range: 0x1a9620-0x1a98bb inclusive
// non_contiguous: false
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Ghidra Listing reports a terminal call at 0x1a96c8 to 0x1212d0 <EXTERNAL>::std::ostream::flush (external=false, thunk=true, hasNoReturn=false); fallthrough is excluded by Ghidra's flow model. The reason for the terminal flow is not established by this observation.; Ghidra Listing reports a terminal call at 0x1a98b0 to 0x1218b0 <EXTERNAL>::std::__throw_bad_cast (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Ghidra Listing reports a terminal call at 0x1a98b8 to 0x120ec0 <EXTERNAL>::__stack_chk_fail (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an analyzable body return null; other decompiler failures remain explicit.
// pseudocode: provider-specific; not original source


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* MarvinRobot::SetKDL(std::vector<double, std::allocator<double> >&, std::vector<double,
   std::allocator<double> >&) */

void __thiscall MarvinRobot::SetKDL(MarvinRobot *this,vector *param_1,vector *param_2)

{
  undefined8 *puVar1;
  MarvinRobot *pMVar2;
  long lVar3;
  int iVar4;
  undefined *puVar5;
  undefined *puVar6;
  long lVar7;
  long *plVar8;
  undefined8 uVar9;
  
  lVar3 = ___stack_chk_guard;
  puVar1 = *(undefined8 **)param_1;
  if ((*(long *)(param_1 + 8) - (long)puVar1 == 0x30) &&
     (pMVar2 = *(MarvinRobot **)param_2, *(long *)(param_2 + 8) - (long)pMVar2 == 0x30)) {
    if (pMVar2 < this + 0x510 && this + 0x4d0 < pMVar2 + 0x10 ||
        this + 0x4d0 + (0x28 - (long)puVar1) < (MarvinRobot *)0x31) {
      *(undefined8 *)(this + 0x4d0) = *puVar1;
      *(undefined8 *)(this + 0x500) = *(undefined8 *)pMVar2;
      *(undefined8 *)(this + 0x4d8) = puVar1[1];
      *(undefined8 *)(this + 0x508) = *(undefined8 *)(pMVar2 + 8);
      *(undefined8 *)(this + 0x4e0) = puVar1[2];
      *(undefined8 *)(this + 0x510) = *(undefined8 *)(pMVar2 + 0x10);
      *(undefined8 *)(this + 0x4e8) = puVar1[3];
      *(undefined8 *)(this + 0x518) = *(undefined8 *)(pMVar2 + 0x18);
      *(undefined8 *)(this + 0x4f0) = puVar1[4];
      *(undefined8 *)(this + 0x520) = *(undefined8 *)(pMVar2 + 0x20);
      *(undefined8 *)(this + 0x4f8) = puVar1[5];
      *(undefined8 *)(this + 0x528) = *(undefined8 *)(pMVar2 + 0x28);
    }
    else {
      uVar9 = *puVar1;
      *(undefined8 *)(this + 0x4d8) = puVar1[1];
      *(undefined8 *)(this + 0x4d0) = uVar9;
      uVar9 = *(undefined8 *)pMVar2;
      *(undefined8 *)(this + 0x508) = *(undefined8 *)(pMVar2 + 8);
      *(undefined8 *)(this + 0x500) = uVar9;
      uVar9 = puVar1[2];
      *(undefined8 *)(this + 0x4e8) = puVar1[3];
      *(undefined8 *)(this + 0x4e0) = uVar9;
      uVar9 = *(undefined8 *)(pMVar2 + 0x10);
      *(undefined8 *)(this + 0x518) = *(undefined8 *)(pMVar2 + 0x18);
      *(undefined8 *)(this + 0x510) = uVar9;
      uVar9 = puVar1[4];
      *(undefined8 *)(this + 0x4f8) = puVar1[5];
      *(undefined8 *)(this + 0x4f0) = uVar9;
      uVar9 = *(undefined8 *)(pMVar2 + 0x20);
      *(undefined8 *)(this + 0x528) = *(undefined8 *)(pMVar2 + 0x28);
      *(undefined8 *)(this + 0x520) = uVar9;
    }
    iVar4 = FX_L1_Runtime_SetPD(1,3);
    if (iVar4 != 0) {
      std::__ostream_insert<char,std::char_traits<char>>
                ((ostream *)&std::cout,"[ERROR] marvin_robot: Failed to set body PD gains.",0x32);
      plVar8 = *(long **)(close + *(long *)(std::cout + -0x18));
      if (plVar8 == (long *)0x0) goto LAB_001a98b0;
      if ((char)plVar8[7] == '\0') {
        std::ctype<char>::_M_widen_init();
        if (*(code **)(*plVar8 + 0x30) != std::ctype<char>::do_widen) {
          (**(code **)(*plVar8 + 0x30))(plVar8,10);
        }
      }
      std::ostream::put(-0x10);
      std::ostream::flush();
    }
    usleep(5000);
    puVar5 = &__stack_chk_guard;
    lVar7 = lVar3 - ___stack_chk_guard;
    puVar6 = (undefined *)0x0;
    if (lVar7 == 0) {
      return;
    }
  }
  else {
    std::__ostream_insert<char,std::char_traits<char>>
              ((ostream *)&std::cout,
               "[ERROR] marvin_robot: K and D must have exactly 7 elements each.",0x40);
    plVar8 = *(long **)(close + *(long *)(std::cout + -0x18));
    if (plVar8 == (long *)0x0) {
LAB_001a98b0:
                    /* WARNING: Subroutine does not return */
      std::__throw_bad_cast();
    }
    if ((char)plVar8[7] == '\0') {
      std::ctype<char>::_M_widen_init();
      if (*(code **)(*plVar8 + 0x30) != std::ctype<char>::do_widen) {
        (**(code **)(*plVar8 + 0x30))(plVar8,10);
      }
    }
    puVar5 = (undefined *)std::ostream::put(-0x10);
    puVar6 = &__stack_chk_guard;
    lVar7 = 0;
    if (lVar3 == ___stack_chk_guard) {
      std::ostream::flush();
      return;
    }
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(puVar5,puVar6,lVar7);
}

