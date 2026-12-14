// rea decompile_all
// name: MarvinRobot::sdk_read_canB
// address: 0x1a9eb0
// body: available
// range: 0x1a9eb0-0x1a9f6b inclusive
// non_contiguous: false
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Ghidra Listing reports a terminal call at 0x1a9f68 to 0x120ec0 <EXTERNAL>::__stack_chk_fail (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an analyzable body return null; other decompiler failures remain explicit.
// pseudocode: provider-specific; not original source


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* MarvinRobot::sdk_read_canB(can_frame&) */

void __thiscall MarvinRobot::sdk_read_canB(MarvinRobot *this,can_frame *param_1)

{
  uint uVar1;
  int iVar2;
  undefined8 uVar3;
  undefined4 local_50;
  undefined4 uStack_4c;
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
  uStack_40 = 0;
  local_48 = 0;
  uStack_30 = 0;
  uStack_38 = 0;
  local_50 = 1;
  uStack_4c = 0;
  uStack_20 = 0;
  local_28 = 0;
  uStack_10 = 0;
  uStack_18 = 0;
  iVar2 = FX_L1_Terminal_GetData(1,0,&local_50,&local_48,&uStack_4c);
  uVar3 = 0;
  if (4 < iVar2) {
    uVar1 = iVar2 - 4;
    *(undefined4 *)param_1 = (undefined4)local_48;
    if (8 < (uVar1 & 0xff)) {
      uVar1 = 8;
    }
    param_1[4] = SUB41(uVar1,0);
    memcpy(param_1 + 8,(void *)((long)&local_48 + 4),(ulong)uVar1 & 0xff);
    uVar3 = 1;
  }
  if (local_8 - ___stack_chk_guard == 0) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(uVar3,&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
}

