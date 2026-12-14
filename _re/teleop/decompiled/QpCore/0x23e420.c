// marvin_qp_controller::QpControllerCore::current_task_placement

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* marvin_qp_controller::QpControllerCore::current_task_placement(marvin_qp_controller::QpControllerCore::FrameTask
   const&) const */

void marvin_qp_controller::QpControllerCore::current_task_placement(FrameTask *param_1)

{
  long lVar1;
  long in_x1;
  long lVar2;
  long lVar3;
  SE3Tpl<double,0> *in_x8;
  double dVar4;
  undefined8 *local_98;
  long lStack_90;
  double *local_88;
  undefined8 *puStack_80;
  long local_78;
  undefined8 local_68;
  undefined8 uStack_60;
  undefined8 local_58;
  undefined8 local_50;
  undefined8 uStack_48;
  undefined8 local_40;
  undefined8 local_38;
  undefined8 local_30;
  undefined8 uStack_28;
  double local_20;
  double local_18;
  double local_10;
  long local_8;
  
  lVar3 = *(long *)(param_1 + 0x668);
  local_8 = ___stack_chk_guard;
  if (*(char *)(in_x1 + 0x98) == '\0') {
    pinocchio::SE3Tpl<double,0>::operator=(in_x8,(SE3Tpl *)(lVar3 + *(long *)(in_x1 + 0xa0) * 0x60))
    ;
  }
  else {
    local_98 = &local_68;
    local_88 = &local_20;
    lVar2 = *(long *)(in_x1 + 0xa8) * 0x60;
    lVar1 = lVar3 + lVar2;
    local_68 = *(undefined8 *)(lVar3 + lVar2);
    uStack_60 = *(undefined8 *)(lVar1 + 0x18);
    uStack_48 = *(undefined8 *)(lVar1 + 0x20);
    local_58 = *(undefined8 *)(lVar1 + 0x30);
    dVar4 = *(double *)(lVar1 + 0x58);
    local_50 = *(undefined8 *)(lVar1 + 8);
    local_40 = *(undefined8 *)(lVar1 + 0x38);
    uStack_28 = *(undefined8 *)(lVar1 + 0x40);
    local_38 = *(undefined8 *)(lVar1 + 0x10);
    local_30 = *(undefined8 *)(lVar1 + 0x28);
    local_20 = (-*(double *)(lVar3 + lVar2) * *(double *)(lVar1 + 0x48) +
               -((double *)(lVar3 + lVar2))[1] * *(double *)(lVar1 + 0x50)) -
               dVar4 * *(double *)(lVar1 + 0x10);
    local_18 = (-*(double *)(lVar1 + 0x18) * *(double *)(lVar1 + 0x48) +
               -*(double *)(lVar1 + 0x20) * *(double *)(lVar1 + 0x50)) -
               dVar4 * *(double *)(lVar1 + 0x28);
    local_10 = (-*(double *)(lVar1 + 0x30) * *(double *)(lVar1 + 0x48) +
               -*(double *)(lVar1 + 0x38) * *(double *)(lVar1 + 0x50)) -
               dVar4 * *(double *)(lVar1 + 0x40);
    lStack_90 = lVar3 + *(long *)(in_x1 + 0xa0) * 0x60;
    local_78 = lStack_90 + 0x48;
    puStack_80 = local_98;
    pinocchio::SE3Tpl<double,0>::
    SE3Tpl<Eigen::Product<Eigen::Matrix<double,3,3,0,3,3>,Eigen::Matrix<double,3,3,0,3,3>,0>,Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double,double>,Eigen::Matrix<double,3,1,0,3,1>const,Eigen::Product<Eigen::Matrix<double,3,3,0,3,3>,Eigen::Matrix<double,3,1,0,3,1>,0>const>>
              (in_x8,(MatrixBase *)&local_98,(MatrixBase *)&local_88);
  }
  if (local_8 - ___stack_chk_guard == 0) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
}

