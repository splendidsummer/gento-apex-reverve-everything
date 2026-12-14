// rea decompile_all
// name: MarvinRobot::set_speed_body
// address: 0x1a99c0
// body: available
// range: 0x1a99c0-0x1a9ab7 inclusive
// non_contiguous: false
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Ghidra Listing reports a terminal call at 0x1a9a20 to 0x121850 <EXTERNAL>::usleep (external=false, thunk=true, hasNoReturn=false); fallthrough is excluded by Ghidra's flow model. The reason for the terminal flow is not established by this observation.; Ghidra Listing reports a terminal call at 0x1a9a7c to 0x121850 <EXTERNAL>::usleep (external=false, thunk=true, hasNoReturn=false); fallthrough is excluded by Ghidra's flow model. The reason for the terminal flow is not established by this observation.; Ghidra Listing reports a terminal call at 0x1a9ab4 to 0x1218b0 <EXTERNAL>::std::__throw_bad_cast (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an analyzable body return null; other decompiler failures remain explicit.
// pseudocode: provider-specific; not original source


/* MarvinRobot::set_speed_body(int, int) */

int __thiscall MarvinRobot::set_speed_body(MarvinRobot *this,int param_1,int param_2)

{
  int iVar1;
  int iVar2;
  long *plVar3;
  
  iVar1 = FX_L1_Runtime_SetSpeedRatio((double)param_1,(double)param_2,1,3);
  iVar2 = FX_L1_Runtime_SetSpeedRatio((double)param_1,(double)param_2,1,4);
  if (iVar1 == 0 && iVar2 == 0) {
    iVar1 = usleep(5000);
    return iVar1;
  }
  std::__ostream_insert<char,std::char_traits<char>>
            ((ostream *)&std::cout,"[ERROR] marvin_robot: Failed to set body speed ratio.",0x35);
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
  iVar1 = usleep(5000);
  return iVar1;
}

