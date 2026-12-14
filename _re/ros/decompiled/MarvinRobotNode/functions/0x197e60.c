// rea decompile_all
// name: MarvinRobotNode::publish_robot_info
// address: 0x197e60
// body: available
// range: 0x197e60-0x198247 inclusive
// range: 0x1983b0-0x19840f inclusive
// range: 0x198454-0x1984b3 inclusive
// non_contiguous: true
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Ghidra Listing reports a terminal call at 0x198244 to 0x120ec0 <EXTERNAL>::__stack_chk_fail (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Ghidra Listing reports a terminal call at 0x1983dc to 0x121d40 <EXTERNAL>::__cxa_throw (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Ghidra Listing reports a terminal call at 0x19840c to 0x121d40 <EXTERNAL>::__cxa_throw (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Ghidra Listing reports a terminal call at 0x198480 to 0x121d40 <EXTERNAL>::__cxa_throw (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Ghidra Listing reports a terminal call at 0x1984b0 to 0x121d40 <EXTERNAL>::__cxa_throw (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an analyzable body return null; other decompiler failures remain explicit.
// pseudocode: provider-specific; not original source


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* MarvinRobotNode::publish_robot_info() */

void __thiscall MarvinRobotNode::publish_robot_info(MarvinRobotNode *this)

{
  char cVar1;
  int iVar2;
  RobotInfo_ *pRVar3;
  ulong uVar4;
  ulong uVar5;
  long lVar6;
  runtime_error *prVar7;
  allocator *paVar8;
  string *this_00;
  undefined1 auVar9 [16];
  RobotInfo_ *local_d0;
  RobotInfo_ *local_c8;
  RobotInfo_ *local_c0;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_b8;
  long local_b0;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_a8;
  string asStack_98 [32];
  undefined8 local_78;
  undefined1 *local_70;
  long local_68;
  undefined1 local_60;
  undefined7 uStack_5f;
  undefined1 *local_50;
  long lStack_48;
  undefined1 local_40;
  undefined7 uStack_3f;
  undefined4 local_30;
  undefined1 *local_28;
  char *local_20;
  undefined1 local_18;
  undefined7 uStack_17;
  long local_8;
  
  local_8 = ___stack_chk_guard;
  local_78 = 0;
  local_68 = 0;
  local_60 = 0;
  local_70 = &local_60;
  std::__cxx11::string::_M_replace((ulong)&local_70,0,(char *)0x0,0x1af9d8);
  lStack_48 = 0;
  local_40 = 0;
  local_20 = (char *)0x0;
  local_18 = 0;
  local_50 = &local_40;
  local_28 = &local_18;
  std::__cxx11::string::_M_replace((ulong)&local_50,0,(char *)0x0,0x1af9d8);
  local_30 = 0;
  std::__cxx11::string::_M_replace((ulong)&local_28,0,local_20,0x1af9d8);
  rclcpp::Node::now();
  local_78 = rclcpp::Time::operator_cast_to_Time_(&local_b0);
  rclcpp::Time::~Time(&local_b0);
  std::__cxx11::string::_M_assign((string *)&local_50);
  local_30 = *(undefined4 *)(this + 0xc28);
  std::__cxx11::string::_M_assign((string *)&local_28);
  this_00 = *(string **)(this + 0x5e0);
  if (*(Publisher<marvin_msgs::msg::RobotInfo_<std::allocator<void>>,std::allocator<void>> *)
       (this_00 + 0x70) ==
      (Publisher<marvin_msgs::msg::RobotInfo_<std::allocator<void>>,std::allocator<void>>)0x0) {
    ros_trace_rclcpp_publish(0,&local_78);
    paVar8 = (allocator *)0x0;
    iVar2 = rcl_publish(*(undefined8 *)(this_00 + 0x28),&local_78);
    if (iVar2 == 300) {
      rcutils_reset_error();
      cVar1 = rcl_publisher_is_valid_except_context(*(undefined8 *)(this_00 + 0x28));
      if (((cVar1 != '\0') &&
          (lVar6 = rcl_publisher_get_context(*(undefined8 *)(this_00 + 0x28)), lVar6 != 0)) &&
         (cVar1 = rcl_context_is_valid(), cVar1 == '\0')) goto LAB_001980e8;
    }
    else if (iVar2 == 0) goto LAB_001980e8;
    this_00 = asStack_98;
    std::__cxx11::string::string<std::allocator<char>>(this_00,"failed to publish message",paVar8);
    pRVar3 = (RobotInfo_ *)0x0;
    auVar9 = rclcpp::exceptions::throw_from_rcl_error
                       (iVar2,this_00,(rcutils_error_state_s *)0x0,rcutils_reset_error);
  }
  else {
    pRVar3 = operator_new(0x70);
    *(undefined8 *)pRVar3 = local_78;
    *(RobotInfo_ **)(pRVar3 + 8) = pRVar3 + 0x18;
    std::__cxx11::string::_M_construct<char*>(pRVar3 + 8,local_70,local_70 + local_68);
    *(RobotInfo_ **)(pRVar3 + 0x28) = pRVar3 + 0x38;
    std::__cxx11::string::_M_construct<char*>(pRVar3 + 0x28,local_50,local_50 + lStack_48);
    *(undefined4 *)(pRVar3 + 0x48) = local_30;
    *(RobotInfo_ **)(pRVar3 + 0x50) = pRVar3 + 0x60;
    std::__cxx11::string::_M_construct<char*>(pRVar3 + 0x50,local_28,local_28 + (long)local_20);
    if (*(Publisher<marvin_msgs::msg::RobotInfo_<std::allocator<void>>,std::allocator<void>> *)
         (this_00 + 0x70) ==
        (Publisher<marvin_msgs::msg::RobotInfo_<std::allocator<void>>,std::allocator<void>>)0x0) {
      rclcpp::Publisher<marvin_msgs::msg::RobotInfo_<std::allocator<void>>,std::allocator<void>>::
      do_inter_process_publish
                ((Publisher<marvin_msgs::msg::RobotInfo_<std::allocator<void>>,std::allocator<void>>
                  *)this_00,pRVar3);
      if (pRVar3 != (RobotInfo_ *)0x0) {
        if (*(RobotInfo_ **)(pRVar3 + 0x50) != pRVar3 + 0x60) {
          operator_delete(*(RobotInfo_ **)(pRVar3 + 0x50),*(long *)(pRVar3 + 0x60) + 1);
        }
        if (*(RobotInfo_ **)(pRVar3 + 0x28) != pRVar3 + 0x38) {
          operator_delete(*(RobotInfo_ **)(pRVar3 + 0x28),*(long *)(pRVar3 + 0x38) + 1);
        }
        if (*(RobotInfo_ **)(pRVar3 + 8) != pRVar3 + 0x18) {
          operator_delete(*(RobotInfo_ **)(pRVar3 + 8),*(long *)(pRVar3 + 0x18) + 1);
        }
        operator_delete(pRVar3,0x70);
      }
      goto LAB_001980e8;
    }
    uVar4 = rclcpp::PublisherBase::get_subscription_count();
    uVar5 = rclcpp::PublisherBase::get_intra_process_subscription_count();
    auVar9._8_8_ = (Publisher<marvin_msgs::msg::RobotInfo_<std::allocator<void>>,std::allocator<void>>
                    *)(this_00 + 0x78);
    auVar9._0_8_ = &local_b0;
    if (uVar5 < uVar4) {
      local_d0 = pRVar3;
      std::__shared_ptr<rclcpp::experimental::IntraProcessManager,(__gnu_cxx::_Lock_policy)2>::
      __shared_ptr(&local_b0,
                   (Publisher<marvin_msgs::msg::RobotInfo_<std::allocator<void>>,std::allocator<void>>
                    *)(this_00 + 0x78));
      local_c8 = local_d0;
      if (local_b0 == 0) {
        prVar7 = (runtime_error *)__cxa_allocate_exception(0x10);
        std::runtime_error::runtime_error
                  (prVar7,"intra process publish called after destruction of intra process manager")
        ;
                    /* WARNING: Subroutine does not return */
        __cxa_throw(prVar7,&std::runtime_error::typeinfo,std::runtime_error::~runtime_error);
      }
      if (local_d0 == (RobotInfo_ *)0x0) {
        prVar7 = (runtime_error *)__cxa_allocate_exception(0x10);
        std::runtime_error::runtime_error(prVar7,"cannot publish msg which is a null pointer");
                    /* WARNING: Subroutine does not return */
        __cxa_throw(prVar7,&std::runtime_error::typeinfo,std::runtime_error::~runtime_error);
      }
      local_d0 = (RobotInfo_ *)0x0;
      rclcpp::experimental::IntraProcessManager::
      do_intra_process_publish_and_return_shared<marvin_msgs::msg::RobotInfo_<std::allocator<void>>,marvin_msgs::msg::RobotInfo_<std::allocator<void>>,std::allocator<void>,std::default_delete<marvin_msgs::msg::RobotInfo_<std::allocator<void>>>>
                ((IntraProcessManager *)&local_c0,local_b0,*(undefined8 *)(this_00 + 0x88),
                 (unique_ptr<marvin_msgs::msg::RobotInfo_<std::allocator<void>>,std::default_delete<marvin_msgs::msg::RobotInfo_<std::allocator<void>>>>
                  *)&local_c8,
                 (Publisher<marvin_msgs::msg::RobotInfo_<std::allocator<void>>,std::allocator<void>>
                  *)(this_00 + 0x1e2));
      std::
      unique_ptr<marvin_msgs::msg::RobotInfo_<std::allocator<void>>,std::default_delete<marvin_msgs::msg::RobotInfo_<std::allocator<void>>>>
      ::~unique_ptr((unique_ptr<marvin_msgs::msg::RobotInfo_<std::allocator<void>>,std::default_delete<marvin_msgs::msg::RobotInfo_<std::allocator<void>>>>
                     *)&local_c8);
      if (local_a8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_a8);
      }
      std::
      unique_ptr<marvin_msgs::msg::RobotInfo_<std::allocator<void>>,std::default_delete<marvin_msgs::msg::RobotInfo_<std::allocator<void>>>>
      ::~unique_ptr((unique_ptr<marvin_msgs::msg::RobotInfo_<std::allocator<void>>,std::default_delete<marvin_msgs::msg::RobotInfo_<std::allocator<void>>>>
                     *)&local_d0);
      rclcpp::Publisher<marvin_msgs::msg::RobotInfo_<std::allocator<void>>,std::allocator<void>>::
      do_inter_process_publish
                ((Publisher<marvin_msgs::msg::RobotInfo_<std::allocator<void>>,std::allocator<void>>
                  *)this_00,local_c0);
      if (local_b8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_b8);
      }
      goto LAB_001980e8;
    }
  }
  local_c8 = pRVar3;
  std::__shared_ptr<rclcpp::experimental::IntraProcessManager,(__gnu_cxx::_Lock_policy)2>::
  __shared_ptr(auVar9._0_8_,auVar9._8_8_);
  local_c0 = local_c8;
  if (local_b0 == 0) {
    prVar7 = (runtime_error *)__cxa_allocate_exception(0x10);
    std::runtime_error::runtime_error
              (prVar7,"intra process publish called after destruction of intra process manager");
                    /* WARNING: Subroutine does not return */
    __cxa_throw(prVar7,&std::runtime_error::typeinfo,std::runtime_error::~runtime_error);
  }
  if (local_c8 == (RobotInfo_ *)0x0) {
    prVar7 = (runtime_error *)__cxa_allocate_exception(0x10);
    std::runtime_error::runtime_error(prVar7,"cannot publish msg which is a null pointer");
                    /* WARNING: Subroutine does not return */
    __cxa_throw(prVar7,&std::runtime_error::typeinfo,std::runtime_error::~runtime_error);
  }
  local_c8 = (RobotInfo_ *)0x0;
  rclcpp::experimental::IntraProcessManager::
  do_intra_process_publish<marvin_msgs::msg::RobotInfo_<std::allocator<void>>,marvin_msgs::msg::RobotInfo_<std::allocator<void>>,std::allocator<void>,std::default_delete<marvin_msgs::msg::RobotInfo_<std::allocator<void>>>>
            (local_b0,*(undefined8 *)(this_00 + 0x88),
             (unique_ptr<marvin_msgs::msg::RobotInfo_<std::allocator<void>>,std::default_delete<marvin_msgs::msg::RobotInfo_<std::allocator<void>>>>
              *)&local_c0,this_00 + 0x1e2);
  std::
  unique_ptr<marvin_msgs::msg::RobotInfo_<std::allocator<void>>,std::default_delete<marvin_msgs::msg::RobotInfo_<std::allocator<void>>>>
  ::~unique_ptr((unique_ptr<marvin_msgs::msg::RobotInfo_<std::allocator<void>>,std::default_delete<marvin_msgs::msg::RobotInfo_<std::allocator<void>>>>
                 *)&local_c0);
  if (local_a8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_a8);
  }
  std::
  unique_ptr<marvin_msgs::msg::RobotInfo_<std::allocator<void>>,std::default_delete<marvin_msgs::msg::RobotInfo_<std::allocator<void>>>>
  ::~unique_ptr((unique_ptr<marvin_msgs::msg::RobotInfo_<std::allocator<void>>,std::default_delete<marvin_msgs::msg::RobotInfo_<std::allocator<void>>>>
                 *)&local_c8);
LAB_001980e8:
  if (local_28 != &local_18) {
    operator_delete(local_28,CONCAT71(uStack_17,local_18) + 1);
  }
  if (local_50 != &local_40) {
    operator_delete(local_50,CONCAT71(uStack_3f,local_40) + 1);
  }
  if (local_70 != &local_60) {
    operator_delete(local_70,CONCAT71(uStack_5f,local_60) + 1);
  }
  if (local_8 - ___stack_chk_guard != 0) {
                    /* WARNING: Subroutine does not return */
    __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
  }
  return;
}

