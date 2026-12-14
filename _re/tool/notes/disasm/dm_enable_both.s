# DmGripperNode::enable_both()

root/opt/kernelmind/apex_tool/install/lib/dm_gripper_py/dm_motor_test:	file format elf64-littleaarch64

Disassembly of section .text:

000000000002a960 <DmGripperNode::enable_both()>:
   2a960:	stp    x29, x30, [sp, #-64]!
   2a964:	mov    x29, sp
   2a968:	stp    x19, x20, [sp, #16]
   2a96c:	stp    x21, x22, [sp, #32]
   2a970:	sub    sp, sp, #2080
   2a974:	str    xzr, [sp, #1024]
   2a978:	adrp   x2, 0x78000
   2a97c:	mov    x20, x0
   2a980:	mov    w1, #-4
   2a984:	ldr    x2, [x2, #3864]	// GOT 0x78f18 -> __stack_chk_guard
   2a988:	add    x0, x0, #896
   2a98c:	mov    x19, sp
   2a990:	ldr    x3, [x2]
   2a994:	str    x3, [sp, #2072]
   2a998:	mov    x3, #0
   2a99c:	bl     0x4fa74 <dm_channel_send_command>
   2a9a0:	tbz    w0, #31, 0x2a9f0 <DmGripperNode::enable_both()+0x90>
   2a9a4:	adrp   x0, 0x78000
   2a9a8:	ldr    x0, [x0, #3856]	// GOT 0x78f10 -> g_rcutils_logging_initialized
   2a9ac:	ldrb   w0, [x0]
   2a9b0:	cbz    w0, 0x2ac0c <DmGripperNode::enable_both()+0x2ac>
   2a9b4:	mov    x19, sp
   2a9b8:	mov    x0, x20
   2a9bc:	mov    x8, x19
   2a9c0:	bl     0x156f0 <rclcpp::Node::get_logger() const@plt>
   2a9c4:	ldr    x0, [sp]
   2a9c8:	cbz    x0, 0x2a9d0 <DmGripperNode::enable_both()+0x70>
   2a9cc:	ldr    x0, [x0]
   2a9d0:	mov    w1, #40
   2a9d4:	bl     0x15020 <rcutils_logging_logger_is_enabled_for@plt>
   2a9d8:	ldr    x1, [sp, #8]
   2a9dc:	and    w21, w0, #0xff
   2a9e0:	cbz    x1, 0x2a9ec <DmGripperNode::enable_both()+0x8c>
   2a9e4:	mov    x0, x1
   2a9e8:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a9ec:	cbnz   w21, 0x2aae0 <DmGripperNode::enable_both()+0x180>
   2a9f0:	adrp   x0, 0x57000
   2a9f4:	ldr    q0, [x0, #2384]	// 0x57950 q 000000000000000000e1f50500000000 (d 0.0 4.94065646e-316) (f 0 0 2.31223e-35 0)
   2a9f8:	str    q0, [sp]
   2a9fc:	b      0x2aa10 <DmGripperNode::enable_both()+0xb0>
   2aa00:	bl     0x15310 <__errno_location@plt>
   2aa04:	ldr    w1, [x0]
   2aa08:	cmp    w1, #4
   2aa0c:	b.ne   0x2aa24 <DmGripperNode::enable_both()+0xc4>
   2aa10:	mov    x1, x19
   2aa14:	mov    x0, x19
   2aa18:	bl     0x14fa0 <nanosleep@plt>
   2aa1c:	cmn    w0, #1
   2aa20:	b.eq   0x2aa00 <DmGripperNode::enable_both()+0xa0>
   2aa24:	add    x0, x20, #924
   2aa28:	mov    w1, #-4
   2aa2c:	bl     0x4fa74 <dm_channel_send_command>
   2aa30:	tbz    w0, #31, 0x2aa7c <DmGripperNode::enable_both()+0x11c>
   2aa34:	adrp   x0, 0x78000
   2aa38:	ldr    x0, [x0, #3856]	// GOT 0x78f10 -> g_rcutils_logging_initialized
   2aa3c:	ldrb   w0, [x0]
   2aa40:	cbz    w0, 0x2ab88 <DmGripperNode::enable_both()+0x228>
   2aa44:	mov    x0, x20
   2aa48:	mov    x8, x19
   2aa4c:	bl     0x156f0 <rclcpp::Node::get_logger() const@plt>
   2aa50:	ldr    x0, [sp]
   2aa54:	cbz    x0, 0x2aa5c <DmGripperNode::enable_both()+0xfc>
   2aa58:	ldr    x0, [x0]
   2aa5c:	mov    w1, #40
   2aa60:	bl     0x15020 <rcutils_logging_logger_is_enabled_for@plt>
   2aa64:	ldr    x1, [sp, #8]
   2aa68:	and    w21, w0, #0xff
   2aa6c:	cbz    x1, 0x2aa78 <DmGripperNode::enable_both()+0x118>
   2aa70:	mov    x0, x1
   2aa74:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2aa78:	cbnz   w21, 0x2ab34 <DmGripperNode::enable_both()+0x1d4>
   2aa7c:	adrp   x0, 0x57000
   2aa80:	ldr    q0, [x0, #2384]	// 0x57950 q 000000000000000000e1f50500000000 (d 0.0 4.94065646e-316) (f 0 0 2.31223e-35 0)
   2aa84:	str    q0, [sp]
   2aa88:	b      0x2aa9c <DmGripperNode::enable_both()+0x13c>
   2aa8c:	bl     0x15310 <__errno_location@plt>
   2aa90:	ldr    w0, [x0]
   2aa94:	cmp    w0, #4
   2aa98:	b.ne   0x2aab0 <DmGripperNode::enable_both()+0x150>
   2aa9c:	mov    x1, x19
   2aaa0:	mov    x0, x19
   2aaa4:	bl     0x14fa0 <nanosleep@plt>
   2aaa8:	cmn    w0, #1
   2aaac:	b.eq   0x2aa8c <DmGripperNode::enable_both()+0x12c>
   2aab0:	adrp   x0, 0x78000
   2aab4:	ldr    x0, [x0, #3864]	// GOT 0x78f18 -> __stack_chk_guard
   2aab8:	ldr    x2, [sp, #2072]
   2aabc:	ldr    x1, [x0]
   2aac0:	subs   x2, x2, x1
   2aac4:	mov    x1, #0
   2aac8:	b.ne   0x2ac88 <DmGripperNode::enable_both()+0x328>
   2aacc:	add    sp, sp, #2080
   2aad0:	ldp    x19, x20, [sp, #16]
   2aad4:	ldp    x21, x22, [sp, #32]
   2aad8:	ldp    x29, x30, [sp], #64
   2aadc:	ret    
   2aae0:	mov    x8, x19
   2aae4:	mov    x0, x20
   2aae8:	bl     0x156f0 <rclcpp::Node::get_logger() const@plt>
   2aaec:	ldr    x21, [sp]
   2aaf0:	cbz    x21, 0x2aaf8 <DmGripperNode::enable_both()+0x198>
   2aaf4:	ldr    x21, [x21]
   2aaf8:	bl     0x15310 <__errno_location@plt>
   2aafc:	ldr    w0, [x0]
   2ab00:	bl     0x14e40 <strerror@plt>
   2ab04:	mov    x4, x0
   2ab08:	adrp   x3, 0x50000
   2ab0c:	adrp   x0, 0x79000
   2ab10:	mov    x2, x21
   2ab14:	add    x3, x3, #1392	// 0x50570 "failed to enable left DM gripper: %s"
   2ab18:	add    x0, x0, #672	// 0x792a0 .data
   2ab1c:	mov    w1, #40
   2ab20:	bl     0x15180 <rcutils_log@plt>
   2ab24:	ldr    x0, [sp, #8]
   2ab28:	cbz    x0, 0x2a9f0 <DmGripperNode::enable_both()+0x90>
   2ab2c:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2ab30:	b      0x2a9f0 <DmGripperNode::enable_both()+0x90>
   2ab34:	mov    x0, x20
   2ab38:	mov    x8, x19
   2ab3c:	bl     0x156f0 <rclcpp::Node::get_logger() const@plt>
   2ab40:	ldr    x20, [sp]
   2ab44:	cbz    x20, 0x2ab4c <DmGripperNode::enable_both()+0x1ec>
   2ab48:	ldr    x20, [x20]
   2ab4c:	bl     0x15310 <__errno_location@plt>
   2ab50:	ldr    w0, [x0]
   2ab54:	bl     0x14e40 <strerror@plt>
   2ab58:	mov    x4, x0
   2ab5c:	adrp   x3, 0x50000
   2ab60:	adrp   x0, 0x79000
   2ab64:	mov    x2, x20
   2ab68:	add    x3, x3, #1544	// 0x50608 "failed to enable right DM gripper: %s"
   2ab6c:	add    x0, x0, #648	// 0x79288 .data
   2ab70:	mov    w1, #40
   2ab74:	bl     0x15180 <rcutils_log@plt>
   2ab78:	ldr    x0, [sp, #8]
   2ab7c:	cbz    x0, 0x2aa7c <DmGripperNode::enable_both()+0x11c>
   2ab80:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2ab84:	b      0x2aa7c <DmGripperNode::enable_both()+0x11c>
   2ab88:	bl     0x14b00 <rcutils_logging_initialize@plt>
   2ab8c:	cbz    w0, 0x2aa44 <DmGripperNode::enable_both()+0xe4>
   2ab90:	adrp   x21, 0x78000
   2ab94:	mov    x2, #105
   2ab98:	mov    x1, #1
   2ab9c:	add    x22, sp, #24
   2aba0:	ldr    x21, [x21, #4048]	// GOT 0x78fd0 -> stderr
   2aba4:	adrp   x0, 0x50000
   2aba8:	add    x0, x0, #1432	// 0x50598 "[rcutils|/usr/src/gento-apex-tool/dm_gripper_py/src/dm_gripper_node.cpp:149] error initializing logging: "
   2abac:	ldr    x3, [x21]
   2abb0:	str    x23, [sp, #2128]
   2abb4:	add    x23, sp, #1048
   2abb8:	bl     0x15700 <fwrite@plt>
   2abbc:	mov    x8, x22
   2abc0:	bl     0x14e30 <rcutils_get_error_string@plt>
   2abc4:	mov    x8, x23
   2abc8:	bl     0x14e30 <rcutils_get_error_string@plt>
   2abcc:	mov    x0, x23
   2abd0:	bl     0x14af0 <strlen@plt>
   2abd4:	mov    x2, x0
   2abd8:	ldr    x3, [x21]
   2abdc:	mov    x1, #1
   2abe0:	mov    x0, x22
   2abe4:	bl     0x15700 <fwrite@plt>
   2abe8:	ldr    x3, [x21]
   2abec:	mov    x2, #1
   2abf0:	mov    x1, x2
   2abf4:	adrp   x0, 0x51000
   2abf8:	add    x0, x0, #472	// 0x511d8 "\n"
   2abfc:	bl     0x15700 <fwrite@plt>
   2ac00:	bl     0x15150 <rcutils_reset_error@plt>
   2ac04:	ldr    x23, [sp, #2128]
   2ac08:	b      0x2aa44 <DmGripperNode::enable_both()+0xe4>
   2ac0c:	bl     0x14b00 <rcutils_logging_initialize@plt>
   2ac10:	cbz    w0, 0x2a9b4 <DmGripperNode::enable_both()+0x54>
   2ac14:	adrp   x19, 0x78000
   2ac18:	mov    x2, #105
   2ac1c:	mov    x1, #1
   2ac20:	add    x21, sp, #24
   2ac24:	ldr    x19, [x19, #4048]	// GOT 0x78fd0 -> stderr
   2ac28:	adrp   x0, 0x50000
   2ac2c:	add    x0, x0, #1280	// 0x50500 "[rcutils|/usr/src/gento-apex-tool/dm_gripper_py/src/dm_gripper_node.cpp:145] error initializing logging: "
   2ac30:	add    x22, sp, #1048
   2ac34:	ldr    x3, [x19]
   2ac38:	bl     0x15700 <fwrite@plt>
   2ac3c:	mov    x8, x21
   2ac40:	bl     0x14e30 <rcutils_get_error_string@plt>
   2ac44:	mov    x8, x22
   2ac48:	bl     0x14e30 <rcutils_get_error_string@plt>
   2ac4c:	mov    x0, x22
   2ac50:	bl     0x14af0 <strlen@plt>
   2ac54:	mov    x2, x0
   2ac58:	ldr    x3, [x19]
   2ac5c:	mov    x0, x21
   2ac60:	mov    x1, #1
   2ac64:	bl     0x15700 <fwrite@plt>
   2ac68:	ldr    x3, [x19]
   2ac6c:	mov    x2, #1
   2ac70:	mov    x1, x2
   2ac74:	adrp   x0, 0x51000
   2ac78:	add    x0, x0, #472	// 0x511d8 "\n"
   2ac7c:	bl     0x15700 <fwrite@plt>
   2ac80:	bl     0x15150 <rcutils_reset_error@plt>
   2ac84:	b      0x2a9b4 <DmGripperNode::enable_both()+0x54>
   2ac88:	str    x23, [sp, #2128]
   2ac8c:	bl     0x14b50 <__stack_chk_fail@plt>
   2ac90:	ldr    x1, [sp, #8]
   2ac94:	str    x23, [sp, #2128]
   2ac98:	mov    x19, x0
   2ac9c:	cbz    x1, 0x2aca8 <DmGripperNode::enable_both()+0x348>
   2aca0:	mov    x0, x1
   2aca4:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2aca8:	mov    x0, x19
   2acac:	bl     0x15710 <_Unwind_Resume@plt>
   2acb0:	b      0x2ac90 <DmGripperNode::enable_both()+0x330>
   2acb4:	b      0x2ac90 <DmGripperNode::enable_both()+0x330>
   2acb8:	b      0x2ac90 <DmGripperNode::enable_both()+0x330>
