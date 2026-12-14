// marvin_qp_controller::QpControllerCore::set_named_task_target

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* marvin_qp_controller::QpControllerCore::set_named_task_target(std::__cxx11::string const&,
   pinocchio::SE3Tpl<double, 0> const&, bool) */

void __thiscall
marvin_qp_controller::QpControllerCore::set_named_task_target
          (QpControllerCore *this,string *param_1,SE3Tpl *param_2,bool param_3)

{
  long lVar1;
  long lVar2;
  undefined8 uVar3;
  long lVar4;
  long lVar5;
  SE3Tpl<double,0> *local_f8;
  SE3Tpl *pSStack_f0;
  double *local_e8;
  SE3Tpl<double,0> *pSStack_e0;
  SE3Tpl *local_d8;
  SE3Tpl<double,0> aSStack_c8 [72];
  double adStack_80 [3];
  undefined8 local_68;
  undefined8 local_60;
  undefined8 local_58;
  undefined8 local_50;
  undefined8 local_48;
  undefined8 local_40;
  undefined8 local_38;
  undefined8 local_30;
  undefined8 local_28;
  double local_20;
  double local_18;
  double local_10;
  long local_8;
  
  local_8 = ___stack_chk_guard;
  lVar2 = std::
          _Hashtable<std::__cxx11::string,std::pair<std::__cxx11::string_const,unsigned_long>,std::allocator<std::pair<std::__cxx11::string_const,unsigned_long>>,std::__detail::_Select1st,std::equal_to<std::__cxx11::string>,std::hash<std::__cxx11::string>,std::__detail::_Mod_range_hashing,std::__detail::_Default_ranged_hash,std::__detail::_Prime_rehash_policy,std::__detail::_Hashtable_traits<true,false,true>>
          ::find((_Hashtable<std::__cxx11::string,std::pair<std::__cxx11::string_const,unsigned_long>,std::allocator<std::pair<std::__cxx11::string_const,unsigned_long>>,std::__detail::_Select1st,std::equal_to<std::__cxx11::string>,std::hash<std::__cxx11::string>,std::__detail::_Mod_range_hashing,std::__detail::_Default_ranged_hash,std::__detail::_Prime_rehash_policy,std::__detail::_Hashtable_traits<true,false,true>>
                  *)(this + 0x1f80),param_1);
  if (lVar2 == 0) {
    uVar3 = 0;
    goto LAB_0023e87c;
  }
  lVar2 = *(long *)(this + 0x1f68) + *(long *)(lVar2 + 0x28) * 0x1a0;
  if (*(char *)(lVar2 + 0x98) == '\0') {
    pinocchio::SE3Tpl<double,0>::operator=(aSStack_c8,param_2);
    if (!param_3) goto LAB_0023e8c0;
LAB_0023e840:
    local_f8 = aSStack_c8;
    pSStack_f0 = (SE3Tpl *)(lVar2 + 0xb0);
    local_e8 = adStack_80;
    local_d8 = (SE3Tpl *)(lVar2 + 0xf8);
    pSStack_e0 = local_f8;
    pinocchio::SE3Tpl<double,0>::
    SE3Tpl<Eigen::Product<Eigen::Matrix<double,3,3,0,3,3>,Eigen::Matrix<double,3,3,0,3,3>,0>,Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double,double>,Eigen::Matrix<double,3,1,0,3,1>const,Eigen::Product<Eigen::Matrix<double,3,3,0,3,3>,Eigen::Matrix<double,3,1,0,3,1>,0>const>>
              ((SE3Tpl<double,0> *)&local_68,(MatrixBase *)&local_f8,(MatrixBase *)&local_e8);
  }
  else {
    local_d8 = param_2 + 0x48;
    lVar5 = *(long *)(this + 0x668);
    local_e8 = &local_20;
    local_f8 = (SE3Tpl<double,0> *)&local_68;
    lVar4 = *(long *)(lVar2 + 0xa8) * 0x60;
    lVar1 = lVar5 + lVar4;
    local_68 = *(undefined8 *)(lVar5 + lVar4);
    local_60 = *(undefined8 *)(lVar1 + 0x18);
    local_58 = *(undefined8 *)(lVar1 + 0x30);
    local_50 = *(undefined8 *)(lVar1 + 8);
    local_48 = *(undefined8 *)(lVar1 + 0x20);
    local_40 = *(undefined8 *)(lVar1 + 0x38);
    local_38 = *(undefined8 *)(lVar1 + 0x10);
    local_30 = *(undefined8 *)(lVar1 + 0x28);
    local_28 = *(undefined8 *)(lVar1 + 0x40);
    local_20 = (-*(double *)(lVar5 + lVar4) * *(double *)(lVar1 + 0x48) +
               -((double *)(lVar5 + lVar4))[1] * *(double *)(lVar1 + 0x50)) -
               *(double *)(lVar1 + 0x58) * *(double *)(lVar1 + 0x10);
    local_18 = (-*(double *)(lVar1 + 0x18) * *(double *)(lVar1 + 0x48) +
               -*(double *)(lVar1 + 0x20) * *(double *)(lVar1 + 0x50)) -
               *(double *)(lVar1 + 0x58) * *(double *)(lVar1 + 0x28);
    local_10 = (-*(double *)(lVar1 + 0x30) * *(double *)(lVar1 + 0x48) +
               -*(double *)(lVar1 + 0x38) * *(double *)(lVar1 + 0x50)) -
               *(double *)(lVar1 + 0x58) * *(double *)(lVar1 + 0x40);
    pSStack_f0 = param_2;
    pSStack_e0 = local_f8;
    pinocchio::SE3Tpl<double,0>::
    SE3Tpl<Eigen::Product<Eigen::Matrix<double,3,3,0,3,3>,Eigen::Matrix<double,3,3,0,3,3>,0>,Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double,double>,Eigen::Matrix<double,3,1,0,3,1>const,Eigen::Product<Eigen::Matrix<double,3,3,0,3,3>,Eigen::Matrix<double,3,1,0,3,1>,0>const>>
              (aSStack_c8,(MatrixBase *)&local_f8,(MatrixBase *)&local_e8);
    if (param_3) goto LAB_0023e840;
LAB_0023e8c0:
    pinocchio::SE3Tpl<double,0>::operator=((SE3Tpl<double,0> *)&local_68,(SE3Tpl *)aSStack_c8);
  }
  pinocchio::SE3Tpl<double,0>::operator=((SE3Tpl<double,0> *)(lVar2 + 0x110),(SE3Tpl *)&local_68);
  uVar3 = 1;
LAB_0023e87c:
  if (local_8 - ___stack_chk_guard == 0) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(uVar3,&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
}

