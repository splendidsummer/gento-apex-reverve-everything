// Pilot_arm_node::pin_tick

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* Pilot_arm_node::pin_tick() */

void __thiscall Pilot_arm_node::pin_tick(Pilot_arm_node *this)

{
  long lVar1;
  long lVar2;
  long lVar3;
  Pilot_arm_node PVar4;
  int iVar5;
  double *pdVar6;
  undefined8 uVar7;
  Pilot_arm_node *this_00;
  long lVar8;
  SE3Tpl<double,0> *this_01;
  long lVar9;
  long lVar10;
  ulong uVar11;
  long lVar12;
  undefined1 auStack_80 [24];
  double local_68;
  double dStack_60;
  double local_58;
  double dStack_50;
  double dStack_48;
  double dStack_40;
  double local_38;
  double dStack_30;
  double local_28;
  double local_20;
  double dStack_18;
  double local_10;
  long local_8;
  
  local_8 = ___stack_chk_guard;
  pinocchio::
  forwardKinematics<double,0,pinocchio::JointCollectionDefaultTpl,Eigen::Matrix<double,_1,1,0,_1,1>>
            ((ModelTpl *)(this + 0x940),(DataTpl *)(this + 0xca0),(MatrixBase *)(this + 0x2730));
  if (1 < *(uint *)(this + 0x954)) {
    lVar10 = 0x60;
    lVar12 = 0xf0;
    uVar11 = 1;
    do {
      uVar11 = uVar11 + 1;
      lVar9 = *(long *)(this + 0xe48);
      lVar1 = *(long *)(this + 0xbc0) + lVar12;
      lVar12 = lVar12 + 0xf0;
      lVar8 = *(long *)(lVar1 + 0x20) * 0x60;
      lVar2 = lVar9 + lVar8;
      local_68 = *(double *)(lVar9 + lVar8) * *(double *)(lVar1 + 0x30) +
                 *(double *)(lVar2 + 0x18) * *(double *)(lVar1 + 0x38) +
                 *(double *)(lVar2 + 0x30) * *(double *)(lVar1 + 0x40);
      dStack_60 = ((double *)(lVar9 + lVar8))[1] * *(double *)(lVar1 + 0x30) +
                  *(double *)(lVar2 + 0x20) * *(double *)(lVar1 + 0x38) +
                  *(double *)(lVar2 + 0x38) * *(double *)(lVar1 + 0x40);
      local_58 = *(double *)(lVar2 + 0x40) * *(double *)(lVar1 + 0x40) +
                 *(double *)(lVar1 + 0x38) * *(double *)(lVar2 + 0x28) +
                 *(double *)(lVar2 + 0x10) * *(double *)(lVar1 + 0x30);
      dStack_50 = *(double *)(lVar9 + lVar8) * *(double *)(lVar1 + 0x48) +
                  *(double *)(lVar2 + 0x18) * *(double *)(lVar1 + 0x50) +
                  *(double *)(lVar2 + 0x30) * *(double *)(lVar1 + 0x58);
      dStack_48 = ((double *)(lVar9 + lVar8))[1] * *(double *)(lVar1 + 0x48) +
                  *(double *)(lVar2 + 0x20) * *(double *)(lVar1 + 0x50) +
                  *(double *)(lVar2 + 0x38) * *(double *)(lVar1 + 0x58);
      dStack_40 = *(double *)(lVar2 + 0x40) * *(double *)(lVar1 + 0x58) +
                  *(double *)(lVar1 + 0x50) * *(double *)(lVar2 + 0x28) +
                  *(double *)(lVar1 + 0x48) * *(double *)(lVar2 + 0x10);
      lVar3 = *(long *)(this + 0xea8) + lVar10;
      local_38 = *(double *)(lVar9 + lVar8) * *(double *)(lVar1 + 0x60) +
                 *(double *)(lVar2 + 0x18) * *(double *)(lVar1 + 0x68) +
                 *(double *)(lVar2 + 0x30) * *(double *)(lVar1 + 0x70);
      dStack_30 = ((double *)(lVar9 + lVar8))[1] * *(double *)(lVar1 + 0x60) +
                  *(double *)(lVar2 + 0x20) * *(double *)(lVar1 + 0x68) +
                  *(double *)(lVar2 + 0x38) * *(double *)(lVar1 + 0x70);
      local_28 = *(double *)(lVar2 + 0x40) * *(double *)(lVar1 + 0x70) +
                 *(double *)(lVar1 + 0x68) * *(double *)(lVar2 + 0x28) +
                 *(double *)(lVar1 + 0x60) * *(double *)(lVar2 + 0x10);
      local_20 = *(double *)(lVar9 + lVar8) * *(double *)(lVar1 + 0x78) +
                 *(double *)(lVar2 + 0x18) * *(double *)(lVar1 + 0x80) +
                 *(double *)(lVar2 + 0x30) * *(double *)(lVar1 + 0x88) + *(double *)(lVar2 + 0x48);
      dStack_18 = ((double *)(lVar9 + lVar8))[1] * *(double *)(lVar1 + 0x78) +
                  *(double *)(lVar2 + 0x20) * *(double *)(lVar1 + 0x80) +
                  *(double *)(lVar2 + 0x38) * *(double *)(lVar1 + 0x88) + *(double *)(lVar2 + 0x50);
      local_10 = *(double *)(lVar2 + 0x58) +
                 *(double *)(lVar2 + 0x40) * *(double *)(lVar1 + 0x88) +
                 *(double *)(lVar1 + 0x80) * *(double *)(lVar2 + 0x28) +
                 *(double *)(lVar1 + 0x78) * *(double *)(lVar2 + 0x10);
      pdVar6 = (double *)(*(long *)(this + 0xea8) + lVar10);
      pdVar6[1] = dStack_60;
      *pdVar6 = local_68;
      lVar10 = lVar10 + 0x60;
      *(double *)(lVar3 + 0x18) = dStack_50;
      *(double *)(lVar3 + 0x10) = local_58;
      *(double *)(lVar3 + 0x28) = dStack_40;
      *(double *)(lVar3 + 0x20) = dStack_48;
      *(double *)(lVar3 + 0x38) = dStack_30;
      *(double *)(lVar3 + 0x30) = local_38;
      *(double *)(lVar3 + 0x40) = local_28;
      *(double *)(lVar3 + 0x50) = dStack_18;
      *(double *)(lVar3 + 0x48) = local_20;
      iVar5 = *(int *)(this + 0x954);
      *(double *)(lVar3 + 0x58) = local_10;
    } while (uVar11 < (ulong)(long)iVar5);
  }
  *(undefined8 *)(this + 0x2d10) = *(undefined8 *)(this + 0x2d08);
  if ((this[0x2cc0] == (Pilot_arm_node)0x0) || (this[0x2ce5] == (Pilot_arm_node)0x0)) {
    PVar4 = this[0x2d1c];
joined_r0x001c27d4:
    if ((PVar4 != (Pilot_arm_node)0x0) || (this[0x2d1d] != (Pilot_arm_node)0x0)) {
      if (this[0x2db0] != (Pilot_arm_node)0x0) {
        this[0x2db0] = (Pilot_arm_node)0x0;
      }
      *(undefined4 *)(this + 0x2d18) = 0;
      *(undefined2 *)(this + 0x2d1c) = 0;
      *(undefined2 *)(this + 0x2d20) = 0;
      *(undefined8 *)(this + 0x7d8) = 0;
      this[0x7e0] = (Pilot_arm_node)0x0;
      *(undefined4 *)(this + 0x3110) = 0;
      *(undefined2 *)(this + 0x3114) = 0;
      *(undefined8 *)(this + 0x3118) = 0;
      *(undefined8 *)(this + 0x3120) = 0;
      *(undefined4 *)(this + 0x2ce0) = 1;
      *(undefined8 *)(this + 0x3128) = 0;
      *(undefined2 *)(this + 0x2ce4) = 0;
      rclcpp::Node::now();
      uVar7 = rclcpp::Time::nanoseconds();
      *(undefined8 *)(this + 0x2ce8) = uVar7;
      rclcpp::Time::~Time(auStack_80);
    }
  }
  else {
    rclcpp::Node::now();
    lVar12 = rclcpp::Time::nanoseconds();
    if ((499999999 < lVar12 - *(long *)(this + 0x2cf0)) ||
       (*(long *)(this + 0x2d08) != *(long *)(this + 0x2d10))) {
      rclcpp::Time::~Time(auStack_80);
      PVar4 = this[0x2d1c];
      goto joined_r0x001c27d4;
    }
    rclcpp::Time::~Time(auStack_80);
    if (this[0x2d1c] != (Pilot_arm_node)0x0) {
      rclcpp::Node::now();
      lVar12 = rclcpp::Time::nanoseconds();
      rclcpp::Time::~Time(auStack_80);
      if (((*(long *)(this + 0x2cf8) <= lVar12 & (byte)this[0x2ce3]) == 0) ||
         (499999999 < lVar12 - *(long *)(this + 0x2cf8))) {
        this[0x2d1c] = (Pilot_arm_node)0x0;
        this[0x2d1e] = (Pilot_arm_node)0x1;
        *(undefined2 *)(this + 0x2d20) = 0;
        *(undefined4 *)(this + 0x3110) = 0;
        *(undefined2 *)(this + 0x3114) = 0;
        *(undefined8 *)(this + 0x3118) = 0;
        *(undefined8 *)(this + 0x3120) = 0;
        *(undefined8 *)(this + 0x3128) = 0;
      }
    }
    if (this[0x2d1d] != (Pilot_arm_node)0x0) {
      rclcpp::Node::now();
      lVar12 = rclcpp::Time::nanoseconds();
      rclcpp::Time::~Time(auStack_80);
      if (((*(long *)(this + 0x2d00) <= lVar12 & (byte)this[0x2ce4]) == 0) ||
         (499999999 < lVar12 - *(long *)(this + 0x2d00))) {
        this[0x2d1d] = (Pilot_arm_node)0x0;
        this[0x2d1f] = (Pilot_arm_node)0x1;
        *(undefined2 *)(this + 0x2d20) = 0;
        *(undefined4 *)(this + 0x3110) = 0;
        *(undefined2 *)(this + 0x3114) = 0;
        *(undefined8 *)(this + 0x3118) = 0;
        *(undefined8 *)(this + 0x3120) = 0;
        *(undefined8 *)(this + 0x3128) = 0;
      }
    }
  }
  this_01 = (SE3Tpl<double,0> *)(this + 0x3b8);
  this_00 = this + 0x418;
  pinocchio::SE3Tpl<double,0>::operator=
            (this_01,(SE3Tpl *)(*(long *)(this + 0xea8) + *(long *)(this + 0x908) * 0x60));
  pinocchio::SE3Tpl<double,0>::operator=
            ((SE3Tpl<double,0> *)this_00,
             (SE3Tpl *)(*(long *)(this + 0xea8) + *(long *)(this + 0x910) * 0x60));
  pub_eef_pose(this,(SE3Tpl *)this_01,(SE3Tpl *)this_00);
  process_ik_request(this);
  if ((0.0 < *(double *)(this + 0x3a8)) &&
     (lVar12 = rclcpp::PublisherBase::get_subscription_count(), lVar12 != 0)) {
    lVar12 = std::chrono::_V2::steady_clock::now();
    if ((*(long *)(this + 0x3b0) == 0) ||
       ((1.0 / *(double *)(this + 0x3a8)) * 1000000000.0 <=
        (double)(lVar12 - *(long *)(this + 0x3b0)))) {
      *(long *)(this + 0x3b0) = lVar12;
      lVar12 = local_8 - ___stack_chk_guard;
      if (lVar12 == 0) {
        publishMarkerArray(this);
        return;
      }
      goto LAB_001c2adc;
    }
  }
  lVar12 = local_8 - ___stack_chk_guard;
  if (lVar12 == 0) {
    return;
  }
LAB_001c2adc:
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(&__stack_chk_guard,0,lVar12);
}

