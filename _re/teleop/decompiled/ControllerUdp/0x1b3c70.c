// ControllerUdpNode::ControllerUdpNode

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* WARNING: Restarted to delay deadcode elimination for space: stack */
/* ControllerUdpNode::ControllerUdpNode() */

void __thiscall ControllerUdpNode::ControllerUdpNode(ControllerUdpNode *this)

{
  _Rb_tree_node_base *p_Var1;
  string *this_00;
  void *__s2;
  ulong uVar2;
  ulong uVar3;
  long lVar4;
  ControllerUdpNode CVar5;
  char cVar6;
  undefined4 uVar7;
  uint uVar8;
  int iVar9;
  int iVar10;
  ulong uVar11;
  _Rb_tree_node_base *p_Var12;
  undefined8 *puVar13;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Var14;
  string *psVar15;
  string *psVar16;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Var17;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Var18;
  long lVar19;
  RtudpReceiver *this_01;
  int *piVar20;
  Buffer *pBVar21;
  long *plVar22;
  byte extraout_var;
  char *pcVar23;
  size_t sVar24;
  runtime_error *prVar25;
  _Rb_tree_node_base *p_Var26;
  string *extraout_x1;
  sockaddr *psVar27;
  allocator *paVar28;
  SensorDataQoS *pSVar29;
  SensorDataQoS *this_02;
  KeepLast *this_03;
  bool bVar30;
  ControllerUdpNode *pCVar31;
  _Rb_tree_node_base *p_Var32;
  _Rb_tree_node_base *p_Var33;
  RtudpReceiver *this_04;
  undefined8 uVar34;
  double dVar35;
  undefined1 auVar36 [16];
  undefined8 local_c30;
  undefined8 uStack_c28;
  undefined8 uStack_c20;
  undefined8 uStack_c18;
  undefined8 local_c10;
  undefined8 local_bf8;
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
  undefined8 local_aa0;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_a98;
  undefined8 local_a90;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_a88;
  undefined8 local_a80;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_a78;
  undefined8 local_a70;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_a68;
  ControllerUdpNode *local_a60;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_a58;
  ControllerUdpNode *local_a50;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_a48;
  undefined8 local_a40;
  undefined8 uStack_a38;
  undefined8 uStack_a30;
  undefined8 uStack_a28;
  undefined8 local_a20;
  SensorDataQoS aSStack_a18 [88];
  undefined8 local_9c0;
  undefined8 uStack_9b8;
  undefined8 uStack_9b0;
  undefined8 uStack_9a8;
  undefined8 local_9a0;
  undefined8 uStack_998;
  undefined8 uStack_990;
  undefined8 uStack_988;
  undefined8 local_980;
  undefined8 uStack_978;
  allocator *local_970;
  ControllerUdpNode *local_968;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_960;
  undefined8 uStack_958;
  undefined8 uStack_950;
  undefined8 local_948;
  undefined8 uStack_940;
  undefined8 uStack_938;
  undefined8 uStack_930;
  undefined8 local_928;
  undefined8 uStack_920;
  allocator *local_918;
  undefined1 local_910 [8];
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_908;
  ControllerUdpNode *local_900;
  long *local_8b0;
  ControllerUdpNode *local_8a8;
  long local_8a0 [2];
  long *local_890 [2];
  long local_880 [2];
  long *local_870 [2];
  long local_860 [2];
  long *local_850 [2];
  long local_840 [2];
  long *local_830 [2];
  long local_820 [2];
  long *local_810 [2];
  long local_800 [126];
  undefined8 local_410;
  ControllerUdpNode *local_408;
  ControllerUdpNode *local_400;
  code *pcStack_3f8;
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
            ((string *)local_810,"udp_pose_receiver",(allocator *)&__stack_chk_guard);
  rcutils_get_default_allocator(&local_a40);
  local_c10 = local_a20;
  uStack_c28 = uStack_a38;
  local_c30 = local_a40;
  uStack_c18 = uStack_a28;
  uStack_c20 = uStack_a30;
  rclcpp::NodeOptions::NodeOptions((NodeOptions *)&local_410);
  psVar27 = (sockaddr *)&local_410;
  rclcpp::Node::Node((Node *)this,(string *)local_810,(NodeOptions *)&local_410);
  rclcpp::NodeOptions::~NodeOptions((NodeOptions *)&local_410);
  if (local_810[0] != local_800) {
    operator_delete(local_810[0],local_800[0] + 1);
  }
  *(undefined4 *)(this + 0x380) = 0;
  *(undefined ***)this = &PTR__ControllerUdpNode_00207d28;
  this[900] = (ControllerUdpNode)0x1;
  *(undefined8 *)(this + 0x388) = 0;
  *(undefined8 *)(this + 0x398) = 0x3ffa666666666666;
  *(undefined8 *)(this + 0x390) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x3a8) = 0x404e000000000000;
  *(undefined8 *)(this + 0x3a0) = 0x3ff8000000000000;
  *(undefined8 *)(this + 0x3b0) = 0x4034000000000000;
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)(this + 0x3b8),"per_segment",(allocator *)psVar27);
  p_Var1 = (_Rb_tree_node_base *)(this + 0x3e0);
  *(undefined4 *)(this + 0x3e0) = 0;
  *(undefined8 *)(this + 1000) = 0;
  *(_Rb_tree_node_base **)(this + 0x3f0) = p_Var1;
  *(_Rb_tree_node_base **)(this + 0x3f8) = p_Var1;
  *(undefined8 *)(this + 0x400) = 0;
  this_00 = (string *)(this + 0x588);
  *(undefined8 *)(this + 0x408) = 0;
  *(undefined8 *)(this + 0x410) = 0;
  *(undefined8 *)(this + 0x418) = 0;
  *(undefined8 *)(this + 0x420) = 0;
  *(undefined8 *)(this + 0x428) = 0;
  *(undefined8 *)(this + 0x430) = 0;
  *(undefined4 *)(this + 0x440) = 0;
  *(undefined8 *)(this + 0x448) = 0;
  *(ControllerUdpNode **)(this + 0x450) = this + 0x440;
  *(ControllerUdpNode **)(this + 0x458) = this + 0x440;
  *(undefined8 *)(this + 0x460) = 0;
  *(undefined4 *)(this + 0x470) = 0;
  *(undefined8 *)(this + 0x478) = 0;
  *(ControllerUdpNode **)(this + 0x480) = this + 0x470;
  *(ControllerUdpNode **)(this + 0x488) = this + 0x470;
  *(undefined8 *)(this + 0x490) = 0;
  *(undefined8 *)(this + 0x4a0) = 0;
  *(undefined8 *)(this + 0x498) = 0;
  *(undefined8 *)(this + 0x4b0) = 0;
  *(undefined8 *)(this + 0x4a8) = 0;
  *(undefined8 *)(this + 0x4c0) = 0;
  *(undefined8 *)(this + 0x4b8) = 0;
  *(undefined8 *)(this + 0x4d0) = 0;
  *(undefined8 *)(this + 0x4c8) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x4e0) = 0;
  *(undefined8 *)(this + 0x4d8) = 0;
  *(undefined8 *)(this + 0x4f0) = 0;
  *(undefined8 *)(this + 0x4e8) = 0;
  *(undefined8 *)(this + 0x500) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x4f8) = 0;
  *(undefined2 *)(this + 0x508) = 0;
  *(undefined8 *)(this + 0x518) = 0;
  *(undefined8 *)(this + 0x510) = 0;
  *(undefined8 *)(this + 0x520) = 0;
  *(undefined8 *)(this + 0x528) = 0;
  *(undefined8 *)(this + 0x530) = 0;
  paVar28 = (allocator *)&DAT_001d3000;
  *(undefined8 *)(this + 0x538) = 0;
  *(undefined8 *)(this + 0x580) = 0;
  *(undefined8 *)(this + 0x548) = 0x3fe0000000000000;
  *(undefined8 *)(this + 0x540) = 0x4014000000000000;
  *(undefined8 *)(this + 0x558) = 0x3ff8000000000000;
  *(undefined8 *)(this + 0x550) = 0x3fe999999999999a;
  *(undefined8 *)(this + 0x568) = 0xbfc3333333333333;
  *(undefined8 *)(this + 0x560) = 0x3eb0c6f7a0b5ed8d;
  *(undefined8 *)(this + 0x578) = 0x400199999999999a;
  *(undefined8 *)(this + 0x570) = 0x3ffccccccccccccd;
  std::__cxx11::string::string<std::allocator<char>>(this_00,"0.0.0.0",(allocator *)&DAT_001d3000);
  std::__cxx11::string::string<std::allocator<char>>((string *)(this + 0x5a8),"0.0.0.0",paVar28);
  *(undefined8 *)(this + 0x5d0) = 0;
  *(ControllerUdpNode **)(this + 0x5c8) = this + 0x5d8;
  this[0x5d8] = (ControllerUdpNode)0x0;
  *(undefined8 *)(this + 0x5e8) = 0;
  *(undefined8 *)(this + 0x5f0) = 0;
  *(undefined8 *)(this + 0x5f8) = 0;
  *(undefined8 *)(this + 0x600) = 0;
  *(undefined8 *)(this + 0x608) = 0;
  *(undefined8 *)(this + 0x610) = 0;
  *(ControllerUdpNode **)(this + 0x618) = this + 0x628;
  *(undefined8 *)(this + 0x620) = 0;
  this[0x628] = (ControllerUdpNode)0x0;
  paVar28 = (allocator *)(this + 0x6c8);
  pCVar31 = this + 0x790;
  *(undefined8 *)(this + 0x640) = 0x232a00002329;
  *(undefined8 *)(this + 0x638) = 0x232800002332;
  *(undefined8 *)(this + 0x650) = 0xffffffff000022b8;
  *(undefined8 *)(this + 0x648) = 0x232c0000232b;
  *(undefined8 *)(this + 0x660) = 0xffffffffffffffff;
  *(undefined8 *)(this + 0x658) = 0xffffffffffffffff;
  *(undefined8 *)(this + 0x670) = 0;
  *(undefined2 *)(this + 0x678) = 0;
  *(undefined8 *)(this + 0x668) = 0xffffffffffffffff;
  *(undefined8 *)(this + 0x67c) = 0xffffffffffffffff;
  *(undefined8 *)(this + 0x688) = 0;
  *(undefined8 *)(this + 0x690) = 0;
  *(undefined8 *)(this + 0x698) = 0;
  *(undefined8 *)(this + 0x6a0) = 0;
  *(undefined8 *)(this + 0x6a8) = 0;
  *(undefined8 *)(this + 0x6b0) = 0;
  *(undefined8 *)(this + 0x6b8) = 0;
  *(undefined4 *)(this + 0x6c8) = 0;
  *(undefined8 *)(this + 0x6d0) = 0;
  *(allocator **)(this + 0x6d8) = paVar28;
  *(allocator **)(this + 0x6e0) = paVar28;
  *(undefined8 *)(this + 0x6e8) = 0;
  *(ControllerUdpNode **)(this + 0x6f0) = this + 0x700;
  *(undefined8 *)(this + 0x6f8) = 0;
  this[0x700] = (ControllerUdpNode)0x0;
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
  *(undefined8 *)(this + 0x788) = 0;
  *(undefined8 *)(this + 0x780) = 0;
  *(undefined8 *)(this + 0x798) = 0;
  *(undefined8 *)pCVar31 = 0;
  *(undefined8 *)(this + 0x7a8) = 0;
  *(undefined8 *)(this + 0x7a0) = 0;
  *(undefined8 *)(this + 0x7b8) = 0;
  *(undefined8 *)(this + 0x7b0) = 0;
  *(undefined8 *)(this + 0x7c8) = 0;
  *(undefined8 *)(this + 0x7c0) = 0;
  *(undefined8 *)(this + 0x7d8) = 0;
  *(undefined8 *)(this + 2000) = 0;
  *(undefined8 *)(this + 0x7e8) = 0;
  *(undefined8 *)(this + 0x7e0) = 0;
  *(undefined8 *)(this + 0x7f8) = 0;
  *(undefined8 *)(this + 0x7f0) = 0;
  *(undefined8 *)(this + 0x808) = 0;
  *(undefined8 *)(this + 0x800) = 0;
  *(undefined8 *)(this + 0x818) = 0;
  *(undefined8 *)(this + 0x810) = 0;
  *(undefined8 *)(this + 0x828) = 0;
  *(undefined8 *)(this + 0x820) = 0;
  *(undefined8 *)(this + 0x838) = 0;
  *(undefined8 *)(this + 0x830) = 0;
  *(undefined8 *)(this + 0x848) = 0;
  *(undefined8 *)(this + 0x840) = 0;
  *(undefined8 *)(this + 0x858) = 0;
  *(undefined8 *)(this + 0x850) = 0;
  *(undefined8 *)(this + 0x868) = 0;
  *(undefined8 *)(this + 0x860) = 0;
  *(undefined8 *)(this + 0x878) = 0;
  *(undefined8 *)(this + 0x870) = 0;
  *(undefined8 *)(this + 0x888) = 0;
  *(undefined8 *)(this + 0x880) = 0;
  *(undefined8 *)(this + 0x8e0) = 0;
  *(undefined8 *)(this + 0x898) = 0;
  *(undefined8 *)(this + 0x890) = 0;
  *(undefined8 *)(this + 0x8a8) = 0;
  *(undefined8 *)(this + 0x8a0) = 0;
  *(undefined8 *)(this + 0x8b8) = 0;
  *(undefined8 *)(this + 0x8b0) = 0;
  *(undefined8 *)(this + 0x8c8) = 0;
  *(undefined8 *)(this + 0x8c0) = 0;
  *(undefined8 *)(this + 0x8d8) = 0;
  *(undefined8 *)(this + 0x8d0) = 0;
  std::__cxx11::string::string<std::allocator<char>>((string *)local_810,"glove_mode",paVar28);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((sockaddr *)&local_410);
  paVar28 = (allocator *)0x0;
  bVar30 = SUB81((sockaddr *)&local_410,0);
  CVar5 = (ControllerUdpNode)
          rclcpp::Node::declare_parameter<bool>
                    ((string *)this,(bool *)local_810,(ParameterDescriptor_ *)0x0,bVar30);
  this[0x380] = CVar5;
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  if (local_810[0] != local_800) {
    operator_delete(local_810[0],local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>((string *)local_830,"robot_ip",paVar28);
  std::__cxx11::string::string<std::allocator<char>>((string *)local_810,"192.168.1.100",paVar28);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((sockaddr *)&local_410);
  psVar15 = (string *)local_810;
  rclcpp::Node::declare_parameter<std::__cxx11::string>
            ((Node *)this,(string *)local_830,(string *)local_810,(ParameterDescriptor_ *)&local_410
             ,false);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  if (local_810[0] != local_800) {
    operator_delete(local_810[0],local_800[0] + 1);
  }
  if (local_830[0] != local_820) {
    operator_delete(local_830[0],local_820[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_810,"tcp_port",(allocator *)psVar15);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((sockaddr *)&local_410);
  paVar28 = (allocator *)0x2332;
  uVar7 = rclcpp::Node::declare_parameter<int>
                    ((string *)this,(int *)local_810,(ParameterDescriptor_ *)0x2332,bVar30);
  *(undefined4 *)(this + 0x638) = uVar7;
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  if (local_810[0] != local_800) {
    operator_delete(local_810[0],local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_810,"tcp_heartbeat_timeout",paVar28);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((sockaddr *)&local_410);
  psVar27 = (sockaddr *)&local_410;
  uVar34 = rclcpp::Node::declare_parameter<double>
                     ((string *)this,(double *)local_810,(ParameterDescriptor_ *)&local_410,false);
  *(undefined8 *)(this + 0x540) = uVar34;
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  if (local_810[0] != local_800) {
    operator_delete(local_810[0],local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_810,"enable_tcp",(allocator *)psVar27);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((sockaddr *)&local_410);
  paVar28 = (allocator *)0x1;
  CVar5 = (ControllerUdpNode)
          rclcpp::Node::declare_parameter<bool>
                    ((string *)this,(bool *)local_810,(ParameterDescriptor_ *)0x1,bVar30);
  this[900] = CVar5;
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  if (local_810[0] != local_800) {
    operator_delete(local_810[0],local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>((string *)local_810,"udp_port_left",paVar28);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((sockaddr *)&local_410);
  paVar28 = (allocator *)0x2328;
  uVar7 = rclcpp::Node::declare_parameter<int>
                    ((string *)this,(int *)local_810,(ParameterDescriptor_ *)0x2328,bVar30);
  *(undefined4 *)(this + 0x63c) = uVar7;
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  if (local_810[0] != local_800) {
    operator_delete(local_810[0],local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>((string *)local_810,"udp_port_right",paVar28);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((sockaddr *)&local_410);
  paVar28 = (allocator *)0x2329;
  uVar7 = rclcpp::Node::declare_parameter<int>
                    ((string *)this,(int *)local_810,(ParameterDescriptor_ *)0x2329,bVar30);
  *(undefined4 *)(this + 0x640) = uVar7;
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  if (local_810[0] != local_800) {
    operator_delete(local_810[0],local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_810,"udp_feedback_port_left",paVar28);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((sockaddr *)&local_410);
  paVar28 = (allocator *)0x232a;
  uVar7 = rclcpp::Node::declare_parameter<int>
                    ((string *)this,(int *)local_810,(ParameterDescriptor_ *)0x232a,bVar30);
  *(undefined4 *)(this + 0x644) = uVar7;
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  if (local_810[0] != local_800) {
    operator_delete(local_810[0],local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_810,"udp_feedback_port_right",paVar28);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((sockaddr *)&local_410);
  paVar28 = (allocator *)0x232b;
  uVar7 = rclcpp::Node::declare_parameter<int>
                    ((string *)this,(int *)local_810,(ParameterDescriptor_ *)0x232b,bVar30);
  *(undefined4 *)(this + 0x648) = uVar7;
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  if (local_810[0] != local_800) {
    operator_delete(local_810[0],local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_810,"eef_feedback_rate_hz",paVar28);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((sockaddr *)&local_410);
  psVar27 = (sockaddr *)&local_410;
  dVar35 = (double)rclcpp::Node::declare_parameter<double>
                             ((string *)this,(double *)local_810,(ParameterDescriptor_ *)&local_410,
                              false);
  if (dVar35 <= 1.0) {
    dVar35 = 1.0;
  }
  *(double *)(this + 0x3a8) = dVar35;
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  if (local_810[0] != local_800) {
    operator_delete(local_810[0],local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_830,"eef_feedback_topic_left",(allocator *)psVar27);
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_810,"info/eef_left",(allocator *)psVar27);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((sockaddr *)&local_410);
  psVar15 = (string *)local_810;
  rclcpp::Node::declare_parameter<std::__cxx11::string>
            ((Node *)this,(string *)local_830,(string *)local_810,(ParameterDescriptor_ *)&local_410
             ,false);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  if (local_810[0] != local_800) {
    operator_delete(local_810[0],local_800[0] + 1);
  }
  if (local_830[0] != local_820) {
    operator_delete(local_830[0],local_820[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_830,"eef_feedback_topic_right",(allocator *)psVar15);
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_810,"info/eef_right",(allocator *)psVar15);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((sockaddr *)&local_410);
  psVar15 = (string *)local_810;
  rclcpp::Node::declare_parameter<std::__cxx11::string>
            ((Node *)this,(string *)local_830,(string *)local_810,(ParameterDescriptor_ *)&local_410
             ,false);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  if (local_810[0] != local_800) {
    operator_delete(local_810[0],local_800[0] + 1);
  }
  if (local_830[0] != local_820) {
    operator_delete(local_830[0],local_820[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_810,"visual_debug_rate_hz",(allocator *)psVar15);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((sockaddr *)&local_410);
  psVar27 = (sockaddr *)&local_410;
  dVar35 = (double)rclcpp::Node::declare_parameter<double>
                             ((string *)this,(double *)local_810,(ParameterDescriptor_ *)&local_410,
                              false);
  if (dVar35 <= 0.0) {
    dVar35 = 0.0;
  }
  *(double *)(this + 0x3b0) = dVar35;
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  if (local_810[0] != local_800) {
    operator_delete(local_810[0],local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_810,"udp_port_body",(allocator *)psVar27);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((sockaddr *)&local_410);
  paVar28 = (allocator *)0x232c;
  uVar7 = rclcpp::Node::declare_parameter<int>
                    ((string *)this,(int *)local_810,(ParameterDescriptor_ *)0x232c,bVar30);
  *(undefined4 *)(this + 0x64c) = uVar7;
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  if (local_810[0] != local_800) {
    operator_delete(local_810[0],local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>((string *)local_810,"discovery_port",paVar28);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((sockaddr *)&local_410);
  paVar28 = (allocator *)0x22b8;
  uVar7 = rclcpp::Node::declare_parameter<int>
                    ((string *)this,(int *)local_810,(ParameterDescriptor_ *)0x22b8,bVar30);
  *(undefined4 *)(this + 0x650) = uVar7;
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  if (local_810[0] != local_800) {
    operator_delete(local_810[0],local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>((string *)local_810,"robot_height",paVar28);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((sockaddr *)&local_410);
  psVar27 = (sockaddr *)&local_410;
  uVar34 = rclcpp::Node::declare_parameter<double>
                     ((string *)this,(double *)local_810,(ParameterDescriptor_ *)&local_410,false);
  *(undefined8 *)(this + 0x3a0) = uVar34;
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  if (local_810[0] != local_800) {
    operator_delete(local_810[0],local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_830,"body_retarget_mode",(allocator *)psVar27);
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_810,"per_segment",(allocator *)psVar27);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((sockaddr *)&local_410);
  psVar15 = (string *)local_810;
  rclcpp::Node::declare_parameter<std::__cxx11::string>
            ((Node *)this,(string *)local_830,(string *)local_810,(ParameterDescriptor_ *)&local_410
             ,false);
  std::__cxx11::string::operator=((string *)(this + 0x3b8),(string *)local_850);
  if (local_850[0] != local_840) {
    operator_delete(local_850[0],local_840[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  if (local_810[0] != local_800) {
    operator_delete(local_810[0],local_800[0] + 1);
  }
  if (local_830[0] != local_820) {
    operator_delete(local_830[0],local_820[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_810,"teleop_mux_source",(allocator *)psVar15);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
            ((sockaddr *)&local_410);
  uVar7 = rclcpp::Node::declare_parameter<int>
                    ((string *)this,(int *)local_810,(ParameterDescriptor_ *)0x0,bVar30);
  *(undefined4 *)(this + 0x388) = uVar7;
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
            ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
  if (local_810[0] != local_800) {
    operator_delete(local_810[0],local_800[0] + 1);
  }
  psVar15 = (string *)&(anonymous_namespace)::kTrackedKeypoints;
LAB_001b46f8:
  do {
    std::operator+("human_scale_table.",psVar15);
    rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_
              ((sockaddr *)&local_410);
    uVar34 = rclcpp::Node::declare_parameter<double>
                       ((string *)this,(double *)local_810,(ParameterDescriptor_ *)&local_410,false)
    ;
    p_Var32 = p_Var1;
    if (*(_Rb_tree_node_base **)(this + 1000) == (_Rb_tree_node_base *)0x0) {
LAB_001b47d0:
      p_Var12 = operator_new(0x48);
      lVar19 = *(long *)psVar15;
      lVar4 = *(long *)(psVar15 + 8);
      p_Var33 = p_Var12 + 0x20;
      *(_Rb_tree_node_base **)(p_Var12 + 0x20) = p_Var12 + 0x30;
      std::__cxx11::string::_M_construct<char*>(p_Var33,lVar19,lVar19 + lVar4);
      *(undefined8 *)(p_Var12 + 0x40) = 0;
      auVar36 = std::
                _Rb_tree<std::__cxx11::string,std::pair<std::__cxx11::string_const,double>,std::_Select1st<std::pair<std::__cxx11::string_const,double>>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,double>>>
                ::_M_get_insert_hint_unique_pos
                          ((_Rb_tree<std::__cxx11::string,std::pair<std::__cxx11::string_const,double>,std::_Select1st<std::pair<std::__cxx11::string_const,double>>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,double>>>
                            *)(this + 0x3d8),p_Var32,p_Var33);
      p_Var26 = auVar36._8_8_;
      p_Var32 = auVar36._0_8_;
      if (p_Var26 == (_Rb_tree_node_base *)0x0) {
        if (p_Var12 + 0x30 != *(_Rb_tree_node_base **)p_Var33) {
          operator_delete(*(_Rb_tree_node_base **)p_Var33,*(long *)(p_Var12 + 0x30) + 1);
        }
        operator_delete(p_Var12,0x48);
      }
      else {
        bVar30 = p_Var32 != (_Rb_tree_node_base *)0x0 || p_Var1 == p_Var26;
        if (p_Var32 == (_Rb_tree_node_base *)0x0 && p_Var1 != p_Var26) {
          std::__cxx11::string::compare(*(string **)(p_Var12 + 0x20));
          bVar30 = (bool)(extraout_var >> 7);
        }
        std::_Rb_tree_insert_and_rebalance(bVar30,p_Var12,p_Var26,p_Var1);
        *(long *)(this + 0x400) = *(long *)(this + 0x400) + 1;
        p_Var32 = p_Var12;
      }
    }
    else {
      __s2 = *(void **)psVar15;
      uVar2 = *(ulong *)(psVar15 + 8);
      p_Var33 = *(_Rb_tree_node_base **)(this + 1000);
      do {
        while( true ) {
          uVar3 = *(ulong *)(p_Var33 + 0x28);
          sVar24 = uVar3;
          if (uVar2 < uVar3) {
            sVar24 = uVar2;
          }
          if (sVar24 != 0) break;
LAB_001b4764:
          uVar11 = uVar3 - uVar2;
          if ((long)uVar11 < 0x80000000) {
            if (-0x80000001 < (long)uVar11) goto LAB_001b477c;
            goto LAB_001b63f4;
          }
LAB_001b4780:
          p_Var12 = p_Var33 + 0x10;
          p_Var32 = p_Var33;
          p_Var33 = *(_Rb_tree_node_base **)p_Var12;
          if (*(_Rb_tree_node_base **)p_Var12 == (_Rb_tree_node_base *)0x0) goto LAB_001b478c;
        }
        uVar8 = memcmp(*(void **)(p_Var33 + 0x20),__s2,sVar24);
        uVar11 = (ulong)uVar8;
        if (uVar8 == 0) goto LAB_001b4764;
LAB_001b477c:
        if (-1 < (int)uVar11) goto LAB_001b4780;
LAB_001b63f4:
        p_Var33 = *(_Rb_tree_node_base **)(p_Var33 + 0x18);
      } while (p_Var33 != (_Rb_tree_node_base *)0x0);
LAB_001b478c:
      if (p_Var1 == p_Var32) goto LAB_001b47d0;
      uVar3 = *(ulong *)(p_Var32 + 0x28);
      sVar24 = uVar3;
      if (uVar2 < uVar3) {
        sVar24 = uVar2;
      }
      if (sVar24 == 0) {
LAB_001b47b4:
        uVar11 = uVar2 - uVar3;
        if ((long)uVar11 < 0x80000000) {
          if ((long)uVar11 < -0x80000000) goto LAB_001b47d0;
          goto LAB_001b47cc;
        }
      }
      else {
        uVar8 = memcmp(__s2,*(void **)(p_Var32 + 0x20),sVar24);
        uVar11 = (ulong)uVar8;
        if (uVar8 == 0) goto LAB_001b47b4;
LAB_001b47cc:
        if ((int)uVar11 < 0) goto LAB_001b47d0;
      }
    }
    *(undefined8 *)(p_Var32 + 0x40) = uVar34;
    rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_
              ((ParameterDescriptor_<std::allocator<void>> *)&local_410);
    if (local_810[0] != local_800) {
      psVar15 = psVar15 + 0x20;
      operator_delete(local_810[0],local_800[0] + 1);
      if (psVar15 == (string *)&std::__ioinit) break;
      goto LAB_001b46f8;
    }
    psVar15 = psVar15 + 0x20;
  } while (psVar15 != (string *)&std::__ioinit);
  _local_910 = rclcpp::QoSInitialization::from_rmw((rmw_qos_profile_s *)rmw_qos_profile_sensor_data)
  ;
  this_02 = aSStack_a18;
  rclcpp::SensorDataQoS::SensorDataQoS(this_02,(QoSInitialization *)local_910);
  this_03 = (KeepLast *)&local_968;
  rclcpp::KeepLast::KeepLast(this_03,1);
  rclcpp::QoS::QoS((QoS *)local_910,(QoSInitialization *)this_03,
                   (rmw_qos_profile_s *)rmw_qos_profile_default);
  rclcpp::QoS::best_effort();
  puVar13 = (undefined8 *)rclcpp::QoS::durability_volatile();
  uStack_9b8 = puVar13[1];
  local_9c0 = *puVar13;
  uStack_9a8 = puVar13[3];
  uStack_9b0 = puVar13[2];
  uStack_998 = puVar13[5];
  local_9a0 = puVar13[4];
  uStack_988 = puVar13[7];
  uStack_990 = puVar13[6];
  uStack_978 = puVar13[9];
  local_980 = puVar13[8];
  local_970 = (allocator *)puVar13[10];
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_810,"control/target_poseL",local_970);
  rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)&local_410);
  uStack_320 = 0;
  local_328 = 0;
  uStack_310 = 0;
  local_318 = 0;
  uStack_300 = 0;
  local_308 = 0;
  pSVar29 = this_02;
  rclcpp::Node::
  create_publisher<geometry_msgs::msg::PoseStamped_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<geometry_msgs::msg::PoseStamped_<std::allocator<void>>,std::allocator<void>>>
            ((string *)this,(QoS *)local_810,(PublisherOptionsWithAllocator *)this_02);
  p_Var17 = p_Stack_be8;
  uVar34 = local_bf0;
  local_bf0 = 0;
  p_Stack_be8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var14 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x730);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x730) = p_Var17;
  *(undefined8 *)(this + 0x728) = uVar34;
  if (p_Var14 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var14);
    if (p_Stack_be8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_be8);
    }
  }
  rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
            ((PublisherOptionsWithAllocator<std::allocator<void>> *)&local_410);
  if (local_810[0] != local_800) {
    operator_delete(local_810[0],local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_810,"control/enableL",(allocator *)pSVar29);
  rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)&local_410);
  uStack_320 = 0;
  local_328 = 0;
  uStack_310 = 0;
  local_318 = 0;
  uStack_300 = 0;
  local_308 = 0;
  pSVar29 = this_02;
  rclcpp::Node::
  create_publisher<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>>>
            ((string *)this,(QoS *)local_810,(PublisherOptionsWithAllocator *)this_02);
  p_Var17 = p_Stack_bd8;
  uVar34 = local_be0;
  local_be0 = 0;
  p_Stack_bd8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var14 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x740);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x740) = p_Var17;
  *(undefined8 *)(this + 0x738) = uVar34;
  if (p_Var14 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var14);
    if (p_Stack_bd8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_bd8);
    }
  }
  rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
            ((PublisherOptionsWithAllocator<std::allocator<void>> *)&local_410);
  if (local_810[0] != local_800) {
    operator_delete(local_810[0],local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_810,"control/target_poseR",(allocator *)pSVar29);
  rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)&local_410);
  uStack_320 = 0;
  local_328 = 0;
  uStack_310 = 0;
  local_318 = 0;
  uStack_300 = 0;
  local_308 = 0;
  pSVar29 = this_02;
  rclcpp::Node::
  create_publisher<geometry_msgs::msg::PoseStamped_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<geometry_msgs::msg::PoseStamped_<std::allocator<void>>,std::allocator<void>>>
            ((string *)this,(QoS *)local_810,(PublisherOptionsWithAllocator *)this_02);
  p_Var17 = p_Stack_bc8;
  uVar34 = local_bd0;
  local_bd0 = 0;
  p_Stack_bc8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var14 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x750);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x750) = p_Var17;
  *(undefined8 *)(this + 0x748) = uVar34;
  if (p_Var14 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var14);
    if (p_Stack_bc8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_bc8);
    }
  }
  rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
            ((PublisherOptionsWithAllocator<std::allocator<void>> *)&local_410);
  if (local_810[0] != local_800) {
    operator_delete(local_810[0],local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_810,"control/enableR",(allocator *)pSVar29);
  rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)&local_410);
  uStack_320 = 0;
  local_328 = 0;
  uStack_310 = 0;
  local_318 = 0;
  uStack_300 = 0;
  local_308 = 0;
  pSVar29 = this_02;
  rclcpp::Node::
  create_publisher<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>>>
            ((string *)this,(QoS *)local_810,(PublisherOptionsWithAllocator *)this_02);
  p_Var17 = p_Stack_bb8;
  uVar34 = local_bc0;
  local_bc0 = 0;
  p_Stack_bb8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var14 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x760);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x760) = p_Var17;
  *(undefined8 *)(this + 0x758) = uVar34;
  if (p_Var14 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var14);
    if (p_Stack_bb8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_bb8);
    }
  }
  rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
            ((PublisherOptionsWithAllocator<std::allocator<void>> *)&local_410);
  if (local_810[0] != local_800) {
    operator_delete(local_810[0],local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_830,"control/gripperValueL",(allocator *)pSVar29);
  rclcpp::QoS::QoS((QoS *)local_910,10);
  rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)&local_410);
  uStack_320 = 0;
  local_328 = 0;
  uStack_310 = 0;
  local_318 = 0;
  uStack_300 = 0;
  local_308 = 0;
  psVar15 = (string *)rclcpp::Node::get_sub_namespace_abi_cxx11_();
  rclcpp::extend_name_with_sub_namespace((rclcpp *)local_830,psVar15,(string *)pSVar29);
  psVar15 = (string *)local_810;
  rclcpp::detail::
  create_publisher<std_msgs::msg::Float32_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<std_msgs::msg::Float32_<std::allocator<void>>,std::allocator<void>>,rclcpp::Node,rclcpp::Node>
            ((detail *)this,(Node *)this,(Node *)local_810,(string *)local_910,(QoS *)&local_410,
             (PublisherOptionsWithAllocator *)pCVar31);
  if (local_810[0] != local_800) {
    operator_delete(local_810[0],local_800[0] + 1);
  }
  p_Var17 = p_Stack_ba8;
  uVar34 = local_bb0;
  local_bb0 = 0;
  p_Stack_ba8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var14 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x770);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x770) = p_Var17;
  *(undefined8 *)(this + 0x768) = uVar34;
  if (p_Var14 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var14);
    if (p_Stack_ba8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_ba8);
    }
  }
  rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
            ((PublisherOptionsWithAllocator<std::allocator<void>> *)&local_410);
  if (local_830[0] != local_820) {
    operator_delete(local_830[0],local_820[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_830,"control/gripperValueR",(allocator *)psVar15);
  rclcpp::QoS::QoS((QoS *)local_910,10);
  rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)&local_410);
  uStack_320 = 0;
  local_328 = 0;
  uStack_310 = 0;
  local_318 = 0;
  uStack_300 = 0;
  local_308 = 0;
  psVar16 = (string *)rclcpp::Node::get_sub_namespace_abi_cxx11_();
  rclcpp::extend_name_with_sub_namespace((rclcpp *)local_830,psVar16,psVar15);
  psVar15 = (string *)local_810;
  rclcpp::detail::
  create_publisher<std_msgs::msg::Float32_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<std_msgs::msg::Float32_<std::allocator<void>>,std::allocator<void>>,rclcpp::Node,rclcpp::Node>
            ((detail *)this,(Node *)this,(Node *)local_810,(string *)local_910,(QoS *)&local_410,
             (PublisherOptionsWithAllocator *)pCVar31);
  if (local_810[0] != local_800) {
    operator_delete(local_810[0],local_800[0] + 1);
  }
  p_Var17 = p_Stack_b98;
  uVar34 = local_ba0;
  local_ba0 = 0;
  p_Stack_b98 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var14 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x780);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x780) = p_Var17;
  *(undefined8 *)(this + 0x778) = uVar34;
  if (p_Var14 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var14);
    if (p_Stack_b98 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b98);
    }
  }
  rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
            ((PublisherOptionsWithAllocator<std::allocator<void>> *)&local_410);
  if (local_830[0] != local_820) {
    operator_delete(local_830[0],local_820[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_830,"control/vr_joy_L",(allocator *)psVar15);
  rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)&local_410);
  uStack_320 = 0;
  local_328 = 0;
  uStack_310 = 0;
  local_318 = 0;
  uStack_300 = 0;
  local_308 = 0;
  psVar16 = (string *)rclcpp::Node::get_sub_namespace_abi_cxx11_();
  rclcpp::extend_name_with_sub_namespace((rclcpp *)local_830,psVar16,psVar15);
  psVar15 = (string *)local_810;
  rclcpp::detail::
  create_publisher<sensor_msgs::msg::Joy_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<sensor_msgs::msg::Joy_<std::allocator<void>>,std::allocator<void>>,rclcpp::Node,rclcpp::Node>
            ((detail *)this,(Node *)this,(Node *)local_810,(string *)this_02,(QoS *)&local_410,
             (PublisherOptionsWithAllocator *)pCVar31);
  if (local_810[0] != local_800) {
    operator_delete(local_810[0],local_800[0] + 1);
  }
  p_Var17 = p_Stack_b88;
  uVar34 = local_b90;
  local_b90 = 0;
  p_Stack_b88 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var14 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x790);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x790) = p_Var17;
  *(undefined8 *)(this + 0x788) = uVar34;
  if (p_Var14 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var14);
    if (p_Stack_b88 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b88);
    }
  }
  rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
            ((PublisherOptionsWithAllocator<std::allocator<void>> *)&local_410);
  if (local_830[0] != local_820) {
    operator_delete(local_830[0],local_820[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_830,"control/vr_joy_R",(allocator *)psVar15);
  rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)&local_410);
  uStack_320 = 0;
  local_328 = 0;
  uStack_310 = 0;
  local_318 = 0;
  uStack_300 = 0;
  local_308 = 0;
  psVar16 = (string *)rclcpp::Node::get_sub_namespace_abi_cxx11_();
  rclcpp::extend_name_with_sub_namespace((rclcpp *)local_830,psVar16,psVar15);
  psVar15 = (string *)local_810;
  rclcpp::detail::
  create_publisher<sensor_msgs::msg::Joy_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<sensor_msgs::msg::Joy_<std::allocator<void>>,std::allocator<void>>,rclcpp::Node,rclcpp::Node>
            ((detail *)this,(Node *)this,(Node *)local_810,(string *)this_02,(QoS *)&local_410,
             (PublisherOptionsWithAllocator *)pCVar31);
  if (local_810[0] != local_800) {
    operator_delete(local_810[0],local_800[0] + 1);
  }
  p_Var17 = p_Stack_b78;
  uVar34 = local_b80;
  local_b80 = 0;
  p_Stack_b78 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var14 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x7a0);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x7a0) = p_Var17;
  *(undefined8 *)(this + 0x798) = uVar34;
  if (p_Var14 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var14);
    if (p_Stack_b78 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b78);
    }
  }
  rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
            ((PublisherOptionsWithAllocator<std::allocator<void>> *)&local_410);
  if (local_830[0] != local_820) {
    operator_delete(local_830[0],local_820[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_810,"control/buttonX",(allocator *)psVar15);
  rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)&local_410);
  uStack_320 = 0;
  local_328 = 0;
  uStack_310 = 0;
  local_318 = 0;
  uStack_300 = 0;
  local_308 = 0;
  pSVar29 = this_02;
  rclcpp::Node::
  create_publisher<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>>>
            ((string *)this,(QoS *)local_810,(PublisherOptionsWithAllocator *)this_02);
  p_Var17 = p_Stack_b68;
  uVar34 = local_b70;
  local_b70 = 0;
  p_Stack_b68 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var14 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x7b0);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x7b0) = p_Var17;
  *(undefined8 *)(this + 0x7a8) = uVar34;
  if (p_Var14 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var14);
    if (p_Stack_b68 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b68);
    }
  }
  rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
            ((PublisherOptionsWithAllocator<std::allocator<void>> *)&local_410);
  if (local_810[0] != local_800) {
    operator_delete(local_810[0],local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_810,"control/buttonY",(allocator *)pSVar29);
  rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)&local_410);
  uStack_320 = 0;
  local_328 = 0;
  uStack_310 = 0;
  local_318 = 0;
  uStack_300 = 0;
  local_308 = 0;
  pSVar29 = this_02;
  rclcpp::Node::
  create_publisher<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>>>
            ((string *)this,(QoS *)local_810,(PublisherOptionsWithAllocator *)this_02);
  p_Var17 = p_Stack_b58;
  uVar34 = local_b60;
  local_b60 = 0;
  p_Stack_b58 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var14 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x7c0);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x7c0) = p_Var17;
  *(undefined8 *)(this + 0x7b8) = uVar34;
  if (p_Var14 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var14);
    if (p_Stack_b58 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b58);
    }
  }
  rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
            ((PublisherOptionsWithAllocator<std::allocator<void>> *)&local_410);
  if (local_810[0] != local_800) {
    operator_delete(local_810[0],local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_810,"control/buttonA",(allocator *)pSVar29);
  rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)&local_410);
  uStack_320 = 0;
  local_328 = 0;
  uStack_310 = 0;
  local_318 = 0;
  uStack_300 = 0;
  local_308 = 0;
  pSVar29 = this_02;
  rclcpp::Node::
  create_publisher<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>>>
            ((string *)this,(QoS *)local_810,(PublisherOptionsWithAllocator *)this_02);
  p_Var17 = p_Stack_b48;
  uVar34 = local_b50;
  local_b50 = 0;
  p_Stack_b48 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var14 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 2000);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 2000) = p_Var17;
  *(undefined8 *)(this + 0x7c8) = uVar34;
  if (p_Var14 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var14);
    if (p_Stack_b48 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b48);
    }
  }
  rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
            ((PublisherOptionsWithAllocator<std::allocator<void>> *)&local_410);
  if (local_810[0] != local_800) {
    operator_delete(local_810[0],local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_810,"control/buttonB",(allocator *)pSVar29);
  rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)&local_410);
  uStack_320 = 0;
  local_328 = 0;
  uStack_310 = 0;
  local_318 = 0;
  uStack_300 = 0;
  local_308 = 0;
  pSVar29 = this_02;
  rclcpp::Node::
  create_publisher<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>>>
            ((string *)this,(QoS *)local_810,(PublisherOptionsWithAllocator *)this_02);
  p_Var17 = p_Stack_b38;
  uVar34 = local_b40;
  local_b40 = 0;
  p_Stack_b38 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var14 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x7e0);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x7e0) = p_Var17;
  *(undefined8 *)(this + 0x7d8) = uVar34;
  if (p_Var14 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var14);
    if (p_Stack_b38 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b38);
    }
  }
  rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
            ((PublisherOptionsWithAllocator<std::allocator<void>> *)&local_410);
  if (local_810[0] != local_800) {
    operator_delete(local_810[0],local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_810,"control/Elbow_left",(allocator *)pSVar29);
  rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)&local_410);
  uStack_320 = 0;
  local_328 = 0;
  uStack_310 = 0;
  local_318 = 0;
  uStack_300 = 0;
  local_308 = 0;
  pSVar29 = this_02;
  rclcpp::Node::
  create_publisher<geometry_msgs::msg::PoseStamped_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<geometry_msgs::msg::PoseStamped_<std::allocator<void>>,std::allocator<void>>>
            ((string *)this,(QoS *)local_810,(PublisherOptionsWithAllocator *)this_02);
  p_Var17 = p_Stack_b28;
  uVar34 = local_b30;
  local_b30 = 0;
  p_Stack_b28 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var14 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x7f0);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x7f0) = p_Var17;
  *(undefined8 *)(this + 0x7e8) = uVar34;
  if (p_Var14 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var14);
    if (p_Stack_b28 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b28);
    }
  }
  rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
            ((PublisherOptionsWithAllocator<std::allocator<void>> *)&local_410);
  if (local_810[0] != local_800) {
    operator_delete(local_810[0],local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_810,"control/Elbow_right",(allocator *)pSVar29);
  rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)&local_410);
  uStack_320 = 0;
  local_328 = 0;
  uStack_310 = 0;
  local_318 = 0;
  uStack_300 = 0;
  local_308 = 0;
  pSVar29 = this_02;
  rclcpp::Node::
  create_publisher<geometry_msgs::msg::PoseStamped_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<geometry_msgs::msg::PoseStamped_<std::allocator<void>>,std::allocator<void>>>
            ((string *)this,(QoS *)local_810,(PublisherOptionsWithAllocator *)this_02);
  p_Var17 = p_Stack_b18;
  uVar34 = local_b20;
  local_b20 = 0;
  p_Stack_b18 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var14 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x800);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x800) = p_Var17;
  *(undefined8 *)(this + 0x7f8) = uVar34;
  if (p_Var14 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var14);
    if (p_Stack_b18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b18);
    }
  }
  rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
            ((PublisherOptionsWithAllocator<std::allocator<void>> *)&local_410);
  if (local_810[0] != local_800) {
    operator_delete(local_810[0],local_800[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_830,"control/vr_body",(allocator *)pSVar29);
  rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)&local_410);
  uStack_320 = 0;
  local_328 = 0;
  uStack_310 = 0;
  local_318 = 0;
  uStack_300 = 0;
  local_308 = 0;
  psVar15 = (string *)rclcpp::Node::get_sub_namespace_abi_cxx11_();
  rclcpp::extend_name_with_sub_namespace((rclcpp *)local_830,psVar15,(string *)pSVar29);
  psVar15 = (string *)local_810;
  rclcpp::detail::
  create_publisher<marvin_msgs::msg::VrBody_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<marvin_msgs::msg::VrBody_<std::allocator<void>>,std::allocator<void>>,rclcpp::Node,rclcpp::Node>
            ((detail *)this,(Node *)this,(Node *)local_810,(string *)&local_9c0,(QoS *)&local_410,
             (PublisherOptionsWithAllocator *)pCVar31);
  if (local_810[0] != local_800) {
    operator_delete(local_810[0],local_800[0] + 1);
  }
  p_Var17 = p_Stack_b08;
  uVar34 = local_b10;
  local_b10 = 0;
  p_Stack_b08 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var14 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x810);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x810) = p_Var17;
  *(undefined8 *)(this + 0x808) = uVar34;
  if (p_Var14 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var14);
    if (p_Stack_b08 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b08);
    }
  }
  rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
            ((PublisherOptionsWithAllocator<std::allocator<void>> *)&local_410);
  if (local_830[0] != local_820) {
    operator_delete(local_830[0],local_820[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_830,"control/vr_body_markers",(allocator *)psVar15);
  rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)&local_410);
  uStack_320 = 0;
  local_328 = 0;
  uStack_310 = 0;
  local_318 = 0;
  uStack_300 = 0;
  local_308 = 0;
  psVar16 = (string *)rclcpp::Node::get_sub_namespace_abi_cxx11_();
  rclcpp::extend_name_with_sub_namespace((rclcpp *)local_830,psVar16,psVar15);
  psVar15 = (string *)local_810;
  rclcpp::detail::
  create_publisher<visualization_msgs::msg::MarkerArray_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<visualization_msgs::msg::MarkerArray_<std::allocator<void>>,std::allocator<void>>,rclcpp::Node,rclcpp::Node>
            ((detail *)this,(Node *)this,(Node *)local_810,(string *)&local_9c0,(QoS *)&local_410,
             (PublisherOptionsWithAllocator *)pCVar31);
  auVar36 = _local_910;
  if (local_810[0] != local_800) {
    operator_delete(local_810[0],local_800[0] + 1);
    auVar36 = _local_910;
  }
  local_910 = (undefined1  [8])0x0;
  p_Stack_908 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  *(undefined1 (*) [16])(this + 0x818) = auVar36;
  if ((*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x820) !=
       (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release
                (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x820)),
     p_Stack_908 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_908);
  }
  rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
            ((PublisherOptionsWithAllocator<std::allocator<void>> *)&local_410);
  if (local_830[0] != local_820) {
    operator_delete(local_830[0],local_820[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_810,"info/vr_connected",(allocator *)psVar15);
  rclcpp::QoS::QoS((QoS *)local_910,10);
  rclcpp::PublisherOptionsBase::PublisherOptionsBase((PublisherOptionsBase *)&local_410);
  uStack_320 = 0;
  local_328 = 0;
  uStack_310 = 0;
  local_318 = 0;
  uStack_300 = 0;
  local_308 = 0;
  rclcpp::Node::
  create_publisher<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>,rclcpp::Publisher<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>>>
            ((string *)this,(QoS *)local_810,(PublisherOptionsWithAllocator *)local_910);
  p_Var17 = p_Stack_af8;
  uVar34 = local_b00;
  local_b00 = 0;
  p_Stack_af8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var14 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x830);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x830) = p_Var17;
  *(undefined8 *)(this + 0x828) = uVar34;
  if ((p_Var14 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var14),
     p_Stack_af8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_af8);
  }
  rclcpp::PublisherOptionsWithAllocator<std::allocator<void>>::~PublisherOptionsWithAllocator
            ((PublisherOptionsWithAllocator<std::allocator<void>> *)&local_410);
  if (local_810[0] != local_800) {
    operator_delete(local_810[0],local_800[0] + 1);
  }
  local_968 = this;
  rclcpp::SubscriptionOptionsBase::SubscriptionOptionsBase((SubscriptionOptionsBase *)&local_410);
  uStack_298 = 0;
  local_2a0 = 0;
  uStack_288 = 0;
  local_290 = 0;
  uStack_278 = 0;
  local_280 = 0;
  p_Var17 = operator_new(0x18);
  *(undefined ***)p_Var17 = &PTR___Sp_counted_ptr_inplace_00208170;
  local_910 = (undefined1  [8])0x0;
  *(undefined8 *)(p_Var17 + 8) = 0x100000001;
  p_Var14 = operator_new(0x90);
  *(undefined8 *)(p_Var14 + 8) = 0x100000001;
  *(undefined ***)p_Var14 = &PTR___Sp_counted_ptr_inplace_002081a8;
  *(undefined ***)(p_Var14 + 0x10) = &PTR__MessageMemoryStrategy_00207a88;
  *(undefined8 *)(p_Var14 + 0x18) = 0;
  *(undefined8 *)(p_Var14 + 0x20) = 0;
  *(undefined8 *)(p_Var14 + 0x38) = 0;
  *(undefined8 *)(p_Var14 + 0x30) = 0;
  *(undefined8 *)(p_Var14 + 0x50) = 0;
  *(undefined8 *)(p_Var14 + 0x48) = 0;
  *(undefined8 *)(p_Var14 + 0x60) = 0;
  puVar13 = operator_new(0x18);
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var14 + 0x20);
  puVar13[1] = 0x100000001;
  *puVar13 = &PTR___Sp_counted_ptr_inplace_00208aa0;
  *(undefined8 **)(p_Var14 + 0x18) = puVar13 + 2;
  *(undefined8 **)(p_Var14 + 0x20) = puVar13;
  if (p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18);
  }
  puVar13 = operator_new(0x18);
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var14 + 0x38);
  puVar13[1] = 0x100000001;
  *puVar13 = &PTR___Sp_counted_ptr_inplace_00208ad8;
  *(undefined8 **)(p_Var14 + 0x30) = puVar13 + 2;
  *(undefined8 **)(p_Var14 + 0x38) = puVar13;
  if (p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18);
  }
  puVar13 = operator_new(0x18);
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var14 + 0x50);
  puVar13[1] = 0x100000001;
  *puVar13 = &PTR___Sp_counted_ptr_inplace_00208b10;
  *(undefined8 **)(p_Var14 + 0x48) = puVar13 + 2;
  *(undefined8 **)(p_Var14 + 0x50) = puVar13;
  if (p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18);
  }
  rcutils_get_default_allocator(&local_c30);
  *(undefined8 *)(p_Var14 + 0x88) = local_c10;
  *(undefined8 *)(p_Var14 + 0x70) = uStack_c28;
  *(undefined8 *)(p_Var14 + 0x68) = local_c30;
  *(undefined8 *)(p_Var14 + 0x80) = uStack_c18;
  *(undefined8 *)(p_Var14 + 0x78) = uStack_c20;
  std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var17);
  local_910 = (undefined1  [8])(p_Var14 + 0x10);
  p_Stack_908 = p_Var14;
  rclcpp::Node::
  create_subscription<geometry_msgs::msg::PoseStamped_<std::allocator<void>>,ControllerUdpNode::ControllerUdpNode()::_lambda(std::shared_ptr<geometry_msgs::msg::PoseStamped_<std::allocator<void>>const>)_1_,std::allocator<void>,rclcpp::Subscription<geometry_msgs::msg::PoseStamped_<std::allocator<void>>,std::allocator<void>,geometry_msgs::msg::PoseStamped_<std::allocator<void>>,geometry_msgs::msg::PoseStamped_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<geometry_msgs::msg::PoseStamped_<std::allocator<void>>,std::allocator<void>>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<geometry_msgs::msg::PoseStamped_<std::allocator<void>>,std::allocator<void>>>
            (&local_af0,this,local_890,this_02,this_03,(sockaddr *)&local_410,(QoS *)local_910);
  p_Var17 = p_Stack_ae8;
  uVar34 = local_af0;
  local_af0 = 0;
  p_Stack_ae8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var14 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x840);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x840) = p_Var17;
  *(undefined8 *)(this + 0x838) = uVar34;
  if ((p_Var14 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var14),
     p_Stack_ae8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_ae8);
  }
  if (p_Stack_908 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_908);
  }
  rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void>>::~SubscriptionOptionsWithAllocator
            ((SubscriptionOptionsWithAllocator<std::allocator<void>> *)&local_410);
  local_968 = this;
  rclcpp::SubscriptionOptionsBase::SubscriptionOptionsBase((SubscriptionOptionsBase *)&local_410);
  uStack_298 = 0;
  local_2a0 = 0;
  uStack_288 = 0;
  local_290 = 0;
  uStack_278 = 0;
  local_280 = 0;
  p_Var17 = operator_new(0x18);
  *(undefined ***)p_Var17 = &PTR___Sp_counted_ptr_inplace_00208170;
  local_910 = (undefined1  [8])0x0;
  *(undefined8 *)(p_Var17 + 8) = 0x100000001;
  p_Var14 = operator_new(0x90);
  *(undefined8 *)(p_Var14 + 8) = 0x100000001;
  *(undefined ***)p_Var14 = &PTR___Sp_counted_ptr_inplace_002081a8;
  *(undefined ***)(p_Var14 + 0x10) = &PTR__MessageMemoryStrategy_00207a88;
  *(undefined8 *)(p_Var14 + 0x18) = 0;
  *(undefined8 *)(p_Var14 + 0x20) = 0;
  *(undefined8 *)(p_Var14 + 0x38) = 0;
  *(undefined8 *)(p_Var14 + 0x30) = 0;
  *(undefined8 *)(p_Var14 + 0x50) = 0;
  *(undefined8 *)(p_Var14 + 0x48) = 0;
  *(undefined8 *)(p_Var14 + 0x60) = 0;
  puVar13 = operator_new(0x18);
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var14 + 0x20);
  puVar13[1] = 0x100000001;
  *puVar13 = &PTR___Sp_counted_ptr_inplace_00208aa0;
  *(undefined8 **)(p_Var14 + 0x18) = puVar13 + 2;
  *(undefined8 **)(p_Var14 + 0x20) = puVar13;
  if (p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18);
  }
  puVar13 = operator_new(0x18);
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var14 + 0x38);
  puVar13[1] = 0x100000001;
  *puVar13 = &PTR___Sp_counted_ptr_inplace_00208ad8;
  *(undefined8 **)(p_Var14 + 0x30) = puVar13 + 2;
  *(undefined8 **)(p_Var14 + 0x38) = puVar13;
  if (p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18);
  }
  puVar13 = operator_new(0x18);
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var14 + 0x50);
  puVar13[1] = 0x100000001;
  *puVar13 = &PTR___Sp_counted_ptr_inplace_00208b10;
  *(undefined8 **)(p_Var14 + 0x48) = puVar13 + 2;
  *(undefined8 **)(p_Var14 + 0x50) = puVar13;
  if (p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18);
  }
  rcutils_get_default_allocator(&local_c30);
  *(undefined8 *)(p_Var14 + 0x88) = local_c10;
  *(undefined8 *)(p_Var14 + 0x70) = uStack_c28;
  *(undefined8 *)(p_Var14 + 0x68) = local_c30;
  *(undefined8 *)(p_Var14 + 0x80) = uStack_c18;
  *(undefined8 *)(p_Var14 + 0x78) = uStack_c20;
  std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var17);
  local_910 = (undefined1  [8])(p_Var14 + 0x10);
  p_Stack_908 = p_Var14;
  rclcpp::Node::
  create_subscription<geometry_msgs::msg::PoseStamped_<std::allocator<void>>,ControllerUdpNode::ControllerUdpNode()::_lambda(std::shared_ptr<geometry_msgs::msg::PoseStamped_<std::allocator<void>>const>)_2_,std::allocator<void>,rclcpp::Subscription<geometry_msgs::msg::PoseStamped_<std::allocator<void>>,std::allocator<void>,geometry_msgs::msg::PoseStamped_<std::allocator<void>>,geometry_msgs::msg::PoseStamped_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<geometry_msgs::msg::PoseStamped_<std::allocator<void>>,std::allocator<void>>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<geometry_msgs::msg::PoseStamped_<std::allocator<void>>,std::allocator<void>>>
            (&local_ae0,this,local_870,this_02,this_03,(sockaddr *)&local_410,(QoS *)local_910);
  p_Var17 = p_Stack_ad8;
  uVar34 = local_ae0;
  local_ae0 = 0;
  p_Stack_ad8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var14 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x850);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x850) = p_Var17;
  *(undefined8 *)(this + 0x848) = uVar34;
  if ((p_Var14 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var14),
     p_Stack_ad8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_ad8);
  }
  if (p_Stack_908 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_908);
  }
  rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void>>::~SubscriptionOptionsWithAllocator
            ((SubscriptionOptionsWithAllocator<std::allocator<void>> *)&local_410);
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_810,"info/base_local_state",(allocator *)this_02);
  rclcpp::QoS::QoS((QoS *)local_910,10);
  local_a50 = this;
  rclcpp::SubscriptionOptionsBase::SubscriptionOptionsBase((SubscriptionOptionsBase *)&local_410);
  uStack_298 = 0;
  local_2a0 = 0;
  uStack_288 = 0;
  local_290 = 0;
  uStack_278 = 0;
  local_280 = 0;
  p_Var17 = operator_new(0x18);
  *(undefined ***)p_Var17 = &PTR___Sp_counted_ptr_inplace_00208170;
  local_968 = (ControllerUdpNode *)0x0;
  *(undefined8 *)(p_Var17 + 8) = 0x100000001;
  p_Var14 = operator_new(0x90);
  *(undefined8 *)(p_Var14 + 8) = 0x100000001;
  *(undefined ***)p_Var14 = &PTR___Sp_counted_ptr_inplace_002081e0;
  *(undefined ***)(p_Var14 + 0x10) = &PTR__MessageMemoryStrategy_00207b30;
  *(undefined8 *)(p_Var14 + 0x18) = 0;
  *(undefined8 *)(p_Var14 + 0x20) = 0;
  *(undefined8 *)(p_Var14 + 0x38) = 0;
  *(undefined8 *)(p_Var14 + 0x30) = 0;
  *(undefined8 *)(p_Var14 + 0x50) = 0;
  *(undefined8 *)(p_Var14 + 0x48) = 0;
  *(undefined8 *)(p_Var14 + 0x60) = 0;
  puVar13 = operator_new(0x18);
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var14 + 0x20);
  puVar13[1] = 0x100000001;
  *puVar13 = &PTR___Sp_counted_ptr_inplace_00208b48;
  *(undefined8 **)(p_Var14 + 0x18) = puVar13 + 2;
  *(undefined8 **)(p_Var14 + 0x20) = puVar13;
  if (p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18);
  }
  puVar13 = operator_new(0x18);
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var14 + 0x38);
  puVar13[1] = 0x100000001;
  *puVar13 = &PTR___Sp_counted_ptr_inplace_00208ad8;
  *(undefined8 **)(p_Var14 + 0x30) = puVar13 + 2;
  *(undefined8 **)(p_Var14 + 0x38) = puVar13;
  if (p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18);
  }
  puVar13 = operator_new(0x18);
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var14 + 0x50);
  puVar13[1] = 0x100000001;
  *puVar13 = &PTR___Sp_counted_ptr_inplace_00208b10;
  *(undefined8 **)(p_Var14 + 0x48) = puVar13 + 2;
  *(undefined8 **)(p_Var14 + 0x50) = puVar13;
  if (p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18);
  }
  rcutils_get_default_allocator(&local_c30);
  *(undefined8 *)(p_Var14 + 0x88) = local_c10;
  *(undefined8 *)(p_Var14 + 0x70) = uStack_c28;
  *(undefined8 *)(p_Var14 + 0x68) = local_c30;
  *(undefined8 *)(p_Var14 + 0x80) = uStack_c18;
  *(undefined8 *)(p_Var14 + 0x78) = uStack_c20;
  std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var17);
  local_968 = (ControllerUdpNode *)(p_Var14 + 0x10);
  p_Stack_960 = p_Var14;
  rclcpp::Node::
  create_subscription<move::msg::State_<std::allocator<void>>,ControllerUdpNode::ControllerUdpNode()::_lambda(std::shared_ptr<move::msg::State_<std::allocator<void>>const>)_3_,std::allocator<void>,rclcpp::Subscription<move::msg::State_<std::allocator<void>>,std::allocator<void>,move::msg::State_<std::allocator<void>>,move::msg::State_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<move::msg::State_<std::allocator<void>>,std::allocator<void>>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<move::msg::State_<std::allocator<void>>,std::allocator<void>>>
            (&local_ad0,this,(string *)local_810,(QoS *)local_910,(KeepLast *)&local_a50,
             (sockaddr *)&local_410,this_03);
  p_Var17 = p_Stack_ac8;
  uVar34 = local_ad0;
  local_ad0 = 0;
  p_Stack_ac8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var14 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x860);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x860) = p_Var17;
  *(undefined8 *)(this + 0x858) = uVar34;
  if ((p_Var14 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var14),
     p_Stack_ac8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_ac8);
  }
  if (p_Stack_960 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_960);
  }
  rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void>>::~SubscriptionOptionsWithAllocator
            ((SubscriptionOptionsWithAllocator<std::allocator<void>> *)&local_410);
  if (local_810[0] != local_800) {
    operator_delete(local_810[0],local_800[0] + 1);
  }
  rclcpp::KeepLast::KeepLast((KeepLast *)&local_a50,1);
  rclcpp::QoS::QoS((QoS *)local_910,(QoSInitialization *)&local_a50,
                   (rmw_qos_profile_s *)rmw_qos_profile_default);
  rclcpp::QoS::reliable();
  puVar13 = (undefined8 *)rclcpp::QoS::transient_local();
  p_Stack_960 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)puVar13[1];
  local_968 = (ControllerUdpNode *)*puVar13;
  uStack_950 = puVar13[3];
  uStack_958 = puVar13[2];
  uStack_940 = puVar13[5];
  local_948 = puVar13[4];
  uStack_930 = puVar13[7];
  uStack_938 = puVar13[6];
  uStack_920 = puVar13[9];
  local_928 = puVar13[8];
  local_918 = (allocator *)puVar13[10];
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_810,"info/ik_request_mux/active_source",local_918);
  local_a60 = this;
  rclcpp::SubscriptionOptionsBase::SubscriptionOptionsBase((SubscriptionOptionsBase *)&local_410);
  uStack_298 = 0;
  local_2a0 = 0;
  uStack_288 = 0;
  local_290 = 0;
  uStack_278 = 0;
  local_280 = 0;
  p_Var17 = operator_new(0x18);
  *(undefined ***)p_Var17 = &PTR___Sp_counted_ptr_inplace_00208170;
  local_910 = (undefined1  [8])0x0;
  *(undefined8 *)(p_Var17 + 8) = 0x100000001;
  p_Var14 = operator_new(0x90);
  *(undefined8 *)(p_Var14 + 8) = 0x100000001;
  *(undefined ***)p_Var14 = &PTR___Sp_counted_ptr_inplace_00208218;
  *(undefined ***)(p_Var14 + 0x10) = &PTR__MessageMemoryStrategy_00207bd8;
  *(undefined8 *)(p_Var14 + 0x18) = 0;
  *(undefined8 *)(p_Var14 + 0x20) = 0;
  *(undefined8 *)(p_Var14 + 0x38) = 0;
  *(undefined8 *)(p_Var14 + 0x30) = 0;
  *(undefined8 *)(p_Var14 + 0x50) = 0;
  *(undefined8 *)(p_Var14 + 0x48) = 0;
  *(undefined8 *)(p_Var14 + 0x60) = 0;
  puVar13 = operator_new(0x18);
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var14 + 0x20);
  puVar13[1] = 0x100000001;
  *puVar13 = &PTR___Sp_counted_ptr_inplace_00208b80;
  *(undefined8 **)(p_Var14 + 0x18) = puVar13 + 2;
  *(undefined8 **)(p_Var14 + 0x20) = puVar13;
  if (p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18);
  }
  puVar13 = operator_new(0x18);
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var14 + 0x38);
  puVar13[1] = 0x100000001;
  *puVar13 = &PTR___Sp_counted_ptr_inplace_00208ad8;
  *(undefined8 **)(p_Var14 + 0x30) = puVar13 + 2;
  *(undefined8 **)(p_Var14 + 0x38) = puVar13;
  if (p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18);
  }
  puVar13 = operator_new(0x18);
  p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var14 + 0x50);
  puVar13[1] = 0x100000001;
  *puVar13 = &PTR___Sp_counted_ptr_inplace_00208b10;
  *(undefined8 **)(p_Var14 + 0x48) = puVar13 + 2;
  *(undefined8 **)(p_Var14 + 0x50) = puVar13;
  if (p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18);
  }
  rcutils_get_default_allocator(&local_c30);
  *(undefined8 *)(p_Var14 + 0x88) = local_c10;
  *(undefined8 *)(p_Var14 + 0x70) = uStack_c28;
  *(undefined8 *)(p_Var14 + 0x68) = local_c30;
  *(undefined8 *)(p_Var14 + 0x80) = uStack_c18;
  *(undefined8 *)(p_Var14 + 0x78) = uStack_c20;
  std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var17);
  local_910 = (undefined1  [8])(p_Var14 + 0x10);
  p_Stack_908 = p_Var14;
  rclcpp::Node::
  create_subscription<std_msgs::msg::Int32_<std::allocator<void>>,ControllerUdpNode::ControllerUdpNode()::_lambda(std::shared_ptr<std_msgs::msg::Int32_<std::allocator<void>>const>)_4_,std::allocator<void>,rclcpp::Subscription<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>,std_msgs::msg::Int32_<std::allocator<void>>,std_msgs::msg::Int32_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Int32_<std::allocator<void>>,std::allocator<void>>>
            ((KeepLast *)&local_a50,this,(string *)local_810,this_03,&local_a60,
             (sockaddr *)&local_410,(QoS *)local_910);
  p_Var17 = p_Stack_a48;
  pCVar31 = local_a50;
  local_a50 = (ControllerUdpNode *)0x0;
  p_Stack_a48 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var14 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x870);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x870) = p_Var17;
  *(ControllerUdpNode **)(this + 0x868) = pCVar31;
  if ((p_Var14 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var14),
     p_Stack_a48 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_a48);
  }
  if (p_Stack_908 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_908);
  }
  rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void>>::~SubscriptionOptionsWithAllocator
            ((SubscriptionOptionsWithAllocator<std::allocator<void>> *)&local_410);
  if (local_810[0] != local_800) {
    operator_delete(local_810[0],local_800[0] + 1);
  }
  if (this[0x380] != (ControllerUdpNode)0x0) {
    std::__cxx11::string::string<std::allocator<char>>
              ((string *)local_810,"control/footkey",(allocator *)this_03);
    rclcpp::QoS::QoS((QoS *)local_910,10);
    local_a60 = this;
    rclcpp::SubscriptionOptionsBase::SubscriptionOptionsBase((SubscriptionOptionsBase *)&local_410);
    uStack_298 = 0;
    local_2a0 = 0;
    uStack_288 = 0;
    local_290 = 0;
    uStack_278 = 0;
    local_280 = 0;
    p_Var17 = operator_new(0x18);
    *(undefined ***)p_Var17 = &PTR___Sp_counted_ptr_inplace_00208170;
    local_a50 = (ControllerUdpNode *)0x0;
    *(undefined8 *)(p_Var17 + 8) = 0x100000001;
    p_Var14 = operator_new(0x90);
    *(undefined8 *)(p_Var14 + 8) = 0x100000001;
    *(undefined ***)p_Var14 = &PTR___Sp_counted_ptr_inplace_00208250;
    *(undefined ***)(p_Var14 + 0x10) = &PTR__MessageMemoryStrategy_00207c80;
    *(undefined8 *)(p_Var14 + 0x18) = 0;
    *(undefined8 *)(p_Var14 + 0x20) = 0;
    *(undefined8 *)(p_Var14 + 0x38) = 0;
    *(undefined8 *)(p_Var14 + 0x30) = 0;
    *(undefined8 *)(p_Var14 + 0x50) = 0;
    *(undefined8 *)(p_Var14 + 0x48) = 0;
    *(undefined8 *)(p_Var14 + 0x60) = 0;
    puVar13 = operator_new(0x18);
    p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var14 + 0x20);
    puVar13[1] = 0x100000001;
    *puVar13 = &PTR___Sp_counted_ptr_inplace_00208bb8;
    *(undefined8 **)(p_Var14 + 0x18) = puVar13 + 2;
    *(undefined8 **)(p_Var14 + 0x20) = puVar13;
    if (p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18);
    }
    puVar13 = operator_new(0x18);
    p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var14 + 0x38);
    puVar13[1] = 0x100000001;
    *puVar13 = &PTR___Sp_counted_ptr_inplace_00208ad8;
    *(undefined8 **)(p_Var14 + 0x30) = puVar13 + 2;
    *(undefined8 **)(p_Var14 + 0x38) = puVar13;
    if (p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18);
    }
    puVar13 = operator_new(0x18);
    p_Var18 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(p_Var14 + 0x50);
    puVar13[1] = 0x100000001;
    *puVar13 = &PTR___Sp_counted_ptr_inplace_00208b10;
    *(undefined8 **)(p_Var14 + 0x48) = puVar13 + 2;
    *(undefined8 **)(p_Var14 + 0x50) = puVar13;
    if (p_Var18 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var18);
    }
    rcutils_get_default_allocator(&local_c30);
    *(undefined8 *)(p_Var14 + 0x88) = local_c10;
    *(undefined8 *)(p_Var14 + 0x70) = uStack_c28;
    *(undefined8 *)(p_Var14 + 0x68) = local_c30;
    *(undefined8 *)(p_Var14 + 0x80) = uStack_c18;
    *(undefined8 *)(p_Var14 + 0x78) = uStack_c20;
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var17);
    local_a50 = (ControllerUdpNode *)(p_Var14 + 0x10);
    p_Stack_a48 = p_Var14;
    rclcpp::Node::
    create_subscription<std_msgs::msg::Bool_<std::allocator<void>>,ControllerUdpNode::ControllerUdpNode()::_lambda(std::shared_ptr<std_msgs::msg::Bool_<std::allocator<void>>const>)_5_,std::allocator<void>,rclcpp::Subscription<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>,std_msgs::msg::Bool_<std::allocator<void>>,std_msgs::msg::Bool_<std::allocator<void>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>>>,rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Bool_<std::allocator<void>>,std::allocator<void>>>
              (&local_ac0,this,(string *)local_810,(QoS *)local_910,&local_a60,
               (sockaddr *)&local_410,(KeepLast *)&local_a50);
    p_Var17 = p_Stack_ab8;
    uVar34 = local_ac0;
    local_ac0 = 0;
    p_Stack_ab8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    p_Var14 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x880);
    *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x880) = p_Var17;
    *(undefined8 *)(this + 0x878) = uVar34;
    if ((p_Var14 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
       (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var14),
       p_Stack_ab8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_ab8);
    }
    if (p_Stack_a48 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_a48);
    }
    rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void>>::
    ~SubscriptionOptionsWithAllocator
              ((SubscriptionOptionsWithAllocator<std::allocator<void>> *)&local_410);
    if (local_810[0] != local_800) {
      operator_delete(local_810[0],local_800[0] + 1);
    }
    local_a50 = (ControllerUdpNode *)0x0;
    p_Stack_a48 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    local_910 = (undefined1  [8])publish_footkey_enable;
    p_Stack_908 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    local_900 = this;
    rclcpp::Node::
    create_wall_timer<long,std::ratio<1l,1000l>,std::_Bind<void(ControllerUdpNode::*(ControllerUdpNode*))()>>
              (&local_ab0,this,100,(QoS *)local_910,(KeepLast *)&local_a50);
    p_Var17 = p_Stack_aa8;
    uVar34 = local_ab0;
    local_ab0 = 0;
    p_Stack_aa8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    p_Var14 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x8e0);
    *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x8e0) = p_Var17;
    *(undefined8 *)(this + 0x8d8) = uVar34;
    if ((p_Var14 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
       (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var14),
       p_Stack_aa8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_aa8);
    }
    if (p_Stack_a48 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_a48);
    }
  }
  if ((g_rcutils_logging_initialized == '\0') && (iVar9 = rcutils_logging_initialize(), iVar9 != 0))
  {
    fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_teleop/src/controller_udp_node.cpp:336] error initializing logging: "
           ,1,0x8f,_stderr);
    rcutils_get_error_string((string *)local_810);
    rcutils_get_error_string((sockaddr *)&local_410);
    sVar24 = strlen((char *)&local_410);
    fwrite((string *)local_810,1,sVar24,_stderr);
    fwrite("\n",1,1,_stderr);
    rcutils_reset_error();
  }
  rclcpp::Node::get_logger();
  uVar34 = 0;
  if (local_910 != (undefined1  [8])0x0) {
    uVar34 = *(undefined8 *)local_910;
  }
  cVar6 = rcutils_logging_logger_is_enabled_for(uVar34,0x14);
  if (p_Stack_908 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_908);
  }
  if (cVar6 != '\0') {
    rclcpp::Node::get_logger();
    uVar34 = 0;
    if (local_910 != (undefined1  [8])0x0) {
      uVar34 = *(undefined8 *)local_910;
    }
    pcVar23 = "True";
    if (this[0x380] == (ControllerUdpNode)0x0) {
      pcVar23 = "False";
    }
    rcutils_log(&ControllerUdpNode()::__rcutils_logging_location,0x14,uVar34,"Glove mode: %s",
                pcVar23);
    if (p_Stack_908 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_908);
    }
  }
  lVar19 = std::__cxx11::string::rfind((char)&local_8b0,0x2e);
  plVar22 = local_8b0;
  if (lVar19 == -1) {
    local_410 = (ControllerUdpNode *)&local_400;
    std::__cxx11::string::_M_construct<char*>
              ((sockaddr *)&local_410,local_8b0,
               (ControllerUdpNode *)((long)local_8b0 + (long)local_8a8));
    if (local_408 == (ControllerUdpNode *)0x3fffffffffffffff) {
                    /* WARNING: Subroutine does not return */
      std::__throw_length_error("basic_string::append");
    }
    std::__cxx11::string::_M_append((char *)&local_410,0x1c1ec8);
LAB_001b5ca4:
    std::__cxx11::string::operator=((string *)(this + 0x5c8),(string *)&local_410);
    if (local_410 != (ControllerUdpNode *)&local_400) {
      operator_delete(local_410,(ulong)(local_400 + 1));
    }
    if ((g_rcutils_logging_initialized == '\0') &&
       (iVar9 = rcutils_logging_initialize(), iVar9 != 0)) {
      fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_teleop/src/controller_udp_node.cpp:340] error initializing logging: "
             ,1,0x8f,_stderr);
      rcutils_get_error_string((string *)local_810);
      rcutils_get_error_string((sockaddr *)&local_410);
      sVar24 = strlen((char *)&local_410);
      fwrite((string *)local_810,1,sVar24,_stderr);
      fwrite("\n",1,1,_stderr);
      rcutils_reset_error();
    }
    rclcpp::Node::get_logger();
    uVar34 = 0;
    if (local_910 != (undefined1  [8])0x0) {
      uVar34 = *(undefined8 *)local_910;
    }
    cVar6 = rcutils_logging_logger_is_enabled_for(uVar34,0x14);
    if (p_Stack_908 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_908);
    }
    if (cVar6 != '\0') {
      rclcpp::Node::get_logger();
      uVar34 = 0;
      if (local_910 != (undefined1  [8])0x0) {
        uVar34 = *(undefined8 *)local_910;
      }
      rcutils_log(&ControllerUdpNode()::__rcutils_logging_location,0x14,uVar34,
                  "subnet: %s; waiting for VR discovery",*(undefined8 *)(this + 0x5c8));
      if (p_Stack_908 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_908);
      }
    }
    uVar7 = make_bound_udp_socket(this_00,*(int *)(this + 0x63c));
    *(undefined4 *)(this + 0x654) = uVar7;
    uVar7 = make_bound_udp_socket(this_00,*(int *)(this + 0x640));
    *(undefined4 *)(this + 0x658) = uVar7;
    uVar7 = make_bound_udp_socket(this_00,*(int *)(this + 0x64c));
    *(undefined4 *)(this + 0x65c) = uVar7;
    local_408 = (ControllerUdpNode *)0x0;
    local_400 = (ControllerUdpNode *)
                std::
                _Function_handler<void(std::array<bool,4ul>const&),ControllerUdpNode::ControllerUdpNode()::{lambda(std::array<bool,4ul>const&)#6}>
                ::_M_manager;
    pcStack_3f8 = std::
                  _Function_handler<void(std::array<bool,4ul>const&),ControllerUdpNode::ControllerUdpNode()::{lambda(std::array<bool,4ul>const&)#6}>
                  ::_M_invoke;
    local_410 = this;
    this_01 = operator_new(0x78);
    RtudpReceiver::RtudpReceiver(this_01,(sockaddr *)&local_410);
    if (local_400 != (ControllerUdpNode *)0x0) {
      (*(code *)local_400)((sockaddr *)&local_410,(sockaddr *)&local_410,3);
    }
    this_04 = *(RtudpReceiver **)(this + 0x670);
    *(RtudpReceiver **)(this + 0x670) = this_01;
    if (this_04 != (RtudpReceiver *)0x0) {
      RtudpReceiver::~RtudpReceiver(this_04);
      operator_delete(this_04,0x78);
      this_01 = *(RtudpReceiver **)(this + 0x670);
    }
    cVar6 = RtudpReceiver::start(this_01,this_00);
    if (cVar6 == '\0') {
      prVar25 = (runtime_error *)__cxa_allocate_exception(0x10);
      std::runtime_error::runtime_error
                (prVar25,"bind RTUDP button receiver on UDP port 9870 failed");
                    /* WARNING: Subroutine does not return */
      __cxa_throw(prVar25,&std::runtime_error::typeinfo,std::runtime_error::~runtime_error);
    }
    paVar28 = (allocator *)0x0;
    iVar9 = socket(2,2,0);
    *(int *)(this + 0x660) = iVar9;
    if (iVar9 < 0) {
      prVar25 = (runtime_error *)__cxa_allocate_exception(0x10);
      std::__cxx11::string::string<std::allocator<char>>
                ((string *)&local_410,"create discovery socket",paVar28);
      (anonymous_namespace)::socket_error((_anonymous_namespace_ *)&local_410,extraout_x1);
      std::runtime_error::runtime_error(prVar25,(string *)local_810);
      if (local_810[0] != local_800) {
        operator_delete(local_810[0],local_800[0] + 1);
      }
      if (local_410 != (ControllerUdpNode *)&local_400) {
        operator_delete(local_410,(ulong)(local_400 + 1));
      }
                    /* WARNING: Subroutine does not return */
      __cxa_throw(prVar25,&std::runtime_error::typeinfo,std::runtime_error::~runtime_error);
    }
    set_socket_option(iVar9,2);
    local_408 = (ControllerUdpNode *)0x0;
    iVar9 = *(int *)(this + 0x660);
    local_410 = (ControllerUdpNode *)
                (ulong)CONCAT22((ushort)(*(uint *)(this + 0x650) >> 8) & 0xff |
                                (ushort)((*(uint *)(this + 0x650) & 0xff00ff) << 8),2);
    iVar10 = inet_pton(2,*(char **)(this + 0x5a8),(void *)((long)&local_410 + 4));
    if (iVar10 == 1) {
      iVar9 = bind(iVar9,(sockaddr *)&local_410,0x10);
      if (iVar9 != 0) goto LAB_001b5e64;
    }
    else {
      piVar20 = __errno_location();
      *piVar20 = 0x16;
LAB_001b5e64:
      if ((g_rcutils_logging_initialized == '\0') &&
         (iVar9 = rcutils_logging_initialize(), iVar9 != 0)) {
        fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_teleop/src/controller_udp_node.cpp:357] error initializing logging: "
               ,1,0x8f,_stderr);
        rcutils_get_error_string((string *)local_810);
        rcutils_get_error_string((sockaddr *)&local_410);
        sVar24 = strlen((char *)&local_410);
        fwrite((string *)local_810,1,sVar24,_stderr);
        fwrite("\n",1,1,_stderr);
        rcutils_reset_error();
      }
      rclcpp::Node::get_logger();
      uVar34 = 0;
      if (local_910 != (undefined1  [8])0x0) {
        uVar34 = *(undefined8 *)local_910;
      }
      cVar6 = rcutils_logging_logger_is_enabled_for(uVar34,0x1e);
      if (p_Stack_908 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_908);
      }
      if (cVar6 != '\0') {
        rclcpp::Node::get_logger();
        uVar34 = 0;
        if (local_910 != (undefined1  [8])0x0) {
          uVar34 = *(undefined8 *)local_910;
        }
        piVar20 = __errno_location();
        pcVar23 = strerror(*piVar20);
        rcutils_log(&ControllerUdpNode()::__rcutils_logging_location,0x1e,uVar34,
                    "Could not bind discovery socket: %s",pcVar23);
        if (p_Stack_908 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
          std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_908);
        }
      }
    }
    set_nonblocking(*(int *)(this + 0x660));
    uVar7 = make_unbound_udp_socket(true);
    *(undefined4 *)(this + 0x664) = uVar7;
    uVar7 = make_unbound_udp_socket(true);
    *(undefined4 *)(this + 0x668) = uVar7;
    uVar7 = make_unbound_udp_socket(true);
    *(undefined4 *)(this + 0x66c) = uVar7;
    rclcpp::Node::get_clock();
    p_Stack_908 = p_Stack_a58;
    local_910 = (undefined1  [8])local_a60;
    p_Stack_a58 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    local_a60 = (ControllerUdpNode *)0x0;
    p_Stack_a48 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
    local_a50 = (ControllerUdpNode *)0x0;
    pBVar21 = operator_new(0x268);
    tf2_ros::Buffer::Buffer(pBVar21,(QoS *)local_910,10000000000,(KeepLast *)&local_a50);
    if (p_Stack_a48 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_a48);
    }
    if (p_Stack_908 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_908);
    }
    plVar22 = *(long **)(this + 0x710);
    *(Buffer **)(this + 0x710) = pBVar21;
    if (plVar22 != (long *)0x0) {
      (**(code **)(*plVar22 + 0x28))();
    }
    if (p_Stack_a58 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_a58);
    }
    lVar19 = *(long *)(this + 0x710);
    puVar13 = operator_new(0xa8);
    puVar13[1] = 0x100000001;
    *puVar13 = &PTR___Sp_counted_ptr_inplace_00208100;
    tf2_ros::TransformListener::TransformListener
              ((TransformListener *)(puVar13 + 2),(BufferCore *)(lVar19 + 0x10),true);
    p_Var17 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x720);
    *(TransformListener **)(this + 0x718) = (TransformListener *)(puVar13 + 2);
    *(undefined8 **)(this + 0x720) = puVar13;
    if (p_Var17 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var17);
    }
    if (this[900] != (ControllerUdpNode)0x0) {
      local_bf8 = 0;
      local_910 = (undefined1  [8])operator_new(0x20);
      *(undefined ***)local_910 = &PTR___State_impl_00207db8;
      *(ControllerUdpNode **)((long)local_910 + 8) = this;
      *(code **)((long)local_910 + 0x10) = tcp_session_loop;
      *(undefined8 *)((long)local_910 + 0x18) = 0;
      std::thread::_M_start_thread(&local_bf8,(QoS *)local_910,0);
      if (local_910 != (undefined1  [8])0x0) {
        (**(code **)(*(long *)local_910 + 8))();
      }
      if (*(long *)(this + 0x688) != 0) {
                    /* WARNING: Subroutine does not return */
        std::terminate();
      }
      *(undefined8 *)(this + 0x688) = local_bf8;
      if (g_rcutils_logging_initialized == '\0') goto LAB_001b6d84;
      goto LAB_001b6014;
    }
    this[0x678] = (ControllerUdpNode)0x1;
    if ((g_rcutils_logging_initialized == '\0') &&
       (iVar9 = rcutils_logging_initialize(), iVar9 != 0)) {
      fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_teleop/src/controller_udp_node.cpp:374] error initializing logging: "
             ,1,0x8f,_stderr);
      rcutils_get_error_string((string *)local_810);
      rcutils_get_error_string((sockaddr *)&local_410);
      sVar24 = strlen((char *)&local_410);
      fwrite((string *)local_810,1,sVar24,_stderr);
      fwrite("\n",1,1,_stderr);
      rcutils_reset_error();
    }
    rclcpp::Node::get_logger();
    uVar34 = 0;
    if (local_910 != (undefined1  [8])0x0) {
      uVar34 = *(undefined8 *)local_910;
    }
    cVar6 = rcutils_logging_logger_is_enabled_for(uVar34,0x14);
    if (p_Stack_908 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_908);
    }
    if (cVar6 == '\0') goto LAB_001b6048;
    rclcpp::Node::get_logger();
    uVar34 = 0;
    if (local_910 != (undefined1  [8])0x0) {
      uVar34 = *(undefined8 *)local_910;
    }
    rcutils_log(&ControllerUdpNode()::__rcutils_logging_location,0x14,uVar34,
                "TCP session manager disabled by parameter enable_tcp=false");
  }
  else {
    local_410 = (ControllerUdpNode *)&local_400;
    pCVar31 = (ControllerUdpNode *)(lVar19 + 1U);
    if (local_8a8 < (ControllerUdpNode *)(lVar19 + 1U)) {
      pCVar31 = local_8a8;
    }
    if ((ControllerUdpNode *)((long)local_8b0 + (long)pCVar31) == (ControllerUdpNode *)0x0 ||
        local_8b0 != (long *)0x0) {
      local_910 = (undefined1  [8])pCVar31;
      if (pCVar31 < (ControllerUdpNode *)0x10) {
        if (pCVar31 == (ControllerUdpNode *)0x1) {
          local_400 = (ControllerUdpNode *)CONCAT71(local_400._1_7_,(char)*local_8b0);
        }
        else if (pCVar31 != (ControllerUdpNode *)0x0) goto LAB_001b68d4;
      }
      else {
        local_410 = (ControllerUdpNode *)
                    std::__cxx11::string::_M_create((ulong *)&local_410,(ulong)local_910);
        local_400 = (ControllerUdpNode *)local_910;
LAB_001b68d4:
        memcpy(local_410,plVar22,(size_t)pCVar31);
      }
      local_410[(long)local_910] = (ControllerUdpNode)0x0;
      local_408 = (ControllerUdpNode *)local_910;
      goto LAB_001b5ca4;
    }
    std::__throw_logic_error("basic_string::_M_construct null not valid");
LAB_001b6d84:
    iVar9 = rcutils_logging_initialize();
    if (iVar9 != 0) {
      fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_teleop/src/controller_udp_node.cpp:371] error initializing logging: "
             ,1,0x8f,_stderr);
      rcutils_get_error_string((string *)local_810);
      rcutils_get_error_string((sockaddr *)&local_410);
      sVar24 = strlen((char *)&local_410);
      fwrite((string *)local_810,1,sVar24,_stderr);
      fwrite("\n",1,1,_stderr);
      rcutils_reset_error();
    }
