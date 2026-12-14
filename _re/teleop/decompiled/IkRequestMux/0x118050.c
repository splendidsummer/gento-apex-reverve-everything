// main

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 main(undefined4 param_1,undefined8 param_2)

{
  int iVar1;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Var2;
  long *plVar3;
  InitOptions *pIVar4;
  IkRequestMuxNode *this;
  IkRequestMuxNode *local_90;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_88;
  undefined1 local_80 [40];
  long *local_58 [2];
  long local_48 [8];
  long local_8;
  
  local_8 = ___stack_chk_guard;
  rcutils_get_default_allocator(local_80,0);
  rclcpp::InitOptions::InitOptions((InitOptions *)local_58);
  pIVar4 = (InitOptions *)local_58;
  rclcpp::init(param_1,param_2,(InitOptions *)local_58,0);
  rclcpp::InitOptions::~InitOptions((InitOptions *)local_58);
  p_Var2 = operator_new(0x508);
  *(undefined8 *)(p_Var2 + 8) = 0x100000001;
  this = (IkRequestMuxNode *)(p_Var2 + 0x10);
  *(undefined ***)p_Var2 = &PTR___Sp_counted_ptr_inplace_00192b78;
  IkRequestMuxNode::IkRequestMuxNode(this);
  plVar3 = *(long **)(p_Var2 + 0x20);
  if ((plVar3 != (long *)0x0) && ((int)plVar3[1] != 0)) goto LAB_00118104;
  *(IkRequestMuxNode **)(p_Var2 + 0x18) = this;
  pIVar4 = (InitOptions *)(ulong)__libc_single_threaded;
  if (__libc_single_threaded == 0) {
    __aarch64_ldadd4_acq_rel(1,p_Var2 + 0xc);
    plVar3 = *(long **)(p_Var2 + 0x20);
    if (plVar3 != (long *)0x0) {
      if (__libc_single_threaded != 0) goto LAB_001181c8;
      iVar1 = __aarch64_ldadd4_acq_rel(0xffffffff,(long)plVar3 + 0xc);
      goto LAB_001181d4;
    }
  }
  else {
    *(int *)(p_Var2 + 0xc) = *(int *)(p_Var2 + 0xc) + 1;
    if (plVar3 != (long *)0x0) {
LAB_001181c8:
      iVar1 = *(int *)((long)plVar3 + 0xc);
      *(int *)((long)plVar3 + 0xc) = iVar1 + -1;
LAB_001181d4:
      if (iVar1 == 1) {
        (**(code **)(*plVar3 + 0x18))(plVar3);
      }
    }
  }
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var2 + 0x20) = p_Var2;
LAB_00118104:
  local_90 = this;
  local_88 = p_Var2;
  rclcpp::spin(&local_90);
  if (local_88 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_88);
  }
  local_90 = (IkRequestMuxNode *)0x0;
  local_88 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_58,"user called rclcpp::shutdown()",(allocator *)pIVar4);
  rclcpp::shutdown(&local_90,(InitOptions *)local_58);
  if (local_58[0] != local_48) {
    operator_delete(local_58[0],local_48[0] + 1);
  }
  if (local_88 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_88);
  }
  if (local_8 - ___stack_chk_guard == 0) {
    return 0;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
}

