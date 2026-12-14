
zy_gripper_node:	file format elf64-littleaarch64

Disassembly of section .text:

000000000002fe70 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), ZyGripperNode::ZyGripperNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)>:
   2fe70:      	sub	sp, sp, #112
   2fe74:      	adrp	x3, 0x76000 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), ZyGripperNode::ZyGripperNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x120>
   2fe78:      	movi	v0.4s, #0
   2fe7c:      	fmov	s4, #1.00000000
   2fe80:      	movi	v2.2s, #0
   2fe84:      	stp	x29, x30, [sp, #32]
   2fe88:      	add	x29, sp, #32
   2fe8c:      	fmov	s3, s4
   2fe90:      	ldr	x3, [x3, #3864]
   2fe94:      	stp	x19, x20, [sp, #48]
   2fe98:      	fmov	s1, #0.50000000
   2fe9c:      	stp	x21, x22, [sp, #64]
   2fea0:      	stp	x23, x24, [sp, #80]
   2fea4:      	ldr	x22, [x1, #8]
   2fea8:      	str	x25, [sp, #96]
   2feac:      	ldr	x4, [x3]
   2feb0:      	str	x4, [sp, #24]
   2feb4:      	mov	x4, #0
   2feb8:      	str	q0, [x1]
   2febc:      	ldp	x20, x23, [x2]
   2fec0:      	str	q0, [x2]
   2fec4:      	ldr	x21, [x0]
   2fec8:      	add	x25, x21, #896
   2fecc:      	ldr	s0, [x25, #8]
   2fed0:      	mov	x0, x25
   2fed4:      	bl	0x4e014 <zy_channel_send>
   2fed8:      	adrp	x0, 0x55000 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), ZyGripperNode::ZyGripperNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x100>
   2fedc:      	mov	x19, sp
   2fee0:      	ldr	q0, [x0, #4064]
   2fee4:      	str	q0, [sp]
   2fee8:      	b	0x2fefc <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), ZyGripperNode::ZyGripperNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x8c>
   2feec:      	bl	0x152e0 <$x+0x9e0>    ; __errno_location@GLIBC_2.17
   2fef0:      	ldr	w0, [x0]
   2fef4:      	cmp	w0, #4
   2fef8:      	b.ne	0x2ff10 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), ZyGripperNode::ZyGripperNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0xa0>
   2fefc:      	mov	x1, x19
   2ff00:      	mov	x0, x19
   2ff04:      	bl	0x14f70 <$x+0x670>    ; nanosleep@GLIBC_2.17
   2ff08:      	cmn	w0, #1
   2ff0c:      	b.eq	0x2feec <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), ZyGripperNode::ZyGripperNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x7c>
   2ff10:      	fmov	s4, #1.00000000
   2ff14:      	movi	v2.2s, #0
   2ff18:      	ldr	s0, [x21, #928]
   2ff1c:      	fmov	s1, #0.50000000
   2ff20:      	fmov	s3, s4
   2ff24:      	add	x24, x21, #920
   2ff28:      	mov	x0, x24
   2ff2c:      	bl	0x4e014 <zy_channel_send>
   2ff30:      	adrp	x0, 0x55000 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), ZyGripperNode::ZyGripperNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x158>
   2ff34:      	ldr	q0, [x0, #4064]
   2ff38:      	str	q0, [sp]
   2ff3c:      	b	0x2ff50 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), ZyGripperNode::ZyGripperNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0xe0>
   2ff40:      	bl	0x152e0 <$x+0x9e0>    ; __errno_location@GLIBC_2.17
   2ff44:      	ldr	w0, [x0]
   2ff48:      	cmp	w0, #4
   2ff4c:      	b.ne	0x2ff64 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), ZyGripperNode::ZyGripperNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0xf4>
   2ff50:      	mov	x1, x19
   2ff54:      	mov	x0, x19
   2ff58:      	bl	0x14f70 <$x+0x670>    ; nanosleep@GLIBC_2.17
   2ff5c:      	cmn	w0, #1
   2ff60:      	b.eq	0x2ff40 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), ZyGripperNode::ZyGripperNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0xd0>
   2ff64:      	adrp	x0, 0x55000 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), ZyGripperNode::ZyGripperNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x18c>
   2ff68:      	ldr	q0, [x0, #4080]
   2ff6c:      	str	q0, [sp]
   2ff70:      	b	0x2ff84 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), ZyGripperNode::ZyGripperNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x114>
   2ff74:      	bl	0x152e0 <$x+0x9e0>    ; __errno_location@GLIBC_2.17
   2ff78:      	ldr	w0, [x0]
   2ff7c:      	cmp	w0, #4
   2ff80:      	b.ne	0x2ff98 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), ZyGripperNode::ZyGripperNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x128>
   2ff84:      	mov	x1, x19
   2ff88:      	mov	x0, x19
   2ff8c:      	bl	0x14f70 <$x+0x670>    ; nanosleep@GLIBC_2.17
   2ff90:      	cmn	w0, #1
   2ff94:      	b.eq	0x2ff74 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), ZyGripperNode::ZyGripperNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x104>
   2ff98:      	fmov	s4, #1.00000000
   2ff9c:      	ldr	s0, [x21, #904]
   2ffa0:      	mov	x0, x25
   2ffa4:      	fmov	s3, s4
   2ffa8:      	fmov	s2, s4
   2ffac:      	fmov	s1, s4
   2ffb0:      	bl	0x4e014 <zy_channel_send>
   2ffb4:      	adrp	x1, 0x55000 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), ZyGripperNode::ZyGripperNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x1dc>
   2ffb8:      	mov	w25, w0
   2ffbc:      	ldr	q0, [x1, #4080]
   2ffc0:      	str	q0, [sp]
   2ffc4:      	b	0x2ffd8 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), ZyGripperNode::ZyGripperNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x168>
   2ffc8:      	bl	0x152e0 <$x+0x9e0>    ; __errno_location@GLIBC_2.17
   2ffcc:      	ldr	w1, [x0]
   2ffd0:      	cmp	w1, #4
   2ffd4:      	b.ne	0x2ffec <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), ZyGripperNode::ZyGripperNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x17c>
   2ffd8:      	mov	x1, x19
   2ffdc:      	mov	x0, x19
   2ffe0:      	bl	0x14f70 <$x+0x670>    ; nanosleep@GLIBC_2.17
   2ffe4:      	cmn	w0, #1
   2ffe8:      	b.eq	0x2ffc8 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), ZyGripperNode::ZyGripperNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x158>
   2ffec:      	fmov	s4, #1.00000000
   2fff0:      	ldr	s0, [x21, #928]
   2fff4:      	mov	x0, x24
   2fff8:      	fmov	s3, s4
   2fffc:      	fmov	s2, s4
   30000:      	fmov	s1, s4
   30004:      	bl	0x4e014 <zy_channel_send>
   30008:      	orr	w25, w25, w0
   3000c:      	cmp	w25, #0
   30010:      	cset	w0, eq
   30014:      	strb	w0, [x20]
   30018:      	b.eq	0x30084 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), ZyGripperNode::ZyGripperNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x214>
   3001c:      	adrp	x3, 0x4e000 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), ZyGripperNode::ZyGripperNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x224>
   30020:      	add	x3, x3, #4032    ; 0x4efc0 "OmniPicker reset failed."
   30024:      	mov	x4, #24
   30028:      	ldr	x2, [x20, #16]
   3002c:      	add	x0, x20, #8
   30030:      	mov	x1, #0
   30034:      	bl	0x15510 <$x+0xc10>    ; std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_replace(unsigned long, unsigned long, char const*, unsigned long)@GLIBCXX_3.4.21
   30038:      	cbz	x23, 0x30044 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), ZyGripperNode::ZyGripperNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x1d4>
   3003c:      	mov	x0, x23
   30040:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   30044:      	adrp	x0, 0x76000 <rclcpp::Subscription<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void>, std_msgs::msg::Float32_<std::allocator<void> >, std_msgs::msg::Float32_<std::allocator<void> >, rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void> > >::return_message(std::shared_ptr<void>&)+0x7c>
   30048:      	ldr	x0, [x0, #3864]
   3004c:      	ldr	x2, [sp, #24]
   30050:      	ldr	x1, [x0]
   30054:      	subs	x2, x2, x1
   30058:      	mov	x1, #0
   3005c:      	cbz	x22, 0x30094 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), ZyGripperNode::ZyGripperNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x224>
   30060:      	b.ne	0x300b4 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), ZyGripperNode::ZyGripperNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x244>
   30064:      	mov	x0, x22
   30068:      	ldp	x29, x30, [sp, #32]
   3006c:      	ldp	x19, x20, [sp, #48]
   30070:      	ldp	x21, x22, [sp, #64]
   30074:      	ldp	x23, x24, [sp, #80]
   30078:      	ldr	x25, [sp, #96]
   3007c:      	add	sp, sp, #112
   30080:      	b	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   30084:      	adrp	x3, 0x4e000 <rclcpp::Subscription<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void>, std_msgs::msg::Float32_<std::allocator<void> >, std_msgs::msg::Float32_<std::allocator<void> >, rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void> > >::return_message(std::shared_ptr<void>&)+0x1c>
   30088:      	mov	x4, #28
   3008c:      	add	x3, x3, #4000    ; 0x4efa0 "OmniPicker reset successful."
   30090:      	b	0x30028 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), ZyGripperNode::ZyGripperNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x1b8>
   30094:      	b.ne	0x300b4 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), ZyGripperNode::ZyGripperNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x244>
   30098:      	ldp	x29, x30, [sp, #32]
   3009c:      	ldp	x19, x20, [sp, #48]
   300a0:      	ldp	x21, x22, [sp, #64]
   300a4:      	ldp	x23, x24, [sp, #80]
   300a8:      	ldr	x25, [sp, #96]
   300ac:      	add	sp, sp, #112
   300b0:      	ret
   300b4:      	bl	0x14b20 <$x+0x220>    ; __stack_chk_fail@GLIBC_2.17
   300b8:      	mov	x19, x0
   300bc:      	cbz	x23, 0x300c8 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), ZyGripperNode::ZyGripperNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x258>
   300c0:      	mov	x0, x23
   300c4:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   300c8:      	cbz	x22, 0x300d4 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), ZyGripperNode::ZyGripperNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x264>
   300cc:      	mov	x0, x22
   300d0:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   300d4:      	mov	x0, x19
   300d8:      	bl	0x156e0 <$x+0xde0>    ; _Unwind_Resume@GCC_3.0
   300dc:      	nop
