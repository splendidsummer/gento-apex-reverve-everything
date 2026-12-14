// marvin_qp_controller::QpControllerCore::set_mechanical_energy_prefix_scale

/* marvin_qp_controller::QpControllerCore::set_mechanical_energy_prefix_scale(int, double) */

void __thiscall
marvin_qp_controller::QpControllerCore::set_mechanical_energy_prefix_scale
          (QpControllerCore *this,int param_1,double param_2)

{
  long lVar1;
  long lVar2;
  long lVar3;
  uint uVar4;
  double dVar5;
  
                    /* try { // try from 0023b3fc to 0033b417 has its CatchHandler @ 0023b3c4 */
                    /* catch() { ... } // from try @ 0023b3e4 with catch @ 0023b400 */
  uVar4 = 0;
                    /* catch() { ... } // from try @ 0023b450 with catch @ 0023b418 */
  if ((-1 < param_1) && (uVar4 = *(uint *)(this + 0x104), param_1 < (int)*(uint *)(this + 0x104))) {
    uVar4 = param_1;
  }
                    /* try { // try from 0023b438 to 0033b43b has its CatchHandler @ 0023b454 */
  if (param_2 <= 0.0) {
    param_2 = 0.0;
  }
                    /* try { // try from 0023b450 to 0033b46b has its CatchHandler @ 0023b418 */
                    /* catch() { ... } // from try @ 0023b438 with catch @ 0023b454 */
  if (*(long *)(this + 0x2058) - *(long *)(this + 0x2050) !=
      *(long *)(this + 0x2070) - *(long *)(this + 0x2068)) {
    std::vector<double,std::allocator<double>>::operator=
              ((vector<double,std::allocator<double>> *)(this + 0x2068),(vector *)(this + 0x2050));
  }
                    /* catch() { ... } // from try @ 0023b4a4 with catch @ 0023b46c */
  std::vector<double,std::allocator<double>>::operator=
            ((vector<double,std::allocator<double>> *)(this + 0x2050),(vector *)(this + 0x2068));
  if (0 < (int)uVar4) {
    lVar3 = *(long *)(this + 0x2068);
    lVar2 = *(long *)(this + 0x2050);
                    /* try { // try from 0023b48c to 0033b48f has its CatchHandler @ 0023b4a8 */
    if (lVar3 + 8 == lVar2 || uVar4 - 1 < 5) {
      lVar1 = 0;
      do {
                    /* try { // try from 0023b4f8 to 0033b513 has its CatchHandler @ 0023b4c0 */
        *(double *)(lVar2 + lVar1 * 8) = *(double *)(lVar3 + lVar1 * 8) * param_2;
                    /* catch() { ... } // from try @ 0023b4e0 with catch @ 0023b4fc */
        lVar1 = lVar1 + 1;
      } while ((int)lVar1 < (int)uVar4);
                    /* catch() { ... } // from try @ 0023b54c with catch @ 0023b514 */
      return;
    }
    lVar1 = 0;
                    /* try { // try from 0023b4a4 to 0033b4bf has its CatchHandler @ 0023b46c */
    do {
                    /* catch() { ... } // from try @ 0023b48c with catch @ 0023b4a8 */
      dVar5 = *(double *)(lVar3 + lVar1);
      ((double *)(lVar2 + lVar1))[1] = ((double *)(lVar3 + lVar1))[1] * param_2;
      *(double *)(lVar2 + lVar1) = dVar5 * param_2;
      lVar1 = lVar1 + 0x10;
    } while ((ulong)(uVar4 >> 1) * 0x10 - lVar1 != 0);
                    /* catch() { ... } // from try @ 0023b4f8 with catch @ 0023b4c0 */
    if ((uVar4 & 1) != 0) {
      *(double *)(lVar2 + (ulong)(uVar4 & 0xfffffffe) * 8) =
           *(double *)(lVar3 + (ulong)(uVar4 & 0xfffffffe) * 8) * param_2;
    }
  }
                    /* try { // try from 0023b4e0 to 0033b4e3 has its CatchHandler @ 0023b4fc */
  return;
}

