// marvin_qp_controller::QpControllerCore::update_com_velocity_state

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* marvin_qp_controller::QpControllerCore::update_com_velocity_state(Eigen::Matrix<double, -1, 1, 0,
   -1, 1> const&) [clone .part.0] */

void __thiscall
marvin_qp_controller::QpControllerCore::update_com_velocity_state
          (QpControllerCore *this,Matrix *param_1)

{
  double *pdVar1;
  double dVar2;
  double dVar3;
  undefined8 local_40;
  long lStack_38;
  undefined8 local_30;
  undefined8 uStack_28;
  double local_20;
  double dStack_18;
  long local_8;
  
  local_30 = *(undefined8 *)param_1;
  lStack_38 = *(long *)(this + 0x2110);
  local_40 = *(undefined8 *)(this + 0x2108);
  local_8 = ___stack_chk_guard;
  uStack_28 = 1;
  local_20 = 0.0;
  dStack_18 = 0.0;
  Eigen::internal::
  general_matrix_vector_product<long,double,Eigen::internal::const_blas_data_mapper<double,long,0>,0,false,double,Eigen::internal::const_blas_data_mapper<double,long,1>,false,0>
  ::run(2,*(long *)(this + 0x2118),(const_blas_data_mapper *)&local_40,
        (const_blas_data_mapper *)&local_30,&local_20,lStack_38,1.0);
  if (this[0x2100] == (QpControllerCore)0x0) {
    *(double *)(this + 0x20f8) = dStack_18;
    *(double *)(this + 0x20f0) = local_20;
    this[0x2100] = (QpControllerCore)0x1;
  }
  else {
    pdVar1 = *(double **)(this + 0x1158);
    if (pdVar1[2] < 0.1) {
      dVar2 = 0.010193679918450561;
    }
    else {
      dVar2 = pdVar1[2] / 9.81;
    }
    dVar3 = *pdVar1;
    *(double *)(this + 0x2138) =
         pdVar1[1] - ((dStack_18 - *(double *)(this + 0x20f8)) * dVar2) / *(double *)(this + 0xa0);
    *(double *)(this + 0x2130) =
         dVar3 - ((local_20 - *(double *)(this + 0x20f0)) * dVar2) / *(double *)(this + 0xa0);
    this[0x2140] = (QpControllerCore)0x1;
    if (0.0 < *(double *)(this + 0x20e8)) {
      dVar3 = *(double *)(this + 0xa0) /
              (1.0 / (*(double *)(this + 0x20e8) * 6.283185307179586) + *(double *)(this + 0xa0));
      dVar2 = 1.0 - dVar3;
    }
    else {
      dVar2 = 0.0;
      dVar3 = 1.0;
    }
    *(double *)(this + 0x20f8) = *(double *)(this + 0x20f8) * dVar2 + dStack_18 * dVar3;
    *(double *)(this + 0x20f0) = *(double *)(this + 0x20f0) * dVar2 + local_20 * dVar3;
  }
  if (local_8 - ___stack_chk_guard == 0) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
}

