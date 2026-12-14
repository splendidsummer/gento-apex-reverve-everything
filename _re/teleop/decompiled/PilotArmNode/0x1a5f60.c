// Pilot_arm_node::pin_init

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* Pilot_arm_node::pin_init() */

void __thiscall Pilot_arm_node::pin_init(Pilot_arm_node *this)

{
  ModelTpl<double,0,pinocchio::JointCollectionDefaultTpl> *this_00;
  _Rb_tree_node_base *p_Var1;
  long lVar2;
  long lVar3;
  double *__n;
  double *pdVar4;
  string *__s2;
  double *pdVar5;
  char cVar6;
  uint uVar9;
  Pilot_arm_node PVar7;
  bool bVar8;
  int iVar10;
  int iVar11;
  undefined8 uVar12;
  void *pvVar13;
  void *pvVar14;
  undefined8 *puVar15;
  long *plVar16;
  ulong uVar17;
  runtime_error *this_01;
  ulong uVar18;
  ostream *poVar19;
  size_t sVar20;
  byte extraout_var;
  invalid_argument *this_02;
  allocator *paVar21;
  long lVar22;
  long lVar23;
  long lVar24;
  long extraout_x8;
  Pilot_arm_node *pPVar25;
  Pilot_arm_node *extraout_x9;
  Pilot_arm_node *pPVar26;
  Pilot_arm_node *extraout_x10;
  _Rb_tree_node_base *p_Var27;
  long lVar28;
  long *plVar29;
  _Rb_tree_node_base *p_Var30;
  _Rb_tree_node_base *p_Var31;
  undefined1 auVar32 [16];
  undefined8 local_1f10;
  undefined8 uStack_1f08;
  ModelTpl<double,0,pinocchio::JointCollectionDefaultTpl> *local_1f00;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_1ef8;
  long *local_1ef0;
  long lStack_1ee8;
  long local_1ee0 [2];
  undefined8 local_1ed0;
  undefined8 uStack_1ec8;
  undefined8 uStack_1ec0;
  undefined8 uStack_1eb8;
  undefined8 local_1eb0;
  undefined8 uStack_1ea8;
  ModelTpl<double,0,pinocchio::JointCollectionDefaultTpl> aMStack_1ea0 [24];
  undefined8 local_1e88;
  undefined8 uStack_1e80;
  undefined8 local_1e78;
  undefined8 uStack_1e70;
  undefined8 local_1e68;
  undefined8 uStack_1e60;
  undefined8 local_1e58;
  undefined8 uStack_1e50;
  undefined8 uStack_1e48;
  undefined8 uStack_1e40;
  undefined8 local_1e38;
  undefined8 uStack_1e30;
  undefined8 uStack_1e28;
  undefined8 uStack_1e20;
  undefined8 local_1e18;
  undefined8 uStack_1e10;
  undefined8 uStack_1e08;
  undefined8 uStack_1e00;
  undefined8 local_1df8;
  undefined8 uStack_1df0;
  undefined8 uStack_1de8;
  undefined8 uStack_1de0;
  undefined8 local_1dd8;
  undefined8 uStack_1dd0;
  undefined8 uStack_1dc8;
  undefined8 uStack_1dc0;
  undefined8 local_1db8;
  undefined8 uStack_1db0;
  undefined8 uStack_1da8;
  undefined8 uStack_1da0;
  undefined8 local_1d98;
  undefined8 uStack_1d90;
  undefined8 local_1d88;
  undefined8 uStack_1d80;
  undefined8 local_1d78;
  undefined8 uStack_1d70;
  undefined8 uStack_1d68;
  undefined8 uStack_1d60;
  undefined8 local_1d58;
  undefined8 uStack_1d50;
  undefined8 uStack_1d48;
  undefined8 uStack_1d40;
  undefined4 local_1d30 [2];
  undefined8 local_1d28;
  undefined4 *local_1d20;
  undefined4 *local_1d18;
  undefined8 uStack_1d10;
  undefined8 local_1d08;
  undefined8 uStack_1d00;
  undefined8 local_1cf8;
  undefined8 uStack_1cf0;
  undefined8 local_1ce8;
  undefined8 uStack_1ce0;
  undefined8 *local_1cd8;
  undefined8 uStack_1cd0;
  undefined8 local_1cc8;
  undefined8 uStack_1cc0;
  undefined8 local_1cb8;
  undefined8 uStack_1cb0;
  undefined8 local_1ca8;
  undefined8 uStack_1ca0;
  undefined8 local_1c98;
  undefined8 uStack_1c90;
  undefined8 local_1c88;
  undefined8 *puStack_1c80;
  undefined8 local_1c78;
  undefined8 uStack_1c70;
  undefined8 local_1c68;
  undefined8 uStack_1c60;
  undefined8 *local_1c58;
  undefined8 uStack_1c50;
  undefined8 local_1c48;
  undefined8 uStack_1c40;
  undefined8 local_1c38;
  undefined8 local_1c30;
  undefined8 local_1c28;
  undefined8 local_1c20;
  undefined8 uStack_1c18;
  undefined8 uStack_1c10;
  undefined8 uStack_1c08;
  undefined8 local_1c00;
  undefined8 uStack_1bf8;
  undefined8 uStack_1bf0;
  undefined8 uStack_1be8;
  undefined8 local_1be0;
  undefined8 uStack_1bd8;
  undefined8 uStack_1bd0;
  undefined8 uStack_1bc8;
  undefined8 local_1bc0;
  undefined8 uStack_1bb8;
  undefined8 uStack_1bb0;
  undefined8 uStack_1ba8;
  undefined8 local_1ba0;
  undefined8 uStack_1b98;
  undefined1 *local_1b60;
  undefined8 local_1b58;
  undefined1 local_1b50 [176];
  string *local_1aa0;
  double *pdStack_1a98;
  double local_1a90;
  double local_1a88;
  double dStack_1a80;
  double *local_1a78;
  double local_1a70;
  double dStack_1a68;
  double local_1a60;
  double local_1a58;
  double dStack_1a50;
  double local_1a48;
  undefined8 uStack_1a40;
  undefined8 local_1a38;
  undefined8 uStack_1a30;
  undefined8 uStack_1a28;
  undefined8 uStack_1a20;
  undefined8 local_1a18;
  undefined8 uStack_1a10;
  undefined8 local_1a08;
  undefined8 uStack_1a00;
  undefined4 local_19f8;
  undefined8 *local_19f0;
  undefined8 uStack_19e8;
  undefined8 local_19e0;
  undefined8 uStack_19d8;
  undefined4 local_19d0;
  undefined8 local_19c8;
  undefined8 uStack_19c0;
  undefined8 *local_19b8;
  undefined8 uStack_19b0;
  undefined8 local_19a8;
  undefined8 local_19a0;
  undefined4 local_1998;
  undefined8 local_1990;
  undefined8 uStack_1988;
  undefined8 *local_1980;
  undefined8 uStack_1978;
  undefined8 local_1970;
  undefined8 local_1968;
  undefined4 local_1960;
  undefined8 local_1958;
  undefined8 uStack_1950;
  undefined8 *local_1948;
  undefined8 uStack_1940;
  undefined8 local_1938;
  undefined8 local_1930;
  undefined4 local_1928;
  undefined8 local_1920;
  undefined8 uStack_1918;
  undefined8 *local_1910;
  undefined8 uStack_1908;
  undefined8 local_1900;
  undefined8 local_18f8;
  undefined4 local_18f0;
  undefined8 local_18e8;
  undefined8 uStack_18e0;
  undefined8 *local_18d8;
  undefined8 uStack_18d0;
  undefined8 local_18c8;
  undefined8 local_18c0;
  undefined4 local_18b8;
  undefined8 local_18b0;
  undefined8 local_18a8 [2];
  undefined4 local_1898 [2];
  undefined8 local_1890;
  undefined4 *puStack_1888;
  undefined4 *local_1880;
  undefined8 uStack_1878;
  undefined8 local_1870;
  undefined8 uStack_1868;
  undefined8 local_1860;
  undefined8 uStack_1858;
  undefined1 *local_1850;
  undefined8 local_1848;
  undefined1 local_1840 [16];
  void *local_1830;
  undefined1 *local_1820;
  undefined8 uStack_1818;
  undefined1 local_1810 [16];
  undefined1 *local_1800;
  undefined8 uStack_17f8;
  undefined1 local_17f0 [16];
  undefined1 *local_17e0;
  undefined8 uStack_17d8;
  undefined1 local_17d0 [16];
  undefined1 *local_17c0;
  undefined8 uStack_17b8;
  undefined1 local_17b0 [16];
  undefined8 local_17a0;
  undefined8 uStack_1798;
  undefined8 uStack_1790;
  undefined8 uStack_1788;
  undefined8 local_1780;
  undefined8 uStack_1778;
  undefined8 uStack_1770;
  undefined8 uStack_1768;
  undefined8 local_1760;
  undefined8 uStack_1758;
  undefined8 uStack_1750;
  undefined8 uStack_1748;
  undefined8 local_1740;
  undefined8 uStack_1738;
  undefined8 uStack_1730;
  undefined8 uStack_1728;
  undefined8 local_1720;
  undefined8 uStack_1718;
  undefined8 local_1710;
  undefined8 uStack_1708;
  undefined8 local_1700;
  undefined8 uStack_16f8;
  undefined8 local_16f0;
  undefined8 uStack_16e8;
  undefined8 uStack_16e0;
  undefined8 uStack_16d8;
  undefined8 local_16d0;
  undefined8 uStack_16c8;
  undefined8 uStack_16c0;
  undefined8 uStack_16b8;
  undefined8 local_16b0;
  undefined8 local_16a0;
  undefined8 uStack_1698;
  undefined8 local_1690;
  undefined1 *local_1688;
  undefined8 local_1680;
  undefined1 local_1678 [16];
  undefined1 *local_1668 [2];
  undefined1 auStack_1658 [16];
  FrameType *local_1648;
  long local_8;
  
  local_1ef0 = local_1ee0;
  local_8 = ___stack_chk_guard;
  std::__cxx11::string::_M_construct<char*>
            (&local_1ef0,*(long *)(this + 0x888),*(long *)(this + 0x888) + *(long *)(this + 0x890));
  if ((g_rcutils_logging_initialized == '\0') &&
     (iVar10 = rcutils_logging_initialize(), iVar10 != 0)) {
    fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_teleop/src/IK_node.cpp:1278] error initializing logging: "
           ,1,0x84,_stderr);
    rcutils_get_error_string(aMStack_1ea0);
    rcutils_get_error_string(&local_1aa0);
    sVar20 = strlen((char *)&local_1aa0);
    fwrite(aMStack_1ea0,1,sVar20,_stderr);
    fwrite("\n",1,1,_stderr);
    rcutils_reset_error();
  }
  rclcpp::Node::get_logger();
  uVar12 = 0;
  if (local_1f00 != (ModelTpl<double,0,pinocchio::JointCollectionDefaultTpl> *)0x0) {
    uVar12 = *(undefined8 *)local_1f00;
  }
  cVar6 = rcutils_logging_logger_is_enabled_for(uVar12,0x14);
  if (local_1ef8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_1ef8);
  }
  if (cVar6 != '\0') {
    rclcpp::Node::get_logger();
    uVar12 = 0;
    if (local_1f00 != (ModelTpl<double,0,pinocchio::JointCollectionDefaultTpl> *)0x0) {
      uVar12 = *(undefined8 *)local_1f00;
    }
    rcutils_log(&pin_init()::__rcutils_logging_location,0x14,uVar12,"MJCF: %s",local_1ef0);
    if (local_1ef8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
      std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_1ef8);
    }
  }
  local_1d20 = local_1d30;
  local_1d30[0] = 0;
  local_1d28 = 0;
  uStack_1e80 = 0;
  local_1e88 = 0;
  uStack_1e70 = 0;
  local_1e78 = 0;
  uStack_1e60 = 0;
  local_1e68 = 0;
  uStack_1e50 = 0;
  local_1e58 = 0;
  uStack_1e40 = 0;
  uStack_1e48 = 0;
  local_1cd8 = &uStack_1cc0;
  uStack_1e30 = 0;
  local_1e38 = 0;
  uStack_1e20 = 0;
  uStack_1e28 = 0;
  puStack_1c80 = &uStack_1c90;
  local_1c58 = &local_1c68;
  uStack_1e10 = 0;
  local_1e18 = 0;
  uStack_1e00 = 0;
  uStack_1e08 = 0;
  local_1b60 = local_1b50;
  this_00 = (ModelTpl<double,0,pinocchio::JointCollectionDefaultTpl> *)(this + 0x940);
  uStack_1df0 = 0;
  local_1df8 = 0;
  uStack_1de0 = 0;
  uStack_1de8 = 0;
  uStack_1dd0 = 0;
  local_1dd8 = 0;
  uStack_1dc0 = 0;
  uStack_1dc8 = 0;
  uStack_1db0 = 0;
  local_1db8 = 0;
  uStack_1da0 = 0;
  uStack_1da8 = 0;
  uStack_1d90 = 0;
  local_1d98 = 0;
  uStack_1d80 = 0;
  local_1d88 = 0;
  uStack_1d70 = 0;
  local_1d78 = 0;
  uStack_1d60 = 0;
  uStack_1d68 = 0;
  uStack_1d50 = 0;
  local_1d58 = 0;
  uStack_1d40 = 0;
  uStack_1d48 = 0;
  uStack_1d10 = 0;
  local_1d08 = 0;
  uStack_1d00 = 0;
  local_1cf8 = 0;
  uStack_1cf0 = 0;
  local_1ce8 = 0;
  uStack_1ce0 = 0;
  uStack_1cd0 = 0;
  local_1cc8 = 0;
  uStack_1cc0 = 0;
  local_1cb8 = 0;
  uStack_1cb0 = 0;
  local_1ca8 = 0;
  uStack_1ca0 = 0;
  local_1c98 = 0;
  uStack_1c90 = 0;
  local_1c88 = 0;
  local_1c78 = 0;
  uStack_1c70 = 0;
  local_1c68 = 0;
  uStack_1c60 = 0;
  uStack_1c50 = 0;
  local_1c48 = 0;
  uStack_1c40 = 0;
  local_1c38 = 0;
  local_1c30 = 0;
  local_1c28 = 0;
  uStack_1c18 = 0;
  local_1c20 = 0;
  uStack_1c08 = 0;
  uStack_1c10 = 0;
  uStack_1bf8 = 0;
  local_1c00 = 0;
  uStack_1be8 = 0;
  uStack_1bf0 = 0;
  uStack_1bd8 = 0;
  local_1be0 = 0;
  uStack_1bc8 = 0;
  uStack_1bd0 = 0;
  uStack_1bb8 = 0;
  local_1bc0 = 0;
  uStack_1ba8 = 0;
  uStack_1bb0 = 0;
  uStack_1b98 = 0;
  local_1ba0 = 0;
  local_1b58 = 0;
  local_1b50[0] = 0;
  local_1d18 = local_1d20;
  pinocchio::ModelTpl<double,0,pinocchio::JointCollectionDefaultTpl>::operator=
            (aMStack_1ea0,(ModelTpl *)this_00);
  local_1aa0 = (string *)CONCAT62(local_1aa0._2_6_,1);
  pdStack_1a98 = &local_1a88;
  local_1a88 = (double)((ulong)local_1a88 & 0xffffffffffffff00);
  local_1a78 = &dStack_1a68;
  dStack_1a68 = (double)((ulong)dStack_1a68 & 0xffffffffffffff00);
  local_1a90 = 0.0;
  local_1a70 = 0.0;
  dStack_1a50 = 1.0;
  local_1a58 = 0.017453292519943295;
  uStack_1a40 = 0;
  local_1a48 = 0.0;
  local_19f0 = &uStack_19c0;
  uStack_1a30 = 0x3ff0000000000000;
  local_1a38 = 0;
  uStack_1a20 = 0;
  uStack_1a28 = 0;
  local_19b8 = &uStack_1988;
  uStack_1a10 = 0x3ff0000000000000;
  local_1a18 = 0;
  local_1980 = &uStack_1950;
  uStack_1a00 = 0;
  local_1a08 = 0;
  local_1948 = &uStack_1918;
  local_19f8 = 2;
  local_1910 = &uStack_18e0;
  uStack_19e8 = 1;
  local_18d8 = local_18a8;
  local_19e0 = 0;
  uStack_19d8 = 0;
  puStack_1888 = local_1898;
  local_19d0 = 0x3f800000;
  local_1850 = local_1840;
  local_19c8 = 0;
  uStack_19c0 = 0;
  uStack_19b0 = 1;
  local_19a8 = 0;
  local_19a0 = 0;
  local_1998 = 0x3f800000;
  local_1990 = 0;
  uStack_1988 = 0;
  local_1ef8 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
  uStack_1978 = 1;
  local_1970 = 0;
  local_1968 = 0;
  local_1960 = 0x3f800000;
  local_1958 = 0;
  uStack_1950 = 0;
  uStack_1940 = 1;
  local_1938 = 0;
  local_1930 = 0;
  local_1928 = 0x3f800000;
  local_1920 = 0;
  uStack_1918 = 0;
  uStack_1908 = 1;
  local_1900 = 0;
  local_18f8 = 0;
  local_18f0 = 0x3f800000;
  local_18e8 = 0;
  uStack_18e0 = 0;
  uStack_18d0 = 1;
  local_18c8 = 0;
  local_18c0 = 0;
  local_18b8 = 0x3f800000;
  local_18b0 = 0;
  local_18a8[0] = 0;
  local_1898[0] = 0;
  local_1890 = 0;
  uStack_1878 = 0;
  local_1870 = 0;
  uStack_1868 = 0;
  local_1860 = 0;
  uStack_1858 = 0;
  local_1848 = 0;
  local_1840[0] = 0;
  local_1f00 = aMStack_1ea0;
  local_1880 = puStack_1888;
  pvVar13 = operator_new(0x20);
  pvVar14 = operator_new(0x70);
  puVar15 = (undefined8 *)((long)pvVar14 + 0x48);
  *puVar15 = 0;
  local_1820 = local_1810;
  local_1810[0] = 0;
  local_1800 = local_17f0;
  local_17f0[0] = 0;
  local_17d0[0] = 0;
  local_17b0[0] = 0;
  local_17e0 = local_17d0;
  uStack_1818 = 0;
  local_17c0 = local_17b0;
  uStack_17f8 = 0;
  local_1688 = local_1678;
  uStack_17d8 = 0;
  local_1668[0] = auStack_1658;
  uStack_17b8 = 0;
  uStack_1798 = 0;
  local_17a0 = 0x3ff0000000000000;
  uStack_1788 = 0;
  uStack_1790 = 0;
  *(void **)((long)pvVar13 + 8) = pvVar14;
  *(undefined8 *)((long)pvVar13 + 0x18) = 0;
  uStack_1778 = 0;
  local_1780 = 0x3ff0000000000000;
  uStack_1768 = 0;
  uStack_1770 = 0;
  uStack_1758 = 0;
  local_1760 = 0x3ff0000000000000;
  uStack_1748 = 0;
  uStack_1750 = 0;
  uStack_1738 = 0;
  local_1740 = 0x3ff0000000000000;
  uStack_1728 = 0;
  uStack_1730 = 0;
  uStack_1ec8 = 0;
  local_1ed0 = 0x3ff0000000000000;
  uStack_1eb8 = 0;
  uStack_1ec0 = 0x3ff0000000000000;
  uStack_1ea8 = 0x3ff0000000000000;
  local_1eb0 = 0;
  uStack_1718 = 0;
  local_1720 = 0x3ff0000000000000;
  uStack_1708 = 0;
  local_1710 = 0x3ff0000000000000;
  uStack_16f8 = 0x3ff0000000000000;
  local_1700 = 0;
  *(undefined8 **)((long)pvVar14 + 0x58) = puVar15;
  *(undefined8 **)((long)pvVar14 + 0x50) = puVar15;
  *(long *)((long)pvVar14 + 0x68) = (long)pvVar14 + 0x60;
  *(long *)((long)pvVar14 + 0x60) = (long)pvVar14 + 0x60;
  local_1678[0] = 0;
  uStack_16e8 = 0;
  local_16f0 = 0;
  uStack_16d8 = 0;
  uStack_16e0 = 0;
  uStack_16c8 = 0;
  local_16d0 = 0;
  uStack_16b8 = 0;
  uStack_16c0 = 0;
  local_16b0 = 0;
  uStack_1698 = 0;
  local_16a0 = 0;
  local_1690 = 0;
  local_1680 = 0;
  local_1830 = pvVar13;
  std::__cxx11::string::_M_construct<char*>(local_1668,local_1ef0,(long)local_1ef0 + lStack_1ee8);
  local_1648 = (FrameType *)&local_1f00;
  pinocchio::mjcf::details::MjcfGraph::parseGraphFromXML((string *)&local_1aa0);
  local_1f10 = 0;
  uStack_1f08 = 0;
  pinocchio::mjcf::details::MjcfGraph::parseRootTree((string *)&local_1aa0,&local_1f10,&uStack_1f08)
  ;
  pinocchio::ModelTpl<double,0,pinocchio::JointCollectionDefaultTpl>::operator=
            (this_00,(ModelTpl *)local_1f00);
  pinocchio::mjcf::details::MjcfGraph::~MjcfGraph((MjcfGraph *)&local_1aa0);
  pinocchio::ModelTpl<double,0,pinocchio::JointCollectionDefaultTpl>::~ModelTpl(aMStack_1ea0);
  std::__ostream_insert<char,std::char_traits<char>>((ostream *)&std::cout,"model.nq = ",0xb);
  plVar16 = (long *)std::ostream::operator<<((ostream *)&std::cout,*(int *)(this + 0x940));
  plVar29 = *(long **)((long)plVar16 + *(long *)(*plVar16 + -0x18) + 0xf0);
  if (plVar29 == (long *)0x0) goto LAB_001a6f2c;
  if ((char)plVar29[7] == '\0') {
    std::ctype<char>::_M_widen_init();
    if (*(code **)(*plVar29 + 0x30) != std::ctype<char>::do_widen) {
      (**(code **)(*plVar29 + 0x30))(plVar29,10);
    }
  }
  std::ostream::put((char)plVar16);
  std::ostream::flush();
  std::__ostream_insert<char,std::char_traits<char>>((ostream *)&std::cout,"model.nv = ",0xb);
  plVar16 = (long *)std::ostream::operator<<((ostream *)&std::cout,*(int *)(this + 0x944));
  plVar29 = *(long **)((long)plVar16 + *(long *)(*plVar16 + -0x18) + 0xf0);
  if (plVar29 == (long *)0x0) {
    std::__throw_bad_cast();
  }
  else {
    if ((char)plVar29[7] == '\0') {
      std::ctype<char>::_M_widen_init();
      if (*(code **)(*plVar29 + 0x30) != std::ctype<char>::do_widen) {
        (**(code **)(*plVar29 + 0x30))(plVar29,10);
      }
    }
    std::ostream::put((char)plVar16);
    std::ostream::flush();
    pinocchio::DataTpl<double,0,pinocchio::JointCollectionDefaultTpl>::DataTpl
              ((ModelTpl *)&local_1aa0);
    pinocchio::DataTpl<double,0,pinocchio::JointCollectionDefaultTpl>::operator=
              ((DataTpl<double,0,pinocchio::JointCollectionDefaultTpl> *)(this + 0xca0),
               (DataTpl *)&local_1aa0);
    pinocchio::DataTpl<double,0,pinocchio::JointCollectionDefaultTpl>::~DataTpl
              ((DataTpl<double,0,pinocchio::JointCollectionDefaultTpl> *)&local_1aa0);
    local_1f00._0_4_ = 0x1f;
    uVar12 = pinocchio::ModelTpl<double,0,pinocchio::JointCollectionDefaultTpl>::getFrameId
                       (this_00,(string *)(this + 0x7e8),(FrameType *)&local_1f00);
    *(undefined8 *)(this + 0x908) = uVar12;
    local_1f00 = (ModelTpl<double,0,pinocchio::JointCollectionDefaultTpl> *)
                 CONCAT44(local_1f00._4_4_,0x1f);
    uVar17 = pinocchio::ModelTpl<double,0,pinocchio::JointCollectionDefaultTpl>::getFrameId
                       (this_00,(string *)(this + 0x808),(FrameType *)&local_1f00);
    *(ulong *)(this + 0x910) = uVar17;
    iVar10 = *(int *)(this + 0x954);
    uVar18 = *(ulong *)(this + 0x908);
    if (*(ulong *)(this + 0x908) < uVar17) {
      uVar18 = uVar17;
    }
    if ((ulong)(long)iVar10 <= uVar18) {
      if ((g_rcutils_logging_initialized == '\0') &&
         (iVar11 = rcutils_logging_initialize(), iVar11 != 0)) {
        fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_teleop/src/IK_node.cpp:1298] error initializing logging: "
               ,1,0x84,_stderr);
        rcutils_get_error_string(aMStack_1ea0);
        rcutils_get_error_string((string *)&local_1aa0);
        sVar20 = strlen((char *)&local_1aa0);
        fwrite(aMStack_1ea0,1,sVar20,_stderr);
        fwrite("\n",1,1,_stderr);
        rcutils_reset_error();
      }
      rclcpp::Node::get_logger();
      uVar12 = 0;
      if (local_1f00 != (ModelTpl<double,0,pinocchio::JointCollectionDefaultTpl> *)0x0) {
        uVar12 = *(undefined8 *)local_1f00;
      }
      cVar6 = rcutils_logging_logger_is_enabled_for(uVar12,0x32);
      if (local_1ef8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_1ef8);
      }
      if (cVar6 != '\0') {
        rclcpp::Node::get_logger();
        uVar12 = 0;
        if (local_1f00 != (ModelTpl<double,0,pinocchio::JointCollectionDefaultTpl> *)0x0) {
          uVar12 = *(undefined8 *)local_1f00;
        }
        rcutils_log(&pin_init()::__rcutils_logging_location,0x32,uVar12,
                    "End-effector frame \'%s\' (id %zu) or \'%s\' (id %zu) not found in the Pinocchio model (%zu frames); check eef_name_left/eef_name_right against \"%s\""
                    ,*(undefined8 *)(this + 0x7e8),*(undefined8 *)(this + 0x908),
                    *(undefined8 *)(this + 0x808),*(undefined8 *)(this + 0x910),(long)iVar10,
                    local_1ef0);
        if (local_1ef8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
          std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_1ef8);
        }
      }
      this_01 = (runtime_error *)__cxa_allocate_exception(0x10);
      std::runtime_error::runtime_error(this_01,"invalid end-effector frame name");
                    /* WARNING: Subroutine does not return */
      __cxa_throw(this_01,&std::runtime_error::typeinfo,std::runtime_error::~runtime_error);
    }
    local_1f00._0_4_ = 0x1f;
    uVar18 = pinocchio::ModelTpl<double,0,pinocchio::JointCollectionDefaultTpl>::getFrameId
                       (this_00,(string *)(this + 0x3090),(FrameType *)&local_1f00);
    *(ulong *)(this + 0x918) = uVar18;
    this[0x920] = (Pilot_arm_node)(uVar18 < (ulong)(long)*(int *)(this + 0x954));
    if (((ulong)(long)*(int *)(this + 0x954) <= uVar18) && ((**(ulong **)(this + 0x2d28) & 3) != 0))
    {
      this_02 = (invalid_argument *)__cxa_allocate_exception(0x10);
      std::invalid_argument::invalid_argument
                (this_02,"absolute hand hook torso frame is missing from the model");
                    /* WARNING: Subroutine does not return */
      __cxa_throw(this_02,&std::invalid_argument::typeinfo,std::invalid_argument::~invalid_argument)
      ;
    }
    local_1f00 = (ModelTpl<double,0,pinocchio::JointCollectionDefaultTpl> *)
                 CONCAT44(local_1f00._4_4_,0x1f);
    uVar18 = pinocchio::ModelTpl<double,0,pinocchio::JointCollectionDefaultTpl>::getFrameId
                       (this_00,(string *)(this + 0x30b0),(FrameType *)&local_1f00);
    *(ulong *)(this + 0x928) = uVar18;
    PVar7 = (Pilot_arm_node)(uVar18 < (ulong)(long)*(int *)(this + 0x954));
    this[0x930] = PVar7;
    if (this[0x920] == (Pilot_arm_node)0x0) {
      if ((g_rcutils_logging_initialized == '\0') &&
         (iVar10 = rcutils_logging_initialize(), iVar10 != 0)) {
        fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_teleop/src/IK_node.cpp:1319] error initializing logging: "
               ,1,0x84,_stderr);
        rcutils_get_error_string(aMStack_1ea0);
        rcutils_get_error_string((string *)&local_1aa0);
        sVar20 = strlen((char *)&local_1aa0);
        fwrite(aMStack_1ea0,1,sVar20,_stderr);
        fwrite("\n",1,1,_stderr);
        rcutils_reset_error();
      }
      rclcpp::Node::get_logger();
      uVar12 = 0;
      if (local_1f00 != (ModelTpl<double,0,pinocchio::JointCollectionDefaultTpl> *)0x0) {
        uVar12 = *(undefined8 *)local_1f00;
      }
      cVar6 = rcutils_logging_logger_is_enabled_for(uVar12,0x28);
      if (local_1ef8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_1ef8);
      }
      if (cVar6 != '\0') {
        rclcpp::Node::get_logger();
        uVar12 = 0;
        if (local_1f00 != (ModelTpl<double,0,pinocchio::JointCollectionDefaultTpl> *)0x0) {
          uVar12 = *(undefined8 *)local_1f00;
        }
        rcutils_log(&pin_init()::__rcutils_logging_location,0x28,uVar12,
                    "torso_frame_name \'%s\' does not exist in the Pinocchio model; neck mode cannot calibrate"
                    ,*(undefined8 *)(this + 0x3090));
        if (local_1ef8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
          std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_1ef8);
          PVar7 = this[0x930];
          goto LAB_001a66d8;
        }
      }
      PVar7 = this[0x930];
    }
