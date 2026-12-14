// rea decompile_all
// name: MarvinRobot::GetState
// address: 0x1a8f20
// body: available
// range: 0x1a8f20-0x1a8f83 inclusive
// non_contiguous: false
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an analyzable body return null; other decompiler failures remain explicit.
// pseudocode: provider-specific; not original source


/* MarvinRobot::GetState(int (&) [6]) const */

void __thiscall MarvinRobot::GetState(MarvinRobot *this,int *param_1)

{
  MarvinRobot MVar1;
  int iVar2;
  int iVar3;
  
  if (this[0x630] == (MarvinRobot)0x0) {
    iVar3 = 0;
    *param_1 = 0;
  }
  else {
    *param_1 = *(int *)(this + 0x648);
    iVar3 = *(int *)(this + 0x64c);
  }
  MVar1 = this[0x632];
  iVar2 = 0;
  param_1[1] = iVar3;
  if (MVar1 != (MarvinRobot)0x0) {
    iVar2 = *(int *)(this + 0x654);
  }
  MVar1 = this[0x631];
  iVar3 = 0;
  param_1[2] = iVar2;
  if (MVar1 != (MarvinRobot)0x0) {
    iVar3 = *(int *)(this + 0x650);
  }
  MVar1 = this[0x633];
  iVar2 = 0;
  param_1[3] = iVar3;
  if (MVar1 != (MarvinRobot)0x0) {
    iVar2 = *(int *)(this + 0x658);
  }
  param_1[4] = iVar2;
  param_1[5] = 0;
  return;
}

