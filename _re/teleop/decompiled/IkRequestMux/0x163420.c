// IkRequestMuxNode::switch_source_callback

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* IkRequestMuxNode::switch_source_callback(std::shared_ptr<rmw_request_id_s>,
   std::shared_ptr<marvin_msgs::srv::Int_Request_<std::allocator<void> > >,
   std::shared_ptr<marvin_msgs::srv::Int_Response_<std::allocator<void> > >) */

void __thiscall
IkRequestMuxNode::switch_source_callback
          (IkRequestMuxNode *this,undefined8 *param_2,undefined8 *param_3,undefined8 *param_4)

{
  long *plVar1;
  int iVar2;
  undefined8 uVar3;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Var4;
  undefined *puVar5;
  long lVar6;
  undefined8 local_40;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_38;
  undefined8 local_30;
  long *plStack_28;
  undefined8 local_20;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_18;
  long local_8;
  
  local_8 = ___stack_chk_guard;
  uVar3 = rclcpp::ServiceBase::get_service_name();
  p_Stack_38 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)param_2[1];
  local_40 = *param_2;
  if (p_Stack_38 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    if (__libc_single_threaded == '\0') {
      __aarch64_ldadd4_acq_rel(1,p_Stack_38 + 8);
    }
    else {
      *(int *)(p_Stack_38 + 8) = *(int *)(p_Stack_38 + 8) + 1;
    }
  }
  plStack_28 = (long *)param_3[1];
  local_30 = *param_3;
  if (plStack_28 != (long *)0x0) {
    if (__libc_single_threaded == '\0') {
      __aarch64_ldadd4_acq_rel(1,plStack_28 + 1);
    }
    else {
      *(int *)(plStack_28 + 1) = (int)plStack_28[1] + 1;
    }
  }
  p_Stack_18 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)param_4[1];
  local_20 = *param_4;
  if (p_Stack_18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    if (__libc_single_threaded == '\0') {
      __aarch64_ldadd4_acq_rel(1,p_Stack_18 + 8);
    }
    else {
      *(int *)(p_Stack_18 + 8) = *(int *)(p_Stack_18 + 8) + 1;
    }
  }
  handle_switch_request(this,uVar3,&local_40,&local_30,&local_20);
  if (p_Stack_18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_18);
  }
  plVar1 = plStack_28;
  if (plStack_28 != (long *)0x0) {
    if (__libc_single_threaded == '\0') {
      iVar2 = __aarch64_ldadd4_acq_rel(0xffffffff,plStack_28 + 1);
    }
    else {
      iVar2 = (int)plStack_28[1];
      *(int *)(plStack_28 + 1) = iVar2 + -1;
    }
    if (iVar2 == 1) {
      (**(code **)(*plVar1 + 0x10))(plVar1);
      if (__libc_single_threaded == '\0') {
        iVar2 = __aarch64_ldadd4_acq_rel(0xffffffff,(long)plVar1 + 0xc);
      }
      else {
        iVar2 = *(int *)((long)plVar1 + 0xc);
        *(int *)((long)plVar1 + 0xc) = iVar2 + -1;
      }
      if (iVar2 == 1) {
        (**(code **)(*plVar1 + 0x18))(plVar1);
      }
    }
  }
  if (p_Stack_38 == (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    p_Var4 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)&__stack_chk_guard;
    lVar6 = local_8 - ___stack_chk_guard;
    puVar5 = (undefined *)0x0;
    if (lVar6 == 0) {
      return;
    }
  }
  else {
    puVar5 = &__stack_chk_guard;
    lVar6 = 0;
    p_Var4 = p_Stack_38;
    if (local_8 == ___stack_chk_guard) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_38);
      return;
    }
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(p_Var4,puVar5,lVar6);
}

