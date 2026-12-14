# DmGripperNode::calibrate_limits()

root/opt/kernelmind/apex_tool/install/lib/dm_gripper_py/dm_motor_test:	file format elf64-littleaarch64

Disassembly of section .text:

000000000002acc0 <DmGripperNode::calibrate_limits()>:
   2acc0:	stp    x29, x30, [sp, #-64]!
   2acc4:	mov    x29, sp
   2acc8:	stp    x19, x20, [sp, #16]
   2accc:	stp    x21, x22, [sp, #32]
   2acd0:	stp    x23, x24, [sp, #48]
   2acd4:	sub    sp, sp, #2080
   2acd8:	str    xzr, [sp, #1024]
   2acdc:	adrp   x23, 0x78000
   2ace0:	adrp   x1, 0x78000
   2ace4:	mov    x20, x0
   2ace8:	ldr    x2, [x23, #3856]	// GOT 0x78f10 -> g_rcutils_logging_initialized
   2acec:	ldr    x1, [x1, #3864]	// GOT 0x78f18 -> __stack_chk_guard
   2acf0:	ldrb   w0, [x2]
   2acf4:	ldr    x2, [x1]
   2acf8:	str    x2, [sp, #2072]
   2acfc:	mov    x2, #0
   2ad00:	cbz    w0, 0x2b020 <DmGripperNode::calibrate_limits()+0x360>
   2ad04:	mov    x19, sp
   2ad08:	mov    x0, x20
   2ad0c:	mov    x8, x19
   2ad10:	bl     0x156f0 <rclcpp::Node::get_logger() const@plt>
   2ad14:	ldr    x0, [sp]
   2ad18:	cbz    x0, 0x2ad20 <DmGripperNode::calibrate_limits()+0x60>
   2ad1c:	ldr    x0, [x0]
   2ad20:	mov    w1, #30
   2ad24:	bl     0x15020 <rcutils_logging_logger_is_enabled_for@plt>
   2ad28:	and    w21, w0, #0xff
   2ad2c:	ldr    x0, [sp, #8]
   2ad30:	cbz    x0, 0x2ad38 <DmGripperNode::calibrate_limits()+0x78>
   2ad34:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2ad38:	cbnz   w21, 0x2af18 <DmGripperNode::calibrate_limits()+0x258>
   2ad3c:	add    x22, x20, #896
   2ad40:	add    x21, x20, #924
   2ad44:	mov    w24, #200
   2ad48:	movi   v4.2s, #0
   2ad4c:	fmov   s3, #1.00000000
   2ad50:	fmov   s1, #3.00000000
   2ad54:	mov    x0, x22
   2ad58:	fmov   s2, s4
   2ad5c:	fmov   s0, s4
   2ad60:	bl     0x4f9c4 <dm_channel_send_mit>
   2ad64:	movi   v4.2s, #0
   2ad68:	fmov   s3, #1.00000000
   2ad6c:	fmov   s1, #3.00000000
   2ad70:	mov    x0, x21
   2ad74:	fmov   s0, s4
   2ad78:	fmov   s2, s4
   2ad7c:	bl     0x4f9c4 <dm_channel_send_mit>
   2ad80:	ldr    x1, [x20, #1040]
   2ad84:	mov    x0, x22
   2ad88:	bl     0x4fb24 <dm_channel_receive>
   2ad8c:	ldr    x1, [x20, #1040]
   2ad90:	mov    x0, x21
   2ad94:	bl     0x4fb24 <dm_channel_receive>
   2ad98:	adrp   x0, 0x57000
   2ad9c:	ldr    q0, [x0, #2400]	// 0x57960 q 0000000000000000404b4c0000000000 (d 0.0 2.470328e-317) (f 0 0 7.00649e-39 0)
   2ada0:	str    q0, [sp]
   2ada4:	b      0x2adb8 <DmGripperNode::calibrate_limits()+0xf8>
   2ada8:	bl     0x15310 <__errno_location@plt>
   2adac:	ldr    w0, [x0]
   2adb0:	cmp    w0, #4
   2adb4:	b.ne   0x2adcc <DmGripperNode::calibrate_limits()+0x10c>
   2adb8:	mov    x1, x19
   2adbc:	mov    x0, x19
   2adc0:	bl     0x14fa0 <nanosleep@plt>
   2adc4:	cmn    w0, #1
   2adc8:	b.eq   0x2ada8 <DmGripperNode::calibrate_limits()+0xe8>
   2adcc:	subs   w24, w24, #1
   2add0:	b.ne   0x2ad48 <DmGripperNode::calibrate_limits()+0x88>
   2add4:	ldr    s1, [x20, #908]
   2add8:	mov    w24, #200
   2addc:	ldr    s0, [x20, #936]
   2ade0:	fcvt   d1, s1
   2ade4:	fcvt   d0, s0
   2ade8:	str    d1, [x20, #976]
   2adec:	str    d0, [x20, #992]
   2adf0:	movi   v4.2s, #0
   2adf4:	fmov   s3, #1.00000000
   2adf8:	fmov   s1, #-3.00000000
   2adfc:	mov    x0, x22
   2ae00:	fmov   s2, s4
   2ae04:	fmov   s0, s4
   2ae08:	bl     0x4f9c4 <dm_channel_send_mit>
   2ae0c:	movi   v4.2s, #0
   2ae10:	fmov   s3, #1.00000000
   2ae14:	fmov   s1, #-3.00000000
   2ae18:	mov    x0, x21
   2ae1c:	fmov   s0, s4
   2ae20:	fmov   s2, s4
   2ae24:	bl     0x4f9c4 <dm_channel_send_mit>
   2ae28:	ldr    x1, [x20, #1040]
   2ae2c:	mov    x0, x22
   2ae30:	bl     0x4fb24 <dm_channel_receive>
   2ae34:	ldr    x1, [x20, #1040]
   2ae38:	mov    x0, x21
   2ae3c:	bl     0x4fb24 <dm_channel_receive>
   2ae40:	adrp   x0, 0x57000
   2ae44:	ldr    q0, [x0, #2400]	// 0x57960 q 0000000000000000404b4c0000000000 (d 0.0 2.470328e-317) (f 0 0 7.00649e-39 0)
   2ae48:	str    q0, [sp]
   2ae4c:	b      0x2ae60 <DmGripperNode::calibrate_limits()+0x1a0>
   2ae50:	bl     0x15310 <__errno_location@plt>
   2ae54:	ldr    w0, [x0]
   2ae58:	cmp    w0, #4
   2ae5c:	b.ne   0x2ae74 <DmGripperNode::calibrate_limits()+0x1b4>
   2ae60:	mov    x1, x19
   2ae64:	mov    x0, x19
   2ae68:	bl     0x14fa0 <nanosleep@plt>
   2ae6c:	cmn    w0, #1
   2ae70:	b.eq   0x2ae50 <DmGripperNode::calibrate_limits()+0x190>
   2ae74:	subs   w24, w24, #1
   2ae78:	b.ne   0x2adf0 <DmGripperNode::calibrate_limits()+0x130>
   2ae7c:	ldr    x23, [x23, #3856]	// GOT 0x78f10 -> g_rcutils_logging_initialized
   2ae80:	ldr    s1, [x20, #908]
   2ae84:	ldr    s0, [x20, #936]
   2ae88:	ldrb   w0, [x23]
   2ae8c:	fcvt   d1, s1
   2ae90:	ldr    d3, [x20, #976]
   2ae94:	fcvt   d0, s0
   2ae98:	ldr    d2, [x20, #992]
   2ae9c:	str    d3, [x20, #960]
   2aea0:	str    d2, [x20, #968]
   2aea4:	str    d1, [x20, #984]
   2aea8:	str    d0, [x20, #1000]
   2aeac:	cbz    w0, 0x2afa4 <DmGripperNode::calibrate_limits()+0x2e4>
   2aeb0:	mov    x0, x20
   2aeb4:	mov    x8, x19
   2aeb8:	bl     0x156f0 <rclcpp::Node::get_logger() const@plt>
   2aebc:	ldr    x0, [sp]
   2aec0:	cbz    x0, 0x2aec8 <DmGripperNode::calibrate_limits()+0x208>
   2aec4:	ldr    x0, [x0]
   2aec8:	mov    w1, #30
   2aecc:	bl     0x15020 <rcutils_logging_logger_is_enabled_for@plt>
   2aed0:	and    w21, w0, #0xff
   2aed4:	ldr    x0, [sp, #8]
   2aed8:	cbz    x0, 0x2aee0 <DmGripperNode::calibrate_limits()+0x220>
   2aedc:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2aee0:	cbnz   w21, 0x2af58 <DmGripperNode::calibrate_limits()+0x298>
   2aee4:	adrp   x0, 0x78000
   2aee8:	ldr    x0, [x0, #3864]	// GOT 0x78f18 -> __stack_chk_guard
   2aeec:	ldr    x2, [sp, #2072]
   2aef0:	ldr    x1, [x0]
   2aef4:	subs   x2, x2, x1
   2aef8:	mov    x1, #0
   2aefc:	b.ne   0x2b09c <DmGripperNode::calibrate_limits()+0x3dc>
   2af00:	add    sp, sp, #2080
   2af04:	ldp    x19, x20, [sp, #16]
   2af08:	ldp    x21, x22, [sp, #32]
   2af0c:	ldp    x23, x24, [sp, #48]
   2af10:	ldp    x29, x30, [sp], #64
   2af14:	ret    
   2af18:	mov    x8, x19
   2af1c:	mov    x0, x20
   2af20:	bl     0x156f0 <rclcpp::Node::get_logger() const@plt>
   2af24:	ldr    x2, [sp]
   2af28:	cbz    x2, 0x2af30 <DmGripperNode::calibrate_limits()+0x270>
   2af2c:	ldr    x2, [x2]
   2af30:	adrp   x3, 0x50000
   2af34:	adrp   x0, 0x79000
   2af38:	add    x3, x3, #1696	// 0x506a0 "DM auto calibration enabled; the grippers will move during startup"
   2af3c:	add    x0, x0, #624	// 0x79270 .data
   2af40:	mov    w1, #30
   2af44:	bl     0x15180 <rcutils_log@plt>
   2af48:	ldr    x0, [sp, #8]
   2af4c:	cbz    x0, 0x2ad3c <DmGripperNode::calibrate_limits()+0x7c>
   2af50:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2af54:	b      0x2ad3c <DmGripperNode::calibrate_limits()+0x7c>
   2af58:	mov    x8, x19
   2af5c:	mov    x0, x20
   2af60:	bl     0x156f0 <rclcpp::Node::get_logger() const@plt>
   2af64:	ldr    x2, [sp]
   2af68:	cbz    x2, 0x2af70 <DmGripperNode::calibrate_limits()+0x2b0>
   2af6c:	ldr    x2, [x2]
   2af70:	add    x4, x20, #976
   2af74:	adrp   x3, 0x50000
   2af78:	adrp   x0, 0x79000
   2af7c:	add    x3, x3, #1880	// 0x50758 "calibrated limits: L=[%.4f, %.4f] R=[%.4f, %.4f]"
   2af80:	add    x0, x0, #600	// 0x79258 .data
   2af84:	ldp    d0, d1, [x4]
   2af88:	mov    w1, #30
   2af8c:	ldp    d2, d3, [x4, #16]
   2af90:	bl     0x15180 <rcutils_log@plt>
   2af94:	ldr    x0, [sp, #8]
   2af98:	cbz    x0, 0x2aee4 <DmGripperNode::calibrate_limits()+0x224>
   2af9c:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2afa0:	b      0x2aee4 <DmGripperNode::calibrate_limits()+0x224>
   2afa4:	bl     0x14b00 <rcutils_logging_initialize@plt>
   2afa8:	cbz    w0, 0x2aeb0 <DmGripperNode::calibrate_limits()+0x1f0>
   2afac:	adrp   x21, 0x78000
   2afb0:	mov    x2, #105
   2afb4:	mov    x1, #1
   2afb8:	add    x22, sp, #24
   2afbc:	ldr    x21, [x21, #4048]	// GOT 0x78fd0 -> stderr
   2afc0:	adrp   x0, 0x50000
   2afc4:	add    x0, x0, #1768	// 0x506e8 "[rcutils|/usr/src/gento-apex-tool/dm_gripper_py/src/dm_gripper_node.cpp:188] error initializing logging: "
   2afc8:	add    x23, sp, #1048
   2afcc:	ldr    x3, [x21]
   2afd0:	bl     0x15700 <fwrite@plt>
   2afd4:	mov    x8, x22
   2afd8:	bl     0x14e30 <rcutils_get_error_string@plt>
   2afdc:	mov    x8, x23
   2afe0:	bl     0x14e30 <rcutils_get_error_string@plt>
   2afe4:	mov    x0, x23
   2afe8:	bl     0x14af0 <strlen@plt>
   2afec:	mov    x2, x0
   2aff0:	ldr    x3, [x21]
   2aff4:	mov    x0, x22
   2aff8:	mov    x1, #1
   2affc:	bl     0x15700 <fwrite@plt>
   2b000:	ldr    x3, [x21]
   2b004:	mov    x2, #1
   2b008:	mov    x1, x2
   2b00c:	adrp   x0, 0x51000
   2b010:	add    x0, x0, #472	// 0x511d8 "\n"
   2b014:	bl     0x15700 <fwrite@plt>
   2b018:	bl     0x15150 <rcutils_reset_error@plt>
   2b01c:	b      0x2aeb0 <DmGripperNode::calibrate_limits()+0x1f0>
   2b020:	bl     0x14b00 <rcutils_logging_initialize@plt>
   2b024:	cbz    w0, 0x2ad04 <DmGripperNode::calibrate_limits()+0x44>
   2b028:	adrp   x19, 0x78000
   2b02c:	mov    x2, #105
   2b030:	mov    x1, #1
   2b034:	add    x21, sp, #24
   2b038:	ldr    x19, [x19, #4048]	// GOT 0x78fd0 -> stderr
   2b03c:	adrp   x0, 0x50000
   2b040:	add    x0, x0, #1584	// 0x50630 "[rcutils|/usr/src/gento-apex-tool/dm_gripper_py/src/dm_gripper_node.cpp:167] error initializing logging: "
   2b044:	add    x22, sp, #1048
   2b048:	ldr    x3, [x19]
   2b04c:	bl     0x15700 <fwrite@plt>
   2b050:	mov    x8, x21
   2b054:	bl     0x14e30 <rcutils_get_error_string@plt>
   2b058:	mov    x8, x22
   2b05c:	bl     0x14e30 <rcutils_get_error_string@plt>
   2b060:	mov    x0, x22
   2b064:	bl     0x14af0 <strlen@plt>
   2b068:	mov    x2, x0
   2b06c:	ldr    x3, [x19]
   2b070:	mov    x0, x21
   2b074:	mov    x1, #1
   2b078:	bl     0x15700 <fwrite@plt>
   2b07c:	ldr    x3, [x19]
   2b080:	mov    x2, #1
   2b084:	mov    x1, x2
   2b088:	adrp   x0, 0x51000
   2b08c:	add    x0, x0, #472	// 0x511d8 "\n"
   2b090:	bl     0x15700 <fwrite@plt>
   2b094:	bl     0x15150 <rcutils_reset_error@plt>
   2b098:	b      0x2ad04 <DmGripperNode::calibrate_limits()+0x44>
   2b09c:	bl     0x14b50 <__stack_chk_fail@plt>
   2b0a0:	ldr    x1, [sp, #8]
   2b0a4:	mov    x19, x0
   2b0a8:	cbz    x1, 0x2b0b4 <DmGripperNode::calibrate_limits()+0x3f4>
   2b0ac:	mov    x0, x1
   2b0b0:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2b0b4:	mov    x0, x19
   2b0b8:	bl     0x15710 <_Unwind_Resume@plt>
   2b0bc:	b      0x2b0a0 <DmGripperNode::calibrate_limits()+0x3e0>
   2b0c0:	b      0x2b0a0 <DmGripperNode::calibrate_limits()+0x3e0>
   2b0c4:	b      0x2b0a0 <DmGripperNode::calibrate_limits()+0x3e0>
