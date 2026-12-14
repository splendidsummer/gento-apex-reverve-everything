// JointCmdMuxNode::JointCmdMuxNode

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* WARNING: Restarted to delay deadcode elimination for space: stack */
/* JointCmdMuxNode::JointCmdMuxNode() */

void __thiscall JointCmdMuxNode::JointCmdMuxNode(JointCmdMuxNode *this)

{
  JointCmdMuxNode *pJVar1;
  SourceState *pSVar2;
  SourceState *pSVar3;
  JointCmdMuxNode *pJVar4;
  undefined4 uVar5;
  uint uVar6;
  undefined8 uVar7;
  ulong *puVar8;
  JointCmdMuxNode JVar9;
  char cVar10;
  int iVar11;
  void *pvVar12;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Var13;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Var14;
  undefined8 *puVar15;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Var16;
  undefined8 uVar17;
  string *psVar18;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Var19;
  undefined8 *puVar20;
  size_t sVar21;
  char cVar22;
  long lVar23;
  long *plVar24;
  allocator *paVar25;
  NodeOptions *pNVar26;
  KeepLast *pKVar27;
  allocator *paVar28;
  ulong uVar29;
  ulong uVar30;
  QoS *pQVar31;
  bool bVar32;
  uint uVar33;
  ParameterDescriptor_ *pPVar34;
  string *psVar35;
  ulong uVar36;
  SourceState *this_00;
  long lVar37;
  SourceState *pSVar38;
  string *psVar39;
  undefined8 *puVar40;
  double dVar41;
  allocator *local_ce0;
  int local_c98;
  undefined8 local_bd0;
  undefined8 uStack_bc8;
  undefined8 uStack_bc0;
  undefined8 uStack_bb8;
  undefined8 local_bb0;
  int local_b98 [2];
  undefined8 local_b90;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_b88;
  undefined8 local_b80;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_b78;
  undefined8 local_b70;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_b68;
  undefined8 local_b60;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_b58;
  undefined8 local_b50;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_b48;
  undefined8 local_b40;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_b38;
  undefined8 local_b30;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_b28;
  undefined8 local_b20;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_b18;
  undefined8 local_b10;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_b08;
  undefined8 local_b00;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_af8;
  undefined8 local_af0;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_ae8;
  undefined8 local_ae0;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_ad8;
  undefined8 local_ad0;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_ac8;
  undefined8 local_ac0;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_ab8;
  undefined8 local_ab0;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_aa8;
  KeepLast aKStack_aa0 [16];
  KeepLast aKStack_a90 [16];
  KeepLast aKStack_a80 [16];
  KeepLast aKStack_a70 [16];
  KeepLast aKStack_a60 [16];
  undefined8 local_a50;
  undefined8 uStack_a48;
  undefined8 local_a40;
  undefined8 local_a30;
  undefined8 uStack_a28;
  undefined8 local_a20;
  JointCmdMuxNode *local_a10;
  allocator *paStack_a08;
  long local_a00;
  string *local_9f0;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_9e8;
  string *local_9e0;
  undefined8 local_9d0;
  undefined8 uStack_9c8;
  undefined8 uStack_9c0;
  undefined8 uStack_9b8;
  undefined8 local_9b0;
  QoS aQStack_9a8 [88];
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_950;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_948;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_940;
  long *local_8f0 [2];
  long local_8e0 [2];
  long *local_8d0 [2];
  long local_8c0 [2];
  long *local_8b0 [2];
  long local_8a0 [2];
  long *local_890 [2];
  long local_880 [2];
  allocator *local_870 [2];
  long local_860 [2];
  allocator *local_850;
  long local_848;
  allocator local_840;
  undefined7 uStack_83f;
  long *local_830 [2];
  long local_820 [2];
  ulong *local_810;
  long local_808;
  ulong local_800 [2];
  string asStack_7f0 [32];
  string asStack_7d0 [16];
  undefined8 local_7c0 [2];
  string asStack_7b0 [928];
  ulong *local_410;
  long local_408;
  ulong local_400;
  long lStack_3f8;
  string asStack_3f0 [32];
  string asStack_3d0 [16];
  undefined8 local_3c0 [2];
  string asStack_3b0 [136];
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
            ((string *)&local_810,"joint_cmd_mux",(allocator *)&__stack_chk_guard);
  rcutils_get_default_allocator(&local_9d0);
  local_bb0 = local_9b0;
  uStack_bc8 = uStack_9c8;
  local_bd0 = local_9d0;
  uStack_bb8 = uStack_9b8;
  uStack_bc0 = uStack_9c0;
  rclcpp::NodeOptions::NodeOptions((NodeOptions *)&local_410);
  rclcpp::Node::Node((Node *)this,(string *)&local_810,(NodeOptions *)&local_410);
  rclcpp::NodeOptions::~NodeOptions((NodeOptions *)&local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  *(undefined ***)this = &PTR__JointCmdMuxNode_0020e590;
  *(JointCmdMuxNode **)(this + 0x3b0) = this + 0x3c0;
  *(undefined8 *)(this + 0x388) = 0;
  *(undefined8 *)(this + 0x380) = 0;
  *(undefined8 *)(this + 0x398) = 0;
  *(undefined8 *)(this + 0x390) = 0;
  *(undefined8 *)(this + 0x3a8) = 0;
  *(undefined8 *)(this + 0x3a0) = 0;
  psVar18 = (string *)(this + 0x3b0);
  *(undefined8 *)(this + 0x3b8) = 0;
  this[0x3c0] = (JointCmdMuxNode)0x0;
  *(undefined8 *)(this + 0x3d8) = 0;
  this[0x3e0] = (JointCmdMuxNode)0x0;
  this[0x400] = (JointCmdMuxNode)0x0;
  this[0x420] = (JointCmdMuxNode)0x0;
  *(JointCmdMuxNode **)(this + 0x3f0) = this + 0x400;
  *(undefined8 *)(this + 0x3f8) = 0;
  *(JointCmdMuxNode **)(this + 0x410) = this + 0x420;
  *(undefined8 *)(this + 0x418) = 0;
  *(JointCmdMuxNode **)(this + 0x3d0) = this + 0x3e0;
  *(JointCmdMuxNode **)(this + 0x430) = this + 0x440;
  *(undefined8 *)(this + 0x438) = 0;
  *(JointCmdMuxNode **)(this + 0x450) = this + 0x460;
  *(undefined8 *)(this + 0x458) = 0;
  this[0x440] = (JointCmdMuxNode)0x0;
  this[0x460] = (JointCmdMuxNode)0x0;
  *(JointCmdMuxNode **)(this + 0x470) = this + 0x480;
  *(undefined8 *)(this + 0x478) = 0;
  this[0x480] = (JointCmdMuxNode)0x0;
  this[0x498] = (JointCmdMuxNode)0x1;
  this[0x6f0] = (JointCmdMuxNode)0x0;
  this[0x848] = (JointCmdMuxNode)0x0;
  *(undefined8 *)(this + 0x850) = 0;
  *(char **)(this + 0x858) = "no feedback";
  this[0x860] = (JointCmdMuxNode)0x1;
  this[0x868] = (JointCmdMuxNode)0x0;
  *(undefined8 *)(this + 0x870) = 0;
  *(undefined8 *)(this + 0x490) = 0x200000006;
  *(undefined8 *)(this + 0x880) = 0;
  *(undefined8 *)(this + 0x878) = 0;
  *(undefined4 *)(this + 0x888) = 0x1000100;
  this[0x88c] = (JointCmdMuxNode)0x0;
  *(undefined8 *)(this + 0x898) = 0;
  *(undefined8 *)(this + 0x890) = 0;
  *(undefined8 *)(this + 0x8a8) = 0;
  *(undefined8 *)(this + 0x8a0) = 0;
  this[0x8c8] = (JointCmdMuxNode)0x0;
  this[0x8f0] = (JointCmdMuxNode)0x0;
  *(undefined8 *)(this + 0x8b8) = 0;
  *(undefined8 *)(this + 0x8b0) = 0;
  *(undefined8 *)(this + 0x8d8) = 0;
  *(undefined8 *)(this + 0x8d0) = 0;
  *(undefined8 *)(this + 0x8e0) = 0x3fe0000000000000;
  *(undefined8 *)(this + 0x900) = 0x4059000000000000;
  *(undefined8 *)(this + 0x8f8) = 0x3fe0000000000000;
  *(undefined4 *)(this + 0x918) = 0xffffffff;
  *(undefined8 *)(this + 0x930) = 0;
  this[0x998] = (JointCmdMuxNode)0x0;
  this[0xa00] = (JointCmdMuxNode)0x0;
  this[0xa60] = (JointCmdMuxNode)0x0;
  this[0xaa8] = (JointCmdMuxNode)0x0;
  this[0xb68] = (JointCmdMuxNode)0x0;
  *(undefined8 *)(this + 0xba0) = 0;
  *(undefined8 *)(this + 0x908) = 0x4049000000000000;
  *(undefined8 *)(this + 0x910) = 0x1010101;
  *(undefined8 *)(this + 0x928) = 0;
  *(undefined8 *)(this + 0x920) = 0;
  *(undefined8 *)(this + 0xb78) = 0;
  *(undefined8 *)(this + 0xb70) = 0;
  *(undefined8 *)(this + 0xb88) = 0;
  *(undefined8 *)(this + 0xb80) = 0;
  *(undefined8 *)(this + 0xb98) = 0;
  *(undefined8 *)(this + 0xb90) = 0;
  *(undefined8 *)(this + 0xbb0) = 0;
  *(undefined8 *)(this + 0xba8) = 0;
  *(undefined8 *)(this + 0xbc0) = 0;
  *(undefined8 *)(this + 3000) = 0;
  *(undefined8 *)(this + 0xbd0) = 0;
  *(undefined8 *)(this + 0xbc8) = 0;
  *(undefined8 *)(this + 0xbd8) = 0;
  *(undefined8 *)(this + 0xbe0) = 0;
  *(undefined8 *)(this + 0xbe8) = 0;
  *(undefined8 *)(this + 0xbf0) = 0;
  *(undefined8 *)(this + 0xbf8) = 0;
  *(undefined8 *)(this + 0xc00) = 0;
  *(undefined8 *)(this + 0xc08) = 0;
  *(undefined8 *)(this + 0xc10) = 0;
  *(undefined8 *)(this + 0xc18) = 0;
  *(undefined8 *)(this + 0xc20) = 0;
  *(undefined8 *)(this + 0xc58) = 0;
  *(undefined8 *)(this + 0xc30) = 0;
  *(undefined8 *)(this + 0xc28) = 0;
  *(undefined8 *)(this + 0xc40) = 0;
  *(undefined8 *)(this + 0xc38) = 0;
  *(undefined8 *)(this + 0xc50) = 0;
  *(undefined8 *)(this + 0xc48) = 0;
  *(undefined8 *)(this + 0xc68) = 0;
  *(undefined8 *)(this + 0xc60) = 0;
  *(undefined8 *)(this + 0xc78) = 0;
  *(undefined8 *)(this + 0xc70) = 0;
  *(undefined8 *)(this + 0xc88) = 0;
  *(undefined8 *)(this + 0xc80) = 0;
  *(undefined8 *)(this + 0xc90) = 0;
  *(undefined8 *)(this + 0xc98) = 0;
  *(undefined8 *)(this + 0xca0) = 0;
  *(undefined8 *)(this + 0xca8) = 0;
  *(undefined8 *)(this + 0xcb0) = 0;
  *(undefined8 *)(this + 0xcb8) = 0;
  *(undefined8 *)(this + 0xcc0) = 0;
  *(undefined8 *)(this + 0xcc8) = 0;
  *(undefined8 *)(this + 0xcd0) = 0;
  *(undefined8 *)(this + 0xcd8) = 0;
  *(undefined8 *)(this + 0xce0) = 0;
  this[0xcf8] = (JointCmdMuxNode)0x0;
  this[0xd18] = (JointCmdMuxNode)0x0;
  *(JointCmdMuxNode **)(this + 0xce8) = this + 0xcf8;
  *(undefined8 *)(this + 0xcf0) = 0;
  *(JointCmdMuxNode **)(this + 0xd08) = this + 0xd18;
  *(undefined8 *)(this + 0xd10) = 0;
  *(undefined8 *)(this + 0xd30) = 0;
  *(undefined8 *)(this + 0xd28) = 0;
  *(undefined8 *)(this + 0xd40) = 0;
  *(undefined8 *)(this + 0xd38) = 0;
  *(undefined8 *)(this + 0xd50) = 0;
  *(undefined8 *)(this + 0xd48) = 0;
  *(undefined8 *)(this + 0xd60) = 0;
  *(undefined8 *)(this + 0xd58) = 0;
  *(undefined8 *)(this + 0xd70) = 0;
  *(undefined8 *)(this + 0xd68) = 0;
  *(undefined8 *)(this + 0xd80) = 0;
  *(undefined8 *)(this + 0xd78) = 0;
  *(undefined8 *)(this + 0xd90) = 0;
  *(undefined8 *)(this + 0xd88) = 0;
  *(undefined8 *)(this + 0xda0) = 0;
  *(undefined8 *)(this + 0xd98) = 0;
  *(undefined8 *)(this + 0xdb0) = 0;
  *(undefined8 *)(this + 0xda8) = 0;
  *(undefined8 *)(this + 0xdc0) = 0;
  *(undefined8 *)(this + 0xdb8) = 0;
  *(undefined8 *)(this + 0xdd0) = 0;
  *(undefined8 *)(this + 0xdc8) = 0;
  *(undefined8 *)(this + 0xde0) = 0;
  *(undefined8 *)(this + 0xdd8) = 0;
  *(undefined8 *)(this + 0xdf0) = 0;
  *(undefined8 *)(this + 0xde8) = 0;
  *(undefined8 *)(this + 0xe00) = 0;
  *(undefined8 *)(this + 0xdf8) = 0;
  *(undefined8 *)(this + 0xe10) = 0;
  *(undefined8 *)(this + 0xe08) = 0;
  *(undefined8 *)(this + 0xe20) = 0;
  *(undefined8 *)(this + 0xe18) = 0;
  *(undefined8 *)(this + 0xe30) = 0;
  *(undefined8 *)(this + 0xe28) = 0;
  *(undefined8 *)(this + 0xe40) = 0;
  *(undefined8 *)(this + 0xe38) = 0;
  *(undefined8 *)(this + 0xe50) = 0;
  *(undefined8 *)(this + 0xe48) = 0;
  rclcpp::KeepLast::KeepLast((KeepLast *)&local_950,1);
  rclcpp::QoS::QoS(aQStack_9a8,(QoSInitialization *)&local_950,
                   (rmw_qos_profile_s *)rmw_qos_profile_default);
  rclcpp::QoS::best_effort();
  rclcpp::QoS::durability_volatile();
  paVar25 = (allocator *)(this + 0x398);
  std::__cxx11::string::string<std::allocator<char>>((string *)local_830,"source_names",paVar25);
  std::__cxx11::string::string<std::allocator<char>>((string *)&local_810,"teleop_ik",paVar25);
  std::__cxx11::string::string<std::allocator<char>>(asStack_7f0,"model",paVar25);
  std::__cxx11::string::string<std::allocator<char>>(asStack_7d0,"replay",paVar25);
  local_9f0 = (string *)0x0;
  p_Stack_9e8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_9e0 = (string *)0x0;
  local_9f0 = operator_new(0x60);
  local_9e0 = local_9f0 + 0x60;
  p_Stack_9e8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)
                std::__uninitialized_copy<false>::
                __uninit_copy<std::__cxx11::string_const*,std::__cxx11::string*>
                          ((string *)&local_810,asStack_7b0,local_9f0);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  bVar32 = SUB81((NodeOptions *)&local_410,0);
  rclcpp::Node::
  declare_parameter<std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>>
            ((string *)this,(string *)local_830,(ParameterDescriptor_ *)&local_9f0,bVar32);
  uVar7 = uStack_a48;
  uVar17 = local_a50;
  local_940 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x390);
  paVar25 = (allocator *)&local_a50;
  *(undefined8 *)(this + 0x390) = local_a40;
  local_a40 = 0;
  local_a50 = 0;
  uStack_a48 = 0;
  lVar37 = 3;
  p_Stack_948 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x388);
  local_950 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x380);
  *(undefined8 *)(this + 0x388) = uVar7;
  *(undefined8 *)(this + 0x380) = uVar17;
  std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>::~vector
            ((vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> *)&local_950);
  std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>::~vector
            ((vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> *)&local_a50);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>::~vector
            ((vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> *)&local_9f0);
  psVar35 = asStack_7b0;
  do {
    while( true ) {
      psVar39 = psVar35 + -0x20;
      if (*(string **)psVar39 == psVar35 + -0x10) break;
      operator_delete(*(string **)psVar39,*(long *)(psVar35 + -0x10) + 1);
      lVar37 = lVar37 + -1;
      psVar35 = psVar39;
      if (lVar37 == 0) goto LAB_001b4358;
    }
    lVar37 = lVar37 + -1;
    psVar35 = psVar39;
  } while (lVar37 != 0);
