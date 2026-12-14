// marvin_qp_controller::QpControllerCore::step

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* marvin_qp_controller::QpControllerCore::step() */

void marvin_qp_controller::QpControllerCore::step(void)

{
  char cVar1;
  QpControllerCore *in_x0;
  void *pvVar2;
  void *__dest;
  size_t __n;
  undefined1 *in_x8;
  ulong __n_00;
  long lVar3;
  void *local_50;
  undefined8 local_48;
  void *local_40;
  long local_38;
  Matrix *local_30;
  undefined8 uStack_28;
  undefined8 local_18;
  long local_8;
  
  local_8 = ___stack_chk_guard;
  local_50 = (void *)0x0;
  local_48 = 0;
  cVar1 = solve_qp(in_x0,(Matrix *)&local_50);
  if (cVar1 == '\0') {
    if (0 < *(long *)(in_x0 + 0x2030)) {
      __n = *(long *)(in_x0 + 0x2030) << 3;
      if (__n != 0) {
        memset(*(void **)(in_x0 + 0x2028),0,__n);
      }
    }
    *(undefined8 *)(in_x0 + 0x20f0) = 0;
    *(undefined8 *)(in_x0 + 0x20f8) = 0;
    in_x0[0x2100] = (QpControllerCore)0x0;
    in_x0[0x2140] = (QpControllerCore)0x0;
    *in_x8 = 0;
    *(undefined8 *)(in_x8 + 8) = 0;
    *(undefined8 *)(in_x8 + 0x10) = 0;
    *(undefined8 *)(in_x8 + 0x18) = 0;
  }
  else {
    Eigen::internal::
    call_dense_assignment_loop<Eigen::Matrix<double,_1,1,0,_1,1>,Eigen::Matrix<double,_1,1,0,_1,1>,Eigen::internal::assign_op<double,double>>
              ((Matrix *)(in_x0 + 0x2028),(Matrix *)&local_50,(assign_op *)&local_30);
    if (in_x0[0x2120] != (QpControllerCore)0x0) {
      update_com_velocity_state(in_x0,(Matrix *)&local_50);
    }
    local_18 = *(undefined8 *)(in_x0 + 0xa0);
    lVar3 = (long)*(int *)(in_x0 + 0x100);
    local_40 = (void *)0x0;
    local_38 = 0;
    uStack_28 = local_48;
    pvVar2 = local_40;
    local_30 = (Matrix *)&local_50;
    if ((0 < lVar3) && (pvVar2 = malloc(lVar3 << 3), pvVar2 == (void *)0x0)) {
                    /* WARNING: Subroutine does not return */
      Eigen::internal::throw_std_bad_alloc();
    }
    local_40 = pvVar2;
    local_38 = lVar3;
    pinocchio::
    integrate<pinocchio::LieGroupMap,double,0,pinocchio::JointCollectionDefaultTpl,Eigen::Matrix<double,_1,1,0,_1,1>,Eigen::CwiseBinaryOp<Eigen::internal::scalar_product_op<double,double>,Eigen::Matrix<double,_1,1,0,_1,1>const,Eigen::CwiseNullaryOp<Eigen::internal::scalar_constant_op<double>,Eigen::Matrix<double,_1,1,0,_1,1>const>const>,Eigen::Matrix<double,_1,1,0,_1,1>,0>
              ((ModelTpl *)(in_x0 + 0x100),(MatrixBase *)(in_x0 + 0x1f48),(MatrixBase *)&local_30,
               (MatrixBase *)&local_40);
    *(long *)(in_x0 + 0x1f50) = local_38;
    pvVar2 = *(void **)(in_x0 + 0x1f48);
    *(void **)(in_x0 + 0x1f48) = local_40;
    free(pvVar2);
    *in_x8 = 1;
    lVar3 = *(long *)(in_x0 + 0x1f50);
    pvVar2 = *(void **)(in_x0 + 0x1f48);
    *(undefined8 *)(in_x8 + 8) = 0;
    *(undefined8 *)(in_x8 + 0x10) = 0;
    __n_00 = lVar3 * 8;
    *(undefined8 *)(in_x8 + 0x18) = 0;
    if (0x7ffffffffffffff8 < __n_00) {
                    /* WARNING: Subroutine does not return */
      std::__throw_length_error("cannot create std::vector larger than max_size()");
    }
    if (__n_00 == 0) {
      *(undefined8 *)(in_x8 + 8) = 0;
      *(undefined8 *)(in_x8 + 0x10) = 0;
      *(undefined8 *)(in_x8 + 0x18) = 0;
    }
    else {
      __dest = operator_new(__n_00);
      *(void **)(in_x8 + 8) = __dest;
      *(void **)(in_x8 + 0x18) = (void *)((long)__dest + __n_00);
      memcpy(__dest,pvVar2,__n_00);
      *(void **)(in_x8 + 0x10) = (void *)((long)__dest + __n_00);
    }
  }
  free(local_50);
  if (local_8 - ___stack_chk_guard != 0) {
                    /* WARNING: Subroutine does not return */
    __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
  }
  return;
}

