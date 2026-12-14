
root/opt/kernelmind/apex_tool/install/lib/dm_gripper_py/dm_motor_test:	file format elf64-littleaarch64

Disassembly of section .text:

000000000003dd90 <rclcpp::GenericTimer<DmGripperNode::DmGripperNode()::'lambda3'(), (void*)0>::execute_callback()>:
   3dd90:	stp    x29, x30, [sp, #-32]!
   3dd94:	mov    w1, #0
   3dd98:	mov    x29, sp
   3dd9c:	stp    x19, x20, [sp, #16]
   3dda0:	mov    x19, x0
   3dda4:	add    x20, x0, #48
   3dda8:	mov    x0, x20
   3ddac:	bl     0x15290 <ros_trace_callback_start@plt>
   3ddb0:	ldr    x19, [x19, #48]
   3ddb4:	add    x2, x19, #1120
   3ddb8:	add    x1, x19, #1088
   3ddbc:	add    x0, x19, #908
   3ddc0:	bl     0x3d120 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)>
   3ddc4:	add    x2, x19, #1136
   3ddc8:	add    x1, x19, #1104
   3ddcc:	add    x0, x19, #936
   3ddd0:	bl     0x3d120 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)>
   3ddd4:	mov    x0, x20
   3ddd8:	ldp    x19, x20, [sp, #16]
   3dddc:	ldp    x29, x30, [sp], #32
   3dde0:	b      0x15720 <ros_trace_callback_end@plt>
