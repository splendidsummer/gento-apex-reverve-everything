// QPControllerNode::QPControllerNode

/* WARNING: Type propagation algorithm not settling */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* QPControllerNode::QPControllerNode(rclcpp::NodeOptions const&) */

void __thiscall QPControllerNode::QPControllerNode(QPControllerNode *this,NodeOptions *param_1)

{
  uint uVar1;
  int iVar2;
  JointIdxQVisitor *this_00;
  uint uVar3;
  string *this_01;
  string *this_02;
  string *this_03;
  int iVar4;
  int iVar5;
  QPControllerNode QVar6;
  bool bVar7;
  QPControllerNode *pQVar8;
  uint uVar9;
  bool bVar10;
  QPControllerNode QVar11;
  byte bVar12;
  char cVar13;
  undefined4 uVar14;
  int iVar15;
  int iVar16;
  MessageMemoryStrategy<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>> *pMVar17;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Var18;
  ulong *puVar19;
  long *plVar20;
  vector *pvVar21;
  QpControllerCore *this_04;
  undefined8 *puVar22;
  size_t sVar23;
  ulong uVar24;
  invalid_argument *piVar25;
  string *psVar26;
  undefined8 uVar27;
  undefined8 *puVar28;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Var29;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Var30;
  MessageMemoryStrategy<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>> *pMVar31;
  string *psVar32;
  string *psVar33;
  size_t sVar34;
  long lVar35;
  undefined8 *puVar36;
  char *extraout_x1;
  char *extraout_x1_00;
  char *extraout_x1_01;
  char *extraout_x1_02;
  char *pcVar37;
  SensorDataQoS *pSVar38;
  QPControllerNode *pQVar39;
  KeepLast *pKVar40;
  allocator *paVar41;
  undefined8 *puVar42;
  PublisherOptionsWithAllocator *pPVar43;
  uint uVar44;
  QpControllerCore *this_05;
  long lVar45;
  string *psVar46;
  undefined **ppuVar47;
  double dVar48;
  undefined8 uVar49;
  undefined8 uVar50;
  undefined8 uVar51;
  undefined8 uVar52;
  undefined1 auVar53 [16];
  IkRequestBaseOffset *pIVar54;
  ulong local_fe8;
  allocator *local_fa8;
  string *local_fa0;
  int local_f20;
  uint local_f1c;
  undefined8 local_d40;
  undefined8 uStack_d38;
  undefined8 uStack_d30;
  undefined8 uStack_d28;
  undefined8 local_d20;
  JointModelShortnameVisitor aJStack_d08 [8];
  JointModelShortnameVisitor aJStack_d00 [8];
  uint local_cf8;
  uint local_cf4;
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
  undefined8 local_bf0;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_be8;
  undefined8 local_be0;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_bd8;
  undefined8 local_bd0;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_bc8;
  undefined8 local_bc0;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_bb8;
  undefined8 local_bb0;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_ba8;
  undefined8 local_ba0;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_b98;
  undefined8 local_b90;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_b88;
  undefined8 local_b80;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_b78;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_b70;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_b68;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_b60;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_b58;
  QPControllerNode *local_b50;
  QPControllerNode *local_b40;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_b38;
  undefined8 uStack_b30;
  undefined8 uStack_b28;
  undefined8 local_b20;
  undefined8 uStack_b18;
  undefined8 uStack_b10;
  undefined8 uStack_b08;
  undefined8 local_b00;
  undefined8 uStack_af8;
  undefined8 local_af0;
  QPControllerNode *local_ae0;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_ad8;
  undefined8 uStack_ad0;
  undefined8 uStack_ac8;
  undefined8 local_ac0;
  undefined8 uStack_ab8;
  undefined8 uStack_ab0;
  undefined8 uStack_aa8;
  undefined8 local_aa0;
  undefined8 uStack_a98;
  undefined8 local_a90;
  undefined1 local_a80 [16];
  undefined8 uStack_a70;
  undefined8 uStack_a68;
  undefined8 local_a60;
  undefined8 uStack_a58;
  undefined8 uStack_a50;
  undefined8 uStack_a48;
  undefined8 local_a40;
  undefined8 uStack_a38;
  undefined8 local_a30;
  undefined8 local_a28;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_a20;
  undefined8 uStack_a18;
  undefined8 uStack_a10;
  undefined8 local_a08;
  undefined8 uStack_a00;
  undefined8 uStack_9f8;
  undefined8 uStack_9f0;
  undefined8 local_9e8;
  undefined8 uStack_9e0;
  undefined8 local_9d8;
  string *local_9d0;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_9c8;
  string *local_9c0;
  undefined1 *local_970;
  undefined8 local_968;
  undefined1 local_960;
  undefined7 uStack_95f;
  long *local_950 [2];
  long local_940 [2];
  allocator *local_930;
  allocator *local_928;
  long local_920;
  undefined8 uStack_918;
  allocator *local_910;
  long local_908;
  allocator local_900;
  undefined7 uStack_8ff;
  undefined8 uStack_8f8;
  allocator *local_8f0;
  undefined8 uStack_8e8;
  allocator local_8e0 [16];
  string asStack_8d0 [32];
  allocator *local_8b0;
  undefined8 uStack_8a8;
  allocator local_8a0 [16];
  undefined1 *local_890;
  undefined8 uStack_888;
  undefined1 local_880 [16];
  undefined8 local_870;
  undefined8 uStack_868;
  undefined8 local_860;
  undefined8 uStack_858;
  undefined8 local_850;
  undefined8 uStack_848;
  undefined8 local_840;
  string asStack_838 [40];
  long *local_810;
  size_t local_808;
  long local_800 [126];
  allocator *local_410 [2];
  long local_400 [2];
  char local_3f0;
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
  
  local_8 = ___stack_chk_guard;
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_410,"qp_controller",(allocator *)&__stack_chk_guard);
  rclcpp::Node::Node((Node *)this,(string *)local_410,param_1);
  if (local_410[0] != (allocator *)local_400) {
    operator_delete(local_410[0],local_400[0] + 1);
  }
  *(undefined **)this = &DAT_0032bc68;
  *(undefined8 *)(this + 0x380) = 0;
  *(undefined8 *)(this + 0x388) = 0;
  *(undefined8 *)(this + 0x390) = 0;
  *(undefined8 *)(this + 0x398) = 0;
  *(undefined8 *)(this + 0x3a0) = 0;
  *(undefined8 *)(this + 0x3a8) = 0;
  this[0x3c0] = (QPControllerNode)0x0;
  this[0x3e0] = (QPControllerNode)0x0;
  this[0x400] = (QPControllerNode)0x0;
  *(QPControllerNode **)(this + 0x3b0) = this + 0x3c0;
  *(undefined8 *)(this + 0x3b8) = 0;
  *(QPControllerNode **)(this + 0x3d0) = this + 0x3e0;
  *(undefined8 *)(this + 0x3d8) = 0;
  psVar33 = (string *)(this + 0x470);
  *(QPControllerNode **)(this + 0x3f0) = this + 0x400;
  *(undefined8 *)(this + 0x3f8) = 0;
  *(QPControllerNode **)(this + 0x410) = this + 0x420;
  *(undefined8 *)(this + 0x418) = 0;
  *(QPControllerNode **)(this + 0x430) = this + 0x440;
  *(undefined8 *)(this + 0x438) = 0;
  *(QPControllerNode **)(this + 0x450) = this + 0x460;
  *(undefined8 *)(this + 0x458) = 0;
  *(QPControllerNode **)(this + 0x470) = this + 0x480;
  *(undefined8 *)(this + 0x478) = 0;
  *(QPControllerNode **)(this + 0x490) = this + 0x4a0;
  *(undefined8 *)(this + 0x498) = 0;
  this[0x420] = (QPControllerNode)0x0;
  this[0x440] = (QPControllerNode)0x0;
  this[0x460] = (QPControllerNode)0x0;
  this[0x480] = (QPControllerNode)0x0;
  this[0x4a0] = (QPControllerNode)0x0;
  *(QPControllerNode **)(this + 0x4b0) = this + 0x4c0;
  *(undefined8 *)(this + 0x4b8) = 0;
  this[0x4c0] = (QPControllerNode)0x0;
  this[0x4e0] = (QPControllerNode)0x0;
  this[0x500] = (QPControllerNode)0x0;
  this[0x520] = (QPControllerNode)0x0;
  this[0x540] = (QPControllerNode)0x0;
  this[0x560] = (QPControllerNode)0x0;
  this[0x580] = (QPControllerNode)0x0;
  *(QPControllerNode **)(this + 0x4f0) = this + 0x500;
  *(undefined8 *)(this + 0x4f8) = 0;
  *(QPControllerNode **)(this + 0x4d0) = this + 0x4e0;
  *(undefined8 *)(this + 0x4d8) = 0;
  *(QPControllerNode **)(this + 0x510) = this + 0x520;
  *(undefined8 *)(this + 0x518) = 0;
  *(QPControllerNode **)(this + 0x530) = this + 0x540;
  *(undefined8 *)(this + 0x538) = 0;
  *(QPControllerNode **)(this + 0x550) = this + 0x560;
  *(undefined8 *)(this + 0x558) = 0;
  *(QPControllerNode **)(this + 0x570) = this + 0x580;
  *(undefined8 *)(this + 0x578) = 0;
  paVar41 = (allocator *)(this + 0x600);
  *(QPControllerNode **)(this + 0x590) = this + 0x5a0;
  *(undefined8 *)(this + 0x598) = 0;
  this[0x5a0] = (QPControllerNode)0x0;
  *(QPControllerNode **)(this + 0x5b0) = this + 0x5c0;
  *(undefined8 *)(this + 0x5b8) = 0;
  this[0x5c0] = (QPControllerNode)0x0;
  this[0x5e0] = (QPControllerNode)0x0;
  this[0x600] = (QPControllerNode)0x0;
  *(QPControllerNode **)(this + 0x5d0) = this + 0x5e0;
  *(undefined8 *)(this + 0x5d8) = 0;
  *(allocator **)(this + 0x5f0) = paVar41;
  *(undefined8 *)(this + 0x5f8) = 0;
  *(QPControllerNode **)(this + 0x610) = this + 0x620;
  *(undefined8 *)(this + 0x618) = 0;
  this[0x620] = (QPControllerNode)0x0;
  *(QPControllerNode **)(this + 0x630) = this + 0x640;
  *(undefined8 *)(this + 0x638) = 0;
  this[0x640] = (QPControllerNode)0x0;
  *(QPControllerNode **)(this + 0x650) = this + 0x660;
  *(undefined8 *)(this + 0x658) = 0;
  this[0x660] = (QPControllerNode)0x0;
  *(undefined8 *)(this + 0x698) = 0x101;
  *(QPControllerNode **)(this + 0x670) = this + 0x680;
  *(undefined8 *)(this + 0x678) = 0;
  this[0x680] = (QPControllerNode)0x0;
  *(undefined8 *)(this + 0x690) = 0;
  *(undefined2 *)(this + 0x6a0) = 0;
  this[0x6a2] = (QPControllerNode)0x0;
  *(undefined8 *)(this + 0x6b8) = 0;
  *(undefined8 *)(this + 0x6c0) = 0;
  *(undefined8 *)(this + 0x6b0) = 0;
  *(undefined8 *)(this + 0x6a8) = 0x3fc999999999999a;
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)(this + 0x6c8),"foot_midpoint",paVar41);
  std::__cxx11::string::string<std::allocator<char>>((string *)(this + 0x6e8),"base_link",paVar41);
  *(QPControllerNode **)(this + 0x708) = this + 0x718;
  *(undefined8 *)(this + 0x710) = 0;
  this[0x718] = (QPControllerNode)0x0;
  *(undefined8 *)(this + 0x730) = 0;
  *(undefined8 *)(this + 0x728) = 0;
  *(undefined8 *)(this + 0x740) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x738) = 0;
  *(undefined8 *)(this + 0x750) = 0;
  *(undefined8 *)(this + 0x748) = 0;
  *(undefined8 *)(this + 0x760) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x758) = 0;
  *(undefined8 *)(this + 0x770) = 0;
  *(undefined8 *)(this + 0x768) = 0;
  *(undefined8 *)(this + 0x780) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x778) = 0;
  *(undefined8 *)(this + 0x790) = 0;
  *(undefined8 *)(this + 0x788) = 0;
  *(undefined8 *)(this + 0x798) = 0;
  pinocchio::ModelTpl<double,0,pinocchio::JointCollectionDefaultTpl>::ModelTpl();
  pinocchio::DataTpl<double,0,pinocchio::JointCollectionDefaultTpl>::DataTpl
            ((ModelTpl *)(this + 0xb00));
  *(undefined8 *)(this + 0x2590) = 0;
  *(undefined8 *)(this + 0x2598) = 0;
  *(QPControllerNode **)(this + 0x25a0) = this + 0x25d0;
  *(undefined8 *)(this + 0x25a8) = 1;
  *(undefined8 *)(this + 0x25b0) = 0;
  *(undefined8 *)(this + 0x25b8) = 0;
  *(undefined8 *)(this + 0x25c8) = 0;
  psVar46 = (string *)(this + 0x25e8);
  *(undefined4 *)(this + 0x25c0) = 0x3f800000;
  *(undefined8 *)(this + 0x25d0) = 0;
  this[0x25d8] = (QPControllerNode)0x0;
  *(undefined4 *)(this + 0x25e0) = 0x1010100;
  *(undefined2 *)(this + 0x25e4) = 0x101;
  this[0x25e6] = (QPControllerNode)0x1;
  psVar26 = psVar46;
  std::__cxx11::string::string<std::allocator<char>>(psVar46,"foot_midpoint",(allocator *)psVar46);
  psVar32 = (string *)(this + 0x2608);
  std::__cxx11::string::string<std::allocator<char>>
            (psVar32,"/info/base_teleop/active_mode",(allocator *)psVar26);
  this_01 = (string *)(this + 0x2628);
  std::__cxx11::string::string<std::allocator<char>>
            (this_01,"/info/base_teleop/reanchor_seq",(allocator *)psVar26);
  this_02 = (string *)(this + 0x2648);
  std::__cxx11::string::string<std::allocator<char>>
            (this_02,"/info/base_local_odom",(allocator *)psVar26);
  this_03 = (string *)(this + 0x2668);
  std::__cxx11::string::string<std::allocator<char>>
            (this_03,"info/base_closure_error",(allocator *)psVar26);
  *(undefined8 *)(this + 0x2688) = 0x1010000000000;
  *(undefined2 *)(this + 0x2690) = 0x101;
  this[0x28e8] = (QPControllerNode)0x0;
  this[0x2a40] = (QPControllerNode)0x0;
  *(undefined8 *)(this + 0x2a48) = 0;
  *(char **)(this + 0x2a50) = "no feedback";
  *(undefined2 *)(this + 0x2a58) = 0;
  this[0x2a5a] = (QPControllerNode)0x0;
  this[0x2a68] = (QPControllerNode)0x0;
  *(undefined2 *)(this + 0x2a70) = 0;
  this[0x2a72] = (QPControllerNode)0x0;
  *(undefined8 *)(this + 0x2a78) = 0;
  *(undefined8 *)(this + 0x2a88) = 0;
  *(undefined8 *)(this + 0x2a80) = 0;
  *(undefined8 *)(this + 0x2a90) = 0;
  this[0x2a98] = (QPControllerNode)0x0;
  this[0x2aa8] = (QPControllerNode)0x0;
  *(undefined8 *)(this + 0x2ab0) = 0;
  *(undefined8 *)(this + 0x2ac0) = 0;
  *(undefined8 *)(this + 0x2ab8) = 0;
  *(undefined8 *)(this + 0x2ac8) = 0;
  this[0x2ad0] = (QPControllerNode)0x0;
  pQVar39 = this + 0x3000;
  this[0x2ae0] = (QPControllerNode)0x0;
  *(undefined8 *)(this + 0x2ae8) = 0;
  *(undefined8 *)(this + 11000) = 0;
  *(undefined8 *)(this + 0x2af0) = 0;
  *(undefined8 *)(this + 0x2b00) = 0;
  this[0x2b08] = (QPControllerNode)0x0;
  this[0x2b18] = (QPControllerNode)0x0;
  *(undefined8 *)(this + 0x2b20) = 0;
  *(undefined8 *)(this + 0x2b30) = 0;
  *(undefined8 *)(this + 0x2b28) = 0;
  *(undefined8 *)(this + 0x2b38) = 0;
  this[0x2b40] = (QPControllerNode)0x0;
  this[0x2b50] = (QPControllerNode)0x0;
  this[0x2b58] = (QPControllerNode)0x0;
  *(undefined8 *)(this + 0x2b60) = 0;
  *(undefined4 *)(this + 0x2b68) = 0;
  *(undefined8 *)(this + 0x2b70) = 0;
  *(undefined4 *)(this + 0x2b78) = 0;
  *(undefined8 *)(this + 0x2b88) = 0;
  *(undefined8 *)(this + 0x2b80) = 0;
  *(undefined8 *)(this + 0x2b98) = 0;
  *(undefined8 *)(this + 0x2b90) = 0;
  *(undefined2 *)(this + 0x2ba0) = 0;
  this[0x2bc0] = (QPControllerNode)0x0;
  *(undefined8 *)(this + 0x2bd0) = 0;
  *(undefined8 *)(this + 0x2bc8) = 0;
  *(undefined8 *)(this + 0x2be0) = 0;
  *(undefined8 *)(this + 0x2bd8) = 0;
  *(undefined2 *)(this + 0x2be8) = 1;
  this[0x2bea] = (QPControllerNode)0x0;
  *(undefined8 *)(this + 0x2bf8) = 0;
  *(undefined8 *)(this + 0x2bf0) = 0;
  *(undefined8 *)(this + 0x2c08) = 0;
  *(undefined8 *)(this + 0x2c00) = 0;
  auVar53 = NEON_fmov(0x3ff0000000000000,8);
  *(undefined8 *)(this + 0x2c18) = 0;
  *(undefined8 *)(this + 0x2c10) = 0;
  *(undefined8 *)(this + 0x2c20) = 0x3fe0000000000000;
  this[0x2c30] = (QPControllerNode)0x0;
  this[0x2c40] = (QPControllerNode)0x0;
  *(undefined8 *)(this + 0x2c50) = 0x3f70624dd2f1a9fc;
  *(undefined8 *)(this + 0x2c48) = 0x406f400000000000;
  *(undefined8 *)(this + 0x2c60) = 0x3fb999999999999a;
  *(undefined8 *)(this + 0x2c58) = 0x3fe0000000000000;
  *(undefined8 *)(this + 0x2c70) = 0x3fd6666666666666;
  *(undefined8 *)(this + 0x2c68) = 0x4000000000000000;
  *(undefined8 *)(this + 0x2c80) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x2c78) = 0x3fd3333333333333;
  *(undefined8 *)(this + 0x2c90) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x2c88) = 0x403e000000000000;
  *(undefined8 *)(this + 0x2ca0) = 0x3fd6666666666666;
  *(undefined8 *)(this + 0x2c98) = 0x4034000000000000;
  *(undefined8 *)(this + 0x2cb0) = 0x3f847ae147ae147b;
  *(undefined8 *)(this + 0x2ca8) = 0x3fd3333333333333;
  *(undefined8 *)(this + 0x2cc0) = 0x3fd0000000000000;
  *(undefined8 *)(this + 0x2cb8) = 0x3fe0000000000000;
  *(undefined8 *)(this + 0x2cd0) = 0x3fe0000000000000;
  *(undefined8 *)(this + 0x2cc8) = 0x3fd65718eb895076;
  *(undefined8 *)(this + 0x2ce0) = 0x3fd0000000000000;
  *(undefined8 *)(this + 0x2cd8) = 0x3fe921fafc8b007a;
  *(long *)(this + 0x2cf0) = auVar53._8_8_;
  *(long *)(this + 0x2ce8) = auVar53._0_8_;
  *(undefined8 *)(this + 0x2cf8) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x2d08) = 0x200000001;
  *(undefined8 *)(this + 0x2d00) = 0;
  *(undefined8 *)(this + 0x2d10) = 3;
  *(undefined4 *)(this + 0x2d18) = 0;
  this[0x2d1c] = (QPControllerNode)0x0;
  this[0x2d80] = (QPControllerNode)0x0;
  *(undefined8 *)(this + 0x2d88) = 0;
  *(undefined8 *)(this + 0x2d90) = 0;
  *(QPControllerNode **)(this + 0x2d98) = this + 0x2da8;
  *(undefined8 *)(this + 0x2da0) = 0;
  this[0x2da8] = (QPControllerNode)0x0;
  *(undefined4 *)(this + 0x2dc0) = 0;
  *(undefined8 *)(this + 0x2db8) = 0x200000006;
  *(undefined8 *)(this + 0x2dc8) = 0x3fc999999999999a;
  *(undefined8 *)(this + 0x2dd8) = 0;
  *(undefined8 *)(this + 0x2dd0) = 1;
  *(undefined2 *)(this + 0x2de0) = 0;
  *(undefined8 *)(this + 0x2de4) = 0;
  *(undefined8 *)(this + 0x2dec) = 0;
  *(QPControllerNode **)(this + 0x2df8) = this + 0x2e28;
  *(undefined8 *)(this + 0x2e00) = 1;
  *(undefined8 *)(this + 0x2e08) = 0;
  *(undefined8 *)(this + 0x2e10) = 0;
  *(undefined8 *)(this + 0x2e20) = 0;
  *(undefined4 *)(this + 0x2e18) = 0x3f800000;
  *(undefined8 *)(this + 0x2e28) = 0;
  this[0x2e48] = (QPControllerNode)0x0;
  this[0x2e68] = (QPControllerNode)0x0;
  this[0x2e88] = (QPControllerNode)0x0;
  this[0x2ea8] = (QPControllerNode)0x0;
  *(undefined8 *)(this + 0x2eb8) = 0;
  *(undefined8 *)(this + 0x2eb0) = 0;
  this[0x2ec4] = (QPControllerNode)0x0;
  this[0x2ecc] = (QPControllerNode)0x0;
  this[0x2ed1] = (QPControllerNode)0x0;
  this[0x2ed8] = (QPControllerNode)0x0;
  this[0x2ee8] = (QPControllerNode)0x0;
  this[0x2ef8] = (QPControllerNode)0x0;
  this[0x2f10] = (QPControllerNode)0x0;
  this[0x2f20] = (QPControllerNode)0x0;
  this[0x2f30] = (QPControllerNode)0x0;
  this[0x2f40] = (QPControllerNode)0x0;
  this[0x2f4c] = (QPControllerNode)0x0;
  this[0x2f88] = (QPControllerNode)0x0;
  this[0x2fa8] = (QPControllerNode)0x0;
  *(QPControllerNode **)(this + 0x2fb0) = this + 0x2fe0;
  *(undefined8 *)(this + 0x2fb8) = 1;
  *(undefined8 *)(this + 0x2fc0) = 0;
  *(undefined8 *)(this + 0x2fc8) = 0;
  *(undefined8 *)(this + 0x2fd8) = 0;
  *(undefined4 *)(this + 0x2fd0) = 0x3f800000;
  *(undefined8 *)(this + 0x2fe0) = 0;
  *(QPControllerNode **)(this + 0x2fe8) = this + 0x3018;
  *(undefined8 *)(this + 0x2ff0) = 1;
  *(undefined8 *)(this + 0x2ff8) = 0;
  *(undefined8 *)pQVar39 = 0;
  *(undefined8 *)(this + 0x3010) = 0;
  *(undefined4 *)(this + 0x3008) = 0x3f800000;
  *(undefined8 *)(this + 0x3018) = 0;
  *(undefined2 *)(this + 0x3020) = 0;
  *(undefined8 *)(this + 0x3028) = 0;
  *(undefined8 *)(this + 0x3038) = 0;
  *(undefined8 *)(this + 0x3030) = 0;
  *(QPControllerNode **)(this + 0x3040) = this + 0x3050;
  *(undefined8 *)(this + 0x3048) = 0;
  this[0x3050] = (QPControllerNode)0x0;
  *(undefined8 *)(this + 0x3060) = 0x3ff0000000000000;
  this[0x3078] = (QPControllerNode)0x0;
  this[0x3090] = (QPControllerNode)0x0;
  this[0x30a0] = (QPControllerNode)0x0;
  *(undefined8 *)(this + 0x30b0) = 0;
  *(undefined8 *)(this + 0x30a8) = 0;
  *(undefined8 *)(this + 0x30c0) = 0;
  *(undefined8 *)(this + 0x30b8) = 0;
  *(undefined8 *)(this + 0x30d0) = 0;
  *(undefined8 *)(this + 0x30c8) = 0;
  *(undefined8 *)(this + 0x30e0) = 0;
  *(undefined8 *)(this + 0x30d8) = 0;
  *(undefined8 *)(this + 0x30f0) = 0;
  *(undefined8 *)(this + 0x30e8) = 0;
  *(undefined8 *)(this + 0x3100) = 0;
  *(undefined8 *)(this + 0x30f8) = 0;
  *(undefined8 *)(this + 0x3110) = 0;
  *(undefined8 *)(this + 0x3108) = 0;
  *(undefined8 *)(this + 0x3120) = 0;
  *(undefined8 *)(this + 0x3118) = 0;
  *(undefined8 *)(this + 0x3130) = 0;
  *(undefined8 *)(this + 0x3128) = 0;
  *(undefined8 *)(this + 0x3140) = 0;
  *(undefined8 *)(this + 0x3138) = 0;
  *(undefined8 *)(this + 0x3150) = 0;
  *(undefined8 *)(this + 0x3148) = 0;
  *(undefined8 *)(this + 0x3160) = 0;
  *(undefined8 *)(this + 0x3158) = 0;
  *(undefined8 *)(this + 0x3170) = 0;
  *(undefined8 *)(this + 0x3168) = 0;
  *(undefined8 *)(this + 0x3180) = 0;
  *(undefined8 *)(this + 0x3178) = 0;
  *(undefined8 *)(this + 0x3190) = 0;
  *(undefined8 *)(this + 0x3188) = 0;
  *(undefined8 *)(this + 0x31a0) = 0;
  *(undefined8 *)(this + 0x3198) = 0;
  *(undefined8 *)(this + 0x31b0) = 0;
  *(undefined8 *)(this + 0x31a8) = 0;
  *(undefined8 *)(this + 0x31c0) = 0;
  *(undefined8 *)(this + 0x31b8) = 0;
  *(undefined8 *)(this + 0x31d0) = 0;
  *(undefined8 *)(this + 0x31c8) = 0;
  *(undefined8 *)(this + 0x31e0) = 0;
  *(undefined8 *)(this + 0x31d8) = 0;
  *(undefined8 *)(this + 0x31f0) = 0;
  *(undefined8 *)(this + 0x31e8) = 0;
  *(undefined8 *)(this + 0x3200) = 0;
  *(undefined8 *)(this + 0x31f8) = 0;
  *(undefined8 *)(this + 0x3210) = 0;
  *(undefined8 *)(this + 0x3208) = 0;
  *(undefined8 *)(this + 0x3220) = 0;
  *(undefined8 *)(this + 0x3218) = 0;
  *(undefined8 *)(this + 0x3230) = 0;
  *(undefined8 *)(this + 0x3228) = 0;
  *(undefined8 *)(this + 0x3240) = 0;
  *(undefined8 *)(this + 0x3238) = 0;
  *(undefined8 *)(this + 0x3250) = 0;
  *(undefined8 *)(this + 0x3248) = 0;
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"control/enableL",(allocator *)(this + 0x2fe8));
  local_a80 = rclcpp::QoSInitialization::from_rmw((rmw_qos_profile_s *)rmw_qos_profile_sensor_data);
  rclcpp::SensorDataQoS::SensorDataQoS((SensorDataQoS *)&local_9d0,(QoSInitialization *)local_a80);
  local_ae0 = this;
  pMVar17 = (MessageMemoryStrategy<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>>
             *)rclcpp::SubscriptionOptionsBase::SubscriptionOptionsBase
                         ((SubscriptionOptionsBase *)local_410);
  uStack_298 = 0;
  local_2a0 = 0;
  uStack_288 = 0;
  local_290 = 0;
  uStack_278 = 0;
  local_280 = 0;
  rclcpp::message_memory_strategy::
  MessageMemoryStrategy<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>>::
  create_default(pMVar17);
  pSVar38 = (SensorDataQoS *)&local_9d0;
  rclcpp::Node::
  create_subscription<std_msgs::msg::Bool_<std::allocator<void>>,QPControllerNode::QPControllerNode(rclcpp::NodeOptions_const&)::_lambda(std::shared_ptr<std_msgs::msg::Bool_<std::allocator<void>>>)_1_,std::allocator<void>,rclcpp::Subscription<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>,std_msgs::msg::Bool_<std::allocator<void>>,std_msgs::msg::Bool_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>>>
            ((string *)&local_b40,this,(string *)&local_810,(SensorDataQoS *)&local_9d0,&local_ae0,
             (string *)local_410,(KeepLast *)&local_a28);
  p_Var29 = p_Stack_b38;
  pQVar8 = local_b40;
  local_b40 = (QPControllerNode *)0x0;
  p_Stack_b38 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x2bd0);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x2bd0) = p_Var29;
  *(QPControllerNode **)(this + 0x2bc8) = pQVar8;
  if (p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18);
    if (p_Stack_b38 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b38);
    }
  }
  if (p_Stack_a20 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_a20);
  }
  rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void>>::~SubscriptionOptionsWithAllocator
            ((SubscriptionOptionsWithAllocator<std::allocator<void>> *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"control/enableR",(allocator *)pSVar38);
  auVar53 = rclcpp::QoSInitialization::from_rmw((rmw_qos_profile_s *)rmw_qos_profile_sensor_data);
  local_a80 = auVar53;
  rclcpp::SensorDataQoS::SensorDataQoS((SensorDataQoS *)&local_9d0,(QoSInitialization *)local_a80);
  local_b40 = this;
  pMVar17 = (MessageMemoryStrategy<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>>
             *)rclcpp::SubscriptionOptionsBase::SubscriptionOptionsBase
                         ((SubscriptionOptionsBase *)local_410);
  uStack_298 = 0;
  local_2a0 = 0;
  uStack_288 = 0;
  local_290 = 0;
  uStack_278 = 0;
  local_280 = 0;
  rclcpp::message_memory_strategy::
  MessageMemoryStrategy<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>>::
  create_default(pMVar17);
  pSVar38 = (SensorDataQoS *)&local_9d0;
  rclcpp::Node::
  create_subscription<std_msgs::msg::Bool_<std::allocator<void>>,QPControllerNode::QPControllerNode(rclcpp::NodeOptions_const&)::_lambda(std::shared_ptr<std_msgs::msg::Bool_<std::allocator<void>>>)_2_,std::allocator<void>,rclcpp::Subscription<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>,std_msgs::msg::Bool_<std::allocator<void>>,std_msgs::msg::Bool_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>>>
            (&local_ae0,this,(string *)&local_810,(SensorDataQoS *)&local_9d0,(string *)&local_b40,
             (string *)local_410,(KeepLast *)&local_a28);
  p_Var29 = p_Stack_ad8;
  pQVar8 = local_ae0;
  local_ae0 = (QPControllerNode *)0x0;
  p_Stack_ad8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x2be0);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x2be0) = p_Var29;
  *(QPControllerNode **)(this + 0x2bd8) = pQVar8;
  if (p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18);
    if (p_Stack_ad8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_ad8);
    }
  }
  if (p_Stack_a20 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_a20);
  }
  rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void>>::~SubscriptionOptionsWithAllocator
            ((SubscriptionOptionsWithAllocator<std::allocator<void>> *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  declare_parameters(this);
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_410,"marvin_qp_controller",(allocator *)pSVar38);
  ament_index_cpp::get_package_share_directory((string *)local_410);
  std::__cxx11::string::operator=((string *)(this + 0x3b0),(string *)&local_910);
  if (local_910 != &local_900) {
    operator_delete(local_910,CONCAT71(uStack_8ff,local_900) + 1);
  }
  if (local_410[0] != (allocator *)local_400) {
    operator_delete(local_410[0],local_400[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_410,"marvin_description",(allocator *)pSVar38);
  ament_index_cpp::get_package_share_directory((string *)local_410);
  std::__cxx11::string::operator=((string *)(this + 0x3d0),(string *)&local_810);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  if (local_410[0] != (allocator *)local_400) {
    operator_delete(local_410[0],local_400[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"debug",(allocator *)pSVar38);
  rclcpp::Node::get_parameter((string *)this);
  QVar11 = (QPControllerNode)rclcpp::Parameter::as_bool();
  this[0x25e0] = QVar11;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_910,"mink_scene_file",(allocator *)pSVar38);
  rclcpp::Node::get_parameter((string *)this);
  puVar19 = (ulong *)rclcpp::Parameter::as_string_abi_cxx11_();
  if ((puVar19[1] == 0) || (*(char *)*puVar19 == '/')) {
    local_930 = (allocator *)&local_920;
    paVar41 = (allocator *)(*puVar19 + puVar19[1]);
    std::__cxx11::string::_M_construct<char*>();
  }
  else {
    local_810 = local_800;
    std::__cxx11::string::_M_construct<char*>
              ((string *)&local_810,*(long *)(this + 0x3d0),
               *(long *)(this + 0x3d0) + *(long *)(this + 0x3d8));
    if (0x3fffffffffffffff - local_808 < 6) {
                    /* WARNING: Subroutine does not return */
      std::__throw_length_error("basic_string::append");
    }
    std::__cxx11::string::_M_append((char *)&local_810,0x2b1078);
    puVar28 = (undefined8 *)std::__cxx11::string::_M_append((char *)&local_810,*puVar19);
    local_930 = (allocator *)&local_920;
    if ((allocator *)*puVar28 == (allocator *)(puVar28 + 2)) {
      local_920 = puVar28[2];
      uStack_918 = puVar28[3];
    }
    else {
      local_920 = puVar28[2];
      local_930 = (allocator *)*puVar28;
    }
    paVar41 = (allocator *)puVar28[1];
    *puVar28 = (allocator *)(puVar28 + 2);
    puVar28[1] = 0;
    *(undefined1 *)(puVar28 + 2) = 0;
    local_928 = paVar41;
    if (local_810 != local_800) {
      operator_delete(local_810,local_800[0] + 1);
    }
  }
  local_fa0 = (string *)&local_930;
  local_fa8 = (allocator *)&local_920;
  std::__cxx11::string::operator=((string *)(this + 0x3f0),local_fa0);
  if (local_930 != local_fa8) {
    operator_delete(local_930,local_920 + 1);
  }
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_910 != &local_900) {
    operator_delete(local_910,CONCAT71(uStack_8ff,local_900) + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>((string *)&local_810,"ik_tasks_file",paVar41);
  rclcpp::Node::get_parameter((string *)this);
  rclcpp::Parameter::as_string_abi_cxx11_();
  std::__cxx11::string::_M_assign((string *)(this + 0x410));
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"ik_request_topic",paVar41);
  rclcpp::Node::get_parameter((string *)this);
  rclcpp::Parameter::as_string_abi_cxx11_();
  std::__cxx11::string::_M_assign((string *)(this + 0x430));
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>((string *)&local_810,"ik_result_topic",paVar41)
  ;
  rclcpp::Node::get_parameter((string *)this);
  rclcpp::Parameter::as_string_abi_cxx11_();
  std::__cxx11::string::_M_assign((string *)(this + 0x450));
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"publish_ik_result",paVar41);
  rclcpp::Node::get_parameter((string *)this);
  QVar11 = (QPControllerNode)rclcpp::Parameter::as_bool();
  this[0x25e1] = QVar11;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"publish_joint_cmd",paVar41);
  rclcpp::Node::get_parameter((string *)this);
  QVar11 = (QPControllerNode)rclcpp::Parameter::as_bool();
  this[0x25e2] = QVar11;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"control_frequency_hz",paVar41);
  rclcpp::Node::get_parameter((string *)this);
  dVar48 = (double)rclcpp::Parameter::as_double();
  if (dVar48 <= 1.0) {
    dVar48 = 1.0;
  }
  *(double *)(this + 0x2c48) = dVar48;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  *(double *)(this + 0x2c50) = 1.0 / *(double *)(this + 0x2c48);
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"joint_cmd_output_prefix",paVar41);
  rclcpp::Node::get_parameter((string *)this);
  plVar20 = (long *)rclcpp::Parameter::as_string_abi_cxx11_();
  local_910 = &local_900;
  std::__cxx11::string::_M_construct<char*>((string *)&local_910,*plVar20,*plVar20 + plVar20[1]);
  while (paVar41 = local_910, local_908 != 0) {
    if (*local_910 != (allocator)0x2f) goto LAB_001fd3b4;
    std::__cxx11::string::_M_erase((ulong)&local_910,0);
  }
  goto joined_r0x001fd3d4;
  while( true ) {
    std::__cxx11::string::_M_erase((ulong)&local_910,local_908 - 1U);
    paVar41 = local_910;
    if (local_908 == 0) break;
LAB_001fd3b4:
    paVar41 = local_910;
    if (local_910[local_908 - 1U] != (allocator)0x2f) break;
  }
