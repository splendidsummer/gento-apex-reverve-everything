# ApexCanBridgeNode::read_ids(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)

root/opt/kernelmind/apex_tool/install/lib/apex_can_bridge/apex_can_bridge_node:	file format elf64-littleaarch64

Disassembly of section .text:

000000000002f910 <ApexCanBridgeNode::read_ids(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>:
   2f910:	sub    sp, sp, #336
   2f914:	adrp   x2, 0x68000
   2f918:	stp    x29, x30, [sp, #240]
   2f91c:	add    x29, sp, #240
   2f920:	ldr    x2, [x2, #3864]	// GOT 0x68f18 -> __stack_chk_guard
   2f924:	stp    x19, x20, [sp, #256]
   2f928:	mov    x19, x0
   2f92c:	stp    x21, x22, [sp, #272]
   2f930:	mov    x20, x8
   2f934:	mov    x22, x1
   2f938:	stp    x23, x24, [sp, #288]
   2f93c:	add    x24, sp, #72
   2f940:	str    d8, [sp, #320]
   2f944:	ldr    x0, [x2]
   2f948:	str    x0, [sp, #232]
   2f94c:	mov    x0, #0
   2f950:	mov    x0, x24
   2f954:	stp    xzr, xzr, [sp, #16]
   2f958:	str    xzr, [sp, #32]
   2f95c:	bl     0x155a0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   2f960:	add    x23, sp, #16
   2f964:	mov    x0, x19
   2f968:	mov    x2, x23
   2f96c:	add    x8, sp, #48
   2f970:	mov    x3, x24
   2f974:	mov    x1, x22
   2f978:	mov    w4, #0
   2f97c:	bl     0x25ab0 <auto rclcpp::Node::declare_parameter<std::vector<long, std::allocator<long> > >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::vector<long, std::allocator<long> > const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool)>
   2f980:	ldr    x0, [sp, #208]
   2f984:	stp    x25, x26, [sp, #304]
   2f988:	cbz    x0, 0x2f998 <ApexCanBridgeNode::read_ids(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x88>
   2f98c:	ldr    x1, [sp, #224]
   2f990:	sub    x1, x1, x0
   2f994:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   2f998:	ldr    x0, [sp, #184]
   2f99c:	cbz    x0, 0x2f9ac <ApexCanBridgeNode::read_ids(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x9c>
   2f9a0:	ldr    x1, [sp, #200]
   2f9a4:	sub    x1, x1, x0
   2f9a8:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   2f9ac:	ldr    x0, [sp, #144]
   2f9b0:	add    x1, sp, #160
   2f9b4:	cmp    x0, x1
   2f9b8:	b.eq   0x2f9c8 <ApexCanBridgeNode::read_ids(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0xb8>
   2f9bc:	ldr    x1, [sp, #160]
   2f9c0:	add    x1, x1, #1
   2f9c4:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   2f9c8:	ldr    x0, [sp, #112]
   2f9cc:	add    x1, sp, #128
   2f9d0:	cmp    x0, x1
   2f9d4:	b.eq   0x2f9e4 <ApexCanBridgeNode::read_ids(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0xd4>
   2f9d8:	ldr    x1, [sp, #128]
   2f9dc:	add    x1, x1, #1
   2f9e0:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   2f9e4:	ldr    x0, [sp, #72]
   2f9e8:	add    x25, sp, #88
   2f9ec:	cmp    x0, x25
   2f9f0:	b.eq   0x2fa00 <ApexCanBridgeNode::read_ids(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0xf0>
   2f9f4:	ldr    x1, [sp, #88]
   2f9f8:	add    x1, x1, #1
   2f9fc:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   2fa00:	ldr    x0, [sp, #16]
   2fa04:	cbz    x0, 0x2fa14 <ApexCanBridgeNode::read_ids(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x104>
   2fa08:	ldr    x1, [sp, #32]
   2fa0c:	sub    x1, x1, x0
   2fa10:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   2fa14:	ldp    x19, x21, [sp, #48]
   2fa18:	stp    xzr, xzr, [x20]
   2fa1c:	str    xzr, [x20, #16]
   2fa20:	sub    x0, x21, x19
   2fa24:	asr    x1, x0, #3
   2fa28:	tbnz   x0, #63, 0x2fb50 <ApexCanBridgeNode::read_ids(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x240>
   2fa2c:	cbnz   x1, 0x2fae0 <ApexCanBridgeNode::read_ids(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x1d0>
   2fa30:	cmp    x21, x19
   2fa34:	b.eq   0x2fa8c <ApexCanBridgeNode::read_ids(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x17c>
   2fa38:	mov    x26, #536870911
   2fa3c:	b      0x2fa54 <ApexCanBridgeNode::read_ids(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x144>
   2fa40:	str    w0, [x1], #4
   2fa44:	add    x19, x19, #8
   2fa48:	str    x1, [x20, #8]
   2fa4c:	cmp    x21, x19
   2fa50:	b.eq   0x2fa88 <ApexCanBridgeNode::read_ids(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x178>
   2fa54:	ldr    x0, [x19]
   2fa58:	cmp    x0, x26
   2fa5c:	b.hi   0x2fb84 <ApexCanBridgeNode::read_ids(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x274>
   2fa60:	ldp    x1, x2, [x20, #8]
   2fa64:	str    w0, [sp, #16]
   2fa68:	cmp    x1, x2
   2fa6c:	b.ne   0x2fa40 <ApexCanBridgeNode::read_ids(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x130>
   2fa70:	mov    x2, x23
   2fa74:	mov    x0, x20
   2fa78:	bl     0x2f7e0 <void std::vector<unsigned int, std::allocator<unsigned int> >::_M_realloc_insert<unsigned int>(__gnu_cxx::__normal_iterator<unsigned int*, std::vector<unsigned int, std::allocator<unsigned int> > >, unsigned int&&)>
   2fa7c:	add    x19, x19, #8
   2fa80:	cmp    x21, x19
   2fa84:	b.ne   0x2fa54 <ApexCanBridgeNode::read_ids(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x144>
   2fa88:	ldr    x19, [sp, #48]
   2fa8c:	cbz    x19, 0x2faa0 <ApexCanBridgeNode::read_ids(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x190>
   2fa90:	ldr    x1, [sp, #64]
   2fa94:	mov    x0, x19
   2fa98:	sub    x1, x1, x19
   2fa9c:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   2faa0:	adrp   x0, 0x68000
   2faa4:	ldr    x0, [x0, #3864]	// GOT 0x68f18 -> __stack_chk_guard
   2faa8:	ldr    x2, [sp, #232]
   2faac:	ldr    x1, [x0]
   2fab0:	subs   x2, x2, x1
   2fab4:	mov    x1, #0
   2fab8:	b.ne   0x2fb5c <ApexCanBridgeNode::read_ids(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x24c>
   2fabc:	mov    x0, x20
   2fac0:	ldr    d8, [sp, #320]
   2fac4:	ldp    x29, x30, [sp, #240]
   2fac8:	ldp    x19, x20, [sp, #256]
   2facc:	ldp    x21, x22, [sp, #272]
   2fad0:	ldp    x23, x24, [sp, #288]
   2fad4:	ldp    x25, x26, [sp, #304]
   2fad8:	add    sp, sp, #336
   2fadc:	ret    
   2fae0:	lsl    x21, x1, #2
   2fae4:	mov    x0, x21
   2fae8:	bl     0x131c0 <operator new(unsigned long)@plt>
   2faec:	fmov   d8, x0
   2faf0:	ldp    x19, x2, [x20]
   2faf4:	dup    v0.2d, v8.d[0]
   2faf8:	sub    x2, x2, x19
   2fafc:	str    q0, [sp]
   2fb00:	cmp    x2, #0
   2fb04:	b.gt   0x2fb28 <ApexCanBridgeNode::read_ids(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x218>
   2fb08:	cbnz   x19, 0x2fb44 <ApexCanBridgeNode::read_ids(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x234>
   2fb0c:	fmov   x0, d8
   2fb10:	ldr    q0, [sp]
   2fb14:	add    x0, x0, x21
   2fb18:	str    x0, [x20, #16]
   2fb1c:	str    q0, [x20]
   2fb20:	ldp    x19, x21, [sp, #48]
   2fb24:	b      0x2fa30 <ApexCanBridgeNode::read_ids(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x120>
   2fb28:	mov    x1, x19
   2fb2c:	bl     0x13370 <memmove@plt>
   2fb30:	ldr    x1, [x20, #16]
   2fb34:	sub    x1, x1, x19
   2fb38:	mov    x0, x19
   2fb3c:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   2fb40:	b      0x2fb0c <ApexCanBridgeNode::read_ids(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x1fc>
   2fb44:	ldr    x1, [x20, #16]
   2fb48:	sub    x1, x1, x19
   2fb4c:	b      0x2fb38 <ApexCanBridgeNode::read_ids(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x228>
   2fb50:	adrp   x0, 0x45000
   2fb54:	add    x0, x0, #848	// 0x45350 "vector::reserve"
   2fb58:	bl     0x12e20 <std::__throw_length_error(char const*)@plt>
   2fb5c:	bl     0x12c80 <__stack_chk_fail@plt>
   2fb60:	mov    x19, x0
   2fb64:	ldr    x0, [sp, #16]
   2fb68:	stp    x25, x26, [sp, #304]
   2fb6c:	ldr    x1, [sp, #32]
   2fb70:	sub    x1, x1, x0
   2fb74:	cbz    x0, 0x2fb7c <ApexCanBridgeNode::read_ids(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x26c>
   2fb78:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   2fb7c:	mov    x0, x19
   2fb80:	bl     0x13770 <_Unwind_Resume@plt>
   2fb84:	mov    x0, #16
   2fb88:	bl     0x12e00 <__cxa_allocate_exception@plt>
   2fb8c:	mov    x1, x22
   2fb90:	mov    x21, x0
   2fb94:	mov    x8, x24
   2fb98:	adrp   x0, 0x45000
   2fb9c:	add    x0, x0, #864	// 0x45360 "CAN whitelist ID out of range: "
   2fba0:	bl     0x24eb0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(char const*, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   2fba4:	mov    x1, x24
   2fba8:	mov    x0, x21
   2fbac:	bl     0x13660 <std::runtime_error::runtime_error(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@plt>
   2fbb0:	ldr    x0, [sp, #72]
   2fbb4:	cmp    x0, x25
   2fbb8:	b.eq   0x2fbc8 <ApexCanBridgeNode::read_ids(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x2b8>
   2fbbc:	ldr    x1, [sp, #88]
   2fbc0:	add    x1, x1, #1
   2fbc4:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   2fbc8:	adrp   x2, 0x68000
   2fbcc:	adrp   x1, 0x68000
   2fbd0:	mov    x0, x21
   2fbd4:	ldr    x2, [x2, #3936]	// GOT 0x68f60 -> std::runtime_error::~runtime_error()
   2fbd8:	ldr    x1, [x1, #4072]	// GOT 0x68fe8 -> typeinfo for std::runtime_error
   2fbdc:	bl     0x13710 <__cxa_throw@plt>
   2fbe0:	ldr    x2, [sp, #72]
   2fbe4:	mov    x19, x0
   2fbe8:	cmp    x2, x25
   2fbec:	b.ne   0x2fc2c <ApexCanBridgeNode::read_ids(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x31c>
   2fbf0:	mov    x0, x21
   2fbf4:	bl     0x12f60 <__cxa_free_exception@plt>
   2fbf8:	ldr    x0, [x20]
   2fbfc:	ldr    x1, [x20, #16]
   2fc00:	sub    x1, x1, x0
   2fc04:	cbz    x0, 0x2fc0c <ApexCanBridgeNode::read_ids(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x2fc>
   2fc08:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   2fc0c:	ldr    x0, [sp, #48]
   2fc10:	ldr    x1, [sp, #64]
   2fc14:	sub    x1, x1, x0
   2fc18:	cbz    x0, 0x2fb7c <ApexCanBridgeNode::read_ids(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x26c>
   2fc1c:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   2fc20:	b      0x2fb7c <ApexCanBridgeNode::read_ids(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x26c>
   2fc24:	mov    x19, x0
   2fc28:	b      0x2fbf0 <ApexCanBridgeNode::read_ids(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x2e0>
   2fc2c:	ldr    x1, [sp, #88]
   2fc30:	mov    x0, x2
   2fc34:	add    x1, x1, #1
   2fc38:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   2fc3c:	b      0x2fbf0 <ApexCanBridgeNode::read_ids(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x2e0>
   2fc40:	mov    x19, x0
   2fc44:	b      0x2fbf8 <ApexCanBridgeNode::read_ids(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x2e8>
   2fc48:	mov    x19, x0
   2fc4c:	mov    x0, x24
   2fc50:	bl     0x241d0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   2fc54:	b      0x2fb64 <ApexCanBridgeNode::read_ids(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x254>
