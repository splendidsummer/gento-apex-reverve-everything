// rea decompile_all
// name: MarvinRobot::PosCmd
// address: 0x1a8560
// body: available
// range: 0x1a8560-0x1a8847 inclusive
// non_contiguous: false
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Ghidra Listing reports a terminal call at 0x1a8844 to 0x120ec0 <EXTERNAL>::__stack_chk_fail (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an analyzable body return null; other decompiler failures remain explicit.
// pseudocode: provider-specific; not original source


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* MarvinRobot::PosCmd(std::array<double, 7ul> const&, std::array<double, 7ul> const&,
   std::array<double, 3ul> const&, std::vector<double, std::allocator<double> > const&,
   std::vector<double, std::allocator<double> > const&) */

bool __thiscall
MarvinRobot::PosCmd(MarvinRobot *this,array *param_1,array *param_2,array *param_3,vector *param_4,
                   vector *param_5)

{
  double *pdVar1;
  MarvinRobot MVar2;
  bool bVar3;
  int iVar4;
  int iVar5;
  ulong uVar6;
  undefined1 auVar7 [16];
  double local_130;
  double dStack_128;
  double dStack_120;
  double dStack_118;
  double local_110;
  double dStack_108;
  double local_100;
  double local_f0;
  double dStack_e8;
  double dStack_e0;
  double dStack_d8;
  double local_d0;
  double dStack_c8;
  double local_c0;
  undefined8 local_b0;
  undefined8 uStack_a8;
  double local_a0;
  undefined8 local_98;
  undefined8 uStack_90;
  undefined8 local_88;
  undefined8 uStack_80;
  double local_78;
  double dStack_70;
  double local_68;
  double local_60;
  double local_58;
  double dStack_50;
  undefined8 local_48;
  double local_40;
  double dStack_38;
  undefined8 uStack_30;
  undefined8 uStack_28;
  undefined8 local_20;
  undefined8 uStack_18;
  undefined8 local_10;
  long local_8;
  
  local_100 = *(double *)(param_1 + 0x30) * 57.29577951308232;
  local_130 = *(double *)param_1 * 57.29577951308232;
  dStack_128 = *(double *)(param_1 + 8) * 57.29577951308232;
  dStack_120 = *(double *)(param_1 + 0x10) * 57.29577951308232;
  dStack_118 = *(double *)(param_1 + 0x18) * 57.29577951308232;
  local_8 = ___stack_chk_guard;
  local_110 = *(double *)(param_1 + 0x20) * 57.29577951308232;
  dStack_108 = *(double *)(param_1 + 0x28) * 57.29577951308232;
  local_10 = 0;
  local_f0 = *(double *)param_2 * 57.29577951308232;
  dStack_e8 = *(double *)(param_2 + 8) * 57.29577951308232;
  local_48 = 0;
  dStack_e0 = *(double *)(param_2 + 0x10) * 57.29577951308232;
  dStack_d8 = *(double *)(param_2 + 0x18) * 57.29577951308232;
  local_98 = 0;
  uStack_90 = 0;
  local_88 = 0;
  uStack_80 = 0;
  local_d0 = *(double *)(param_2 + 0x20) * 57.29577951308232;
  dStack_c8 = *(double *)(param_2 + 0x28) * 57.29577951308232;
  local_a0 = *(double *)(param_3 + 0x10) * 57.29577951308232;
  auVar7._0_8_ = *(double *)param_3 * 57.29577951308232;
  auVar7._8_8_ = *(double *)(param_3 + 8) * 57.29577951308232;
  local_c0 = *(double *)(param_2 + 0x30) * 57.29577951308232;
  auVar7 = NEON_ext(auVar7,auVar7,8,1);
  pdVar1 = *(double **)param_4;
  dStack_70 = 0.0;
  local_78 = 0.0;
  local_60 = 0.0;
  local_68 = 0.0;
  dStack_38 = 0.0;
  local_40 = 0.0;
  uStack_28 = 0;
  uStack_30 = 0;
  uStack_18 = 0;
  local_20 = 0;
  uVar6 = *(long *)(param_4 + 8) - (long)pdVar1;
  dStack_50 = 0.0;
  local_58 = 0.0;
  uStack_a8 = auVar7._8_8_;
  local_b0 = auVar7._0_8_;
  if (((((uVar6 >> 3 != 0) && (local_78 = *pdVar1 * 57.29577951308232, 8 < uVar6)) &&
       (dStack_70 = pdVar1[1] * 57.29577951308232, 0x10 < uVar6)) &&
      ((local_68 = pdVar1[2] * 57.29577951308232, 0x18 < uVar6 &&
       (local_60 = pdVar1[3] * 57.29577951308232, 0x20 < uVar6)))) &&
     (local_58 = pdVar1[4] * 57.29577951308232, 0x28 < uVar6)) {
    dStack_50 = pdVar1[5] * 57.29577951308232;
  }
  pdVar1 = *(double **)param_5;
  if (((ulong)(*(long *)(param_5 + 8) - (long)pdVar1) >> 3 != 0) &&
     (local_40 = *pdVar1 * 1000.0, 8 < (ulong)(*(long *)(param_5 + 8) - (long)pdVar1))) {
    dStack_38 = pdVar1[1] * 1000.0;
  }
  bVar3 = true;
  if (this[0x630] == (MarvinRobot)0x0) {
    MVar2 = this[0x632];
    goto joined_r0x001a8794;
  }
  iVar5 = FX_L1_Fbk_CurrentState(0);
  if (iVar5 == 0xb) {
    iVar5 = FX_L1_Runtime_SetJointPosPDCmd(1,0,&local_130);
    iVar4 = FX_L1_Fbk_CurrentState(1);
    if (iVar4 != 0xb) goto LAB_001a8780;
LAB_001a8834:
    iVar4 = FX_L1_Runtime_SetJointPosPDCmd(1,1,&local_f0);
  }
  else {
    iVar5 = FX_L1_Runtime_SetJointPosCmd();
    iVar4 = FX_L1_Fbk_CurrentState(1);
    if (iVar4 == 0xb) goto LAB_001a8834;
LAB_001a8780:
    iVar4 = FX_L1_Runtime_SetJointPosCmd();
  }
  bVar3 = iVar4 == 0 && iVar5 == 0;
  MVar2 = this[0x632];
joined_r0x001a8794:
  if (MVar2 == (MarvinRobot)0x0) {
    MVar2 = this[0x633];
  }
  else {
    iVar5 = FX_L1_Fbk_CurrentState(3);
    if (iVar5 == 0xb) {
      iVar5 = FX_L1_Runtime_SetJointPosPDCmd(1,3,&local_78);
    }
    else {
      iVar5 = FX_L1_Runtime_SetJointPosCmd();
    }
    bVar3 = (bool)(bVar3 & iVar5 == 0);
    MVar2 = this[0x633];
  }
  if (MVar2 == (MarvinRobot)0x0) {
    MVar2 = this[0x631];
  }
  else {
    iVar5 = FX_L1_Runtime_SetJointPosCmd(1,4,&local_40);
    bVar3 = (bool)(bVar3 & iVar5 == 0);
    MVar2 = this[0x631];
  }
  if (MVar2 != (MarvinRobot)0x0) {
    iVar5 = FX_L1_Runtime_SetJointPosCmd(1,2,&local_b0);
    bVar3 = (bool)(bVar3 & iVar5 == 0);
  }
  if (local_8 - ___stack_chk_guard != 0) {
                    /* WARNING: Subroutine does not return */
    __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
  }
  return bVar3;
}

