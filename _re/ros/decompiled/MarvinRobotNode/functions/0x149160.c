// rea decompile_all
// name: MarvinRobotNode::sync_command_targets_to_feedback
// address: 0x149160
// body: available
// range: 0x149160-0x1496c7 inclusive
// non_contiguous: false
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Ghidra Listing reports a terminal call at 0x1496c4 to 0x120ec0 <EXTERNAL>::__stack_chk_fail (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an analyzable body return null; other decompiler failures remain explicit.
// pseudocode: provider-specific; not original source


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* MarvinRobotNode::sync_command_targets_to_feedback() */

MarvinRobotNode __thiscall MarvinRobotNode::sync_command_targets_to_feedback(MarvinRobotNode *this)

{
  char cVar1;
  MarvinRobotNode MVar2;
  byte bVar3;
  byte bVar4;
  ulong uVar5;
  double *pdVar6;
  ulong uVar7;
  ulong uVar8;
  float *pfVar9;
  size_t __n;
  double *pdVar10;
  MarvinRobotNode MVar11;
  float fVar12;
  undefined8 uVar13;
  undefined8 uVar14;
  float fVar15;
  undefined8 uVar16;
  undefined8 uVar17;
  float fVar18;
  float fVar19;
  float fVar20;
  float fVar21;
  undefined8 *local_140;
  long lStack_138;
  long local_130;
  void *local_120;
  undefined8 uStack_118;
  long local_110;
  void *local_100;
  undefined8 uStack_f8;
  long local_f0;
  float *local_e0;
  long lStack_d8;
  long local_d0;
  void *local_c0;
  undefined8 uStack_b8;
  long local_b0;
  void *local_a0;
  undefined8 uStack_98;
  long local_90;
  float *local_80;
  long lStack_78;
  long local_70;
  void *local_60;
  undefined8 uStack_58;
  long local_50;
  void *local_40;
  undefined8 uStack_38;
  long local_30;
  float *local_20;
  long lStack_18;
  long local_10;
  long local_8;
  
  bVar3 = 1;
  local_8 = ___stack_chk_guard;
  local_130 = 0;
  local_110 = 0;
  local_f0 = 0;
  local_d0 = 0;
  local_b0 = 0;
  local_90 = 0;
  local_70 = 0;
  local_50 = 0;
  local_30 = 0;
  local_10 = 0;
  lStack_138 = 0;
  local_140 = (undefined8 *)0x0;
  uStack_118 = 0;
  local_120 = (void *)0x0;
  uStack_f8 = 0;
  local_100 = (void *)0x0;
  lStack_d8 = 0;
  local_e0 = (float *)0x0;
  uStack_b8 = 0;
  local_c0 = (void *)0x0;
  uStack_98 = 0;
  local_a0 = (void *)0x0;
  lStack_78 = 0;
  local_80 = (float *)0x0;
  uStack_58 = 0;
  local_60 = (void *)0x0;
  uStack_38 = 0;
  local_40 = (void *)0x0;
  lStack_18 = 0;
  local_20 = (float *)0x0;
  if (this[0x78a] == (MarvinRobotNode)0x0) {
    MVar2 = this[0x78c];
  }
  else {
    bVar3 = MarvinRobot::ReadState_arm
                      (*(MarvinRobot **)(this + 0x428),(vector *)&local_140,(vector *)&local_120,
                       (vector *)&local_100);
    MVar2 = this[0x78c];
  }
  bVar4 = 1;
  if (MVar2 != (MarvinRobotNode)0x0) {
    bVar4 = MarvinRobot::ReadState_body
                      (*(MarvinRobot **)(this + 0x428),(vector *)&local_e0,(vector *)&local_c0,
                       (vector *)&local_a0);
  }
  if (this[0x78d] == (MarvinRobotNode)0x0) {
    MVar2 = this[0x78b];
    if (MVar2 != (MarvinRobotNode)0x0) {
LAB_001492dc:
      cVar1 = MarvinRobot::ReadState_head(*(MarvinRobot **)(this + 0x428),(vector *)&local_20);
      MVar11 = (MarvinRobotNode)0x0;
      pfVar9 = local_20;
      if (cVar1 == '\0') goto LAB_001492f8;
      goto LAB_00149418;
    }
    MVar11 = (MarvinRobotNode)(bVar3 & bVar4);
    pfVar9 = local_20;
    if (MVar11 == (MarvinRobotNode)0x0) goto LAB_001492f8;
    if (this[0x78a] != (MarvinRobotNode)0x0) goto LAB_00149430;
    if (this[0x78c] == (MarvinRobotNode)0x0) goto LAB_001492f8;
LAB_00149224:
    MVar11 = (MarvinRobotNode)0x0;
    pdVar10 = *(double **)(this + 0x710);
    uVar7 = *(long *)(this + 0x718) - (long)pdVar10 >> 3;
    pfVar9 = local_20;
    if ((ulong)(lStack_d8 - (long)local_e0 >> 2) < uVar7) goto LAB_001492f8;
    if (0 < (long)(uVar7 * 4)) {
      uVar8 = uVar7;
      pfVar9 = local_e0;
      if (0xc < (long)(uVar7 * 4)) {
        pdVar6 = pdVar10;
        do {
          uVar14 = *(undefined8 *)(pfVar9 + 2);
          uVar13 = *(undefined8 *)pfVar9;
          pdVar6[1] = (double)(float)((ulong)uVar13 >> 0x20);
          *pdVar6 = (double)(float)uVar13;
          pdVar6[3] = (double)(float)((ulong)uVar14 >> 0x20);
          pdVar6[2] = (double)(float)uVar14;
          pdVar6 = pdVar6 + 4;
          pfVar9 = pfVar9 + 4;
        } while (pdVar10 + (uVar7 & 0xfffffffffffffffc) != pdVar6);
        uVar5 = uVar7 & 0xfffffffffffffffc;
        uVar8 = uVar7 - uVar5;
        pfVar9 = local_e0 + uVar5;
        pdVar10 = pdVar10 + uVar5;
        if (uVar7 == uVar5) goto LAB_00149578;
      }
      *pdVar10 = (double)*pfVar9;
      if ((uVar8 != 1) && (pdVar10[1] = (double)pfVar9[1], uVar8 != 2)) {
        pdVar10[2] = (double)pfVar9[2];
      }
    }
  }
  else {
    MVar2 = (MarvinRobotNode)
            MarvinRobot::ReadState_lift
                      (*(MarvinRobot **)(this + 0x428),(vector *)&local_80,(vector *)&local_60,
                       (vector *)&local_40);
    if (this[0x78b] != (MarvinRobotNode)0x0) goto LAB_001492dc;
LAB_00149418:
    MVar11 = (MarvinRobotNode)0x0;
    pfVar9 = local_20;
    if (((bVar3 & bVar4) == 0) || (MVar11 = (MarvinRobotNode)0x0, MVar2 == (MarvinRobotNode)0x0))
    goto LAB_001492f8;
    if (this[0x78a] != (MarvinRobotNode)0x0) {
LAB_00149430:
      MVar11 = (MarvinRobotNode)0x0;
      pfVar9 = local_20;
      if ((ulong)(lStack_138 - (long)local_140) < 0x35) goto LAB_001492f8;
      uVar17 = local_140[1];
      uVar16 = *local_140;
      fVar21 = *(float *)(local_140 + 2);
      fVar19 = *(float *)((long)local_140 + 0x14);
      uVar14 = *(undefined8 *)((long)local_140 + 0x24);
      uVar13 = *(undefined8 *)((long)local_140 + 0x1c);
      fVar20 = *(float *)((long)local_140 + 0x2c);
      fVar18 = *(float *)(local_140 + 6);
      fVar15 = *(float *)(local_140 + 3);
      *(double *)(this + 0x690) = (double)(float)((ulong)uVar16 >> 0x20);
      *(double *)(this + 0x688) = (double)(float)uVar16;
      fVar12 = *(float *)((long)local_140 + 0x34);
      *(double *)(this + 0x6a0) = (double)(float)((ulong)uVar17 >> 0x20);
      *(double *)(this + 0x698) = (double)(float)uVar17;
      *(double *)(this + 0x6a8) = (double)fVar21;
      *(double *)(this + 0x6c8) = (double)(float)((ulong)uVar13 >> 0x20);
      *(double *)(this + 0x6c0) = (double)(float)uVar13;
      *(double *)(this + 0x6d8) = (double)(float)((ulong)uVar14 >> 0x20);
      *(double *)(this + 0x6d0) = (double)(float)uVar14;
      *(double *)(this + 0x6e0) = (double)fVar20;
      *(double *)(this + 0x6b0) = (double)fVar19;
      *(double *)(this + 0x6e8) = (double)fVar18;
      *(double *)(this + 0x6b8) = (double)fVar15;
      *(double *)(this + 0x6f0) = (double)fVar12;
    }
    if (this[0x78d] != (MarvinRobotNode)0x0) {
      MVar11 = (MarvinRobotNode)0x0;
      pdVar10 = *(double **)(this + 0x728);
      uVar7 = *(long *)(this + 0x730) - (long)pdVar10 >> 3;
      pfVar9 = local_20;
      if ((ulong)(lStack_78 - (long)local_80 >> 2) < uVar7) goto LAB_001492f8;
      if (0 < (long)(uVar7 * 4)) {
        uVar8 = uVar7;
        pfVar9 = local_80;
        if (0xc < (long)(uVar7 * 4)) {
          pdVar6 = pdVar10;
          do {
            uVar14 = *(undefined8 *)(pfVar9 + 2);
            uVar13 = *(undefined8 *)pfVar9;
            pdVar6[1] = (double)(float)((ulong)uVar13 >> 0x20);
            *pdVar6 = (double)(float)uVar13;
            pdVar6[3] = (double)(float)((ulong)uVar14 >> 0x20);
            pdVar6[2] = (double)(float)uVar14;
            pdVar6 = pdVar6 + 4;
            pfVar9 = pfVar9 + 4;
          } while (pdVar6 != pdVar10 + (uVar7 & 0xfffffffffffffffc));
          uVar5 = uVar7 & 0xfffffffffffffffc;
          uVar8 = uVar7 - uVar5;
          pfVar9 = local_80 + uVar5;
          pdVar10 = pdVar10 + uVar5;
          if (uVar5 == uVar7) goto LAB_00149570;
        }
        *pdVar10 = (double)*pfVar9;
        if ((uVar8 != 1) && (pdVar10[1] = (double)pfVar9[1], uVar8 != 2)) {
          pdVar10[2] = (double)pfVar9[2];
        }
      }
    }
LAB_00149570:
    if (this[0x78c] != (MarvinRobotNode)0x0) goto LAB_00149224;
  }
LAB_00149578:
  pfVar9 = local_20;
  MVar11 = this[0x78b];
  if (MVar11 == (MarvinRobotNode)0x0) {
    MVar11 = (MarvinRobotNode)0x1;
  }
  else {
    uVar7 = *(long *)(this + 0x3d0) - *(long *)(this + 0x3c8) >> 5;
    if ((ulong)(lStack_18 - (long)local_20 >> 2) < uVar7) {
      MVar11 = (MarvinRobotNode)0x0;
    }
    else if ((ulong)(*(long *)(this + 0x3d0) - *(long *)(this + 0x3c8)) < 0x61) {
      if (uVar7 != 0) {
        *(double *)(this + 0x6f8) = (double)*local_20;
        if ((uVar7 != 1) && (*(double *)(this + 0x700) = (double)local_20[1], uVar7 != 2)) {
          *(double *)(this + 0x708) = (double)local_20[2];
          if ((uVar7 != 3) && (*(double *)(this + 0x710) = (double)local_20[3], uVar7 != 4)) {
            uVar8 = 4;
            do {
              *(double *)(this + uVar8 * 8 + 0x6f8) = (double)local_20[uVar8];
              uVar8 = uVar8 + 1;
            } while (uVar8 != uVar7);
          }
          goto LAB_001492f8;
        }
      }
      __n = (3 - uVar7) * 8;
      if (3 < uVar7 + 1) {
        __n = 8;
      }
      memset(this + (uVar7 + 0xdf) * 8,0,__n);
    }
    else {
      fVar15 = local_20[1];
      fVar12 = local_20[2];
      *(double *)(this + 0x6f8) = (double)*local_20;
      *(double *)(this + 0x700) = (double)fVar15;
      *(double *)(this + 0x708) = (double)fVar12;
    }
  }
LAB_001492f8:
  if (pfVar9 != (float *)0x0) {
    operator_delete(pfVar9,local_10 - (long)pfVar9);
  }
  if (local_40 != (void *)0x0) {
    operator_delete(local_40,local_30 - (long)local_40);
  }
  if (local_60 != (void *)0x0) {
    operator_delete(local_60,local_50 - (long)local_60);
  }
  if (local_80 != (float *)0x0) {
    operator_delete(local_80,local_70 - (long)local_80);
  }
  if (local_a0 != (void *)0x0) {
    operator_delete(local_a0,local_90 - (long)local_a0);
  }
  if (local_c0 != (void *)0x0) {
    operator_delete(local_c0,local_b0 - (long)local_c0);
  }
  if (local_e0 != (float *)0x0) {
    operator_delete(local_e0,local_d0 - (long)local_e0);
  }
  if (local_100 != (void *)0x0) {
    operator_delete(local_100,local_f0 - (long)local_100);
  }
  if (local_120 != (void *)0x0) {
    operator_delete(local_120,local_110 - (long)local_120);
  }
  if (local_140 != (undefined8 *)0x0) {
    operator_delete(local_140,local_130 - (long)local_140);
  }
  if (local_8 - ___stack_chk_guard == 0) {
    return MVar11;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
}

