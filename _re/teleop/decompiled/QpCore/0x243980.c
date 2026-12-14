// marvin_qp_controller::QpControllerCore::sync_configuration_from_positions

/* marvin_qp_controller::QpControllerCore::sync_configuration_from_positions(std::vector<double,
   std::allocator<double> > const&) */

undefined8 __thiscall
marvin_qp_controller::QpControllerCore::sync_configuration_from_positions
          (QpControllerCore *this,vector *param_1)

{
  ulong uVar1;
  uint uVar2;
  undefined1 (*pauVar3) [16];
  undefined1 (*pauVar4) [16];
  undefined1 (*pauVar5) [16];
  undefined8 uVar6;
  undefined8 *__ptr;
  long lVar7;
  ulong uVar8;
  undefined8 *puVar9;
  uint uVar11;
  size_t __n;
  undefined8 *puVar12;
  long lVar13;
  long lVar14;
  long lVar15;
  undefined8 *puVar16;
  ulong uVar17;
  long lVar18;
  long lVar21;
  undefined1 auVar19 [16];
  undefined1 auVar20 [16];
  long lVar22;
  undefined1 auVar23 [16];
  long lVar25;
  undefined1 auVar24 [16];
  double dVar26;
  long lVar27;
  double dVar30;
  long lVar31;
  undefined1 auVar28 [16];
  undefined1 auVar29 [16];
  long lVar32;
  long lVar33;
  double dVar34;
  double dVar35;
  long lVar36;
  long lVar37;
  undefined8 *puVar10;
  
  lVar15 = *(long *)param_1;
  if (*(long *)(param_1 + 8) == lVar15) {
                    /* try { // try from 00243c8c to 00343c8f has its CatchHandler @ 00243d54 */
    return 0;
  }
  uVar17 = *(ulong *)(this + 0x1f50);
  uVar11 = (uint)(*(long *)(param_1 + 8) - lVar15 >> 3);
  uVar2 = (uint)uVar17;
  if ((int)uVar11 <= (int)(uint)uVar17) {
    uVar2 = uVar11;
  }
  puVar16 = *(undefined8 **)(this + 0x1f48);
  if (0 < (int)uVar2) {
    lVar13 = *(long *)(this + 0x360);
    lVar14 = *(long *)(this + 0x350);
    if ((uVar2 - 1 < 2 || (undefined8 *)(lVar15 + 8) == puVar16) ||
        ((undefined8 *)(lVar13 + 8) == puVar16 || (undefined8 *)(lVar14 + 8) == puVar16)) {
      lVar7 = 0;
      do {
        dVar34 = *(double *)(lVar14 + lVar7 * 8);
        dVar30 = *(double *)(lVar15 + lVar7 * 8);
        dVar26 = dVar30;
                    /* try { // try from 00243cbc to 00343cbf has its CatchHandler @ 00243d7c */
                    /* catch() { ... } // from try @ 00243a5c with catch @ 00243cc0 */
        if (((ABS(dVar34) <= 1.79769313486232e+308) && (ABS(dVar34) < 1e+20)) &&
           (dVar26 = dVar34, dVar34 <= dVar30)) {
          dVar26 = dVar30;
                    /* try { // try from 00243d0c to 00343d0f has its CatchHandler @ 00243d28 */
        }
        dVar34 = *(double *)(lVar13 + lVar7 * 8);
        dVar30 = dVar26;
                    /* try { // try from 00243cf0 to 00343cf3 has its CatchHandler @ 00243844 */
        if (((ABS(dVar34) <= 1.79769313486232e+308) && (ABS(dVar34) < 1e+20)) &&
           (dVar30 = dVar34, dVar26 <= dVar34)) {
          dVar30 = dVar26;
        }
        puVar16[lVar7] = dVar30;
        lVar7 = lVar7 + 1;
      } while ((int)lVar7 < (int)uVar2);
    }
    else {
      lVar7 = 0;
      do {
        pauVar3 = (undefined1 (*) [16])(lVar14 + lVar7);
        pauVar4 = (undefined1 (*) [16])(lVar13 + lVar7);
        dVar34 = ABS(*(double *)*pauVar3);
        dVar35 = ABS(*(double *)(*pauVar3 + 8));
        dVar26 = ABS(*(double *)*pauVar4);
        dVar30 = ABS(*(double *)(*pauVar4 + 8));
                    /* try { // try from 00243a34 to 00343a43 has its CatchHandler @ 00243d44 */
        pauVar5 = (undefined1 (*) [16])(lVar15 + lVar7);
        lVar36 = -(ulong)(dVar34 < 1e+20);
        lVar37 = -(ulong)(dVar35 < 1e+20);
        lVar32 = -(ulong)(*(double *)*pauVar5 < *(double *)*pauVar3);
        lVar33 = -(ulong)(*(double *)(*pauVar5 + 8) < *(double *)(*pauVar3 + 8));
        auVar20[8] = SUB81(dVar35,0);
        auVar20._0_8_ = dVar34;
        auVar20[9] = (char)((ulong)dVar35 >> 8);
        auVar20[10] = (char)((ulong)dVar35 >> 0x10);
        auVar20[0xb] = (char)((ulong)dVar35 >> 0x18);
        auVar20[0xc] = (char)((ulong)dVar35 >> 0x20);
        auVar20[0xd] = (char)((ulong)dVar35 >> 0x28);
        auVar20[0xe] = (char)((ulong)dVar35 >> 0x30);
        auVar20[0xf] = (char)((ulong)dVar35 >> 0x38);
        auVar23[8] = SUB81(dVar30,0);
        auVar23._0_8_ = dVar26;
        auVar23[9] = (char)((ulong)dVar30 >> 8);
        auVar23[10] = (char)((ulong)dVar30 >> 0x10);
        auVar23[0xb] = (char)((ulong)dVar30 >> 0x18);
        auVar23[0xc] = (char)((ulong)dVar30 >> 0x20);
        auVar23[0xd] = (char)((ulong)dVar30 >> 0x28);
        auVar23[0xe] = (char)((ulong)dVar30 >> 0x30);
        auVar23[0xf] = (char)((ulong)dVar30 >> 0x38);
                    /* try { // try from 00243a5c to 00343a5f has its CatchHandler @ 00243cc0 */
        lVar27 = -(ulong)(dVar26 < 1e+20);
        lVar31 = -(ulong)(dVar30 < 1e+20);
        lVar18 = -(ulong)(1.79769313486232e+308 < dVar34);
        lVar21 = -(ulong)(1.79769313486232e+308 < auVar20._8_8_);
        lVar22 = -(ulong)(1.79769313486232e+308 < dVar26);
        lVar25 = -(ulong)(1.79769313486232e+308 < auVar23._8_8_);
        auVar19[0] = ~(byte)lVar18 & (byte)lVar36;
        auVar19[1] = ~(byte)((ulong)lVar18 >> 8) & (byte)((ulong)lVar36 >> 8);
        auVar19[2] = ~(byte)((ulong)lVar18 >> 0x10) & (byte)((ulong)lVar36 >> 0x10);
        auVar19[3] = ~(byte)((ulong)lVar18 >> 0x18) & (byte)((ulong)lVar36 >> 0x18);
        auVar19[4] = ~(byte)((ulong)lVar18 >> 0x20) & (byte)((ulong)lVar36 >> 0x20);
        auVar19[5] = ~(byte)((ulong)lVar18 >> 0x28) & (byte)((ulong)lVar36 >> 0x28);
        auVar19[6] = ~(byte)((ulong)lVar18 >> 0x30) & (byte)((ulong)lVar36 >> 0x30);
        auVar19[7] = ~(byte)((ulong)lVar18 >> 0x38) & (byte)((ulong)lVar36 >> 0x38);
        auVar19[8] = ~(byte)lVar21 & (byte)lVar37;
        auVar19[9] = ~(byte)((ulong)lVar21 >> 8) & (byte)((ulong)lVar37 >> 8);
        auVar19[10] = ~(byte)((ulong)lVar21 >> 0x10) & (byte)((ulong)lVar37 >> 0x10);
        auVar19[0xb] = ~(byte)((ulong)lVar21 >> 0x18) & (byte)((ulong)lVar37 >> 0x18);
        auVar19[0xc] = ~(byte)((ulong)lVar21 >> 0x20) & (byte)((ulong)lVar37 >> 0x20);
        auVar19[0xd] = ~(byte)((ulong)lVar21 >> 0x28) & (byte)((ulong)lVar37 >> 0x28);
        auVar19[0xe] = ~(byte)((ulong)lVar21 >> 0x30) & (byte)((ulong)lVar37 >> 0x30);
        auVar19[0xf] = ~(byte)((ulong)lVar21 >> 0x38) & (byte)((ulong)lVar37 >> 0x38);
        auVar24[0] = ~(byte)lVar22 & (byte)lVar27;
        auVar24[1] = ~(byte)((ulong)lVar22 >> 8) & (byte)((ulong)lVar27 >> 8);
        auVar24[2] = ~(byte)((ulong)lVar22 >> 0x10) & (byte)((ulong)lVar27 >> 0x10);
        auVar24[3] = ~(byte)((ulong)lVar22 >> 0x18) & (byte)((ulong)lVar27 >> 0x18);
        auVar24[4] = ~(byte)((ulong)lVar22 >> 0x20) & (byte)((ulong)lVar27 >> 0x20);
        auVar24[5] = ~(byte)((ulong)lVar22 >> 0x28) & (byte)((ulong)lVar27 >> 0x28);
        auVar24[6] = ~(byte)((ulong)lVar22 >> 0x30) & (byte)((ulong)lVar27 >> 0x30);
        auVar24[7] = ~(byte)((ulong)lVar22 >> 0x38) & (byte)((ulong)lVar27 >> 0x38);
        auVar24[8] = ~(byte)lVar25 & (byte)lVar31;
        auVar24[9] = ~(byte)((ulong)lVar25 >> 8) & (byte)((ulong)lVar31 >> 8);
        auVar24[10] = ~(byte)((ulong)lVar25 >> 0x10) & (byte)((ulong)lVar31 >> 0x10);
        auVar24[0xb] = ~(byte)((ulong)lVar25 >> 0x18) & (byte)((ulong)lVar31 >> 0x18);
        auVar24[0xc] = ~(byte)((ulong)lVar25 >> 0x20) & (byte)((ulong)lVar31 >> 0x20);
        auVar24[0xd] = ~(byte)((ulong)lVar25 >> 0x28) & (byte)((ulong)lVar31 >> 0x28);
        auVar24[0xe] = ~(byte)((ulong)lVar25 >> 0x30) & (byte)((ulong)lVar31 >> 0x30);
        auVar24[0xf] = ~(byte)((ulong)lVar25 >> 0x38) & (byte)((ulong)lVar31 >> 0x38);
        auVar28[0] = auVar19[0] & ~(byte)lVar32;
        auVar28[1] = auVar19[1] & ~(byte)((ulong)lVar32 >> 8);
        auVar28[2] = auVar19[2] & ~(byte)((ulong)lVar32 >> 0x10);
        auVar28[3] = auVar19[3] & ~(byte)((ulong)lVar32 >> 0x18);
        auVar28[4] = auVar19[4] & ~(byte)((ulong)lVar32 >> 0x20);
        auVar28[5] = auVar19[5] & ~(byte)((ulong)lVar32 >> 0x28);
        auVar28[6] = auVar19[6] & ~(byte)((ulong)lVar32 >> 0x30);
        auVar28[7] = auVar19[7] & ~(byte)((ulong)lVar32 >> 0x38);
        auVar28[8] = auVar19[8] & ~(byte)lVar33;
        auVar28[9] = auVar19[9] & ~(byte)((ulong)lVar33 >> 8);
        auVar28[10] = auVar19[10] & ~(byte)((ulong)lVar33 >> 0x10);
        auVar28[0xb] = auVar19[0xb] & ~(byte)((ulong)lVar33 >> 0x18);
        auVar28[0xc] = auVar19[0xc] & ~(byte)((ulong)lVar33 >> 0x20);
        auVar28[0xd] = auVar19[0xd] & ~(byte)((ulong)lVar33 >> 0x28);
        auVar28[0xe] = auVar19[0xe] & ~(byte)((ulong)lVar33 >> 0x30);
        auVar28[0xf] = auVar19[0xf] & ~(byte)((ulong)lVar33 >> 0x38);
        auVar20 = *pauVar5 ^ (*pauVar5 ^ *pauVar3 ^ (*pauVar3 ^ *pauVar5) & auVar28) & auVar19;
        lVar18 = -(ulong)(*(double *)*pauVar4 < auVar20._0_8_);
        lVar21 = -(ulong)(*(double *)(*pauVar4 + 8) < auVar20._8_8_);
        auVar29[0] = auVar24[0] & ~(byte)lVar18;
        auVar29[1] = auVar24[1] & ~(byte)((ulong)lVar18 >> 8);
        auVar29[2] = auVar24[2] & ~(byte)((ulong)lVar18 >> 0x10);
        auVar29[3] = auVar24[3] & ~(byte)((ulong)lVar18 >> 0x18);
        auVar29[4] = auVar24[4] & ~(byte)((ulong)lVar18 >> 0x20);
        auVar29[5] = auVar24[5] & ~(byte)((ulong)lVar18 >> 0x28);
        auVar29[6] = auVar24[6] & ~(byte)((ulong)lVar18 >> 0x30);
        auVar29[7] = auVar24[7] & ~(byte)((ulong)lVar18 >> 0x38);
        auVar29[8] = auVar24[8] & ~(byte)lVar21;
        auVar29[9] = auVar24[9] & ~(byte)((ulong)lVar21 >> 8);
        auVar29[10] = auVar24[10] & ~(byte)((ulong)lVar21 >> 0x10);
        auVar29[0xb] = auVar24[0xb] & ~(byte)((ulong)lVar21 >> 0x18);
        auVar29[0xc] = auVar24[0xc] & ~(byte)((ulong)lVar21 >> 0x20);
        auVar29[0xd] = auVar24[0xd] & ~(byte)((ulong)lVar21 >> 0x28);
        auVar29[0xe] = auVar24[0xe] & ~(byte)((ulong)lVar21 >> 0x30);
        auVar29[0xf] = auVar24[0xf] & ~(byte)((ulong)lVar21 >> 0x38);
        auVar20 = auVar20 ^ (auVar20 ^ *pauVar4 ^ (*pauVar4 ^ auVar20) & auVar29) & auVar24;
        ((undefined8 *)((long)puVar16 + lVar7))[1] = auVar20._8_8_;
        *(undefined8 *)((long)puVar16 + lVar7) = auVar20._0_8_;
                    /* try { // try from 00243a98 to 00343a9b has its CatchHandler @ 00243d7c */
        lVar7 = lVar7 + 0x10;
      } while (lVar7 != (ulong)(uVar2 >> 1) * 0x10);
      uVar8 = (ulong)(uVar2 & 0xfffffffe);
      if ((uVar2 & 1) != 0) {
        dVar34 = *(double *)(lVar14 + uVar8 * 8);
        dVar30 = *(double *)(lVar15 + uVar8 * 8);
        dVar26 = dVar30;
                    /* try { // try from 00243ac8 to 00343acb has its CatchHandler @ 00243d6c */
        if (((ABS(dVar34) <= 1.79769313486232e+308) && (ABS(dVar34) < 1e+20)) &&
           (dVar26 = dVar34, dVar34 <= dVar30)) {
          dVar26 = dVar30;
        }
        dVar34 = *(double *)(lVar13 + uVar8 * 8);
        dVar30 = dVar26;
        if (((ABS(dVar34) <= 1.79769313486232e+308) && (ABS(dVar34) < 1e+20)) &&
           (dVar30 = dVar34, dVar26 <= dVar34)) {
          dVar30 = dVar26;
        }
        puVar16[uVar8] = dVar30;
      }
    }
  }
                    /* try { // try from 00243b08 to 00343b0b has its CatchHandler @ 00243d50 */
  __ptr = *(undefined8 **)(this + 0x1f58);
  uVar8 = *(ulong *)(this + 0x1f60);
  if (uVar17 != *(ulong *)(this + 0x1f60)) {
                    /* try { // try from 00243c58 to 00343c5b has its CatchHandler @ 00243d7c */
    free(__ptr);
    __ptr = (undefined8 *)0x0;
                    /* try { // try from 00243c64 to 00343c67 has its CatchHandler @ 00243d64 */
                    /* try { // try from 00243d24 to 00343d27 has its CatchHandler @ 00243d9c */
                    /* catch() { ... } // from try @ 00243d0c with catch @ 00243d28 */
    if ((0 < (long)uVar17) &&
       ((0x1fffffffffffffff < (long)uVar17 ||
        (__ptr = malloc(uVar17 << 3), __ptr == (undefined8 *)0x0)))) {
                    /* WARNING: Subroutine does not return */
      Eigen::internal::throw_std_bad_alloc();
    }
    *(undefined8 **)(this + 0x1f58) = __ptr;
    *(ulong *)(this + 0x1f60) = uVar17;
    uVar8 = uVar17;
  }
  uVar17 = uVar8 - ((long)uVar8 >> 0x3f) & 0xfffffffffffffffe;
  lVar15 = (long)uVar8 / 2;
  if (0 < (long)uVar17) {
    puVar9 = puVar16;
    puVar12 = __ptr;
    do {
      puVar10 = puVar9 + 2;
      uVar6 = *puVar9;
                    /* try { // try from 00243b44 to 00343b4f has its CatchHandler @ 00243d64 */
      puVar12[1] = puVar9[1];
      *puVar12 = uVar6;
      puVar9 = puVar10;
      puVar12 = puVar12 + 2;
    } while (puVar10 != puVar16 + uVar17);
  }
  if ((long)uVar17 < (long)uVar8) {
    uVar1 = -(uVar8 & 1);
    if (-1 < (long)uVar8) {
      uVar1 = uVar8 & 1;
    }
    if (puVar16 + lVar15 * 2 + 1 == __ptr + lVar15 * 2 || uVar1 - 1 < 7) {
      do {
        __ptr[uVar17] = puVar16[uVar17];
        uVar1 = uVar17 + 1;
        if (uVar1 == uVar8) break;
        __ptr[uVar1] = puVar16[uVar1];
        uVar17 = uVar17 + 2;
      } while (uVar17 != uVar8);
    }
    else {
      lVar13 = 0;
      do {
        puVar9 = (undefined8 *)((long)puVar16 + lVar13 + lVar15 * 0x10);
        uVar6 = *puVar9;
        puVar12 = (undefined8 *)((long)(__ptr + lVar15 * 2) + lVar13);
        puVar12[1] = puVar9[1];
        *puVar12 = uVar6;
        lVar13 = lVar13 + 0x10;
      } while (lVar13 != (uVar1 >> 1) * 0x10);
      lVar15 = (uVar1 & 0xfffffffffffffffe) + uVar17;
      if (uVar1 != (uVar1 & 0xfffffffffffffffe)) {
        __ptr[lVar15] = puVar16[lVar15];
      }
    }
  }
  if (0 < *(long *)(this + 0x2030)) {
    __n = *(long *)(this + 0x2030) << 3;
    if (__n != 0) {
      memset(*(void **)(this + 0x2028),0,__n);
    }
  }
                    /* try { // try from 00243be4 to 00343bf3 has its CatchHandler @ 00243d9c */
  *(undefined8 *)(this + 0x20f0) = 0;
  *(undefined8 *)(this + 0x20f8) = 0;
  this[0x2100] = (QpControllerCore)0x0;
  this[0x2140] = (QpControllerCore)0x0;
  update_kinematics(this);
                    /* try { // try from 00243c0c to 00343c0f has its CatchHandler @ 00243da4 */
  return 1;
}

