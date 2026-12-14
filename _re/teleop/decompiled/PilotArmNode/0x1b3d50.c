// Pilot_arm_node::Pilot_arm_node

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* WARNING: Restarted to delay deadcode elimination for space: stack */
/* Pilot_arm_node::Pilot_arm_node() */

void __thiscall Pilot_arm_node::Pilot_arm_node(Pilot_arm_node *this)

{
  vector<bool,std::allocator<bool>> *this_00;
  ulong uVar1;
  char *pcVar2;
  long lVar3;
  Pilot_arm_node PVar4;
  char cVar5;
  undefined4 uVar6;
  uint uVar7;
  uint uVar8;
  int iVar9;
  long *plVar10;
  vector *pvVar11;
  vector<bool,std::allocator<bool>> *pvVar12;
  long *plVar13;
  void *pvVar14;
  undefined8 *puVar15;
  Buffer *pBVar16;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Var17;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Var18;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Var19;
  MessageMemoryStrategy<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>> *pMVar20;
  QoS *pQVar21;
  string *psVar22;
  undefined8 uVar23;
  invalid_argument *this_01;
  undefined **__src;
  ulong uVar24;
  vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> *pvVar25;
  string *psVar26;
  NodeOptions *pNVar27;
  allocator *paVar28;
  ulong uVar29;
  allocator *paVar30;
  undefined1 *puVar31;
  SensorDataQoS *pSVar32;
  SensorDataQoS *this_02;
  bool bVar33;
  void *pvVar34;
  size_t sVar35;
  PublisherOptionsWithAllocator *pPVar36;
  NodeOptions *pNVar37;
  allocator *__n;
  ulong uVar38;
  long lVar39;
  undefined **ppuVar40;
  double dVar41;
  undefined1 auVar42 [16];
  string *local_1048;
  undefined8 local_f20;
  undefined8 uStack_f18;
  undefined8 uStack_f10;
  undefined8 uStack_f08;
  undefined8 local_f00;
  undefined4 local_ef0 [2];
  uint local_ee8 [2];
  undefined8 local_ee0;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_ed8;
  undefined8 local_ed0;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_ec8;
  undefined8 local_ec0;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_eb8;
  undefined8 local_eb0;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_ea8;
  undefined8 local_ea0;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_e98;
  undefined8 local_e90;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_e88;
  undefined8 local_e80;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_e78;
  undefined8 local_e70;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_e68;
  undefined8 local_e60;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_e58;
  undefined8 local_e50;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_e48;
  undefined8 local_e40;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_e38;
  undefined8 local_e30;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_e28;
  undefined8 local_e20;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_e18;
  undefined8 local_e10;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_e08;
  undefined8 local_e00;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_df8;
  undefined8 local_df0;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_de8;
  undefined8 local_de0;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_dd8;
  undefined8 local_dd0;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_dc8;
  undefined8 local_dc0;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_db8;
  undefined8 local_db0;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_da8;
  undefined8 local_da0;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_d98;
  undefined8 local_d90;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_d88;
  undefined8 local_d80;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_d78;
  KeepLast aKStack_d68 [16];
  KeepLast aKStack_d58 [16];
  vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> avStack_d48 [24];
  undefined8 local_d30;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_d28 [3];
  Pilot_arm_node *local_d10;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_d08 [4];
  undefined8 local_ce8;
  undefined8 uStack_ce0;
  undefined8 uStack_cd8;
  undefined8 uStack_cd0;
  undefined8 local_cc8;
  SensorDataQoS aSStack_cc0 [88];
  QoS aQStack_c68 [88];
  undefined8 local_c10;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_c08;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_bb0;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_ba8;
  Pilot_arm_node *local_ba0;
  undefined8 uStack_b98;
  undefined8 local_b90;
  undefined8 uStack_b88;
  undefined8 uStack_b80;
  undefined8 uStack_b78;
  undefined8 local_b70;
  undefined8 uStack_b68;
  undefined8 local_b60;
  undefined1 local_b50 [8];
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_b48;
  Pilot_arm_node *local_b40;
  undefined8 uStack_b38;
  undefined8 local_b30;
  long *local_af0 [2];
  long local_ae0 [2];
  long *local_ad0;
  long local_ac0 [2];
  long *local_ab0;
  long local_aa0 [2];
  long *local_a90;
  long local_a80 [2];
  long *local_a70;
  long local_a60 [2];
  long *local_a50;
  long local_a40 [2];
  long *local_a30;
  long local_a20 [2];
  long *local_a10;
  long local_a00 [2];
  long *local_9f0;
  long local_9e0 [2];
  long *local_9d0;
  long local_9c0 [2];
  long *local_9b0;
  long local_9a0 [2];
  long *local_990;
  long local_980 [2];
  long *local_970;
  long local_960 [2];
  long *local_950;
  long local_940 [2];
  long *local_930;
  long local_920 [2];
  long *local_910;
  long local_900 [2];
  long *local_8f0;
  long local_8e0 [2];
  long *local_8d0;
  long local_8c0 [2];
  long *local_8b0;
  long local_8a0 [2];
  long *local_890;
  long local_880 [2];
  long *local_870;
  long local_860 [2];
  long *local_850;
  long local_840 [2];
  long *local_830;
  undefined8 uStack_828;
  long local_820 [2];
  long *local_810;
  undefined8 local_808;
  long local_800;
  undefined8 uStack_7f8;
  long *local_410 [2];
  long local_400 [2];
  string asStack_3f0 [32];
  string asStack_3d0 [32];
  string asStack_3b0 [32];
  string asStack_390 [32];
  string asStack_370 [32];
  string asStack_350 [16];
  undefined8 local_340 [2];
  NodeOptions aNStack_330 [8];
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
            ((string *)&local_810,"pilot_arm_node",(allocator *)&__stack_chk_guard);
  rcutils_get_default_allocator(&local_ce8);
  local_f00 = local_cc8;
  uStack_f18 = uStack_ce0;
  local_f20 = local_ce8;
  uStack_f08 = uStack_cd0;
  uStack_f10 = uStack_cd8;
  rclcpp::NodeOptions::NodeOptions((NodeOptions *)local_410);
  rclcpp::Node::Node((Node *)this,(string *)&local_810,(NodeOptions *)local_410);
  rclcpp::NodeOptions::~NodeOptions((NodeOptions *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  *(undefined ***)this = &PTR__Pilot_arm_node_00214fd0;
  *(undefined8 *)(this + 0x3a0) = 0;
  *(undefined8 *)(this + 0x3b0) = 0;
  *(undefined8 *)(this + 0x388) = 0;
  *(undefined8 *)(this + 0x380) = 0;
  *(undefined8 *)(this + 0x398) = 0;
  *(undefined8 *)(this + 0x390) = 0;
  *(undefined8 *)(this + 0x3a8) = 0x4034000000000000;
  *(undefined8 *)(this + 0x480) = 0;
  *(undefined8 *)(this + 0x478) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x490) = 0;
  *(undefined8 *)(this + 0x488) = 0;
  *(undefined8 *)(this + 0x4a0) = 0;
  *(undefined8 *)(this + 0x498) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x4b0) = 0;
  *(undefined8 *)(this + 0x4a8) = 0;
  psVar22 = (string *)(this + 0x888);
  *(undefined8 *)(this + 0x4c0) = 0;
  *(undefined8 *)(this + 0x4b8) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x4d0) = 0;
  *(undefined8 *)(this + 0x4c8) = 0;
  *(undefined8 *)(this + 0x4e0) = 0;
  *(undefined8 *)(this + 0x4d8) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x4f0) = 0;
  *(undefined8 *)(this + 0x4e8) = 0;
  *(undefined8 *)(this + 0x500) = 0;
  *(undefined8 *)(this + 0x4f8) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x510) = 0;
  *(undefined8 *)(this + 0x508) = 0;
  *(undefined8 *)(this + 0x520) = 0;
  *(undefined8 *)(this + 0x518) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x530) = 0;
  *(undefined8 *)(this + 0x528) = 0;
  *(undefined8 *)(this + 0x540) = 0;
  *(undefined8 *)(this + 0x538) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x550) = 0;
  *(undefined8 *)(this + 0x548) = 0;
  *(undefined8 *)(this + 0x560) = 0;
  *(undefined8 *)(this + 0x558) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x570) = 0;
  *(undefined8 *)(this + 0x568) = 0;
  *(undefined8 *)(this + 0x580) = 0;
  *(undefined8 *)(this + 0x578) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x590) = 0;
  *(undefined8 *)(this + 0x588) = 0;
  *(undefined8 *)(this + 0x5a0) = 0;
  *(undefined8 *)(this + 0x598) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x5b0) = 0;
  *(undefined8 *)(this + 0x5a8) = 0;
  *(undefined8 *)(this + 0x5c0) = 0;
  *(undefined8 *)(this + 0x5b8) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x5d0) = 0;
  *(undefined8 *)(this + 0x5c8) = 0;
  *(undefined8 *)(this + 0x5e0) = 0;
  *(undefined8 *)(this + 0x5d8) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x5f0) = 0;
  *(undefined8 *)(this + 0x5e8) = 0;
  *(undefined8 *)(this + 0x600) = 0;
  *(undefined8 *)(this + 0x5f8) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x610) = 0;
  *(undefined8 *)(this + 0x608) = 0;
  *(undefined8 *)(this + 0x620) = 0;
  *(undefined8 *)(this + 0x618) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x630) = 0;
  *(undefined8 *)(this + 0x628) = 0;
  *(undefined8 *)(this + 0x640) = 0;
  *(undefined8 *)(this + 0x638) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x650) = 0;
  *(undefined8 *)(this + 0x648) = 0;
  *(undefined8 *)(this + 0x660) = 0;
  *(undefined8 *)(this + 0x658) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x670) = 0;
  *(undefined8 *)(this + 0x668) = 0;
  *(undefined8 *)(this + 0x680) = 0;
  *(undefined8 *)(this + 0x678) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x690) = 0;
  *(undefined8 *)(this + 0x688) = 0;
  *(undefined8 *)(this + 0x6a0) = 0;
  *(undefined8 *)(this + 0x698) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x6b0) = 0;
  *(undefined8 *)(this + 0x6a8) = 0;
  *(undefined8 *)(this + 0x6c0) = 0;
  *(undefined8 *)(this + 0x6b8) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x6d0) = 0;
  *(undefined8 *)(this + 0x6c8) = 0;
  *(undefined8 *)(this + 0x6e0) = 0;
  *(undefined8 *)(this + 0x6d8) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x6f0) = 0;
  *(undefined8 *)(this + 0x6e8) = 0;
  *(undefined8 *)(this + 0x700) = 0;
  *(undefined8 *)(this + 0x6f8) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x710) = 0;
  *(undefined8 *)(this + 0x708) = 0;
  *(undefined8 *)(this + 0x720) = 0;
  *(undefined8 *)(this + 0x718) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x730) = 0;
  *(undefined8 *)(this + 0x728) = 0;
  *(undefined8 *)(this + 0x740) = 0;
  *(undefined8 *)(this + 0x738) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x750) = 0;
  *(undefined8 *)(this + 0x748) = 0;
  *(undefined8 *)(this + 0x760) = 0;
  *(undefined8 *)(this + 0x758) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x770) = 0;
  *(undefined8 *)(this + 0x768) = 0;
  *(undefined8 *)(this + 0x780) = 0;
  *(undefined8 *)(this + 0x778) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x790) = 0;
  *(undefined8 *)(this + 0x788) = 0;
  *(undefined8 *)(this + 0x7a0) = 0;
  *(undefined8 *)(this + 0x798) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x7b0) = 0;
  *(undefined8 *)(this + 0x7a8) = 0;
  *(undefined8 *)(this + 0x7c0) = 0;
  *(undefined8 *)(this + 0x7b8) = 0x3ff0000000000000;
  *(undefined8 *)(this + 2000) = 0;
  *(undefined8 *)(this + 0x7c8) = 0;
  *(undefined8 *)(this + 0x7d8) = 0;
  this[0x7e0] = (Pilot_arm_node)0x0;
  *(Pilot_arm_node **)(this + 0x7e8) = this + 0x7f8;
  *(undefined8 *)(this + 0x7f0) = 0;
  this[0x7f8] = (Pilot_arm_node)0x0;
  *(Pilot_arm_node **)(this + 0x808) = this + 0x818;
  *(undefined8 *)(this + 0x810) = 0;
  this[0x818] = (Pilot_arm_node)0x0;
  this[0x838] = (Pilot_arm_node)0x0;
  this[0x858] = (Pilot_arm_node)0x0;
  this[0x878] = (Pilot_arm_node)0x0;
  *(Pilot_arm_node **)(this + 0x828) = this + 0x838;
  *(undefined8 *)(this + 0x830) = 0;
  *(Pilot_arm_node **)(this + 0x848) = this + 0x858;
  *(undefined8 *)(this + 0x850) = 0;
  *(Pilot_arm_node **)(this + 0x868) = this + 0x878;
  *(undefined8 *)(this + 0x870) = 0;
  *(Pilot_arm_node **)(this + 0x888) = this + 0x898;
  *(undefined8 *)(this + 0x890) = 0;
  *(Pilot_arm_node **)(this + 0x8a8) = this + 0x8b8;
  *(undefined8 *)(this + 0x8b0) = 0;
  *(Pilot_arm_node **)(this + 0x8c8) = this + 0x8d8;
  *(undefined8 *)(this + 0x8d0) = 0;
  this[0x898] = (Pilot_arm_node)0x0;
  this[0x8b8] = (Pilot_arm_node)0x0;
  this[0x8d8] = (Pilot_arm_node)0x0;
  *(Pilot_arm_node **)(this + 0x8e8) = this + 0x8f8;
  *(undefined8 *)(this + 0x8f0) = 0;
  this[0x8f8] = (Pilot_arm_node)0x0;
  *(undefined8 *)(this + 0x918) = 0;
  this[0x920] = (Pilot_arm_node)0x0;
  *(undefined8 *)(this + 0x928) = 0;
  this[0x930] = (Pilot_arm_node)0x0;
  *(undefined4 *)(this + 0x934) = 0x3e19999a;
  pinocchio::ModelTpl<double,0,pinocchio::JointCollectionDefaultTpl>::ModelTpl();
  pinocchio::DataTpl<double,0,pinocchio::JointCollectionDefaultTpl>::DataTpl();
  *(undefined8 *)(this + 0x2730) = 0;
  *(undefined8 *)(this + 0x2738) = 0;
  *(undefined8 *)(this + 0x2748) = 0;
  *(undefined8 *)(this + 0x2740) = 0;
  this_00 = (vector<bool,std::allocator<bool>> *)(this + 0x2d28);
  *(undefined8 *)(this + 0x2758) = 0;
  *(undefined8 *)(this + 0x2750) = 0;
  *(undefined8 *)(this + 0x2768) = 0;
  *(undefined8 *)(this + 0x2760) = 0;
  *(undefined8 *)(this + 0x2778) = 0;
  *(undefined8 *)(this + 0x2770) = 0;
  *(undefined8 *)(this + 0x2788) = 0;
  *(undefined8 *)(this + 0x2780) = 0;
  *(undefined8 *)(this + 0x2798) = 0;
  *(undefined8 *)(this + 0x2790) = 0;
  *(undefined8 *)(this + 0x27a0) = 0;
  *(undefined4 *)(this + 0x27a8) = 0;
  *(undefined8 *)(this + 0x27b0) = 0;
  *(undefined4 *)(this + 0x27b8) = 0;
  *(undefined8 *)(this + 0x27c8) = 0;
  *(undefined8 *)(this + 0x27c0) = 0;
  *(undefined4 *)(this + 0x27d0) = 0;
  *(undefined8 *)(this + 0x27d8) = 0;
  *(undefined4 *)(this + 0x27e0) = 0;
  *(undefined8 *)(this + 0x27f0) = 0;
  *(undefined8 *)(this + 0x27e8) = 0;
  *(undefined8 *)(this + 0x2800) = 0;
  *(undefined8 *)(this + 0x27f8) = 0;
  *(undefined8 *)(this + 0x2810) = 0;
  *(undefined8 *)(this + 0x2808) = 0;
  *(undefined8 *)(this + 0x2820) = 0;
  *(undefined8 *)(this + 0x2818) = 0;
  *(undefined8 *)(this + 0x2830) = 0;
  *(undefined8 *)(this + 0x2828) = 0;
  *(undefined8 *)(this + 0x2840) = 0;
  *(undefined8 *)(this + 0x2838) = 0;
  *(undefined8 *)(this + 0x2850) = 0;
  *(undefined8 *)(this + 0x2848) = 0;
  *(undefined8 *)(this + 0x2860) = 0;
  *(undefined8 *)(this + 0x2858) = 0;
  *(undefined8 *)(this + 0x2870) = 0;
  *(undefined8 *)(this + 0x2868) = 0;
  *(undefined8 *)(this + 0x2880) = 0;
  *(undefined8 *)(this + 0x2878) = 0;
  *(undefined8 *)(this + 0x2890) = 0;
  *(undefined8 *)(this + 0x2888) = 0;
  *(undefined8 *)(this + 0x28a0) = 0;
  *(undefined8 *)(this + 0x2898) = 0;
  *(undefined8 *)(this + 0x28b0) = 0;
  *(undefined8 *)(this + 0x28a8) = 0;
  *(undefined8 *)(this + 0x28c0) = 0;
  *(undefined8 *)(this + 0x28b8) = 0;
  *(undefined8 *)(this + 0x28d0) = 0;
  *(undefined8 *)(this + 0x28c8) = 0;
  *(undefined8 *)(this + 0x28e0) = 0;
  *(undefined8 *)(this + 0x28d8) = 0;
  *(undefined8 *)(this + 0x28f0) = 0;
  *(undefined8 *)(this + 0x28e8) = 0;
  *(undefined8 *)(this + 0x28f8) = 0;
  this[0x2b50] = (Pilot_arm_node)0x0;
  this[0x2ca8] = (Pilot_arm_node)0x0;
  *(undefined8 *)(this + 0x2cb0) = 0;
  *(char **)(this + 0x2cb8) = "no feedback";
  *(undefined2 *)(this + 0x2cc0) = 0;
  *(undefined4 *)(this + 0x2cc4) = 1;
  this[0x2ccc] = (Pilot_arm_node)0x0;
  *(undefined4 *)(this + 0x2ce0) = 0;
  *(undefined8 *)(this + 0x2cd8) = 0;
  *(undefined8 *)(this + 0x2cd0) = 0;
  *(undefined2 *)(this + 0x2ce4) = 0;
  *(undefined8 *)(this + 0x2cf0) = 0;
  *(undefined8 *)(this + 0x2ce8) = 0;
  *(undefined8 *)(this + 0x2d00) = 0;
  *(undefined8 *)(this + 0x2cf8) = 0;
  *(undefined8 *)(this + 0x2d10) = 0;
  *(undefined8 *)(this + 0x2d08) = 0;
  *(undefined8 *)(this + 0x2d18) = 0;
  *(undefined4 *)(this + 0x2d20) = 0;
  this[0x2d24] = (Pilot_arm_node)0x0;
  *(undefined8 *)(this + 0x2d28) = 0;
  *(undefined4 *)(this + 0x2d30) = 0;
  *(undefined8 *)(this + 0x2d38) = 0;
  *(undefined4 *)(this + 0x2d40) = 0;
  *(undefined8 *)(this + 0x2d48) = 0;
  std::vector<bool,std::allocator<bool>>::_M_initialize(this_00,2);
  paVar28 = (allocator *)(this + 0x3000);
  **(ulong **)(this + 0x2d28) = **(ulong **)(this + 0x2d28) & 0xfffffffffffffffc;
  this[0x2db0] = (Pilot_arm_node)0x0;
  this[0x2db8] = (Pilot_arm_node)0x0;
  *(undefined8 *)(this + 0x3008) = 0;
  *(undefined8 *)(this + 0x2dc8) = 0;
  *(undefined8 *)(this + 0x2dc0) = 0;
  *(undefined8 *)(this + 0x2dd8) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x2dd0) = 0;
  *(undefined8 *)(this + 0x2de8) = 0;
  *(undefined8 *)(this + 0x2de0) = 0;
  *(undefined8 *)(this + 0x2df8) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x2df0) = 0;
  *(undefined8 *)(this + 0x2e08) = 0;
  *(undefined8 *)(this + 0x2e00) = 0;
  *(undefined8 *)(this + 0x2e18) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x2e10) = 0;
  *(undefined8 *)(this + 0x2e28) = 0;
  *(undefined8 *)(this + 0x2e20) = 0;
  *(undefined8 *)(this + 0x2e38) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x2e30) = 0;
  *(undefined8 *)(this + 0x2e48) = 0;
  *(undefined8 *)(this + 0x2e40) = 0;
  *(undefined8 *)(this + 0x2e58) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x2e50) = 0;
  *(undefined8 *)(this + 0x2e68) = 0;
  *(undefined8 *)(this + 0x2e60) = 0;
  *(undefined8 *)(this + 0x2e78) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x2e70) = 0;
  *(undefined8 *)(this + 0x2e88) = 0;
  *(undefined8 *)(this + 0x2e80) = 0;
  *(undefined8 *)(this + 0x2e98) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x2e90) = 0;
  *(undefined8 *)(this + 0x2ea8) = 0;
  *(undefined8 *)(this + 0x2ea0) = 0;
  *(undefined8 *)(this + 0x2eb8) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x2eb0) = 0;
  *(undefined8 *)(this + 0x2ec8) = 0;
  *(undefined8 *)(this + 0x2ec0) = 0;
  *(undefined8 *)(this + 0x2ed8) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x2ed0) = 0;
  *(undefined8 *)(this + 0x2ee8) = 0;
  *(undefined8 *)(this + 12000) = 0;
  *(undefined8 *)(this + 0x2ef8) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x2ef0) = 0;
  *(undefined8 *)(this + 0x2f08) = 0;
  *(undefined8 *)(this + 0x2f00) = 0;
  *(undefined8 *)(this + 0x2f18) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x2f10) = 0;
  *(undefined8 *)(this + 0x2f28) = 0;
  *(undefined8 *)(this + 0x2f20) = 0;
  *(undefined8 *)(this + 0x2f38) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x2f30) = 0;
  *(Pilot_arm_node **)(this + 0x3010) = this + 0x3020;
  *(undefined8 *)(this + 0x3018) = 0;
  this[0x3020] = (Pilot_arm_node)0x0;
  *(Pilot_arm_node **)(this + 0x3030) = this + 0x3040;
  *(undefined8 *)(this + 0x3038) = 0;
  this[0x3040] = (Pilot_arm_node)0x0;
  *(Pilot_arm_node **)(this + 0x3050) = this + 0x3060;
  *(undefined8 *)(this + 0x3058) = 0;
  this[0x3060] = (Pilot_arm_node)0x0;
  *(Pilot_arm_node **)(this + 0x3070) = this + 0x3080;
  *(undefined8 *)(this + 0x3078) = 0;
  this[0x3080] = (Pilot_arm_node)0x0;
  paVar30 = paVar28;
  std::__cxx11::string::string<std::allocator<char>>((string *)(this + 0x3090),"torso_link",paVar28)
  ;
  std::__cxx11::string::string<std::allocator<char>>((string *)(this + 0x30b0),"eyes_link",paVar30);
  *(undefined4 *)(this + 0x3110) = 0;
  *(undefined8 *)(this + 0x30d8) = 0;
  *(undefined8 *)(this + 0x30d0) = 0;
  *(undefined8 *)(this + 0x30e8) = 0;
  *(undefined8 *)(this + 0x30e0) = 0;
  *(undefined8 *)(this + 0x30f8) = 0;
  *(undefined8 *)(this + 0x30f0) = 0;
  *(undefined8 *)(this + 0x3108) = 0;
  *(undefined8 *)(this + 0x3100) = 0;
  *(undefined2 *)(this + 0x3114) = 0;
  *(undefined8 *)(this + 0x3120) = 0;
  *(undefined8 *)(this + 0x3118) = 0;
  *(undefined8 *)(this + 0x3130) = 0;
  *(undefined8 *)(this + 0x3128) = 0;
  auVar42 = NEON_fmov(0x3ff0000000000000,8);
  *(undefined2 *)(this + 0x3138) = 0;
  *(undefined8 *)(this + 0x3140) = 0;
  this[0x3148] = (Pilot_arm_node)0x0;
  *(undefined8 *)(this + 0x3158) = 0;
  *(undefined8 *)(this + 0x3150) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x3168) = 0;
  *(undefined8 *)(this + 0x3160) = 0;
  *(undefined8 *)(this + 0x3178) = 0;
  *(undefined8 *)(this + 0x3170) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x3188) = 0;
  *(undefined8 *)(this + 0x3180) = 0;
  *(undefined8 *)(this + 0x3198) = 0;
  *(undefined8 *)(this + 0x3190) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x31a8) = 0;
  *(undefined8 *)(this + 0x31a0) = 0;
  *(undefined8 *)(this + 0x31b8) = 0;
  *(undefined8 *)(this + 0x31b0) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x31c8) = 0;
  *(undefined8 *)(this + 0x31c0) = 0;
  *(undefined8 *)(this + 0x31d8) = 0;
  *(undefined8 *)(this + 0x31d0) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x31e8) = 0;
  *(undefined8 *)(this + 0x31e0) = 0;
  *(undefined8 *)(this + 0x31f8) = 0;
  *(undefined8 *)(this + 0x31f0) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x3208) = 0;
  *(undefined8 *)(this + 0x3200) = 0;
  *(undefined8 *)(this + 0x3218) = 0;
  *(undefined8 *)(this + 0x3210) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x3228) = 0;
  *(undefined8 *)(this + 0x3220) = 0;
  *(undefined8 *)(this + 0x3238) = 0;
  *(undefined8 *)(this + 0x3230) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x3248) = 0;
  *(undefined8 *)(this + 0x3240) = 0;
  *(undefined8 *)(this + 0x3258) = 0;
  *(undefined8 *)(this + 0x3250) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x3268) = 0;
  *(undefined8 *)(this + 0x3260) = 0;
  *(undefined8 *)(this + 0x3278) = 0;
  *(undefined8 *)(this + 0x3270) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x3288) = 0;
  *(undefined8 *)(this + 0x3280) = 0;
  *(undefined8 *)(this + 0x3298) = 0;
  *(undefined8 *)(this + 0x3290) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x32a8) = 0;
  *(undefined8 *)(this + 0x32a0) = 0;
  *(undefined8 *)(this + 0x32b8) = 0;
  *(undefined8 *)(this + 0x32b0) = 0x3ff0000000000000;
  *(undefined8 *)(this + 13000) = 0;
  *(undefined8 *)(this + 0x32c0) = 0;
  *(undefined8 *)(this + 0x32d8) = 0;
  *(undefined8 *)(this + 0x32d0) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x32e8) = 0;
  *(undefined8 *)(this + 0x32e0) = 0;
  *(undefined8 *)(this + 0x32f8) = 0;
  *(undefined8 *)(this + 0x32f0) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x3308) = 0;
  *(undefined8 *)(this + 0x3300) = 0;
  *(undefined8 *)(this + 0x3318) = 0;
  *(undefined8 *)(this + 0x3310) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x3328) = 0;
  *(undefined8 *)(this + 0x3320) = 0;
  *(undefined8 *)(this + 0x3338) = 0;
  *(undefined8 *)(this + 0x3330) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x3348) = 0;
  *(undefined8 *)(this + 0x3340) = 0;
  *(undefined8 *)(this + 0x3358) = 0;
  *(undefined8 *)(this + 0x3350) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x3368) = 0;
  *(undefined8 *)(this + 0x3360) = 0;
  *(undefined8 *)(this + 0x3378) = 0;
  *(undefined8 *)(this + 0x3370) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x3388) = 0;
  *(undefined8 *)(this + 0x3380) = 0;
  *(undefined8 *)(this + 0x3398) = 0;
  *(undefined8 *)(this + 0x3390) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x33a8) = 0;
  *(undefined8 *)(this + 0x33a0) = 0;
  *(undefined8 *)(this + 0x33b8) = 0;
  *(undefined8 *)(this + 0x33b0) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x33c8) = 0;
  *(undefined8 *)(this + 0x33c0) = 0;
  *(undefined8 *)(this + 0x33d8) = 0;
  *(undefined8 *)(this + 0x33d0) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x33e8) = 0;
  *(undefined8 *)(this + 0x33e0) = 0;
  *(undefined8 *)(this + 0x33f8) = 0;
  *(undefined8 *)(this + 0x33f0) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x3408) = 0;
  *(undefined8 *)(this + 0x3400) = 0;
  *(undefined8 *)(this + 0x3418) = 0;
  *(undefined8 *)(this + 0x3410) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x3428) = 0;
  *(undefined8 *)(this + 0x3420) = 0;
  *(long *)(this + 0x3438) = auVar42._8_8_;
  *(long *)(this + 0x3430) = auVar42._0_8_;
  *(undefined8 *)(this + 0x3448) = 0;
  *(undefined8 *)(this + 0x3440) = 0;
  *(undefined8 *)(this + 0x3458) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x3450) = 0;
  *(undefined8 *)(this + 0x3468) = 0;
  *(undefined8 *)(this + 0x3460) = 0;
  *(undefined8 *)(this + 0x3478) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x3470) = 0;
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_410,"marvin_description",paVar28);
  ament_index_cpp::get_package_share_directory((string *)local_410);
  if (local_410[0] != local_400) {
    operator_delete(local_410[0],local_400[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>((string *)&local_830,"left_joints",paVar28);
  std::__cxx11::string::string<std::allocator<char>>((string *)local_410,"left_joint1",paVar28);
  std::__cxx11::string::string<std::allocator<char>>(asStack_3f0,"left_joint2",paVar28);
  std::__cxx11::string::string<std::allocator<char>>(asStack_3d0,"left_joint3",paVar28);
  std::__cxx11::string::string<std::allocator<char>>(asStack_3b0,"left_joint4",paVar28);
  local_1048 = asStack_390;
  std::__cxx11::string::string<std::allocator<char>>(local_1048,"left_joint5",paVar28);
  std::__cxx11::string::string<std::allocator<char>>(asStack_370,"left_joint6",paVar28);
  std::__cxx11::string::string<std::allocator<char>>(asStack_350,"left_joint7",paVar28);
  local_b40 = (Pilot_arm_node *)0x0;
  local_b50 = (undefined1  [8])0x0;
  p_Stack_b48 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  plVar10 = operator_new(0xe0);
  plVar13 = plVar10 + 0x1c;
  local_b50 = (undefined1  [8])plVar10;
  local_b40 = (Pilot_arm_node *)plVar13;
  pNVar27 = (NodeOptions *)local_410;
  do {
    lVar39 = *(long *)pNVar27;
    lVar3 = *(long *)(pNVar27 + 8);
    *plVar10 = (long)(plVar10 + 2);
    std::__cxx11::string::_M_construct<char*>(plVar10,lVar39,lVar39 + lVar3);
    plVar10 = plVar10 + 4;
    pNVar27 = pNVar27 + 0x20;
  } while (plVar13 != plVar10);
  p_Stack_b48 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)plVar13;
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((string *)&local_810);
  bVar33 = SUB81((string *)&local_810,0);
  pvVar25 = (vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> *)local_b50;
  rclcpp::Node::
  declare_parameter<std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>>
            ((string *)this,(vector *)&local_830,(ParameterDescriptor_ *)local_b50,bVar33);
  std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>::~vector(avStack_d48);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_810);
  std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>::~vector
            ((vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> *)local_b50);
  pNVar27 = aNStack_330;
  do {
    while( true ) {
      pNVar37 = pNVar27 + -0x20;
      if (*(NodeOptions **)pNVar37 == pNVar27 + -0x10) break;
      operator_delete(*(NodeOptions **)pNVar37,*(long *)(pNVar27 + -0x10) + 1);
      pNVar27 = pNVar37;
      if (pNVar37 == (NodeOptions *)local_410) goto LAB_001b4560;
    }
    pNVar27 = pNVar37;
  } while (pNVar37 != (NodeOptions *)local_410);
LAB_001b4560:
  if (local_830 != local_820) {
    operator_delete(local_830,local_820[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_830,"right_joints",(allocator *)pvVar25);
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_410,"right_joint1",(allocator *)pvVar25);
  std::__cxx11::string::string<std::allocator<char>>
            (asStack_3f0,"right_joint2",(allocator *)pvVar25);
  std::__cxx11::string::string<std::allocator<char>>
            (asStack_3d0,"right_joint3",(allocator *)pvVar25);
  std::__cxx11::string::string<std::allocator<char>>
            (asStack_3b0,"right_joint4",(allocator *)pvVar25);
  std::__cxx11::string::string<std::allocator<char>>(local_1048,"right_joint5",(allocator *)pvVar25)
  ;
  std::__cxx11::string::string<std::allocator<char>>
            (asStack_370,"right_joint6",(allocator *)pvVar25);
  std::__cxx11::string::string<std::allocator<char>>
            (asStack_350,"right_joint7",(allocator *)pvVar25);
  local_b40 = (Pilot_arm_node *)0x0;
  local_b50 = (undefined1  [8])0x0;
  p_Stack_b48 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  plVar10 = operator_new(0xe0);
  plVar13 = plVar10 + 0x1c;
  local_b50 = (undefined1  [8])plVar10;
  local_b40 = (Pilot_arm_node *)plVar13;
  pNVar27 = (NodeOptions *)local_410;
  do {
    lVar39 = *(long *)pNVar27;
    lVar3 = *(long *)(pNVar27 + 8);
    *plVar10 = (long)(plVar10 + 2);
    std::__cxx11::string::_M_construct<char*>(plVar10,lVar39,lVar39 + lVar3);
    plVar10 = plVar10 + 4;
    pNVar27 = pNVar27 + 0x20;
  } while (plVar13 != plVar10);
  p_Stack_b48 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)plVar13;
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((string *)&local_810);
  pvVar25 = (vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> *)local_b50;
  rclcpp::Node::
  declare_parameter<std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>>
            ((string *)this,(vector *)&local_830,(ParameterDescriptor_ *)local_b50,bVar33);
  std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>::~vector
            ((vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> *)&local_d30);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_810);
  std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>::~vector
            ((vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> *)local_b50);
  pNVar27 = aNStack_330;
  do {
    while( true ) {
      pNVar37 = pNVar27 + -0x20;
      if (*(NodeOptions **)pNVar37 == pNVar27 + -0x10) break;
      operator_delete(*(NodeOptions **)pNVar37,*(long *)(pNVar27 + -0x10) + 1);
      pNVar27 = pNVar37;
      if (pNVar37 == (NodeOptions *)local_410) goto joined_r0x001b7dd0;
    }
    pNVar27 = pNVar37;
  } while (pNVar37 != (NodeOptions *)local_410);
