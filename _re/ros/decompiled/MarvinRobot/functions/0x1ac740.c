// rea decompile_all
// name: MarvinRobot::ReadState_head
// address: 0x1ac740
// body: available
// range: 0x1ac740-0x1ac8bb inclusive
// non_contiguous: false
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Ghidra Listing reports a terminal call at 0x1ac8b8 to 0x120ec0 <EXTERNAL>::__stack_chk_fail (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an analyzable body return null; other decompiler failures remain explicit.
// pseudocode: provider-specific; not original source


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* MarvinRobot::ReadState_head(std::vector<float, std::allocator<float> >&) */

void __thiscall MarvinRobot::ReadState_head(MarvinRobot *this,vector *param_1)

{
  ushort uVar1;
  ushort uVar2;
  long lVar3;
  float *pfVar4;
  float *pfVar5;
  undefined8 uVar6;
  float *pfVar7;
  float fVar8;
  double dVar9;
  float fVar10;
  float fVar11;
  double dVar12;
  float local_c;
  long local_8;
  
  local_8 = ___stack_chk_guard;
  lVar3 = FX_L1_Fbk_GetRT(0);
  if (lVar3 == 0) {
    uVar6 = 0;
    goto LAB_001ac828;
  }
  pfVar5 = *(float **)param_1;
  pfVar7 = *(float **)(param_1 + 8);
  uVar1 = *(ushort *)(lVar3 + 0x52);
  uVar2 = *(ushort *)(lVar3 + 0x50);
  fVar11 = *(float *)(lVar3 + 0x68);
  fVar8 = *(float *)(lVar3 + 0x6c);
  fVar10 = *(float *)(lVar3 + 0x70);
  *(undefined4 *)(this + 0x63c) = *(undefined4 *)(lVar3 + 0x54);
  *(uint *)(this + 0x650) = (uint)uVar2;
  *(uint *)(this + 0x664) = (uint)uVar1;
  if (pfVar5 != pfVar7) {
    *(float **)(param_1 + 8) = pfVar5;
  }
  pfVar7 = *(float **)(param_1 + 0x10);
  dVar9 = (double)fVar8 * 0.017453292519943295;
  dVar12 = (double)fVar11 * 0.017453292519943295;
  local_c = (float)dVar9;
  *(double *)(this + 600) = dVar9;
  *(double *)(this + 0x260) = dVar12;
  *(double *)(this + 0x268) = (double)fVar10 * 0.017453292519943295;
  if (pfVar5 == pfVar7) {
    std::vector<float,std::allocator<float>>::_M_realloc_insert<float>
              ((vector<float,std::allocator<float>> *)param_1,pfVar7,&local_c);
    pfVar4 = *(float **)(param_1 + 8);
    pfVar7 = *(float **)(param_1 + 0x10);
    local_c = (float)*(double *)(this + 0x260);
    if (pfVar4 == pfVar7) goto LAB_001ac880;
LAB_001ac800:
    pfVar5 = pfVar4 + 1;
    *pfVar4 = local_c;
    dVar9 = *(double *)(this + 0x268);
    *(float **)(param_1 + 8) = pfVar5;
    local_c = (float)dVar9;
    if (pfVar7 != pfVar5) goto LAB_001ac81c;
LAB_001ac8a8:
    std::vector<float,std::allocator<float>>::_M_realloc_insert<float>
              ((vector<float,std::allocator<float>> *)param_1,pfVar7,&local_c);
  }
  else {
    pfVar4 = pfVar5 + 1;
    *pfVar5 = local_c;
    *(float **)(param_1 + 8) = pfVar4;
    local_c = (float)dVar12;
    if (pfVar4 != pfVar7) goto LAB_001ac800;
LAB_001ac880:
    std::vector<float,std::allocator<float>>::_M_realloc_insert<float>
              ((vector<float,std::allocator<float>> *)param_1,pfVar7,&local_c);
    pfVar5 = *(float **)(param_1 + 8);
    pfVar7 = *(float **)(param_1 + 0x10);
    local_c = (float)*(double *)(this + 0x268);
    if (pfVar7 == pfVar5) goto LAB_001ac8a8;
LAB_001ac81c:
    *pfVar5 = local_c;
    *(float **)(param_1 + 8) = pfVar5 + 1;
  }
  uVar6 = 1;
LAB_001ac828:
  if (local_8 - ___stack_chk_guard == 0) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(uVar6,&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
}

