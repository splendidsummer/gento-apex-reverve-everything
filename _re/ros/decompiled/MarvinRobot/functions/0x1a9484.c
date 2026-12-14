// rea decompile_all
// name: MarvinRobot::SetKDB
// address: 0x1a9484
// body: available
// range: 0x1a9484-0x1a9617 inclusive
// non_contiguous: false
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Ghidra Listing reports a terminal call at 0x1a94fc to 0x1212d0 <EXTERNAL>::std::ostream::flush (external=false, thunk=true, hasNoReturn=false); fallthrough is excluded by Ghidra's flow model. The reason for the terminal flow is not established by this observation.; Ghidra Listing reports a terminal call at 0x1a9614 to 0x1218b0 <EXTERNAL>::std::__throw_bad_cast (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an analyzable body return null; other decompiler failures remain explicit.
// pseudocode: provider-specific; not original source


/* MarvinRobot::SetKDB(std::vector<double, std::allocator<double> >&, std::vector<double,
   std::allocator<double> >&) */

void __thiscall MarvinRobot::SetKDB(MarvinRobot *this,vector *param_1,vector *param_2)

{
  undefined8 *puVar1;
  MarvinRobot *pMVar2;
  long *plVar3;
  undefined8 uVar4;
  
  puVar1 = *(undefined8 **)param_1;
  if ((*(long *)(param_1 + 8) - (long)puVar1 == 0x38) &&
     (pMVar2 = *(MarvinRobot **)param_2, *(long *)(param_2 + 8) - (long)pMVar2 == 0x38)) {
    if ((pMVar2 + 0x10 <= this + 0x460 || this + 0x4a8 <= pMVar2) &&
        (MarvinRobot *)0x38 < this + 0x460 + (0x30 - (long)puVar1)) {
      uVar4 = *puVar1;
      *(undefined8 *)(this + 0x468) = puVar1[1];
      *(undefined8 *)(this + 0x460) = uVar4;
      uVar4 = *(undefined8 *)pMVar2;
      *(undefined8 *)(this + 0x4a0) = *(undefined8 *)(pMVar2 + 8);
      *(undefined8 *)(this + 0x498) = uVar4;
      uVar4 = puVar1[2];
      *(undefined8 *)(this + 0x478) = puVar1[3];
      *(undefined8 *)(this + 0x470) = uVar4;
      uVar4 = *(undefined8 *)(pMVar2 + 0x10);
      *(undefined8 *)(this + 0x4b0) = *(undefined8 *)(pMVar2 + 0x18);
      *(undefined8 *)(this + 0x4a8) = uVar4;
      uVar4 = puVar1[4];
      *(undefined8 *)(this + 0x488) = puVar1[5];
      *(undefined8 *)(this + 0x480) = uVar4;
      uVar4 = *(undefined8 *)(pMVar2 + 0x20);
      *(undefined8 *)(this + 0x4c0) = *(undefined8 *)(pMVar2 + 0x28);
      *(undefined8 *)(this + 0x4b8) = uVar4;
      *(undefined8 *)(this + 0x490) = puVar1[6];
      *(undefined8 *)(this + 0x4c8) = *(undefined8 *)(pMVar2 + 0x30);
      return;
    }
    *(undefined8 *)(this + 0x460) = *puVar1;
    *(undefined8 *)(this + 0x498) = *(undefined8 *)pMVar2;
    *(undefined8 *)(this + 0x468) = puVar1[1];
    *(undefined8 *)(this + 0x4a0) = *(undefined8 *)(pMVar2 + 8);
    *(undefined8 *)(this + 0x470) = puVar1[2];
    *(undefined8 *)(this + 0x4a8) = *(undefined8 *)(pMVar2 + 0x10);
    *(undefined8 *)(this + 0x478) = puVar1[3];
    *(undefined8 *)(this + 0x4b0) = *(undefined8 *)(pMVar2 + 0x18);
    *(undefined8 *)(this + 0x480) = puVar1[4];
    *(undefined8 *)(this + 0x4b8) = *(undefined8 *)(pMVar2 + 0x20);
    *(undefined8 *)(this + 0x488) = puVar1[5];
    *(undefined8 *)(this + 0x4c0) = *(undefined8 *)(pMVar2 + 0x28);
    *(undefined8 *)(this + 0x490) = puVar1[6];
    *(undefined8 *)(this + 0x4c8) = *(undefined8 *)(pMVar2 + 0x30);
    return;
  }
  std::__ostream_insert<char,std::char_traits<char>>
            ((ostream *)&std::cout,
             "[ERROR] marvin_robot: K and D must have exactly 6 elements each.",0x40);
  plVar3 = *(long **)(close + *(long *)(std::cout + -0x18));
  if (plVar3 != (long *)0x0) {
    if ((char)plVar3[7] == '\0') {
      std::ctype<char>::_M_widen_init();
      if (*(code **)(*plVar3 + 0x30) != std::ctype<char>::do_widen) {
        (**(code **)(*plVar3 + 0x30))(plVar3,10);
      }
    }
    std::ostream::put(-0x10);
    std::ostream::flush();
    return;
  }
                    /* WARNING: Subroutine does not return */
  std::__throw_bad_cast();
}

