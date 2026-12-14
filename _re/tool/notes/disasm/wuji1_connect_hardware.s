   279a0:      	stp	x29, x30, [sp, #-96]!
   279a4:      	mov	x29, sp
   279a8:      	stp	x19, x20, [sp, #16]
   279ac:      	stp	x21, x22, [sp, #32]
   279b0:      	stp	x23, x24, [sp, #48]
   279b4:      	stp	x25, x26, [sp, #64]
   279b8:      	stp	x27, x28, [sp, #80]
   279bc:      	sub	sp, sp, #2560
   279c0:      	str	xzr, [sp, #1024]
   279c4:      	adrp	x1, 0xbe000 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x280>
   279c8:      	mov	x21, x0
   279cc:      	mov	x19, #0
   279d0:      	ldr	x1, [x1, #3856]
   279d4:      	ldr	x0, [x0, #1096]
   279d8:      	ldr	x2, [x1]
   279dc:      	str	x2, [sp, #2552]
   279e0:      	mov	x2, #0
   279e4:      	cbz	x0, 0x279ec <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x4c>
   279e8:      	ldr	x19, [x21, #1088]
   279ec:      	mov	x0, #16
   279f0:      	bl	0x1d500 <$x+0x920>    ; operator new(unsigned long)@GLIBCXX_3.4
   279f4:      	mov	x1, x19
   279f8:      	mov	w4, #0
   279fc:      	mov	x19, x0
   27a00:      	mov	w3, #1155
   27a04:      	mov	w2, #-1
   27a08:      	bl	0x69930 <wujihandcpp::device::Hand::Hand(char const*, int, unsigned short, unsigned int)>
   27a0c:      	ldr	x20, [x21, #896]
   27a10:      	str	x19, [x21, #896]
   27a14:      	cbz	x20, 0x27a30 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x90>
   27a18:      	mov	x0, x20
   27a1c:      	bl	0x1d3d0 <$x+0x7f0>    ; wujihandcpp::protocol::Handler::~Handler()
   27a20:      	mov	x0, x20
   27a24:      	mov	x1, #16
   27a28:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   27a2c:      	ldr	x19, [x21, #896]
   27a30:      	mov	x0, x19
   27a34:      	ldr	d0, [x21, #1256]
   27a38:      	add	x8, sp, #40
   27a3c:      	add	x1, sp, #80
   27a40:      	str	d0, [sp, #80]
   27a44:      	bl	0x5aa50 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)>
   27a48:      	ldr	x0, [x21, #904]
   27a4c:      	ldr	x1, [sp, #40]
   27a50:      	str	xzr, [sp, #40]
   27a54:      	str	x1, [x21, #904]
   27a58:      	cbz	x0, 0x27a7c <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xdc>
   27a5c:      	ldr	x1, [x0]
   27a60:      	ldr	x1, [x1, #8]
   27a64:      	blr	x1
   27a68:      	ldr	x0, [sp, #40]
   27a6c:      	cbz	x0, 0x27a7c <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xdc>
   27a70:      	ldr	x1, [x0]
   27a74:      	ldr	x1, [x1, #8]
   27a78:      	blr	x1
   27a7c:      	ldr	x0, [x21, #896]
   27a80:      	bl	0x1d080 <$x+0x4a0>    ; wujihandcpp::protocol::Handler::disable_thread_safe_check()
   27a84:      	add	x19, sp, #48
   27a88:      	str	xzr, [sp, #48]
   27a8c:      	ldr	x20, [x21, #896]
   27a90:      	mov	x0, x19
   27a94:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   27a98:      	mov	x2, #25856
   27a9c:      	adrp	x3, 0x30000 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x120>
   27aa0:      	mov	x4, x19
   27aa4:      	mov	x0, x20
   27aa8:      	add	x3, x3, #3024
   27aac:      	movk	x2, #7629, lsl #16
   27ab0:      	mov	w1, #0
   27ab4:      	bl	0x1d430 <$x+0x850>    ; wujihandcpp::protocol::Handler::read_async(int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Handler::Buffer8)
   27ab8:      	mov	x0, x19
   27abc:      	bl	0x5a880 <wujihandcpp::device::Latch::wait()>
   27ac0:      	mov	x0, x20
   27ac4:      	mov	w1, #0
   27ac8:      	bl	0x1db80 <$x+0xfa0>    ; wujihandcpp::protocol::Handler::get(int)
   27acc:      	and	w0, w0, #0xff
   27ad0:      	cmp	w0, #1
   27ad4:      	b.hi	0x284e8 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xb48>
   27ad8:      	cbz	w0, 0x281c0 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x820>
   27adc:      	adrp	x3, 0x83000 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x2ac>
   27ae0:      	add	x3, x3, #392    ; 0x83188 "left"
   27ae4:      	mov	x4, #4
   27ae8:      	ldr	x2, [x21, #2600]
   27aec:      	add	x20, x21, #2592    ; 0x84a20 "se.hpp"
   27af0:      	mov	x0, x20
   27af4:      	mov	x1, #0
   27af8:      	str	x20, [sp, #8]
   27afc:      	bl	0x58d40 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_replace(unsigned long, unsigned long, char const*, unsigned long)>
   27b00:      	add	x27, sp, #1528
   27b04:      	adrp	x0, 0x83000 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x2d4>
   27b08:      	mov	x8, x27
   27b0c:      	add	x0, x0, #2752    ; 0x83ac0 "/tmp/apex_wuji_"
   27b10:      	mov	x1, x20
   27b14:      	bl	0x58760 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(char const*, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   27b18:      	adrp	x1, 0x83000 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x2e8>
   27b1c:      	add	x8, sp, #120
   27b20:      	add	x1, x1, #2768    ; 0x83ad0 ".lock"
   27b24:      	mov	x0, x27
   27b28:      	bl	0x5a740 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >&&, char const*)>
   27b2c:      	ldr	x0, [sp, #1528]
   27b30:      	add	x22, sp, #1544
   27b34:      	cmp	x0, x22
   27b38:      	b.eq	0x27b48 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x1a8>
   27b3c:      	ldr	x1, [sp, #1544]
   27b40:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   27b44:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   27b48:      	ldr	x0, [sp, #120]
   27b4c:      	mov	w1, #32834
   27b50:      	movk	w1, #8, lsl #16
   27b54:      	mov	w2, #384
   27b58:      	bl	0x1cf40 <$x+0x360>    ; open@GLIBC_2.17
   27b5c:      	str	w0, [x21, #2672]
   27b60:      	tbnz	w0, #31, 0x28610 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xc70>
   27b64:      	mov	w1, #6
   27b68:      	bl	0x1d990 <$x+0xdb0>    ; flock@GLIBC_2.17
   27b6c:      	cbnz	w0, 0x28610 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xc70>
   27b70:      	add	x20, sp, #56
   27b74:      	str	xzr, [sp, #56]
   27b78:      	ldr	x22, [x21, #896]
   27b7c:      	mov	x0, x20
   27b80:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   27b84:      	mov	x2, #25856
   27b88:      	adrp	x3, 0x30000 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x20c>
   27b8c:      	mov	x4, x20
   27b90:      	mov	x0, x22
   27b94:      	add	x3, x3, #3008
   27b98:      	movk	x2, #7629, lsl #16
   27b9c:      	mov	w1, #3
   27ba0:      	bl	0x1d430 <$x+0x850>    ; wujihandcpp::protocol::Handler::read_async(int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Handler::Buffer8)
   27ba4:      	mov	x0, x20
   27ba8:      	bl	0x5a880 <wujihandcpp::device::Latch::wait()>
   27bac:      	mov	x0, x22
   27bb0:      	mov	w1, #3
   27bb4:      	bl	0x1db80 <$x+0xfa0>    ; wujihandcpp::protocol::Handler::get(int)
   27bb8:      	mov	x1, x0
   27bbc:      	add	x20, sp, #152
   27bc0:      	mov	x0, x19
   27bc4:      	mov	x8, x20
   27bc8:      	str	w1, [sp, #48]
   27bcc:      	bl	0x5a610 <wujihandcpp::data::FirmwareVersionData::to_string[abi:cxx11]() const>
   27bd0:      	add	x0, x21, #2624    ; 0x84a40 "et_on_ready_callback is not callable."
   27bd4:      	mov	x1, x20
   27bd8:      	str	x0, [sp, #16]
   27bdc:      	bl	0x212c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::operator=(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >&&) (.isra.0)>
   27be0:      	ldr	x0, [sp, #152]
   27be4:      	add	x1, sp, #168
   27be8:      	cmp	x0, x1
   27bec:      	b.eq	0x27bfc <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x25c>
   27bf0:      	ldr	x1, [sp, #168]
   27bf4:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   27bf8:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   27bfc:      	adrp	x0, 0x90000 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x400>
   27c00:      	add	x1, x21, #2048    ; 0x84800 "/opt/ros/humble/include/rclcpp/rclcpp/service.hpp"
   27c04:      	movi	v0.2d, #0000000000000000
   27c08:      	add	x28, x21, #2424    ; 0x84978 "callback"
   27c0c:      	ldr	q1, [x0, #1456]
   27c10:      	add	x0, x21, #2560    ; 0x84a00 "al/subscription_intra_process_base.hpp"
   27c14:      	ldr	x24, [x21, #896]
   27c18:      	sub	x3, x0, #168
   27c1c:      	stur	q1, [x1, #216]
   27c20:      	sub	x4, x0, #72
   27c24:      	fmov	d3, #0.50000000
   27c28:      	stur	q0, [x0, #-136]
   27c2c:      	fmov	d2, #-0.50000000
   27c30:      	adrp	x23, 0x30000 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x2b4>
   27c34:      	stur	q1, [x1, #232]
   27c38:      	mov	x25, #25856
   27c3c:      	add	x20, sp, #64
   27c40:      	stur	q0, [x0, #-120]
   27c44:      	add	x23, x23, #3040
   27c48:      	add	x2, x21, #2264    ; 0x848d8 "_process_manager.hpp"
   27c4c:      	stur	q1, [x1, #248]
   27c50:      	sub	x1, x0, #248
   27c54:      	mov	w22, #97
   27c58:      	movk	x25, #7629, lsl #16
   27c5c:      	str	x2, [sp]
   27c60:      	stp	q1, q1, [x1]
   27c64:      	stp	q1, q1, [x1, #32]
   27c68:      	stur	q1, [x0, #-184]
   27c6c:      	stp	q1, q1, [x3]
   27c70:      	stp	q0, q0, [x3, #64]
   27c74:      	stp	q0, q0, [x4]
   27c78:      	stp	q0, q0, [x4, #32]
   27c7c:      	stur	q0, [x0, #-8]
   27c80:      	stur	q0, [x0, #8]
   27c84:      	str	d3, [x21, #2264]
   27c88:      	str	d3, [x21, #2296]
   27c8c:      	str	d2, [x21, #2424]
   27c90:      	str	d2, [x28, #32]
   27c94:      	str	d3, [x21, #2328]
   27c98:      	str	d2, [x28, #64]
   27c9c:      	str	xzr, [sp, #64]
   27ca0:      	str	d3, [x21, #2360]
   27ca4:      	str	d2, [x28, #96]
   27ca8:      	str	d3, [x21, #2392]
   27cac:      	str	d2, [x28, #128]
   27cb0:      	sub	w19, w22, #64
   27cb4:      	mov	x0, x20
   27cb8:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   27cbc:      	mov	x4, x20
   27cc0:      	mov	x3, x23
   27cc4:      	mov	x2, x25
   27cc8:      	mov	w1, w19
   27ccc:      	mov	x0, x24
   27cd0:      	bl	0x1d430 <$x+0x850>    ; wujihandcpp::protocol::Handler::read_async(int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Handler::Buffer8)
   27cd4:      	add	w19, w19, #16
   27cd8:      	cmp	w19, w22
   27cdc:      	b.ne	0x27cb4 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x314>
   27ce0:      	add	w22, w19, #64
   27ce4:      	cmp	w19, #353
   27ce8:      	b.ne	0x27cb0 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x310>
   27cec:      	mov	x0, x20
   27cf0:      	bl	0x5a880 <wujihandcpp::device::Latch::wait()>
   27cf4:      	add	x0, sp, #344
   27cf8:      	add	x23, x21, #1600    ; 0x84640 "[rcutils|/src/Apex_Tools/native_ws/src/wujihand_driver/src/wujihand_driver_node.cpp:355] error initializing logging: "
   27cfc:      	mov	x22, x0
   27d00:      	add	x24, x21, #1784    ; 0x846f8 .rodata
   27d04:      	mov	w25, #33
   27d08:      	mov	x26, #0
   27d0c:      	str	x0, [sp, #24]
   27d10:      	mov	w20, w25
   27d14:      	mov	x19, #0
   27d18:      	ldr	x0, [x21, #896]
   27d1c:      	mov	w1, w20
   27d20:      	bl	0x1db80 <$x+0xfa0>    ; wujihandcpp::protocol::Handler::get(int)
   27d24:      	str	x0, [x23, x19, lsl #3]
   27d28:      	add	w20, w20, #16
   27d2c:      	str	x0, [x22, x19, lsl #3]
   27d30:      	str	x0, [x24, x19, lsl #3]
   27d34:      	add	x19, x19, #1    ; 0x84001 "Hand hardware"
   27d38:      	cmp	x19, #4
   27d3c:      	b.ne	0x27d18 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x378>
   27d40:      	add	x26, x26, #4    ; 0xbe004 .data.rel.ro
   27d44:      	add	x22, x22, #32    ; 0xbe020 .data.rel.ro
   27d48:      	add	x23, x23, #32
   27d4c:      	add	x24, x24, #32    ; 0x84020 "ion failed"
   27d50:      	add	w25, w25, #64
   27d54:      	cmp	x26, #20
   27d58:      	b.ne	0x27d10 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x370>
   27d5c:      	ldr	x0, [x21, #904]
   27d60:      	ldr	x1, [sp, #24]
   27d64:      	ldr	x2, [x0]
   27d68:      	ldr	x2, [x2, #32]
   27d6c:      	blr	x2
   27d70:      	ldr	x24, [x21, #896]
   27d74:      	adrp	x23, 0x30000 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x3f8>
   27d78:      	mov	x25, #25856
   27d7c:      	add	x20, sp, #72
   27d80:      	add	x23, x23, #2992
   27d84:      	mov	w22, #96
   27d88:      	movk	x25, #7629, lsl #16
   27d8c:      	str	xzr, [sp, #72]
   27d90:      	sub	w19, w22, #64
   27d94:      	mov	x0, x20
   27d98:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   27d9c:      	mov	x5, x20
   27da0:      	mov	x4, x23
   27da4:      	mov	x3, x25
   27da8:      	mov	w2, w19
   27dac:      	mov	x0, x24
   27db0:      	mov	x1, #1
   27db4:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   27db8:      	add	w19, w19, #16
   27dbc:      	cmp	w19, w22
   27dc0:      	b.ne	0x27d94 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x3f4>
   27dc4:      	add	w22, w19, #64
   27dc8:      	cmp	w19, #352
   27dcc:      	b.ne	0x27d90 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x3f0>
   27dd0:      	mov	x0, x20
   27dd4:      	bl	0x5a880 <wujihandcpp::device::Latch::wait()>
   27dd8:      	movi	v0.16b, #1
   27ddc:      	add	x23, sp, #264
   27de0:      	adrp	x1, 0x83000 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x5b0>
   27de4:      	mov	x0, x23
   27de8:      	add	x1, x1, #2816    ; 0x83b00 "handedness"
   27dec:      	str	s0, [x21, #1776]
   27df0:      	str	q0, [x21, #1760]
   27df4:      	bl	0x215c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   27df8:      	ldr	x0, [sp, #8]
   27dfc:      	add	x22, sp, #304
   27e00:      	ldr	x1, [x21, #2592]
   27e04:      	add	x20, sp, #320
   27e08:      	ldr	x2, [x0, #8]
   27e0c:      	mov	x0, x22
   27e10:      	str	x20, [sp, #304]
   27e14:      	add	x2, x1, x2
   27e18:      	bl	0x214e0 <void std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_construct<char*>(char*, char*, std::forward_iterator_tag) (.constprop.0)>
   27e1c:      	add	x19, sp, #504
   27e20:      	mov	x1, x22
   27e24:      	mov	x0, x19
   27e28:      	bl	0x1d000 <$x+0x420>    ; rclcpp::ParameterValue::ParameterValue(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)
   27e2c:      	mov	x2, x19
   27e30:      	mov	x1, x23
   27e34:      	mov	x0, x27
   27e38:      	bl	0x1cdd0 <$x+0x1f0>    ; rclcpp::Parameter::Parameter(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::ParameterValue const&)
   27e3c:      	mov	x0, x19
   27e40:      	bl	0x45a80 <rcl_interfaces::msg::ParameterValue_<std::allocator<void> >::~ParameterValue_()>
   27e44:      	add	x8, sp, #184
   27e48:      	mov	x1, x27
   27e4c:      	mov	x0, x21
   27e50:      	bl	0x1d1a0 <$x+0x5c0>    ; rclcpp::Node::set_parameter(rclcpp::Parameter const&)
   27e54:      	ldr	x0, [sp, #192]
   27e58:      	add	x1, sp, #208
   27e5c:      	cmp	x0, x1
   27e60:      	b.eq	0x27e70 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x4d0>
   27e64:      	ldr	x1, [sp, #208]
   27e68:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   27e6c:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   27e70:      	mov	x0, x27
   27e74:      	bl	0x45b90 <rclcpp::Parameter::~Parameter()>
   27e78:      	ldr	x0, [sp, #304]
   27e7c:      	cmp	x0, x20
   27e80:      	b.eq	0x27e90 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x4f0>
   27e84:      	ldr	x1, [sp, #320]
   27e88:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   27e8c:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   27e90:      	ldr	x0, [sp, #264]
   27e94:      	add	x24, sp, #280
   27e98:      	cmp	x0, x24
   27e9c:      	b.eq	0x27eac <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x50c>
   27ea0:      	ldr	x1, [sp, #280]
   27ea4:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   27ea8:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   27eac:      	adrp	x1, 0x83000 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x67c>
   27eb0:      	mov	x0, x23
   27eb4:      	add	x1, x1, #2832    ; 0x83b10 "firmware_version"
   27eb8:      	bl	0x215c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   27ebc:      	ldr	x0, [sp, #16]
   27ec0:      	str	x20, [sp, #304]
   27ec4:      	ldr	x1, [x21, #2624]
   27ec8:      	ldr	x2, [x0, #8]
   27ecc:      	mov	x0, x22
   27ed0:      	add	x2, x1, x2
   27ed4:      	bl	0x214e0 <void std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_construct<char*>(char*, char*, std::forward_iterator_tag) (.constprop.0)>
   27ed8:      	mov	x1, x22
   27edc:      	mov	x0, x19
   27ee0:      	bl	0x1d000 <$x+0x420>    ; rclcpp::ParameterValue::ParameterValue(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)
   27ee4:      	mov	x2, x19
   27ee8:      	mov	x1, x23
   27eec:      	mov	x0, x27
   27ef0:      	bl	0x1cdd0 <$x+0x1f0>    ; rclcpp::Parameter::Parameter(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::ParameterValue const&)
   27ef4:      	mov	x0, x19
   27ef8:      	bl	0x45a80 <rcl_interfaces::msg::ParameterValue_<std::allocator<void> >::~ParameterValue_()>
   27efc:      	add	x8, sp, #224
   27f00:      	mov	x1, x27
   27f04:      	mov	x0, x21
   27f08:      	bl	0x1d1a0 <$x+0x5c0>    ; rclcpp::Node::set_parameter(rclcpp::Parameter const&)
   27f0c:      	ldr	x0, [sp, #232]
   27f10:      	add	x1, sp, #248
   27f14:      	cmp	x0, x1
   27f18:      	b.eq	0x27f28 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x588>
   27f1c:      	ldr	x1, [sp, #248]
   27f20:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   27f24:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   27f28:      	mov	x0, x27
   27f2c:      	bl	0x45b90 <rclcpp::Parameter::~Parameter()>
   27f30:      	ldr	x0, [sp, #304]
   27f34:      	cmp	x0, x20
   27f38:      	b.eq	0x27f48 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x5a8>
   27f3c:      	ldr	x1, [sp, #320]
   27f40:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   27f44:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   27f48:      	ldr	x0, [sp, #264]
   27f4c:      	cmp	x0, x24
   27f50:      	b.eq	0x27f60 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x5c0>
   27f54:      	ldr	x1, [sp, #280]
   27f58:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   27f5c:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   27f60:      	adrp	x1, 0x83000 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x730>
   27f64:      	mov	x0, x22
   27f68:      	add	x1, x1, #2856    ; 0x83b28 "joint_upper_limits"
   27f6c:      	bl	0x215c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   27f70:      	ldr	x0, [sp]
   27f74:      	stp	xzr, xzr, [sp, #96]
   27f78:      	sub	x26, x28, x0
   27f7c:      	str	xzr, [sp, #112]
   27f80:      	mov	x0, #9223372036854775800
   27f84:      	cmp	x26, x0
   27f88:      	b.hi	0x282a4 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x904>
   27f8c:      	cbz	x26, 0x281d0 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x830>
   27f90:      	mov	x0, x26
   27f94:      	bl	0x1d500 <$x+0x920>    ; operator new(unsigned long)@GLIBCXX_3.4
   27f98:      	ldr	x1, [sp]
   27f9c:      	mov	x2, x26
   27fa0:      	add	x25, sp, #96
   27fa4:      	add	x26, x0, x26
   27fa8:      	str	x0, [sp, #96]
   27fac:      	str	x26, [sp, #112]
   27fb0:      	bl	0x1cc40 <$x+0x60>    ; memcpy@GLIBC_2.17
   27fb4:      	mov	x1, x25
   27fb8:      	mov	x0, x19
   27fbc:      	str	x26, [sp, #104]
   27fc0:      	bl	0x1da00 <$x+0xe20>    ; rclcpp::ParameterValue::ParameterValue(std::vector<double, std::allocator<double> > const&)
   27fc4:      	mov	x2, x19
   27fc8:      	mov	x1, x22
   27fcc:      	mov	x0, x27
   27fd0:      	bl	0x1cdd0 <$x+0x1f0>    ; rclcpp::Parameter::Parameter(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::ParameterValue const&)
   27fd4:      	mov	x0, x19
   27fd8:      	bl	0x45a80 <rcl_interfaces::msg::ParameterValue_<std::allocator<void> >::~ParameterValue_()>
   27fdc:      	mov	x8, x23
   27fe0:      	mov	x1, x27
   27fe4:      	mov	x0, x21
   27fe8:      	bl	0x1d1a0 <$x+0x5c0>    ; rclcpp::Node::set_parameter(rclcpp::Parameter const&)
   27fec:      	ldr	x0, [sp, #272]
   27ff0:      	add	x1, sp, #288
   27ff4:      	cmp	x0, x1
   27ff8:      	b.eq	0x28008 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x668>
   27ffc:      	ldr	x1, [sp, #288]
   28000:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   28004:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   28008:      	mov	x0, x27
   2800c:      	bl	0x45b90 <rclcpp::Parameter::~Parameter()>
   28010:      	ldr	x0, [sp, #96]
   28014:      	cbz	x0, 0x28024 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x684>
   28018:      	ldr	x1, [sp, #112]
   2801c:      	sub	x1, x1, x0
   28020:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   28024:      	ldr	x0, [sp, #304]
   28028:      	cmp	x0, x20
   2802c:      	b.eq	0x2803c <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x69c>
   28030:      	ldr	x1, [sp, #320]
   28034:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   28038:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2803c:      	adrp	x1, 0x83000 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x808>
   28040:      	mov	x0, x23
   28044:      	add	x1, x1, #2936    ; 0x83b78 "joint_lower_limits"
   28048:      	bl	0x215c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   2804c:      	add	x20, x21, #2584    ; 0x84a18 "ocess_base.hpp"
   28050:      	stp	xzr, xzr, [sp, #96]
   28054:      	sub	x20, x20, x28
   28058:      	str	xzr, [sp, #112]
   2805c:      	mov	x0, #9223372036854775800
   28060:      	cmp	x20, x0
   28064:      	b.hi	0x282b4 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x914>
   28068:      	cbz	x20, 0x281d8 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x838>
   2806c:      	mov	x0, x20
   28070:      	bl	0x1d500 <$x+0x920>    ; operator new(unsigned long)@GLIBCXX_3.4
   28074:      	mov	x2, x20
   28078:      	mov	x1, x28
   2807c:      	add	x20, x0, x20
   28080:      	str	x0, [sp, #96]
   28084:      	str	x20, [sp, #112]
   28088:      	bl	0x1cc40 <$x+0x60>    ; memcpy@GLIBC_2.17
   2808c:      	mov	x1, x25
   28090:      	mov	x0, x19
   28094:      	str	x20, [sp, #104]
   28098:      	bl	0x1da00 <$x+0xe20>    ; rclcpp::ParameterValue::ParameterValue(std::vector<double, std::allocator<double> > const&)
   2809c:      	mov	x1, x23
   280a0:      	mov	x2, x19
   280a4:      	mov	x0, x27
   280a8:      	bl	0x1cdd0 <$x+0x1f0>    ; rclcpp::Parameter::Parameter(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::ParameterValue const&)
   280ac:      	mov	x0, x19
   280b0:      	bl	0x45a80 <rcl_interfaces::msg::ParameterValue_<std::allocator<void> >::~ParameterValue_()>
   280b4:      	mov	x8, x22
   280b8:      	mov	x1, x27
   280bc:      	mov	x0, x21
   280c0:      	bl	0x1d1a0 <$x+0x5c0>    ; rclcpp::Node::set_parameter(rclcpp::Parameter const&)
   280c4:      	ldr	x0, [sp, #312]
   280c8:      	add	x1, sp, #328
   280cc:      	cmp	x0, x1
   280d0:      	b.eq	0x280e0 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x740>
   280d4:      	ldr	x1, [sp, #328]
   280d8:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   280dc:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   280e0:      	mov	x0, x27
   280e4:      	bl	0x45b90 <rclcpp::Parameter::~Parameter()>
   280e8:      	ldr	x0, [sp, #96]
   280ec:      	cbz	x0, 0x280fc <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x75c>
   280f0:      	ldr	x1, [sp, #112]
   280f4:      	sub	x1, x1, x0
   280f8:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   280fc:      	ldr	x0, [sp, #264]
   28100:      	cmp	x0, x24
   28104:      	b.eq	0x28114 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x774>
   28108:      	ldr	x1, [sp, #280]
   2810c:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   28110:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   28114:      	adrp	x0, 0xbe000 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x9cc>
   28118:      	mov	w1, #1
   2811c:      	strb	w1, [x21, #2584]
   28120:      	ldr	x0, [x0, #3840]
   28124:      	ldrb	w0, [x0]
   28128:      	cbz	w0, 0x28228 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x888>
   2812c:      	mov	x8, x25
   28130:      	mov	x0, x21
   28134:      	bl	0x1dbc0 <$x+0xfe0>    ; rclcpp::Node::get_logger() const
   28138:      	ldr	x0, [sp, #96]
   2813c:      	cbz	x0, 0x28144 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x7a4>
   28140:      	ldr	x0, [x0]
   28144:      	mov	w1, #20
   28148:      	bl	0x1d3c0 <$x+0x7e0>    ; rcutils_logging_logger_is_enabled_for
   2814c:      	ldr	x1, [sp, #104]
   28150:      	and	w19, w0, #0xff
   28154:      	cbz	x1, 0x28160 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x7c0>
   28158:      	mov	x0, x1
   2815c:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   28160:      	cbnz	w19, 0x281e0 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x840>
   28164:      	ldr	x0, [sp, #120]
   28168:      	add	x1, sp, #136
   2816c:      	cmp	x0, x1
   28170:      	b.eq	0x28180 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x7e0>
   28174:      	ldr	x1, [sp, #136]
   28178:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   2817c:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   28180:      	mov	w0, #1
   28184:      	adrp	x1, 0xbe000 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xa3c>
   28188:      	ldr	x1, [x1, #3856]
   2818c:      	ldr	x3, [sp, #2552]
   28190:      	ldr	x2, [x1]
   28194:      	subs	x3, x3, x2
   28198:      	mov	x2, #0
   2819c:      	b.ne	0x282b0 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x910>
   281a0:      	add	sp, sp, #2560
   281a4:      	ldp	x19, x20, [sp, #16]
   281a8:      	ldp	x21, x22, [sp, #32]
   281ac:      	ldp	x23, x24, [sp, #48]
   281b0:      	ldp	x25, x26, [sp, #64]
   281b4:      	ldp	x27, x28, [sp, #80]
   281b8:      	ldp	x29, x30, [sp], #96
   281bc:      	ret
   281c0:      	adrp	x3, 0x83000 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x98c>
   281c4:      	mov	x4, #5
   281c8:      	add	x3, x3, #2712    ; 0x83a98 "right"
   281cc:      	b	0x27ae8 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x148>
   281d0:      	mov	x0, #0
   281d4:      	b	0x27f98 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x5f8>
   281d8:      	mov	x0, #0
   281dc:      	b	0x28074 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x6d4>
   281e0:      	mov	x8, x25
   281e4:      	mov	x0, x21
   281e8:      	bl	0x1dbc0 <$x+0xfe0>    ; rclcpp::Node::get_logger() const
   281ec:      	ldr	x2, [sp, #96]
   281f0:      	cbz	x2, 0x281f8 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x858>
   281f4:      	ldr	x2, [x2]
   281f8:      	adrp	x0, 0xbf000 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xab4>
   281fc:      	ldr	x4, [x21, #2592]
   28200:      	add	x0, x0, #664    ; 0xbf298 .data
   28204:      	adrp	x3, 0x83000 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x9d0>
   28208:      	add	x0, x0, #240    ; 0xbf0f0 .data
   2820c:      	add	x3, x3, #3080    ; 0x83c08 "Connected to WujiHand (%s)"
   28210:      	mov	w1, #20
   28214:      	bl	0x1d550 <$x+0x970>    ; rcutils_log
   28218:      	ldr	x0, [sp, #104]
   2821c:      	cbz	x0, 0x28164 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x7c4>
   28220:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   28224:      	b	0x28164 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x7c4>
   28228:      	bl	0x1cdc0 <$x+0x1e0>    ; rcutils_logging_initialize
   2822c:      	cbz	w0, 0x2812c <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x78c>
   28230:      	adrp	x22, 0xbe000 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xae8>
   28234:      	adrp	x0, 0x83000 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xa00>
   28238:      	mov	x2, #117
   2823c:      	add	x0, x0, #2960    ; 0x83b90 "[rcutils|/src/Apex_Tools/native_ws/src/wujihand_driver/src/wujihand_driver_node.cpp:219] error initializing logging: "
   28240:      	ldr	x3, [x22, #4048]
   28244:      	mov	x1, #1
   28248:      	ldr	x3, [x3]
   2824c:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   28250:      	mov	x8, x19
   28254:      	bl	0x1d1b0 <$x+0x5d0>    ; rcutils_get_error_string
   28258:      	mov	x8, x27
   2825c:      	bl	0x1d1b0 <$x+0x5d0>    ; rcutils_get_error_string
   28260:      	mov	x0, x27
   28264:      	bl	0x1cda0 <$x+0x1c0>    ; strlen@GLIBC_2.17
   28268:      	ldr	x3, [x22, #4048]
   2826c:      	mov	x2, x0
   28270:      	mov	x1, #1
   28274:      	mov	x0, x19
   28278:      	ldr	x3, [x3]
   2827c:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   28280:      	ldr	x3, [x22, #4048]
   28284:      	adrp	x0, 0x84000 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xa54>
   28288:      	mov	x2, #1
   2828c:      	add	x0, x0, #992    ; 0x843e0 .rodata
   28290:      	mov	x1, x2
   28294:      	ldr	x3, [x3]
   28298:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   2829c:      	bl	0x1d530 <$x+0x950>    ; rcutils_reset_error
   282a0:      	b	0x2812c <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x78c>
   282a4:      	adrp	x0, 0x83000 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xa70>
   282a8:      	add	x0, x0, #2880    ; 0x83b40 "cannot create std::vector larger than max_size()"
   282ac:      	bl	0x1d0b0 <$x+0x4d0>    ; std::__throw_length_error(char const*)@GLIBCXX_3.4
   282b0:      	bl	0x1ce20 <$x+0x240>    ; __stack_chk_fail@GLIBC_2.17
   282b4:      	adrp	x0, 0x83000 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xa80>
   282b8:      	add	x0, x0, #2880    ; 0x83b40 "cannot create std::vector larger than max_size()"
   282bc:      	bl	0x1d0b0 <$x+0x4d0>    ; std::__throw_length_error(char const*)@GLIBCXX_3.4
   282c0:      	mov	x22, x0
   282c4:      	mov	x20, x1
   282c8:      	mov	x0, x19
   282cc:      	bl	0x45a80 <rcl_interfaces::msg::ParameterValue_<std::allocator<void> >::~ParameterValue_()>
   282d0:      	ldr	x0, [sp, #96]
   282d4:      	ldr	x1, [sp, #112]
   282d8:      	sub	x1, x1, x0
   282dc:      	cbz	x0, 0x282e4 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x944>
   282e0:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   282e4:      	mov	x19, x20
   282e8:      	ldr	x0, [sp, #264]
   282ec:      	cmp	x0, x24
   282f0:      	b.eq	0x28300 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x960>
   282f4:      	ldr	x1, [sp, #280]
   282f8:      	add	x1, x1, #1    ; 0xbe001 .data.rel.ro
   282fc:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   28300:      	mov	x20, x22
   28304:      	ldr	x0, [sp, #120]
   28308:      	add	x1, sp, #136
   2830c:      	cmp	x0, x1
   28310:      	b.eq	0x28320 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x980>
   28314:      	ldr	x1, [sp, #136]
   28318:      	add	x1, x1, #1    ; 0xbe001 .data.rel.ro
   2831c:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   28320:      	mov	x0, x20
   28324:      	cmp	x19, #1
   28328:      	b.ne	0x2855c <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xbbc>
   2832c:      	bl	0x1cf10 <$x+0x330>    ; __cxa_begin_catch@CXXABI_1.3
   28330:      	mov	x20, x0
   28334:      	adrp	x1, 0xbe000 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xbec>
   28338:      	ldr	x1, [x1, #3840]
   2833c:      	ldrb	w0, [x1]
   28340:      	cbnz	w0, 0x283c4 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xa24>
   28344:      	bl	0x1cdc0 <$x+0x1e0>    ; rcutils_logging_initialize
   28348:      	cbz	w0, 0x283c4 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xa24>
   2834c:      	adrp	x22, 0xbe000 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xc04>
   28350:      	adrp	x0, 0x83000 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xb1c>
   28354:      	mov	x2, #117
   28358:      	add	x0, x0, #3112    ; 0x83c28 "[rcutils|/src/Apex_Tools/native_ws/src/wujihand_driver/src/wujihand_driver_node.cpp:222] error initializing logging: "
   2835c:      	ldr	x3, [x22, #4048]
   28360:      	mov	x1, #1
   28364:      	ldr	x3, [x3]
   28368:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   2836c:      	add	x19, sp, #504
   28370:      	mov	x8, x19
   28374:      	bl	0x1d1b0 <$x+0x5d0>    ; rcutils_get_error_string
   28378:      	add	x27, sp, #1528
   2837c:      	mov	x8, x27
   28380:      	bl	0x1d1b0 <$x+0x5d0>    ; rcutils_get_error_string
   28384:      	mov	x0, x27
   28388:      	bl	0x1cda0 <$x+0x1c0>    ; strlen@GLIBC_2.17
   2838c:      	ldr	x3, [x22, #4048]
   28390:      	mov	x2, x0
   28394:      	mov	x1, #1
   28398:      	mov	x0, x19
   2839c:      	ldr	x3, [x3]
   283a0:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   283a4:      	ldr	x3, [x22, #4048]
   283a8:      	adrp	x0, 0x84000 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xb78>
   283ac:      	mov	x2, #1
   283b0:      	add	x0, x0, #992    ; 0x843e0 .rodata
   283b4:      	mov	x1, x2
   283b8:      	ldr	x3, [x3]
   283bc:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   283c0:      	bl	0x1d530 <$x+0x950>    ; rcutils_reset_error
   283c4:      	add	x25, sp, #96
   283c8:      	mov	x0, x21
   283cc:      	mov	x8, x25
   283d0:      	bl	0x1dbc0 <$x+0xfe0>    ; rclcpp::Node::get_logger() const
   283d4:      	ldr	x0, [sp, #96]
   283d8:      	cbnz	x0, 0x28720 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xd80>
   283dc:      	mov	w1, #40
   283e0:      	bl	0x1d3c0 <$x+0x7e0>    ; rcutils_logging_logger_is_enabled_for
   283e4:      	and	w19, w0, #0xff
   283e8:      	ldr	x0, [sp, #104]
   283ec:      	cbz	x0, 0x283f4 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xa54>
   283f0:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   283f4:      	cbz	w19, 0x28448 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xaa8>
   283f8:      	mov	x8, x25
   283fc:      	mov	x0, x21
   28400:      	bl	0x1dbc0 <$x+0xfe0>    ; rclcpp::Node::get_logger() const
   28404:      	ldr	x19, [sp, #96]
   28408:      	cbnz	x19, 0x2874c <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xdac>
   2840c:      	ldr	x1, [x20]
   28410:      	mov	x0, x20
   28414:      	ldr	x1, [x1, #16]
   28418:      	blr	x1
   2841c:      	mov	x4, x0
   28420:      	adrp	x1, 0xbf000 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xcdc>
   28424:      	add	x1, x1, #664    ; 0xbf298 .data
   28428:      	add	x0, x1, #264    ; 0xbf108 .data
   2842c:      	adrp	x3, 0x83000 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xbf8>
   28430:      	mov	x2, x19
   28434:      	add	x3, x3, #3232    ; 0x83ca0 "Failed to connect: %s"
   28438:      	mov	w1, #40
   2843c:      	bl	0x1d550 <$x+0x970>    ; rcutils_log
   28440:      	ldr	x0, [sp, #104]
   28444:      	cbnz	x0, 0x28754 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xdb4>
   28448:      	mov	x0, x21
   2844c:      	bl	0x22cb4 <wujihand_driver::WujiHandDriverNode::disconnect_hardware()>
   28450:      	bl	0x1da80 <$x+0xea0>    ; __cxa_end_catch@CXXABI_1.3
   28454:      	mov	w0, #0
   28458:      	b	0x28184 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x7e4>
   2845c:      	mov	x22, x0
   28460:      	mov	x20, x1
   28464:      	b	0x282d0 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x930>
   28468:      	ldr	x2, [sp, #96]
   2846c:      	mov	x19, x1
   28470:      	ldr	x3, [sp, #112]
   28474:      	mov	x23, x0
   28478:      	sub	x1, x3, x2
   2847c:      	cbz	x2, 0x28488 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xae8>
   28480:      	mov	x0, x2
   28484:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   28488:      	ldr	x0, [sp, #304]
   2848c:      	cmp	x0, x20
   28490:      	b.eq	0x284a0 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xb00>
   28494:      	ldr	x1, [sp, #320]
   28498:      	add	x1, x1, #1    ; 0xbf001 .data
   2849c:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   284a0:      	mov	x20, x23
   284a4:      	b	0x28304 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x964>
   284a8:      	ldr	x2, [sp, #96]
   284ac:      	mov	x19, x1
   284b0:      	ldr	x3, [sp, #112]
   284b4:      	mov	x22, x0
   284b8:      	sub	x1, x3, x2
   284bc:      	cbz	x2, 0x282e8 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x948>
   284c0:      	mov	x0, x2
   284c4:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   284c8:      	b	0x282e8 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x948>
   284cc:      	mov	x22, x0
   284d0:      	mov	x20, x1
   284d4:      	mov	x0, x27
   284d8:      	bl	0x45b90 <rclcpp::Parameter::~Parameter()>
   284dc:      	b	0x282d0 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x930>
   284e0:      	mov	x19, x1
   284e4:      	b	0x28324 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x984>
   284e8:      	mov	x0, #16
   284ec:      	bl	0x1d050 <$x+0x470>    ; __cxa_allocate_exception@CXXABI_1.3
   284f0:      	adrp	x1, 0x83000 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xcbc>
   284f4:      	mov	x22, x0
   284f8:      	add	x1, x1, #2720    ; 0x83aa0 "Invalid hardware handedness"
   284fc:      	bl	0x1ceb0 <$x+0x2d0>    ; std::runtime_error::runtime_error(char const*)@GLIBCXX_3.4.21
   28500:      	adrp	x2, 0xbe000 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xdb8>
   28504:      	adrp	x1, 0xbe000 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xdbc>
   28508:      	mov	x0, x22
   2850c:      	ldr	x2, [x2, #3936]
   28510:      	ldr	x1, [x1, #4072]
   28514:      	bl	0x1db50 <$x+0xf70>    ; __cxa_throw@CXXABI_1.3
   28518:      	mov	x22, x0
   2851c:      	mov	x20, x1
   28520:      	mov	x0, x19
   28524:      	mov	x1, #16
   28528:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2852c:      	mov	x19, x20
   28530:      	mov	x0, x22
   28534:      	b	0x28324 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x984>
   28538:      	mov	x20, x0
   2853c:      	mov	x19, x1
   28540:      	mov	x0, x22
   28544:      	bl	0x1d200 <$x+0x620>    ; __cxa_free_exception@CXXABI_1.3
   28548:      	mov	x0, x20
   2854c:      	b	0x28324 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x984>
   28550:      	mov	x19, x0
   28554:      	bl	0x1da80 <$x+0xea0>    ; __cxa_end_catch@CXXABI_1.3
   28558:      	mov	x0, x19
   2855c:      	bl	0x1dbe0 <$x+0x1000>    ; _Unwind_Resume@GCC_3.0
   28560:      	mov	x20, x0
   28564:      	mov	x19, x1
   28568:      	b	0x28304 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x964>
   2856c:      	ldr	x3, [sp, #1528]
   28570:      	add	x2, sp, #1544
   28574:      	mov	x20, x0
   28578:      	mov	x19, x1
   2857c:      	cmp	x3, x2
   28580:      	b.eq	0x28320 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x980>
   28584:      	ldr	x1, [sp, #1544]
   28588:      	mov	x0, x3
   2858c:      	add	x1, x1, #1    ; 0xbe001 .data.rel.ro
   28590:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   28594:      	mov	x0, x20
   28598:      	b	0x28324 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x984>
   2859c:      	mov	x20, x0
   285a0:      	mov	x19, x1
   285a4:      	ldr	x0, [sp, #264]
   285a8:      	add	x1, sp, #280
   285ac:      	cmp	x0, x1
   285b0:      	b.eq	0x28304 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x964>
   285b4:      	ldr	x1, [sp, #280]
   285b8:      	add	x1, x1, #1    ; 0xbe001 .data.rel.ro
   285bc:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   285c0:      	b	0x28304 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x964>
   285c4:      	mov	x23, x0
   285c8:      	mov	x22, x1
   285cc:      	mov	x0, x27
   285d0:      	bl	0x45b90 <rclcpp::Parameter::~Parameter()>
   285d4:      	ldr	x0, [sp, #96]
   285d8:      	ldr	x1, [sp, #112]
   285dc:      	sub	x1, x1, x0
   285e0:      	cbz	x0, 0x285e8 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xc48>
   285e4:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   285e8:      	mov	x19, x22
   285ec:      	b	0x28488 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xae8>
   285f0:      	ldr	x2, [sp, #104]
   285f4:      	mov	x20, x0
   285f8:      	mov	x19, x1
   285fc:      	cbz	x2, 0x28304 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x964>
   28600:      	mov	x0, x2
   28604:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   28608:      	b	0x28304 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x964>
   2860c:      	b	0x285f0 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xc50>
   28610:      	mov	x0, #16
   28614:      	bl	0x1d050 <$x+0x470>    ; __cxa_allocate_exception@CXXABI_1.3
   28618:      	ldr	x1, [sp, #8]
   2861c:      	mov	x23, x0
   28620:      	mov	x8, x27
   28624:      	adrp	x0, 0x83000 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xdf0>
   28628:      	add	x0, x0, #2776    ; 0x83ad8 "Another Wuji driver already owns side "
   2862c:      	bl	0x58760 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(char const*, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   28630:      	mov	x1, x27
   28634:      	mov	x0, x23
   28638:      	bl	0x1da60 <$x+0xe80>    ; std::runtime_error::runtime_error(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@GLIBCXX_3.4.21
   2863c:      	ldr	x0, [sp, #1528]
   28640:      	cmp	x0, x22
   28644:      	b.eq	0x28654 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xcb4>
   28648:      	ldr	x1, [sp, #1544]
   2864c:      	add	x1, x1, #1    ; 0xbe001 .data.rel.ro
   28650:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   28654:      	adrp	x2, 0xbe000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0xec>
   28658:      	adrp	x1, 0xbe000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0xf0>
   2865c:      	mov	x0, x23
   28660:      	ldr	x2, [x2, #3936]
   28664:      	ldr	x1, [x1, #4072]
   28668:      	bl	0x1db50 <$x+0xf70>    ; __cxa_throw@CXXABI_1.3
   2866c:      	mov	x23, x0
   28670:      	mov	x22, x1
   28674:      	mov	x0, x19
   28678:      	bl	0x45a80 <rcl_interfaces::msg::ParameterValue_<std::allocator<void> >::~ParameterValue_()>
   2867c:      	ldr	x0, [sp, #304]
   28680:      	cmp	x0, x20
   28684:      	b.eq	0x28694 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xcf4>
   28688:      	ldr	x1, [sp, #320]
   2868c:      	add	x1, x1, #1    ; 0xbe001 .data.rel.ro
   28690:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   28694:      	mov	x20, x23
   28698:      	mov	x19, x22
   2869c:      	b	0x285a4 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xc04>
   286a0:      	mov	x23, x0
   286a4:      	mov	x22, x1
   286a8:      	b	0x2867c <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xcdc>
   286ac:      	mov	x23, x0
   286b0:      	mov	x22, x1
   286b4:      	mov	x0, x27
   286b8:      	bl	0x45b90 <rclcpp::Parameter::~Parameter()>
   286bc:      	b	0x2867c <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xcdc>
   286c0:      	mov	x23, x0
   286c4:      	mov	x22, x1
   286c8:      	mov	x0, x19
   286cc:      	bl	0x45a80 <rcl_interfaces::msg::ParameterValue_<std::allocator<void> >::~ParameterValue_()>
   286d0:      	ldr	x0, [sp, #304]
   286d4:      	cmp	x0, x20
   286d8:      	b.eq	0x286e8 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xd48>
   286dc:      	ldr	x1, [sp, #320]
   286e0:      	add	x1, x1, #1    ; 0xbe001 .data.rel.ro
   286e4:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   286e8:      	mov	x20, x23
   286ec:      	mov	x19, x22
   286f0:      	ldr	x0, [sp, #264]
   286f4:      	cmp	x0, x24
   286f8:      	b.ne	0x285b4 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xc14>
   286fc:      	b	0x28304 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x964>
   28700:      	mov	x23, x0
   28704:      	mov	x22, x1
   28708:      	b	0x286d0 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xd30>
   2870c:      	mov	x23, x0
   28710:      	mov	x22, x1
   28714:      	mov	x0, x27
   28718:      	bl	0x45b90 <rclcpp::Parameter::~Parameter()>
   2871c:      	b	0x286d0 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xd30>
   28720:      	ldr	x0, [x0]
   28724:      	b	0x283dc <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xa3c>
   28728:      	ldr	x1, [sp, #104]
   2872c:      	mov	x19, x0
   28730:      	cbz	x1, 0x28554 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xbb4>
   28734:      	mov	x0, x1
   28738:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2873c:      	b	0x28554 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xbb4>
   28740:      	mov	x20, x0
   28744:      	mov	x19, x1
   28748:      	b	0x286f0 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xd50>
   2874c:      	ldr	x19, [x19]
   28750:      	b	0x2840c <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xa6c>
   28754:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   28758:      	b	0x28448 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xaa8>
   2875c:      	b	0x28728 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xd88>
   28760:      	mov	x23, x0
   28764:      	mov	x22, x1
   28768:      	mov	x0, x19
   2876c:      	bl	0x45a80 <rcl_interfaces::msg::ParameterValue_<std::allocator<void> >::~ParameterValue_()>
   28770:      	b	0x285d4 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xc34>
   28774:      	mov	x23, x0
   28778:      	mov	x22, x1
   2877c:      	b	0x285d4 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xc34>
   28780:      	ldr	x2, [sp, #1528]
   28784:      	mov	x20, x0
   28788:      	mov	x19, x1
   2878c:      	cmp	x2, x22
   28790:      	b.eq	0x287a4 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xe04>
   28794:      	ldr	x1, [sp, #1544]
   28798:      	mov	x0, x2
   2879c:      	add	x1, x1, #1    ; 0xbe001 .data.rel.ro
   287a0:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   287a4:      	mov	x0, x23
   287a8:      	bl	0x1d200 <$x+0x620>    ; __cxa_free_exception@CXXABI_1.3
   287ac:      	b	0x28304 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0x964>
   287b0:      	mov	x20, x0
   287b4:      	mov	x19, x1
   287b8:      	b	0x287a4 <wujihand_driver::WujiHandDriverNode::connect_hardware()+0xe04>
   287bc:      	nop

00000000000287c0 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()>:
   287c0:      	stp	x29, x30, [sp, #-96]!
