// QPControllerNode::declare_parameters

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* QPControllerNode::declare_parameters() */

void __thiscall QPControllerNode::declare_parameters(QPControllerNode *this)

{
  undefined8 *puVar1;
  allocator *paVar2;
  ParameterDescriptor_ *pPVar3;
  char *pcVar4;
  ParameterDescriptor_<std::allocator<void>> *pPVar5;
  ParameterDescriptor_ *pPVar6;
  bool bVar7;
  undefined8 *puVar8;
  undefined8 *puVar9;
  undefined8 *local_120;
  undefined8 *puStack_118;
  undefined8 *local_110;
  undefined8 *local_100;
  undefined8 *puStack_f8;
  long local_f0;
  long *local_e8 [2];
  long local_d8 [2];
  long *local_c8 [2];
  long local_b8 [2];
  ParameterDescriptor_<std::allocator<void>> aPStack_a8 [160];
  long local_8;
  
  local_8 = ___stack_chk_guard;
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"enable_viewer",(allocator *)&__stack_chk_guard);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  paVar2 = (allocator *)0x0;
  bVar7 = SUB81(aPStack_a8,0);
  rclcpp::Node::declare_parameter<bool>
            ((string *)this,(bool *)local_c8,(ParameterDescriptor_ *)0x0,bVar7);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>((string *)local_c8,"debug",paVar2);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  paVar2 = (allocator *)0x0;
  rclcpp::Node::declare_parameter<bool>
            ((string *)this,(bool *)local_c8,(ParameterDescriptor_ *)0x0,bVar7);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>((string *)local_c8,"collision_pairs",paVar2);
  local_120 = (undefined8 *)0x0;
  puStack_118 = (undefined8 *)0x0;
  local_110 = (undefined8 *)0x0;
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pPVar6 = (ParameterDescriptor_ *)&local_120;
  pPVar3 = pPVar6;
  rclcpp::Node::
  declare_parameter<std::vector<std::__cxx11::string,std::allocator<std::__cxx11::string>>>
            ((string *)this,(vector *)local_c8,pPVar6,bVar7);
  puVar9 = puStack_f8;
  for (puVar8 = local_100; puVar8 != puStack_f8; puVar8 = puVar8 + 4) {
    while ((undefined8 *)*puVar8 == puVar8 + 2) {
      puVar8 = puVar8 + 4;
      puVar9 = local_100;
      if (puStack_f8 == puVar8) goto LAB_001a6cbc;
    }
    operator_delete((undefined8 *)*puVar8,puVar8[2] + 1);
    puVar9 = local_100;
  }
