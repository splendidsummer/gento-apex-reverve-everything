// marvin_qp_controller::QpControllerCore::set_velocity_limit_range_scale

/* marvin_qp_controller::QpControllerCore::set_velocity_limit_range_scale(int, int, double) */

void __thiscall
marvin_qp_controller::QpControllerCore::set_velocity_limit_range_scale
          (QpControllerCore *this,int param_1,int param_2,double param_3)

{
  long lVar1;
  int iVar2;
  long lVar3;
  int iVar4;
  long lVar5;
  
  iVar4 = 0;
                    /* try { // try from 0023b2ac to 0033b2c7 has its CatchHandler @ 0023b274 */
                    /* catch() { ... } // from try @ 0023b294 with catch @ 0023b2b0 */
  if ((-1 < param_1) && (iVar4 = *(int *)(this + 0x104), param_1 < *(int *)(this + 0x104))) {
    iVar4 = param_1;
  }
  *(int *)(this + 0x2018) = iVar4;
  iVar2 = iVar4;
                    /* catch() { ... } // from try @ 0023b300 with catch @ 0023b2c8 */
  if ((iVar4 <= param_2) && (iVar2 = *(int *)(this + 0x104), param_2 < *(int *)(this + 0x104))) {
    iVar2 = param_2;
  }
  *(int *)(this + 0x201c) = iVar2;
  if (param_3 < 0.0) {
    *(undefined8 *)(this + 0x2020) = 0;
  }
  else {
                    /* try { // try from 0023b2e8 to 0033b2eb has its CatchHandler @ 0023b304 */
    if (1.0 < param_3) {
      *(undefined8 *)(this + 0x2020) = 0x3ff0000000000000;
      return;
    }
    *(double *)(this + 0x2020) = param_3;
    if (param_3 != 0.0) {
      return;
    }
  }
                    /* try { // try from 0023b300 to 0033b31b has its CatchHandler @ 0023b2c8 */
                    /* catch() { ... } // from try @ 0023b2e8 with catch @ 0023b304 */
  if (iVar4 < iVar2) {
    lVar3 = (long)iVar4;
    lVar1 = lVar3 + 1;
                    /* catch() { ... } // from try @ 0023b354 with catch @ 0023b31c */
    lVar5 = *(long *)(this + 0x2030);
    do {
                    /* try { // try from 0023b33c to 0033b33f has its CatchHandler @ 0023b358 */
      if (lVar5 <= lVar3) {
        return;
      }
      *(undefined8 *)(*(long *)(this + 0x2028) + lVar3 * 8) = 0;
      lVar3 = lVar3 + 1;
    } while (lVar3 != (ulong)((iVar2 - iVar4) - 1) + lVar1);
  }
  return;
}