joined_r0x001b7dd0:
  if (local_830 != local_820) {
    operator_delete(local_830,local_820[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_830,"config_file",(allocator *)pvVar25);
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"ccs_m6.MvKDCfg",(allocator *)pvVar25);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)local_410);
  psVar26 = (string *)&local_810;
  rclcpp::Node::declare_parameter<std::__cxx11::string>
            ((Node *)this,(string *)&local_830,(string *)&local_810,
             (ParameterDescriptor_ *)local_410,false);
  if (local_ad0 != local_ac0) {
    operator_delete(local_ad0,local_ac0[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  if (local_830 != local_820) {
    operator_delete(local_830,local_820[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_830,"urdf_file",(allocator *)psVar26);
  std::__cxx11::string::string<std::allocator<char>>((string *)&local_810,"",(allocator *)psVar26);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)local_410);
  psVar26 = (string *)&local_810;
  rclcpp::Node::declare_parameter<std::__cxx11::string>
            ((Node *)this,(string *)&local_830,(string *)&local_810,
             (ParameterDescriptor_ *)local_410,false);
  if (local_ab0 != local_aa0) {
    operator_delete(local_ab0,local_aa0[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  if (local_830 != local_820) {
    operator_delete(local_830,local_820[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_830,"srdf_file",(allocator *)psVar26);
  std::__cxx11::string::string<std::allocator<char>>((string *)&local_810,"",(allocator *)psVar26);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)local_410);
  psVar26 = (string *)&local_810;
  rclcpp::Node::declare_parameter<std::__cxx11::string>
            ((Node *)this,(string *)&local_830,(string *)&local_810,
             (ParameterDescriptor_ *)local_410,false);
  if (local_a90 != local_a80) {
    operator_delete(local_a90,local_a80[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  if (local_830 != local_820) {
    operator_delete(local_830,local_820[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_830,"mjcf_file",(allocator *)psVar26);
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"marvin_pro_mink.xml",(allocator *)psVar26);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)local_410);
  psVar26 = (string *)&local_810;
  rclcpp::Node::declare_parameter<std::__cxx11::string>
            ((Node *)this,(string *)&local_830,(string *)&local_810,
             (ParameterDescriptor_ *)local_410,false);
  if (local_a70 != local_a60) {
    operator_delete(local_a70,local_a60[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  if (local_830 != local_820) {
    operator_delete(local_830,local_820[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_830,"eef_name_left",(allocator *)psVar26);
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"left_joint7",(allocator *)psVar26);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)local_410);
  psVar26 = (string *)&local_810;
  rclcpp::Node::declare_parameter<std::__cxx11::string>
            ((Node *)this,(string *)&local_830,(string *)&local_810,
             (ParameterDescriptor_ *)local_410,false);
  if (local_a50 != local_a40) {
    operator_delete(local_a50,local_a40[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  if (local_830 != local_820) {
    operator_delete(local_830,local_820[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_830,"eef_name_right",(allocator *)psVar26);
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"right_joint7",(allocator *)psVar26);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)local_410);
  psVar26 = (string *)&local_810;
  rclcpp::Node::declare_parameter<std::__cxx11::string>
            ((Node *)this,(string *)&local_830,(string *)&local_810,
             (ParameterDescriptor_ *)local_410,false);
  if (local_a30 != local_a20) {
    operator_delete(local_a30,local_a20[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  if (local_830 != local_820) {
    operator_delete(local_830,local_820[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_830,"elbow_name_left",(allocator *)psVar26);
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"left_joint4",(allocator *)psVar26);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)local_410);
  psVar26 = (string *)&local_810;
  rclcpp::Node::declare_parameter<std::__cxx11::string>
            ((Node *)this,(string *)&local_830,(string *)&local_810,
             (ParameterDescriptor_ *)local_410,false);
  if (local_a10 != local_a00) {
    operator_delete(local_a10,local_a00[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  if (local_830 != local_820) {
    operator_delete(local_830,local_820[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_830,"elbow_name_right",(allocator *)psVar26);
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"right_joint4",(allocator *)psVar26);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)local_410);
  psVar26 = (string *)&local_810;
  rclcpp::Node::declare_parameter<std::__cxx11::string>
            ((Node *)this,(string *)&local_830,(string *)&local_810,
             (ParameterDescriptor_ *)local_410,false);
  if (local_9f0 != local_9e0) {
    operator_delete(local_9f0,local_9e0[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  if (local_830 != local_820) {
    operator_delete(local_830,local_820[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_830,"base_name",(allocator *)psVar26);
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"base_link",(allocator *)psVar26);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)local_410);
  psVar26 = (string *)&local_810;
  rclcpp::Node::declare_parameter<std::__cxx11::string>
            ((Node *)this,(string *)&local_830,(string *)&local_810,
             (ParameterDescriptor_ *)local_410,false);
  if (local_9d0 != local_9c0) {
    operator_delete(local_9d0,local_9c0[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  if (local_830 != local_820) {
    operator_delete(local_830,local_820[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_830,"left_base_name",(allocator *)psVar26);
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"base_L",(allocator *)psVar26);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)local_410);
  psVar26 = (string *)&local_810;
  rclcpp::Node::declare_parameter<std::__cxx11::string>
            ((Node *)this,(string *)&local_830,(string *)&local_810,
             (ParameterDescriptor_ *)local_410,false);
  if (local_9b0 != local_9a0) {
    operator_delete(local_9b0,local_9a0[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  if (local_830 != local_820) {
    operator_delete(local_830,local_820[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_830,"right_base_name",(allocator *)psVar26);
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"base_R",(allocator *)psVar26);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)local_410);
  psVar26 = (string *)&local_810;
  rclcpp::Node::declare_parameter<std::__cxx11::string>
            ((Node *)this,(string *)&local_830,(string *)&local_810,
             (ParameterDescriptor_ *)local_410,false);
  if (local_990 != local_980) {
    operator_delete(local_990,local_980[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  if (local_830 != local_820) {
    operator_delete(local_830,local_820[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_830,"left_base_nameJ",(allocator *)psVar26);
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"base_to_left_arm",(allocator *)psVar26);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)local_410);
  psVar26 = (string *)&local_810;
  rclcpp::Node::declare_parameter<std::__cxx11::string>
            ((Node *)this,(string *)&local_830,(string *)&local_810,
             (ParameterDescriptor_ *)local_410,false);
  if (local_970 != local_960) {
    operator_delete(local_970,local_960[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  if (local_830 != local_820) {
    operator_delete(local_830,local_820[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_830,"right_base_nameJ",(allocator *)psVar26);
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"base_to_right_arm",(allocator *)psVar26);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)local_410);
  psVar26 = (string *)&local_810;
  rclcpp::Node::declare_parameter<std::__cxx11::string>
            ((Node *)this,(string *)&local_830,(string *)&local_810,
             (ParameterDescriptor_ *)local_410,false);
  if (local_950 != local_940) {
    operator_delete(local_950,local_940[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  if (local_830 != local_820) {
    operator_delete(local_830,local_820[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"elbow_ref_dir",(allocator *)psVar26);
  local_bb0 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Stack_ba8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_ba0 = (Pilot_arm_node *)0x0;
  local_830 = (long *)0x0;
  uStack_828 = 0x3fd3333333333333;
  local_820[0] = 0x3ff0000000000000;
  local_bb0 = operator_new(0x18);
  *(long **)local_bb0 = local_830;
  *(undefined8 *)((long)local_bb0 + 8) = uStack_828;
  p_Stack_ba8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)((long)local_bb0 + 0x18);
  *(long *)((long)local_bb0 + 0x10) = local_820[0];
  local_ba0 = (Pilot_arm_node *)p_Stack_ba8;
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)local_410);
  pvVar11 = (vector *)&local_bb0;
  rclcpp::Node::declare_parameter<std::vector<double,std::allocator<double>>>
            ((Node *)this,(string *)&local_810,(vector *)&local_bb0,
             (ParameterDescriptor_ *)local_410,false);
  if (local_b50 != (undefined1  [8])0x0) {
    operator_delete((void *)local_b50,(long)local_b40 - (long)local_b50);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)local_410);
  if (local_bb0 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    operator_delete(local_bb0,(long)local_ba0 - (long)local_bb0);
  }
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"tcp_hook_thres",(allocator *)pvVar11);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)local_410);
  pNVar27 = (NodeOptions *)local_410;
  rclcpp::Node::declare_parameter<double>
            ((string *)this,(double *)&local_810,(ParameterDescriptor_ *)local_410,false);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_830,"ik_request_topic",(allocator *)pNVar27);
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"control/ik_request",(allocator *)pNVar27);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)local_410);
  psVar26 = (string *)&local_810;
  rclcpp::Node::declare_parameter<std::__cxx11::string>
            ((Node *)this,(string *)&local_830,(string *)&local_810,
             (ParameterDescriptor_ *)local_410,false);
  if (local_930 != local_920) {
    operator_delete(local_930,local_920[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  if (local_830 != local_820) {
    operator_delete(local_830,local_820[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_830,"ik_request_frame",(allocator *)psVar26);
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"tracking_base_link",(allocator *)psVar26);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)local_410);
  psVar26 = (string *)&local_810;
  rclcpp::Node::declare_parameter<std::__cxx11::string>
            ((Node *)this,(string *)&local_830,(string *)&local_810,
             (ParameterDescriptor_ *)local_410,false);
  if (local_910 != local_900) {
    operator_delete(local_910,local_900[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  if (local_830 != local_820) {
    operator_delete(local_830,local_820[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_830,"vr_connected_topic",(allocator *)psVar26);
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"info/vr_connected",(allocator *)psVar26);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)local_410);
  psVar26 = (string *)&local_810;
  rclcpp::Node::declare_parameter<std::__cxx11::string>
            ((Node *)this,(string *)&local_830,(string *)&local_810,
             (ParameterDescriptor_ *)local_410,false);
  if (local_8f0 != local_8e0) {
    operator_delete(local_8f0,local_8e0[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  if (local_830 != local_820) {
    operator_delete(local_830,local_820[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"require_vr_connected_for_teleop",(allocator *)psVar26);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)local_410);
  paVar28 = (allocator *)0x0;
  bVar33 = SUB81((NodeOptions *)local_410,0);
  rclcpp::Node::declare_parameter<bool>
            ((string *)this,(bool *)&local_810,(ParameterDescriptor_ *)0x0,bVar33);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"require_ik_request_mux",paVar28);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)local_410);
  paVar28 = (allocator *)0x0;
  rclcpp::Node::declare_parameter<bool>
            ((string *)this,(bool *)&local_810,(ParameterDescriptor_ *)0x0,bVar33);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"teleop_ik_source_index",paVar28);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)local_410);
  paVar28 = (allocator *)0x1;
  rclcpp::Node::declare_parameter<int>
            ((string *)this,(int *)&local_810,(ParameterDescriptor_ *)0x1,bVar33);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>((string *)&local_810,"teleop_mode",paVar28);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)local_410);
  paVar28 = (allocator *)0x0;
  rclcpp::Node::declare_parameter<int>
            ((string *)this,(int *)&local_810,(ParameterDescriptor_ *)0x0,bVar33);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_830,"teleop_mode_service",paVar28);
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"control/set_teleop_motion_mode",paVar28);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)local_410);
  psVar26 = (string *)&local_810;
  rclcpp::Node::declare_parameter<std::__cxx11::string>
            ((Node *)this,(string *)&local_830,(string *)&local_810,
             (ParameterDescriptor_ *)local_410,false);
  if (local_8d0 != local_8c0) {
    operator_delete(local_8d0,local_8c0[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  if (local_830 != local_820) {
    operator_delete(local_830,local_820[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_830,"teleop_mode_topic",(allocator *)psVar26);
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"info/teleop_motion_mode",(allocator *)psVar26);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)local_410);
  psVar26 = (string *)&local_810;
  rclcpp::Node::declare_parameter<std::__cxx11::string>
            ((Node *)this,(string *)&local_830,(string *)&local_810,
             (ParameterDescriptor_ *)local_410,false);
  if (local_8b0 != local_8a0) {
    operator_delete(local_8b0,local_8a0[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  if (local_830 != local_820) {
    operator_delete(local_830,local_820[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"use_incremental_hand_targets",(allocator *)psVar26);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)local_410);
  paVar28 = (allocator *)0x0;
  rclcpp::Node::declare_parameter<bool>
            ((string *)this,(bool *)&local_810,(ParameterDescriptor_ *)0x0,bVar33);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"absolute_hand_hook_relative_to_torso",paVar28);
  local_b50 = (undefined1  [8])0x0;
  p_Stack_b48 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_b40 = (Pilot_arm_node *)0x0;
  uStack_b38 = 0;
  local_b30 = 0;
  std::vector<bool,std::allocator<bool>>::_M_initialize
            ((vector<bool,std::allocator<bool>> *)local_b50,2);
  *(ulong *)local_b50 = *(ulong *)local_b50 & 0xfffffffffffffffc;
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)local_410);
  pvVar25 = (vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> *)local_b50;
  rclcpp::Node::declare_parameter<std::vector<bool,std::allocator<bool>>>
            ((Node *)this,(string *)&local_810,(vector *)local_b50,(ParameterDescriptor_ *)local_410
             ,false);
  std::_Bvector_base<std::allocator<bool>>::_M_deallocate
            ((_Bvector_base<std::allocator<bool>> *)&local_d10);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)local_410);
  std::_Bvector_base<std::allocator<bool>>::_M_deallocate
            ((_Bvector_base<std::allocator<bool>> *)local_b50);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"body_pose_mode",(allocator *)pvVar25);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)local_410);
  paVar28 = (allocator *)0x0;
  rclcpp::Node::declare_parameter<int>
            ((string *)this,(int *)&local_810,(ParameterDescriptor_ *)0x0,bVar33);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"neck_mode_default",paVar28);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)local_410);
  paVar28 = (allocator *)0x0;
  rclcpp::Node::declare_parameter<bool>
            ((string *)this,(bool *)&local_810,(ParameterDescriptor_ *)0x0,bVar33);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_830,"body_pose_mode_service",paVar28);
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"control/set_body_pose_mode",paVar28);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)local_410);
  psVar26 = (string *)&local_810;
  rclcpp::Node::declare_parameter<std::__cxx11::string>
            ((Node *)this,(string *)&local_830,(string *)&local_810,
             (ParameterDescriptor_ *)local_410,false);
  if (local_890 != local_880) {
    operator_delete(local_890,local_880[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  if (local_830 != local_820) {
    operator_delete(local_830,local_820[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_830,"body_pose_mode_topic",(allocator *)psVar26);
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"info/body_pose_mode",(allocator *)psVar26);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)local_410);
  psVar26 = (string *)&local_810;
  rclcpp::Node::declare_parameter<std::__cxx11::string>
            ((Node *)this,(string *)&local_830,(string *)&local_810,
             (ParameterDescriptor_ *)local_410,false);
  if (local_870 != local_860) {
    operator_delete(local_870,local_860[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  if (local_830 != local_820) {
    operator_delete(local_830,local_820[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_830,"torso_frame_name",(allocator *)psVar26);
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"torso_link",(allocator *)psVar26);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)local_410);
  psVar26 = (string *)&local_810;
  rclcpp::Node::declare_parameter<std::__cxx11::string>
            ((Node *)this,(string *)&local_830,(string *)&local_810,
             (ParameterDescriptor_ *)local_410,false);
  if (local_850 != local_840) {
    operator_delete(local_850,local_840[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  if (local_830 != local_820) {
    operator_delete(local_830,local_820[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"body_joint_num",(allocator *)psVar26);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)local_410);
  paVar28 = (allocator *)0x6;
  rclcpp::Node::declare_parameter<int>
            ((string *)this,(int *)&local_810,(ParameterDescriptor_ *)0x6,bVar33);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>((string *)&local_810,"head_joint_num",paVar28);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)local_410);
  paVar28 = (allocator *)0x2;
  rclcpp::Node::declare_parameter<int>
            ((string *)this,(int *)&local_810,(ParameterDescriptor_ *)0x2,bVar33);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"visual_debug_rate_hz",paVar28);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((NodeOptions *)local_410);
  pNVar27 = (NodeOptions *)local_410;
  rclcpp::Node::declare_parameter<double>
            ((string *)this,(double *)&local_810,(ParameterDescriptor_ *)local_410,false);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"left_joints",(allocator *)pNVar27);
  rclcpp::Node::get_parameter((string *)this);
  pvVar11 = (vector *)rclcpp::Parameter::as_string_array_abi_cxx11_();
  std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>::operator=
            ((vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> *)(this + 0x28d0),
             pvVar11);
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"right_joints",(allocator *)pNVar27);
  rclcpp::Node::get_parameter((string *)this);
  pvVar11 = (vector *)rclcpp::Parameter::as_string_array_abi_cxx11_();
  std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>::operator=
            ((vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> *)(this + 0x28e8),
             pvVar11);
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"eef_name_left",(allocator *)pNVar27);
  rclcpp::Node::get_parameter((string *)this);
  rclcpp::Parameter::as_string_abi_cxx11_();
  std::__cxx11::string::_M_assign((string *)(this + 0x7e8));
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"eef_name_right",(allocator *)pNVar27);
  rclcpp::Node::get_parameter((string *)this);
  rclcpp::Parameter::as_string_abi_cxx11_();
  std::__cxx11::string::_M_assign((string *)(this + 0x808));
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"base_name",(allocator *)pNVar27);
  rclcpp::Node::get_parameter((string *)this);
  rclcpp::Parameter::as_string_abi_cxx11_();
  std::__cxx11::string::_M_assign((string *)(this + 0x828));
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"left_base_name",(allocator *)pNVar27);
  rclcpp::Node::get_parameter((string *)this);
  rclcpp::Parameter::as_string_abi_cxx11_();
  std::__cxx11::string::_M_assign((string *)(this + 0x848));
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"right_base_name",(allocator *)pNVar27);
  rclcpp::Node::get_parameter((string *)this);
  rclcpp::Parameter::as_string_abi_cxx11_();
  std::__cxx11::string::_M_assign((string *)(this + 0x868));
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"tcp_hook_thres",(allocator *)pNVar27);
  rclcpp::Node::get_parameter((string *)this);
  dVar41 = (double)rclcpp::Parameter::as_double();
  *(float *)(this + 0x934) = (float)dVar41;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"ik_request_topic",(allocator *)pNVar27);
  rclcpp::Node::get_parameter((string *)this);
  rclcpp::Parameter::as_string_abi_cxx11_();
  std::__cxx11::string::_M_assign((string *)(this + 0x8a8));
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"ik_request_frame",(allocator *)pNVar27);
  rclcpp::Node::get_parameter((string *)this);
  rclcpp::Parameter::as_string_abi_cxx11_();
  std::__cxx11::string::_M_assign((string *)(this + 0x8c8));
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"vr_connected_topic",(allocator *)pNVar27);
  rclcpp::Node::get_parameter((string *)this);
  rclcpp::Parameter::as_string_abi_cxx11_();
  std::__cxx11::string::_M_assign((string *)(this + 0x8e8));
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"require_vr_connected_for_teleop",(allocator *)pNVar27);
  rclcpp::Node::get_parameter((string *)this);
  PVar4 = (Pilot_arm_node)rclcpp::Parameter::as_bool();
  this[0x2d22] = PVar4;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"teleop_mode_service",(allocator *)pNVar27);
  rclcpp::Node::get_parameter((string *)this);
  rclcpp::Parameter::as_string_abi_cxx11_();
  std::__cxx11::string::_M_assign((string *)(this + 0x3010));
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"teleop_mode_topic",(allocator *)pNVar27);
  rclcpp::Node::get_parameter((string *)this);
  rclcpp::Parameter::as_string_abi_cxx11_();
  std::__cxx11::string::_M_assign((string *)(this + 0x3030));
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"require_ik_request_mux",(allocator *)pNVar27);
  rclcpp::Node::get_parameter((string *)this);
  PVar4 = (Pilot_arm_node)rclcpp::Parameter::as_bool();
  this[0x2cc1] = PVar4;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"teleop_ik_source_index",(allocator *)pNVar27);
  rclcpp::Node::get_parameter((string *)this);
  uVar6 = rclcpp::Parameter::as_int();
  *(undefined4 *)(this + 0x2cc4) = uVar6;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"use_incremental_hand_targets",(allocator *)pNVar27);
  rclcpp::Node::get_parameter((string *)this);
  PVar4 = (Pilot_arm_node)rclcpp::Parameter::as_bool();
  this[0x2db8] = PVar4;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"absolute_hand_hook_relative_to_torso",(allocator *)pNVar27);
  rclcpp::Node::get_parameter((string *)this);
  pvVar12 = (vector<bool,std::allocator<bool>> *)rclcpp::Parameter::as_bool_array();
  ppuVar40 = (undefined **)"Teleop mode set to ";
  if (this_00 != pvVar12) {
    __src = *(undefined ***)pvVar12;
    ppuVar40 = *(undefined ***)(pvVar12 + 0x10);
    pvVar34 = *(void **)(this + 0x2d28);
    sVar35 = (long)ppuVar40 - (long)__src;
    uVar38 = (ulong)*(uint *)(pvVar12 + 0x18);
    if ((ulong)((*(long *)(this + 0x2d48) - (long)pvVar34) * 8) < uVar38 + sVar35 * 8) {
      std::_Bvector_base<std::allocator<bool>>::_M_deallocate
                ((_Bvector_base<std::allocator<bool>> *)this_00);
      uVar38 = (ulong)*(uint *)(pvVar12 + 0x18);
      __src = *(undefined ***)pvVar12;
      ppuVar40 = *(undefined ***)(pvVar12 + 0x10);
      sVar35 = (long)ppuVar40 - (long)__src;
      uVar29 = uVar38 + sVar35 * 8;
      if (uVar29 != 0) {
        std::vector<bool,std::allocator<bool>>::_M_initialize(this_00,uVar29);
        __src = *(undefined ***)pvVar12;
        ppuVar40 = *(undefined ***)(pvVar12 + 0x10);
        uVar38 = (ulong)*(uint *)(pvVar12 + 0x18);
        sVar35 = (long)ppuVar40 - (long)__src;
        pvVar34 = *(void **)(this + 0x2d28);
        goto LAB_001b5e6c;
      }
      pvVar34 = *(void **)(this + 0x2d28);
      if (__src != ppuVar40) goto LAB_001b5e74;
    }
    else {
LAB_001b5e6c:
      if (__src != ppuVar40) {
LAB_001b5e74:
        pvVar34 = memmove(pvVar34,__src,sVar35);
      }
    }
    local_b50 = (undefined1  [8])((long)pvVar34 + sVar35);
    uVar29 = 0;
    uVar7 = 0;
    for (; uVar38 != 0; uVar38 = uVar38 - 1) {
      while( true ) {
        uVar24 = 1L << (uVar29 & 0x3f);
        uVar1 = *(ulong *)local_b50 & (uVar24 ^ 0xffffffffffffffff);
        if ((uVar24 & (ulong)*ppuVar40) != 0) {
          uVar1 = *(ulong *)local_b50 | uVar24;
        }
        *(ulong *)local_b50 = uVar1;
        if ((int)uVar29 != 0x3f) break;
        ppuVar40 = ppuVar40 + 1;
        local_b50 = (undefined1  [8])((long)local_b50 + 8);
        uVar38 = uVar38 - 1;
        uVar29 = 0;
        uVar7 = 0;
        if (uVar38 == 0) goto LAB_001b5ee8;
      }
      uVar7 = (int)uVar29 + 1;
      uVar29 = (ulong)uVar7;
    }
LAB_001b5ee8:
    p_Stack_b48 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)CONCAT44(p_Stack_b48._4_4_,uVar7);
    *(undefined1 (*) [8])(this + 0x2d38) = local_b50;
    *(uint *)(this + 0x2d40) = uVar7;
  }
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  paVar28 = *(allocator **)(this + 0x2d28);
  if ((ulong)*(uint *)(this + 0x2d40) + (*(long *)(this + 0x2d38) - (long)paVar28) * 8 != 2) {
    this_01 = (invalid_argument *)__cxa_allocate_exception(0x10);
    std::invalid_argument::invalid_argument
              (this_01,"absolute_hand_hook_relative_to_torso requires [left, right]");
                    /* WARNING: Subroutine does not return */
    __cxa_throw(this_01,&std::invalid_argument::typeinfo,std::invalid_argument::~invalid_argument);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"body_pose_mode_service",paVar28);
  rclcpp::Node::get_parameter((string *)this);
  rclcpp::Parameter::as_string_abi_cxx11_();
  std::__cxx11::string::_M_assign((string *)(this + 0x3050));
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"body_pose_mode_topic",paVar28);
  rclcpp::Node::get_parameter((string *)this);
  rclcpp::Parameter::as_string_abi_cxx11_();
  std::__cxx11::string::_M_assign((string *)(this + 0x3070));
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"torso_frame_name",paVar28);
  rclcpp::Node::get_parameter((string *)this);
  rclcpp::Parameter::as_string_abi_cxx11_();
  std::__cxx11::string::_M_assign((string *)(this + 0x3090));
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"neck_mode_default",paVar28);
  rclcpp::Node::get_parameter((string *)this);
  cVar5 = rclcpp::Parameter::as_bool();
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>((string *)&local_810,"body_pose_mode",paVar28);
  rclcpp::Node::get_parameter((string *)this);
  uVar7 = rclcpp::Parameter::as_int();
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  uVar8 = 1;
  if ((cVar5 == '\0') && (uVar8 = uVar7, 1 < uVar7)) {
    uVar8 = 0;
  }
  *(uint *)(this + 0x300c) = uVar8;
  std::__cxx11::string::string<std::allocator<char>>((string *)&local_810,"teleop_mode",paVar28);
  rclcpp::Node::get_parameter((string *)this);
  uVar7 = rclcpp::Parameter::as_int();
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  if (3 < uVar7) {
    uVar7 = 0;
  }
  *(uint *)(this + 0x3008) = uVar7;
  std::__cxx11::string::string<std::allocator<char>>((string *)&local_810,"body_joint_num",paVar28);
  rclcpp::Node::get_parameter((string *)this);
  uVar6 = rclcpp::Parameter::as_int();
  *(undefined4 *)(this + 0x2f40) = uVar6;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>((string *)&local_810,"head_joint_num",paVar28);
  rclcpp::Node::get_parameter((string *)this);
  uVar6 = rclcpp::Parameter::as_int();
  *(undefined4 *)(this + 0x2f44) = uVar6;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"visual_debug_rate_hz",paVar28);
  rclcpp::Node::get_parameter((string *)this);
  dVar41 = (double)rclcpp::Parameter::as_double();
  if (dVar41 <= 0.0) {
    dVar41 = 0.0;
  }
  *(double *)(this + 0x3a8) = dVar41;
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>((string *)&local_810,"elbow_ref_dir",paVar28);
  rclcpp::Node::get_parameter((string *)this);
  plVar13 = (long *)rclcpp::Parameter::as_double_array();
  pvVar34 = (void *)*plVar13;
  pvVar14 = (void *)plVar13[1];
  paVar30 = (allocator *)((long)pvVar14 - (long)pvVar34);
  paVar28 = paVar30;
  if (paVar30 == (allocator *)0x0) {
    local_1048 = (string *)0x0;
    __n = paVar30;
LAB_001b628c:
    if (pvVar34 != pvVar14) {
      paVar28 = __n;
      memmove(local_1048,pvVar34,(size_t)__n);
    }
    rclcpp::Parameter::~Parameter((Parameter *)local_410);
    if (local_810 != &local_800) {
      operator_delete(local_810,local_800 + 1);
    }
    ppuVar40 = &PTR__QOSEventHandler_0021b000;
    if (__n == (allocator *)0x18) {
      if (g_rcutils_logging_initialized == '\0') goto LAB_001b8710;
      goto LAB_001b7e24;
    }
    if ((g_rcutils_logging_initialized == '\0') &&
       (iVar9 = rcutils_logging_initialize(), iVar9 != 0)) {
      fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_teleop/src/IK_node.cpp:206] error initializing logging: "
             ,1,0x83,_stderr);
      rcutils_get_error_string((string *)&local_810);
      rcutils_get_error_string((NodeOptions *)local_410);
      sVar35 = strlen((char *)local_410);
      fwrite((string *)&local_810,1,sVar35,_stderr);
      paVar28 = (allocator *)0x1;
      fwrite("\n",1,1,_stderr);
      rcutils_reset_error();
    }
    rclcpp::Node::get_logger();
    uVar38 = 0;
    if (local_b50 != (undefined1  [8])0x0) {
      uVar38 = *(ulong *)local_b50;
    }
    cVar5 = rcutils_logging_logger_is_enabled_for(uVar38,0x1e);
    if (p_Stack_b48 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b48);
    }
    if (cVar5 == '\0') goto LAB_001b6310;
    rclcpp::Node::get_logger();
    paVar28 = (allocator *)0x0;
    if (local_b50 != (undefined1  [8])0x0) {
      paVar28 = *(allocator **)local_b50;
    }
    rcutils_log(&Pilot_arm_node()::__rcutils_logging_location,0x1e,paVar28,
                "ref_dir size != 3, using default");
  }
  else {
    if (paVar30 < (allocator *)0x7ffffffffffffff9) {
      local_1048 = operator_new((ulong)paVar30);
      pvVar34 = (void *)*plVar13;
      pvVar14 = (void *)plVar13[1];
      __n = (allocator *)((long)pvVar14 - (long)pvVar34);
      goto LAB_001b628c;
    }
    if (-1 < (long)paVar30) {
                    /* WARNING: Subroutine does not return */
      std::__throw_bad_alloc();
    }
    std::__throw_bad_array_new_length();
LAB_001b8710:
    iVar9 = rcutils_logging_initialize();
    if (iVar9 != 0) {
      fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_teleop/src/IK_node.cpp:202] error initializing logging: "
             ,1,0x83,_stderr);
      rcutils_get_error_string((string *)&local_810);
      rcutils_get_error_string((NodeOptions *)local_410);
      sVar35 = strlen((char *)local_410);
      fwrite((string *)&local_810,1,sVar35,_stderr);
      paVar28 = (allocator *)0x1;
      fwrite("\n",1,1,_stderr);
      rcutils_reset_error();
    }
