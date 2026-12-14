// rea decompile_all
// name: MarvinRobotNode::Shutdown
// address: 0x13dc10
// body: available
// range: 0x13dc10-0x13dcf3 inclusive
// non_contiguous: false
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Ghidra Listing reports a terminal call at 0x13dc80 to 0x1212d0 <EXTERNAL>::std::ostream::flush (external=false, thunk=true, hasNoReturn=false); fallthrough is excluded by Ghidra's flow model. The reason for the terminal flow is not established by this observation.; Ghidra Listing reports a terminal call at 0x13dcf0 to 0x1218b0 <EXTERNAL>::std::__throw_bad_cast (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an analyzable body return null; other decompiler failures remain explicit.
// pseudocode: provider-specific; not original source


/* MarvinRobotNode::Shutdown() */

void __thiscall MarvinRobotNode::Shutdown(MarvinRobotNode *this)

{
  char cVar1;
  char *pcVar2;
  long lVar3;
  long *plVar4;
  
  if ((*(MarvinRobot **)(this + 0x428) == (MarvinRobot *)0x0) ||
     (cVar1 = MarvinRobot::is_connected(*(MarvinRobot **)(this + 0x428)), cVar1 == '\0')) {
    pcVar2 = "Robot not connected. No shutdown actions performed.";
    lVar3 = 0x33;
  }
  else {
    MarvinRobot::ClearFault(*(MarvinRobot **)(this + 0x428));
    MarvinRobot::servo_off(*(MarvinRobot **)(this + 0x428));
    MarvinRobot::ClearFault(*(MarvinRobot **)(this + 0x428));
    MarvinRobot::disconnect(*(MarvinRobot **)(this + 0x428));
    lVar3 = 0x4d;
    pcVar2 = "Shutdown complete. Robot servos turned off, faults cleared, and SDK unlinked.";
  }
  std::__ostream_insert<char,std::char_traits<char>>((ostream *)&std::cout,pcVar2,lVar3);
  plVar4 = *(long **)(close + *(long *)(std::cout + -0x18));
  if (plVar4 == (long *)0x0) {
                    /* WARNING: Subroutine does not return */
    std::__throw_bad_cast();
  }
  if ((char)plVar4[7] == '\0') {
    std::ctype<char>::_M_widen_init();
    if (*(code **)(*plVar4 + 0x30) != std::ctype<char>::do_widen) {
      (**(code **)(*plVar4 + 0x30))(plVar4,10);
    }
  }
  std::ostream::put(-0x10);
  std::ostream::flush();
  return;
}

