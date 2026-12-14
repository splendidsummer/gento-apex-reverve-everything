// main

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 main(undefined4 param_1,undefined8 param_2)

{
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Var1;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *this;
  InitOptions *pIVar2;
  JointCmdMuxNode *this_00;
  JointCmdMuxNode *local_90;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_88;
  undefined1 local_80 [40];
  long *local_58 [2];
  long local_48 [8];
  long local_8;
  
  local_8 = ___stack_chk_guard;
  rcutils_get_default_allocator(local_80,0);
  rclcpp::InitOptions::InitOptions((InitOptions *)local_58);
  pIVar2 = (InitOptions *)local_58;
  rclcpp::init(param_1,param_2,(InitOptions *)local_58,0);
  rclcpp::InitOptions::~InitOptions((InitOptions *)local_58);
  p_Var1 = operator_new(0xe68);
  *(undefined8 *)(p_Var1 + 8) = 0x100000001;
  this_00 = (JointCmdMuxNode *)(p_Var1 + 0x10);
  *(undefined ***)p_Var1 = &PTR___Sp_counted_ptr_inplace_0020ea88;
  JointCmdMuxNode::JointCmdMuxNode(this_00);
  this = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var1 + 0x20);
  if ((this == (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) || (*(int *)(this + 8) == 0)) {
    *(JointCmdMuxNode **)(p_Var1 + 0x18) = this_00;
    if (__libc_single_threaded == '\0') {
      __aarch64_ldadd4_acq_rel(1,p_Var1 + 0xc);
      this = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var1 + 0x20);
    }
    else {
      *(int *)(p_Var1 + 0xc) = *(int *)(p_Var1 + 0xc) + 1;
    }
    if (this != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_weak_release(this);
    }
    *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var1 + 0x20) = p_Var1;
  }
  local_90 = this_00;
  local_88 = p_Var1;
  rclcpp::spin(&local_90);
  if (local_88 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_88);
  }
  local_90 = (JointCmdMuxNode *)0x0;
  local_88 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_58,"user called rclcpp::shutdown()",(allocator *)pIVar2);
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

