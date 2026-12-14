// rea decompile_all
// name: MarvinRobot::ReadJointTemperatures
// address: 0x1a83f0
// body: available
// range: 0x1a83f0-0x1a84df inclusive
// non_contiguous: false
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an analyzable body return null; other decompiler failures remain explicit.
// pseudocode: provider-specific; not original source


/* MarvinRobot::ReadJointTemperatures(JointTemperatureData&) */

undefined8 __thiscall
MarvinRobot::ReadJointTemperatures(MarvinRobot *this,JointTemperatureData *param_1)

{
  JointTemperatureData JVar1;
  long lVar2;
  
  lVar2 = FX_L1_Fbk_GetSG();
  if (lVar2 != 0) {
    *param_1 = *(JointTemperatureData *)(lVar2 + 0x184);
    param_1[7] = *(JointTemperatureData *)(lVar2 + 0x2e4);
    param_1[1] = *(JointTemperatureData *)(lVar2 + 0x185);
    param_1[8] = *(JointTemperatureData *)(lVar2 + 0x2e5);
    param_1[2] = *(JointTemperatureData *)(lVar2 + 0x186);
    param_1[9] = *(JointTemperatureData *)(lVar2 + 0x2e6);
    param_1[3] = *(JointTemperatureData *)(lVar2 + 0x187);
    param_1[10] = *(JointTemperatureData *)(lVar2 + 0x2e7);
    param_1[4] = *(JointTemperatureData *)(lVar2 + 0x188);
    param_1[0xb] = *(JointTemperatureData *)(lVar2 + 0x2e8);
    param_1[5] = *(JointTemperatureData *)(lVar2 + 0x189);
    param_1[0xc] = *(JointTemperatureData *)(lVar2 + 0x2e9);
    param_1[6] = *(JointTemperatureData *)(lVar2 + 0x18a);
    param_1[0xd] = *(JointTemperatureData *)(lVar2 + 0x2ea);
    param_1[0xe] = *(JointTemperatureData *)(lVar2 + 0x364);
    param_1[0xf] = *(JointTemperatureData *)(lVar2 + 0x365);
    param_1[0x10] = *(JointTemperatureData *)(lVar2 + 0x366);
    param_1[0x11] = *(JointTemperatureData *)(lVar2 + 0x367);
    param_1[0x12] = *(JointTemperatureData *)(lVar2 + 0x368);
    param_1[0x13] = *(JointTemperatureData *)(lVar2 + 0x369);
    JVar1 = *(JointTemperatureData *)(lVar2 + 0x2e);
    *(ushort *)(param_1 + 0x14) = *(ushort *)(lVar2 + 0x2c) >> 8 | *(ushort *)(lVar2 + 0x2c) << 8;
    param_1[0x16] = JVar1;
    return 1;
  }
  return 0;
}

