// rea decompile_all
// name: MarvinRobotNode::MarvinRobotNode
// address: 0x1984e0
// body: available
// range: 0x1984e0-0x19c96f inclusive
// range: 0x19d0bc-0x19d0eb inclusive
// range: 0x19d108-0x19d137 inclusive
// range: 0x19d600-0x19d63f inclusive
// range: 0x19d904-0x19d933 inclusive
// range: 0x19da10-0x19da3f inclusive
// range: 0x19da50-0x19daaf inclusive
// non_contiguous: true
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Ghidra Listing reports a terminal call at 0x19becc to 0x121d40 <EXTERNAL>::__cxa_throw (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Ghidra Listing reports a terminal call at 0x19c0d8 to 0x121d40 <EXTERNAL>::__cxa_throw (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Ghidra Listing reports a terminal call at 0x19c1e8 to 0x121d40 <EXTERNAL>::__cxa_throw (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Ghidra Listing reports a terminal call at 0x19c96c to 0x120ec0 <EXTERNAL>::__stack_chk_fail (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Ghidra Listing reports a terminal call at 0x19d0e8 to 0x121d40 <EXTERNAL>::__cxa_throw (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Ghidra Listing reports a terminal call at 0x19d134 to 0x121d40 <EXTERNAL>::__cxa_throw (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Ghidra Listing reports a terminal call at 0x19d63c to 0x121d40 <EXTERNAL>::__cxa_throw (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Ghidra Listing reports a terminal call at 0x19d930 to 0x121d40 <EXTERNAL>::__cxa_throw (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Ghidra Listing reports a terminal call at 0x19da3c to 0x121d40 <EXTERNAL>::__cxa_throw (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Ghidra Listing reports a terminal call at 0x19da7c to 0x121d40 <EXTERNAL>::__cxa_throw (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Ghidra Listing reports a terminal call at 0x19daac to 0x121d40 <EXTERNAL>::__cxa_throw (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an anal
// limitations_truncated: true; decompile-index.json keeps the complete list
// pseudocode: provider-specific; not original source


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* WARNING: Restarted to delay deadcode elimination for space: stack */
/* MarvinRobotNode::MarvinRobotNode() */

void __thiscall MarvinRobotNode::MarvinRobotNode(MarvinRobotNode *this)

{
  vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> *this_00;
  vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> *pvVar1;
  long *plVar2;
  char cVar3;
  MarvinRobotNode MVar4;
  uint uVar5;
  int iVar6;
  int iVar7;
  undefined4 uVar8;
  undefined8 *puVar9;
  char *pcVar10;
  vector *pvVar11;
  vector *pvVar12;
  ulong uVar13;
  ostream *poVar14;
  MarvinRobot *pMVar15;
  undefined8 uVar16;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Var17;
  string *psVar18;
  string *psVar19;
  MessageMemoryStrategy<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>>
  *pMVar20;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Var21;
  undefined8 *puVar22;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Var23;
  rclcpp *this_01;
  size_t sVar24;
  runtime_error *prVar25;
  ParameterTypeException *pPVar26;
  ulong uVar27;
  long lVar28;
  bool bVar29;
  undefined1 *puVar30;
  KeepLast *pKVar32;
  vector *pvVar33;
  vector *pvVar34;
  vector *pvVar35;
  string *psVar36;
  allocator *paVar37;
  long *plVar38;
  long lVar39;
  allocator *paVar40;
  SensorDataQoS *pSVar41;
  QoS *pQVar42;
  QoS *this_02;
  long *plVar43;
  PublisherOptionsWithAllocator *pPVar44;
  long *plVar45;
  long lVar46;
  MarvinRobot *this_03;
  double dVar47;
  undefined1 auVar48 [12];
  allocator *local_e88;
  undefined8 local_da0;
  undefined8 uStack_d98;
  undefined8 uStack_d90;
  undefined8 uStack_d88;
  undefined8 local_d80;
  undefined8 local_d70;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_d68;
  undefined8 local_d60;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_d58;
  undefined8 local_d50;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_d48;
  undefined8 local_d40;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_d38;
  undefined8 local_d30;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_d28;
  undefined8 local_d20;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_d18;
  undefined8 local_d10;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_d08;
  undefined8 local_d00;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_cf8;
  undefined8 local_cf0;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_ce8;
  undefined8 local_ce0;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_cd8;
  undefined8 local_cd0;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_cc8;
  undefined8 local_cc0;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_cb8;
  undefined8 local_cb0;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_ca8;
  undefined8 local_ca0;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_c98;
  undefined8 local_c90;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_c88;
  undefined8 local_c80;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_c78;
  undefined8 local_c70;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_c68;
  undefined8 local_c60;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_c58;
  undefined8 local_c50;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_c48;
  undefined8 local_c40;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_c38;
  undefined8 local_c30;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_c28;
  undefined8 local_c20;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_c18;
  undefined8 local_c10;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_c08;
  undefined8 local_c00;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_bf8;
  vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> avStack_be8 [24];
  vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> avStack_bd0 [24];
  vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> avStack_bb8 [24];
  vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> avStack_ba0 [24];
  vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> avStack_b88 [24];
  void *local_b70;
  long local_b60;
  void *local_b58;
  long local_b48;
  void *local_b40;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_b38;
  long local_b30;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_b20;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_b18;
  long local_b10;
  void *local_b08 [2];
  long local_af8;
  void *local_af0 [2];
  long local_ae0;
  void *local_ad8 [2];
  long local_ac8;
  void *local_ac0 [2];
  long local_ab0;
  void *local_aa8 [2];
  long local_a98;
  void *local_a90 [2];
  long local_a80;
  undefined8 *local_a78;
  long local_a70;
  long local_a68;
  undefined8 *local_a60;
  undefined8 *local_a58;
  undefined8 *local_a50;
  undefined8 local_a48;
  undefined8 uStack_a40;
  undefined8 uStack_a38;
  undefined8 uStack_a30;
  undefined8 local_a28;
  SensorDataQoS aSStack_a20 [88];
  QoS aQStack_9c8 [88];
  undefined1 local_970 [8];
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_968;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_960;
  long *local_910 [2];
  long local_900 [2];
  long *local_8f0 [2];
  long local_8e0 [2];
  long *local_8d0 [2];
  long local_8c0 [2];
  double *local_8b0;
  undefined8 local_8a8;
  double local_8a0;
  undefined8 local_898;
  undefined8 local_890;
  undefined8 local_888;
  undefined8 local_880;
  undefined8 local_878;
  undefined8 local_870;
  undefined8 local_868;
  long *local_860;
  undefined8 local_858;
  long local_850;
  undefined8 local_848;
  undefined8 local_840;
  undefined8 local_838;
  undefined8 local_830;
  undefined8 local_828;
  undefined8 local_820;
  undefined8 local_818;
  string local_810;
  undefined1 uStack_80f;
  undefined1 uStack_80e;
  undefined1 uStack_80d;
  undefined1 uStack_80c;
  undefined1 uStack_80b;
  undefined1 uStack_80a;
  undefined1 uStack_809;
  undefined1 uStack_808;
  undefined1 uStack_807;
  undefined1 uStack_806;
  undefined1 uStack_805;
  undefined1 uStack_804;
  undefined1 uStack_803;
  undefined1 uStack_802;
  undefined1 uStack_801;
  undefined1 local_800;
  undefined1 uStack_7ff;
  undefined1 uStack_7fe;
  undefined1 uStack_7fd;
  undefined1 uStack_7fc;
  undefined1 uStack_7fb;
  undefined1 uStack_7fa;
  undefined1 uStack_7f9;
  undefined1 uStack_7f8;
  undefined1 uStack_7f7;
  undefined1 uStack_7f6;
  undefined1 uStack_7f5;
  undefined1 uStack_7f4;
  undefined1 uStack_7f3;
  undefined1 uStack_7f2;
  undefined1 uStack_7f1;
  code **local_410;
  code **local_408;
  code *local_400;
  code *local_3f8 [2];
  undefined8 local_3e8;
  undefined8 uStack_3e0;
  undefined8 local_3d8;
  undefined8 uStack_3d0;
  undefined8 local_3c8;
  undefined8 uStack_3c0;
  undefined8 local_328;
  undefined8 uStack_320;
  undefined8 local_318;
  undefined8 uStack_310;
  undefined8 local_308;
  undefined8 uStack_300;
  undefined8 local_2a0;
  undefined8 uStack_298;
  undefined8 local_290;
  undefined8 uStack_288;
  undefined8 local_280;
  undefined8 uStack_278;
  long local_8;
  NodeOptions *pNVar31;
  
  local_8 = ___stack_chk_guard;
  std::__cxx11::string::string<std::allocator<char>>
            (&local_810,"marvin_robot_node",(allocator *)&__stack_chk_guard);
  rcutils_get_default_allocator(&local_a48);
  local_d80 = local_a28;
  uStack_d98 = uStack_a40;
  local_da0 = local_a48;
  uStack_d88 = uStack_a30;
  uStack_d90 = uStack_a38;
  rclcpp::NodeOptions::NodeOptions((NodeOptions *)&local_410);
  rclcpp::Node::Node((Node *)this,&local_810,(NodeOptions *)&local_410);
  rclcpp::NodeOptions::~NodeOptions((NodeOptions *)&local_410);
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  *(undefined ***)this = &PTR__MarvinRobotNode_001f1ce8;
  *(undefined8 *)(this + 0x388) = 0;
  *(undefined8 *)(this + 0x380) = 0;
  *(undefined8 *)(this + 0x398) = 0;
  *(undefined8 *)(this + 0x390) = 0;
  *(undefined8 *)(this + 0x3a8) = 0;
  *(undefined8 *)(this + 0x3a0) = 0;
  *(undefined8 *)(this + 0x3b8) = 0;
  *(undefined8 *)(this + 0x3b0) = 0;
  pvVar12 = (vector *)(this + 0x620);
  *(undefined8 *)(this + 0x3c8) = 0;
  *(undefined8 *)(this + 0x3c0) = 0;
  *(undefined8 *)(this + 0x3d8) = 0;
  *(undefined8 *)(this + 0x3d0) = 0;
  *(undefined8 *)(this + 1000) = 0;
  *(undefined8 *)(this + 0x3e0) = 0;
  *(undefined8 *)(this + 0x3f8) = 0;
  *(undefined8 *)(this + 0x3f0) = 0;
  this_00 = (vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> *)(this + 0x3e0);
  *(undefined8 *)(this + 0x408) = 0;
  *(undefined8 *)(this + 0x400) = 0;
  *(undefined8 *)(this + 0x418) = 0;
  *(undefined8 *)(this + 0x410) = 0;
  pvVar1 = (vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> *)(this + 0x410);
  *(undefined8 *)(this + 0x428) = 0;
  *(undefined8 *)(this + 0x420) = 0;
  *(undefined8 *)(this + 0x438) = 0;
  *(undefined8 *)(this + 0x430) = 0;
  *(undefined8 *)(this + 0x448) = 0;
  *(undefined8 *)(this + 0x440) = 0;
  *(undefined8 *)(this + 0x458) = 0;
  *(undefined8 *)(this + 0x450) = 0;
  *(undefined8 *)(this + 0x468) = 0;
  *(undefined8 *)(this + 0x460) = 0;
  *(undefined8 *)(this + 0x478) = 0;
  *(undefined8 *)(this + 0x470) = 0;
  *(undefined8 *)(this + 0x488) = 0;
  *(undefined8 *)(this + 0x480) = 0;
  *(undefined8 *)(this + 0x498) = 0;
  *(undefined8 *)(this + 0x490) = 0;
  *(undefined8 *)(this + 0x4a8) = 0;
  *(undefined8 *)(this + 0x4a0) = 0;
  *(undefined8 *)(this + 0x4b8) = 0;
  *(undefined8 *)(this + 0x4b0) = 0;
  *(undefined8 *)(this + 0x4c8) = 0;
  *(undefined8 *)(this + 0x4c0) = 0;
  *(undefined8 *)(this + 0x4d8) = 0;
  *(undefined8 *)(this + 0x4d0) = 0;
  *(undefined8 *)(this + 0x4e8) = 0;
  *(undefined8 *)(this + 0x4e0) = 0;
  *(undefined8 *)(this + 0x4f8) = 0;
  *(undefined8 *)(this + 0x4f0) = 0;
  *(undefined8 *)(this + 0x508) = 0;
  *(undefined8 *)(this + 0x500) = 0;
  *(undefined8 *)(this + 0x518) = 0;
  *(undefined8 *)(this + 0x510) = 0;
  *(undefined8 *)(this + 0x528) = 0;
  *(undefined8 *)(this + 0x520) = 0;
  *(undefined8 *)(this + 0x538) = 0;
  *(undefined8 *)(this + 0x530) = 0;
  *(undefined8 *)(this + 0x548) = 0;
  *(undefined8 *)(this + 0x540) = 0;
  *(undefined8 *)(this + 0x558) = 0;
  *(undefined8 *)(this + 0x550) = 0;
  *(undefined8 *)(this + 0x568) = 0;
  *(undefined8 *)(this + 0x560) = 0;
  *(undefined8 *)(this + 0x578) = 0;
  *(undefined8 *)(this + 0x570) = 0;
  *(undefined8 *)(this + 0x588) = 0;
  *(undefined8 *)(this + 0x580) = 0;
  *(undefined8 *)(this + 0x598) = 0;
  *(undefined8 *)(this + 0x590) = 0;
  *(undefined8 *)(this + 0x5a8) = 0;
  *(undefined8 *)(this + 0x5a0) = 0;
  *(undefined8 *)(this + 0x5b8) = 0;
  *(undefined8 *)(this + 0x5b0) = 0;
  *(undefined8 *)(this + 0x5c8) = 0;
  *(undefined8 *)(this + 0x5c0) = 0;
  *(undefined8 *)(this + 0x5d8) = 0;
  *(undefined8 *)(this + 0x5d0) = 0;
  *(undefined8 *)(this + 0x5e8) = 0;
  *(undefined8 *)(this + 0x5e0) = 0;
  *(undefined8 *)(this + 0x5f8) = 0;
  *(undefined8 *)(this + 0x5f0) = 0;
  *(undefined8 *)(this + 0x608) = 0;
  *(undefined8 *)(this + 0x600) = 0;
  *(undefined8 *)(this + 0x618) = 0;
  *(undefined8 *)(this + 0x610) = 0;
  *(undefined8 *)(this + 0x628) = 0;
  *(undefined8 *)(this + 0x620) = 0;
  *(undefined8 *)(this + 0x630) = 0;
  puVar9 = operator_new(0x38);
  pvVar11 = (vector *)(this + 0x638);
  *(undefined8 **)(this + 0x620) = puVar9;
  *(undefined8 **)(this + 0x628) = puVar9 + 7;
  *(undefined8 **)(this + 0x630) = puVar9 + 7;
  *(undefined8 *)(this + 0x638) = 0;
  *(undefined8 *)(this + 0x640) = 0;
  *(undefined8 *)(this + 0x648) = 0;
  puVar9[6] = 0x3ff0000000000000;
  puVar9[1] = 0x4000000000000000;
  *puVar9 = 0x4000000000000000;
  puVar9[3] = 0x3ff999999999999a;
  puVar9[2] = 0x4000000000000000;
  puVar9[5] = 0x3ff0000000000000;
  puVar9[4] = 0x3ff0000000000000;
  puVar9 = operator_new(0x38);
  pvVar34 = (vector *)(this + 0x650);
  *(undefined8 **)(this + 0x638) = puVar9;
  *(undefined8 **)(this + 0x640) = puVar9 + 7;
  *(undefined8 **)(this + 0x648) = puVar9 + 7;
  *(undefined8 *)pvVar34 = 0;
  *(undefined8 *)(this + 0x658) = 0;
  *(undefined8 *)(this + 0x660) = 0;
  puVar9[6] = 0x3fc999999999999a;
  puVar9[1] = 0x3fe3333333333333;
  *puVar9 = 0x3fe3333333333333;
  puVar9[3] = 0x3fd999999999999a;
  puVar9[2] = 0x3fe3333333333333;
  puVar9[5] = 0x3fc999999999999a;
  puVar9[4] = 0x3fc999999999999a;
  puVar9 = operator_new(0x30);
  pvVar35 = (vector *)(this + 0x668);
  *(undefined8 **)(this + 0x650) = puVar9;
  *(undefined8 **)(this + 0x658) = puVar9 + 6;
  *(undefined8 **)(this + 0x660) = puVar9 + 6;
  *(undefined8 *)(this + 0x668) = 0;
  *(undefined8 *)(this + 0x670) = 0;
  *(undefined8 *)(this + 0x678) = 0;
  puVar9[1] = 0x4028000000000000;
  *puVar9 = 0x4028000000000000;
  puVar9[3] = 0x4020000000000000;
  puVar9[2] = 0x4028000000000000;
  puVar9[5] = 0x4010000000000000;
  puVar9[4] = 0x4018000000000000;
  puVar9 = operator_new(0x30);
  *(undefined8 **)(this + 0x668) = puVar9;
  *(undefined8 **)(this + 0x670) = puVar9 + 6;
  *(undefined8 **)(this + 0x678) = puVar9 + 6;
  *(undefined2 *)(this + 0x680) = 0x101;
  this[0x682] = (MarvinRobotNode)0x0;
  *(undefined8 *)(this + 0x6b8) = 0;
  *(undefined8 *)(this + 0x690) = 0;
  *(undefined8 *)(this + 0x688) = 0;
  *(undefined8 *)(this + 0x6a0) = 0;
  *(undefined8 *)(this + 0x698) = 0;
  *(undefined8 *)(this + 0x6b0) = 0;
  *(undefined8 *)(this + 0x6a8) = 0;
  *(undefined8 *)(this + 0x6c8) = 0;
  *(undefined8 *)(this + 0x6c0) = 0;
  *(undefined8 *)(this + 0x6d8) = 0;
  *(undefined8 *)(this + 0x6d0) = 0;
  *(undefined8 *)(this + 0x6e8) = 0;
  *(undefined8 *)(this + 0x6e0) = 0;
  *(undefined8 *)(this + 0x6f0) = 0;
  *(undefined8 *)(this + 0x6f8) = 0;
  *(undefined8 *)(this + 0x700) = 0;
  *(undefined2 *)(this + 0x78c) = 0x101;
  *(undefined8 *)(this + 0x708) = 0;
  *(undefined8 *)(this + 0x718) = 0;
  *(undefined8 *)(this + 0x710) = 0;
  *(undefined8 *)(this + 0x728) = 0;
  *(undefined8 *)(this + 0x720) = 0;
  *(undefined8 *)(this + 0x738) = 0;
  *(undefined8 *)(this + 0x730) = 0;
  *(undefined8 *)(this + 0x748) = 0;
  *(undefined8 *)(this + 0x740) = 0;
  *(undefined8 *)(this + 0x758) = 0;
  *(undefined8 *)(this + 0x750) = 0;
  *(undefined8 *)(this + 0x768) = 0;
  *(undefined8 *)(this + 0x760) = 0;
  *(undefined8 *)(this + 0x778) = 0;
  *(undefined8 *)(this + 0x770) = 0;
  *(undefined8 *)(this + 0x780) = 0;
  *(undefined4 *)(this + 0x788) = 0x1010000;
  *(undefined4 *)(this + 0x790) = 0;
  *(undefined8 *)(this + 0x99c) = 0;
  *(undefined8 *)(this + 0x994) = 0;
  *(undefined8 *)(this + 0x9ac) = 0;
  *(undefined8 *)(this + 0x9a4) = 0;
  puVar9[1] = 0x4010000000000000;
  *puVar9 = 0x4010000000000000;
  puVar9[3] = 0x4008000000000000;
  puVar9[2] = 0x4010000000000000;
  *(undefined8 *)(this + 0x9bc) = 0;
  *(undefined8 *)(this + 0x9b4) = 0;
  *(undefined8 *)(this + 0x9cc) = 0;
  *(undefined8 *)(this + 0x9c4) = 0;
  puVar9[5] = 0x3ff0000000000000;
  puVar9[4] = 0x4000000000000000;
  *(undefined8 *)(this + 0x9dc) = 0;
  *(undefined8 *)(this + 0x9d4) = 0;
  *(undefined8 *)(this + 0x9ec) = 0;
  *(undefined8 *)(this + 0x9e4) = 0;
  *(undefined8 *)(this + 0x9fc) = 0;
  *(undefined8 *)(this + 0x9f4) = 0;
  *(undefined8 *)(this + 0xa0c) = 0;
  *(undefined8 *)(this + 0xa04) = 0;
  *(undefined8 *)(this + 0xa1c) = 0;
  *(undefined8 *)(this + 0xa14) = 0;
  *(undefined8 *)(this + 0xa2c) = 0;
  *(undefined8 *)(this + 0xa24) = 0;
  *(undefined8 *)(this + 0xa3c) = 0;
  *(undefined8 *)(this + 0xa34) = 0;
  *(undefined8 *)(this + 0xa4c) = 0;
  *(undefined8 *)(this + 0xa44) = 0;
  *(undefined8 *)(this + 0xa5c) = 0;
  *(undefined8 *)(this + 0xa54) = 0;
  *(undefined8 *)(this + 0xa6c) = 0;
  *(undefined8 *)(this + 0xa64) = 0;
  *(undefined8 *)(this + 0xa7c) = 0;
  *(undefined8 *)(this + 0xa74) = 0;
  *(undefined8 *)(this + 0xa8c) = 0;
  *(undefined8 *)(this + 0xa84) = 0;
  *(undefined8 *)(this + 0xa9c) = 0;
  *(undefined8 *)(this + 0xa94) = 0;
  *(undefined8 *)(this + 0xaac) = 0;
  *(undefined8 *)(this + 0xaa4) = 0;
  *(undefined8 *)(this + 0xabc) = 0;
  *(undefined8 *)(this + 0xab4) = 0;
  *(undefined8 *)(this + 0xacc) = 0;
  *(undefined8 *)(this + 0xac4) = 0;
  *(undefined8 *)(this + 0xadc) = 0;
  *(undefined8 *)(this + 0xad4) = 0;
  *(undefined8 *)(this + 0xaec) = 0;
  *(undefined8 *)(this + 0xae4) = 0;
  *(undefined8 *)(this + 0xafc) = 0;
  *(undefined8 *)(this + 0xaf4) = 0;
  *(undefined8 *)(this + 0xb0c) = 0;
  *(undefined8 *)(this + 0xb04) = 0;
  *(undefined8 *)(this + 0xb1c) = 0;
  *(undefined8 *)(this + 0xb14) = 0;
  *(undefined8 *)(this + 0xb2c) = 0;
  *(undefined8 *)(this + 0xb24) = 0;
  *(undefined8 *)(this + 0xb3c) = 0;
  *(undefined8 *)(this + 0xb34) = 0;
  *(undefined8 *)(this + 0xb4c) = 0;
  *(undefined8 *)(this + 0xb44) = 0;
  *(undefined8 *)(this + 0xb5c) = 0;
  *(undefined8 *)(this + 0xb54) = 0;
  *(undefined8 *)(this + 0xb6c) = 0;
  *(undefined8 *)(this + 0xb64) = 0;
  *(undefined8 *)(this + 0xb7c) = 0;
  *(undefined8 *)(this + 0xb74) = 0;
  *(undefined8 *)(this + 0xb8c) = 0;
  *(undefined8 *)(this + 0xb84) = 0;
  paVar40 = (allocator *)(this + 0x740);
  *(undefined8 *)(this + 0xba0) = 1;
  *(undefined8 *)(this + 0xb98) = 1;
  *(undefined8 *)(this + 0xbb0) = 0;
  *(undefined8 *)(this + 0xba8) = 0;
  this[3000] = (MarvinRobotNode)0x0;
  *(undefined8 *)(this + 0xbd0) = 0;
  *(undefined8 *)(this + 0xbc8) = 0;
  *(undefined4 *)(this + 0xbd8) = 0x1000100;
  paVar37 = paVar40;
  std::__cxx11::string::string<std::allocator<char>>((string *)(this + 0xbe0),"unknown",paVar40);
  *(undefined4 *)(this + 0xc00) = 0xffffffff;
  psVar18 = (string *)(this + 0xc08);
  std::__cxx11::string::string<std::allocator<char>>(psVar18,"unknown",paVar37);
  *(undefined4 *)(this + 0xc28) = 0xffffffff;
  std::__cxx11::string::string<std::allocator<char>>((string *)(this + 0xc30),"unknown",paVar37);
  _local_970 = rclcpp::QoSInitialization::from_rmw((rmw_qos_profile_s *)rmw_qos_profile_sensor_data)
  ;
  rclcpp::SensorDataQoS::SensorDataQoS(aSStack_a20,(QoSInitialization *)local_970);
  rclcpp::KeepLast::KeepLast((KeepLast *)local_970,1);
  this_02 = aQStack_9c8;
  puVar30 = rmw_qos_profile_default;
  rclcpp::QoS::QoS(this_02,(QoSInitialization *)local_970,
                   (rmw_qos_profile_s *)rmw_qos_profile_default);
  rclcpp::QoS::best_effort();
  rclcpp::QoS::durability_volatile();
  std::__cxx11::string::string<std::allocator<char>>(&local_810,"left_joints",(allocator *)puVar30);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  bVar29 = SUB81((NodeOptions *)&local_410,0);
  pNVar31 = (NodeOptions *)&local_410;
  rclcpp::Node::
  declare_parameter<std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>>
            ((string *)this,(ParameterDescriptor_ *)&local_810,bVar29);
  std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>::~vector(avStack_be8);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>(&local_810,"right_joints",(allocator *)pNVar31)
  ;
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  pNVar31 = (NodeOptions *)&local_410;
  rclcpp::Node::
  declare_parameter<std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>>
            ((string *)this,(ParameterDescriptor_ *)&local_810,bVar29);
  std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>::~vector(avStack_bd0);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>(&local_810,"head_joints",(allocator *)pNVar31);
  local_960 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_970 = (undefined1  [8])0x0;
  local_968 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  pKVar32 = (KeepLast *)local_970;
  rclcpp::Node::
  declare_parameter<std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>>
            ((string *)this,(vector *)&local_810,(ParameterDescriptor_ *)local_970,bVar29);
  std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>::~vector(avStack_bb8);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>::~vector
            ((vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> *)local_970);
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>(&local_810,"body_joints",(allocator *)pKVar32);
  local_960 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_970 = (undefined1  [8])0x0;
  local_968 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  pKVar32 = (KeepLast *)local_970;
  rclcpp::Node::
  declare_parameter<std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>>
            ((string *)this,(vector *)&local_810,(ParameterDescriptor_ *)local_970,bVar29);
  std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>::~vector(avStack_ba0);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>::~vector
            ((vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> *)local_970);
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>(&local_810,"lift_joints",(allocator *)pKVar32);
  local_960 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_970 = (undefined1  [8])0x0;
  local_968 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  pKVar32 = (KeepLast *)local_970;
  rclcpp::Node::
  declare_parameter<std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>>
            ((string *)this,(vector *)&local_810,(ParameterDescriptor_ *)local_970,bVar29);
  std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>::~vector(avStack_b88);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>::~vector
            ((vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> *)local_970);
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>(&local_810,"left_pd.k",(allocator *)pKVar32);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  pvVar33 = pvVar12;
  rclcpp::Node::declare_parameter<std::vector<double,std::allocator<double>>>
            ((Node *)this,&local_810,pvVar12,(ParameterDescriptor_ *)&local_410,false);
  if (local_b70 != (void *)0x0) {
    operator_delete(local_b70,local_b60 - (long)local_b70);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>(&local_810,"left_pd.d",(allocator *)pvVar33);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  pvVar33 = pvVar11;
  rclcpp::Node::declare_parameter<std::vector<double,std::allocator<double>>>
            ((Node *)this,&local_810,pvVar11,(ParameterDescriptor_ *)&local_410,false);
  if (local_b58 != (void *)0x0) {
    operator_delete(local_b58,local_b48 - (long)local_b58);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>(&local_810,"right_pd.k",(allocator *)pvVar33);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  rclcpp::Node::declare_parameter<std::vector<double,std::allocator<double>>>
            ((Node *)this,&local_810,pvVar12,(ParameterDescriptor_ *)&local_410,false);
  if (local_b40 != (void *)0x0) {
    operator_delete(local_b40,local_b30 - (long)local_b40);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>(&local_810,"right_pd.d",(allocator *)pvVar12);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  rclcpp::Node::declare_parameter<std::vector<double,std::allocator<double>>>
            ((Node *)this,&local_810,pvVar11,(ParameterDescriptor_ *)&local_410,false);
  if (local_b20 != (void *)0x0) {
    operator_delete(local_b20,local_b10 - (long)local_b20);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>(&local_810,"body_pd.k",(allocator *)pvVar11);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  rclcpp::Node::declare_parameter<std::vector<double,std::allocator<double>>>
            ((Node *)this,&local_810,pvVar34,(ParameterDescriptor_ *)&local_410,false);
  if (local_b08[0] != (void *)0x0) {
    operator_delete(local_b08[0],local_af8 - (long)local_b08[0]);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>(&local_810,"body_pd.d",(allocator *)pvVar34);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  rclcpp::Node::declare_parameter<std::vector<double,std::allocator<double>>>
            ((Node *)this,&local_810,pvVar35,(ParameterDescriptor_ *)&local_410,false);
  if (local_af0[0] != (void *)0x0) {
    operator_delete(local_af0[0],local_ae0 - (long)local_af0[0]);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_860,"robot_ip",(allocator *)pvVar35);
  std::__cxx11::string::string<std::allocator<char>>
            (&local_810,"192.168.1.190",(allocator *)pvVar35);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  psVar36 = &local_810;
  rclcpp::Node::declare_parameter<std::__cxx11::string>
            ((Node *)this,(string *)&local_860,&local_810,(ParameterDescriptor_ *)&local_410,false);
  if (local_8f0[0] != local_8e0) {
    operator_delete(local_8f0[0],local_8e0[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  if (local_860 != &local_850) {
    operator_delete(local_860,local_850 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>(&local_810,"left_tool",(allocator *)psVar36);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  pNVar31 = (NodeOptions *)&local_410;
  rclcpp::Node::declare_parameter<std::vector<double,std::allocator<double>>>
            ((string *)this,(ParameterDescriptor_ *)&local_810,bVar29);
  if (local_ad8[0] != (void *)0x0) {
    operator_delete(local_ad8[0],local_ac8 - (long)local_ad8[0]);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>(&local_810,"right_tool",(allocator *)pNVar31);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  pNVar31 = (NodeOptions *)&local_410;
  rclcpp::Node::declare_parameter<std::vector<double,std::allocator<double>>>
            ((string *)this,(ParameterDescriptor_ *)&local_810,bVar29);
  if (local_ac0[0] != (void *)0x0) {
    operator_delete(local_ac0[0],local_ab0 - (long)local_ac0[0]);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>(&local_810,"speed_ratio",(allocator *)pNVar31);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  paVar37 = (allocator *)0x32;
  rclcpp::Node::declare_parameter<int>
            ((string *)this,(int *)&local_810,(ParameterDescriptor_ *)0x32,bVar29);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>(&local_810,"accel_ratio",paVar37);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  paVar37 = (allocator *)0x32;
  rclcpp::Node::declare_parameter<int>
            ((string *)this,(int *)&local_810,(ParameterDescriptor_ *)0x32,bVar29);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>(&local_810,"pd_cmd_cycle_time_ms",paVar37);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  paVar37 = (allocator *)0xa;
  rclcpp::Node::declare_parameter<int>
            ((string *)this,(int *)&local_810,(ParameterDescriptor_ *)0xa,bVar29);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>((string *)&local_860,"robot_type",paVar37);
  std::__cxx11::string::string<std::allocator<char>>(&local_810,"unknown",paVar37);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  psVar36 = (string *)local_8d0;
  psVar19 = &local_810;
  rclcpp::Node::declare_parameter<std::__cxx11::string>
            ((Node *)this,(string *)&local_860,&local_810,(ParameterDescriptor_ *)&local_410,false);
  if (local_8d0[0] != local_8c0) {
    operator_delete(local_8d0[0],local_8c0[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  if (local_860 != &local_850) {
    operator_delete(local_860,local_850 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_860,"robot_info_topic",(allocator *)psVar19);
  std::__cxx11::string::string<std::allocator<char>>
            (&local_810,"info/robot_info",(allocator *)psVar19);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  psVar19 = &local_810;
  rclcpp::Node::declare_parameter<std::__cxx11::string>
            ((Node *)this,(string *)&local_860,&local_810,(ParameterDescriptor_ *)&local_410,false);
  if (local_8b0 != &local_8a0) {
    operator_delete(local_8b0,(long)local_8a0 + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  if (local_860 != &local_850) {
    operator_delete(local_860,local_850 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_860,"robot_info_publish_period_s",(allocator *)psVar19);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(&local_810);
  rclcpp::ParameterValue::ParameterValue((NodeOptions *)&local_410,5.0);
  pNVar31 = (NodeOptions *)&local_410;
  pcVar10 = (char *)rclcpp::Node::declare_parameter
                              ((string *)this,(string *)&local_860,
                               (ParameterDescriptor_ *)&local_410,SUB81(&local_810,0));
  if (*pcVar10 != '\x03') {
    pPVar26 = (ParameterTypeException *)__cxa_allocate_exception(0x10);
    uVar8 = rclcpp::ParameterValue::get_type();
    rclcpp::ParameterTypeException::ParameterTypeException(pPVar26,3,uVar8);
                    /* WARNING: Subroutine does not return */
    __cxa_throw(pPVar26,&rclcpp::ParameterTypeException::typeinfo,
                rclcpp::ParameterTypeException::~ParameterTypeException);
  }
  rcl_interfaces::msg::ParameterValue_<std::allocator<void>>::~ParameterValue_
            ((ParameterValue_<std::allocator<void>> *)&local_410);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_810);
  if (local_860 != &local_850) {
    operator_delete(local_860,local_850 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            (&local_810,"publish_cmd_pos_debug",(allocator *)pNVar31);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  paVar37 = (allocator *)0x0;
  rclcpp::Node::declare_parameter<bool>
            ((string *)this,(bool *)&local_810,(ParameterDescriptor_ *)0x0,bVar29);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>(&local_810,"check_cmd_timestamp",paVar37);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  paVar37 = (allocator *)0x1;
  rclcpp::Node::declare_parameter<bool>
            ((string *)this,(bool *)&local_810,(ParameterDescriptor_ *)0x1,bVar29);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>((string *)&local_860,"mode1_targets",paVar37);
  local_960 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_970 = (undefined1  [8])0x0;
  local_968 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_810 = (string)0x1;
  uStack_80f = 0;
  uStack_80e = 0;
  uStack_80d = 0;
  uStack_80c = 0;
  uStack_80b = 0;
  uStack_80a = 0;
  uStack_809 = 0;
  uStack_808 = 1;
  uStack_807 = 0;
  uStack_806 = 0;
  uStack_805 = 0;
  uStack_804 = 0;
  uStack_803 = 0;
  uStack_802 = 0;
  uStack_801 = 0;
  local_800 = 1;
  uStack_7ff = 0;
  uStack_7fe = 0;
  uStack_7fd = 0;
  uStack_7fc = 0;
  uStack_7fb = 0;
  uStack_7fa = 0;
  uStack_7f9 = 0;
  uStack_7f8 = 1;
  uStack_7f7 = 0;
  uStack_7f6 = 0;
  uStack_7f5 = 0;
  uStack_7f4 = 0;
  uStack_7f3 = 0;
  uStack_7f2 = 0;
  uStack_7f1 = 0;
  local_970 = (undefined1  [8])operator_new(0x20);
  local_968 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)((long)local_970 + 0x20);
  *(ulong *)((long)local_970 + 8) =
       CONCAT17(uStack_801,
                CONCAT16(uStack_802,
                         CONCAT15(uStack_803,
                                  CONCAT14(uStack_804,
                                           CONCAT13(uStack_805,
                                                    CONCAT12(uStack_806,
                                                             CONCAT11(uStack_807,uStack_808)))))));
  *(ulong *)local_970 =
       CONCAT17(uStack_809,
                CONCAT16(uStack_80a,
                         CONCAT15(uStack_80b,
                                  CONCAT14(uStack_80c,
                                           CONCAT13(uStack_80d,
                                                    CONCAT12(uStack_80e,
                                                             CONCAT11(uStack_80f,local_810)))))));
  *(ulong *)((long)local_970 + 0x18) =
       CONCAT17(uStack_7f1,
                CONCAT16(uStack_7f2,
                         CONCAT15(uStack_7f3,
                                  CONCAT14(uStack_7f4,
                                           CONCAT13(uStack_7f5,
                                                    CONCAT12(uStack_7f6,
                                                             CONCAT11(uStack_7f7,uStack_7f8)))))));
  *(ulong *)((long)local_970 + 0x10) =
       CONCAT17(uStack_7f9,
                CONCAT16(uStack_7fa,
                         CONCAT15(uStack_7fb,
                                  CONCAT14(uStack_7fc,
                                           CONCAT13(uStack_7fd,
                                                    CONCAT12(uStack_7fe,
                                                             CONCAT11(uStack_7ff,local_800)))))));
  local_960 = local_968;
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  pKVar32 = (KeepLast *)local_970;
  rclcpp::Node::declare_parameter<std::vector<long,std::allocator<long>>>
            ((Node *)this,(string *)&local_860,(vector *)local_970,
             (ParameterDescriptor_ *)&local_410,false);
  if (local_aa8[0] != (void *)0x0) {
    operator_delete(local_aa8[0],local_a98 - (long)local_aa8[0]);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  if (local_970 != (undefined1  [8])0x0) {
    operator_delete((void *)local_970,(long)local_960 - (long)local_970);
  }
  if (local_860 != &local_850) {
    operator_delete(local_860,local_850 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_860,"mode3_targets",(allocator *)pKVar32);
  local_960 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_970 = (undefined1  [8])0x0;
  local_968 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_810 = (string)0x3;
  uStack_80f = 0;
  uStack_80e = 0;
  uStack_80d = 0;
  uStack_80c = 0;
  uStack_80b = 0;
  uStack_80a = 0;
  uStack_809 = 0;
  uStack_808 = 1;
  uStack_807 = 0;
  uStack_806 = 0;
  uStack_805 = 0;
  uStack_804 = 0;
  uStack_803 = 0;
  uStack_802 = 0;
  uStack_801 = 0;
  local_800 = 1;
  uStack_7ff = 0;
  uStack_7fe = 0;
  uStack_7fd = 0;
  uStack_7fc = 0;
  uStack_7fb = 0;
  uStack_7fa = 0;
  uStack_7f9 = 0;
  uStack_7f8 = 1;
  uStack_7f7 = 0;
  uStack_7f6 = 0;
  uStack_7f5 = 0;
  uStack_7f4 = 0;
  uStack_7f3 = 0;
  uStack_7f2 = 0;
  uStack_7f1 = 0;
  local_970 = (undefined1  [8])operator_new(0x20);
  local_968 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)((long)local_970 + 0x20);
  *(ulong *)((long)local_970 + 8) =
       CONCAT17(uStack_801,
                CONCAT16(uStack_802,
                         CONCAT15(uStack_803,
                                  CONCAT14(uStack_804,
                                           CONCAT13(uStack_805,
                                                    CONCAT12(uStack_806,
                                                             CONCAT11(uStack_807,uStack_808)))))));
  *(ulong *)local_970 =
       CONCAT17(uStack_809,
                CONCAT16(uStack_80a,
                         CONCAT15(uStack_80b,
                                  CONCAT14(uStack_80c,
                                           CONCAT13(uStack_80d,
                                                    CONCAT12(uStack_80e,
                                                             CONCAT11(uStack_80f,local_810)))))));
  *(ulong *)((long)local_970 + 0x18) =
       CONCAT17(uStack_7f1,
                CONCAT16(uStack_7f2,
                         CONCAT15(uStack_7f3,
                                  CONCAT14(uStack_7f4,
                                           CONCAT13(uStack_7f5,
                                                    CONCAT12(uStack_7f6,
                                                             CONCAT11(uStack_7f7,uStack_7f8)))))));
  *(ulong *)((long)local_970 + 0x10) =
       CONCAT17(uStack_7f9,
                CONCAT16(uStack_7fa,
                         CONCAT15(uStack_7fb,
                                  CONCAT14(uStack_7fc,
                                           CONCAT13(uStack_7fd,
                                                    CONCAT12(uStack_7fe,
                                                             CONCAT11(uStack_7ff,local_800)))))));
  local_960 = local_968;
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  pKVar32 = (KeepLast *)local_970;
  rclcpp::Node::declare_parameter<std::vector<long,std::allocator<long>>>
            ((Node *)this,(string *)&local_860,(vector *)local_970,
             (ParameterDescriptor_ *)&local_410,false);
  if (local_a90[0] != (void *)0x0) {
    operator_delete(local_a90[0],local_a80 - (long)local_a90[0]);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  if (local_970 != (undefined1  [8])0x0) {
    operator_delete((void *)local_970,(long)local_960 - (long)local_970);
  }
  if (local_860 != &local_850) {
    operator_delete(local_860,local_850 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            (&local_810,"arm_supported_control_modes",(allocator *)pKVar32);
  local_960 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_970 = (undefined1  [8])0x0;
  local_968 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_970 = (undefined1  [8])operator_new(0x10);
  local_968 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)((long)local_970 + 0x10);
  *(undefined8 *)local_970 = 2;
  *(undefined8 *)((long)local_970 + 8) = 3;
  local_960 = local_968;
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  pKVar32 = (KeepLast *)local_970;
  rclcpp::Node::declare_parameter<std::vector<long,std::allocator<long>>>
            ((Node *)this,&local_810,(vector *)local_970,(ParameterDescriptor_ *)&local_410,false);
  if (local_a78 != (undefined8 *)0x0) {
    operator_delete(local_a78,local_a68 - (long)local_a78);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  if (local_970 != (undefined1  [8])0x0) {
    operator_delete((void *)local_970,(long)local_960 - (long)local_970);
  }
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            (&local_810,"body_supported_control_modes",(allocator *)pKVar32);
  local_960 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_970 = (undefined1  [8])0x0;
  local_968 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_970 = (undefined1  [8])operator_new(0x10);
  local_968 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)((long)local_970 + 0x10);
  *(undefined8 *)local_970 = 1;
  *(undefined8 *)((long)local_970 + 8) = 2;
  local_960 = local_968;
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  pKVar32 = (KeepLast *)local_970;
  rclcpp::Node::declare_parameter<std::vector<long,std::allocator<long>>>
            ((Node *)this,&local_810,(vector *)local_970,(ParameterDescriptor_ *)&local_410,false);
  if (local_a60 != (void *)0x0) {
    operator_delete(local_a60,(long)local_a50 - (long)local_a60);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  if (local_970 != (undefined1  [8])0x0) {
    operator_delete((void *)local_970,(long)local_960 - (long)local_970);
  }
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            (&local_810,"lift_supported_control_modes",(allocator *)pKVar32);
  local_a50 = (undefined8 *)0x0;
  local_a60 = (undefined8 *)0x0;
  local_a58 = (undefined8 *)0x0;
  local_a60 = operator_new(8);
  local_a58 = local_a60 + 1;
  *local_a60 = 1;
  local_a50 = local_a58;
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  pvVar12 = (vector *)&local_a60;
  rclcpp::Node::declare_parameter<std::vector<long,std::allocator<long>>>
            ((Node *)this,&local_810,(vector *)&local_a60,(ParameterDescriptor_ *)&local_410,false);
  if (local_970 != (undefined1  [8])0x0) {
    operator_delete((void *)local_970,(long)local_960 - (long)local_970);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  if (local_a60 != (undefined8 *)0x0) {
    operator_delete(local_a60,(long)local_a50 - (long)local_a60);
  }
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>(&local_810,"left_joints",(allocator *)pvVar12);
  rclcpp::Node::get_parameter((string *)this);
  pvVar11 = (vector *)rclcpp::Parameter::as_string_array_abi_cxx11_();
  std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>::operator=
            ((vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> *)(this + 0x380),
             pvVar11);
  rclcpp::Parameter::~Parameter((Parameter *)&local_410);
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>(&local_810,"right_joints",(allocator *)pvVar12)
  ;
  rclcpp::Node::get_parameter((string *)this);
  pvVar11 = (vector *)rclcpp::Parameter::as_string_array_abi_cxx11_();
  std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>::operator=
            ((vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> *)(this + 0x398),
             pvVar11);
  rclcpp::Parameter::~Parameter((Parameter *)&local_410);
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>(&local_810,"head_joints",(allocator *)pvVar12);
  rclcpp::Node::get_parameter((string *)this);
  pvVar11 = (vector *)rclcpp::Parameter::as_string_array_abi_cxx11_();
  std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>::operator=
            ((vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> *)(this + 0x3c8),
             pvVar11);
  rclcpp::Parameter::~Parameter((Parameter *)&local_410);
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>(&local_810,"body_joints",(allocator *)pvVar12);
  rclcpp::Node::get_parameter((string *)this);
  pvVar11 = (vector *)rclcpp::Parameter::as_string_array_abi_cxx11_();
  std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>::operator=(this_00,pvVar11)
  ;
  rclcpp::Parameter::~Parameter((Parameter *)&local_410);
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>(&local_810,"lift_joints",(allocator *)pvVar12);
  rclcpp::Node::get_parameter((string *)this);
  pvVar12 = (vector *)rclcpp::Parameter::as_string_array_abi_cxx11_();
  std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>::operator=
            ((vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> *)(this + 0x3f8),
             pvVar12);
  rclcpp::Parameter::~Parameter((Parameter *)&local_410);
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  MVar4 = (MarvinRobotNode)0x1;
  if (*(long *)(this + 0x388) == *(long *)(this + 0x380)) {
    MVar4 = (MarvinRobotNode)(*(long *)(this + 0x3a0) != *(long *)(this + 0x398));
  }
  this[0x78a] = MVar4;
  lVar46 = *(long *)(this + 0x3c8);
  lVar28 = *(long *)(this + 0x3d0);
  pPVar44 = *(PublisherOptionsWithAllocator **)(this + 0x3e0);
  this[0x78b] = (MarvinRobotNode)(lVar28 != lVar46);
  this[0x78c] = (MarvinRobotNode)(*(PublisherOptionsWithAllocator **)(this + 1000) != pPVar44);
  this[0x78d] = (MarvinRobotNode)(*(long *)(this + 0x400) != *(long *)(this + 0x3f8));
  if ((*(long *)(this + 0x388) - *(long *)(this + 0x380) != 0xe0) ||
     (*(long *)(this + 0x3a0) - *(long *)(this + 0x398) != 0xe0)) {
    prVar25 = (runtime_error *)__cxa_allocate_exception(0x10);
    std::runtime_error::runtime_error
              (prVar25,"left_joints and right_joints must each contain 7 joints.");
                    /* WARNING: Subroutine does not return */
    __cxa_throw(prVar25,&std::runtime_error::typeinfo,std::runtime_error::~runtime_error);
  }
  if ((lVar28 != lVar46) && (0x60 < (ulong)(lVar28 - lVar46))) {
    prVar25 = (runtime_error *)__cxa_allocate_exception(0x10);
    std::runtime_error::runtime_error(prVar25,"head_joints supports at most 3 joints.");
                    /* WARNING: Subroutine does not return */
    __cxa_throw(prVar25,&std::runtime_error::typeinfo,std::runtime_error::~runtime_error);
  }
  uVar27 = *(long *)(this + 0x400) - *(long *)(this + 0x3f8);
  if (0x40 < uVar27) {
    prVar25 = (runtime_error *)__cxa_allocate_exception(0x10);
    std::runtime_error::runtime_error(prVar25,"lift_joints supports at most 2 joints.");
                    /* WARNING: Subroutine does not return */
    __cxa_throw(prVar25,&std::runtime_error::typeinfo,std::runtime_error::~runtime_error);
  }
  uVar13 = (long)*(PublisherOptionsWithAllocator **)(this + 1000) - (long)pPVar44;
  if (0xc0 < uVar13) {
    prVar25 = (runtime_error *)__cxa_allocate_exception(0x10);
    std::runtime_error::runtime_error(prVar25,"body_joints supports at most 6 joints.");
                    /* WARNING: Subroutine does not return */
    __cxa_throw(prVar25,&std::runtime_error::typeinfo,std::runtime_error::~runtime_error);
  }
  local_410 = (code **)0x0;
  local_400 = (code *)0x0;
  local_3f8[0] = (code *)((ulong)local_3f8[0] & 0xffffffffffffff00);
  local_408 = local_3f8;
  std::__cxx11::string::_M_replace((ulong)&local_408,0,(char *)0x0,0x1af9d8);
  local_3e8 = 0;
  uStack_3e0 = 0;
  local_3d8 = 0;
  uStack_3d0 = 0;
  local_3c8 = 0;
  uStack_3c0 = 0;
  if (local_408 != local_3f8) {
    operator_delete(local_408,(ulong)(local_3f8[0] + 1));
  }
  if (6 < (ulong)(((long)uVar27 >> 5) + ((long)uVar13 >> 5))) {
    prVar25 = (runtime_error *)__cxa_allocate_exception(0x10);
    std::runtime_error::runtime_error
              (prVar25,"lift_joints + body_joints exceeds JointcmdBody positions size.");
                    /* WARNING: Subroutine does not return */
    __cxa_throw(prVar25,&std::runtime_error::typeinfo,std::runtime_error::~runtime_error);
  }
  std::__ostream_insert<char,std::char_traits<char>>((ostream *)&std::cout,"Arm active: ",0xc);
  poVar14 = std::ostream::_M_insert<bool>(true);
  std::endl<char,std::char_traits<char>>(poVar14);
  std::__ostream_insert<char,std::char_traits<char>>((ostream *)&std::cout,"Head active: ",0xd);
  poVar14 = std::ostream::_M_insert<bool>(true);
  std::endl<char,std::char_traits<char>>(poVar14);
  std::__ostream_insert<char,std::char_traits<char>>((ostream *)&std::cout,"Body active: ",0xd);
  poVar14 = std::ostream::_M_insert<bool>(true);
  std::endl<char,std::char_traits<char>>(poVar14);
  std::__ostream_insert<char,std::char_traits<char>>((ostream *)&std::cout,"Lift active: ",0xd);
  poVar14 = std::ostream::_M_insert<bool>(true);
  std::endl<char,std::char_traits<char>>(poVar14);
  std::__ostream_insert<char,std::char_traits<char>>
            ((ostream *)&std::cout,"Joint names loading",0x13);
  std::endl<char,std::char_traits<char>>((ostream *)&std::cout);
  plVar38 = *(long **)(this + 0x418);
  plVar43 = *(long **)(this + 0x410);
  plVar45 = plVar43;
  if (plVar38 != plVar43) {
    do {
      while ((long *)*plVar45 == plVar45 + 2) {
        plVar45 = plVar45 + 4;
        if (plVar38 == plVar45) {
          *(long **)(this + 0x418) = plVar43;
          goto LAB_00199a00;
        }
      }
      plVar2 = plVar45 + 4;
      operator_delete((long *)*plVar45,plVar45[2] + 1);
      plVar45 = plVar2;
    } while (plVar2 != plVar38);
    *(long **)(this + 0x418) = plVar43;
  }
LAB_00199a00:
  lVar46 = 0;
  do {
    while( true ) {
      lVar28 = *(long *)(this + 0x380);
      if (*(long **)(this + 0x420) != plVar43) break;
      std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>::
      _M_realloc_insert<std::__cxx11::string_const&>(pvVar1,plVar43);
      lVar46 = lVar46 + 0x20;
      plVar43 = *(long **)(this + 0x418);
      if (lVar46 == 0xe0) goto LAB_00199a70;
    }
    lVar39 = *(long *)(lVar28 + lVar46 + 8);
    *plVar43 = (long)(plVar43 + 2);
    lVar28 = *(long *)(lVar28 + lVar46);
    std::__cxx11::string::_M_construct<char*>(plVar43,lVar28,lVar28 + lVar39);
    lVar46 = lVar46 + 0x20;
    plVar43 = (long *)(*(long *)(this + 0x418) + 0x20);
    *(long **)(this + 0x418) = plVar43;
  } while (lVar46 != 0xe0);
LAB_00199a70:
  lVar46 = 0;
  while( true ) {
    lVar28 = *(long *)(this + 0x398);
    if (*(long **)(this + 0x420) == plVar43) {
      std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>::
      _M_realloc_insert<std::__cxx11::string_const&>(pvVar1,plVar43);
    }
    else {
      lVar39 = *(long *)(lVar28 + lVar46 + 8);
      *plVar43 = (long)(plVar43 + 2);
      lVar28 = *(long *)(lVar28 + lVar46);
      std::__cxx11::string::_M_construct<char*>(plVar43,lVar28,lVar28 + lVar39);
      *(long *)(this + 0x418) = *(long *)(this + 0x418) + 0x20;
    }
    if (lVar46 == 0xc0) break;
    lVar46 = lVar46 + 0x20;
    plVar43 = *(long **)(this + 0x418);
  }
  uVar27 = 0;
  lVar46 = *(long *)(this + 0x3f8);
  if (*(long *)(this + 0x400) != lVar46) {
    do {
      while( true ) {
        plVar43 = *(long **)(this + 0x418);
        if (plVar43 != *(long **)(this + 0x420)) break;
        std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>::
        _M_realloc_insert<std::__cxx11::string_const&>(pvVar1,plVar43);
        uVar27 = uVar27 + 1;
        lVar46 = *(long *)(this + 0x3f8);
        if ((ulong)(*(long *)(this + 0x400) - lVar46 >> 5) <= uVar27) goto LAB_00199b70;
      }
      lVar28 = *(long *)(lVar46 + uVar27 * 0x20 + 8);
      *plVar43 = (long)(plVar43 + 2);
      lVar46 = *(long *)(lVar46 + uVar27 * 0x20);
      std::__cxx11::string::_M_construct<char*>(plVar43,lVar46,lVar46 + lVar28);
      uVar27 = uVar27 + 1;
      *(long *)(this + 0x418) = *(long *)(this + 0x418) + 0x20;
      lVar46 = *(long *)(this + 0x3f8);
    } while (uVar27 < (ulong)(*(long *)(this + 0x400) - lVar46 >> 5));
  }
LAB_00199b70:
  uVar27 = 0;
  lVar46 = *(long *)(this + 0x3e0);
  if (lVar46 != *(long *)(this + 1000)) {
    do {
      while( true ) {
        plVar43 = *(long **)(this + 0x418);
        if (plVar43 != *(long **)(this + 0x420)) break;
        std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>::
        _M_realloc_insert<std::__cxx11::string_const&>(pvVar1,plVar43);
        lVar46 = *(long *)this_00;
        uVar27 = uVar27 + 1;
        if ((ulong)(*(long *)(this + 1000) - lVar46 >> 5) <= uVar27) goto LAB_00199bf4;
      }
      lVar28 = *(long *)(lVar46 + uVar27 * 0x20 + 8);
      *plVar43 = (long)(plVar43 + 2);
      lVar46 = *(long *)(lVar46 + uVar27 * 0x20);
      std::__cxx11::string::_M_construct<char*>(plVar43,lVar46,lVar46 + lVar28);
      uVar27 = uVar27 + 1;
      *(long *)(this + 0x418) = *(long *)(this + 0x418) + 0x20;
      lVar46 = *(long *)this_00;
    } while (uVar27 < (ulong)(*(long *)(this + 1000) - lVar46 >> 5));
  }
LAB_00199bf4:
  uVar27 = 0;
  lVar46 = *(long *)(this + 0x3c8);
  if (*(long *)(this + 0x3d0) != lVar46) {
    do {
      while( true ) {
        plVar43 = *(long **)(this + 0x418);
        if (plVar43 != *(long **)(this + 0x420)) break;
        std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>::
        _M_realloc_insert<std::__cxx11::string_const&>(pvVar1,plVar43);
        uVar27 = uVar27 + 1;
        lVar46 = *(long *)(this + 0x3c8);
        if ((ulong)(*(long *)(this + 0x3d0) - lVar46 >> 5) <= uVar27) goto LAB_00199c84;
      }
      lVar28 = *(long *)(lVar46 + uVar27 * 0x20 + 8);
      *plVar43 = (long)(plVar43 + 2);
      lVar46 = *(long *)(lVar46 + uVar27 * 0x20);
      std::__cxx11::string::_M_construct<char*>(plVar43,lVar46,lVar46 + lVar28);
      uVar27 = uVar27 + 1;
      *(long *)(this + 0x418) = *(long *)(this + 0x418) + 0x20;
      lVar46 = *(long *)(this + 0x3c8);
    } while (uVar27 < (ulong)(*(long *)(this + 0x3d0) - lVar46 >> 5));
  }
LAB_00199c84:
  std::__ostream_insert<char,std::char_traits<char>>
            ((ostream *)&std::cout,"Joint names loaded from parameters:",0x23);
  std::endl<char,std::char_traits<char>>((ostream *)&std::cout);
  local_970 = (undefined1  [8])0x0;
  std::vector<double,std::allocator<double>>::_M_fill_assign
            ((vector<double,std::allocator<double>> *)(this + 0x710),
             *(long *)(this + 1000) - *(long *)(this + 0x3e0) >> 5,(double *)local_970);
  local_970 = (undefined1  [8])0x0;
  pKVar32 = (KeepLast *)local_970;
  std::vector<double,std::allocator<double>>::_M_fill_assign
            ((vector<double,std::allocator<double>> *)(this + 0x728),
             *(long *)(this + 0x400) - *(long *)(this + 0x3f8) >> 5,(double *)local_970);
  std::__cxx11::string::string<std::allocator<char>>
            (&local_810,"arm_supported_control_modes",(allocator *)pKVar32);
  rclcpp::Node::get_parameter((string *)this);
  pvVar12 = (vector *)rclcpp::Parameter::as_integer_array();
  std::vector<long,std::allocator<long>>::operator=
            ((vector<long,std::allocator<long>> *)paVar40,pvVar12);
  rclcpp::Parameter::~Parameter((Parameter *)&local_410);
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            (&local_810,"body_supported_control_modes",(allocator *)pKVar32);
  rclcpp::Node::get_parameter((string *)this);
  pvVar12 = (vector *)rclcpp::Parameter::as_integer_array();
  std::vector<long,std::allocator<long>>::operator=
            ((vector<long,std::allocator<long>> *)(this + 0x758),pvVar12);
  rclcpp::Parameter::~Parameter((Parameter *)&local_410);
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            (&local_810,"lift_supported_control_modes",(allocator *)pKVar32);
  rclcpp::Node::get_parameter((string *)this);
  pvVar12 = (vector *)rclcpp::Parameter::as_integer_array();
  std::vector<long,std::allocator<long>>::operator=
            ((vector<long,std::allocator<long>> *)(this + 0x770),pvVar12);
  rclcpp::Parameter::~Parameter((Parameter *)&local_410);
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  pMVar15 = operator_new(0x738);
  MarvinRobot::MarvinRobot(pMVar15);
  this_03 = *(MarvinRobot **)(this + 0x428);
  *(MarvinRobot **)(this + 0x428) = pMVar15;
  if (this_03 != (MarvinRobot *)0x0) {
    MarvinRobot::~MarvinRobot(this_03);
    operator_delete(this_03,0x738);
  }
  std::__cxx11::string::string<std::allocator<char>>(&local_810,"robot_ip",(allocator *)pKVar32);
  rclcpp::Node::get_parameter((string *)this);
  plVar43 = (long *)rclcpp::Parameter::as_string_abi_cxx11_();
  paVar40 = (allocator *)(*plVar43 + plVar43[1]);
  local_910[0] = local_900;
  std::__cxx11::string::_M_construct<char*>((string *)local_910);
  rclcpp::Parameter::~Parameter((Parameter *)&local_410);
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>(&local_810,"pd_cmd_cycle_time_ms",paVar40);
  rclcpp::Node::get_parameter((string *)this);
  uVar5 = rclcpp::Parameter::as_int();
  rclcpp::Parameter::~Parameter((Parameter *)&local_410);
  local_e88 = (allocator *)(ulong)uVar5;
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  if ((int)uVar5 < 1) {
    if ((g_rcutils_logging_initialized == '\0') &&
       (iVar6 = rcutils_logging_initialize(), iVar6 != 0)) {
      fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_ros2_control/src/marvin_robot_node.cpp:136] error initializing logging: "
             ,1,0x93,_stderr);
      rcutils_get_error_string(&local_810);
      rcutils_get_error_string((NodeOptions *)&local_410);
      sVar24 = strlen((char *)&local_410);
      fwrite(&local_810,1,sVar24,_stderr);
      fwrite("\n",1,1,_stderr);
      rcutils_reset_error();
    }
    rclcpp::Node::get_logger();
    uVar16 = 0;
    if (local_970 != (undefined1  [8])0x0) {
      uVar16 = *(undefined8 *)local_970;
    }
    cVar3 = rcutils_logging_logger_is_enabled_for(uVar16,0x1e);
    if (local_968 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_968);
    }
    local_e88 = (allocator *)0xa;
    if (cVar3 != '\0') {
      rclcpp::Node::get_logger();
      uVar16 = 0;
      if (local_970 != (undefined1  [8])0x0) {
        uVar16 = *(undefined8 *)local_970;
      }
      rcutils_log(&MarvinRobotNode()::__rcutils_logging_location,0x1e,uVar16,
                  "Invalid pd_cmd_cycle_time_ms %d, falling back to 10 ms",uVar5);
      if (local_968 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_968);
      }
      local_e88 = (allocator *)0xa;
    }
  }
  if ((g_rcutils_logging_initialized == '\0') && (iVar6 = rcutils_logging_initialize(), iVar6 != 0))
  {
    fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_ros2_control/src/marvin_robot_node.cpp:142] error initializing logging: "
           ,1,0x93,_stderr);
    rcutils_get_error_string(&local_810);
    rcutils_get_error_string((NodeOptions *)&local_410);
    sVar24 = strlen((char *)&local_410);
    fwrite(&local_810,1,sVar24,_stderr);
    fwrite("\n",1,1,_stderr);
    rcutils_reset_error();
  }
  rclcpp::Node::get_logger();
  uVar16 = 0;
  if (local_970 != (undefined1  [8])0x0) {
    uVar16 = *(undefined8 *)local_970;
  }
  cVar3 = rcutils_logging_logger_is_enabled_for(uVar16,0x14);
  if (local_968 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_968);
  }
  if (cVar3 != '\0') {
    rclcpp::Node::get_logger();
    uVar16 = 0;
    if (local_970 != (undefined1  [8])0x0) {
      uVar16 = *(undefined8 *)local_970;
    }
    rcutils_log(&MarvinRobotNode()::__rcutils_logging_location,0x14,uVar16,
                "PD command cycle time: %d ms",local_e88);
    if (local_968 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_968);
    }
  }
  paVar40 = local_e88;
  cVar3 = MarvinRobot::init(*(MarvinRobot **)(this + 0x428),(string *)local_910,(int)local_e88);
  if (cVar3 == '\0') {
    std::operator+("Failed to connect to the robot at ",(string *)local_910);
    if ((g_rcutils_logging_initialized == '\0') &&
       (iVar6 = rcutils_logging_initialize(), iVar6 != 0)) {
      fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_ros2_control/src/marvin_robot_node.cpp:150] error initializing logging: "
             ,1,0x93,_stderr);
      rcutils_get_error_string(&local_810);
      rcutils_get_error_string((NodeOptions *)&local_410);
      sVar24 = strlen((char *)&local_410);
      fwrite(&local_810,1,sVar24,_stderr);
      fwrite("\n",1,1,_stderr);
      rcutils_reset_error();
    }
    rclcpp::Node::get_logger();
    uVar16 = 0;
    if (local_970 != (undefined1  [8])0x0) {
      uVar16 = *(undefined8 *)local_970;
    }
    cVar3 = rcutils_logging_logger_is_enabled_for(uVar16,0x32);
    if (local_968 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_968);
    }
    if (cVar3 != '\0') {
      rclcpp::Node::get_logger();
      uVar16 = 0;
      if (local_970 != (undefined1  [8])0x0) {
        uVar16 = *(undefined8 *)local_970;
      }
      rcutils_log(&MarvinRobotNode()::__rcutils_logging_location,0x32,uVar16,&DAT_001af6c8,local_860
                 );
      if (local_968 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_968);
      }
    }
    pMVar15 = *(MarvinRobot **)(this + 0x428);
    *(undefined8 *)(this + 0x428) = 0;
    if (pMVar15 != (MarvinRobot *)0x0) {
      MarvinRobot::~MarvinRobot(pMVar15);
      operator_delete(pMVar15,0x738);
    }
    prVar25 = (runtime_error *)__cxa_allocate_exception(0x10);
    std::runtime_error::runtime_error(prVar25,(string *)&local_860);
                    /* WARNING: Subroutine does not return */
    __cxa_throw(prVar25,&std::runtime_error::typeinfo,std::runtime_error::~runtime_error);
  }
  if ((g_rcutils_logging_initialized == '\0') && (iVar6 = rcutils_logging_initialize(), iVar6 != 0))
  {
    fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_ros2_control/src/marvin_robot_node.cpp:145] error initializing logging: "
           ,1,0x93,_stderr);
    rcutils_get_error_string(&local_810);
    rcutils_get_error_string((NodeOptions *)&local_410);
    sVar24 = strlen((char *)&local_410);
    fwrite(&local_810,1,sVar24,_stderr);
    paVar40 = (allocator *)0x1;
    fwrite("\n",1,1,_stderr);
    rcutils_reset_error();
  }
  rclcpp::Node::get_logger();
  uVar16 = 0;
  if (local_970 != (undefined1  [8])0x0) {
    uVar16 = *(undefined8 *)local_970;
  }
  cVar3 = rcutils_logging_logger_is_enabled_for(uVar16,0x14);
  if (local_968 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_968);
  }
  if (cVar3 != '\0') {
    rclcpp::Node::get_logger();
    paVar40 = (allocator *)0x0;
    if (local_970 != (undefined1  [8])0x0) {
      paVar40 = *(allocator **)local_970;
    }
    rcutils_log(&MarvinRobotNode()::__rcutils_logging_location,0x14,paVar40,
                "Robot successfully connected.");
    if (local_968 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_968);
    }
  }
  std::__cxx11::string::string<std::allocator<char>>(&local_810,"robot_type",paVar40);
  rclcpp::Node::get_parameter((string *)this);
  rclcpp::Parameter::as_string_abi_cxx11_();
  std::__cxx11::string::_M_assign((string *)(this + 0xbe0));
  rclcpp::Parameter::~Parameter((Parameter *)&local_410);
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>(&local_810,"publish_cmd_pos_debug",paVar40);
  rclcpp::Node::get_parameter((string *)this);
  MVar4 = (MarvinRobotNode)rclcpp::Parameter::as_bool();
  this[0xbda] = MVar4;
  rclcpp::Parameter::~Parameter((Parameter *)&local_410);
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>(&local_810,"check_cmd_timestamp",paVar40);
  rclcpp::Node::get_parameter((string *)this);
  MVar4 = (MarvinRobotNode)rclcpp::Parameter::as_bool();
  this[0xbdb] = MVar4;
  rclcpp::Parameter::~Parameter((Parameter *)&local_410);
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  auVar48 = MarvinRobot::GetSDKVersion();
  *(int *)(this + 0xc00) = auVar48._0_4_;
  format_version_abi_cxx11_(auVar48._0_8_,auVar48._8_4_);
  std::__cxx11::string::operator=(psVar18,&local_810);
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  auVar48 = MarvinRobot::GetControllerVersion();
  *(int *)(this + 0xc28) = auVar48._0_4_;
  format_version_abi_cxx11_(auVar48._0_8_,auVar48._8_4_);
  std::__cxx11::string::operator=((string *)(this + 0xc30),(string *)&local_410);
  if (local_410 != &local_400) {
    operator_delete(local_410,(ulong)(local_400 + 1));
  }
  if (((int)(*(uint *)(this + 0xc00) | *(uint *)(this + 0xc28)) < 0) ||
     (((*(uint *)(this + 0xc00) ^ *(uint *)(this + 0xc28)) & 0xffff00) != 0)) {
    std::operator+("Gento SDK/controller version mismatch: SDK ",psVar18);
    std::operator+((string *)&local_410,", controller ");
    puVar9 = (undefined8 *)
             std::__cxx11::string::_M_append((char *)&local_810,*(ulong *)(this + 0xc30));
    if ((long *)*puVar9 == puVar9 + 2) {
      local_850 = puVar9[2];
      local_848 = puVar9[3];
      local_860 = &local_850;
    }
    else {
      local_850 = puVar9[2];
      local_860 = (long *)*puVar9;
    }
    local_858 = puVar9[1];
    *puVar9 = puVar9 + 2;
    puVar9[1] = 0;
    *(undefined1 *)(puVar9 + 2) = 0;
    puVar30 = (undefined1 *)
              CONCAT17(uStack_809,
                       CONCAT16(uStack_80a,
                                CONCAT15(uStack_80b,
                                         CONCAT14(uStack_80c,
                                                  CONCAT13(uStack_80d,
                                                           CONCAT12(uStack_80e,
                                                                    CONCAT11(uStack_80f,local_810)))
                                                 ))));
    if (puVar30 != &local_800) {
      operator_delete(puVar30,CONCAT17(uStack_7f9,
                                       CONCAT16(uStack_7fa,
                                                CONCAT15(uStack_7fb,
                                                         CONCAT14(uStack_7fc,
                                                                  CONCAT13(uStack_7fd,
                                                                           CONCAT12(uStack_7fe,
                                                                                    CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
    }
    if (local_410 != &local_400) {
      operator_delete(local_410,(ulong)(local_400 + 1));
    }
    if ((g_rcutils_logging_initialized == '\0') &&
       (iVar6 = rcutils_logging_initialize(), iVar6 != 0)) {
      fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_ros2_control/src/marvin_robot_node.cpp:166] error initializing logging: "
             ,1,0x93,_stderr);
      rcutils_get_error_string(&local_810);
      rcutils_get_error_string((NodeOptions *)&local_410);
      sVar24 = strlen((char *)&local_410);
      fwrite(&local_810,1,sVar24,_stderr);
      fwrite("\n",1,1,_stderr);
      rcutils_reset_error();
    }
    rclcpp::Node::get_logger();
    uVar16 = 0;
    if (local_970 != (undefined1  [8])0x0) {
      uVar16 = *(undefined8 *)local_970;
    }
    cVar3 = rcutils_logging_logger_is_enabled_for(uVar16,0x32);
    if (local_968 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_968);
    }
    if (cVar3 != '\0') {
      rclcpp::Node::get_logger();
      uVar16 = 0;
      if (local_970 != (undefined1  [8])0x0) {
        uVar16 = *(undefined8 *)local_970;
      }
      rcutils_log(&MarvinRobotNode()::__rcutils_logging_location,0x32,uVar16,&DAT_001af6c8,local_860
                 );
      if (local_968 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_968);
      }
    }
    pMVar15 = *(MarvinRobot **)(this + 0x428);
    *(undefined8 *)(this + 0x428) = 0;
    if (pMVar15 != (MarvinRobot *)0x0) {
      MarvinRobot::~MarvinRobot(pMVar15);
      operator_delete(pMVar15,0x738);
    }
    prVar25 = (runtime_error *)__cxa_allocate_exception(0x10);
    std::runtime_error::runtime_error(prVar25,(string *)&local_860);
                    /* WARNING: Subroutine does not return */
    __cxa_throw(prVar25,&std::runtime_error::typeinfo,std::runtime_error::~runtime_error);
  }
  if ((g_rcutils_logging_initialized == '\0') && (iVar6 = rcutils_logging_initialize(), iVar6 != 0))
  {
    fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_ros2_control/src/marvin_robot_node.cpp:170] error initializing logging: "
           ,1,0x93,_stderr);
    rcutils_get_error_string(&local_810);
    rcutils_get_error_string((NodeOptions *)&local_410);
    sVar24 = strlen((char *)&local_410);
    fwrite(&local_810,1,sVar24,_stderr);
    fwrite("\n",1,1,_stderr);
    rcutils_reset_error();
  }
  rclcpp::Node::get_logger();
  uVar16 = 0;
  if (local_970 != (undefined1  [8])0x0) {
    uVar16 = *(undefined8 *)local_970;
  }
  cVar3 = rcutils_logging_logger_is_enabled_for(uVar16,0x14);
  if (local_968 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_968);
  }
  if (cVar3 != '\0') {
    rclcpp::Node::get_logger();
    uVar16 = 0;
    if (local_970 != (undefined1  [8])0x0) {
      uVar16 = *(undefined8 *)local_970;
    }
    pPVar44 = (PublisherOptionsWithAllocator *)(ulong)*(uint *)(this + 0xc00);
    rcutils_log(&MarvinRobotNode()::__rcutils_logging_location,0x14,uVar16,
                "Robot info initialized: type=%s, sdk_version=%d (%s), controller_version=%d (%s)",
                *(undefined8 *)(this + 0xbe0),pPVar44,*(undefined8 *)(this + 0xc08),
                *(undefined4 *)(this + 0xc28),*(undefined8 *)(this + 0xc30));
    if (local_968 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_968);
    }
  }
  if ((g_rcutils_logging_initialized == '\0') && (iVar6 = rcutils_logging_initialize(), iVar6 != 0))
  {
    fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_ros2_control/src/marvin_robot_node.cpp:178] error initializing logging: "
           ,1,0x93,_stderr);
    rcutils_get_error_string(&local_810);
    rcutils_get_error_string((NodeOptions *)&local_410);
    sVar24 = strlen((char *)&local_410);
    fwrite(&local_810,1,sVar24,_stderr);
    fwrite("\n",1,1,_stderr);
    rcutils_reset_error();
  }
  rclcpp::Node::get_logger();
  uVar16 = 0;
  if (local_970 != (undefined1  [8])0x0) {
    uVar16 = *(undefined8 *)local_970;
  }
  cVar3 = rcutils_logging_logger_is_enabled_for(uVar16,0x14);
  if (local_968 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_968);
  }
  if (cVar3 != '\0') {
    rclcpp::Node::get_logger();
    uVar16 = 0;
    if (local_970 != (undefined1  [8])0x0) {
      uVar16 = *(undefined8 *)local_970;
    }
    pcVar10 = "enabled";
    if (this[0xbda] == (MarvinRobotNode)0x0) {
      pcVar10 = "disabled";
    }
    rcutils_log(&MarvinRobotNode()::__rcutils_logging_location,0x14,uVar16,
                "CMD_Joint_Pos debug publisher: %s",pcVar10);
    if (local_968 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_968);
    }
  }
  if ((g_rcutils_logging_initialized == '\0') && (iVar6 = rcutils_logging_initialize(), iVar6 != 0))
  {
    fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_ros2_control/src/marvin_robot_node.cpp:182] error initializing logging: "
           ,1,0x93,_stderr);
    rcutils_get_error_string(&local_810);
    rcutils_get_error_string((NodeOptions *)&local_410);
    sVar24 = strlen((char *)&local_410);
    fwrite(&local_810,1,sVar24,_stderr);
    fwrite("\n",1,1,_stderr);
    rcutils_reset_error();
  }
  rclcpp::Node::get_logger();
  uVar16 = 0;
  if (local_970 != (undefined1  [8])0x0) {
    uVar16 = *(undefined8 *)local_970;
  }
  cVar3 = rcutils_logging_logger_is_enabled_for(uVar16,0x14);
  if (local_968 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_968);
  }
  if (cVar3 != '\0') {
    rclcpp::Node::get_logger();
    uVar16 = 0;
    if (local_970 != (undefined1  [8])0x0) {
      uVar16 = *(undefined8 *)local_970;
    }
    pcVar10 = "enabled";
    if (this[0xbdb] == (MarvinRobotNode)0x0) {
      pcVar10 = "disabled";
    }
    rcutils_log(&MarvinRobotNode()::__rcutils_logging_location,0x14,uVar16,
                "Joint command timestamp check: %s",pcVar10);
    if (local_968 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_968);
    }
  }
  paVar40 = (allocator *)(ulong)(byte)this[0x78b];
  MarvinRobot::SetActiveComponents
            (*(MarvinRobot **)(this + 0x428),(bool)this[0x78a],(bool)this[0x78b],(bool)this[0x78c],
             (bool)this[0x78d]);
  MarvinRobot::ClearFault(*(MarvinRobot **)(this + 0x428));
  pMVar15 = *(MarvinRobot **)(this + 0x428);
  std::__cxx11::string::string<std::allocator<char>>(&local_810,"mode1_targets",paVar40);
  rclcpp::Node::get_parameter((string *)this);
  pvVar12 = (vector *)rclcpp::Parameter::as_integer_array();
  MarvinRobot::SetModeTargets(pMVar15,1,pvVar12);
  rclcpp::Parameter::~Parameter((Parameter *)&local_410);
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  pMVar15 = *(MarvinRobot **)(this + 0x428);
  std::__cxx11::string::string<std::allocator<char>>
            (&local_810,"mode3_targets",(allocator *)pvVar12);
  rclcpp::Node::get_parameter((string *)this);
  pvVar12 = (vector *)rclcpp::Parameter::as_integer_array();
  MarvinRobot::SetModeTargets(pMVar15,3,pvVar12);
  rclcpp::Parameter::~Parameter((Parameter *)&local_410);
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  MarvinRobot::SetMode(*(MarvinRobot **)(this + 0x428),0);
  std::__cxx11::string::string<std::allocator<char>>(&local_810,"left_pd.k",(allocator *)pvVar12);
  rclcpp::Node::get_parameter((string *)this);
  pvVar11 = (vector *)rclcpp::Parameter::as_double_array();
  std::vector<double,std::allocator<double>>::vector
            ((vector<double,std::allocator<double>> *)local_b08,pvVar11);
  rclcpp::Parameter::~Parameter((Parameter *)&local_410);
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>(&local_810,"left_pd.d",(allocator *)pvVar12);
  rclcpp::Node::get_parameter((string *)this);
  pvVar11 = (vector *)rclcpp::Parameter::as_double_array();
  std::vector<double,std::allocator<double>>::vector
            ((vector<double,std::allocator<double>> *)local_af0,pvVar11);
  rclcpp::Parameter::~Parameter((Parameter *)&local_410);
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>(&local_810,"right_pd.k",(allocator *)pvVar12);
  rclcpp::Node::get_parameter((string *)this);
  pvVar11 = (vector *)rclcpp::Parameter::as_double_array();
  std::vector<double,std::allocator<double>>::vector
            ((vector<double,std::allocator<double>> *)local_ad8,pvVar11);
  rclcpp::Parameter::~Parameter((Parameter *)&local_410);
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>(&local_810,"right_pd.d",(allocator *)pvVar12);
  rclcpp::Node::get_parameter((string *)this);
  pvVar11 = (vector *)rclcpp::Parameter::as_double_array();
  std::vector<double,std::allocator<double>>::vector
            ((vector<double,std::allocator<double>> *)local_ac0,pvVar11);
  rclcpp::Parameter::~Parameter((Parameter *)&local_410);
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>(&local_810,"body_pd.k",(allocator *)pvVar12);
  rclcpp::Node::get_parameter((string *)this);
  pvVar11 = (vector *)rclcpp::Parameter::as_double_array();
  std::vector<double,std::allocator<double>>::vector
            ((vector<double,std::allocator<double>> *)local_aa8,pvVar11);
  rclcpp::Parameter::~Parameter((Parameter *)&local_410);
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>(&local_810,"body_pd.d",(allocator *)pvVar12);
  rclcpp::Node::get_parameter((string *)this);
  pvVar11 = (vector *)rclcpp::Parameter::as_double_array();
  std::vector<double,std::allocator<double>>::vector
            ((vector<double,std::allocator<double>> *)local_a90,pvVar11);
  rclcpp::Parameter::~Parameter((Parameter *)&local_410);
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>(&local_810,"speed_ratio",(allocator *)pvVar12);
  rclcpp::Node::get_parameter((string *)this);
  iVar6 = rclcpp::Parameter::as_int();
  rclcpp::Parameter::~Parameter((Parameter *)&local_410);
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>(&local_810,"accel_ratio",(allocator *)pvVar12);
  rclcpp::Node::get_parameter((string *)this);
  uVar5 = rclcpp::Parameter::as_int();
  rclcpp::Parameter::~Parameter((Parameter *)&local_410);
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  if ((g_rcutils_logging_initialized == '\0') && (iVar7 = rcutils_logging_initialize(), iVar7 != 0))
  {
    fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_ros2_control/src/marvin_robot_node.cpp:200] error initializing logging: "
           ,1,0x93,_stderr);
    rcutils_get_error_string(&local_810);
    rcutils_get_error_string((NodeOptions *)&local_410);
    sVar24 = strlen((char *)&local_410);
    fwrite(&local_810,1,sVar24,_stderr);
    fwrite("\n",1,1,_stderr);
    rcutils_reset_error();
  }
  rclcpp::Node::get_logger();
  uVar16 = 0;
  if (local_970 != (undefined1  [8])0x0) {
    uVar16 = *(undefined8 *)local_970;
  }
  cVar3 = rcutils_logging_logger_is_enabled_for(uVar16,0x14);
  if (local_968 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_968);
  }
  if (cVar3 != '\0') {
    rclcpp::Node::get_logger();
    uVar16 = 0;
    if (local_970 != (undefined1  [8])0x0) {
      uVar16 = *(undefined8 *)local_970;
    }
    rcutils_log(&MarvinRobotNode()::__rcutils_logging_location,0x14,uVar16,"speed ratio %d",iVar6);
    if (local_968 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_968);
    }
  }
  if ((g_rcutils_logging_initialized == '\0') && (iVar7 = rcutils_logging_initialize(), iVar7 != 0))
  {
    fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_ros2_control/src/marvin_robot_node.cpp:201] error initializing logging: "
           ,1,0x93,_stderr);
    rcutils_get_error_string(&local_810);
    rcutils_get_error_string((NodeOptions *)&local_410);
    sVar24 = strlen((char *)&local_410);
    fwrite(&local_810,1,sVar24,_stderr);
    fwrite("\n",1,1,_stderr);
    rcutils_reset_error();
  }
  rclcpp::Node::get_logger();
  uVar16 = 0;
  if (local_970 != (undefined1  [8])0x0) {
    uVar16 = *(undefined8 *)local_970;
  }
  cVar3 = rcutils_logging_logger_is_enabled_for(uVar16,0x14);
  if (local_968 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_968);
  }
  if (cVar3 != '\0') {
    rclcpp::Node::get_logger();
    uVar16 = 0;
    if (local_970 != (undefined1  [8])0x0) {
      uVar16 = *(undefined8 *)local_970;
    }
    rcutils_log(&MarvinRobotNode()::__rcutils_logging_location,0x14,uVar16,"acc ratio %d",uVar5);
    if (local_968 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_968);
    }
  }
  MarvinRobot::SetKDA(*(MarvinRobot **)(this + 0x428),(vector *)local_b08,(vector *)local_af0);
  MarvinRobot::SetKDB(*(MarvinRobot **)(this + 0x428),(vector *)local_ad8,(vector *)local_ac0);
  if ((this[0x78c] != (MarvinRobotNode)0x0) || (this[0x78d] != (MarvinRobotNode)0x0)) {
    MarvinRobot::SetKDL(*(MarvinRobot **)(this + 0x428),(vector *)local_aa8,(vector *)local_a90);
  }
  paVar40 = (allocator *)0x64;
  MarvinRobot::set_speed_arm(*(MarvinRobot **)(this + 0x428),100,100);
  if ((this[0x78c] != (MarvinRobotNode)0x0) || (this[0x78d] != (MarvinRobotNode)0x0)) {
    paVar40 = (allocator *)(ulong)uVar5;
    MarvinRobot::set_speed_body(*(MarvinRobot **)(this + 0x428),iVar6,uVar5);
  }
  if (this[0x78b] != (MarvinRobotNode)0x0) {
    paVar40 = (allocator *)0x64;
    MarvinRobot::set_speed_head(*(MarvinRobot **)(this + 0x428),100,100);
  }
  std::__cxx11::string::string<std::allocator<char>>(&local_810,"left_tool",paVar40);
  rclcpp::Node::get_parameter((string *)this);
  pvVar12 = (vector *)rclcpp::Parameter::as_double_array();
  std::vector<double,std::allocator<double>>::vector
            ((vector<double,std::allocator<double>> *)&local_a78,pvVar12);
  rclcpp::Parameter::~Parameter((Parameter *)&local_410);
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>(&local_810,"right_tool",paVar40);
  rclcpp::Node::get_parameter((string *)this);
  pvVar12 = (vector *)rclcpp::Parameter::as_double_array();
  std::vector<double,std::allocator<double>>::vector
            ((vector<double,std::allocator<double>> *)&local_a60,pvVar12);
  rclcpp::Parameter::~Parameter((Parameter *)&local_410);
  puVar30 = (undefined1 *)
            CONCAT17(uStack_809,
                     CONCAT16(uStack_80a,
                              CONCAT15(uStack_80b,
                                       CONCAT14(uStack_80c,
                                                CONCAT13(uStack_80d,
                                                         CONCAT12(uStack_80e,
                                                                  CONCAT11(uStack_80f,local_810)))))
                             ));
  if (puVar30 != &local_800) {
    operator_delete(puVar30,CONCAT17(uStack_7f9,
                                     CONCAT16(uStack_7fa,
                                              CONCAT15(uStack_7fb,
                                                       CONCAT14(uStack_7fc,
                                                                CONCAT13(uStack_7fd,
                                                                         CONCAT12(uStack_7fe,
                                                                                  CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
  }
  puVar9 = local_a60;
  if ((local_a70 - (long)local_a78 == 0x50) && ((long)local_a58 - (long)local_a60 == 0x50)) {
    local_8b0 = (double *)*local_a78;
    local_8a8 = local_a78[1];
    local_8a0 = (double)local_a78[2];
    local_898 = local_a78[3];
    local_890 = local_a78[4];
    local_888 = local_a78[5];
    local_880 = local_a78[6];
    local_878 = local_a78[7];
    local_870 = local_a78[8];
    local_868 = local_a78[9];
    local_860 = (long *)*local_a60;
    local_858 = local_a60[1];
    local_850 = local_a60[2];
    local_848 = local_a60[3];
    local_840 = local_a60[4];
    local_838 = local_a60[5];
    local_830 = local_a60[6];
    local_828 = local_a60[7];
    local_820 = local_a60[8];
    local_818 = local_a60[9];
    cVar3 = MarvinRobot::init_tool_dyna
                      (*(MarvinRobot **)(this + 0x428),(double *)&local_8b0,(double *)&local_860);
    if (cVar3 == '\0') {
      prVar25 = (runtime_error *)__cxa_allocate_exception(0x10);
      std::runtime_error::runtime_error
                (prVar25,"Failed to apply left/right tool dynamics to the controller");
                    /* WARNING: Subroutine does not return */
      __cxa_throw(prVar25,&std::runtime_error::typeinfo,std::runtime_error::~runtime_error);
    }
    if ((g_rcutils_logging_initialized == '\0') &&
       (iVar6 = rcutils_logging_initialize(), iVar6 != 0)) {
      fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_ros2_control/src/marvin_robot_node.cpp:229] error initializing logging: "
             ,1,0x93,_stderr);
      rcutils_get_error_string(&local_810);
      rcutils_get_error_string((NodeOptions *)&local_410);
      sVar24 = strlen((char *)&local_410);
      fwrite(&local_810,1,sVar24,_stderr);
      fwrite("\n",1,1,_stderr);
      rcutils_reset_error();
    }
    rclcpp::Node::get_logger();
    uVar16 = 0;
    if (local_970 != (undefined1  [8])0x0) {
      uVar16 = *(undefined8 *)local_970;
    }
    cVar3 = rcutils_logging_logger_is_enabled_for(uVar16,0x14);
    if (local_968 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_968);
    }
    if (cVar3 != '\0') {
      rclcpp::Node::get_logger();
      uVar16 = 0;
      if (local_970 != (undefined1  [8])0x0) {
        uVar16 = *(undefined8 *)local_970;
      }
      rcutils_log(*local_a78,*puVar9,&MarvinRobotNode()::__rcutils_logging_location,0x14,uVar16,
                  "Tool dynamics applied: left mass=%.3f, right mass=%.3f");
      if (local_968 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_968);
      }
    }
    local_b40 = (void *)0x0;
    local_b38 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    local_b20 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    local_970 = (undefined1  [8])timer_ctrl_callback;
    local_968 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    local_960 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)this;
    std::__shared_count<(__gnu_cxx::_Lock_policy)2>::__shared_count
              ((__shared_count<(__gnu_cxx::_Lock_policy)2> *)&local_b18,(__shared_count *)&local_b38
              );
    paVar40 = (allocator *)&local_b20;
    rclcpp::
    create_wall_timer<long,std::ratio<1l,1000l>,std::_Bind<void(MarvinRobotNode::*(MarvinRobotNode*))()>>
              ((rclcpp *)&local_d70,(long)(int)local_e88,(KeepLast *)local_970,
               (allocator *)&local_b20,*(undefined8 *)(this + 0x18),*(undefined8 *)(this + 0x48));
    if (local_b18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_b18);
    }
    p_Var21 = p_Stack_d68;
    uVar16 = local_d70;
    local_d70 = 0;
    p_Stack_d68 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    p_Var17 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x438);
    *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x438) = p_Var21;
    *(undefined8 *)(this + 0x430) = uVar16;
    if ((p_Var17 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
       (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var17),
       p_Stack_d68 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_d68);
    }
    if (local_b38 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_b38);
    }
    std::__cxx11::string::string<std::allocator<char>>(psVar36,"joint_states",paVar40);
    rclcpp::QoS::QoS((QoS *)local_970,10);
    rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)&local_410);
    uStack_320 = 0;
    local_328 = 0;
    uStack_310 = 0;
    local_318 = 0;
    uStack_300 = 0;
    local_308 = 0;
    psVar18 = (string *)rclcpp::Node::get_sub_namespace_abi_cxx11_();
    rclcpp::extend_name_with_sub_namespace((rclcpp *)psVar36,psVar18,(string *)paVar40);
    psVar18 = &local_810;
    rclcpp::detail::
    create_publisher<sensor_msgs::msg::JointState_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<sensor_msgs::msg::JointState_<std::allocator<void>>,std::allocator<void>>,rclcpp::Node,rclcpp::Node>
              ((detail *)this,(Node *)this,(Node *)&local_810,(string *)local_970,(QoS *)&local_410,
               pPVar44);
    puVar30 = (undefined1 *)
              CONCAT17(uStack_809,
                       CONCAT16(uStack_80a,
                                CONCAT15(uStack_80b,
                                         CONCAT14(uStack_80c,
                                                  CONCAT13(uStack_80d,
                                                           CONCAT12(uStack_80e,
                                                                    CONCAT11(uStack_80f,local_810)))
                                                 ))));
    if (puVar30 != &local_800) {
      operator_delete(puVar30,CONCAT17(uStack_7f9,
                                       CONCAT16(uStack_7fa,
                                                CONCAT15(uStack_7fb,
                                                         CONCAT14(uStack_7fc,
                                                                  CONCAT13(uStack_7fd,
                                                                           CONCAT12(uStack_7fe,
                                                                                    CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
    }
    p_Var21 = p_Stack_d58;
    uVar16 = local_d60;
    local_d60 = 0;
    p_Stack_d58 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    p_Var17 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x478);
    *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x478) = p_Var21;
    *(undefined8 *)(this + 0x470) = uVar16;
    if ((p_Var17 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
       (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var17),
       p_Stack_d58 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_d58);
    }
    rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
              ((PublisherOptionsWithAllocator<std::allocator<void>> *)&local_410);
    if (local_8d0[0] != local_8c0) {
      operator_delete(local_8d0[0],local_8c0[0] + 1);
    }
    std::__cxx11::string::string<std::allocator<char>>
              (psVar36,"info/joint_feedback",(allocator *)psVar18);
    rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)&local_410);
    uStack_320 = 0;
    local_328 = 0;
    uStack_310 = 0;
    local_318 = 0;
    uStack_300 = 0;
    local_308 = 0;
    psVar19 = (string *)rclcpp::Node::get_sub_namespace_abi_cxx11_();
    rclcpp::extend_name_with_sub_namespace((rclcpp *)psVar36,psVar19,psVar18);
    psVar18 = &local_810;
    rclcpp::detail::
    create_publisher<marvin_msgs::msg::Jointfeedback_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<marvin_msgs::msg::Jointfeedback_<std::allocator<void>>,std::allocator<void>>,rclcpp::Node,rclcpp::Node>
              ((detail *)this,(Node *)this,(Node *)&local_810,(string *)aSStack_a20,
               (QoS *)&local_410,pPVar44);
    puVar30 = (undefined1 *)
              CONCAT17(uStack_809,
                       CONCAT16(uStack_80a,
                                CONCAT15(uStack_80b,
                                         CONCAT14(uStack_80c,
                                                  CONCAT13(uStack_80d,
                                                           CONCAT12(uStack_80e,
                                                                    CONCAT11(uStack_80f,local_810)))
                                                 ))));
    if (puVar30 != &local_800) {
      operator_delete(puVar30,CONCAT17(uStack_7f9,
                                       CONCAT16(uStack_7fa,
                                                CONCAT15(uStack_7fb,
                                                         CONCAT14(uStack_7fc,
                                                                  CONCAT13(uStack_7fd,
                                                                           CONCAT12(uStack_7fe,
                                                                                    CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
    }
    p_Var21 = p_Stack_d48;
    uVar16 = local_d50;
    local_d50 = 0;
    p_Stack_d48 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    p_Var17 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x548);
    *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x548) = p_Var21;
    *(undefined8 *)(this + 0x540) = uVar16;
    if ((p_Var17 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
       (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var17),
       p_Stack_d48 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_d48);
    }
    rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
              ((PublisherOptionsWithAllocator<std::allocator<void>> *)&local_410);
    if (local_8d0[0] != local_8c0) {
      operator_delete(local_8d0[0],local_8c0[0] + 1);
    }
    std::__cxx11::string::string<std::allocator<char>>(psVar36,"info/imu0",(allocator *)psVar18);
    rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)&local_410);
    uStack_320 = 0;
    local_328 = 0;
    uStack_310 = 0;
    local_318 = 0;
    uStack_300 = 0;
    local_308 = 0;
    psVar19 = (string *)rclcpp::Node::get_sub_namespace_abi_cxx11_();
    rclcpp::extend_name_with_sub_namespace((rclcpp *)psVar36,psVar19,psVar18);
    psVar18 = &local_810;
    rclcpp::detail::
    create_publisher<sensor_msgs::msg::Imu_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<sensor_msgs::msg::Imu_<std::allocator<void>>,std::allocator<void>>,rclcpp::Node,rclcpp::Node>
              ((detail *)this,(Node *)this,(Node *)&local_810,(string *)aSStack_a20,
               (QoS *)&local_410,pPVar44);
    puVar30 = (undefined1 *)
              CONCAT17(uStack_809,
                       CONCAT16(uStack_80a,
                                CONCAT15(uStack_80b,
                                         CONCAT14(uStack_80c,
                                                  CONCAT13(uStack_80d,
                                                           CONCAT12(uStack_80e,
                                                                    CONCAT11(uStack_80f,local_810)))
                                                 ))));
    if (puVar30 != &local_800) {
      operator_delete(puVar30,CONCAT17(uStack_7f9,
                                       CONCAT16(uStack_7fa,
                                                CONCAT15(uStack_7fb,
                                                         CONCAT14(uStack_7fc,
                                                                  CONCAT13(uStack_7fd,
                                                                           CONCAT12(uStack_7fe,
                                                                                    CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
    }
    p_Var21 = p_Stack_d38;
    uVar16 = local_d40;
    local_d40 = 0;
    p_Stack_d38 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    p_Var17 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x488);
    *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x488) = p_Var21;
    *(undefined8 *)(this + 0x480) = uVar16;
    if ((p_Var17 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
       (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var17),
       p_Stack_d38 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_d38);
    }
    rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
              ((PublisherOptionsWithAllocator<std::allocator<void>> *)&local_410);
    if (local_8d0[0] != local_8c0) {
      operator_delete(local_8d0[0],local_8c0[0] + 1);
    }
    std::__cxx11::string::string<std::allocator<char>>
              (psVar36,"info/joint_temperatures",(allocator *)psVar18);
    rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)&local_410);
    uStack_320 = 0;
    local_328 = 0;
    uStack_310 = 0;
    local_318 = 0;
    uStack_300 = 0;
    local_308 = 0;
    psVar19 = (string *)rclcpp::Node::get_sub_namespace_abi_cxx11_();
    rclcpp::extend_name_with_sub_namespace((rclcpp *)psVar36,psVar19,psVar18);
    rclcpp::detail::
    create_publisher<marvin_msgs::msg::JointTemperatures_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<marvin_msgs::msg::JointTemperatures_<std::allocator<void>>,std::allocator<void>>,rclcpp::Node,rclcpp::Node>
              ((detail *)this,(Node *)this,(Node *)&local_810,(string *)aSStack_a20,
               (QoS *)&local_410,pPVar44);
    puVar30 = (undefined1 *)
              CONCAT17(uStack_809,
                       CONCAT16(uStack_80a,
                                CONCAT15(uStack_80b,
                                         CONCAT14(uStack_80c,
                                                  CONCAT13(uStack_80d,
                                                           CONCAT12(uStack_80e,
                                                                    CONCAT11(uStack_80f,local_810)))
                                                 ))));
    if (puVar30 != &local_800) {
      operator_delete(puVar30,CONCAT17(uStack_7f9,
                                       CONCAT16(uStack_7fa,
                                                CONCAT15(uStack_7fb,
                                                         CONCAT14(uStack_7fc,
                                                                  CONCAT13(uStack_7fd,
                                                                           CONCAT12(uStack_7fe,
                                                                                    CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
    }
    p_Var21 = p_Stack_d28;
    uVar16 = local_d30;
    local_d30 = 0;
    p_Stack_d28 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    p_Var17 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x558);
    *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x558) = p_Var21;
    *(undefined8 *)(this + 0x550) = uVar16;
    if ((p_Var17 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
       (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var17),
       p_Stack_d28 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_d28);
    }
    rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
              ((PublisherOptionsWithAllocator<std::allocator<void>> *)&local_410);
    if (local_8d0[0] != local_8c0) {
      operator_delete(local_8d0[0],local_8c0[0] + 1);
    }
    local_b40 = (void *)0x0;
    local_b38 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    local_b20 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    local_970 = (undefined1  [8])PublishJointTemperatures;
    local_968 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    local_960 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)this;
    std::__shared_count<(__gnu_cxx::_Lock_policy)2>::__shared_count
              ((__shared_count<(__gnu_cxx::_Lock_policy)2> *)&local_b18,(__shared_count *)&local_b38
              );
    paVar40 = (allocator *)&local_b20;
    rclcpp::
    create_wall_timer<long,std::ratio<1l,1l>,std::_Bind<void(MarvinRobotNode::*(MarvinRobotNode*))()>>
              ((rclcpp *)&local_d20,1,(KeepLast *)local_970,(allocator *)&local_b20,
               *(undefined8 *)(this + 0x18),*(undefined8 *)(this + 0x48));
    if (local_b18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_b18);
    }
    p_Var21 = p_Stack_d18;
    uVar16 = local_d20;
    local_d20 = 0;
    p_Stack_d18 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    p_Var17 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x468);
    *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x468) = p_Var21;
    *(undefined8 *)(this + 0x460) = uVar16;
    if ((p_Var17 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
       (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var17),
       p_Stack_d18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_d18);
    }
    if (local_b38 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_b38);
    }
    std::__cxx11::string::string<std::allocator<char>>
              (&local_810,"info/controller_cmd_pos_A",paVar40);
    rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)&local_410);
    uStack_320 = 0;
    local_328 = 0;
    uStack_310 = 0;
    local_318 = 0;
    uStack_300 = 0;
    local_308 = 0;
    pSVar41 = aSStack_a20;
    rclcpp::Node::
    create_publisher<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>>>
              ((string *)this,(QoS *)&local_810,(PublisherOptionsWithAllocator *)aSStack_a20);
    p_Var21 = p_Stack_d08;
    uVar16 = local_d10;
    local_d10 = 0;
    p_Stack_d08 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    p_Var17 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x588);
    *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x588) = p_Var21;
    *(undefined8 *)(this + 0x580) = uVar16;
    if ((p_Var17 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
       (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var17),
       p_Stack_d08 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_d08);
    }
    rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
              ((PublisherOptionsWithAllocator<std::allocator<void>> *)&local_410);
    puVar30 = (undefined1 *)
              CONCAT17(uStack_809,
                       CONCAT16(uStack_80a,
                                CONCAT15(uStack_80b,
                                         CONCAT14(uStack_80c,
                                                  CONCAT13(uStack_80d,
                                                           CONCAT12(uStack_80e,
                                                                    CONCAT11(uStack_80f,local_810)))
                                                 ))));
    if (puVar30 != &local_800) {
      operator_delete(puVar30,CONCAT17(uStack_7f9,
                                       CONCAT16(uStack_7fa,
                                                CONCAT15(uStack_7fb,
                                                         CONCAT14(uStack_7fc,
                                                                  CONCAT13(uStack_7fd,
                                                                           CONCAT12(uStack_7fe,
                                                                                    CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
    }
    std::__cxx11::string::string<std::allocator<char>>
              (&local_810,"info/controller_cmd_pos_B",(allocator *)pSVar41);
    rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)&local_410);
    uStack_320 = 0;
    local_328 = 0;
    uStack_310 = 0;
    local_318 = 0;
    uStack_300 = 0;
    local_308 = 0;
    pSVar41 = aSStack_a20;
    rclcpp::Node::
    create_publisher<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>>>
              ((string *)this,(QoS *)&local_810,(PublisherOptionsWithAllocator *)aSStack_a20);
    p_Var21 = p_Stack_cf8;
    uVar16 = local_d00;
    local_d00 = 0;
    p_Stack_cf8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    p_Var17 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x598);
    *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x598) = p_Var21;
    *(undefined8 *)(this + 0x590) = uVar16;
    if ((p_Var17 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
       (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var17),
       p_Stack_cf8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_cf8);
    }
    rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
              ((PublisherOptionsWithAllocator<std::allocator<void>> *)&local_410);
    puVar30 = (undefined1 *)
              CONCAT17(uStack_809,
                       CONCAT16(uStack_80a,
                                CONCAT15(uStack_80b,
                                         CONCAT14(uStack_80c,
                                                  CONCAT13(uStack_80d,
                                                           CONCAT12(uStack_80e,
                                                                    CONCAT11(uStack_80f,local_810)))
                                                 ))));
    if (puVar30 != &local_800) {
      operator_delete(puVar30,CONCAT17(uStack_7f9,
                                       CONCAT16(uStack_7fa,
                                                CONCAT15(uStack_7fb,
                                                         CONCAT14(uStack_7fc,
                                                                  CONCAT13(uStack_7fd,
                                                                           CONCAT12(uStack_7fe,
                                                                                    CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
    }
    if (this[0xbda] != (MarvinRobotNode)0x0) {
      std::__cxx11::string::string<std::allocator<char>>
                (&local_810,"info/cmd_pos_A",(allocator *)pSVar41);
      rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)&local_410);
      uStack_320 = 0;
      local_328 = 0;
      uStack_310 = 0;
      local_318 = 0;
      uStack_300 = 0;
      local_308 = 0;
      pSVar41 = aSStack_a20;
      rclcpp::Node::
      create_publisher<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>>>
                ((string *)this,(QoS *)&local_810,(PublisherOptionsWithAllocator *)aSStack_a20);
      p_Var21 = p_Stack_ce8;
      uVar16 = local_cf0;
      local_cf0 = 0;
      p_Stack_ce8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
      p_Var17 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x568);
      *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x568) = p_Var21;
      *(undefined8 *)(this + 0x560) = uVar16;
      if ((p_Var17 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
         (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var17),
         p_Stack_ce8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_ce8);
      }
      rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
                ((PublisherOptionsWithAllocator<std::allocator<void>> *)&local_410);
      puVar30 = (undefined1 *)
                CONCAT17(uStack_809,
                         CONCAT16(uStack_80a,
                                  CONCAT15(uStack_80b,
                                           CONCAT14(uStack_80c,
                                                    CONCAT13(uStack_80d,
                                                             CONCAT12(uStack_80e,
                                                                      CONCAT11(uStack_80f,local_810)
                                                                     ))))));
      if (puVar30 != &local_800) {
        operator_delete(puVar30,CONCAT17(uStack_7f9,
                                         CONCAT16(uStack_7fa,
                                                  CONCAT15(uStack_7fb,
                                                           CONCAT14(uStack_7fc,
                                                                    CONCAT13(uStack_7fd,
                                                                             CONCAT12(uStack_7fe,
                                                                                      CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
      }
      std::__cxx11::string::string<std::allocator<char>>
                (&local_810,"info/cmd_pos_B",(allocator *)pSVar41);
      rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)&local_410);
      uStack_320 = 0;
      local_328 = 0;
      uStack_310 = 0;
      local_318 = 0;
      uStack_300 = 0;
      local_308 = 0;
      pSVar41 = aSStack_a20;
      rclcpp::Node::
      create_publisher<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>>>
                ((string *)this,(QoS *)&local_810,(PublisherOptionsWithAllocator *)aSStack_a20);
      p_Var21 = p_Stack_cd8;
      uVar16 = local_ce0;
      local_ce0 = 0;
      p_Stack_cd8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
      p_Var17 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x578);
      *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x578) = p_Var21;
      *(undefined8 *)(this + 0x570) = uVar16;
      if ((p_Var17 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
         (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var17),
         p_Stack_cd8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_cd8);
      }
      rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
                ((PublisherOptionsWithAllocator<std::allocator<void>> *)&local_410);
      puVar30 = (undefined1 *)
                CONCAT17(uStack_809,
                         CONCAT16(uStack_80a,
                                  CONCAT15(uStack_80b,
                                           CONCAT14(uStack_80c,
                                                    CONCAT13(uStack_80d,
                                                             CONCAT12(uStack_80e,
                                                                      CONCAT11(uStack_80f,local_810)
                                                                     ))))));
      if (puVar30 != &local_800) {
        operator_delete(puVar30,CONCAT17(uStack_7f9,
                                         CONCAT16(uStack_7fa,
                                                  CONCAT15(uStack_7fb,
                                                           CONCAT14(uStack_7fc,
                                                                    CONCAT13(uStack_7fd,
                                                                             CONCAT12(uStack_7fe,
                                                                                      CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
      }
      std::__cxx11::string::string<std::allocator<char>>
                (psVar36,"info/cmd_pos_body",(allocator *)pSVar41);
      rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)&local_410);
      uStack_320 = 0;
      local_328 = 0;
      uStack_310 = 0;
      local_318 = 0;
      uStack_300 = 0;
      local_308 = 0;
      psVar18 = (string *)rclcpp::Node::get_sub_namespace_abi_cxx11_();
      rclcpp::extend_name_with_sub_namespace((rclcpp *)psVar36,psVar18,(string *)pSVar41);
      psVar18 = &local_810;
      rclcpp::detail::
      create_publisher<marvin_msgs::msg::JointcmdBody_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<marvin_msgs::msg::JointcmdBody_<std::allocator<void>>,std::allocator<void>>,rclcpp::Node,rclcpp::Node>
                ((detail *)this,(Node *)this,(Node *)&local_810,(string *)aSStack_a20,
                 (QoS *)&local_410,pPVar44);
      puVar30 = (undefined1 *)
                CONCAT17(uStack_809,
                         CONCAT16(uStack_80a,
                                  CONCAT15(uStack_80b,
                                           CONCAT14(uStack_80c,
                                                    CONCAT13(uStack_80d,
                                                             CONCAT12(uStack_80e,
                                                                      CONCAT11(uStack_80f,local_810)
                                                                     ))))));
      if (puVar30 != &local_800) {
        operator_delete(puVar30,CONCAT17(uStack_7f9,
                                         CONCAT16(uStack_7fa,
                                                  CONCAT15(uStack_7fb,
                                                           CONCAT14(uStack_7fc,
                                                                    CONCAT13(uStack_7fd,
                                                                             CONCAT12(uStack_7fe,
                                                                                      CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
      }
      p_Var21 = p_Stack_cc8;
      uVar16 = local_cd0;
      local_cd0 = 0;
      p_Stack_cc8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
      p_Var17 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x5a8);
      *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x5a8) = p_Var21;
      *(undefined8 *)(this + 0x5a0) = uVar16;
      if ((p_Var17 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
         (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var17),
         p_Stack_cc8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_cc8);
      }
      rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
                ((PublisherOptionsWithAllocator<std::allocator<void>> *)&local_410);
      if (local_8d0[0] != local_8c0) {
        operator_delete(local_8d0[0],local_8c0[0] + 1);
      }
      std::__cxx11::string::string<std::allocator<char>>
                (psVar36,"info/cmd_pos_head",(allocator *)psVar18);
      rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)&local_410);
      uStack_320 = 0;
      local_328 = 0;
      uStack_310 = 0;
      local_318 = 0;
      uStack_300 = 0;
      local_308 = 0;
      psVar19 = (string *)rclcpp::Node::get_sub_namespace_abi_cxx11_();
      rclcpp::extend_name_with_sub_namespace((rclcpp *)psVar36,psVar19,psVar18);
      pSVar41 = (SensorDataQoS *)&local_810;
      rclcpp::detail::
      create_publisher<marvin_msgs::msg::JointcmdHead_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<marvin_msgs::msg::JointcmdHead_<std::allocator<void>>,std::allocator<void>>,rclcpp::Node,rclcpp::Node>
                ((detail *)this,(Node *)this,(Node *)&local_810,(string *)aSStack_a20,
                 (QoS *)&local_410,pPVar44);
      puVar30 = (undefined1 *)
                CONCAT17(uStack_809,
                         CONCAT16(uStack_80a,
                                  CONCAT15(uStack_80b,
                                           CONCAT14(uStack_80c,
                                                    CONCAT13(uStack_80d,
                                                             CONCAT12(uStack_80e,
                                                                      CONCAT11(uStack_80f,local_810)
                                                                     ))))));
      if (puVar30 != &local_800) {
        operator_delete(puVar30,CONCAT17(uStack_7f9,
                                         CONCAT16(uStack_7fa,
                                                  CONCAT15(uStack_7fb,
                                                           CONCAT14(uStack_7fc,
                                                                    CONCAT13(uStack_7fd,
                                                                             CONCAT12(uStack_7fe,
                                                                                      CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
      }
      p_Var21 = p_Stack_cb8;
      uVar16 = local_cc0;
      local_cc0 = 0;
      p_Stack_cb8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
      p_Var17 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x5b8);
      *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x5b8) = p_Var21;
      *(undefined8 *)(this + 0x5b0) = uVar16;
      if ((p_Var17 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
         (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var17),
         p_Stack_cb8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_cb8);
      }
      rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
                ((PublisherOptionsWithAllocator<std::allocator<void>> *)&local_410);
      if (local_8d0[0] != local_8c0) {
        operator_delete(local_8d0[0],local_8c0[0] + 1);
      }
    }
    std::__cxx11::string::string<std::allocator<char>>
              (&local_810,"control/joint_cmd_A",(allocator *)pSVar41);
    local_970 = (undefined1  [8])joint_cmd_callback_A;
    local_968 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    local_960 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)this;
    pMVar20 = (MessageMemoryStrategy<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>>
               *)rclcpp::SubscriptionOptionsBase::SubscriptionOptionsBase
                           ((SubscriptionOptionsBase *)&local_410);
    uStack_298 = 0;
    local_2a0 = 0;
    uStack_288 = 0;
    local_290 = 0;
    uStack_278 = 0;
    local_280 = 0;
    rclcpp::message_memory_strategy::
    MessageMemoryStrategy<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>>
    ::create_default(pMVar20);
    pQVar42 = this_02;
    rclcpp::Node::
    create_subscription<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::_Bind<void(MarvinRobotNode::*(MarvinRobotNode*,std::_Placeholder<1>))(std::shared_ptr<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>>)>,std::allocator<void>,rclcpp::Subscription<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>,marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>>>
              (&local_cb0,this,&local_810,this_02,(KeepLast *)local_970,(NodeOptions *)&local_410,
               (allocator *)&local_b20);
    p_Var21 = p_Stack_ca8;
    uVar16 = local_cb0;
    local_cb0 = 0;
    p_Stack_ca8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    p_Var17 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x4a8);
    *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x4a8) = p_Var21;
    *(undefined8 *)(this + 0x4a0) = uVar16;
    if ((p_Var17 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
       (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var17),
       p_Stack_ca8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_ca8);
    }
    if (local_b18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_b18);
    }
    rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void>>::
    ~SubscriptionOptionsWithAllocator
              ((SubscriptionOptionsWithAllocator<std::allocator<void>> *)&local_410);
    puVar30 = (undefined1 *)
              CONCAT17(uStack_809,
                       CONCAT16(uStack_80a,
                                CONCAT15(uStack_80b,
                                         CONCAT14(uStack_80c,
                                                  CONCAT13(uStack_80d,
                                                           CONCAT12(uStack_80e,
                                                                    CONCAT11(uStack_80f,local_810)))
                                                 ))));
    if (puVar30 != &local_800) {
      operator_delete(puVar30,CONCAT17(uStack_7f9,
                                       CONCAT16(uStack_7fa,
                                                CONCAT15(uStack_7fb,
                                                         CONCAT14(uStack_7fc,
                                                                  CONCAT13(uStack_7fd,
                                                                           CONCAT12(uStack_7fe,
                                                                                    CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
    }
    std::__cxx11::string::string<std::allocator<char>>
              (&local_810,"control/joint_cmd_B",(allocator *)pQVar42);
    local_970 = (undefined1  [8])joint_cmd_callback_B;
    local_968 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    local_960 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)this;
    pMVar20 = (MessageMemoryStrategy<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>>
               *)rclcpp::SubscriptionOptionsBase::SubscriptionOptionsBase
                           ((SubscriptionOptionsBase *)&local_410);
    uStack_298 = 0;
    local_2a0 = 0;
    uStack_288 = 0;
    local_290 = 0;
    uStack_278 = 0;
    local_280 = 0;
    rclcpp::message_memory_strategy::
    MessageMemoryStrategy<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>>
    ::create_default(pMVar20);
    pQVar42 = this_02;
    rclcpp::Node::
    create_subscription<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::_Bind<void(MarvinRobotNode::*(MarvinRobotNode*,std::_Placeholder<1>))(std::shared_ptr<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>>)>,std::allocator<void>,rclcpp::Subscription<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>,marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>>>
              (&local_ca0,this,&local_810,this_02,(KeepLast *)local_970,(NodeOptions *)&local_410,
               (allocator *)&local_b20);
    p_Var21 = p_Stack_c98;
    uVar16 = local_ca0;
    local_ca0 = 0;
    p_Stack_c98 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    p_Var17 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x4b8);
    *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x4b8) = p_Var21;
    *(undefined8 *)(this + 0x4b0) = uVar16;
    if ((p_Var17 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
       (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var17),
       p_Stack_c98 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_c98);
    }
    if (local_b18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_b18);
    }
    rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void>>::
    ~SubscriptionOptionsWithAllocator
              ((SubscriptionOptionsWithAllocator<std::allocator<void>> *)&local_410);
    puVar30 = (undefined1 *)
              CONCAT17(uStack_809,
                       CONCAT16(uStack_80a,
                                CONCAT15(uStack_80b,
                                         CONCAT14(uStack_80c,
                                                  CONCAT13(uStack_80d,
                                                           CONCAT12(uStack_80e,
                                                                    CONCAT11(uStack_80f,local_810)))
                                                 ))));
    if (puVar30 != &local_800) {
      operator_delete(puVar30,CONCAT17(uStack_7f9,
                                       CONCAT16(uStack_7fa,
                                                CONCAT15(uStack_7fb,
                                                         CONCAT14(uStack_7fc,
                                                                  CONCAT13(uStack_7fd,
                                                                           CONCAT12(uStack_7fe,
                                                                                    CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
    }
    std::__cxx11::string::string<std::allocator<char>>
              (&local_810,"control/joint_cmd_body",(allocator *)pQVar42);
    local_970 = (undefined1  [8])joint_cmd_callback_body;
    local_968 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    local_960 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)this;
    rclcpp::SubscriptionOptionsBase::SubscriptionOptionsBase((SubscriptionOptionsBase *)&local_410);
    uStack_298 = 0;
    local_2a0 = 0;
    uStack_288 = 0;
    local_290 = 0;
    uStack_278 = 0;
    local_280 = 0;
    p_Var21 = operator_new(0x18);
    *(undefined ***)p_Var21 = &PTR___Sp_counted_ptr_inplace_001f1fc8;
    local_b20 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    *(undefined8 *)(p_Var21 + 8) = 0x100000001;
    p_Var17 = operator_new(0x90);
    *(undefined8 *)(p_Var17 + 8) = 0x100000001;
    *(undefined ***)p_Var17 = &PTR___Sp_counted_ptr_inplace_001f2038;
    *(undefined ***)(p_Var17 + 0x10) = &PTR__MessageMemoryStrategy_001f19d8;
    *(undefined8 *)(p_Var17 + 0x18) = 0;
    *(undefined8 *)(p_Var17 + 0x20) = 0;
    *(undefined8 *)(p_Var17 + 0x38) = 0;
    *(undefined8 *)(p_Var17 + 0x30) = 0;
    *(undefined8 *)(p_Var17 + 0x50) = 0;
    *(undefined8 *)(p_Var17 + 0x48) = 0;
    *(undefined8 *)(p_Var17 + 0x60) = 0;
    puVar22 = operator_new(0x18);
    p_Var23 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var17 + 0x20);
    puVar22[1] = 0x100000001;
    *puVar22 = &PTR___Sp_counted_ptr_inplace_001f2af0;
    *(undefined8 **)(p_Var17 + 0x18) = puVar22 + 2;
    *(undefined8 **)(p_Var17 + 0x20) = puVar22;
    if (p_Var23 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var23);
    }
    puVar22 = operator_new(0x18);
    p_Var23 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var17 + 0x38);
    puVar22[1] = 0x100000001;
    *puVar22 = &PTR___Sp_counted_ptr_inplace_001f2a80;
    *(undefined8 **)(p_Var17 + 0x30) = puVar22 + 2;
    *(undefined8 **)(p_Var17 + 0x38) = puVar22;
    if (p_Var23 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var23);
    }
    puVar22 = operator_new(0x18);
    p_Var23 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var17 + 0x50);
    puVar22[1] = 0x100000001;
    *puVar22 = &PTR___Sp_counted_ptr_inplace_001f2ab8;
    *(undefined8 **)(p_Var17 + 0x48) = puVar22 + 2;
    *(undefined8 **)(p_Var17 + 0x50) = puVar22;
    if (p_Var23 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var23);
    }
    rcutils_get_default_allocator(&local_da0);
    *(undefined8 *)(p_Var17 + 0x88) = local_d80;
    *(undefined8 *)(p_Var17 + 0x70) = uStack_d98;
    *(undefined8 *)(p_Var17 + 0x68) = local_da0;
    *(undefined8 *)(p_Var17 + 0x80) = uStack_d88;
    *(undefined8 *)(p_Var17 + 0x78) = uStack_d90;
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var21);
    pQVar42 = this_02;
    local_b20 = p_Var17 + 0x10;
    local_b18 = p_Var17;
    rclcpp::Node::
    create_subscription<marvin_msgs::msg::JointcmdBody_<std::allocator<void>>,std::_Bind<void(MarvinRobotNode::*(MarvinRobotNode*,std::_Placeholder<1>))(std::shared_ptr<marvin_msgs::msg::JointcmdBody_<std::allocator<void>>>)>,std::allocator<void>,rclcpp::Subscription<marvin_msgs::msg::JointcmdBody_<std::allocator<void>>,std::allocator<void>,marvin_msgs::msg::JointcmdBody_<std::allocator<void>>,marvin_msgs::msg::JointcmdBody_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<marvin_msgs::msg::JointcmdBody_<std::allocator<void>>,std::allocator<void>>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<marvin_msgs::msg::JointcmdBody_<std::allocator<void>>,std::allocator<void>>>
              (&local_c90,this,&local_810,this_02,(KeepLast *)local_970,(NodeOptions *)&local_410,
               (allocator *)&local_b20);
    p_Var21 = p_Stack_c88;
    uVar16 = local_c90;
    local_c90 = 0;
    p_Stack_c88 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    p_Var17 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x4c8);
    *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x4c8) = p_Var21;
    *(undefined8 *)(this + 0x4c0) = uVar16;
    if ((p_Var17 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
       (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var17),
       p_Stack_c88 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_c88);
    }
    if (local_b18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_b18);
    }
    rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void>>::
    ~SubscriptionOptionsWithAllocator
              ((SubscriptionOptionsWithAllocator<std::allocator<void>> *)&local_410);
    puVar30 = (undefined1 *)
              CONCAT17(uStack_809,
                       CONCAT16(uStack_80a,
                                CONCAT15(uStack_80b,
                                         CONCAT14(uStack_80c,
                                                  CONCAT13(uStack_80d,
                                                           CONCAT12(uStack_80e,
                                                                    CONCAT11(uStack_80f,local_810)))
                                                 ))));
    if (puVar30 != &local_800) {
      operator_delete(puVar30,CONCAT17(uStack_7f9,
                                       CONCAT16(uStack_7fa,
                                                CONCAT15(uStack_7fb,
                                                         CONCAT14(uStack_7fc,
                                                                  CONCAT13(uStack_7fd,
                                                                           CONCAT12(uStack_7fe,
                                                                                    CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
    }
    std::__cxx11::string::string<std::allocator<char>>
              (&local_810,"control/joint_cmd_head",(allocator *)pQVar42);
    local_970 = (undefined1  [8])joint_cmd_callback_head;
    local_968 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    local_960 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)this;
    rclcpp::SubscriptionOptionsBase::SubscriptionOptionsBase((SubscriptionOptionsBase *)&local_410);
    uStack_298 = 0;
    local_2a0 = 0;
    uStack_288 = 0;
    local_290 = 0;
    uStack_278 = 0;
    local_280 = 0;
    p_Var21 = operator_new(0x18);
    *(undefined ***)p_Var21 = &PTR___Sp_counted_ptr_inplace_001f1fc8;
    local_b20 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    *(undefined8 *)(p_Var21 + 8) = 0x100000001;
    p_Var17 = operator_new(0x90);
    *(undefined8 *)(p_Var17 + 8) = 0x100000001;
    *(undefined ***)p_Var17 = &PTR___Sp_counted_ptr_inplace_001f2070;
    *(undefined ***)(p_Var17 + 0x10) = &PTR__MessageMemoryStrategy_001f1a80;
    *(undefined8 *)(p_Var17 + 0x18) = 0;
    *(undefined8 *)(p_Var17 + 0x20) = 0;
    *(undefined8 *)(p_Var17 + 0x38) = 0;
    *(undefined8 *)(p_Var17 + 0x30) = 0;
    *(undefined8 *)(p_Var17 + 0x50) = 0;
    *(undefined8 *)(p_Var17 + 0x48) = 0;
    *(undefined8 *)(p_Var17 + 0x60) = 0;
    puVar22 = operator_new(0x18);
    p_Var23 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var17 + 0x20);
    puVar22[1] = 0x100000001;
    *puVar22 = &PTR___Sp_counted_ptr_inplace_001f2b28;
    *(undefined8 **)(p_Var17 + 0x18) = puVar22 + 2;
    *(undefined8 **)(p_Var17 + 0x20) = puVar22;
    if (p_Var23 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var23);
    }
    puVar22 = operator_new(0x18);
    p_Var23 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var17 + 0x38);
    puVar22[1] = 0x100000001;
    *puVar22 = &PTR___Sp_counted_ptr_inplace_001f2a80;
    *(undefined8 **)(p_Var17 + 0x30) = puVar22 + 2;
    *(undefined8 **)(p_Var17 + 0x38) = puVar22;
    if (p_Var23 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var23);
    }
    puVar22 = operator_new(0x18);
    p_Var23 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var17 + 0x50);
    puVar22[1] = 0x100000001;
    *puVar22 = &PTR___Sp_counted_ptr_inplace_001f2ab8;
    *(undefined8 **)(p_Var17 + 0x48) = puVar22 + 2;
    *(undefined8 **)(p_Var17 + 0x50) = puVar22;
    if (p_Var23 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var23);
    }
    rcutils_get_default_allocator(&local_da0);
    *(undefined8 *)(p_Var17 + 0x88) = local_d80;
    *(undefined8 *)(p_Var17 + 0x70) = uStack_d98;
    *(undefined8 *)(p_Var17 + 0x68) = local_da0;
    *(undefined8 *)(p_Var17 + 0x80) = uStack_d88;
    *(undefined8 *)(p_Var17 + 0x78) = uStack_d90;
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var21);
    local_b20 = p_Var17 + 0x10;
    local_b18 = p_Var17;
    rclcpp::Node::
    create_subscription<marvin_msgs::msg::JointcmdHead_<std::allocator<void>>,std::_Bind<void(MarvinRobotNode::*(MarvinRobotNode*,std::_Placeholder<1>))(std::shared_ptr<marvin_msgs::msg::JointcmdHead_<std::allocator<void>>>)>,std::allocator<void>,rclcpp::Subscription<marvin_msgs::msg::JointcmdHead_<std::allocator<void>>,std::allocator<void>,marvin_msgs::msg::JointcmdHead_<std::allocator<void>>,marvin_msgs::msg::JointcmdHead_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<marvin_msgs::msg::JointcmdHead_<std::allocator<void>>,std::allocator<void>>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<marvin_msgs::msg::JointcmdHead_<std::allocator<void>>,std::allocator<void>>>
              (&local_c80,this,&local_810,this_02,(KeepLast *)local_970,(NodeOptions *)&local_410,
               (allocator *)&local_b20);
    p_Var21 = p_Stack_c78;
    uVar16 = local_c80;
    local_c80 = 0;
    p_Stack_c78 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    p_Var17 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x4d8);
    *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x4d8) = p_Var21;
    *(undefined8 *)(this + 0x4d0) = uVar16;
    if ((p_Var17 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
       (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var17),
       p_Stack_c78 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_c78);
    }
    if (local_b18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_b18);
    }
    rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void>>::
    ~SubscriptionOptionsWithAllocator
              ((SubscriptionOptionsWithAllocator<std::allocator<void>> *)&local_410);
    puVar30 = (undefined1 *)
              CONCAT17(uStack_809,
                       CONCAT16(uStack_80a,
                                CONCAT15(uStack_80b,
                                         CONCAT14(uStack_80c,
                                                  CONCAT13(uStack_80d,
                                                           CONCAT12(uStack_80e,
                                                                    CONCAT11(uStack_80f,local_810)))
                                                 ))));
    if (puVar30 != &local_800) {
      operator_delete(puVar30,CONCAT17(uStack_7f9,
                                       CONCAT16(uStack_7fa,
                                                CONCAT15(uStack_7fb,
                                                         CONCAT14(uStack_7fc,
                                                                  CONCAT13(uStack_7fd,
                                                                           CONCAT12(uStack_7fe,
                                                                                    CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
    }
    std::__cxx11::string::string<std::allocator<char>>
              ((string *)&local_410,"control/set_mode",(allocator *)this_02);
    local_b20 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    local_b18 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    local_970 = (undefined1  [8])set_mode_callback;
    local_968 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    pKVar32 = (KeepLast *)local_970;
    local_960 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)this;
    rclcpp::Node::
    create_service<marvin_msgs::srv::Int,std::_Bind<void(MarvinRobotNode::*(MarvinRobotNode*,std::_Placeholder<1>,std::_Placeholder<2>))(std::shared_ptr<marvin_msgs::srv::Int_Request_<std::allocator<void>>>,std::shared_ptr<marvin_msgs::srv::Int_Response_<std::allocator<void>>>)>>
              (&local_c70,this,(NodeOptions *)&local_410,(KeepLast *)local_970,
               rmw_qos_profile_services_default,(allocator *)&local_b20);
    p_Var21 = p_Stack_c68;
    uVar16 = local_c70;
    local_c70 = 0;
    p_Stack_c68 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    p_Var17 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x518);
    *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x518) = p_Var21;
    *(undefined8 *)(this + 0x510) = uVar16;
    if ((p_Var17 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
       (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var17),
       p_Stack_c68 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_c68);
    }
    if (local_b18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_b18);
    }
    if (local_410 != &local_400) {
      operator_delete(local_410,(ulong)(local_400 + 1));
    }
    std::__cxx11::string::string<std::allocator<char>>
              ((string *)&local_410,"control/clear_fault",(allocator *)pKVar32);
    local_b20 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    local_b18 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    local_970 = (undefined1  [8])clearfault_callback;
    local_968 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    pKVar32 = (KeepLast *)local_970;
    local_960 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)this;
    rclcpp::Node::
    create_service<std_srvs::srv::Trigger,std::_Bind<void(MarvinRobotNode::*(MarvinRobotNode*,std::_Placeholder<1>,std::_Placeholder<2>))(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void>>>,std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void>>>)>>
              (&local_c60,this,(NodeOptions *)&local_410,(KeepLast *)local_970,
               rmw_qos_profile_services_default,(allocator *)&local_b20);
    p_Var21 = p_Stack_c58;
    uVar16 = local_c60;
    local_c60 = 0;
    p_Stack_c58 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    p_Var17 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x608);
    *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x608) = p_Var21;
    *(undefined8 *)(this + 0x600) = uVar16;
    if ((p_Var17 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
       (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var17),
       p_Stack_c58 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_c58);
    }
    if (local_b18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_b18);
    }
    if (local_410 != &local_400) {
      operator_delete(local_410,(ulong)(local_400 + 1));
    }
    std::__cxx11::string::string<std::allocator<char>>
              ((string *)&local_410,"control/get_faults",(allocator *)pKVar32);
    local_b20 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    local_b18 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    local_970 = (undefined1  [8])get_faults_callback;
    local_968 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    pKVar32 = (KeepLast *)local_970;
    local_960 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)this;
    rclcpp::Node::
    create_service<marvin_msgs::srv::GetRobotFaults,std::_Bind<void(MarvinRobotNode::*(MarvinRobotNode*,std::_Placeholder<1>,std::_Placeholder<2>))(std::shared_ptr<marvin_msgs::srv::GetRobotFaults_Request_<std::allocator<void>>>,std::shared_ptr<marvin_msgs::srv::GetRobotFaults_Response_<std::allocator<void>>>)>>
              (&local_c50,this,(NodeOptions *)&local_410,(KeepLast *)local_970,
               rmw_qos_profile_services_default,(allocator *)&local_b20);
    p_Var21 = p_Stack_c48;
    uVar16 = local_c50;
    local_c50 = 0;
    p_Stack_c48 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    p_Var17 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x618);
    *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x618) = p_Var21;
    *(undefined8 *)(this + 0x610) = uVar16;
    if ((p_Var17 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
       (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var17),
       p_Stack_c48 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_c48);
    }
    if (local_b18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_b18);
    }
    if (local_410 != &local_400) {
      operator_delete(local_410,(ulong)(local_400 + 1));
    }
    std::__cxx11::string::string<std::allocator<char>>
              ((string *)&local_410,"control/set_ready",(allocator *)pKVar32);
    pPVar44 = (PublisherOptionsWithAllocator *)&local_b20;
    local_b20 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    local_b18 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    local_970 = (undefined1  [8])set_ready_callback;
    local_968 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    pKVar32 = (KeepLast *)local_970;
    local_960 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)this;
    rclcpp::Node::
    create_service<std_srvs::srv::Trigger,std::_Bind<void(MarvinRobotNode::*(MarvinRobotNode*,std::_Placeholder<1>,std::_Placeholder<2>))(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void>>>,std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void>>>)>>
              (&local_c40,this,(NodeOptions *)&local_410,(KeepLast *)local_970,
               rmw_qos_profile_services_default,(allocator *)&local_b20);
    p_Var21 = p_Stack_c38;
    uVar16 = local_c40;
    local_c40 = 0;
    p_Stack_c38 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    p_Var17 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x538);
    *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x538) = p_Var21;
    *(undefined8 *)(this + 0x530) = uVar16;
    if ((p_Var17 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
       (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var17),
       p_Stack_c38 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_c38);
    }
    if (local_b18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_b18);
    }
    if (local_410 != &local_400) {
      operator_delete(local_410,(ulong)(local_400 + 1));
    }
    std::__cxx11::string::string<std::allocator<char>>
              (&local_810,"info/robot_state",(allocator *)pKVar32);
    rclcpp::QoS::QoS((QoS *)local_970,10);
    rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)&local_410);
    uStack_320 = 0;
    local_328 = 0;
    uStack_310 = 0;
    local_318 = 0;
    uStack_300 = 0;
    local_308 = 0;
    pKVar32 = (KeepLast *)local_970;
    rclcpp::Node::
    create_publisher<std_msgs::msg::Int16MultiArray_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<std_msgs::msg::Int16MultiArray_<std::allocator<void>>,std::allocator<void>>>
              ((string *)this,(QoS *)&local_810,(PublisherOptionsWithAllocator *)local_970);
    p_Var21 = p_Stack_c28;
    uVar16 = local_c30;
    local_c30 = 0;
    p_Stack_c28 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    p_Var17 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x5c8);
    *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x5c8) = p_Var21;
    *(undefined8 *)(this + 0x5c0) = uVar16;
    if ((p_Var17 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
       (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var17),
       p_Stack_c28 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_c28);
    }
    rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
              ((PublisherOptionsWithAllocator<std::allocator<void>> *)&local_410);
    puVar30 = (undefined1 *)
              CONCAT17(uStack_809,
                       CONCAT16(uStack_80a,
                                CONCAT15(uStack_80b,
                                         CONCAT14(uStack_80c,
                                                  CONCAT13(uStack_80d,
                                                           CONCAT12(uStack_80e,
                                                                    CONCAT11(uStack_80f,local_810)))
                                                 ))));
    if (puVar30 != &local_800) {
      operator_delete(puVar30,CONCAT17(uStack_7f9,
                                       CONCAT16(uStack_7fa,
                                                CONCAT15(uStack_7fb,
                                                         CONCAT14(uStack_7fc,
                                                                  CONCAT13(uStack_7fd,
                                                                           CONCAT12(uStack_7fe,
                                                                                    CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
    }
    std::__cxx11::string::string<std::allocator<char>>
              (&local_810,"info/robot_cmd_state",(allocator *)pKVar32);
    rclcpp::QoS::QoS((QoS *)local_970,10);
    rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)&local_410);
    uStack_320 = 0;
    local_328 = 0;
    uStack_310 = 0;
    local_318 = 0;
    uStack_300 = 0;
    local_308 = 0;
    pKVar32 = (KeepLast *)local_970;
    rclcpp::Node::
    create_publisher<std_msgs::msg::Int16MultiArray_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<std_msgs::msg::Int16MultiArray_<std::allocator<void>>,std::allocator<void>>>
              ((string *)this,(QoS *)&local_810,(PublisherOptionsWithAllocator *)local_970);
    p_Var21 = p_Stack_c18;
    uVar16 = local_c20;
    local_c20 = 0;
    p_Stack_c18 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    p_Var17 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x5d8);
    *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x5d8) = p_Var21;
    *(undefined8 *)(this + 0x5d0) = uVar16;
    if ((p_Var17 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
       (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var17),
       p_Stack_c18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_c18);
    }
    rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
              ((PublisherOptionsWithAllocator<std::allocator<void>> *)&local_410);
    puVar30 = (undefined1 *)
              CONCAT17(uStack_809,
                       CONCAT16(uStack_80a,
                                CONCAT15(uStack_80b,
                                         CONCAT14(uStack_80c,
                                                  CONCAT13(uStack_80d,
                                                           CONCAT12(uStack_80e,
                                                                    CONCAT11(uStack_80f,local_810)))
                                                 ))));
    if (puVar30 != &local_800) {
      operator_delete(puVar30,CONCAT17(uStack_7f9,
                                       CONCAT16(uStack_7fa,
                                                CONCAT15(uStack_7fb,
                                                         CONCAT14(uStack_7fc,
                                                                  CONCAT13(uStack_7fd,
                                                                           CONCAT12(uStack_7fe,
                                                                                    CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
    }
    std::__cxx11::string::string<std::allocator<char>>
              ((string *)local_8f0,"robot_info_topic",(allocator *)pKVar32);
    rclcpp::Node::get_parameter((string *)this);
    this_01 = (rclcpp *)rclcpp::Parameter::as_string_abi_cxx11_();
    rclcpp::QoS::QoS((QoS *)local_970,10);
    rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)&local_410);
    uStack_320 = 0;
    local_328 = 0;
    uStack_310 = 0;
    local_318 = 0;
    uStack_300 = 0;
    local_308 = 0;
    psVar18 = (string *)rclcpp::Node::get_sub_namespace_abi_cxx11_();
    rclcpp::extend_name_with_sub_namespace(this_01,psVar18,(string *)pKVar32);
    rclcpp::detail::
    create_publisher<marvin_msgs::msg::RobotInfo_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<marvin_msgs::msg::RobotInfo_<std::allocator<void>>,std::allocator<void>>,rclcpp::Node,rclcpp::Node>
              ((detail *)this,(Node *)this,(Node *)psVar36,(string *)local_970,(QoS *)&local_410,
               pPVar44);
    if (local_8d0[0] != local_8c0) {
      operator_delete(local_8d0[0],local_8c0[0] + 1);
    }
    p_Var21 = p_Stack_c08;
    uVar16 = local_c10;
    local_c10 = 0;
    p_Stack_c08 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    p_Var17 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x5e8);
    *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x5e8) = p_Var21;
    *(undefined8 *)(this + 0x5e0) = uVar16;
    if ((p_Var17 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
       (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var17),
       p_Stack_c08 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_c08);
    }
    rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
              ((PublisherOptionsWithAllocator<std::allocator<void>> *)&local_410);
    rclcpp::Parameter::~Parameter((Parameter *)&local_810);
    if (local_8f0[0] != local_8e0) {
      operator_delete(local_8f0[0],local_8e0[0] + 1);
    }
    std::__cxx11::string::string<std::allocator<char>>
              (&local_810,"robot_info_publish_period_s",(allocator *)psVar36);
    rclcpp::Node::get_parameter((string *)this);
    dVar47 = (double)rclcpp::Parameter::as_double();
    if (dVar47 <= 0.1) {
      dVar47 = 0.1;
    }
    rclcpp::Parameter::~Parameter((Parameter *)&local_410);
    puVar30 = (undefined1 *)
              CONCAT17(uStack_809,
                       CONCAT16(uStack_80a,
                                CONCAT15(uStack_80b,
                                         CONCAT14(uStack_80c,
                                                  CONCAT13(uStack_80d,
                                                           CONCAT12(uStack_80e,
                                                                    CONCAT11(uStack_80f,local_810)))
                                                 ))));
    if (puVar30 != &local_800) {
      operator_delete(puVar30,CONCAT17(uStack_7f9,
                                       CONCAT16(uStack_7fa,
                                                CONCAT15(uStack_7fb,
                                                         CONCAT14(uStack_7fc,
                                                                  CONCAT13(uStack_7fd,
                                                                           CONCAT12(uStack_7fe,
                                                                                    CONCAT11(
                                                  uStack_7ff,local_800))))))) + 1);
    }
    local_b40 = (void *)0x0;
    local_b38 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    local_b20 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    local_970 = (undefined1  [8])publish_robot_info;
    local_968 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    local_960 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)this;
    std::__shared_count<(__gnu_cxx::_Lock_policy)2>::__shared_count
              ((__shared_count<(__gnu_cxx::_Lock_policy)2> *)&local_b18,(__shared_count *)&local_b38
              );
    rclcpp::
    create_wall_timer<long,std::ratio<1l,1000000000l>,std::_Bind<void(MarvinRobotNode::*(MarvinRobotNode*))()>>
              ((rclcpp *)&local_c00,(long)(dVar47 * 1000000000.0),(KeepLast *)local_970,
               (allocator *)&local_b20,*(undefined8 *)(this + 0x18),*(undefined8 *)(this + 0x48));
    if (local_b18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_b18);
    }
    p_Var21 = p_Stack_bf8;
    uVar16 = local_c00;
    local_c00 = 0;
    p_Stack_bf8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    p_Var17 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x458);
    *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x458) = p_Var21;
    *(undefined8 *)(this + 0x450) = uVar16;
    if ((p_Var17 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
       (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var17),
       p_Stack_bf8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_bf8);
    }
    if (local_b38 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_b38);
    }
    publish_robot_info(this);
    local_410 = (code **)0x0;
    local_408 = (code **)0x0;
    local_400 = (code *)0x0;
    local_3f8[0] = (code *)0x0;
    local_410 = operator_new(0x18);
    local_970 = (undefined1  [8])0x0;
    local_968 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    *local_410 = Shutdown;
    local_410[1] = (code *)0x0;
    local_410[2] = (code *)this;
    local_3f8[0] = std::
                   _Function_handler<void(),std::_Bind<void(MarvinRobotNode::*(MarvinRobotNode*))()>>
                   ::_M_invoke;
    local_400 = std::
                _Function_handler<void(),std::_Bind<void(MarvinRobotNode::*(MarvinRobotNode*))()>>::
                _M_manager;
    rclcpp::on_shutdown((NodeOptions *)&local_410,(KeepLast *)local_970);
    if (local_968 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_968);
    }
    if (local_400 != (code *)0x0) {
      (*local_400)((NodeOptions *)&local_410,(NodeOptions *)&local_410,3);
    }
    if ((g_rcutils_logging_initialized == '\0') &&
       (iVar6 = rcutils_logging_initialize(), iVar6 != 0)) {
      fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_ros2_control/src/marvin_robot_node.cpp:296] error initializing logging: "
             ,1,0x93,_stderr);
      rcutils_get_error_string(&local_810);
      rcutils_get_error_string((NodeOptions *)&local_410);
      sVar24 = strlen((char *)&local_410);
      fwrite(&local_810,1,sVar24,_stderr);
      fwrite("\n",1,1,_stderr);
      rcutils_reset_error();
    }
    rclcpp::Node::get_logger();
    uVar16 = 0;
    if (local_970 != (undefined1  [8])0x0) {
      uVar16 = *(undefined8 *)local_970;
    }
    cVar3 = rcutils_logging_logger_is_enabled_for(uVar16,0x14);
    if (local_968 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_968);
    }
    if (cVar3 != '\0') {
      rclcpp::Node::get_logger();
      uVar16 = 0;
      if (local_970 != (undefined1  [8])0x0) {
        uVar16 = *(undefined8 *)local_970;
      }
      rcutils_log(&MarvinRobotNode()::__rcutils_logging_location,0x14,uVar16,
                  "Marvin Robot Node initialized.");
      if (local_968 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_968);
      }
    }
    operator_delete(puVar9,(long)local_a50 - (long)puVar9);
    operator_delete(local_a78,local_a68 - (long)local_a78);
    if (local_a90[0] != (void *)0x0) {
      operator_delete(local_a90[0],local_a80 - (long)local_a90[0]);
    }
    if (local_aa8[0] != (void *)0x0) {
      operator_delete(local_aa8[0],local_a98 - (long)local_aa8[0]);
    }
    if (local_ac0[0] != (void *)0x0) {
      operator_delete(local_ac0[0],local_ab0 - (long)local_ac0[0]);
    }
    if (local_ad8[0] != (void *)0x0) {
      operator_delete(local_ad8[0],local_ac8 - (long)local_ad8[0]);
    }
    if (local_af0[0] != (void *)0x0) {
      operator_delete(local_af0[0],local_ae0 - (long)local_af0[0]);
    }
    if (local_b08[0] != (void *)0x0) {
      operator_delete(local_b08[0],local_af8 - (long)local_b08[0]);
    }
    if (local_910[0] != local_900) {
      operator_delete(local_910[0],local_900[0] + 1);
    }
    if (local_8 - ___stack_chk_guard != 0) {
                    /* WARNING: Subroutine does not return */
      __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
    }
    return;
  }
  prVar25 = (runtime_error *)__cxa_allocate_exception(0x10);
  std::runtime_error::runtime_error
            (prVar25,"left_tool and right_tool must each contain 10 dynamics parameters");
                    /* WARNING: Subroutine does not return */
  __cxa_throw(prVar25,&std::runtime_error::typeinfo,std::runtime_error::~runtime_error);
}

