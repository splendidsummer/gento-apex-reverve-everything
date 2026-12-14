// rea decompile_all
// name: MarvinRobot::GetFaults
// address: 0x1adaf0
// body: available
// range: 0x1adaf0-0x1ae48f inclusive
// non_contiguous: false
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Ghidra Listing reports a terminal call at 0x1ae48c to 0x120ec0 <EXTERNAL>::__stack_chk_fail (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an analyzable body return null; other decompiler failures remain explicit.
// pseudocode: provider-specific; not original source


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* MarvinRobot::GetFaults(std::vector<RobotFaultInfo, std::allocator<RobotFaultInfo> >&,
   std::__cxx11::string&, int&) */

void __thiscall
MarvinRobot::GetFaults(MarvinRobot *this,vector *param_1,string *param_2,int *param_3)

{
  undefined8 *puVar1;
  undefined8 *puVar2;
  MarvinRobot MVar3;
  bool bVar4;
  int iVar5;
  void *pvVar6;
  long lVar7;
  undefined8 *puVar8;
  undefined8 *puVar9;
  ulong uVar10;
  size_t sVar11;
  undefined8 local_470;
  undefined8 uStack_468;
  undefined8 local_460;
  undefined4 local_458;
  undefined1 *local_450;
  undefined8 uStack_448;
  undefined1 local_440;
  undefined7 uStack_43f;
  undefined8 local_430;
  undefined8 *local_428;
  undefined8 *local_420;
  undefined8 *local_418;
  char local_408 [1024];
  long local_8;
  
  puVar8 = *(undefined8 **)param_1;
  puVar2 = *(undefined8 **)(param_1 + 8);
  local_8 = ___stack_chk_guard;
  puVar9 = puVar8;
  if (puVar8 != puVar2) {
    do {
      while( true ) {
        pvVar6 = (void *)puVar9[5];
        if (pvVar6 != (void *)0x0) {
          operator_delete(pvVar6,puVar9[7] - (long)pvVar6);
        }
        if ((undefined8 *)*puVar9 == puVar9 + 2) break;
        puVar1 = puVar9 + 8;
        operator_delete((undefined8 *)*puVar9,puVar9[2] + 1);
        puVar9 = puVar1;
        if (puVar2 == puVar1) goto LAB_001adb84;
      }
      puVar9 = puVar9 + 8;
    } while (puVar2 != puVar9);
LAB_001adb84:
    *(undefined8 **)(param_1 + 8) = puVar8;
  }
  *(undefined8 *)(param_2 + 8) = 0;
  **(undefined1 **)param_2 = 0;
  *param_3 = 0;
  lVar7 = FX_L1_Fbk_GetRT();
  if (lVar7 == 0) {
    bVar4 = false;
    *param_3 = -1;
    goto LAB_001adbfc;
  }
  if (this[0x630] == (MarvinRobot)0x0) {
LAB_001adbac:
    if (this[0x631] == (MarvinRobot)0x0) goto LAB_001adbb4;
LAB_001adec8:
    uStack_448 = 0;
    local_440 = 0;
    local_430 = 0;
    local_428 = (undefined8 *)0x0;
    local_420 = (undefined8 *)0x0;
    local_418 = (undefined8 *)0x0;
    local_450 = &local_440;
    std::__cxx11::string::_M_replace((ulong)&local_450,0,(char *)0x0,0x1c0d18);
    puVar9 = local_420;
    local_430 = *(undefined8 *)(lVar7 + 0x50);
    if ((ulong)((long)local_418 - (long)local_428) < 9) {
      puVar8 = operator_new(0xc);
      puVar9 = local_428;
      local_420 = (undefined8 *)((long)puVar8 + 0xc);
      *puVar8 = 0;
      *(undefined4 *)(puVar8 + 1) = 0;
      puVar2 = local_420;
      if (local_428 != (undefined8 *)0x0) {
        uVar10 = (long)local_418 - (long)local_428;
        local_428 = puVar8;
        local_418 = local_420;
        operator_delete(puVar9,uVar10);
        puVar8 = local_428;
        puVar2 = local_418;
      }
    }
    else {
      uVar10 = (long)local_420 - (long)local_428;
      if (uVar10 < 9) {
        if (local_428 != local_420) {
          memset(local_428,0,uVar10);
        }
        sVar11 = (3 - ((long)uVar10 >> 2)) * 4;
        memset(puVar9,0,sVar11);
        puVar8 = local_428;
        local_420 = (undefined8 *)((long)puVar9 + sVar11);
        puVar2 = local_418;
      }
      else {
        *local_428 = 0;
        *(undefined4 *)(local_428 + 1) = 0;
        puVar8 = local_428;
        puVar2 = local_418;
        if (local_420 != (undefined8 *)((long)local_428 + 0xc)) {
          local_420 = (undefined8 *)((long)local_428 + 0xc);
        }
      }
    }
    local_418 = puVar2;
    local_428 = puVar8;
    local_470 = 0;
    uStack_468 = 0;
    local_460 = 0;
    local_458 = 0;
    iVar5 = FX_L1_State_GetServoErrorCode(2,&local_470);
    if ((iVar5 != 0) && (*param_3 == 0)) {
      *param_3 = iVar5;
    }
    *(undefined4 *)local_428 = (undefined4)local_470;
    *(undefined4 *)((long)local_428 + 4) = local_470._4_4_;
    *(undefined4 *)(local_428 + 1) = (undefined4)uStack_468;
    std::vector<RobotFaultInfo,std::allocator<RobotFaultInfo>>::emplace_back<RobotFaultInfo>
              ((vector<RobotFaultInfo,std::allocator<RobotFaultInfo>> *)param_1,
               (RobotFaultInfo *)&local_450);
    if (local_428 != (undefined8 *)0x0) {
      operator_delete(local_428,(long)local_418 - (long)local_428);
    }
    if (local_450 == &local_440) goto LAB_001adbb4;
    operator_delete(local_450,CONCAT71(uStack_43f,local_440) + 1);
    if (this[0x632] != (MarvinRobot)0x0) goto LAB_001adfe8;
LAB_001adbbc:
    MVar3 = this[0x633];
  }
  else {
    uStack_448 = 0;
    local_440 = 0;
    local_430 = 0;
    local_428 = (undefined8 *)0x0;
    local_420 = (undefined8 *)0x0;
    local_418 = (undefined8 *)0x0;
    local_450 = &local_440;
    std::__cxx11::string::_M_replace((ulong)&local_450,0,(char *)0x0,0x1c0cf8);
    puVar9 = local_420;
    local_430 = *(undefined8 *)(lVar7 + 0x74);
    if ((ulong)((long)local_418 - (long)local_428) < 0x19) {
      puVar8 = operator_new(0x1c);
      puVar9 = local_428;
      local_420 = (undefined8 *)((long)puVar8 + 0x1c);
      *puVar8 = 0;
      puVar8[1] = 0;
      puVar8[2] = 0;
      *(undefined4 *)(puVar8 + 3) = 0;
      puVar2 = local_420;
      if (local_428 != (undefined8 *)0x0) {
        uVar10 = (long)local_418 - (long)local_428;
        local_428 = puVar8;
        local_418 = local_420;
        operator_delete(puVar9,uVar10);
        puVar8 = local_428;
        puVar2 = local_418;
      }
    }
    else {
      uVar10 = (long)local_420 - (long)local_428;
      if (uVar10 < 0x19) {
        if (local_428 != local_420) {
          memset(local_428,0,uVar10);
        }
        sVar11 = (7 - ((long)uVar10 >> 2)) * 4;
        memset(puVar9,0,sVar11);
        puVar8 = local_428;
        local_420 = (undefined8 *)((long)puVar9 + sVar11);
        puVar2 = local_418;
      }
      else {
        *local_428 = 0;
        local_428[1] = 0;
        local_428[2] = 0;
        *(undefined4 *)(local_428 + 3) = 0;
        puVar8 = local_428;
        puVar2 = local_418;
        if (local_420 != (undefined8 *)((long)local_428 + 0x1c)) {
          local_420 = (undefined8 *)((long)local_428 + 0x1c);
        }
      }
    }
    local_418 = puVar2;
    local_428 = puVar8;
    local_470 = 0;
    uStack_468 = 0;
    local_460 = 0;
    local_458 = 0;
    iVar5 = FX_L1_State_GetServoErrorCode(0,&local_470);
    if ((iVar5 != 0) && (*param_3 == 0)) {
      *param_3 = iVar5;
    }
    if ((ulong)((long)local_428 - ((long)&local_470 + 4)) < 9) {
      *(undefined4 *)local_428 = (undefined4)local_470;
      *(undefined4 *)((long)local_428 + 4) = local_470._4_4_;
      *(undefined4 *)(local_428 + 1) = (undefined4)uStack_468;
      *(undefined4 *)((long)local_428 + 0xc) = uStack_468._4_4_;
      *(undefined4 *)(local_428 + 2) = (undefined4)local_460;
      *(undefined4 *)((long)local_428 + 0x14) = local_460._4_4_;
      *(undefined4 *)(local_428 + 3) = local_458;
    }
    else {
      local_428[1] = uStack_468;
      *local_428 = local_470;
      local_428[2] = local_460;
      *(undefined4 *)(local_428 + 3) = local_458;
    }
    std::vector<RobotFaultInfo,std::allocator<RobotFaultInfo>>::emplace_back<RobotFaultInfo>
              ((vector<RobotFaultInfo,std::allocator<RobotFaultInfo>> *)param_1,
               (RobotFaultInfo *)&local_450);
    if (local_428 != (undefined8 *)0x0) {
      operator_delete(local_428,(long)local_418 - (long)local_428);
    }
    if (local_450 != &local_440) {
      operator_delete(local_450,CONCAT71(uStack_43f,local_440) + 1);
    }
    uStack_448 = 0;
    local_440 = 0;
    local_430 = 0;
    local_428 = (undefined8 *)0x0;
    local_420 = (undefined8 *)0x0;
    local_418 = (undefined8 *)0x0;
    local_450 = &local_440;
    std::__cxx11::string::_M_replace((ulong)&local_450,0,(char *)0x0,0x1c0d08);
    puVar9 = local_420;
    local_430 = *(undefined8 *)(lVar7 + 0x1cc);
    if ((ulong)((long)local_418 - (long)local_428) < 0x19) {
      puVar8 = operator_new(0x1c);
      puVar9 = local_428;
      local_420 = (undefined8 *)((long)puVar8 + 0x1c);
      *puVar8 = 0;
      puVar8[1] = 0;
      puVar8[2] = 0;
      *(undefined4 *)(puVar8 + 3) = 0;
      puVar2 = local_420;
      if (local_428 != (undefined8 *)0x0) {
        uVar10 = (long)local_418 - (long)local_428;
        local_428 = puVar8;
        local_418 = local_420;
        operator_delete(puVar9,uVar10);
        puVar8 = local_428;
        puVar2 = local_418;
      }
    }
    else {
      uVar10 = (long)local_420 - (long)local_428;
      if (uVar10 < 0x19) {
        if (local_428 != local_420) {
          memset(local_428,0,uVar10);
        }
        sVar11 = (7 - ((long)uVar10 >> 2)) * 4;
        pvVar6 = memset(puVar9,0,sVar11);
        puVar8 = local_428;
        local_420 = (undefined8 *)((long)pvVar6 + sVar11);
        puVar2 = local_418;
      }
      else {
        *local_428 = 0;
        local_428[1] = 0;
        local_428[2] = 0;
        *(undefined4 *)(local_428 + 3) = 0;
        puVar8 = local_428;
        puVar2 = local_418;
        if (local_420 != (undefined8 *)((long)local_428 + 0x1c)) {
          local_420 = (undefined8 *)((long)local_428 + 0x1c);
        }
      }
    }
    local_418 = puVar2;
    local_428 = puVar8;
    local_470 = 0;
    uStack_468 = 0;
    local_460 = 0;
    local_458 = 0;
    iVar5 = FX_L1_State_GetServoErrorCode(1,&local_470);
    if ((iVar5 != 0) && (*param_3 == 0)) {
      *param_3 = iVar5;
    }
    if ((ulong)((long)local_428 - ((long)&local_470 + 4)) < 9) {
      *(undefined4 *)local_428 = (undefined4)local_470;
      *(undefined4 *)((long)local_428 + 4) = local_470._4_4_;
      *(undefined4 *)(local_428 + 1) = (undefined4)uStack_468;
      *(undefined4 *)((long)local_428 + 0xc) = uStack_468._4_4_;
      *(undefined4 *)(local_428 + 2) = (undefined4)local_460;
      *(undefined4 *)((long)local_428 + 0x14) = local_460._4_4_;
      *(undefined4 *)(local_428 + 3) = local_458;
    }
    else {
      local_428[1] = uStack_468;
      *local_428 = local_470;
      local_428[2] = local_460;
      *(undefined4 *)(local_428 + 3) = local_458;
    }
    std::vector<RobotFaultInfo,std::allocator<RobotFaultInfo>>::emplace_back<RobotFaultInfo>
              ((vector<RobotFaultInfo,std::allocator<RobotFaultInfo>> *)param_1,
               (RobotFaultInfo *)&local_450);
    if (local_428 != (undefined8 *)0x0) {
      operator_delete(local_428,(long)local_418 - (long)local_428);
    }
    if (local_450 == &local_440) goto LAB_001adbac;
    operator_delete(local_450,CONCAT71(uStack_43f,local_440) + 1);
    if (this[0x631] != (MarvinRobot)0x0) goto LAB_001adec8;
LAB_001adbb4:
    if (this[0x632] == (MarvinRobot)0x0) goto LAB_001adbbc;
LAB_001adfe8:
    uStack_448 = 0;
    local_440 = 0;
    local_430 = 0;
    local_428 = (undefined8 *)0x0;
    local_420 = (undefined8 *)0x0;
    local_418 = (undefined8 *)0x0;
    local_450 = &local_440;
    std::__cxx11::string::_M_replace((ulong)&local_450,0,(char *)0x0,0x1c0d20);
    puVar9 = local_420;
    local_430 = *(undefined8 *)(lVar7 + 0x324);
    if ((ulong)((long)local_418 - (long)local_428) < 0x15) {
      puVar8 = operator_new(0x18);
      puVar9 = local_428;
      local_420 = puVar8 + 3;
      *puVar8 = 0;
      puVar8[1] = 0;
      puVar8[2] = 0;
      puVar2 = local_420;
      if (local_428 != (undefined8 *)0x0) {
        uVar10 = (long)local_418 - (long)local_428;
        local_428 = puVar8;
        local_418 = local_420;
        operator_delete(puVar9,uVar10);
        puVar8 = local_428;
        puVar2 = local_418;
      }
    }
    else {
      uVar10 = (long)local_420 - (long)local_428;
      if (uVar10 < 0x15) {
        if (local_428 != local_420) {
          memset(local_428,0,uVar10);
        }
        sVar11 = (6 - ((long)uVar10 >> 2)) * 4;
        memset(puVar9,0,sVar11);
        puVar8 = local_428;
        local_420 = (undefined8 *)((long)puVar9 + sVar11);
        puVar2 = local_418;
      }
      else {
        *local_428 = 0;
        local_428[1] = 0;
        local_428[2] = 0;
        puVar8 = local_428;
        puVar2 = local_418;
        if (local_420 != local_428 + 3) {
          local_420 = local_428 + 3;
        }
      }
    }
    local_418 = puVar2;
    local_428 = puVar8;
    local_470 = 0;
    uStack_468 = 0;
    local_460 = 0;
    local_458 = 0;
    iVar5 = FX_L1_State_GetServoErrorCode(3,&local_470);
    if ((iVar5 != 0) && (*param_3 == 0)) {
      *param_3 = iVar5;
    }
    if ((ulong)((long)local_428 - ((long)&local_470 + 4)) < 9) {
      *(undefined4 *)local_428 = (undefined4)local_470;
      *(undefined4 *)((long)local_428 + 4) = local_470._4_4_;
      *(undefined4 *)(local_428 + 1) = (undefined4)uStack_468;
      *(undefined4 *)((long)local_428 + 0xc) = uStack_468._4_4_;
      *(undefined4 *)(local_428 + 2) = (undefined4)local_460;
      *(undefined4 *)((long)local_428 + 0x14) = local_460._4_4_;
    }
    else {
      local_428[1] = uStack_468;
      *local_428 = local_470;
      local_428[2] = local_460;
    }
    std::vector<RobotFaultInfo,std::allocator<RobotFaultInfo>>::emplace_back<RobotFaultInfo>
              ((vector<RobotFaultInfo,std::allocator<RobotFaultInfo>> *)param_1,
               (RobotFaultInfo *)&local_450);
    if (local_428 != (undefined8 *)0x0) {
      operator_delete(local_428,(long)local_418 - (long)local_428);
    }
    if (local_450 == &local_440) goto LAB_001adbbc;
    operator_delete(local_450,CONCAT71(uStack_43f,local_440) + 1);
    MVar3 = this[0x633];
  }
  if (MVar3 != (MarvinRobot)0x0) {
    uStack_448 = 0;
    local_440 = 0;
    local_430 = 0;
    local_428 = (undefined8 *)0x0;
    local_420 = (undefined8 *)0x0;
    local_418 = (undefined8 *)0x0;
    local_450 = &local_440;
    std::__cxx11::string::_M_replace((ulong)&local_450,0,(char *)0x0,0x1c0d28);
    puVar9 = local_420;
    local_430 = *(undefined8 *)(lVar7 + 0x3b0);
    if ((ulong)((long)local_418 - (long)local_428) < 5) {
      puVar8 = operator_new(8);
      puVar9 = local_428;
      local_420 = puVar8 + 1;
      *puVar8 = 0;
      puVar2 = local_420;
      if (local_428 != (undefined8 *)0x0) {
        uVar10 = (long)local_418 - (long)local_428;
        local_428 = puVar8;
        local_418 = local_420;
        operator_delete(puVar9,uVar10);
        puVar8 = local_428;
        puVar2 = local_418;
      }
    }
    else {
      uVar10 = (long)local_420 - (long)local_428;
      if (uVar10 < 5) {
        if (local_428 != local_420) {
          memset(local_428,0,uVar10);
        }
        sVar11 = (2 - ((long)uVar10 >> 2)) * 4;
        memset(puVar9,0,sVar11);
        puVar8 = local_428;
        local_420 = (undefined8 *)((long)puVar9 + sVar11);
        puVar2 = local_418;
      }
      else {
        *local_428 = 0;
        puVar8 = local_428;
        puVar2 = local_418;
        if (local_420 != local_428 + 1) {
          local_420 = local_428 + 1;
        }
      }
    }
    local_418 = puVar2;
    local_428 = puVar8;
    local_470 = 0;
    uStack_468 = 0;
    local_460 = 0;
    local_458 = 0;
    iVar5 = FX_L1_State_GetServoErrorCode(4,&local_470);
    if ((iVar5 != 0) && (*param_3 == 0)) {
      *param_3 = iVar5;
    }
    *(undefined4 *)local_428 = (undefined4)local_470;
    *(undefined4 *)((long)local_428 + 4) = local_470._4_4_;
    std::vector<RobotFaultInfo,std::allocator<RobotFaultInfo>>::emplace_back<RobotFaultInfo>
              ((vector<RobotFaultInfo,std::allocator<RobotFaultInfo>> *)param_1,
               (RobotFaultInfo *)&local_450);
    if (local_428 != (undefined8 *)0x0) {
      operator_delete(local_428,(long)local_418 - (long)local_428);
    }
    if (local_450 != &local_440) {
      operator_delete(local_450,CONCAT71(uStack_43f,local_440) + 1);
    }
  }
  local_408[0] = '\0';
  local_408[1] = '\0';
  local_408[2] = '\0';
  local_408[3] = '\0';
  local_408[4] = '\0';
  local_408[5] = '\0';
  local_408[6] = '\0';
  local_408[7] = '\0';
  local_408[8] = '\0';
  local_408[9] = '\0';
  local_408[10] = '\0';
  local_408[0xb] = '\0';
  local_408[0xc] = '\0';
  local_408[0xd] = '\0';
  local_408[0xe] = '\0';
  local_408[0xf] = '\0';
  memset(local_408 + 0x10,0,0x3f0);
  iVar5 = FX_L1_Fbk_GetSystemMsg(local_408,0x400);
  if (0 < iVar5) {
    strlen(local_408);
    std::__cxx11::string::_M_replace((ulong)param_2,0,*(char **)(param_2 + 8),(ulong)local_408);
  }
  bVar4 = *param_3 == 0;
LAB_001adbfc:
  if (local_8 - ___stack_chk_guard == 0) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(bVar4,&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
}

