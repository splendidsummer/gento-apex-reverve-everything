// marvin_qp_controller::IkRequestBaseOffset::resolve_request_frame[abi:cxx11]

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* marvin_qp_controller::IkRequestBaseOffset::resolve_request_frame[abi:cxx11](marvin_msgs::msg::IKRequest_<std::allocator<void>
   > const&) const */

void marvin_qp_controller::IkRequestBaseOffset::resolve_request_frame_abi_cxx11_
               (IKRequest_ *param_1)

{
  ulong *__dest;
  long in_x1;
  ulong *in_x8;
  ulong uVar1;
  undefined1 *puVar2;
  ulong local_10;
  long local_8;
  
  uVar1 = *(ulong *)(in_x1 + 0x10);
  local_8 = ___stack_chk_guard;
  __dest = in_x8 + 2;
  *in_x8 = (ulong)__dest;
  if (uVar1 == 0) {
    puVar2 = *(undefined1 **)(param_1 + 0x50);
    uVar1 = *(ulong *)(param_1 + 0x58);
    if (puVar2 + uVar1 != (undefined1 *)0x0 && puVar2 == (undefined1 *)0x0) goto LAB_0013e930;
    local_10 = uVar1;
    if (uVar1 < 0x10) {
      if (uVar1 == 1) {
        *(undefined1 *)(in_x8 + 2) = *puVar2;
      }
      else if (uVar1 != 0) goto LAB_0013e914;
    }
    else {
      __dest = (ulong *)std::__cxx11::string::_M_create(in_x8,(ulong)&local_10);
      *in_x8 = (ulong)__dest;
      in_x8[2] = local_10;
LAB_0013e914:
      memcpy(__dest,puVar2,uVar1);
      __dest = (ulong *)*in_x8;
    }
    in_x8[1] = local_10;
    *(undefined1 *)((long)__dest + local_10) = 0;
    goto LAB_0013e8bc;
  }
  puVar2 = *(undefined1 **)(in_x1 + 8);
  if (puVar2 == (undefined1 *)0x0) {
LAB_0013e930:
                    /* WARNING: Subroutine does not return */
    std::__throw_logic_error("basic_string::_M_construct null not valid");
  }
  local_10 = uVar1;
  if (uVar1 < 0x10) {
    if (uVar1 != 1) goto LAB_0013e89c;
    *(undefined1 *)(in_x8 + 2) = *puVar2;
  }
  else {
    __dest = (ulong *)std::__cxx11::string::_M_create(in_x8,(ulong)&local_10);
    *in_x8 = (ulong)__dest;
    in_x8[2] = local_10;
LAB_0013e89c:
    memcpy(__dest,puVar2,uVar1);
  }
  in_x8[1] = local_10;
  *(undefined1 *)(*in_x8 + local_10) = 0;
LAB_0013e8bc:
  if (local_8 - ___stack_chk_guard == 0) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
}

