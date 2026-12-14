// marvin_qp_controller::QpControllerCore::anchor_tasks_to_configuration

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* marvin_qp_controller::QpControllerCore::anchor_tasks_to_configuration(bool) */

void __thiscall
marvin_qp_controller::QpControllerCore::anchor_tasks_to_configuration
          (QpControllerCore *this,bool param_1)

{
  long lVar1;
  long lVar2;
  undefined8 *puVar3;
  long lVar4;
  long lVar5;
  undefined8 uVar6;
  undefined8 local_68;
  undefined8 uStack_60;
  undefined8 local_58;
  undefined8 uStack_50;
  undefined8 local_48;
  undefined8 uStack_40;
  undefined8 local_38;
  undefined8 uStack_30;
  undefined8 local_28;
  undefined8 local_20;
  undefined8 uStack_18;
  undefined8 local_10;
  
  lVar2 = ___stack_chk_guard;
                    /* catch() { ... } // from try @ 00243a34 with catch @ 00243d44 */
                    /* catch() { ... } // from try @ 00243b08 with catch @ 00243d50 */
                    /* catch() { ... } // from try @ 00243c8c with catch @ 00243d54 */
                    /* catch() { ... } // from try @ 00243b44 with catch @ 00243d64
                       catch() { ... } // from try @ 00243c64 with catch @ 00243d64 */
  update_kinematics(this);
  lVar4 = *(long *)(this + 0x1f68);
                    /* catch() { ... } // from try @ 00243ac8 with catch @ 00243d6c */
  lVar5 = *(long *)(this + 0x1f70);
  if (lVar5 != lVar4) {
                    /* catch() { ... } // from try @ 00243a98 with catch @ 00243d7c
                       catch() { ... } // from try @ 00243c58 with catch @ 00243d7c
                       catch() { ... } // from try @ 00243cbc with catch @ 00243d7c */
                    /* catch() { ... } // from try @ 00243904 with catch @ 00243d84 */
    if (param_1) {
      do {
                    /* catch() { ... } // from try @ 00243e88 with catch @ 00243db0
                       catch() { ... } // from try @ 002442c0 with catch @ 00243db0 */
        while (*(char *)(lVar4 + 0x99) == '\0') {
          current_task_placement((FrameTask *)this);
          lVar1 = lVar4 + 0x1a0;
          *(undefined8 *)(lVar4 + 0x118) = uStack_60;
          *(undefined8 *)(lVar4 + 0x110) = local_68;
          *(undefined8 *)(lVar4 + 0x128) = uStack_50;
          *(undefined8 *)(lVar4 + 0x120) = local_58;
          *(undefined8 *)(lVar4 + 0x138) = uStack_40;
          *(undefined8 *)(lVar4 + 0x130) = local_48;
          *(undefined8 *)(lVar4 + 0x148) = uStack_30;
          *(undefined8 *)(lVar4 + 0x140) = local_38;
          *(undefined8 *)(lVar4 + 0x150) = local_28;
          *(undefined8 *)(lVar4 + 0x160) = uStack_18;
          *(undefined8 *)(lVar4 + 0x158) = local_20;
          *(undefined8 *)(lVar4 + 0x168) = local_10;
          lVar4 = lVar1;
          if (lVar5 == lVar1) goto LAB_00243e0c;
        }
        puVar3 = *(undefined8 **)(this + 0x1158);
        lVar1 = lVar4 + 0x1a0;
        uVar6 = *puVar3;
                    /* try { // try from 00243d98 to 00343d9b has its CatchHandler @ 00243844 */
        *(undefined8 *)(lVar4 + 0x178) = puVar3[1];
        *(undefined8 *)(lVar4 + 0x170) = uVar6;
                    /* catch() { ... } // from try @ 00243be4 with catch @ 00243d9c
                       catch() { ... } // from try @ 00243d24 with catch @ 00243d9c */
        *(undefined8 *)(lVar4 + 0x180) = puVar3[2];
                    /* catch() { ... } // from try @ 00243c0c with catch @ 00243da4 */
        lVar4 = lVar1;
      } while (lVar5 != lVar1);
    }
    else {
      do {
        while (*(char *)(lVar4 + 0x99) != '\0') {
                    /* try { // try from 00243e70 to 00343e73 has its CatchHandler @ 002442c4 */
          if (((ABS(*(double *)(lVar4 + 0x170)) <= 0.0) && (ABS(*(double *)(lVar4 + 0x178)) <= 0.0))
             && (ABS(*(double *)(lVar4 + 0x180)) <= 0.0)) {
            puVar3 = *(undefined8 **)(this + 0x1158);
            uVar6 = *puVar3;
            *(undefined8 *)(lVar4 + 0x178) = puVar3[1];
            *(undefined8 *)(lVar4 + 0x170) = uVar6;
            *(undefined8 *)(lVar4 + 0x180) = puVar3[2];
          }
          lVar4 = lVar4 + 0x1a0;
          if (lVar5 == lVar4) goto LAB_00243e0c;
        }
        current_task_placement((FrameTask *)this);
                    /* try { // try from 00243e88 to 00343e8b has its CatchHandler @ 00243db0 */
        lVar1 = lVar4 + 0x1a0;
        *(undefined8 *)(lVar4 + 0x118) = uStack_60;
        *(undefined8 *)(lVar4 + 0x110) = local_68;
        *(undefined8 *)(lVar4 + 0x128) = uStack_50;
        *(undefined8 *)(lVar4 + 0x120) = local_58;
        *(undefined8 *)(lVar4 + 0x138) = uStack_40;
        *(undefined8 *)(lVar4 + 0x130) = local_48;
        *(undefined8 *)(lVar4 + 0x148) = uStack_30;
        *(undefined8 *)(lVar4 + 0x140) = local_38;
        *(undefined8 *)(lVar4 + 0x150) = local_28;
        *(undefined8 *)(lVar4 + 0x160) = uStack_18;
        *(undefined8 *)(lVar4 + 0x158) = local_20;
        *(undefined8 *)(lVar4 + 0x168) = local_10;
        lVar4 = lVar1;
      } while (lVar5 != lVar1);
    }
  }
LAB_00243e0c:
  if (lVar2 - ___stack_chk_guard == 0) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(&__stack_chk_guard,0,lVar2 - ___stack_chk_guard);
}

