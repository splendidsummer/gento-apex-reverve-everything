// IkRequestMuxNode::publish_active_source

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* IkRequestMuxNode::publish_active_source() */

void __thiscall IkRequestMuxNode::publish_active_source(IkRequestMuxNode *this)

{
  char cVar1;
  uint uVar2;
  long lVar3;
  string *psVar4;
  long *plVar5;
  default_delete<std_msgs::msg::String_<std::allocator<void>>> *pdVar6;
  String_ *extraout_x1;
  Publisher<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>> *extraout_x1_00;
  Publisher<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>> *pPVar7;
  allocator *paVar8;
  long lVar9;
  Publisher<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>> *pPVar10;
  Publisher<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>> *this_00;
  serializer<nlohmann::basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>>
  *psVar11;
  Publisher<std_msgs::msg::String_<std::allocator<void>>,std::allocator<void>> *this_01;
  string *this_02;
  json_value *unaff_x22;
  undefined1 *unaff_x23;
  json_value *unaff_x24;
  basic_json *unaff_x25;
  json_value *unaff_x26;
  json_value *unaff_x27;
  string *unaff_x28;
  undefined1 *local_3d0;
  undefined4 local_3c0 [2];
  default_delete<std_msgs::msg::String_<std::allocator<void>>> *local_3b8;
  json_value ajStack_3b0 [8];
  undefined1 *local_3a8;
  long lStack_3a0;
  undefined1 local_398;
  undefined7 uStack_397;
  undefined1 *local_388;
  undefined8 uStack_380;
  undefined1 local_378;
  undefined7 uStack_377;
  undefined1 local_368 [8];
  string *local_360;
  undefined8 uStack_358;
  undefined1 local_350;
  long *local_348;
  undefined8 uStack_340;
  undefined1 local_338 [8];
  string *local_330;
  undefined8 uStack_328;
  undefined1 local_320;
  undefined8 local_318;
  undefined8 uStack_310;
  undefined1 local_308 [8];
  string *local_300;
  undefined8 uStack_2f8;
  undefined1 local_2f0;
  undefined8 local_2e8;
  undefined8 uStack_2e0;
  undefined1 auStack_2d8 [16];
  undefined8 local_2c8;
  undefined1 auStack_2c0 [16];
  undefined8 local_2b0;
  undefined1 auStack_2a8 [16];
  undefined8 local_298;
  Publisher<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>> *local_290;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_288;
  undefined8 local_280;
  undefined8 uStack_278;
  undefined8 uStack_270;
  undefined8 uStack_268;
  undefined8 local_260;
  undefined8 uStack_258;
  undefined8 uStack_250;
  undefined8 uStack_248;
  lconv *local_240;
  char local_238;
  char local_237;
  undefined1 auStack_236 [512];
  undefined1 local_36;
  long *local_30 [2];
  long local_20 [2];
  undefined4 local_10;
  long local_8;
  
  this_00 = *(Publisher<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>> **)
             (this + 0x4b0);
  local_8 = ___stack_chk_guard;
  local_3c0[0] = (undefined4)*(undefined8 *)(this + 0x480);
  if (this_00[0x70] ==
      (Publisher<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>>)0x0) {
    ros_trace_rclcpp_publish(0,local_3c0);
    paVar8 = (allocator *)0x0;
    uVar2 = rcl_publish(*(undefined8 *)(this_00 + 0x28),local_3c0);
    this_02 = (string *)(ulong)uVar2;
    if (uVar2 == 300) {
      rcutils_reset_error();
      cVar1 = rcl_publisher_is_valid_except_context(*(undefined8 *)(this_00 + 0x28));
      if (((cVar1 != '\0') &&
          (lVar3 = rcl_publisher_get_context(*(undefined8 *)(this_00 + 0x28)), lVar3 != 0)) &&
         (cVar1 = rcl_context_is_valid(), cVar1 == '\0')) goto LAB_00151270;
    }
    else if (uVar2 == 0) {
LAB_00151270:
      lVar3 = *(long *)(this + 0x3c8);
      goto joined_r0x00151278;
    }
    this = (IkRequestMuxNode *)&local_290;
    std::__cxx11::string::string<std::allocator<char>>
              ((string *)this,"failed to publish message",paVar8);
    pPVar10 = (Publisher<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>> *)0x0;
    rclcpp::exceptions::throw_from_rcl_error
              (uVar2,(string *)this,(rcutils_error_state_s *)0x0,rcutils_reset_error);
    pPVar7 = extraout_x1_00;
LAB_001512dc:
    __aarch64_ldadd4_acq_rel(1,pPVar7);
  }
  else {
    local_3b8 = operator_new(4);
    *(undefined4 *)local_3b8 = local_3c0[0];
    rclcpp::Publisher<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>>::
    publish<std_msgs::msg::Int32_<std::allocator<void>>>(this_00,&local_3b8);
    if (local_3b8 != (default_delete<std_msgs::msg::String_<std::allocator<void>>> *)0x0) {
      operator_delete(local_3b8,4);
    }
    lVar3 = *(long *)(this + 0x3c8);
joined_r0x00151278:
    if (lVar3 == 0) goto LAB_00151210;
    this_02 = (string *)&local_3a8;
    paVar8 = (allocator *)0x0;
    unaff_x23 = &local_398;
    lStack_3a0 = 0;
    local_398 = 0;
    local_3a8 = unaff_x23;
    std::__cxx11::string::_M_replace((ulong)this_02,0,(char *)0x0,0x168530);
    unaff_x22 = (json_value *)&local_360;
    local_368[0] = 0;
    local_360 = (string *)0x0;
    nlohmann::
    basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
    ::json_value::destroy(unaff_x22,0);
    local_368[0] = 3;
    psVar4 = operator_new(0x20);
    std::__cxx11::string::string<std::allocator<char>>(psVar4,"epoch",paVar8);
    unaff_x24 = (json_value *)&local_348;
    uStack_358 = 0;
    local_350 = 0;
    local_348 = (long *)0x0;
    local_360 = psVar4;
    nlohmann::
    basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
    ::json_value::destroy(unaff_x24,0);
    local_350 = 3;
    plVar5 = operator_new(0x20);
    lVar3 = *(long *)(this + 0x380);
    lVar9 = *(long *)(this + 0x388);
    *plVar5 = (long)(plVar5 + 2);
    std::__cxx11::string::_M_construct<char*>(plVar5,lVar3,lVar3 + lVar9);
    paVar8 = (allocator *)0x2;
    uStack_340 = 0;
    local_348 = plVar5;
    nlohmann::
    basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
    ::basic_json(auStack_2d8,local_368,2,1,2);
    unaff_x26 = (json_value *)&local_330;
    local_338[0] = 0;
    local_330 = (string *)0x0;
    local_2c8 = 0;
    nlohmann::
    basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
    ::json_value::destroy(unaff_x26,0);
    local_338[0] = 3;
    psVar4 = operator_new(0x20);
    std::__cxx11::string::string<std::allocator<char>>(psVar4,"revision",paVar8);
    local_318 = *(undefined8 *)(this + 0x3a0);
    paVar8 = (allocator *)0x2;
    uStack_328 = 0;
    local_320 = 6;
    uStack_310 = 0;
    local_330 = psVar4;
    nlohmann::
    basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
    ::basic_json(auStack_2c0,local_338,2,1,2);
    unaff_x27 = (json_value *)&local_300;
    local_308[0] = 0;
    local_300 = (string *)0x0;
    local_2b0 = 0;
    nlohmann::
    basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
    ::json_value::destroy(unaff_x27,0);
    local_308[0] = 3;
    psVar4 = operator_new(0x20);
    std::__cxx11::string::string<std::allocator<char>>(psVar4,"source",paVar8);
    local_2e8 = *(undefined8 *)(this + 0x480);
    uStack_2f8 = 0;
    local_2f0 = 6;
    uStack_2e0 = 0;
    local_300 = psVar4;
    nlohmann::
    basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
    ::basic_json(auStack_2a8,local_308,2,1,2);
    unaff_x25 = (basic_json *)&local_3b8;
    local_298 = 0;
    nlohmann::
    basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
    ::basic_json(unaff_x25,auStack_2d8,3,1,2);
    local_3d0 = &local_378;
    local_378 = 0;
    uStack_380 = 0;
    local_388 = local_3d0;
    this_00 = operator_new(0x20);
    *(undefined8 *)(this_00 + 8) = 0x100000001;
    pPVar10 = this_00 + 0x10;
    *(undefined ***)this_00 = &PTR___Sp_counted_ptr_inplace_00192c90;
    cVar1 = __libc_single_threaded;
    *(undefined ***)(this_00 + 0x10) = &PTR_write_character_00192a00;
    unaff_x28 = (string *)&local_388;
    *(string **)(this_00 + 0x18) = unaff_x28;
    pPVar7 = this_00 + 8;
    if (cVar1 == '\0') goto LAB_001512dc;
    *(undefined4 *)(this_00 + 8) = 2;
  }
  uStack_278 = 0;
  local_280 = 0;
  uStack_268 = 0;
  uStack_270 = 0;
  uStack_258 = 0;
  local_260 = 0;
  uStack_248 = 0;
  uStack_250 = 0;
  local_290 = pPVar10;
  local_288 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)this_00;
  local_240 = localeconv();
  local_238 = '\0';
  if (local_240->thousands_sep != (char *)0x0) {
    local_238 = *local_240->thousands_sep;
  }
  local_237 = '\0';
  if (local_240->decimal_point != (char *)0x0) {
    local_237 = *local_240->decimal_point;
  }
  memset(auStack_236,0,0x200);
  local_36 = 0x20;
  local_30[0] = local_20;
  std::__cxx11::string::_M_construct((ulong)local_30,'\0');
  local_10 = 0;
  std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release
            ((_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)this_00);
  nlohmann::detail::
  serializer<nlohmann::basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>>
  ::dump((serializer<nlohmann::basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>>
          *)&local_290,unaff_x25,false,false,0,0);
  if (local_30[0] != local_20) {
    operator_delete(local_30[0],local_20[0] + 1);
  }
  if (local_288 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_288);
  }
  std::__cxx11::string::operator=(this_02,unaff_x28);
  if (local_388 != local_3d0) {
    operator_delete(local_388,CONCAT71(uStack_377,local_378) + 1);
  }
  lVar3 = 3;
  nlohmann::
  basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
  ::json_value::destroy(ajStack_3b0,(ulong)local_3b8 & 0xff);
  psVar11 = (serializer<nlohmann::basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>>
             *)&local_290;
  do {
    nlohmann::
    basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
    ::json_value::destroy((json_value *)(psVar11 + -0x10),psVar11[-0x18]);
    lVar3 = lVar3 + -1;
    psVar11 = psVar11 + -0x18;
  } while (lVar3 != 0);
  nlohmann::
  basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
  ::json_value::destroy((json_value *)&local_2e8,local_2f0);
  nlohmann::
  basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
  ::json_value::destroy(unaff_x27,local_308[0]);
  nlohmann::
  basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
  ::json_value::destroy((json_value *)&local_318,local_320);
  nlohmann::
  basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
  ::json_value::destroy(unaff_x26,local_338[0]);
  nlohmann::
  basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
  ::json_value::destroy(unaff_x24,local_350);
  nlohmann::
  basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
  ::json_value::destroy(unaff_x22,local_368[0]);
  this_01 = *(Publisher<std_msgs::msg::String_<std::allocator<void>>,std::allocator<void>> **)
             (this + 0x3c8);
  if (this_01[0x70] ==
      (Publisher<std_msgs::msg::String_<std::allocator<void>>,std::allocator<void>>)0x0) {
    rclcpp::Publisher<std_msgs::msg::String_<std::allocator<void>>,std::allocator<void>>::
    do_inter_process_publish(this_01,(String_ *)this_02);
  }
  else {
    pdVar6 = operator_new(0x20);
    *(default_delete<std_msgs::msg::String_<std::allocator<void>>> **)pdVar6 = pdVar6 + 0x10;
    std::__cxx11::string::_M_construct<char*>(pdVar6,local_3a8,local_3a8 + lStack_3a0);
    local_3b8 = pdVar6;
    rclcpp::Publisher<std_msgs::msg::String_<std::allocator<void>>,std::allocator<void>>::
    publish<std_msgs::msg::String_<std::allocator<void>>>(this_01,unaff_x25);
    if (local_3b8 != (default_delete<std_msgs::msg::String_<std::allocator<void>>> *)0x0) {
      std::default_delete<std_msgs::msg::String_<std::allocator<void>>>::operator()
                (local_3b8,extraout_x1);
    }
  }
  if (local_3a8 != unaff_x23) {
    operator_delete(local_3a8,CONCAT71(uStack_397,local_398) + 1);
  }
LAB_00151210:
  if (local_8 - ___stack_chk_guard == 0) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
}

