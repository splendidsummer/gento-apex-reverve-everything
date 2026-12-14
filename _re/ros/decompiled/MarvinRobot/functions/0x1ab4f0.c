// rea decompile_all
// name: MarvinRobot::parse_ip
// address: 0x1ab4f0
// body: available
// range: 0x1ab4f0-0x1ab9af inclusive
// range: 0x1ab9c0-0x1aba07 inclusive
// non_contiguous: true
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Ghidra Listing reports a terminal call at 0x1ab970 to 0x120ec0 <EXTERNAL>::__stack_chk_fail (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Ghidra Listing reports a terminal call at 0x1ab9f4 to 0x121dd0 <EXTERNAL>::_Unwind_Resume (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an analyzable body return null; other decompiler failures remain explicit.
// pseudocode: provider-specific; not original source


/* WARNING: Type propagation algorithm not settling */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* MarvinRobot::parse_ip(std::__cxx11::string const&) */

undefined8 * MarvinRobot::parse_ip(string *param_1)

{
  code *pcVar1;
  undefined1 *__src;
  char *pcVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  undefined8 uVar5;
  code *pcVar6;
  int iVar7;
  istream *piVar8;
  int *piVar9;
  long lVar10;
  undefined8 *in_x1;
  long lVar11;
  long lVar12;
  undefined8 *in_x8;
  void *pvVar13;
  ulong uVar14;
  code *pcVar15;
  undefined1 auVar16 [16];
  char *local_1e8;
  char *local_1d8;
  void *local_1d0;
  int *piStack_1c8;
  int *local_1c0;
  char *local_1b0;
  long local_1a8;
  char local_1a0;
  undefined7 uStack_19f;
  code *local_190;
  undefined8 local_188;
  code *local_180;
  code *local_178;
  undefined8 local_170;
  undefined8 uStack_168;
  undefined8 uStack_160;
  undefined8 uStack_158;
  undefined8 local_150;
  undefined8 uStack_148;
  locale alStack_140 [8];
  undefined4 local_138;
  char **local_130;
  char *local_128;
  char *local_120 [2];
  code *local_110 [27];
  undefined8 local_38;
  undefined2 local_30;
  undefined8 local_28;
  undefined8 uStack_20;
  undefined8 local_18;
  undefined8 uStack_10;
  long local_8;
  
  local_8 = ___stack_chk_guard;
  piStack_1c8 = (int *)0x0;
  local_1d0 = (void *)0x0;
  local_1c0 = (int *)0x0;
  std::ios_base::ios_base((ios_base *)local_110);
  uVar3 = _get_number_of_ready_events;
  pcVar15 = _get_c_vector_string;
  local_30 = 0;
  uStack_20 = 0;
  local_28 = 0;
  uStack_10 = 0;
  local_18 = 0;
  local_110[0] = (code *)&g_rcutils_logging_initialized;
  local_38 = 0;
  local_190 = pcVar15;
  *(undefined8 *)((istream *)&local_190 + *(long *)(_get_c_vector_string + -0x18)) =
       _get_number_of_ready_events;
  local_188 = 0;
  std::ios::init((streambuf *)((istream *)&local_190 + *(long *)(_get_c_vector_string + -0x18)));
  uVar4 = _rcl_subscription_event_init;
  pcVar1 = ___throw_bad_alloc;
  lVar12 = *(long *)(___throw_bad_alloc + -0x18);
  local_180 = pcVar1;
  *(undefined8 *)((long)&local_180 + lVar12) = _rcl_subscription_event_init;
  std::ios::init((streambuf *)((long)&local_180 + lVar12));
  uVar5 = ___throw_bad_function_call;
  lVar12 = _ros_trace_rclcpp_timer_callback_added;
  *(undefined8 *)((istream *)&local_190 + *(long *)(_ros_trace_rclcpp_timer_callback_added + -0x18))
       = ___throw_bad_function_call;
  local_110[0] = rclcpp::QoS::avoid_ros_namespace_conventions;
  local_180 = rclcpp::Parameter::as_integer_array;
  uStack_168 = 0;
  local_170 = 0;
  uStack_158 = 0;
  uStack_160 = 0;
  local_178 = rclcpp::QoS::history;
  uStack_148 = 0;
  local_150 = 0;
  local_190 = rcutils_get_error_state;
  std::locale::locale(alStack_140);
  local_138 = 0;
  __src = (undefined1 *)*in_x1;
  pcVar2 = (char *)in_x1[1];
  local_178 = rclcpp::Waitable::get_number_of_ready_subscriptions;
  local_130 = local_120;
  if (__src + (long)pcVar2 != (undefined1 *)0x0 && __src == (undefined1 *)0x0) {
    local_178 = rclcpp::Waitable::get_number_of_ready_subscriptions;
    auVar16 = std::__throw_logic_error("basic_string::_M_construct null not valid");
    if (auVar16._8_8_ != 1) {
      if (local_1b0 != local_1e8) {
        operator_delete(local_1b0,CONCAT71(uStack_19f,local_1a0) + 1);
      }
      std::__cxx11::stringstream::~stringstream((stringstream *)&local_190);
      if (local_1d0 != (void *)0x0) {
        operator_delete(local_1d0,(long)local_1c0 - (long)local_1d0);
      }
                    /* WARNING: Subroutine does not return */
      _Unwind_Resume(auVar16._0_8_);
    }
    __cxa_begin_catch();
    *in_x8 = 0;
    in_x8[1] = 0;
    in_x8[2] = 0;
    __cxa_end_catch();
    uVar14 = (long)local_1c0 - (long)local_1d0;
    pvVar13 = local_1d0;
LAB_001ab808:
    if (local_1b0 != local_1e8) {
      operator_delete(local_1b0,CONCAT71(uStack_19f,local_1a0) + 1);
    }
    local_190 = rcutils_get_error_state;
    local_110[0] = rclcpp::QoS::avoid_ros_namespace_conventions;
    local_180 = rclcpp::Parameter::as_integer_array;
    local_178 = rclcpp::Waitable::get_number_of_ready_subscriptions;
    if (local_130 != local_120) {
      operator_delete(local_130,(ulong)(local_120[0] + 1));
    }
    local_178 = rclcpp::QoS::history;
    std::locale::~locale(alStack_140);
    lVar10 = *(long *)(pcVar1 + -0x18);
    *(undefined8 *)((istream *)&local_190 + *(long *)(lVar12 + -0x18)) = uVar5;
    lVar12 = *(long *)(pcVar15 + -0x18);
    *(undefined8 *)((long)&local_180 + lVar10) = uVar4;
    local_190 = pcVar15;
    local_180 = pcVar1;
    *(undefined8 *)((istream *)&local_190 + lVar12) = uVar3;
    local_188 = 0;
    local_110[0] = (code *)&g_rcutils_logging_initialized;
    std::ios_base::~ios_base((ios_base *)local_110);
    if (pvVar13 != (void *)0x0) {
      operator_delete(pvVar13,uVar14);
    }
    auVar16._8_8_ = 0;
    auVar16._0_8_ = &__stack_chk_guard;
    if (local_8 == ___stack_chk_guard) {
      return in_x8;
    }
LAB_001ab970:
                    /* WARNING: Subroutine does not return */
    __stack_chk_fail(auVar16._0_8_,auVar16._8_8_);
  }
  local_1d8 = pcVar2;
  if (pcVar2 < (char *)0x10) {
    if (pcVar2 == (char *)0x1) {
      local_120[0] = (char *)CONCAT71(local_120[0]._1_7_,*__src);
      local_178 = rclcpp::Waitable::get_number_of_ready_subscriptions;
      goto LAB_001ab67c;
    }
    pcVar6 = rclcpp::Waitable::get_number_of_ready_subscriptions;
    if (pcVar2 == (char *)0x0) goto LAB_001ab67c;
  }
  else {
    local_178 = rclcpp::Waitable::get_number_of_ready_subscriptions;
    local_130 = (char **)std::__cxx11::string::_M_create((ulong *)&local_130,(ulong)&local_1d8);
    local_120[0] = local_1d8;
    pcVar6 = local_178;
  }
  local_178 = pcVar6;
  memcpy(local_130,__src,(size_t)pcVar2);
LAB_001ab67c:
  *(char *)((long)local_130 + (long)local_1d8) = '\0';
  local_138 = 0x18;
  local_128 = local_1d8;
  std::__cxx11::stringbuf::_M_sync((char *)&local_178,(ulong)local_130,0);
  std::ios::init((streambuf *)local_110);
  local_1e8 = &local_1a0;
  local_1a8 = 0;
  local_1a0 = '\0';
  local_1b0 = local_1e8;
LAB_001ab6d0:
  piVar8 = std::getline<char,std::char_traits<char>,std::allocator<char>>
                     ((istream *)&local_190,(string *)&local_1b0,'.');
  if ((*(uint *)(piVar8 + *(long *)(*(long *)piVar8 + -0x18) + 0x20) & 5) == 0) {
    do {
      pcVar2 = local_1b0;
      piVar9 = __errno_location();
      iVar7 = *piVar9;
      *piVar9 = 0;
      lVar10 = strtol(pcVar2,&local_1d8,10);
      if (pcVar2 == local_1d8) {
LAB_001ab964:
        auVar16 = std::__throw_invalid_argument("stoi");
        goto LAB_001ab970;
      }
      if ((*piVar9 == 0x22) || (0xffffffff < lVar10 + 0x80000000U)) {
        std::__throw_out_of_range("stoi");
        goto LAB_001ab964;
      }
      lVar11 = (long)local_1d8 - (long)pcVar2;
      if (*piVar9 == 0) {
        *piVar9 = iVar7;
      }
      iVar7 = (int)lVar10;
      local_1d8 = (char *)CONCAT44(local_1d8._4_4_,iVar7);
      if ((lVar10 < 0 || local_1a8 != lVar11) || 0xff < iVar7) {
        uVar14 = (long)local_1c0 - (long)local_1d0;
        *in_x8 = 0;
        in_x8[1] = 0;
        in_x8[2] = 0;
        pvVar13 = local_1d0;
        goto LAB_001ab808;
      }
      if (local_1c0 == piStack_1c8) goto LAB_001ab7dc;
      *piStack_1c8 = iVar7;
      piStack_1c8 = piStack_1c8 + 1;
      piVar8 = std::getline<char,std::char_traits<char>,std::allocator<char>>
                         ((istream *)&local_190,(string *)&local_1b0,'.');
      if ((*(uint *)(piVar8 + *(long *)(*(long *)piVar8 + -0x18) + 0x20) & 5) != 0) break;
    } while( true );
  }
  uVar14 = 0;
  in_x8[2] = local_1c0;
  in_x8[1] = piStack_1c8;
  *in_x8 = local_1d0;
  pvVar13 = (void *)0x0;
  goto LAB_001ab808;
LAB_001ab7dc:
  std::vector<int,std::allocator<int>>::_M_realloc_insert<int_const&>
            ((vector<int,std::allocator<int>> *)&local_1d0,local_1c0,&local_1d8);
  goto LAB_001ab6d0;
}

