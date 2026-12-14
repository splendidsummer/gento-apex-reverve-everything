# ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)

root/opt/kernelmind/apex_tool/install/lib/apex_can_bridge/apex_can_bridge_node:	file format elf64-littleaarch64

Disassembly of section .text:

000000000002fc60 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>:
   2fc60:	stp    x29, x30, [sp, #-96]!
   2fc64:	mov    x29, sp
   2fc68:	stp    x19, x20, [sp, #16]
   2fc6c:	stp    x21, x22, [sp, #32]
   2fc70:	stp    x23, x24, [sp, #48]
   2fc74:	stp    x25, x26, [sp, #64]
   2fc78:	stp    x27, x28, [sp, #80]
   2fc7c:	sub    sp, sp, #2224
   2fc80:	str    xzr, [sp, #1024]
   2fc84:	adrp   x2, 0x68000
   2fc88:	add    x24, x8, #32
   2fc8c:	add    x3, x8, #16
   2fc90:	ldr    x2, [x2, #3864]	// GOT 0x68f18 -> __stack_chk_guard
   2fc94:	add    x28, x8, #48
   2fc98:	movi   v0.4s, #0
   2fc9c:	mov    x23, x0
   2fca0:	ldr    x4, [x2]
   2fca4:	str    x4, [sp, #2216]
   2fca8:	mov    x4, #0
   2fcac:	adrp   x2, 0x4a000
   2fcb0:	stp    x3, xzr, [x8]
   2fcb4:	mov    x19, x8
   2fcb8:	mov    x0, x8
   2fcbc:	ldr    q1, [x2, #2608]	// 0x4aa30 q 40420f0000000000404b4c0000000000
   2fcc0:	strb   wzr, [x8, #16]
   2fcc4:	str    x28, [x8, #32]
   2fcc8:	add    x2, x8, #72
   2fccc:	str    xzr, [x24, #8]
   2fcd0:	mov    x21, x1
   2fcd4:	strb   wzr, [x8, #48]
   2fcd8:	str    xzr, [x8, #64]
   2fcdc:	stp    q1, q0, [x2]
   2fce0:	stp    q0, q0, [x2, #32]
   2fce4:	bl     0x12e30 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_assign(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@plt>
   2fce8:	add    x3, sp, #120
   2fcec:	ldp    x1, x2, [x21]
   2fcf0:	add    x27, sp, #104
   2fcf4:	mov    x0, x27
   2fcf8:	str    x3, [sp, #8]
   2fcfc:	str    x3, [sp, #104]
   2fd00:	add    x2, x1, x2
   2fd04:	bl     0x154b0 <void std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_construct<char*>(char*, char*, std::forward_iterator_tag) (.constprop.0)>
   2fd08:	ldr    x1, [sp, #112]
   2fd0c:	mov    x0, #4611686018427387903
   2fd10:	sub    x0, x0, x1
   2fd14:	cmp    x0, #9
   2fd18:	b.ls   0x30578 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x918>
   2fd1c:	adrp   x1, 0x45000
   2fd20:	mov    x0, x27
   2fd24:	add    x1, x1, #912	// 0x45390 ".interface"
   2fd28:	mov    x2, #10
   2fd2c:	bl     0x12c40 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_append(char const*, unsigned long)@plt>
   2fd30:	mov    x0, x21
   2fd34:	adrp   x1, 0x45000
   2fd38:	add    x1, x1, #928	// 0x453a0 "left"
   2fd3c:	bl     0x12bd0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::compare(char const*) const@plt>
   2fd40:	adrp   x2, 0x45000
   2fd44:	cmp    w0, #0
   2fd48:	add    x2, x2, #904	// 0x45388 "vcan1"
   2fd4c:	add    x22, sp, #168
   2fd50:	adrp   x1, 0x45000
   2fd54:	add    x1, x1, #896	// 0x45380 "vcan0"
   2fd58:	mov    x0, x22
   2fd5c:	csel   x1, x1, x2, eq
   2fd60:	bl     0x156e4 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   2fd64:	add    x20, sp, #1192
   2fd68:	mov    x0, x20
   2fd6c:	bl     0x155a0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   2fd70:	add    x25, sp, #136
   2fd74:	mov    x3, x20
   2fd78:	mov    x8, x25
   2fd7c:	mov    x2, x22
   2fd80:	mov    x1, x27
   2fd84:	mov    x0, x23
   2fd88:	mov    w4, #0
   2fd8c:	bl     0x258a0 <auto rclcpp::Node::declare_parameter<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool)>
   2fd90:	ldp    x1, x2, [sp, #136]
   2fd94:	add    x26, sp, #152
   2fd98:	ldr    x0, [x19, #32]
   2fd9c:	cmp    x1, x26
   2fda0:	b.eq   0x3044c <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x7ec>
   2fda4:	ldr    x3, [sp, #152]
   2fda8:	cmp    x28, x0
   2fdac:	b.eq   0x302a8 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x648>
   2fdb0:	ldr    x4, [x24, #16]
   2fdb4:	str    x1, [x19, #32]
   2fdb8:	stp    x2, x3, [x24, #8]
   2fdbc:	cbz    x0, 0x302b0 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x650>
   2fdc0:	str    x0, [sp, #136]
   2fdc4:	str    x4, [sp, #152]
   2fdc8:	str    xzr, [sp, #144]
   2fdcc:	strb   wzr, [x0]
   2fdd0:	ldr    x0, [sp, #136]
   2fdd4:	cmp    x0, x26
   2fdd8:	b.eq   0x2fde8 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x188>
   2fddc:	ldr    x1, [sp, #152]
   2fde0:	add    x1, x1, #1
   2fde4:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   2fde8:	mov    x0, x20
   2fdec:	bl     0x241d0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   2fdf0:	ldr    x0, [sp, #168]
   2fdf4:	add    x24, sp, #184
   2fdf8:	cmp    x0, x24
   2fdfc:	b.eq   0x2fe0c <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x1ac>
   2fe00:	ldr    x1, [sp, #184]
   2fe04:	add    x1, x1, #1
   2fe08:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   2fe0c:	ldr    x1, [sp, #8]
   2fe10:	ldr    x0, [sp, #104]
   2fe14:	cmp    x0, x1
   2fe18:	b.eq   0x2fe28 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x1c8>
   2fe1c:	ldr    x1, [sp, #120]
   2fe20:	add    x1, x1, #1
   2fe24:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   2fe28:	ldp    x1, x2, [x21]
   2fe2c:	mov    x0, x25
   2fe30:	str    x26, [sp, #136]
   2fe34:	add    x2, x1, x2
   2fe38:	bl     0x154b0 <void std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_construct<char*>(char*, char*, std::forward_iterator_tag) (.constprop.0)>
   2fe3c:	ldr    x1, [sp, #144]
   2fe40:	mov    x0, #4611686018427387903
   2fe44:	sub    x0, x0, x1
   2fe48:	cmp    x0, #4
   2fe4c:	b.ls   0x30560 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x900>
   2fe50:	adrp   x1, 0x45000
   2fe54:	mov    x0, x25
   2fe58:	add    x1, x1, #936	// 0x453a8 ".mode"
   2fe5c:	mov    x2, #5
   2fe60:	bl     0x12c40 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_append(char const*, unsigned long)@plt>
   2fe64:	adrp   x1, 0x44000
   2fe68:	mov    x0, x22
   2fe6c:	add    x1, x1, #4032	// 0x44fc0 "classic"
   2fe70:	bl     0x156e4 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   2fe74:	mov    x0, x20
   2fe78:	bl     0x155a0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   2fe7c:	add    x28, sp, #72
   2fe80:	mov    x3, x20
   2fe84:	mov    x8, x28
   2fe88:	mov    x2, x22
   2fe8c:	mov    x1, x25
   2fe90:	mov    x0, x23
   2fe94:	mov    w4, #0
   2fe98:	bl     0x258a0 <auto rclcpp::Node::declare_parameter<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool)>
   2fe9c:	mov    x0, x20
   2fea0:	bl     0x241d0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   2fea4:	ldr    x0, [sp, #168]
   2fea8:	cmp    x0, x24
   2feac:	b.eq   0x2febc <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x25c>
   2feb0:	ldr    x1, [sp, #184]
   2feb4:	add    x1, x1, #1
   2feb8:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   2febc:	ldr    x0, [sp, #136]
   2fec0:	cmp    x0, x26
   2fec4:	b.eq   0x2fed4 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x274>
   2fec8:	ldr    x1, [sp, #152]
   2fecc:	add    x1, x1, #1
   2fed0:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   2fed4:	ldp    x1, x2, [x21]
   2fed8:	mov    x0, x25
   2fedc:	str    x26, [sp, #136]
   2fee0:	add    x2, x1, x2
   2fee4:	bl     0x154b0 <void std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_construct<char*>(char*, char*, std::forward_iterator_tag) (.constprop.0)>
   2fee8:	ldr    x1, [sp, #144]
   2feec:	mov    x0, #4611686018427387903
   2fef0:	sub    x0, x0, x1
   2fef4:	cmp    x0, #10
   2fef8:	b.ls   0x3056c <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x90c>
   2fefc:	adrp   x1, 0x45000
   2ff00:	mov    x0, x25
   2ff04:	add    x1, x1, #944	// 0x453b0 ".frame_type"
   2ff08:	mov    x2, #11
   2ff0c:	bl     0x12c40 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_append(char const*, unsigned long)@plt>
   2ff10:	adrp   x1, 0x45000
   2ff14:	mov    x0, x22
   2ff18:	add    x1, x1, #768	// 0x45300 "standard"
   2ff1c:	bl     0x156e4 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   2ff20:	mov    x0, x20
   2ff24:	bl     0x155a0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   2ff28:	mov    x8, x27
   2ff2c:	mov    x1, x25
   2ff30:	mov    x3, x20
   2ff34:	mov    x2, x22
   2ff38:	mov    x0, x23
   2ff3c:	mov    w4, #0
   2ff40:	bl     0x258a0 <auto rclcpp::Node::declare_parameter<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool)>
   2ff44:	mov    x0, x20
   2ff48:	bl     0x241d0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   2ff4c:	ldr    x0, [sp, #168]
   2ff50:	cmp    x0, x24
   2ff54:	b.eq   0x2ff64 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x304>
   2ff58:	ldr    x1, [sp, #184]
   2ff5c:	add    x1, x1, #1
   2ff60:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   2ff64:	ldr    x0, [sp, #136]
   2ff68:	cmp    x0, x26
   2ff6c:	b.eq   0x2ff7c <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x31c>
   2ff70:	ldr    x1, [sp, #152]
   2ff74:	add    x1, x1, #1
   2ff78:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   2ff7c:	ldp    x1, x2, [x21]
   2ff80:	mov    x0, x22
   2ff84:	str    x24, [sp, #168]
   2ff88:	add    x2, x1, x2
   2ff8c:	bl     0x154b0 <void std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_construct<char*>(char*, char*, std::forward_iterator_tag) (.constprop.0)>
   2ff90:	ldr    x1, [sp, #176]
   2ff94:	mov    x0, #4611686018427387903
   2ff98:	sub    x0, x0, x1
   2ff9c:	cmp    x0, #15
   2ffa0:	b.ls   0x30584 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x924>
   2ffa4:	adrp   x1, 0x45000
   2ffa8:	mov    x0, x22
   2ffac:	add    x1, x1, #960	// 0x453c0 ".nominal_bitrate"
   2ffb0:	mov    x2, #16
   2ffb4:	bl     0x12c40 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_append(char const*, unsigned long)@plt>
   2ffb8:	mov    x0, x20
   2ffbc:	bl     0x155a0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   2ffc0:	mov    x2, #16960
   2ffc4:	mov    x3, x20
   2ffc8:	mov    x1, x22
   2ffcc:	mov    x0, x23
   2ffd0:	mov    w4, #0
   2ffd4:	movk   x2, #15, lsl #16
   2ffd8:	bl     0x25d20 <auto rclcpp::Node::declare_parameter<long>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, long const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   2ffdc:	str    x0, [x19, #72]
   2ffe0:	mov    x0, x20
   2ffe4:	bl     0x241d0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   2ffe8:	ldr    x0, [sp, #168]
   2ffec:	cmp    x0, x24
   2fff0:	b.eq   0x30000 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x3a0>
   2fff4:	ldr    x1, [sp, #184]
   2fff8:	add    x1, x1, #1
   2fffc:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   30000:	ldp    x1, x2, [x21]
   30004:	mov    x0, x22
   30008:	str    x24, [sp, #168]
   3000c:	add    x2, x1, x2
   30010:	bl     0x154b0 <void std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_construct<char*>(char*, char*, std::forward_iterator_tag) (.constprop.0)>
   30014:	ldr    x1, [sp, #176]
   30018:	mov    x0, #4611686018427387903
   3001c:	sub    x0, x0, x1
   30020:	cmp    x0, #12
   30024:	b.ls   0x30590 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x930>
   30028:	adrp   x1, 0x45000
   3002c:	mov    x0, x22
   30030:	add    x1, x1, #984	// 0x453d8 ".data_bitrate"
   30034:	mov    x2, #13
   30038:	bl     0x12c40 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_append(char const*, unsigned long)@plt>
   3003c:	mov    x0, x20
   30040:	bl     0x155a0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   30044:	mov    x2, #19264
   30048:	mov    x3, x20
   3004c:	mov    x1, x22
   30050:	mov    x0, x23
   30054:	mov    w4, #0
   30058:	movk   x2, #76, lsl #16
   3005c:	bl     0x25d20 <auto rclcpp::Node::declare_parameter<long>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, long const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   30060:	str    x0, [x19, #80]
   30064:	mov    x0, x20
   30068:	bl     0x241d0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   3006c:	ldr    x0, [sp, #168]
   30070:	cmp    x0, x24
   30074:	b.eq   0x30084 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x424>
   30078:	ldr    x1, [sp, #184]
   3007c:	add    x1, x1, #1
   30080:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   30084:	ldp    x1, x2, [x21]
   30088:	add    x24, sp, #1208
   3008c:	mov    x0, x20
   30090:	str    x24, [sp, #1192]
   30094:	add    x2, x1, x2
   30098:	bl     0x154b0 <void std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_construct<char*>(char*, char*, std::forward_iterator_tag) (.constprop.0)>
   3009c:	ldr    x1, [sp, #1200]
   300a0:	mov    x0, #4611686018427387903
   300a4:	sub    x0, x0, x1
   300a8:	cmp    x0, #12
   300ac:	b.ls   0x3059c <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x93c>
   300b0:	adrp   x1, 0x45000
   300b4:	mov    x0, x20
   300b8:	add    x1, x1, #1000	// 0x453e8 ".tx_whitelist"
   300bc:	mov    x2, #13
   300c0:	bl     0x12c40 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_append(char const*, unsigned long)@plt>
   300c4:	add    x8, sp, #16
   300c8:	mov    x1, x20
   300cc:	mov    x0, x23
   300d0:	bl     0x2f910 <ApexCanBridgeNode::read_ids(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   300d4:	ldr    q0, [sp, #16]
   300d8:	stp    xzr, xzr, [sp, #16]
   300dc:	ldr    x0, [x19, #88]
   300e0:	stur   q0, [x19, #88]
   300e4:	ldr    x3, [sp, #32]
   300e8:	str    xzr, [sp, #32]
   300ec:	ldr    x1, [x19, #104]
   300f0:	str    x3, [x19, #104]
   300f4:	cbz    x0, 0x30114 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x4b4>
   300f8:	sub    x1, x1, x0
   300fc:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   30100:	ldr    x0, [sp, #16]
   30104:	ldr    x1, [sp, #32]
   30108:	sub    x1, x1, x0
   3010c:	cbz    x0, 0x30114 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x4b4>
   30110:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   30114:	ldr    x0, [sp, #1192]
   30118:	cmp    x0, x24
   3011c:	b.eq   0x3012c <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x4cc>
   30120:	ldr    x1, [sp, #1208]
   30124:	add    x1, x1, #1
   30128:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   3012c:	ldp    x1, x2, [x21]
   30130:	mov    x0, x20
   30134:	str    x24, [sp, #1192]
   30138:	add    x2, x1, x2
   3013c:	bl     0x154b0 <void std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_construct<char*>(char*, char*, std::forward_iterator_tag) (.constprop.0)>
   30140:	ldr    x1, [sp, #1200]
   30144:	mov    x0, #4611686018427387903
   30148:	sub    x0, x0, x1
   3014c:	cmp    x0, #12
   30150:	b.ls   0x30554 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x8f4>
   30154:	adrp   x1, 0x45000
   30158:	mov    x0, x20
   3015c:	add    x1, x1, #1016	// 0x453f8 ".rx_whitelist"
   30160:	mov    x2, #13
   30164:	bl     0x12c40 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_append(char const*, unsigned long)@plt>
   30168:	add    x25, sp, #48
   3016c:	mov    x0, x23
   30170:	mov    x8, x25
   30174:	mov    x1, x20
   30178:	bl     0x2f910 <ApexCanBridgeNode::read_ids(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   3017c:	ldr    q0, [sp, #48]
   30180:	stp    xzr, xzr, [sp, #48]
   30184:	ldr    x0, [x19, #112]
   30188:	str    q0, [x19, #112]
   3018c:	ldr    x3, [sp, #64]
   30190:	str    xzr, [sp, #64]
   30194:	ldr    x1, [x19, #128]
   30198:	str    x3, [x19, #128]
   3019c:	cbz    x0, 0x301bc <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x55c>
   301a0:	sub    x1, x1, x0
   301a4:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   301a8:	ldr    x0, [sp, #48]
   301ac:	ldr    x1, [sp, #64]
   301b0:	sub    x1, x1, x0
   301b4:	cbz    x0, 0x301bc <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x55c>
   301b8:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   301bc:	ldr    x0, [sp, #1192]
   301c0:	cmp    x0, x24
   301c4:	b.eq   0x301d4 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x574>
   301c8:	ldr    x1, [sp, #1208]
   301cc:	add    x1, x1, #1
   301d0:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   301d4:	adrp   x0, 0x44000
   301d8:	add    x1, x0, #4032	// 0x44fc0 "classic"
   301dc:	mov    x0, x28
   301e0:	bl     0x12bd0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::compare(char const*) const@plt>
   301e4:	mov    w23, w0
   301e8:	cbnz   w0, 0x302c0 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x660>
   301ec:	adrp   x0, 0x45000
   301f0:	add    x1, x0, #768	// 0x45300 "standard"
   301f4:	mov    x0, x27
   301f8:	bl     0x12bd0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::compare(char const*) const@plt>
   301fc:	cbnz   w0, 0x30490 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x830>
   30200:	ldr    x1, [x19, #72]
   30204:	stp    w23, w0, [x19, #64]
   30208:	cmp    x1, #0
   3020c:	b.le   0x30604 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x9a4>
   30210:	ldr    x0, [x19, #80]
   30214:	cmp    x0, #0
   30218:	b.le   0x30604 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x9a4>
   3021c:	cmp    x1, x0
   30220:	eor    w23, w23, #0x1
   30224:	cset   w0, ne
   30228:	tst    w23, w0
   3022c:	b.ne   0x30370 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x710>
   30230:	ldr    x1, [sp, #8]
   30234:	ldr    x0, [sp, #104]
   30238:	cmp    x0, x1
   3023c:	b.eq   0x3024c <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x5ec>
   30240:	ldr    x1, [sp, #120]
   30244:	add    x1, x1, #1
   30248:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   3024c:	ldr    x0, [sp, #72]
   30250:	add    x1, sp, #88
   30254:	cmp    x0, x1
   30258:	b.eq   0x30268 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x608>
   3025c:	ldr    x1, [sp, #88]
   30260:	add    x1, x1, #1
   30264:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   30268:	adrp   x0, 0x68000
   3026c:	ldr    x0, [x0, #3864]	// GOT 0x68f18 -> __stack_chk_guard
   30270:	ldr    x2, [sp, #2216]
   30274:	ldr    x1, [x0]
   30278:	subs   x2, x2, x1
   3027c:	mov    x1, #0
   30280:	b.ne   0x30550 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x8f0>
   30284:	add    sp, sp, #2224
   30288:	mov    x0, x19
   3028c:	ldp    x19, x20, [sp, #16]
   30290:	ldp    x21, x22, [sp, #32]
   30294:	ldp    x23, x24, [sp, #48]
   30298:	ldp    x25, x26, [sp, #64]
   3029c:	ldp    x27, x28, [sp, #80]
   302a0:	ldp    x29, x30, [sp], #96
   302a4:      	ret
   302a8:	str    x1, [x19, #32]
   302ac:	stp    x2, x3, [x24, #8]
   302b0:	str    x26, [sp, #136]
   302b4:	add    x26, sp, #152
   302b8:	mov    x0, x26
   302bc:	b      0x2fdc8 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x168>
   302c0:	adrp   x1, 0x44000
   302c4:	mov    x0, x28
   302c8:	add    x1, x1, #4024	// 0x44fb8 "fd"
   302cc:	bl     0x12bd0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::compare(char const*) const@plt>
   302d0:	cbz    w0, 0x30478 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x818>
   302d4:	adrp   x0, 0x45000
   302d8:	add    x1, x0, #768	// 0x45300 "standard"
   302dc:	mov    x0, x27
   302e0:	bl     0x12bd0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::compare(char const*) const@plt>
   302e4:	cbz    w0, 0x30314 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x6b4>
   302e8:	adrp   x1, 0x45000
   302ec:	mov    x0, x27
   302f0:	add    x1, x1, #744	// 0x452e8 "extended"
   302f4:	bl     0x12bd0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::compare(char const*) const@plt>
   302f8:	cbz    w0, 0x30314 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x6b4>
   302fc:	mov    w26, #0
   30300:	adrp   x1, 0x45000
   30304:	mov    x0, x27
   30308:	add    x1, x1, #760	// 0x452f8 "both"
   3030c:	bl     0x12bd0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::compare(char const*) const@plt>
   30310:	cbz    w0, 0x304b4 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x854>
   30314:	mov    x0, #16
   30318:	bl     0x12e00 <__cxa_allocate_exception@plt>
   3031c:	mov    x1, x21
   30320:	mov    x8, x20
   30324:	mov    x21, x0
   30328:	adrp   x0, 0x45000
   3032c:	add    x0, x0, #1032	// 0x45408 "invalid CAN mode or frame_type for "
   30330:	bl     0x24eb0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(char const*, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   30334:	mov    x1, x20
   30338:	mov    x0, x21
   3033c:	bl     0x13660 <std::runtime_error::runtime_error(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@plt>
   30340:	ldr    x0, [sp, #1192]
   30344:	cmp    x0, x24
   30348:	b.eq   0x30358 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x6f8>
   3034c:	ldr    x1, [sp, #1208]
   30350:	add    x1, x1, #1
   30354:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   30358:	adrp   x2, 0x68000
   3035c:	adrp   x1, 0x68000
   30360:	mov    x0, x21
   30364:	ldr    x2, [x2, #3936]	// GOT 0x68f60 -> std::runtime_error::~runtime_error()
   30368:	ldr    x1, [x1, #4072]	// GOT 0x68fe8 -> typeinfo for std::runtime_error
   3036c:	bl     0x13710 <__cxa_throw@plt>
   30370:	adrp   x0, 0x68000
   30374:	ldr    x0, [x0, #3856]	// GOT 0x68f10 -> g_rcutils_logging_initialized
   30378:	ldrb   w0, [x0]
   3037c:	cbz    w0, 0x304d4 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x874>
   30380:	adrp   x22, 0x45000
   30384:	mov    x0, x20
   30388:	add    x1, x22, #1224	// 0x454c8 "apex_can_bridge_node"
   3038c:	bl     0x156e4 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   30390:	mov    x8, x25
   30394:	mov    x0, x20
   30398:	bl     0x12da0 <rclcpp::get_logger(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@plt>
   3039c:	ldr    x0, [sp, #48]
   303a0:	cbz    x0, 0x303a8 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x748>
   303a4:	ldr    x0, [x0]
   303a8:	mov    w1, #30
   303ac:	bl     0x130d0 <rcutils_logging_logger_is_enabled_for@plt>
   303b0:	ldr    x1, [sp, #56]
   303b4:	and    w21, w0, #0xff
   303b8:	cbz    x1, 0x303c4 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x764>
   303bc:	mov    x0, x1
   303c0:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   303c4:	ldr    x0, [sp, #1192]
   303c8:	cmp    x0, x24
   303cc:	b.eq   0x303dc <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x77c>
   303d0:	ldr    x1, [sp, #1208]
   303d4:	add    x1, x1, #1
   303d8:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   303dc:	cbz    w21, 0x30230 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x5d0>
   303e0:	add    x1, x22, #1224	// 0x454c8 "apex_can_bridge_node"
   303e4:	mov    x0, x20
   303e8:	bl     0x156e4 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   303ec:	mov    x8, x25
   303f0:	mov    x0, x20
   303f4:	bl     0x12da0 <rclcpp::get_logger(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@plt>
   303f8:	ldr    x2, [sp, #48]
   303fc:	cbz    x2, 0x30404 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x7a4>
   30400:	ldr    x2, [x2]
   30404:	adrp   x0, 0x69000
   30408:	ldr    x4, [x19]
   3040c:	add    x0, x0, #472	// 0x691d8 .data
   30410:	adrp   x3, 0x45000
   30414:	add    x0, x0, #144
   30418:	add    x3, x3, #1248	// 0x454e0 "%s uses classic CAN; data_bitrate is ignored"
   3041c:	mov    w1, #30
   30420:	bl     0x13220 <rcutils_log@plt>
   30424:	ldr    x0, [sp, #56]
   30428:	cbz    x0, 0x30430 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x7d0>
   3042c:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   30430:	ldr    x0, [sp, #1192]
   30434:	cmp    x0, x24
   30438:	b.eq   0x30230 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x5d0>
   3043c:	ldr    x1, [sp, #1208]
   30440:	add    x1, x1, #1
   30444:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   30448:	b      0x30230 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x5d0>
   3044c:	cbz    x2, 0x30468 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x808>
   30450:	cmp    x2, #1
   30454:	b.eq   0x304c0 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x860>
   30458:	mov    x1, x26
   3045c:	bl     0x12af0 <memcpy@plt>
   30460:	ldr    x0, [x19, #32]
   30464:	ldr    x2, [sp, #144]
   30468:	str    x2, [x24, #8]
   3046c:	strb   wzr, [x0, x2]
   30470:	ldr    x0, [sp, #136]
   30474:	b      0x2fdc8 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x168>
   30478:	adrp   x0, 0x45000
   3047c:	mov    w23, #1
   30480:	add    x1, x0, #768	// 0x45300 "standard"
   30484:	mov    x0, x27
   30488:	bl     0x12bd0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::compare(char const*) const@plt>
   3048c:	cbz    w0, 0x30200 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x5a0>
   30490:	mov    x0, x27
   30494:	adrp   x1, 0x45000
   30498:	add    x1, x1, #744	// 0x452e8 "extended"
   3049c:	bl     0x12bd0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::compare(char const*) const@plt>
   304a0:	mov    w1, w0
   304a4:	mov    w0, #1
   304a8:	mov    w26, w0
   304ac:	cbz    w1, 0x30200 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x5a0>
   304b0:	b      0x30300 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x6a0>
   304b4:	mov    w0, #2
   304b8:	cbnz   w26, 0x30200 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x5a0>
   304bc:	b      0x30314 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x6b4>
   304c0:	ldrb   w1, [sp, #152]
   304c4:	strb   w1, [x0]
   304c8:	ldr    x0, [x19, #32]
   304cc:	ldr    x2, [sp, #144]
   304d0:	b      0x30468 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x808>
   304d4:	bl     0x12c30 <rcutils_logging_initialize@plt>
   304d8:	cbz    w0, 0x30380 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x720>
   304dc:	adrp   x21, 0x68000
   304e0:	adrp   x0, 0x45000
   304e4:	mov    x2, #117
   304e8:	add    x0, x0, #1104	// 0x45450 "[rcutils|/src/Apex_Tools/native_ws/src/apex_can_bridge/src/apex_can_bridge_node.cpp:403] error initializing logging: "
   304ec:	ldr    x3, [x21, #4048]	// GOT 0x68fd0 -> stderr
   304f0:	mov    x1, #1
   304f4:	ldr    x3, [x3]
   304f8:	bl     0x13760 <fwrite@plt>
   304fc:	mov    x8, x20
   30500:	bl     0x12f00 <rcutils_get_error_string@plt>
   30504:	mov    x8, x22
   30508:	bl     0x12f00 <rcutils_get_error_string@plt>
   3050c:	mov    x0, x22
   30510:	bl     0x12c20 <strlen@plt>
   30514:	ldr    x3, [x21, #4048]	// GOT 0x68fd0 -> stderr
   30518:	mov    x2, x0
   3051c:	mov    x1, #1
   30520:	mov    x0, x20
   30524:	ldr    x3, [x3]
   30528:	bl     0x13760 <fwrite@plt>
   3052c:	ldr    x21, [x21, #4048]	// GOT 0x68fd0 -> stderr
   30530:	adrp   x0, 0x44000
   30534:	mov    x2, #1
   30538:	add    x0, x0, #1664	// 0x44680 "\n"
   3053c:	mov    x1, x2
   30540:	ldr    x3, [x21]
   30544:	bl     0x13760 <fwrite@plt>
   30548:	bl     0x131f0 <rcutils_reset_error@plt>
   3054c:	b      0x30380 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x720>
   30550:	bl     0x12c80 <__stack_chk_fail@plt>
   30554:	adrp   x0, 0x44000
   30558:	add    x0, x0, #2712	// 0x44a98 "basic_string::append"
   3055c:	bl     0x12e20 <std::__throw_length_error(char const*)@plt>
   30560:	adrp   x0, 0x44000
   30564:	add    x0, x0, #2712	// 0x44a98 "basic_string::append"
   30568:	bl     0x12e20 <std::__throw_length_error(char const*)@plt>
   3056c:	adrp   x0, 0x44000
   30570:	add    x0, x0, #2712	// 0x44a98 "basic_string::append"
   30574:	bl     0x12e20 <std::__throw_length_error(char const*)@plt>
   30578:	adrp   x0, 0x44000
   3057c:	add    x0, x0, #2712	// 0x44a98 "basic_string::append"
   30580:	bl     0x12e20 <std::__throw_length_error(char const*)@plt>
   30584:	adrp   x0, 0x44000
   30588:	add    x0, x0, #2712	// 0x44a98 "basic_string::append"
   3058c:	bl     0x12e20 <std::__throw_length_error(char const*)@plt>
   30590:	adrp   x0, 0x44000
   30594:	add    x0, x0, #2712	// 0x44a98 "basic_string::append"
   30598:	bl     0x12e20 <std::__throw_length_error(char const*)@plt>
   3059c:	adrp   x0, 0x44000
   305a0:	add    x0, x0, #2712	// 0x44a98 "basic_string::append"
   305a4:	bl     0x12e20 <std::__throw_length_error(char const*)@plt>
   305a8:	ldr    x2, [sp, #1192]
   305ac:	mov    x20, x0
   305b0:	cmp    x2, x24
   305b4:	b.eq   0x305c8 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x968>
   305b8:	ldr    x1, [sp, #1208]
   305bc:	mov    x0, x2
   305c0:	add    x1, x1, #1
   305c4:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   305c8:	ldr    x1, [sp, #8]
   305cc:	ldr    x0, [sp, #104]
   305d0:	cmp    x0, x1
   305d4:	b.eq   0x305e4 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x984>
   305d8:	ldr    x1, [sp, #120]
   305dc:	add    x1, x1, #1
   305e0:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   305e4:	ldr    x0, [sp, #72]
   305e8:	add    x1, sp, #88
   305ec:	cmp    x0, x1
   305f0:	b.eq   0x30724 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0xac4>
   305f4:	ldr    x1, [sp, #88]
   305f8:	add    x1, x1, #1
   305fc:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   30600:	b      0x30724 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0xac4>
   30604:	mov    x0, #16
   30608:	bl     0x12e00 <__cxa_allocate_exception@plt>
   3060c:	adrp   x1, 0x45000
   30610:	mov    x21, x0
   30614:	add    x1, x1, #1072	// 0x45430 "CAN bitrates must be positive"
   30618:	bl     0x12d10 <std::runtime_error::runtime_error(char const*)@plt>
   3061c:	adrp   x2, 0x68000
   30620:	adrp   x1, 0x68000
   30624:	mov    x0, x21
   30628:	ldr    x2, [x2, #3936]	// GOT 0x68f60 -> std::runtime_error::~runtime_error()
   3062c:	ldr    x1, [x1, #4072]	// GOT 0x68fe8 -> typeinfo for std::runtime_error
   30630:	bl     0x13710 <__cxa_throw@plt>
   30634:	mov    x1, x0
   30638:	mov    x0, x20
   3063c:	mov    x20, x1
   30640:	bl     0x241d0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   30644:	ldr    x0, [sp, #168]
   30648:	cmp    x0, x24
   3064c:	b.eq   0x3065c <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x9fc>
   30650:	ldr    x1, [sp, #184]
   30654:	add    x1, x1, #1
   30658:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   3065c:	ldr    x0, [sp, #136]
   30660:	cmp    x0, x26
   30664:	b.eq   0x30724 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0xac4>
   30668:	ldr    x1, [sp, #152]
   3066c:	add    x1, x1, #1
   30670:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   30674:	b      0x30724 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0xac4>
   30678:	mov    x20, x0
   3067c:	mov    x0, x21
   30680:	bl     0x12f60 <__cxa_free_exception@plt>
   30684:	b      0x305c8 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x968>
   30688:	mov    x20, x0
   3068c:	b      0x3067c <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0xa1c>
   30690:	mov    x20, x0
   30694:	b      0x30724 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0xac4>
   30698:	ldr    x2, [sp, #136]
   3069c:	mov    x20, x0
   306a0:	cmp    x2, x26
   306a4:	b.eq   0x305e4 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x984>
   306a8:	ldr    x1, [sp, #152]
   306ac:	mov    x0, x2
   306b0:	add    x1, x1, #1
   306b4:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   306b8:	b      0x305e4 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x984>
   306bc:	mov    x20, x0
   306c0:	ldr    x0, [sp, #136]
   306c4:	cmp    x0, x26
   306c8:	b.eq   0x305e4 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x984>
   306cc:	ldr    x1, [sp, #152]
   306d0:	add    x1, x1, #1
   306d4:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   306d8:	b      0x305e4 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x984>
   306dc:	ldr    x2, [sp, #168]
   306e0:	mov    x20, x0
   306e4:	cmp    x2, x24
   306e8:	b.eq   0x305c8 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x968>
   306ec:	ldr    x1, [sp, #184]
   306f0:	mov    x0, x2
   306f4:	add    x1, x1, #1
   306f8:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   306fc:	b      0x305c8 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x968>
   30700:	b      0x305a8 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x948>
   30704:	mov    x20, x0
   30708:	ldr    x1, [sp, #8]
   3070c:	ldr    x0, [sp, #104]
   30710:	cmp    x0, x1
   30714:	b.eq   0x30724 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0xac4>
   30718:	ldr    x1, [sp, #120]
   3071c:	add    x1, x1, #1
   30720:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   30724:	mov    x0, x19
   30728:	bl     0x15190 <(anonymous namespace)::ChannelConfig::~ChannelConfig()>
   3072c:	mov    x0, x20
   30730:	bl     0x13770 <_Unwind_Resume@plt>
   30734:	mov    x20, x0
   30738:	b      0x30788 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0xb28>
   3073c:	mov    x1, x0
   30740:	mov    x0, x20
   30744:	mov    x20, x1
   30748:	bl     0x241d0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   3074c:	ldr    x0, [sp, #168]
   30750:	add    x1, sp, #184
   30754:	cmp    x0, x1
   30758:	b.eq   0x30708 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0xaa8>
   3075c:	ldr    x1, [sp, #184]
   30760:	add    x1, x1, #1
   30764:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   30768:	b      0x30708 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0xaa8>
   3076c:	mov    x20, x0
   30770:	b      0x3074c <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0xaec>
   30774:	ldr    x1, [sp, #56]
   30778:	mov    x20, x0
   3077c:	cbz    x1, 0x30788 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0xb28>
   30780:	mov    x0, x1
   30784:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   30788:	ldr    x0, [sp, #1192]
   3078c:	cmp    x0, x24
   30790:	b.eq   0x305c8 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x968>
   30794:	ldr    x1, [sp, #1208]
   30798:	add    x1, x1, #1
   3079c:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   307a0:	b      0x305c8 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x968>
   307a4:	mov    x20, x0
   307a8:	ldr    x0, [sp, #8]
   307ac:	ldr    x2, [sp, #104]
   307b0:	cmp    x2, x0
   307b4:	b.eq   0x30724 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0xac4>
   307b8:	ldr    x1, [sp, #120]
   307bc:	mov    x0, x2
   307c0:	add    x1, x1, #1
   307c4:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   307c8:	b      0x30724 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0xac4>
   307cc:	b      0x30774 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0xb14>
   307d0:	mov    x20, x0
   307d4:	b      0x30788 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0xb28>
   307d8:	ldr    x2, [sp, #1192]
   307dc:	mov    x20, x0
   307e0:	cmp    x2, x24
   307e4:	b.eq   0x3067c <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0xa1c>
   307e8:	ldr    x1, [sp, #1208]
   307ec:	mov    x0, x2
   307f0:	add    x1, x1, #1
   307f4:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   307f8:	b      0x3067c <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0xa1c>
   307fc:	mov    x1, x0
   30800:	mov    x0, x20
   30804:	mov    x20, x1
   30808:	bl     0x241d0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   3080c:	ldr    x0, [sp, #168]
   30810:	cmp    x0, x24
   30814:	b.eq   0x305c8 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x968>
   30818:	ldr    x1, [sp, #184]
   3081c:	add    x1, x1, #1
   30820:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   30824:	b      0x305c8 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x968>
   30828:	b      0x305a8 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x948>
   3082c:	mov    x20, x0
   30830:	b      0x3080c <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0xbac>
   30834:	mov    x20, x0
   30838:	b      0x305c8 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x968>
   3083c:	mov    x20, x0
   30840:	b      0x3080c <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0xbac>
   30844:	b      0x307fc <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0xb9c>
   30848:	b      0x306dc <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0xa7c>
   3084c:	mov    x20, x0
   30850:	b      0x30864 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0xc04>
   30854:	mov    x1, x0
   30858:	mov    x0, x20
   3085c:	mov    x20, x1
   30860:	bl     0x241d0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   30864:	ldr    x0, [sp, #168]
   30868:	cmp    x0, x24
   3086c:	b.eq   0x306c0 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0xa60>
   30870:	ldr    x1, [sp, #184]
   30874:	add    x1, x1, #1
   30878:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   3087c:	b      0x306c0 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0xa60>
   30880:	mov    x20, x0
   30884:	b      0x305e4 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x984>
   30888:	b      0x305a8 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x948>
   3088c:	mov    x20, x0
   30890:	b      0x30644 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x9e4>
   30894:	ldr    x2, [sp, #136]
   30898:	mov    x20, x0
   3089c:	cmp    x2, x26
   308a0:	b.eq   0x30724 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0xac4>
   308a4:	ldr    x1, [sp, #152]
   308a8:	mov    x0, x2
   308ac:	add    x1, x1, #1
   308b0:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   308b4:	b      0x30724 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0xac4>
   308b8:	mov    x20, x0
   308bc:	b      0x3065c <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x9fc>
