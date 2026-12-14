// marvin_qp_controller::QpControllerCore::set_joint_velocity_limit_scale

/* marvin_qp_controller::QpControllerCore::set_joint_velocity_limit_scale(int, double) */

void __thiscall
marvin_qp_controller::QpControllerCore::set_joint_velocity_limit_scale
          (QpControllerCore *this,int param_1,double param_2)

{
                    /* try { // try from 0023b198 to 0033b19b has its CatchHandler @ 0023b1b4 */
  *(double *)(*(long *)(this + 0x1fd0) + (long)param_1 * 8) = param_2;
  if (param_2 == 0.0) {
    *(undefined8 *)(*(long *)(this + 0x2028) + (long)param_1 * 8) = 0;
  }
  return;
}

