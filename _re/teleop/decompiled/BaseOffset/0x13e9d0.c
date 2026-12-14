// marvin_qp_controller::IkRequestBaseOffset::update_from_request

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* marvin_qp_controller::IkRequestBaseOffset::update_from_request(marvin_msgs::msg::IKRequest_<std::allocator<void>
   > const&, std::__cxx11::string const&) */

void __thiscall
marvin_qp_controller::IkRequestBaseOffset::update_from_request
          (IkRequestBaseOffset *this,IKRequest_ *param_1,string *param_2)

{
  IkRequestBaseOffset IVar1;
  char cVar2;
  int iVar3;
  Pose_ *extraout_x1;
  Pose_ *extraout_x1_00;
  size_t __n;
  double dVar4;
  double dVar5;
  undefined1 auVar6 [16];
  double dVar7;
  double local_f0;
  double dStack_e8;
  double local_e0;
  double dStack_d8;
  double local_d0;
  double local_80;
  double dStack_78;
  double local_70;
  double local_20;
  double dStack_18;
  double local_10;
  long local_8;
  
  __n = *(size_t *)(this + 0x78);
  local_8 = ___stack_chk_guard;
  if ((__n != *(size_t *)(param_2 + 8)) ||
     ((__n != 0 && (iVar3 = memcmp(*(void **)(this + 0x70),*(void **)param_2,__n), iVar3 != 0)))) {
    std::__cxx11::string::_M_assign((string *)(this + 0x70));
    *(undefined2 *)(this + 2) = 0;
    this[10] = (IkRequestBaseOffset)0x0;
    *(undefined8 *)(this + 0x18) = 0;
    *(undefined8 *)(this + 0x20) = 0;
    *(undefined8 *)(this + 0x28) = 0;
  }
  if (*this == (IkRequestBaseOffset)0x0) goto LAB_0013ea3c;
  iVar3 = std::__cxx11::string::compare((char *)(this + 0x30));
  if (iVar3 == 0) goto LAB_0013ea3c;
  iVar3 = std::__cxx11::string::compare((char *)(this + 0x30));
  if (iVar3 == 0) {
    if (param_1[0x296] == (IKRequest_)0x0) goto LAB_0013ea3c;
    (anonymous_namespace)::pose_to_se3((_anonymous_namespace_ *)(param_1 + 0x178),extraout_x1);
    local_d0 = 0.0;
    dStack_d8 = dStack_18;
    local_e0 = local_20;
  }
  else {
    if ((param_1[0x297] == (IKRequest_)0x0) || (param_1[0x298] == (IKRequest_)0x0))
    goto LAB_0013ea3c;
    (anonymous_namespace)::pose_to_se3((_anonymous_namespace_ *)(param_1 + 0x1b0),extraout_x1);
    (anonymous_namespace)::pose_to_se3((_anonymous_namespace_ *)(param_1 + 0x1e8),extraout_x1_00);
    auVar6 = NEON_fmov(0x3fe0000000000000,8);
    local_d0 = (local_70 + local_10) * 0.5;
    if (this[1] == (IkRequestBaseOffset)0x0) {
      local_d0 = 0.0;
    }
    local_e0 = (local_80 + local_20) * auVar6._0_8_;
    dStack_d8 = (dStack_78 + dStack_18) * auVar6._8_8_;
  }
  if (this[2] == (IkRequestBaseOffset)0x0) {
    this[2] = (IkRequestBaseOffset)0x1;
    *(double *)(this + 0x98) = dStack_d8;
    *(double *)(this + 0x90) = local_e0;
    *(double *)(this + 0xa0) = local_d0;
  }
  else if ((this[6] == (IkRequestBaseOffset)0x0) || (this[7] == (IkRequestBaseOffset)0x0)) {
    dVar4 = *(double *)(this + 0x10);
    dVar5 = 1.0 - dVar4;
    *(double *)(this + 0xa0) = dVar4 * local_d0 + *(double *)(this + 0xa0) * dVar5;
    *(double *)(this + 0x98) = dStack_d8 * dVar4 + *(double *)(this + 0x98) * dVar5;
    *(double *)(this + 0x90) = local_e0 * dVar4 + *(double *)(this + 0x90) * dVar5;
  }
  this[3] = (IkRequestBaseOffset)0x1;
  if ((((this[4] == (IkRequestBaseOffset)0x0) || (this[5] == (IkRequestBaseOffset)0x0)) ||
      (param_1[0x297] == (IKRequest_)0x0)) || (param_1[0x298] == (IKRequest_)0x0)) {
LAB_0013eb18:
    IVar1 = this[6];
  }
  else {
    local_f0 = 0.0;
    dStack_e8 = 0.0;
    cVar2 = (anonymous_namespace)::pose_yaw((Pose_ *)(param_1 + 0x1b0),&local_f0);
    if ((cVar2 == '\0') ||
       (cVar2 = (anonymous_namespace)::pose_yaw((Pose_ *)(param_1 + 0x1e8),&dStack_e8),
       cVar2 == '\0')) goto LAB_0013eb18;
    for (dVar4 = dStack_e8 - local_f0; 3.141592653589793 < dVar4; dVar4 = dVar4 - 6.283185307179586)
    {
    }
    for (; dVar4 < -3.141592653589793; dVar4 = dVar4 + 6.283185307179586) {
    }
    IVar1 = this[6];
    if (1e-06 <= ABS(ABS(dVar4) - 3.141592653589793)) {
      dVar4 = local_f0 + dVar4 * 0.5;
      if (this[10] == (IkRequestBaseOffset)0x0) {
        this[10] = (IkRequestBaseOffset)0x1;
        *(double *)(this + 0x20) = dVar4;
        *(double *)(this + 0x18) = dVar4;
        dVar5 = dVar4;
        dVar7 = dVar4;
      }
      else {
        dVar7 = *(double *)(this + 0x18);
        dVar5 = *(double *)(this + 0x20);
        if ((IVar1 == (IkRequestBaseOffset)0x0) || (this[7] == (IkRequestBaseOffset)0x0)) {
          for (dVar4 = dVar4 - dVar5; 3.141592653589793 < dVar4; dVar4 = dVar4 - 6.283185307179586)
          {
          }
          for (; dVar4 < -3.141592653589793; dVar4 = dVar4 + 6.283185307179586) {
          }
          dVar5 = dVar4 + dVar5;
          *(double *)(this + 0x20) = dVar5;
        }
      }
      for (dVar5 = dVar5 - dVar7; 3.141592653589793 < dVar5; dVar5 = dVar5 - 6.283185307179586) {
      }
      if (dVar5 < -3.141592653589793) {
        do {
          dVar5 = dVar5 + 6.283185307179586;
        } while (dVar5 < -3.141592653589793);
        *(double *)(this + 0x28) = dVar5;
      }
      else {
        *(double *)(this + 0x28) = dVar5;
      }
    }
  }
  if ((IVar1 != (IkRequestBaseOffset)0x0) && (this[7] != (IkRequestBaseOffset)0x0)) {
    this[8] = (IkRequestBaseOffset)0x1;
  }
LAB_0013ea3c:
  if (local_8 - ___stack_chk_guard != 0) {
                    /* WARNING: Subroutine does not return */
    __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
  }
  return;
}

