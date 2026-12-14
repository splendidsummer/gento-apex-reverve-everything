// rea decompile_all
// name: MarvinRobotNode::PublishJointTemperatures
// address: 0x197840
// body: available
// range: 0x197840-0x197c9b inclusive
// range: 0x197d08-0x197d67 inclusive
// range: 0x197db4-0x197de3 inclusive
// range: 0x197e20-0x197e4f inclusive
// non_contiguous: true
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Ghidra Listing reports a terminal call at 0x197c98 to 0x120ec0 <EXTERNAL>::__stack_chk_fail (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Ghidra Listing reports a terminal call at 0x197d34 to 0x121d40 <EXTERNAL>::__cxa_throw (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Ghidra Listing reports a terminal call at 0x197d64 to 0x121d40 <EXTERNAL>::__cxa_throw (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Ghidra Listing reports a terminal call at 0x197de0 to 0x121d40 <EXTERNAL>::__cxa_throw (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Ghidra Listing reports a terminal call at 0x197e4c to 0x121d40 <EXTERNAL>::__cxa_throw (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an analyzable body return null; other decompiler failures remain explicit.
// pseudocode: provider-specific; not original source


/* WARNING: Type propagation algorithm not settling */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* MarvinRobotNode::PublishJointTemperatures() */

void __thiscall MarvinRobotNode::PublishJointTemperatures(MarvinRobotNode *this)

{
  JointTemperatureData *__src;
  undefined1 *__n;
  undefined8 *puVar1;
  undefined8 *puVar2;
  char cVar3;
  undefined8 *puVar4;
  JointTemperatures_ *pJVar5;
  ulong uVar6;
  ulong uVar7;
  runtime_error *prVar8;
  void *pvVar9;
  size_t __n_00;
  Publisher<marvin_msgs::msg::JointTemperatures_<std::allocator<void>>,std::allocator<void>>
  *this_00;
  undefined8 *puVar10;
  undefined8 local_c0;
  JointTemperatures_ *local_b8;
  JointTemperatures_ *local_b0;
  JointTemperatures_ *local_a8;
  JointTemperatures_ *local_a0;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_98;
  long local_90;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_88;
  undefined6 local_78;
  undefined2 uStack_72;
  undefined6 uStack_70;
  undefined1 auStack_6a [2];
  undefined1 auStack_68 [8];
  undefined8 local_60;
  undefined1 *local_58;
  undefined8 local_50;
  undefined1 local_48;
  undefined7 uStack_47;
  undefined8 *local_38;
  undefined8 *puStack_30;
  long local_28;
  undefined8 *puStack_20;
  void *local_18;
  void *pvStack_10;
  long local_8;
  
  local_8 = ___stack_chk_guard;
  cVar3 = MarvinRobot::is_connected(*(MarvinRobot **)(this + 0x428));
  if (cVar3 != '\0') {
    local_78 = 0;
    uStack_72 = 0;
    uStack_70 = 0;
    auStack_6a[0] = 0;
    auStack_6a[1] = 0;
    auStack_68._0_7_ = 0;
    cVar3 = MarvinRobot::ReadJointTemperatures
                      (*(MarvinRobot **)(this + 0x428),(JointTemperatureData *)&local_78);
    if (cVar3 != '\0') {
      local_60 = 0;
      local_50 = 0;
      local_48 = 0;
      local_58 = &local_48;
      std::__cxx11::string::_M_replace((ulong)&local_58,0,(char *)0x0,0x1af9d8);
      puStack_30 = (undefined8 *)0x0;
      local_38 = (undefined8 *)0x0;
      puStack_20 = (undefined8 *)0x0;
      local_28 = 0;
      pvStack_10 = (void *)0x0;
      local_18 = (void *)0x0;
      rclcpp::Node::now();
      local_60 = rclcpp::Time::operator_cast_to_Time_(&local_90);
      rclcpp::Time::~Time(&local_90);
      std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>::operator=
                ((vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> *)&local_38,
                 (vector *)(this + 0x380));
      std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>::
      _M_range_insert<__gnu_cxx::__normal_iterator<std::__cxx11::string*,std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>>>
                ((vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> *)&local_38,
                 puStack_30,*(undefined8 *)(this + 0x398),*(undefined8 *)(this + 0x3a0));
      std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>::
      _M_range_insert<__gnu_cxx::__normal_iterator<std::__cxx11::string*,std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>>>
                ((vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> *)&local_38,
                 puStack_30,*(undefined8 *)(this + 0x3e0),*(undefined8 *)(this + 1000));
      std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>::
      _M_range_insert<__gnu_cxx::__normal_iterator<std::__cxx11::string*,std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>>>
                ((vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> *)&local_38,
                 puStack_30,*(undefined8 *)(this + 0x3c8),*(undefined8 *)(this + 0x3d0));
      if ((ulong)((long)pvStack_10 - (long)puStack_20) < 0xe) {
        puVar4 = operator_new(0xe);
        *puVar4 = CONCAT26(uStack_72,local_78);
        *(ulong *)((long)puVar4 + 6) = CONCAT62(uStack_70,uStack_72);
        if (puStack_20 != (undefined8 *)0x0) {
          operator_delete(puStack_20,(long)pvStack_10 - (long)puStack_20);
        }
        pvVar9 = (void *)((long)puVar4 + 0xe);
        puStack_20 = puVar4;
        local_18 = pvVar9;
        pvStack_10 = pvVar9;
      }
      else {
        __n_00 = (long)local_18 - (long)puStack_20;
        if (__n_00 < 0xe) {
          __src = (JointTemperatureData *)&local_78 + __n_00;
          if (__n_00 != 0) {
            memmove(puStack_20,(JointTemperatureData *)&local_78,__n_00);
          }
          __n = auStack_6a + -(long)__src;
          if (__n != (undefined1 *)0x0) {
            local_18 = memmove(local_18,__src,(size_t)__n);
          }
          pvVar9 = (void *)((long)local_18 + (long)__n);
          local_18 = pvVar9;
        }
        else {
          pvVar9 = memmove(puStack_20,(JointTemperatureData *)&local_78,0xe);
          pvVar9 = (void *)((long)pvVar9 + 0xe);
          if (pvVar9 != local_18) {
            local_18 = pvVar9;
          }
        }
      }
      std::vector<signed_char,std::allocator<signed_char>>::_M_range_insert<signed_char*>
                (&puStack_20,pvVar9,auStack_6a,
                 auStack_6a + (*(long *)(this + 1000) - *(long *)(this + 0x3e0) >> 5));
      std::vector<signed_char,std::allocator<signed_char>>::_M_range_insert<signed_char*>
                (&puStack_20,local_18,auStack_68 + 4,
                 auStack_68 + 4 + (*(long *)(this + 0x3d0) - *(long *)(this + 0x3c8) >> 5));
      this_00 = *(Publisher<marvin_msgs::msg::JointTemperatures_<std::allocator<void>>,std::allocator<void>>
                  **)(this + 0x550);
      if (this_00[0x70] ==
          (Publisher<marvin_msgs::msg::JointTemperatures_<std::allocator<void>>,std::allocator<void>>
           )0x0) {
        rclcpp::
        Publisher<marvin_msgs::msg::JointTemperatures_<std::allocator<void>>,std::allocator<void>>::
        do_inter_process_publish(this_00,(JointTemperatures_ *)&local_60);
      }
      else {
        pJVar5 = operator_new(0x58);
        marvin_msgs::msg::JointTemperatures_<std::allocator<void>>::JointTemperatures_(pJVar5);
        local_c0 = 0;
        local_b8 = pJVar5;
        if (this_00[0x70] ==
            (Publisher<marvin_msgs::msg::JointTemperatures_<std::allocator<void>>,std::allocator<void>>
             )0x0) {
          rclcpp::
          Publisher<marvin_msgs::msg::JointTemperatures_<std::allocator<void>>,std::allocator<void>>
          ::do_inter_process_publish(this_00,pJVar5);
        }
        else {
          uVar6 = rclcpp::PublisherBase::get_subscription_count();
          uVar7 = rclcpp::PublisherBase::get_intra_process_subscription_count();
          local_a8 = local_b8;
          local_b8 = (JointTemperatures_ *)0x0;
          if (uVar7 < uVar6) {
            local_b0 = local_a8;
            std::__shared_ptr<rclcpp::experimental::IntraProcessManager,(__gnu_cxx::_Lock_policy)2>
            ::__shared_ptr(&local_90,this_00 + 0x78);
            local_a8 = local_b0;
            if (local_90 == 0) {
              prVar8 = (runtime_error *)__cxa_allocate_exception(0x10);
              std::runtime_error::runtime_error
                        (prVar8,
                         "intra process publish called after destruction of intra process manager");
                    /* WARNING: Subroutine does not return */
              __cxa_throw(prVar8,&std::runtime_error::typeinfo,std::runtime_error::~runtime_error);
            }
            if (local_b0 == (JointTemperatures_ *)0x0) {
              prVar8 = (runtime_error *)__cxa_allocate_exception(0x10);
              std::runtime_error::runtime_error(prVar8,"cannot publish msg which is a null pointer")
              ;
                    /* WARNING: Subroutine does not return */
              __cxa_throw(prVar8,&std::runtime_error::typeinfo,std::runtime_error::~runtime_error);
            }
            local_b0 = (JointTemperatures_ *)0x0;
            rclcpp::experimental::IntraProcessManager::
            do_intra_process_publish_and_return_shared<marvin_msgs::msg::JointTemperatures_<std::allocator<void>>,marvin_msgs::msg::JointTemperatures_<std::allocator<void>>,std::allocator<void>,std::default_delete<marvin_msgs::msg::JointTemperatures_<std::allocator<void>>>>
                      ((IntraProcessManager *)&local_a0,local_90,*(undefined8 *)(this_00 + 0x88),
                       (unique_ptr<marvin_msgs::msg::JointTemperatures_<std::allocator<void>>,std::default_delete<marvin_msgs::msg::JointTemperatures_<std::allocator<void>>>>
                        *)&local_a8,this_00 + 0x1e2);
            std::
            unique_ptr<marvin_msgs::msg::JointTemperatures_<std::allocator<void>>,std::default_delete<marvin_msgs::msg::JointTemperatures_<std::allocator<void>>>>
            ::~unique_ptr((unique_ptr<marvin_msgs::msg::JointTemperatures_<std::allocator<void>>,std::default_delete<marvin_msgs::msg::JointTemperatures_<std::allocator<void>>>>
                           *)&local_a8);
            if (local_88 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
              std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_88);
            }
            std::
            unique_ptr<marvin_msgs::msg::JointTemperatures_<std::allocator<void>>,std::default_delete<marvin_msgs::msg::JointTemperatures_<std::allocator<void>>>>
            ::~unique_ptr((unique_ptr<marvin_msgs::msg::JointTemperatures_<std::allocator<void>>,std::default_delete<marvin_msgs::msg::JointTemperatures_<std::allocator<void>>>>
                           *)&local_b0);
            rclcpp::
            Publisher<marvin_msgs::msg::JointTemperatures_<std::allocator<void>>,std::allocator<void>>
            ::do_inter_process_publish(this_00,local_a0);
            if (local_98 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
              std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_98);
            }
          }
          else {
            std::__shared_ptr<rclcpp::experimental::IntraProcessManager,(__gnu_cxx::_Lock_policy)2>
            ::__shared_ptr(&local_90,this_00 + 0x78);
            local_a0 = local_a8;
            if (local_90 == 0) {
              prVar8 = (runtime_error *)__cxa_allocate_exception(0x10);
              std::runtime_error::runtime_error
                        (prVar8,
                         "intra process publish called after destruction of intra process manager");
                    /* WARNING: Subroutine does not return */
              __cxa_throw(prVar8,&std::runtime_error::typeinfo,std::runtime_error::~runtime_error);
            }
            if (local_a8 == (JointTemperatures_ *)0x0) {
              prVar8 = (runtime_error *)__cxa_allocate_exception(0x10);
              std::runtime_error::runtime_error(prVar8,"cannot publish msg which is a null pointer")
              ;
                    /* WARNING: Subroutine does not return */
              __cxa_throw(prVar8,&std::runtime_error::typeinfo,std::runtime_error::~runtime_error);
            }
            local_a8 = (JointTemperatures_ *)0x0;
            rclcpp::experimental::IntraProcessManager::
            do_intra_process_publish<marvin_msgs::msg::JointTemperatures_<std::allocator<void>>,marvin_msgs::msg::JointTemperatures_<std::allocator<void>>,std::allocator<void>,std::default_delete<marvin_msgs::msg::JointTemperatures_<std::allocator<void>>>>
                      (local_90,*(undefined8 *)(this_00 + 0x88),
                       (unique_ptr<marvin_msgs::msg::JointTemperatures_<std::allocator<void>>,std::default_delete<marvin_msgs::msg::JointTemperatures_<std::allocator<void>>>>
                        *)&local_a0,this_00 + 0x1e2);
            std::
            unique_ptr<marvin_msgs::msg::JointTemperatures_<std::allocator<void>>,std::default_delete<marvin_msgs::msg::JointTemperatures_<std::allocator<void>>>>
            ::~unique_ptr((unique_ptr<marvin_msgs::msg::JointTemperatures_<std::allocator<void>>,std::default_delete<marvin_msgs::msg::JointTemperatures_<std::allocator<void>>>>
                           *)&local_a0);
            if (local_88 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
              std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_88);
            }
            std::
            unique_ptr<marvin_msgs::msg::JointTemperatures_<std::allocator<void>>,std::default_delete<marvin_msgs::msg::JointTemperatures_<std::allocator<void>>>>
            ::~unique_ptr((unique_ptr<marvin_msgs::msg::JointTemperatures_<std::allocator<void>>,std::default_delete<marvin_msgs::msg::JointTemperatures_<std::allocator<void>>>>
                           *)&local_a8);
          }
        }
        std::
        unique_ptr<marvin_msgs::msg::JointTemperatures_<std::allocator<void>>,std::default_delete<marvin_msgs::msg::JointTemperatures_<std::allocator<void>>>>
        ::~unique_ptr((unique_ptr<marvin_msgs::msg::JointTemperatures_<std::allocator<void>>,std::default_delete<marvin_msgs::msg::JointTemperatures_<std::allocator<void>>>>
                       *)&local_b8);
        std::
        unique_ptr<marvin_msgs::msg::JointTemperatures_<std::allocator<void>>,std::default_delete<marvin_msgs::msg::JointTemperatures_<std::allocator<void>>>>
        ::~unique_ptr((unique_ptr<marvin_msgs::msg::JointTemperatures_<std::allocator<void>>,std::default_delete<marvin_msgs::msg::JointTemperatures_<std::allocator<void>>>>
                       *)&local_c0);
      }
      puVar4 = local_38;
      puVar10 = puStack_30;
      puVar1 = puStack_30;
      if (puStack_20 != (undefined8 *)0x0) {
        operator_delete(puStack_20,(long)pvStack_10 - (long)puStack_20);
        puVar4 = local_38;
        puVar10 = puStack_30;
        puVar1 = puStack_30;
      }
      for (; puVar2 = puStack_30, puVar4 != puStack_30; puVar4 = puVar4 + 4) {
        while ((undefined8 *)*puVar4 == puVar4 + 2) {
          puVar4 = puVar4 + 4;
          puVar10 = local_38;
          if (puStack_30 == puVar4) goto LAB_00197b6c;
        }
        puStack_30 = puVar1;
        operator_delete((undefined8 *)*puVar4,puVar4[2] + 1);
        puVar10 = local_38;
        puVar1 = puStack_30;
        puStack_30 = puVar2;
      }
LAB_00197b6c:
      puStack_30 = puVar1;
      if (puVar10 != (undefined8 *)0x0) {
        operator_delete(puVar10,local_28 - (long)puVar10);
      }
      if (local_58 != &local_48) {
        operator_delete(local_58,CONCAT71(uStack_47,local_48) + 1);
      }
    }
  }
  if (local_8 - ___stack_chk_guard != 0) {
                    /* WARNING: Subroutine does not return */
    __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
  }
  return;
}