LAB_001b4358:
  if (local_830[0] != local_820) {
    operator_delete(local_830[0],local_820[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>((string *)local_830,"source_prefixes",paVar25);
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"control/teleop_ik",paVar25);
  std::__cxx11::string::string<std::allocator<char>>(asStack_7f0,"control/model",paVar25);
  std::__cxx11::string::string<std::allocator<char>>(asStack_7d0,"control/replay",paVar25);
  local_9e0 = (string *)0x0;
  local_9f0 = (string *)0x0;
  p_Stack_9e8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_9f0 = operator_new(0x60);
  local_9e0 = local_9f0 + 0x60;
  p_Stack_9e8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)
                std::__uninitialized_copy<false>::
                __uninit_copy<std::__cxx11::string_const*,std::__cxx11::string*>
                          ((string *)&local_810,asStack_7b0,local_9f0);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  pPVar34 = (ParameterDescriptor_ *)&local_9f0;
  rclcpp::Node::
  declare_parameter<std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>>
            ((string *)this,(string *)local_830,(ParameterDescriptor_ *)&local_9f0,bVar32);
  uVar7 = uStack_a28;
  uVar17 = local_a30;
  pJVar1 = this + 0x398;
  local_a30 = 0;
  uStack_a28 = 0;
  lVar37 = 3;
  local_940 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x3a8);
  p_Stack_948 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x3a0);
  local_950 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x398);
  *(undefined8 *)(this + 0x3a0) = uVar7;
  *(undefined8 *)(this + 0x398) = uVar17;
  *(undefined8 *)(this + 0x3a8) = local_a20;
  local_a20 = 0;
  std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>::~vector
            ((vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> *)&local_950);
  std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>::~vector
            ((vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> *)&local_a30);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>::~vector
            ((vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> *)&local_9f0);
  psVar35 = asStack_7b0;
  do {
    while( true ) {
      psVar39 = psVar35 + -0x20;
      if (*(string **)psVar39 == psVar35 + -0x10) break;
      operator_delete(*(string **)psVar39,*(long *)(psVar35 + -0x10) + 1);
      lVar37 = lVar37 + -1;
      psVar35 = psVar39;
      if (lVar37 == 0) goto joined_r0x001b5880;
    }
    lVar37 = lVar37 + -1;
    psVar35 = psVar39;
  } while (lVar37 != 0);
