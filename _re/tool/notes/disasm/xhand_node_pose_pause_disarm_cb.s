
xhand_node:	file format elf64-littleaarch64

Disassembly of section .text:

000000000002fce0 <XhandNode::pose_param(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>:
   2fce0:      	sub	sp, sp, #288
   2fce4:      	adrp	x2, 0x8d000 <XhandNode::pose_param(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x17c>
   2fce8:      	stp	x29, x30, [sp, #224]
   2fcec:      	add	x29, sp, #224
   2fcf0:      	ldr	x2, [x2, #4048]
   2fcf4:      	stp	x19, x20, [sp, #240]
   2fcf8:      	mov	x19, x8
   2fcfc:      	stp	x21, x22, [sp, #256]
   2fd00:      	add	x22, sp, #56
   2fd04:      	mov	x21, x0
   2fd08:      	ldr	x0, [x2]
   2fd0c:      	str	x0, [sp, #216]
   2fd10:      	mov	x0, #0
   2fd14:      	mov	x20, x1
   2fd18:      	mov	x0, x22
   2fd1c:      	stp	xzr, xzr, [sp]
   2fd20:      	str	xzr, [sp, #16]
   2fd24:      	bl	0x1afc0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   2fd28:      	mov	x0, x21
   2fd2c:      	add	x8, sp, #32
   2fd30:      	mov	x3, x22
   2fd34:      	mov	x2, sp
   2fd38:      	mov	x1, x20
   2fd3c:      	mov	w4, #0
   2fd40:      	bl	0x2fa70 <auto rclcpp::Node::declare_parameter<std::vector<double, std::allocator<double> > >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::vector<double, std::allocator<double> > const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool)>
   2fd44:      	ldr	x0, [sp, #192]
   2fd48:      	cbz	x0, 0x2fd58 <XhandNode::pose_param(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x78>
   2fd4c:      	ldr	x1, [sp, #208]
   2fd50:      	sub	x1, x1, x0
   2fd54:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2fd58:      	ldr	x0, [sp, #168]
   2fd5c:      	cbz	x0, 0x2fd6c <XhandNode::pose_param(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x8c>
   2fd60:      	ldr	x1, [sp, #184]
   2fd64:      	sub	x1, x1, x0
   2fd68:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2fd6c:      	ldr	x0, [sp, #128]
   2fd70:      	add	x1, sp, #144
   2fd74:      	cmp	x0, x1
   2fd78:      	b.eq	0x2fd88 <XhandNode::pose_param(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0xa8>
   2fd7c:      	ldr	x1, [sp, #144]
   2fd80:      	add	x1, x1, #1
   2fd84:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2fd88:      	ldr	x0, [sp, #96]
   2fd8c:      	add	x1, sp, #112
   2fd90:      	cmp	x0, x1
   2fd94:      	b.eq	0x2fda4 <XhandNode::pose_param(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0xc4>
   2fd98:      	ldr	x1, [sp, #112]
   2fd9c:      	add	x1, x1, #1
   2fda0:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2fda4:      	ldr	x0, [sp, #56]
   2fda8:      	add	x21, sp, #72
   2fdac:      	cmp	x0, x21
   2fdb0:      	b.eq	0x2fdc0 <XhandNode::pose_param(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0xe0>
   2fdb4:      	ldr	x1, [sp, #72]
   2fdb8:      	add	x1, x1, #1
   2fdbc:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2fdc0:      	ldr	x0, [sp]
   2fdc4:      	cbz	x0, 0x2fdd4 <XhandNode::pose_param(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0xf4>
   2fdc8:      	ldr	x1, [sp, #16]
   2fdcc:      	sub	x1, x1, x0
   2fdd0:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2fdd4:      	ldp	x0, x1, [sp, #32]
   2fdd8:      	sub	x1, x1, x0
   2fddc:      	cmp	x1, #96
   2fde0:      	b.ne	0x2fe60 <XhandNode::pose_param(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x180>
   2fde4:      	adrp	x1, 0x6a000 <XhandNode::pose_param(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x1f0>
   2fde8:      	ldp	q6, q5, [x0]
   2fdec:      	ldr	q0, [x1, #1648]
   2fdf0:      	ldp	q4, q3, [x0, #32]
   2fdf4:      	ldp	q2, q1, [x0, #64]
   2fdf8:      	fmul	v6.2d, v6.2d, v0.2d
   2fdfc:      	fmul	v5.2d, v5.2d, v0.2d
   2fe00:      	fmul	v4.2d, v4.2d, v0.2d
   2fe04:      	fmul	v3.2d, v3.2d, v0.2d
   2fe08:      	fmul	v2.2d, v2.2d, v0.2d
   2fe0c:      	fmul	v0.2d, v1.2d, v0.2d
   2fe10:      	stp	q6, q5, [x19]
   2fe14:      	ldr	x1, [sp, #48]
   2fe18:      	stp	q4, q3, [x19, #32]
   2fe1c:      	sub	x1, x1, x0
   2fe20:      	stp	q2, q0, [x19, #64]
   2fe24:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2fe28:      	adrp	x0, 0x8d000 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x10>
   2fe2c:      	ldr	x0, [x0, #4048]
   2fe30:      	ldr	x2, [sp, #216]
   2fe34:      	ldr	x1, [x0]
   2fe38:      	subs	x2, x2, x1
   2fe3c:      	mov	x1, #0
   2fe40:      	b.ne	0x2fe58 <XhandNode::pose_param(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x178>
   2fe44:      	ldp	x29, x30, [sp, #224]
   2fe48:      	ldp	x19, x20, [sp, #240]
   2fe4c:      	ldp	x21, x22, [sp, #256]
   2fe50:      	add	sp, sp, #288
   2fe54:      	ret
   2fe58:      	str	x23, [sp, #272]
   2fe5c:      	bl	0x192d0 <$x+0xf80>    ; __stack_chk_fail@GLIBC_2.17
   2fe60:      	mov	x0, #16
   2fe64:      	str	x23, [sp, #272]
   2fe68:      	bl	0x187f0 <$x+0x4a0>    ; __cxa_allocate_exception@CXXABI_1.3
   2fe6c:      	mov	x23, x0
   2fe70:      	ldp	x1, x2, [x20]
   2fe74:      	mov	x0, x22
   2fe78:      	str	x21, [sp, #56]
   2fe7c:      	add	x2, x1, x2
   2fe80:      	bl	0x1ade0 <void std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_construct<char*>(char*, char*, std::forward_iterator_tag) (.constprop.0)>
   2fe84:      	ldr	x1, [sp, #64]
   2fe88:      	mov	x0, #4611686018427387903
   2fe8c:      	sub	x0, x0, x1
   2fe90:      	cmp	x0, #22
   2fe94:      	b.ls	0x2ff1c <XhandNode::pose_param(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x23c>
   2fe98:      	adrp	x1, 0x61000 <XhandNode::pose_param(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x280>
   2fe9c:      	mov	x0, x22
   2fea0:      	add	x1, x1, #3712    ; 0x61e80 " needs 12 degree values"
   2fea4:      	mov	x2, #23
   2fea8:      	bl	0x18cb0 <$x+0x960>    ; std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_append(char const*, unsigned long)@GLIBCXX_3.4.21
   2feac:      	mov	x1, x22
   2feb0:      	mov	x0, x23
   2feb4:      	bl	0x189f0 <$x+0x6a0>    ; std::invalid_argument::invalid_argument(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@GLIBCXX_3.4.21
   2feb8:      	ldr	x0, [sp, #56]
   2febc:      	cmp	x0, x21
   2fec0:      	b.eq	0x2fed0 <XhandNode::pose_param(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x1f0>
   2fec4:      	ldr	x1, [sp, #72]
   2fec8:      	add	x1, x1, #1
   2fecc:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2fed0:      	adrp	x2, 0x8d000 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0xb8>
   2fed4:      	adrp	x1, 0x8d000 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0xbc>
   2fed8:      	mov	x0, x23
   2fedc:      	ldr	x2, [x2, #3944]
   2fee0:      	ldr	x1, [x1, #3960]
   2fee4:      	bl	0x18a90 <$x+0x740>    ; __cxa_throw@CXXABI_1.3
   2fee8:      	mov	x19, x0
   2feec:      	mov	x0, x22
   2fef0:      	bl	0x2d0c0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   2fef4:      	ldr	x0, [sp]
   2fef8:      	str	x23, [sp, #272]
   2fefc:      	ldr	x1, [sp, #16]
   2ff00:      	sub	x1, x1, x0
   2ff04:      	cbz	x0, 0x2ff0c <XhandNode::pose_param(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x22c>
   2ff08:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2ff0c:      	mov	x0, x19
   2ff10:      	bl	0x18b60 <$x+0x810>    ; _Unwind_Resume@GCC_3.0
   2ff14:      	mov	x19, x0
   2ff18:      	b	0x2fef4 <XhandNode::pose_param(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x214>
   2ff1c:      	adrp	x0, 0x61000 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x54>
   2ff20:      	add	x0, x0, #3328    ; 0x61d00 "basic_string::append"
   2ff24:      	bl	0x18a60 <$x+0x710>    ; std::__throw_length_error(char const*)@GLIBCXX_3.4
   2ff28:      	mov	x1, x0
   2ff2c:      	mov	x0, x23
   2ff30:      	mov	x19, x1
   2ff34:      	bl	0x18ed0 <$x+0xb80>    ; __cxa_free_exception@CXXABI_1.3
   2ff38:      	ldr	x0, [sp, #32]
   2ff3c:      	ldr	x1, [sp, #48]
   2ff40:      	sub	x1, x1, x0
   2ff44:      	cbz	x0, 0x2ff0c <XhandNode::pose_param(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x22c>
   2ff48:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2ff4c:      	b	0x2ff0c <XhandNode::pose_param(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x22c>
   2ff50:      	mov	x19, x0
   2ff54:      	b	0x2ff38 <XhandNode::pose_param(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x258>
   2ff58:      	ldr	x2, [sp, #56]
   2ff5c:      	mov	x19, x0
   2ff60:      	cmp	x2, x21
   2ff64:      	b.eq	0x2ff78 <XhandNode::pose_param(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x298>
   2ff68:      	ldr	x1, [sp, #72]
   2ff6c:      	mov	x0, x2
   2ff70:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   2ff74:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2ff78:      	mov	x1, x19
   2ff7c:      	b	0x2ff2c <XhandNode::pose_param(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x24c>
   2ff80:      	b	0x2ff58 <XhandNode::pose_param(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x278>
   2ff84:      	nop
   2ff88:      	nop
   2ff8c:      	nop

000000000002ff90 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>:
   2ff90:      	sub	sp, sp, #272
   2ff94:      	adrp	x4, 0x8d000 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x17c>
   2ff98:      	stp	x29, x30, [sp, #208]
   2ff9c:      	add	x29, sp, #208
   2ffa0:      	ldr	x4, [x4, #4048]
   2ffa4:      	stp	x19, x20, [sp, #224]
   2ffa8:      	mov	x20, x0
   2ffac:      	stp	x21, x22, [sp, #240]
   2ffb0:      	add	x22, sp, #8
   2ffb4:      	mov	x19, x1
   2ffb8:      	str	x23, [sp, #256]
   2ffbc:      	mov	x21, x2
   2ffc0:      	str	d8, [sp, #264]
   2ffc4:      	and	w23, w3, #0xff
   2ffc8:      	ldr	x0, [x4]
   2ffcc:      	str	x0, [sp, #200]
   2ffd0:      	mov	x0, #0
   2ffd4:      	mov	x0, x22
   2ffd8:      	bl	0x18c60 <$x+0x910>    ; rclcpp::ParameterValue::ParameterValue(double)
   2ffdc:      	mov	w4, w23
   2ffe0:      	mov	x3, x21
   2ffe4:      	mov	x2, x22
   2ffe8:      	mov	x1, x19
   2ffec:      	mov	x0, x20
   2fff0:      	bl	0x19210 <$x+0xec0>    ; rclcpp::Node::declare_parameter(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::ParameterValue const&, rcl_interfaces::msg::Paramete
   2fff4:      	mov	x21, x0
   2fff8:      	ldrb	w0, [x0]
   2fffc:      	cmp	w0, #3
   30000:      	b.ne	0x30118 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x188>
   30004:      	ldp	x19, x20, [sp, #176]
   30008:      	ldr	d8, [x21, #16]
   3000c:      	cmp	x19, x20
   30010:      	b.eq	0x30044 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0xb4>
   30014:      	nop
   30018:      	mov	x1, x19
   3001c:      	ldr	x0, [x1], #16
   30020:      	cmp	x0, x1
   30024:      	b.eq	0x30100 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x170>
   30028:      	ldr	x1, [x19, #16]
   3002c:      	add	x19, x19, #32
   30030:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   30034:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   30038:      	cmp	x20, x19
   3003c:      	b.ne	0x30018 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x88>
   30040:      	ldr	x20, [sp, #176]
   30044:      	cbz	x20, 0x30058 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0xc8>
   30048:      	ldr	x1, [sp, #192]
   3004c:      	mov	x0, x20
   30050:      	sub	x1, x1, x20
   30054:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   30058:      	ldr	x0, [sp, #152]
   3005c:      	cbz	x0, 0x3006c <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0xdc>
   30060:      	ldr	x1, [sp, #168]
   30064:      	sub	x1, x1, x0
   30068:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   3006c:      	ldr	x0, [sp, #128]
   30070:      	cbz	x0, 0x30080 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0xf0>
   30074:      	ldr	x1, [sp, #144]
   30078:      	sub	x1, x1, x0
   3007c:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   30080:      	ldr	x0, [sp, #88]
   30084:      	cbz	x0, 0x30094 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x104>
   30088:      	ldr	x1, [sp, #120]
   3008c:      	sub	x1, x1, x0
   30090:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   30094:      	ldr	x0, [sp, #64]
   30098:      	cbz	x0, 0x300a8 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x118>
   3009c:      	ldr	x1, [sp, #80]
   300a0:      	sub	x1, x1, x0
   300a4:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   300a8:      	ldr	x0, [sp, #32]
   300ac:      	add	x1, sp, #48
   300b0:      	cmp	x0, x1
   300b4:      	b.eq	0x300c4 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x134>
   300b8:      	ldr	x1, [sp, #48]
   300bc:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   300c0:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   300c4:      	adrp	x0, 0x8d000 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x2a8>
   300c8:      	ldr	x0, [x0, #4048]
   300cc:      	ldr	x2, [sp, #200]
   300d0:      	ldr	x1, [x0]
   300d4:      	subs	x2, x2, x1
   300d8:      	mov	x1, #0
   300dc:      	b.ne	0x30114 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x184>
   300e0:      	fmov	d0, d8
   300e4:      	ldr	d8, [sp, #264]
   300e8:      	ldp	x29, x30, [sp, #208]
   300ec:      	ldp	x19, x20, [sp, #224]
   300f0:      	ldp	x21, x22, [sp, #240]
   300f4:      	ldr	x23, [sp, #256]
   300f8:      	add	sp, sp, #272
   300fc:      	ret
   30100:      	add	x19, x19, #32
   30104:      	cmp	x20, x19
   30108:      	b.ne	0x30018 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x88>
   3010c:      	ldr	x20, [sp, #176]
   30110:      	b	0x30044 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0xb4>
   30114:      	bl	0x192d0 <$x+0xf80>    ; __stack_chk_fail@GLIBC_2.17
   30118:      	mov	x0, #16
   3011c:      	bl	0x187f0 <$x+0x4a0>    ; __cxa_allocate_exception@CXXABI_1.3
   30120:      	mov	x23, x0
   30124:      	mov	x0, x21
   30128:      	bl	0x18c90 <$x+0x940>    ; rclcpp::ParameterValue::get_type() const
   3012c:      	mov	w2, w0
   30130:      	mov	w1, #3
   30134:      	mov	x0, x23
   30138:      	bl	0x2d270 <rclcpp::ParameterTypeException::ParameterTypeException(rclcpp::ParameterType, rclcpp::ParameterType)>
   3013c:      	adrp	x2, 0x20000 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x16c>
   30140:      	adrp	x1, 0x8b000 <auto rclcpp::Node::declare_parameter<bool>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, bool const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x5c>
   30144:      	mov	x0, x23
   30148:      	add	x2, x2, #928
   3014c:      	add	x1, x1, #3136    ; 0x8bc40 .data.rel.ro
   30150:      	bl	0x18a90 <$x+0x740>    ; __cxa_throw@CXXABI_1.3
   30154:      	mov	x20, x0
   30158:      	mov	x21, x1
   3015c:      	b	0x301f0 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x260>
   30160:      	mov	x21, x1
   30164:      	cmp	x21, #1
   30168:      	b.ne	0x3020c <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x27c>
   3016c:      	bl	0x18460 <$x+0x110>    ; __cxa_begin_catch@CXXABI_1.3
   30170:      	mov	x21, x0
   30174:      	mov	x0, #16
   30178:      	bl	0x187f0 <$x+0x4a0>    ; __cxa_allocate_exception@CXXABI_1.3
   3017c:      	mov	x20, x0
   30180:      	mov	x0, x21
   30184:      	ldr	x1, [x21]
   30188:      	ldr	x1, [x1, #16]
   3018c:      	blr	x1
   30190:      	mov	x1, x0
   30194:      	mov	x0, x22
   30198:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   3019c:      	mov	x2, x22
   301a0:      	mov	x1, x19
   301a4:      	mov	x0, x20
   301a8:      	bl	0x2f590 <rclcpp::exceptions::InvalidParameterTypeException::InvalidParameterTypeException(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >)>
   301ac:      	ldr	x0, [sp, #8]
   301b0:      	add	x1, sp, #24
   301b4:      	cmp	x0, x1
   301b8:      	b.eq	0x301c8 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x238>
   301bc:      	ldr	x1, [sp, #24]
   301c0:      	add	x1, x1, #1    ; 0x8b001 .data.rel.ro
   301c4:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   301c8:      	adrp	x2, 0x20000 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x1f8>
   301cc:      	adrp	x1, 0x8b000 <auto rclcpp::Node::declare_parameter<bool>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, bool const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0xe8>
   301d0:      	mov	x0, x20
   301d4:      	add	x2, x2, #1008
   301d8:      	add	x1, x1, #2968    ; 0x8bb98 .data.rel.ro
   301dc:      	bl	0x18a90 <$x+0x740>    ; __cxa_throw@CXXABI_1.3
   301e0:      	mov	x20, x0
   301e4:      	mov	x21, x1
   301e8:      	mov	x0, x23
   301ec:      	bl	0x18ed0 <$x+0xb80>    ; __cxa_free_exception@CXXABI_1.3
   301f0:      	mov	x0, x22
   301f4:      	bl	0x2d160 <rcl_interfaces::msg::ParameterValue_<std::allocator<void> >::~ParameterValue_()>
   301f8:      	mov	x0, x20
   301fc:      	b	0x30164 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x1d4>
   30200:      	mov	x19, x0
   30204:      	bl	0x18d30 <$x+0x9e0>    ; __cxa_end_catch@CXXABI_1.3
   30208:      	mov	x0, x19
   3020c:      	bl	0x18b60 <$x+0x810>    ; _Unwind_Resume@GCC_3.0
   30210:      	ldr	x2, [sp, #8]
   30214:      	add	x1, sp, #24
   30218:      	mov	x19, x0
   3021c:      	cmp	x2, x1
   30220:      	b.eq	0x30234 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x2a4>
   30224:      	ldr	x1, [sp, #24]
   30228:      	mov	x0, x2
   3022c:      	add	x1, x1, #1    ; 0x8b001 .data.rel.ro
   30230:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   30234:      	mov	x0, x20
   30238:      	bl	0x18ed0 <$x+0xb80>    ; __cxa_free_exception@CXXABI_1.3
   3023c:      	b	0x30204 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x274>
   30240:      	mov	x19, x0
   30244:      	b	0x30234 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x2a4>
   30248:      	nop
   3024c:      	nop

0000000000030250 <auto rclcpp::Node::declare_parameter<bool>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, bool const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>:
   30250:      	sub	sp, sp, #272
   30254:      	adrp	x5, 0x8d000 <auto rclcpp::Node::declare_parameter<bool>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, bool const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x178>
   30258:      	stp	x29, x30, [sp, #208]
   3025c:      	add	x29, sp, #208
   30260:      	ldr	x5, [x5, #4048]
   30264:      	stp	x19, x20, [sp, #224]
   30268:      	mov	x20, x0
   3026c:      	stp	x21, x22, [sp, #240]
   30270:      	add	x22, sp, #8
   30274:      	mov	x19, x1
   30278:      	str	x23, [sp, #256]
   3027c:      	mov	x21, x3
   30280:      	mov	w1, w2
   30284:      	and	w23, w4, #0xff
   30288:      	ldr	x0, [x5]
   3028c:      	str	x0, [sp, #200]
   30290:      	mov	x0, #0
   30294:      	mov	x0, x22
   30298:      	bl	0x18e70 <$x+0xb20>    ; rclcpp::ParameterValue::ParameterValue(bool)
   3029c:      	mov	w4, w23
   302a0:      	mov	x3, x21
   302a4:      	mov	x2, x22
   302a8:      	mov	x1, x19
   302ac:      	mov	x0, x20
   302b0:      	bl	0x19210 <$x+0xec0>    ; rclcpp::Node::declare_parameter(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::ParameterValue const&, rcl_interfaces::msg::Paramete
   302b4:      	mov	x21, x0
   302b8:      	ldrb	w0, [x0]
   302bc:      	cmp	w0, #1
   302c0:      	b.ne	0x303d4 <auto rclcpp::Node::declare_parameter<bool>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, bool const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x184>
   302c4:      	ldp	x19, x20, [sp, #176]
   302c8:      	ldrb	w21, [x21, #1]
   302cc:      	cmp	x19, x20
   302d0:      	b.eq	0x30304 <auto rclcpp::Node::declare_parameter<bool>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, bool const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0xb4>
   302d4:      	nop
   302d8:      	mov	x1, x19
   302dc:      	ldr	x0, [x1], #16
   302e0:      	cmp	x0, x1
   302e4:      	b.eq	0x303bc <auto rclcpp::Node::declare_parameter<bool>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, bool const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x16c>
   302e8:      	ldr	x1, [x19, #16]
   302ec:      	add	x19, x19, #32
   302f0:      	add	x1, x1, #1    ; 0x8b001 .data.rel.ro
   302f4:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   302f8:      	cmp	x20, x19
   302fc:      	b.ne	0x302d8 <auto rclcpp::Node::declare_parameter<bool>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, bool const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x88>
   30300:      	ldr	x20, [sp, #176]
   30304:      	cbz	x20, 0x30318 <auto rclcpp::Node::declare_parameter<bool>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, bool const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0xc8>
   30308:      	ldr	x1, [sp, #192]
   3030c:      	mov	x0, x20
   30310:      	sub	x1, x1, x20
   30314:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   30318:      	ldr	x0, [sp, #152]
   3031c:      	cbz	x0, 0x3032c <auto rclcpp::Node::declare_parameter<bool>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, bool const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0xdc>
   30320:      	ldr	x1, [sp, #168]
   30324:      	sub	x1, x1, x0
   30328:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   3032c:      	ldr	x0, [sp, #128]
   30330:      	cbz	x0, 0x30340 <auto rclcpp::Node::declare_parameter<bool>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, bool const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0xf0>
   30334:      	ldr	x1, [sp, #144]
   30338:      	sub	x1, x1, x0
   3033c:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   30340:      	ldr	x0, [sp, #88]
   30344:      	cbz	x0, 0x30354 <auto rclcpp::Node::declare_parameter<bool>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, bool const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x104>
   30348:      	ldr	x1, [sp, #120]
   3034c:      	sub	x1, x1, x0
   30350:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   30354:      	ldr	x0, [sp, #64]
   30358:      	cbz	x0, 0x30368 <auto rclcpp::Node::declare_parameter<bool>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, bool const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x118>
   3035c:      	ldr	x1, [sp, #80]
   30360:      	sub	x1, x1, x0
   30364:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   30368:      	ldr	x0, [sp, #32]
   3036c:      	add	x1, sp, #48
   30370:      	cmp	x0, x1
   30374:      	b.eq	0x30384 <auto rclcpp::Node::declare_parameter<bool>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, bool const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x134>
   30378:      	ldr	x1, [sp, #48]
   3037c:      	add	x1, x1, #1    ; 0x8b001 .data.rel.ro
   30380:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   30384:      	adrp	x0, 0x8d000 <auto rclcpp::Node::declare_parameter<bool>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, bool const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x2a8>
   30388:      	ldr	x0, [x0, #4048]
   3038c:      	ldr	x2, [sp, #200]
   30390:      	ldr	x1, [x0]
   30394:      	subs	x2, x2, x1
   30398:      	mov	x1, #0
   3039c:      	b.ne	0x303d0 <auto rclcpp::Node::declare_parameter<bool>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, bool const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x180>
   303a0:      	mov	w0, w21
   303a4:      	ldp	x29, x30, [sp, #208]
   303a8:      	ldp	x19, x20, [sp, #224]
   303ac:      	ldp	x21, x22, [sp, #240]
   303b0:      	ldr	x23, [sp, #256]
   303b4:      	add	sp, sp, #272
   303b8:      	ret
   303bc:      	add	x19, x19, #32
   303c0:      	cmp	x20, x19
   303c4:      	b.ne	0x302d8 <auto rclcpp::Node::declare_parameter<bool>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, bool const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x88>
   303c8:      	ldr	x20, [sp, #176]
   303cc:      	b	0x30304 <auto rclcpp::Node::declare_parameter<bool>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, bool const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0xb4>
   303d0:      	bl	0x192d0 <$x+0xf80>    ; __stack_chk_fail@GLIBC_2.17
   303d4:      	mov	x0, #16
   303d8:      	bl	0x187f0 <$x+0x4a0>    ; __cxa_allocate_exception@CXXABI_1.3
   303dc:      	mov	x23, x0
   303e0:      	mov	x0, x21
   303e4:      	bl	0x18c90 <$x+0x940>    ; rclcpp::ParameterValue::get_type() const
   303e8:      	mov	w2, w0
   303ec:      	mov	w1, #1
   303f0:      	mov	x0, x23
   303f4:      	bl	0x2d270 <rclcpp::ParameterTypeException::ParameterTypeException(rclcpp::ParameterType, rclcpp::ParameterType)>
   303f8:      	adrp	x2, 0x20000 <auto rclcpp::Node::declare_parameter<bool>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, bool const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x168>
   303fc:      	adrp	x1, 0x8b000 <auto rclcpp::Node::declare_parameter<int>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, int const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x58>
   30400:      	mov	x0, x23
   30404:      	add	x2, x2, #928
   30408:      	add	x1, x1, #3136    ; 0x8bc40 .data.rel.ro
   3040c:      	bl	0x18a90 <$x+0x740>    ; __cxa_throw@CXXABI_1.3
   30410:      	mov	x20, x0
   30414:      	mov	x21, x1
   30418:      	b	0x304ac <auto rclcpp::Node::declare_parameter<bool>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, bool const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x25c>
   3041c:      	mov	x21, x1
   30420:      	cmp	x21, #1
   30424:      	b.ne	0x304c8 <auto rclcpp::Node::declare_parameter<bool>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, bool const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x278>
   30428:      	bl	0x18460 <$x+0x110>    ; __cxa_begin_catch@CXXABI_1.3
   3042c:      	mov	x21, x0
   30430:      	mov	x0, #16
   30434:      	bl	0x187f0 <$x+0x4a0>    ; __cxa_allocate_exception@CXXABI_1.3
   30438:      	mov	x20, x0
   3043c:      	mov	x0, x21
   30440:      	ldr	x1, [x21]
   30444:      	ldr	x1, [x1, #16]
   30448:      	blr	x1
   3044c:      	mov	x1, x0
   30450:      	mov	x0, x22
   30454:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   30458:      	mov	x2, x22
   3045c:      	mov	x1, x19
   30460:      	mov	x0, x20
   30464:      	bl	0x2f590 <rclcpp::exceptions::InvalidParameterTypeException::InvalidParameterTypeException(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >)>
   30468:      	ldr	x0, [sp, #8]
   3046c:      	add	x1, sp, #24
   30470:      	cmp	x0, x1
   30474:      	b.eq	0x30484 <auto rclcpp::Node::declare_parameter<bool>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, bool const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x234>
   30478:      	ldr	x1, [sp, #24]
   3047c:      	add	x1, x1, #1    ; 0x8b001 .data.rel.ro
   30480:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   30484:      	adrp	x2, 0x20000 <auto rclcpp::Node::declare_parameter<bool>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, bool const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x1f4>
   30488:      	adrp	x1, 0x8b000 <auto rclcpp::Node::declare_parameter<int>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, int const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0xe4>
   3048c:      	mov	x0, x20
   30490:      	add	x2, x2, #1008
   30494:      	add	x1, x1, #2968    ; 0x8bb98 .data.rel.ro
   30498:      	bl	0x18a90 <$x+0x740>    ; __cxa_throw@CXXABI_1.3
   3049c:      	mov	x20, x0
   304a0:      	mov	x21, x1
   304a4:      	mov	x0, x23
   304a8:      	bl	0x18ed0 <$x+0xb80>    ; __cxa_free_exception@CXXABI_1.3
   304ac:      	mov	x0, x22
   304b0:      	bl	0x2d160 <rcl_interfaces::msg::ParameterValue_<std::allocator<void> >::~ParameterValue_()>
   304b4:      	mov	x0, x20
   304b8:      	b	0x30420 <auto rclcpp::Node::declare_parameter<bool>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, bool const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x1d0>
   304bc:      	mov	x19, x0
   304c0:      	bl	0x18d30 <$x+0x9e0>    ; __cxa_end_catch@CXXABI_1.3
   304c4:      	mov	x0, x19
   304c8:      	bl	0x18b60 <$x+0x810>    ; _Unwind_Resume@GCC_3.0
   304cc:      	ldr	x2, [sp, #8]
   304d0:      	add	x1, sp, #24
   304d4:      	mov	x19, x0
   304d8:      	cmp	x2, x1
   304dc:      	b.eq	0x304f0 <auto rclcpp::Node::declare_parameter<bool>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, bool const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x2a0>
   304e0:      	ldr	x1, [sp, #24]
   304e4:      	mov	x0, x2
   304e8:      	add	x1, x1, #1    ; 0x8b001 .data.rel.ro
   304ec:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   304f0:      	mov	x0, x20
   304f4:      	bl	0x18ed0 <$x+0xb80>    ; __cxa_free_exception@CXXABI_1.3
   304f8:      	b	0x304c0 <auto rclcpp::Node::declare_parameter<bool>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, bool const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x270>
   304fc:      	mov	x19, x0
   30500:      	b	0x304f0 <auto rclcpp::Node::declare_parameter<bool>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, bool const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x2a0>
   30504:      	nop
   30508:      	nop
   3050c:      	nop

0000000000030510 <auto rclcpp::Node::declare_parameter<int>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, int const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>:
   30510:      	sub	sp, sp, #272
   30514:      	adrp	x5, 0x8d000 <auto rclcpp::Node::declare_parameter<int>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, int const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x178>
   30518:      	stp	x29, x30, [sp, #208]
   3051c:      	add	x29, sp, #208
   30520:      	ldr	x5, [x5, #4048]
   30524:      	stp	x19, x20, [sp, #224]
   30528:      	mov	x20, x0
   3052c:      	stp	x21, x22, [sp, #240]
   30530:      	add	x22, sp, #8
   30534:      	mov	x19, x1
   30538:      	str	x23, [sp, #256]
   3053c:      	mov	w1, w2
   30540:      	mov	x21, x3
   30544:      	and	w23, w4, #0xff
   30548:      	ldr	x0, [x5]
   3054c:      	str	x0, [sp, #200]
   30550:      	mov	x0, #0
   30554:      	mov	x0, x22
   30558:      	bl	0x19190 <$x+0xe40>    ; rclcpp::ParameterValue::ParameterValue(int)
   3055c:      	mov	w4, w23
   30560:      	mov	x3, x21
   30564:      	mov	x2, x22
   30568:      	mov	x1, x19
   3056c:      	mov	x0, x20
   30570:      	bl	0x19210 <$x+0xec0>    ; rclcpp::Node::declare_parameter(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::ParameterValue const&, rcl_interfaces::msg::Paramete
   30574:      	mov	x21, x0
   30578:      	ldrb	w0, [x0]
   3057c:      	cmp	w0, #2
   30580:      	b.ne	0x30694 <auto rclcpp::Node::declare_parameter<int>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, int const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x184>
   30584:      	ldp	x19, x20, [sp, #176]
   30588:      	ldr	x21, [x21, #8]
   3058c:      	cmp	x19, x20
   30590:      	b.eq	0x305c4 <auto rclcpp::Node::declare_parameter<int>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, int const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0xb4>
   30594:      	nop
   30598:      	mov	x1, x19
   3059c:      	ldr	x0, [x1], #16
   305a0:      	cmp	x0, x1
   305a4:      	b.eq	0x3067c <auto rclcpp::Node::declare_parameter<int>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, int const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x16c>
   305a8:      	ldr	x1, [x19, #16]
   305ac:      	add	x19, x19, #32
   305b0:      	add	x1, x1, #1    ; 0x8b001 .data.rel.ro
   305b4:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   305b8:      	cmp	x20, x19
   305bc:      	b.ne	0x30598 <auto rclcpp::Node::declare_parameter<int>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, int const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x88>
   305c0:      	ldr	x20, [sp, #176]
   305c4:      	cbz	x20, 0x305d8 <auto rclcpp::Node::declare_parameter<int>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, int const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0xc8>
   305c8:      	ldr	x1, [sp, #192]
   305cc:      	mov	x0, x20
   305d0:      	sub	x1, x1, x20
   305d4:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   305d8:      	ldr	x0, [sp, #152]
   305dc:      	cbz	x0, 0x305ec <auto rclcpp::Node::declare_parameter<int>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, int const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0xdc>
   305e0:      	ldr	x1, [sp, #168]
   305e4:      	sub	x1, x1, x0
   305e8:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   305ec:      	ldr	x0, [sp, #128]
   305f0:      	cbz	x0, 0x30600 <auto rclcpp::Node::declare_parameter<int>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, int const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0xf0>
   305f4:      	ldr	x1, [sp, #144]
   305f8:      	sub	x1, x1, x0
   305fc:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   30600:      	ldr	x0, [sp, #88]
   30604:      	cbz	x0, 0x30614 <auto rclcpp::Node::declare_parameter<int>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, int const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x104>
   30608:      	ldr	x1, [sp, #120]
   3060c:      	sub	x1, x1, x0
   30610:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   30614:      	ldr	x0, [sp, #64]
   30618:      	cbz	x0, 0x30628 <auto rclcpp::Node::declare_parameter<int>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, int const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x118>
   3061c:      	ldr	x1, [sp, #80]
   30620:      	sub	x1, x1, x0
   30624:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   30628:      	ldr	x0, [sp, #32]
   3062c:      	add	x1, sp, #48
   30630:      	cmp	x0, x1
   30634:      	b.eq	0x30644 <auto rclcpp::Node::declare_parameter<int>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, int const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x134>
   30638:      	ldr	x1, [sp, #48]
   3063c:      	add	x1, x1, #1    ; 0x8b001 .data.rel.ro
   30640:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   30644:      	adrp	x0, 0x8d000 <auto rclcpp::Node::declare_parameter<int>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, int const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x2a8>
   30648:      	ldr	x0, [x0, #4048]
   3064c:      	ldr	x2, [sp, #200]
   30650:      	ldr	x1, [x0]
   30654:      	subs	x2, x2, x1
   30658:      	mov	x1, #0
   3065c:      	b.ne	0x30690 <auto rclcpp::Node::declare_parameter<int>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, int const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x180>
   30660:      	mov	x0, x21
   30664:      	ldp	x29, x30, [sp, #208]
   30668:      	ldp	x19, x20, [sp, #224]
   3066c:      	ldp	x21, x22, [sp, #240]
   30670:      	ldr	x23, [sp, #256]
   30674:      	add	sp, sp, #272
   30678:      	ret
   3067c:      	add	x19, x19, #32
   30680:      	cmp	x20, x19
   30684:      	b.ne	0x30598 <auto rclcpp::Node::declare_parameter<int>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, int const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x88>
   30688:      	ldr	x20, [sp, #176]
   3068c:      	b	0x305c4 <auto rclcpp::Node::declare_parameter<int>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, int const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0xb4>
   30690:      	bl	0x192d0 <$x+0xf80>    ; __stack_chk_fail@GLIBC_2.17
   30694:      	mov	x0, #16
   30698:      	bl	0x187f0 <$x+0x4a0>    ; __cxa_allocate_exception@CXXABI_1.3
   3069c:      	mov	x23, x0
   306a0:      	mov	x0, x21
   306a4:      	bl	0x18c90 <$x+0x940>    ; rclcpp::ParameterValue::get_type() const
   306a8:      	mov	w2, w0
   306ac:      	mov	w1, #2
   306b0:      	mov	x0, x23
   306b4:      	bl	0x2d270 <rclcpp::ParameterTypeException::ParameterTypeException(rclcpp::ParameterType, rclcpp::ParameterType)>
   306b8:      	adrp	x2, 0x20000 <auto rclcpp::Node::declare_parameter<int>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, int const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x168>
   306bc:      	adrp	x1, 0x8b000 <std::__cxx11::basic_stringbuf<char, std::char_traits<char>, std::allocator<char> >::~basic_stringbuf()+0x58>
   306c0:      	mov	x0, x23
   306c4:      	add	x2, x2, #928
   306c8:      	add	x1, x1, #3136    ; 0x8bc40 .data.rel.ro
   306cc:      	bl	0x18a90 <$x+0x740>    ; __cxa_throw@CXXABI_1.3
   306d0:      	mov	x20, x0
   306d4:      	mov	x21, x1
   306d8:      	b	0x3076c <auto rclcpp::Node::declare_parameter<int>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, int const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x25c>
   306dc:      	mov	x21, x1
   306e0:      	cmp	x21, #1
   306e4:      	b.ne	0x30788 <auto rclcpp::Node::declare_parameter<int>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, int const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x278>
   306e8:      	bl	0x18460 <$x+0x110>    ; __cxa_begin_catch@CXXABI_1.3
   306ec:      	mov	x21, x0
   306f0:      	mov	x0, #16
   306f4:      	bl	0x187f0 <$x+0x4a0>    ; __cxa_allocate_exception@CXXABI_1.3
   306f8:      	mov	x20, x0
   306fc:      	mov	x0, x21
   30700:      	ldr	x1, [x21]
   30704:      	ldr	x1, [x1, #16]
   30708:      	blr	x1
   3070c:      	mov	x1, x0
   30710:      	mov	x0, x22
   30714:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   30718:      	mov	x2, x22
   3071c:      	mov	x1, x19
   30720:      	mov	x0, x20
   30724:      	bl	0x2f590 <rclcpp::exceptions::InvalidParameterTypeException::InvalidParameterTypeException(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >)>
   30728:      	ldr	x0, [sp, #8]
   3072c:      	add	x1, sp, #24
   30730:      	cmp	x0, x1
   30734:      	b.eq	0x30744 <auto rclcpp::Node::declare_parameter<int>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, int const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x234>
   30738:      	ldr	x1, [sp, #24]
   3073c:      	add	x1, x1, #1    ; 0x8b001 .data.rel.ro
   30740:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   30744:      	adrp	x2, 0x20000 <auto rclcpp::Node::declare_parameter<int>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, int const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x1f4>
   30748:      	adrp	x1, 0x8b000 <rclcpp::detail::check_if_stringified_policy_is_null(char const*, rclcpp::QosPolicyKind)+0x14>
   3074c:      	mov	x0, x20
   30750:      	add	x2, x2, #1008
   30754:      	add	x1, x1, #2968    ; 0x8bb98 .data.rel.ro
   30758:      	bl	0x18a90 <$x+0x740>    ; __cxa_throw@CXXABI_1.3
   3075c:      	mov	x20, x0
   30760:      	mov	x21, x1
   30764:      	mov	x0, x23
   30768:      	bl	0x18ed0 <$x+0xb80>    ; __cxa_free_exception@CXXABI_1.3
   3076c:      	mov	x0, x22
   30770:      	bl	0x2d160 <rcl_interfaces::msg::ParameterValue_<std::allocator<void> >::~ParameterValue_()>
   30774:      	mov	x0, x20
   30778:      	b	0x306e0 <auto rclcpp::Node::declare_parameter<int>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, int const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x1d0>
   3077c:      	mov	x19, x0
   30780:      	bl	0x18d30 <$x+0x9e0>    ; __cxa_end_catch@CXXABI_1.3
   30784:      	mov	x0, x19
   30788:      	bl	0x18b60 <$x+0x810>    ; _Unwind_Resume@GCC_3.0
   3078c:      	ldr	x2, [sp, #8]
   30790:      	add	x1, sp, #24
   30794:      	mov	x19, x0
   30798:      	cmp	x2, x1
   3079c:      	b.eq	0x307b0 <auto rclcpp::Node::declare_parameter<int>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, int const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x2a0>
   307a0:      	ldr	x1, [sp, #24]
   307a4:      	mov	x0, x2
   307a8:      	add	x1, x1, #1    ; 0x8b001 .data.rel.ro
   307ac:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   307b0:      	mov	x0, x20
   307b4:      	bl	0x18ed0 <$x+0xb80>    ; __cxa_free_exception@CXXABI_1.3
   307b8:      	b	0x30780 <auto rclcpp::Node::declare_parameter<int>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, int const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x270>
   307bc:      	mov	x19, x0
   307c0:      	b	0x307b0 <auto rclcpp::Node::declare_parameter<int>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, int const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x2a0>
   307c4:      	nop
   307c8:      	nop
   307cc:      	nop

00000000000307d0 <std::__cxx11::basic_stringbuf<char, std::char_traits<char>, std::allocator<char> >::~basic_stringbuf()>:
   307d0:      	stp	x29, x30, [sp, #-32]!
   307d4:      	adrp	x1, 0x8d000 <rclcpp::detail::check_if_stringified_policy_is_null(char const*, rclcpp::QosPolicyKind)+0xa8>
   307d8:      	mov	x2, x0
   307dc:      	mov	x29, sp
   307e0:      	ldr	x1, [x1, #3896]
   307e4:      	add	x3, x0, #88    ; 0x8d058 .data.rel.ro
   307e8:      	str	x19, [sp, #16]
   307ec:      	mov	x19, x0
   307f0:      	ldr	x0, [x0, #72]
   307f4:      	add	x1, x1, #16    ; 0x8d010 .data.rel.ro
   307f8:      	str	x1, [x2], #72
   307fc:      	cmp	x0, x3
   30800:      	b.eq	0x30810 <std::__cxx11::basic_stringbuf<char, std::char_traits<char>, std::allocator<char> >::~basic_stringbuf()+0x40>
   30804:      	ldr	x1, [x2, #16]
   30808:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   3080c:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   30810:      	adrp	x1, 0x8d000 <rclcpp::detail::check_if_stringified_policy_is_null(char const*, rclcpp::QosPolicyKind)+0xe4>
   30814:      	mov	x0, x19
   30818:      	ldr	x19, [sp, #16]
   3081c:      	ldr	x1, [x1, #4016]
   30820:      	add	x1, x1, #16    ; 0x8d010 .data.rel.ro
   30824:      	str	x1, [x0], #56
   30828:      	ldp	x29, x30, [sp], #32
   3082c:      	b	0x19090 <$x+0xd40>    ; std::locale::~locale()@GLIBCXX_3.4

0000000000030830 <std::__cxx11::basic_stringbuf<char, std::char_traits<char>, std::allocator<char> >::~basic_stringbuf()>:
   30830:      	stp	x29, x30, [sp, #-32]!
   30834:      	adrp	x1, 0x8d000 <rclcpp::detail::check_if_stringified_policy_is_null(char const*, rclcpp::QosPolicyKind)+0x108>
   30838:      	mov	x2, x0
   3083c:      	mov	x29, sp
   30840:      	ldr	x1, [x1, #3896]
   30844:      	add	x3, x0, #88    ; 0x8d058 .data.rel.ro
   30848:      	str	x19, [sp, #16]
   3084c:      	mov	x19, x0
   30850:      	ldr	x0, [x0, #72]
   30854:      	add	x1, x1, #16    ; 0x8d010 .data.rel.ro
   30858:      	str	x1, [x2], #72
   3085c:      	cmp	x0, x3
   30860:      	b.eq	0x30870 <std::__cxx11::basic_stringbuf<char, std::char_traits<char>, std::allocator<char> >::~basic_stringbuf()+0x40>
   30864:      	ldr	x1, [x2, #16]
   30868:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   3086c:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   30870:      	adrp	x1, 0x8d000 <rclcpp::detail::check_if_stringified_policy_is_null(char const*, rclcpp::QosPolicyKind)+0x144>
   30874:      	mov	x0, x19
   30878:      	ldr	x1, [x1, #4016]
   3087c:      	add	x1, x1, #16    ; 0x8d010 .data.rel.ro
   30880:      	str	x1, [x0], #56
   30884:      	bl	0x19090 <$x+0xd40>    ; std::locale::~locale()@GLIBCXX_3.4
   30888:      	mov	x0, x19
   3088c:      	mov	x1, #104
   30890:      	ldr	x19, [sp, #16]
   30894:      	ldp	x29, x30, [sp], #32
   30898:      	b	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   3089c:      	nop

00000000000308a0 <rclcpp::detail::check_if_stringified_policy_is_null(char const*, rclcpp::QosPolicyKind)>:
   308a0:      	sub	sp, sp, #480
   308a4:      	adrp	x2, 0x8d000 <rclcpp::detail::check_if_stringified_policy_is_null(char const*, rclcpp::QosPolicyKind)+0x178>
   308a8:      	stp	x29, x30, [sp, #432]
   308ac:      	add	x29, sp, #432
   308b0:      	ldr	x2, [x2, #4048]
   308b4:      	str	w1, [sp, #12]
   308b8:      	ldr	x1, [x2]
   308bc:      	str	x1, [sp, #424]
   308c0:      	mov	x1, #0
   308c4:      	cbz	x0, 0x308f0 <rclcpp::detail::check_if_stringified_policy_is_null(char const*, rclcpp::QosPolicyKind)+0x50>
   308c8:      	adrp	x1, 0x8d000 <rclcpp::detail::get_default_qos_param_value(rclcpp::QosPolicyKind, rclcpp::QoS const&)+0xc>
   308cc:      	ldr	x1, [x1, #4048]
   308d0:      	ldr	x3, [sp, #424]
   308d4:      	ldr	x2, [x1]
   308d8:      	subs	x3, x3, x2
   308dc:      	mov	x2, #0
   308e0:      	b.ne	0x309ac <rclcpp::detail::check_if_stringified_policy_is_null(char const*, rclcpp::QosPolicyKind)+0x10c>
   308e4:      	ldp	x29, x30, [sp, #432]
   308e8:      	add	sp, sp, #480
   308ec:      	ret
   308f0:      	stp	x19, x20, [sp, #448]
   308f4:      	add	x19, sp, #16
   308f8:      	mov	x0, x19
   308fc:      	add	x20, sp, #48
   30900:      	adrp	x1, 0x61000 <rclcpp::detail::check_if_stringified_policy_is_null(char const*, rclcpp::QosPolicyKind)+0x124>
   30904:      	add	x1, x1, #3736    ; 0x61e98 "unknown value for policy kind {"
   30908:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   3090c:      	mov	x1, x19
   30910:      	mov	x0, x20
   30914:      	mov	w2, #2
   30918:      	bl	0x19070 <$x+0xd20>    ; std::__cxx11::basic_ostringstream<char, std::char_traits<char>, std::allocator<char> >::basic_ostringstream(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<
   3091c:      	ldr	x0, [sp, #16]
   30920:      	stp	x21, x22, [sp, #464]
   30924:      	add	x21, sp, #32
   30928:      	cmp	x0, x21
   3092c:      	b.eq	0x3093c <rclcpp::detail::check_if_stringified_policy_is_null(char const*, rclcpp::QosPolicyKind)+0x9c>
   30930:      	ldr	x1, [sp, #32]
   30934:      	add	x1, x1, #1
   30938:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   3093c:      	add	x1, sp, #12
   30940:      	mov	x0, x20
   30944:      	bl	0x18470 <$x+0x120>    ; rclcpp::operator<<(std::basic_ostream<char, std::char_traits<char> >&, rclcpp::QosPolicyKind const&)
   30948:      	adrp	x1, 0x61000 <rclcpp::detail::check_if_stringified_policy_is_null(char const*, rclcpp::QosPolicyKind)+0x16c>
   3094c:      	mov	x2, #1
   30950:      	add	x1, x1, #3768    ; 0x61eb8 .rodata
   30954:      	bl	0x19060 <$x+0xd10>    ; std::basic_ostream<char, std::char_traits<char> >& std::__ostream_insert<char, std::char_traits<char> >(std::basic_ostream<char, std::char_traits<char> >&, char const*, long)@GLIBC
   30958:      	mov	x0, #16
   3095c:      	bl	0x187f0 <$x+0x4a0>    ; __cxa_allocate_exception@CXXABI_1.3
   30960:      	mov	x8, x19
   30964:      	mov	x22, x0
   30968:      	add	x0, sp, #56
   3096c:      	bl	0x18800 <$x+0x4b0>    ; std::__cxx11::basic_stringbuf<char, std::char_traits<char>, std::allocator<char> >::str() const@GLIBCXX_3.4.21
   30970:      	mov	x1, x19
   30974:      	mov	x0, x22
   30978:      	bl	0x189f0 <$x+0x6a0>    ; std::invalid_argument::invalid_argument(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@GLIBCXX_3.4.21
   3097c:      	ldr	x0, [sp, #16]
   30980:      	cmp	x0, x21
   30984:      	b.eq	0x30994 <rclcpp::detail::check_if_stringified_policy_is_null(char const*, rclcpp::QosPolicyKind)+0xf4>
   30988:      	ldr	x1, [sp, #32]
   3098c:      	add	x1, x1, #1
   30990:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   30994:      	adrp	x2, 0x8d000 <rclcpp::detail::get_default_qos_param_value(rclcpp::QosPolicyKind, rclcpp::QoS const&)+0xd8>
   30998:      	adrp	x1, 0x8d000 <rclcpp::detail::get_default_qos_param_value(rclcpp::QosPolicyKind, rclcpp::QoS const&)+0xdc>
   3099c:      	mov	x0, x22
   309a0:      	ldr	x2, [x2, #3944]
   309a4:      	ldr	x1, [x1, #3960]
   309a8:      	bl	0x18a90 <$x+0x740>    ; __cxa_throw@CXXABI_1.3
   309ac:      	stp	x19, x20, [sp, #448]
   309b0:      	stp	x21, x22, [sp, #464]
   309b4:      	bl	0x192d0 <$x+0xf80>    ; __stack_chk_fail@GLIBC_2.17
   309b8:      	ldr	x2, [sp, #16]
   309bc:      	mov	x19, x0
   309c0:      	cmp	x2, x21
   309c4:      	b.ne	0x309e8 <rclcpp::detail::check_if_stringified_policy_is_null(char const*, rclcpp::QosPolicyKind)+0x148>
   309c8:      	mov	x0, x22
   309cc:      	bl	0x18ed0 <$x+0xb80>    ; __cxa_free_exception@CXXABI_1.3
   309d0:      	mov	x0, x20
   309d4:      	bl	0x18f00 <$x+0xbb0>    ; std::__cxx11::basic_ostringstream<char, std::char_traits<char>, std::allocator<char> >::~basic_ostringstream()@GLIBCXX_3.4.21
   309d8:      	mov	x0, x19
   309dc:      	bl	0x18b60 <$x+0x810>    ; _Unwind_Resume@GCC_3.0
   309e0:      	mov	x19, x0
   309e4:      	b	0x309c8 <rclcpp::detail::check_if_stringified_policy_is_null(char const*, rclcpp::QosPolicyKind)+0x128>
   309e8:      	ldr	x1, [sp, #32]
   309ec:      	mov	x0, x2
   309f0:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   309f4:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   309f8:      	b	0x309c8 <rclcpp::detail::check_if_stringified_policy_is_null(char const*, rclcpp::QosPolicyKind)+0x128>
   309fc:      	mov	x19, x0
   30a00:      	b	0x309d0 <rclcpp::detail::check_if_stringified_policy_is_null(char const*, rclcpp::QosPolicyKind)+0x130>
   30a04:      	ldr	x2, [sp, #16]
   30a08:      	add	x1, sp, #32
   30a0c:      	stp	x21, x22, [sp, #464]
   30a10:      	mov	x19, x0
   30a14:      	cmp	x2, x1
   30a18:      	b.eq	0x309d8 <rclcpp::detail::check_if_stringified_policy_is_null(char const*, rclcpp::QosPolicyKind)+0x138>
   30a1c:      	ldr	x1, [sp, #32]
   30a20:      	mov	x0, x2
   30a24:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   30a28:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   30a2c:      	b	0x309d8 <rclcpp::detail::check_if_stringified_policy_is_null(char const*, rclcpp::QosPolicyKind)+0x138>

0000000000030a30 <rclcpp::detail::get_default_qos_param_value(rclcpp::QosPolicyKind, rclcpp::QoS const&)>:
   30a30:      	sub	sp, sp, #64
   30a34:      	adrp	x2, 0x8d000 <rclcpp::detail::get_default_qos_param_value(rclcpp::QosPolicyKind, rclcpp::QoS const&)+0x178>
   30a38:      	stp	x29, x30, [sp, #32]
   30a3c:      	add	x29, sp, #32
   30a40:      	ldr	x2, [x2, #4048]
   30a44:      	stp	x19, x20, [sp, #48]
   30a48:      	mov	w19, w0
   30a4c:      	mov	x0, x1
   30a50:      	ldr	x1, [x2]
   30a54:      	str	x1, [sp, #24]
   30a58:      	mov	x1, #0
   30a5c:      	mov	x20, x8
   30a60:      	bl	0x19150 <$x+0xe00>    ; rclcpp::QoS::get_rmw_qos_profile() const
   30a64:      	cmp	w19, #32
   30a68:      	b.eq	0x30b94 <rclcpp::detail::get_default_qos_param_value(rclcpp::QosPolicyKind, rclcpp::QoS const&)+0x164>
   30a6c:      	b.le	0x30ac0 <rclcpp::detail::get_default_qos_param_value(rclcpp::QosPolicyKind, rclcpp::QoS const&)+0x90>
   30a70:      	cmp	w19, #256
   30a74:      	b.eq	0x30ba0 <rclcpp::detail::get_default_qos_param_value(rclcpp::QosPolicyKind, rclcpp::QoS const&)+0x170>
   30a78:      	b.le	0x30af4 <rclcpp::detail::get_default_qos_param_value(rclcpp::QosPolicyKind, rclcpp::QoS const&)+0xc4>
   30a7c:      	cmp	w19, #512
   30a80:      	b.ne	0x30bd0 <rclcpp::detail::get_default_qos_param_value(rclcpp::QosPolicyKind, rclcpp::QoS const&)+0x1a0>
   30a84:      	ldrb	w1, [x0, #80]
   30a88:      	mov	x0, x20
   30a8c:      	bl	0x18e70 <$x+0xb20>    ; rclcpp::ParameterValue::ParameterValue(bool)
   30a90:      	adrp	x0, 0x8d000 <rclcpp::detail::get_default_qos_param_value(rclcpp::QosPolicyKind, rclcpp::QoS const&)+0x1d4>
   30a94:      	ldr	x0, [x0, #4048]
   30a98:      	ldr	x2, [sp, #24]
   30a9c:      	ldr	x1, [x0]
   30aa0:      	subs	x2, x2, x1
   30aa4:      	mov	x1, #0
   30aa8:      	b.ne	0x30bcc <rclcpp::detail::get_default_qos_param_value(rclcpp::QosPolicyKind, rclcpp::QoS const&)+0x19c>
   30aac:      	mov	x0, x20
   30ab0:      	ldp	x29, x30, [sp, #32]
   30ab4:      	ldp	x19, x20, [sp, #48]
   30ab8:      	add	sp, sp, #64
   30abc:      	ret
   30ac0:      	cmp	w19, #8
   30ac4:      	b.eq	0x30b88 <rclcpp::detail::get_default_qos_param_value(rclcpp::QosPolicyKind, rclcpp::QoS const&)+0x158>
   30ac8:      	b.le	0x30b28 <rclcpp::detail::get_default_qos_param_value(rclcpp::QosPolicyKind, rclcpp::QoS const&)+0xf8>
   30acc:      	cmp	w19, #16
   30ad0:      	b.ne	0x30bd0 <rclcpp::detail::get_default_qos_param_value(rclcpp::QosPolicyKind, rclcpp::QoS const&)+0x1a0>
   30ad4:      	ldr	w0, [x0, #16]
   30ad8:      	bl	0x18550 <$x+0x200>    ; rmw_qos_reliability_policy_to_str
   30adc:      	mov	w1, w19
   30ae0:      	bl	0x308a0 <rclcpp::detail::check_if_stringified_policy_is_null(char const*, rclcpp::QosPolicyKind)>
   30ae4:      	mov	x1, x0
   30ae8:      	mov	x0, x20
   30aec:      	bl	0x187c0 <$x+0x470>    ; rclcpp::ParameterValue::ParameterValue(char const*)
   30af0:      	b	0x30a90 <rclcpp::detail::get_default_qos_param_value(rclcpp::QosPolicyKind, rclcpp::QoS const&)+0x60>
   30af4:      	cmp	w19, #64
   30af8:      	b.ne	0x30b3c <rclcpp::detail::get_default_qos_param_value(rclcpp::QosPolicyKind, rclcpp::QoS const&)+0x10c>
   30afc:      	ldr	w1, [x0, #40]
   30b00:      	add	x19, sp, #8
   30b04:      	ldr	w2, [x0, #48]
   30b08:      	mov	x0, x19
   30b0c:      	bl	0x18ba0 <$x+0x850>    ; rclcpp::Duration::Duration(int, unsigned int)
   30b10:      	mov	x0, x19
   30b14:      	bl	0x194b0 <$x+0x1160>    ; rclcpp::Duration::nanoseconds() const
   30b18:      	mov	x1, x0
   30b1c:      	mov	x0, x20
   30b20:      	bl	0x184b0 <$x+0x160>    ; rclcpp::ParameterValue::ParameterValue(long)
   30b24:      	b	0x30a90 <rclcpp::detail::get_default_qos_param_value(rclcpp::QosPolicyKind, rclcpp::QoS const&)+0x60>
   30b28:      	cmp	w19, #2
   30b2c:      	b.ne	0x30b54 <rclcpp::detail::get_default_qos_param_value(rclcpp::QosPolicyKind, rclcpp::QoS const&)+0x124>
   30b30:      	ldr	w0, [x0, #20]
   30b34:      	bl	0x18f70 <$x+0xc20>    ; rmw_qos_durability_policy_to_str
   30b38:      	b	0x30adc <rclcpp::detail::get_default_qos_param_value(rclcpp::QosPolicyKind, rclcpp::QoS const&)+0xac>
   30b3c:      	cmp	w19, #128
   30b40:      	b.ne	0x30bd0 <rclcpp::detail::get_default_qos_param_value(rclcpp::QosPolicyKind, rclcpp::QoS const&)+0x1a0>
   30b44:      	ldr	x1, [x0, #8]
   30b48:      	mov	x0, x20
   30b4c:      	bl	0x184b0 <$x+0x160>    ; rclcpp::ParameterValue::ParameterValue(long)
   30b50:      	b	0x30a90 <rclcpp::detail::get_default_qos_param_value(rclcpp::QosPolicyKind, rclcpp::QoS const&)+0x60>
   30b54:      	cmp	w19, #4
   30b58:      	b.ne	0x30bd0 <rclcpp::detail::get_default_qos_param_value(rclcpp::QosPolicyKind, rclcpp::QoS const&)+0x1a0>
   30b5c:      	ldr	w1, [x0, #24]
   30b60:      	add	x19, sp, #8
   30b64:      	ldr	w2, [x0, #32]
   30b68:      	mov	x0, x19
   30b6c:      	bl	0x18ba0 <$x+0x850>    ; rclcpp::Duration::Duration(int, unsigned int)
   30b70:      	mov	x0, x19
   30b74:      	bl	0x194b0 <$x+0x1160>    ; rclcpp::Duration::nanoseconds() const
   30b78:      	mov	x1, x0
   30b7c:      	mov	x0, x20
   30b80:      	bl	0x184b0 <$x+0x160>    ; rclcpp::ParameterValue::ParameterValue(long)
   30b84:      	b	0x30a90 <rclcpp::detail::get_default_qos_param_value(rclcpp::QosPolicyKind, rclcpp::QoS const&)+0x60>
   30b88:      	ldr	w0, [x0, #56]
   30b8c:      	bl	0x19320 <$x+0xfd0>    ; rmw_qos_liveliness_policy_to_str
   30b90:      	b	0x30adc <rclcpp::detail::get_default_qos_param_value(rclcpp::QosPolicyKind, rclcpp::QoS const&)+0xac>
   30b94:      	ldr	w0, [x0]
   30b98:      	bl	0x18bc0 <$x+0x870>    ; rmw_qos_history_policy_to_str
   30b9c:      	b	0x30adc <rclcpp::detail::get_default_qos_param_value(rclcpp::QosPolicyKind, rclcpp::QoS const&)+0xac>
   30ba0:      	ldr	w1, [x0, #64]
   30ba4:      	add	x19, sp, #8
   30ba8:      	ldr	w2, [x0, #72]
   30bac:      	mov	x0, x19
   30bb0:      	bl	0x18ba0 <$x+0x850>    ; rclcpp::Duration::Duration(int, unsigned int)
   30bb4:      	mov	x0, x19
   30bb8:      	bl	0x194b0 <$x+0x1160>    ; rclcpp::Duration::nanoseconds() const
   30bbc:      	mov	x1, x0
   30bc0:      	mov	x0, x20
   30bc4:      	bl	0x184b0 <$x+0x160>    ; rclcpp::ParameterValue::ParameterValue(long)
   30bc8:      	b	0x30a90 <rclcpp::detail::get_default_qos_param_value(rclcpp::QosPolicyKind, rclcpp::QoS const&)+0x60>
   30bcc:      	bl	0x192d0 <$x+0xf80>    ; __stack_chk_fail@GLIBC_2.17
   30bd0:      	mov	x0, #16
   30bd4:      	bl	0x187f0 <$x+0x4a0>    ; __cxa_allocate_exception@CXXABI_1.3
   30bd8:      	adrp	x1, 0x61000 <std::vector<std_msgs::msg::MultiArrayDimension_<std::allocator<void> >, std::allocator<std_msgs::msg::MultiArrayDimension_<std::allocator<void> > > >::~vector()+0x2c>
   30bdc:      	mov	x19, x0
   30be0:      	add	x1, x1, #3776    ; 0x61ec0 "unknown QoS policy kind"
   30be4:      	bl	0x185a0 <$x+0x250>    ; std::invalid_argument::invalid_argument(char const*)@GLIBCXX_3.4.21
   30be8:      	adrp	x2, 0x8d000 <nlohmann::detail::serializer<nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > > >::~serializer()+0x5c>
   30bec:      	adrp	x1, 0x8d000 <nlohmann::detail::serializer<nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > > >::~serializer()+0x60>
   30bf0:      	mov	x0, x19
   30bf4:      	ldr	x2, [x2, #3944]
   30bf8:      	ldr	x1, [x1, #3960]
   30bfc:      	bl	0x18a90 <$x+0x740>    ; __cxa_throw@CXXABI_1.3
   30c00:      	mov	x1, x0
   30c04:      	mov	x0, x19
   30c08:      	mov	x19, x1
   30c0c:      	bl	0x18ed0 <$x+0xb80>    ; __cxa_free_exception@CXXABI_1.3
   30c10:      	mov	x0, x19
   30c14:      	bl	0x18b60 <$x+0x810>    ; _Unwind_Resume@GCC_3.0
   30c18:      	nop
   30c1c:      	nop

0000000000030c20 <std::__shared_count<(__gnu_cxx::_Lock_policy)2>::__shared_count(std::__shared_count<(__gnu_cxx::_Lock_policy)2> const&)>:
   30c20:      	ldr	x1, [x1]
   30c24:      	str	x1, [x0]
   30c28:      	cbz	x1, 0x30c4c <std::__shared_count<(__gnu_cxx::_Lock_policy)2>::__shared_count(std::__shared_count<(__gnu_cxx::_Lock_policy)2> const&)+0x2c>
   30c2c:      	adrp	x0, 0x8d000 <nlohmann::detail::serializer<nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > > >::~serializer()+0xa0>
   30c30:      	ldr	x0, [x0, #4008]
   30c34:      	ldrb	w0, [x0]
   30c38:      	cbz	w0, 0x30c50 <std::__shared_count<(__gnu_cxx::_Lock_policy)2>::__shared_count(std::__shared_count<(__gnu_cxx::_Lock_policy)2> const&)+0x30>
   30c3c:      	ldr	w0, [x1, #8]
   30c40:      	add	w0, w0, #1
   30c44:      	str	w0, [x1, #8]
   30c48:      	ret
   30c4c:      	ret
   30c50:      	stp	x29, x30, [sp, #-16]!
   30c54:      	add	x1, x1, #8    ; 0x8d008 .data.rel.ro
   30c58:      	mov	w0, #1
   30c5c:      	mov	x29, sp
   30c60:      	bl	0x61620 <__aarch64_ldadd4_acq_rel>
   30c64:      	ldp	x29, x30, [sp], #16
   30c68:      	ret
   30c6c:      	nop

0000000000030c70 <std::vector<std_msgs::msg::MultiArrayDimension_<std::allocator<void> >, std::allocator<std_msgs::msg::MultiArrayDimension_<std::allocator<void> > > >::~vector()>:
   30c70:      	stp	x29, x30, [sp, #-48]!
   30c74:      	mov	x29, sp
   30c78:      	stp	x19, x20, [sp, #16]
   30c7c:      	ldp	x19, x20, [x0]
   30c80:      	str	x21, [sp, #32]
   30c84:      	mov	x21, x0
   30c88:      	cmp	x19, x20
   30c8c:      	b.eq	0x30cbc <std::vector<std_msgs::msg::MultiArrayDimension_<std::allocator<void> >, std::allocator<std_msgs::msg::MultiArrayDimension_<std::allocator<void> > > >::~vector()+0x4c>
   30c90:      	mov	x1, x19
   30c94:      	ldr	x0, [x1], #16
   30c98:      	cmp	x0, x1
   30c9c:      	b.eq	0x30cdc <std::vector<std_msgs::msg::MultiArrayDimension_<std::allocator<void> >, std::allocator<std_msgs::msg::MultiArrayDimension_<std::allocator<void> > > >::~vector()+0x6c>
   30ca0:      	ldr	x1, [x19, #16]
   30ca4:      	add	x19, x19, #40
   30ca8:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   30cac:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   30cb0:      	cmp	x20, x19
   30cb4:      	b.ne	0x30c90 <std::vector<std_msgs::msg::MultiArrayDimension_<std::allocator<void> >, std::allocator<std_msgs::msg::MultiArrayDimension_<std::allocator<void> > > >::~vector()+0x20>
   30cb8:      	ldr	x20, [x21]
   30cbc:      	cbz	x20, 0x30cf0 <std::vector<std_msgs::msg::MultiArrayDimension_<std::allocator<void> >, std::allocator<std_msgs::msg::MultiArrayDimension_<std::allocator<void> > > >::~vector()+0x80>
   30cc0:      	ldr	x1, [x21, #16]
   30cc4:      	mov	x0, x20
   30cc8:      	ldr	x21, [sp, #32]
   30ccc:      	sub	x1, x1, x20
   30cd0:      	ldp	x19, x20, [sp, #16]
   30cd4:      	ldp	x29, x30, [sp], #48
   30cd8:      	b	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   30cdc:      	add	x19, x19, #40
   30ce0:      	cmp	x20, x19
   30ce4:      	b.ne	0x30c90 <std::vector<std_msgs::msg::MultiArrayDimension_<std::allocator<void> >, std::allocator<std_msgs::msg::MultiArrayDimension_<std::allocator<void> > > >::~vector()+0x20>
   30ce8:      	ldr	x20, [x21]
   30cec:      	b	0x30cbc <std::vector<std_msgs::msg::MultiArrayDimension_<std::allocator<void> >, std::allocator<std_msgs::msg::MultiArrayDimension_<std::allocator<void> > > >::~vector()+0x4c>
   30cf0:      	ldp	x19, x20, [sp, #16]
   30cf4:      	ldr	x21, [sp, #32]
   30cf8:      	ldp	x29, x30, [sp], #48
   30cfc:      	ret

0000000000030d00 <nlohmann::detail::serializer<nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > > >::~serializer()>:
   30d00:      	stp	x29, x30, [sp, #-32]!
   30d04:      	add	x1, x0, #624    ; 0x8d270 .data.rel.ro
   30d08:      	mov	x29, sp
   30d0c:      	stp	x19, x20, [sp, #16]
   30d10:      	mov	x19, x0
   30d14:      	ldr	x0, [x0, #608]
   30d18:      	cmp	x0, x1
   30d1c:      	b.eq	0x30d2c <nlohmann::detail::serializer<nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > > >::~serializer()+0x2c>
   30d20:      	ldr	x1, [x19, #624]
   30d24:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   30d28:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   30d2c:      	ldr	x19, [x19, #8]
   30d30:      	cbz	x19, 0x30d58 <nlohmann::detail::serializer<nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > > >::~serializer()+0x58>
   30d34:      	adrp	x20, 0x8d000 <XhandNode::update_input_pause(bool)+0x28>
   30d38:      	ldr	x0, [x20, #4008]
   30d3c:      	ldrb	w0, [x0]
   30d40:      	cbz	w0, 0x30db0 <nlohmann::detail::serializer<nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > > >::~serializer()+0xb0>
   30d44:      	ldr	w0, [x19, #8]
   30d48:      	sub	w1, w0, #1
   30d4c:      	str	w1, [x19, #8]
   30d50:      	cmp	w0, #1
   30d54:      	b.eq	0x30d64 <nlohmann::detail::serializer<nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > > >::~serializer()+0x64>
   30d58:      	ldp	x19, x20, [sp, #16]
   30d5c:      	ldp	x29, x30, [sp], #32
   30d60:      	ret
   30d64:      	ldr	x1, [x19]
   30d68:      	mov	x0, x19
   30d6c:      	ldr	x1, [x1, #16]
   30d70:      	blr	x1
   30d74:      	ldr	x20, [x20, #4008]
   30d78:      	ldrb	w0, [x20]
   30d7c:      	cbz	w0, 0x30dc0 <nlohmann::detail::serializer<nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > > >::~serializer()+0xc0>
   30d80:      	ldr	w0, [x19, #12]
   30d84:      	sub	w1, w0, #1
   30d88:      	str	w1, [x19, #12]
   30d8c:      	cmp	w0, #1
   30d90:      	b.ne	0x30d58 <nlohmann::detail::serializer<nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > > >::~serializer()+0x58>
   30d94:      	ldr	x1, [x19]
   30d98:      	mov	x0, x19
   30d9c:      	ldp	x19, x20, [sp, #16]
   30da0:      	ldp	x29, x30, [sp], #32
   30da4:      	ldr	x1, [x1, #24]
   30da8:      	mov	x16, x1
   30dac:      	br	x16
   30db0:      	add	x1, x19, #8
   30db4:      	mov	w0, #-1
   30db8:      	bl	0x61620 <__aarch64_ldadd4_acq_rel>
   30dbc:      	b	0x30d50 <nlohmann::detail::serializer<nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > > >::~serializer()+0x50>
   30dc0:      	add	x1, x19, #12
   30dc4:      	mov	w0, #-1
   30dc8:      	bl	0x61620 <__aarch64_ldadd4_acq_rel>
   30dcc:      	b	0x30d8c <nlohmann::detail::serializer<nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > > >::~serializer()+0x8c>

0000000000030dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>:
   30dd0:      	stp	x29, x30, [sp, #-32]!
   30dd4:      	mov	x29, sp
   30dd8:      	stp	x19, x20, [sp, #16]
   30ddc:      	adrp	x20, 0x8d000 <XhandNode::update_input_pause(bool)+0xd0>
   30de0:      	mov	x19, x0
   30de4:      	ldr	x0, [x20, #4008]
   30de8:      	ldrb	w0, [x0]
   30dec:      	cbz	w0, 0x30e5c <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()+0x8c>
   30df0:      	ldr	w0, [x19, #8]
   30df4:      	sub	w1, w0, #1
   30df8:      	str	w1, [x19, #8]
   30dfc:      	cmp	w0, #1
   30e00:      	b.eq	0x30e10 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()+0x40>
   30e04:      	ldp	x19, x20, [sp, #16]
   30e08:      	ldp	x29, x30, [sp], #32
   30e0c:      	ret
   30e10:      	ldr	x1, [x19]
   30e14:      	mov	x0, x19
   30e18:      	ldr	x1, [x1, #16]
   30e1c:      	blr	x1
   30e20:      	ldr	x20, [x20, #4008]
   30e24:      	ldrb	w0, [x20]
   30e28:      	cbz	w0, 0x30e6c <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()+0x9c>
   30e2c:      	ldr	w0, [x19, #12]
   30e30:      	sub	w1, w0, #1
   30e34:      	str	w1, [x19, #12]
   30e38:      	cmp	w0, #1
   30e3c:      	b.ne	0x30e04 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()+0x34>
   30e40:      	ldr	x1, [x19]
   30e44:      	mov	x0, x19
   30e48:      	ldp	x19, x20, [sp, #16]
   30e4c:      	ldp	x29, x30, [sp], #32
   30e50:      	ldr	x1, [x1, #24]
   30e54:      	mov	x16, x1
   30e58:      	br	x16
   30e5c:      	add	x1, x19, #8
   30e60:      	mov	w0, #-1
   30e64:      	bl	0x61620 <__aarch64_ldadd4_acq_rel>
   30e68:      	b	0x30dfc <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()+0x2c>
   30e6c:      	add	x1, x19, #12
   30e70:      	mov	w0, #-1
   30e74:      	bl	0x61620 <__aarch64_ldadd4_acq_rel>
   30e78:      	b	0x30e38 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()+0x68>
   30e7c:      	nop

0000000000030e80 <XhandNode::update_input_pause(bool)>:
   30e80:      	stp	x29, x30, [sp, #-48]!
   30e84:      	mov	x29, sp
   30e88:      	stp	x19, x20, [sp, #16]
   30e8c:      	sub	sp, sp, #2080
   30e90:      	str	xzr, [sp, #1024]
   30e94:      	mov	x19, x0
   30e98:      	ldr	x0, [x0, #1192]
   30e9c:      	adrp	x2, 0x8d000 <XhandNode::update_input_pause(bool)+0x190>
   30ea0:      	ldr	x2, [x2, #4048]
   30ea4:      	ldrb	w0, [x0, #533]
   30ea8:      	ldr	x3, [x2]
   30eac:      	str	x3, [sp, #2072]
   30eb0:      	mov	x3, #0
   30eb4:      	cmp	w0, w1, uxtb
   30eb8:      	b.eq	0x30f38 <XhandNode::update_input_pause(bool)+0xb8>
   30ebc:      	str	x21, [sp, #2112]
   30ec0:      	str	x22, [sp, #2120]
   30ec4:      	cbnz	w0, 0x30f64 <XhandNode::update_input_pause(bool)+0xe4>
   30ec8:      	adrp	x3, 0x61000 <XhandNode::update_input_pause(bool)+0x10c>
   30ecc:      	add	x3, x3, #3864    ; 0x61f18 "control input resumed after release/press"
   30ed0:      	mov	x4, #41
   30ed4:      	ldr	x2, [x19, #968]
   30ed8:      	add	x0, x19, #960
   30edc:      	mov	x1, #0
   30ee0:      	bl	0x18950 <$x+0x600>    ; std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_replace(unsigned long, unsigned long, char const*, unsigned long)@GLIBCXX_3.4.21
   30ee4:      	adrp	x0, 0x8d000 <XhandNode::update_input_pause(bool)+0x1d8>
   30ee8:      	ldr	x0, [x0, #4064]
   30eec:      	ldrb	w0, [x0]
   30ef0:      	cbz	w0, 0x30fc0 <XhandNode::update_input_pause(bool)+0x140>
   30ef4:      	add	x21, sp, #8
   30ef8:      	mov	x0, x19
   30efc:      	mov	x8, x21
   30f00:      	bl	0x19230 <$x+0xee0>    ; rclcpp::Node::get_logger() const
   30f04:      	ldr	x0, [sp, #8]
   30f08:      	cbz	x0, 0x30f10 <XhandNode::update_input_pause(bool)+0x90>
   30f0c:      	ldr	x0, [x0]
   30f10:      	mov	w1, #20
   30f14:      	bl	0x193c0 <$x+0x1070>    ; rcutils_logging_logger_is_enabled_for
   30f18:      	ldr	x1, [sp, #16]
   30f1c:      	and	w20, w0, #0xff
   30f20:      	cbz	x1, 0x30f2c <XhandNode::update_input_pause(bool)+0xac>
   30f24:      	mov	x0, x1
   30f28:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   30f2c:      	cbnz	w20, 0x30f74 <XhandNode::update_input_pause(bool)+0xf4>
   30f30:      	ldr	x21, [sp, #2112]
   30f34:      	ldr	x22, [sp, #2120]
   30f38:      	adrp	x0, 0x8d000 <XhandNode::disarm(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x3c>
   30f3c:      	ldr	x0, [x0, #4048]
   30f40:      	ldr	x2, [sp, #2072]
   30f44:      	ldr	x1, [x0]
   30f48:      	subs	x2, x2, x1
   30f4c:      	mov	x1, #0
   30f50:      	b.ne	0x3103c <XhandNode::update_input_pause(bool)+0x1bc>
   30f54:      	add	sp, sp, #2080
   30f58:      	ldp	x19, x20, [sp, #16]
   30f5c:      	ldp	x29, x30, [sp], #48
   30f60:      	ret
   30f64:      	adrp	x3, 0x61000 <XhandNode::update_input_pause(bool)+0x1a8>
   30f68:      	mov	x4, #58
   30f6c:      	add	x3, x3, #3800    ; 0x61ed8 "control input paused; release then press trigger to resume"
   30f70:      	b	0x30ed4 <XhandNode::update_input_pause(bool)+0x54>
   30f74:      	mov	x8, x21
   30f78:      	mov	x0, x19
   30f7c:      	bl	0x19230 <$x+0xee0>    ; rclcpp::Node::get_logger() const
   30f80:      	ldr	x2, [sp, #8]
   30f84:      	cbz	x2, 0x30f8c <XhandNode::update_input_pause(bool)+0x10c>
   30f88:      	ldr	x2, [x2]
   30f8c:      	adrp	x3, 0x61000 <XhandNode::update_input_pause(bool)+0x1d0>
   30f90:      	ldr	x4, [x19, #960]
   30f94:      	adrp	x0, 0x8e000 <XhandNode::disarm(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x9c>
   30f98:      	add	x3, x3, #4032    ; 0x61fc0 "%s"
   30f9c:      	add	x0, x0, #592    ; 0x8e250 .data
   30fa0:      	mov	w1, #20
   30fa4:      	bl	0x187b0 <$x+0x460>    ; rcutils_log
   30fa8:      	ldr	x0, [sp, #16]
   30fac:      	cbz	x0, 0x30f30 <XhandNode::update_input_pause(bool)+0xb0>
   30fb0:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   30fb4:      	ldr	x21, [sp, #2112]
   30fb8:      	ldr	x22, [sp, #2120]
   30fbc:      	b	0x30f38 <XhandNode::update_input_pause(bool)+0xb8>
   30fc0:      	bl	0x19160 <$x+0xe10>    ; rcutils_logging_initialize
   30fc4:      	cbz	w0, 0x30ef4 <XhandNode::update_input_pause(bool)+0x74>
   30fc8:      	adrp	x20, 0x8d000 <XhandNode::disarm(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0xcc>
   30fcc:      	mov	x2, #104
   30fd0:      	mov	x1, #1
   30fd4:      	add	x21, sp, #24
   30fd8:      	ldr	x20, [x20, #3880]
   30fdc:      	adrp	x0, 0x61000 <XhandNode::disarm(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x30>
   30fe0:      	add	x0, x0, #3912    ; 0x61f48 "[rcutils|/src/Apex_Tools/native_ws/src/xhand_driver/src/xhand_node.cpp:174] error initializing logging: "
   30fe4:      	add	x22, sp, #1048
   30fe8:      	ldr	x3, [x20]
   30fec:      	bl	0x18ab0 <$x+0x760>    ; fwrite@GLIBC_2.17
   30ff0:      	mov	x8, x21
   30ff4:      	bl	0x19470 <$x+0x1120>    ; rcutils_get_error_string
   30ff8:      	mov	x8, x22
   30ffc:      	bl	0x19470 <$x+0x1120>    ; rcutils_get_error_string
   31000:      	mov	x0, x22
   31004:      	bl	0x190a0 <$x+0xd50>    ; strlen@GLIBC_2.17
   31008:      	mov	x2, x0
   3100c:      	ldr	x3, [x20]
   31010:      	mov	x0, x21
   31014:      	mov	x1, #1
   31018:      	bl	0x18ab0 <$x+0x760>    ; fwrite@GLIBC_2.17
   3101c:      	ldr	x3, [x20]
   31020:      	mov	x2, #1
   31024:      	mov	x1, x2
   31028:      	adrp	x0, 0x61000 <XhandNode::disarm(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x78>
   3102c:      	add	x0, x0, #4024    ; 0x61fb8 .rodata
   31030:      	bl	0x18ab0 <$x+0x760>    ; fwrite@GLIBC_2.17
   31034:      	bl	0x18520 <$x+0x1d0>    ; rcutils_reset_error
   31038:      	b	0x30ef4 <XhandNode::update_input_pause(bool)+0x74>
   3103c:      	str	x21, [sp, #2112]
   31040:      	str	x22, [sp, #2120]
   31044:      	bl	0x192d0 <$x+0xf80>    ; __stack_chk_fail@GLIBC_2.17
   31048:      	ldr	x1, [sp, #16]
   3104c:      	mov	x19, x0
   31050:      	cbz	x1, 0x3105c <XhandNode::update_input_pause(bool)+0x1dc>
   31054:      	mov	x0, x1
   31058:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   3105c:      	mov	x0, x19
   31060:      	bl	0x18b60 <$x+0x810>    ; _Unwind_Resume@GCC_3.0
   31064:      	b	0x31048 <XhandNode::update_input_pause(bool)+0x1c8>
   31068:      	nop
   3106c:      	nop

0000000000031070 <XhandNode::disarm(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>:
   31070:      	stp	x29, x30, [sp, #-48]!
   31074:      	mov	x29, sp
   31078:      	stp	x19, x20, [sp, #16]
   3107c:      	stp	x21, x22, [sp, #32]
   31080:      	sub	sp, sp, #2080
   31084:      	str	xzr, [sp, #1024]
   31088:      	adrp	x2, 0x8d000 <XhandNode::disarm(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x188>
   3108c:      	mov	x19, x0
   31090:      	mov	w3, #256
   31094:      	ldr	x2, [x2, #4048]
   31098:      	movk	w3, #1, lsl #16
   3109c:      	ldr	x4, [x19, #1200]
   310a0:      	ldr	x5, [x2]
   310a4:      	str	x5, [sp, #2072]
   310a8:      	mov	x5, #0
   310ac:      	ldr	x2, [x19, #1192]
   310b0:      	add	x0, x0, #960
   310b4:      	strb	wzr, [x4]
   310b8:      	str	w3, [x2, #528]
   310bc:      	strh	wzr, [x2, #532]
   310c0:      	bl	0x19300 <$x+0xfb0>    ; std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_assign(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@G
   310c4:      	adrp	x0, 0x8d000 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x4>
   310c8:      	ldr	x0, [x0, #4064]
   310cc:      	ldrb	w0, [x0]
   310d0:      	cbz	w0, 0x31184 <XhandNode::disarm(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x114>
   310d4:      	add	x21, sp, #8
   310d8:      	mov	x0, x19
   310dc:      	mov	x8, x21
   310e0:      	bl	0x19230 <$x+0xee0>    ; rclcpp::Node::get_logger() const
   310e4:      	ldr	x0, [sp, #8]
   310e8:      	cbz	x0, 0x310f0 <XhandNode::disarm(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x80>
   310ec:      	ldr	x0, [x0]
   310f0:      	mov	w1, #30
   310f4:      	bl	0x193c0 <$x+0x1070>    ; rcutils_logging_logger_is_enabled_for
   310f8:      	ldr	x1, [sp, #16]
   310fc:      	and	w20, w0, #0xff
   31100:      	cbz	x1, 0x3110c <XhandNode::disarm(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x9c>
   31104:      	mov	x0, x1
   31108:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   3110c:      	cbnz	w20, 0x31140 <XhandNode::disarm(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0xd0>
   31110:      	adrp	x0, 0x8d000 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x50>
   31114:      	ldr	x0, [x0, #4048]
   31118:      	ldr	x2, [sp, #2072]
   3111c:      	ldr	x1, [x0]
   31120:      	subs	x2, x2, x1
   31124:      	mov	x1, #0
   31128:      	b.ne	0x31200 <XhandNode::disarm(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x190>
   3112c:      	add	sp, sp, #2080
   31130:      	ldp	x19, x20, [sp, #16]
   31134:      	ldp	x21, x22, [sp, #32]
   31138:      	ldp	x29, x30, [sp], #48
   3113c:      	ret
   31140:      	mov	x8, x21
   31144:      	mov	x0, x19
   31148:      	bl	0x19230 <$x+0xee0>    ; rclcpp::Node::get_logger() const
   3114c:      	ldr	x2, [sp, #8]
   31150:      	cbz	x2, 0x31158 <XhandNode::disarm(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0xe8>
   31154:      	ldr	x2, [x2]
   31158:      	adrp	x3, 0x61000 <XhandNode::disarm(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x1a8>
   3115c:      	ldr	x4, [x19, #960]
   31160:      	adrp	x0, 0x8e000 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0xa4>
   31164:      	add	x3, x3, #4032    ; 0x61fc0 "%s"
   31168:      	add	x0, x0, #616    ; 0x8e268 .data
   3116c:      	mov	w1, #30
   31170:      	bl	0x187b0 <$x+0x460>    ; rcutils_log
   31174:      	ldr	x0, [sp, #16]
   31178:      	cbz	x0, 0x31110 <XhandNode::disarm(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0xa0>
   3117c:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   31180:      	b	0x31110 <XhandNode::disarm(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0xa0>
   31184:      	bl	0x19160 <$x+0xe10>    ; rcutils_logging_initialize
   31188:      	cbz	w0, 0x310d4 <XhandNode::disarm(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x64>
   3118c:      	adrp	x20, 0x8d000 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0xcc>
   31190:      	mov	x2, #104
   31194:      	mov	x1, #1
   31198:      	add	x21, sp, #24
   3119c:      	ldr	x20, [x20, #3880]
   311a0:      	adrp	x0, 0x61000 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x30>
   311a4:      	add	x0, x0, #4040    ; 0x61fc8 "[rcutils|/src/Apex_Tools/native_ws/src/xhand_driver/src/xhand_node.cpp:167] error initializing logging: "
   311a8:      	add	x22, sp, #1048
   311ac:      	ldr	x3, [x20]
   311b0:      	bl	0x18ab0 <$x+0x760>    ; fwrite@GLIBC_2.17
   311b4:      	mov	x8, x21
   311b8:      	bl	0x19470 <$x+0x1120>    ; rcutils_get_error_string
   311bc:      	mov	x8, x22
   311c0:      	bl	0x19470 <$x+0x1120>    ; rcutils_get_error_string
   311c4:      	mov	x0, x22
   311c8:      	bl	0x190a0 <$x+0xd50>    ; strlen@GLIBC_2.17
   311cc:      	mov	x2, x0
   311d0:      	ldr	x3, [x20]
   311d4:      	mov	x0, x21
   311d8:      	mov	x1, #1
   311dc:      	bl	0x18ab0 <$x+0x760>    ; fwrite@GLIBC_2.17
   311e0:      	ldr	x3, [x20]
   311e4:      	mov	x2, #1
   311e8:      	mov	x1, x2
   311ec:      	adrp	x0, 0x61000 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x7c>
   311f0:      	add	x0, x0, #4024    ; 0x61fb8 .rodata
   311f4:      	bl	0x18ab0 <$x+0x760>    ; fwrite@GLIBC_2.17
   311f8:      	bl	0x18520 <$x+0x1d0>    ; rcutils_reset_error
   311fc:      	b	0x310d4 <XhandNode::disarm(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x64>
   31200:      	bl	0x192d0 <$x+0xf80>    ; __stack_chk_fail@GLIBC_2.17
   31204:      	ldr	x1, [sp, #16]
   31208:      	mov	x19, x0
   3120c:      	cbz	x1, 0x31218 <XhandNode::disarm(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x1a8>
   31210:      	mov	x0, x1
   31214:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   31218:      	mov	x0, x19
   3121c:      	bl	0x18b60 <$x+0x810>    ; _Unwind_Resume@GCC_3.0
   31220:      	b	0x31204 <XhandNode::disarm(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x194>
   31224:      	nop
   31228:      	nop
   3122c:      	nop

0000000000031230 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const>:
   31230:      	sub	sp, sp, #240
   31234:      	adrp	x3, 0x8d000 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x174>
   31238:      	stp	x29, x30, [sp, #128]
   3123c:      	add	x29, sp, #128
   31240:      	ldr	x3, [x3, #4048]
   31244:      	stp	d8, d9, [sp, #224]
   31248:      	ldr	x4, [x0]
   3124c:      	stp	x0, x4, [sp]
   31250:      	ldr	x0, [x3]
   31254:      	str	x0, [sp, #120]
   31258:      	mov	x0, #0
   3125c:      	str	x1, [sp, #16]
   31260:      	ldr	x0, [x4, #1192]
   31264:      	ldrb	w0, [x0, #528]
   31268:      	cbnz	w0, 0x31298 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x68>
   3126c:      	adrp	x0, 0x8d000 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x1ac>
   31270:      	ldr	x0, [x0, #4048]
   31274:      	ldr	x2, [sp, #120]
   31278:      	ldr	x1, [x0]
   3127c:      	subs	x2, x2, x1
   31280:      	mov	x1, #0
   31284:      	b.ne	0x31858 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x628>
   31288:      	ldp	x29, x30, [sp, #128]
   3128c:      	ldp	d8, d9, [sp, #224]
   31290:      	add	sp, sp, #240
   31294:      	ret
   31298:      	mov	x0, x2
   3129c:      	stp	x19, x20, [sp, #144]
   312a0:      	stp	x21, x22, [sp, #160]
   312a4:      	bl	0x18420 <$x+0xd0>    ; rclcpp::MessageInfo::get_rmw_message_info() const
   312a8:      	ldr	x1, [x0, #32]
   312ac:      	cbz	x1, 0x3151c <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x2ec>
   312b0:      	add	x1, x0, #40    ; 0x8d028 .data.rel.ro
   312b4:      	stp	x27, x28, [sp, #208]
   312b8:      	add	x27, x0, #64    ; 0x8d040 .data.rel.ro
   312bc:      	sub	x2, x27, x1
   312c0:      	asr	x3, x2, #2
   312c4:      	cmp	x3, #0
   312c8:      	b.le	0x31500 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x2d0>
   312cc:      	add	x3, x3, #10    ; 0x8d00a .data.rel.ro
   312d0:      	add	x3, x0, x3, lsl #2
   312d4:      	b	0x312fc <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0xcc>
   312d8:      	ldrb	w2, [x1, #1]
   312dc:      	cbnz	w2, 0x3176c <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x53c>
   312e0:      	ldrb	w2, [x1, #2]
   312e4:      	cbnz	w2, 0x31774 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x544>
   312e8:      	ldrb	w2, [x1, #3]
   312ec:      	cbnz	w2, 0x3177c <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x54c>
   312f0:      	add	x1, x1, #4    ; 0x8d004 .data.rel.ro
   312f4:      	cmp	x1, x3
   312f8:      	b.eq	0x314fc <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x2cc>
   312fc:      	ldrb	w2, [x1]
   31300:      	cbz	w2, 0x312d8 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0xa8>
   31304:      	cmp	x27, x1
   31308:      	b.eq	0x31518 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x2e8>
   3130c:      	strb	wzr, [sp, #80]
   31310:      	adrp	x2, 0x62000 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x1a4>
   31314:      	stp	x23, x24, [sp, #176]
   31318:      	add	x23, sp, #80
   3131c:      	add	x2, x2, #176    ; 0x620b0 "0123456789abcdef"
   31320:      	str	x23, [sp, #64]
   31324:      	add	x24, sp, #96
   31328:      	stp	x25, x26, [sp, #192]
   3132c:      	add	x21, x0, #41    ; 0x8d029 .data.rel.ro
   31330:      	mov	x1, x23
   31334:      	ldrb	w19, [x0, #40]
   31338:      	add	x28, sp, #64
   3133c:      	ldp	x4, x5, [x2]
   31340:      	stp	x4, x5, [sp, #96]
   31344:      	lsr	w3, w19, #4
   31348:      	ldrb	w0, [x2, #16]
   3134c:      	mov	x20, #1
   31350:      	mov	x22, #0
   31354:      	mov	x25, #15
   31358:      	ldrb	w26, [x24, w3, sxtw]
   3135c:      	strb	w0, [x24, #16]
   31360:      	str	x23, [sp, #24]
   31364:      	nop
   31368:      	strb	w26, [x1, x22]
   3136c:      	and	w19, w19, #0xf
   31370:      	str	x20, [sp, #72]
   31374:      	ldr	x0, [sp, #64]
   31378:      	ldrb	w22, [x24, w19, sxtw]
   3137c:      	strb	wzr, [x0, x20]
   31380:      	ldp	x1, x20, [sp, #64]
   31384:      	ldr	x0, [sp, #80]
   31388:      	cmp	x1, x23
   3138c:      	add	x19, x20, #1    ; 0x8d001 .data.rel.ro
   31390:      	csel	x0, x0, x25, ne
   31394:      	cmp	x19, x0
   31398:      	b.hi	0x313fc <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x1cc>
   3139c:      	strb	w22, [x1, x20]
   313a0:      	str	x19, [sp, #72]
   313a4:      	ldr	x0, [sp, #64]
   313a8:      	strb	wzr, [x0, x19]
   313ac:      	cmp	x21, x27
   313b0:      	b.eq	0x31430 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x200>
   313b4:      	ldp	x1, x22, [sp, #64]
   313b8:      	ldrb	w19, [x21], #1
   313bc:      	ldr	x0, [sp, #80]
   313c0:      	lsr	w2, w19, #4
   313c4:      	cmp	x1, x23
   313c8:      	add	x20, x22, #1
   313cc:      	csel	x0, x0, x25, ne
   313d0:      	ldrb	w26, [x24, w2, sxtw]
   313d4:      	cmp	x0, x20
   313d8:      	b.hs	0x31368 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x138>
   313dc:      	mov	x1, x22
   313e0:      	mov	x0, x28
   313e4:      	mov	x4, #1
   313e8:      	mov	x3, #0
   313ec:      	mov	x2, #0
   313f0:      	bl	0x189a0 <$x+0x650>    ; std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_mutate(unsigned long, unsigned long, char const*, unsigned long)@GLIBCXX_3.4.21
   313f4:      	ldr	x1, [sp, #64]
   313f8:      	b	0x31368 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x138>
   313fc:      	mov	x1, x20
   31400:      	mov	x0, x28
   31404:      	mov	x4, #1
   31408:      	mov	x3, #0
   3140c:      	mov	x2, #0
   31410:      	bl	0x189a0 <$x+0x650>    ; std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_mutate(unsigned long, unsigned long, char const*, unsigned long)@GLIBCXX_3.4.21
   31414:      	ldr	x1, [sp, #64]
   31418:      	strb	w22, [x1, x20]
   3141c:      	str	x19, [sp, #72]
   31420:      	ldr	x0, [sp, #64]
   31424:      	strb	wzr, [x0, x19]
   31428:      	cmp	x21, x27
   3142c:      	b.ne	0x313b4 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x184>
   31430:      	ldr	x0, [sp, #64]
   31434:      	add	x19, sp, #48
   31438:      	str	x19, [sp, #32]
   3143c:      	cmp	x0, x23
   31440:      	b.eq	0x31558 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x328>
   31444:      	ldr	x1, [sp, #80]
   31448:      	str	x0, [sp, #32]
   3144c:      	str	x1, [sp, #48]
   31450:      	ldr	x1, [sp, #8]
   31454:      	ldr	x2, [sp, #72]
   31458:      	str	x2, [sp, #40]
   3145c:      	ldrb	w0, [x1, #1184]
   31460:      	add	x20, x1, #1152
   31464:      	cbnz	w0, 0x3174c <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x51c>
   31468:      	cbz	x2, 0x317b8 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x588>
   3146c:      	ldr	x0, [x20, #8]
   31470:      	cbz	x0, 0x31578 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x348>
   31474:      	ldr	x21, [sp, #32]
   31478:      	cmp	x2, x0
   3147c:      	b.eq	0x31564 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x334>
   31480:      	ldp	x23, x24, [sp, #176]
   31484:      	ldp	x25, x26, [sp, #192]
   31488:      	ldp	x27, x28, [sp, #208]
   3148c:      	mov	w0, #1
   31490:      	strb	w0, [x20, #32]
   31494:      	cmp	x21, x19
   31498:      	b.eq	0x314ac <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x27c>
   3149c:      	ldr	x1, [sp, #48]
   314a0:      	mov	x0, x21
   314a4:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   314a8:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   314ac:      	ldr	x0, [sp]
   314b0:      	add	x19, sp, #64
   314b4:      	adrp	x1, 0x62000 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x348>
   314b8:      	add	x1, x1, #56    ; 0x62038 "command source changed or unavailable; re-enable required"
   314bc:      	ldr	x20, [x0]
   314c0:      	mov	x0, x19
   314c4:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   314c8:      	mov	x1, x19
   314cc:      	mov	x0, x20
   314d0:      	bl	0x31070 <XhandNode::disarm(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   314d4:      	ldr	x1, [sp, #24]
   314d8:      	ldr	x0, [sp, #64]
   314dc:      	cmp	x0, x1
   314e0:      	b.eq	0x31760 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x530>
   314e4:      	ldr	x1, [sp, #80]
   314e8:      	add	x1, x1, #1    ; 0x62001 "hand_node.cpp:167] error initializing logging: "
   314ec:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   314f0:      	ldp	x19, x20, [sp, #144]
   314f4:      	ldp	x21, x22, [sp, #160]
   314f8:      	b	0x3126c <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x3c>
   314fc:      	sub	x2, x27, x1
   31500:      	cmp	x2, #2
   31504:      	b.eq	0x31790 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x560>
   31508:      	cmp	x2, #3
   3150c:      	b.eq	0x31784 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x554>
   31510:      	cmp	x2, #1
   31514:      	b.eq	0x3179c <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x56c>
   31518:      	ldp	x27, x28, [sp, #208]
   3151c:      	add	x19, sp, #48
   31520:      	ldr	x1, [sp, #8]
   31524:      	stp	x19, xzr, [sp, #32]
   31528:      	strb	wzr, [sp, #48]
   3152c:      	add	x20, x1, #1152    ; 0x62480 "input node_timers cannot be null"
   31530:      	ldrb	w0, [x1, #1184]
   31534:      	cbnz	w0, 0x31548 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x318>
   31538:      	add	x0, sp, #80
   3153c:      	str	x0, [sp, #24]
   31540:      	ldr	x21, [sp, #32]
   31544:      	b	0x3148c <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x25c>
   31548:      	add	x0, sp, #80
   3154c:      	str	x0, [sp, #24]
   31550:      	ldr	x21, [sp, #32]
   31554:      	b	0x31494 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x264>
   31558:      	ldp	x0, x1, [sp, #80]
   3155c:      	stp	x0, x1, [sp, #48]
   31560:      	b	0x31450 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x220>
   31564:      	ldr	x1, [x1, #1152]
   31568:      	mov	x0, x21
   3156c:      	bl	0x19390 <$x+0x1040>    ; memcmp@GLIBC_2.17
   31570:      	cbnz	w0, 0x31480 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x250>
   31574:      	nop
   31578:      	mov	x0, x20
   3157c:      	add	x1, sp, #32
   31580:      	bl	0x19300 <$x+0xfb0>    ; std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_assign(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@G
   31584:      	ldr	x0, [sp, #32]
   31588:      	cmp	x0, x19
   3158c:      	b.eq	0x3159c <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x36c>
   31590:      	ldr	x1, [sp, #48]
   31594:      	add	x1, x1, #1    ; 0x62001 "hand_node.cpp:167] error initializing logging: "
   31598:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   3159c:      	ldr	x0, [sp, #16]
   315a0:      	ldr	x1, [x0]
   315a4:      	ldr	x0, [sp]
   315a8:      	ldr	s9, [x1]
   315ac:      	ldr	x0, [x0]
   315b0:      	fcvt	d8, s9
   315b4:      	ldr	x19, [x0, #1192]
   315b8:      	ldrb	w20, [x19, #533]
   315bc:      	bl	0x19000 <$x+0xcb0>    ; std::chrono::_V2::steady_clock::now()@GLIBCXX_3.4.19
   315c0:      	fabs	d2, d8
   315c4:      	mov	x1, #9218868437227405311
   315c8:      	fmov	d1, x1
   315cc:      	fmov	d0, x0
   315d0:      	fcmp	d2, d1
   315d4:      	b.hi	0x316e4 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x4b4>
   315d8:      	scvtf	d0, d0
   315dc:      	mov	x0, #225833675390976
   315e0:      	movk	x0, #16845, lsl #48
   315e4:      	fmov	d2, x0
   315e8:      	fdiv	d0, d0, d2
   315ec:      	fabs	d2, d0
   315f0:      	fcmp	d2, d1
   315f4:      	b.hi	0x316e4 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x4b4>
   315f8:      	fcmpe	s9, #0.0
   315fc:      	b.mi	0x316e4 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x4b4>
   31600:      	fmov	s1, #1.00000000
   31604:      	fcmpe	s9, s1
   31608:      	b.gt	0x316e4 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x4b4>
   3160c:      	ldrb	w0, [x19, #528]
   31610:      	cbz	w0, 0x31698 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x468>
   31614:      	ldrb	w0, [x19, #531]
   31618:      	cbz	w0, 0x31638 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x408>
   3161c:      	ldr	d1, [x19, #536]
   31620:      	fcmpe	d0, d1
   31624:      	b.mi	0x316e4 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x4b4>
   31628:      	fsub	d1, d0, d1
   3162c:      	ldr	d2, [x19, #408]
   31630:      	fcmpe	d1, d2
   31634:      	b.gt	0x317cc <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x59c>
   31638:      	ldrb	w1, [x19, #416]
   3163c:      	mov	w2, #1
   31640:      	strb	w2, [x19, #531]
   31644:      	str	d0, [x19, #536]
   31648:      	ldrb	w0, [x19, #529]
   3164c:      	cbnz	w1, 0x31658 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x428>
   31650:      	fmov	d0, #1.00000000
   31654:      	fsub	d8, d0, d8
   31658:      	adrp	x1, 0x6a000 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x50c>
   3165c:      	ldp	d1, d0, [x19, #384]
   31660:      	ldr	d2, [x1, #1592]
   31664:      	fadd	d1, d1, d2
   31668:      	cbnz	w0, 0x3180c <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x5dc>
   3166c:      	ldrb	w1, [x19, #530]
   31670:      	fsub	d0, d0, d2
   31674:      	ldrb	w0, [x19, #417]
   31678:      	cbz	w1, 0x31690 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x460>
   3167c:      	cbz	w0, 0x317ac <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x57c>
   31680:      	fcmpe	d1, d8
   31684:      	b.ge	0x31698 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x468>
   31688:      	strb	wzr, [x19, #530]
   3168c:      	strb	wzr, [x19, #533]
   31690:      	cbz	w0, 0x31820 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x5f0>
   31694:      	str	d8, [x19, #544]
   31698:      	adrp	x0, 0x8d000 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x5d8>
   3169c:      	ldr	x0, [x0, #4048]
   316a0:      	ldr	x2, [sp, #120]
   316a4:      	ldr	x1, [x0]
   316a8:      	subs	x2, x2, x1
   316ac:      	mov	x1, #0
   316b0:      	b.ne	0x3186c <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x63c>
   316b4:      	ldr	x0, [sp]
   316b8:      	mov	w1, w20
   316bc:      	ldp	x29, x30, [sp, #128]
   316c0:      	ldp	x19, x20, [sp, #144]
   316c4:      	ldp	x21, x22, [sp, #160]
   316c8:      	ldp	x23, x24, [sp, #176]
   316cc:      	ldp	x25, x26, [sp, #192]
   316d0:      	ldp	x27, x28, [sp, #208]
   316d4:      	ldr	x0, [x0]
   316d8:      	ldp	d8, d9, [sp, #224]
   316dc:      	add	sp, sp, #240
   316e0:      	b	0x30e80 <XhandNode::update_input_pause(bool)>
   316e4:      	ldr	x0, [sp]
   316e8:      	adrp	x1, 0x62000 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x57c>
   316ec:      	add	x1, x1, #120    ; 0x62078 "invalid command or control clock; re-enable required"
   316f0:      	ldr	x20, [x0]
   316f4:      	mov	w0, #256
   316f8:      	movk	w0, #1, lsl #16
   316fc:      	str	w0, [x19, #528]
   31700:      	strh	wzr, [x19, #532]
   31704:      	add	x0, sp, #64
   31708:      	mov	x19, x0
   3170c:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   31710:      	mov	x1, x19
   31714:      	mov	x0, x20
   31718:      	bl	0x31070 <XhandNode::disarm(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   3171c:      	ldr	x0, [sp, #64]
   31720:      	cmp	x0, x23
   31724:      	b.eq	0x31734 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x504>
   31728:      	ldr	x1, [sp, #80]
   3172c:      	add	x1, x1, #1    ; 0x62001 "hand_node.cpp:167] error initializing logging: "
   31730:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   31734:      	ldp	x19, x20, [sp, #144]
   31738:      	ldp	x21, x22, [sp, #160]
   3173c:      	ldp	x23, x24, [sp, #176]
   31740:      	ldp	x25, x26, [sp, #192]
   31744:      	ldp	x27, x28, [sp, #208]
   31748:      	b	0x3126c <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x3c>
   3174c:      	ldr	x21, [sp, #32]
   31750:      	ldp	x23, x24, [sp, #176]
   31754:      	ldp	x25, x26, [sp, #192]
   31758:      	ldp	x27, x28, [sp, #208]
   3175c:      	b	0x31494 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x264>
   31760:      	ldp	x19, x20, [sp, #144]
   31764:      	ldp	x21, x22, [sp, #160]
   31768:      	b	0x3126c <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x3c>
   3176c:      	add	x1, x1, #1    ; 0x62001 "hand_node.cpp:167] error initializing logging: "
   31770:      	b	0x31304 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0xd4>
   31774:      	add	x1, x1, #2    ; 0x62002 "and_node.cpp:167] error initializing logging: "
   31778:      	b	0x31304 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0xd4>
   3177c:      	add	x1, x1, #3    ; 0x62003 "nd_node.cpp:167] error initializing logging: "
   31780:      	b	0x31304 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0xd4>
   31784:      	ldrb	w2, [x1]
   31788:      	cbnz	w2, 0x31304 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0xd4>
   3178c:      	add	x1, x1, #1    ; 0x62001 "hand_node.cpp:167] error initializing logging: "
   31790:      	ldrb	w2, [x1]
   31794:      	cbnz	w2, 0x31304 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0xd4>
   31798:      	add	x1, x1, #1    ; 0x62001 "hand_node.cpp:167] error initializing logging: "
   3179c:      	ldrb	w2, [x1]
   317a0:      	cbnz	w2, 0x31304 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0xd4>
   317a4:      	ldp	x27, x28, [sp, #208]
   317a8:      	b	0x3151c <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x2ec>
   317ac:      	fcmpe	d8, d0
   317b0:      	b.ge	0x31688 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x458>
   317b4:      	b	0x31698 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x468>
   317b8:      	ldr	x21, [sp, #32]
   317bc:      	ldp	x23, x24, [sp, #176]
   317c0:      	ldp	x25, x26, [sp, #192]
   317c4:      	ldp	x27, x28, [sp, #208]
   317c8:      	b	0x3148c <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x25c>
   317cc:      	add	x0, x19, #512
   317d0:      	mov	w2, #257
   317d4:      	str	xzr, [x19, #544]
   317d8:      	movk	w2, #1, lsl #16
   317dc:      	ldr	d1, [x19, #384]
   317e0:      	mov	w1, #1
   317e4:      	stur	w2, [x0, #17]
   317e8:      	strb	w1, [x19, #533]
   317ec:      	ldrb	w0, [x19, #416]
   317f0:      	str	d0, [x19, #536]
   317f4:      	cbnz	w0, 0x31848 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x618>
   317f8:      	adrp	x0, 0x6a000 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x6ac>
   317fc:      	fmov	d0, #1.00000000
   31800:      	ldr	d2, [x0, #1592]
   31804:      	fsub	d8, d0, d8
   31808:      	fadd	d1, d1, d2
   3180c:      	fcmpe	d8, d1
   31810:      	b.ls	0x31818 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x5e8>
   31814:      	b	0x31698 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x468>
   31818:      	strb	wzr, [x19, #529]
   3181c:      	b	0x31698 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x468>
   31820:      	fcmpe	d8, d0
   31824:      	b.ge	0x3183c <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x60c>
   31828:      	fcmpe	d1, d8
   3182c:      	b.ge	0x31834 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x604>
   31830:      	b	0x31698 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x468>
   31834:      	str	xzr, [x19, #544]
   31838:      	b	0x31698 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x468>
   3183c:      	fmov	d0, #1.00000000
   31840:      	str	d0, [x19, #544]
   31844:      	b	0x31698 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x468>
   31848:      	adrp	x0, 0x6a000 <XhandNode::~XhandNode()+0x3c>
   3184c:      	ldr	d0, [x0, #1592]
   31850:      	fadd	d1, d1, d0
   31854:      	b	0x3180c <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x5dc>
   31858:      	stp	x19, x20, [sp, #144]
   3185c:      	stp	x21, x22, [sp, #160]
   31860:      	stp	x23, x24, [sp, #176]
   31864:      	stp	x25, x26, [sp, #192]
   31868:      	stp	x27, x28, [sp, #208]
   3186c:      	bl	0x192d0 <$x+0xf80>    ; __stack_chk_fail@GLIBC_2.17
   31870:      	ldr	x2, [sp, #32]
   31874:      	mov	x20, x0
   31878:      	cmp	x2, x19
   3187c:      	b.eq	0x31890 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x660>
   31880:      	ldr	x1, [sp, #48]
   31884:      	mov	x0, x2
   31888:      	add	x1, x1, #1    ; 0x62001 "hand_node.cpp:167] error initializing logging: "
   3188c:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   31890:      	mov	x0, x20
   31894:      	bl	0x18b60 <$x+0x810>    ; _Unwind_Resume@GCC_3.0
   31898:      	ldr	x2, [sp, #64]
   3189c:      	mov	x19, x0
   318a0:      	cmp	x2, x23
   318a4:      	b.eq	0x318b8 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x688>
   318a8:      	ldr	x1, [sp, #80]
   318ac:      	mov	x0, x2
   318b0:      	add	x1, x1, #1    ; 0x62001 "hand_node.cpp:167] error initializing logging: "
   318b4:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   318b8:      	mov	x0, x19
   318bc:      	bl	0x18b60 <$x+0x810>    ; _Unwind_Resume@GCC_3.0
   318c0:      	b	0x31898 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x668>
   318c4:      	mov	x19, x0
   318c8:      	stp	x23, x24, [sp, #176]
   318cc:      	ldr	x0, [sp, #24]
   318d0:      	stp	x25, x26, [sp, #192]
   318d4:      	ldr	x2, [sp, #64]
   318d8:      	stp	x27, x28, [sp, #208]
   318dc:      	cmp	x2, x0
   318e0:      	b.ne	0x318a8 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x678>
   318e4:      	b	0x318b8 <XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)::operator()(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&) const+0x688>
   318e8:      	nop
   318ec:      	nop

00000000000318f0 <XhandNode::~XhandNode()>:
   318f0:      	stp	x29, x30, [sp, #-32]!
   318f4:      	adrp	x1, 0x8a000 <XhandNode::~XhandNode()+0x168>
   318f8:      	add	x1, x1, #2336    ; 0x8a920 .data.rel.ro
   318fc:      	mov	x29, sp
   31900:      	stp	x19, x20, [sp, #16]
   31904:      	mov	x19, x0
   31908:      	ldr	x0, [x0, #1216]
   3190c:      	str	x1, [x19]
   31910:      	cbz	x0, 0x31918 <XhandNode::~XhandNode()+0x28>
   31914:      	bl	0x19310 <$x+0xfc0>    ; xhand_control::XHandControl::close_device()
   31918:      	ldr	x0, [x19, #1328]
   3191c:      	cbz	x0, 0x31924 <XhandNode::~XhandNode()+0x34>
   31920:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   31924:      	ldr	x0, [x19, #1312]
   31928:      	cbz	x0, 0x31930 <XhandNode::~XhandNode()+0x40>
   3192c:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   31930:      	ldr	x0, [x19, #1296]
   31934:      	cbz	x0, 0x3193c <XhandNode::~XhandNode()+0x4c>
   31938:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   3193c:      	ldr	x0, [x19, #1280]
   31940:      	cbz	x0, 0x31948 <XhandNode::~XhandNode()+0x58>
   31944:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   31948:      	ldr	x0, [x19, #1264]
   3194c:      	cbz	x0, 0x31954 <XhandNode::~XhandNode()+0x64>
   31950:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   31954:      	ldr	x0, [x19, #1248]
   31958:      	cbz	x0, 0x31960 <XhandNode::~XhandNode()+0x70>
   3195c:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   31960:      	ldr	x0, [x19, #1232]
   31964:      	cbz	x0, 0x3196c <XhandNode::~XhandNode()+0x7c>
   31968:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   3196c:      	ldr	x20, [x19, #1216]
   31970:      	cbz	x20, 0x31988 <XhandNode::~XhandNode()+0x98>
   31974:      	mov	x0, x20
   31978:      	bl	0x18e10 <$x+0xac0>    ; xhand_control::XHandControl::~XHandControl()
   3197c:      	mov	x0, x20
   31980:      	mov	x1, #200
   31984:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   31988:      	ldr	x20, [x19, #1208]
   3198c:      	cbz	x20, 0x319b0 <XhandNode::~XhandNode()+0xc0>
   31990:      	ldr	w0, [x20]
   31994:      	tbnz	w0, #31, 0x319a4 <XhandNode::~XhandNode()+0xb4>
   31998:      	ldrb	w1, [x20, #4]
   3199c:      	cbnz	w1, 0x31a50 <XhandNode::~XhandNode()+0x160>
   319a0:      	bl	0x18db0 <$x+0xa60>    ; close@GLIBC_2.17
   319a4:      	mov	x0, x20
   319a8:      	mov	x1, #8
   319ac:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   319b0:      	ldr	x0, [x19, #1200]
   319b4:      	cbz	x0, 0x319c0 <XhandNode::~XhandNode()+0xd0>
   319b8:      	mov	x1, #8
   319bc:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   319c0:      	ldr	x0, [x19, #1192]
   319c4:      	cbz	x0, 0x319d0 <XhandNode::~XhandNode()+0xe0>
   319c8:      	mov	x1, #568
   319cc:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   319d0:      	ldr	x0, [x19, #1152]
   319d4:      	add	x1, x19, #1168
   319d8:      	cmp	x0, x1
   319dc:      	b.eq	0x319ec <XhandNode::~XhandNode()+0xfc>
   319e0:      	ldr	x1, [x19, #1168]
   319e4:      	add	x1, x1, #1
   319e8:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   319ec:      	ldr	x0, [x19, #960]
   319f0:      	add	x1, x19, #976
   319f4:      	cmp	x0, x1
   319f8:      	b.eq	0x31a08 <XhandNode::~XhandNode()+0x118>
   319fc:      	ldr	x1, [x19, #976]
   31a00:      	add	x1, x1, #1
   31a04:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   31a08:      	ldr	x0, [x19, #928]
   31a0c:      	add	x1, x19, #944
   31a10:      	cmp	x0, x1
   31a14:      	b.eq	0x31a24 <XhandNode::~XhandNode()+0x134>
   31a18:      	ldr	x1, [x19, #944]
   31a1c:      	add	x1, x1, #1
   31a20:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   31a24:      	ldr	x0, [x19, #896]
   31a28:      	add	x1, x19, #912
   31a2c:      	cmp	x0, x1
   31a30:      	b.eq	0x31a40 <XhandNode::~XhandNode()+0x150>
   31a34:      	ldr	x1, [x19, #912]
   31a38:      	add	x1, x1, #1
   31a3c:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   31a40:      	mov	x0, x19
   31a44:      	ldp	x19, x20, [sp, #16]
   31a48:      	ldp	x29, x30, [sp], #32
   31a4c:      	b	0x18870 <$x+0x520>    ; rclcpp::Node::~Node()
   31a50:      	mov	x1, #21517
   31a54:      	bl	0x19250 <$x+0xf00>    ; ioctl@GLIBC_2.17
   31a58:      	ldr	w0, [x20]
   31a5c:      	bl	0x18db0 <$x+0xa60>    ; close@GLIBC_2.17
   31a60:      	b	0x319a4 <XhandNode::~XhandNode()+0xb4>
   31a64:      	nop
   31a68:      	nop
   31a6c:      	nop
