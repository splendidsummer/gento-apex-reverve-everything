// marvin_qp_controller::QpControllerCore::set_joint_hold_mask

/* marvin_qp_controller::QpControllerCore::set_joint_hold_mask(std::vector<bool,
   std::allocator<bool> > const&, std::vector<double, std::allocator<double> > const&) */

void __thiscall
marvin_qp_controller::QpControllerCore::set_joint_hold_mask
          (QpControllerCore *this,vector *param_1,vector *param_2)

{
  int iVar1;
  bool bVar2;
  long lVar3;
  void *pvVar4;
  ulong *puVar5;
  ulong uVar6;
  long lVar7;
  ulong uVar8;
  uint uVar9;
  long lVar11;
  void *__dest;
  long lVar12;
  ulong uVar13;
  ulong *puVar14;
  size_t __n;
  double dVar15;
  ulong uVar10;
  
  if (param_1 == (vector *)(this + 0x1ff0)) {
    iVar1 = *(int *)(this + 0x104);
  }
  else {
                    /* try { // try from 00243748 to 0034374b has its CatchHandler @ 0024382c */
    uVar13 = (ulong)*(uint *)(param_1 + 0x18);
    puVar5 = *(ulong **)param_1;
                    /* try { // try from 00243754 to 00343757 has its CatchHandler @ 002437cc */
    puVar14 = *(ulong **)(param_1 + 0x10);
    __n = (long)puVar14 - (long)puVar5;
    __dest = *(void **)(this + 0x1ff0);
    uVar10 = uVar13 + __n * 8;
    uVar6 = *(long *)(this + 0x2010) - (long)__dest;
    if (uVar6 * 8 < uVar10) {
      if (__dest != (void *)0x0) {
        operator_delete((void *)(*(long *)(this + 0x2010) - uVar6),uVar6);
        *(undefined8 *)(this + 0x1ff0) = 0;
        *(undefined4 *)(this + 0x1ff8) = 0;
        *(undefined8 *)(this + 0x2000) = 0;
        *(undefined4 *)(this + 0x2008) = 0;
        puVar5 = *(ulong **)param_1;
        puVar14 = *(ulong **)(param_1 + 0x10);
        uVar13 = (ulong)*(uint *)(param_1 + 0x18);
        __n = (long)puVar14 - (long)puVar5;
        *(undefined8 *)(this + 0x2010) = 0;
        uVar10 = uVar13 + __n * 8;
      }
      __dest = (void *)0x0;
                    /* try { // try from 00243904 to 00343907 has its CatchHandler @ 00243d84 */
      if (uVar10 != 0) {
        uVar6 = (uVar10 + 0x3f >> 6) * 8;
        __dest = operator_new(uVar6);
                    /* try { // try from 0024391c to 0034391f has its CatchHandler @ 00243844 */
        uVar13 = uVar10 + 0x3f;
        if (-1 < (long)uVar10) {
          uVar13 = uVar10;
        }
        *(void **)(this + 0x2010) = (void *)((long)__dest + uVar6);
        *(void **)(this + 0x1ff0) = __dest;
        *(undefined4 *)(this + 0x1ff8) = 0;
        uVar6 = uVar10 & 0x3f;
        pvVar4 = (void *)((long)__dest + ((long)uVar13 >> 6) * 8);
        if (-1 < (long)-uVar10) {
          uVar6 = -(-uVar10 & 0x3f);
        }
        if ((long)uVar6 < 0) {
          uVar6 = uVar6 + 0x40;
          pvVar4 = (void *)((long)pvVar4 + -8);
        }
        *(void **)(this + 0x2000) = pvVar4;
        *(int *)(this + 0x2008) = (int)uVar6;
        puVar5 = *(ulong **)param_1;
        puVar14 = *(ulong **)(param_1 + 0x10);
        uVar13 = (ulong)*(uint *)(param_1 + 0x18);
        __n = (long)puVar14 - (long)puVar5;
      }
    }
    if (puVar5 != puVar14) {
      __dest = memmove(__dest,puVar5,__n);
    }
    puVar5 = (ulong *)((long)__dest + __n);
                    /* try { // try from 00243794 to 00343797 has its CatchHandler @ 002437a8 */
    uVar10 = 0;
    uVar9 = 0;
                    /* catch() { ... } // from try @ 0024274c with catch @ 00243798 */
    for (; uVar13 != 0; uVar13 = uVar13 - 1) {
      while( true ) {
        uVar8 = 1L << (uVar10 & 0x3f);
        uVar6 = *puVar5 & (uVar8 ^ 0xffffffffffffffff);
        if ((uVar8 & *puVar14) != 0) {
          uVar6 = *puVar5 | uVar8;
        }
                    /* catch() { ... } // from try @ 00243754 with catch @ 002437cc */
        *puVar5 = uVar6;
        if ((int)uVar10 != 0x3f) break;
        puVar14 = puVar14 + 1;
        puVar5 = puVar5 + 1;
        uVar13 = uVar13 - 1;
        uVar10 = 0;
        uVar9 = 0;
        if (uVar13 == 0) goto LAB_002437ec;
      }
      uVar9 = (int)uVar10 + 1;
      uVar10 = (ulong)uVar9;
                    /* catch() { ... } // from try @ 00243794 with catch @ 002437a8 */
    }
LAB_002437ec:
    iVar1 = *(int *)(this + 0x104);
                    /* catch() { ... } // from try @ 00242720 with catch @ 002437fc */
    *(ulong **)(this + 0x2000) = puVar5;
    *(uint *)(this + 0x2008) = uVar9;
  }
  if (0 < iVar1) {
    lVar12 = *(long *)param_1;
    uVar10 = 0;
    bVar2 = false;
                    /* catch() { ... } // from try @ 00242710 with catch @ 00243824
                       catch() { ... } // from try @ 002428ec with catch @ 00243824 */
    do {
                    /* catch() { ... } // from try @ 00243748 with catch @ 0024382c */
      lVar11 = uVar10 * 8;
                    /* catch() { ... } // from try @ 0024329c with catch @ 00243834
                       catch() { ... } // from try @ 002433a4 with catch @ 00243834 */
                    /* catch() { ... } // from try @ 00243268 with catch @ 0024383c
                       catch() { ... } // from try @ 002433b0 with catch @ 0024383c */
      if ((1L << (uVar10 & 0x3f) & *(ulong *)(lVar12 + ((long)uVar10 >> 6) * 8)) != 0) {
                    /* catch() { ... } // from try @ 0024391c with catch @ 00243844
                       catch() { ... } // from try @ 00243cf0 with catch @ 00243844
                       catch() { ... } // from try @ 00243d98 with catch @ 00243844 */
        dVar15 = *(double *)(*(long *)param_2 + uVar10 * 8);
        if (!bVar2) {
          bVar2 = *(double *)(*(long *)(this + 0x1f48) + uVar10 * 8) != dVar15;
        }
        lVar7 = *(long *)(this + 0x1f58);
        lVar3 = *(long *)(this + 0x2028);
        *(double *)(*(long *)(this + 0x1f48) + lVar11) = dVar15;
        *(double *)(lVar7 + lVar11) = dVar15;
        *(undefined8 *)(lVar3 + lVar11) = 0;
      }
      uVar10 = uVar10 + 1;
    } while ((int)uVar10 < iVar1);
    if (bVar2) {
      *(undefined8 *)(this + 0x20f0) = 0;
      *(undefined8 *)(this + 0x20f8) = 0;
      this[0x2100] = (QpControllerCore)0x0;
      this[0x2140] = (QpControllerCore)0x0;
      update_kinematics(this);
      return;
    }
  }
  return;
}