LAB_001b6014:
    rclcpp::Node::get_logger();
    uVar34 = 0;
    if (local_910 != (undefined1  [8])0x0) {
      uVar34 = *(undefined8 *)local_910;
    }
    cVar6 = rcutils_logging_logger_is_enabled_for(uVar34,0x14);
    if (p_Stack_908 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_908);
    }
    if (cVar6 == '\0') goto LAB_001b6048;
    rclcpp::Node::get_logger();
    uVar34 = 0;
    if (local_910 != (undefined1  [8])0x0) {
      uVar34 = *(undefined8 *)local_910;
    }
    rcutils_log(&ControllerUdpNode()::__rcutils_logging_location,0x14,uVar34,
                "TCP session manager listening on port %d",*(undefined4 *)(this + 0x638));
  }
  if (p_Stack_908 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_908);
  }
LAB_001b6048:
  local_a50 = (ControllerUdpNode *)0x0;
  p_Stack_a48 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_910 = (undefined1  [8])poll_udp;
  p_Stack_908 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_900 = this;
  rclcpp::Node::
  create_wall_timer<long,std::ratio<1l,1000l>,std::_Bind<void(ControllerUdpNode::*(ControllerUdpNode*))()>>
            (&local_aa0,this,1,(QoS *)local_910,(KeepLast *)&local_a50);
  p_Var17 = p_Stack_a98;
  uVar34 = local_aa0;
  local_aa0 = 0;
  p_Stack_a98 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var14 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x890);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x890) = p_Var17;
  *(undefined8 *)(this + 0x888) = uVar34;
  if ((p_Var14 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var14),
     p_Stack_a98 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_a98);
  }
  if (p_Stack_a48 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_a48);
  }
  local_a50 = (ControllerUdpNode *)0x0;
  p_Stack_a48 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_910 = (undefined1  [8])listen_discovery;
  p_Stack_908 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_900 = this;
  rclcpp::Node::
  create_wall_timer<long,std::ratio<1l,1l>,std::_Bind<void(ControllerUdpNode::*(ControllerUdpNode*))()>>
            (&local_a90,this,1,(QoS *)local_910,(KeepLast *)&local_a50);
  p_Var17 = p_Stack_a88;
  uVar34 = local_a90;
  local_a90 = 0;
  p_Stack_a88 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var14 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x8a0);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x8a0) = p_Var17;
  *(undefined8 *)(this + 0x898) = uVar34;
  if ((p_Var14 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var14),
     p_Stack_a88 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_a88);
  }
  if (p_Stack_a48 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_a48);
  }
  local_a50 = (ControllerUdpNode *)0x0;
  p_Stack_a48 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_910 = (undefined1  [8])send_broadcast;
  p_Stack_908 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_900 = this;
  rclcpp::Node::
  create_wall_timer<long,std::ratio<1l,1l>,std::_Bind<void(ControllerUdpNode::*(ControllerUdpNode*))()>>
            (&local_a80,this,1,(QoS *)local_910,(KeepLast *)&local_a50);
  p_Var17 = p_Stack_a78;
  uVar34 = local_a80;
  local_a80 = 0;
  p_Stack_a78 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var14 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x8b0);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x8b0) = p_Var17;
  *(undefined8 *)(this + 0x8a8) = uVar34;
  if ((p_Var14 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var14),
     p_Stack_a78 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_a78);
  }
  if (p_Stack_a48 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_a48);
  }
  local_a50 = (ControllerUdpNode *)0x0;
  p_Stack_a48 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_910 = (undefined1  [8])maintain_rtudp_link;
  p_Stack_908 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_900 = this;
  rclcpp::Node::
  create_wall_timer<long,std::ratio<1l,1l>,std::_Bind<void(ControllerUdpNode::*(ControllerUdpNode*))()>>
            (&local_a70,this,1,(QoS *)local_910,(KeepLast *)&local_a50);
  p_Var17 = p_Stack_a68;
  uVar34 = local_a70;
  local_a70 = 0;
  p_Stack_a68 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var14 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x8c0);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x8c0) = p_Var17;
  *(undefined8 *)(this + 0x8b8) = uVar34;
  if ((p_Var14 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var14),
     p_Stack_a68 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_a68);
  }
  if (p_Stack_a48 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_a48);
  }
  local_a50 = (ControllerUdpNode *)0x0;
  p_Stack_a48 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_910 = (undefined1  [8])publish_vr_connected;
  p_Stack_908 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  local_900 = this;
  rclcpp::Node::
  create_wall_timer<long,std::ratio<1l,1l>,std::_Bind<void(ControllerUdpNode::*(ControllerUdpNode*))()>>
            (&local_a60,this,1,(QoS *)local_910,(KeepLast *)&local_a50);
  p_Var17 = p_Stack_a58;
  pCVar31 = local_a60;
  local_a60 = (ControllerUdpNode *)0x0;
  p_Stack_a58 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  p_Var14 = *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x8d0);
  *(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x8d0) = p_Var17;
  *(ControllerUdpNode **)(this + 0x8c8) = pCVar31;
  if ((p_Var14 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) &&
     (std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Var14),
     p_Stack_a58 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0)) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_a58);
  }
  if (p_Stack_a48 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_a48);
  }
  if ((g_rcutils_logging_initialized == '\0') && (iVar9 = rcutils_logging_initialize(), iVar9 != 0))
  {
    fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_teleop/src/controller_udp_node.cpp:385] error initializing logging: "
           ,1,0x8f,_stderr);
    rcutils_get_error_string((string *)local_810);
    rcutils_get_error_string((sockaddr *)&local_410);
    sVar24 = strlen((char *)&local_410);
    fwrite((string *)local_810,1,sVar24,_stderr);
    fwrite("\n",1,1,_stderr);
    rcutils_reset_error();
  }
  rclcpp::Node::get_logger();
  uVar34 = 0;
  if (local_910 != (undefined1  [8])0x0) {
    uVar34 = *(undefined8 *)local_910;
  }
  cVar6 = rcutils_logging_logger_is_enabled_for(uVar34,0x14);
  if (p_Stack_908 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_908);
  }
  if (cVar6 != '\0') {
    rclcpp::Node::get_logger();
    uVar34 = 0;
    if (local_910 != (undefined1  [8])0x0) {
      uVar34 = *(undefined8 *)local_910;
    }
    rcutils_log(&ControllerUdpNode()::__rcutils_logging_location,0x14,uVar34,
                "Listening UDP on %s:%d, %d, %d",*(undefined8 *)(this + 0x588),
                *(undefined4 *)(this + 0x63c),*(undefined4 *)(this + 0x640),
                *(undefined4 *)(this + 0x64c));
    if (p_Stack_908 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_908);
    }
  }
  if ((g_rcutils_logging_initialized == '\0') && (iVar9 = rcutils_logging_initialize(), iVar9 != 0))
  {
    fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_teleop/src/controller_udp_node.cpp:388] error initializing logging: "
           ,1,0x8f,_stderr);
    rcutils_get_error_string((string *)local_810);
    rcutils_get_error_string((sockaddr *)&local_410);
    sVar24 = strlen((char *)&local_410);
    fwrite((string *)local_810,1,sVar24,_stderr);
    fwrite("\n",1,1,_stderr);
    rcutils_reset_error();
  }
  rclcpp::Node::get_logger();
  uVar34 = 0;
  if (local_910 != (undefined1  [8])0x0) {
    uVar34 = *(undefined8 *)local_910;
  }
  cVar6 = rcutils_logging_logger_is_enabled_for(uVar34,0x14);
  if (p_Stack_908 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_908);
  }
  if (cVar6 != '\0') {
    rclcpp::Node::get_logger();
    uVar34 = 0;
    if (local_910 != (undefined1  [8])0x0) {
      uVar34 = *(undefined8 *)local_910;
    }
    rcutils_log(&ControllerUdpNode()::__rcutils_logging_location,0x14,uVar34,
                "RTUDP XYAB receiver listening on %s:9870 (PICO control port 9871)",
                *(undefined8 *)(this + 0x588));
    if (p_Stack_908 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_908);
    }
  }
  if ((g_rcutils_logging_initialized == '\0') && (iVar9 = rcutils_logging_initialize(), iVar9 != 0))
  {
    fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_teleop/src/controller_udp_node.cpp:391] error initializing logging: "
           ,1,0x8f,_stderr);
    rcutils_get_error_string((string *)local_810);
    rcutils_get_error_string((sockaddr *)&local_410);
    sVar24 = strlen((char *)&local_410);
    fwrite((string *)local_810,1,sVar24,_stderr);
    fwrite("\n",1,1,_stderr);
    rcutils_reset_error();
  }
  rclcpp::Node::get_logger();
  uVar34 = 0;
  if (local_910 != (undefined1  [8])0x0) {
    uVar34 = *(undefined8 *)local_910;
  }
  cVar6 = rcutils_logging_logger_is_enabled_for(uVar34,0x14);
  if (p_Stack_908 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_908);
  }
  if (cVar6 != '\0') {
    rclcpp::Node::get_logger();
    uVar34 = 0;
    if (local_910 != (undefined1  [8])0x0) {
      uVar34 = *(undefined8 *)local_910;
    }
    rcutils_log(*(undefined8 *)(this + 0x3a8),*(undefined8 *)(this + 0x3b0),
                &ControllerUdpNode()::__rcutils_logging_location,0x14,uVar34,
                "EEF feedback %.1f Hz; visual debug %.1f Hz");
    if (p_Stack_908 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_908);
    }
  }
  if ((g_rcutils_logging_initialized == '\0') && (iVar9 = rcutils_logging_initialize(), iVar9 != 0))
  {
    fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_teleop/src/controller_udp_node.cpp:394] error initializing logging: "
           ,1,0x8f,_stderr);
    rcutils_get_error_string((string *)local_810);
    rcutils_get_error_string((sockaddr *)&local_410);
    sVar24 = strlen((char *)&local_410);
    fwrite((string *)local_810,1,sVar24,_stderr);
    fwrite("\n",1,1,_stderr);
    rcutils_reset_error();
  }
  rclcpp::Node::get_logger();
  uVar34 = 0;
  if (local_910 != (undefined1  [8])0x0) {
    uVar34 = *(undefined8 *)local_910;
  }
  cVar6 = rcutils_logging_logger_is_enabled_for(uVar34,0x14);
  if (p_Stack_908 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_908);
  }
  if (cVar6 != '\0') {
    rclcpp::Node::get_logger();
    uVar34 = 0;
    if (local_910 != (undefined1  [8])0x0) {
      uVar34 = *(undefined8 *)local_910;
    }
    rcutils_log(&ControllerUdpNode()::__rcutils_logging_location,0x14,uVar34,
                "EEF feedback topics: %s / %s",local_890[0],local_870[0]);
    if (p_Stack_908 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_908);
    }
  }
  if (local_870[0] != local_860) {
    operator_delete(local_870[0],local_860[0] + 1);
  }
  if (local_890[0] != local_880) {
    operator_delete(local_890[0],local_880[0] + 1);
  }
  if (local_8b0 != local_8a0) {
    operator_delete(local_8b0,local_8a0[0] + 1);
  }
  if (local_8 - ___stack_chk_guard == 0) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
}

