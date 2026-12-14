// marvin_qp_controller::QpControllerCore::set_velocity_limit_scale

/* marvin_qp_controller::QpControllerCore::set_velocity_limit_scale(double) */

void __thiscall
marvin_qp_controller::QpControllerCore::set_velocity_limit_scale
          (QpControllerCore *this,double param_1)

{
                    /* try { // try from 0023b144 to 0033b147 has its CatchHandler @ 0023b160 */
  if (param_1 < 0.0) {
                    /* catch() { ... } // from try @ 0023b144 with catch @ 0023b160 */
    *(undefined8 *)(this + 0x2080) = 0;
    return;
  }
  if (param_1 <= 1.0) {
    *(double *)(this + 0x2080) = param_1;
                    /* try { // try from 0023b15c to 0033b177 has its CatchHandler @ 0023b124 */
    return;
  }
  *(undefined8 *)(this + 0x2080) = 0x3ff0000000000000;
  return;
}

