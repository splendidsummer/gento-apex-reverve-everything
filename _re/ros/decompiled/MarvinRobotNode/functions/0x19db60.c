// rea decompile_all
// name: MarvinRobotNode::ReadRobotState
// address: 0x19db60
// body: available
// range: 0x19db60-0x19f583 inclusive
// range: 0x19f708-0x19f767 inclusive
// range: 0x19f7e4-0x19f813 inclusive
// range: 0x19f870-0x19f89f inclusive
// range: 0x19f9c8-0x19fa27 inclusive
// range: 0x19fa80-0x19fadf inclusive
// non_contiguous: true
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Ghidra Listing reports a terminal call at 0x19f578 to 0x120ec0 <EXTERNAL>::__stack_chk_fail (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Ghidra Listing reports a terminal call at 0x19f734 to 0x121d40 <EXTERNAL>::__cxa_throw (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Ghidra Listing reports a terminal call at 0x19f764 to 0x121d40 <EXTERNAL>::__cxa_throw (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Ghidra Listing reports a terminal call at 0x19f810 to 0x121d40 <EXTERNAL>::__cxa_throw (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Ghidra Listing reports a terminal call at 0x19f89c to 0x121d40 <EXTERNAL>::__cxa_throw (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Ghidra Listing reports a terminal call at 0x19f9f4 to 0x121d40 <EXTERNAL>::__cxa_throw (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Ghidra Listing reports a terminal call at 0x19fa24 to 0x121d40 <EXTERNAL>::__cxa_throw (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Ghidra Listing reports a terminal call at 0x19faac to 0x121d40 <EXTERNAL>::__cxa_throw (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Ghidra Listing reports a terminal call at 0x19fadc to 0x121d40 <EXTERNAL>::__cxa_throw (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an analyzable body return null; other decompiler failures remain explicit.
// pseudocode: provider-specific; not original source


/* WARNING: Heritage AFTER dead removal. Example location: r0x001f9aa8 : 0x0019f484 */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* WARNING: Restarted to delay deadcode elimination for space: ram */
/* MarvinRobotNode::ReadRobotState() */

void __thiscall MarvinRobotNode::ReadRobotState(MarvinRobotNode *this)

{
  double *pdVar1;
  float *pfVar2;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Var3;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Var4;
  MarvinRobotNode MVar5;
  char cVar6;
  char cVar7;
  char cVar8;
  int iVar9;
  ulong uVar10;
  undefined8 uVar11;
  long lVar12;
  JointState_ *pJVar13;
  long *plVar14;
  long *plVar15;
  Int16MultiArray_ *pIVar16;
  runtime_error *prVar17;
  long lVar18;
  ulong uVar19;
  long lVar20;
  ulong uVar21;
  size_t sVar22;
  long lVar23;
  ulong uVar24;
  long lVar25;
  long lVar26;
  long *plVar27;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Var28;
  Publisher<sensor_msgs::msg::JointState_<std::allocator<void>>,std::allocator<void>> *this_00;
  Publisher<std_msgs::msg::Int16MultiArray_<std::allocator<void>>,std::allocator<void>> *this_01;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Var29;
  float fVar30;
  double dVar31;
  undefined8 uVar32;
  float fVar33;
  undefined8 uVar34;
  double dVar35;
  undefined8 uVar36;
  undefined8 uVar37;
  double dVar38;
  undefined8 uVar39;
  float fVar40;
  float fVar41;
  float fVar42;
  float fVar43;
  undefined8 local_d00;
  Int16MultiArray_ *local_cf8;
  JointState_ *local_cf0;
  JointState_ *local_ce8;
  JointState_ *local_ce0;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_cd8;
  JointState_ *local_cd0;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_cc8;
  float *local_cc0;
  undefined8 uStack_cb8;
  long local_cb0;
  float *local_ca0;
  undefined8 uStack_c98;
  long local_c90;
  float *local_c80;
  undefined8 uStack_c78;
  long local_c70;
  void *local_c60;
  long lStack_c58;
  long local_c50;
  void *local_c40;
  undefined8 uStack_c38;
  long local_c30;
  void *local_c20;
  undefined8 uStack_c18;
  long local_c10;
  void *local_c00;
  long lStack_bf8;
  long local_bf0;
  void *local_be0;
  undefined8 uStack_bd8;
  long local_bd0;
  void *local_bc0;
  undefined8 uStack_bb8;
  long local_bb0;
  float *local_ba0;
  long lStack_b98;
  long local_b90;
  Time aTStack_b88 [24];
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *local_b70;
  _Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *p_Stack_b68;
  long local_b60;
  undefined8 local_b58;
  void *local_b50;
  undefined2 *puStack_b48;
  undefined2 *local_b40;
  int local_b38;
  int local_b34;
  undefined2 local_b30;
  int local_b2c;
  int local_b28;
  undefined2 local_b24;
  undefined8 local_b20;
  undefined8 uStack_b18;
  undefined8 local_b10;
  undefined8 uStack_b08;
  undefined8 local_b00;
  undefined8 uStack_af8;
  undefined8 local_af0;
  undefined1 *local_ae8;
  undefined8 local_ae0;
  undefined1 local_ad8 [16];
  undefined8 local_ac8;
  undefined8 uStack_ac0;
  undefined8 uStack_ab8;
  double *local_ab0;
  double *local_aa8;
  undefined8 uStack_aa0;
  double *local_a98;
  double *local_a90;
  undefined8 local_a88;
  double *pdStack_a80;
  double *local_a78;
  undefined8 uStack_a70;
  undefined8 local_a60;
  undefined1 *local_a58;
  undefined8 local_a50;
  undefined1 local_a48;
  undefined7 uStack_a47;
  double local_a38;
  double dStack_a30;
  double local_a28;
  double dStack_a20;
  double local_a18;
  double dStack_a10;
  double local_a08;
  double local_a00;
  double local_9f8;
  double dStack_9f0;
  double local_9e8;
  double local_9e0;
  double local_9d8;
  double dStack_9d0;
  double local_9c8;
  double dStack_9c0;
  double local_9b8;
  double dStack_9b0;
  double local_9a8;
  double dStack_9a0;
  double local_998;
  double local_990;
  double local_988;
  double dStack_980;
  double local_978;
  double local_970;
  double local_968;
  double dStack_960;
  double local_958;
  double dStack_950;
  double local_948;
  double dStack_940;
  double local_938;
  double dStack_930;
  double local_928;
  double dStack_920;
  double local_918;
  double dStack_910;
  double local_908;
  double dStack_900;
  double local_8f8;
  double dStack_8f0;
  double local_8e8 [28];
  int aiStack_808 [256];
  int aiStack_408 [256];
  long local_8;
  
  cVar6 = '\x01';
  local_8 = ___stack_chk_guard;
  local_cb0 = 0;
  local_c90 = 0;
  local_c70 = 0;
  local_c50 = 0;
  local_c30 = 0;
  local_c10 = 0;
  local_bf0 = 0;
  local_bd0 = 0;
  local_bb0 = 0;
  local_b90 = 0;
  uStack_cb8 = 0;
  local_cc0 = (float *)0x0;
  uStack_c98 = 0;
  local_ca0 = (float *)0x0;
  uStack_c78 = 0;
  local_c80 = (float *)0x0;
  lStack_c58 = 0;
  local_c60 = (void *)0x0;
  uStack_c38 = 0;
  local_c40 = (void *)0x0;
  uStack_c18 = 0;
  local_c20 = (void *)0x0;
  lStack_bf8 = 0;
  local_c00 = (void *)0x0;
  uStack_bd8 = 0;
  local_be0 = (void *)0x0;
  uStack_bb8 = 0;
  local_bc0 = (void *)0x0;
  lStack_b98 = 0;
  local_ba0 = (float *)0x0;
  if (this[0x78a] == (MarvinRobotNode)0x0) {
    MVar5 = this[0x78c];
  }
  else {
    cVar6 = MarvinRobot::ReadState_arm
                      (*(MarvinRobot **)(this + 0x428),(vector *)&local_cc0,(vector *)&local_ca0,
                       (vector *)&local_c80);
    MVar5 = this[0x78c];
  }
  cVar8 = '\x01';
  if (MVar5 != (MarvinRobotNode)0x0) {
    cVar8 = MarvinRobot::ReadState_body
                      (*(MarvinRobot **)(this + 0x428),(vector *)&local_c60,(vector *)&local_c40,
                       (vector *)&local_c20);
  }
  if (this[0x78d] == (MarvinRobotNode)0x0) {
    MVar5 = this[0x78b];
    if (MVar5 == (MarvinRobotNode)0x0) {
      if (cVar6 != '\0' && cVar8 != '\0') goto LAB_0019dc18;
    }
    else {
LAB_0019e088:
      cVar7 = MarvinRobot::ReadState_head(*(MarvinRobot **)(this + 0x428),(vector *)&local_ba0);
      if (cVar7 != '\0') goto LAB_0019e278;
    }
  }
  else {
    MVar5 = (MarvinRobotNode)
            MarvinRobot::ReadState_lift
                      (*(MarvinRobot **)(this + 0x428),(vector *)&local_c00,(vector *)&local_be0,
                       (vector *)&local_bc0);
    if (this[0x78b] != (MarvinRobotNode)0x0) goto LAB_0019e088;
LAB_0019e278:
    if ((cVar6 != '\0' && cVar8 != '\0') && (MVar5 != (MarvinRobotNode)0x0)) {
LAB_0019dc18:
      local_ae8 = local_ad8;
      local_af0 = 0;
      local_ae0 = 0;
      local_ad8[0] = 0;
      std::__cxx11::string::_M_replace((ulong)&local_ae8,0,(char *)0x0,0x1af9d8);
      local_a60 = 0;
      uStack_ac0 = 0;
      local_ac8 = 0;
      local_ab0 = (double *)0x0;
      uStack_ab8 = 0;
      uStack_aa0 = 0;
      local_aa8 = (double *)0x0;
      local_a90 = (double *)0x0;
      local_a98 = (double *)0x0;
      pdStack_a80 = (double *)0x0;
      local_a88 = 0;
      uStack_a70 = 0;
      local_a78 = (double *)0x0;
      local_a50 = 0;
      local_a48 = 0;
      local_a58 = &local_a48;
      std::__cxx11::string::assign((string *)&local_a58,"");
      dStack_a30 = 0.0;
      local_a38 = 0.0;
      dStack_a20 = 0.0;
      local_a28 = 0.0;
      local_8e8[0] = 0.0;
      local_8e8[1] = 0.0;
      local_8e8[6] = 0.0;
      local_8e8[7] = 0.0;
      local_8e8[0xc] = 0.0;
      local_8e8[0xd] = 0.0;
      dStack_9c0 = 0.0;
      local_9c8 = 0.0;
      dStack_9b0 = 0.0;
      local_9b8 = 0.0;
      local_8e8[8] = 0.0;
      local_8e8[9] = 0.0;
      dStack_950 = 0.0;
      local_958 = 0.0;
      dStack_940 = 0.0;
      local_948 = 0.0;
      local_8e8[2] = 0.0;
      local_8e8[3] = 0.0;
      local_8e8[4] = 0.0;
      local_8e8[5] = 0.0;
      dStack_a10 = 0.0;
      local_a18 = 0.0;
      local_a00 = 0.0;
      local_a08 = 0.0;
      dStack_9a0 = 0.0;
      local_9a8 = 0.0;
      local_990 = 0.0;
      local_998 = 0.0;
      local_8e8[0xe] = 0.0;
      local_8e8[0xf] = 0.0;
      dStack_930 = 0.0;
      local_938 = 0.0;
      dStack_920 = 0.0;
      local_928 = 0.0;
      dStack_9f0 = 0.0;
      local_9f8 = 0.0;
      local_9e0 = 0.0;
      local_9e8 = 0.0;
      local_8e8[0x10] = 0.0;
      local_8e8[0x11] = 0.0;
      local_8e8[10] = 0.0;
      local_8e8[0xb] = 0.0;
      dStack_980 = 0.0;
      local_988 = 0.0;
      local_970 = 0.0;
      local_978 = 0.0;
      dStack_910 = 0.0;
      local_918 = 0.0;
      dStack_900 = 0.0;
      local_908 = 0.0;
      local_8e8[0x13] = 0.0;
      local_8e8[0x12] = 0.0;
      local_8e8[0x15] = 0.0;
      local_8e8[0x14] = 0.0;
      dStack_8f0 = 0.0;
      local_8f8 = 0.0;
      dStack_960 = 0.0;
      local_968 = 0.0;
      dStack_9d0 = 0.0;
      local_9d8 = 0.0;
      local_8e8[0x17] = 0.0;
      local_8e8[0x16] = 0.0;
      local_8e8[0x19] = 0.0;
      local_8e8[0x18] = 0.0;
      local_8e8[0x1a] = 0.0;
      rclcpp::Node::now();
      local_a60 = rclcpp::Time::operator_cast_to_Time_(aTStack_b88);
      local_af0 = rclcpp::Time::operator_cast_to_Time_(aTStack_b88);
      local_b20 = 0;
      uStack_b18 = 0;
      local_b10 = 0;
      uStack_b08 = 0;
      local_b00 = 0;
      uStack_af8 = 0;
      cVar6 = MarvinRobot::ReadBaseImu(*(MarvinRobot **)(this + 0x428),(BaseImuData *)&local_b20);
      if (cVar6 == '\0') {
        rclcpp::Node::get_clock();
        if (p_Stack_b68 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
          std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b68);
        }
        if ((g_rcutils_logging_initialized == '\0') &&
           (iVar9 = rcutils_logging_initialize(), iVar9 != 0)) {
          fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_ros2_control/src/marvin_robot_node.cpp:419] error initializing logging: "
                 ,1,0x93,_stderr);
          rcutils_get_error_string(aiStack_808);
          rcutils_get_error_string(aiStack_408);
          sVar22 = strlen((char *)aiStack_408);
          fwrite(aiStack_808,1,sVar22,_stderr);
          fwrite("\n",1,1,_stderr);
          rcutils_reset_error();
        }
        rclcpp::Node::get_logger();
        uVar11 = 0;
        if (local_b70 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
          uVar11 = *(undefined8 *)local_b70;
        }
        cVar6 = rcutils_logging_logger_is_enabled_for(uVar11,0x1e);
        if (p_Stack_b68 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
          std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b68);
        }
        if (cVar6 != '\0') {
          rclcpp::Clock::now();
          lVar25 = rclcpp::Time::nanoseconds();
          rclcpp::Time::~Time(&local_b70);
          if (ReadRobotState()::__rcutils_logging_last_logged +
              ReadRobotState()::__rcutils_logging_duration <= lVar25) {
            ReadRobotState()::__rcutils_logging_last_logged = lVar25;
            rclcpp::Node::get_logger();
            uVar11 = 0;
            if (local_b70 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
              uVar11 = *(undefined8 *)local_b70;
            }
            rcutils_log(&ReadRobotState()::__rcutils_logging_location,0x1e,uVar11,
                        "Base IMU feedback is unavailable. Skipping IMU publish.");
            if (p_Stack_b68 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
              std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b68);
            }
          }
        }
      }
      else {
        PublishBaseImu(this,(BaseImuData *)&local_b20,aTStack_b88);
      }
      std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>::operator=
                ((vector<std::__cxx11::string,std::allocator<std::__cxx11::string>> *)&local_ac8,
                 (vector *)(this + 0x410));
      local_b70 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
      uVar21 = (long)local_aa8 - (long)local_ab0 >> 3;
      uVar10 = *(long *)(this + 0x418) - *(long *)(this + 0x410) >> 5;
      if (uVar21 < uVar10) {
        std::vector<double,std::allocator<double>>::_M_fill_insert
                  ((vector<double,std::allocator<double>> *)&local_ab0,local_aa8,uVar10 - uVar21,
                   &local_b70);
        uVar10 = *(long *)(this + 0x418) - *(long *)(this + 0x410) >> 5;
      }
      else if ((uVar10 < uVar21) && (local_aa8 != local_ab0 + uVar10)) {
        local_aa8 = local_ab0 + uVar10;
      }
      local_b70 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
      uVar21 = (long)local_a90 - (long)local_a98 >> 3;
      if (uVar21 < uVar10) {
        std::vector<double,std::allocator<double>>::_M_fill_insert
                  ((vector<double,std::allocator<double>> *)&local_a98,local_a90,uVar10 - uVar21,
                   &local_b70);
        uVar10 = *(long *)(this + 0x418) - *(long *)(this + 0x410) >> 5;
      }
      else if ((uVar10 < uVar21) && (local_a90 != local_a98 + uVar10)) {
        local_a90 = local_a98 + uVar10;
      }
      local_b70 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
      uVar21 = (long)local_a78 - (long)pdStack_a80 >> 3;
      if (uVar21 < uVar10) {
        std::vector<double,std::allocator<double>>::_M_fill_insert
                  ((vector<double,std::allocator<double>> *)&pdStack_a80,local_a78,uVar10 - uVar21,
                   &local_b70);
      }
      else if ((uVar10 < uVar21) && (local_a78 != pdStack_a80 + uVar10)) {
        local_a78 = pdStack_a80 + uVar10;
      }
      pdVar1 = local_ab0 + 1;
      if (((ulong)((long)&dStack_960 - (long)pdStack_a80) < 0xf1 ||
          (ulong)((long)local_a98 - (long)pdVar1) < 0x11) ||
          (((ulong)((long)&local_958 - (long)pdVar1) < 0xf1 ||
           (ulong)((long)&local_958 - (long)(local_a98 + 1)) < 0xf1) ||
          ((ulong)((long)pdStack_a80 - (long)pdVar1) < 0x11 ||
          (ulong)((long)pdStack_a80 - (long)(local_a98 + 1)) < 0x11))) {
        fVar30 = local_c80[1];
        local_a38 = (double)*local_cc0;
        local_9c8 = (double)*local_ca0;
        dStack_a30 = (double)local_cc0[1];
        fVar40 = local_cc0[2];
        dStack_9c0 = (double)local_ca0[1];
        local_958 = (double)*local_c80;
        fVar33 = local_ca0[2];
        *local_ab0 = local_a38;
        dStack_950 = (double)fVar30;
        *local_a98 = local_9c8;
        local_a28 = (double)fVar40;
        local_9b8 = (double)fVar33;
        *pdStack_a80 = local_958;
        fVar30 = local_c80[2];
        fVar40 = local_cc0[3];
        fVar33 = local_ca0[3];
        local_ab0[1] = dStack_a30;
        local_948 = (double)fVar30;
        local_a98[1] = dStack_9c0;
        dStack_a20 = (double)fVar40;
        pdStack_a80[1] = dStack_950;
        dStack_9b0 = (double)fVar33;
        fVar30 = local_c80[3];
        local_ab0[2] = local_a28;
        local_a98[2] = local_9b8;
        dStack_940 = (double)fVar30;
        pdStack_a80[2] = local_948;
        local_ab0[3] = dStack_a20;
        local_a98[3] = dStack_9b0;
        pdStack_a80[3] = dStack_940;
        local_a18 = (double)local_cc0[4];
        dStack_a10 = (double)local_cc0[5];
        local_9a8 = (double)local_ca0[4];
        local_938 = (double)local_c80[4];
        fVar40 = local_c80[5];
        dStack_9a0 = (double)local_ca0[5];
        fVar33 = local_cc0[6];
        fVar30 = local_ca0[6];
        local_ab0[4] = local_a18;
        dStack_930 = (double)fVar40;
        local_a98[4] = local_9a8;
        local_a08 = (double)fVar33;
        pdStack_a80[4] = local_938;
        local_998 = (double)fVar30;
        fVar30 = local_c80[6];
        fVar33 = local_cc0[7];
        local_ab0[5] = dStack_a10;
        local_a98[5] = dStack_9a0;
        local_928 = (double)fVar30;
        pdStack_a80[5] = dStack_930;
        local_a00 = (double)fVar33;
        local_ab0[6] = local_a08;
        local_a98[6] = local_998;
        pdStack_a80[6] = local_928;
        local_ab0[7] = local_a00;
        local_990 = (double)local_ca0[7];
        dStack_920 = (double)local_c80[7];
        local_988 = (double)local_ca0[8];
        fVar30 = local_ca0[9];
        local_918 = (double)local_c80[8];
        local_9f8 = (double)local_cc0[8];
        dStack_9f0 = (double)local_cc0[9];
        local_a98[7] = local_990;
        pdStack_a80[7] = dStack_920;
        dStack_980 = (double)fVar30;
        fVar40 = local_c80[9];
        fVar33 = local_cc0[10];
        fVar30 = local_ca0[10];
        local_ab0[8] = local_9f8;
        dStack_910 = (double)fVar40;
        local_a98[8] = local_988;
        local_9e8 = (double)fVar33;
        pdStack_a80[8] = local_918;
        local_978 = (double)fVar30;
        fVar30 = local_c80[10];
        local_ab0[9] = dStack_9f0;
        local_a98[9] = dStack_980;
        local_908 = (double)fVar30;
        pdStack_a80[9] = dStack_910;
        local_ab0[10] = local_9e8;
        local_a98[10] = local_978;
        pdStack_a80[10] = local_908;
        fVar33 = local_cc0[0xc];
        fVar42 = local_ca0[0xc];
        fVar41 = local_c80[0xc];
        local_9e0 = (double)local_cc0[0xb];
        local_970 = (double)local_ca0[0xb];
        fVar40 = local_ca0[0xd];
        local_9d8 = (double)fVar33;
        dStack_900 = (double)local_c80[0xb];
        fVar30 = local_cc0[0xd];
        local_ab0[0xb] = local_9e0;
        local_968 = (double)fVar42;
        local_a98[0xb] = local_970;
        local_8f8 = (double)fVar41;
        dStack_960 = (double)fVar40;
        pdStack_a80[0xb] = dStack_900;
        dStack_9d0 = (double)fVar30;
        fVar40 = local_c80[0xd];
        local_ab0[0xc] = local_9d8;
        local_a98[0xc] = local_968;
        dStack_8f0 = (double)fVar40;
        pdStack_a80[0xc] = local_8f8;
        local_ab0[0xd] = dStack_9d0;
        local_a98[0xd] = dStack_960;
        pdStack_a80[0xd] = dStack_8f0;
      }
      else {
        uVar39 = *(undefined8 *)(local_cc0 + 6);
        uVar37 = *(undefined8 *)(local_cc0 + 4);
        uVar36 = *(undefined8 *)(local_ca0 + 6);
        uVar34 = *(undefined8 *)(local_ca0 + 4);
        uVar32 = *(undefined8 *)(local_c80 + 6);
        uVar11 = *(undefined8 *)(local_c80 + 4);
        local_a38 = (double)(float)*(undefined8 *)local_cc0;
        dStack_a30 = (double)(float)((ulong)*(undefined8 *)local_cc0 >> 0x20);
        local_a28 = (double)(float)*(undefined8 *)(local_cc0 + 2);
        dStack_a20 = (double)(float)((ulong)*(undefined8 *)(local_cc0 + 2) >> 0x20);
        local_9c8 = (double)(float)*(undefined8 *)local_ca0;
        dStack_9c0 = (double)(float)((ulong)*(undefined8 *)local_ca0 >> 0x20);
        local_9b8 = (double)(float)*(undefined8 *)(local_ca0 + 2);
        dStack_9b0 = (double)(float)((ulong)*(undefined8 *)(local_ca0 + 2) >> 0x20);
        local_958 = (double)(float)*(undefined8 *)local_c80;
        dStack_950 = (double)(float)((ulong)*(undefined8 *)local_c80 >> 0x20);
        local_948 = (double)(float)*(undefined8 *)(local_c80 + 2);
        dStack_940 = (double)(float)((ulong)*(undefined8 *)(local_c80 + 2) >> 0x20);
        local_ab0[1] = dStack_a30;
        *local_ab0 = local_a38;
        local_ab0[3] = dStack_a20;
        local_ab0[2] = local_a28;
        local_a18 = (double)(float)uVar37;
        dStack_a10 = (double)(float)((ulong)uVar37 >> 0x20);
        local_a98[1] = dStack_9c0;
        *local_a98 = local_9c8;
        local_a98[3] = dStack_9b0;
        local_a98[2] = local_9b8;
        local_a08 = (double)(float)uVar39;
        local_a00 = (double)(float)((ulong)uVar39 >> 0x20);
        pdStack_a80[1] = dStack_950;
        *pdStack_a80 = local_958;
        pdStack_a80[3] = dStack_940;
        pdStack_a80[2] = local_948;
        uVar37 = *(undefined8 *)(local_cc0 + 10);
        local_9a8 = (double)(float)uVar34;
        dStack_9a0 = (double)(float)((ulong)uVar34 >> 0x20);
        local_998 = (double)(float)uVar36;
        local_990 = (double)(float)((ulong)uVar36 >> 0x20);
        local_938 = (double)(float)uVar11;
        dStack_930 = (double)(float)((ulong)uVar11 >> 0x20);
        local_928 = (double)(float)uVar32;
        dStack_920 = (double)(float)((ulong)uVar32 >> 0x20);
        local_9f8 = (double)(float)*(undefined8 *)(local_cc0 + 8);
        dStack_9f0 = (double)(float)((ulong)*(undefined8 *)(local_cc0 + 8) >> 0x20);
        local_ab0[5] = dStack_a10;
        local_ab0[4] = local_a18;
        local_ab0[7] = local_a00;
        local_ab0[6] = local_a08;
        local_9e8 = (double)(float)uVar37;
        local_9e0 = (double)(float)((ulong)uVar37 >> 0x20);
        local_a98[5] = dStack_9a0;
        local_a98[4] = local_9a8;
        local_a98[7] = local_990;
        local_a98[6] = local_998;
        pdStack_a80[5] = dStack_930;
        pdStack_a80[4] = local_938;
        pdStack_a80[7] = dStack_920;
        pdStack_a80[6] = local_928;
        local_ab0[9] = dStack_9f0;
        local_ab0[8] = local_9f8;
        local_ab0[0xb] = local_9e0;
        local_ab0[10] = local_9e8;
        fVar33 = local_cc0[0xc];
        fVar30 = local_cc0[0xd];
        local_988 = (double)(float)*(undefined8 *)(local_ca0 + 8);
        dStack_980 = (double)(float)((ulong)*(undefined8 *)(local_ca0 + 8) >> 0x20);
        local_978 = (double)(float)*(undefined8 *)(local_ca0 + 10);
        local_970 = (double)(float)((ulong)*(undefined8 *)(local_ca0 + 10) >> 0x20);
        fVar41 = local_ca0[0xd];
        local_9d8 = (double)fVar33;
        local_918 = (double)(float)*(undefined8 *)(local_c80 + 8);
        dStack_910 = (double)(float)((ulong)*(undefined8 *)(local_c80 + 8) >> 0x20);
        local_908 = (double)(float)*(undefined8 *)(local_c80 + 10);
        dStack_900 = (double)(float)((ulong)*(undefined8 *)(local_c80 + 10) >> 0x20);
        fVar42 = local_c80[0xc];
        fVar40 = local_c80[0xd];
        local_968 = (double)local_ca0[0xc];
        local_a98[9] = dStack_980;
        local_a98[8] = local_988;
        local_a98[0xb] = local_970;
        local_a98[10] = local_978;
        dStack_9d0 = (double)fVar30;
        dStack_960 = (double)fVar41;
        local_8f8 = (double)fVar42;
        pdStack_a80[9] = dStack_910;
        pdStack_a80[8] = local_918;
        pdStack_a80[0xb] = dStack_900;
        pdStack_a80[10] = local_908;
        dStack_8f0 = (double)fVar40;
        local_ab0[0xc] = local_9d8;
        local_a98[0xc] = local_968;
        pdStack_a80[0xc] = local_8f8;
        local_ab0[0xd] = dStack_9d0;
        local_a98[0xd] = dStack_960;
        pdStack_a80[0xd] = dStack_8f0;
      }
      MVar5 = this[0x788];
      if (MVar5 == (MarvinRobotNode)0x0) {
        uVar36 = *(undefined8 *)(local_cc0 + 2);
        uVar34 = *(undefined8 *)local_cc0;
        fVar43 = local_cc0[4];
        fVar41 = local_cc0[5];
        fVar40 = local_cc0[6];
        fVar42 = local_cc0[0xb];
        uVar32 = *(undefined8 *)(local_cc0 + 9);
        uVar11 = *(undefined8 *)(local_cc0 + 7);
        *(double *)(this + 0x690) = (double)(float)((ulong)uVar34 >> 0x20);
        *(double *)(this + 0x688) = (double)(float)uVar34;
        *(double *)(this + 0x6a0) = (double)(float)((ulong)uVar36 >> 0x20);
        *(double *)(this + 0x698) = (double)(float)uVar36;
        *(double *)(this + 0x6a8) = (double)fVar43;
        *(double *)(this + 0x6b0) = (double)fVar41;
        *(double *)(this + 0x6b8) = (double)fVar40;
        *(double *)(this + 0x6c8) = (double)(float)((ulong)uVar11 >> 0x20);
        *(double *)(this + 0x6c0) = (double)(float)uVar11;
        uVar10 = *(long *)(this + 0x400) - *(long *)(this + 0x3f8) >> 5;
        *(double *)(this + 0x6d8) = (double)(float)((ulong)uVar32 >> 0x20);
        *(double *)(this + 0x6d0) = (double)(float)uVar32;
        *(double *)(this + 0x6e0) = (double)fVar42;
        *(double *)(this + 0x6e8) = (double)fVar33;
        *(double *)(this + 0x6f0) = (double)fVar30;
        if (uVar10 == 0) goto LAB_0019e444;
        uVar24 = 0;
        uVar21 = 0;
        do {
          if (lStack_bf8 - (long)local_c00 >> 2 == uVar24) break;
          dVar31 = (double)*(float *)((long)local_c00 + uVar24 * 4);
          dVar38 = (double)*(float *)((long)local_be0 + uVar24 * 4);
          dVar35 = (double)*(float *)((long)local_bc0 + uVar24 * 4);
          local_ab0[uVar24 + 0xe] = dVar31;
          local_a98[uVar24 + 0xe] = dVar38;
          pdStack_a80[uVar24 + 0xe] = dVar35;
          if (uVar21 < 6) {
            local_8e8[uVar21] = dVar31;
            local_8e8[uVar21 + 6] = dVar38;
            local_8e8[uVar21 + 0xc] = dVar35;
            uVar21 = uVar21 + 1;
          }
          if (uVar24 < (ulong)(*(long *)(this + 0x730) - *(long *)(this + 0x728) >> 3)) {
            *(double *)(*(long *)(this + 0x728) + uVar24 * 8) = dVar31;
          }
          uVar24 = uVar24 + 1;
        } while (uVar10 != uVar24);
        lVar25 = uVar10 + 0xe;
      }
      else {
        lVar25 = *(long *)(this + 0x400) - *(long *)(this + 0x3f8) >> 5;
        if (lVar25 == 0) {
LAB_0019e444:
          uVar21 = 0;
          lVar25 = 0xe;
        }
        else {
          lVar18 = 0;
          uVar21 = 0;
          do {
            if (lVar18 == lStack_bf8 - (long)local_c00 >> 2) break;
            dVar38 = (double)*(float *)((long)local_c00 + lVar18 * 4);
            dVar35 = (double)*(float *)((long)local_be0 + lVar18 * 4);
            dVar31 = (double)*(float *)((long)local_bc0 + lVar18 * 4);
            local_ab0[lVar18 + 0xe] = dVar38;
            local_a98[lVar18 + 0xe] = dVar35;
            pdStack_a80[lVar18 + 0xe] = dVar31;
            if (uVar21 < 6) {
              local_8e8[uVar21] = dVar38;
              local_8e8[uVar21 + 6] = dVar35;
              local_8e8[uVar21 + 0xc] = dVar31;
              uVar21 = uVar21 + 1;
            }
            lVar18 = lVar18 + 1;
          } while (lVar18 != lVar25);
          lVar25 = lVar25 + 0xe;
        }
      }
      uVar10 = *(long *)(this + 1000) - *(long *)(this + 0x3e0) >> 5;
      if (uVar10 != 0) {
        uVar24 = lStack_c58 - (long)local_c60 >> 2;
        if (MVar5 == (MarvinRobotNode)0x0) {
          uVar19 = 0;
          do {
            if (uVar24 == uVar19) break;
            dVar31 = (double)*(float *)((long)local_c60 + uVar19 * 4);
            dVar38 = (double)*(float *)((long)local_c40 + uVar19 * 4);
            dVar35 = (double)*(float *)((long)local_c20 + uVar19 * 4);
            local_ab0[lVar25 + uVar19] = dVar31;
            local_a98[lVar25 + uVar19] = dVar38;
            pdStack_a80[lVar25 + uVar19] = dVar35;
            if (uVar21 < 6) {
              local_8e8[uVar21] = dVar31;
              local_8e8[uVar21 + 6] = dVar38;
              local_8e8[uVar21 + 0xc] = dVar35;
              uVar21 = uVar21 + 1;
            }
            if (uVar19 < (ulong)(*(long *)(this + 0x718) - *(long *)(this + 0x710) >> 3)) {
              *(double *)(*(long *)(this + 0x710) + uVar19 * 8) = dVar31;
            }
            uVar19 = uVar19 + 1;
          } while (uVar10 != uVar19);
        }
        else {
          uVar19 = 0;
          do {
            if (uVar24 == uVar19) break;
            dVar38 = (double)*(float *)((long)local_c60 + uVar19 * 4);
            dVar35 = (double)*(float *)((long)local_c40 + uVar19 * 4);
            dVar31 = (double)*(float *)((long)local_c20 + uVar19 * 4);
            local_ab0[lVar25 + uVar19] = dVar38;
            local_a98[lVar25 + uVar19] = dVar35;
            pdStack_a80[lVar25 + uVar19] = dVar31;
            if (uVar21 < 6) {
              local_8e8[uVar21] = dVar38;
              local_8e8[uVar21 + 6] = dVar35;
              local_8e8[uVar21 + 0xc] = dVar31;
              uVar21 = uVar21 + 1;
            }
            uVar19 = uVar19 + 1;
          } while (uVar19 != uVar10);
        }
        lVar25 = lVar25 + uVar10;
      }
      lVar18 = *(long *)(this + 0x3c8);
      lVar23 = *(long *)(this + 0x3d0);
      lVar12 = lVar23 - lVar18 >> 5;
      if (lVar12 == 0) {
LAB_0019e638:
        sVar22 = (3 - lVar12) * 8;
        if (3 < lVar12 + 1U) {
          sVar22 = 8;
        }
        memset(this + (lVar12 + 0xdf) * 8,0,sVar22);
      }
      else {
        lVar20 = lStack_b98 - (long)local_ba0 >> 2;
        if (MVar5 == (MarvinRobotNode)0x0) {
          if (lVar20 != 0) {
            local_8e8[0x12] = (double)*local_ba0;
            local_ab0[lVar25] = local_8e8[0x12];
            local_a98[lVar25] = 0.0;
            pdStack_a80[lVar25] = 0.0;
            local_8e8[0x15] = 0.0;
            local_8e8[0x18] = 0.0;
            *(double *)(this + 0x6f8) = local_8e8[0x12];
            if ((lVar12 != 1) && (lVar20 != 1)) {
              local_8e8[0x13] = (double)local_ba0[1];
              local_ab0[lVar25 + 1] = local_8e8[0x13];
              local_a98[lVar25 + 1] = 0.0;
              pdStack_a80[lVar25 + 1] = 0.0;
              local_8e8[0x16] = 0.0;
              *(double *)(this + 0x700) = local_8e8[0x13];
              local_8e8[0x19] = 0.0;
              if ((lVar12 != 2) && (lVar20 != 2)) {
                local_8e8[0x14] = (double)local_ba0[2];
                local_ab0[lVar25 + 2] = local_8e8[0x14];
                local_a98[lVar25 + 2] = 0.0;
                pdStack_a80[lVar25 + 2] = 0.0;
                local_8e8[0x17] = 0.0;
                *(double *)(this + 0x708) = local_8e8[0x14];
                local_8e8[0x1a] = 0.0;
                if ((lVar12 != 3) && (lVar20 != 3)) {
                  fVar30 = local_ba0[3];
                  local_ab0[lVar25 + 3] = (double)fVar30;
                  local_a98[lVar25 + 3] = 0.0;
                  pdStack_a80[lVar25 + 3] = 0.0;
                  *(double *)(this + 0x710) = (double)fVar30;
                  if (lVar12 != 4) {
                    lVar25 = lVar25 * 8 + 0x20;
                    lVar26 = 4;
                    do {
                      if (lVar20 == lVar26) break;
                      fVar30 = local_ba0[lVar26];
                      *(double *)((long)local_ab0 + lVar25) = (double)fVar30;
                      *(undefined8 *)((long)local_a98 + lVar25) = 0;
                      *(undefined8 *)((long)pdStack_a80 + lVar25) = 0;
                      lVar25 = lVar25 + 8;
                      *(double *)(this + lVar26 * 8 + 0x6f8) = (double)fVar30;
                      lVar26 = lVar26 + 1;
                    } while (lVar12 != lVar26);
                  }
                }
              }
            }
          }
        }
        else if (lVar20 != 0) {
          local_8e8[0x12] = (double)*local_ba0;
          local_ab0[lVar25] = local_8e8[0x12];
          local_a98[lVar25] = 0.0;
          pdStack_a80[lVar25] = 0.0;
          local_8e8[0x15] = 0.0;
          local_8e8[0x18] = 0.0;
          if ((lVar12 != 1) && (lVar20 != 1)) {
            local_8e8[0x13] = (double)local_ba0[1];
            local_ab0[lVar25 + 1] = local_8e8[0x13];
            local_a98[lVar25 + 1] = 0.0;
            pdStack_a80[lVar25 + 1] = 0.0;
            local_8e8[0x16] = 0.0;
            local_8e8[0x19] = 0.0;
            if ((lVar12 != 2) && (lVar20 != 2)) {
              local_8e8[0x14] = (double)local_ba0[2];
              local_ab0[lVar25 + 2] = local_8e8[0x14];
              local_a98[lVar25 + 2] = 0.0;
              pdStack_a80[lVar25 + 2] = 0.0;
              local_8e8[0x17] = 0.0;
              local_8e8[0x1a] = 0.0;
              if ((lVar12 != 3) && (lVar20 != 3)) {
                local_ab0[lVar25 + 3] = (double)local_ba0[3];
                local_a98[lVar25 + 3] = 0.0;
                pdStack_a80[lVar25 + 3] = 0.0;
                if (lVar12 != 4) {
                  lVar25 = lVar25 * 8 + 0x20;
                  lVar26 = 4;
                  do {
                    if (lVar20 == lVar26) break;
                    pfVar2 = local_ba0 + lVar26;
                    lVar26 = lVar26 + 1;
                    *(double *)((long)local_ab0 + lVar25) = (double)*pfVar2;
                    *(undefined8 *)((long)local_a98 + lVar25) = 0;
                    *(undefined8 *)((long)pdStack_a80 + lVar25) = 0;
                    lVar25 = lVar25 + 8;
                  } while (lVar26 != lVar12);
                }
              }
            }
          }
        }
        if ((ulong)(lVar23 - lVar18) < 0x41) goto LAB_0019e638;
      }
      rclcpp::Publisher<marvin_msgs::msg::Jointfeedback_<std::allocator<void>>,std::allocator<void>>
      ::publish<marvin_msgs::msg::Jointfeedback_<std::allocator<void>>>
                (*(Publisher<marvin_msgs::msg::Jointfeedback_<std::allocator<void>>,std::allocator<void>>
                   **)(this + 0x540),(Jointfeedback_ *)&local_a60);
      if (this[0xbda] != (MarvinRobotNode)0x0) {
        PublishCmdPositions(this);
      }
      PublishControllerCmdPositions(this);
      iVar9 = *(int *)(this + 0x790);
      if (iVar9 * -0x33333333 + 0x19999999U < 0x33333333) {
        this_00 = *(Publisher<sensor_msgs::msg::JointState_<std::allocator<void>>,std::allocator<void>>
                    **)(this + 0x470);
        if (this_00[0x70] ==
            (Publisher<sensor_msgs::msg::JointState_<std::allocator<void>>,std::allocator<void>>)0x0
           ) {
          rclcpp::
          Publisher<sensor_msgs::msg::JointState_<std::allocator<void>>,std::allocator<void>>::
          do_inter_process_publish(this_00,(JointState_ *)&local_af0);
        }
        else {
          pJVar13 = operator_new(0x88);
          sensor_msgs::msg::JointState_<std::allocator<void>>::JointState_(pJVar13);
          local_cf8 = (Int16MultiArray_ *)0x0;
          local_cf0 = pJVar13;
          if (this_00[0x70] ==
              (Publisher<sensor_msgs::msg::JointState_<std::allocator<void>>,std::allocator<void>>)
              0x0) {
            rclcpp::
            Publisher<sensor_msgs::msg::JointState_<std::allocator<void>>,std::allocator<void>>::
            do_inter_process_publish(this_00,pJVar13);
          }
          else {
            uVar10 = rclcpp::PublisherBase::get_subscription_count();
            uVar21 = rclcpp::PublisherBase::get_intra_process_subscription_count();
            local_ce0 = local_cf0;
            local_cf0 = (JointState_ *)0x0;
            if (uVar21 < uVar10) {
              local_ce8 = local_ce0;
              std::
              __shared_ptr<rclcpp::experimental::IntraProcessManager,(__gnu_cxx::_Lock_policy)2>::
              __shared_ptr(&local_b70,this_00 + 0x78);
              local_ce0 = local_ce8;
              if (local_b70 == (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
                prVar17 = (runtime_error *)__cxa_allocate_exception(0x10);
                std::runtime_error::runtime_error
                          (prVar17,
                           "intra process publish called after destruction of intra process manager"
                          );
                    /* WARNING: Subroutine does not return */
                __cxa_throw(prVar17,&std::runtime_error::typeinfo,std::runtime_error::~runtime_error
                           );
              }
              if (local_ce8 == (JointState_ *)0x0) {
                prVar17 = (runtime_error *)__cxa_allocate_exception(0x10);
                std::runtime_error::runtime_error
                          (prVar17,"cannot publish msg which is a null pointer");
                    /* WARNING: Subroutine does not return */
                __cxa_throw(prVar17,&std::runtime_error::typeinfo,std::runtime_error::~runtime_error
                           );
              }
              local_ce8 = (JointState_ *)0x0;
              rclcpp::experimental::IntraProcessManager::
              do_intra_process_publish_and_return_shared<sensor_msgs::msg::JointState_<std::allocator<void>>,sensor_msgs::msg::JointState_<std::allocator<void>>,std::allocator<void>,std::default_delete<sensor_msgs::msg::JointState_<std::allocator<void>>>>
                        ((IntraProcessManager *)&local_cd0,local_b70,*(undefined8 *)(this_00 + 0x88)
                         ,(unique_ptr<sensor_msgs::msg::JointState_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::JointState_<std::allocator<void>>>>
                           *)&local_ce0,this_00 + 0x1e2);
              std::
              unique_ptr<sensor_msgs::msg::JointState_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::JointState_<std::allocator<void>>>>
              ::~unique_ptr((unique_ptr<sensor_msgs::msg::JointState_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::JointState_<std::allocator<void>>>>
                             *)&local_ce0);
              if (p_Stack_b68 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
                std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b68);
              }
              std::
              unique_ptr<sensor_msgs::msg::JointState_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::JointState_<std::allocator<void>>>>
              ::~unique_ptr((unique_ptr<sensor_msgs::msg::JointState_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::JointState_<std::allocator<void>>>>
                             *)&local_ce8);
              rclcpp::
              Publisher<sensor_msgs::msg::JointState_<std::allocator<void>>,std::allocator<void>>::
              do_inter_process_publish(this_00,local_cd0);
              if (local_cc8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
                std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_cc8);
              }
            }
            else {
              std::
              __shared_ptr<rclcpp::experimental::IntraProcessManager,(__gnu_cxx::_Lock_policy)2>::
              __shared_ptr(&local_b70,this_00 + 0x78);
              local_cd0 = local_ce0;
              if (local_b70 == (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
                prVar17 = (runtime_error *)__cxa_allocate_exception(0x10);
                std::runtime_error::runtime_error
                          (prVar17,
                           "intra process publish called after destruction of intra process manager"
                          );
                    /* WARNING: Subroutine does not return */
                __cxa_throw(prVar17,&std::runtime_error::typeinfo,std::runtime_error::~runtime_error
                           );
              }
              if (local_ce0 == (JointState_ *)0x0) {
                prVar17 = (runtime_error *)__cxa_allocate_exception(0x10);
                std::runtime_error::runtime_error
                          (prVar17,"cannot publish msg which is a null pointer");
                    /* WARNING: Subroutine does not return */
                __cxa_throw(prVar17,&std::runtime_error::typeinfo,std::runtime_error::~runtime_error
                           );
              }
              local_ce0 = (JointState_ *)0x0;
              rclcpp::experimental::IntraProcessManager::
              do_intra_process_publish<sensor_msgs::msg::JointState_<std::allocator<void>>,sensor_msgs::msg::JointState_<std::allocator<void>>,std::allocator<void>,std::default_delete<sensor_msgs::msg::JointState_<std::allocator<void>>>>
                        (local_b70,*(undefined8 *)(this_00 + 0x88),
                         (unique_ptr<sensor_msgs::msg::JointState_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::JointState_<std::allocator<void>>>>
                          *)&local_cd0,this_00 + 0x1e2);
              std::
              unique_ptr<sensor_msgs::msg::JointState_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::JointState_<std::allocator<void>>>>
              ::~unique_ptr((unique_ptr<sensor_msgs::msg::JointState_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::JointState_<std::allocator<void>>>>
                             *)&local_cd0);
              if (p_Stack_b68 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
                std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b68);
              }
              std::
              unique_ptr<sensor_msgs::msg::JointState_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::JointState_<std::allocator<void>>>>
              ::~unique_ptr((unique_ptr<sensor_msgs::msg::JointState_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::JointState_<std::allocator<void>>>>
                             *)&local_ce0);
            }
          }
          std::
          unique_ptr<sensor_msgs::msg::JointState_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::JointState_<std::allocator<void>>>>
          ::~unique_ptr((unique_ptr<sensor_msgs::msg::JointState_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::JointState_<std::allocator<void>>>>
                         *)&local_cf0);
          std::
          unique_ptr<sensor_msgs::msg::JointState_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::JointState_<std::allocator<void>>>>
          ::~unique_ptr((unique_ptr<sensor_msgs::msg::JointState_<std::allocator<void>>,std::default_delete<sensor_msgs::msg::JointState_<std::allocator<void>>>>
                         *)&local_cf8);
        }
        MarvinRobot::GetState(*(MarvinRobot **)(this + 0x428),&local_b38,aiStack_808,aiStack_408);
        MVar5 = (MarvinRobotNode)0x1;
        if (this[0x78a] != (MarvinRobotNode)0x0) {
          plVar14 = *(long **)(this + 0x740);
          plVar27 = *(long **)(this + 0x748);
          lVar18 = (long)local_b38;
          lVar25 = (long)plVar27 - (long)plVar14;
          plVar15 = plVar14;
          if (0 < lVar25 >> 5) {
            do {
              if (lVar18 == *plVar15) goto LAB_0019e818;
              if (lVar18 == plVar15[1]) {
                plVar15 = plVar15 + 1;
                goto LAB_0019e818;
              }
              if (lVar18 == plVar15[2]) {
                plVar15 = plVar15 + 2;
                goto LAB_0019e818;
              }
              if (lVar18 == plVar15[3]) {
                plVar15 = plVar15 + 3;
                goto LAB_0019e818;
              }
              plVar15 = plVar15 + 4;
            } while (plVar15 != plVar14 + (lVar25 >> 5) * 4);
            lVar25 = (long)plVar27 - (long)plVar15;
          }
          lVar25 = lVar25 >> 3;
          if (lVar25 == 2) {
LAB_0019f554:
            if (lVar18 != *plVar15) {
              plVar15 = plVar15 + 1;
LAB_0019f400:
              if (lVar18 != *plVar15) goto LAB_0019f40c;
            }
LAB_0019e818:
            if (plVar27 != plVar15) {
              local_b70 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)(long)local_b34;
              plVar15 = (long *)std::
                                find<__gnu_cxx::__normal_iterator<long_const*,std::vector<long,std::allocator<long>>>,long>
                                          (plVar14,plVar27,&local_b70);
              MVar5 = (MarvinRobotNode)(plVar27 != plVar15);
              goto LAB_0019e83c;
            }
          }
          else {
            if (lVar25 == 3) {
              if (lVar18 != *plVar15) {
                plVar15 = plVar15 + 1;
                goto LAB_0019f554;
              }
              goto LAB_0019e818;
            }
            if (lVar25 == 1) goto LAB_0019f400;
          }
LAB_0019f40c:
          MVar5 = (MarvinRobotNode)0x0;
        }
LAB_0019e83c:
        if (this[0x78c] == (MarvinRobotNode)0x0) {
LAB_0019e8b0:
          if (this[0x78d] != (MarvinRobotNode)0x0) goto LAB_0019e8b8;
        }
        else {
          plVar15 = *(long **)(this + 0x758);
          plVar14 = *(long **)(this + 0x760);
          lVar25 = (long)local_b2c;
          lVar18 = (long)plVar14 - (long)plVar15;
          if (0 < lVar18 >> 5) {
            plVar27 = plVar15 + (lVar18 >> 5) * 4;
            do {
              if (lVar25 == *plVar15) goto LAB_0019e8a8;
              if (lVar25 == plVar15[1]) {
                plVar15 = plVar15 + 1;
                goto LAB_0019e8a8;
              }
              if (lVar25 == plVar15[2]) {
                plVar15 = plVar15 + 2;
                goto LAB_0019e8a8;
              }
              if (lVar25 == plVar15[3]) {
                plVar15 = plVar15 + 3;
                goto LAB_0019e8a8;
              }
              plVar15 = plVar15 + 4;
            } while (plVar27 != plVar15);
            lVar18 = (long)plVar14 - (long)plVar15;
          }
          lVar18 = lVar18 >> 3;
          if (lVar18 == 2) {
LAB_0019f530:
            if (lVar25 != *plVar15) {
              plVar15 = plVar15 + 1;
LAB_0019f3c4:
              if (lVar25 != *plVar15) goto LAB_0019f3d0;
            }
LAB_0019e8a8:
            if (plVar14 != plVar15) goto LAB_0019e8b0;
          }
          else {
            if (lVar18 == 3) {
              if (lVar25 != *plVar15) {
                plVar15 = plVar15 + 1;
                goto LAB_0019f530;
              }
              goto LAB_0019e8a8;
            }
            if (lVar18 == 1) goto LAB_0019f3c4;
          }
LAB_0019f3d0:
          if (this[0x78d] != (MarvinRobotNode)0x0) {
            MVar5 = (MarvinRobotNode)0x0;
LAB_0019e8b8:
            plVar15 = *(long **)(this + 0x770);
            plVar14 = *(long **)(this + 0x778);
            lVar25 = (long)local_b28;
            lVar18 = (long)plVar14 - (long)plVar15;
            if (0 < lVar18 >> 5) {
              plVar27 = plVar15 + (lVar18 >> 5) * 4;
              do {
                if (lVar25 == *plVar15) goto LAB_0019e91c;
                if (lVar25 == plVar15[1]) {
                  plVar15 = plVar15 + 1;
                  goto LAB_0019e91c;
                }
                if (lVar25 == plVar15[2]) {
                  plVar15 = plVar15 + 2;
                  goto LAB_0019e91c;
                }
                if (lVar25 == plVar15[3]) {
                  plVar15 = plVar15 + 3;
                  goto LAB_0019e91c;
                }
                plVar15 = plVar15 + 4;
              } while (plVar27 != plVar15);
              lVar18 = (long)plVar14 - (long)plVar15;
            }
            lVar18 = lVar18 >> 3;
            if (lVar18 == 2) {
LAB_0019f50c:
              if (lVar25 != *plVar15) {
                plVar15 = plVar15 + 1;
LAB_0019f25c:
                if (lVar25 != *plVar15) goto LAB_0019f268;
              }
            }
            else {
              if (lVar18 != 3) {
                if (lVar18 != 1) goto LAB_0019f268;
                goto LAB_0019f25c;
              }
              if (lVar25 != *plVar15) {
                plVar15 = plVar15 + 1;
                goto LAB_0019f50c;
              }
            }
LAB_0019e91c:
            if (plVar14 != plVar15) goto LAB_0019e924;
          }
LAB_0019f268:
          MVar5 = (MarvinRobotNode)0x0;
        }
LAB_0019e924:
        if (this[0x788] == (MarvinRobotNode)0x0) {
          local_b38._0_2_ = 0xffff;
        }
        this[0x789] = MVar5;
        p_Stack_b68 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
        local_b70 = (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0;
        local_b60 = 0;
        local_b58 = 0;
        puStack_b48 = (undefined2 *)0x0;
        local_b50 = (void *)0x0;
        local_b40 = (undefined2 *)0x0;
        local_cd0._0_2_ = (undefined2)local_b38;
        std::vector<short,std::allocator<short>>::_M_realloc_insert<short>
                  ((vector<short,std::allocator<short>> *)&local_b50,0,&local_cd0);
        MVar5 = this[0x788];
        if (MVar5 == (MarvinRobotNode)0x0) {
          local_b34._0_2_ = 0xffff;
        }
        if (puStack_b48 == local_b40) {
          local_cd0._0_2_ = (undefined2)local_b34;
          std::vector<short,std::allocator<short>>::_M_realloc_insert<short>
                    ((vector<short,std::allocator<short>> *)&local_b50,puStack_b48,&local_cd0);
          MVar5 = this[0x788];
        }
        else {
          *puStack_b48 = (undefined2)local_b34;
          puStack_b48 = puStack_b48 + 1;
        }
        if (MVar5 == (MarvinRobotNode)0x0) {
          local_b30 = 0xffff;
        }
        if (local_b40 == puStack_b48) {
          local_cd0._0_2_ = local_b30;
          std::vector<short,std::allocator<short>>::_M_realloc_insert<short>
                    ((vector<short,std::allocator<short>> *)&local_b50,local_b40,&local_cd0);
          MVar5 = this[0x788];
        }
        else {
          *puStack_b48 = local_b30;
          puStack_b48 = puStack_b48 + 1;
        }
        if (MVar5 == (MarvinRobotNode)0x0) {
          local_b2c._0_2_ = 0xffff;
        }
        if (local_b40 == puStack_b48) {
          local_cd0._0_2_ = (undefined2)local_b2c;
          std::vector<short,std::allocator<short>>::_M_realloc_insert<short>
                    ((vector<short,std::allocator<short>> *)&local_b50,local_b40,&local_cd0);
          MVar5 = this[0x788];
        }
        else {
          *puStack_b48 = (undefined2)local_b2c;
          puStack_b48 = puStack_b48 + 1;
        }
        if (MVar5 == (MarvinRobotNode)0x0) {
          local_b28._0_2_ = 0xffff;
        }
        if (local_b40 == puStack_b48) {
          local_cd0._0_2_ = (undefined2)local_b28;
          std::vector<short,std::allocator<short>>::_M_realloc_insert<short>
                    ((vector<short,std::allocator<short>> *)&local_b50,local_b40,&local_cd0);
          MVar5 = this[0x788];
        }
        else {
          *puStack_b48 = (undefined2)local_b28;
          puStack_b48 = puStack_b48 + 1;
        }
        if (MVar5 == (MarvinRobotNode)0x0) {
          local_b24 = 0xffff;
        }
        local_cd0 = (JointState_ *)CONCAT62(local_cd0._2_6_,local_b24);
        if (local_b40 == puStack_b48) {
          std::vector<short,std::allocator<short>>::_M_realloc_insert<short>
                    ((vector<short,std::allocator<short>> *)&local_b50,local_b40,&local_cd0);
        }
        else {
          *puStack_b48 = local_b24;
          puStack_b48 = puStack_b48 + 1;
        }
        this_01 = *(Publisher<std_msgs::msg::Int16MultiArray_<std::allocator<void>>,std::allocator<void>>
                    **)(this + 0x5c0);
        if (this_01[0x70] ==
            (Publisher<std_msgs::msg::Int16MultiArray_<std::allocator<void>>,std::allocator<void>>)
            0x0) {
          rclcpp::
          Publisher<std_msgs::msg::Int16MultiArray_<std::allocator<void>>,std::allocator<void>>::
          do_inter_process_publish(this_01,(Int16MultiArray_ *)&local_b70);
        }
        else {
          pIVar16 = operator_new(0x38);
          std_msgs::msg::Int16MultiArray_<std::allocator<void>>::Int16MultiArray_(pIVar16);
          local_d00 = 0;
          local_cf8 = pIVar16;
          if (this_01[0x70] ==
              (Publisher<std_msgs::msg::Int16MultiArray_<std::allocator<void>>,std::allocator<void>>
              )0x0) {
            rclcpp::
            Publisher<std_msgs::msg::Int16MultiArray_<std::allocator<void>>,std::allocator<void>>::
            do_inter_process_publish(this_01,pIVar16);
          }
          else {
            uVar10 = rclcpp::PublisherBase::get_subscription_count();
            uVar21 = rclcpp::PublisherBase::get_intra_process_subscription_count();
            pIVar16 = local_cf8;
            local_cf8 = (Int16MultiArray_ *)0x0;
            if (uVar21 < uVar10) {
              local_cf0 = (JointState_ *)pIVar16;
              std::
              __shared_ptr<rclcpp::experimental::IntraProcessManager,(__gnu_cxx::_Lock_policy)2>::
              __shared_ptr(&local_cd0,this_01 + 0x78);
              pJVar13 = local_cf0;
              if (local_cd0 == (JointState_ *)0x0) {
                prVar17 = (runtime_error *)__cxa_allocate_exception(0x10);
                std::runtime_error::runtime_error
                          (prVar17,
                           "intra process publish called after destruction of intra process manager"
                          );
                    /* WARNING: Subroutine does not return */
                __cxa_throw(prVar17,&std::runtime_error::typeinfo,std::runtime_error::~runtime_error
                           );
              }
              if (local_cf0 == (JointState_ *)0x0) {
                prVar17 = (runtime_error *)__cxa_allocate_exception(0x10);
                std::runtime_error::runtime_error
                          (prVar17,"cannot publish msg which is a null pointer");
                    /* WARNING: Subroutine does not return */
                __cxa_throw(prVar17,&std::runtime_error::typeinfo,std::runtime_error::~runtime_error
                           );
              }
              local_cf0 = (JointState_ *)0x0;
              local_ce8 = pJVar13;
              rclcpp::experimental::IntraProcessManager::
              do_intra_process_publish_and_return_shared<std_msgs::msg::Int16MultiArray_<std::allocator<void>>,std_msgs::msg::Int16MultiArray_<std::allocator<void>>,std::allocator<void>,std::default_delete<std_msgs::msg::Int16MultiArray_<std::allocator<void>>>>
                        ((IntraProcessManager *)&local_ce0,local_cd0,*(undefined8 *)(this_01 + 0x88)
                         ,(unique_ptr<std_msgs::msg::Int16MultiArray_<std::allocator<void>>,std::default_delete<std_msgs::msg::Int16MultiArray_<std::allocator<void>>>>
                           *)&local_ce8,this_01 + 0x1e2);
              std::
              unique_ptr<std_msgs::msg::Int16MultiArray_<std::allocator<void>>,std::default_delete<std_msgs::msg::Int16MultiArray_<std::allocator<void>>>>
              ::~unique_ptr((unique_ptr<std_msgs::msg::Int16MultiArray_<std::allocator<void>>,std::default_delete<std_msgs::msg::Int16MultiArray_<std::allocator<void>>>>
                             *)&local_ce8);
              if (local_cc8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
                std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_cc8);
              }
              std::
              unique_ptr<std_msgs::msg::Int16MultiArray_<std::allocator<void>>,std::default_delete<std_msgs::msg::Int16MultiArray_<std::allocator<void>>>>
              ::~unique_ptr((unique_ptr<std_msgs::msg::Int16MultiArray_<std::allocator<void>>,std::default_delete<std_msgs::msg::Int16MultiArray_<std::allocator<void>>>>
                             *)&local_cf0);
              rclcpp::
              Publisher<std_msgs::msg::Int16MultiArray_<std::allocator<void>>,std::allocator<void>>
              ::do_inter_process_publish(this_01,(Int16MultiArray_ *)local_ce0);
              if (local_cd8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
                std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_cd8);
              }
            }
            else {
              local_ce8 = (JointState_ *)pIVar16;
              std::
              __shared_ptr<rclcpp::experimental::IntraProcessManager,(__gnu_cxx::_Lock_policy)2>::
              __shared_ptr(&local_cd0,this_01 + 0x78);
              pJVar13 = local_ce8;
              if (local_cd0 == (JointState_ *)0x0) {
                prVar17 = (runtime_error *)__cxa_allocate_exception(0x10);
                std::runtime_error::runtime_error
                          (prVar17,
                           "intra process publish called after destruction of intra process manager"
                          );
                    /* WARNING: Subroutine does not return */
                __cxa_throw(prVar17,&std::runtime_error::typeinfo,std::runtime_error::~runtime_error
                           );
              }
              if (local_ce8 == (JointState_ *)0x0) {
                prVar17 = (runtime_error *)__cxa_allocate_exception(0x10);
                std::runtime_error::runtime_error
                          (prVar17,"cannot publish msg which is a null pointer");
                    /* WARNING: Subroutine does not return */
                __cxa_throw(prVar17,&std::runtime_error::typeinfo,std::runtime_error::~runtime_error
                           );
              }
              local_ce8 = (JointState_ *)0x0;
              local_ce0 = pJVar13;
              rclcpp::experimental::IntraProcessManager::
              do_intra_process_publish<std_msgs::msg::Int16MultiArray_<std::allocator<void>>,std_msgs::msg::Int16MultiArray_<std::allocator<void>>,std::allocator<void>,std::default_delete<std_msgs::msg::Int16MultiArray_<std::allocator<void>>>>
                        (local_cd0,*(undefined8 *)(this_01 + 0x88),
                         (unique_ptr<std_msgs::msg::Int16MultiArray_<std::allocator<void>>,std::default_delete<std_msgs::msg::Int16MultiArray_<std::allocator<void>>>>
                          *)&local_ce0,this_01 + 0x1e2);
              std::
              unique_ptr<std_msgs::msg::Int16MultiArray_<std::allocator<void>>,std::default_delete<std_msgs::msg::Int16MultiArray_<std::allocator<void>>>>
              ::~unique_ptr((unique_ptr<std_msgs::msg::Int16MultiArray_<std::allocator<void>>,std::default_delete<std_msgs::msg::Int16MultiArray_<std::allocator<void>>>>
                             *)&local_ce0);
              if (local_cc8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
                std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_cc8);
              }
              std::
              unique_ptr<std_msgs::msg::Int16MultiArray_<std::allocator<void>>,std::default_delete<std_msgs::msg::Int16MultiArray_<std::allocator<void>>>>
              ::~unique_ptr((unique_ptr<std_msgs::msg::Int16MultiArray_<std::allocator<void>>,std::default_delete<std_msgs::msg::Int16MultiArray_<std::allocator<void>>>>
                             *)&local_ce8);
            }
          }
          std::
          unique_ptr<std_msgs::msg::Int16MultiArray_<std::allocator<void>>,std::default_delete<std_msgs::msg::Int16MultiArray_<std::allocator<void>>>>
          ::~unique_ptr((unique_ptr<std_msgs::msg::Int16MultiArray_<std::allocator<void>>,std::default_delete<std_msgs::msg::Int16MultiArray_<std::allocator<void>>>>
                         *)&local_cf8);
          std::
          unique_ptr<std_msgs::msg::Int16MultiArray_<std::allocator<void>>,std::default_delete<std_msgs::msg::Int16MultiArray_<std::allocator<void>>>>
          ::~unique_ptr((unique_ptr<std_msgs::msg::Int16MultiArray_<std::allocator<void>>,std::default_delete<std_msgs::msg::Int16MultiArray_<std::allocator<void>>>>
                         *)&local_d00);
        }
        *(undefined4 *)(this + 0x790) = 0;
        p_Var28 = local_b70;
        p_Var29 = p_Stack_b68;
        p_Var3 = p_Stack_b68;
        if (local_b50 != (void *)0x0) {
          operator_delete(local_b50,(long)local_b40 - (long)local_b50);
          p_Var28 = local_b70;
          p_Var29 = p_Stack_b68;
          p_Var3 = p_Stack_b68;
        }
        for (; p_Var4 = p_Stack_b68, p_Var28 != p_Stack_b68; p_Var28 = p_Var28 + 0x28) {
          while (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)p_Var28 == p_Var28 + 0x10) {
            p_Var28 = p_Var28 + 0x28;
            p_Var29 = local_b70;
            if (p_Stack_b68 == p_Var28) goto LAB_0019eb5c;
          }
          p_Stack_b68 = p_Var3;
          operator_delete(*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)p_Var28,
                          *(long *)(p_Var28 + 0x10) + 1);
          p_Var29 = local_b70;
          p_Var3 = p_Stack_b68;
          p_Stack_b68 = p_Var4;
        }
LAB_0019eb5c:
        p_Stack_b68 = p_Var3;
        if (p_Var29 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
          operator_delete(p_Var29,local_b60 - (long)p_Var29);
        }
        iVar9 = *(int *)(this + 0x790);
      }
      *(int *)(this + 0x790) = iVar9 + 1;
      rclcpp::Time::~Time(aTStack_b88);
      if (local_a58 != &local_a48) {
        operator_delete(local_a58,CONCAT71(uStack_a47,local_a48) + 1);
      }
      sensor_msgs::msg::JointState_<std::allocator<void>>::~JointState_
                ((JointState_<std::allocator<void>> *)&local_af0);
      if (local_ba0 != (float *)0x0) {
        operator_delete(local_ba0,local_b90 - (long)local_ba0);
      }
      if (local_bc0 != (void *)0x0) {
        operator_delete(local_bc0,local_bb0 - (long)local_bc0);
      }
      if (local_be0 != (void *)0x0) {
        operator_delete(local_be0,local_bd0 - (long)local_be0);
      }
      if (local_c00 != (void *)0x0) {
        operator_delete(local_c00,local_bf0 - (long)local_c00);
      }
      if (local_c20 != (void *)0x0) {
        operator_delete(local_c20,local_c10 - (long)local_c20);
      }
      if (local_c40 != (void *)0x0) {
        operator_delete(local_c40,local_c30 - (long)local_c40);
      }
      if (local_c60 != (void *)0x0) {
        operator_delete(local_c60,local_c50 - (long)local_c60);
      }
      if (local_c80 != (float *)0x0) {
        operator_delete(local_c80,local_c70 - (long)local_c80);
      }
      if (local_ca0 != (float *)0x0) {
        operator_delete(local_ca0,local_c90 - (long)local_ca0);
      }
      if (local_cc0 != (float *)0x0) {
        operator_delete(local_cc0,local_cb0 - (long)local_cc0);
      }
      goto LAB_0019e244;
    }
  }
  rclcpp::Node::get_clock();
  if (local_cc8 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(local_cc8);
  }
  if ((g_rcutils_logging_initialized == '\0') && (iVar9 = rcutils_logging_initialize(), iVar9 != 0))
  {
    fwrite("[rcutils|/home/nvidia/gento_apex_package/src/Apex_Deploy/robot_node/marvin_ros2_control/src/marvin_robot_node.cpp:398] error initializing logging: "
           ,1,0x93,_stderr);
    rcutils_get_error_string(aiStack_808);
    rcutils_get_error_string(aiStack_408);
    sVar22 = strlen((char *)aiStack_408);
    fwrite(aiStack_808,1,sVar22,_stderr);
    fwrite("\n",1,1,_stderr);
    rcutils_reset_error();
  }
  rclcpp::Node::get_logger();
  uVar11 = 0;
  if (local_b70 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    uVar11 = *(undefined8 *)local_b70;
  }
  cVar6 = rcutils_logging_logger_is_enabled_for(uVar11,0x1e);
  if (p_Stack_b68 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b68);
  }
  if (cVar6 != '\0') {
    rclcpp::Clock::now();
    lVar25 = rclcpp::Time::nanoseconds();
    rclcpp::Time::~Time(&local_b70);
    if (ReadRobotState()::__rcutils_logging_last_logged +
        ReadRobotState()::__rcutils_logging_duration <= lVar25) {
      ReadRobotState()::__rcutils_logging_last_logged = lVar25;
      rclcpp::Node::get_logger();
      uVar11 = 0;
      if (local_b70 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
        uVar11 = *(undefined8 *)local_b70;
      }
      rcutils_log(&ReadRobotState()::__rcutils_logging_location,0x1e,uVar11,
                  "Robot feedback is unavailable. Skipping state publish.");
      if (p_Stack_b68 != (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
        std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release(p_Stack_b68);
      }
    }
  }
  if (local_ba0 != (float *)0x0) {
    operator_delete(local_ba0,local_b90 - (long)local_ba0);
  }
  if (local_bc0 != (void *)0x0) {
    operator_delete(local_bc0,local_bb0 - (long)local_bc0);
  }
  if (local_be0 != (void *)0x0) {
    operator_delete(local_be0,local_bd0 - (long)local_be0);
  }
  if (local_c00 != (void *)0x0) {
    operator_delete(local_c00,local_bf0 - (long)local_c00);
  }
  if (local_c20 != (void *)0x0) {
    operator_delete(local_c20,local_c10 - (long)local_c20);
  }
  if (local_c40 != (void *)0x0) {
    operator_delete(local_c40,local_c30 - (long)local_c40);
  }
  if (local_c60 != (void *)0x0) {
    operator_delete(local_c60,local_c50 - (long)local_c60);
  }
  if (local_c80 != (float *)0x0) {
    operator_delete(local_c80,local_c70 - (long)local_c80);
  }
  if (local_ca0 != (float *)0x0) {
    operator_delete(local_ca0,local_c90 - (long)local_ca0);
  }
  if (local_cc0 != (float *)0x0) {
    operator_delete(local_cc0,local_cb0 - (long)local_cc0);
  }
LAB_0019e244:
  if (local_8 - ___stack_chk_guard != 0) {
                    /* WARNING: Subroutine does not return */
    __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
  }
  return;
}

