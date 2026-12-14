// marvin_qp_controller::IkRequestBaseOffset::set_measured_base_pose

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* marvin_qp_controller::IkRequestBaseOffset::set_measured_base_pose(double, double, double) */

void __thiscall
marvin_qp_controller::IkRequestBaseOffset::set_measured_base_pose
          (IkRequestBaseOffset *this,double param_1,double param_2,double param_3)

{
  long lVar1;
  undefined8 local_b8;
  undefined8 uStack_b0;
  undefined8 local_a8;
  undefined8 uStack_a0;
  undefined8 local_98;
  undefined8 uStack_90;
  undefined8 local_88;
  undefined8 uStack_80;
  undefined8 local_78;
  
  lVar1 = ___stack_chk_guard;
  if (((1.79769313486232e+308 < ABS(param_1)) || (1.79769313486232e+308 < ABS(param_2))) ||
     (1.79769313486232e+308 < ABS(param_3))) {
    this[9] = (IkRequestBaseOffset)0x0;
    *(undefined8 *)(this + 0xe8) = 0x3ff0000000000000;
    *(undefined8 *)(this + 0x100) = 0;
    *(undefined8 *)(this + 0xb0) = 0;
    *(undefined8 *)(this + 0xa8) = 0x3ff0000000000000;
    *(undefined8 *)(this + 0xc0) = 0;
    *(undefined8 *)(this + 0xb8) = 0;
    *(undefined8 *)(this + 0xd0) = 0;
    *(undefined8 *)(this + 200) = 0x3ff0000000000000;
    *(undefined8 *)(this + 0xe0) = 0;
    *(undefined8 *)(this + 0xd8) = 0;
    *(undefined8 *)(this + 0xf8) = 0;
    *(undefined8 *)(this + 0xf0) = 0;
  }
  else {
    Eigen::AngleAxis<double>::toRotationMatrix();
    this[9] = (IkRequestBaseOffset)0x1;
    *(undefined8 *)(this + 0xb0) = uStack_b0;
    *(undefined8 *)(this + 0xa8) = local_b8;
    *(undefined8 *)(this + 0xc0) = uStack_a0;
    *(undefined8 *)(this + 0xb8) = local_a8;
    *(undefined8 *)(this + 0xd0) = uStack_90;
    *(undefined8 *)(this + 200) = local_98;
    *(undefined8 *)(this + 0xe0) = uStack_80;
    *(undefined8 *)(this + 0xd8) = local_88;
    *(undefined8 *)(this + 0xe8) = local_78;
    *(double *)(this + 0xf8) = param_2;
    *(double *)(this + 0xf0) = param_1;
    *(undefined8 *)(this + 0x100) = 0;
  }
  if (lVar1 - ___stack_chk_guard == 0) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(&__stack_chk_guard,0,lVar1 - ___stack_chk_guard);
}

