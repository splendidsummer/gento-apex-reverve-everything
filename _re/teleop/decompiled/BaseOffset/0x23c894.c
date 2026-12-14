// marvin_qp_controller::resolve_pinocchio_mjcf_model_file

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* marvin_qp_controller::resolve_pinocchio_mjcf_model_file(std::__cxx11::string const&) */

void __thiscall
marvin_qp_controller::resolve_pinocchio_mjcf_model_file(marvin_qp_controller *this,string *param_1)

{
  ifstream *piVar1;
  ulong uVar2;
  long lVar3;
  char cVar4;
  long lVar5;
  ulong uVar6;
  long *plVar7;
  ulong uVar8;
  undefined8 uVar9;
  allocator *paVar10;
  long *in_x8;
  long *local_348;
  ulong local_340;
  long local_338 [2];
  long *local_328 [2];
  long local_318 [2];
  long *local_308;
  long lStack_300;
  long local_2f8 [2];
  long *local_2e8 [2];
  long local_2d8 [2];
  _Impl *local_2c8;
  undefined1 *local_2c0 [2];
  undefined1 auStack_2b0 [16];
  _List a_Stack_2a0 [8];
  long local_298;
  long lStack_290;
  _List a_Stack_278 [8];
  undefined1 *local_270 [2];
  undefined1 auStack_260 [16];
  _List a_Stack_250 [8];
  path local_248 [40];
  code *local_220;
  undefined8 local_218;
  code *local_210 [2];
  uint auStack_200 [10];
  undefined1 auStack_1d8 [56];
  __basic_file<char> a_Stack_1a0 [104];
  undefined8 auStack_138 [4];
  code *local_118 [4];
  uint local_f8;
  undefined8 local_40;
  undefined2 local_38;
  undefined8 local_30;
  undefined8 uStack_28;
  undefined8 uStack_20;
  undefined8 uStack_18;
  long local_8;
  
  local_8 = ___stack_chk_guard;
  std::ios_base::ios_base((ios_base *)local_118);
  uVar9 = ___memcpy_chk;
  lVar3 = ___dynamic_cast;
  local_38 = 0;
  uStack_28 = 0;
  local_30 = 0;
  uStack_18 = 0;
  uStack_20 = 0;
  local_118[0] = (code *)&std::locale::facet::typeinfo;
  local_40 = 0;
  local_220 = (code *)lVar3;
  *(undefined8 *)((ifstream *)&local_220 + *(long *)(___dynamic_cast + -0x18)) = ___memcpy_chk;
  local_218 = 0;
  std::ios::init((streambuf *)((ifstream *)&local_220 + *(long *)(___dynamic_cast + -0x18)));
  local_220 = rclcpp::UnsupportedEventTypeException::UnsupportedEventTypeException;
  local_118[0] = rcl_publisher_is_valid_except_context;
  std::filebuf::filebuf((filebuf *)local_210);
  std::ios::init((streambuf *)local_118);
  lVar5 = std::filebuf::open((filebuf *)local_210,*(undefined8 *)this,8);
  piVar1 = (ifstream *)&local_220 + *(long *)(local_220 + -0x18);
  if (lVar5 == 0) {
                    /* catch() { ... } // from try @ 0023cd1c with catch @ 0023cd24 */
    std::ios::clear(piVar1,*(uint *)((long)auStack_200 + *(long *)(local_220 + -0x18)) | 4);
  }
  else {
    std::ios::clear(piVar1,0);
  }
  if ((local_f8 & 5) != 0) {
    *in_x8 = (long)(in_x8 + 2);
    std::__cxx11::string::_M_construct<char*>();
    goto LAB_0023c9b4;
  }
  paVar10 = (allocator *)0xffffffff;
  local_348 = local_338;
  std::__cxx11::string::_M_construct<std::istreambuf_iterator<char,std::char_traits<char>>>
            (&local_348,*(undefined8 *)((long)auStack_138 + *(long *)(local_220 + -0x18)),0xffffffff
             ,0);
  std::__cxx11::string::string<std::allocator<char>>((string *)local_328,"<include",paVar10);
  uVar6 = std::__cxx11::string::find((char *)&local_348,(ulong)local_328[0],0);
                    /* try { // try from 0023cad8 to 0033cadb has its CatchHandler @ 0023cae0 */
                    /* catch() { ... } // from try @ 0023cad8 with catch @ 0023cae0 */
  if (((uVar6 == 0xffffffffffffffff) ||
      (uVar6 = std::__cxx11::string::find((char *)&local_348,0x2cbad0,uVar6),
      uVar6 == 0xffffffffffffffff)) ||
     (plVar7 = (long *)std::__cxx11::string::find_first_of((char *)&local_348,0x2cbad8,uVar6),
     plVar7 == (long *)0xffffffffffffffff)) {
LAB_0023ccc8:
    *in_x8 = (long)(in_x8 + 2);
    std::__cxx11::string::_M_construct<char*>();
  }
  else {
    uVar6 = (long)plVar7 + 1;
    lVar5 = std::__cxx11::string::find
                      ((char)&local_348,(ulong)*(byte *)((long)local_348 + (long)plVar7));
    if (lVar5 == -1) goto LAB_0023ccc8;
    uVar8 = (lVar5 - (long)plVar7) - 1;
                    /* catch() { ... } // from try @ 0023ca58 with catch @ 0023cb34 */
    if (local_340 < uVar6) {
      uVar9 = std::__throw_out_of_range_fmt
                        ("%s: __pos (which is %zu) > this->size() (which is %zu)",
                         "basic_string::substr");
      if (local_308 != plVar7) {
                    /* catch() { ... } // from try @ 0023cc9c with catch @ 0023cd78 */
        operator_delete(local_308,local_2f8[0] + 1);
      }
      if (local_328[0] != local_318) {
                    /* catch() { ... } // from try @ 0023cc88 with catch @ 0023cd9c */
        operator_delete(local_328[0],local_318[0] + 1);
      }
      if (local_348 != local_338) {
        operator_delete(local_348,local_338[0] + 1);
      }
                    /* catch() { ... } // from try @ 0023cc70 with catch @ 0023cdbc */
      std::ifstream::~ifstream((ifstream *)&local_220);
                    /* WARNING: Subroutine does not return */
      _Unwind_Resume(uVar9);
    }
    uVar2 = local_340 - uVar6;
    if (uVar8 < local_340 - uVar6) {
      uVar2 = uVar8;
    }
                    /* catch() { ... } // from try @ 0023ca44 with catch @ 0023cb58 */
    local_308 = local_2f8;
    std::__cxx11::string::_M_construct<char_const*>
              (&local_308,(long)local_348 + uVar6,(long)local_348 + uVar6 + uVar2);
                    /* catch() { ... } // from try @ 0023ca2c with catch @ 0023cb78 */
    local_2e8[0] = local_2d8;
    std::__cxx11::string::_M_construct<char_const*>
              ((path *)local_2e8,local_308,(long)local_308 + lStack_300);
    std::filesystem::__cxx11::path::_List::_List((_List *)&local_2c8);
                    /* catch() { ... } // from try @ 0023ca14 with catch @ 0023cb98 */
    std::filesystem::__cxx11::path::_M_split_cmpts();
    cVar4 = std::filesystem::__cxx11::path::has_root_directory();
    if (cVar4 == '\0') {
      local_2c0[0] = auStack_2b0;
                    /* try { // try from 0023cbb8 to 0033cbbb has its CatchHandler @ 0023c9b4 */
      std::__cxx11::string::_M_construct<char_const*>
                ((path *)local_2c0,*(long *)this,*(long *)this + *(long *)(this + 8));
      std::filesystem::__cxx11::path::_List::_List(a_Stack_2a0);
      std::filesystem::__cxx11::path::_M_split_cmpts();
      std::filesystem::__cxx11::path::parent_path();
                    /* catch() { ... } // from try @ 0023cc48 with catch @ 0023cbf8
                       catch() { ... } // from try @ 0023cdfc with catch @ 0023cbf8 */
      local_270[0] = auStack_260;
      std::__cxx11::string::_M_construct<char*>((path *)local_270,local_298,local_298 + lStack_290);
      std::filesystem::__cxx11::path::_List::_List(a_Stack_250,a_Stack_278);
      std::filesystem::__cxx11::path::operator/=((path *)local_270,(path *)local_2e8);
      std::filesystem::__cxx11::path::lexically_normal();
                    /* try { // try from 0023cc48 to 0033cc4b has its CatchHandler @ 0023cbf8 */
      *in_x8 = (long)(in_x8 + 2);
                    /* try { // try from 0023cc58 to 0033cc5b has its CatchHandler @ 0023cddc */
      std::__cxx11::string::_M_construct<char_const*>();
      std::filesystem::__cxx11::path::~path(local_248);
      std::filesystem::__cxx11::path::~path((path *)local_270);
                    /* try { // try from 0023cc70 to 0033cc73 has its CatchHandler @ 0023cdbc */
      std::filesystem::__cxx11::path::~path((path *)&local_298);
      std::filesystem::__cxx11::path::~path((path *)local_2c0);
    }
    else {
      *in_x8 = (long)(in_x8 + 2);
      std::__cxx11::string::_M_construct<char_const*>();
    }
    if (local_2c8 != (_Impl *)0x0) {
                    /* try { // try from 0023cc88 to 0033cc8b has its CatchHandler @ 0023cd9c */
      std::filesystem::__cxx11::path::_List::_Impl_deleter::operator()
                ((_Impl_deleter *)&local_2c8,local_2c8);
    }
    if (local_2e8[0] != local_2d8) {
                    /* try { // try from 0023cc9c to 0033cc9f has its CatchHandler @ 0023cd78 */
      operator_delete(local_2e8[0],local_2d8[0] + 1);
    }
    if (local_308 != local_2f8) {
      operator_delete(local_308,local_2f8[0] + 1);
    }
  }
  if (local_328[0] != local_318) {
    operator_delete(local_328[0],local_318[0] + 1);
  }
  if (local_348 != local_338) {
    operator_delete(local_348,local_338[0] + 1);
                    /* try { // try from 0023cd1c to 0033cd1f has its CatchHandler @ 0023cd24 */
  }
LAB_0023c9b4:
                    /* catch() { ... } // from try @ 0023ca04 with catch @ 0023c9b4
                       catch() { ... } // from try @ 0023cbb8 with catch @ 0023c9b4 */
  local_220 = rclcpp::UnsupportedEventTypeException::UnsupportedEventTypeException;
  local_118[0] = rcl_publisher_is_valid_except_context;
  local_210[0] = rclcpp::qos_policy_kind_to_cstr;
  std::filebuf::close();
  std::__basic_file<char>::~__basic_file(a_Stack_1a0);
  local_210[0] = std::filesystem::__cxx11::path::_M_split_cmpts;
  std::locale::~locale(auStack_1d8);
                    /* try { // try from 0023ca04 to 0033ca07 has its CatchHandler @ 0023c9b4 */
  local_220 = (code *)lVar3;
  *(undefined8 *)((ifstream *)&local_220 + *(long *)(lVar3 + -0x18)) = uVar9;
                    /* try { // try from 0023ca14 to 0033ca17 has its CatchHandler @ 0023cb98 */
  local_118[0] = (code *)&std::locale::facet::typeinfo;
  local_218 = 0;
  std::ios_base::~ios_base((ios_base *)local_118);
                    /* try { // try from 0023ca2c to 0033ca2f has its CatchHandler @ 0023cb78 */
  if (local_8 - ___stack_chk_guard == 0) {
                    /* try { // try from 0023ca44 to 0033ca47 has its CatchHandler @ 0023cb58 */
                    /* try { // try from 0023ca58 to 0033ca5b has its CatchHandler @ 0023cb34 */
    return;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
}

