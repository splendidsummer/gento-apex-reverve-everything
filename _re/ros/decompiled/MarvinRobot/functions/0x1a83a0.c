// rea decompile_all
// name: MarvinRobot::init_tool_dyna
// address: 0x1a83a0
// body: available
// range: 0x1a83a0-0x1a83eb inclusive
// non_contiguous: false
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an analyzable body return null; other decompiler failures remain explicit.
// pseudocode: provider-specific; not original source


/* MarvinRobot::init_tool_dyna(double*, double*) */

bool __thiscall MarvinRobot::init_tool_dyna(MarvinRobot *this,double *param_1,double *param_2)

{
  int iVar1;
  int iVar2;
  
  iVar1 = FX_L1_Runtime_SetToolD(1,0,param_1);
  iVar2 = FX_L1_Runtime_SetToolD(1,1,param_2);
  return iVar1 == 0 && iVar2 == 0;
}

