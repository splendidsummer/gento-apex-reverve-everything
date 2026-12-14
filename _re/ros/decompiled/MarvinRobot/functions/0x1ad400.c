// rea decompile_all
// name: MarvinRobot::ReadControllerCmdPos_arm
// address: 0x1ad400
// body: available
// range: 0x1ad400-0x1ad7e7 inclusive
// non_contiguous: false
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Ghidra Listing reports a terminal call at 0x1ad7e4 to 0x120ec0 <EXTERNAL>::__stack_chk_fail (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an analyzable body return null; other decompiler failures remain explicit.
// pseudocode: provider-specific; not original source


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* MarvinRobot::ReadControllerCmdPos_arm(std::vector<double, std::allocator<double> >&,
   std::vector<double, std::allocator<double> >&) */

void __thiscall
MarvinRobot::ReadControllerCmdPos_arm(MarvinRobot *this,vector *param_1,vector *param_2)

{
  long lVar1;
  undefined8 uVar2;
  double *pdVar3;
  double local_10;
  long local_8;
  
  local_8 = ___stack_chk_guard;
  lVar1 = FX_L1_Fbk_GetRT(&__stack_chk_guard,0);
  if (lVar1 == 0) {
    uVar2 = 0;
  }
  else {
    pdVar3 = *(double **)param_1;
    if (pdVar3 != *(double **)(param_1 + 8)) {
      *(double **)(param_1 + 8) = pdVar3;
    }
    if (*(long *)param_2 != *(long *)(param_2 + 8)) {
      *(long *)(param_2 + 8) = *(long *)param_2;
      pdVar3 = *(double **)(param_1 + 8);
    }
    local_10 = (double)*(float *)(lVar1 + 300) * 0.017453292519943295;
    if (*(double **)(param_1 + 0x10) == pdVar3) {
      std::vector<double,std::allocator<double>>::_M_realloc_insert<double>
                ((vector<double,std::allocator<double>> *)param_1,pdVar3,&local_10);
    }
    else {
      *pdVar3 = local_10;
      *(double **)(param_1 + 8) = pdVar3 + 1;
    }
    pdVar3 = *(double **)(param_2 + 8);
    local_10 = (double)*(float *)(lVar1 + 0x284) * 0.017453292519943295;
    if (pdVar3 == *(double **)(param_2 + 0x10)) {
      std::vector<double,std::allocator<double>>::_M_realloc_insert<double>
                ((vector<double,std::allocator<double>> *)param_2,pdVar3,&local_10);
    }
    else {
      *pdVar3 = local_10;
      *(double **)(param_2 + 8) = pdVar3 + 1;
    }
    pdVar3 = *(double **)(param_1 + 8);
    local_10 = (double)*(float *)(lVar1 + 0x130) * 0.017453292519943295;
    if (pdVar3 == *(double **)(param_1 + 0x10)) {
      std::vector<double,std::allocator<double>>::_M_realloc_insert<double>
                ((vector<double,std::allocator<double>> *)param_1,pdVar3,&local_10);
    }
    else {
      *pdVar3 = local_10;
      *(double **)(param_1 + 8) = pdVar3 + 1;
    }
    pdVar3 = *(double **)(param_2 + 8);
    local_10 = (double)*(float *)(lVar1 + 0x288) * 0.017453292519943295;
    if (pdVar3 == *(double **)(param_2 + 0x10)) {
      std::vector<double,std::allocator<double>>::_M_realloc_insert<double>
                ((vector<double,std::allocator<double>> *)param_2,pdVar3,&local_10);
    }
    else {
      *pdVar3 = local_10;
      *(double **)(param_2 + 8) = pdVar3 + 1;
    }
    pdVar3 = *(double **)(param_1 + 8);
    local_10 = (double)*(float *)(lVar1 + 0x134) * 0.017453292519943295;
    if (pdVar3 == *(double **)(param_1 + 0x10)) {
      std::vector<double,std::allocator<double>>::_M_realloc_insert<double>
                ((vector<double,std::allocator<double>> *)param_1,pdVar3,&local_10);
    }
    else {
      *pdVar3 = local_10;
      *(double **)(param_1 + 8) = pdVar3 + 1;
    }
    pdVar3 = *(double **)(param_2 + 8);
    local_10 = (double)*(float *)(lVar1 + 0x28c) * 0.017453292519943295;
    if (pdVar3 == *(double **)(param_2 + 0x10)) {
      std::vector<double,std::allocator<double>>::_M_realloc_insert<double>
                ((vector<double,std::allocator<double>> *)param_2,pdVar3,&local_10);
    }
    else {
      *pdVar3 = local_10;
      *(double **)(param_2 + 8) = pdVar3 + 1;
    }
    pdVar3 = *(double **)(param_1 + 8);
    local_10 = (double)*(float *)(lVar1 + 0x138) * 0.017453292519943295;
    if (pdVar3 == *(double **)(param_1 + 0x10)) {
      std::vector<double,std::allocator<double>>::_M_realloc_insert<double>
                ((vector<double,std::allocator<double>> *)param_1,pdVar3,&local_10);
    }
    else {
      *pdVar3 = local_10;
      *(double **)(param_1 + 8) = pdVar3 + 1;
    }
    pdVar3 = *(double **)(param_2 + 8);
    local_10 = (double)*(float *)(lVar1 + 0x290) * 0.017453292519943295;
    if (pdVar3 == *(double **)(param_2 + 0x10)) {
      std::vector<double,std::allocator<double>>::_M_realloc_insert<double>
                ((vector<double,std::allocator<double>> *)param_2,pdVar3,&local_10);
    }
    else {
      *pdVar3 = local_10;
      *(double **)(param_2 + 8) = pdVar3 + 1;
    }
    pdVar3 = *(double **)(param_1 + 8);
    local_10 = (double)*(float *)(lVar1 + 0x13c) * 0.017453292519943295;
    if (pdVar3 == *(double **)(param_1 + 0x10)) {
      std::vector<double,std::allocator<double>>::_M_realloc_insert<double>
                ((vector<double,std::allocator<double>> *)param_1,pdVar3,&local_10);
    }
    else {
      *pdVar3 = local_10;
      *(double **)(param_1 + 8) = pdVar3 + 1;
    }
    pdVar3 = *(double **)(param_2 + 8);
    local_10 = (double)*(float *)(lVar1 + 0x294) * 0.017453292519943295;
    if (pdVar3 == *(double **)(param_2 + 0x10)) {
      std::vector<double,std::allocator<double>>::_M_realloc_insert<double>
                ((vector<double,std::allocator<double>> *)param_2,pdVar3,&local_10);
    }
    else {
      *pdVar3 = local_10;
      *(double **)(param_2 + 8) = pdVar3 + 1;
    }
    pdVar3 = *(double **)(param_1 + 8);
    local_10 = (double)*(float *)(lVar1 + 0x140) * 0.017453292519943295;
    if (pdVar3 == *(double **)(param_1 + 0x10)) {
      std::vector<double,std::allocator<double>>::_M_realloc_insert<double>
                ((vector<double,std::allocator<double>> *)param_1,pdVar3,&local_10);
    }
    else {
      *pdVar3 = local_10;
      *(double **)(param_1 + 8) = pdVar3 + 1;
    }
    pdVar3 = *(double **)(param_2 + 8);
    local_10 = (double)*(float *)(lVar1 + 0x298) * 0.017453292519943295;
    if (pdVar3 == *(double **)(param_2 + 0x10)) {
      std::vector<double,std::allocator<double>>::_M_realloc_insert<double>
                ((vector<double,std::allocator<double>> *)param_2,pdVar3,&local_10);
    }
    else {
      *pdVar3 = local_10;
      *(double **)(param_2 + 8) = pdVar3 + 1;
    }
    pdVar3 = *(double **)(param_1 + 8);
    local_10 = (double)*(float *)(lVar1 + 0x144) * 0.017453292519943295;
    if (*(double **)(param_1 + 0x10) == pdVar3) {
      std::vector<double,std::allocator<double>>::_M_realloc_insert<double>
                ((vector<double,std::allocator<double>> *)param_1,*(double **)(param_1 + 0x10),
                 &local_10);
    }
    else {
      *pdVar3 = local_10;
      *(double **)(param_1 + 8) = pdVar3 + 1;
    }
    pdVar3 = *(double **)(param_2 + 8);
    local_10 = (double)*(float *)(lVar1 + 0x29c) * 0.017453292519943295;
    if (pdVar3 == *(double **)(param_2 + 0x10)) {
      std::vector<double,std::allocator<double>>::_M_realloc_insert<double>
                ((vector<double,std::allocator<double>> *)param_2,pdVar3,&local_10);
    }
    else {
      *pdVar3 = local_10;
      *(double **)(param_2 + 8) = pdVar3 + 1;
    }
    uVar2 = 1;
  }
  if (local_8 - ___stack_chk_guard == 0) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(uVar2,&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
}