joined_r0x001fd3d4:
  local_930 = paVar41;
  if (paVar41 == &local_900) {
    paVar41 = (allocator *)CONCAT71(uStack_8ff,local_900);
    local_930 = local_fa8;
    uStack_918 = uStack_8f8;
  }
  local_920 = CONCAT71(uStack_8ff,local_900);
  local_908 = 0;
  local_900 = (allocator)0x0;
  local_910 = &local_900;
  std::__cxx11::string::operator=(psVar33,local_fa0);
  if (local_930 != local_fa8) {
    operator_delete(local_930,local_920 + 1);
  }
  if (local_910 != &local_900) {
    operator_delete(local_910,CONCAT71(uStack_8ff,local_900) + 1);
  }
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"ik_request_mux_active_source_topic",paVar41);
  rclcpp::Node::get_parameter((string *)this);
  rclcpp::Parameter::as_string_abi_cxx11_();
  std::__cxx11::string::_M_assign((string *)(this + 0x490));
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"vr_connected_topic",paVar41);
  rclcpp::Node::get_parameter((string *)this);
  rclcpp::Parameter::as_string_abi_cxx11_();
  std::__cxx11::string::_M_assign((string *)(this + 0x4b0));
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"require_vr_connected_for_teleop",paVar41);
  rclcpp::Node::get_parameter((string *)this);
  QVar11 = (QPControllerNode)rclcpp::Parameter::as_bool();
  this[0x268f] = QVar11;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  this[0x2dda] = this[0x268f];
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"teleop_mode_topic",paVar41);
  rclcpp::Node::get_parameter((string *)this);
  rclcpp::Parameter::as_string_abi_cxx11_();
  std::__cxx11::string::_M_assign((string *)(this + 0x4d0));
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"body_pose_mode_topic",paVar41);
  rclcpp::Node::get_parameter((string *)this);
  rclcpp::Parameter::as_string_abi_cxx11_();
  std::__cxx11::string::_M_assign((string *)(this + 0x4f0));
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"teleop_full_body_mode_value",paVar41);
  rclcpp::Node::get_parameter((string *)this);
  uVar14 = rclcpp::Parameter::as_int();
  *(undefined4 *)(this + 0x2d04) = uVar14;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"teleop_arms_only_mode_value",paVar41);
  rclcpp::Node::get_parameter((string *)this);
  uVar14 = rclcpp::Parameter::as_int();
  *(undefined4 *)(this + 0x2d08) = uVar14;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"teleop_arms_head_mode_value",paVar41);
  rclcpp::Node::get_parameter((string *)this);
  uVar14 = rclcpp::Parameter::as_int();
  *(undefined4 *)(this + 0x2d0c) = uVar14;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"teleop_arms_body_mode_value",paVar41);
  rclcpp::Node::get_parameter((string *)this);
  uVar14 = rclcpp::Parameter::as_int();
  *(undefined4 *)(this + 0x2d10) = uVar14;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"teleop_ik_source_index",paVar41);
  rclcpp::Node::get_parameter((string *)this);
  uVar14 = rclcpp::Parameter::as_int();
  *(undefined4 *)(this + 0x2d14) = uVar14;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"body_height_only",paVar41);
  rclcpp::Node::get_parameter((string *)this);
  QVar11 = (QPControllerNode)rclcpp::Parameter::as_bool();
  this[0x2d1c] = QVar11;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"use_incremental_hand_targets",paVar41);
  rclcpp::Node::get_parameter((string *)this);
  QVar11 = (QPControllerNode)rclcpp::Parameter::as_bool();
  this[0x2dde] = QVar11;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"teleop_full_body_transition_duration",paVar41);
  rclcpp::Node::get_parameter((string *)this);
  dVar48 = (double)rclcpp::Parameter::as_double();
  if (dVar48 <= 0.0) {
    dVar48 = 0.0;
  }
  *(double *)(this + 0x2c70) = dVar48;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"ik_request_timeout",paVar41);
  rclcpp::Node::get_parameter((string *)this);
  dVar48 = (double)rclcpp::Parameter::as_double();
  if (dVar48 <= 0.0) {
    dVar48 = 0.0;
  }
  *(double *)(this + 0x2c58) = dVar48;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"teleop_hold_disarm_delay",paVar41);
  rclcpp::Node::get_parameter((string *)this);
  dVar48 = (double)rclcpp::Parameter::as_double();
  if (dVar48 <= 0.0) {
    dVar48 = 0.0;
  }
  *(double *)(this + 0x2c60) = dVar48;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"joint_cmd_output_ramp_duration",paVar41);
  rclcpp::Node::get_parameter((string *)this);
  dVar48 = (double)rclcpp::Parameter::as_double();
  if (dVar48 <= 0.0) {
    dVar48 = 0.0;
  }
  *(double *)(this + 0x2c68) = dVar48;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"go_home_joint_speed",paVar41);
  rclcpp::Node::get_parameter((string *)this);
  dVar48 = (double)rclcpp::Parameter::as_double();
  if (dVar48 <= 0.01) {
    dVar48 = 0.01;
  }
  *(double *)(this + 0x2c78) = dVar48;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"go_home_min_duration",paVar41);
  rclcpp::Node::get_parameter((string *)this);
  dVar48 = (double)rclcpp::Parameter::as_double();
  if (dVar48 <= 0.0) {
    dVar48 = 0.0;
  }
  *(double *)(this + 0x2c80) = dVar48;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"require_go_home_on_startup",paVar41);
  rclcpp::Node::get_parameter((string *)this);
  bVar12 = rclcpp::Parameter::as_bool();
  this[0x3021] = (QPControllerNode)(bVar12 ^ 1);
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"joint_smoother_w",(allocator *)pQVar39);
  rclcpp::Node::get_parameter((string *)this);
  dVar48 = (double)rclcpp::Parameter::as_double();
  if (dVar48 <= 0.0) {
    dVar48 = 0.0;
  }
  *(double *)(this + 0x2c88) = dVar48;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"joint_smoother_z",(allocator *)pQVar39);
  rclcpp::Node::get_parameter((string *)this);
  dVar48 = (double)rclcpp::Parameter::as_double();
  if (dVar48 <= 0.0) {
    dVar48 = 0.0;
  }
  *(double *)(this + 0x2c90) = dVar48;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"robot_joint_feedback_topic",(allocator *)pQVar39);
  rclcpp::Node::get_parameter((string *)this);
  rclcpp::Parameter::as_string_abi_cxx11_();
  std::__cxx11::string::_M_assign((string *)(this + 0x510));
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"sync_from_robot_feedback_on_startup",(allocator *)pQVar39);
  rclcpp::Node::get_parameter((string *)this);
  QVar11 = (QPControllerNode)rclcpp::Parameter::as_bool();
  this[0x268d] = QVar11;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"require_robot_movable_for_ik_request",(allocator *)pQVar39);
  rclcpp::Node::get_parameter((string *)this);
  QVar11 = (QPControllerNode)rclcpp::Parameter::as_bool();
  this[0x268e] = QVar11;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"joint_cmd_mux_active_source_topic",(allocator *)pQVar39);
  rclcpp::Node::get_parameter((string *)this);
  rclcpp::Parameter::as_string_abi_cxx11_();
  std::__cxx11::string::_M_assign((string *)(this + 0x530));
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"joint_cmd_mux_latest_joint_cmd_topic",(allocator *)pQVar39);
  rclcpp::Node::get_parameter((string *)this);
  rclcpp::Parameter::as_string_abi_cxx11_();
  std::__cxx11::string::_M_assign((string *)(this + 0x550));
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"joint_cmd_mux_switch_seed_joint_cmd_topic",(allocator *)pQVar39);
  rclcpp::Node::get_parameter((string *)this);
  rclcpp::Parameter::as_string_abi_cxx11_();
  std::__cxx11::string::_M_assign((string *)(this + 0x570));
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"joint_cmd_mux_qp_source_index",(allocator *)pQVar39);
  rclcpp::Node::get_parameter((string *)this);
  uVar14 = rclcpp::Parameter::as_int();
  *(undefined4 *)(this + 0x2d00) = uVar14;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"sync_from_latest_joint_cmd_on_startup",(allocator *)pQVar39);
  rclcpp::Node::get_parameter((string *)this);
  QVar11 = (QPControllerNode)rclcpp::Parameter::as_bool();
  this[0x2690] = QVar11;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"sync_on_qp_mux_switch",(allocator *)pQVar39);
  rclcpp::Node::get_parameter((string *)this);
  QVar11 = (QPControllerNode)rclcpp::Parameter::as_bool();
  this[0x2691] = QVar11;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"body_joint_num",(allocator *)pQVar39);
  rclcpp::Node::get_parameter((string *)this);
  uVar14 = rclcpp::Parameter::as_int();
  *(undefined4 *)(this + 0x2db8) = uVar14;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"robot_body_active",(allocator *)pQVar39);
  rclcpp::Node::get_parameter((string *)this);
  cVar13 = rclcpp::Parameter::as_bool();
  QVar11 = (QPControllerNode)0x0;
  if (cVar13 != '\0') {
    QVar11 = (QPControllerNode)(0 < *(int *)(this + 0x2db8));
  }
  this[0x2be8] = QVar11;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"robot_lift_active",(allocator *)pQVar39);
  rclcpp::Node::get_parameter((string *)this);
  QVar11 = (QPControllerNode)rclcpp::Parameter::as_bool();
  this[0x2be9] = QVar11;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"robot_body_movable_modes",(allocator *)pQVar39);
  rclcpp::Node::get_parameter((string *)this);
  pvVar21 = (vector *)rclcpp::Parameter::as_integer_array();
  std::vector<long,std::allocator<long>>::operator=
            ((vector<long,std::allocator<long>> *)(this + 0x2bf0),pvVar21);
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"robot_lift_movable_modes",(allocator *)pQVar39);
  rclcpp::Node::get_parameter((string *)this);
  pvVar21 = (vector *)rclcpp::Parameter::as_integer_array();
  std::vector<long,std::allocator<long>>::operator=
            ((vector<long,std::allocator<long>> *)(this + 0x2c08),pvVar21);
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"require_joint_cmd_mux",(allocator *)pQVar39);
  rclcpp::Node::get_parameter((string *)this);
  QVar11 = (QPControllerNode)rclcpp::Parameter::as_bool();
  this[0x2bea] = QVar11;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"robot_feedback_timeout",(allocator *)pQVar39);
  rclcpp::Node::get_parameter((string *)this);
  dVar48 = (double)rclcpp::Parameter::as_double();
  if (dVar48 <= 0.01) {
    dVar48 = 0.01;
  }
  *(double *)(this + 0x2c20) = dVar48;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"ik_head_joint_count",(allocator *)pQVar39);
  rclcpp::Node::get_parameter((string *)this);
  uVar14 = rclcpp::Parameter::as_int();
  *(undefined4 *)(this + 0x2dbc) = uVar14;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"support_frame_enabled",(allocator *)pQVar39);
  rclcpp::Node::get_parameter((string *)this);
  QVar11 = (QPControllerNode)rclcpp::Parameter::as_bool();
  this[0x25e4] = QVar11;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"support_frame_filter_alpha",(allocator *)pQVar39);
  rclcpp::Node::get_parameter((string *)this);
  dVar48 = (double)rclcpp::Parameter::as_double();
  if (dVar48 < 0.0) {
    dVar48 = 0.0;
  }
  else if (1.0 < dVar48) {
    dVar48 = 1.0;
  }
  *(double *)(this + 0x2dc8) = dVar48;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"support_frame_use_z",(allocator *)pQVar39);
  rclcpp::Node::get_parameter((string *)this);
  QVar11 = (QPControllerNode)rclcpp::Parameter::as_bool();
  this[0x25e5] = QVar11;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"support_frame_use_yaw",(allocator *)pQVar39);
  rclcpp::Node::get_parameter((string *)this);
  QVar11 = (QPControllerNode)rclcpp::Parameter::as_bool();
  this[0x25e6] = QVar11;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"support_frame_source",(allocator *)pQVar39);
  rclcpp::Node::get_parameter((string *)this);
  rclcpp::Parameter::as_string_abi_cxx11_();
  std::__cxx11::string::_M_assign(psVar46);
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"base_teleop_mode_topic",(allocator *)pQVar39);
  rclcpp::Node::get_parameter((string *)this);
  rclcpp::Parameter::as_string_abi_cxx11_();
  std::__cxx11::string::_M_assign(psVar32);
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"base_teleop_reanchor_topic",(allocator *)pQVar39);
  rclcpp::Node::get_parameter((string *)this);
  rclcpp::Parameter::as_string_abi_cxx11_();
  std::__cxx11::string::_M_assign(this_01);
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"base_closure_enabled",(allocator *)pQVar39);
  rclcpp::Node::get_parameter((string *)this);
  QVar11 = (QPControllerNode)rclcpp::Parameter::as_bool();
  this[0x2688] = QVar11;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"base_local_odom_topic",(allocator *)pQVar39);
  rclcpp::Node::get_parameter((string *)this);
  rclcpp::Parameter::as_string_abi_cxx11_();
  std::__cxx11::string::_M_assign(this_02);
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"base_closure_error_topic",(allocator *)pQVar39);
  rclcpp::Node::get_parameter((string *)this);
  rclcpp::Parameter::as_string_abi_cxx11_();
  std::__cxx11::string::_M_assign(this_03);
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"base_odom_filter_alpha",(allocator *)pQVar39);
  rclcpp::Node::get_parameter((string *)this);
  dVar48 = (double)rclcpp::Parameter::as_double();
  if (dVar48 < 0.0) {
    dVar48 = 0.0;
  }
  else if (1.0 < dVar48) {
    dVar48 = 1.0;
  }
  *(double *)(this + 0x2ca0) = dVar48;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"base_odom_timeout",(allocator *)pQVar39);
  rclcpp::Node::get_parameter((string *)this);
  dVar48 = (double)rclcpp::Parameter::as_double();
  if (dVar48 <= 0.01) {
    dVar48 = 0.01;
  }
  *(double *)(this + 0x2ca8) = dVar48;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"base_odom_extrapolation_limit",(allocator *)pQVar39);
  rclcpp::Node::get_parameter((string *)this);
  dVar48 = (double)rclcpp::Parameter::as_double();
  if (dVar48 <= 0.0) {
    dVar48 = 0.0;
  }
  *(double *)(this + 0x2cb0) = dVar48;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"base_closure_fade_time",(allocator *)pQVar39);
  rclcpp::Node::get_parameter((string *)this);
  dVar48 = (double)rclcpp::Parameter::as_double();
  if (dVar48 <= 0.0) {
    dVar48 = 0.0;
  }
  *(double *)(this + 0x2cb8) = dVar48;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"base_closure_max_radius",(allocator *)pQVar39);
  rclcpp::Node::get_parameter((string *)this);
  dVar48 = (double)rclcpp::Parameter::as_double();
  if (dVar48 <= 0.0) {
    dVar48 = 0.0;
  }
  *(double *)(this + 0x2cc0) = dVar48;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"base_closure_max_yaw",(allocator *)pQVar39);
  rclcpp::Node::get_parameter((string *)this);
  dVar48 = (double)rclcpp::Parameter::as_double();
  if (dVar48 <= 0.0) {
    dVar48 = 0.0;
  }
  *(double *)(this + 0x2cc8) = dVar48;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"base_odom_jump_translation",(allocator *)pQVar39);
  rclcpp::Node::get_parameter((string *)this);
  dVar48 = (double)rclcpp::Parameter::as_double();
  if (dVar48 <= 0.0) {
    dVar48 = 0.0;
  }
  *(double *)(this + 0x2cd0) = dVar48;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"base_odom_jump_yaw",(allocator *)pQVar39);
  rclcpp::Node::get_parameter((string *)this);
  dVar48 = (double)rclcpp::Parameter::as_double();
  if (dVar48 <= 0.0) {
    dVar48 = 0.0;
  }
  *(double *)(this + 0x2cd8) = dVar48;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"base_closure_body_energy_scale",(allocator *)pQVar39);
  rclcpp::Node::get_parameter((string *)this);
  dVar48 = (double)rclcpp::Parameter::as_double();
  if (dVar48 <= 0.0) {
    dVar48 = 0.0;
  }
  *(double *)(this + 0x2ce0) = dVar48;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"ik_request_default_frame",(allocator *)pQVar39);
  rclcpp::Node::get_parameter((string *)this);
  rclcpp::Parameter::as_string_abi_cxx11_();
  std::__cxx11::string::_M_assign((string *)(this + 0x5b0));
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"support_frame_marker_topic",(allocator *)pQVar39);
  rclcpp::Node::get_parameter((string *)this);
  rclcpp::Parameter::as_string_abi_cxx11_();
  std::__cxx11::string::_M_assign((string *)(this + 0x5d0));
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"visual_output_frame",(allocator *)pQVar39);
  rclcpp::Node::get_parameter((string *)this);
  rclcpp::Parameter::as_string_abi_cxx11_();
  std::__cxx11::string::_M_assign((string *)(this + 0x5f0));
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"base_pose_frame",(allocator *)pQVar39);
  rclcpp::Node::get_parameter((string *)this);
  rclcpp::Parameter::as_string_abi_cxx11_();
  std::__cxx11::string::_M_assign((string *)(this + 0x610));
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"base_pose_topic",(allocator *)pQVar39);
  rclcpp::Node::get_parameter((string *)this);
  rclcpp::Parameter::as_string_abi_cxx11_();
  std::__cxx11::string::_M_assign((string *)(this + 0x630));
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"upper_body_ik_result_topic",(allocator *)pQVar39);
  rclcpp::Node::get_parameter((string *)this);
  rclcpp::Parameter::as_string_abi_cxx11_();
  std::__cxx11::string::_M_assign((string *)(this + 0x650));
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"upper_body_ik_markers_topic",(allocator *)pQVar39);
  rclcpp::Node::get_parameter((string *)this);
  rclcpp::Parameter::as_string_abi_cxx11_();
  std::__cxx11::string::_M_assign((string *)(this + 0x670));
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"visual_debug_rate_hz",(allocator *)pQVar39);
  rclcpp::Node::get_parameter((string *)this);
  dVar48 = (double)rclcpp::Parameter::as_double();
  if (dVar48 <= 0.0) {
    dVar48 = 0.0;
  }
  *(double *)(this + 0x2c98) = dVar48;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  local_8f0 = local_8e0;
  local_900 = (allocator)0x0;
  local_8e0[0] = (allocator)0x0;
  local_908 = 0;
  uStack_8e8 = 0;
  local_910 = &local_900;
  std::__cxx11::string::string<std::allocator<char>>(asStack_8d0,"ik_tasks.yaml",local_8f0);
  paVar41 = local_8a0;
  local_890 = local_880;
  local_8a0[0] = (allocator)0x0;
  local_880[0] = 0;
  uStack_8a8 = 0;
  uStack_888 = 0;
  uStack_868 = 0x3fe0000000000000;
  local_870 = 0x3f70624dd2f1a9fc;
  uStack_858 = 0x3f1a36e2eb1c432d;
  local_860 = 0x3fc999999999999a;
  uStack_848 = 0x3f747ae147ae147b;
  local_850 = 0x3eb0c6f7a0b5ed8d;
  local_840 = 0x3fc3333333333333;
  local_8b0 = paVar41;
  std::__cxx11::string::string<std::allocator<char>>(asStack_838,"daqp",paVar41);
  std::__cxx11::string::_M_assign((string *)&local_910);
  std::__cxx11::string::_M_assign((string *)&local_8f0);
  std::__cxx11::string::_M_assign(asStack_8d0);
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"collision_pairs_file",paVar41);
  rclcpp::Node::get_parameter((string *)this);
  rclcpp::Parameter::as_string_abi_cxx11_();
  std::__cxx11::string::_M_assign((string *)&local_8b0);
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"velocity_limits_file",paVar41);
  rclcpp::Node::get_parameter((string *)this);
  rclcpp::Parameter::as_string_abi_cxx11_();
  std::__cxx11::string::_M_assign((string *)&local_890);
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  local_870 = *(undefined8 *)(this + 0x2c50);
  std::__cxx11::string::string<std::allocator<char>>((string *)&local_810,"posture_cost",paVar41);
  rclcpp::Node::get_parameter((string *)this);
  uStack_868 = rclcpp::Parameter::as_double();
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>((string *)&local_810,"damping_cost",paVar41);
  rclcpp::Node::get_parameter((string *)this);
  local_860 = rclcpp::Parameter::as_double();
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>((string *)&local_810,"kinetic_cost",paVar41);
  rclcpp::Node::get_parameter((string *)this);
  uStack_858 = rclcpp::Parameter::as_double();
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>((string *)&local_810,"qp_damping",paVar41);
  rclcpp::Node::get_parameter((string *)this);
  local_850 = rclcpp::Parameter::as_double();
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"collision_minimum_distance",paVar41);
  rclcpp::Node::get_parameter((string *)this);
  uStack_848 = rclcpp::Parameter::as_double();
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"collision_detection_distance",paVar41);
  rclcpp::Node::get_parameter((string *)this);
  local_840 = rclcpp::Parameter::as_double();
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>((string *)&local_810,"qp_solver",paVar41);
  rclcpp::Node::get_parameter((string *)this);
  rclcpp::Parameter::as_string_abi_cxx11_();
  std::__cxx11::string::_M_assign((string *)(this + 0x590));
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::_M_assign(asStack_838);
  this_04 = operator_new(0x2150);
  marvin_qp_controller::QpControllerCore::QpControllerCore(this_04,(Options *)&local_910);
  this_05 = *(QpControllerCore **)(this + 0x690);
  *(QpControllerCore **)(this + 0x690) = this_04;
  if (this_05 != (QpControllerCore *)0x0) {
    marvin_qp_controller::QpControllerCore::~QpControllerCore(this_05);
    operator_delete(this_05,0x2150);
  }
  initialize_teleop_groups(this);
  if (this[0x2d1c] == (QPControllerNode)0x0) goto LAB_001fb6bc;
  lVar35 = *(long *)(this + 0x690);
  uVar1 = 0;
  local_f20 = 0;
  if (*(int *)(this + 0x2db8) != 3) {
LAB_001fb448:
    piVar25 = (invalid_argument *)__cxa_allocate_exception(0x10);
    std::invalid_argument::invalid_argument
              (piVar25,"body_height_only requires the Skye waist layout and torso task");
                    /* WARNING: Subroutine does not return */
    __cxa_throw(piVar25,&std::invalid_argument::typeinfo,std::invalid_argument::~invalid_argument);
  }
  pcVar37 = "waist_joint_";
  do {
    uVar1 = uVar1 + 1;
    std::__cxx11::to_string((__cxx11 *)(ulong)uVar1,(int)pcVar37);
    std::operator+("waist_joint_",(string *)local_410);
    if (local_410[0] != (allocator *)local_400) {
      operator_delete(local_410[0],local_400[0] + 1);
    }
    sVar34 = local_808;
    plVar20 = local_810;
    puVar22 = *(undefined8 **)(lVar35 + 0x250);
    puVar36 = *(undefined8 **)(lVar35 + 600);
    lVar45 = (long)puVar36 - (long)puVar22;
    local_fe8 = lVar45 >> 5;
    uVar24 = local_fe8;
    puVar28 = puVar22;
    if (0 < lVar45 >> 7) {
      puVar42 = puVar22;
      do {
        puVar28 = puVar42;
        if (puVar28[1] == sVar34) {
          if (sVar34 == 0) goto LAB_001fb3d0;
          iVar15 = memcmp((void *)*puVar28,plVar20,sVar34);
          if (iVar15 == 0) goto LAB_001fb3d0;
        }
        if (sVar34 == puVar28[5]) {
          puVar42 = puVar28 + 4;
          if (sVar34 != 0) {
            iVar15 = memcmp((void *)puVar28[4],plVar20,sVar34);
            if (iVar15 != 0) goto LAB_001fb384;
          }
LAB_001fb560:
          lVar45 = (long)puVar42 - (long)puVar22;
          local_fe8 = lVar45 >> 5;
          puVar36 = puVar42;
          goto LAB_001fb3e0;
        }
LAB_001fb384:
        if (sVar34 == puVar28[9]) {
          puVar42 = puVar28 + 8;
          if (sVar34 != 0) {
            iVar15 = memcmp((void *)puVar28[8],plVar20,sVar34);
            if (iVar15 != 0) {
              sVar23 = puVar28[0xd];
              goto joined_r0x001fb5a0;
            }
          }
          goto LAB_001fb560;
        }
        sVar23 = puVar28[0xd];
joined_r0x001fb5a0:
        if (sVar34 == sVar23) {
          puVar42 = puVar28 + 0xc;
          if (sVar34 != 0) {
            iVar15 = memcmp((void *)puVar28[0xc],plVar20,sVar34);
            if (iVar15 != 0) goto joined_r0x001fb3a8;
          }
          goto LAB_001fb560;
        }
joined_r0x001fb3a8:
        puVar42 = puVar28 + 0x10;
      } while (puVar22 + (lVar45 >> 7) * 0x10 != puVar28 + 0x10);
      uVar24 = (long)puVar36 - (long)(puVar28 + 0x10) >> 5;
      puVar28 = puVar28 + 0x10;
    }
    if (uVar24 == 2) {
LAB_001fd5a8:
      cVar13 = std::operator==((string *)*puVar28,(string *)puVar28[1]);
      if (cVar13 == '\0') {
        puVar28 = puVar28 + 4;
LAB_001fd564:
        cVar13 = std::operator==((string *)*puVar28,(string *)puVar28[1]);
        if (cVar13 == '\0') goto LAB_001fb3e0;
      }
LAB_001fb3d0:
      lVar45 = (long)puVar28 - (long)puVar22;
      local_fe8 = lVar45 >> 5;
      puVar36 = puVar28;
    }
    else {
      if (uVar24 == 3) {
        cVar13 = std::operator==((string *)*puVar28,(string *)puVar28[1]);
        if (cVar13 == '\0') {
          puVar28 = puVar28 + 4;
          goto LAB_001fd5a8;
        }
        goto LAB_001fb3d0;
      }
      if (uVar24 == 1) goto LAB_001fd564;
    }
LAB_001fb3e0:
    plVar20 = local_810;
    if (0xfffffffc0 < lVar45) {
      piVar25 = (invalid_argument *)__cxa_allocate_exception(0x10);
      std::invalid_argument::invalid_argument
                (piVar25,"Id superior to int range. Should never happen.");
                    /* WARNING: Subroutine does not return */
      __cxa_throw(piVar25,&std::invalid_argument::typeinfo,std::invalid_argument::~invalid_argument)
      ;
    }
    lVar45 = *(long *)(lVar35 + 0x148);
    uVar24 = (*(long *)(lVar35 + 0x150) - lVar45 >> 3) * 0x4ec4ec4ec4ec4ec5;
    if (uVar24 < local_fe8 || uVar24 - local_fe8 == 0) {
LAB_001fb430:
      if (plVar20 != local_800) {
        operator_delete(plVar20,local_800[0] + 1);
      }
      goto LAB_001fb448;
    }
    sVar34 = puVar36[1];
    if (sVar34 != local_808) goto LAB_001fb430;
    if (sVar34 != 0) {
      iVar15 = memcmp((void *)*puVar36,local_810,sVar34);
      if (iVar15 != 0) goto LAB_001fb430;
    }
    this_00 = (JointIdxQVisitor *)(lVar45 + local_fe8 * 0x68 + 0x18);
    iVar15 = boost::
             variant<pinocchio::JointModelRevoluteTpl<double,0,0>,pinocchio::JointModelRevoluteTpl<double,0,1>,pinocchio::JointModelRevoluteTpl<double,0,2>,pinocchio::JointModelFreeFlyerTpl<double,0>,pinocchio::JointModelPlanarTpl<double,0>,pinocchio::JointModelRevoluteUnalignedTpl<double,0>,pinocchio::JointModelSphericalTpl<double,0>,pinocchio::JointModelSphericalZYXTpl<double,0>,pinocchio::JointModelEllipsoidTpl<double,0>,pinocchio::JointModelPrismaticTpl<double,0,0>,pinocchio::JointModelPrismaticTpl<double,0,1>,pinocchio::JointModelPrismaticTpl<double,0,2>,pinocchio::JointModelPrismaticUnalignedTpl<double,0>,pinocchio::JointModelTranslationTpl<double,0>,pinocchio::JointModelRevoluteUnboundedTpl<double,0,0>,pinocchio::JointModelRevoluteUnboundedTpl<double,0,1>,pinocchio::JointModelRevoluteUnboundedTpl<double,0,2>,pinocchio::JointModelRevoluteUnboundedUnalignedTpl<double,0>,pinocchio::JointModelHelicalTpl<double,0,0>,pinocchio::JointModelHelicalTpl<double,0,1>,pinocchio::JointModelHelicalTpl<double,0,2>,pinocchio::JointModelHelicalUnalignedTpl<double,0>,pinocchio::JointModelUniversalTpl<double,0>,boost::recursive_wrapper<pinocchio::JointModelCompositeTpl<double,0,pinocchio::JointCollectionDefaultTpl>>,boost::recursive_wrapper<pinocchio::JointModelMimicTpl<double,0,pinocchio::JointCollectionDefaultTpl>>>
             ::apply_visitor<pinocchio::JointIdxQVisitor_const>(this_00);
    if (iVar15 != local_f20) goto LAB_001fb430;
    iVar15 = boost::
             variant<pinocchio::JointModelRevoluteTpl<double,0,0>,pinocchio::JointModelRevoluteTpl<double,0,1>,pinocchio::JointModelRevoluteTpl<double,0,2>,pinocchio::JointModelFreeFlyerTpl<double,0>,pinocchio::JointModelPlanarTpl<double,0>,pinocchio::JointModelRevoluteUnalignedTpl<double,0>,pinocchio::JointModelSphericalTpl<double,0>,pinocchio::JointModelSphericalZYXTpl<double,0>,pinocchio::JointModelEllipsoidTpl<double,0>,pinocchio::JointModelPrismaticTpl<double,0,0>,pinocchio::JointModelPrismaticTpl<double,0,1>,pinocchio::JointModelPrismaticTpl<double,0,2>,pinocchio::JointModelPrismaticUnalignedTpl<double,0>,pinocchio::JointModelTranslationTpl<double,0>,pinocchio::JointModelRevoluteUnboundedTpl<double,0,0>,pinocchio::JointModelRevoluteUnboundedTpl<double,0,1>,pinocchio::JointModelRevoluteUnboundedTpl<double,0,2>,pinocchio::JointModelRevoluteUnboundedUnalignedTpl<double,0>,pinocchio::JointModelHelicalTpl<double,0,0>,pinocchio::JointModelHelicalTpl<double,0,1>,pinocchio::JointModelHelicalTpl<double,0,2>,pinocchio::JointModelHelicalUnalignedTpl<double,0>,pinocchio::JointModelUniversalTpl<double,0>,boost::recursive_wrapper<pinocchio::JointModelCompositeTpl<double,0,pinocchio::JointCollectionDefaultTpl>>,boost::recursive_wrapper<pinocchio::JointModelMimicTpl<double,0,pinocchio::JointCollectionDefaultTpl>>>
             ::apply_visitor<pinocchio::JointIdxVVisitor_const>((JointIdxVVisitor *)this_00);
    if (iVar15 != local_f20) goto LAB_001fb430;
    iVar15 = boost::
             variant<pinocchio::JointModelRevoluteTpl<double,0,0>,pinocchio::JointModelRevoluteTpl<double,0,1>,pinocchio::JointModelRevoluteTpl<double,0,2>,pinocchio::JointModelFreeFlyerTpl<double,0>,pinocchio::JointModelPlanarTpl<double,0>,pinocchio::JointModelRevoluteUnalignedTpl<double,0>,pinocchio::JointModelSphericalTpl<double,0>,pinocchio::JointModelSphericalZYXTpl<double,0>,pinocchio::JointModelEllipsoidTpl<double,0>,pinocchio::JointModelPrismaticTpl<double,0,0>,pinocchio::JointModelPrismaticTpl<double,0,1>,pinocchio::JointModelPrismaticTpl<double,0,2>,pinocchio::JointModelPrismaticUnalignedTpl<double,0>,pinocchio::JointModelTranslationTpl<double,0>,pinocchio::JointModelRevoluteUnboundedTpl<double,0,0>,pinocchio::JointModelRevoluteUnboundedTpl<double,0,1>,pinocchio::JointModelRevoluteUnboundedTpl<double,0,2>,pinocchio::JointModelRevoluteUnboundedUnalignedTpl<double,0>,pinocchio::JointModelHelicalTpl<double,0,0>,pinocchio::JointModelHelicalTpl<double,0,1>,pinocchio::JointModelHelicalTpl<double,0,2>,pinocchio::JointModelHelicalUnalignedTpl<double,0>,pinocchio::JointModelUniversalTpl<double,0>,boost::recursive_wrapper<pinocchio::JointModelCompositeTpl<double,0,pinocchio::JointCollectionDefaultTpl>>,boost::recursive_wrapper<pinocchio::JointModelMimicTpl<double,0,pinocchio::JointCollectionDefaultTpl>>>
             ::apply_visitor<pinocchio::JointNqVisitor_const>((JointNqVisitor *)this_00);
    if (iVar15 != 1) goto LAB_001fb430;
    iVar15 = boost::
             variant<pinocchio::JointModelRevoluteTpl<double,0,0>,pinocchio::JointModelRevoluteTpl<double,0,1>,pinocchio::JointModelRevoluteTpl<double,0,2>,pinocchio::JointModelFreeFlyerTpl<double,0>,pinocchio::JointModelPlanarTpl<double,0>,pinocchio::JointModelRevoluteUnalignedTpl<double,0>,pinocchio::JointModelSphericalTpl<double,0>,pinocchio::JointModelSphericalZYXTpl<double,0>,pinocchio::JointModelEllipsoidTpl<double,0>,pinocchio::JointModelPrismaticTpl<double,0,0>,pinocchio::JointModelPrismaticTpl<double,0,1>,pinocchio::JointModelPrismaticTpl<double,0,2>,pinocchio::JointModelPrismaticUnalignedTpl<double,0>,pinocchio::JointModelTranslationTpl<double,0>,pinocchio::JointModelRevoluteUnboundedTpl<double,0,0>,pinocchio::JointModelRevoluteUnboundedTpl<double,0,1>,pinocchio::JointModelRevoluteUnboundedTpl<double,0,2>,pinocchio::JointModelRevoluteUnboundedUnalignedTpl<double,0>,pinocchio::JointModelHelicalTpl<double,0,0>,pinocchio::JointModelHelicalTpl<double,0,1>,pinocchio::JointModelHelicalTpl<double,0,2>,pinocchio::JointModelHelicalUnalignedTpl<double,0>,pinocchio::JointModelUniversalTpl<double,0>,boost::recursive_wrapper<pinocchio::JointModelCompositeTpl<double,0,pinocchio::JointCollectionDefaultTpl>>,boost::recursive_wrapper<pinocchio::JointModelMimicTpl<double,0,pinocchio::JointCollectionDefaultTpl>>>
             ::apply_visitor<pinocchio::JointNvVisitor_const>((JointNvVisitor *)this_00);
    if (iVar15 != 1) goto LAB_001fb430;
    if (local_f20 == 0) {
      boost::
      variant<pinocchio::JointModelRevoluteTpl<double,0,0>,pinocchio::JointModelRevoluteTpl<double,0,1>,pinocchio::JointModelRevoluteTpl<double,0,2>,pinocchio::JointModelFreeFlyerTpl<double,0>,pinocchio::JointModelPlanarTpl<double,0>,pinocchio::JointModelRevoluteUnalignedTpl<double,0>,pinocchio::JointModelSphericalTpl<double,0>,pinocchio::JointModelSphericalZYXTpl<double,0>,pinocchio::JointModelEllipsoidTpl<double,0>,pinocchio::JointModelPrismaticTpl<double,0,0>,pinocchio::JointModelPrismaticTpl<double,0,1>,pinocchio::JointModelPrismaticTpl<double,0,2>,pinocchio::JointModelPrismaticUnalignedTpl<double,0>,pinocchio::JointModelTranslationTpl<double,0>,pinocchio::JointModelRevoluteUnboundedTpl<double,0,0>,pinocchio::JointModelRevoluteUnboundedTpl<double,0,1>,pinocchio::JointModelRevoluteUnboundedTpl<double,0,2>,pinocchio::JointModelRevoluteUnboundedUnalignedTpl<double,0>,pinocchio::JointModelHelicalTpl<double,0,0>,pinocchio::JointModelHelicalTpl<double,0,1>,pinocchio::JointModelHelicalTpl<double,0,2>,pinocchio::JointModelHelicalUnalignedTpl<double,0>,pinocchio::JointModelUniversalTpl<double,0>,boost::recursive_wrapper<pinocchio::JointModelCompositeTpl<double,0,pinocchio::JointCollectionDefaultTpl>>,boost::recursive_wrapper<pinocchio::JointModelMimicTpl<double,0,pinocchio::JointCollectionDefaultTpl>>>
      ::apply_visitor<pinocchio::JointModelShortnameVisitor_const>
                ((variant<pinocchio::JointModelRevoluteTpl<double,0,0>,pinocchio::JointModelRevoluteTpl<double,0,1>,pinocchio::JointModelRevoluteTpl<double,0,2>,pinocchio::JointModelFreeFlyerTpl<double,0>,pinocchio::JointModelPlanarTpl<double,0>,pinocchio::JointModelRevoluteUnalignedTpl<double,0>,pinocchio::JointModelSphericalTpl<double,0>,pinocchio::JointModelSphericalZYXTpl<double,0>,pinocchio::JointModelEllipsoidTpl<double,0>,pinocchio::JointModelPrismaticTpl<double,0,0>,pinocchio::JointModelPrismaticTpl<double,0,1>,pinocchio::JointModelPrismaticTpl<double,0,2>,pinocchio::JointModelPrismaticUnalignedTpl<double,0>,pinocchio::JointModelTranslationTpl<double,0>,pinocchio::JointModelRevoluteUnboundedTpl<double,0,0>,pinocchio::JointModelRevoluteUnboundedTpl<double,0,1>,pinocchio::JointModelRevoluteUnboundedTpl<double,0,2>,pinocchio::JointModelRevoluteUnboundedUnalignedTpl<double,0>,pinocchio::JointModelHelicalTpl<double,0,0>,pinocchio::JointModelHelicalTpl<double,0,1>,pinocchio::JointModelHelicalTpl<double,0,2>,pinocchio::JointModelHelicalUnalignedTpl<double,0>,pinocchio::JointModelUniversalTpl<double,0>,boost::recursive_wrapper<pinocchio::JointModelCompositeTpl<double,0,pinocchio::JointCollectionDefaultTpl>>,boost::recursive_wrapper<pinocchio::JointModelMimicTpl<double,0,pinocchio::JointCollectionDefaultTpl>>>
                  *)this_00,aJStack_d08);
      iVar15 = std::__cxx11::string::compare((char *)local_410);
      bVar10 = iVar15 == 0;
      pcVar37 = extraout_x1;
      paVar41 = local_410[0];
      if (local_410[0] != (allocator *)local_400) {
        operator_delete(local_410[0],local_400[0] + 1);
        pcVar37 = extraout_x1_00;
      }
      bVar7 = bVar10 && (int)uVar1 < 3;
    }
    else {
      boost::
      variant<pinocchio::JointModelRevoluteTpl<double,0,0>,pinocchio::JointModelRevoluteTpl<double,0,1>,pinocchio::JointModelRevoluteTpl<double,0,2>,pinocchio::JointModelFreeFlyerTpl<double,0>,pinocchio::JointModelPlanarTpl<double,0>,pinocchio::JointModelRevoluteUnalignedTpl<double,0>,pinocchio::JointModelSphericalTpl<double,0>,pinocchio::JointModelSphericalZYXTpl<double,0>,pinocchio::JointModelEllipsoidTpl<double,0>,pinocchio::JointModelPrismaticTpl<double,0,0>,pinocchio::JointModelPrismaticTpl<double,0,1>,pinocchio::JointModelPrismaticTpl<double,0,2>,pinocchio::JointModelPrismaticUnalignedTpl<double,0>,pinocchio::JointModelTranslationTpl<double,0>,pinocchio::JointModelRevoluteUnboundedTpl<double,0,0>,pinocchio::JointModelRevoluteUnboundedTpl<double,0,1>,pinocchio::JointModelRevoluteUnboundedTpl<double,0,2>,pinocchio::JointModelRevoluteUnboundedUnalignedTpl<double,0>,pinocchio::JointModelHelicalTpl<double,0,0>,pinocchio::JointModelHelicalTpl<double,0,1>,pinocchio::JointModelHelicalTpl<double,0,2>,pinocchio::JointModelHelicalUnalignedTpl<double,0>,pinocchio::JointModelUniversalTpl<double,0>,boost::recursive_wrapper<pinocchio::JointModelCompositeTpl<double,0,pinocchio::JointCollectionDefaultTpl>>,boost::recursive_wrapper<pinocchio::JointModelMimicTpl<double,0,pinocchio::JointCollectionDefaultTpl>>>
      ::apply_visitor<pinocchio::JointModelShortnameVisitor_const>
                ((variant<pinocchio::JointModelRevoluteTpl<double,0,0>,pinocchio::JointModelRevoluteTpl<double,0,1>,pinocchio::JointModelRevoluteTpl<double,0,2>,pinocchio::JointModelFreeFlyerTpl<double,0>,pinocchio::JointModelPlanarTpl<double,0>,pinocchio::JointModelRevoluteUnalignedTpl<double,0>,pinocchio::JointModelSphericalTpl<double,0>,pinocchio::JointModelSphericalZYXTpl<double,0>,pinocchio::JointModelEllipsoidTpl<double,0>,pinocchio::JointModelPrismaticTpl<double,0,0>,pinocchio::JointModelPrismaticTpl<double,0,1>,pinocchio::JointModelPrismaticTpl<double,0,2>,pinocchio::JointModelPrismaticUnalignedTpl<double,0>,pinocchio::JointModelTranslationTpl<double,0>,pinocchio::JointModelRevoluteUnboundedTpl<double,0,0>,pinocchio::JointModelRevoluteUnboundedTpl<double,0,1>,pinocchio::JointModelRevoluteUnboundedTpl<double,0,2>,pinocchio::JointModelRevoluteUnboundedUnalignedTpl<double,0>,pinocchio::JointModelHelicalTpl<double,0,0>,pinocchio::JointModelHelicalTpl<double,0,1>,pinocchio::JointModelHelicalTpl<double,0,2>,pinocchio::JointModelHelicalUnalignedTpl<double,0>,pinocchio::JointModelUniversalTpl<double,0>,boost::recursive_wrapper<pinocchio::JointModelCompositeTpl<double,0,pinocchio::JointCollectionDefaultTpl>>,boost::recursive_wrapper<pinocchio::JointModelMimicTpl<double,0,pinocchio::JointCollectionDefaultTpl>>>
                  *)this_00,aJStack_d00);
      auVar53 = std::__cxx11::string::find((char *)local_410,0x2b0c48,0);
      pcVar37 = auVar53._8_8_;
      bVar10 = auVar53._0_8_ == 0;
      paVar41 = local_410[0];
      if (local_410[0] != (allocator *)local_400) {
        operator_delete(local_410[0],local_400[0] + 1);
        pcVar37 = extraout_x1_02;
      }
      bVar7 = bVar10 && (int)uVar1 < 3;
    }
    if (local_810 != local_800) {
      paVar41 = (allocator *)(ulong)(local_f20 + 1);
      operator_delete(local_810,local_800[0] + 1);
      pcVar37 = extraout_x1_01;
    }
    local_f20 = local_f20 + 1;
  } while (bVar7);
  if (!bVar10) goto LAB_001fb448;
  psVar46 = *(string **)(this + 0x690);
  std::__cxx11::string::string<std::allocator<char>>((string *)&local_810,"torso",paVar41);
  marvin_qp_controller::QpControllerCore::task_frame_name(psVar46);
  if (local_3f0 == '\0') {
    if (local_810 != local_800) {
      operator_delete(local_810,local_800[0] + 1);
    }
    goto LAB_001fb448;
  }
  local_3f0 = '\0';
  if (local_410[0] != (allocator *)local_400) {
    operator_delete(local_410[0],local_400[0] + 1);
  }
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  if ((this[0x2ecc] == (QPControllerNode)0x0) ||
     (*(int *)(this + 0x2ec8) == *(int *)(this + 0x2d14))) {
    iVar15 = *(int *)(this + 0x2d18);
    if (iVar15 == *(int *)(this + 0x2d08)) {
      uVar1 = *(uint *)(this + 0x2db8);
      uVar44 = 0;
      local_f1c = uVar1;
      if ((int)uVar1 < 0) {
        uVar1 = 0;
        local_f1c = uVar1;
      }
    }
    else {
      if (iVar15 == *(int *)(this + 0x2d0c)) {
        local_f1c = *(uint *)(this + 0x2db8);
        uVar44 = 0;
        if ((int)local_f1c < 0) {
          local_f1c = 0;
        }
      }
      else {
        local_f1c = 3;
        if (this[0x2d1c] == (QPControllerNode)0x0) {
          local_f1c = 0;
        }
        uVar44 = (uint)(this[0x2d1c] != (QPControllerNode)0x0);
      }
      local_cf8 = uVar44;
      uVar9 = local_f1c;
      if (iVar15 != *(int *)(this + 0x2d10)) goto LAB_001fb69c;
      uVar1 = *(uint *)(this + 0x2db8);
      if ((int)uVar1 < 0) {
        uVar1 = 0;
      }
    }
    if (*(int *)(this + 0x2dbc) < 1) {
      local_cf8 = uVar44;
      uVar9 = local_f1c;
      if ((int)local_f1c <= (int)uVar44) {
        local_cf8 = uVar1;
        uVar9 = uVar1;
      }
    }
    else {
      uVar3 = *(int *)(this + 0x2dbc) + uVar1;
      local_cf8 = uVar1;
      uVar9 = uVar3;
      if (((int)uVar44 < (int)local_f1c) &&
         (local_cf8 = uVar44, uVar9 = local_f1c, (int)uVar1 < (int)uVar3)) {
        if ((int)uVar44 < (int)uVar1) {
          uVar1 = uVar44;
        }
        local_cf8 = uVar1;
        if ((int)local_f1c < (int)uVar3) {
          uVar9 = uVar3;
        }
      }
    }
  }
  else {
    local_f1c = 0;
    local_cf8 = 0;
    uVar9 = local_f1c;
  }
