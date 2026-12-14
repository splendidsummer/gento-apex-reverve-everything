
zy_gripper_auto_test:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000012ba0 <AutoTestPublisher::AutoTestPublisher()>:
   12ba0:      	stp	x29, x30, [sp, #-112]!
   12ba4:      	mov	x29, sp
   12ba8:      	stp	x19, x20, [sp, #16]
   12bac:      	stp	x21, x22, [sp, #32]
   12bb0:      	stp	x23, x24, [sp, #48]
   12bb4:      	stp	x25, x26, [sp, #64]
   12bb8:      	stp	x27, x28, [sp, #80]
   12bbc:      	str	d8, [sp, #96]
   12bc0:      	sub	sp, sp, #1088
   12bc4:      	str	xzr, [sp, #1024]
   12bc8:      	adrp	x2, 0x2d000 <AutoTestPublisher::AutoTestPublisher()+0x94>
   12bcc:      	add	x25, sp, #272
   12bd0:      	add	x26, sp, #144
   12bd4:      	ldr	x2, [x2, #3896]
   12bd8:      	mov	x1, x26
   12bdc:      	mov	x21, x0
   12be0:      	add	x24, sp, #288
   12be4:      	ldr	x3, [x2]
   12be8:      	str	x3, [sp, #1080]
   12bec:      	mov	x3, #0
   12bf0:      	mov	x0, x25
   12bf4:      	mov	x3, #20
   12bf8:      	mov	x2, #0
   12bfc:      	str	x3, [sp, #144]
   12c00:      	add	x19, sp, #104
   12c04:      	str	x24, [sp, #272]
   12c08:      	bl	0x8b40 <$x+0x9a0>    ; std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_create(unsigned long&, unsigned long)@GLIBCXX_3.4.21
   12c0c:      	adrp	x1, 0x17000 <AutoTestPublisher::AutoTestPublisher()+0x80>
   12c10:      	add	x1, x1, #2376    ; 0x17948 "zy_gripper_auto_test"
   12c14:      	ldr	x2, [sp, #144]
   12c18:      	str	x0, [sp, #272]
   12c1c:      	str	x2, [sp, #288]
   12c20:      	mov	x8, x19
   12c24:      	ldp	x2, x3, [x1]
   12c28:      	stp	x2, x3, [x0]
   12c2c:      	ldr	w1, [x1, #16]
   12c30:      	str	w1, [x0, #16]
   12c34:      	ldr	x0, [sp, #144]
   12c38:      	str	x0, [sp, #280]
   12c3c:      	ldr	x1, [sp, #272]
   12c40:      	strb	wzr, [x1, x0]
   12c44:      	bl	0x86b0 <$x+0x510>    ; rcutils_get_default_allocator
   12c48:      	mov	x1, sp
   12c4c:      	add	x23, sp, #432
   12c50:      	ldp	q0, q1, [x19]
   12c54:      	mov	x0, x23
   12c58:      	ldr	x2, [x19, #32]
   12c5c:      	str	x2, [x1, #32]
   12c60:      	stp	q0, q1, [x1]
   12c64:      	bl	0x8c10 <$x+0xa70>    ; rclcpp::NodeOptions::NodeOptions(rcutils_allocator_s)
   12c68:      	mov	x2, x23
   12c6c:      	mov	x1, x25
   12c70:      	mov	x0, x21
   12c74:      	bl	0x8b80 <$x+0x9e0>    ; rclcpp::Node::Node(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::NodeOptions const&)
   12c78:      	ldr	x3, [sp, #1016]
   12c7c:      	adrp	x0, 0x2c000 <AutoTestPublisher::AutoTestPublisher()+0x144>
   12c80:      	add	x0, x0, #3456    ; 0x2cd80 .data.rel.ro
   12c84:      	str	x0, [sp, #432]
   12c88:      	cbz	x3, 0x12c9c <AutoTestPublisher::AutoTestPublisher()+0xfc>
   12c8c:      	add	x1, sp, #1000
   12c90:      	mov	w2, #3
   12c94:      	mov	x0, x1
   12c98:      	blr	x3
   12c9c:      	ldr	x0, [sp, #976]
   12ca0:      	cbz	x0, 0x12cb0 <AutoTestPublisher::AutoTestPublisher()+0x110>
   12ca4:      	ldr	x1, [sp, #992]
   12ca8:      	sub	x1, x1, x0
   12cac:      	bl	0x8720 <$x+0x580>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   12cb0:      	ldr	x0, [sp, #944]
   12cb4:      	add	x1, sp, #960
   12cb8:      	cmp	x0, x1
   12cbc:      	b.eq	0x12ccc <AutoTestPublisher::AutoTestPublisher()+0x12c>
   12cc0:      	ldr	x1, [sp, #960]
   12cc4:      	add	x1, x1, #1
   12cc8:      	bl	0x8720 <$x+0x580>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   12ccc:      	ldr	x0, [sp, #936]
   12cd0:      	cbz	x0, 0x12cd8 <AutoTestPublisher::AutoTestPublisher()+0x138>
   12cd4:      	bl	0xd4b0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   12cd8:      	ldr	x0, [sp, #920]
   12cdc:      	cbz	x0, 0x12ce4 <AutoTestPublisher::AutoTestPublisher()+0x144>
   12ce0:      	bl	0xd4b0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   12ce4:      	ldr	x3, [sp, #888]
   12ce8:      	cbz	x3, 0x12cfc <AutoTestPublisher::AutoTestPublisher()+0x15c>
   12cec:      	add	x1, sp, #872
   12cf0:      	mov	w2, #3
   12cf4:      	mov	x0, x1
   12cf8:      	blr	x3
   12cfc:      	ldr	x3, [sp, #856]
   12d00:      	cbz	x3, 0x12d14 <AutoTestPublisher::AutoTestPublisher()+0x174>
   12d04:      	add	x1, sp, #840
   12d08:      	mov	w2, #3
   12d0c:      	mov	x0, x1
   12d10:      	blr	x3
   12d14:      	ldr	x3, [sp, #824]
   12d18:      	cbz	x3, 0x12d2c <AutoTestPublisher::AutoTestPublisher()+0x18c>
   12d1c:      	add	x1, sp, #808
   12d20:      	mov	w2, #3
   12d24:      	mov	x0, x1
   12d28:      	blr	x3
   12d2c:      	ldp	x20, x22, [sp, #496]
   12d30:      	cmp	x20, x22
   12d34:      	b.eq	0x12e20 <AutoTestPublisher::AutoTestPublisher()+0x280>
   12d38:      	ldp	x19, x27, [x20, #200]
   12d3c:      	cmp	x19, x27
   12d40:      	b.eq	0x12d74 <AutoTestPublisher::AutoTestPublisher()+0x1d4>
   12d44:      	nop
   12d48:      	mov	x1, x19
   12d4c:      	ldr	x0, [x1], #16
   12d50:      	cmp	x0, x1
   12d54:      	b.eq	0x13338 <AutoTestPublisher::AutoTestPublisher()+0x798>
   12d58:      	ldr	x1, [x19, #16]
   12d5c:      	add	x19, x19, #32
   12d60:      	add	x1, x1, #1
   12d64:      	bl	0x8720 <$x+0x580>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   12d68:      	cmp	x19, x27
   12d6c:      	b.ne	0x12d48 <AutoTestPublisher::AutoTestPublisher()+0x1a8>
   12d70:      	ldr	x27, [x20, #200]
   12d74:      	cbz	x27, 0x12d88 <AutoTestPublisher::AutoTestPublisher()+0x1e8>
   12d78:      	ldr	x1, [x20, #216]
   12d7c:      	mov	x0, x27
   12d80:      	sub	x1, x1, x27
   12d84:      	bl	0x8720 <$x+0x580>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   12d88:      	ldr	x0, [x20, #176]
   12d8c:      	cbz	x0, 0x12d9c <AutoTestPublisher::AutoTestPublisher()+0x1fc>
   12d90:      	ldr	x1, [x20, #192]
   12d94:      	sub	x1, x1, x0
   12d98:      	bl	0x8720 <$x+0x580>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   12d9c:      	ldr	x0, [x20, #152]
   12da0:      	cbz	x0, 0x12db0 <AutoTestPublisher::AutoTestPublisher()+0x210>
   12da4:      	ldr	x1, [x20, #168]
   12da8:      	sub	x1, x1, x0
   12dac:      	bl	0x8720 <$x+0x580>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   12db0:      	ldr	x0, [x20, #112]
   12db4:      	cbz	x0, 0x12dc4 <AutoTestPublisher::AutoTestPublisher()+0x224>
   12db8:      	ldr	x1, [x20, #144]
   12dbc:      	sub	x1, x1, x0
   12dc0:      	bl	0x8720 <$x+0x580>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   12dc4:      	ldr	x0, [x20, #88]
   12dc8:      	cbz	x0, 0x12dd8 <AutoTestPublisher::AutoTestPublisher()+0x238>
   12dcc:      	ldr	x1, [x20, #104]
   12dd0:      	sub	x1, x1, x0
   12dd4:      	bl	0x8720 <$x+0x580>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   12dd8:      	ldr	x0, [x20, #56]
   12ddc:      	add	x1, x20, #72
   12de0:      	cmp	x0, x1
   12de4:      	b.eq	0x12df4 <AutoTestPublisher::AutoTestPublisher()+0x254>
   12de8:      	ldr	x1, [x20, #72]
   12dec:      	add	x1, x1, #1
   12df0:      	bl	0x8720 <$x+0x580>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   12df4:      	mov	x1, x20
   12df8:      	ldr	x0, [x1], #16
   12dfc:      	cmp	x0, x1
   12e00:      	b.eq	0x13360 <AutoTestPublisher::AutoTestPublisher()+0x7c0>
   12e04:      	ldr	x1, [x20, #16]
   12e08:      	add	x20, x20, #224
   12e0c:      	add	x1, x1, #1
   12e10:      	bl	0x8720 <$x+0x580>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   12e14:      	cmp	x22, x20
   12e18:      	b.ne	0x12d38 <AutoTestPublisher::AutoTestPublisher()+0x198>
   12e1c:      	ldr	x22, [sp, #496]
   12e20:      	cbz	x22, 0x12e34 <AutoTestPublisher::AutoTestPublisher()+0x294>
   12e24:      	ldr	x1, [sp, #512]
   12e28:      	mov	x0, x22
   12e2c:      	sub	x1, x1, x22
   12e30:      	bl	0x8720 <$x+0x580>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   12e34:      	ldp	x19, x20, [sp, #472]
   12e38:      	cmp	x19, x20
   12e3c:      	b.eq	0x12e6c <AutoTestPublisher::AutoTestPublisher()+0x2cc>
   12e40:      	mov	x1, x19
   12e44:      	ldr	x0, [x1], #16
   12e48:      	cmp	x0, x1
   12e4c:      	b.eq	0x1334c <AutoTestPublisher::AutoTestPublisher()+0x7ac>
   12e50:      	ldr	x1, [x19, #16]
   12e54:      	add	x19, x19, #32
   12e58:      	add	x1, x1, #1
   12e5c:      	bl	0x8720 <$x+0x580>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   12e60:      	cmp	x20, x19
   12e64:      	b.ne	0x12e40 <AutoTestPublisher::AutoTestPublisher()+0x2a0>
   12e68:      	ldr	x20, [sp, #472]
   12e6c:      	cbz	x20, 0x12e80 <AutoTestPublisher::AutoTestPublisher()+0x2e0>
   12e70:      	ldr	x1, [sp, #488]
   12e74:      	mov	x0, x20
   12e78:      	sub	x1, x1, x20
   12e7c:      	bl	0x8720 <$x+0x580>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   12e80:      	ldr	x0, [sp, #464]
   12e84:      	cbz	x0, 0x12e8c <AutoTestPublisher::AutoTestPublisher()+0x2ec>
   12e88:      	bl	0xd4b0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   12e8c:      	ldr	x0, [sp, #448]
   12e90:      	cbz	x0, 0x12e9c <AutoTestPublisher::AutoTestPublisher()+0x2fc>
   12e94:      	ldr	x1, [sp, #440]
   12e98:      	blr	x1
   12e9c:      	ldr	x0, [sp, #272]
   12ea0:      	cmp	x0, x24
   12ea4:      	b.eq	0x12eb4 <AutoTestPublisher::AutoTestPublisher()+0x314>
   12ea8:      	ldr	x1, [sp, #288]
   12eac:      	add	x1, x1, #1
   12eb0:      	bl	0x8720 <$x+0x580>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   12eb4:      	adrp	x0, 0x17000 <AutoTestPublisher::AutoTestPublisher()+0x328>
   12eb8:      	add	x0, x0, #2400    ; 0x17960 "flip_interval"
   12ebc:      	add	x20, sp, #256
   12ec0:      	adrp	x1, 0x2c000 <AutoTestPublisher::AutoTestPublisher()+0x388>
   12ec4:      	add	x1, x1, #3528    ; 0x2cdc8 .data.rel.ro
   12ec8:      	str	x1, [x21]
   12ecc:      	movi	v0.4s, #0
   12ed0:      	add	x19, x21, #1024
   12ed4:      	ldr	x1, [x0]
   12ed8:      	str	x1, [sp, #256]
   12edc:      	ldur	x5, [x0, #5]
   12ee0:      	strb	wzr, [sp, #269]
   12ee4:      	mov	x6, #13
   12ee8:      	stur	x5, [x20, #5]
   12eec:      	str	wzr, [x21, #896]
   12ef0:      	add	x22, sp, #328
   12ef4:      	add	x27, sp, #360
   12ef8:      	adrp	x28, 0x17000 <AutoTestPublisher::AutoTestPublisher()+0x36c>
   12efc:      	mov	x0, x25
   12f00:      	add	x3, x28, #1496    ; 0x175d8 .rodata
   12f04:      	mov	x4, #0
   12f08:      	mov	x2, #0
   12f0c:      	mov	x1, #0
   12f10:      	stur	q0, [x19, #-120]
   12f14:      	stur	q0, [x19, #-104]
   12f18:      	stur	q0, [x19, #-88]
   12f1c:      	stp	x20, x6, [sp, #240]
   12f20:      	stp	x24, xzr, [sp, #272]
   12f24:      	strb	wzr, [sp, #288]
   12f28:      	stp	x22, xzr, [sp, #312]
   12f2c:      	strb	wzr, [sp, #328]
   12f30:      	stp	x27, xzr, [sp, #344]
   12f34:      	strb	wzr, [sp, #360]
   12f38:      	strh	wzr, [sp, #376]
   12f3c:      	stp	q0, q0, [sp, #384]
   12f40:      	str	q0, [sp, #416]
   12f44:      	bl	0x89e0 <$x+0x840>    ; std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_replace(unsigned long, unsigned long, char const*, unsigned long)@GLIBCXX_3.4.21
   12f48:      	add	x3, x28, #1496    ; 0x175d8 .rodata
   12f4c:      	ldr	x2, [sp, #320]
   12f50:      	add	x0, sp, #312
   12f54:      	mov	x4, #0
   12f58:      	mov	x1, #0
   12f5c:      	strb	wzr, [sp, #304]
   12f60:      	bl	0x89e0 <$x+0x840>    ; std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_replace(unsigned long, unsigned long, char const*, unsigned long)@GLIBCXX_3.4.21
   12f64:      	ldr	x2, [sp, #352]
   12f68:      	add	x3, x28, #1496    ; 0x175d8 .rodata
   12f6c:      	add	x0, sp, #344
   12f70:      	mov	x4, #0
   12f74:      	mov	x1, #0
   12f78:      	bl	0x89e0 <$x+0x840>    ; std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_replace(unsigned long, unsigned long, char const*, unsigned long)@GLIBCXX_3.4.21
   12f7c:      	fmov	d0, #2.00000000
   12f80:      	mov	x0, x23
   12f84:      	bl	0x8460 <$x+0x2c0>    ; rclcpp::ParameterValue::ParameterValue(double)
   12f88:      	mov	x3, x25
   12f8c:      	mov	x2, x23
   12f90:      	add	x1, sp, #240
   12f94:      	mov	x0, x21
   12f98:      	mov	w4, #0
   12f9c:      	bl	0x89c0 <$x+0x820>    ; rclcpp::Node::declare_parameter(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::ParameterValue const&, rcl_interfaces::msg::Paramete
   12fa0:      	mov	x28, x0
   12fa4:      	ldrb	w0, [x0]
   12fa8:      	cmp	w0, #3
   12fac:      	b.ne	0x13518 <AutoTestPublisher::AutoTestPublisher()+0x978>
   12fb0:      	ldr	d8, [x28, #16]
   12fb4:      	mov	x0, x23
   12fb8:      	bl	0xbf00 <rcl_interfaces::msg::ParameterValue_<std::allocator<void> >::~ParameterValue_()>
   12fbc:      	adrp	x0, 0x18000 <AutoTestPublisher::AutoTestPublisher()+0x434>
   12fc0:      	ldr	d0, [x0, #3424]
   12fc4:      	ldr	x0, [sp, #408]
   12fc8:      	fcmpe	d8, d0
   12fcc:      	fcsel	d8, d8, d0, gt
   12fd0:      	cbz	x0, 0x12fe0 <AutoTestPublisher::AutoTestPublisher()+0x440>
   12fd4:      	ldr	x1, [sp, #424]
   12fd8:      	sub	x1, x1, x0
   12fdc:      	bl	0x8720 <$x+0x580>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   12fe0:      	ldr	x0, [sp, #384]
   12fe4:      	cbz	x0, 0x12ff4 <AutoTestPublisher::AutoTestPublisher()+0x454>
   12fe8:      	ldr	x1, [sp, #400]
   12fec:      	sub	x1, x1, x0
   12ff0:      	bl	0x8720 <$x+0x580>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   12ff4:      	ldr	x0, [sp, #344]
   12ff8:      	cmp	x0, x27
   12ffc:      	b.eq	0x1300c <AutoTestPublisher::AutoTestPublisher()+0x46c>
   13000:      	ldr	x1, [sp, #360]
   13004:      	add	x1, x1, #1
   13008:      	bl	0x8720 <$x+0x580>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   1300c:      	ldr	x0, [sp, #312]
   13010:      	cmp	x0, x22
   13014:      	b.eq	0x13024 <AutoTestPublisher::AutoTestPublisher()+0x484>
   13018:      	ldr	x1, [sp, #328]
   1301c:      	add	x1, x1, #1
   13020:      	bl	0x8720 <$x+0x580>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   13024:      	ldr	x0, [sp, #272]
   13028:      	cmp	x0, x24
   1302c:      	b.eq	0x1303c <AutoTestPublisher::AutoTestPublisher()+0x49c>
   13030:      	ldr	x1, [sp, #288]
   13034:      	add	x1, x1, #1
   13038:      	bl	0x8720 <$x+0x580>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   1303c:      	ldr	x0, [sp, #240]
   13040:      	cmp	x0, x20
   13044:      	b.eq	0x13054 <AutoTestPublisher::AutoTestPublisher()+0x4b4>
   13048:      	ldr	x1, [sp, #256]
   1304c:      	add	x1, x1, #1
   13050:      	bl	0x8720 <$x+0x580>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   13054:      	mov	x3, #25
   13058:      	mov	x1, x26
   1305c:      	mov	x0, x25
   13060:      	mov	x2, #0
   13064:      	str	x3, [sp, #144]
   13068:      	str	x24, [sp, #272]
   1306c:      	bl	0x8b40 <$x+0x9a0>    ; std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_create(unsigned long&, unsigned long)@GLIBCXX_3.4.21
   13070:      	adrp	x1, 0x17000 <AutoTestPublisher::AutoTestPublisher()+0x4e0>
   13074:      	add	x1, x1, #2416    ; 0x17970 "/tj/control/gripperValueL"
   13078:      	mov	x2, x0
   1307c:      	str	x2, [sp, #272]
   13080:      	ldr	x0, [sp, #144]
   13084:      	str	x0, [sp, #288]
   13088:      	ldr	q1, [x1]
   1308c:      	mov	x0, x26
   13090:      	ldur	q0, [x1, #9]
   13094:      	mov	x1, #10
   13098:      	str	q1, [x2]
   1309c:      	stur	q0, [x2, #9]
   130a0:      	ldr	x2, [sp, #144]
   130a4:      	str	x2, [sp, #280]
   130a8:      	ldr	x3, [sp, #272]
   130ac:      	strb	wzr, [x3, x2]
   130b0:      	bl	0x8af0 <$x+0x950>    ; rclcpp::QoS::QoS(unsigned long)
   130b4:      	mov	x5, #2
   130b8:      	str	x5, [sp, #432]
   130bc:      	add	x5, sp, #512
   130c0:      	add	x20, sp, #592
   130c4:      	movi	v0.4s, #0
   130c8:      	mov	x4, #1
   130cc:      	add	x8, sp, #48
   130d0:      	mov	x3, x23
   130d4:      	stp	xzr, xzr, [x5, #-72]
   130d8:      	mov	x2, x26
   130dc:      	mov	x1, x25
   130e0:      	stp	xzr, xzr, [sp, #456]
   130e4:      	mov	x0, x21
   130e8:      	stp	xzr, xzr, [x5, #-40]
   130ec:      	stp	xzr, xzr, [sp, #488]
   130f0:      	stp	xzr, xzr, [x5, #-8]
   130f4:      	str	xzr, [sp, #520]
   130f8:      	str	xzr, [sp, #528]
   130fc:      	str	x4, [sp, #536]
   13100:      	stp	q0, q0, [sp, #544]
   13104:      	str	x20, [sp, #576]
   13108:      	str	xzr, [sp, #584]
   1310c:      	strb	wzr, [sp, #592]
   13110:      	str	q0, [sp, #608]
   13114:      	str	xzr, [sp, #624]
   13118:      	stp	xzr, xzr, [x5, #120]
   1311c:      	str	xzr, [sp, #648]
   13120:      	str	xzr, [sp, #656]
   13124:      	stur	q0, [x5, #152]
   13128:      	stur	q0, [x5, #168]
   1312c:      	stur	q0, [x5, #184]
   13130:      	bl	0x128a0 <std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void> > > rclcpp::Node::create_publisher<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void>, rclcpp::Publisher<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void> > >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::QoS const&, rclcpp::PublisherOptionsWithAllocator<std::allocator<void> > const&)>
   13134:      	ldr	q0, [sp, #48]
   13138:      	stp	xzr, xzr, [sp, #48]
   1313c:      	ldr	x0, [x21, #912]
   13140:      	stur	q0, [x19, #-120]
   13144:      	cbz	x0, 0x13158 <AutoTestPublisher::AutoTestPublisher()+0x5b8>
   13148:      	bl	0xd4b0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   1314c:      	ldr	x0, [sp, #56]
   13150:      	cbz	x0, 0x13158 <AutoTestPublisher::AutoTestPublisher()+0x5b8>
   13154:      	bl	0xd4b0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   13158:      	mov	x0, x23
   1315c:      	bl	0xecc0 <rclcpp::PublisherOptionsWithAllocator<std::allocator<void> >::~PublisherOptionsWithAllocator()>
   13160:      	ldr	x0, [sp, #272]
   13164:      	cmp	x0, x24
   13168:      	b.eq	0x13178 <AutoTestPublisher::AutoTestPublisher()+0x5d8>
   1316c:      	ldr	x1, [sp, #288]
   13170:      	add	x1, x1, #1
   13174:      	bl	0x8720 <$x+0x580>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   13178:      	mov	x3, #25
   1317c:      	mov	x1, x26
   13180:      	mov	x0, x25
   13184:      	mov	x2, #0
   13188:      	str	x3, [sp, #144]
   1318c:      	str	x24, [sp, #272]
   13190:      	bl	0x8b40 <$x+0x9a0>    ; std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_create(unsigned long&, unsigned long)@GLIBCXX_3.4.21
   13194:      	adrp	x1, 0x17000 <AutoTestPublisher::AutoTestPublisher()+0x604>
   13198:      	add	x1, x1, #2448    ; 0x17990 "/tj/control/gripperValueR"
   1319c:      	mov	x2, x0
   131a0:      	str	x2, [sp, #272]
   131a4:      	ldr	x0, [sp, #144]
   131a8:      	str	x0, [sp, #288]
   131ac:      	ldr	q1, [x1]
   131b0:      	mov	x0, x26
   131b4:      	ldur	q0, [x1, #9]
   131b8:      	mov	x1, #10
   131bc:      	str	q1, [x2]
   131c0:      	stur	q0, [x2, #9]
   131c4:      	ldr	x2, [sp, #144]
   131c8:      	str	x2, [sp, #280]
   131cc:      	ldr	x3, [sp, #272]
   131d0:      	strb	wzr, [x3, x2]
   131d4:      	bl	0x8af0 <$x+0x950>    ; rclcpp::QoS::QoS(unsigned long)
   131d8:      	mov	x5, #2
   131dc:      	str	x5, [sp, #432]
   131e0:      	add	x5, sp, #512
   131e4:      	mov	x4, #1
   131e8:      	movi	v0.4s, #0
   131ec:      	mov	x1, x25
   131f0:      	add	x8, sp, #64
   131f4:      	mov	x3, x23
   131f8:      	stp	xzr, xzr, [x5, #-72]
   131fc:      	mov	x2, x26
   13200:      	mov	x0, x21
   13204:      	stp	xzr, xzr, [sp, #456]
   13208:      	stp	xzr, xzr, [x5, #-40]
   1320c:      	stp	xzr, xzr, [sp, #488]
   13210:      	stp	xzr, xzr, [x5, #-8]
   13214:      	str	xzr, [sp, #520]
   13218:      	str	xzr, [sp, #528]
   1321c:      	str	x4, [sp, #536]
   13220:      	stp	q0, q0, [sp, #544]
   13224:      	str	x20, [sp, #576]
   13228:      	str	xzr, [sp, #584]
   1322c:      	strb	wzr, [sp, #592]
   13230:      	str	q0, [sp, #608]
   13234:      	str	xzr, [sp, #624]
   13238:      	stp	xzr, xzr, [x5, #120]
   1323c:      	str	xzr, [sp, #648]
   13240:      	str	xzr, [sp, #656]
   13244:      	stur	q0, [x5, #152]
   13248:      	stur	q0, [x5, #168]
   1324c:      	stur	q0, [x5, #184]
   13250:      	bl	0x128a0 <std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void> > > rclcpp::Node::create_publisher<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void>, rclcpp::Publisher<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void> > >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::QoS const&, rclcpp::PublisherOptionsWithAllocator<std::allocator<void> > const&)>
   13254:      	ldr	q0, [sp, #64]
   13258:      	stp	xzr, xzr, [sp, #64]
   1325c:      	ldr	x0, [x21, #928]
   13260:      	stur	q0, [x19, #-104]
   13264:      	cbz	x0, 0x13278 <AutoTestPublisher::AutoTestPublisher()+0x6d8>
   13268:      	bl	0xd4b0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   1326c:      	ldr	x0, [sp, #72]
   13270:      	cbz	x0, 0x13278 <AutoTestPublisher::AutoTestPublisher()+0x6d8>
   13274:      	bl	0xd4b0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   13278:      	mov	x0, x23
   1327c:      	bl	0xecc0 <rclcpp::PublisherOptionsWithAllocator<std::allocator<void> >::~PublisherOptionsWithAllocator()>
   13280:      	ldr	x0, [sp, #272]
   13284:      	cmp	x0, x24
   13288:      	b.eq	0x13298 <AutoTestPublisher::AutoTestPublisher()+0x6f8>
   1328c:      	ldr	x1, [sp, #288]
   13290:      	add	x1, x1, #1
   13294:      	bl	0x8720 <$x+0x580>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   13298:      	mov	x0, #225833675390976
   1329c:      	mov	x2, x26
   132a0:      	movk	x0, #16845, lsl #48
   132a4:      	fmov	d0, x0
   132a8:      	ldr	x3, [x21, #24]
   132ac:      	fmul	d8, d8, d0
   132b0:      	ldr	x4, [x21, #72]
   132b4:      	add	x8, sp, #80
   132b8:      	mov	x1, x21
   132bc:      	stp	xzr, xzr, [sp, #144]
   132c0:      	fcvtzs	x0, d8
   132c4:      	bl	0x11660 <rclcpp::WallTimer<AutoTestPublisher::AutoTestPublisher()::'lambda'(), nullptr>::SharedPtr rclcpp::create_wall_timer<long, std::ratio<1l, 1000000000l>, AutoTestPublisher::AutoTestPublisher()::'lambda'()>(std::chrono::duration<long, std::ratio<1l, 1000000000l> >, AutoTestPublisher::AutoTestPublisher()::'lambda'(), std::shared_ptr<rclcpp::CallbackGroup>, rclcpp::node_interfaces::NodeBaseInterface*, rclcpp::node_interfaces::NodeTimersInterface*)>
   132c8:      	ldr	x0, [sp, #152]
   132cc:      	cbz	x0, 0x132d4 <AutoTestPublisher::AutoTestPublisher()+0x734>
   132d0:      	bl	0xd4b0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   132d4:      	ldr	q0, [sp, #80]
   132d8:      	stp	xzr, xzr, [sp, #80]
   132dc:      	ldr	x0, [x21, #944]
   132e0:      	stur	q0, [x19, #-88]
   132e4:      	cbz	x0, 0x132f8 <AutoTestPublisher::AutoTestPublisher()+0x758>
   132e8:      	bl	0xd4b0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   132ec:      	ldr	x0, [sp, #88]
   132f0:      	cbz	x0, 0x132f8 <AutoTestPublisher::AutoTestPublisher()+0x758>
   132f4:      	bl	0xd4b0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   132f8:      	adrp	x0, 0x2d000 <AutoTestPublisher::AutoTestPublisher()+0x7c0>
   132fc:      	ldr	x0, [x0, #3896]
   13300:      	ldr	x2, [sp, #1080]
   13304:      	ldr	x1, [x0]
   13308:      	subs	x2, x2, x1
   1330c:      	mov	x1, #0
   13310:      	b.ne	0x13374 <AutoTestPublisher::AutoTestPublisher()+0x7d4>
   13314:      	add	sp, sp, #1088
   13318:      	ldp	x19, x20, [sp, #16]
   1331c:      	ldp	x21, x22, [sp, #32]
   13320:      	ldp	x23, x24, [sp, #48]
   13324:      	ldp	x25, x26, [sp, #64]
   13328:      	ldp	x27, x28, [sp, #80]
   1332c:      	ldr	d8, [sp, #96]
   13330:      	ldp	x29, x30, [sp], #112
   13334:      	ret
   13338:      	add	x19, x19, #32
   1333c:      	cmp	x27, x19
   13340:      	b.ne	0x12d48 <AutoTestPublisher::AutoTestPublisher()+0x1a8>
   13344:      	ldr	x27, [x20, #200]
   13348:      	b	0x12d74 <AutoTestPublisher::AutoTestPublisher()+0x1d4>
   1334c:      	add	x19, x19, #32
   13350:      	cmp	x20, x19
   13354:      	b.ne	0x12e40 <AutoTestPublisher::AutoTestPublisher()+0x2a0>
   13358:      	ldr	x20, [sp, #472]
   1335c:      	b	0x12e6c <AutoTestPublisher::AutoTestPublisher()+0x2cc>
   13360:      	add	x20, x20, #224
   13364:      	cmp	x22, x20
   13368:      	b.ne	0x12d38 <AutoTestPublisher::AutoTestPublisher()+0x198>
   1336c:      	ldr	x22, [sp, #496]
   13370:      	b	0x12e20 <AutoTestPublisher::AutoTestPublisher()+0x280>
   13374:      	bl	0x8330 <$x+0x190>    ; __stack_chk_fail@GLIBC_2.17
   13378:      	ldr	x1, [sp, #152]
   1337c:      	mov	x19, x0
   13380:      	cbz	x1, 0x1338c <AutoTestPublisher::AutoTestPublisher()+0x7ec>
   13384:      	mov	x0, x1
   13388:      	bl	0xd4b0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   1338c:      	ldr	x0, [x21, #944]
   13390:      	cbz	x0, 0x13398 <AutoTestPublisher::AutoTestPublisher()+0x7f8>
   13394:      	bl	0xd4b0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   13398:      	ldr	x0, [x21, #928]
   1339c:      	cbz	x0, 0x133a4 <AutoTestPublisher::AutoTestPublisher()+0x804>
   133a0:      	bl	0xd4b0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   133a4:      	ldr	x0, [x21, #912]
   133a8:      	cbnz	x0, 0x133f0 <AutoTestPublisher::AutoTestPublisher()+0x850>
   133ac:      	mov	x0, x21
   133b0:      	bl	0x8280 <$x+0xe0>    ; rclcpp::Node::~Node()
   133b4:      	mov	x0, x19
   133b8:      	bl	0x8b10 <$x+0x970>    ; _Unwind_Resume@GCC_3.0
   133bc:      	mov	x19, x0
   133c0:      	mov	x0, x23
   133c4:      	bl	0xecc0 <rclcpp::PublisherOptionsWithAllocator<std::allocator<void> >::~PublisherOptionsWithAllocator()>
   133c8:      	ldr	x0, [sp, #272]
   133cc:      	cmp	x0, x24
   133d0:      	b.eq	0x1338c <AutoTestPublisher::AutoTestPublisher()+0x7ec>
   133d4:      	ldr	x1, [sp, #288]
   133d8:      	add	x1, x1, #1
   133dc:      	bl	0x8720 <$x+0x580>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   133e0:      	b	0x1338c <AutoTestPublisher::AutoTestPublisher()+0x7ec>
   133e4:      	mov	x19, x0
   133e8:      	b	0x133c8 <AutoTestPublisher::AutoTestPublisher()+0x828>
   133ec:      	b	0x133bc <AutoTestPublisher::AutoTestPublisher()+0x81c>
   133f0:      	bl	0xd4b0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   133f4:      	b	0x133ac <AutoTestPublisher::AutoTestPublisher()+0x80c>
   133f8:      	mov	x19, x0
   133fc:      	b	0x133c8 <AutoTestPublisher::AutoTestPublisher()+0x828>
   13400:      	mov	x22, x1
   13404:      	mov	x19, x0
   13408:      	cmp	x22, #1
   1340c:      	b.ne	0x135c0 <AutoTestPublisher::AutoTestPublisher()+0xa20>
   13410:      	bl	0x83d0 <$x+0x230>    ; __cxa_begin_catch@CXXABI_1.3
   13414:      	mov	x19, x0
   13418:      	mov	x0, #16
   1341c:      	bl	0x8470 <$x+0x2d0>    ; __cxa_allocate_exception@CXXABI_1.3
   13420:      	mov	x22, x0
   13424:      	mov	x0, x19
   13428:      	ldr	x1, [x19]
   1342c:      	ldr	x1, [x1, #16]
   13430:      	blr	x1
   13434:      	mov	x1, x0
   13438:      	mov	x0, x23
   1343c:      	bl	0x92c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   13440:      	mov	x2, x23
   13444:      	add	x1, sp, #240
   13448:      	mov	x0, x22
   1344c:      	bl	0xcdc0 <rclcpp::exceptions::InvalidParameterTypeException::InvalidParameterTypeException(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >)>
   13450:      	ldr	x0, [sp, #432]
   13454:      	add	x1, sp, #448
   13458:      	cmp	x0, x1
   1345c:      	b.eq	0x1346c <AutoTestPublisher::AutoTestPublisher()+0x8cc>
   13460:      	ldr	x1, [sp, #448]
   13464:      	add	x1, x1, #1
   13468:      	bl	0x8720 <$x+0x580>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   1346c:      	adrp	x2, 0xa000 <AutoTestPublisher::AutoTestPublisher()+0x8a8>
   13470:      	adrp	x1, 0x2d000 <AutoTestPublisher::AutoTestPublisher()+0x938>
   13474:      	mov	x0, x22
   13478:      	add	x2, x2, #688
   1347c:      	add	x1, x1, #360    ; 0x2d168 .data.rel.ro
   13480:      	bl	0x8ac0 <$x+0x920>    ; __cxa_throw@CXXABI_1.3
   13484:      	ldr	x2, [sp, #408]
   13488:      	mov	x19, x0
   1348c:      	ldr	x1, [sp, #424]
   13490:      	sub	x1, x1, x2
   13494:      	cbz	x2, 0x134a0 <AutoTestPublisher::AutoTestPublisher()+0x900>
   13498:      	mov	x0, x2
   1349c:      	bl	0x8720 <$x+0x580>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   134a0:      	ldr	x0, [sp, #384]
   134a4:      	ldr	x1, [sp, #400]
   134a8:      	sub	x1, x1, x0
   134ac:      	cbz	x0, 0x134b4 <AutoTestPublisher::AutoTestPublisher()+0x914>
   134b0:      	bl	0x8720 <$x+0x580>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   134b4:      	ldr	x0, [sp, #344]
   134b8:      	cmp	x0, x27
   134bc:      	b.eq	0x134cc <AutoTestPublisher::AutoTestPublisher()+0x92c>
   134c0:      	ldr	x1, [sp, #360]
   134c4:      	add	x1, x1, #1    ; 0x2d001 .data.rel.ro
   134c8:      	bl	0x8720 <$x+0x580>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   134cc:      	ldr	x0, [sp, #312]
   134d0:      	cmp	x0, x22
   134d4:      	b.eq	0x134e4 <AutoTestPublisher::AutoTestPublisher()+0x944>
   134d8:      	ldr	x1, [sp, #328]
   134dc:      	add	x1, x1, #1    ; 0x2d001 .data.rel.ro
   134e0:      	bl	0x8720 <$x+0x580>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   134e4:      	ldr	x0, [sp, #272]
   134e8:      	cmp	x0, x24
   134ec:      	b.eq	0x134fc <AutoTestPublisher::AutoTestPublisher()+0x95c>
   134f0:      	ldr	x1, [sp, #288]
   134f4:      	add	x1, x1, #1    ; 0x2d001 .data.rel.ro
   134f8:      	bl	0x8720 <$x+0x580>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   134fc:      	ldr	x0, [sp, #240]
   13500:      	cmp	x0, x20
   13504:      	b.eq	0x1338c <AutoTestPublisher::AutoTestPublisher()+0x7ec>
   13508:      	ldr	x1, [sp, #256]
   1350c:      	add	x1, x1, #1    ; 0x2d001 .data.rel.ro
   13510:      	bl	0x8720 <$x+0x580>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   13514:      	b	0x1338c <AutoTestPublisher::AutoTestPublisher()+0x7ec>
   13518:      	mov	x0, #16
   1351c:      	bl	0x8470 <$x+0x2d0>    ; __cxa_allocate_exception@CXXABI_1.3
   13520:      	mov	x24, x0
   13524:      	mov	x0, x28
   13528:      	bl	0x8aa0 <$x+0x900>    ; rclcpp::ParameterValue::get_type() const
   1352c:      	mov	w2, w0
   13530:      	mov	w1, #3
   13534:      	mov	x0, x24
   13538:      	bl	0xc010 <rclcpp::ParameterTypeException::ParameterTypeException(rclcpp::ParameterType, rclcpp::ParameterType)>
   1353c:      	adrp	x2, 0xa000 <AutoTestPublisher::AutoTestPublisher()+0x978>
   13540:      	adrp	x1, 0x2d000 <AutoTestPublisher::AutoTestPublisher()+0xa08>
   13544:      	mov	x0, x24
   13548:      	add	x2, x2, #768
   1354c:      	add	x1, x1, #488    ; 0x2d1e8 .data.rel.ro
   13550:      	bl	0x8ac0 <$x+0x920>    ; __cxa_throw@CXXABI_1.3
   13554:      	mov	x19, x0
   13558:      	mov	x22, x1
   1355c:      	b	0x13570 <AutoTestPublisher::AutoTestPublisher()+0x9d0>
   13560:      	mov	x19, x0
   13564:      	mov	x22, x1
   13568:      	mov	x0, x24
   1356c:      	bl	0x8550 <$x+0x3b0>    ; __cxa_free_exception@CXXABI_1.3
   13570:      	mov	x0, x23
   13574:      	bl	0xbf00 <rcl_interfaces::msg::ParameterValue_<std::allocator<void> >::~ParameterValue_()>
   13578:      	mov	x0, x19
   1357c:      	b	0x13404 <AutoTestPublisher::AutoTestPublisher()+0x864>
   13580:      	mov	x19, x0
   13584:      	b	0x1338c <AutoTestPublisher::AutoTestPublisher()+0x7ec>
   13588:      	mov	x19, x0
   1358c:      	mov	x0, x23
   13590:      	bl	0xe2c0 <rclcpp::NodeOptions::~NodeOptions()>
   13594:      	ldr	x0, [sp, #272]
   13598:      	cmp	x0, x24
   1359c:      	b.eq	0x133b4 <AutoTestPublisher::AutoTestPublisher()+0x814>
   135a0:      	ldr	x1, [sp, #288]
   135a4:      	add	x1, x1, #1    ; 0x2d001 .data.rel.ro
   135a8:      	bl	0x8720 <$x+0x580>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   135ac:      	b	0x133b4 <AutoTestPublisher::AutoTestPublisher()+0x814>
   135b0:      	mov	x19, x0
   135b4:      	b	0x13594 <AutoTestPublisher::AutoTestPublisher()+0x9f4>
   135b8:      	mov	x19, x0
   135bc:      	bl	0x8a60 <$x+0x8c0>    ; __cxa_end_catch@CXXABI_1.3
   135c0:      	mov	x0, x25
   135c4:      	bl	0xbe60 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   135c8:      	b	0x134fc <AutoTestPublisher::AutoTestPublisher()+0x95c>
   135cc:      	ldr	x2, [sp, #432]
   135d0:      	add	x1, sp, #448
   135d4:      	mov	x19, x0
   135d8:      	cmp	x2, x1
   135dc:      	b.eq	0x135f0 <AutoTestPublisher::AutoTestPublisher()+0xa50>
   135e0:      	ldr	x1, [sp, #448]
   135e4:      	mov	x0, x2
   135e8:      	add	x1, x1, #1    ; 0x2d001 .data.rel.ro
   135ec:      	bl	0x8720 <$x+0x580>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   135f0:      	mov	x0, x22
   135f4:      	bl	0x8550 <$x+0x3b0>    ; __cxa_free_exception@CXXABI_1.3
   135f8:      	bl	0x8a60 <$x+0x8c0>    ; __cxa_end_catch@CXXABI_1.3
   135fc:      	b	0x135c0 <AutoTestPublisher::AutoTestPublisher()+0xa20>
   13600:      	mov	x19, x0
   13604:      	b	0x135f0 <AutoTestPublisher::AutoTestPublisher()+0xa50>
