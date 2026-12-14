// rea decompile_all
// name: MarvinRobot::ReadState_body
// address: 0x1ac160
// body: available
// range: 0x1ac160-0x1ac73b inclusive
// non_contiguous: false
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Ghidra Listing reports a terminal call at 0x1ac738 to 0x120ec0 <EXTERNAL>::__stack_chk_fail (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an analyzable body return null; other decompiler failures remain explicit.
// pseudocode: provider-specific; not original source


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* MarvinRobot::ReadState_body(std::vector<float, std::allocator<float> >&, std::vector<float,
   std::allocator<float> >&, std::vector<float, std::allocator<float> >&) */

void __thiscall
MarvinRobot::ReadState_body(MarvinRobot *this,vector *param_1,vector *param_2,vector *param_3)

{
  long lVar1;
  long lVar2;
  float *pfVar3;
  ushort uVar4;
  ushort uVar5;
  long lVar6;
  undefined8 uVar7;
  float *pfVar8;
  float local_6c;
  undefined8 local_68;
  undefined8 uStack_60;
  undefined8 local_58;
  undefined8 local_50;
  undefined8 local_48;
  undefined8 uStack_40;
  undefined8 local_38;
  undefined8 local_30;
  undefined8 local_28;
  undefined8 uStack_20;
  undefined8 uStack_18;
  undefined8 uStack_10;
  long local_8;
  
  local_8 = ___stack_chk_guard;
  lVar6 = FX_L1_Fbk_GetRT(0);
  if (lVar6 == 0) {
    uVar7 = 0;
    goto LAB_001ac550;
  }
  uVar4 = *(ushort *)(lVar6 + 0x326);
  uVar5 = *(ushort *)(lVar6 + 0x324);
  uStack_60 = *(undefined8 *)(lVar6 + 0x358);
  local_68 = *(undefined8 *)(lVar6 + 0x350);
  local_50 = *(undefined8 *)(lVar6 + 0x368);
  local_58 = *(undefined8 *)(lVar6 + 0x360);
  uStack_40 = *(undefined8 *)(lVar6 + 0x378);
  local_48 = *(undefined8 *)(lVar6 + 0x370);
  local_30 = *(undefined8 *)(lVar6 + 0x388);
  local_38 = *(undefined8 *)(lVar6 + 0x380);
  uStack_20 = *(undefined8 *)(lVar6 + 0x398);
  local_28 = *(undefined8 *)(lVar6 + 0x390);
  uStack_10 = *(undefined8 *)(lVar6 + 0x3a8);
  uStack_18 = *(undefined8 *)(lVar6 + 0x3a0);
  lVar1 = *(long *)param_1;
  lVar2 = *(long *)(param_1 + 8);
  *(undefined4 *)(this + 0x640) = *(undefined4 *)(lVar6 + 0x328);
  *(uint *)(this + 0x654) = (uint)uVar5;
  *(uint *)(this + 0x668) = (uint)uVar4;
  if (lVar1 != lVar2) {
    *(long *)(param_1 + 8) = lVar1;
  }
  if (*(long *)param_2 != *(long *)(param_2 + 8)) {
    *(long *)(param_2 + 8) = *(long *)param_2;
  }
  if (*(long *)param_3 != *(long *)(param_3 + 8)) {
    *(long *)(param_3 + 8) = *(long *)param_3;
  }
  pfVar8 = *(float **)(param_1 + 8);
  pfVar3 = *(float **)(param_1 + 0x10);
  local_6c = (float)((double)(float)local_68 * 0.017453292519943295);
  *(double *)(this + 0x2a0) = (double)(float)local_68 * 0.017453292519943295;
  if (pfVar8 == pfVar3) {
    std::vector<float,std::allocator<float>>::_M_realloc_insert<float>
              ((vector<float,std::allocator<float>> *)param_1,pfVar8,&local_6c);
  }
  else {
    *pfVar8 = local_6c;
    *(float **)(param_1 + 8) = pfVar8 + 1;
  }
  pfVar8 = *(float **)(param_2 + 8);
  pfVar3 = *(float **)(param_2 + 0x10);
  local_6c = (float)((double)(float)local_50 * 0.017453292519943295);
  *(double *)(this + 0x2d0) = (double)(float)local_50 * 0.017453292519943295;
  if (pfVar8 == pfVar3) {
    std::vector<float,std::allocator<float>>::_M_realloc_insert<float>
              ((vector<float,std::allocator<float>> *)param_2,pfVar8,&local_6c);
    pfVar8 = *(float **)(param_3 + 8);
    pfVar3 = *(float **)(param_3 + 0x10);
    local_6c = (float)local_38;
    *(double *)(this + 0x300) = (double)(float)local_38;
    if (pfVar8 == pfVar3) goto LAB_001ac5c0;
LAB_001ac288:
    *pfVar8 = (float)local_38;
    *(float **)(param_3 + 8) = pfVar8 + 1;
  }
  else {
    *pfVar8 = local_6c;
    *(float **)(param_2 + 8) = pfVar8 + 1;
    pfVar8 = *(float **)(param_3 + 8);
    pfVar3 = *(float **)(param_3 + 0x10);
    local_6c = (float)local_38;
    *(double *)(this + 0x300) = (double)(float)local_38;
    if (pfVar8 != pfVar3) goto LAB_001ac288;
LAB_001ac5c0:
    std::vector<float,std::allocator<float>>::_M_realloc_insert<float>
              ((vector<float,std::allocator<float>> *)param_3,pfVar8,&local_6c);
  }
  pfVar8 = *(float **)(param_1 + 8);
  pfVar3 = *(float **)(param_1 + 0x10);
  local_6c = (float)((double)local_68._4_4_ * 0.017453292519943295);
  *(double *)(this + 0x2a8) = (double)local_68._4_4_ * 0.017453292519943295;
  if (pfVar8 == pfVar3) {
    std::vector<float,std::allocator<float>>::_M_realloc_insert<float>
              ((vector<float,std::allocator<float>> *)param_1,pfVar8,&local_6c);
  }
  else {
    *pfVar8 = local_6c;
    *(float **)(param_1 + 8) = pfVar8 + 1;
  }
  pfVar8 = *(float **)(param_2 + 8);
  pfVar3 = *(float **)(param_2 + 0x10);
  local_6c = (float)((double)local_50._4_4_ * 0.017453292519943295);
  *(double *)(this + 0x2d8) = (double)local_50._4_4_ * 0.017453292519943295;
  if (pfVar8 == pfVar3) {
    std::vector<float,std::allocator<float>>::_M_realloc_insert<float>
              ((vector<float,std::allocator<float>> *)param_2,pfVar8,&local_6c);
    pfVar8 = *(float **)(param_3 + 8);
    pfVar3 = *(float **)(param_3 + 0x10);
    local_6c = local_38._4_4_;
    *(double *)(this + 0x308) = (double)local_38._4_4_;
    if (pfVar8 == pfVar3) goto LAB_001ac608;
LAB_001ac314:
    *pfVar8 = local_38._4_4_;
    *(float **)(param_3 + 8) = pfVar8 + 1;
  }
  else {
    *pfVar8 = local_6c;
    *(float **)(param_2 + 8) = pfVar8 + 1;
    pfVar8 = *(float **)(param_3 + 8);
    pfVar3 = *(float **)(param_3 + 0x10);
    local_6c = local_38._4_4_;
    *(double *)(this + 0x308) = (double)local_38._4_4_;
    if (pfVar8 != pfVar3) goto LAB_001ac314;
LAB_001ac608:
    std::vector<float,std::allocator<float>>::_M_realloc_insert<float>
              ((vector<float,std::allocator<float>> *)param_3,pfVar8,&local_6c);
  }
  pfVar8 = *(float **)(param_1 + 8);
  pfVar3 = *(float **)(param_1 + 0x10);
  local_6c = (float)((double)(float)uStack_60 * 0.017453292519943295);
  *(double *)(this + 0x2b0) = (double)(float)uStack_60 * 0.017453292519943295;
  if (pfVar8 == pfVar3) {
    std::vector<float,std::allocator<float>>::_M_realloc_insert<float>
              ((vector<float,std::allocator<float>> *)param_1,pfVar8,&local_6c);
  }
  else {
    *pfVar8 = local_6c;
    *(float **)(param_1 + 8) = pfVar8 + 1;
  }
  pfVar8 = *(float **)(param_2 + 8);
  pfVar3 = *(float **)(param_2 + 0x10);
  local_6c = (float)((double)(float)local_48 * 0.017453292519943295);
  *(double *)(this + 0x2e0) = (double)(float)local_48 * 0.017453292519943295;
  if (pfVar8 == pfVar3) {
    std::vector<float,std::allocator<float>>::_M_realloc_insert<float>
              ((vector<float,std::allocator<float>> *)param_2,pfVar8,&local_6c);
    pfVar8 = *(float **)(param_3 + 8);
    pfVar3 = *(float **)(param_3 + 0x10);
    local_6c = (float)local_30;
    *(double *)(this + 0x310) = (double)(float)local_30;
    if (pfVar8 == pfVar3) goto LAB_001ac650;
LAB_001ac3a0:
    *pfVar8 = (float)local_30;
    *(float **)(param_3 + 8) = pfVar8 + 1;
  }
  else {
    *pfVar8 = local_6c;
    *(float **)(param_2 + 8) = pfVar8 + 1;
    pfVar8 = *(float **)(param_3 + 8);
    pfVar3 = *(float **)(param_3 + 0x10);
    local_6c = (float)local_30;
    *(double *)(this + 0x310) = (double)(float)local_30;
    if (pfVar8 != pfVar3) goto LAB_001ac3a0;
LAB_001ac650:
    std::vector<float,std::allocator<float>>::_M_realloc_insert<float>
              ((vector<float,std::allocator<float>> *)param_3,pfVar8,&local_6c);
  }
  pfVar8 = *(float **)(param_1 + 8);
  pfVar3 = *(float **)(param_1 + 0x10);
  local_6c = (float)((double)uStack_60._4_4_ * 0.017453292519943295);
  *(double *)(this + 0x2b8) = (double)uStack_60._4_4_ * 0.017453292519943295;
  if (pfVar8 == pfVar3) {
    std::vector<float,std::allocator<float>>::_M_realloc_insert<float>
              ((vector<float,std::allocator<float>> *)param_1,pfVar8,&local_6c);
  }
  else {
    *pfVar8 = local_6c;
    *(float **)(param_1 + 8) = pfVar8 + 1;
  }
  pfVar8 = *(float **)(param_2 + 8);
  pfVar3 = *(float **)(param_2 + 0x10);
  local_6c = (float)((double)local_48._4_4_ * 0.017453292519943295);
  *(double *)(this + 0x2e8) = (double)local_48._4_4_ * 0.017453292519943295;
  if (pfVar8 == pfVar3) {
    std::vector<float,std::allocator<float>>::_M_realloc_insert<float>
              ((vector<float,std::allocator<float>> *)param_2,pfVar8,&local_6c);
    pfVar8 = *(float **)(param_3 + 8);
    pfVar3 = *(float **)(param_3 + 0x10);
    local_6c = local_30._4_4_;
    *(double *)(this + 0x318) = (double)local_30._4_4_;
    if (pfVar8 == pfVar3) goto LAB_001ac698;
LAB_001ac42c:
    *pfVar8 = local_30._4_4_;
    *(float **)(param_3 + 8) = pfVar8 + 1;
  }
  else {
    *pfVar8 = local_6c;
    *(float **)(param_2 + 8) = pfVar8 + 1;
    pfVar8 = *(float **)(param_3 + 8);
    pfVar3 = *(float **)(param_3 + 0x10);
    local_6c = local_30._4_4_;
    *(double *)(this + 0x318) = (double)local_30._4_4_;
    if (pfVar8 != pfVar3) goto LAB_001ac42c;
LAB_001ac698:
    std::vector<float,std::allocator<float>>::_M_realloc_insert<float>
              ((vector<float,std::allocator<float>> *)param_3,pfVar8,&local_6c);
  }
  pfVar8 = *(float **)(param_1 + 8);
  pfVar3 = *(float **)(param_1 + 0x10);
  local_6c = (float)((double)(float)local_58 * 0.017453292519943295);
  *(double *)(this + 0x2c0) = (double)(float)local_58 * 0.017453292519943295;
  if (pfVar8 == pfVar3) {
    std::vector<float,std::allocator<float>>::_M_realloc_insert<float>
              ((vector<float,std::allocator<float>> *)param_1,pfVar8,&local_6c);
  }
  else {
    *pfVar8 = local_6c;
    *(float **)(param_1 + 8) = pfVar8 + 1;
  }
  pfVar8 = *(float **)(param_2 + 8);
  pfVar3 = *(float **)(param_2 + 0x10);
  local_6c = (float)((double)(float)uStack_40 * 0.017453292519943295);
  *(double *)(this + 0x2f0) = (double)(float)uStack_40 * 0.017453292519943295;
  if (pfVar8 == pfVar3) {
    std::vector<float,std::allocator<float>>::_M_realloc_insert<float>
              ((vector<float,std::allocator<float>> *)param_2,pfVar8,&local_6c);
    pfVar8 = *(float **)(param_3 + 8);
    pfVar3 = *(float **)(param_3 + 0x10);
    local_6c = (float)local_28;
    *(double *)(this + 800) = (double)(float)local_28;
    if (pfVar8 == pfVar3) goto LAB_001ac6e0;
LAB_001ac4b8:
    *pfVar8 = (float)local_28;
    *(float **)(param_3 + 8) = pfVar8 + 1;
  }
  else {
    *pfVar8 = local_6c;
    *(float **)(param_2 + 8) = pfVar8 + 1;
    pfVar8 = *(float **)(param_3 + 8);
    pfVar3 = *(float **)(param_3 + 0x10);
    local_6c = (float)local_28;
    *(double *)(this + 800) = (double)(float)local_28;
    if (pfVar8 != pfVar3) goto LAB_001ac4b8;
LAB_001ac6e0:
    std::vector<float,std::allocator<float>>::_M_realloc_insert<float>
              ((vector<float,std::allocator<float>> *)param_3,pfVar8,&local_6c);
  }
  pfVar8 = *(float **)(param_1 + 8);
  pfVar3 = *(float **)(param_1 + 0x10);
  local_6c = (float)((double)local_58._4_4_ * 0.017453292519943295);
  *(double *)(this + 0x2c8) = (double)local_58._4_4_ * 0.017453292519943295;
  if (pfVar8 == pfVar3) {
    std::vector<float,std::allocator<float>>::_M_realloc_insert<float>
              ((vector<float,std::allocator<float>> *)param_1,pfVar8,&local_6c);
  }
  else {
    *pfVar8 = local_6c;
    *(float **)(param_1 + 8) = pfVar8 + 1;
  }
  pfVar8 = *(float **)(param_2 + 8);
  pfVar3 = *(float **)(param_2 + 0x10);
  local_6c = (float)((double)uStack_40._4_4_ * 0.017453292519943295);
  *(double *)(this + 0x2f8) = (double)uStack_40._4_4_ * 0.017453292519943295;
  if (pfVar8 == pfVar3) {
    std::vector<float,std::allocator<float>>::_M_realloc_insert<float>
              ((vector<float,std::allocator<float>> *)param_2,pfVar8,&local_6c);
    pfVar8 = *(float **)(param_3 + 8);
    pfVar3 = *(float **)(param_3 + 0x10);
    local_6c = local_28._4_4_;
    *(double *)(this + 0x328) = (double)local_28._4_4_;
    if (pfVar8 == pfVar3) goto LAB_001ac728;
LAB_001ac544:
    *pfVar8 = local_28._4_4_;
    *(float **)(param_3 + 8) = pfVar8 + 1;
    local_6c = local_28._4_4_;
  }
  else {
    *pfVar8 = local_6c;
    *(float **)(param_2 + 8) = pfVar8 + 1;
    pfVar8 = *(float **)(param_3 + 8);
    pfVar3 = *(float **)(param_3 + 0x10);
    local_6c = local_28._4_4_;
    *(double *)(this + 0x328) = (double)local_28._4_4_;
    if (pfVar8 != pfVar3) goto LAB_001ac544;
LAB_001ac728:
    std::vector<float,std::allocator<float>>::_M_realloc_insert<float>
              ((vector<float,std::allocator<float>> *)param_3,pfVar8,&local_6c);
  }
  uVar7 = 1;
LAB_001ac550:
  if (local_8 - ___stack_chk_guard == 0) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(uVar7,&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
}

