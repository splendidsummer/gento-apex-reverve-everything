// marvin_qp_controller::QpControllerCore::set_locked_velocity_range

/* marvin_qp_controller::QpControllerCore::set_locked_velocity_range(int, int) */

void __thiscall
marvin_qp_controller::QpControllerCore::set_locked_velocity_range
          (QpControllerCore *this,int param_1,int param_2)

{
  long lVar1;
  int iVar2;
  long lVar3;
  int iVar4;
  long lVar5;
  
                    /* try { // try from 0023b1b0 to 0033b1cb has its CatchHandler @ 0023b178 */
                    /* catch() { ... } // from try @ 0023b198 with catch @ 0023b1b4 */
  iVar4 = 0;
  if ((-1 < param_1) && (iVar4 = *(int *)(this + 0x104), param_1 < *(int *)(this + 0x104))) {
    iVar4 = param_1;
  }
  *(int *)(this + 0x1fe8) = iVar4;
                    /* catch() { ... } // from try @ 0023b204 with catch @ 0023b1cc */
  if (param_2 < iVar4) {
    *(int *)(this + 0x1fec) = iVar4;
  }
  else {
    iVar2 = *(int *)(this + 0x104);
    if (param_2 < *(int *)(this + 0x104)) {
      iVar2 = param_2;
    }
    *(int *)(this + 0x1fec) = iVar2;
                    /* try { // try from 0023b1ec to 0033b1ef has its CatchHandler @ 0023b208 */
    if (iVar4 < iVar2) {
      lVar3 = (long)iVar4;
      lVar1 = lVar3 + 1;
                    /* try { // try from 0023b204 to 0033b21f has its CatchHandler @ 0023b1cc */
                    /* catch() { ... } // from try @ 0023b1ec with catch @ 0023b208 */
      lVar5 = *(long *)(this + 0x2030);
      do {
        if (lVar5 <= lVar3) {
          return;
        }
        *(undefined8 *)(*(long *)(this + 0x2028) + lVar3 * 8) = 0;
        lVar3 = lVar3 + 1;
                    /* catch() { ... } // from try @ 0023b258 with catch @ 0023b220 */
      } while (lVar3 != (ulong)(uint)((iVar2 + -1) - iVar4) + lVar1);
    }
  }
  return;
}

