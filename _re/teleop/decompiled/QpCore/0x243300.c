// marvin_qp_controller::QpControllerCore::update_kinematics

/* WARNING: Heritage AFTER dead removal. Example location: x0 : 0x0024356c */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* WARNING: Restarted to delay deadcode elimination for space: register */
/* marvin_qp_controller::QpControllerCore::update_kinematics() */

void __thiscall marvin_qp_controller::QpControllerCore::update_kinematics(QpControllerCore *this)

{
  DataTpl *pDVar1;
  ModelTpl *pMVar2;
  long lVar3;
  long lVar4;
  long lVar5;
  ulong uVar6;
  undefined8 *puVar7;
  int iVar8;
  double *pdVar9;
  Matrix3x *pMVar10;
  undefined8 *puVar11;
  undefined8 *puVar13;
  long lVar14;
  long lVar15;
  long lVar16;
  long lVar17;
  ulong uVar18;
  ulong uVar19;
  undefined8 *puVar20;
  long lVar21;
  undefined8 uVar22;
  undefined8 local_90;
  undefined8 uStack_88;
  void *local_78;
  undefined8 uStack_70;
  double local_68;
  double dStack_60;
  double local_58;
  double dStack_50;
  double dStack_48;
  double dStack_40;
  double local_38;
  double dStack_30;
  double local_28;
  double local_20;
  double dStack_18;
  double local_10;
  long local_8;
  undefined8 *puVar12;
  
  lVar16 = ___stack_chk_guard;
  pDVar1 = (DataTpl *)(this + 0x460);
  pMVar2 = (ModelTpl *)(this + 0x100);
  uStack_88 = *(undefined8 *)(this + 0x1f50);
  local_90 = *(undefined8 *)(this + 0x1f48);
                    /* try { // try from 00243338 to 0034333b has its CatchHandler @ 00243618 */
  local_8 = ___stack_chk_guard;
                    /* try { // try from 00243348 to 0034334b has its CatchHandler @ 002435f0 */
  local_78 = (void *)0x0;
  uStack_70 = 0;
  pinocchio::impl::
  forwardKinematics<double,0,pinocchio::JointCollectionDefaultTpl,Eigen::Ref<Eigen::Matrix<double,_1,1,0,_1,1>const,0,Eigen::InnerStride<1>>>
            (pMVar2,pDVar1,(MatrixBase *)&local_90);
  free(local_78);
                    /* try { // try from 00243368 to 0034336b has its CatchHandler @ 0024352c */
  pinocchio::computeJointJacobians<double,0,pinocchio::JointCollectionDefaultTpl>(pMVar2,pDVar1);
                    /* try { // try from 00243370 to 00343373 has its CatchHandler @ 00243404 */
  if (1 < *(uint *)(this + 0x114)) {
                    /* try { // try from 00243394 to 00343397 has its CatchHandler @ 0024352c */
                    /* try { // try from 00243398 to 0034339b has its CatchHandler @ 00243404 */
    lVar17 = 0x60;
                    /* try { // try from 002433a4 to 003433a7 has its CatchHandler @ 00243834 */
    lVar21 = 0xf0;
    uVar19 = 1;
    do {
                    /* try { // try from 002433b0 to 003433b3 has its CatchHandler @ 0024383c */
      uVar19 = uVar19 + 1;
                    /* catch() { ... } // from try @ 0024306c with catch @ 002433b8 */
      lVar15 = *(long *)(this + 0x608);
      lVar3 = *(long *)(this + 0x380) + lVar21;
      lVar21 = lVar21 + 0xf0;
      lVar14 = *(long *)(lVar3 + 0x20) * 0x60;
                    /* try { // try from 002433d8 to 003433db has its CatchHandler @ 00243520 */
      lVar4 = lVar15 + lVar14;
                    /* try { // try from 002433e0 to 003433f3 has its CatchHandler @ 0024350c */
      local_68 = *(double *)(lVar15 + lVar14) * *(double *)(lVar3 + 0x30) +
                 *(double *)(lVar4 + 0x18) * *(double *)(lVar3 + 0x38) +
                 *(double *)(lVar4 + 0x30) * *(double *)(lVar3 + 0x40);
      dStack_60 = ((double *)(lVar15 + lVar14))[1] * *(double *)(lVar3 + 0x30) +
                  *(double *)(lVar4 + 0x20) * *(double *)(lVar3 + 0x38) +
                  *(double *)(lVar4 + 0x38) * *(double *)(lVar3 + 0x40);
                    /* try { // try from 002433fc to 003433ff has its CatchHandler @ 002434f4 */
                    /* catch() { ... } // from try @ 00242fc8 with catch @ 00243404
                       catch() { ... } // from try @ 00243370 with catch @ 00243404
                       catch() { ... } // from try @ 00243398 with catch @ 00243404 */
      local_58 = *(double *)(lVar4 + 0x40) * *(double *)(lVar3 + 0x40) +
                 *(double *)(lVar3 + 0x38) * *(double *)(lVar4 + 0x28) +
                 *(double *)(lVar3 + 0x30) * *(double *)(lVar4 + 0x10);
      dStack_50 = *(double *)(lVar15 + lVar14) * *(double *)(lVar3 + 0x48) +
                  *(double *)(lVar4 + 0x18) * *(double *)(lVar3 + 0x50) +
                  *(double *)(lVar4 + 0x30) * *(double *)(lVar3 + 0x58);
      dStack_48 = ((double *)(lVar15 + lVar14))[1] * *(double *)(lVar3 + 0x48) +
                  *(double *)(lVar4 + 0x20) * *(double *)(lVar3 + 0x50) +
                  *(double *)(lVar4 + 0x38) * *(double *)(lVar3 + 0x58);
      dStack_40 = *(double *)(lVar4 + 0x40) * *(double *)(lVar3 + 0x58) +
                  *(double *)(lVar3 + 0x50) * *(double *)(lVar4 + 0x28) +
                  *(double *)(lVar3 + 0x48) * *(double *)(lVar4 + 0x10);
      lVar5 = *(long *)(this + 0x668) + lVar17;
      local_38 = *(double *)(lVar15 + lVar14) * *(double *)(lVar3 + 0x60) +
                 *(double *)(lVar4 + 0x18) * *(double *)(lVar3 + 0x68) +
                 *(double *)(lVar4 + 0x30) * *(double *)(lVar3 + 0x70);
      dStack_30 = ((double *)(lVar15 + lVar14))[1] * *(double *)(lVar3 + 0x60) +
                  *(double *)(lVar4 + 0x20) * *(double *)(lVar3 + 0x68) +
                  *(double *)(lVar4 + 0x38) * *(double *)(lVar3 + 0x70);
      local_28 = *(double *)(lVar4 + 0x40) * *(double *)(lVar3 + 0x70) +
                 *(double *)(lVar3 + 0x68) * *(double *)(lVar4 + 0x28) +
                 *(double *)(lVar3 + 0x60) * *(double *)(lVar4 + 0x10);
      local_20 = *(double *)(lVar15 + lVar14) * *(double *)(lVar3 + 0x78) +
                 *(double *)(lVar4 + 0x18) * *(double *)(lVar3 + 0x80) +
                 *(double *)(lVar4 + 0x30) * *(double *)(lVar3 + 0x88) + *(double *)(lVar4 + 0x48);
      dStack_18 = ((double *)(lVar15 + lVar14))[1] * *(double *)(lVar3 + 0x78) +
                  *(double *)(lVar4 + 0x20) * *(double *)(lVar3 + 0x80) +
                  *(double *)(lVar4 + 0x38) * *(double *)(lVar3 + 0x88) + *(double *)(lVar4 + 0x50);
                    /* try { // try from 002434f0 to 003434f3 has its CatchHandler @ 002424e0 */
                    /* catch() { ... } // from try @ 002433fc with catch @ 002434f4 */
                    /* catch() { ... } // from try @ 002433e0 with catch @ 0024350c */
      local_10 = *(double *)(lVar4 + 0x58) +
                 *(double *)(lVar4 + 0x40) * *(double *)(lVar3 + 0x88) +
                 *(double *)(lVar3 + 0x80) * *(double *)(lVar4 + 0x28) +
                 *(double *)(lVar3 + 0x78) * *(double *)(lVar4 + 0x10);
      pdVar9 = (double *)(*(long *)(this + 0x668) + lVar17);
      pdVar9[1] = dStack_60;
      *pdVar9 = local_68;
      lVar17 = lVar17 + 0x60;
                    /* catch() { ... } // from try @ 002433d8 with catch @ 00243520 */
      *(double *)(lVar5 + 0x18) = dStack_50;
      *(double *)(lVar5 + 0x10) = local_58;
                    /* catch() { ... } // from try @ 00242f18 with catch @ 0024352c
                       catch() { ... } // from try @ 00243368 with catch @ 0024352c
                       catch() { ... } // from try @ 00243394 with catch @ 0024352c */
      *(double *)(lVar5 + 0x28) = dStack_40;
      *(double *)(lVar5 + 0x20) = dStack_48;
                    /* catch() { ... } // from try @ 00242c5c with catch @ 00243534 */
      *(double *)(lVar5 + 0x38) = dStack_30;
      *(double *)(lVar5 + 0x30) = local_38;
      *(double *)(lVar5 + 0x40) = local_28;
      *(double *)(lVar5 + 0x50) = dStack_18;
      *(double *)(lVar5 + 0x48) = local_20;
      iVar8 = *(int *)(this + 0x114);
      *(double *)(lVar5 + 0x58) = local_10;
    } while (uVar19 < (ulong)(long)iVar8);
  }
  pinocchio::centerOfMass<double,0,pinocchio::JointCollectionDefaultTpl>(lVar16,pDVar1,0,0);
                    /* catch() { ... } // from try @ 00242bc8 with catch @ 00243570
                       catch() { ... } // from try @ 002432f4 with catch @ 00243570 */
  if (this[0x2120] == (QpControllerCore)0x0) goto LAB_00243578;
  uStack_88 = *(undefined8 *)(this + 0x1f50);
                    /* catch() { ... } // from try @ 002425b8 with catch @ 002435b0 */
  local_90 = *(undefined8 *)(this + 0x1f48);
                    /* catch() { ... } // from try @ 0024258c with catch @ 002435c0 */
  local_78 = (void *)0x0;
  uStack_70 = 0;
  pMVar10 = pinocchio::impl::
            jacobianCenterOfMass<double,0,pinocchio::JointCollectionDefaultTpl,Eigen::Ref<Eigen::Matrix<double,_1,1,0,_1,1>const,0,Eigen::InnerStride<1>>>
                      (pMVar2,pDVar1,(MatrixBase *)&local_90,false);
  free(local_78);
                    /* catch() { ... } // from try @ 00242e70 with catch @ 002435e8 */
  puVar7 = *(undefined8 **)pMVar10;
                    /* catch() { ... } // from try @ 00242e60 with catch @ 002435f0
                       catch() { ... } // from try @ 00243348 with catch @ 002435f0 */
  if (*(long *)(this + 0x2110) == 3) {
    lVar21 = *(long *)(this + 0x2118);
    lVar16 = 3;
    if (*(long *)(pMVar10 + 8) != lVar21) goto LAB_00243600;
  }
  else {
LAB_00243600:
    Eigen::PlainObjectBase<Eigen::Matrix<double,-1,-1,0,-1,-1>>::resize
              ((PlainObjectBase<Eigen::Matrix<double,_1,_1,0,_1,_1>> *)(this + 0x2108),3,
               *(long *)(pMVar10 + 8));
    lVar16 = *(long *)(this + 0x2110);
    lVar21 = *(long *)(this + 0x2118);
  }
  uVar18 = lVar16 * lVar21;
  puVar20 = *(undefined8 **)(this + 0x2108);
                    /* catch() { ... } // from try @ 00242db4 with catch @ 00243618
                       catch() { ... } // from try @ 00243338 with catch @ 00243618 */
  uVar19 = uVar18 - ((long)uVar18 >> 0x3f) & 0xfffffffffffffffe;
  lVar16 = (long)uVar18 / 2;
  if (0 < (long)uVar19) {
                    /* catch() { ... } // from try @ 00242d3c with catch @ 0024363c
                       catch() { ... } // from try @ 002432d8 with catch @ 0024363c */
    puVar11 = puVar7;
    puVar13 = puVar20;
    do {
      puVar12 = puVar11 + 2;
      uVar22 = *puVar11;
                    /* catch() { ... } // from try @ 00242bb0 with catch @ 00243644 */
      puVar13[1] = puVar11[1];
      *puVar13 = uVar22;
      puVar11 = puVar12;
      puVar13 = puVar13 + 2;
    } while (puVar12 != puVar7 + uVar19);
  }
  if ((long)uVar18 % 2 != 0 && (long)uVar18 % 2 < 0 == SBORROW8(uVar18,uVar19)) {
    uVar6 = -(uVar18 & 1);
    if (-1 < (long)uVar18) {
      uVar6 = uVar18 & 1;
    }
    if (puVar7 + lVar16 * 2 + 1 == puVar20 + lVar16 * 2 || uVar6 - 1 < 7) {
      do {
                    /* catch() { ... } // from try @ 00242d18 with catch @ 002436cc */
        puVar20[uVar19] = puVar7[uVar19];
        lVar16 = uVar19 + 1;
        if (uVar18 - lVar16 == 0) break;
        puVar20[lVar16] = puVar7[lVar16];
        uVar19 = uVar19 + 2;
                    /* catch() { ... } // from try @ 00242d0c with catch @ 002436ec */
      } while (uVar18 - uVar19 != 0);
    }
    else {
                    /* catch() { ... } // from try @ 00242afc with catch @ 00243684 */
                    /* catch() { ... } // from try @ 00242ec0 with catch @ 0024368c */
      lVar21 = 0;
      do {
        puVar11 = (undefined8 *)((long)puVar7 + lVar21 + lVar16 * 0x10);
        uVar22 = *puVar11;
                    /* catch() { ... } // from try @ 002430c8 with catch @ 0024369c */
        puVar13 = (undefined8 *)((long)(puVar20 + lVar16 * 2) + lVar21);
        puVar13[1] = puVar11[1];
        *puVar13 = uVar22;
        lVar21 = lVar21 + 0x10;
      } while (lVar21 != (uVar6 >> 1) * 0x10);
      lVar16 = (uVar6 & 0xfffffffffffffffe) + uVar19;
                    /* catch() { ... } // from try @ 002430b8 with catch @ 002436b4 */
      if ((uVar6 & 0xfffffffffffffffe) != uVar6) {
                    /* catch() { ... } // from try @ 00242560 with catch @ 002436bc */
        puVar20[lVar16] = puVar7[lVar16];
                    /* catch() { ... } // from try @ 00242ee0 with catch @ 002436c4 */
      }
    }
  }
LAB_00243578:
                    /* catch() { ... } // from try @ 00242bbc with catch @ 00243578 */
  if (local_8 - ___stack_chk_guard == 0) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
}

