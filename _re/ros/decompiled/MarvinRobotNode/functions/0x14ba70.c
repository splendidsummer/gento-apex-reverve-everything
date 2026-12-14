// rea decompile_all
// name: MarvinRobotNode::format_version[abi:cxx11]
// address: 0x14ba70
// body: available
// range: 0x14ba70-0x14bf27 inclusive
// non_contiguous: false
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Ghidra Listing reports a terminal call at 0x14bf24 to 0x120ec0 <EXTERNAL>::__stack_chk_fail (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an analyzable body return null; other decompiler failures remain explicit.
// pseudocode: provider-specific; not original source


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* MarvinRobotNode::format_version[abi:cxx11](int) */

void __thiscall MarvinRobotNode::format_version_abi_cxx11_(MarvinRobotNode *this,int param_1)

{
  undefined8 uVar1;
  uint uVar2;
  ostream *poVar3;
  ulong uVar4;
  long *plVar5;
  char cVar6;
  uint uVar7;
  long lVar8;
  code *pcVar9;
  string *in_x8;
  code cVar10;
  uint uVar11;
  uint uVar12;
  uint uVar13;
  uint local_188;
  code *local_180;
  code *local_178;
  long local_170 [6];
  locale alStack_140 [8];
  undefined4 local_138;
  undefined1 *local_130;
  undefined8 local_128;
  undefined1 local_120;
  undefined7 uStack_11f;
  code *local_110 [27];
  undefined8 local_38;
  undefined2 local_30;
  undefined8 local_28;
  undefined8 uStack_20;
  undefined8 local_18;
  undefined8 uStack_10;
  long local_8;
  
  local_8 = ___stack_chk_guard;
  uVar7 = (uint)this;
  if (-1 < (int)uVar7) {
    local_188 = (uint)(((ulong)this & 0xffffffff) >> 8) & 0xff;
    std::ios_base::ios_base((ios_base *)local_110);
    uVar1 = _get_subscription_count;
    pcVar9 = _FX_L1_Fbk_CurrentState;
    local_30 = 0;
    uStack_20 = 0;
    local_28 = 0;
    uStack_10 = 0;
    local_18 = 0;
    local_110[0] = (code *)&g_rcutils_logging_initialized;
    lVar8 = *(long *)(_FX_L1_Fbk_CurrentState + -0x18);
    local_38 = 0;
    local_180 = pcVar9;
    *(undefined8 *)((ostream *)&local_180 + lVar8) = _get_subscription_count;
    std::ios::init((streambuf *)((ostream *)&local_180 + lVar8));
    local_178 = rclcpp::QoS::history;
    local_170[1] = 0;
    local_170[0] = 0;
    local_170[3] = 0;
    local_170[2] = 0;
    local_180 = rclcpp::ParameterValue::ParameterValue;
    local_110[0] = rclcpp::spin;
    local_170[5] = 0;
    local_170[4] = 0;
    std::locale::locale(alStack_140);
    local_138 = 0x10;
    local_128 = 0;
    local_178 = rclcpp::Waitable::get_number_of_ready_subscriptions;
    local_120 = 0;
    local_130 = &local_120;
    std::ios::init((streambuf *)local_110);
    poVar3 = (ostream *)
             std::ostream::operator<<
                       ((ostream *)&local_180,(uint)(((ulong)this & 0xffffffff) >> 0x10) & 0xff);
    std::__ostream_insert<char,std::char_traits<char>>(poVar3,".",1);
    poVar3 = (ostream *)std::ostream::operator<<(poVar3,local_188);
    std::__ostream_insert<char,std::char_traits<char>>(poVar3,".",1);
    std::ostream::operator<<(poVar3,uVar7 & 0xff);
    *(string **)in_x8 = in_x8 + 0x10;
    *(undefined8 *)(in_x8 + 8) = 0;
    in_x8[0x10] = (string)0x0;
    if (local_170[4] == 0) {
      std::__cxx11::string::_M_assign(in_x8);
    }
    else {
      std::__cxx11::string::_M_replace((ulong)in_x8,0,(char *)0x0,local_170[3]);
    }
    local_180 = rclcpp::ParameterValue::ParameterValue;
    local_110[0] = rclcpp::spin;
    local_178 = rclcpp::Waitable::get_number_of_ready_subscriptions;
    if (local_130 != &local_120) {
      operator_delete(local_130,CONCAT71(uStack_11f,local_120) + 1);
    }
    local_178 = rclcpp::QoS::history;
    std::locale::~locale(alStack_140);
    local_180 = pcVar9;
    *(undefined8 *)((ostream *)&local_180 + *(long *)(pcVar9 + -0x18)) = uVar1;
    local_110[0] = (code *)&g_rcutils_logging_initialized;
    std::ios_base::~ios_base((ios_base *)local_110);
    goto LAB_0014bc98;
  }
  uVar7 = -uVar7;
  if (uVar7 < 10) {
    local_180 = (code *)local_170;
    std::__cxx11::string::_M_construct((ulong)&local_180,'\x02');
    pcVar9 = local_180 + 1;
LAB_0014bdd4:
    cVar10 = (code)((char)uVar7 + '0');
  }
  else {
    if (uVar7 < 100) {
      cVar6 = '\x03';
      uVar13 = 1;
LAB_0014be60:
      local_180 = (code *)local_170;
      std::__cxx11::string::_M_construct((ulong)&local_180,cVar6);
      pcVar9 = local_180 + 1;
      if (99 < uVar7) goto LAB_0014bd90;
    }
    else {
      if (uVar7 < 1000) {
        uVar13 = 2;
        cVar6 = '\x04';
      }
      else if (uVar7 < 10000) {
        uVar13 = 3;
        cVar6 = '\x05';
      }
      else {
        uVar4 = (ulong)uVar7;
        uVar13 = 1;
        do {
          uVar12 = uVar13;
          uVar13 = uVar12 + 4;
          uVar2 = (uint)(uVar4 / 10000);
          cVar6 = (char)uVar12;
          if (uVar4 < 100000) {
            uVar13 = uVar12 + 3;
            cVar6 = cVar6 + '\x05';
            goto LAB_0014bd58;
          }
          if (uVar2 < 100) {
            cVar6 = cVar6 + '\x06';
            goto LAB_0014be60;
          }
          if (uVar2 < 1000) {
            cVar6 = cVar6 + '\a';
            uVar13 = uVar12 + 5;
            goto LAB_0014bd58;
          }
          uVar4 = uVar4 / 10000;
        } while (9999 < uVar2);
        cVar6 = cVar6 + '\b';
        uVar13 = uVar12 + 6;
      }
LAB_0014bd58:
      local_180 = (code *)local_170;
      std::__cxx11::string::_M_construct((ulong)&local_180,cVar6);
      pcVar9 = local_180 + 1;
LAB_0014bd90:
      do {
        uVar11 = uVar7;
        uVar12 = uVar13 - 1;
        uVar7 = uVar11 / 100;
        uVar2 = (uVar11 % 100) * 2;
        cVar10 = (code)"00010203040506070809101112131415161718192021222324252627282930313233343536373839404142434445464748495051525354555657585960616263646566676869707172737475767778798081828384858687888990919293949596979899"
                       [uVar2];
        pcVar9[uVar13] =
             (code)"00010203040506070809101112131415161718192021222324252627282930313233343536373839404142434445464748495051525354555657585960616263646566676869707172737475767778798081828384858687888990919293949596979899"
                   [uVar2 + 1];
        uVar13 = uVar13 - 2;
        pcVar9[uVar12] = cVar10;
      } while (9999 < uVar11);
      if (uVar11 < 1000) goto LAB_0014bdd4;
    }
    cVar10 = (code)"00010203040506070809101112131415161718192021222324252627282930313233343536373839404142434445464748495051525354555657585960616263646566676869707172737475767778798081828384858687888990919293949596979899"
                   [uVar7 * 2];
    pcVar9[1] = (code)"00010203040506070809101112131415161718192021222324252627282930313233343536373839404142434445464748495051525354555657585960616263646566676869707172737475767778798081828384858687888990919293949596979899"
                      [uVar7 * 2 + 1];
  }
  *pcVar9 = cVar10;
  plVar5 = (long *)std::__cxx11::string::_M_replace((ulong)&local_180,0,(char *)0x0,0x1af5b0);
  *(string **)in_x8 = in_x8 + 0x10;
  if ((long *)*plVar5 == plVar5 + 2) {
    lVar8 = plVar5[3];
    *(long *)(in_x8 + 0x10) = plVar5[2];
    *(long *)(in_x8 + 0x18) = lVar8;
  }
  else {
    lVar8 = plVar5[2];
    *(long *)in_x8 = *plVar5;
    *(long *)(in_x8 + 0x10) = lVar8;
  }
  *(long *)(in_x8 + 8) = plVar5[1];
  *plVar5 = (long)(plVar5 + 2);
  plVar5[1] = 0;
  *(undefined1 *)(plVar5 + 2) = 0;
  if (local_180 != (code *)local_170) {
    operator_delete(local_180,local_170[0] + 1);
  }
LAB_0014bc98:
  if (local_8 - ___stack_chk_guard == 0) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
}

