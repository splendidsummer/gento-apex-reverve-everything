
zy_gripper_node:	file format elf64-littleaarch64

Disassembly of section .text:

000000000002a8e0 <ZyGripperNode::~ZyGripperNode()>:
   2a8e0:      	sub	sp, sp, #80
   2a8e4:      	adrp	x1, 0x76000 <ZyGripperNode::~ZyGripperNode()+0x134>
   2a8e8:      	stp	x29, x30, [sp, #32]
   2a8ec:      	add	x29, sp, #32
   2a8f0:      	ldr	x1, [x1, #3864]
   2a8f4:      	stp	x19, x20, [sp, #48]
   2a8f8:      	mov	x19, x0
   2a8fc:      	stp	x21, x22, [sp, #64]
   2a900:      	adrp	x0, 0x73000 <ZyGripperNode::~ZyGripperNode()+0x144>
   2a904:      	add	x0, x0, #3432    ; 0x73d68 .data.rel.ro
   2a908:      	ldrb	w2, [x19, #1041]
   2a90c:      	ldr	x3, [x1]
   2a910:      	str	x3, [sp, #24]
   2a914:      	mov	x3, #0
   2a918:      	str	x0, [x19]
   2a91c:      	add	x22, x19, #896
   2a920:      	add	x21, x19, #920
   2a924:      	cbz	w2, 0x2a938 <ZyGripperNode::~ZyGripperNode()+0x58>
   2a928:      	ldrb	w0, [x19, #918]
   2a92c:      	cbnz	w0, 0x2aa58 <ZyGripperNode::~ZyGripperNode()+0x178>
   2a930:      	ldrb	w0, [x19, #942]
   2a934:      	cbnz	w0, 0x2aa00 <ZyGripperNode::~ZyGripperNode()+0x120>
   2a938:      	mov	x0, x22
   2a93c:      	bl	0x4dfd0 <zy_channel_close>
   2a940:      	mov	x0, x21
   2a944:      	bl	0x4dfd0 <zy_channel_close>
   2a948:      	ldr	x0, [x19, #1232]
   2a94c:      	cbz	x0, 0x2a954 <ZyGripperNode::~ZyGripperNode()+0x74>
   2a950:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a954:      	ldr	x0, [x19, #1216]
   2a958:      	cbz	x0, 0x2a960 <ZyGripperNode::~ZyGripperNode()+0x80>
   2a95c:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a960:      	ldr	x0, [x19, #1200]
   2a964:      	cbz	x0, 0x2a96c <ZyGripperNode::~ZyGripperNode()+0x8c>
   2a968:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a96c:      	ldr	x0, [x19, #1184]
   2a970:      	cbz	x0, 0x2a978 <ZyGripperNode::~ZyGripperNode()+0x98>
   2a974:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a978:      	ldr	x0, [x19, #1168]
   2a97c:      	cbz	x0, 0x2a984 <ZyGripperNode::~ZyGripperNode()+0xa4>
   2a980:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a984:      	ldr	x0, [x19, #1152]
   2a988:      	cbz	x0, 0x2a990 <ZyGripperNode::~ZyGripperNode()+0xb0>
   2a98c:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a990:      	ldr	x0, [x19, #1136]
   2a994:      	cbz	x0, 0x2a99c <ZyGripperNode::~ZyGripperNode()+0xbc>
   2a998:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a99c:      	ldr	x0, [x19, #1120]

zy_gripper_node:	file format elf64-littleaarch64

Disassembly of section .text:

000000000002a8e0 <ZyGripperNode::~ZyGripperNode()>:
   2a9a0:      	cbz	x0, 0x2a9a8 <ZyGripperNode::~ZyGripperNode()+0xc8>
   2a9a4:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a9a8:      	ldr	x0, [x19, #1104]
   2a9ac:      	cbz	x0, 0x2a9b4 <ZyGripperNode::~ZyGripperNode()+0xd4>
   2a9b0:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a9b4:      	ldr	x0, [x19, #1088]
   2a9b8:      	cbz	x0, 0x2a9c0 <ZyGripperNode::~ZyGripperNode()+0xe0>
   2a9bc:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a9c0:      	ldr	x0, [x19, #1072]
   2a9c4:      	cbz	x0, 0x2a9cc <ZyGripperNode::~ZyGripperNode()+0xec>
   2a9c8:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a9cc:      	adrp	x0, 0x76000 <rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void> >::~SubscriptionOptionsWithAllocator()+0x3c>
   2a9d0:      	ldr	x0, [x0, #3864]
   2a9d4:      	ldr	x2, [sp, #24]
   2a9d8:      	ldr	x1, [x0]
   2a9dc:      	subs	x2, x2, x1
   2a9e0:      	mov	x1, #0
   2a9e4:      	b.ne	0x2aab0 <ZyGripperNode::~ZyGripperNode()+0x1d0>
   2a9e8:      	mov	x0, x19
   2a9ec:      	ldp	x29, x30, [sp, #32]
   2a9f0:      	ldp	x19, x20, [sp, #48]
   2a9f4:      	ldp	x21, x22, [sp, #64]
   2a9f8:      	add	sp, sp, #80
   2a9fc:      	b	0x14a50 <$x+0x150>    ; rclcpp::Node::~Node()
   2aa00:      	fmov	s4, #1.00000000
   2aa04:      	movi	v2.2s, #0
   2aa08:      	ldr	s0, [x21, #8]
   2aa0c:      	fmov	s1, #0.50000000
   2aa10:      	fmov	s3, s4
   2aa14:      	mov	x0, x21
   2aa18:      	mov	x20, sp
   2aa1c:      	bl	0x4e014 <zy_channel_send>
   2aa20:      	adrp	x0, 0x55000 <rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void> >::~SubscriptionOptionsWithAllocator()+0xc>
   2aa24:      	ldr	q0, [x0, #4064]
   2aa28:      	str	q0, [sp]
   2aa2c:      	b	0x2aa40 <ZyGripperNode::~ZyGripperNode()+0x160>
   2aa30:      	bl	0x152e0 <$x+0x9e0>    ; __errno_location@GLIBC_2.17
   2aa34:      	ldr	w0, [x0]
   2aa38:      	cmp	w0, #4
   2aa3c:      	b.ne	0x2a938 <ZyGripperNode::~ZyGripperNode()+0x58>
   2aa40:      	mov	x1, x20
   2aa44:      	mov	x0, x20
   2aa48:      	bl	0x14f70 <$x+0x670>    ; nanosleep@GLIBC_2.17
   2aa4c:      	cmn	w0, #1
   2aa50:      	b.eq	0x2aa30 <ZyGripperNode::~ZyGripperNode()+0x150>
   2aa54:      	b	0x2a938 <ZyGripperNode::~ZyGripperNode()+0x58>
   2aa58:      	fmov	s4, #1.00000000
   2aa5c:      	movi	v2.2s, #0
   2aa60:      	ldr	s0, [x22, #8]
   2aa64:      	fmov	s1, #0.50000000
   2aa68:      	fmov	s3, s4
   2aa6c:      	mov	x0, x22
   2aa70:      	mov	x20, sp
   2aa74:      	bl	0x4e014 <zy_channel_send>
   2aa78:      	adrp	x0, 0x55000 <rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void> >::~SubscriptionOptionsWithAllocator()+0x64>
   2aa7c:      	ldr	q0, [x0, #4064]
   2aa80:      	str	q0, [sp]
   2aa84:      	b	0x2aa98 <ZyGripperNode::~ZyGripperNode()+0x1b8>
   2aa88:      	bl	0x152e0 <$x+0x9e0>    ; __errno_location@GLIBC_2.17
   2aa8c:      	ldr	w0, [x0]
   2aa90:      	cmp	w0, #4
   2aa94:      	b.ne	0x2a930 <ZyGripperNode::~ZyGripperNode()+0x50>
   2aa98:      	mov	x1, x20
   2aa9c:      	mov	x0, x20
   2aaa0:      	bl	0x14f70 <$x+0x670>    ; nanosleep@GLIBC_2.17
   2aaa4:      	cmn	w0, #1
   2aaa8:      	b.eq	0x2aa88 <ZyGripperNode::~ZyGripperNode()+0x1a8>
   2aaac:      	b	0x2a930 <ZyGripperNode::~ZyGripperNode()+0x50>
   2aab0:      	bl	0x14b20 <$x+0x220>    ; __stack_chk_fail@GLIBC_2.17
