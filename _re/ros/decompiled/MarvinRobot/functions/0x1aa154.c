// rea decompile_all
// name: MarvinRobot::sdk_write_canA
// address: 0x1aa154
// body: available
// range: 0x1aa154-0x1aa1fb inclusive
// non_contiguous: false
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Ghidra Listing reports a terminal call at 0x1aa1f8 to 0x120ec0 <EXTERNAL>::__stack_chk_fail (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an analyzable body return null; other decompiler failures remain explicit.
// pseudocode: provider-specific; not original source


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* MarvinRobot::sdk_write_canA(can_frame const&) */

void __thiscall MarvinRobot::sdk_write_canA(MarvinRobot *this,can_frame *param_1)

{
  can_frame cVar1;
  int iVar2;
  undefined4 local_4c;
  undefined8 local_48;
  undefined8 uStack_40;
  undefined8 uStack_38;
  undefined8 uStack_30;
  undefined8 local_28;
  undefined8 uStack_20;
  undefined8 uStack_18;
  undefined8 uStack_10;
  long local_8;
  
  local_8 = ___stack_chk_guard;
  cVar1 = param_1[4];
  uStack_40 = 0;
  uStack_30 = 0;
  uStack_38 = 0;
  uStack_20 = 0;
  local_28 = 0;
  uStack_10 = 0;
  uStack_18 = 0;
  local_48 = (ulong)*(uint *)param_1;
  __memcpy_chk((long)&local_48 + 4,param_1 + 8,cVar1,0x3c);
  local_4c = 0;
  iVar2 = FX_L1_Terminal_SetData(0,1,0,&local_48,(byte)cVar1 + 4,&local_4c);
  if (local_8 - ___stack_chk_guard == 0) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(iVar2 == 0,&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
}

