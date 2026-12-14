// marvin_qp_controller::QpControllerCore::set_named_task_relative_target

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* marvin_qp_controller::QpControllerCore::set_named_task_relative_target(std::__cxx11::string
   const&, pinocchio::SE3Tpl<double, 0> const&) */

char __thiscall
marvin_qp_controller::QpControllerCore::set_named_task_relative_target
          (QpControllerCore *this,string *param_1,SE3Tpl *param_2)

{
  ulong uVar1;
  int iVar2;
  ulong uVar3;
  long *plVar4;
  size_t __n;
  ulong uVar5;
  char cVar6;
  ulong uVar7;
  long lVar8;
  SE3Tpl *local_98;
  long lStack_90;
  SE3Tpl *local_88;
  SE3Tpl *pSStack_80;
  long local_78;
  undefined8 local_68;
  undefined8 uStack_60;
  undefined8 local_58;
  undefined8 uStack_50;
  undefined8 local_48;
  undefined8 uStack_40;
  undefined8 local_38;
  undefined8 uStack_30;
  undefined8 local_28;
  undefined8 local_20;
  undefined8 uStack_18;
  undefined8 local_10;
  long local_8;
  
  local_8 = ___stack_chk_guard;
  uVar3 = std::_Hash_bytes(*(void **)param_1,*(ulong *)(param_1 + 8),0xc70f6907);
  uVar7 = *(ulong *)(this + 0x1f88);
  uVar5 = 0;
  if (uVar7 != 0) {
    uVar5 = uVar3 / uVar7;
  }
  lVar8 = uVar3 - uVar5 * uVar7;
  plVar4 = *(long **)(*(long *)(this + 0x1f80) + lVar8 * 8);
  if (plVar4 != (long *)0x0) {
    plVar4 = (long *)*plVar4;
    uVar5 = plVar4[6];
    do {
      if ((uVar3 == uVar5) && (__n = *(size_t *)(param_1 + 8), __n == plVar4[2])) {
        if ((__n == 0) || (iVar2 = memcmp(*(void **)param_1,(void *)plVar4[1],__n), iVar2 == 0)) {
          lVar8 = *(long *)(this + 0x1f68) + plVar4[5] * 0x1a0;
          cVar6 = *(char *)(lVar8 + 0x98);
          if (cVar6 != '\0') {
            local_88 = param_2 + 0x48;
            lStack_90 = lVar8 + 0xb0;
            local_78 = lVar8 + 0xf8;
            local_98 = param_2;
            pSStack_80 = param_2;
            pinocchio::SE3Tpl<double,0>::
            SE3Tpl<Eigen::Product<Eigen::Matrix<double,3,3,0,3,3>,Eigen::Matrix<double,3,3,0,3,3>,0>,Eigen::CwiseBinaryOp<Eigen::internal::scalar_sum_op<double,double>,Eigen::Matrix<double,3,1,0,3,1>const,Eigen::Product<Eigen::Matrix<double,3,3,0,3,3>,Eigen::Matrix<double,3,1,0,3,1>,0>const>>
                      ((SE3Tpl<double,0> *)&local_68,(MatrixBase *)&local_98,(MatrixBase *)&local_88
                      );
            *(undefined8 *)(lVar8 + 0x118) = uStack_60;
            *(undefined8 *)(lVar8 + 0x110) = local_68;
            *(undefined8 *)(lVar8 + 0x128) = uStack_50;
            *(undefined8 *)(lVar8 + 0x120) = local_58;
            *(undefined8 *)(lVar8 + 0x138) = uStack_40;
            *(undefined8 *)(lVar8 + 0x130) = local_48;
            *(undefined8 *)(lVar8 + 0x148) = uStack_30;
            *(undefined8 *)(lVar8 + 0x140) = local_38;
            *(undefined8 *)(lVar8 + 0x150) = local_28;
            *(undefined8 *)(lVar8 + 0x160) = uStack_18;
            *(undefined8 *)(lVar8 + 0x158) = local_20;
            *(undefined8 *)(lVar8 + 0x168) = local_10;
          }
          goto LAB_0023e3dc;
        }
      }
      plVar4 = (long *)*plVar4;
      if (plVar4 == (long *)0x0) break;
      uVar5 = plVar4[6];
      uVar1 = 0;
      if (uVar7 != 0) {
        uVar1 = uVar5 / uVar7;
      }
    } while (lVar8 == uVar5 - uVar1 * uVar7);
  }
  cVar6 = '\0';
LAB_0023e3dc:
  if (local_8 - ___stack_chk_guard == 0) {
    return cVar6;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
}

