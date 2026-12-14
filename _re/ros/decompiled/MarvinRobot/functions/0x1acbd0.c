// rea decompile_all
// name: MarvinRobot::ReadState_lift
// address: 0x1acbd0
// body: available
// range: 0x1acbd0-0x1acdfb inclusive
// non_contiguous: false
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Ghidra Listing reports a terminal call at 0x1acdf8 to 0x120ec0 <EXTERNAL>::__stack_chk_fail (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an analyzable body return null; other decompiler failures remain explicit.
// pseudocode: provider-specific; not original source


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* MarvinRobot::ReadState_lift(std::vector<float, std::allocator<float> >&, std::vector<float,
   std::allocator<float> >&, std::vector<float, std::allocator<float> >&) */

void __thiscall
MarvinRobot::ReadState_lift(MarvinRobot *this,vector *param_1,vector *param_2,vector *param_3)

{
  long lVar1;
  float *pfVar2;
  long lVar3;
  ushort uVar4;
  ushort uVar5;
  long lVar6;
  undefined4 *puVar7;
  undefined4 *puVar8;
  undefined8 uVar9;
  float local_c;
  long local_8;
  
  local_8 = ___stack_chk_guard;
  lVar6 = FX_L1_Fbk_GetRT(0);
  if (lVar6 == 0) {
    uVar9 = 0;
    goto LAB_001acd28;
  }
  lVar1 = *(long *)param_1;
  lVar3 = *(long *)(param_1 + 8);
  uVar4 = *(ushort *)(lVar6 + 0x3b2);
  uVar5 = *(ushort *)(lVar6 + 0x3b0);
  *(undefined4 *)(this + 0x644) = *(undefined4 *)(lVar6 + 0x3b4);
  *(uint *)(this + 0x658) = (uint)uVar5;
  *(uint *)(this + 0x66c) = (uint)uVar4;
  uVar9 = *(undefined8 *)(lVar6 + 0x3c4);
  if (lVar1 != lVar3) {
    *(long *)(param_1 + 8) = lVar1;
  }
  if (*(long *)param_2 != *(long *)(param_2 + 8)) {
    *(long *)(param_2 + 8) = *(long *)param_2;
  }
  if (*(long *)param_3 != *(long *)(param_3 + 8)) {
    *(long *)(param_3 + 8) = *(long *)param_3;
  }
  pfVar2 = *(float **)(param_1 + 8);
  local_c = (float)uVar9 * 0.001;
  if (pfVar2 == *(float **)(param_1 + 0x10)) {
    std::vector<float,std::allocator<float>>::_M_realloc_insert<float>
              ((vector<float,std::allocator<float>> *)param_1,pfVar2,&local_c);
    puVar7 = *(undefined4 **)(param_2 + 8);
    if (puVar7 == *(undefined4 **)(param_2 + 0x10)) goto LAB_001acd78;
LAB_001acca0:
    *puVar7 = 0;
    *(undefined4 **)(param_2 + 8) = puVar7 + 1;
    puVar7 = *(undefined4 **)(param_3 + 8);
    puVar8 = *(undefined4 **)(param_3 + 0x10);
    if (puVar8 != puVar7) goto LAB_001accb8;
LAB_001acd98:
    local_c = 0.0;
    std::vector<float,std::allocator<float>>::_M_realloc_insert<float>
              ((vector<float,std::allocator<float>> *)param_3,puVar8,&local_c);
  }
  else {
    *pfVar2 = local_c;
    *(float **)(param_1 + 8) = pfVar2 + 1;
    puVar7 = *(undefined4 **)(param_2 + 8);
    if (puVar7 != *(undefined4 **)(param_2 + 0x10)) goto LAB_001acca0;
LAB_001acd78:
    local_c = 0.0;
    std::vector<float,std::allocator<float>>::_M_realloc_insert<float>
              ((vector<float,std::allocator<float>> *)param_2,puVar7,&local_c);
    puVar7 = *(undefined4 **)(param_3 + 8);
    puVar8 = *(undefined4 **)(param_3 + 0x10);
    if (puVar8 == puVar7) goto LAB_001acd98;
LAB_001accb8:
    *puVar7 = 0;
    *(undefined4 **)(param_3 + 8) = puVar7 + 1;
  }
  pfVar2 = *(float **)(param_1 + 8);
  local_c = (float)((ulong)uVar9 >> 0x20) * 0.001;
  if (pfVar2 == *(float **)(param_1 + 0x10)) {
    std::vector<float,std::allocator<float>>::_M_realloc_insert<float>
              ((vector<float,std::allocator<float>> *)param_1,pfVar2,&local_c);
    puVar7 = *(undefined4 **)(param_2 + 8);
    if (puVar7 == *(undefined4 **)(param_2 + 0x10)) goto LAB_001acdc8;
LAB_001acd04:
    *puVar7 = 0;
    *(undefined4 **)(param_2 + 8) = puVar7 + 1;
    puVar7 = *(undefined4 **)(param_3 + 8);
    if (puVar7 != *(undefined4 **)(param_3 + 0x10)) goto LAB_001acd1c;
LAB_001acde8:
    local_c = 0.0;
    std::vector<float,std::allocator<float>>::_M_realloc_insert<float>
              ((vector<float,std::allocator<float>> *)param_3,puVar7,&local_c);
  }
  else {
    *pfVar2 = local_c;
    *(float **)(param_1 + 8) = pfVar2 + 1;
    puVar7 = *(undefined4 **)(param_2 + 8);
    if (puVar7 != *(undefined4 **)(param_2 + 0x10)) goto LAB_001acd04;
LAB_001acdc8:
    local_c = 0.0;
    std::vector<float,std::allocator<float>>::_M_realloc_insert<float>
              ((vector<float,std::allocator<float>> *)param_2,puVar7,&local_c);
    puVar7 = *(undefined4 **)(param_3 + 8);
    if (puVar7 == *(undefined4 **)(param_3 + 0x10)) goto LAB_001acde8;
LAB_001acd1c:
    local_c = 0.0;
    *puVar7 = 0;
    *(undefined4 **)(param_3 + 8) = puVar7 + 1;
  }
  uVar9 = 1;
LAB_001acd28:
  if (local_8 - ___stack_chk_guard == 0) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(uVar9,&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
}