joined_r0x001b5880:
  if (local_830[0] != local_820) {
    operator_delete(local_830[0],local_820[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_830,"output_prefix",(allocator *)pPVar34);
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"control",(allocator *)pPVar34);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  rclcpp::Node::declare_parameter<std::__cxx11::string>
            ((Node *)this,(string *)local_830,(string *)&local_810,
             (ParameterDescriptor_ *)&local_410,false);
  while (local_848 != 0) {
    if (*local_850 != (allocator)0x2f) goto LAB_001b5918;
    std::__cxx11::string::_M_erase((ulong)&local_850,0);
  }
  goto LAB_001b4530;
  while (std::__cxx11::string::_M_erase((ulong)&local_850,local_848 - 1U), local_848 != 0) {
LAB_001b5918:
    if (local_850[local_848 - 1U] != (allocator)0x2f) {
      if (local_850 != &local_840) goto LAB_001b4548;
      goto LAB_001b5944;
    }
  }
LAB_001b4530:
  if (local_850 == &local_840) {
LAB_001b5944:
    local_870[0] = (allocator *)local_860;
    local_860[0] = CONCAT71(uStack_83f,local_840);
  }
  else {
LAB_001b4548:
    local_860[0] = CONCAT71(uStack_83f,local_840);
    local_870[0] = local_850;
  }
  local_ce0 = &local_840;
  local_850 = local_ce0;
  local_848 = 0;
  local_840 = (allocator)0x0;
  paVar25 = local_ce0;
  std::__cxx11::string::operator=(psVar18,(string *)local_870);
  if (local_870[0] != (allocator *)local_860) {
    operator_delete(local_870[0],local_860[0] + 1);
  }
  if (local_850 != local_ce0) {
    operator_delete(local_850,CONCAT71(uStack_83f,local_840) + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  if (local_830[0] != local_820) {
    operator_delete(local_830[0],local_820[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>((string *)local_830,"switch_service",paVar25);
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"control/joint_cmd_mux/select",paVar25);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  psVar35 = (string *)&local_810;
  rclcpp::Node::declare_parameter<std::__cxx11::string>
            ((Node *)this,(string *)local_830,(string *)&local_810,
             (ParameterDescriptor_ *)&local_410,false);
  std::__cxx11::string::operator=((string *)(this + 0x3d0),(string *)local_8f0);
  if (local_8f0[0] != local_8e0) {
    operator_delete(local_8f0[0],local_8e0[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  if (local_830[0] != local_820) {
    operator_delete(local_830[0],local_820[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_830,"compat_set_input_service",(allocator *)psVar35);
  std::__cxx11::string::string<std::allocator<char>>((string *)&local_810,"",(allocator *)psVar35);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  psVar35 = (string *)&local_810;
  rclcpp::Node::declare_parameter<std::__cxx11::string>
            ((Node *)this,(string *)local_830,(string *)&local_810,
             (ParameterDescriptor_ *)&local_410,false);
  std::__cxx11::string::operator=((string *)(this + 0x3f0),(string *)local_8d0);
  if (local_8d0[0] != local_8c0) {
    operator_delete(local_8d0[0],local_8c0[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  if (local_830[0] != local_820) {
    operator_delete(local_830[0],local_820[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_830,"compat_input_mode_topic",(allocator *)psVar35);
  std::__cxx11::string::string<std::allocator<char>>((string *)&local_810,"",(allocator *)psVar35);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  psVar35 = (string *)&local_810;
  rclcpp::Node::declare_parameter<std::__cxx11::string>
            ((Node *)this,(string *)local_830,(string *)&local_810,
             (ParameterDescriptor_ *)&local_410,false);
  std::__cxx11::string::operator=((string *)(this + 0x410),(string *)local_8b0);
  if (local_8b0[0] != local_8a0) {
    operator_delete(local_8b0[0],local_8a0[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  if (local_830[0] != local_820) {
    operator_delete(local_830[0],local_820[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_830,"latest_joint_cmd_topic",(allocator *)psVar35);
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"info/joint_cmd_mux/latest_joint_cmd",(allocator *)psVar35);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  psVar35 = (string *)&local_810;
  rclcpp::Node::declare_parameter<std::__cxx11::string>
            ((Node *)this,(string *)local_830,(string *)&local_810,
             (ParameterDescriptor_ *)&local_410,false);
  std::__cxx11::string::operator=((string *)(this + 0x430),(string *)local_890);
  if (local_890[0] != local_880) {
    operator_delete(local_890[0],local_880[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  if (local_830[0] != local_820) {
    operator_delete(local_830[0],local_820[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_830,"switch_seed_joint_cmd_topic",(allocator *)psVar35);
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"info/joint_cmd_mux/switch_seed_joint_cmd",(allocator *)psVar35);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  psVar35 = (string *)&local_810;
  rclcpp::Node::declare_parameter<std::__cxx11::string>
            ((Node *)this,(string *)local_830,(string *)&local_810,
             (ParameterDescriptor_ *)&local_410,false);
  std::__cxx11::string::operator=((string *)(this + 0x450),(string *)local_870);
  if (local_870[0] != (allocator *)local_860) {
    operator_delete(local_870[0],local_860[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  if (local_830[0] != local_820) {
    operator_delete(local_830[0],local_820[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_830,"joint_feedback_topic",(allocator *)psVar35);
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"info/joint_feedback",(allocator *)psVar35);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  psVar35 = (string *)&local_810;
  rclcpp::Node::declare_parameter<std::__cxx11::string>
            ((Node *)this,(string *)local_830,(string *)&local_810,
             (ParameterDescriptor_ *)&local_410,false);
  std::__cxx11::string::operator=((string *)(this + 0x470),(string *)&local_850);
  if (local_850 != local_ce0) {
    operator_delete(local_850,CONCAT71(uStack_83f,local_840) + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  if (local_830[0] != local_820) {
    operator_delete(local_830[0],local_820[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"body_joint_count",(allocator *)psVar35);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  iVar11 = rclcpp::Node::declare_parameter<int>
                     ((string *)this,(int *)&local_810,(ParameterDescriptor_ *)0x6,bVar32);
  paVar25 = (allocator *)0x6;
  if (iVar11 < 0) {
    iVar11 = 0;
  }
  if (6 < iVar11) {
    iVar11 = 6;
  }
  *(int *)(this + 0x490) = iVar11;
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"head_joint_count",paVar25);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  iVar11 = rclcpp::Node::declare_parameter<int>
                     ((string *)this,(int *)&local_810,(ParameterDescriptor_ *)0x2,bVar32);
  paVar25 = (allocator *)0x3;
  if (iVar11 < 0) {
    iVar11 = 0;
  }
  if (3 < iVar11) {
    iVar11 = 3;
  }
  *(int *)(this + 0x494) = iVar11;
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"publish_cached_on_switch",paVar25);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  paVar25 = (allocator *)0x1;
  JVar9 = (JointCmdMuxNode)
          rclcpp::Node::declare_parameter<bool>
                    ((string *)this,(bool *)&local_810,(ParameterDescriptor_ *)0x1,bVar32);
  this[0x498] = JVar9;
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"transition_duration",paVar25);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  pNVar26 = (NodeOptions *)&local_410;
  dVar41 = (double)rclcpp::Node::declare_parameter<double>
                             ((string *)this,(double *)&local_810,(ParameterDescriptor_ *)&local_410
                              ,false);
  if (dVar41 <= 0.0) {
    dVar41 = 0.0;
  }
  *(double *)(this + 0x8f8) = dVar41;
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"transition_rate_hz",(allocator *)pNVar26);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  pNVar26 = (NodeOptions *)&local_410;
  dVar41 = (double)rclcpp::Node::declare_parameter<double>
                             ((string *)this,(double *)&local_810,(ParameterDescriptor_ *)&local_410
                              ,false);
  if (dVar41 <= 1.0) {
    dVar41 = 1.0;
  }
  *(double *)(this + 0x900) = dVar41;
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"latest_joint_cmd_rate_hz",(allocator *)pNVar26);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  pNVar26 = (NodeOptions *)&local_410;
  dVar41 = (double)rclcpp::Node::declare_parameter<double>
                             ((string *)this,(double *)&local_810,(ParameterDescriptor_ *)&local_410
                              ,false);
  if (dVar41 <= 1.0) {
    dVar41 = 1.0;
  }
  *(double *)(this + 0x908) = dVar41;
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"smooth_initial_output",(allocator *)pNVar26);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  paVar25 = (allocator *)0x1;
  JVar9 = (JointCmdMuxNode)
          rclcpp::Node::declare_parameter<bool>
                    ((string *)this,(bool *)&local_810,(ParameterDescriptor_ *)0x1,bVar32);
  this[0x910] = JVar9;
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"smooth_on_switch",paVar25);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  paVar25 = (allocator *)0x1;
  JVar9 = (JointCmdMuxNode)
          rclcpp::Node::declare_parameter<bool>
                    ((string *)this,(bool *)&local_810,(ParameterDescriptor_ *)0x1,bVar32);
  this[0x911] = JVar9;
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"require_initial_feedback",paVar25);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  paVar25 = (allocator *)0x1;
  JVar9 = (JointCmdMuxNode)
          rclcpp::Node::declare_parameter<bool>
                    ((string *)this,(bool *)&local_810,(ParameterDescriptor_ *)0x1,bVar32);
  this[0x912] = JVar9;
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"require_robot_movable",paVar25);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  JVar9 = (JointCmdMuxNode)
          rclcpp::Node::declare_parameter<bool>
                    ((string *)this,(bool *)&local_810,(ParameterDescriptor_ *)0x0,bVar32);
  this[0x888] = JVar9;
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  this[0x889] = SUB41((byte)this[0x888] ^ 1,0);
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"robot_body_active",(allocator *)(ulong)((byte)this[0x888] ^ 1));
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  paVar25 = (allocator *)0x1;
  cVar10 = rclcpp::Node::declare_parameter<bool>
                     ((string *)this,(bool *)&local_810,(ParameterDescriptor_ *)0x1,bVar32);
  JVar9 = (JointCmdMuxNode)0x0;
  if (cVar10 != '\0') {
    JVar9 = (JointCmdMuxNode)(0 < *(int *)(this + 0x490));
  }
  this[0x88b] = JVar9;
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"robot_lift_active",paVar25);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  paVar25 = (allocator *)0x0;
  JVar9 = (JointCmdMuxNode)
          rclcpp::Node::declare_parameter<bool>
                    ((string *)this,(bool *)&local_810,(ParameterDescriptor_ *)0x0,bVar32);
  this[0x88c] = JVar9;
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"robot_body_movable_modes",paVar25);
  local_940 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_950 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Stack_948 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_950 = operator_new(0x10);
  p_Stack_948 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)((long)local_950 + 0x10);
  *(undefined8 *)local_950 = 1;
  *(undefined8 *)((long)local_950 + 8) = 2;
  local_940 = p_Stack_948;
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  pKVar27 = (KeepLast *)&local_950;
  rclcpp::Node::declare_parameter<std::vector<long,std::allocator<long>>>
            ((Node *)this,(string *)&local_810,(KeepLast *)&local_950,
             (ParameterDescriptor_ *)&local_410,false);
  lVar37 = local_a00;
  paVar25 = paStack_a08;
  pJVar4 = local_a10;
  local_a10 = (void *)0x0;
  paStack_a08 = (allocator *)0x0;
  pvVar12 = *(void **)(this + 0x890);
  *(allocator **)(this + 0x898) = paVar25;
  *(JointCmdMuxNode **)(this + 0x890) = pJVar4;
  local_a00 = 0;
  lVar23 = *(long *)(this + 0x8a0);
  *(long *)(this + 0x8a0) = lVar37;
  if (pvVar12 != (void *)0x0) {
    operator_delete(pvVar12,lVar23 - (long)pvVar12);
    if (local_a10 != (void *)0x0) {
      operator_delete(local_a10,local_a00 - (long)local_a10);
    }
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  if (local_950 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    operator_delete(local_950,(long)local_940 - (long)local_950);
  }
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"robot_lift_movable_modes",(allocator *)pKVar27);
  local_940 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_950 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Stack_948 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_950 = operator_new(8);
  p_Stack_948 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)((long)local_950 + 8);
  *(undefined8 *)local_950 = 1;
  local_940 = p_Stack_948;
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  pKVar27 = (KeepLast *)&local_950;
  rclcpp::Node::declare_parameter<std::vector<long,std::allocator<long>>>
            ((Node *)this,(string *)&local_810,(KeepLast *)&local_950,
             (ParameterDescriptor_ *)&local_410,false);
  psVar39 = local_9e0;
  p_Var13 = p_Stack_9e8;
  psVar35 = local_9f0;
  local_9f0 = (void *)0x0;
  p_Stack_9e8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  pvVar12 = *(void **)(this + 0x8a8);
  local_9e0 = (string *)0x0;
  lVar37 = *(long *)(this + 0x8b8);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x8b0) = p_Var13;
  *(string **)(this + 0x8a8) = psVar35;
  *(string **)(this + 0x8b8) = psVar39;
  if (pvVar12 != (void *)0x0) {
    operator_delete(pvVar12,lVar37 - (long)pvVar12);
    if (local_9f0 != (void *)0x0) {
      operator_delete(local_9f0,(long)local_9e0 - (long)local_9f0);
    }
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  if (local_950 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    operator_delete(local_950,(long)local_940 - (long)local_950);
  }
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"info/robot_state",(allocator *)pKVar27);
  rclcpp::QoS::QoS((QoS *)&local_950,10);
  local_a10 = this;
  rclcpp::SubscriptionOptionsBase::SubscriptionOptionsBase((SubscriptionOptionsBase *)&local_410);
  uStack_298 = 0;
  local_2a0 = 0;
  uStack_288 = 0;
  local_290 = 0;
  uStack_278 = 0;
  local_280 = 0;
  p_Var13 = operator_new(0x18);
  *(undefined ***)p_Var13 = &PTR___Sp_counted_ptr_inplace_0020eac0;
  local_9f0 = (string *)0x0;
  *(undefined8 *)(p_Var13 + 8) = 0x100000001;
  p_Var14 = operator_new(0x90);
  *(undefined8 *)(p_Var14 + 8) = 0x100000001;
  *(undefined ***)p_Var14 = &PTR___Sp_counted_ptr_inplace_0020eaf8;
  *(undefined ***)(p_Var14 + 0x10) = &PTR__MessageMemoryStrategy_0020e148;
  *(undefined8 *)(p_Var14 + 0x18) = 0;
  *(undefined8 *)(p_Var14 + 0x20) = 0;
  *(undefined8 *)(p_Var14 + 0x38) = 0;
  *(undefined8 *)(p_Var14 + 0x30) = 0;
  *(undefined8 *)(p_Var14 + 0x50) = 0;
  *(undefined8 *)(p_Var14 + 0x48) = 0;
  *(undefined8 *)(p_Var14 + 0x60) = 0;
  puVar15 = operator_new(0x18);
  p_Var16 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var14 + 0x20);
  puVar15[1] = 0x100000001;
  *puVar15 = &PTR___Sp_counted_ptr_inplace_0020f508;
  *(undefined8 **)(p_Var14 + 0x18) = puVar15 + 2;
  *(undefined8 **)(p_Var14 + 0x20) = puVar15;
  if (p_Var16 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var16);
  }
  puVar15 = operator_new(0x18);
  p_Var16 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var14 + 0x38);
  puVar15[1] = 0x100000001;
  *puVar15 = &PTR___Sp_counted_ptr_inplace_0020f540;
  *(undefined8 **)(p_Var14 + 0x30) = puVar15 + 2;
  *(undefined8 **)(p_Var14 + 0x38) = puVar15;
  if (p_Var16 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var16);
  }
  puVar15 = operator_new(0x18);
  p_Var16 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var14 + 0x50);
  puVar15[1] = 0x100000001;
  *puVar15 = &PTR___Sp_counted_ptr_inplace_0020f578;
  *(undefined8 **)(p_Var14 + 0x48) = puVar15 + 2;
  *(undefined8 **)(p_Var14 + 0x50) = puVar15;
  if (p_Var16 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var16);
  }
  rcutils_get_default_allocator(&local_bd0);
  *(undefined8 *)(p_Var14 + 0x88) = local_bb0;
  *(undefined8 *)(p_Var14 + 0x70) = uStack_bc8;
  *(undefined8 *)(p_Var14 + 0x68) = local_bd0;
  *(undefined8 *)(p_Var14 + 0x80) = uStack_bb8;
  *(undefined8 *)(p_Var14 + 0x78) = uStack_bc0;
  std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var13);
  pKVar27 = (KeepLast *)&local_950;
  local_9f0 = (string *)(p_Var14 + 0x10);
  p_Stack_9e8 = p_Var14;
  rclcpp::Node::
  create_subscription<std_msgs::msg::Int16MultiArray_<std::allocator<void>>,JointCmdMuxNode::JointCmdMuxNode()::_lambda(std::shared_ptr<std_msgs::msg::Int16MultiArray_<std::allocator<void>>>)_1_,std::allocator<void>,rclcpp::Subscription<std_msgs::msg::Int16MultiArray_<std::allocator<void>>,std::allocator<void>,std_msgs::msg::Int16MultiArray_<std::allocator<void>>,std_msgs::msg::Int16MultiArray_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Int16MultiArray_<std::allocator<void>>,std::allocator<void>>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Int16MultiArray_<std::allocator<void>>,std::allocator<void>>>
            (&local_b90,this,(string *)&local_810,(KeepLast *)&local_950,(allocator *)&local_a10,
             (NodeOptions *)&local_410,(ParameterDescriptor_ *)&local_9f0);
  p_Var13 = p_Stack_b88;
  uVar17 = local_b90;
  local_b90 = 0;
  p_Stack_b88 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var14 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x8d8);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x8d8) = p_Var13;
  *(undefined8 *)(this + 0x8d0) = uVar17;
  if ((p_Var14 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var14),
     p_Stack_b88 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b88);
  }
  if (p_Stack_9e8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_9e8);
  }
  rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void>>::~SubscriptionOptionsWithAllocator
            ((SubscriptionOptionsWithAllocator<std::allocator<void>> *)&local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"info/ik_request_mux/active_source",(allocator *)pKVar27);
  rclcpp::KeepLast::KeepLast(aKStack_aa0,1);
  rclcpp::QoS::QoS((QoS *)&local_950,(QoSInitialization *)aKStack_aa0,
                   (rmw_qos_profile_s *)rmw_qos_profile_default);
  rclcpp::QoS::reliable();
  rclcpp::QoS::transient_local();
  local_a10 = this;
  rclcpp::SubscriptionOptionsBase::SubscriptionOptionsBase((SubscriptionOptionsBase *)&local_410);
  uStack_298 = 0;
  local_2a0 = 0;
  uStack_288 = 0;
  local_290 = 0;
  uStack_278 = 0;
  local_280 = 0;
  p_Var13 = operator_new(0x18);
  *(undefined ***)p_Var13 = &PTR___Sp_counted_ptr_inplace_0020eac0;
  local_9f0 = (string *)0x0;
  *(undefined8 *)(p_Var13 + 8) = 0x100000001;
  p_Var14 = operator_new(0x90);
  *(undefined8 *)(p_Var14 + 8) = 0x100000001;
  *(undefined ***)p_Var14 = &PTR___Sp_counted_ptr_inplace_0020eb30;
  *(undefined ***)(p_Var14 + 0x10) = &PTR__MessageMemoryStrategy_0020e0a0;
  *(undefined8 *)(p_Var14 + 0x18) = 0;
  *(undefined8 *)(p_Var14 + 0x20) = 0;
  *(undefined8 *)(p_Var14 + 0x38) = 0;
  *(undefined8 *)(p_Var14 + 0x30) = 0;
  *(undefined8 *)(p_Var14 + 0x50) = 0;
  *(undefined8 *)(p_Var14 + 0x48) = 0;
  *(undefined8 *)(p_Var14 + 0x60) = 0;
  puVar15 = operator_new(0x18);
  p_Var16 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var14 + 0x20);
  puVar15[1] = 0x100000001;
  *puVar15 = &PTR___Sp_counted_ptr_inplace_0020f5b0;
  *(undefined8 **)(p_Var14 + 0x18) = puVar15 + 2;
  *(undefined8 **)(p_Var14 + 0x20) = puVar15;
  if (p_Var16 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var16);
  }
  puVar15 = operator_new(0x18);
  p_Var16 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var14 + 0x38);
  puVar15[1] = 0x100000001;
  *puVar15 = &PTR___Sp_counted_ptr_inplace_0020f540;
  *(undefined8 **)(p_Var14 + 0x30) = puVar15 + 2;
  *(undefined8 **)(p_Var14 + 0x38) = puVar15;
  if (p_Var16 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var16);
  }
  puVar15 = operator_new(0x18);
  p_Var16 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var14 + 0x50);
  puVar15[1] = 0x100000001;
  *puVar15 = &PTR___Sp_counted_ptr_inplace_0020f578;
  *(undefined8 **)(p_Var14 + 0x48) = puVar15 + 2;
  *(undefined8 **)(p_Var14 + 0x50) = puVar15;
  if (p_Var16 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var16);
  }
  rcutils_get_default_allocator(&local_bd0);
  *(undefined8 *)(p_Var14 + 0x88) = local_bb0;
  *(undefined8 *)(p_Var14 + 0x70) = uStack_bc8;
  *(undefined8 *)(p_Var14 + 0x68) = local_bd0;
  *(undefined8 *)(p_Var14 + 0x80) = uStack_bb8;
  *(undefined8 *)(p_Var14 + 0x78) = uStack_bc0;
  std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var13);
  pKVar27 = (KeepLast *)&local_950;
  pPVar34 = (ParameterDescriptor_ *)&local_9f0;
  local_9f0 = (string *)(p_Var14 + 0x10);
  p_Stack_9e8 = p_Var14;
  rclcpp::Node::
  create_subscription<std_msgs::msg::Int32_<std::allocator<void>>,JointCmdMuxNode::JointCmdMuxNode()::_lambda(std::shared_ptr<std_msgs::msg::Int32_<std::allocator<void>>>)_2_,std::allocator<void>,rclcpp::Subscription<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>,std_msgs::msg::Int32_<std::allocator<void>>,std_msgs::msg::Int32_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>>>
            (&local_b80,this,(string *)&local_810,(KeepLast *)&local_950,(allocator *)&local_a10,
             (NodeOptions *)&local_410);
  p_Var13 = p_Stack_b78;
  uVar17 = local_b80;
  local_b80 = 0;
  p_Stack_b78 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var14 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x880);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x880) = p_Var13;
  *(undefined8 *)(this + 0x878) = uVar17;
  if ((p_Var14 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var14),
     p_Stack_b78 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b78);
  }
  if (p_Stack_9e8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_9e8);
  }
  rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void>>::~SubscriptionOptionsWithAllocator
            ((SubscriptionOptionsWithAllocator<std::allocator<void>> *)&local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"feedback_timeout",(allocator *)pKVar27);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  pNVar26 = (NodeOptions *)&local_410;
  dVar41 = (double)rclcpp::Node::declare_parameter<double>
                             ((string *)this,(double *)&local_810,(ParameterDescriptor_ *)&local_410
                              ,false);
  if (dVar41 <= 0.01) {
    dVar41 = 0.01;
  }
  *(double *)(this + 0x8e0) = dVar41;
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"active_source",(allocator *)pNVar26);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)&local_410);
  paVar28 = (allocator *)&DAT_ffffffff;
  paVar25 = (allocator *)
            rclcpp::Node::declare_parameter<int>
                      ((string *)this,(int *)&local_810,(ParameterDescriptor_ *)&DAT_ffffffff,bVar32
                      );
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  local_c98 = (int)paVar25;
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  psVar35 = *(string **)(this + 0x398);
  psVar39 = *(string **)(this + 0x3a0);
  if (psVar35 == psVar39) {
    std::__cxx11::string::string<std::allocator<char>>
              ((string *)&local_410,"control/teleop_ik",paVar28);
    std::__cxx11::string::string<std::allocator<char>>(asStack_3f0,"control/model",paVar28);
    std::__cxx11::string::string<std::allocator<char>>(asStack_3d0,"control/replay",paVar28);
    psVar35 = *(string **)(this + 0x398);
    if ((ulong)(*(long *)(this + 0x3a8) - (long)psVar35) < 0x60) {
      psVar35 = operator_new(0x60);
      std::__uninitialized_copy<false>::
      __uninit_copy<std::__cxx11::string_const*,std::__cxx11::string*>
                ((string *)&local_410,asStack_3b0,psVar35);
      puVar15 = *(undefined8 **)(this + 0x398);
      puVar40 = *(undefined8 **)(this + 0x3a0);
      if (puVar15 != puVar40) {
        do {
          while (puVar20 = (undefined8 *)*puVar15, puVar20 != puVar15 + 2) {
            plVar24 = puVar15 + 2;
            puVar15 = puVar15 + 4;
            operator_delete(puVar20,*plVar24 + 1);
            if (puVar40 == puVar15) {
              puVar40 = *(undefined8 **)(this + 0x398);
              goto LAB_001b6e74;
            }
          }
          puVar15 = puVar15 + 4;
        } while (puVar40 != puVar15);
        puVar40 = *(undefined8 **)(this + 0x398);
      }
LAB_001b6e74:
      if (puVar40 != (undefined8 *)0x0) {
        operator_delete(puVar40,*(long *)(this + 0x3a8) - (long)puVar40);
      }
      *(string **)(this + 0x398) = psVar35;
      *(string **)(this + 0x3a0) = psVar35 + 0x60;
      *(string **)(this + 0x3a8) = psVar35 + 0x60;
    }
    else {
      psVar39 = *(string **)(this + 0x3a0);
      uVar36 = (long)psVar39 - (long)psVar35;
      if (uVar36 < 0x60) {
        lVar37 = (long)uVar36 >> 5;
        if (uVar36 != 0) {
          while( true ) {
            std::__cxx11::string::_M_assign(psVar35);
            psVar35 = psVar35 + 0x20;
            if (lVar37 != 2) break;
            lVar37 = 1;
          }
          psVar39 = *(string **)(this + 0x3a0);
        }
        psVar35 = std::__uninitialized_copy<false>::
                  __uninit_copy<std::__cxx11::string_const*,std::__cxx11::string*>
                            ((string *)((NodeOptions *)&local_410 + uVar36),asStack_3b0,psVar39);
        *(string **)(this + 0x3a0) = psVar35;
      }
      else {
        psVar39 = psVar35 + 0x60;
        do {
          std::__cxx11::string::_M_assign(psVar35);
          psVar35 = psVar35 + 0x20;
        } while (psVar39 != psVar35);
        if (psVar39 != *(string **)(this + 0x3a0)) {
          std::_Destroy_aux<false>::__destroy<std::__cxx11::string*>
                    (psVar39,*(string **)(this + 0x3a0));
          *(string **)(this + 0x3a0) = psVar39;
        }
      }
    }
    lVar37 = 3;
    psVar35 = asStack_3b0;
    do {
      while( true ) {
        psVar39 = psVar35 + -0x20;
        if (*(string **)psVar39 == psVar35 + -0x10) break;
        operator_delete(*(string **)psVar39,*(long *)(psVar35 + -0x10) + 1);
        lVar37 = lVar37 + -1;
        psVar35 = psVar39;
        if (lVar37 == 0) goto LAB_001b6ec8;
      }
      lVar37 = lVar37 + -1;
      psVar35 = psVar39;
    } while (lVar37 != 0);
LAB_001b6ec8:
    psVar35 = *(string **)(this + 0x398);
    psVar39 = *(string **)(this + 0x3a0);
    if (psVar39 == psVar35) {
      uVar29 = 0;
      psVar35 = *(string **)(this + 0x388);
      lVar37 = *(long *)(this + 0x380);
      uVar36 = (long)psVar35 - lVar37;
LAB_001b57e0:
      if ((uVar29 < uVar36) && (psVar39 = (string *)(lVar37 + uVar29), psVar39 != psVar35)) {
        std::_Destroy_aux<false>::__destroy<std::__cxx11::string*>(psVar39,psVar35);
        *(string **)(this + 0x388) = psVar39;
        uVar29 = *(long *)(this + 0x3a0) - *(long *)(this + 0x398);
      }
      uVar29 = (long)uVar29 >> 5;
      pSVar38 = *(SourceState **)(this + 0x928);
      lVar37 = (long)pSVar38 - *(long *)(this + 0x920) >> 3;
      uVar36 = lVar37 * 0x51b3bea3677d46cf;
      if (uVar36 < uVar29) {
        std::vector<JointCmdMuxNode::SourceState,std::allocator<JointCmdMuxNode::SourceState>>::
        _M_default_append((vector<JointCmdMuxNode::SourceState,std::allocator<JointCmdMuxNode::SourceState>>
                           *)(this + 0x920),uVar29 + lVar37 * -0x51b3bea3677d46cf);
      }
      else if ((uVar29 < uVar36) &&
              (pSVar3 = (SourceState *)(*(long *)(this + 0x920) + uVar29 * 0x178), this_00 = pSVar3,
              pSVar38 != pSVar3)) {
        do {
          pSVar2 = this_00 + 0x178;
          SourceState::~SourceState(this_00);
          this_00 = pSVar2;
        } while (pSVar38 != pSVar2);
        *(SourceState **)(this + 0x928) = pSVar3;
      }
      paVar28 = paVar25;
      if ((local_c98 < -1) ||
         ((int)(*(long *)(this + 0x3a0) - *(long *)(this + 0x398) >> 5) <= local_c98)) {
        if ((g_rcutils_logging_initialized == '\0') &&
           (iVar11 = rcutils_logging_initialize(), iVar11 != 0)) {
          fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_qp_controller/src/joint_cmd_mux_node.cpp:122] error initializing logging: "
                 ,1,0x95,_stderr);
          rcutils_get_error_string((string *)&local_810);
          rcutils_get_error_string((NodeOptions *)&local_410);
          sVar21 = strlen((char *)&local_410);
          fwrite((string *)&local_810,1,sVar21,_stderr);
          paVar28 = (allocator *)0x1;
          fwrite(&DAT_001c0788,1,1,_stderr);
          rcutils_reset_error();
        }
        rclcpp::Node::get_logger();
        uVar17 = 0;
        if (local_950 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
          uVar17 = *(undefined8 *)local_950;
        }
        cVar10 = rcutils_logging_logger_is_enabled_for(uVar17,0x1e);
        if (p_Stack_948 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
          std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_948);
        }
        local_c98 = -1;
        if (cVar10 != '\0') {
          rclcpp::Node::get_logger();
          paVar28 = (allocator *)0x0;
          if (local_950 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
            paVar28 = *(allocator **)local_950;
          }
          rcutils_log(&JointCmdMuxNode()::__rcutils_logging_location,0x1e,paVar28,
                      "Invalid initial active_source %d, falling back to idle (-1)",
                      (ulong)paVar25 & 0xffffffff);
          if (p_Stack_948 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
            std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_948);
          }
          local_c98 = -1;
        }
      }
      *(int *)(this + 0x918) = local_c98;
      std::__cxx11::string::string<std::allocator<char>>((string *)&local_810,"joint_cmd_A",paVar28)
      ;
      make_topic((JointCmdMuxNode *)psVar18,(string *)&local_810,(string *)paVar28);
      rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)&local_410);
      uStack_320 = 0;
      local_328 = 0;
      uStack_310 = 0;
      local_318 = 0;
      uStack_300 = 0;
      local_308 = 0;
      pQVar31 = aQStack_9a8;
      rclcpp::Node::
      create_publisher<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>>>
                ((string *)this,(QoS *)local_830,(PublisherOptionsWithAllocator *)aQStack_9a8);
      p_Var13 = p_Stack_b68;
      uVar17 = local_b70;
      local_b70 = 0;
      p_Stack_b68 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
      p_Var14 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0xd30);
      *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0xd30) = p_Var13;
      *(undefined8 *)(this + 0xd28) = uVar17;
      if ((p_Var14 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
         (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var14),
         p_Stack_b68 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b68);
      }
      rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
                ((PublisherOptionsWithAllocator<std::allocator<void>> *)&local_410);
      if (local_830[0] != local_820) {
        operator_delete(local_830[0],local_820[0] + 1);
      }
      if (local_810 != local_800) {
        operator_delete(local_810,local_800[0] + 1);
      }
      std::__cxx11::string::string<std::allocator<char>>
                ((string *)&local_810,"joint_cmd_B",(allocator *)pQVar31);
      make_topic((JointCmdMuxNode *)psVar18,(string *)&local_810,(string *)pQVar31);
      rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)&local_410);
      uStack_320 = 0;
      local_328 = 0;
      uStack_310 = 0;
      local_318 = 0;
      uStack_300 = 0;
      local_308 = 0;
      pQVar31 = aQStack_9a8;
      rclcpp::Node::
      create_publisher<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>>>
                ((string *)this,(QoS *)local_830,(PublisherOptionsWithAllocator *)aQStack_9a8);
      p_Var13 = p_Stack_b58;
      uVar17 = local_b60;
      local_b60 = 0;
      p_Stack_b58 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
      p_Var14 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0xd40);
      *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0xd40) = p_Var13;
      *(undefined8 *)(this + 0xd38) = uVar17;
      if ((p_Var14 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
         (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var14),
         p_Stack_b58 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b58);
      }
      rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
                ((PublisherOptionsWithAllocator<std::allocator<void>> *)&local_410);
      if (local_830[0] != local_820) {
        operator_delete(local_830[0],local_820[0] + 1);
      }
      if (local_810 != local_800) {
        operator_delete(local_810,local_800[0] + 1);
      }
      std::__cxx11::string::string<std::allocator<char>>
                ((string *)local_830,"joint_cmd_body",(allocator *)pQVar31);
      make_topic((JointCmdMuxNode *)psVar18,(string *)local_830,(string *)pQVar31);
      rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)&local_410);
      uStack_320 = 0;
      local_328 = 0;
      uStack_310 = 0;
      local_318 = 0;
      uStack_300 = 0;
      local_308 = 0;
      psVar35 = (string *)rclcpp::Node::get_sub_namespace_abi_cxx11_();
      rclcpp::extend_name_with_sub_namespace((rclcpp *)&local_850,psVar35,(string *)pQVar31);
      psVar35 = (string *)&local_810;
      rclcpp::detail::
      create_publisher<marvin_msgs::msg::JointcmdBody_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<marvin_msgs::msg::JointcmdBody_<std::allocator<void>>,std::allocator<void>>,rclcpp::Node,rclcpp::Node>
                ((detail *)this,(Node *)this,(Node *)&local_810,(string *)aQStack_9a8,
                 (QoS *)&local_410,(PublisherOptionsWithAllocator *)pPVar34);
      if (local_810 != local_800) {
        operator_delete(local_810,local_800[0] + 1);
      }
      p_Var13 = p_Stack_b48;
      uVar17 = local_b50;
      local_b50 = 0;
      p_Stack_b48 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
      p_Var14 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0xd50);
      *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0xd50) = p_Var13;
      *(undefined8 *)(this + 0xd48) = uVar17;
      if ((p_Var14 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
         (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var14),
         p_Stack_b48 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b48);
      }
      rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
                ((PublisherOptionsWithAllocator<std::allocator<void>> *)&local_410);
      if (local_850 != local_ce0) {
        operator_delete(local_850,CONCAT71(uStack_83f,local_840) + 1);
      }
      if (local_830[0] != local_820) {
        operator_delete(local_830[0],local_820[0] + 1);
      }
      std::__cxx11::string::string<std::allocator<char>>
                ((string *)local_830,"joint_cmd_head",(allocator *)psVar35);
      make_topic((JointCmdMuxNode *)psVar18,(string *)local_830,psVar35);
      rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)&local_410);
      uStack_320 = 0;
      local_328 = 0;
      uStack_310 = 0;
      local_318 = 0;
      uStack_300 = 0;
      local_308 = 0;
      psVar18 = (string *)rclcpp::Node::get_sub_namespace_abi_cxx11_();
      rclcpp::extend_name_with_sub_namespace((rclcpp *)&local_850,psVar18,psVar35);
      psVar18 = (string *)&local_810;
      rclcpp::detail::
      create_publisher<marvin_msgs::msg::JointcmdHead_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<marvin_msgs::msg::JointcmdHead_<std::allocator<void>>,std::allocator<void>>,rclcpp::Node,rclcpp::Node>
                ((detail *)this,(Node *)this,(Node *)&local_810,(string *)aQStack_9a8,
                 (QoS *)&local_410,(PublisherOptionsWithAllocator *)pPVar34);
      if (local_810 != local_800) {
        operator_delete(local_810,local_800[0] + 1);
      }
      p_Var13 = p_Stack_b38;
      uVar17 = local_b40;
      local_b40 = 0;
      p_Stack_b38 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
      p_Var14 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0xd60);
      *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0xd60) = p_Var13;
      *(undefined8 *)(this + 0xd58) = uVar17;
      if ((p_Var14 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
         (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var14),
         p_Stack_b38 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b38);
      }
      rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
                ((PublisherOptionsWithAllocator<std::allocator<void>> *)&local_410);
      if (local_850 != local_ce0) {
        operator_delete(local_850,CONCAT71(uStack_83f,local_840) + 1);
      }
      if (local_830[0] != local_820) {
        operator_delete(local_830[0],local_820[0] + 1);
      }
      std::__cxx11::string::string<std::allocator<char>>
                ((string *)&local_810,"info/joint_cmd_mux/active_source",(allocator *)psVar18);
      rclcpp::KeepLast::KeepLast(aKStack_a90,1);
      rclcpp::QoS::QoS((QoS *)&local_950,(QoSInitialization *)aKStack_a90,
                       (rmw_qos_profile_s *)rmw_qos_profile_default);
      rclcpp::QoS::reliable();
      rclcpp::QoS::transient_local();
      rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)&local_410);
      uStack_320 = 0;
      local_328 = 0;
      uStack_310 = 0;
      local_318 = 0;
      uStack_300 = 0;
      local_308 = 0;
      rclcpp::Node::
      create_publisher<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>>>
                ((string *)this,(QoS *)&local_810,(PublisherOptionsWithAllocator *)&local_950);
      p_Var13 = p_Stack_b28;
      uVar17 = local_b30;
      local_b30 = 0;
      p_Stack_b28 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
      p_Var14 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0xd70);
      *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0xd70) = p_Var13;
      *(undefined8 *)(this + 0xd68) = uVar17;
      if ((p_Var14 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
         (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var14),
         p_Stack_b28 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b28);
      }
      rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
                ((PublisherOptionsWithAllocator<std::allocator<void>> *)&local_410);
      if (local_810 != local_800) {
        operator_delete(local_810,local_800[0] + 1);
      }
      if (*(long *)(this + 0x418) != 0) {
        rclcpp::KeepLast::KeepLast(aKStack_a80,1);
        rclcpp::QoS::QoS((QoS *)&local_950,(QoSInitialization *)aKStack_a80,
                         (rmw_qos_profile_s *)rmw_qos_profile_default);
        rclcpp::QoS::reliable();
        rclcpp::QoS::transient_local();
        rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)&local_410);
        uStack_320 = 0;
        local_328 = 0;
        uStack_310 = 0;
        local_318 = 0;
        uStack_300 = 0;
        local_308 = 0;
        rclcpp::Node::
        create_publisher<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>>>
                  ((string *)this,(QoS *)(this + 0x410),(PublisherOptionsWithAllocator *)&local_950)
        ;
        p_Var13 = p_Stack_b18;
        uVar17 = local_b20;
        local_b20 = 0;
        p_Stack_b18 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
        p_Var14 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0xd80);
        *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0xd80) = p_Var13;
        *(undefined8 *)(this + 0xd78) = uVar17;
        if ((p_Var14 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
           (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var14),
           p_Stack_b18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
          std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b18);
        }
        rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
                  ((PublisherOptionsWithAllocator<std::allocator<void>> *)&local_410);
      }
      rclcpp::KeepLast::KeepLast(aKStack_a70,1);
      rclcpp::QoS::QoS((QoS *)&local_950,(QoSInitialization *)aKStack_a70,
                       (rmw_qos_profile_s *)rmw_qos_profile_default);
      rclcpp::QoS::reliable();
      rclcpp::QoS::transient_local();
      rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)&local_410);
      uStack_320 = 0;
      local_328 = 0;
      uStack_310 = 0;
      local_318 = 0;
      uStack_300 = 0;
      local_308 = 0;
      rclcpp::Node::
      create_publisher<sensor_msgs::msg::JointState_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<sensor_msgs::msg::JointState_<std::allocator<void>>,std::allocator<void>>>
                ((string *)this,(QoS *)(this + 0x430),(PublisherOptionsWithAllocator *)&local_950);
      p_Var13 = p_Stack_b08;
      uVar17 = local_b10;
      local_b10 = 0;
      p_Stack_b08 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
      p_Var14 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0xd90);
      *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0xd90) = p_Var13;
      *(undefined8 *)(this + 0xd88) = uVar17;
      if ((p_Var14 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
         (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var14),
         p_Stack_b08 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b08);
      }
      rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
                ((PublisherOptionsWithAllocator<std::allocator<void>> *)&local_410);
      rclcpp::KeepLast::KeepLast(aKStack_a60,1);
      rclcpp::QoS::QoS((QoS *)&local_950,(QoSInitialization *)aKStack_a60,
                       (rmw_qos_profile_s *)rmw_qos_profile_default);
      rclcpp::QoS::reliable();
      rclcpp::QoS::transient_local();
      rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)&local_410);
      uStack_320 = 0;
      local_328 = 0;
      uStack_310 = 0;
      local_318 = 0;
      uStack_300 = 0;
      local_308 = 0;
      rclcpp::Node::
      create_publisher<sensor_msgs::msg::JointState_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<sensor_msgs::msg::JointState_<std::allocator<void>>,std::allocator<void>>>
                ((string *)this,(QoS *)(this + 0x450),(PublisherOptionsWithAllocator *)&local_950);
      p_Var13 = p_Stack_af8;
      uVar17 = local_b00;
      local_b00 = 0;
      p_Stack_af8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
      p_Var14 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0xda0);
      *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0xda0) = p_Var13;
      *(undefined8 *)(this + 0xd98) = uVar17;
      if ((p_Var14 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
         (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var14),
         p_Stack_af8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_af8);
      }
      rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
                ((PublisherOptionsWithAllocator<std::allocator<void>> *)&local_410);
      local_950 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)joint_feedback_callback;
      p_Stack_948 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
      local_940 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)this;
      rclcpp::SubscriptionOptionsBase::SubscriptionOptionsBase
                ((SubscriptionOptionsBase *)&local_410);
      uStack_298 = 0;
      local_2a0 = 0;
      uStack_288 = 0;
      local_290 = 0;
      uStack_278 = 0;
      local_280 = 0;
      p_Var13 = operator_new(0x18);
      *(undefined ***)p_Var13 = &PTR___Sp_counted_ptr_inplace_0020eac0;
      local_9f0 = (string *)0x0;
      *(undefined8 *)(p_Var13 + 8) = 0x100000001;
      p_Var14 = operator_new(0x90);
      *(undefined8 *)(p_Var14 + 8) = 0x100000001;
      *(undefined ***)p_Var14 = &PTR___Sp_counted_ptr_inplace_0020eb68;
      *(undefined ***)(p_Var14 + 0x10) = &PTR__MessageMemoryStrategy_0020e4b0;
      *(undefined8 *)(p_Var14 + 0x18) = 0;
      *(undefined8 *)(p_Var14 + 0x20) = 0;
      *(undefined8 *)(p_Var14 + 0x38) = 0;
      *(undefined8 *)(p_Var14 + 0x30) = 0;
      *(undefined8 *)(p_Var14 + 0x50) = 0;
      *(undefined8 *)(p_Var14 + 0x48) = 0;
      *(undefined8 *)(p_Var14 + 0x60) = 0;
      puVar15 = operator_new(0x18);
      p_Var16 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var14 + 0x20);
      puVar15[1] = 0x100000001;
      *puVar15 = &PTR___Sp_counted_ptr_inplace_0020f5e8;
      *(undefined8 **)(p_Var14 + 0x18) = puVar15 + 2;
      *(undefined8 **)(p_Var14 + 0x20) = puVar15;
      if (p_Var16 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var16);
      }
      puVar15 = operator_new(0x18);
      p_Var16 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var14 + 0x38);
      puVar15[1] = 0x100000001;
      *puVar15 = &PTR___Sp_counted_ptr_inplace_0020f540;
      *(undefined8 **)(p_Var14 + 0x30) = puVar15 + 2;
      *(undefined8 **)(p_Var14 + 0x38) = puVar15;
      if (p_Var16 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var16);
      }
      puVar15 = operator_new(0x18);
      p_Var16 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var14 + 0x50);
      puVar15[1] = 0x100000001;
      *puVar15 = &PTR___Sp_counted_ptr_inplace_0020f578;
      *(undefined8 **)(p_Var14 + 0x48) = puVar15 + 2;
      *(undefined8 **)(p_Var14 + 0x50) = puVar15;
      if (p_Var16 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var16);
      }
      rcutils_get_default_allocator(&local_bd0);
      *(undefined8 *)(p_Var14 + 0x88) = local_bb0;
      *(undefined8 *)(p_Var14 + 0x70) = uStack_bc8;
      *(undefined8 *)(p_Var14 + 0x68) = local_bd0;
      *(undefined8 *)(p_Var14 + 0x80) = uStack_bb8;
      *(undefined8 *)(p_Var14 + 0x78) = uStack_bc0;
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var13);
      paVar25 = (allocator *)aQStack_9a8;
      local_9f0 = (string *)(p_Var14 + 0x10);
      p_Stack_9e8 = p_Var14;
      rclcpp::Node::
      create_subscription<marvin_msgs::msg::Jointfeedback_<std::allocator<void>>,std::_Bind<void(JointCmdMuxNode::*(JointCmdMuxNode*,std::_Placeholder<1>))(std::shared_ptr<marvin_msgs::msg::Jointfeedback_<std::allocator<void>>>)>,std::allocator<void>,rclcpp::Subscription<marvin_msgs::msg::Jointfeedback_<std::allocator<void>>,std::allocator<void>,marvin_msgs::msg::Jointfeedback_<std::allocator<void>>,marvin_msgs::msg::Jointfeedback_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<marvin_msgs::msg::Jointfeedback_<std::allocator<void>>,std::allocator<void>>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<marvin_msgs::msg::Jointfeedback_<std::allocator<void>>,std::allocator<void>>>
                (&local_af0,this,(string *)(this + 0x470),aQStack_9a8,(KeepLast *)&local_950,
                 (NodeOptions *)&local_410,(ParameterDescriptor_ *)&local_9f0);
      p_Var13 = p_Stack_ae8;
      uVar17 = local_af0;
      local_af0 = 0;
      p_Stack_ae8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
      p_Var14 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0xe10);
      *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0xe10) = p_Var13;
      *(undefined8 *)(this + 0xe08) = uVar17;
      if ((p_Var14 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
         (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var14),
         p_Stack_ae8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_ae8);
      }
      if (p_Stack_9e8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_9e8);
      }
      rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void>>::
      ~SubscriptionOptionsWithAllocator
                ((SubscriptionOptionsWithAllocator<std::allocator<void>> *)&local_410);
      p_Var13 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
      lVar37 = *(long *)(this + 0x398);
      if (lVar37 != *(long *)(this + 0x3a0)) {
        do {
          while( true ) {
            pJVar4 = (JointCmdMuxNode *)(lVar37 + (long)p_Var13 * 0x20);
            std::__cxx11::string::string<std::allocator<char>>
                      ((string *)&local_810,"joint_cmd_A",paVar25);
            make_topic(pJVar4,(string *)&local_810,(string *)paVar25);
            local_9f0 = (string *)this;
            p_Stack_9e8 = p_Var13;
            rclcpp::SubscriptionOptionsBase::SubscriptionOptionsBase
                      ((SubscriptionOptionsBase *)&local_410);
            uStack_298 = 0;
            local_2a0 = 0;
            uStack_288 = 0;
            local_290 = 0;
            uStack_278 = 0;
            local_280 = 0;
            p_Var14 = operator_new(0x18);
            *(undefined ***)p_Var14 = &PTR___Sp_counted_ptr_inplace_0020eac0;
            local_950 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
            *(undefined8 *)(p_Var14 + 8) = 0x100000001;
            p_Var16 = operator_new(0x90);
            *(undefined8 *)(p_Var16 + 8) = 0x100000001;
            *(undefined ***)p_Var16 = &PTR___Sp_counted_ptr_inplace_0020eba0;
            *(undefined ***)(p_Var16 + 0x10) = &PTR__MessageMemoryStrategy_0020e2b8;
            *(undefined8 *)(p_Var16 + 0x18) = 0;
            *(undefined8 *)(p_Var16 + 0x20) = 0;
            *(undefined8 *)(p_Var16 + 0x38) = 0;
            *(undefined8 *)(p_Var16 + 0x30) = 0;
            *(undefined8 *)(p_Var16 + 0x50) = 0;
            *(undefined8 *)(p_Var16 + 0x48) = 0;
            *(undefined8 *)(p_Var16 + 0x60) = 0;
            puVar15 = operator_new(0x18);
            p_Var19 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var16 + 0x20);
            puVar15[1] = 0x100000001;
            *puVar15 = &PTR___Sp_counted_ptr_inplace_0020f620;
            *(undefined8 **)(p_Var16 + 0x18) = puVar15 + 2;
            *(undefined8 **)(p_Var16 + 0x20) = puVar15;
            if (p_Var19 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
              std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var19);
            }
            puVar15 = operator_new(0x18);
            p_Var19 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var16 + 0x38);
            puVar15[1] = 0x100000001;
            *puVar15 = &PTR___Sp_counted_ptr_inplace_0020f540;
            *(undefined8 **)(p_Var16 + 0x30) = puVar15 + 2;
            *(undefined8 **)(p_Var16 + 0x38) = puVar15;
            if (p_Var19 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
              std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var19);
            }
            puVar15 = operator_new(0x18);
            p_Var19 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var16 + 0x50);
            puVar15[1] = 0x100000001;
            *puVar15 = &PTR___Sp_counted_ptr_inplace_0020f578;
            *(undefined8 **)(p_Var16 + 0x48) = puVar15 + 2;
            *(undefined8 **)(p_Var16 + 0x50) = puVar15;
            if (p_Var19 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
              std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var19);
            }
            rcutils_get_default_allocator(&local_bd0);
            *(undefined8 *)(p_Var16 + 0x88) = local_bb0;
            *(undefined8 *)(p_Var16 + 0x70) = uStack_bc8;
            *(undefined8 *)(p_Var16 + 0x68) = local_bd0;
            *(undefined8 *)(p_Var16 + 0x80) = uStack_bb8;
            *(undefined8 *)(p_Var16 + 0x78) = uStack_bc0;
            std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var14);
            local_950 = p_Var16 + 0x10;
            p_Stack_948 = p_Var16;
            rclcpp::Node::
            create_subscription<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,JointCmdMuxNode::JointCmdMuxNode()::_lambda(std::shared_ptr<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>>)_3_,std::allocator<void>,rclcpp::Subscription<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>,marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>>>
                      ((allocator *)&local_a10,this,(string *)local_830,aQStack_9a8,
                       (ParameterDescriptor_ *)&local_9f0,(NodeOptions *)&local_410,
                       (KeepLast *)&local_950);
            paVar25 = paStack_a08;
            puVar15 = *(undefined8 **)(this + 0xdb0);
            if (puVar15 == *(undefined8 **)(this + 0xdb8)) {
              paVar25 = (allocator *)&local_a10;
              std::
              vector<std::shared_ptr<rclcpp::Subscription<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>,marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>>>>,std::allocator<std::shared_ptr<rclcpp::Subscription<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>,marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>>>>>>
              ::
              _M_realloc_insert<std::shared_ptr<rclcpp::Subscription<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>,marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>>>>>
                        ((vector<std::shared_ptr<rclcpp::Subscription<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>,marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>>>>,std::allocator<std::shared_ptr<rclcpp::Subscription<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>,marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>>>>>>
                          *)(this + 0xda8));
            }
            else {
              *puVar15 = local_a10;
              puVar15[1] = 0;
              paStack_a08 = (allocator *)0x0;
              puVar15[1] = paVar25;
              *(undefined8 **)(this + 0xdb0) = puVar15 + 2;
              local_a10 = (JointCmdMuxNode *)0x0;
            }
            if (paStack_a08 != (allocator *)0x0) {
              std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release
                        ((_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)paStack_a08);
            }
            if (p_Stack_948 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
              std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_948);
            }
            rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void>>::
            ~SubscriptionOptionsWithAllocator
                      ((SubscriptionOptionsWithAllocator<std::allocator<void>> *)&local_410);
            if (local_830[0] != local_820) {
              operator_delete(local_830[0],local_820[0] + 1);
            }
            if (local_810 != local_800) {
              operator_delete(local_810,local_800[0] + 1);
            }
            std::__cxx11::string::string<std::allocator<char>>
                      ((string *)&local_810,"joint_cmd_B",paVar25);
            make_topic(pJVar4,(string *)&local_810,(string *)paVar25);
            local_9f0 = (string *)this;
            p_Stack_9e8 = p_Var13;
            rclcpp::SubscriptionOptionsBase::SubscriptionOptionsBase
                      ((SubscriptionOptionsBase *)&local_410);
            uStack_298 = 0;
            local_2a0 = 0;
            uStack_288 = 0;
            local_290 = 0;
            uStack_278 = 0;
            local_280 = 0;
            p_Var14 = operator_new(0x18);
            *(undefined ***)p_Var14 = &PTR___Sp_counted_ptr_inplace_0020eac0;
            local_950 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
            *(undefined8 *)(p_Var14 + 8) = 0x100000001;
            p_Var16 = operator_new(0x90);
            *(undefined8 *)(p_Var16 + 8) = 0x100000001;
            *(undefined ***)p_Var16 = &PTR___Sp_counted_ptr_inplace_0020eba0;
            *(undefined ***)(p_Var16 + 0x10) = &PTR__MessageMemoryStrategy_0020e2b8;
            *(undefined8 *)(p_Var16 + 0x18) = 0;
            *(undefined8 *)(p_Var16 + 0x20) = 0;
            *(undefined8 *)(p_Var16 + 0x38) = 0;
            *(undefined8 *)(p_Var16 + 0x30) = 0;
            *(undefined8 *)(p_Var16 + 0x50) = 0;
            *(undefined8 *)(p_Var16 + 0x48) = 0;
            *(undefined8 *)(p_Var16 + 0x60) = 0;
            puVar15 = operator_new(0x18);
            p_Var19 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var16 + 0x20);
            puVar15[1] = 0x100000001;
            *puVar15 = &PTR___Sp_counted_ptr_inplace_0020f620;
            *(undefined8 **)(p_Var16 + 0x18) = puVar15 + 2;
            *(undefined8 **)(p_Var16 + 0x20) = puVar15;
            if (p_Var19 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
              std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var19);
            }
            puVar15 = operator_new(0x18);
            p_Var19 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var16 + 0x38);
            puVar15[1] = 0x100000001;
            *puVar15 = &PTR___Sp_counted_ptr_inplace_0020f540;
            *(undefined8 **)(p_Var16 + 0x30) = puVar15 + 2;
            *(undefined8 **)(p_Var16 + 0x38) = puVar15;
            if (p_Var19 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
              std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var19);
            }
            puVar15 = operator_new(0x18);
            p_Var19 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var16 + 0x50);
            puVar15[1] = 0x100000001;
            *puVar15 = &PTR___Sp_counted_ptr_inplace_0020f578;
            *(undefined8 **)(p_Var16 + 0x48) = puVar15 + 2;
            *(undefined8 **)(p_Var16 + 0x50) = puVar15;
            if (p_Var19 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
              std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var19);
            }
            rcutils_get_default_allocator(&local_bd0);
            *(undefined8 *)(p_Var16 + 0x88) = local_bb0;
            *(undefined8 *)(p_Var16 + 0x70) = uStack_bc8;
            *(undefined8 *)(p_Var16 + 0x68) = local_bd0;
            *(undefined8 *)(p_Var16 + 0x80) = uStack_bb8;
            *(undefined8 *)(p_Var16 + 0x78) = uStack_bc0;
            std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var14);
            local_950 = p_Var16 + 0x10;
            p_Stack_948 = p_Var16;
            rclcpp::Node::
            create_subscription<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,JointCmdMuxNode::JointCmdMuxNode()::_lambda(std::shared_ptr<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>>)_4_,std::allocator<void>,rclcpp::Subscription<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>,marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>>>
                      ((allocator *)&local_a10,this,(string *)local_830,aQStack_9a8,
                       (ParameterDescriptor_ *)&local_9f0,(NodeOptions *)&local_410,
                       (KeepLast *)&local_950);
            paVar25 = paStack_a08;
            puVar15 = *(undefined8 **)(this + 0xdc8);
            if (puVar15 == *(undefined8 **)(this + 0xdd0)) {
              paVar25 = (allocator *)&local_a10;
              std::
              vector<std::shared_ptr<rclcpp::Subscription<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>,marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>>>>,std::allocator<std::shared_ptr<rclcpp::Subscription<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>,marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>>>>>>
              ::
              _M_realloc_insert<std::shared_ptr<rclcpp::Subscription<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>,marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>>>>>
                        ((vector<std::shared_ptr<rclcpp::Subscription<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>,marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>>>>,std::allocator<std::shared_ptr<rclcpp::Subscription<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>,marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<marvin_msgs::msg::JointcmdArm_<std::allocator<void>>,std::allocator<void>>>>>>
                          *)(this + 0xdc0));
            }
            else {
              *puVar15 = local_a10;
              puVar15[1] = 0;
              paStack_a08 = (allocator *)0x0;
              puVar15[1] = paVar25;
              *(undefined8 **)(this + 0xdc8) = puVar15 + 2;
              local_a10 = (JointCmdMuxNode *)0x0;
            }
            if (paStack_a08 != (allocator *)0x0) {
              std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release
                        ((_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)paStack_a08);
            }
            if (p_Stack_948 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
              std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_948);
            }
            rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void>>::
            ~SubscriptionOptionsWithAllocator
                      ((SubscriptionOptionsWithAllocator<std::allocator<void>> *)&local_410);
            if (local_830[0] != local_820) {
              operator_delete(local_830[0],local_820[0] + 1);
            }
            if (local_810 != local_800) {
              operator_delete(local_810,local_800[0] + 1);
            }
            std::__cxx11::string::string<std::allocator<char>>
                      ((string *)&local_810,"joint_cmd_body",paVar25);
            make_topic(pJVar4,(string *)&local_810,(string *)paVar25);
            local_9f0 = (string *)this;
            p_Stack_9e8 = p_Var13;
            rclcpp::SubscriptionOptionsBase::SubscriptionOptionsBase
                      ((SubscriptionOptionsBase *)&local_410);
            uStack_298 = 0;
            local_2a0 = 0;
            uStack_288 = 0;
            local_290 = 0;
            uStack_278 = 0;
            local_280 = 0;
            p_Var14 = operator_new(0x18);
            *(undefined ***)p_Var14 = &PTR___Sp_counted_ptr_inplace_0020eac0;
            local_950 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
            *(undefined8 *)(p_Var14 + 8) = 0x100000001;
            p_Var16 = operator_new(0x90);
            *(undefined8 *)(p_Var16 + 8) = 0x100000001;
            *(undefined ***)p_Var16 = &PTR___Sp_counted_ptr_inplace_0020ebd8;
            *(undefined ***)(p_Var16 + 0x10) = &PTR__MessageMemoryStrategy_0020e360;
            *(undefined8 *)(p_Var16 + 0x18) = 0;
            *(undefined8 *)(p_Var16 + 0x20) = 0;
            *(undefined8 *)(p_Var16 + 0x38) = 0;
            *(undefined8 *)(p_Var16 + 0x30) = 0;
            *(undefined8 *)(p_Var16 + 0x50) = 0;
            *(undefined8 *)(p_Var16 + 0x48) = 0;
            *(undefined8 *)(p_Var16 + 0x60) = 0;
            puVar15 = operator_new(0x18);
            p_Var19 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var16 + 0x20);
            puVar15[1] = 0x100000001;
            *puVar15 = &PTR___Sp_counted_ptr_inplace_0020f658;
            *(undefined8 **)(p_Var16 + 0x18) = puVar15 + 2;
            *(undefined8 **)(p_Var16 + 0x20) = puVar15;
            if (p_Var19 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
              std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var19);
            }
            puVar15 = operator_new(0x18);
            p_Var19 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var16 + 0x38);
            puVar15[1] = 0x100000001;
            *puVar15 = &PTR___Sp_counted_ptr_inplace_0020f540;
            *(undefined8 **)(p_Var16 + 0x30) = puVar15 + 2;
            *(undefined8 **)(p_Var16 + 0x38) = puVar15;
            if (p_Var19 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
              std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var19);
            }
            puVar15 = operator_new(0x18);
            p_Var19 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var16 + 0x50);
            puVar15[1] = 0x100000001;
            *puVar15 = &PTR___Sp_counted_ptr_inplace_0020f578;
            *(undefined8 **)(p_Var16 + 0x48) = puVar15 + 2;
            *(undefined8 **)(p_Var16 + 0x50) = puVar15;
            if (p_Var19 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
              std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var19);
            }
            rcutils_get_default_allocator(&local_bd0);
            *(undefined8 *)(p_Var16 + 0x88) = local_bb0;
            *(undefined8 *)(p_Var16 + 0x70) = uStack_bc8;
            *(undefined8 *)(p_Var16 + 0x68) = local_bd0;
            *(undefined8 *)(p_Var16 + 0x80) = uStack_bb8;
            *(undefined8 *)(p_Var16 + 0x78) = uStack_bc0;
            std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var14);
            local_950 = p_Var16 + 0x10;
            p_Stack_948 = p_Var16;
            rclcpp::Node::
            create_subscription<marvin_msgs::msg::JointcmdBody_<std::allocator<void>>,JointCmdMuxNode::JointCmdMuxNode()::_lambda(std::shared_ptr<marvin_msgs::msg::JointcmdBody_<std::allocator<void>>>)_5_,std::allocator<void>,rclcpp::Subscription<marvin_msgs::msg::JointcmdBody_<std::allocator<void>>,std::allocator<void>,marvin_msgs::msg::JointcmdBody_<std::allocator<void>>,marvin_msgs::msg::JointcmdBody_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<marvin_msgs::msg::JointcmdBody_<std::allocator<void>>,std::allocator<void>>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<marvin_msgs::msg::JointcmdBody_<std::allocator<void>>,std::allocator<void>>>
                      ((allocator *)&local_a10,this,(string *)local_830,aQStack_9a8,
                       (ParameterDescriptor_ *)&local_9f0,(NodeOptions *)&local_410,
                       (KeepLast *)&local_950);
            paVar25 = paStack_a08;
            puVar15 = *(undefined8 **)(this + 0xde0);
            if (puVar15 == *(undefined8 **)(this + 0xde8)) {
              paVar25 = (allocator *)&local_a10;
              std::
              vector<std::shared_ptr<rclcpp::Subscription<marvin_msgs::msg::JointcmdBody_<std::allocator<void>>,std::allocator<void>,marvin_msgs::msg::JointcmdBody_<std::allocator<void>>,marvin_msgs::msg::JointcmdBody_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<marvin_msgs::msg::JointcmdBody_<std::allocator<void>>,std::allocator<void>>>>,std::allocator<std::shared_ptr<rclcpp::Subscription<marvin_msgs::msg::JointcmdBody_<std::allocator<void>>,std::allocator<void>,marvin_msgs::msg::JointcmdBody_<std::allocator<void>>,marvin_msgs::msg::JointcmdBody_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<marvin_msgs::msg::JointcmdBody_<std::allocator<void>>,std::allocator<void>>>>>>
              ::
              _M_realloc_insert<std::shared_ptr<rclcpp::Subscription<marvin_msgs::msg::JointcmdBody_<std::allocator<void>>,std::allocator<void>,marvin_msgs::msg::JointcmdBody_<std::allocator<void>>,marvin_msgs::msg::JointcmdBody_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<marvin_msgs::msg::JointcmdBody_<std::allocator<void>>,std::allocator<void>>>>>
                        ((vector<std::shared_ptr<rclcpp::Subscription<marvin_msgs::msg::JointcmdBody_<std::allocator<void>>,std::allocator<void>,marvin_msgs::msg::JointcmdBody_<std::allocator<void>>,marvin_msgs::msg::JointcmdBody_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<marvin_msgs::msg::JointcmdBody_<std::allocator<void>>,std::allocator<void>>>>,std::allocator<std::shared_ptr<rclcpp::Subscription<marvin_msgs::msg::JointcmdBody_<std::allocator<void>>,std::allocator<void>,marvin_msgs::msg::JointcmdBody_<std::allocator<void>>,marvin_msgs::msg::JointcmdBody_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<marvin_msgs::msg::JointcmdBody_<std::allocator<void>>,std::allocator<void>>>>>>
                          *)(this + 0xdd8));
            }
            else {
              *puVar15 = local_a10;
              puVar15[1] = 0;
              paStack_a08 = (allocator *)0x0;
              puVar15[1] = paVar25;
              *(undefined8 **)(this + 0xde0) = puVar15 + 2;
              local_a10 = (JointCmdMuxNode *)0x0;
            }
            if (paStack_a08 != (allocator *)0x0) {
              std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release
                        ((_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)paStack_a08);
            }
            if (p_Stack_948 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
              std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_948);
            }
            rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void>>::
            ~SubscriptionOptionsWithAllocator
                      ((SubscriptionOptionsWithAllocator<std::allocator<void>> *)&local_410);
            if (local_830[0] != local_820) {
              operator_delete(local_830[0],local_820[0] + 1);
            }
            if (local_810 != local_800) {
              operator_delete(local_810,local_800[0] + 1);
            }
            std::__cxx11::string::string<std::allocator<char>>
                      ((string *)&local_810,"joint_cmd_head",paVar25);
            make_topic(pJVar4,(string *)&local_810,(string *)paVar25);
            local_9f0 = (string *)this;
            p_Stack_9e8 = p_Var13;
            rclcpp::SubscriptionOptionsBase::SubscriptionOptionsBase
                      ((SubscriptionOptionsBase *)&local_410);
            uStack_298 = 0;
            local_2a0 = 0;
            uStack_288 = 0;
            local_290 = 0;
            uStack_278 = 0;
            local_280 = 0;
            p_Var14 = operator_new(0x18);
            *(undefined ***)p_Var14 = &PTR___Sp_counted_ptr_inplace_0020eac0;
            local_950 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
            *(undefined8 *)(p_Var14 + 8) = 0x100000001;
            p_Var16 = operator_new(0x90);
            *(undefined8 *)(p_Var16 + 8) = 0x100000001;
            *(undefined ***)p_Var16 = &PTR___Sp_counted_ptr_inplace_0020ec10;
            *(undefined ***)(p_Var16 + 0x10) = &PTR__MessageMemoryStrategy_0020e408;
            *(undefined8 *)(p_Var16 + 0x18) = 0;
            *(undefined8 *)(p_Var16 + 0x20) = 0;
            *(undefined8 *)(p_Var16 + 0x38) = 0;
            *(undefined8 *)(p_Var16 + 0x30) = 0;
            *(undefined8 *)(p_Var16 + 0x50) = 0;
            *(undefined8 *)(p_Var16 + 0x48) = 0;
            *(undefined8 *)(p_Var16 + 0x60) = 0;
            puVar15 = operator_new(0x18);
            p_Var19 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var16 + 0x20);
            puVar15[1] = 0x100000001;
            *puVar15 = &PTR___Sp_counted_ptr_inplace_0020f690;
            *(undefined8 **)(p_Var16 + 0x18) = puVar15 + 2;
            *(undefined8 **)(p_Var16 + 0x20) = puVar15;
            if (p_Var19 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
              std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var19);
            }
            puVar15 = operator_new(0x18);
            p_Var19 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var16 + 0x38);
            puVar15[1] = 0x100000001;
            *puVar15 = &PTR___Sp_counted_ptr_inplace_0020f540;
            *(undefined8 **)(p_Var16 + 0x30) = puVar15 + 2;
            *(undefined8 **)(p_Var16 + 0x38) = puVar15;
            if (p_Var19 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
              std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var19);
            }
            puVar15 = operator_new(0x18);
            p_Var19 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var16 + 0x50);
            puVar15[1] = 0x100000001;
            *puVar15 = &PTR___Sp_counted_ptr_inplace_0020f578;
            *(undefined8 **)(p_Var16 + 0x48) = puVar15 + 2;
            *(undefined8 **)(p_Var16 + 0x50) = puVar15;
            if (p_Var19 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
              std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var19);
            }
            rcutils_get_default_allocator(&local_bd0);
            *(undefined8 *)(p_Var16 + 0x88) = local_bb0;
            *(undefined8 *)(p_Var16 + 0x70) = uStack_bc8;
            *(undefined8 *)(p_Var16 + 0x68) = local_bd0;
            *(undefined8 *)(p_Var16 + 0x80) = uStack_bb8;
            *(undefined8 *)(p_Var16 + 0x78) = uStack_bc0;
            std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var14);
            local_950 = p_Var16 + 0x10;
            p_Stack_948 = p_Var16;
            rclcpp::Node::
            create_subscription<marvin_msgs::msg::JointcmdHead_<std::allocator<void>>,JointCmdMuxNode::JointCmdMuxNode()::_lambda(std::shared_ptr<marvin_msgs::msg::JointcmdHead_<std::allocator<void>>>)_6_,std::allocator<void>,rclcpp::Subscription<marvin_msgs::msg::JointcmdHead_<std::allocator<void>>,std::allocator<void>,marvin_msgs::msg::JointcmdHead_<std::allocator<void>>,marvin_msgs::msg::JointcmdHead_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<marvin_msgs::msg::JointcmdHead_<std::allocator<void>>,std::allocator<void>>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<marvin_msgs::msg::JointcmdHead_<std::allocator<void>>,std::allocator<void>>>
                      ((allocator *)&local_a10,this,(string *)local_830,aQStack_9a8,
                       (ParameterDescriptor_ *)&local_9f0,(NodeOptions *)&local_410,
                       (KeepLast *)&local_950);
            paVar25 = paStack_a08;
            puVar15 = *(undefined8 **)(this + 0xdf8);
            if (puVar15 == *(undefined8 **)(this + 0xe00)) {
              paVar25 = (allocator *)&local_a10;
              std::
              vector<std::shared_ptr<rclcpp::Subscription<marvin_msgs::msg::JointcmdHead_<std::allocator<void>>,std::allocator<void>,marvin_msgs::msg::JointcmdHead_<std::allocator<void>>,marvin_msgs::msg::JointcmdHead_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<marvin_msgs::msg::JointcmdHead_<std::allocator<void>>,std::allocator<void>>>>,std::allocator<std::shared_ptr<rclcpp::Subscription<marvin_msgs::msg::JointcmdHead_<std::allocator<void>>,std::allocator<void>,marvin_msgs::msg::JointcmdHead_<std::allocator<void>>,marvin_msgs::msg::JointcmdHead_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<marvin_msgs::msg::JointcmdHead_<std::allocator<void>>,std::allocator<void>>>>>>
              ::
              _M_realloc_insert<std::shared_ptr<rclcpp::Subscription<marvin_msgs::msg::JointcmdHead_<std::allocator<void>>,std::allocator<void>,marvin_msgs::msg::JointcmdHead_<std::allocator<void>>,marvin_msgs::msg::JointcmdHead_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<marvin_msgs::msg::JointcmdHead_<std::allocator<void>>,std::allocator<void>>>>>
                        ((vector<std::shared_ptr<rclcpp::Subscription<marvin_msgs::msg::JointcmdHead_<std::allocator<void>>,std::allocator<void>,marvin_msgs::msg::JointcmdHead_<std::allocator<void>>,marvin_msgs::msg::JointcmdHead_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<marvin_msgs::msg::JointcmdHead_<std::allocator<void>>,std::allocator<void>>>>,std::allocator<std::shared_ptr<rclcpp::Subscription<marvin_msgs::msg::JointcmdHead_<std::allocator<void>>,std::allocator<void>,marvin_msgs::msg::JointcmdHead_<std::allocator<void>>,marvin_msgs::msg::JointcmdHead_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<marvin_msgs::msg::JointcmdHead_<std::allocator<void>>,std::allocator<void>>>>>>
                          *)(this + 0xdf0));
            }
            else {
              *puVar15 = local_a10;
              puVar15[1] = 0;
              paStack_a08 = (allocator *)0x0;
              puVar15[1] = paVar25;
              *(undefined8 **)(this + 0xdf8) = puVar15 + 2;
              local_a10 = (JointCmdMuxNode *)0x0;
            }
            if (paStack_a08 != (allocator *)0x0) {
              std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release
                        ((_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)paStack_a08);
            }
            if (p_Stack_948 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
              std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_948);
            }
            rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void>>::
            ~SubscriptionOptionsWithAllocator
                      ((SubscriptionOptionsWithAllocator<std::allocator<void>> *)&local_410);
            if (local_830[0] != local_820) {
              operator_delete(local_830[0],local_820[0] + 1);
            }
            if (local_810 == local_800) break;
            p_Var13 = p_Var13 + 1;
            operator_delete(local_810,local_800[0] + 1);
            lVar37 = *(long *)pJVar1;
            if ((_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)
                (*(long *)(this + 0x3a0) - lVar37 >> 5) <= p_Var13) goto LAB_001b6a70;
          }
          p_Var13 = p_Var13 + 1;
          lVar37 = *(long *)pJVar1;
        } while (p_Var13 < (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)
                           (*(long *)(this + 0x3a0) - lVar37 >> 5));
      }
