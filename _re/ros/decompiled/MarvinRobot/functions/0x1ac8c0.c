// rea decompile_all
// name: MarvinRobot::ReadState_arm
// address: 0x1ac8c0
// body: available
// range: 0x1ac8c0-0x1acbcf inclusive
// non_contiguous: false
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Ghidra Listing reports a terminal call at 0x1acbcc to 0x120ec0 <EXTERNAL>::__stack_chk_fail (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an analyzable body return null; other decompiler failures remain explicit.
// pseudocode: provider-specific; not original source


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* MarvinRobot::ReadState_arm(std::vector<float, std::allocator<float> >&, std::vector<float,
   std::allocator<float> >&, std::vector<float, std::allocator<float> >&) */

void __thiscall
MarvinRobot::ReadState_arm(MarvinRobot *this,vector *param_1,vector *param_2,vector *param_3)

{
  float *pfVar1;
  undefined4 uVar2;
  ushort uVar3;
  ushort uVar4;
  ushort uVar5;
  ushort uVar6;
  long lVar7;
  long lVar8;
  undefined8 uVar9;
  long lVar10;
  float *pfVar11;
  long lVar12;
  MarvinRobot *pMVar13;
  float *pfVar14;
  float local_c;
  long local_8;
  
  local_8 = ___stack_chk_guard;
  lVar7 = FX_L1_Fbk_GetRT(0);
  lVar8 = FX_L1_Fbk_GetSG();
  uVar9 = 0;
  if (lVar7 != 0 && lVar8 != 0) {
    uVar3 = *(ushort *)(lVar7 + 0x76);
    uVar4 = *(ushort *)(lVar7 + 0x1ce);
    uVar5 = *(ushort *)(lVar7 + 0x1cc);
    uVar6 = *(ushort *)(lVar7 + 0x74);
    uVar2 = *(undefined4 *)(lVar7 + 0x1d0);
    *(undefined4 *)(this + 0x634) = *(undefined4 *)(lVar7 + 0x78);
    *(undefined4 *)(this + 0x638) = uVar2;
    *(uint *)(this + 0x648) = (uint)uVar6;
    *(uint *)(this + 0x64c) = (uint)uVar5;
    *(uint *)(this + 0x65c) = (uint)uVar3;
    *(uint *)(this + 0x660) = (uint)uVar4;
    lVar10 = *(long *)param_1;
    *(int *)(this + 0x670) = (int)*(char *)(lVar8 + 0x18c);
    lVar12 = *(long *)(param_1 + 8);
    *(int *)(this + 0x674) = (int)*(char *)(lVar8 + 0x2ec);
    *(undefined8 *)(this + 0x678) = 0x100000001;
    if (lVar10 != lVar12) {
      *(long *)(param_1 + 8) = lVar10;
    }
    if (*(long *)param_2 != *(long *)(param_2 + 8)) {
      *(long *)(param_2 + 8) = *(long *)param_2;
    }
    if (*(long *)param_3 != *(long *)(param_3 + 8)) {
      *(long *)(param_3 + 8) = *(long *)param_3;
    }
    pfVar14 = (float *)(lVar7 + 0xf4);
    pMVar13 = this + 8;
    do {
      while( true ) {
        pfVar11 = *(float **)(param_1 + 8);
        pfVar1 = *(float **)(param_1 + 0x10);
        local_c = (float)((double)*pfVar14 * 0.017453292519943295);
        *(double *)pMVar13 = (double)*pfVar14 * 0.017453292519943295;
        if (pfVar11 == pfVar1) {
          std::vector<float,std::allocator<float>>::_M_realloc_insert<float>
                    ((vector<float,std::allocator<float>> *)param_1,pfVar11,&local_c);
        }
        else {
          *pfVar11 = local_c;
          *(float **)(param_1 + 8) = pfVar11 + 1;
        }
        pfVar11 = *(float **)(param_2 + 8);
        pfVar1 = *(float **)(param_2 + 0x10);
        local_c = (float)((double)pfVar14[7] * 0.017453292519943295);
        *(double *)(pMVar13 + 0x38) = (double)pfVar14[7] * 0.017453292519943295;
        if (pfVar11 == pfVar1) {
          std::vector<float,std::allocator<float>>::_M_realloc_insert<float>
                    ((vector<float,std::allocator<float>> *)param_2,pfVar11,&local_c);
        }
        else {
          *pfVar11 = local_c;
          *(float **)(param_2 + 8) = pfVar11 + 1;
        }
        local_c = pfVar14[0x15];
        pfVar14 = pfVar14 + 1;
        pfVar11 = *(float **)(param_3 + 8);
        pfVar1 = *(float **)(param_3 + 0x10);
        *(double *)(pMVar13 + 0x70) = (double)local_c;
        if (pfVar11 == pfVar1) break;
        *pfVar11 = local_c;
        pMVar13 = pMVar13 + 8;
        *(float **)(param_3 + 8) = pfVar11 + 1;
        if ((float *)(lVar7 + 0x110) == pfVar14) goto LAB_001aca44;
      }
      std::vector<float,std::allocator<float>>::_M_realloc_insert<float>
                ((vector<float,std::allocator<float>> *)param_3,pfVar11,&local_c);
      pMVar13 = pMVar13 + 8;
    } while ((float *)(lVar7 + 0x110) != pfVar14);
LAB_001aca44:
    pfVar14 = (float *)(lVar7 + 0x24c);
    pMVar13 = this + 0xb0;
    do {
      while( true ) {
        pfVar11 = *(float **)(param_1 + 8);
        pfVar1 = *(float **)(param_1 + 0x10);
        local_c = (float)((double)*pfVar14 * 0.017453292519943295);
        *(double *)pMVar13 = (double)*pfVar14 * 0.017453292519943295;
        if (pfVar11 == pfVar1) {
          std::vector<float,std::allocator<float>>::_M_realloc_insert<float>
                    ((vector<float,std::allocator<float>> *)param_1,pfVar11,&local_c);
        }
        else {
          *pfVar11 = local_c;
          *(float **)(param_1 + 8) = pfVar11 + 1;
        }
        pfVar11 = *(float **)(param_2 + 8);
        pfVar1 = *(float **)(param_2 + 0x10);
        local_c = (float)((double)pfVar14[7] * 0.017453292519943295);
        *(double *)(pMVar13 + 0x38) = (double)pfVar14[7] * 0.017453292519943295;
        if (pfVar11 != pfVar1) break;
        std::vector<float,std::allocator<float>>::_M_realloc_insert<float>
                  ((vector<float,std::allocator<float>> *)param_2,pfVar11,&local_c);
        local_c = pfVar14[0x15];
        pfVar11 = *(float **)(param_3 + 8);
        pfVar1 = *(float **)(param_3 + 0x10);
        *(double *)(pMVar13 + 0x70) = (double)local_c;
        if (pfVar11 == pfVar1) goto LAB_001acb58;
LAB_001acad8:
        pfVar14 = pfVar14 + 1;
        *pfVar11 = local_c;
        pMVar13 = pMVar13 + 8;
        *(float **)(param_3 + 8) = pfVar11 + 1;
        if ((float *)(lVar7 + 0x268) == pfVar14) goto LAB_001acaec;
      }
      *pfVar11 = local_c;
      *(float **)(param_2 + 8) = pfVar11 + 1;
      local_c = pfVar14[0x15];
      pfVar11 = *(float **)(param_3 + 8);
      pfVar1 = *(float **)(param_3 + 0x10);
      *(double *)(pMVar13 + 0x70) = (double)local_c;
      if (pfVar11 != pfVar1) goto LAB_001acad8;
LAB_001acb58:
      pfVar14 = pfVar14 + 1;
      std::vector<float,std::allocator<float>>::_M_realloc_insert<float>
                ((vector<float,std::allocator<float>> *)param_3,pfVar11,&local_c);
      pMVar13 = pMVar13 + 8;
    } while (pfVar14 != (float *)(lVar7 + 0x268));
LAB_001acaec:
    uVar9 = 1;
  }
  if (local_8 - ___stack_chk_guard == 0) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(uVar9,&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
}

