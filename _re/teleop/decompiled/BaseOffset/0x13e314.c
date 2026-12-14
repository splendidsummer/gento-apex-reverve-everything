// marvin_qp_controller::IkRequestBaseOffset::configure

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* marvin_qp_controller::IkRequestBaseOffset::configure(bool, double, bool, std::__cxx11::string,
   std::__cxx11::string, bool) */

void __thiscall
marvin_qp_controller::IkRequestBaseOffset::configure
          (double param_2,IkRequestBaseOffset *this,IkRequestBaseOffset param_1,
          IkRequestBaseOffset param_3,IkRequestBaseOffset *param_5,char *param_6,
          IkRequestBaseOffset param_7)

{
  ulong __n;
  bool bVar1;
  int iVar2;
  IkRequestBaseOffset *__dest;
  IkRequestBaseOffset *pIVar3;
  IkRequestBaseOffset *pIVar4;
  size_t __n_00;
  long lVar5;
  undefined8 uVar6;
  undefined8 uVar7;
  ulong local_38;
  IkRequestBaseOffset *local_30;
  size_t local_28;
  IkRequestBaseOffset IStack_20;
  undefined4 uStack_1f;
  undefined3 uStack_1b;
  undefined5 uStack_18;
  undefined1 local_13;
  long local_8;
  
  local_8 = ___stack_chk_guard;
  *this = param_1;
  this[1] = param_3;
  if (param_2 < 0.0) {
    __dest = *(IkRequestBaseOffset **)(this + 0x50);
    pIVar3 = *(IkRequestBaseOffset **)param_5;
    *(undefined8 *)(this + 0x10) = 0;
    pIVar4 = pIVar3;
    if (pIVar3 != param_5 + 0x10) goto LAB_0013e384;
LAB_0013e4d8:
    if (param_5 != this + 0x50) {
      __n_00 = *(size_t *)(param_5 + 8);
      lVar5 = 0;
      if (__n_00 != 0) {
        if (__n_00 == 1) {
          *__dest = param_5[0x10];
          lVar5 = *(long *)(param_5 + 8);
          __dest = *(IkRequestBaseOffset **)(this + 0x50);
        }
        else {
          memcpy(__dest,pIVar3,__n_00);
          lVar5 = *(long *)(param_5 + 8);
          __dest = *(IkRequestBaseOffset **)(this + 0x50);
        }
      }
      *(long *)(this + 0x58) = lVar5;
      __dest[lVar5] = (IkRequestBaseOffset)0x0;
      pIVar3 = *(IkRequestBaseOffset **)param_5;
    }
  }
  else {
    if (1.0 < param_2) {
      param_2 = 1.0;
    }
    __dest = *(IkRequestBaseOffset **)(this + 0x50);
    pIVar3 = *(IkRequestBaseOffset **)param_5;
    *(double *)(this + 0x10) = param_2;
    pIVar4 = pIVar3;
    if (pIVar3 == param_5 + 0x10) goto LAB_0013e4d8;
LAB_0013e384:
    pIVar3 = param_5 + 0x10;
    uVar7 = *(undefined8 *)(param_5 + 8);
    if (__dest == this + 0x60) {
      *(IkRequestBaseOffset **)(this + 0x50) = pIVar4;
      *(undefined8 *)(this + 0x58) = uVar7;
      *(undefined8 *)(this + 0x60) = *(undefined8 *)(param_5 + 0x10);
LAB_0013e524:
      *(IkRequestBaseOffset **)param_5 = pIVar3;
    }
    else {
      uVar6 = *(undefined8 *)(this + 0x60);
      *(IkRequestBaseOffset **)(this + 0x50) = pIVar4;
      *(undefined8 *)(this + 0x58) = uVar7;
      *(undefined8 *)(this + 0x60) = *(undefined8 *)(param_5 + 0x10);
      if (__dest == (IkRequestBaseOffset *)0x0) goto LAB_0013e524;
      *(IkRequestBaseOffset **)param_5 = __dest;
      *(undefined8 *)(param_5 + 0x10) = uVar6;
      pIVar3 = __dest;
    }
  }
  *(undefined8 *)(param_5 + 8) = 0;
  *pIVar3 = (IkRequestBaseOffset)0x0;
  iVar2 = std::__cxx11::string::compare(param_6);
  if ((iVar2 == 0) || (iVar2 = std::__cxx11::string::compare(param_6), iVar2 == 0)) {
    pIVar3 = *(IkRequestBaseOffset **)param_6;
    __n = *(ulong *)(param_6 + 8);
    local_30 = &IStack_20;
    if (pIVar3 + __n != (IkRequestBaseOffset *)0x0 && pIVar3 == (IkRequestBaseOffset *)0x0) {
                    /* WARNING: Subroutine does not return */
      std::__throw_logic_error("basic_string::_M_construct null not valid");
    }
    local_38 = __n;
    if (__n < 0x10) {
      if (__n == 1) {
        IStack_20 = *pIVar3;
        goto LAB_0013e420;
      }
      if (__n != 0) goto LAB_0013e594;
      IStack_20 = (IkRequestBaseOffset)0x0;
      pIVar3 = *(IkRequestBaseOffset **)(this + 0x30);
      bVar1 = true;
      local_28 = __n;
    }
    else {
      local_30 = (IkRequestBaseOffset *)
                 std::__cxx11::string::_M_create((ulong *)&local_30,(ulong)&local_38);
      IStack_20 = SUB81(local_38,0);
      uStack_1f = (undefined4)(local_38 >> 8);
      uStack_1b = (undefined3)(local_38 >> 0x28);
LAB_0013e594:
      memcpy(local_30,pIVar3,__n);
LAB_0013e420:
      local_30[local_38] = (IkRequestBaseOffset)0x0;
      pIVar3 = *(IkRequestBaseOffset **)(this + 0x30);
      bVar1 = local_30 == &IStack_20;
      local_28 = local_38;
    }
    local_38 = local_28;
    if (!bVar1) {
      uVar7 = CONCAT35(uStack_1b,CONCAT41(uStack_1f,IStack_20));
      if (pIVar3 == this + 0x40) {
        *(IkRequestBaseOffset **)(this + 0x30) = local_30;
        *(undefined8 *)(this + 0x40) = uVar7;
        *(size_t *)(this + 0x38) = local_28;
        local_30 = &IStack_20;
      }
      else {
        uVar6 = *(undefined8 *)(this + 0x40);
        *(IkRequestBaseOffset **)(this + 0x30) = local_30;
        *(undefined8 *)(this + 0x40) = uVar7;
        *(size_t *)(this + 0x38) = local_28;
        local_30 = &IStack_20;
        if (pIVar3 != (IkRequestBaseOffset *)0x0) {
          IStack_20 = SUB81(uVar6,0);
          uStack_1f = (undefined4)((ulong)uVar6 >> 8);
          uStack_1b = (undefined3)((ulong)uVar6 >> 0x28);
          local_30 = pIVar3;
        }
      }
      goto LAB_0013e464;
    }
    if (local_28 != 0) {
      if (local_28 != 1) goto LAB_0013e5f4;
      *pIVar3 = IStack_20;
      pIVar3 = *(IkRequestBaseOffset **)(this + 0x30);
    }
  }
  else {
    local_30 = &IStack_20;
    IStack_20 = (IkRequestBaseOffset)0x66;
    uStack_1f = 0x5f746f6f;
    uStack_1b = 0x64696d;
    uStack_18 = 0x746e696f70;
    pIVar3 = *(IkRequestBaseOffset **)(this + 0x30);
    local_28 = 0xd;
    local_13 = 0;
LAB_0013e5f4:
    memcpy(pIVar3,&IStack_20,local_28);
    pIVar3 = *(IkRequestBaseOffset **)(this + 0x30);
  }
  *(size_t *)(this + 0x38) = local_28;
  pIVar3[local_28] = (IkRequestBaseOffset)0x0;
LAB_0013e464:
  local_28 = 0;
  *local_30 = (IkRequestBaseOffset)0x0;
  if (local_30 != &IStack_20) {
    operator_delete(local_30,CONCAT35(uStack_1b,CONCAT41(uStack_1f,IStack_20)) + 1);
  }
  this[4] = param_7;
  if (local_8 - ___stack_chk_guard != 0) {
                    /* WARNING: Subroutine does not return */
    __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
  }
  return;
}