LAB_001b6a70:
      local_9f0 = (string *)0x0;
      p_Stack_9e8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
      local_950 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)switch_source_callback;
      p_Stack_948 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
      local_940 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)this;
      rclcpp::Node::
      create_service<marvin_msgs::srv::Int,std::_Bind<void(JointCmdMuxNode::*(JointCmdMuxNode*,std::_Placeholder<1>,std::_Placeholder<2>,std::_Placeholder<3>))(std::shared_ptr<rmw_request_id_s>,std::shared_ptr<marvin_msgs::srv::Int_Request_<std::allocator<void>>>,std::shared_ptr<marvin_msgs::srv::Int_Response_<std::allocator<void>>>)>>
                (&local_ae0,this,(string *)(this + 0x3d0),(KeepLast *)&local_950,
                 rmw_qos_profile_services_default,(ParameterDescriptor_ *)&local_9f0);
      p_Var13 = p_Stack_ad8;
      uVar17 = local_ae0;
      local_ae0 = 0;
      p_Stack_ad8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
      p_Var14 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0xe20);
      *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0xe20) = p_Var13;
      *(undefined8 *)(this + 0xe18) = uVar17;
      if ((p_Var14 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
         (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var14),
         p_Stack_ad8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_ad8);
      }
      if (p_Stack_9e8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_9e8);
      }
      if (*(long *)(this + 0x3f8) != 0) {
        local_9f0 = (string *)0x0;
        p_Stack_9e8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
        local_950 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)compat_set_input_callback;
        p_Stack_948 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
        local_940 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)this;
        rclcpp::Node::
        create_service<marvin_msgs::srv::Int,std::_Bind<void(JointCmdMuxNode::*(JointCmdMuxNode*,std::_Placeholder<1>,std::_Placeholder<2>,std::_Placeholder<3>))(std::shared_ptr<rmw_request_id_s>,std::shared_ptr<marvin_msgs::srv::Int_Request_<std::allocator<void>>>,std::shared_ptr<marvin_msgs::srv::Int_Response_<std::allocator<void>>>)>>
                  (&local_ad0,this,(string *)(this + 0x3f0),(KeepLast *)&local_950,
                   rmw_qos_profile_services_default,(ParameterDescriptor_ *)&local_9f0);
        p_Var13 = p_Stack_ac8;
        uVar17 = local_ad0;
        local_ad0 = 0;
        p_Stack_ac8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
        p_Var14 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0xe30);
        *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0xe30) = p_Var13;
        *(undefined8 *)(this + 0xe28) = uVar17;
        if ((p_Var14 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
           (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var14),
           p_Stack_ac8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
          std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_ac8);
        }
        if (p_Stack_9e8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
          std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_9e8);
        }
      }
      JVar9 = (JointCmdMuxNode)0x0;
      if (this[0x910] != (JointCmdMuxNode)0x0) {
        JVar9 = (JointCmdMuxNode)((byte)~(byte)((uint)*(undefined4 *)(this + 0x918) >> 0x18) >> 7);
      }
      this[0x913] = JVar9;
      local_9f0 = (string *)0x0;
      p_Stack_9e8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
      local_950 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)transition_timer_callback;
      p_Stack_948 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
      local_940 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)this;
      rclcpp::Node::
      create_wall_timer<long,std::ratio<1l,1000000000l>,std::_Bind<void(JointCmdMuxNode::*(JointCmdMuxNode*))()>>
                (&local_ac0,this,(long)((1.0 / *(double *)(this + 0x900)) * 1000000000.0),
                 (KeepLast *)&local_950,(ParameterDescriptor_ *)&local_9f0);
      p_Var13 = p_Stack_ab8;
      uVar17 = local_ac0;
      local_ac0 = 0;
      p_Stack_ab8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
      p_Var14 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0xe40);
      *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0xe40) = p_Var13;
      *(undefined8 *)(this + 0xe38) = uVar17;
      if ((p_Var14 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
         (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var14),
         p_Stack_ab8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_ab8);
      }
      if (p_Stack_9e8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_9e8);
      }
      local_9f0 = (string *)0x0;
      p_Stack_9e8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
      local_950 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)publish_latest_joint_cmd_q;
      p_Stack_948 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
      local_940 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)this;
      rclcpp::Node::
      create_wall_timer<long,std::ratio<1l,1000000000l>,std::_Bind<void(JointCmdMuxNode::*(JointCmdMuxNode*))()>>
                (&local_ab0,this,(long)((1.0 / *(double *)(this + 0x908)) * 1000000000.0),
                 (KeepLast *)&local_950,(ParameterDescriptor_ *)&local_9f0);
      p_Var13 = p_Stack_aa8;
      uVar17 = local_ab0;
      local_ab0 = 0;
      p_Stack_aa8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
      p_Var14 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0xe50);
      *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0xe50) = p_Var13;
      *(undefined8 *)(this + 0xe48) = uVar17;
      if ((p_Var14 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
         (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var14),
         p_Stack_aa8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_aa8);
      }
      if (p_Stack_9e8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_9e8);
      }
      local_950 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)
                  CONCAT44(local_950._4_4_,*(undefined4 *)(this + 0x918));
      rclcpp::Publisher<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>>::
      publish<std_msgs::msg::Int32_<std::allocator<void>>>
                (*(Publisher<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>> **)
                  (this + 0xd68),(Int32_ *)&local_950);
      if (*(Publisher<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>> **)
           (this + 0xd78) !=
          (Publisher<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>> *)0x0) {
        local_b98[0] = *(int *)(this + 0x918) + 1;
        rclcpp::Publisher<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>>::
        publish<std_msgs::msg::Int32_<std::allocator<void>>>
                  (*(Publisher<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>> **)
                    (this + 0xd78),(Int32_ *)local_b98);
      }
      if ((g_rcutils_logging_initialized == '\0') &&
         (iVar11 = rcutils_logging_initialize(), iVar11 != 0)) {
        fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_qp_controller/src/joint_cmd_mux_node.cpp:231] error initializing logging: "
               ,1,0x95,_stderr);
        rcutils_get_error_string((string *)&local_810);
        rcutils_get_error_string((NodeOptions *)&local_410);
        sVar21 = strlen((char *)&local_410);
        fwrite((string *)&local_810,1,sVar21,_stderr);
        fwrite(&DAT_001c0788,1,1,_stderr);
        rcutils_reset_error();
      }
      rclcpp::Node::get_logger();
      uVar17 = 0;
      if (local_950 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
        uVar17 = *(undefined8 *)local_950;
      }
      cVar10 = rcutils_logging_logger_is_enabled_for(uVar17,0x14);
      if (p_Stack_948 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_948);
      }
      if (cVar10 != '\0') {
        rclcpp::Node::get_logger();
        uVar17 = 0;
        if (local_950 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
          uVar17 = *(undefined8 *)local_950;
        }
        uVar5 = *(undefined4 *)(this + 0x918);
        active_source_name_abi_cxx11_();
        rcutils_log(&JointCmdMuxNode()::__rcutils_logging_location,0x14,uVar17,
                    "joint_cmd_mux active source %d (%s), output prefix \'%s\'",uVar5,local_410,
                    *(undefined8 *)(this + 0x3b0));
        if (local_410 != &local_400) {
          operator_delete(local_410,local_400 + 1);
        }
        if (p_Stack_948 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
          std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_948);
        }
      }
      if (local_8 - ___stack_chk_guard == 0) {
        return;
      }
                    /* WARNING: Subroutine does not return */
      __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
    }
  }
