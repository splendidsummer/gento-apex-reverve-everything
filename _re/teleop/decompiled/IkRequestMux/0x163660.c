// IkRequestMuxNode::handle_session

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* IkRequestMuxNode::handle_session(std::shared_ptr<marvin_msgs::srv::JsonCommand_Request_<std::allocator<void>
   > >, std::shared_ptr<marvin_msgs::srv::JsonCommand_Response_<std::allocator<void> > >) */

void __thiscall
IkRequestMuxNode::handle_session(IkRequestMuxNode *this,undefined8 *param_2,long *param_3)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  lconv *plVar4;
  basic_json *pbVar5;
  long lVar6;
  IKRequest_<std::allocator<void>> *this_00;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Var7;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *this_01;
  undefined8 uVar8;
  undefined1 *puVar9;
  string *psVar10;
  long *plVar11;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *this_02;
  invalid_argument *piVar12;
  runtime_error *prVar13;
  char cVar14;
  basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
  *pbVar15;
  allocator *paVar16;
  long lVar17;
  size_t __n;
  char cVar18;
  parser<nlohmann::basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>,nlohmann::detail::iterator_input_adapter<__gnu_cxx::__normal_iterator<char_const*,std::__cxx11::string>>>
  *ppVar19;
  undefined8 local_410;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_408;
  basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
  local_3f8 [8];
  undefined8 local_3f0;
  undefined8 local_3e8;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_3e0;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_3d8;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_3d0;
  allocator *local_3c8;
  undefined8 uStack_3c0;
  allocator local_3b8;
  undefined7 uStack_3b7;
  allocator *local_3a8;
  size_t local_3a0;
  allocator local_398;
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
  ulong local_338;
  string *local_330;
  code *local_328;
  ulong local_320;
  undefined8 local_318;
  undefined8 uStack_310;
  ulong local_308;
  string *local_300;
  code *local_2f8;
  ulong local_2f0;
  undefined8 local_2e8;
  undefined8 uStack_2e0;
  undefined8 local_2d8;
  undefined8 uStack_2d0;
  code *local_2c8;
  undefined8 auStack_2c0 [2];
  undefined8 local_2b0;
  undefined1 auStack_2a8 [16];
  undefined8 local_298;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_290;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_288;
  code *local_280;
  undefined8 uStack_278;
  ulong local_270;
  long local_268;
  long local_260;
  undefined8 uStack_258;
  ulong local_250;
  undefined8 local_248;
  lconv *plStack_240;
  undefined8 local_238;
  void *local_230;
  undefined8 uStack_228;
  long local_220;
  undefined1 *local_218;
  undefined8 uStack_210;
  undefined1 local_208;
  undefined7 uStack_207;
  char *local_1f8;
  undefined8 uStack_1f0;
  undefined8 local_1e8;
  undefined8 local_1e0;
  uint local_1d8;
  undefined1 local_1d0;
  undefined1 local_36;
  long *local_30 [2];
  long local_20 [2];
  undefined4 local_10;
  long local_8;
  
  local_8 = ___stack_chk_guard;
  local_3f0 = 0;
  local_3f8[0] = (basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
                  )0x0;
  local_338 = 0;
  local_330 = (string *)0x0;
  local_328 = (code *)0x0;
  local_268 = *(long *)*param_2;
  local_308 = 0;
  local_300 = (string *)0x0;
  local_2d8 = 0;
  uStack_2d0 = 0;
  local_260 = local_268 + ((long *)*param_2)[1];
  local_320 = 0;
  local_290 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_288 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_2f8 = (code *)0x0;
  local_2f0 = 0;
  local_2c8 = (code *)0x0;
  auStack_2c0[0] = 0;
  local_280 = (code *)0x0;
  uStack_278 = 0;
  local_270 = local_270 & 0xffffffff00000000;
  uStack_258._0_4_ = (uint)uStack_258 & 0xffffff00;
  uStack_258 = CONCAT44(0xffffffff,(uint)uStack_258);
  local_250 = local_250 & 0xffffffffffffff00;
  plStack_240 = (lconv *)0x0;
  local_248 = 0;
  local_238 = 0;
  uStack_228 = 0;
  local_230 = (void *)0x0;
  local_220 = 0;
  local_208 = 0;
  local_1e0 = 0;
  uStack_210 = 0;
  local_1f8 = "";
  uStack_1f0 = 0;
  local_1e8 = 0;
  local_218 = &local_208;
  plVar4 = localeconv();
  if ((byte *)plVar4->decimal_point == (byte *)0x0) {
    local_1d8 = 0x2e;
  }
  else {
    local_1d8 = (uint)(byte)*plVar4->decimal_point;
  }
  local_1d0 = 1;
  uVar1 = nlohmann::detail::
          lexer<nlohmann::basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>,nlohmann::detail::iterator_input_adapter<__gnu_cxx::__normal_iterator<char_const*,std::__cxx11::string>>>
          ::scan((lexer<nlohmann::basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>,nlohmann::detail::iterator_input_adapter<__gnu_cxx::__normal_iterator<char_const*,std::__cxx11::string>>>
                  *)&local_268);
  local_270 = CONCAT44(local_270._4_4_,uVar1);
  if (local_2c8 != (code *)0x0) {
    (*local_2c8)(&local_2d8,&local_2d8,3);
  }
  pbVar15 = local_3f8;
  nlohmann::detail::
  parser<nlohmann::basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>,nlohmann::detail::iterator_input_adapter<__gnu_cxx::__normal_iterator<char_const*,std::__cxx11::string>>>
  ::parse((parser<nlohmann::basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>,nlohmann::detail::iterator_input_adapter<__gnu_cxx::__normal_iterator<char_const*,std::__cxx11::string>>>
           *)&local_290,true,(basic_json *)local_3f8);
  if (local_218 != &local_208) {
    operator_delete(local_218,CONCAT71(uStack_207,local_208) + 1);
  }
  if (local_230 != (void *)0x0) {
    operator_delete(local_230,local_220 - (long)local_230);
  }
  if (local_280 != (code *)0x0) {
    pbVar15 = (basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
               *)0x3;
    (*local_280)((parser<nlohmann::basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>,nlohmann::detail::iterator_input_adapter<__gnu_cxx::__normal_iterator<char_const*,std::__cxx11::string>>>
                  *)&local_290,
                 (parser<nlohmann::basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>,nlohmann::detail::iterator_input_adapter<__gnu_cxx::__normal_iterator<char_const*,std::__cxx11::string>>>
                  *)&local_290);
  }
  if (local_2f8 != (code *)0x0) {
    pbVar15 = (basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
               *)0x3;
    (*local_2f8)(&local_308);
  }
  if (local_328 != (code *)0x0) {
    pbVar15 = (basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
               *)0x3;
    (*local_328)(&local_338);
  }
  std::__cxx11::string::string<std::allocator<char>>((string *)&local_290,"op",(allocator *)pbVar15)
  ;
  pbVar5 = (basic_json *)
           nlohmann::
           basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
           ::at(local_3f8,(string *)&local_290);
  uStack_3c0 = 0;
  local_3b8 = (allocator)0x0;
  paVar16 = &local_3b8;
  local_3c8 = &local_3b8;
  nlohmann::detail::
  from_json<nlohmann::basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>>
            (pbVar5,(string_t *)&local_3c8);
  if (local_290 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)&local_280) {
    operator_delete(local_290,(ulong)(local_280 + 1));
  }
  std::__cxx11::string::string<std::allocator<char>>((string *)&local_290,"owner",paVar16);
  pbVar5 = (basic_json *)
           nlohmann::
           basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
           ::at(local_3f8,(string *)&local_290);
  local_3a0 = 0;
  local_398 = (allocator)0x0;
  paVar16 = &local_398;
  local_3a8 = &local_398;
  nlohmann::detail::
  from_json<nlohmann::basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>>
            (pbVar5,(string_t *)&local_3a8);
  if (local_290 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)&local_280) {
    operator_delete(local_290,(ulong)(local_280 + 1));
  }
  std::__cxx11::string::string<std::allocator<char>>((string *)&local_290,"source",paVar16);
  pbVar5 = (basic_json *)
           nlohmann::
           basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
           ::at(local_3f8,(string *)&local_290);
  local_3e8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)((ulong)local_3e8._4_4_ << 0x20);
  nlohmann::detail::
  from_json<nlohmann::basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>,int,0>
            (pbVar5,(int *)&local_3e8);
  iVar3 = (int)local_3e8;
  if (local_290 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)&local_280) {
    operator_delete(local_290,(ulong)(local_280 + 1));
  }
  if (((local_3a0 != 0 && iVar3 < 0) != (local_3a0 == 0)) ||
     ((int)(*(long *)(this + 0x408) - *(long *)(this + 0x400) >> 5) <= iVar3)) {
    piVar12 = (invalid_argument *)__cxa_allocate_exception(0x10);
    std::invalid_argument::invalid_argument(piVar12,"Invalid session owner or source");
                    /* WARNING: Subroutine does not return */
    __cxa_throw(piVar12,&std::invalid_argument::typeinfo,std::invalid_argument::~invalid_argument);
  }
  iVar2 = std::__cxx11::string::compare((char *)&local_3c8);
  if (iVar2 == 0) {
    std::__cxx11::string::string<std::allocator<char>>((string *)&local_290,"deadline_ns",paVar16);
    pbVar5 = (basic_json *)
             nlohmann::
             basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
             ::at(local_3f8,(string *)&local_290);
    local_3d8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    nlohmann::detail::
    get_arithmetic_value<nlohmann::basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>,long,0>
              (pbVar5,(long *)&local_3d8);
    p_Var7 = local_3d8;
    if (local_290 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)&local_280) {
      operator_delete(local_290,(ulong)(local_280 + 1));
    }
    lVar6 = std::chrono::_V2::system_clock::now();
    if (((long)p_Var7 <= lVar6) || (*(long *)(this + 0x3b0) != 0)) {
      prVar13 = (runtime_error *)__cxa_allocate_exception(0x10);
      std::runtime_error::runtime_error
                (prVar13,"Expired request or input source session already owned");
                    /* WARNING: Subroutine does not return */
      __cxa_throw(prVar13,&std::runtime_error::typeinfo,std::runtime_error::~runtime_error);
    }
  }
  else {
    iVar2 = std::__cxx11::string::compare((char *)&local_3c8);
    if (iVar2 != 0) {
      piVar12 = (invalid_argument *)__cxa_allocate_exception(0x10);
      std::invalid_argument::invalid_argument(piVar12,"Unknown session operation");
                    /* WARNING: Subroutine does not return */
      __cxa_throw(piVar12,&std::invalid_argument::typeinfo,std::invalid_argument::~invalid_argument)
      ;
    }
    __n = *(size_t *)(this + 0x3b0);
    if ((__n != local_3a0) ||
       ((__n != 0 && (iVar2 = memcmp(*(void **)(this + 0x3a8),local_3a8,__n), iVar2 != 0)))) {
      prVar13 = (runtime_error *)__cxa_allocate_exception(0x10);
      std::runtime_error::runtime_error(prVar13,"Session superseded; current selection preserved");
                    /* WARNING: Subroutine does not return */
      __cxa_throw(prVar13,&std::runtime_error::typeinfo,std::runtime_error::~runtime_error);
    }
  }
  iVar2 = std::__cxx11::string::compare((char *)&local_3c8);
  if ((iVar2 == 0) &&
     (this_00 = (IKRequest_<std::allocator<void>> *)(*(long *)(this + 0x488) + (long)iVar3 * 0x330),
     this_00[0x328] != (IKRequest_<std::allocator<void>>)0x0)) {
    this_00[0x328] = (IKRequest_<std::allocator<void>>)0x0;
    marvin_msgs::msg::IKRequest_<std::allocator<void>>::~IKRequest_(this_00);
  }
  p_Var7 = operator_new(0x18);
  *(undefined8 *)(p_Var7 + 8) = 0x100000001;
  *(undefined ***)p_Var7 = &PTR___Sp_counted_ptr_inplace_00192b08;
  *(long *)(p_Var7 + 0x10) = (long)iVar3;
  this_01 = operator_new(0x40);
  *(undefined8 *)(this_01 + 8) = 0x100000001;
  *(undefined ***)this_01 = &PTR___Sp_counted_ptr_inplace_00192b40;
  *(undefined8 *)(this_01 + 0x10) = 0;
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this_01 + 0x20) = this_01 + 0x30;
  *(undefined8 *)(this_01 + 0x28) = 0;
  this_01[0x30] = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>)0x0;
  this_01[0x18] = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>)0x0;
  std::__cxx11::string::_M_replace((ulong)(this_01 + 0x20),0,(char *)0x0,0x168530);
  uVar8 = rclcpp::ServiceBase::get_service_name();
  local_410 = 0;
  local_408 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_3e8 = p_Var7 + 0x10;
  local_3e0 = p_Var7;
  local_3d0 = this_01;
  if (__libc_single_threaded == '\0') {
    __aarch64_ldadd4_acq_rel(1,p_Var7 + 8);
    if (__libc_single_threaded == '\0') {
      local_3d8 = this_01 + 0x10;
      __aarch64_ldadd4_acq_rel(1,this_01 + 8);
      goto LAB_00163a8c;
    }
  }
  else {
    *(int *)(p_Var7 + 8) = *(int *)(p_Var7 + 8) + 1;
  }
  *(int *)(this_01 + 8) = *(int *)(this_01 + 8) + 1;
  local_3d8 = this_01 + 0x10;
