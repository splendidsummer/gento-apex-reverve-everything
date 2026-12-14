// rea decompile_all
// name: MarvinRobot::ReadCmdPos_lift
// address: 0x1ad7f0
// body: available
// range: 0x1ad7f0-0x1ad8ef inclusive
// non_contiguous: false
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Ghidra Listing reports a terminal call at 0x1ad8ec to 0x120ec0 <EXTERNAL>::__stack_chk_fail (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an analyzable body return null; other decompiler failures remain explicit.
// pseudocode: provider-specific; not original source


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* MarvinRobot::ReadCmdPos_lift(std::vector<double, std::allocator<double> >&) */

void __thiscall MarvinRobot::ReadCmdPos_lift(MarvinRobot *this,vector *param_1)

{
  long lVar1;
  double *pdVar2;
  undefined8 uVar3;
  double *pdVar4;
  double local_20;
  undefined8 local_18;
  undefined4 local_10;
  long local_8;
  
  local_8 = ___stack_chk_guard;
  lVar1 = FX_L1_Fbk_GetRT(&__stack_chk_guard,0);
  if (lVar1 == 0) {
    uVar3 = 0;
  }
  else {
    pdVar2 = *(double **)param_1;
    local_18 = *(undefined8 *)(lVar1 + 0x3b8);
    local_10 = *(undefined4 *)(lVar1 + 0x3c0);
    if (pdVar2 != *(double **)(param_1 + 8)) {
      *(double **)(param_1 + 8) = pdVar2;
    }
    pdVar4 = *(double **)(param_1 + 0x10);
    local_20 = (double)(float)local_18 * 0.001;
    if (pdVar2 == pdVar4) {
      std::vector<double,std::allocator<double>>::_M_realloc_insert<double>
                ((vector<double,std::allocator<double>> *)param_1,pdVar4,&local_20);
      pdVar4 = *(double **)(param_1 + 0x10);
    }
    else {
      *pdVar2 = local_20;
      *(double **)(param_1 + 8) = pdVar2 + 1;
    }
    pdVar2 = *(double **)(param_1 + 8);
    local_20 = (double)local_18._4_4_ * 0.001;
    if (pdVar4 == pdVar2) {
      std::vector<double,std::allocator<double>>::_M_realloc_insert<double>
                ((vector<double,std::allocator<double>> *)param_1,pdVar4,&local_20);
    }
    else {
      *pdVar2 = local_20;
      *(double **)(param_1 + 8) = pdVar2 + 1;
    }
    uVar3 = 1;
  }
  if (local_8 - ___stack_chk_guard == 0) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(uVar3,&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
}