LAB_001b7e24:
    rclcpp::Node::get_logger();
    uVar38 = 0;
    if (local_b50 != (undefined1  [8])0x0) {
      uVar38 = *(ulong *)local_b50;
    }
    cVar5 = rcutils_logging_logger_is_enabled_for(uVar38,0x14);
    if (p_Stack_b48 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b48);
    }
    if (cVar5 == '\0') goto LAB_001b6310;
    rclcpp::Node::get_logger();
    paVar28 = (allocator *)0x0;
    if (local_b50 != (undefined1  [8])0x0) {
      paVar28 = *(allocator **)local_b50;
    }
    rcutils_log(*(undefined8 *)local_1048,*(undefined8 *)(local_1048 + 8),
                *(undefined8 *)(local_1048 + 0x10),&Pilot_arm_node()::__rcutils_logging_location,
                0x14,paVar28,"ref_dir loaded: [%f, %f, %f]");
  }
  if (p_Stack_b48 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b48);
  }
LAB_001b6310:
  if ((*ppuVar40[0x1fb] == '\0') && (iVar9 = rcutils_logging_initialize(), iVar9 != 0)) {
    fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_teleop/src/IK_node.cpp:210] error initializing logging: "
           ,1,0x83,_stderr);
    rcutils_get_error_string((string *)&local_810);
    rcutils_get_error_string((NodeOptions *)local_410);
    sVar35 = strlen((char *)local_410);
    fwrite((string *)&local_810,1,sVar35,_stderr);
    paVar28 = (allocator *)0x1;
    fwrite("\n",1,1,_stderr);
    rcutils_reset_error();
  }
  rclcpp::Node::get_logger();
  uVar38 = 0;
  if (local_b50 != (undefined1  [8])0x0) {
    uVar38 = *(ulong *)local_b50;
  }
  cVar5 = rcutils_logging_logger_is_enabled_for(uVar38,0x14);
  if (p_Stack_b48 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b48);
  }
  if (cVar5 != '\0') {
    rclcpp::Node::get_logger();
    paVar28 = (allocator *)0x0;
    if (local_b50 != (undefined1  [8])0x0) {
      paVar28 = *(allocator **)local_b50;
    }
    rcutils_log(&Pilot_arm_node()::__rcutils_logging_location,0x14,paVar28,"left_base_name: %s",
                *(undefined8 *)(this + 0x848));
    if (p_Stack_b48 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b48);
    }
  }
  if ((*ppuVar40[0x1fb] == '\0') && (iVar9 = rcutils_logging_initialize(), iVar9 != 0)) {
    fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_teleop/src/IK_node.cpp:211] error initializing logging: "
           ,1,0x83,_stderr);
    rcutils_get_error_string((string *)&local_810);
    rcutils_get_error_string((NodeOptions *)local_410);
    sVar35 = strlen((char *)local_410);
    fwrite((string *)&local_810,1,sVar35,_stderr);
    paVar28 = (allocator *)0x1;
    fwrite("\n",1,1,_stderr);
    rcutils_reset_error();
  }
  rclcpp::Node::get_logger();
  uVar38 = 0;
  if (local_b50 != (undefined1  [8])0x0) {
    uVar38 = *(ulong *)local_b50;
  }
  cVar5 = rcutils_logging_logger_is_enabled_for(uVar38,0x14);
  if (p_Stack_b48 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b48);
  }
  if (cVar5 != '\0') {
    rclcpp::Node::get_logger();
    paVar28 = (allocator *)0x0;
    if (local_b50 != (undefined1  [8])0x0) {
      paVar28 = *(allocator **)local_b50;
    }
    rcutils_log(&Pilot_arm_node()::__rcutils_logging_location,0x14,paVar28,"right_base_name: %s",
                *(undefined8 *)(this + 0x868));
    if (p_Stack_b48 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b48);
    }
  }
  if ((*ppuVar40[0x1fb] == '\0') && (iVar9 = rcutils_logging_initialize(), iVar9 != 0)) {
    fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_teleop/src/IK_node.cpp:212] error initializing logging: "
           ,1,0x83,_stderr);
    rcutils_get_error_string((string *)&local_810);
    rcutils_get_error_string((NodeOptions *)local_410);
    sVar35 = strlen((char *)local_410);
    fwrite((string *)&local_810,1,sVar35,_stderr);
    paVar28 = (allocator *)0x1;
    fwrite("\n",1,1,_stderr);
    rcutils_reset_error();
  }
  rclcpp::Node::get_logger();
  uVar38 = 0;
  if (local_b50 != (undefined1  [8])0x0) {
    uVar38 = *(ulong *)local_b50;
  }
  cVar5 = rcutils_logging_logger_is_enabled_for(uVar38,0x14);
  if (p_Stack_b48 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b48);
  }
  if (cVar5 != '\0') {
    rclcpp::Node::get_logger();
    paVar28 = (allocator *)0x0;
    if (local_b50 != (undefined1  [8])0x0) {
      paVar28 = *(allocator **)local_b50;
    }
    rcutils_log(&Pilot_arm_node()::__rcutils_logging_location,0x14,paVar28,"eef_name_left: %s",
                *(undefined8 *)(this + 0x7e8));
    if (p_Stack_b48 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b48);
    }
  }
  if ((*ppuVar40[0x1fb] == '\0') && (iVar9 = rcutils_logging_initialize(), iVar9 != 0)) {
    fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_teleop/src/IK_node.cpp:213] error initializing logging: "
           ,1,0x83,_stderr);
    rcutils_get_error_string((string *)&local_810);
    rcutils_get_error_string((NodeOptions *)local_410);
    sVar35 = strlen((char *)local_410);
    fwrite((string *)&local_810,1,sVar35,_stderr);
    paVar28 = (allocator *)0x1;
    fwrite("\n",1,1,_stderr);
    rcutils_reset_error();
  }
  rclcpp::Node::get_logger();
  uVar38 = 0;
  if (local_b50 != (undefined1  [8])0x0) {
    uVar38 = *(ulong *)local_b50;
  }
  cVar5 = rcutils_logging_logger_is_enabled_for(uVar38,0x14);
  if (p_Stack_b48 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b48);
  }
  if (cVar5 != '\0') {
    rclcpp::Node::get_logger();
    paVar28 = (allocator *)0x0;
    if (local_b50 != (undefined1  [8])0x0) {
      paVar28 = *(allocator **)local_b50;
    }
    rcutils_log(&Pilot_arm_node()::__rcutils_logging_location,0x14,paVar28,"eef_name_right: %s",
                *(undefined8 *)(this + 0x808));
    if (p_Stack_b48 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b48);
    }
  }
  if ((*ppuVar40[0x1fb] == '\0') && (iVar9 = rcutils_logging_initialize(), iVar9 != 0)) {
    fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_teleop/src/IK_node.cpp:214] error initializing logging: "
           ,1,0x83,_stderr);
    rcutils_get_error_string((string *)&local_810);
    rcutils_get_error_string((NodeOptions *)local_410);
    sVar35 = strlen((char *)local_410);
    fwrite((string *)&local_810,1,sVar35,_stderr);
    paVar28 = (allocator *)0x1;
    fwrite("\n",1,1,_stderr);
    rcutils_reset_error();
  }
  rclcpp::Node::get_logger();
  uVar38 = 0;
  if (local_b50 != (undefined1  [8])0x0) {
    uVar38 = *(ulong *)local_b50;
  }
  cVar5 = rcutils_logging_logger_is_enabled_for(uVar38,0x14);
  if (p_Stack_b48 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b48);
  }
  if (cVar5 != '\0') {
    rclcpp::Node::get_logger();
    paVar28 = (allocator *)0x0;
    if (local_b50 != (undefined1  [8])0x0) {
      paVar28 = *(allocator **)local_b50;
    }
    rcutils_log(&Pilot_arm_node()::__rcutils_logging_location,0x14,paVar28,"ik_request_topic: %s",
                *(undefined8 *)(this + 0x8a8));
    if (p_Stack_b48 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b48);
    }
  }
  if ((*ppuVar40[0x1fb] == '\0') && (iVar9 = rcutils_logging_initialize(), iVar9 != 0)) {
    fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_teleop/src/IK_node.cpp:215] error initializing logging: "
           ,1,0x83,_stderr);
    rcutils_get_error_string((string *)&local_810);
    rcutils_get_error_string((NodeOptions *)local_410);
    sVar35 = strlen((char *)local_410);
    fwrite((string *)&local_810,1,sVar35,_stderr);
    paVar28 = (allocator *)0x1;
    fwrite("\n",1,1,_stderr);
    rcutils_reset_error();
  }
  rclcpp::Node::get_logger();
  uVar38 = 0;
  if (local_b50 != (undefined1  [8])0x0) {
    uVar38 = *(ulong *)local_b50;
  }
  cVar5 = rcutils_logging_logger_is_enabled_for(uVar38,0x14);
  if (p_Stack_b48 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b48);
  }
  if (cVar5 != '\0') {
    rclcpp::Node::get_logger();
    paVar28 = (allocator *)0x0;
    if (local_b50 != (undefined1  [8])0x0) {
      paVar28 = *(allocator **)local_b50;
    }
    rcutils_log(&Pilot_arm_node()::__rcutils_logging_location,0x14,paVar28,"ik_request_frame: %s",
                *(undefined8 *)(this + 0x8c8));
    if (p_Stack_b48 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b48);
    }
  }
  if ((*ppuVar40[0x1fb] == '\0') && (iVar9 = rcutils_logging_initialize(), iVar9 != 0)) {
    fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_teleop/src/IK_node.cpp:216] error initializing logging: "
           ,1,0x83,_stderr);
    rcutils_get_error_string((string *)&local_810);
    rcutils_get_error_string((NodeOptions *)local_410);
    sVar35 = strlen((char *)local_410);
    fwrite((string *)&local_810,1,sVar35,_stderr);
    paVar28 = (allocator *)0x1;
    fwrite("\n",1,1,_stderr);
    rcutils_reset_error();
  }
  rclcpp::Node::get_logger();
  uVar38 = 0;
  if (local_b50 != (undefined1  [8])0x0) {
    uVar38 = *(ulong *)local_b50;
  }
  cVar5 = rcutils_logging_logger_is_enabled_for(uVar38,0x14);
  if (p_Stack_b48 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b48);
  }
  if (cVar5 != '\0') {
    rclcpp::Node::get_logger();
    paVar28 = (allocator *)0x0;
    if (local_b50 != (undefined1  [8])0x0) {
      paVar28 = *(allocator **)local_b50;
    }
    pcVar2 = "enabled";
    if (this[0x2d22] == (Pilot_arm_node)0x0) {
      pcVar2 = "disabled";
    }
    rcutils_log(&Pilot_arm_node()::__rcutils_logging_location,0x14,paVar28,
                "VR connection gate: %s (topic: %s)",pcVar2,*(undefined8 *)(this + 0x8e8));
    if (p_Stack_b48 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b48);
    }
  }
  if ((*ppuVar40[0x1fb] == '\0') && (iVar9 = rcutils_logging_initialize(), iVar9 != 0)) {
    fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_teleop/src/IK_node.cpp:220] error initializing logging: "
           ,1,0x83,_stderr);
    rcutils_get_error_string((string *)&local_810);
    rcutils_get_error_string((NodeOptions *)local_410);
    sVar35 = strlen((char *)local_410);
    fwrite((string *)&local_810,1,sVar35,_stderr);
    paVar28 = (allocator *)0x1;
    fwrite("\n",1,1,_stderr);
    rcutils_reset_error();
  }
  rclcpp::Node::get_logger();
  uVar38 = 0;
  if (local_b50 != (undefined1  [8])0x0) {
    uVar38 = *(ulong *)local_b50;
  }
  cVar5 = rcutils_logging_logger_is_enabled_for(uVar38,0x14);
  if (p_Stack_b48 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b48);
  }
  if (cVar5 != '\0') {
    rclcpp::Node::get_logger();
    paVar28 = (allocator *)0x0;
    if (local_b50 != (undefined1  [8])0x0) {
      paVar28 = *(allocator **)local_b50;
    }
    pcVar2 = "enabled";
    if (this[0x2db8] == (Pilot_arm_node)0x0) {
      pcVar2 = "disabled";
    }
    rcutils_log(&Pilot_arm_node()::__rcutils_logging_location,0x14,paVar28,
                "incremental hand targets: %s",pcVar2);
    if (p_Stack_b48 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b48);
    }
  }
  if ((*ppuVar40[0x1fb] == '\0') && (iVar9 = rcutils_logging_initialize(), iVar9 != 0)) {
    fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_teleop/src/IK_node.cpp:223] error initializing logging: "
           ,1,0x83,_stderr);
    rcutils_get_error_string((string *)&local_810);
    rcutils_get_error_string((NodeOptions *)local_410);
    sVar35 = strlen((char *)local_410);
    fwrite((string *)&local_810,1,sVar35,_stderr);
    paVar28 = (allocator *)0x1;
    fwrite("\n",1,1,_stderr);
    rcutils_reset_error();
  }
  rclcpp::Node::get_logger();
  uVar38 = 0;
  if (local_b50 != (undefined1  [8])0x0) {
    uVar38 = *(ulong *)local_b50;
  }
  cVar5 = rcutils_logging_logger_is_enabled_for(uVar38,0x14);
  if (p_Stack_b48 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b48);
  }
  if (cVar5 != '\0') {
    rclcpp::Node::get_logger();
    paVar28 = (allocator *)0x0;
    if (local_b50 != (undefined1  [8])0x0) {
      paVar28 = *(allocator **)local_b50;
    }
    pcVar2 = "neck_head_pose";
    if (*(int *)(this + 0x300c) != 1) {
      pcVar2 = "skeleton";
    }
    rcutils_log(&Pilot_arm_node()::__rcutils_logging_location,0x14,paVar28,"body pose mode: %s",
                pcVar2);
    if (p_Stack_b48 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b48);
    }
  }
  std::__cxx11::string::string<std::allocator<char>>((string *)&local_810,"mjcf_file",paVar28);
  rclcpp::Node::get_parameter((string *)this);
  rclcpp::Parameter::as_string_abi_cxx11_();
  std::__cxx11::string::_M_assign(psVar22);
  rclcpp::Parameter::~Parameter((Parameter *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::filesystem::__cxx11::path::path<std::__cxx11::string,std::filesystem::__cxx11::path>
            ((path *)local_410,psVar22,2);
  cVar5 = std::filesystem::__cxx11::path::has_root_directory();
  std::filesystem::__cxx11::path::~path((path *)local_410);
  if (cVar5 == '\0') {
    std::operator+((string *)local_af0,"/mjcf/");
    puVar15 = (undefined8 *)
              std::__cxx11::string::_M_append((char *)local_410,*(ulong *)(this + 0x888));
    if ((long *)*puVar15 == puVar15 + 2) {
      local_800 = puVar15[2];
      uStack_7f8 = puVar15[3];
      local_810 = &local_800;
    }
    else {
      local_800 = puVar15[2];
      local_810 = (long *)*puVar15;
    }
    local_808 = puVar15[1];
    *puVar15 = puVar15 + 2;
    puVar15[1] = 0;
    *(undefined1 *)(puVar15 + 2) = 0;
    std::__cxx11::string::operator=(psVar22,(string *)&local_810);
    if (local_810 != &local_800) {
      operator_delete(local_810,local_800 + 1);
    }
    if (local_410[0] != local_400) {
      operator_delete(local_410[0],local_400[0] + 1);
    }
  }
  rclcpp::Node::get_clock();
  p_Stack_b48 = p_Stack_c08;
  local_b50 = (undefined1  [8])local_c10;
  p_Stack_c08 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_c10 = 0;
  p_Stack_ba8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_bb0 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  pBVar16 = operator_new(0x268);
  tf2_ros::Buffer::Buffer
            (pBVar16,(vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> *)local_b50,
             10000000000,(vector *)&local_bb0);
  if (p_Stack_ba8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_ba8);
  }
  if (p_Stack_b48 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b48);
  }
  plVar13 = *(long **)(this + 0x390);
  *(Buffer **)(this + 0x390) = pBVar16;
  if (plVar13 != (long *)0x0) {
    (**(code **)(*plVar13 + 0x28))();
  }
  if (p_Stack_c08 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_c08);
  }
  lVar39 = *(long *)(this + 0x390);
  puVar15 = operator_new(0xa8);
  puVar15[1] = 0x100000001;
  *puVar15 = &PTR___Sp_counted_ptr_inplace_002153b8;
  tf2_ros::TransformListener::TransformListener
            ((TransformListener *)(puVar15 + 2),(BufferCore *)(lVar39 + 0x10),true);
  p_Var17 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x388);
  *(TransformListener **)(this + 0x380) = (TransformListener *)(puVar15 + 2);
  *(undefined8 **)(this + 0x388) = puVar15;
  if (p_Var17 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var17);
  }
  _local_b50 = rclcpp::QoSInitialization::from_rmw((rmw_qos_profile_s *)rmw_qos_profile_sensor_data)
  ;
  this_02 = aSStack_cc0;
  rclcpp::SensorDataQoS::SensorDataQoS(this_02,(QoSInitialization *)local_b50);
  rclcpp::KeepLast::KeepLast(aKStack_d68,1);
  rclcpp::QoS::QoS(aQStack_c68,(QoSInitialization *)aKStack_d68,
                   (rmw_qos_profile_s *)rmw_qos_profile_default);
  rclcpp::QoS::best_effort();
  rclcpp::QoS::durability_volatile();
  rclcpp::KeepLast::KeepLast(aKStack_d58,1);
  puVar31 = rmw_qos_profile_default;
  rclcpp::QoS::QoS((QoS *)&local_c10,(QoSInitialization *)aKStack_d58,
                   (rmw_qos_profile_s *)rmw_qos_profile_default);
  rclcpp::QoS::best_effort();
  rclcpp::QoS::durability_volatile();
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"info/joint_feedback",(allocator *)puVar31);
  local_b50 = (undefined1  [8])joint_feedback_callback;
  p_Stack_b48 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_b40 = this;
  rclcpp::SubscriptionOptionsBase::SubscriptionOptionsBase((SubscriptionOptionsBase *)local_410);
  uStack_298 = 0;
  local_2a0 = 0;
  uStack_288 = 0;
  local_290 = 0;
  uStack_278 = 0;
  local_280 = 0;
  p_Var17 = operator_new(0x18);
  *(undefined ***)p_Var17 = &PTR___Sp_counted_ptr_inplace_00215428;
  *(undefined8 *)(p_Var17 + 8) = 0x100000001;
  local_bb0 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = operator_new(0x90);
  *(undefined8 *)(p_Var18 + 8) = 0x100000001;
  *(undefined ***)p_Var18 = &PTR___Sp_counted_ptr_inplace_00215460;
  *(undefined ***)(p_Var18 + 0x10) = &PTR__MessageMemoryStrategy_00214bd8;
  *(undefined8 *)(p_Var18 + 0x18) = 0;
  *(undefined8 *)(p_Var18 + 0x20) = 0;
  *(undefined8 *)(p_Var18 + 0x38) = 0;
  *(undefined8 *)(p_Var18 + 0x30) = 0;
  *(undefined8 *)(p_Var18 + 0x50) = 0;
  *(undefined8 *)(p_Var18 + 0x48) = 0;
  *(undefined8 *)(p_Var18 + 0x60) = 0;
  puVar15 = operator_new(0x18);
  p_Var19 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var18 + 0x20);
  puVar15[1] = 0x100000001;
  *puVar15 = &PTR___Sp_counted_ptr_inplace_00215ce8;
  *(undefined8 **)(p_Var18 + 0x18) = puVar15 + 2;
  *(undefined8 **)(p_Var18 + 0x20) = puVar15;
  if (p_Var19 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var19);
  }
  puVar15 = operator_new(0x18);
  p_Var19 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var18 + 0x38);
  puVar15[1] = 0x100000001;
  *puVar15 = &PTR___Sp_counted_ptr_inplace_00215d20;
  *(undefined8 **)(p_Var18 + 0x30) = puVar15 + 2;
  *(undefined8 **)(p_Var18 + 0x38) = puVar15;
  if (p_Var19 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var19);
  }
  puVar15 = operator_new(0x18);
  p_Var19 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var18 + 0x50);
  puVar15[1] = 0x100000001;
  *puVar15 = &PTR___Sp_counted_ptr_inplace_00215d58;
  *(undefined8 **)(p_Var18 + 0x48) = puVar15 + 2;
  *(undefined8 **)(p_Var18 + 0x50) = puVar15;
  if (p_Var19 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var19);
  }
  rcutils_get_default_allocator(&local_f20);
  *(undefined8 *)(p_Var18 + 0x88) = local_f00;
  *(undefined8 *)(p_Var18 + 0x70) = uStack_f18;
  *(undefined8 *)(p_Var18 + 0x68) = local_f20;
  *(undefined8 *)(p_Var18 + 0x80) = uStack_f08;
  *(undefined8 *)(p_Var18 + 0x78) = uStack_f10;
  std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var17);
  pSVar32 = this_02;
  local_bb0 = p_Var18 + 0x10;
  p_Stack_ba8 = p_Var18;
  rclcpp::Node::
  create_subscription<marvin_msgs::msg::Jointfeedback_<std::allocator<void>>,std::_Bind<void(Pilot_arm_node::*(Pilot_arm_node*,std::_Placeholder<1>))(std::shared_ptr<marvin_msgs::msg::Jointfeedback_<std::allocator<void>>>)>,std::allocator<void>,rclcpp::Subscription<marvin_msgs::msg::Jointfeedback_<std::allocator<void>>,std::allocator<void>,marvin_msgs::msg::Jointfeedback_<std::allocator<void>>,marvin_msgs::msg::Jointfeedback_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<marvin_msgs::msg::Jointfeedback_<std::allocator<void>>,std::allocator<void>>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<marvin_msgs::msg::Jointfeedback_<std::allocator<void>>,std::allocator<void>>>
            (&local_ee0,this,(string *)&local_810,this_02,
             (vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> *)local_b50,
             (NodeOptions *)local_410,(vector *)&local_bb0);
  p_Var17 = p_Stack_ed8;
  uVar23 = local_ee0;
  local_ee0 = 0;
  p_Stack_ed8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x27f8);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x27f8) = p_Var17;
  *(undefined8 *)(this + 0x27f0) = uVar23;
  if ((p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18),
     p_Stack_ed8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_ed8);
  }
  if (p_Stack_ba8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_ba8);
  }
  rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void>>::~SubscriptionOptionsWithAllocator
            ((SubscriptionOptionsWithAllocator<std::allocator<void>> *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"control/eef_cmd_A",(allocator *)pSVar32);
  rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)local_410);
  uStack_320 = 0;
  local_328 = 0;
  uStack_310 = 0;
  local_318 = 0;
  uStack_300 = 0;
  local_308 = 0;
  pQVar21 = aQStack_c68;
  rclcpp::Node::
  create_publisher<geometry_msgs::msg::PoseStamped_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<geometry_msgs::msg::PoseStamped_<std::allocator<void>>,std::allocator<void>>>
            ((string *)this,(QoS *)&local_810,(PublisherOptionsWithAllocator *)aQStack_c68);
  p_Var17 = p_Stack_ec8;
  uVar23 = local_ed0;
  local_ed0 = 0;
  p_Stack_ec8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x2838);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x2838) = p_Var17;
  *(undefined8 *)(this + 0x2830) = uVar23;
  if ((p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18),
     p_Stack_ec8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_ec8);
  }
  rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
            ((PublisherOptionsWithAllocator<std::allocator<void>> *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"control/eef_cmd_B",(allocator *)pQVar21);
  rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)local_410);
  uStack_320 = 0;
  local_328 = 0;
  uStack_310 = 0;
  local_318 = 0;
  uStack_300 = 0;
  local_308 = 0;
  pQVar21 = aQStack_c68;
  rclcpp::Node::
  create_publisher<geometry_msgs::msg::PoseStamped_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<geometry_msgs::msg::PoseStamped_<std::allocator<void>>,std::allocator<void>>>
            ((string *)this,(QoS *)&local_810,(PublisherOptionsWithAllocator *)aQStack_c68);
  p_Var17 = p_Stack_eb8;
  uVar23 = local_ec0;
  local_ec0 = 0;
  p_Stack_eb8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x2848);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x2848) = p_Var17;
  *(undefined8 *)(this + 0x2840) = uVar23;
  if ((p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18),
     p_Stack_eb8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_eb8);
  }
  rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
            ((PublisherOptionsWithAllocator<std::allocator<void>> *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"control/target_poseL",(allocator *)pQVar21);
  local_b50 = (undefined1  [8])pose_callbackL;
  p_Stack_b48 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_b40 = this;
  rclcpp::SubscriptionOptionsBase::SubscriptionOptionsBase((SubscriptionOptionsBase *)local_410);
  uStack_298 = 0;
  local_2a0 = 0;
  uStack_288 = 0;
  local_290 = 0;
  uStack_278 = 0;
  local_280 = 0;
  p_Var17 = operator_new(0x18);
  *(undefined ***)p_Var17 = &PTR___Sp_counted_ptr_inplace_00215428;
  *(undefined8 *)(p_Var17 + 8) = 0x100000001;
  local_bb0 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = operator_new(0x90);
  *(undefined8 *)(p_Var18 + 8) = 0x100000001;
  *(undefined ***)p_Var18 = &PTR___Sp_counted_ptr_inplace_00215498;
  *(undefined ***)(p_Var18 + 0x10) = &PTR__MessageMemoryStrategy_00214d78;
  *(undefined8 *)(p_Var18 + 0x18) = 0;
  *(undefined8 *)(p_Var18 + 0x20) = 0;
  *(undefined8 *)(p_Var18 + 0x38) = 0;
  *(undefined8 *)(p_Var18 + 0x30) = 0;
  *(undefined8 *)(p_Var18 + 0x50) = 0;
  *(undefined8 *)(p_Var18 + 0x48) = 0;
  *(undefined8 *)(p_Var18 + 0x60) = 0;
  puVar15 = operator_new(0x18);
  p_Var19 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var18 + 0x20);
  puVar15[1] = 0x100000001;
  *puVar15 = &PTR___Sp_counted_ptr_inplace_00215d90;
  *(undefined8 **)(p_Var18 + 0x18) = puVar15 + 2;
  *(undefined8 **)(p_Var18 + 0x20) = puVar15;
  if (p_Var19 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var19);
  }
  puVar15 = operator_new(0x18);
  p_Var19 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var18 + 0x38);
  puVar15[1] = 0x100000001;
  *puVar15 = &PTR___Sp_counted_ptr_inplace_00215d20;
  *(undefined8 **)(p_Var18 + 0x30) = puVar15 + 2;
  *(undefined8 **)(p_Var18 + 0x38) = puVar15;
  if (p_Var19 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var19);
  }
  puVar15 = operator_new(0x18);
  p_Var19 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var18 + 0x50);
  puVar15[1] = 0x100000001;
  *puVar15 = &PTR___Sp_counted_ptr_inplace_00215d58;
  *(undefined8 **)(p_Var18 + 0x48) = puVar15 + 2;
  *(undefined8 **)(p_Var18 + 0x50) = puVar15;
  if (p_Var19 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var19);
  }
  rcutils_get_default_allocator(&local_f20);
  *(undefined8 *)(p_Var18 + 0x88) = local_f00;
  *(undefined8 *)(p_Var18 + 0x70) = uStack_f18;
  *(undefined8 *)(p_Var18 + 0x68) = local_f20;
  *(undefined8 *)(p_Var18 + 0x80) = uStack_f08;
  *(undefined8 *)(p_Var18 + 0x78) = uStack_f10;
  std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var17);
  pQVar21 = aQStack_c68;
  local_bb0 = p_Var18 + 0x10;
  p_Stack_ba8 = p_Var18;
  rclcpp::Node::
  create_subscription<geometry_msgs::msg::PoseStamped_<std::allocator<void>>,std::_Bind<void(Pilot_arm_node::*(Pilot_arm_node*,std::_Placeholder<1>))(std::shared_ptr<geometry_msgs::msg::PoseStamped_<std::allocator<void>>>)>,std::allocator<void>,rclcpp::Subscription<geometry_msgs::msg::PoseStamped_<std::allocator<void>>,std::allocator<void>,geometry_msgs::msg::PoseStamped_<std::allocator<void>>,geometry_msgs::msg::PoseStamped_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<geometry_msgs::msg::PoseStamped_<std::allocator<void>>,std::allocator<void>>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<geometry_msgs::msg::PoseStamped_<std::allocator<void>>,std::allocator<void>>>
            (&local_eb0,this,(string *)&local_810,aQStack_c68,
             (vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> *)local_b50,
             (NodeOptions *)local_410,(vector *)&local_bb0);
  p_Var17 = p_Stack_ea8;
  uVar23 = local_eb0;
  local_eb0 = 0;
  p_Stack_ea8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x2898);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x2898) = p_Var17;
  *(undefined8 *)(this + 0x2890) = uVar23;
  if ((p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18),
     p_Stack_ea8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_ea8);
  }
  if (p_Stack_ba8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_ba8);
  }
  rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void>>::~SubscriptionOptionsWithAllocator
            ((SubscriptionOptionsWithAllocator<std::allocator<void>> *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"control/target_poseR",(allocator *)pQVar21);
  local_b50 = (undefined1  [8])pose_callbackR;
  p_Stack_b48 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_b40 = this;
  rclcpp::SubscriptionOptionsBase::SubscriptionOptionsBase((SubscriptionOptionsBase *)local_410);
  uStack_298 = 0;
  local_2a0 = 0;
  uStack_288 = 0;
  local_290 = 0;
  uStack_278 = 0;
  local_280 = 0;
  p_Var17 = operator_new(0x18);
  *(undefined ***)p_Var17 = &PTR___Sp_counted_ptr_inplace_00215428;
  local_bb0 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  *(undefined8 *)(p_Var17 + 8) = 0x100000001;
  p_Var18 = operator_new(0x90);
  *(undefined8 *)(p_Var18 + 8) = 0x100000001;
  *(undefined ***)p_Var18 = &PTR___Sp_counted_ptr_inplace_00215498;
  *(undefined ***)(p_Var18 + 0x10) = &PTR__MessageMemoryStrategy_00214d78;
  *(undefined8 *)(p_Var18 + 0x18) = 0;
  *(undefined8 *)(p_Var18 + 0x20) = 0;
  *(undefined8 *)(p_Var18 + 0x38) = 0;
  *(undefined8 *)(p_Var18 + 0x30) = 0;
  *(undefined8 *)(p_Var18 + 0x50) = 0;
  *(undefined8 *)(p_Var18 + 0x48) = 0;
  *(undefined8 *)(p_Var18 + 0x60) = 0;
  puVar15 = operator_new(0x18);
  p_Var19 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var18 + 0x20);
  puVar15[1] = 0x100000001;
  *puVar15 = &PTR___Sp_counted_ptr_inplace_00215d90;
  *(undefined8 **)(p_Var18 + 0x18) = puVar15 + 2;
  *(undefined8 **)(p_Var18 + 0x20) = puVar15;
  if (p_Var19 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var19);
  }
  puVar15 = operator_new(0x18);
  p_Var19 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var18 + 0x38);
  puVar15[1] = 0x100000001;
  *puVar15 = &PTR___Sp_counted_ptr_inplace_00215d20;
  *(undefined8 **)(p_Var18 + 0x30) = puVar15 + 2;
  *(undefined8 **)(p_Var18 + 0x38) = puVar15;
  if (p_Var19 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var19);
  }
  puVar15 = operator_new(0x18);
  p_Var19 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var18 + 0x50);
  puVar15[1] = 0x100000001;
  *puVar15 = &PTR___Sp_counted_ptr_inplace_00215d58;
  *(undefined8 **)(p_Var18 + 0x48) = puVar15 + 2;
  *(undefined8 **)(p_Var18 + 0x50) = puVar15;
  if (p_Var19 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var19);
  }
  rcutils_get_default_allocator(&local_f20);
  *(undefined8 *)(p_Var18 + 0x88) = local_f00;
  *(undefined8 *)(p_Var18 + 0x70) = uStack_f18;
  *(undefined8 *)(p_Var18 + 0x68) = local_f20;
  *(undefined8 *)(p_Var18 + 0x80) = uStack_f08;
  *(undefined8 *)(p_Var18 + 0x78) = uStack_f10;
  std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var17);
  pQVar21 = aQStack_c68;
  local_bb0 = p_Var18 + 0x10;
  p_Stack_ba8 = p_Var18;
  rclcpp::Node::
  create_subscription<geometry_msgs::msg::PoseStamped_<std::allocator<void>>,std::_Bind<void(Pilot_arm_node::*(Pilot_arm_node*,std::_Placeholder<1>))(std::shared_ptr<geometry_msgs::msg::PoseStamped_<std::allocator<void>>>)>,std::allocator<void>,rclcpp::Subscription<geometry_msgs::msg::PoseStamped_<std::allocator<void>>,std::allocator<void>,geometry_msgs::msg::PoseStamped_<std::allocator<void>>,geometry_msgs::msg::PoseStamped_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<geometry_msgs::msg::PoseStamped_<std::allocator<void>>,std::allocator<void>>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<geometry_msgs::msg::PoseStamped_<std::allocator<void>>,std::allocator<void>>>
            (&local_ea0,this,(string *)&local_810,aQStack_c68,
             (vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> *)local_b50,
             (NodeOptions *)local_410,(vector *)&local_bb0);
  p_Var17 = p_Stack_e98;
  uVar23 = local_ea0;
  local_ea0 = 0;
  p_Stack_e98 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x28a8);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x28a8) = p_Var17;
  *(undefined8 *)(this + 0x28a0) = uVar23;
  if ((p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18),
     p_Stack_e98 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_e98);
  }
  if (p_Stack_ba8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_ba8);
  }
  rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void>>::~SubscriptionOptionsWithAllocator
            ((SubscriptionOptionsWithAllocator<std::allocator<void>> *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"control/enableL",(allocator *)pQVar21);
  local_b50 = (undefined1  [8])left_DS_callback;
  p_Stack_b48 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_b40 = this;
  pMVar20 = (MessageMemoryStrategy<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>>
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
  create_default(pMVar20);
  pQVar21 = aQStack_c68;
  rclcpp::Node::
  create_subscription<std_msgs::msg::Bool_<std::allocator<void>>,std::_Bind<void(Pilot_arm_node::*(Pilot_arm_node*,std::_Placeholder<1>))(std::shared_ptr<std_msgs::msg::Bool_<std::allocator<void>>>)>,std::allocator<void>,rclcpp::Subscription<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>,std_msgs::msg::Bool_<std::allocator<void>>,std_msgs::msg::Bool_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>>>
            (&local_e90,this,(string *)&local_810,aQStack_c68,
             (vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> *)local_b50,
             (NodeOptions *)local_410,(vector *)&local_bb0);
  p_Var17 = p_Stack_e88;
  uVar23 = local_e90;
  local_e90 = 0;
  p_Stack_e88 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x2808);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x2808) = p_Var17;
  *(undefined8 *)(this + 0x2800) = uVar23;
  if ((p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18),
     p_Stack_e88 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_e88);
  }
  if (p_Stack_ba8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_ba8);
  }
  rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void>>::~SubscriptionOptionsWithAllocator
            ((SubscriptionOptionsWithAllocator<std::allocator<void>> *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"control/enableR",(allocator *)pQVar21);
  local_b50 = (undefined1  [8])right_DS_callback;
  p_Stack_b48 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_b40 = this;
  pMVar20 = (MessageMemoryStrategy<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>>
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
  create_default(pMVar20);
  pQVar21 = aQStack_c68;
  rclcpp::Node::
  create_subscription<std_msgs::msg::Bool_<std::allocator<void>>,std::_Bind<void(Pilot_arm_node::*(Pilot_arm_node*,std::_Placeholder<1>))(std::shared_ptr<std_msgs::msg::Bool_<std::allocator<void>>>)>,std::allocator<void>,rclcpp::Subscription<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>,std_msgs::msg::Bool_<std::allocator<void>>,std_msgs::msg::Bool_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>>>
            (&local_e80,this,(string *)&local_810,aQStack_c68,
             (vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> *)local_b50,
             (NodeOptions *)local_410,(vector *)&local_bb0);
  p_Var17 = p_Stack_e78;
  uVar23 = local_e80;
  local_e80 = 0;
  p_Stack_e78 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x2818);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x2818) = p_Var17;
  *(undefined8 *)(this + 0x2810) = uVar23;
  if ((p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18),
     p_Stack_e78 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_e78);
  }
  if (p_Stack_ba8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_ba8);
  }
  rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void>>::~SubscriptionOptionsWithAllocator
            ((SubscriptionOptionsWithAllocator<std::allocator<void>> *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"control/vr_body",(allocator *)pQVar21);
  local_b50 = (undefined1  [8])vr_body_callback;
  p_Stack_b48 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_b40 = this;
  rclcpp::SubscriptionOptionsBase::SubscriptionOptionsBase((SubscriptionOptionsBase *)local_410);
  uStack_298 = 0;
  local_2a0 = 0;
  uStack_288 = 0;
  local_290 = 0;
  uStack_278 = 0;
  local_280 = 0;
  p_Var17 = operator_new(0x18);
  *(undefined ***)p_Var17 = &PTR___Sp_counted_ptr_inplace_00215428;
  local_bb0 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  *(undefined8 *)(p_Var17 + 8) = 0x100000001;
  p_Var18 = operator_new(0x90);
  *(undefined8 *)(p_Var18 + 8) = 0x100000001;
  *(undefined ***)p_Var18 = &PTR___Sp_counted_ptr_inplace_00215508;
  *(undefined ***)(p_Var18 + 0x10) = &PTR__MessageMemoryStrategy_00214e20;
  *(undefined8 *)(p_Var18 + 0x18) = 0;
  *(undefined8 *)(p_Var18 + 0x20) = 0;
  *(undefined8 *)(p_Var18 + 0x38) = 0;
  *(undefined8 *)(p_Var18 + 0x30) = 0;
  *(undefined8 *)(p_Var18 + 0x50) = 0;
  *(undefined8 *)(p_Var18 + 0x48) = 0;
  *(undefined8 *)(p_Var18 + 0x60) = 0;
  puVar15 = operator_new(0x18);
  p_Var19 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var18 + 0x20);
  puVar15[1] = 0x100000001;
  *puVar15 = &PTR___Sp_counted_ptr_inplace_00215e00;
  *(undefined8 **)(p_Var18 + 0x18) = puVar15 + 2;
  *(undefined8 **)(p_Var18 + 0x20) = puVar15;
  if (p_Var19 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var19);
  }
  puVar15 = operator_new(0x18);
  p_Var19 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var18 + 0x38);
  puVar15[1] = 0x100000001;
  *puVar15 = &PTR___Sp_counted_ptr_inplace_00215d20;
  *(undefined8 **)(p_Var18 + 0x30) = puVar15 + 2;
  *(undefined8 **)(p_Var18 + 0x38) = puVar15;
  if (p_Var19 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var19);
  }
  puVar15 = operator_new(0x18);
  p_Var19 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var18 + 0x50);
  puVar15[1] = 0x100000001;
  *puVar15 = &PTR___Sp_counted_ptr_inplace_00215d58;
  *(undefined8 **)(p_Var18 + 0x48) = puVar15 + 2;
  *(undefined8 **)(p_Var18 + 0x50) = puVar15;
  if (p_Var19 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var19);
  }
  rcutils_get_default_allocator(&local_f20);
  *(undefined8 *)(p_Var18 + 0x88) = local_f00;
  *(undefined8 *)(p_Var18 + 0x70) = uStack_f18;
  *(undefined8 *)(p_Var18 + 0x68) = local_f20;
  *(undefined8 *)(p_Var18 + 0x80) = uStack_f08;
  *(undefined8 *)(p_Var18 + 0x78) = uStack_f10;
  std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var17);
  pQVar21 = aQStack_c68;
  local_bb0 = p_Var18 + 0x10;
  p_Stack_ba8 = p_Var18;
  rclcpp::Node::
  create_subscription<marvin_msgs::msg::VrBody_<std::allocator<void>>,std::_Bind<void(Pilot_arm_node::*(Pilot_arm_node*,std::_Placeholder<1>))(std::shared_ptr<marvin_msgs::msg::VrBody_<std::allocator<void>>>)>,std::allocator<void>,rclcpp::Subscription<marvin_msgs::msg::VrBody_<std::allocator<void>>,std::allocator<void>,marvin_msgs::msg::VrBody_<std::allocator<void>>,marvin_msgs::msg::VrBody_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<marvin_msgs::msg::VrBody_<std::allocator<void>>,std::allocator<void>>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<marvin_msgs::msg::VrBody_<std::allocator<void>>,std::allocator<void>>>
            (&local_e70,this,(string *)&local_810,aQStack_c68,
             (vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> *)local_b50,
             (NodeOptions *)local_410,(vector *)&local_bb0);
  p_Var17 = p_Stack_e68;
  uVar23 = local_e70;
  local_e70 = 0;
  p_Stack_e68 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x28b8);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x28b8) = p_Var17;
  *(undefined8 *)(this + 0x28b0) = uVar23;
  if ((p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18),
     p_Stack_e68 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_e68);
  }
  if (p_Stack_ba8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_ba8);
  }
  rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void>>::~SubscriptionOptionsWithAllocator
            ((SubscriptionOptionsWithAllocator<std::allocator<void>> *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  if (this[0x2d22] != (Pilot_arm_node)0x0) {
    rclcpp::QoS::QoS((QoS *)local_b50,10);
    pQVar21 = (QoS *)rclcpp::QoS::reliable();
    local_bb0 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)vr_connected_callback;
    p_Stack_ba8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    local_ba0 = this;
    pMVar20 = (MessageMemoryStrategy<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>>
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
    create_default(pMVar20);
    rclcpp::Node::
    create_subscription<std_msgs::msg::Bool_<std::allocator<void>>,std::_Bind<void(Pilot_arm_node::*(Pilot_arm_node*,std::_Placeholder<1>))(std::shared_ptr<std_msgs::msg::Bool_<std::allocator<void>>>)>,std::allocator<void>,rclcpp::Subscription<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>,std_msgs::msg::Bool_<std::allocator<void>>,std_msgs::msg::Bool_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>>>
              (&local_e60,this,(string *)(this + 0x8e8),pQVar21,(vector *)&local_bb0,
               (NodeOptions *)local_410,(_Bvector_base<std::allocator<bool>> *)&local_d10);
    p_Var17 = p_Stack_e58;
    uVar23 = local_e60;
    local_e60 = 0;
    p_Stack_e58 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x28c8);
    *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x28c8) = p_Var17;
    *(undefined8 *)(this + 0x28c0) = uVar23;
    if ((p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
       (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18),
       p_Stack_e58 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_e58);
    }
    if (local_d08[0] != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_d08[0]);
    }
    rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void>>::
    ~SubscriptionOptionsWithAllocator
              ((SubscriptionOptionsWithAllocator<std::allocator<void>> *)local_410);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"info/ik_request_mux/active_source",(allocator *)pQVar21);
  rclcpp::QoS::QoS((QoS *)local_b50,1);
  rclcpp::QoS::reliable();
  paVar28 = (allocator *)rclcpp::QoS::transient_local();
  local_d10 = this;
  rclcpp::SubscriptionOptionsBase::SubscriptionOptionsBase((SubscriptionOptionsBase *)local_410);
  uStack_298 = 0;
  local_2a0 = 0;
  uStack_288 = 0;
  local_290 = 0;
  uStack_278 = 0;
  local_280 = 0;
  p_Var17 = operator_new(0x18);
  *(undefined ***)p_Var17 = &PTR___Sp_counted_ptr_inplace_00215428;
  local_bb0 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  *(undefined8 *)(p_Var17 + 8) = 0x100000001;
  p_Var18 = operator_new(0x90);
  *(undefined8 *)(p_Var18 + 8) = 0x100000001;
  *(undefined ***)p_Var18 = &PTR___Sp_counted_ptr_inplace_00215540;
  *(undefined ***)(p_Var18 + 0x10) = &PTR__MessageMemoryStrategy_00214ec8;
  *(undefined8 *)(p_Var18 + 0x18) = 0;
  *(undefined8 *)(p_Var18 + 0x20) = 0;
  *(undefined8 *)(p_Var18 + 0x38) = 0;
  *(undefined8 *)(p_Var18 + 0x30) = 0;
  *(undefined8 *)(p_Var18 + 0x50) = 0;
  *(undefined8 *)(p_Var18 + 0x48) = 0;
  *(undefined8 *)(p_Var18 + 0x60) = 0;
  puVar15 = operator_new(0x18);
  p_Var19 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var18 + 0x20);
  puVar15[1] = 0x100000001;
  *puVar15 = &PTR___Sp_counted_ptr_inplace_00215e38;
  *(undefined8 **)(p_Var18 + 0x18) = puVar15 + 2;
  *(undefined8 **)(p_Var18 + 0x20) = puVar15;
  if (p_Var19 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var19);
  }
  puVar15 = operator_new(0x18);
  p_Var19 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var18 + 0x38);
  puVar15[1] = 0x100000001;
  *puVar15 = &PTR___Sp_counted_ptr_inplace_00215d20;
  *(undefined8 **)(p_Var18 + 0x30) = puVar15 + 2;
  *(undefined8 **)(p_Var18 + 0x38) = puVar15;
  if (p_Var19 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var19);
  }
  puVar15 = operator_new(0x18);
  p_Var19 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var18 + 0x50);
  puVar15[1] = 0x100000001;
  *puVar15 = &PTR___Sp_counted_ptr_inplace_00215d58;
  *(undefined8 **)(p_Var18 + 0x48) = puVar15 + 2;
  *(undefined8 **)(p_Var18 + 0x50) = puVar15;
  if (p_Var19 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var19);
  }
  rcutils_get_default_allocator(&local_f20);
  *(undefined8 *)(p_Var18 + 0x88) = local_f00;
  *(undefined8 *)(p_Var18 + 0x70) = uStack_f18;
  *(undefined8 *)(p_Var18 + 0x68) = local_f20;
  *(undefined8 *)(p_Var18 + 0x80) = uStack_f08;
  *(undefined8 *)(p_Var18 + 0x78) = uStack_f10;
  std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var17);
  pvVar11 = (vector *)&local_bb0;
  local_bb0 = p_Var18 + 0x10;
  p_Stack_ba8 = p_Var18;
  rclcpp::Node::
  create_subscription<std_msgs::msg::Int32_<std::allocator<void>>,Pilot_arm_node::Pilot_arm_node()::_lambda(std::shared_ptr<std_msgs::msg::Int32_<std::allocator<void>>>)_1_,std::allocator<void>,rclcpp::Subscription<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>,std_msgs::msg::Int32_<std::allocator<void>>,std_msgs::msg::Int32_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>>>
            (&local_e50,this,(string *)&local_810,paVar28,
             (_Bvector_base<std::allocator<bool>> *)&local_d10,(NodeOptions *)local_410);
  p_Var17 = p_Stack_e48;
  uVar23 = local_e50;
  local_e50 = 0;
  p_Stack_e48 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x2cd8);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x2cd8) = p_Var17;
  *(undefined8 *)(this + 0x2cd0) = uVar23;
  if ((p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18),
     p_Stack_e48 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_e48);
  }
  if (p_Stack_ba8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_ba8);
  }
  rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void>>::~SubscriptionOptionsWithAllocator
            ((SubscriptionOptionsWithAllocator<std::allocator<void>> *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>((string *)&local_810,"info/eef_left",paVar28);
  rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)local_410);
  uStack_320 = 0;
  local_328 = 0;
  uStack_310 = 0;
  local_318 = 0;
  uStack_300 = 0;
  local_308 = 0;
  pQVar21 = aQStack_c68;
  rclcpp::Node::
  create_publisher<geometry_msgs::msg::PoseStamped_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<geometry_msgs::msg::PoseStamped_<std::allocator<void>>,std::allocator<void>>>
            ((string *)this,(QoS *)&local_810,(PublisherOptionsWithAllocator *)aQStack_c68);
  p_Var17 = p_Stack_e38;
  uVar23 = local_e40;
  local_e40 = 0;
  p_Stack_e38 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x2858);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x2858) = p_Var17;
  *(undefined8 *)(this + 0x2850) = uVar23;
  if ((p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18),
     p_Stack_e38 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_e38);
  }
  rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
            ((PublisherOptionsWithAllocator<std::allocator<void>> *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"info/eef_right",(allocator *)pQVar21);
  rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)local_410);
  uStack_320 = 0;
  local_328 = 0;
  uStack_310 = 0;
  local_318 = 0;
  uStack_300 = 0;
  local_308 = 0;
  pQVar21 = aQStack_c68;
  rclcpp::Node::
  create_publisher<geometry_msgs::msg::PoseStamped_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<geometry_msgs::msg::PoseStamped_<std::allocator<void>>,std::allocator<void>>>
            ((string *)this,(QoS *)&local_810,(PublisherOptionsWithAllocator *)aQStack_c68);
  p_Var17 = p_Stack_e28;
  uVar23 = local_e30;
  local_e30 = 0;
  p_Stack_e28 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x2868);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x2868) = p_Var17;
  *(undefined8 *)(this + 0x2860) = uVar23;
  if ((p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18),
     p_Stack_e28 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_e28);
  }
  rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
            ((PublisherOptionsWithAllocator<std::allocator<void>> *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"info/teleop_eef_left",(allocator *)pQVar21);
  rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)local_410);
  uStack_320 = 0;
  local_328 = 0;
  uStack_310 = 0;
  local_318 = 0;
  uStack_300 = 0;
  local_308 = 0;
  pQVar21 = aQStack_c68;
  rclcpp::Node::
  create_publisher<geometry_msgs::msg::PoseStamped_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<geometry_msgs::msg::PoseStamped_<std::allocator<void>>,std::allocator<void>>>
            ((string *)this,(QoS *)&local_810,(PublisherOptionsWithAllocator *)aQStack_c68);
  p_Var17 = p_Stack_e18;
  uVar23 = local_e20;
  local_e20 = 0;
  p_Stack_e18 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x2878);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x2878) = p_Var17;
  *(undefined8 *)(this + 0x2870) = uVar23;
  if ((p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18),
     p_Stack_e18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_e18);
  }
  rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
            ((PublisherOptionsWithAllocator<std::allocator<void>> *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"info/teleop_eef_right",(allocator *)pQVar21);
  rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)local_410);
  uStack_320 = 0;
  local_328 = 0;
  uStack_310 = 0;
  local_318 = 0;
  uStack_300 = 0;
  local_308 = 0;
  pQVar21 = aQStack_c68;
  rclcpp::Node::
  create_publisher<geometry_msgs::msg::PoseStamped_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<geometry_msgs::msg::PoseStamped_<std::allocator<void>>,std::allocator<void>>>
            ((string *)this,(QoS *)&local_810,(PublisherOptionsWithAllocator *)aQStack_c68);
  p_Var17 = p_Stack_e08;
  uVar23 = local_e10;
  local_e10 = 0;
  p_Stack_e08 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x2888);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x2888) = p_Var17;
  *(undefined8 *)(this + 0x2880) = uVar23;
  if ((p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18),
     p_Stack_e08 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_e08);
  }
  rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
            ((PublisherOptionsWithAllocator<std::allocator<void>> *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)local_410);
  uStack_320 = 0;
  local_328 = 0;
  uStack_310 = 0;
  local_318 = 0;
  uStack_300 = 0;
  local_308 = 0;
  psVar22 = (string *)rclcpp::Node::get_sub_namespace_abi_cxx11_();
  rclcpp::extend_name_with_sub_namespace((rclcpp *)(this + 0x8a8),psVar22,(string *)pQVar21);
  rclcpp::detail::
  create_publisher<marvin_msgs::msg::IKRequest_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<marvin_msgs::msg::IKRequest_<std::allocator<void>>,std::allocator<void>>,rclcpp::Node,rclcpp::Node>
            ((detail *)this,(Node *)this,(Node *)&local_810,(string *)aQStack_c68,(QoS *)local_410,
             (PublisherOptionsWithAllocator *)pvVar11);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  p_Var17 = p_Stack_df8;
  uVar23 = local_e00;
  local_e00 = 0;
  p_Stack_df8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x2828);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x2828) = p_Var17;
  *(undefined8 *)(this + 0x2820) = uVar23;
  if ((p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18),
     p_Stack_df8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_df8);
  }
  rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
            ((PublisherOptionsWithAllocator<std::allocator<void>> *)local_410);
  rclcpp::QoS::QoS((QoS *)local_b50,1);
  rclcpp::QoS::reliable();
  puVar15 = (undefined8 *)rclcpp::QoS::transient_local();
  p_Stack_ba8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)puVar15[1];
  local_bb0 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)*puVar15;
  uStack_b98 = puVar15[3];
  local_ba0 = (Pilot_arm_node *)puVar15[2];
  uStack_b88 = puVar15[5];
  local_b90 = puVar15[4];
  uStack_b78 = puVar15[7];
  uStack_b80 = puVar15[6];
  uStack_b68 = puVar15[9];
  local_b70 = puVar15[8];
  local_b60 = puVar15[10];
  rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)local_410);
  uStack_320 = 0;
  local_328 = 0;
  uStack_310 = 0;
  local_318 = 0;
  uStack_300 = 0;
  local_308 = 0;
  rclcpp::Node::
  create_publisher<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>>>
            ((string *)this,(QoS *)(this + 0x3030),(PublisherOptionsWithAllocator *)&local_bb0);
  p_Var17 = p_Stack_de8;
  uVar23 = local_df0;
  local_df0 = 0;
  p_Stack_de8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x30d8);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x30d8) = p_Var17;
  *(undefined8 *)(this + 0x30d0) = uVar23;
  if ((p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18),
     p_Stack_de8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_de8);
  }
  rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
            ((PublisherOptionsWithAllocator<std::allocator<void>> *)local_410);
  local_d10 = (Pilot_arm_node *)0x0;
  local_d08[0] = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_b50 = (undefined1  [8])set_teleop_mode_callback;
  p_Stack_b48 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_b40 = this;
  rclcpp::Node::
  create_service<marvin_msgs::srv::Int,std::_Bind<void(Pilot_arm_node::*(Pilot_arm_node*,std::_Placeholder<1>,std::_Placeholder<2>))(std::shared_ptr<marvin_msgs::srv::Int_Request_<std::allocator<void>>>,std::shared_ptr<marvin_msgs::srv::Int_Response_<std::allocator<void>>>)>>
            (&local_de0,this,(string *)(this + 0x3010),
             (vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> *)local_b50,
             rmw_qos_profile_services_default,(_Bvector_base<std::allocator<bool>> *)&local_d10);
  p_Var17 = p_Stack_dd8;
  uVar23 = local_de0;
  local_de0 = 0;
  p_Stack_dd8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x30e8);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x30e8) = p_Var17;
  *(undefined8 *)(this + 0x30e0) = uVar23;
  if ((p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18),
     p_Stack_dd8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_dd8);
  }
  if (local_d08[0] != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_d08[0]);
  }
  local_ef0[0] = *(undefined4 *)(this + 0x3008);
  rclcpp::Publisher<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>>::
  publish<std_msgs::msg::Int32_<std::allocator<void>>>
            (*(Publisher<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>> **)
              (this + 0x30d0),(Int32_ *)local_ef0);
  rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)local_410);
  uStack_320 = 0;
  local_328 = 0;
  uStack_310 = 0;
  local_318 = 0;
  uStack_300 = 0;
  local_308 = 0;
  rclcpp::Node::
  create_publisher<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>>>
            ((string *)this,(QoS *)(this + 0x3070),(PublisherOptionsWithAllocator *)&local_bb0);
  p_Var17 = p_Stack_dc8;
  uVar23 = local_dd0;
  local_dd0 = 0;
  p_Stack_dc8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x30f8);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x30f8) = p_Var17;
  *(undefined8 *)(this + 0x30f0) = uVar23;
  if ((p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18),
     p_Stack_dc8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_dc8);
  }
  rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
            ((PublisherOptionsWithAllocator<std::allocator<void>> *)local_410);
  pPVar36 = (PublisherOptionsWithAllocator *)&local_d10;
  local_d10 = (Pilot_arm_node *)0x0;
  local_d08[0] = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_b50 = (undefined1  [8])set_body_pose_mode_callback;
  p_Stack_b48 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_b40 = this;
  rclcpp::Node::
  create_service<marvin_msgs::srv::Int,std::_Bind<void(Pilot_arm_node::*(Pilot_arm_node*,std::_Placeholder<1>,std::_Placeholder<2>))(std::shared_ptr<marvin_msgs::srv::Int_Request_<std::allocator<void>>>,std::shared_ptr<marvin_msgs::srv::Int_Response_<std::allocator<void>>>)>>
            (&local_dc0,this,(string *)(this + 0x3050),
             (vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> *)local_b50,
             rmw_qos_profile_services_default,(_Bvector_base<std::allocator<bool>> *)&local_d10);
  p_Var17 = p_Stack_db8;
  uVar23 = local_dc0;
  local_dc0 = 0;
  p_Stack_db8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x3108);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x3108) = p_Var17;
  *(undefined8 *)(this + 0x3100) = uVar23;
  if ((p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18),
     p_Stack_db8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_db8);
  }
  if (local_d08[0] != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_d08[0]);
  }
  local_ee8[0] = *(uint *)(this + 0x300c);
  paVar28 = (allocator *)(ulong)local_ee8[0];
  rclcpp::Publisher<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>>::
  publish<std_msgs::msg::Int32_<std::allocator<void>>>
            (*(Publisher<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>> **)
              (this + 0x30f0),(Int32_ *)local_ee8);
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"info/collision_statusA",paVar28);
  rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)local_410);
  uStack_320 = 0;
  local_328 = 0;
  uStack_310 = 0;
  local_318 = 0;
  uStack_300 = 0;
  local_308 = 0;
  pSVar32 = this_02;
  rclcpp::Node::
  create_publisher<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>>>
            ((string *)this,(QoS *)&local_810,(PublisherOptionsWithAllocator *)this_02);
  p_Var17 = p_Stack_da8;
  uVar23 = local_db0;
  local_db0 = 0;
  p_Stack_da8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x2748);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x2748) = p_Var17;
  *(undefined8 *)(this + 0x2740) = uVar23;
  if ((p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18),
     p_Stack_da8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_da8);
  }
  rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
            ((PublisherOptionsWithAllocator<std::allocator<void>> *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_810,"info/collision_statusB",(allocator *)pSVar32);
  rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)local_410);
  uStack_320 = 0;
  local_328 = 0;
  uStack_310 = 0;
  local_318 = 0;
  uStack_300 = 0;
  local_308 = 0;
  rclcpp::Node::
  create_publisher<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>>>
            ((string *)this,(QoS *)&local_810,(PublisherOptionsWithAllocator *)this_02);
  p_Var17 = p_Stack_d98;
  uVar23 = local_da0;
  local_da0 = 0;
  p_Stack_d98 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x2758);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x2758) = p_Var17;
  *(undefined8 *)(this + 0x2750) = uVar23;
  if ((p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18),
     p_Stack_d98 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_d98);
  }
  rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
            ((PublisherOptionsWithAllocator<std::allocator<void>> *)local_410);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)&local_830,"info/collision_marker",(allocator *)this_02);
  rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)local_410);
  uStack_320 = 0;
  local_328 = 0;
  uStack_310 = 0;
  local_318 = 0;
  uStack_300 = 0;
  local_308 = 0;
  psVar22 = (string *)rclcpp::Node::get_sub_namespace_abi_cxx11_();
  rclcpp::extend_name_with_sub_namespace((rclcpp *)&local_830,psVar22,(string *)this_02);
  rclcpp::detail::
  create_publisher<visualization_msgs::msg::MarkerArray_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<visualization_msgs::msg::MarkerArray_<std::allocator<void>>,std::allocator<void>>,rclcpp::Node,rclcpp::Node>
            ((detail *)this,(Node *)this,(Node *)&local_810,(string *)&local_c10,(QoS *)local_410,
             pPVar36);
  if (local_810 != &local_800) {
    operator_delete(local_810,local_800 + 1);
  }
  p_Var17 = p_Stack_d88;
  uVar23 = local_d90;
  local_d90 = 0;
  p_Stack_d88 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x2768);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x2768) = p_Var17;
  *(undefined8 *)(this + 0x2760) = uVar23;
  if ((p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18),
     p_Stack_d88 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_d88);
  }
  rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
            ((PublisherOptionsWithAllocator<std::allocator<void>> *)local_410);
  if (local_830 != local_820) {
    operator_delete(local_830,local_820[0] + 1);
  }
  pin_init(this);
  local_d10 = (Pilot_arm_node *)0x0;
  local_d30 = 0;
  local_d28[0] = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_b50 = (undefined1  [8])pin_tick;
  p_Stack_b48 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_b40 = this;
  std::__shared_count<(__gnu_cxx::_Lock_policy)2>::__shared_count
            ((__shared_count<(__gnu_cxx::_Lock_policy)2> *)local_d08,(__shared_count *)local_d28);
  rclcpp::
  create_wall_timer<long,std::ratio<1l,1000l>,std::_Bind<void(Pilot_arm_node::*(Pilot_arm_node*))()>>
            ((rclcpp *)&local_d80,2,
             (vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> *)local_b50,
             (_Bvector_base<std::allocator<bool>> *)&local_d10,*(undefined8 *)(this + 0x18),
             *(undefined8 *)(this + 0x48));
  if (local_d08[0] != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_d08[0]);
  }
  p_Var17 = p_Stack_d78;
  uVar23 = local_d80;
  local_d80 = 0;
  p_Stack_d78 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x3a0);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x3a0) = p_Var17;
  *(undefined8 *)(this + 0x398) = uVar23;
  if ((p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18),
     p_Stack_d78 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_d78);
  }
  if (local_d28[0] != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_d28[0]);
  }
  if ((*ppuVar40[0x1fb] == '\0') && (iVar9 = rcutils_logging_initialize(), iVar9 != 0)) {
    fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_teleop/src/IK_node.cpp:310] error initializing logging: "
           ,1,0x83,_stderr);
    rcutils_get_error_string((string *)&local_810);
    rcutils_get_error_string((NodeOptions *)local_410);
    sVar35 = strlen((char *)local_410);
    fwrite((string *)&local_810,1,sVar35,_stderr);
    fwrite("\n",1,1,_stderr);
    rcutils_reset_error();
  }
  rclcpp::Node::get_logger();
  uVar23 = 0;
  if (local_b50 != (undefined1  [8])0x0) {
    uVar23 = *(undefined8 *)local_b50;
  }
  cVar5 = rcutils_logging_logger_is_enabled_for(uVar23,0x14);
  if (p_Stack_b48 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b48);
  }
  if (cVar5 != '\0') {
    rclcpp::Node::get_logger();
    uVar23 = 0;
    if (local_b50 != (undefined1  [8])0x0) {
      uVar23 = *(undefined8 *)local_b50;
    }
    rcutils_log(*(undefined8 *)(this + 0x3a8),&Pilot_arm_node()::__rcutils_logging_location,0x14,
                uVar23,"IK loop: 500 Hz; visual debug: %.1f Hz");
    if (p_Stack_b48 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b48);
    }
  }
  if (local_1048 != (string *)0x0) {
    operator_delete(local_1048,(ulong)paVar30);
  }
  if (local_af0[0] != local_ae0) {
    operator_delete(local_af0[0],local_ae0[0] + 1);
  }
  if (local_8 - ___stack_chk_guard == 0) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
}