LAB_00163a8c:
  handle_switch_request(this,uVar8,&local_410,&local_3e8,(basic_json *)&local_3d8);
  if (local_3d0 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_3d0);
  }
  if (local_3e0 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_3e0);
  }
  if (local_408 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_408);
  }
  iVar3 = std::__cxx11::string::compare((char *)&local_3c8);
  paVar16 = (allocator *)(ulong)(byte)this_01[0x18];
  if ((iVar3 == 0) && (this_01[0x18] != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>)0x0)) {
    std::__cxx11::string::_M_assign((string *)(this + 0x3a8));
    paVar16 = (allocator *)(ulong)(byte)this_01[0x18];
  }
  puVar9 = (undefined1 *)*param_3;
  *puVar9 = (char)paVar16;
  std::__cxx11::string::_M_assign((string *)(puVar9 + 8));
  local_368[0] = 0;
  local_360 = (string *)0x0;
  nlohmann::
  basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
  ::json_value::destroy((json_value *)&local_360,0);
  local_368[0] = 3;
  psVar10 = operator_new(0x20);
  std::__cxx11::string::string<std::allocator<char>>(psVar10,"epoch",paVar16);
  uStack_358 = 0;
  local_350 = 0;
  local_348 = (long *)0x0;
  local_360 = psVar10;
  nlohmann::
  basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
  ::json_value::destroy((json_value *)&local_348,0);
  local_350 = 3;
  plVar11 = operator_new(0x20);
  lVar6 = *(long *)(this + 0x380);
  lVar17 = *(long *)(this + 0x388);
  *plVar11 = (long)(plVar11 + 2);
  std::__cxx11::string::_M_construct<char*>(plVar11,lVar6,lVar6 + lVar17);
  paVar16 = (allocator *)0x2;
  uStack_340 = 0;
  local_348 = plVar11;
  nlohmann::
  basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
  ::basic_json(&local_2d8,local_368,2,1,2);
  local_338 = local_338 & 0xffffffffffffff00;
  local_330 = (string *)0x0;
  local_2c8 = (code *)0x0;
  nlohmann::
  basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
  ::json_value::destroy((json_value *)&local_330,0);
  local_338 = CONCAT71(local_338._1_7_,3);
  psVar10 = operator_new(0x20);
  std::__cxx11::string::string<std::allocator<char>>(psVar10,"revision",paVar16);
  local_318 = *(undefined8 *)(this + 0x3a0);
  paVar16 = (allocator *)0x2;
  local_328 = (code *)0x0;
  local_320 = CONCAT71(local_320._1_7_,6);
  uStack_310 = 0;
  local_330 = psVar10;
  nlohmann::
  basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
  ::basic_json(auStack_2c0,&local_338,2,1,2);
  local_308 = local_308 & 0xffffffffffffff00;
  local_300 = (string *)0x0;
  local_2b0 = 0;
  nlohmann::
  basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
  ::json_value::destroy((json_value *)&local_300,0);
  local_308 = CONCAT71(local_308._1_7_,3);
  psVar10 = operator_new(0x20);
  std::__cxx11::string::string<std::allocator<char>>(psVar10,"source",paVar16);
  local_2e8 = *(undefined8 *)(this + 0x480);
  local_2f8 = (code *)0x0;
  local_2f0 = CONCAT71(local_2f0._1_7_,6);
  uStack_2e0 = 0;
  local_300 = psVar10;
  nlohmann::
  basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
  ::basic_json(auStack_2a8,&local_308,2,1,2);
  local_298 = 0;
  nlohmann::
  basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
  ::basic_json((basic_json *)&local_3d8,&local_2d8,3,1,2);
  local_378 = 0;
  uStack_380 = 0;
  local_388 = &local_378;
  this_02 = operator_new(0x20);
  *(undefined8 *)(this_02 + 8) = 0x100000001;
  cVar14 = __libc_single_threaded;
  *(undefined ***)this_02 = &PTR___Sp_counted_ptr_inplace_00192c90;
  *(undefined ***)(this_02 + 0x10) = &PTR_write_character_00192a00;
  *(string **)(this_02 + 0x18) = (string *)&local_388;
  if (cVar14 == '\0') {
    __aarch64_ldadd4_acq_rel(1,this_02 + 8);
  }
  else {
    *(undefined4 *)(this_02 + 8) = 2;
  }
  uStack_278 = 0;
  local_280 = (code *)0x0;
  local_268 = 0;
  local_270 = 0;
  uStack_258 = 0;
  local_260 = 0;
  local_248 = 0;
  local_250 = 0;
  local_290 = this_02 + 0x10;
  local_288 = this_02;
  plStack_240 = localeconv();
  cVar14 = '\0';
  if (plStack_240->thousands_sep != (char *)0x0) {
    cVar14 = *plStack_240->thousands_sep;
  }
  cVar18 = '\0';
  if (plStack_240->decimal_point != (char *)0x0) {
    cVar18 = *plStack_240->decimal_point;
  }
  local_238._0_2_ = CONCAT11(cVar18,cVar14);
  memset((void *)((long)&local_238 + 2),0,0x200);
  local_36 = 0x20;
  local_30[0] = local_20;
  std::__cxx11::string::_M_construct((ulong)local_30,'\0');
  local_10 = 0;
  std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(this_02);
  nlohmann::detail::
  serializer<nlohmann::basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>>
  ::dump((serializer<nlohmann::basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>>
          *)&local_290,(basic_json *)&local_3d8,false,false,0,0);
  if (local_30[0] != local_20) {
    operator_delete(local_30[0],local_20[0] + 1);
  }
  if (local_288 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_288);
  }
  std::__cxx11::string::operator=((string *)(*param_3 + 0x28),(string *)&local_388);
  if (local_388 != &local_378) {
    operator_delete(local_388,CONCAT71(uStack_377,local_378) + 1);
  }
  lVar6 = 3;
  nlohmann::
  basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
  ::json_value::destroy((json_value *)&local_3d0,(ulong)local_3d8 & 0xff);
  ppVar19 = (parser<nlohmann::basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>,nlohmann::detail::iterator_input_adapter<__gnu_cxx::__normal_iterator<char_const*,std::__cxx11::string>>>
             *)&local_290;
  do {
    nlohmann::
    basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
    ::json_value::destroy((json_value *)(ppVar19 + -0x10),ppVar19[-0x18]);
    lVar6 = lVar6 + -1;
    ppVar19 = ppVar19 + -0x18;
  } while (lVar6 != 0);
  nlohmann::
  basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
  ::json_value::destroy((json_value *)&local_2e8,local_2f0 & 0xff);
  nlohmann::
  basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
  ::json_value::destroy((json_value *)&local_300,local_308 & 0xff);
  nlohmann::
  basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
  ::json_value::destroy((json_value *)&local_318,local_320 & 0xff);
  nlohmann::
  basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
  ::json_value::destroy((json_value *)&local_330,local_338 & 0xff);
  nlohmann::
  basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
  ::json_value::destroy((json_value *)&local_348,local_350);
  nlohmann::
  basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
  ::json_value::destroy((json_value *)&local_360,local_368[0]);
  std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(this_01);
  std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var7);
  if (local_3a8 != &local_398) {
    operator_delete(local_3a8,CONCAT71(uStack_397,local_398) + 1);
  }
  if (local_3c8 != &local_3b8) {
    operator_delete(local_3c8,CONCAT71(uStack_3b7,local_3b8) + 1);
  }
  nlohmann::
  basic_json<std::map,std::vector,std::__cxx11::string,bool,long,unsigned_long,double,std::allocator,nlohmann::adl_serializer,std::vector<unsigned_char,std::allocator<unsigned_char>>>
  ::json_value::destroy((json_value *)&local_3f0,local_3f8[0]);
  if (local_8 - ___stack_chk_guard == 0) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
}

