// rea decompile_all
// name: MarvinRobot::SetModeTargets
// address: 0x1a8860
// body: available
// range: 0x1a8860-0x1a8933 inclusive
// non_contiguous: false
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Ghidra Listing reports a terminal call at 0x1a88f0 to 0x1212d0 <EXTERNAL>::std::ostream::flush (external=false, thunk=true, hasNoReturn=false); fallthrough is excluded by Ghidra's flow model. The reason for the terminal flow is not established by this observation.; Ghidra Listing reports a terminal call at 0x1a8930 to 0x1218b0 <EXTERNAL>::std::__throw_bad_cast (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an analyzable body return null; other decompiler failures remain explicit.
// pseudocode: provider-specific; not original source


/* MarvinRobot::SetModeTargets(int, std::vector<long, std::allocator<long> > const&) */

void __thiscall MarvinRobot::SetModeTargets(MarvinRobot *this,int param_1,vector *param_2)

{
  undefined8 *puVar1;
  undefined8 uVar2;
  long *plVar3;
  undefined8 uVar4;
  undefined8 uVar5;
  
  puVar1 = *(undefined8 **)param_2;
  if ((ulong)(*(long *)(param_2 + 8) - (long)puVar1) < 0x19) {
    std::__ostream_insert<char,std::char_traits<char>>
              ((ostream *)&std::cout,
               "[ERROR] marvin_robot: mode target config must have arm, head, body, lift.",0x49);
    plVar3 = *(long **)(close + *(long *)(std::cout + -0x18));
    if (plVar3 == (long *)0x0) {
                    /* WARNING: Subroutine does not return */
      std::__throw_bad_cast();
    }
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
  uVar5 = puVar1[1];
  uVar4 = *puVar1;
  uVar2 = CONCAT44((int)puVar1[3],(int)puVar1[2]);
  if (param_1 == 1) {
    *(undefined8 *)(this + 0x618) = uVar2;
    *(ulong *)(this + 0x610) = CONCAT44((int)uVar5,(int)uVar4);
    return;
  }
  if (param_1 == 3) {
    *(undefined8 *)(this + 0x628) = uVar2;
    *(ulong *)(this + 0x620) = CONCAT44((int)uVar5,(int)uVar4);
    return;
  }
  return;
}