LAB_001a66d8:
    if (PVar7 == (Pilot_arm_node)0x0) {
      if ((g_rcutils_logging_initialized == '\0') &&
         (iVar10 = rcutils_logging_initialize(), iVar10 != 0)) {
        fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_teleop/src/IK_node.cpp:1326] error initializing logging: "
               ,1,0x84,_stderr);
        rcutils_get_error_string(aMStack_1ea0);
        rcutils_get_error_string((string *)&local_1aa0);
        sVar20 = strlen((char *)&local_1aa0);
        fwrite(aMStack_1ea0,1,sVar20,_stderr);
        fwrite("\n",1,1,_stderr);
        rcutils_reset_error();
      }
      rclcpp::Node::get_logger();
      uVar12 = 0;
      if (local_1f00 != (ModelTpl<double,0,pinocchio::JointCollectionDefaultTpl> *)0x0) {
        uVar12 = *(undefined8 *)local_1f00;
      }
      cVar6 = rcutils_logging_logger_is_enabled_for(uVar12,0x28);
      if (local_1ef8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_1ef8);
      }
      if (cVar6 != '\0') {
        rclcpp::Node::get_logger();
        uVar12 = 0;
        if (local_1f00 != (ModelTpl<double,0,pinocchio::JointCollectionDefaultTpl> *)0x0) {
          uVar12 = *(undefined8 *)local_1f00;
        }
        rcutils_log(&pin_init()::__rcutils_logging_location,0x28,uVar12,
                    "Robot head frame \'%s\' does not exist in the Pinocchio model; neck mode cannot calibrate"
                    ,*(undefined8 *)(this + 0x30b0));
        if (local_1ef8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
          std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_1ef8);
        }
      }
    }
    std::__ostream_insert<char,std::char_traits<char>>((ostream *)&std::cout,"ee_idL: ",8);
    poVar19 = std::ostream::_M_insert<unsigned_long>((ulong)&std::cout);
    paVar21 = (allocator *)0xa;
    std::__ostream_insert<char,std::char_traits<char>>(poVar19,", ee_idR: ",10);
    poVar19 = std::ostream::_M_insert<unsigned_long>((ulong)poVar19);
    plVar16 = *(long **)(poVar19 + *(long *)(*(long *)poVar19 + -0x18) + 0xf0);
    if (plVar16 != (long *)0x0) {
      if ((char)plVar16[7] == '\0') {
        std::ctype<char>::_M_widen_init();
        paVar21 = *(allocator **)(*plVar16 + 0x30);
        if (paVar21 != (allocator *)std::ctype<char>::do_widen) {
          (*(code *)paVar21)(plVar16,10);
        }
      }
      std::ostream::put((char)poVar19);
      std::ostream::flush();
      std::__cxx11::string::string<std::allocator<char>>((string *)&local_1aa0,"home",paVar21);
      pdVar5 = pdStack_1a98;
      __s2 = local_1aa0;
      p_Var30 = *(_Rb_tree_node_base **)(this + 0xab8);
      p_Var1 = (_Rb_tree_node_base *)(this + 0xab0);
      p_Var27 = p_Var1;
      if (p_Var30 != (_Rb_tree_node_base *)0x0) {
        do {
          pdVar4 = *(double **)(p_Var30 + 0x28);
          __n = pdVar4;
          if (pdVar5 < pdVar4) {
            __n = pdVar5;
          }
          if (__n == (double *)0x0) {
LAB_001a67e4:
            uVar18 = (long)pdVar4 - (long)pdVar5;
            if (0x7fffffff < (long)uVar18) goto LAB_001a6804;
            if (-0x80000001 < (long)uVar18) goto LAB_001a6800;
LAB_001a693c:
            p_Var31 = *(_Rb_tree_node_base **)(p_Var30 + 0x18);
          }
          else {
            uVar9 = memcmp(*(void **)(p_Var30 + 0x20),__s2,(size_t)__n);
            uVar18 = (ulong)uVar9;
            if (uVar9 == 0) goto LAB_001a67e4;
LAB_001a6800:
            if ((int)uVar18 < 0) goto LAB_001a693c;
LAB_001a6804:
            p_Var31 = *(_Rb_tree_node_base **)(p_Var30 + 0x10);
            p_Var27 = p_Var30;
          }
          p_Var30 = p_Var31;
        } while (p_Var31 != (_Rb_tree_node_base *)0x0);
        if (p_Var1 != p_Var27) {
          p_Var30 = p_Var27 + 0x20;
          iVar10 = std::__cxx11::string::compare(__s2);
          if (-1 < iVar10) goto LAB_001a6838;
        }
      }
      p_Var31 = operator_new(0x50);
      p_Var30 = p_Var31 + 0x20;
      *(_Rb_tree_node_base **)(p_Var31 + 0x20) = p_Var31 + 0x30;
      if (local_1aa0 == (string *)&local_1a90) {
        *(double *)(p_Var31 + 0x30) = local_1a90;
        *(double *)(p_Var31 + 0x38) = local_1a88;
      }
      else {
        *(string **)(p_Var31 + 0x20) = local_1aa0;
        *(double *)(p_Var31 + 0x30) = local_1a90;
      }
      local_1aa0 = (string *)&local_1a90;
      *(double **)(p_Var31 + 0x28) = pdStack_1a98;
      *(undefined8 *)(p_Var31 + 0x40) = 0;
      *(undefined8 *)(p_Var31 + 0x48) = 0;
      pdStack_1a98 = (double *)0x0;
      local_1a90 = (double)((ulong)local_1a90 & 0xffffffffffffff00);
      auVar32 = std::
                _Rb_tree<std::__cxx11::string,std::pair<std::__cxx11::string_const,Eigen::Matrix<double,-1,1,0,-1,1>>,std::_Select1st<std::pair<std::__cxx11::string_const,Eigen::Matrix<double,-1,1,0,-1,1>>>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,Eigen::Matrix<double,-1,1,0,-1,1>>>>
                ::_M_get_insert_hint_unique_pos
                          ((_Rb_tree<std::__cxx11::string,std::pair<std::__cxx11::string_const,Eigen::Matrix<double,_1,1,0,_1,1>>,std::_Select1st<std::pair<std::__cxx11::string_const,Eigen::Matrix<double,_1,1,0,_1,1>>>,std::less<std::__cxx11::string>,std::allocator<std::pair<std::__cxx11::string_const,Eigen::Matrix<double,_1,1,0,_1,1>>>>
                            *)(this + 0xaa8),p_Var27,p_Var30);
      p_Var27 = auVar32._8_8_;
      lVar28 = auVar32._0_8_;
      if (p_Var27 == (_Rb_tree_node_base *)0x0) {
        if (p_Var31 + 0x30 != *(_Rb_tree_node_base **)(p_Var31 + 0x20)) {
          operator_delete(*(_Rb_tree_node_base **)(p_Var31 + 0x20),*(long *)(p_Var31 + 0x30) + 1);
        }
        p_Var30 = (_Rb_tree_node_base *)(lVar28 + 0x20);
        operator_delete(p_Var31,0x50);
      }
      else {
        bVar8 = p_Var1 == p_Var27 || lVar28 != 0;
        if (p_Var1 != p_Var27 && lVar28 == 0) {
          std::__cxx11::string::compare(*(string **)(p_Var31 + 0x20));
          bVar8 = (bool)(extraout_var >> 7);
        }
        std::_Rb_tree_insert_and_rebalance(bVar8,p_Var31,p_Var27,p_Var1);
        *(long *)(this + 0xad0) = *(long *)(this + 0xad0) + 1;
      }
LAB_001a6838:
      Eigen::internal::
      call_dense_assignment_loop<Eigen::Matrix<double,_1,1,0,_1,1>,Eigen::Matrix<double,_1,1,0,_1,1>,Eigen::internal::assign_op<double,double>>
                ((Matrix *)(this + 0x2730),(Matrix *)(p_Var30 + 0x20),(assign_op *)&local_1f00);
      if (local_1aa0 != (string *)&local_1a90) {
        operator_delete(local_1aa0,(long)local_1a90 + 1);
      }
      iVar10 = *(int *)(this + 0x940);
      lVar28 = 0;
      if ((long)iVar10 != 0) {
        do {
          std::__ostream_insert<char,std::char_traits<char>>
                    ((ostream *)&std::cout,"joint name: ",0xc);
          poVar19 = std::__ostream_insert<char,std::char_traits<char>>
                              ((ostream *)&std::cout,
                               *(char **)(*(long *)(this + 0xa90) + lVar28 * 0x20),
                               *(long *)(*(long *)(this + 0xa90) + lVar28 * 0x20 + 8));
          plVar16 = *(long **)(poVar19 + *(long *)(*(long *)poVar19 + -0x18) + 0xf0);
          if (plVar16 == (long *)0x0) {
            auVar32 = std::__throw_bad_cast();
            goto LAB_001a6f20;
          }
          if ((char)plVar16[7] == '\0') {
            std::ctype<char>::_M_widen_init();
            if (*(code **)(*plVar16 + 0x30) != std::ctype<char>::do_widen) {
              (**(code **)(*plVar16 + 0x30))(plVar16,10);
            }
          }
          std::ostream::put((char)poVar19);
          std::ostream::flush();
          lVar28 = lVar28 + 1;
        } while (iVar10 != lVar28);
      }
      pinocchio::
      forwardKinematics<double,0,pinocchio::JointCollectionDefaultTpl,Eigen::Matrix<double,_1,1,0,_1,1>>
                ((ModelTpl *)this_00,(DataTpl *)(this + 0xca0),(MatrixBase *)(this + 0x2730));
      if (1 < *(uint *)(this + 0x954)) {
        pPVar26 = this + 0xbc0;
        pPVar25 = this + 0xe48;
        lVar24 = 0x60;
        lVar28 = 0xf0;
        uVar18 = 1;
        do {
          lVar23 = *(long *)pPVar25;
          lVar2 = *(long *)pPVar26 + lVar28;
          uVar18 = uVar18 + 1;
          lVar28 = lVar28 + 0xf0;
          lVar22 = *(long *)(lVar2 + 0x20) * 0x60;
          lVar3 = lVar23 + lVar22;
          local_1aa0 = (string *)
                       (*(double *)(lVar23 + lVar22) * *(double *)(lVar2 + 0x30) +
                        *(double *)(lVar3 + 0x18) * *(double *)(lVar2 + 0x38) +
                       *(double *)(lVar3 + 0x30) * *(double *)(lVar2 + 0x40));
          pdStack_1a98 = (double *)
                         (((double *)(lVar23 + lVar22))[1] * *(double *)(lVar2 + 0x30) +
                          *(double *)(lVar3 + 0x20) * *(double *)(lVar2 + 0x38) +
                         *(double *)(lVar3 + 0x38) * *(double *)(lVar2 + 0x40));
          local_1a90 = *(double *)(lVar3 + 0x40) * *(double *)(lVar2 + 0x40) +
                       *(double *)(lVar2 + 0x38) * *(double *)(lVar3 + 0x28) +
                       *(double *)(lVar3 + 0x10) * *(double *)(lVar2 + 0x30);
          local_1a88 = *(double *)(lVar23 + lVar22) * *(double *)(lVar2 + 0x48) +
                       *(double *)(lVar3 + 0x18) * *(double *)(lVar2 + 0x50) +
                       *(double *)(lVar3 + 0x30) * *(double *)(lVar2 + 0x58);
          dStack_1a80 = ((double *)(lVar23 + lVar22))[1] * *(double *)(lVar2 + 0x48) +
                        *(double *)(lVar3 + 0x20) * *(double *)(lVar2 + 0x50) +
                        *(double *)(lVar3 + 0x38) * *(double *)(lVar2 + 0x58);
          local_1a78 = (double *)
                       (*(double *)(lVar2 + 0x58) * *(double *)(lVar3 + 0x40) +
                        *(double *)(lVar3 + 0x28) * *(double *)(lVar2 + 0x50) +
                       *(double *)(lVar2 + 0x48) * *(double *)(lVar3 + 0x10));
          local_1a70 = *(double *)(lVar23 + lVar22) * *(double *)(lVar2 + 0x60) +
                       *(double *)(lVar3 + 0x18) * *(double *)(lVar2 + 0x68) +
                       *(double *)(lVar3 + 0x30) * *(double *)(lVar2 + 0x70);
          dStack_1a68 = ((double *)(lVar23 + lVar22))[1] * *(double *)(lVar2 + 0x60) +
                        *(double *)(lVar3 + 0x20) * *(double *)(lVar2 + 0x68) +
                        *(double *)(lVar3 + 0x38) * *(double *)(lVar2 + 0x70);
          local_1a60 = *(double *)(lVar3 + 0x40) * *(double *)(lVar2 + 0x70) +
                       *(double *)(lVar2 + 0x68) * *(double *)(lVar3 + 0x28) +
                       *(double *)(lVar2 + 0x60) * *(double *)(lVar3 + 0x10);
          local_1a58 = *(double *)(lVar23 + lVar22) * *(double *)(lVar2 + 0x78) +
                       *(double *)(lVar3 + 0x18) * *(double *)(lVar2 + 0x80) +
                       *(double *)(lVar3 + 0x30) * *(double *)(lVar2 + 0x88) +
                       *(double *)(lVar3 + 0x48);
          dStack_1a50 = ((double *)(lVar23 + lVar22))[1] * *(double *)(lVar2 + 0x78) +
                        *(double *)(lVar3 + 0x20) * *(double *)(lVar2 + 0x80) +
                        *(double *)(lVar3 + 0x38) * *(double *)(lVar2 + 0x88) +
                        *(double *)(lVar3 + 0x50);
          local_1a48 = *(double *)(lVar3 + 0x58) +
                       *(double *)(lVar3 + 0x40) * *(double *)(lVar2 + 0x88) +
                       *(double *)(lVar2 + 0x80) * *(double *)(lVar3 + 0x28) +
                       *(double *)(lVar2 + 0x78) * *(double *)(lVar3 + 0x10);
          pinocchio::SE3Tpl<double,0>::operator=
                    ((SE3Tpl<double,0> *)(*(long *)(this + 0xea8) + lVar24),(SE3Tpl *)&local_1aa0);
          lVar24 = extraout_x8;
          pPVar25 = extraout_x9;
          pPVar26 = extraout_x10;
        } while (uVar18 < (ulong)(long)*(int *)(this + 0x954));
      }
      if (local_1ef0 != local_1ee0) {
        operator_delete(local_1ef0,local_1ee0[0] + 1);
      }
      auVar32._8_8_ = 0;
      auVar32._0_8_ = &__stack_chk_guard;
      if (local_8 == ___stack_chk_guard) {
        return;
      }
LAB_001a6f20:
                    /* WARNING: Subroutine does not return */
      __stack_chk_fail(auVar32._0_8_,auVar32._8_8_);
    }
  }
  std::__throw_bad_cast();
LAB_001a6f2c:
  uVar12 = std::__throw_bad_cast();
  if (local_1ef8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_1ef8);
  }
  if (local_1ef0 != local_1ee0) {
    operator_delete(local_1ef0,local_1ee0[0] + 1);
  }
                    /* WARNING: Subroutine does not return */
  _Unwind_Resume(uVar12);
}

