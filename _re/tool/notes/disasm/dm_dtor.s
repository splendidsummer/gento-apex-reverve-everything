
root/opt/kernelmind/apex_tool/install/lib/dm_gripper_py/dm_motor_test:	file format elf64-littleaarch64

Disassembly of section .text:

000000000002a800 <DmGripperNode::~DmGripperNode()>:
   2a800:	stp    x29, x30, [sp, #-48]!
   2a804:	adrp   x1, 0x75000
   2a808:	add    x1, x1, #3432	// 0x75d68 .data.rel.ro
   2a80c:	mov    x29, sp
   2a810:	stp    x19, x20, [sp, #16]
   2a814:	mov    x19, x0
   2a818:	add    x20, x0, #924
   2a81c:	str    x21, [sp, #32]
   2a820:	add    x21, x0, #896
   2a824:	ldrb   w0, [x0, #1048]
   2a828:	str    x1, [x19]
   2a82c:	cbnz   w0, 0x2a8e0 <DmGripperNode::~DmGripperNode()+0xe0>
   2a830:	mov    x0, x21
   2a834:	bl     0x4f980 <dm_channel_close>
   2a838:	mov    x0, x20
   2a83c:	bl     0x4f980 <dm_channel_close>
   2a840:	ldr    x20, [x19, #1192]
   2a844:	cbz    x20, 0x2a86c <DmGripperNode::~DmGripperNode()+0x6c>
   2a848:	adrp   x21, 0x78000
   2a84c:	ldr    x0, [x21, #3960]	// GOT 0x78f78 -> __libc_single_threaded
   2a850:	ldrb   w0, [x0]
   2a854:	cbz    w0, 0x2a940 <DmGripperNode::~DmGripperNode()+0x140>
   2a858:	ldr    w0, [x20, #8]
   2a85c:	sub    w1, w0, #1
   2a860:	str    w1, [x20, #8]
   2a864:	cmp    w0, #1
   2a868:	b.eq   0x2a8fc <DmGripperNode::~DmGripperNode()+0xfc>
   2a86c:	ldr    x0, [x19, #1176]
   2a870:	cbz    x0, 0x2a878 <DmGripperNode::~DmGripperNode()+0x78>
   2a874:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a878:	ldr    x0, [x19, #1160]
   2a87c:	cbz    x0, 0x2a884 <DmGripperNode::~DmGripperNode()+0x84>
   2a880:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a884:	ldr    x0, [x19, #1144]
   2a888:	cbz    x0, 0x2a890 <DmGripperNode::~DmGripperNode()+0x90>
   2a88c:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a890:	ldr    x0, [x19, #1128]
   2a894:	cbz    x0, 0x2a89c <DmGripperNode::~DmGripperNode()+0x9c>
   2a898:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a89c:	ldr    x0, [x19, #1112]
   2a8a0:	cbz    x0, 0x2a8a8 <DmGripperNode::~DmGripperNode()+0xa8>
   2a8a4:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a8a8:	ldr    x0, [x19, #1096]
   2a8ac:	cbz    x0, 0x2a8b4 <DmGripperNode::~DmGripperNode()+0xb4>
   2a8b0:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a8b4:	ldr    x0, [x19, #1080]
   2a8b8:	cbz    x0, 0x2a8c0 <DmGripperNode::~DmGripperNode()+0xc0>
   2a8bc:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a8c0:	ldr    x0, [x19, #1064]
   2a8c4:	cbz    x0, 0x2a8cc <DmGripperNode::~DmGripperNode()+0xcc>
   2a8c8:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a8cc:	mov    x0, x19
   2a8d0:	ldp    x19, x20, [sp, #16]
   2a8d4:	ldr    x21, [sp, #32]
   2a8d8:	ldp    x29, x30, [sp], #48
   2a8dc:	b      0x14a80 <rclcpp::Node::~Node()@plt>
   2a8e0:	mov    x0, x21
   2a8e4:	mov    w1, #-3
   2a8e8:	bl     0x4fa74 <dm_channel_send_command>
   2a8ec:	mov    x0, x20
   2a8f0:	mov    w1, #-3
   2a8f4:	bl     0x4fa74 <dm_channel_send_command>
   2a8f8:	b      0x2a830 <DmGripperNode::~DmGripperNode()+0x30>
   2a8fc:	ldr    x1, [x20]
   2a900:	mov    x0, x20
   2a904:	ldr    x1, [x1, #16]
   2a908:	blr    x1
   2a90c:	ldr    x21, [x21, #3960]
   2a910:	ldrb   w0, [x21]
   2a914:	cbz    w0, 0x2a950 <DmGripperNode::~DmGripperNode()+0x150>
   2a918:	ldr    w0, [x20, #12]
   2a91c:	sub    w1, w0, #1
   2a920:	str    w1, [x20, #12]
   2a924:	cmp    w0, #1
   2a928:	b.ne   0x2a86c <DmGripperNode::~DmGripperNode()+0x6c>
   2a92c:	ldr    x1, [x20]
   2a930:	mov    x0, x20
   2a934:	ldr    x1, [x1, #24]
   2a938:	blr    x1
   2a93c:	b      0x2a86c <DmGripperNode::~DmGripperNode()+0x6c>
   2a940:	add    x1, x20, #8
   2a944:	mov    w0, #-1
   2a948:	bl     0x4fca0 <__aarch64_ldadd4_acq_rel>
   2a94c:	b      0x2a864 <DmGripperNode::~DmGripperNode()+0x64>
   2a950:	add    x1, x20, #12
   2a954:	mov    w0, #-1
   2a958:	bl     0x4fca0 <__aarch64_ldadd4_acq_rel>
   2a95c:	b      0x2a924 <DmGripperNode::~DmGripperNode()+0x124>

root/opt/kernelmind/apex_tool/install/lib/dm_gripper_py/dm_motor_test:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000032d10 <DmGripperNode::~DmGripperNode()>:
   32d10:	stp    x29, x30, [sp, #-48]!
   32d14:	adrp   x1, 0x75000
   32d18:	add    x1, x1, #3432	// 0x75d68 .data.rel.ro
   32d1c:	mov    x29, sp
   32d20:	stp    x19, x20, [sp, #16]
   32d24:	mov    x19, x0
   32d28:	add    x20, x0, #924
   32d2c:	str    x21, [sp, #32]
   32d30:	add    x21, x0, #896
   32d34:	ldrb   w0, [x0, #1048]
   32d38:	str    x1, [x19]
   32d3c:	cbnz   w0, 0x32dfc <DmGripperNode::~DmGripperNode()+0xec>
   32d40:	mov    x0, x21
   32d44:	bl     0x4f980 <dm_channel_close>
   32d48:	mov    x0, x20
   32d4c:	bl     0x4f980 <dm_channel_close>
   32d50:	ldr    x0, [x19, #1192]
   32d54:	cbz    x0, 0x32d5c <DmGripperNode::~DmGripperNode()+0x4c>
   32d58:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   32d5c:	ldr    x0, [x19, #1176]
   32d60:	cbz    x0, 0x32d68 <DmGripperNode::~DmGripperNode()+0x58>
   32d64:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   32d68:	ldr    x0, [x19, #1160]
   32d6c:	cbz    x0, 0x32d74 <DmGripperNode::~DmGripperNode()+0x64>
   32d70:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   32d74:	ldr    x0, [x19, #1144]
   32d78:	cbz    x0, 0x32d80 <DmGripperNode::~DmGripperNode()+0x70>
   32d7c:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   32d80:	ldr    x0, [x19, #1128]
   32d84:	cbz    x0, 0x32d8c <DmGripperNode::~DmGripperNode()+0x7c>
   32d88:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   32d8c:	ldr    x0, [x19, #1112]
   32d90:	cbz    x0, 0x32d98 <DmGripperNode::~DmGripperNode()+0x88>
   32d94:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   32d98:	ldr    x0, [x19, #1096]
   32d9c:	cbz    x0, 0x32da4 <DmGripperNode::~DmGripperNode()+0x94>
   32da0:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   32da4:	ldr    x0, [x19, #1080]
   32da8:	cbz    x0, 0x32db0 <DmGripperNode::~DmGripperNode()+0xa0>
   32dac:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   32db0:	ldr    x20, [x19, #1064]
   32db4:	cbz    x20, 0x32ddc <DmGripperNode::~DmGripperNode()+0xcc>
   32db8:	adrp   x21, 0x78000
   32dbc:	ldr    x0, [x21, #3960]	// GOT 0x78f78 -> __libc_single_threaded
   32dc0:	ldrb   w0, [x0]
   32dc4:	cbz    w0, 0x32e5c <DmGripperNode::~DmGripperNode()+0x14c>
   32dc8:	ldr    w0, [x20, #8]
   32dcc:	sub    w1, w0, #1
   32dd0:	str    w1, [x20, #8]
   32dd4:	cmp    w0, #1
   32dd8:	b.eq   0x32e18 <DmGripperNode::~DmGripperNode()+0x108>
   32ddc:	mov    x0, x19
   32de0:	bl     0x14a80 <rclcpp::Node::~Node()@plt>
   32de4:	mov    x0, x19
   32de8:	mov    x1, #1200
   32dec:	ldp    x19, x20, [sp, #16]
   32df0:	ldr    x21, [sp, #32]
   32df4:	ldp    x29, x30, [sp], #48
   32df8:	b      0x15160 <operator delete(void*, unsigned long)@plt>
   32dfc:	mov    x0, x21
   32e00:	mov    w1, #-3
   32e04:	bl     0x4fa74 <dm_channel_send_command>
   32e08:	mov    x0, x20
   32e0c:	mov    w1, #-3
   32e10:	bl     0x4fa74 <dm_channel_send_command>
   32e14:	b      0x32d40 <DmGripperNode::~DmGripperNode()+0x30>
   32e18:	ldr    x1, [x20]
   32e1c:	mov    x0, x20
   32e20:	ldr    x1, [x1, #16]
   32e24:	blr    x1
   32e28:	ldr    x21, [x21, #3960]
   32e2c:	ldrb   w0, [x21]
   32e30:	cbz    w0, 0x32e6c <DmGripperNode::~DmGripperNode()+0x15c>
   32e34:	ldr    w0, [x20, #12]
   32e38:	sub    w1, w0, #1
   32e3c:	str    w1, [x20, #12]
   32e40:	cmp    w0, #1
   32e44:	b.ne   0x32ddc <DmGripperNode::~DmGripperNode()+0xcc>
   32e48:	ldr    x1, [x20]
   32e4c:	mov    x0, x20
   32e50:	ldr    x1, [x1, #24]
   32e54:	blr    x1
   32e58:	b      0x32ddc <DmGripperNode::~DmGripperNode()+0xcc>
   32e5c:	add    x1, x20, #8
   32e60:	mov    w0, #-1
   32e64:	bl     0x4fca0 <__aarch64_ldadd4_acq_rel>
   32e68:	b      0x32dd4 <DmGripperNode::~DmGripperNode()+0xc4>
   32e6c:	add    x1, x20, #12
   32e70:	mov    w0, #-1
   32e74:	bl     0x4fca0 <__aarch64_ldadd4_acq_rel>
   32e78:	b      0x32e40 <DmGripperNode::~DmGripperNode()+0x130>