LAB_001a6cbc:
  if (puVar9 != (undefined8 *)0x0) {
    operator_delete(puVar9,local_f0 - (long)puVar9);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  puVar1 = puStack_118;
  puVar9 = puStack_118;
  for (puVar8 = local_120; puVar8 != puVar1; puVar8 = puVar8 + 4) {
    while ((undefined8 *)*puVar8 == puVar8 + 2) {
      puVar8 = puVar8 + 4;
      puVar9 = local_120;
      if (puVar1 == puVar8) goto LAB_001a6d14;
    }
    operator_delete((undefined8 *)*puVar8,puVar8[2] + 1);
    puVar9 = local_120;
  }
LAB_001a6d14:
  if (puVar9 != (undefined8 *)0x0) {
    operator_delete(puVar9,(long)local_110 - (long)puVar9);
  }
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_e8,"collision_pairs_file",(allocator *)pPVar3);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  paVar2 = (allocator *)&LAB_002cc428;
  rclcpp::Node::declare_parameter<char[1]>
            ((Node *)this,(string *)local_e8,"",(ParameterDescriptor_ *)aPStack_a8,false);
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_e8[0] != local_d8) {
    operator_delete(local_e8[0],local_d8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_e8,"velocity_limits_file",paVar2);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  paVar2 = (allocator *)&LAB_002cc428;
  rclcpp::Node::declare_parameter<char[1]>
            ((Node *)this,(string *)local_e8,"",(ParameterDescriptor_ *)aPStack_a8,false);
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_e8[0] != local_d8) {
    operator_delete(local_e8[0],local_d8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>((string *)local_e8,"mink_scene_file",paVar2);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pcVar4 = "scene_teleop_ultra.xml";
  rclcpp::Node::declare_parameter<char[23]>
            ((Node *)this,(string *)local_e8,"scene_teleop_ultra.xml",
             (ParameterDescriptor_ *)aPStack_a8,false);
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_e8[0] != local_d8) {
    operator_delete(local_e8[0],local_d8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_e8,"ik_tasks_file",(allocator *)pcVar4);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pcVar4 = "ik_tasks.yaml";
  rclcpp::Node::declare_parameter<char[14]>
            ((Node *)this,(string *)local_e8,"ik_tasks.yaml",(ParameterDescriptor_ *)aPStack_a8,
             false);
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_e8[0] != local_d8) {
    operator_delete(local_e8[0],local_d8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_e8,"left_hand_target",(allocator *)pcVar4);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pcVar4 = "left_tool_target";
  rclcpp::Node::declare_parameter<char[17]>
            ((Node *)this,(string *)local_e8,"left_tool_target",(ParameterDescriptor_ *)aPStack_a8,
             false);
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_e8[0] != local_d8) {
    operator_delete(local_e8[0],local_d8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_e8,"right_hand_target",(allocator *)pcVar4);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pcVar4 = "right_tool_target";
  rclcpp::Node::declare_parameter<char[18]>
            ((Node *)this,(string *)local_e8,"right_tool_target",(ParameterDescriptor_ *)aPStack_a8,
             false);
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_e8[0] != local_d8) {
    operator_delete(local_e8[0],local_d8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_e8,"torso_target",(allocator *)pcVar4);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pcVar4 = "torso_target";
  rclcpp::Node::declare_parameter<char[13]>
            ((Node *)this,(string *)local_e8,"torso_target",(ParameterDescriptor_ *)aPStack_a8,false
            );
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_e8[0] != local_d8) {
    operator_delete(local_e8[0],local_d8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_e8,"pelvis_target",(allocator *)pcVar4);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pcVar4 = "pelvis_target";
  rclcpp::Node::declare_parameter<char[14]>
            ((Node *)this,(string *)local_e8,"pelvis_target",(ParameterDescriptor_ *)aPStack_a8,
             false);
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_e8[0] != local_d8) {
    operator_delete(local_e8[0],local_d8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_e8,"head_target",(allocator *)pcVar4);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pcVar4 = "head_target";
  rclcpp::Node::declare_parameter<char[12]>
            ((Node *)this,(string *)local_e8,"head_target",(ParameterDescriptor_ *)aPStack_a8,false)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_e8[0] != local_d8) {
    operator_delete(local_e8[0],local_d8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_e8,"com_target",(allocator *)pcVar4);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pcVar4 = "com_marker";
  rclcpp::Node::declare_parameter<char[11]>
            ((Node *)this,(string *)local_e8,"com_marker",(ParameterDescriptor_ *)aPStack_a8,false);
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_e8[0] != local_d8) {
    operator_delete(local_e8[0],local_d8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_e8,"ik_request_topic",(allocator *)pcVar4);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pcVar4 = "control/ik_request";
  rclcpp::Node::declare_parameter<char[19]>
            ((Node *)this,(string *)local_e8,"control/ik_request",(ParameterDescriptor_ *)aPStack_a8
             ,false);
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_e8[0] != local_d8) {
    operator_delete(local_e8[0],local_d8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_e8,"ik_result_topic",(allocator *)pcVar4);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pcVar4 = "control/ik_result";
  rclcpp::Node::declare_parameter<char[18]>
            ((Node *)this,(string *)local_e8,"control/ik_result",(ParameterDescriptor_ *)aPStack_a8,
             false);
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_e8[0] != local_d8) {
    operator_delete(local_e8[0],local_d8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"publish_ik_result",(allocator *)pcVar4);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  paVar2 = (allocator *)0x1;
  rclcpp::Node::declare_parameter<bool>
            ((string *)this,(bool *)local_c8,(ParameterDescriptor_ *)0x1,bVar7);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>((string *)local_c8,"publish_joint_cmd",paVar2);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  paVar2 = (allocator *)0x1;
  rclcpp::Node::declare_parameter<bool>
            ((string *)this,(bool *)local_c8,(ParameterDescriptor_ *)0x1,bVar7);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"control_frequency_hz",paVar2);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pPVar5 = aPStack_a8;
  rclcpp::Node::declare_parameter<double>
            ((string *)this,(double *)local_c8,(ParameterDescriptor_ *)aPStack_a8,false);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_e8,"joint_cmd_output_prefix",(allocator *)pPVar5);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pcVar4 = "control/qp_controller";
  rclcpp::Node::declare_parameter<char[22]>
            ((Node *)this,(string *)local_e8,"control/qp_controller",
             (ParameterDescriptor_ *)aPStack_a8,false);
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_e8[0] != local_d8) {
    operator_delete(local_e8[0],local_d8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_e8,"ik_request_mux_active_source_topic",(allocator *)pcVar4);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pcVar4 = "info/ik_request_mux/active_source";
  rclcpp::Node::declare_parameter<char[34]>
            ((Node *)this,(string *)local_e8,"info/ik_request_mux/active_source",
             (ParameterDescriptor_ *)aPStack_a8,false);
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_e8[0] != local_d8) {
    operator_delete(local_e8[0],local_d8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_e8,"vr_connected_topic",(allocator *)pcVar4);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pcVar4 = "info/vr_connected";
  rclcpp::Node::declare_parameter<char[18]>
            ((Node *)this,(string *)local_e8,"info/vr_connected",(ParameterDescriptor_ *)aPStack_a8,
             false);
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_e8[0] != local_d8) {
    operator_delete(local_e8[0],local_d8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"require_vr_connected_for_teleop",(allocator *)pcVar4);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  paVar2 = (allocator *)0x0;
  rclcpp::Node::declare_parameter<bool>
            ((string *)this,(bool *)local_c8,(ParameterDescriptor_ *)0x0,bVar7);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>((string *)local_e8,"teleop_mode_topic",paVar2);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pcVar4 = "info/teleop_motion_mode";
  rclcpp::Node::declare_parameter<char[24]>
            ((Node *)this,(string *)local_e8,"info/teleop_motion_mode",
             (ParameterDescriptor_ *)aPStack_a8,false);
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_e8[0] != local_d8) {
    operator_delete(local_e8[0],local_d8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_e8,"body_pose_mode_topic",(allocator *)pcVar4);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pcVar4 = "info/body_pose_mode";
  rclcpp::Node::declare_parameter<char[20]>
            ((Node *)this,(string *)local_e8,"info/body_pose_mode",
             (ParameterDescriptor_ *)aPStack_a8,false);
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_e8[0] != local_d8) {
    operator_delete(local_e8[0],local_d8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"teleop_full_body_mode_value",(allocator *)pcVar4);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  paVar2 = (allocator *)0x0;
  rclcpp::Node::declare_parameter<int>
            ((string *)this,(int *)local_c8,(ParameterDescriptor_ *)0x0,bVar7);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"teleop_arms_only_mode_value",paVar2);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  paVar2 = (allocator *)0x1;
  rclcpp::Node::declare_parameter<int>
            ((string *)this,(int *)local_c8,(ParameterDescriptor_ *)0x1,bVar7);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"teleop_arms_head_mode_value",paVar2);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  paVar2 = (allocator *)0x2;
  rclcpp::Node::declare_parameter<int>
            ((string *)this,(int *)local_c8,(ParameterDescriptor_ *)0x2,bVar7);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"teleop_arms_body_mode_value",paVar2);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  paVar2 = (allocator *)0x3;
  rclcpp::Node::declare_parameter<int>
            ((string *)this,(int *)local_c8,(ParameterDescriptor_ *)0x3,bVar7);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"teleop_ik_source_index",paVar2);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  paVar2 = (allocator *)0x0;
  rclcpp::Node::declare_parameter<int>
            ((string *)this,(int *)local_c8,(ParameterDescriptor_ *)0x0,bVar7);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>((string *)local_c8,"body_height_only",paVar2);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  paVar2 = (allocator *)0x0;
  rclcpp::Node::declare_parameter<bool>
            ((string *)this,(bool *)local_c8,(ParameterDescriptor_ *)0x0,bVar7);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"use_incremental_hand_targets",paVar2);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  paVar2 = (allocator *)0x0;
  rclcpp::Node::declare_parameter<bool>
            ((string *)this,(bool *)local_c8,(ParameterDescriptor_ *)0x0,bVar7);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"teleop_full_body_transition_duration",paVar2);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pPVar5 = aPStack_a8;
  rclcpp::Node::declare_parameter<double>
            ((string *)this,(double *)local_c8,(ParameterDescriptor_ *)aPStack_a8,false);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"ik_request_timeout",(allocator *)pPVar5);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pPVar5 = aPStack_a8;
  rclcpp::Node::declare_parameter<double>
            ((string *)this,(double *)local_c8,(ParameterDescriptor_ *)aPStack_a8,false);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"teleop_hold_disarm_delay",(allocator *)pPVar5);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pPVar5 = aPStack_a8;
  rclcpp::Node::declare_parameter<double>
            ((string *)this,(double *)local_c8,(ParameterDescriptor_ *)aPStack_a8,false);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"joint_cmd_output_ramp_duration",(allocator *)pPVar5);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pPVar5 = aPStack_a8;
  rclcpp::Node::declare_parameter<double>
            ((string *)this,(double *)local_c8,(ParameterDescriptor_ *)aPStack_a8,false);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"go_home_joint_speed",(allocator *)pPVar5);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pPVar5 = aPStack_a8;
  rclcpp::Node::declare_parameter<double>
            ((string *)this,(double *)local_c8,(ParameterDescriptor_ *)aPStack_a8,false);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"go_home_min_duration",(allocator *)pPVar5);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pPVar5 = aPStack_a8;
  rclcpp::Node::declare_parameter<double>
            ((string *)this,(double *)local_c8,(ParameterDescriptor_ *)aPStack_a8,false);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"require_go_home_on_startup",(allocator *)pPVar5);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  paVar2 = (allocator *)0x1;
  rclcpp::Node::declare_parameter<bool>
            ((string *)this,(bool *)local_c8,(ParameterDescriptor_ *)0x1,bVar7);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>((string *)local_c8,"joint_smoother_w",paVar2);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pPVar5 = aPStack_a8;
  rclcpp::Node::declare_parameter<double>
            ((string *)this,(double *)local_c8,(ParameterDescriptor_ *)aPStack_a8,false);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"joint_smoother_z",(allocator *)pPVar5);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pPVar5 = aPStack_a8;
  rclcpp::Node::declare_parameter<double>
            ((string *)this,(double *)local_c8,(ParameterDescriptor_ *)aPStack_a8,false);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_e8,"robot_joint_feedback_topic",(allocator *)pPVar5);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pcVar4 = "info/joint_feedback";
  rclcpp::Node::declare_parameter<char[20]>
            ((Node *)this,(string *)local_e8,"info/joint_feedback",
             (ParameterDescriptor_ *)aPStack_a8,false);
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_e8[0] != local_d8) {
    operator_delete(local_e8[0],local_d8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"sync_from_robot_feedback_on_startup",(allocator *)pcVar4);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  paVar2 = (allocator *)0x1;
  rclcpp::Node::declare_parameter<bool>
            ((string *)this,(bool *)local_c8,(ParameterDescriptor_ *)0x1,bVar7);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"require_robot_movable_for_ik_request",paVar2);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  paVar2 = (allocator *)0x1;
  rclcpp::Node::declare_parameter<bool>
            ((string *)this,(bool *)local_c8,(ParameterDescriptor_ *)0x1,bVar7);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_e8,"joint_cmd_mux_active_source_topic",paVar2);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pcVar4 = "info/joint_cmd_mux/active_source";
  rclcpp::Node::declare_parameter<char[33]>
            ((Node *)this,(string *)local_e8,"info/joint_cmd_mux/active_source",
             (ParameterDescriptor_ *)aPStack_a8,false);
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_e8[0] != local_d8) {
    operator_delete(local_e8[0],local_d8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_e8,"joint_cmd_mux_latest_joint_cmd_topic",(allocator *)pcVar4);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pcVar4 = "info/joint_cmd_mux/latest_joint_cmd";
  rclcpp::Node::declare_parameter<char[36]>
            ((Node *)this,(string *)local_e8,"info/joint_cmd_mux/latest_joint_cmd",
             (ParameterDescriptor_ *)aPStack_a8,false);
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_e8[0] != local_d8) {
    operator_delete(local_e8[0],local_d8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_e8,"joint_cmd_mux_switch_seed_joint_cmd_topic",(allocator *)pcVar4);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pcVar4 = "info/joint_cmd_mux/switch_seed_joint_cmd";
  rclcpp::Node::declare_parameter<char[41]>
            ((Node *)this,(string *)local_e8,"info/joint_cmd_mux/switch_seed_joint_cmd",
             (ParameterDescriptor_ *)aPStack_a8,false);
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_e8[0] != local_d8) {
    operator_delete(local_e8[0],local_d8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"joint_cmd_mux_qp_source_index",(allocator *)pcVar4);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  paVar2 = (allocator *)0x0;
  rclcpp::Node::declare_parameter<int>
            ((string *)this,(int *)local_c8,(ParameterDescriptor_ *)0x0,bVar7);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"sync_from_latest_joint_cmd_on_startup",paVar2);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  paVar2 = (allocator *)0x1;
  rclcpp::Node::declare_parameter<bool>
            ((string *)this,(bool *)local_c8,(ParameterDescriptor_ *)0x1,bVar7);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"sync_on_qp_mux_switch",paVar2);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  paVar2 = (allocator *)0x1;
  rclcpp::Node::declare_parameter<bool>
            ((string *)this,(bool *)local_c8,(ParameterDescriptor_ *)0x1,bVar7);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>((string *)local_c8,"body_joint_num",paVar2);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  paVar2 = (allocator *)0x6;
  rclcpp::Node::declare_parameter<int>
            ((string *)this,(int *)local_c8,(ParameterDescriptor_ *)0x6,bVar7);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>((string *)local_c8,"robot_body_active",paVar2);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  paVar2 = (allocator *)0x1;
  rclcpp::Node::declare_parameter<bool>
            ((string *)this,(bool *)local_c8,(ParameterDescriptor_ *)0x1,bVar7);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>((string *)local_c8,"robot_lift_active",paVar2);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  paVar2 = (allocator *)0x0;
  rclcpp::Node::declare_parameter<bool>
            ((string *)this,(bool *)local_c8,(ParameterDescriptor_ *)0x0,bVar7);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"robot_body_movable_modes",paVar2);
  local_120 = (undefined8 *)0x0;
  puStack_118 = (undefined8 *)0x0;
  local_110 = (undefined8 *)0x0;
  local_120 = operator_new(0x10);
  puStack_118 = local_120 + 2;
  *local_120 = 1;
  local_120[1] = 2;
  local_110 = puStack_118;
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pPVar3 = pPVar6;
  rclcpp::Node::declare_parameter<std::vector<long,std::allocator<long>>>
            ((Node *)this,(string *)local_c8,(vector *)pPVar6,(ParameterDescriptor_ *)aPStack_a8,
             false);
  if (local_100 != (undefined8 *)0x0) {
    operator_delete(local_100,local_f0 - (long)local_100);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_120 != (undefined8 *)0x0) {
    operator_delete(local_120,(long)local_110 - (long)local_120);
  }
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"robot_lift_movable_modes",(allocator *)pPVar3);
  local_120 = (undefined8 *)0x0;
  puStack_118 = (undefined8 *)0x0;
  local_110 = (undefined8 *)0x0;
  local_120 = operator_new(8);
  puStack_118 = local_120 + 1;
  *local_120 = 1;
  local_110 = puStack_118;
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  rclcpp::Node::declare_parameter<std::vector<long,std::allocator<long>>>
            ((Node *)this,(string *)local_c8,(vector *)pPVar6,(ParameterDescriptor_ *)aPStack_a8,
             false);
  if (local_100 != (undefined8 *)0x0) {
    operator_delete(local_100,local_f0 - (long)local_100);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_120 != (undefined8 *)0x0) {
    operator_delete(local_120,(long)local_110 - (long)local_120);
  }
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"require_joint_cmd_mux",(allocator *)pPVar6);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  paVar2 = (allocator *)0x0;
  rclcpp::Node::declare_parameter<bool>
            ((string *)this,(bool *)local_c8,(ParameterDescriptor_ *)0x0,bVar7);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"robot_feedback_timeout",paVar2);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pPVar5 = aPStack_a8;
  rclcpp::Node::declare_parameter<double>
            ((string *)this,(double *)local_c8,(ParameterDescriptor_ *)aPStack_a8,false);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"ik_head_joint_count",(allocator *)pPVar5);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  paVar2 = (allocator *)0x2;
  rclcpp::Node::declare_parameter<int>
            ((string *)this,(int *)local_c8,(ParameterDescriptor_ *)0x2,bVar7);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"support_frame_enabled",paVar2);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  paVar2 = (allocator *)0x1;
  rclcpp::Node::declare_parameter<bool>
            ((string *)this,(bool *)local_c8,(ParameterDescriptor_ *)0x1,bVar7);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"support_frame_filter_alpha",paVar2);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pPVar5 = aPStack_a8;
  rclcpp::Node::declare_parameter<double>
            ((string *)this,(double *)local_c8,(ParameterDescriptor_ *)aPStack_a8,false);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"support_frame_use_z",(allocator *)pPVar5);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  paVar2 = (allocator *)0x1;
  rclcpp::Node::declare_parameter<bool>
            ((string *)this,(bool *)local_c8,(ParameterDescriptor_ *)0x1,bVar7);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"support_frame_use_yaw",paVar2);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  paVar2 = (allocator *)0x1;
  rclcpp::Node::declare_parameter<bool>
            ((string *)this,(bool *)local_c8,(ParameterDescriptor_ *)0x1,bVar7);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_e8,"base_teleop_mode_topic",paVar2);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pcVar4 = "/info/base_teleop/active_mode";
  rclcpp::Node::declare_parameter<char[30]>
            ((Node *)this,(string *)local_e8,"/info/base_teleop/active_mode",
             (ParameterDescriptor_ *)aPStack_a8,false);
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_e8[0] != local_d8) {
    operator_delete(local_e8[0],local_d8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_e8,"base_teleop_reanchor_topic",(allocator *)pcVar4);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pcVar4 = "/info/base_teleop/reanchor_seq";
  rclcpp::Node::declare_parameter<char[31]>
            ((Node *)this,(string *)local_e8,"/info/base_teleop/reanchor_seq",
             (ParameterDescriptor_ *)aPStack_a8,false);
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_e8[0] != local_d8) {
    operator_delete(local_e8[0],local_d8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"base_closure_enabled",(allocator *)pcVar4);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  paVar2 = (allocator *)0x0;
  rclcpp::Node::declare_parameter<bool>
            ((string *)this,(bool *)local_c8,(ParameterDescriptor_ *)0x0,bVar7);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_e8,"base_local_odom_topic",paVar2);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pcVar4 = "/info/base_local_odom";
  rclcpp::Node::declare_parameter<char[22]>
            ((Node *)this,(string *)local_e8,"/info/base_local_odom",
             (ParameterDescriptor_ *)aPStack_a8,false);
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_e8[0] != local_d8) {
    operator_delete(local_e8[0],local_d8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_e8,"base_closure_error_topic",(allocator *)pcVar4);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pcVar4 = "info/base_closure_error";
  rclcpp::Node::declare_parameter<char[24]>
            ((Node *)this,(string *)local_e8,"info/base_closure_error",
             (ParameterDescriptor_ *)aPStack_a8,false);
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_e8[0] != local_d8) {
    operator_delete(local_e8[0],local_d8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"base_odom_filter_alpha",(allocator *)pcVar4);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pPVar5 = aPStack_a8;
  rclcpp::Node::declare_parameter<double>
            ((string *)this,(double *)local_c8,(ParameterDescriptor_ *)aPStack_a8,false);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"base_odom_timeout",(allocator *)pPVar5);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pPVar5 = aPStack_a8;
  rclcpp::Node::declare_parameter<double>
            ((string *)this,(double *)local_c8,(ParameterDescriptor_ *)aPStack_a8,false);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"base_odom_extrapolation_limit",(allocator *)pPVar5);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pPVar5 = aPStack_a8;
  rclcpp::Node::declare_parameter<double>
            ((string *)this,(double *)local_c8,(ParameterDescriptor_ *)aPStack_a8,false);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"base_closure_fade_time",(allocator *)pPVar5);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pPVar5 = aPStack_a8;
  rclcpp::Node::declare_parameter<double>
            ((string *)this,(double *)local_c8,(ParameterDescriptor_ *)aPStack_a8,false);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"base_closure_max_radius",(allocator *)pPVar5);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pPVar5 = aPStack_a8;
  rclcpp::Node::declare_parameter<double>
            ((string *)this,(double *)local_c8,(ParameterDescriptor_ *)aPStack_a8,false);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"base_closure_max_yaw",(allocator *)pPVar5);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pPVar5 = aPStack_a8;
  rclcpp::Node::declare_parameter<double>
            ((string *)this,(double *)local_c8,(ParameterDescriptor_ *)aPStack_a8,false);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"base_odom_jump_translation",(allocator *)pPVar5);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pPVar5 = aPStack_a8;
  rclcpp::Node::declare_parameter<double>
            ((string *)this,(double *)local_c8,(ParameterDescriptor_ *)aPStack_a8,false);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"base_odom_jump_yaw",(allocator *)pPVar5);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pPVar5 = aPStack_a8;
  rclcpp::Node::declare_parameter<double>
            ((string *)this,(double *)local_c8,(ParameterDescriptor_ *)aPStack_a8,false);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"base_closure_body_energy_scale",(allocator *)pPVar5);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pPVar5 = aPStack_a8;
  rclcpp::Node::declare_parameter<double>
            ((string *)this,(double *)local_c8,(ParameterDescriptor_ *)aPStack_a8,false);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_e8,"support_frame_source",(allocator *)pPVar5);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pcVar4 = "foot_midpoint";
  rclcpp::Node::declare_parameter<char[14]>
            ((Node *)this,(string *)local_e8,"foot_midpoint",(ParameterDescriptor_ *)aPStack_a8,
             false);
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_e8[0] != local_d8) {
    operator_delete(local_e8[0],local_d8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_e8,"ik_request_default_frame",(allocator *)pcVar4);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  paVar2 = (allocator *)&LAB_002b0710;
  rclcpp::Node::declare_parameter<char[10]>
            ((Node *)this,(string *)local_e8,"base_link",(ParameterDescriptor_ *)aPStack_a8,false);
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_e8[0] != local_d8) {
    operator_delete(local_e8[0],local_d8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_e8,"support_frame_marker_topic",paVar2);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pcVar4 = "info/collision_marker";
  rclcpp::Node::declare_parameter<char[22]>
            ((Node *)this,(string *)local_e8,"info/collision_marker",
             (ParameterDescriptor_ *)aPStack_a8,false);
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_e8[0] != local_d8) {
    operator_delete(local_e8[0],local_d8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_e8,"visual_output_frame",(allocator *)pcVar4);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  paVar2 = (allocator *)&LAB_002b0710;
  rclcpp::Node::declare_parameter<char[10]>
            ((Node *)this,(string *)local_e8,"base_link",(ParameterDescriptor_ *)aPStack_a8,false);
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_e8[0] != local_d8) {
    operator_delete(local_e8[0],local_d8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>((string *)local_e8,"base_pose_frame",paVar2);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  paVar2 = (allocator *)&DAT_002b0780;
  rclcpp::Node::declare_parameter<char[19]>
            ((Node *)this,(string *)local_e8,"tracking_base_link",(ParameterDescriptor_ *)aPStack_a8
             ,false);
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_e8[0] != local_d8) {
    operator_delete(local_e8[0],local_d8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>((string *)local_e8,"base_pose_topic",paVar2);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pcVar4 = "info/base_pose";
  rclcpp::Node::declare_parameter<char[15]>
            ((Node *)this,(string *)local_e8,"info/base_pose",(ParameterDescriptor_ *)aPStack_a8,
             false);
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_e8[0] != local_d8) {
    operator_delete(local_e8[0],local_d8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_e8,"upper_body_ik_result_topic",(allocator *)pcVar4);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pcVar4 = "info/upper_body_ik_result";
  rclcpp::Node::declare_parameter<char[26]>
            ((Node *)this,(string *)local_e8,"info/upper_body_ik_result",
             (ParameterDescriptor_ *)aPStack_a8,false);
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_e8[0] != local_d8) {
    operator_delete(local_e8[0],local_d8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_e8,"upper_body_ik_markers_topic",(allocator *)pcVar4);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pcVar4 = "info/upper_body_ik_result_markers";
  rclcpp::Node::declare_parameter<char[34]>
            ((Node *)this,(string *)local_e8,"info/upper_body_ik_result_markers",
             (ParameterDescriptor_ *)aPStack_a8,false);
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_e8[0] != local_d8) {
    operator_delete(local_e8[0],local_d8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"visual_debug_rate_hz",(allocator *)pcVar4);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pPVar5 = aPStack_a8;
  rclcpp::Node::declare_parameter<double>
            ((string *)this,(double *)local_c8,(ParameterDescriptor_ *)aPStack_a8,false);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"publish_zmp_debug",(allocator *)pPVar5);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  paVar2 = (allocator *)0x1;
  rclcpp::Node::declare_parameter<bool>
            ((string *)this,(bool *)local_c8,(ParameterDescriptor_ *)0x1,bVar7);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>((string *)local_c8,"posture_cost",paVar2);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pPVar5 = aPStack_a8;
  rclcpp::Node::declare_parameter<double>
            ((string *)this,(double *)local_c8,(ParameterDescriptor_ *)aPStack_a8,false);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"damping_cost",(allocator *)pPVar5);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pPVar5 = aPStack_a8;
  rclcpp::Node::declare_parameter<double>
            ((string *)this,(double *)local_c8,(ParameterDescriptor_ *)aPStack_a8,false);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"kinetic_cost",(allocator *)pPVar5);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pPVar5 = aPStack_a8;
  rclcpp::Node::declare_parameter<double>
            ((string *)this,(double *)local_c8,(ParameterDescriptor_ *)aPStack_a8,false);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"qp_damping",(allocator *)pPVar5);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pPVar5 = aPStack_a8;
  rclcpp::Node::declare_parameter<double>
            ((string *)this,(double *)local_c8,(ParameterDescriptor_ *)aPStack_a8,false);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_e8,"qp_solver",(allocator *)pPVar5);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  paVar2 = (allocator *)&DAT_002b08c0;
  rclcpp::Node::declare_parameter<char[5]>
            ((Node *)this,(string *)local_e8,"daqp",(ParameterDescriptor_ *)aPStack_a8,false);
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_e8[0] != local_d8) {
    operator_delete(local_e8[0],local_d8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"collision_minimum_distance",paVar2);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  pPVar5 = aPStack_a8;
  rclcpp::Node::declare_parameter<double>
            ((string *)this,(double *)local_c8,(ParameterDescriptor_ *)aPStack_a8,false);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  std::__cxx11::string::string<std::allocator<char>>
            ((string *)local_c8,"collision_detection_distance",(allocator *)pPVar5);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::ParameterDescriptor_(aPStack_a8);
  rclcpp::Node::declare_parameter<double>
            ((string *)this,(double *)local_c8,(ParameterDescriptor_ *)aPStack_a8,false);
  rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void>>::~ParameterDescriptor_(aPStack_a8)
  ;
  if (local_c8[0] != local_b8) {
    operator_delete(local_c8[0],local_b8[0] + 1);
  }
  if (local_8 - ___stack_chk_guard == 0) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
}

