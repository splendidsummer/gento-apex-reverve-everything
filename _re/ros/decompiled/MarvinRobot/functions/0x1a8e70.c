// rea decompile_all
// name: MarvinRobot::servo_off
// address: 0x1a8e70
// body: available
// range: 0x1a8e70-0x1a8f1b inclusive
// non_contiguous: false
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Ghidra Listing reports a terminal call at 0x1a8eb0 to 0x121850 <EXTERNAL>::usleep (external=false, thunk=true, hasNoReturn=false); fallthrough is excluded by Ghidra's flow model. The reason for the terminal flow is not established by this observation.; Ghidra Listing reports a terminal call at 0x1a8f18 to 0x121850 <EXTERNAL>::usleep (external=false, thunk=true, hasNoReturn=false); fallthrough is excluded by Ghidra's flow model. The reason for the terminal flow is not established by this observation.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an analyzable body return null; other decompiler failures remain explicit.
// pseudocode: provider-specific; not original source


/* MarvinRobot::servo_off() */

int __thiscall MarvinRobot::servo_off(MarvinRobot *this)

{
  MarvinRobot MVar1;
  int iVar2;
  
  if (this[0x630] == (MarvinRobot)0x0) {
    MVar1 = this[0x632];
  }
  else {
    FX_L1_State_SwitchToIdle(0,2000);
    FX_L1_State_SwitchToIdle(1,2000);
    MVar1 = this[0x632];
  }
  if (MVar1 == (MarvinRobot)0x0) {
    MVar1 = this[0x633];
  }
  else {
    FX_L1_State_SwitchToIdle(3,2000);
    MVar1 = this[0x633];
  }
  if (MVar1 == (MarvinRobot)0x0) {
    MVar1 = this[0x631];
  }
  else {
    FX_L1_State_SwitchToIdle(4,2000);
    MVar1 = this[0x631];
  }
  if (MVar1 != (MarvinRobot)0x0) {
    FX_L1_State_SwitchToIdle(2,2000);
    iVar2 = usleep(100000);
    return iVar2;
  }
  iVar2 = usleep(100000);
  return iVar2;
}