LAB_001b54d0:
  local_410 = &local_400;
  std::__cxx11::string::_M_construct<char*>
            ((NodeOptions *)&local_410,*(long *)psVar35,*(long *)psVar35 + *(long *)(psVar35 + 8));
  while (lVar37 = local_408, uVar36 = local_400, local_408 != 0) {
    if ((char)*local_410 != '/') goto LAB_001b58a8;
    std::__cxx11::string::_M_erase((ulong)&local_410,0);
  }
  goto joined_r0x001b58c4;
  while (std::__cxx11::string::_M_erase((ulong)&local_410,local_408 - 1U), lVar37 = local_408,
        uVar36 = local_400, local_408 != 0) {
LAB_001b58a8:
    lVar37 = local_408;
    uVar36 = local_400;
    if (*(char *)((long)local_410 + (local_408 - 1U)) != '/') break;
  }
joined_r0x001b58c4:
  local_800[0] = uVar36;
  local_808 = lVar37;
  local_810 = local_800;
  if (local_410 != &local_400) {
    local_810 = local_410;
  }
  local_408 = 0;
  local_400 = local_800[0] & 0xffffffffffffff00;
  local_410 = &local_400;
  std::__cxx11::string::operator=(psVar35,(string *)&local_810);
  if (local_810 != local_800) {
    operator_delete(local_810,local_800[0] + 1);
  }
  if (local_410 != &local_400) {
    operator_delete(local_410,local_400 + 1);
  }
  psVar35 = psVar35 + 0x20;
  if (psVar39 == psVar35) goto LAB_001b5584;
  goto LAB_001b54d0;
