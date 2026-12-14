// rea decompile_all
// name: MarvinRobot::GetState
// address: 0x1a8f84
// body: available
// range: 0x1a8f84-0x1a9087 inclusive
// non_contiguous: false
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an analyzable body return null; other decompiler failures remain explicit.
// pseudocode: provider-specific; not original source


/* MarvinRobot::GetState(int (&) [6], int (&) [6], int (&) [6]) const */

void __thiscall MarvinRobot::GetState(MarvinRobot *this,int *param_1,int *param_2,int *param_3)

{
  MarvinRobot MVar1;
  MarvinRobot MVar2;
  MarvinRobot MVar3;
  MarvinRobot MVar4;
  int iVar5;
  int iVar6;
  
  MVar1 = this[0x630];
  if (MVar1 == (MarvinRobot)0x0) {
    iVar5 = 0;
    *param_1 = 0;
  }
  else {
    *param_1 = *(int *)(this + 0x648);
    iVar5 = *(int *)(this + 0x64c);
  }
  MVar2 = this[0x631];
  iVar6 = 0;
  param_1[1] = iVar5;
  if (MVar2 != (MarvinRobot)0x0) {
    iVar6 = *(int *)(this + 0x650);
  }
  MVar3 = this[0x632];
  iVar5 = 0;
  param_1[2] = iVar6;
  if (MVar3 != (MarvinRobot)0x0) {
    iVar5 = *(int *)(this + 0x654);
  }
  MVar4 = this[0x633];
  iVar6 = 0;
  param_1[3] = iVar5;
  if (MVar4 != (MarvinRobot)0x0) {
    iVar6 = *(int *)(this + 0x658);
  }
  param_1[4] = iVar6;
  param_1[5] = 0;
  if (MVar1 == (MarvinRobot)0x0) {
    iVar5 = 0;
    *param_2 = 0;
  }
  else {
    *param_2 = *(int *)(this + 0x65c);
    iVar5 = *(int *)(this + 0x660);
  }
  param_2[1] = iVar5;
  iVar5 = 0;
  if (MVar2 != (MarvinRobot)0x0) {
    iVar5 = *(int *)(this + 0x664);
  }
  param_2[2] = iVar5;
  iVar5 = 0;
  if (MVar3 != (MarvinRobot)0x0) {
    iVar5 = *(int *)(this + 0x668);
  }
  param_2[3] = iVar5;
  iVar5 = 0;
  if (MVar4 != (MarvinRobot)0x0) {
    iVar5 = *(int *)(this + 0x66c);
  }
  param_2[4] = iVar5;
  param_2[5] = 0;
  if (MVar1 == (MarvinRobot)0x0) {
    iVar5 = 0;
    *param_3 = 0;
  }
  else {
    *param_3 = *(int *)(this + 0x634);
    iVar5 = *(int *)(this + 0x638);
  }
  param_3[1] = iVar5;
  iVar5 = 0;
  if (MVar2 != (MarvinRobot)0x0) {
    iVar5 = *(int *)(this + 0x63c);
  }
  param_3[2] = iVar5;
  iVar5 = 0;
  if (MVar3 != (MarvinRobot)0x0) {
    iVar5 = *(int *)(this + 0x640);
  }
  param_3[3] = iVar5;
  iVar5 = 0;
  if (MVar4 != (MarvinRobot)0x0) {
    iVar5 = *(int *)(this + 0x644);
  }
  param_3[4] = iVar5;
  return;
}

