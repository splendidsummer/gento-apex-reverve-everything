// rea decompile_all
// name: MarvinRobot::ClearFault
// address: 0x1a9090
// body: available
// range: 0x1a9090-0x1a9207 inclusive
// non_contiguous: false
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Ghidra Listing reports a terminal call at 0x1a9204 to 0x120ec0 <EXTERNAL>::__stack_chk_fail (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an analyzable body return null; other decompiler failures remain explicit.
// pseudocode: provider-specific; not original source


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* MarvinRobot::ClearFault() */

bool __thiscall MarvinRobot::ClearFault(MarvinRobot *this)

{
  MarvinRobot MVar1;
  bool bVar2;
  int iVar3;
  int iVar4;
  undefined4 local_c;
  long local_8;
  
  local_8 = ___stack_chk_guard;
  local_c = 0;
  bVar2 = true;
  if (this[0x630] == (MarvinRobot)0x0) {
    MVar1 = this[0x632];
  }
  else {
    iVar4 = FX_L1_State_ResetError(0,1000,&local_c);
    usleep(100000);
    iVar3 = FX_L1_State_ResetError(1,1000,&local_c);
    bVar2 = iVar4 == 0 && iVar3 == 0;
    usleep(100000);
    MVar1 = this[0x632];
  }
  if (MVar1 == (MarvinRobot)0x0) {
    MVar1 = this[0x633];
  }
  else {
    iVar4 = FX_L1_State_ResetError(3,1000,&local_c);
    bVar2 = (bool)(bVar2 & iVar4 == 0);
    usleep(100000);
    MVar1 = this[0x633];
  }
  if (MVar1 == (MarvinRobot)0x0) {
    MVar1 = this[0x631];
  }
  else {
    iVar4 = FX_L1_State_ResetError(4,1000,&local_c);
    bVar2 = (bool)(bVar2 & iVar4 == 0);
    usleep(100000);
    MVar1 = this[0x631];
  }
  if (MVar1 != (MarvinRobot)0x0) {
    iVar4 = FX_L1_State_ResetError(2,1000,&local_c);
    bVar2 = (bool)(bVar2 & iVar4 == 0);
    usleep(100000);
  }
  if (local_8 - ___stack_chk_guard != 0) {
                    /* WARNING: Subroutine does not return */
    __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
  }
  return bVar2;
}