LAB_001b5584:
  psVar35 = *(string **)(this + 0x388);
  lVar37 = *(long *)(this + 0x380);
  uVar29 = *(long *)(this + 0x3a0) - *(long *)(this + 0x398);
  uVar36 = (long)psVar35 - lVar37;
  if (uVar36 < uVar29) {
    uVar36 = (long)uVar36 >> 5;
LAB_001b55d0:
    do {
      if (uVar36 < 10) {
        cVar10 = '\x01';
      }
      else if (uVar36 < 100) {
        cVar10 = '\x02';
      }
      else if (uVar36 < 1000) {
        cVar10 = '\x03';
      }
      else if (uVar36 < 10000) {
        cVar10 = '\x04';
      }
      else {
        pPVar34 = (ParameterDescriptor_ *)0x98967f;
        uVar29 = uVar36;
        cVar10 = '\x01';
        do {
          cVar22 = cVar10;
          cVar10 = cVar22 + '\x04';
          if (uVar29 < 100000) goto LAB_001b564c;
          if (uVar29 < 1000000) {
            cVar10 = cVar22 + '\x05';
            goto LAB_001b564c;
          }
          if (uVar29 < 10000000) {
            cVar10 = cVar22 + '\x06';
            goto LAB_001b564c;
          }
          bVar32 = 99999999 < uVar29;
          uVar29 = uVar29 / 10000;
        } while (bVar32);
        cVar10 = cVar22 + '\a';
      }
LAB_001b564c:
      local_810 = local_800;
      std::__cxx11::string::_M_construct((ulong)&local_810,cVar10);
      puVar8 = local_810;
      uVar33 = (int)local_808 - 1;
      uVar29 = uVar36;
      if (99 < uVar36) {
        pPVar34 = (ParameterDescriptor_ *)
                  &std::__detail::
                   __to_chars_10_impl<unsigned_long>(char*,unsigned_int,unsigned_long)::__digits;
        uVar30 = uVar36;
        do {
          uVar6 = uVar33 - 1;
          lVar37 = (uVar30 % 100) * 2;
          cVar10 = (&std::__detail::
                     __to_chars_10_impl<unsigned_long>(char*,unsigned_int,unsigned_long)::__digits)
                   [lVar37];
          *(undefined1 *)((long)local_810 + (ulong)uVar33) = (&DAT_001d3f49)[lVar37];
          uVar33 = uVar33 - 2;
          *(char *)((long)local_810 + (ulong)uVar6) = cVar10;
          bVar32 = 9999 < uVar30;
          uVar29 = uVar30 / 100;
          uVar30 = uVar30 / 100;
        } while (bVar32);
      }
      if (uVar29 < 10) {
        cVar10 = (char)uVar29 + '0';
      }
      else {
        pPVar34 = (ParameterDescriptor_ *)
                  &std::__detail::
                   __to_chars_10_impl<unsigned_long>(char*,unsigned_int,unsigned_long)::__digits;
        cVar10 = (&std::__detail::
                   __to_chars_10_impl<unsigned_long>(char*,unsigned_int,unsigned_long)::__digits)
                 [uVar29 * 2];
        *(undefined1 *)((long)local_810 + 1) = (&DAT_001d3f49)[uVar29 * 2];
      }
      *(char *)puVar8 = cVar10;
      puVar15 = (undefined8 *)
                std::__cxx11::string::_M_replace((ulong)&local_810,0,(char *)0x0,0x1c20d8);
      if ((ulong *)*puVar15 == puVar15 + 2) {
        local_400 = puVar15[2];
        lStack_3f8 = puVar15[3];
        local_410 = &local_400;
      }
      else {
        local_400 = puVar15[2];
        local_410 = (ulong *)*puVar15;
      }
      local_408 = puVar15[1];
      *(undefined1 *)(puVar15 + 2) = 0;
      *puVar15 = puVar15 + 2;
      plVar24 = *(long **)(this + 0x388);
      puVar15[1] = 0;
      if (plVar24 == *(long **)(this + 0x390)) {
        std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>::
        _M_realloc_insert<std::__cxx11::string>
                  ((vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> *)
                   (this + 0x380),plVar24,(NodeOptions *)&local_410);
        if (local_410 != &local_400) {
          operator_delete(local_410,local_400 + 1);
        }
      }
      else {
        *plVar24 = (long)(plVar24 + 2);
        if (local_410 == &local_400) {
          plVar24[2] = local_400;
          plVar24[3] = lStack_3f8;
        }
        else {
          *plVar24 = (long)local_410;
          plVar24[2] = local_400;
        }
        lVar37 = *(long *)(this + 0x388);
        plVar24[1] = local_408;
        *(long *)(this + 0x388) = lVar37 + 0x20;
      }
      if (local_810 != local_800) {
        uVar36 = uVar36 + 1;
        operator_delete(local_810,local_800[0] + 1);
        uVar29 = *(long *)(this + 0x3a0) - *(long *)pJVar1;
        if ((ulong)((long)uVar29 >> 5) <= uVar36) break;
        goto LAB_001b55d0;
      }
      uVar36 = uVar36 + 1;
      uVar29 = *(long *)(this + 0x3a0) - *(long *)pJVar1;
    } while (uVar36 < (ulong)((long)uVar29 >> 5));
    psVar35 = *(string **)(this + 0x388);
    lVar37 = *(long *)(this + 0x380);
    uVar36 = (long)psVar35 - lVar37;
  }
  goto LAB_001b57e0;
}

