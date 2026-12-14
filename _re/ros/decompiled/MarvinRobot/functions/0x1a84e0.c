// rea decompile_all
// name: MarvinRobot::ReadBaseImu
// address: 0x1a84e0
// body: available
// range: 0x1a84e0-0x1a855f inclusive
// non_contiguous: false
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an analyzable body return null; other decompiler failures remain explicit.
// pseudocode: provider-specific; not original source


/* MarvinRobot::ReadBaseImu(BaseImuData&) */

undefined8 __thiscall MarvinRobot::ReadBaseImu(MarvinRobot *this,BaseImuData *param_1)

{
  long lVar1;
  float fVar2;
  float fVar3;
  float fVar4;
  float fVar5;
  float fVar6;
  
  lVar1 = FX_L1_Fbk_GetRT();
  if (lVar1 != 0) {
    fVar5 = *(float *)(lVar1 + 0xc);
    fVar4 = *(float *)(lVar1 + 0x10);
    fVar3 = *(float *)(lVar1 + 0x14);
    fVar2 = *(float *)(lVar1 + 0x18);
    fVar6 = *(float *)(lVar1 + 4);
    *(double *)(param_1 + 0x20) = (double)*(float *)(lVar1 + 8);
    *(double *)(param_1 + 0x28) = (double)fVar5;
    *(double *)param_1 = (double)fVar4 * 0.017453292519943295;
    *(double *)(param_1 + 8) = (double)fVar3 * 0.017453292519943295;
    *(double *)(param_1 + 0x10) = (double)fVar2 * 0.017453292519943295;
    *(double *)(param_1 + 0x18) = (double)fVar6;
    return 1;
  }
  return 0;
}

