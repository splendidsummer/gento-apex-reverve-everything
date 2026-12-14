// rea decompile_all
// name: MarvinRobot::~MarvinRobot
// address: 0x1a9b84
// body: available
// range: 0x1a9b84-0x1a9cd7 inclusive
// non_contiguous: false
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Ghidra Listing reports a terminal call at 0x1a9c18 to 0x121690 <EXTERNAL>::operator.delete (external=false, thunk=true, hasNoReturn=false); fallthrough is excluded by Ghidra's flow model. The reason for the terminal flow is not established by this observation.; Ghidra Listing reports a terminal call at 0x1a9cd0 to 0x120de0 <EXTERNAL>::std::terminate (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Ghidra Listing reports a terminal call at 0x1a9cd4 to 0x1218b0 <EXTERNAL>::std::__throw_bad_cast (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an analyzable body return null; other decompiler failures remain explicit.
// pseudocode: provider-specific; not original source


/* MarvinRobot::~MarvinRobot() */

void __thiscall MarvinRobot::~MarvinRobot(MarvinRobot *this)

{
  long *plVar1;
  
  this[0x35c] = (MarvinRobot)0x1;
  if (*(long *)(this + 0x360) != 0) {
    std::thread::join();
  }
  if (*(long *)(this + 0x368) != 0) {
    std::thread::join();
  }
  if (-1 < *(int *)(this + 0x354)) {
    close(*(int *)(this + 0x354));
    *(undefined4 *)(this + 0x354) = 0xffffffff;
  }
  if (-1 < *(int *)(this + 0x358)) {
    close(*(int *)(this + 0x358));
    *(undefined4 *)(this + 0x358) = 0xffffffff;
  }
  if (this[0x350] != (MarvinRobot)0x0) {
    this[0x350] = (MarvinRobot)0x0;
    FX_L1_System_Unlink();
    std::__ostream_insert<char,std::char_traits<char>>
              ((ostream *)&std::cout,"[INFO] marvin_robot: Disconnected from robot controller.",0x38
              );
    plVar1 = *(long **)(close + *(long *)(std::cout + -0x18));
    if (plVar1 == (long *)0x0) {
                    /* WARNING: Subroutine does not return */
      std::__throw_bad_cast();
    }
    if ((char)plVar1[7] == '\0') {
      std::ctype<char>::_M_widen_init();
      if (*(code **)(*plVar1 + 0x30) != std::ctype<char>::do_widen) {
        (**(code **)(*plVar1 + 0x30))(plVar1,10);
      }
    }
    std::ostream::put(-0x10);
    std::ostream::flush();
  }
  if ((*(long *)(this + 0x368) == 0) && (*(long *)(this + 0x360) == 0)) {
    if (*(MarvinRobot **)(this + 0x330) == this + 0x340) {
      return;
    }
    operator_delete(*(MarvinRobot **)(this + 0x330),*(long *)(this + 0x340) + 1);
    return;
  }
                    /* WARNING: Subroutine does not return */
  std::terminate();
}