LAB_001fb69c:
  local_f1c = uVar9;
  local_cf4 = local_f1c;
  set_locked_velocity_range(this,(DofRange *)&local_cf8,"Skye height_only initialized");
LAB_001fb6bc:
  pIVar54 = *(IkRequestBaseOffset **)(this + 0x2dc8);
  QVar11 = this[0x25e4];
  QVar6 = this[0x25e5];
  local_810 = local_800;
  std::__cxx11::string::_M_construct<char*>
            ((string *)&local_810,*(long *)(this + 0x5b0),
             *(long *)(this + 0x5b0) + *(long *)(this + 0x5b8));
  local_410[0] = (allocator *)local_400;
  std::__cxx11::string::_M_construct<char*>
            ((string *)local_410,*(long *)(this + 0x25e8),
             *(long *)(this + 0x25e8) + *(long *)(this + 0x25f0));
  marvin_qp_controller::IkRequestBaseOffset::configure
            (pIVar54,(IkRequestBaseOffset *)(this + 0x698),QVar11,QVar6,(string *)&local_810,
             (string *)local_410,this[0x25e6]);
  if (local_410[0] != (allocator *)local_400) {
    operator_delete(local_410[0],local_400[0] + 1);
  }
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  marvin_qp_controller::IkRequestBaseOffset::configure_closure
            ((IkRequestBaseOffset *)(this + 0x698),(bool)this[0x2688]);
  paVar41 = (allocator *)&local_9d0;
  local_9d0 = (string *)0x0;
  p_Stack_9c8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_9c0 = (string *)0x0;
  local_968 = 0;
  local_960 = 0;
  local_970 = &local_960;
  psVar26 = operator_new(0xe0);
  ppuVar47 = &(anonymous_namespace)::kUpperBodyTaskNames;
  psVar46 = psVar26 + 0xe0;
  local_9d0 = psVar26;
  local_9c0 = psVar46;
  do {
    std::__cxx11::string::string<std::allocator<char>>(psVar26,*ppuVar47,paVar41);
    psVar26 = psVar26 + 0x20;
    ppuVar47 = ppuVar47 + 1;
  } while (psVar46 != psVar26);
  p_Stack_9c8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)psVar46;
  cVar13 = marvin_qp_controller::WrapperKinematicsView::initialize
                     ((WrapperKinematicsView *)(this + 0x7a0),(string *)(this + 0x3f0),
                      (string *)(this + 0x3b0),(string *)(this + 0x410),(vector *)&local_9d0,
                      (string *)&local_970);
  std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>::~vector
            ((vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> *)&local_9d0);
  if (cVar13 == '\0') {
    if (g_rcutils_logging_initialized == '\0') {
      iVar15 = rcutils_logging_initialize();
      if (iVar15 != 0) {
        fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_qp_controller/src/qp_controller_ros2_wrapper.cpp:401] error initializing logging: "
               ,1,0x9d,_stderr);
        rcutils_get_error_string((string *)&local_810);
        rcutils_get_error_string((string *)local_410);
        sVar34 = strlen((char *)local_410);
        fwrite((string *)&local_810,1,sVar34,_stderr);
        fwrite("\n",1,1,_stderr);
        rcutils_reset_error();
      }
    }
    rclcpp::Node::get_logger();
    uVar27 = 0;
    if (local_9d0 != (string *)0x0) {
      uVar27 = *(undefined8 *)local_9d0;
    }
    cVar13 = rcutils_logging_logger_is_enabled_for(uVar27,0x1e);
    if (p_Stack_9c8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_9c8);
    }
    if (cVar13 != '\0') {
      rclcpp::Node::get_logger();
      uVar27 = 0;
      if (local_9d0 != (string *)0x0) {
        uVar27 = *(undefined8 *)local_9d0;
      }
      rcutils_log(&QPControllerNode(rclcpp::NodeOptions_const&)::__rcutils_logging_location,0x1e,
                  uVar27,"Wrapper kinematics view init failed: %s",local_970);
      if (p_Stack_9c8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_9c8);
      }
    }
  }
  rclcpp::KeepLast::KeepLast((KeepLast *)&local_a28,1);
  rclcpp::QoS::QoS((QoS *)&local_9d0,(QoSInitialization *)&local_a28,
                   (rmw_qos_profile_s *)rmw_qos_profile_default);
  puVar28 = (undefined8 *)rclcpp::QoS::best_effort();
  p_Stack_b38 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)puVar28[1];
  local_b40 = (QPControllerNode *)*puVar28;
  uStack_b28 = puVar28[3];
  uStack_b30 = puVar28[2];
  uStack_b18 = puVar28[5];
  local_b20 = puVar28[4];
  uStack_b08 = puVar28[7];
  uStack_b10 = puVar28[6];
  uStack_af8 = puVar28[9];
  local_b00 = puVar28[8];
  local_af0 = puVar28[10];
  rclcpp::KeepLast::KeepLast((KeepLast *)&local_a28,1);
  rclcpp::QoS::QoS((QoS *)&local_9d0,(QoSInitialization *)&local_a28,
                   (rmw_qos_profile_s *)rmw_qos_profile_default);
  puVar28 = (undefined8 *)rclcpp::QoS::best_effort();
  p_Stack_ad8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)puVar28[1];
  local_ae0 = (QPControllerNode *)*puVar28;
  uStack_ac8 = puVar28[3];
  uStack_ad0 = puVar28[2];
  uStack_ab8 = puVar28[5];
  local_ac0 = puVar28[4];
  uStack_aa8 = puVar28[7];
  uStack_ab0 = puVar28[6];
  uStack_a98 = puVar28[9];
  local_aa0 = puVar28[8];
  local_a90 = puVar28[10];
  rclcpp::KeepLast::KeepLast((KeepLast *)&local_a28,1);
  rclcpp::QoS::QoS((QoS *)&local_9d0,(QoSInitialization *)&local_a28,
                   (rmw_qos_profile_s *)rmw_qos_profile_default);
  rclcpp::QoS::reliable();
  puVar28 = (undefined8 *)rclcpp::QoS::transient_local();
  local_a80._8_8_ = puVar28[1];
  local_a80._0_8_ = *puVar28;
  uStack_a68 = puVar28[3];
  uStack_a70 = puVar28[2];
  uStack_a58 = puVar28[5];
  local_a60 = puVar28[4];
  uStack_a48 = puVar28[7];
  uStack_a50 = puVar28[6];
  uStack_a38 = puVar28[9];
  local_a40 = puVar28[8];
  local_a30 = puVar28[10];
  rclcpp::KeepLast::KeepLast((KeepLast *)&local_b60,1);
  rclcpp::QoS::QoS((QoS *)&local_9d0,(QoSInitialization *)&local_b60,
                   (rmw_qos_profile_s *)rmw_qos_profile_default);
  puVar28 = (undefined8 *)rclcpp::QoS::reliable();
  local_a28 = *puVar28;
  uStack_a10 = puVar28[3];
  uStack_a18 = puVar28[2];
  uStack_a00 = puVar28[5];
  local_a08 = puVar28[4];
  uStack_9f0 = puVar28[7];
  uStack_9f8 = puVar28[6];
  uStack_9e0 = puVar28[9];
  local_9e8 = puVar28[8];
  local_9d8 = puVar28[10];
  local_9d0 = (string *)ik_request_callback;
  p_Stack_9c8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_9c0 = (string *)this;
  rclcpp::SubscriptionOptionsBase::SubscriptionOptionsBase((SubscriptionOptionsBase *)local_410);
  uStack_298 = 0;
  local_2a0 = 0;
  uStack_288 = 0;
  local_290 = 0;
  uStack_278 = 0;
  local_280 = 0;
  p_Var29 = operator_new(0x18);
  *(undefined ***)p_Var29 = &PTR___Sp_counted_ptr_inplace_0032c2a8;
  *(undefined8 *)(p_Var29 + 8) = 0x100000001;
  local_b60 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = operator_new(0x90);
  *(undefined8 *)(p_Var18 + 8) = 0x100000001;
  *(undefined ***)p_Var18 = &PTR___Sp_counted_ptr_inplace_0032c318;
  *(undefined ***)(p_Var18 + 0x10) = &PTR__MessageMemoryStrategy_0032b6d8;
  *(undefined8 *)(p_Var18 + 0x18) = 0;
  *(undefined8 *)(p_Var18 + 0x20) = 0;
  *(undefined8 *)(p_Var18 + 0x38) = 0;
  *(undefined8 *)(p_Var18 + 0x30) = 0;
  *(undefined8 *)(p_Var18 + 0x50) = 0;
  *(undefined8 *)(p_Var18 + 0x48) = 0;
  *(undefined8 *)(p_Var18 + 0x60) = 0;
  puVar28 = operator_new(0x18);
  p_Var30 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var18 + 0x20);
  puVar28[1] = 0x100000001;
  *puVar28 = &PTR___Sp_counted_ptr_inplace_0032d150;
  *(undefined8 **)(p_Var18 + 0x18) = puVar28 + 2;
  *(undefined8 **)(p_Var18 + 0x20) = puVar28;
  if (p_Var30 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var30);
  }
  puVar28 = operator_new(0x18);
  p_Var30 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var18 + 0x38);
  puVar28[1] = 0x100000001;
  *puVar28 = &PTR___Sp_counted_ptr_inplace_0032d0e0;
  *(undefined8 **)(p_Var18 + 0x30) = puVar28 + 2;
  *(undefined8 **)(p_Var18 + 0x38) = puVar28;
  if (p_Var30 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var30);
  }
  puVar28 = operator_new(0x18);
  p_Var30 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var18 + 0x50);
  puVar28[1] = 0x100000001;
  *puVar28 = &PTR___Sp_counted_ptr_inplace_0032d118;
  *(undefined8 **)(p_Var18 + 0x48) = puVar28 + 2;
  *(undefined8 **)(p_Var18 + 0x50) = puVar28;
  if (p_Var30 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var30);
  }
  rcutils_get_default_allocator(&local_d40);
  *(undefined8 *)(p_Var18 + 0x88) = local_d20;
  *(undefined8 *)(p_Var18 + 0x70) = uStack_d38;
  *(undefined8 *)(p_Var18 + 0x68) = local_d40;
  *(undefined8 *)(p_Var18 + 0x80) = uStack_d28;
  *(undefined8 *)(p_Var18 + 0x78) = uStack_d30;
  std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var29);
  local_b60 = p_Var18 + 0x10;
  p_Stack_b58 = p_Var18;
  rclcpp::Node::
  create_subscription<marvin_msgs::msg::IKRequest_<std::allocator<void>>,std::_Bind<void(QPControllerNode::*(QPControllerNode*,std::_Placeholder<1>))(std::shared_ptr<marvin_msgs::msg::IKRequest_<std::allocator<void>>>)>,std::allocator<void>,rclcpp::Subscription<marvin_msgs::msg::IKRequest_<std::allocator<void>>,std::allocator<void>,marvin_msgs::msg::IKRequest_<std::allocator<void>>,marvin_msgs::msg::IKRequest_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<marvin_msgs::msg::IKRequest_<std::allocator<void>>,std::allocator<void>>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<marvin_msgs::msg::IKRequest_<std::allocator<void>>,std::allocator<void>>>
            (&local_cf0,this,(string *)(this + 0x430),&local_ae0,(SensorDataQoS *)&local_9d0,
             (string *)local_410,(KeepLast *)&local_b60);
  p_Var29 = p_Stack_ce8;
  uVar27 = local_cf0;
  local_cf0 = 0;
  p_Stack_ce8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x30b0);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x30b0) = p_Var29;
  *(undefined8 *)(this + 0x30a8) = uVar27;
  if ((p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18),
     p_Stack_ce8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_ce8);
  }
  if (p_Stack_b58 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b58);
  }
  rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void>>::~SubscriptionOptionsWithAllocator
            ((SubscriptionOptionsWithAllocator<std::allocator<void>> *)local_410);
  if (this[0x268f] != (QPControllerNode)0x0) {
    rclcpp::QoS::QoS((QoS *)&local_9d0,10);
    uVar27 = rclcpp::QoS::reliable();
    local_b60 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)vr_connected_callback;
    p_Stack_b58 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    local_b50 = this;
    pMVar17 = (MessageMemoryStrategy<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>>
               *)rclcpp::SubscriptionOptionsBase::SubscriptionOptionsBase
                           ((SubscriptionOptionsBase *)local_410);
    uStack_298 = 0;
    local_2a0 = 0;
    uStack_288 = 0;
    local_290 = 0;
    uStack_278 = 0;
    local_280 = 0;
    rclcpp::message_memory_strategy::
    MessageMemoryStrategy<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>>::
    create_default(pMVar17);
    rclcpp::Node::
    create_subscription<std_msgs::msg::Bool_<std::allocator<void>>,std::_Bind<void(QPControllerNode::*(QPControllerNode*,std::_Placeholder<1>))(std::shared_ptr<std_msgs::msg::Bool_<std::allocator<void>>>)>,std::allocator<void>,rclcpp::Subscription<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>,std_msgs::msg::Bool_<std::allocator<void>>,std_msgs::msg::Bool_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>>>
              (&local_ce0,this,(string *)(this + 0x4b0),uVar27,(KeepLast *)&local_b60,
               (string *)local_410,&local_b70);
    p_Var29 = p_Stack_cd8;
    uVar27 = local_ce0;
    local_ce0 = 0;
    p_Stack_cd8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x30c0);
    *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x30c0) = p_Var29;
    *(undefined8 *)(this + 0x30b8) = uVar27;
    if ((p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
       (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18),
       p_Stack_cd8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_cd8);
    }
    if (p_Stack_b68 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b68);
    }
    rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void>>::
    ~SubscriptionOptionsWithAllocator
              ((SubscriptionOptionsWithAllocator<std::allocator<void>> *)local_410);
  }
  local_9d0 = (string *)base_teleop_mode_callback;
  p_Stack_9c8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_9c0 = (string *)this;
  pMVar31 = (MessageMemoryStrategy<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>>
             *)rclcpp::SubscriptionOptionsBase::SubscriptionOptionsBase
                         ((SubscriptionOptionsBase *)local_410);
  uStack_298 = 0;
  local_2a0 = 0;
  uStack_288 = 0;
  local_290 = 0;
  uStack_278 = 0;
  local_280 = 0;
  rclcpp::message_memory_strategy::
  MessageMemoryStrategy<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>>::
  create_default(pMVar31);
  rclcpp::Node::
  create_subscription<std_msgs::msg::Int32_<std::allocator<void>>,std::_Bind<void(QPControllerNode::*(QPControllerNode*,std::_Placeholder<1>))(std::shared_ptr<std_msgs::msg::Int32_<std::allocator<void>>>)>,std::allocator<void>,rclcpp::Subscription<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>,std_msgs::msg::Int32_<std::allocator<void>>,std_msgs::msg::Int32_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>>>
            (&local_cd0,this,psVar32,(QoSInitialization *)local_a80,(SensorDataQoS *)&local_9d0,
             (string *)local_410,(KeepLast *)&local_b60);
  p_Var29 = p_Stack_cc8;
  uVar27 = local_cd0;
  local_cd0 = 0;
  p_Stack_cc8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x30d0);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x30d0) = p_Var29;
  *(undefined8 *)(this + 0x30c8) = uVar27;
  if ((p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18),
     p_Stack_cc8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_cc8);
  }
  if (p_Stack_b58 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b58);
  }
  rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void>>::~SubscriptionOptionsWithAllocator
            ((SubscriptionOptionsWithAllocator<std::allocator<void>> *)local_410);
  local_9d0 = (string *)base_teleop_reanchor_callback;
  p_Stack_9c8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_9c0 = (string *)this;
  pMVar31 = (MessageMemoryStrategy<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>>
             *)rclcpp::SubscriptionOptionsBase::SubscriptionOptionsBase
                         ((SubscriptionOptionsBase *)local_410);
  uStack_298 = 0;
  local_2a0 = 0;
  uStack_288 = 0;
  local_290 = 0;
  uStack_278 = 0;
  local_280 = 0;
  rclcpp::message_memory_strategy::
  MessageMemoryStrategy<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>>::
  create_default(pMVar31);
  rclcpp::Node::
  create_subscription<std_msgs::msg::Int32_<std::allocator<void>>,std::_Bind<void(QPControllerNode::*(QPControllerNode*,std::_Placeholder<1>))(std::shared_ptr<std_msgs::msg::Int32_<std::allocator<void>>>)>,std::allocator<void>,rclcpp::Subscription<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>,std_msgs::msg::Int32_<std::allocator<void>>,std_msgs::msg::Int32_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>>>
            (&local_cc0,this,this_01,(QoSInitialization *)local_a80,(SensorDataQoS *)&local_9d0,
             (string *)local_410,(KeepLast *)&local_b60);
  p_Var29 = p_Stack_cb8;
  uVar27 = local_cc0;
  local_cc0 = 0;
  p_Stack_cb8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x30e0);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x30e0) = p_Var29;
  *(undefined8 *)(this + 0x30d8) = uVar27;
  if ((p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18),
     p_Stack_cb8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_cb8);
  }
  if (p_Stack_b58 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b58);
  }
  rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void>>::~SubscriptionOptionsWithAllocator
            ((SubscriptionOptionsWithAllocator<std::allocator<void>> *)local_410);
  rclcpp::KeepLast::KeepLast((KeepLast *)&local_b80,1);
  rclcpp::QoS::QoS((QoS *)&local_9d0,(QoSInitialization *)&local_b80,
                   (rmw_qos_profile_s *)rmw_qos_profile_default);
  psVar46 = (string *)rclcpp::QoS::best_effort();
  local_b60 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)base_local_odom_callback;
  p_Stack_b58 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_b50 = this;
  rclcpp::SubscriptionOptionsBase::SubscriptionOptionsBase((SubscriptionOptionsBase *)local_410);
  uStack_298 = 0;
  local_2a0 = 0;
  uStack_288 = 0;
  local_290 = 0;
  uStack_278 = 0;
  local_280 = 0;
  p_Var29 = operator_new(0x18);
  *(undefined ***)p_Var29 = &PTR___Sp_counted_ptr_inplace_0032c2a8;
  *(undefined8 *)(p_Var29 + 8) = 0x100000001;
  local_b70 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = operator_new(0x90);
  *(undefined8 *)(p_Var18 + 8) = 0x100000001;
  *(undefined ***)p_Var18 = &PTR___Sp_counted_ptr_inplace_0032c388;
  *(undefined ***)(p_Var18 + 0x10) = &PTR__MessageMemoryStrategy_0032b828;
  *(undefined8 *)(p_Var18 + 0x18) = 0;
  *(undefined8 *)(p_Var18 + 0x20) = 0;
  *(undefined8 *)(p_Var18 + 0x38) = 0;
  *(undefined8 *)(p_Var18 + 0x30) = 0;
  *(undefined8 *)(p_Var18 + 0x50) = 0;
  *(undefined8 *)(p_Var18 + 0x48) = 0;
  *(undefined8 *)(p_Var18 + 0x60) = 0;
  puVar28 = operator_new(0x18);
  p_Var30 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var18 + 0x20);
  puVar28[1] = 0x100000001;
  *puVar28 = &PTR___Sp_counted_ptr_inplace_0032d1c0;
  *(undefined8 **)(p_Var18 + 0x18) = puVar28 + 2;
  *(undefined8 **)(p_Var18 + 0x20) = puVar28;
  if (p_Var30 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var30);
  }
  puVar28 = operator_new(0x18);
  p_Var30 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var18 + 0x38);
  puVar28[1] = 0x100000001;
  *puVar28 = &PTR___Sp_counted_ptr_inplace_0032d0e0;
  *(undefined8 **)(p_Var18 + 0x30) = puVar28 + 2;
  *(undefined8 **)(p_Var18 + 0x38) = puVar28;
  if (p_Var30 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var30);
  }
  puVar28 = operator_new(0x18);
  p_Var30 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var18 + 0x50);
  puVar28[1] = 0x100000001;
  *puVar28 = &PTR___Sp_counted_ptr_inplace_0032d118;
  *(undefined8 **)(p_Var18 + 0x48) = puVar28 + 2;
  *(undefined8 **)(p_Var18 + 0x50) = puVar28;
  if (p_Var30 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var30);
  }
  rcutils_get_default_allocator(&local_d40);
  *(undefined8 *)(p_Var18 + 0x88) = local_d20;
  *(undefined8 *)(p_Var18 + 0x70) = uStack_d38;
  *(undefined8 *)(p_Var18 + 0x68) = local_d40;
  *(undefined8 *)(p_Var18 + 0x80) = uStack_d28;
  *(undefined8 *)(p_Var18 + 0x78) = uStack_d30;
  std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var29);
  pPVar43 = (PublisherOptionsWithAllocator *)&local_b70;
  local_b70 = p_Var18 + 0x10;
  p_Stack_b68 = p_Var18;
  rclcpp::Node::
  create_subscription<nav_msgs::msg::Odometry_<std::allocator<void>>,std::_Bind<void(QPControllerNode::*(QPControllerNode*,std::_Placeholder<1>))(std::shared_ptr<nav_msgs::msg::Odometry_<std::allocator<void>>>)>,std::allocator<void>,rclcpp::Subscription<nav_msgs::msg::Odometry_<std::allocator<void>>,std::allocator<void>,nav_msgs::msg::Odometry_<std::allocator<void>>,nav_msgs::msg::Odometry_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<nav_msgs::msg::Odometry_<std::allocator<void>>,std::allocator<void>>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<nav_msgs::msg::Odometry_<std::allocator<void>>,std::allocator<void>>>
            (&local_cb0,this,this_02,psVar46,(KeepLast *)&local_b60,(string *)local_410);
  p_Var29 = p_Stack_ca8;
  uVar27 = local_cb0;
  local_cb0 = 0;
  p_Stack_ca8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x30f0);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x30f0) = p_Var29;
  *(undefined8 *)(this + 0x30e8) = uVar27;
  if ((p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18),
     p_Stack_ca8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_ca8);
  }
  if (p_Stack_b68 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b68);
  }
  rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void>>::~SubscriptionOptionsWithAllocator
            ((SubscriptionOptionsWithAllocator<std::allocator<void>> *)local_410);
  rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)local_410);
  uStack_320 = 0;
  local_328 = 0;
  uStack_310 = 0;
  local_318 = 0;
  uStack_300 = 0;
  local_308 = 0;
  psVar32 = (string *)rclcpp::Node::get_sub_namespace_abi_cxx11_();
  rclcpp::extend_name_with_sub_namespace((rclcpp *)(this + 0x450),psVar32,psVar46);
  psVar46 = (string *)&local_810;
  rclcpp::detail::
  create_publisher<marvin_msgs::msg::IKResult_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<marvin_msgs::msg::IKResult_<std::allocator<void>>,std::allocator<void>>,rclcpp::Node,rclcpp::Node>
            ((detail *)this,(Node *)this,(Node *)&local_810,(string *)&local_b40,(QoS *)local_410,
             pPVar43);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  p_Var29 = p_Stack_c98;
  uVar27 = local_ca0;
  local_ca0 = 0;
  p_Stack_c98 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x3100);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x3100) = p_Var29;
  *(undefined8 *)(this + 0x30f8) = uVar27;
  if ((p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18),
     p_Stack_c98 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_c98);
  }
  rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
            ((PublisherOptionsWithAllocator<std::allocator<void>> *)local_410);
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"joint_cmd_A",(allocator *)psVar46);
  (anonymous_namespace)::make_topic((_anonymous_namespace_ *)psVar33,(string *)&local_810,psVar46);
  rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)local_410);
  uStack_320 = 0;
  local_328 = 0;
  uStack_310 = 0;
  local_318 = 0;
  uStack_300 = 0;
  local_308 = 0;
  psVar46 = (string *)&local_b40;
  rclcpp::Node::
  create_publisher<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>>>
            ((string *)this,(QoS *)local_fa0,(PublisherOptionsWithAllocator *)&local_b40);
  p_Var29 = p_Stack_c88;
  uVar27 = local_c90;
  local_c90 = 0;
  p_Stack_c88 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x3110);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x3110) = p_Var29;
  *(undefined8 *)(this + 0x3108) = uVar27;
  if ((p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18),
     p_Stack_c88 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_c88);
  }
  rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
            ((PublisherOptionsWithAllocator<std::allocator<void>> *)local_410);
  if (local_930 != local_fa8) {
    operator_delete(local_930,local_920 + 1);
  }
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"joint_cmd_B",(allocator *)psVar46);
  (anonymous_namespace)::make_topic((_anonymous_namespace_ *)psVar33,(string *)&local_810,psVar46);
  rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)local_410);
  uStack_320 = 0;
  local_328 = 0;
  uStack_310 = 0;
  local_318 = 0;
  uStack_300 = 0;
  local_308 = 0;
  psVar46 = (string *)&local_b40;
  rclcpp::Node::
  create_publisher<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>>>
            ((string *)this,(QoS *)local_fa0,(PublisherOptionsWithAllocator *)&local_b40);
  p_Var29 = p_Stack_c78;
  uVar27 = local_c80;
  local_c80 = 0;
  p_Stack_c78 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x3120);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x3120) = p_Var29;
  *(undefined8 *)(this + 0x3118) = uVar27;
  if ((p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18),
     p_Stack_c78 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_c78);
  }
  rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
            ((PublisherOptionsWithAllocator<std::allocator<void>> *)local_410);
  if (local_930 != local_fa8) {
    operator_delete(local_930,local_920 + 1);
  }
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  pPVar43 = (PublisherOptionsWithAllocator *)0x3400;
  std::__cxx11::string::string<std::allocator<char>>
            (local_fa0,"joint_cmd_body",(allocator *)psVar46);
  (anonymous_namespace)::make_topic((_anonymous_namespace_ *)psVar33,local_fa0,psVar46);
  rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)local_410);
  uStack_320 = 0;
  local_328 = 0;
  uStack_310 = 0;
  local_318 = 0;
  uStack_300 = 0;
  local_308 = 0;
  psVar32 = (string *)rclcpp::Node::get_sub_namespace_abi_cxx11_();
  rclcpp::extend_name_with_sub_namespace((rclcpp *)local_950,psVar32,psVar46);
  psVar46 = (string *)&local_810;
  rclcpp::detail::
  create_publisher<marvin_msgs::msg::JointcmdBody_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<marvin_msgs::msg::JointcmdBody_<std::allocator<void>>,std::allocator<void>>,rclcpp::Node,rclcpp::Node>
            ((detail *)this,(Node *)this,(Node *)&local_810,(string *)&local_b40,(QoS *)local_410,
             pPVar43);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  p_Var29 = p_Stack_c68;
  uVar27 = local_c70;
  local_c70 = 0;
  p_Stack_c68 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x3130);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x3130) = p_Var29;
  *(undefined8 *)(this + 0x3128) = uVar27;
  if ((p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18),
     p_Stack_c68 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_c68);
  }
  rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
            ((PublisherOptionsWithAllocator<std::allocator<void>> *)local_410);
  if (local_950[0] != local_940) {
    operator_delete(local_950[0],local_940[0] + 1);
  }
  if (local_930 != local_fa8) {
    operator_delete(local_930,local_920 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            (local_fa0,"joint_cmd_head",(allocator *)psVar46);
  (anonymous_namespace)::make_topic((_anonymous_namespace_ *)psVar33,local_fa0,psVar46);
  rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)local_410);
  uStack_320 = 0;
  local_328 = 0;
  uStack_310 = 0;
  local_318 = 0;
  uStack_300 = 0;
  local_308 = 0;
  psVar33 = (string *)rclcpp::Node::get_sub_namespace_abi_cxx11_();
  rclcpp::extend_name_with_sub_namespace((rclcpp *)local_950,psVar33,psVar46);
  psVar33 = (string *)&local_810;
  rclcpp::detail::
  create_publisher<marvin_msgs::msg::JointcmdHead_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<marvin_msgs::msg::JointcmdHead_<std::allocator<void>>,std::allocator<void>>,rclcpp::Node,rclcpp::Node>
            ((detail *)this,(Node *)this,(Node *)&local_810,(string *)&local_b40,(QoS *)local_410,
             pPVar43);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  p_Var29 = p_Stack_c58;
  uVar27 = local_c60;
  local_c60 = 0;
  p_Stack_c58 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x3140);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x3140) = p_Var29;
  *(undefined8 *)(this + 0x3138) = uVar27;
  if ((p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18),
     p_Stack_c58 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_c58);
  }
  rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
            ((PublisherOptionsWithAllocator<std::allocator<void>> *)local_410);
  if (local_950[0] != local_940) {
    operator_delete(local_950[0],local_940[0] + 1);
  }
  if (local_930 != local_fa8) {
    operator_delete(local_930,local_920 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"publish_zmp_debug",(allocator *)psVar33);
  rclcpp::Node::get_parameter((string *)this);
  QVar11 = (QPControllerNode)rclcpp::Parameter::as_bool();
  this[0x25e3] = QVar11;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  if (this[0x25e3] != (QPControllerNode)0x0) {
    std::__cxx11::string::string<std::allocator<char>>
              ((string *)&local_810,"debug/zmp",(allocator *)0x3400);
    rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)local_410);
    uStack_320 = 0;
    local_328 = 0;
    uStack_310 = 0;
    local_318 = 0;
    uStack_300 = 0;
    local_308 = 0;
    pKVar40 = (KeepLast *)&local_a28;
    rclcpp::Node::
    create_publisher<geometry_msgs::msg::PointStamped_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<geometry_msgs::msg::PointStamped_<std::allocator<void>>,std::allocator<void>>>
              ((string *)this,(QoS *)&local_810,(PublisherOptionsWithAllocator *)&local_a28);
    p_Var29 = p_Stack_c48;
    uVar27 = local_c50;
    local_c50 = 0;
    p_Stack_c48 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x3150);
    *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x3150) = p_Var29;
    *(undefined8 *)(this + 0x3148) = uVar27;
    if ((p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
       (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18),
       p_Stack_c48 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_c48);
    }
    rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
              ((PublisherOptionsWithAllocator<std::allocator<void>> *)local_410);
    if (local_810 != local_800) {
      operator_delete(local_810,local_800[0] + 1);
    }
    std::__cxx11::string::string<std::allocator<char>>
              ((string *)&local_810,"debug/com_xy",(allocator *)pKVar40);
    rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)local_410);
    uStack_320 = 0;
    local_328 = 0;
    uStack_310 = 0;
    local_318 = 0;
    uStack_300 = 0;
    local_308 = 0;
    rclcpp::Node::
    create_publisher<geometry_msgs::msg::PointStamped_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<geometry_msgs::msg::PointStamped_<std::allocator<void>>,std::allocator<void>>>
              ((string *)this,(QoS *)&local_810,(PublisherOptionsWithAllocator *)&local_a28);
    p_Var29 = p_Stack_c38;
    uVar27 = local_c40;
    local_c40 = 0;
    p_Stack_c38 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x3160);
    *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x3160) = p_Var29;
    *(undefined8 *)(this + 0x3158) = uVar27;
    if ((p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
       (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18),
       p_Stack_c38 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_c38);
    }
    rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
              ((PublisherOptionsWithAllocator<std::allocator<void>> *)local_410);
    if (local_810 != local_800) {
      operator_delete(local_810,local_800[0] + 1);
    }
  }
  rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)local_410);
  uStack_320 = 0;
  local_328 = 0;
  uStack_310 = 0;
  local_318 = 0;
  uStack_300 = 0;
  local_308 = 0;
  pKVar40 = (KeepLast *)&local_a28;
  rclcpp::Node::
  create_publisher<visualization_msgs::msg::MarkerArray_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<visualization_msgs::msg::MarkerArray_<std::allocator<void>>,std::allocator<void>>>
            ((string *)this,(QoS *)(this + 0x5d0),(PublisherOptionsWithAllocator *)&local_a28);
  p_Var29 = p_Stack_c28;
  uVar27 = local_c30;
  local_c30 = 0;
  p_Stack_c28 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x31a0);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x31a0) = p_Var29;
  *(undefined8 *)(this + 0x3198) = uVar27;
  if ((p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18),
     p_Stack_c28 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_c28);
  }
  rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
            ((PublisherOptionsWithAllocator<std::allocator<void>> *)local_410);
  rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)local_410);
  uStack_320 = 0;
  local_328 = 0;
  uStack_310 = 0;
  local_318 = 0;
  uStack_300 = 0;
  local_308 = 0;
  psVar33 = (string *)rclcpp::Node::get_sub_namespace_abi_cxx11_();
  rclcpp::extend_name_with_sub_namespace((rclcpp *)(this + 0x630),psVar33,(string *)pKVar40);
  psVar33 = (string *)&local_810;
  rclcpp::detail::
  create_publisher<geometry_msgs::msg::PoseStamped_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<geometry_msgs::msg::PoseStamped_<std::allocator<void>>,std::allocator<void>>,rclcpp::Node,rclcpp::Node>
            ((detail *)this,(Node *)this,(Node *)&local_810,(string *)&local_a28,(QoS *)local_410,
             pPVar43);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  p_Var29 = p_Stack_c18;
  uVar27 = local_c20;
  local_c20 = 0;
  p_Stack_c18 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x3170);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x3170) = p_Var29;
  *(undefined8 *)(this + 0x3168) = uVar27;
  if ((p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18),
     p_Stack_c18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_c18);
  }
  rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
            ((PublisherOptionsWithAllocator<std::allocator<void>> *)local_410);
  rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)local_410);
  uStack_320 = 0;
  local_328 = 0;
  uStack_310 = 0;
  local_318 = 0;
  uStack_300 = 0;
  local_308 = 0;
  psVar46 = (string *)rclcpp::Node::get_sub_namespace_abi_cxx11_();
  rclcpp::extend_name_with_sub_namespace((rclcpp *)(this + 0x650),psVar46,psVar33);
  rclcpp::detail::
  create_publisher<geometry_msgs::msg::PoseArray_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<geometry_msgs::msg::PoseArray_<std::allocator<void>>,std::allocator<void>>,rclcpp::Node,rclcpp::Node>
            ((detail *)this,(Node *)this,(Node *)&local_810,(string *)&local_a28,(QoS *)local_410,
             pPVar43);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  p_Var29 = p_Stack_c08;
  uVar27 = local_c10;
  local_c10 = 0;
  p_Stack_c08 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x3180);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x3180) = p_Var29;
  *(undefined8 *)(this + 0x3178) = uVar27;
  if ((p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18),
     p_Stack_c08 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_c08);
  }
  rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
            ((PublisherOptionsWithAllocator<std::allocator<void>> *)local_410);
  rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)local_410);
  uStack_320 = 0;
  local_328 = 0;
  uStack_310 = 0;
  local_318 = 0;
  uStack_300 = 0;
  local_308 = 0;
  pKVar40 = (KeepLast *)&local_a28;
  rclcpp::Node::
  create_publisher<visualization_msgs::msg::MarkerArray_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<visualization_msgs::msg::MarkerArray_<std::allocator<void>>,std::allocator<void>>>
            ((string *)this,(QoS *)(this + 0x670),(PublisherOptionsWithAllocator *)&local_a28);
  p_Var18 = p_Stack_b58;
  p_Var29 = local_b60;
  local_b60 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Stack_b58 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var30 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x3190);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x3190) = p_Var18;
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x3188) = p_Var29;
  if ((p_Var30 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var30),
     p_Stack_b58 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b58);
  }
  rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
            ((PublisherOptionsWithAllocator<std::allocator<void>> *)local_410);
  rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)local_410);
  uStack_320 = 0;
  local_328 = 0;
  uStack_310 = 0;
  local_318 = 0;
  uStack_300 = 0;
  local_308 = 0;
  psVar33 = (string *)rclcpp::Node::get_sub_namespace_abi_cxx11_();
  rclcpp::extend_name_with_sub_namespace((rclcpp *)this_03,psVar33,(string *)pKVar40);
  psVar33 = (string *)&local_810;
  rclcpp::detail::
  create_publisher<geometry_msgs::msg::Vector3Stamped_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<geometry_msgs::msg::Vector3Stamped_<std::allocator<void>>,std::allocator<void>>,rclcpp::Node,rclcpp::Node>
            ((detail *)this,(Node *)this,(Node *)&local_810,(string *)&local_a28,(QoS *)local_410,
             pPVar43);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  p_Var29 = p_Stack_9c8;
  psVar46 = local_9d0;
  local_9d0 = (string *)0x0;
  p_Stack_9c8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x31b0);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x31b0) = p_Var29;
  *(string **)(this + 0x31a8) = psVar46;
  if ((p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18),
     p_Stack_9c8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_9c8);
  }
  rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
            ((PublisherOptionsWithAllocator<std::allocator<void>> *)local_410);
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"info/robot_state",(allocator *)psVar33);
  rclcpp::QoS::QoS((QoS *)&local_9d0,10);
  local_b60 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)robot_mode_callback;
  p_Stack_b58 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_b50 = this;
  rclcpp::SubscriptionOptionsBase::SubscriptionOptionsBase((SubscriptionOptionsBase *)local_410);
  uStack_298 = 0;
  local_2a0 = 0;
  uStack_288 = 0;
  local_290 = 0;
  uStack_278 = 0;
  local_280 = 0;
  p_Var29 = operator_new(0x18);
  *(undefined ***)p_Var29 = &PTR___Sp_counted_ptr_inplace_0032c2a8;
  local_b70 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  *(undefined8 *)(p_Var29 + 8) = 0x100000001;
  p_Var18 = operator_new(0x90);
  *(undefined8 *)(p_Var18 + 8) = 0x100000001;
  *(undefined ***)p_Var18 = &PTR___Sp_counted_ptr_inplace_0032c3c0;
  *(undefined ***)(p_Var18 + 0x10) = &PTR__MessageMemoryStrategy_0032ba38;
  *(undefined8 *)(p_Var18 + 0x18) = 0;
  *(undefined8 *)(p_Var18 + 0x20) = 0;
  *(undefined8 *)(p_Var18 + 0x38) = 0;
  *(undefined8 *)(p_Var18 + 0x30) = 0;
  *(undefined8 *)(p_Var18 + 0x50) = 0;
  *(undefined8 *)(p_Var18 + 0x48) = 0;
  *(undefined8 *)(p_Var18 + 0x60) = 0;
  puVar28 = operator_new(0x18);
  p_Var30 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var18 + 0x20);
  puVar28[1] = 0x100000001;
  *puVar28 = &PTR___Sp_counted_ptr_inplace_0032d1f8;
  *(undefined8 **)(p_Var18 + 0x18) = puVar28 + 2;
  *(undefined8 **)(p_Var18 + 0x20) = puVar28;
  if (p_Var30 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var30);
  }
  puVar28 = operator_new(0x18);
  p_Var30 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var18 + 0x38);
  puVar28[1] = 0x100000001;
  *puVar28 = &PTR___Sp_counted_ptr_inplace_0032d0e0;
  *(undefined8 **)(p_Var18 + 0x30) = puVar28 + 2;
  *(undefined8 **)(p_Var18 + 0x38) = puVar28;
  if (p_Var30 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var30);
  }
  puVar28 = operator_new(0x18);
  p_Var30 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var18 + 0x50);
  puVar28[1] = 0x100000001;
  *puVar28 = &PTR___Sp_counted_ptr_inplace_0032d118;
  *(undefined8 **)(p_Var18 + 0x48) = puVar28 + 2;
  *(undefined8 **)(p_Var18 + 0x50) = puVar28;
  if (p_Var30 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var30);
  }
  rcutils_get_default_allocator(&local_d40);
  *(undefined8 *)(p_Var18 + 0x88) = local_d20;
  *(undefined8 *)(p_Var18 + 0x70) = uStack_d38;
  *(undefined8 *)(p_Var18 + 0x68) = local_d40;
  *(undefined8 *)(p_Var18 + 0x80) = uStack_d28;
  *(undefined8 *)(p_Var18 + 0x78) = uStack_d30;
  std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var29);
  local_b70 = p_Var18 + 0x10;
  p_Stack_b68 = p_Var18;
  rclcpp::Node::
  create_subscription<std_msgs::msg::Int16MultiArray_<std::allocator<void>>,std::_Bind<void(QPControllerNode::*(QPControllerNode*,std::_Placeholder<1>))(std::shared_ptr<std_msgs::msg::Int16MultiArray_<std::allocator<void>>>)>,std::allocator<void>,rclcpp::Subscription<std_msgs::msg::Int16MultiArray_<std::allocator<void>>,std::allocator<void>,std_msgs::msg::Int16MultiArray_<std::allocator<void>>,std_msgs::msg::Int16MultiArray_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Int16MultiArray_<std::allocator<void>>,std::allocator<void>>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Int16MultiArray_<std::allocator<void>>,std::allocator<void>>>
            (&local_c00,this,(string *)&local_810,(SensorDataQoS *)&local_9d0,(KeepLast *)&local_b60
             ,(string *)local_410,(PublisherOptionsWithAllocator *)&local_b70);
  p_Var29 = p_Stack_bf8;
  uVar27 = local_c00;
  local_c00 = 0;
  p_Stack_bf8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x31c0);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x31c0) = p_Var29;
  *(undefined8 *)(this + 0x31b8) = uVar27;
  if ((p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18),
     p_Stack_bf8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_bf8);
  }
  if (p_Stack_b68 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b68);
  }
  rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void>>::~SubscriptionOptionsWithAllocator
            ((SubscriptionOptionsWithAllocator<std::allocator<void>> *)local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  local_9d0 = (string *)robot_joint_feedback_callback;
  p_Stack_9c8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_9c0 = (string *)this;
  rclcpp::SubscriptionOptionsBase::SubscriptionOptionsBase((SubscriptionOptionsBase *)local_410);
  uStack_298 = 0;
  local_2a0 = 0;
  uStack_288 = 0;
  local_290 = 0;
  uStack_278 = 0;
  local_280 = 0;
  p_Var29 = operator_new(0x18);
  *(undefined ***)p_Var29 = &PTR___Sp_counted_ptr_inplace_0032c2a8;
  local_b60 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  *(undefined8 *)(p_Var29 + 8) = 0x100000001;
  p_Var18 = operator_new(0x90);
  *(undefined8 *)(p_Var18 + 8) = 0x100000001;
  *(undefined ***)p_Var18 = &PTR___Sp_counted_ptr_inplace_0032c3f8;
  *(undefined ***)(p_Var18 + 0x10) = &PTR__MessageMemoryStrategy_0032bae0;
  *(undefined8 *)(p_Var18 + 0x18) = 0;
  *(undefined8 *)(p_Var18 + 0x20) = 0;
  *(undefined8 *)(p_Var18 + 0x38) = 0;
  *(undefined8 *)(p_Var18 + 0x30) = 0;
  *(undefined8 *)(p_Var18 + 0x50) = 0;
  *(undefined8 *)(p_Var18 + 0x48) = 0;
  *(undefined8 *)(p_Var18 + 0x60) = 0;
  puVar28 = operator_new(0x18);
  p_Var30 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var18 + 0x20);
  puVar28[1] = 0x100000001;
  *puVar28 = &PTR___Sp_counted_ptr_inplace_0032d230;
  *(undefined8 **)(p_Var18 + 0x18) = puVar28 + 2;
  *(undefined8 **)(p_Var18 + 0x20) = puVar28;
  if (p_Var30 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var30);
  }
  puVar28 = operator_new(0x18);
  p_Var30 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var18 + 0x38);
  puVar28[1] = 0x100000001;
  *puVar28 = &PTR___Sp_counted_ptr_inplace_0032d0e0;
  *(undefined8 **)(p_Var18 + 0x30) = puVar28 + 2;
  *(undefined8 **)(p_Var18 + 0x38) = puVar28;
  if (p_Var30 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var30);
  }
  puVar28 = operator_new(0x18);
  p_Var30 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var18 + 0x50);
  puVar28[1] = 0x100000001;
  *puVar28 = &PTR___Sp_counted_ptr_inplace_0032d118;
  *(undefined8 **)(p_Var18 + 0x48) = puVar28 + 2;
  *(undefined8 **)(p_Var18 + 0x50) = puVar28;
  if (p_Var30 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var30);
  }
  rcutils_get_default_allocator(&local_d40);
  *(undefined8 *)(p_Var18 + 0x88) = local_d20;
  *(undefined8 *)(p_Var18 + 0x70) = uStack_d38;
  *(undefined8 *)(p_Var18 + 0x68) = local_d40;
  *(undefined8 *)(p_Var18 + 0x80) = uStack_d28;
  *(undefined8 *)(p_Var18 + 0x78) = uStack_d30;
  std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var29);
  local_b60 = p_Var18 + 0x10;
  p_Stack_b58 = p_Var18;
  rclcpp::Node::
  create_subscription<marvin_msgs::msg::Jointfeedback_<std::allocator<void>>,std::_Bind<void(QPControllerNode::*(QPControllerNode*,std::_Placeholder<1>))(std::shared_ptr<marvin_msgs::msg::Jointfeedback_<std::allocator<void>>>)>,std::allocator<void>,rclcpp::Subscription<marvin_msgs::msg::Jointfeedback_<std::allocator<void>>,std::allocator<void>,marvin_msgs::msg::Jointfeedback_<std::allocator<void>>,marvin_msgs::msg::Jointfeedback_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<marvin_msgs::msg::Jointfeedback_<std::allocator<void>>,std::allocator<void>>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<marvin_msgs::msg::Jointfeedback_<std::allocator<void>>,std::allocator<void>>>
            (&local_bf0,this,(string *)(this + 0x510),(string *)&local_b40,
             (SensorDataQoS *)&local_9d0,(string *)local_410,(KeepLast *)&local_b60);
  p_Var29 = p_Stack_be8;
  uVar27 = local_bf0;
  local_bf0 = 0;
  p_Stack_be8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x31d0);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x31d0) = p_Var29;
  *(undefined8 *)(this + 0x31c8) = uVar27;
  if ((p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18),
     p_Stack_be8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_be8);
  }
  if (p_Stack_b58 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b58);
  }
  rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void>>::~SubscriptionOptionsWithAllocator
            ((SubscriptionOptionsWithAllocator<std::allocator<void>> *)local_410);
  local_9d0 = (string *)latest_joint_cmd_callback;
  p_Stack_9c8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_9c0 = (string *)this;
  rclcpp::SubscriptionOptionsBase::SubscriptionOptionsBase((SubscriptionOptionsBase *)local_410);
  uStack_298 = 0;
  local_2a0 = 0;
  uStack_288 = 0;
  local_290 = 0;
  uStack_278 = 0;
  local_280 = 0;
  p_Var29 = operator_new(0x18);
  *(undefined ***)p_Var29 = &PTR___Sp_counted_ptr_inplace_0032c2a8;
  local_b60 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  *(undefined8 *)(p_Var29 + 8) = 0x100000001;
  p_Var18 = operator_new(0x90);
  *(undefined8 *)(p_Var18 + 8) = 0x100000001;
  *(undefined ***)p_Var18 = &PTR___Sp_counted_ptr_inplace_0032c430;
  *(undefined ***)(p_Var18 + 0x10) = &PTR__MessageMemoryStrategy_0032bb88;
  *(undefined8 *)(p_Var18 + 0x18) = 0;
  *(undefined8 *)(p_Var18 + 0x20) = 0;
  *(undefined8 *)(p_Var18 + 0x38) = 0;
  *(undefined8 *)(p_Var18 + 0x30) = 0;
  *(undefined8 *)(p_Var18 + 0x50) = 0;
  *(undefined8 *)(p_Var18 + 0x48) = 0;
  *(undefined8 *)(p_Var18 + 0x60) = 0;
  puVar28 = operator_new(0x18);
  p_Var30 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var18 + 0x20);
  puVar28[1] = 0x100000001;
  *puVar28 = &PTR___Sp_counted_ptr_inplace_0032d268;
  *(undefined8 **)(p_Var18 + 0x18) = puVar28 + 2;
  *(undefined8 **)(p_Var18 + 0x20) = puVar28;
  if (p_Var30 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var30);
  }
  puVar28 = operator_new(0x18);
  p_Var30 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var18 + 0x38);
  puVar28[1] = 0x100000001;
  *puVar28 = &PTR___Sp_counted_ptr_inplace_0032d0e0;
  *(undefined8 **)(p_Var18 + 0x30) = puVar28 + 2;
  *(undefined8 **)(p_Var18 + 0x38) = puVar28;
  if (p_Var30 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var30);
  }
  puVar28 = operator_new(0x18);
  p_Var30 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var18 + 0x50);
  puVar28[1] = 0x100000001;
  *puVar28 = &PTR___Sp_counted_ptr_inplace_0032d118;
  *(undefined8 **)(p_Var18 + 0x48) = puVar28 + 2;
  *(undefined8 **)(p_Var18 + 0x50) = puVar28;
  if (p_Var30 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var30);
  }
  rcutils_get_default_allocator(&local_d40);
  *(undefined8 *)(p_Var18 + 0x88) = local_d20;
  *(undefined8 *)(p_Var18 + 0x70) = uStack_d38;
  *(undefined8 *)(p_Var18 + 0x68) = local_d40;
  *(undefined8 *)(p_Var18 + 0x80) = uStack_d28;
  *(undefined8 *)(p_Var18 + 0x78) = uStack_d30;
  std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var29);
  local_b60 = p_Var18 + 0x10;
  p_Stack_b58 = p_Var18;
  rclcpp::Node::
  create_subscription<sensor_msgs::msg::JointState_<std::allocator<void>>,std::_Bind<void(QPControllerNode::*(QPControllerNode*,std::_Placeholder<1>))(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void>>>)>,std::allocator<void>,rclcpp::Subscription<sensor_msgs::msg::JointState_<std::allocator<void>>,std::allocator<void>,sensor_msgs::msg::JointState_<std::allocator<void>>,sensor_msgs::msg::JointState_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<sensor_msgs::msg::JointState_<std::allocator<void>>,std::allocator<void>>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<sensor_msgs::msg::JointState_<std::allocator<void>>,std::allocator<void>>>
            (&local_be0,this,(string *)(this + 0x550),(QoSInitialization *)local_a80,
             (SensorDataQoS *)&local_9d0,(string *)local_410,(KeepLast *)&local_b60);
  p_Var29 = p_Stack_bd8;
  uVar27 = local_be0;
  local_be0 = 0;
  p_Stack_bd8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x31e0);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x31e0) = p_Var29;
  *(undefined8 *)(this + 0x31d8) = uVar27;
  if ((p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18),
     p_Stack_bd8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_bd8);
  }
  if (p_Stack_b58 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b58);
  }
  rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void>>::~SubscriptionOptionsWithAllocator
            ((SubscriptionOptionsWithAllocator<std::allocator<void>> *)local_410);
  local_9d0 = (string *)switch_seed_joint_cmd_callback;
  p_Stack_9c8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_9c0 = (string *)this;
  rclcpp::SubscriptionOptionsBase::SubscriptionOptionsBase((SubscriptionOptionsBase *)local_410);
  uStack_298 = 0;
  local_2a0 = 0;
  uStack_288 = 0;
  local_290 = 0;
  uStack_278 = 0;
  local_280 = 0;
  p_Var29 = operator_new(0x18);
  *(undefined ***)p_Var29 = &PTR___Sp_counted_ptr_inplace_0032c2a8;
  local_b60 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  *(undefined8 *)(p_Var29 + 8) = 0x100000001;
  p_Var18 = operator_new(0x90);
  *(undefined8 *)(p_Var18 + 8) = 0x100000001;
  *(undefined ***)p_Var18 = &PTR___Sp_counted_ptr_inplace_0032c430;
  *(undefined ***)(p_Var18 + 0x10) = &PTR__MessageMemoryStrategy_0032bb88;
  *(undefined8 *)(p_Var18 + 0x18) = 0;
  *(undefined8 *)(p_Var18 + 0x20) = 0;
  *(undefined8 *)(p_Var18 + 0x38) = 0;
  *(undefined8 *)(p_Var18 + 0x30) = 0;
  *(undefined8 *)(p_Var18 + 0x50) = 0;
  *(undefined8 *)(p_Var18 + 0x48) = 0;
  *(undefined8 *)(p_Var18 + 0x60) = 0;
  puVar28 = operator_new(0x18);
  p_Var30 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var18 + 0x20);
  puVar28[1] = 0x100000001;
  *puVar28 = &PTR___Sp_counted_ptr_inplace_0032d268;
  *(undefined8 **)(p_Var18 + 0x18) = puVar28 + 2;
  *(undefined8 **)(p_Var18 + 0x20) = puVar28;
  if (p_Var30 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var30);
  }
  puVar28 = operator_new(0x18);
  p_Var30 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var18 + 0x38);
  puVar28[1] = 0x100000001;
  *puVar28 = &PTR___Sp_counted_ptr_inplace_0032d0e0;
  *(undefined8 **)(p_Var18 + 0x30) = puVar28 + 2;
  *(undefined8 **)(p_Var18 + 0x38) = puVar28;
  if (p_Var30 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var30);
  }
  puVar28 = operator_new(0x18);
  p_Var30 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var18 + 0x50);
  puVar28[1] = 0x100000001;
  *puVar28 = &PTR___Sp_counted_ptr_inplace_0032d118;
  *(undefined8 **)(p_Var18 + 0x48) = puVar28 + 2;
  *(undefined8 **)(p_Var18 + 0x50) = puVar28;
  if (p_Var30 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var30);
  }
  rcutils_get_default_allocator(&local_d40);
  *(undefined8 *)(p_Var18 + 0x88) = local_d20;
  *(undefined8 *)(p_Var18 + 0x70) = uStack_d38;
  *(undefined8 *)(p_Var18 + 0x68) = local_d40;
  *(undefined8 *)(p_Var18 + 0x80) = uStack_d28;
  *(undefined8 *)(p_Var18 + 0x78) = uStack_d30;
  std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var29);
  local_b60 = p_Var18 + 0x10;
  p_Stack_b58 = p_Var18;
  rclcpp::Node::
  create_subscription<sensor_msgs::msg::JointState_<std::allocator<void>>,std::_Bind<void(QPControllerNode::*(QPControllerNode*,std::_Placeholder<1>))(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void>>>)>,std::allocator<void>,rclcpp::Subscription<sensor_msgs::msg::JointState_<std::allocator<void>>,std::allocator<void>,sensor_msgs::msg::JointState_<std::allocator<void>>,sensor_msgs::msg::JointState_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<sensor_msgs::msg::JointState_<std::allocator<void>>,std::allocator<void>>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<sensor_msgs::msg::JointState_<std::allocator<void>>,std::allocator<void>>>
            (&local_bd0,this,(string *)(this + 0x570),(QoSInitialization *)local_a80,
             (SensorDataQoS *)&local_9d0,(string *)local_410,(KeepLast *)&local_b60);
  p_Var29 = p_Stack_bc8;
  uVar27 = local_bd0;
  local_bd0 = 0;
  p_Stack_bc8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x31f0);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x31f0) = p_Var29;
  *(undefined8 *)(this + 0x31e8) = uVar27;
  if ((p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18),
     p_Stack_bc8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_bc8);
  }
  if (p_Stack_b58 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b58);
  }
  rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void>>::~SubscriptionOptionsWithAllocator
            ((SubscriptionOptionsWithAllocator<std::allocator<void>> *)local_410);
  local_9d0 = (string *)joint_cmd_mux_active_source_callback;
  p_Stack_9c8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_9c0 = (string *)this;
  pMVar31 = (MessageMemoryStrategy<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>>
             *)rclcpp::SubscriptionOptionsBase::SubscriptionOptionsBase
                         ((SubscriptionOptionsBase *)local_410);
  uStack_298 = 0;
  local_2a0 = 0;
  uStack_288 = 0;
  local_290 = 0;
  uStack_278 = 0;
  local_280 = 0;
  rclcpp::message_memory_strategy::
  MessageMemoryStrategy<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>>::
  create_default(pMVar31);
  rclcpp::Node::
  create_subscription<std_msgs::msg::Int32_<std::allocator<void>>,std::_Bind<void(QPControllerNode::*(QPControllerNode*,std::_Placeholder<1>))(std::shared_ptr<std_msgs::msg::Int32_<std::allocator<void>>>)>,std::allocator<void>,rclcpp::Subscription<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>,std_msgs::msg::Int32_<std::allocator<void>>,std_msgs::msg::Int32_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>>>
            (&local_bc0,this,(string *)(this + 0x530),(QoSInitialization *)local_a80,
             (SensorDataQoS *)&local_9d0,(string *)local_410,(KeepLast *)&local_b60);
  p_Var29 = p_Stack_bb8;
  uVar27 = local_bc0;
  local_bc0 = 0;
  p_Stack_bb8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x3200);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x3200) = p_Var29;
  *(undefined8 *)(this + 0x31f8) = uVar27;
  if ((p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18),
     p_Stack_bb8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_bb8);
  }
  if (p_Stack_b58 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b58);
  }
  rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void>>::~SubscriptionOptionsWithAllocator
            ((SubscriptionOptionsWithAllocator<std::allocator<void>> *)local_410);
  local_9d0 = (string *)ik_request_mux_active_source_callback;
  p_Stack_9c8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_9c0 = (string *)this;
  pMVar31 = (MessageMemoryStrategy<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>>
             *)rclcpp::SubscriptionOptionsBase::SubscriptionOptionsBase
                         ((SubscriptionOptionsBase *)local_410);
  uStack_298 = 0;
  local_2a0 = 0;
  uStack_288 = 0;
  local_290 = 0;
  uStack_278 = 0;
  local_280 = 0;
  rclcpp::message_memory_strategy::
  MessageMemoryStrategy<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>>::
  create_default(pMVar31);
  rclcpp::Node::
  create_subscription<std_msgs::msg::Int32_<std::allocator<void>>,std::_Bind<void(QPControllerNode::*(QPControllerNode*,std::_Placeholder<1>))(std::shared_ptr<std_msgs::msg::Int32_<std::allocator<void>>>)>,std::allocator<void>,rclcpp::Subscription<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>,std_msgs::msg::Int32_<std::allocator<void>>,std_msgs::msg::Int32_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>>>
            (&local_bb0,this,(string *)(this + 0x490),(QoSInitialization *)local_a80,
             (SensorDataQoS *)&local_9d0,(string *)local_410,(KeepLast *)&local_b60);
  p_Var29 = p_Stack_ba8;
  uVar27 = local_bb0;
  local_bb0 = 0;
  p_Stack_ba8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x3210);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x3210) = p_Var29;
  *(undefined8 *)(this + 0x3208) = uVar27;
  if ((p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18),
     p_Stack_ba8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_ba8);
  }
  if (p_Stack_b58 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b58);
  }
  rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void>>::~SubscriptionOptionsWithAllocator
            ((SubscriptionOptionsWithAllocator<std::allocator<void>> *)local_410);
  local_9d0 = (string *)teleop_mode_callback;
  p_Stack_9c8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_9c0 = (string *)this;
  pMVar31 = (MessageMemoryStrategy<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>>
             *)rclcpp::SubscriptionOptionsBase::SubscriptionOptionsBase
                         ((SubscriptionOptionsBase *)local_410);
  uStack_298 = 0;
  local_2a0 = 0;
  uStack_288 = 0;
  local_290 = 0;
  uStack_278 = 0;
  local_280 = 0;
  rclcpp::message_memory_strategy::
  MessageMemoryStrategy<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>>::
  create_default(pMVar31);
  rclcpp::Node::
  create_subscription<std_msgs::msg::Int32_<std::allocator<void>>,std::_Bind<void(QPControllerNode::*(QPControllerNode*,std::_Placeholder<1>))(std::shared_ptr<std_msgs::msg::Int32_<std::allocator<void>>>)>,std::allocator<void>,rclcpp::Subscription<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>,std_msgs::msg::Int32_<std::allocator<void>>,std_msgs::msg::Int32_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>>>
            (&local_ba0,this,(string *)(this + 0x4d0),(QoSInitialization *)local_a80,
             (SensorDataQoS *)&local_9d0,(string *)local_410,(KeepLast *)&local_b60);
  p_Var29 = p_Stack_b98;
  uVar27 = local_ba0;
  local_ba0 = 0;
  p_Stack_b98 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x3220);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x3220) = p_Var29;
  *(undefined8 *)(this + 0x3218) = uVar27;
  if ((p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18),
     p_Stack_b98 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b98);
  }
  if (p_Stack_b58 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b58);
  }
  rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void>>::~SubscriptionOptionsWithAllocator
            ((SubscriptionOptionsWithAllocator<std::allocator<void>> *)local_410);
  local_9d0 = (string *)body_pose_mode_callback;
  p_Stack_9c8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_9c0 = (string *)this;
  pMVar31 = (MessageMemoryStrategy<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>>
             *)rclcpp::SubscriptionOptionsBase::SubscriptionOptionsBase
                         ((SubscriptionOptionsBase *)local_410);
  uStack_298 = 0;
  local_2a0 = 0;
  uStack_288 = 0;
  local_290 = 0;
  uStack_278 = 0;
  local_280 = 0;
  rclcpp::message_memory_strategy::
  MessageMemoryStrategy<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>>::
  create_default(pMVar31);
  rclcpp::Node::
  create_subscription<std_msgs::msg::Int32_<std::allocator<void>>,std::_Bind<void(QPControllerNode::*(QPControllerNode*,std::_Placeholder<1>))(std::shared_ptr<std_msgs::msg::Int32_<std::allocator<void>>>)>,std::allocator<void>,rclcpp::Subscription<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>,std_msgs::msg::Int32_<std::allocator<void>>,std_msgs::msg::Int32_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>>>
            (&local_b90,this,(string *)(this + 0x4f0),(QoSInitialization *)local_a80,
             (SensorDataQoS *)&local_9d0,(string *)local_410,(KeepLast *)&local_b60);
  p_Var29 = p_Stack_b88;
  uVar27 = local_b90;
  local_b90 = 0;
  p_Stack_b88 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x3230);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x3230) = p_Var29;
  *(undefined8 *)(this + 0x3228) = uVar27;
  if ((p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18),
     p_Stack_b88 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b88);
  }
  if (p_Stack_b58 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b58);
  }
  rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void>>::~SubscriptionOptionsWithAllocator
            ((SubscriptionOptionsWithAllocator<std::allocator<void>> *)local_410);
  uVar27 = *(undefined8 *)(this + 0x2c50);
  local_b70 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Stack_b68 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_b60 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_9d0 = (string *)ik_step;
  p_Stack_9c8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_9c0 = (string *)this;
  std::__shared_count<(__gnu_cxx::_Lock_policy)2>::__shared_count
            ((__shared_count<(__gnu_cxx::_Lock_policy)2> *)&p_Stack_b58,
             (__shared_count *)&p_Stack_b68);
  paVar41 = *(allocator **)(this + 0x18);
  rclcpp::
  create_wall_timer<double,std::ratio<1l,1l>,std::_Bind<void(QPControllerNode::*(QPControllerNode*))()>>
            ((rclcpp *)&local_b80,uVar27,(SensorDataQoS *)&local_9d0,(KeepLast *)&local_b60,paVar41,
             *(undefined8 *)(this + 0x48));
  if (p_Stack_b58 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b58);
  }
  p_Var29 = p_Stack_b78;
  uVar27 = local_b80;
  local_b80 = 0;
  p_Stack_b78 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x3240);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x3240) = p_Var29;
  *(undefined8 *)(this + 0x3238) = uVar27;
  if ((p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18),
     p_Stack_b78 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b78);
  }
  if (p_Stack_b68 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b68);
  }
  std::__cxx11::string::string<std::allocator<char>>((string *)local_410,"control/go_home",paVar41);
  local_b60 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Stack_b58 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_9d0 = (string *)go_home_callback;
  p_Stack_9c8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_9c0 = (string *)this;
  rclcpp::Node::
  create_service<std_srvs::srv::Trigger,std::_Bind<void(QPControllerNode::*(QPControllerNode*,std::_Placeholder<1>,std::_Placeholder<2>,std::_Placeholder<3>))(std::shared_ptr<rmw_request_id_s>,std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void>>>,std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void>>>)>>
            ((PublisherOptionsWithAllocator *)&local_b70,this,(string *)local_410,
             (SensorDataQoS *)&local_9d0,rmw_qos_profile_services_default,(KeepLast *)&local_b60);
  p_Var18 = p_Stack_b68;
  p_Var29 = local_b70;
  local_b70 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Stack_b68 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var30 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x3250);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x3250) = p_Var18;
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x3248) = p_Var29;
  if ((p_Var30 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var30),
     p_Stack_b68 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b68);
  }
  if (p_Stack_b58 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b58);
  }
  if (local_410[0] != (allocator *)local_400) {
    operator_delete(local_410[0],local_400[0] + 1);
  }
  iVar15 = *(int *)(this + 0x2db8);
  lVar35 = *(long *)(this + 0x690);
  iVar4 = *(int *)(this + 0x2dbc);
  iVar5 = *(int *)(lVar35 + 0x104);
  if ((g_rcutils_logging_initialized == '\0') &&
     (iVar16 = rcutils_logging_initialize(), iVar16 != 0)) {
    fwrite(&DAT_002b1280,1,0x9d,_stderr);
    rcutils_get_error_string((string *)&local_810);
    rcutils_get_error_string((string *)local_410);
    sVar34 = strlen((char *)local_410);
    fwrite((string *)&local_810,1,sVar34,_stderr);
    fwrite("\n",1,1,_stderr);
    rcutils_reset_error();
  }
  rclcpp::Node::get_logger();
  uVar27 = 0;
  if (local_9d0 != (string *)0x0) {
    uVar27 = *(undefined8 *)local_9d0;
  }
  cVar13 = rcutils_logging_logger_is_enabled_for(uVar27,0x14);
  if (p_Stack_9c8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_9c8);
  }
  if (cVar13 != '\0') {
    rclcpp::Node::get_logger();
    uVar27 = 0;
    if (local_9d0 != (string *)0x0) {
      uVar27 = *(undefined8 *)local_9d0;
    }
    uVar49 = 0;
    iVar15 = iVar15 + iVar4;
    iVar4 = iVar15 + 5;
    if (iVar4 < iVar5) {
      uVar49 = *(undefined8 *)(*(long *)(lVar35 + 0x2088) + (long)iVar4 * 8);
    }
    iVar16 = iVar15 + 6;
    uVar50 = 0;
    if (iVar16 < iVar5) {
      uVar50 = *(undefined8 *)(*(long *)(lVar35 + 0x2088) + (long)iVar16 * 8);
    }
    iVar2 = iVar15 + 0xc;
    uVar51 = 0;
    if (iVar2 < iVar5) {
      uVar51 = *(undefined8 *)(*(long *)(lVar35 + 0x2088) + (long)iVar2 * 8);
    }
    iVar15 = iVar15 + 0xd;
    uVar52 = 0;
    if (iVar15 < iVar5) {
      uVar52 = *(undefined8 *)(*(long *)(lVar35 + 0x2088) + (long)iVar15 * 8);
    }
    rcutils_log(*(undefined8 *)(this + 0x2c48),uVar49,uVar50,uVar51,uVar52,
                &QPControllerNode(rclcpp::NodeOptions_const&)::__rcutils_logging_location,0x14,
                uVar27,&DAT_002b1320,*(undefined8 *)(this + 0x3f0),iVar5,iVar5,iVar4,iVar16,iVar2,
                iVar15);
    if (p_Stack_9c8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_9c8);
    }
  }
  if (local_970 != &local_960) {
    operator_delete(local_970,CONCAT71(uStack_95f,local_960) + 1);
  }
  marvin_qp_controller::QpControllerCore::Options::~Options((Options *)&local_910);
  if (local_8 - ___stack_chk_guard == 0) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
}

