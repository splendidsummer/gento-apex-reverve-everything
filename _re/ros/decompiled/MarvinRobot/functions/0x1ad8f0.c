// rea decompile_all
// name: MarvinRobot::ReadCmdPos_head
// address: 0x1ad8f0
// body: available
// range: 0x1ad8f0-0x1ada57 inclusive
// non_contiguous: false
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Ghidra Listing reports a terminal call at 0x1ada54 to 0x120ec0 <EXTERNAL>::__stack_chk_fail (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an analyzable body return null; other decompiler failures remain explicit.
// pseudocode: provider-specific; not original source


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* MarvinRobot::ReadCmdPos_head(std::vector<double, std::allocator<double> >&) */

void __thiscall MarvinRobot::ReadCmdPos_head(MarvinRobot *this,vector *param_1)

{
  long lVar1;
  undefined8 uVar2;
  double *pdVar3;
  double *pdVar4;
  double *pdVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  double local_10;
  long local_8;
  
  local_8 = ___stack_chk_guard;
  lVar1 = FX_L1_Fbk_GetRT(&__stack_chk_guard,0);
  if (lVar1 == 0) {
    uVar2 = 0;
    goto LAB_001ad9b0;
  }
  pdVar5 = *(double **)param_1;
  fVar7 = *(float *)(lVar1 + 0x60);
  fVar8 = *(float *)(lVar1 + 0x58);
  fVar6 = *(float *)(lVar1 + 0x5c);
  if (pdVar5 != *(double **)(param_1 + 8)) {
    *(double **)(param_1 + 8) = pdVar5;
  }
  pdVar3 = *(double **)(param_1 + 0x10);
  local_10 = (double)fVar6 * 0.017453292519943295;
  if (pdVar3 == pdVar5) {
    std::vector<double,std::allocator<double>>::_M_realloc_insert<double>
              ((vector<double,std::allocator<double>> *)param_1,pdVar5,&local_10);
    pdVar4 = *(double **)(param_1 + 8);
    pdVar3 = *(double **)(param_1 + 0x10);
    local_10 = (double)fVar8 * 0.017453292519943295;
    if (pdVar4 == pdVar3) goto LAB_001ada10;
LAB_001ad97c:
    pdVar5 = pdVar4 + 1;
    *pdVar4 = local_10;
    *(double **)(param_1 + 8) = pdVar5;
    local_10 = (double)fVar7 * 0.017453292519943295;
    if (pdVar3 != pdVar5) goto LAB_001ad9a0;
LAB_001ada40:
    std::vector<double,std::allocator<double>>::_M_realloc_insert<double>
              ((vector<double,std::allocator<double>> *)param_1,pdVar3,&local_10);
  }
  else {
    pdVar4 = pdVar5 + 1;
    *pdVar5 = local_10;
    *(double **)(param_1 + 8) = pdVar4;
    local_10 = (double)fVar8 * 0.017453292519943295;
    if (pdVar4 != pdVar3) goto LAB_001ad97c;
LAB_001ada10:
    std::vector<double,std::allocator<double>>::_M_realloc_insert<double>
              ((vector<double,std::allocator<double>> *)param_1,pdVar3,&local_10);
    pdVar5 = *(double **)(param_1 + 8);
    pdVar3 = *(double **)(param_1 + 0x10);
    local_10 = (double)fVar7 * 0.017453292519943295;
    if (pdVar3 == pdVar5) goto LAB_001ada40;
LAB_001ad9a0:
    *pdVar5 = local_10;
    *(double **)(param_1 + 8) = pdVar5 + 1;
  }
  uVar2 = 1;
LAB_001ad9b0:
  if (local_8 - ___stack_chk_guard == 0) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(uVar2,&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
}

