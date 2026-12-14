// rea decompile_all
// name: MarvinRobotNode::PublishBaseImu
// address: 0x172d40
// body: available
// range: 0x172d40-0x1730ff inclusive
// range: 0x173154-0x173183 inclusive
// range: 0x17322c-0x17325b inclusive
// non_contiguous: true
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Ghidra Listing reports a terminal call at 0x1730fc to 0x120ec0 <EXTERNAL>::__stack_chk_fail (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Ghidra Listing reports a terminal call at 0x173180 to 0x121d40 <EXTERNAL>::__cxa_throw (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Ghidra Listing reports a terminal call at 0x173258 to 0x121d40 <EXTERNAL>::__cxa_throw (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an analyzable body return null; other decompiler failures remain explicit.
// pseudocode: provider-specific; not original source


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* MarvinRobotNode::PublishBaseImu(BaseImuData const&, rclcpp::Time const&) */

void __thiscall
MarvinRobotNode::PublishBaseImu(MarvinRobotNode *this,BaseImuData *param_1,Time *param_2)

{
  Publisher<sensor_msgs::msg::Imu_<std::allocator<void>>,std::allocator<void>> PVar1;
  char cVar2;
  uint uVar3;
  default_delete<sensor_msgs::msg::Imu_<std::allocator<void>>> *this_00;
  ulong uVar4;
  ulong uVar5;
  long lVar6;
  runtime_error *prVar7;
  Imu_ *extraout_x1;
  Imu_ *extraout_x1_00;
  Imu_ *extraout_x1_01;
  allocator *paVar8;
  Publisher<sensor_msgs::msg::Imu_<std::allocator<void>>,std::allocator<void>> *this_01;
  undefined1 auVar9 [16];
  default_delete<sensor_msgs::msg::Imu_<std::allocator<void>>> *local_1a8;
  Imu_ *local_1a0;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_198;
  long local_190;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_188;
  undefined7 *local_180;
  undefined8 local_178;
  undefined7 local_170;
  undefined1 uStack_169;
  undefined7 uStack_168;
  undefined1 local_161;
  undefined8 local_160;
  undefined1 *local_158;
  long local_150;
  undefined1 local_148;
  undefined7 uStack_147;
  undefined8 local_138;
  undefined8 uStack_130;
  undefined8 local_128;
  undefined8 uStack_120;
  undefined8 local_118;
  undefined8 uStack_110;
  undefined8 uStack_108;
  undefined8 uStack_100;
  undefined8 local_f8;
  undefined8 uStack_f0;
  undefined8 uStack_e8;
  undefined8 uStack_e0;
  undefined8 local_d8;
  undefined8 local_d0;
  undefined8 uStack_c8;
  undefined8 local_c0;
  undefined8 local_b8;
  undefined8 uStack_b0;
  undefined8 uStack_a8;
  undefined8 uStack_a0;
  undefined8 local_98;
  undefined8 uStack_90;
  undefined8 uStack_88;
  undefined8 uStack_80;
  undefined8 local_78;
  undefined8 local_70;
  undefined8 uStack_68;
  undefined8 local_60;
  undefined8 local_58;
  undefined8 uStack_50;
  undefined8 uStack_48;
  undefined8 uStack_40;
  undefined8 local_38;
  undefined8 uStack_30;
  undefined8 uStack_28;
  undefined8 uStack_20;
  undefined8 local_18;
  long local_8;
  
  local_8 = ___stack_chk_guard;
  local_160 = 0;
  local_150 = 0;
  local_148 = 0;
  local_158 = &local_148;
  std::__cxx11::string::_M_replace((ulong)&local_158,0,(char *)0x0,0x1af9d8);
  uStack_50 = 0;
  local_58 = 0;
  uStack_40 = 0;
  uStack_48 = 0;
  uStack_30 = 0;
  local_38 = 0;
  uStack_20 = 0;
  uStack_28 = 0;
  uStack_68 = 0;
  local_70 = 0;
  local_60 = 0;
  local_78 = 0;
  local_18 = 0;
  local_170 = 0x5f656369766564;
  local_c0 = 0;
  uStack_b0 = 0;
  local_b8 = 0;
  uStack_a0 = 0;
  uStack_a8 = 0;
  uStack_90 = 0;
  local_98 = 0;
  uStack_80 = 0;
  uStack_88 = 0;
  local_178 = 0xf;
  local_161 = 0;
  uStack_c8 = 0;
  local_d0 = 0;
  uStack_110 = 0;
  local_118 = 0;
  uStack_100 = 0;
  uStack_108 = 0;
  uStack_169 = 0x62;
  uStack_168 = 0x756d695f657361;
  uStack_f0 = 0;
  local_f8 = 0;
  uStack_e0 = 0;
  uStack_e8 = 0;
  local_d8 = 0;
  uStack_130 = 0;
  local_138 = 0;
  uStack_120 = 0x3ff0000000000000;
  local_128 = 0;
  local_180 = &local_170;
  local_160 = rclcpp::Time::operator_cast_to_Time_(param_2);
  std::__cxx11::string::_M_assign((string *)&local_158);
  local_c0 = *(undefined8 *)(param_1 + 0x10);
  uStack_c8 = *(undefined8 *)(param_1 + 8);
  local_d0 = *(undefined8 *)param_1;
  local_118 = 0xbff0000000000000;
  uStack_68 = *(undefined8 *)(param_1 + 0x20);
  local_70 = *(undefined8 *)(param_1 + 0x18);
  local_60 = *(undefined8 *)(param_1 + 0x28);
  if (local_180 != &local_170) {
    operator_delete(local_180,CONCAT17(uStack_169,local_170) + 1);
  }
  this_01 = *(Publisher<sensor_msgs::msg::Imu_<std::allocator<void>>,std::allocator<void>> **)
             (this + 0x480);
  if (this_01[0x70] ==
      (Publisher<sensor_msgs::msg::Imu_<std::allocator<void>>,std::allocator<void>>)0x0) {
    ros_trace_rclcpp_publish(0,&local_160);
    paVar8 = (allocator *)0x0;
    uVar3 = rcl_publish(*(undefined8 *)(this_01 + 0x28),&local_160);
    this_00 = (default_delete<sensor_msgs::msg::Imu_<std::allocator<void>>> *)(ulong)uVar3;
    if (uVar3 == 300) {
      rcutils_reset_error();
      cVar2 = rcl_publisher_is_valid_except_context(*(undefined8 *)(this_01 + 0x28));
      if (((cVar2 != '\0') &&
          (lVar6 = rcl_publisher_get_context(*(undefined8 *)(this_01 + 0x28)), lVar6 != 0)) &&
         (cVar2 = rcl_context_is_valid(), cVar2 == '\0')) goto LAB_00172fe0;
    }
    else if (uVar3 == 0) goto LAB_00172fe0;
    std::__cxx11::string::string<std::allocator<char>>
              ((string *)&local_180,"failed to publish message",paVar8);
    auVar9 = rclcpp::exceptions::throw_from_rcl_error
                       (uVar3,(string *)&local_180,(rcutils_error_state_s *)0x0,rcutils_reset_error)
    ;
  }
  else {
    this_00 = operator_new(0x150);
    *(undefined8 *)this_00 = local_160;
    *(default_delete<sensor_msgs::msg::Imu_<std::allocator<void>>> **)(this_00 + 8) = this_00 + 0x18
    ;
    std::__cxx11::string::_M_construct<char*>(this_00 + 8,local_158,local_158 + local_150);
    *(undefined8 *)(this_00 + 0x30) = uStack_130;
    *(undefined8 *)(this_00 + 0x28) = local_138;
    *(undefined8 *)(this_00 + 0x40) = uStack_120;
    *(undefined8 *)(this_00 + 0x38) = local_128;
    *(undefined8 *)(this_00 + 0x50) = uStack_110;
    *(undefined8 *)(this_00 + 0x48) = local_118;
    *(undefined8 *)(this_00 + 0x60) = uStack_100;
    *(undefined8 *)(this_00 + 0x58) = uStack_108;
    *(undefined8 *)(this_00 + 0x70) = uStack_f0;
    *(undefined8 *)(this_00 + 0x68) = local_f8;
    *(undefined8 *)(this_00 + 0x80) = uStack_e0;
    *(undefined8 *)(this_00 + 0x78) = uStack_e8;
    *(undefined8 *)(this_00 + 0x88) = local_d8;
    *(undefined8 *)(this_00 + 0x90) = local_d0;
    *(undefined8 *)(this_00 + 0x98) = uStack_c8;
    *(undefined8 *)(this_00 + 0xa0) = local_c0;
    *(undefined8 *)(this_00 + 0xb0) = uStack_b0;
    *(undefined8 *)(this_00 + 0xa8) = local_b8;
    *(undefined8 *)(this_00 + 0xc0) = uStack_a0;
    *(undefined8 *)(this_00 + 0xb8) = uStack_a8;
    *(undefined8 *)(this_00 + 0xd0) = uStack_90;
    *(undefined8 *)(this_00 + 200) = local_98;
    *(undefined8 *)(this_00 + 0xe0) = uStack_80;
    *(undefined8 *)(this_00 + 0xd8) = uStack_88;
    *(undefined8 *)(this_00 + 0xe8) = local_78;
    *(undefined8 *)(this_00 + 0xf0) = local_70;
    *(undefined8 *)(this_00 + 0xf8) = uStack_68;
    *(undefined8 *)(this_00 + 0x100) = local_60;
    PVar1 = this_01[0x70];
    *(undefined8 *)(this_00 + 0x148) = local_18;
    *(undefined8 *)(this_00 + 0x110) = uStack_50;
    *(undefined8 *)(this_00 + 0x108) = local_58;
    *(undefined8 *)(this_00 + 0x120) = uStack_40;
    *(undefined8 *)(this_00 + 0x118) = uStack_48;
    *(undefined8 *)(this_00 + 0x130) = uStack_30;
    *(undefined8 *)(this_00 + 0x128) = local_38;
    *(undefined8 *)(this_00 + 0x140) = uStack_20;
    *(undefined8 *)(this_00 + 0x138) = uStack_28;
    if (PVar1 == (Publisher<sensor_msgs::msg::Imu_<std::allocator<void>>,std::allocator<void>>)0x0)
    {
      rclcpp::Publisher<sensor_msgs::msg::Imu_<std::allocator<void>>,std::allocator<void>>::
      do_inter_process_publish(this_01,(Imu_ *)this_00);
      std::default_delete<sensor_msgs::msg::Imu_<std::allocator<void>>>::operator()
                (this_00,extraout_x1_00);
      goto LAB_00172fe0;
    }
    uVar4 = rclcpp::PublisherBase::get_subscription_count();
    uVar5 = rclcpp::PublisherBase::get_intra_process_subscription_count();
    auVar9._8_8_ = this_01 + 0x78;
    auVar9._0_8_ = &local_190;
    if (uVar5 < uVar4) {
      std::__shared_ptr<rclcpp::experimental::IntraProcessManager,(__gnu_cxx::_Lock_policy)2>::
      __shared_ptr(&local_190,this_01 + 0x78);
      if (local_190 == 0) {
        prVar7 = (runtime_error *)__cxa_allocate_exception(0x10);
        std::runtime_error::runtime_error
                  (prVar7,"intra process publish called after destruction of intra process manager")
        ;
                    /* WARNING: Subroutine does not return */
        __cxa_throw(prVar7,&std::runtime_error::typeinfo,std::runtime_error::~runtime_error);
      }
      local_1a8 = this_00;
      rclcpp::experimental::IntraProcessManager::
      do_intra_process_publish_and_return_shared<sensor_msgs::msg::Imu_<std::allocator<void>>,sensor_msgs::msg::Imu_<std::allocator<void>>,std::allocator<void>,std::default_delete<sensor_msgs::msg::Imu_<std::allocator<void>>>>
                ((IntraProcessManager *)&local_1a0,local_190,*(undefined8 *)(this_01 + 0x88),
                 &local_1a8,this_01 + 0x1e2);
      if (local_1a8 != (default_delete<sensor_msgs::msg::Imu_<std::allocator<void>>> *)0x0) {
        std::default_delete<sensor_msgs::msg::Imu_<std::allocator<void>>>::operator()
                  (local_1a8,extraout_x1);
      }
      if (local_188 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_188);
      }
      rclcpp::Publisher<sensor_msgs::msg::Imu_<std::allocator<void>>,std::allocator<void>>::
      do_inter_process_publish(this_01,local_1a0);
      if (local_198 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_198);
      }
      goto LAB_00172fe0;
    }
  }
  std::__shared_ptr<rclcpp::experimental::IntraProcessManager,(__gnu_cxx::_Lock_policy)2>::
  __shared_ptr(auVar9._0_8_,auVar9._8_8_);
  if (local_190 == 0) {
    prVar7 = (runtime_error *)__cxa_allocate_exception(0x10);
    std::runtime_error::runtime_error
              (prVar7,"intra process publish called after destruction of intra process manager");
                    /* WARNING: Subroutine does not return */
    __cxa_throw(prVar7,&std::runtime_error::typeinfo,std::runtime_error::~runtime_error);
  }
  local_1a0 = (Imu_ *)this_00;
  rclcpp::experimental::IntraProcessManager::
  do_intra_process_publish<sensor_msgs::msg::Imu_<std::allocator<void>>,sensor_msgs::msg::Imu_<std::allocator<void>>,std::allocator<void>,std::default_delete<sensor_msgs::msg::Imu_<std::allocator<void>>>>
            (local_190,*(undefined8 *)(this_01 + 0x88),&local_1a0,this_01 + 0x1e2);
  if (local_1a0 != (Imu_ *)0x0) {
    std::default_delete<sensor_msgs::msg::Imu_<std::allocator<void>>>::operator()
              ((default_delete<sensor_msgs::msg::Imu_<std::allocator<void>>> *)local_1a0,
               extraout_x1_01);
  }
  if (local_188 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_188);
  }
LAB_00172fe0:
  if (local_158 != &local_148) {
    operator_delete(local_158,CONCAT71(uStack_147,local_148) + 1);
  }
  if (local_8 - ___stack_chk_guard != 0) {
                    /* WARNING: Subroutine does not return */
    __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
  }
  return;
}

