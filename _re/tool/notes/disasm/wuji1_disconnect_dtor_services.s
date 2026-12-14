   22cb4:      	stp	x29, x30, [sp, #-80]!
   22cb8:      	mov	x29, sp
   22cbc:      	stp	x19, x20, [sp, #16]
   22cc0:      	sub	sp, sp, #2080
   22cc4:      	str	xzr, [sp, #1024]
   22cc8:      	adrp	x1, 0xbe000 <wujihand_driver::WujiHandDriverNode::disconnect_hardware()+0x284>
   22ccc:      	ldr	x2, [x0, #2664]
   22cd0:      	mov	x20, x0
   22cd4:      	ldr	x1, [x1, #3856]
   22cd8:      	ldr	x3, [x1]
   22cdc:      	str	x3, [sp, #2072]
   22ce0:      	mov	x3, #0
   22ce4:      	cbnz	x2, 0x22e58 <wujihand_driver::WujiHandDriverNode::disconnect_hardware()+0x1a4>
   22ce8:      	ldrb	w0, [x20, #2584]
   22cec:      	cbz	w0, 0x22dd0 <wujihand_driver::WujiHandDriverNode::disconnect_hardware()+0x11c>
   22cf0:      	str	x23, [sp, #2128]
   22cf4:      	ldr	x23, [x20, #896]
   22cf8:      	str	x24, [sp, #2136]
   22cfc:      	cbz	x23, 0x22e4c <wujihand_driver::WujiHandDriverNode::disconnect_hardware()+0x198>
   22d00:      	adrp	x24, 0x30000 <wujihand_driver::WujiHandDriverNode::disconnect_hardware()+0x84>
   22d04:      	add	x24, x24, #2992
   22d08:      	str	x21, [sp, #2112]
   22d0c:      	mov	x21, sp
   22d10:      	str	x25, [sp, #2144]
   22d14:      	mov	x25, #25856
   22d18:      	movk	x25, #7629, lsl #16
   22d1c:      	str	xzr, [sp]
   22d20:      	str	x22, [sp, #2120]
   22d24:      	mov	w22, #96
   22d28:      	sub	w19, w22, #64
   22d2c:      	mov	x0, x21
   22d30:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   22d34:      	mov	x5, x21
   22d38:      	mov	x4, x24
   22d3c:      	mov	x3, x25
   22d40:      	mov	w2, w19
   22d44:      	mov	x0, x23
   22d48:      	mov	x1, #0
   22d4c:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   22d50:      	add	w19, w19, #16
   22d54:      	cmp	w19, w22
   22d58:      	b.ne	0x22d2c <wujihand_driver::WujiHandDriverNode::disconnect_hardware()+0x78>
   22d5c:      	add	w22, w19, #64
   22d60:      	cmp	w19, #352
   22d64:      	b.ne	0x22d28 <wujihand_driver::WujiHandDriverNode::disconnect_hardware()+0x74>
   22d68:      	mov	x0, x21
   22d6c:      	bl	0x5a880 <wujihandcpp::device::Latch::wait()>
   22d70:      	adrp	x0, 0xbe000 <wujihand_driver::WujiHandDriverNode::disconnect_hardware()+0x32c>
   22d74:      	ldr	x0, [x0, #3840]
   22d78:      	ldrb	w0, [x0]
   22d7c:      	cbz	w0, 0x22ea8 <wujihand_driver::WujiHandDriverNode::disconnect_hardware()+0x1f4>
   22d80:      	add	x21, sp, #8
   22d84:      	mov	x0, x20
   22d88:      	mov	x8, x21
   22d8c:      	bl	0x1dbc0 <$x+0xfe0>    ; rclcpp::Node::get_logger() const
   22d90:      	ldr	x0, [sp, #8]
   22d94:      	cbz	x0, 0x22d9c <wujihand_driver::WujiHandDriverNode::disconnect_hardware()+0xe8>
   22d98:      	ldr	x0, [x0]
   22d9c:      	mov	w1, #20
   22da0:      	bl	0x1d3c0 <$x+0x7e0>    ; rcutils_logging_logger_is_enabled_for
   22da4:      	ldr	x1, [sp, #16]
   22da8:      	and	w19, w0, #0xff
   22dac:      	cbz	x1, 0x22db8 <wujihand_driver::WujiHandDriverNode::disconnect_hardware()+0x104>
   22db0:      	mov	x0, x1
   22db4:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   22db8:      	cbnz	w19, 0x22e64 <wujihand_driver::WujiHandDriverNode::disconnect_hardware()+0x1b0>
   22dbc:      	ldr	x21, [sp, #2112]
   22dc0:      	ldr	x22, [sp, #2120]
   22dc4:      	ldr	x23, [sp, #2128]
   22dc8:      	ldr	x24, [sp, #2136]
   22dcc:      	ldr	x25, [sp, #2144]
   22dd0:      	ldr	x0, [x20, #904]
   22dd4:      	str	xzr, [x20, #904]
   22dd8:      	cbz	x0, 0x22de8 <wujihand_driver::WujiHandDriverNode::disconnect_hardware()+0x134>
   22ddc:      	ldr	x1, [x0]
   22de0:      	ldr	x1, [x1, #8]
   22de4:      	blr	x1
   22de8:      	ldr	x19, [x20, #896]
   22dec:      	str	xzr, [x20, #896]
   22df0:      	cbz	x19, 0x22e08 <wujihand_driver::WujiHandDriverNode::disconnect_hardware()+0x154>
   22df4:      	mov	x0, x19
   22df8:      	bl	0x1d3d0 <$x+0x7f0>    ; wujihandcpp::protocol::Handler::~Handler()
   22dfc:      	mov	x0, x19
   22e00:      	mov	x1, #16
   22e04:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   22e08:      	ldr	w0, [x20, #2672]
   22e0c:      	strb	wzr, [x20, #2584]
   22e10:      	tbnz	w0, #31, 0x22e20 <wujihand_driver::WujiHandDriverNode::disconnect_hardware()+0x16c>
   22e14:      	bl	0x1d890 <$x+0xcb0>    ; close@GLIBC_2.17
   22e18:      	mov	w0, #-1
   22e1c:      	str	w0, [x20, #2672]
   22e20:      	adrp	x0, 0xbe000 <wujihand_driver::WujiHandDriverNode::disconnect_hardware()+0x3dc>
   22e24:      	ldr	x0, [x0, #3856]
   22e28:      	ldr	x2, [sp, #2072]
   22e2c:      	ldr	x1, [x0]
   22e30:      	subs	x2, x2, x1
   22e34:      	mov	x1, #0
   22e38:      	b.ne	0x22f2c <wujihand_driver::WujiHandDriverNode::disconnect_hardware()+0x278>
   22e3c:      	add	sp, sp, #2080
   22e40:      	ldp	x19, x20, [sp, #16]
   22e44:      	ldp	x29, x30, [sp], #80
   22e48:      	ret
   22e4c:      	ldr	x23, [sp, #2128]
   22e50:      	ldr	x24, [sp, #2136]
   22e54:      	b	0x22dd0 <wujihand_driver::WujiHandDriverNode::disconnect_hardware()+0x11c>
   22e58:      	add	x0, x0, #2664
   22e5c:      	bl	0x1db40 <$x+0xf60>    ; std::thread::join()@GLIBCXX_3.4.11
   22e60:      	b	0x22ce8 <wujihand_driver::WujiHandDriverNode::disconnect_hardware()+0x34>
   22e64:      	mov	x8, x21
   22e68:      	mov	x0, x20
   22e6c:      	bl	0x1dbc0 <$x+0xfe0>    ; rclcpp::Node::get_logger() const
   22e70:      	ldr	x2, [sp, #8]
   22e74:      	cbz	x2, 0x22e7c <wujihand_driver::WujiHandDriverNode::disconnect_hardware()+0x1c8>
   22e78:      	ldr	x2, [x2]
   22e7c:      	adrp	x0, 0xbf000 <wujihand_driver::WujiHandDriverNode::~WujiHandDriverNode()+0x10>
   22e80:      	add	x0, x0, #664    ; 0xbf298 .data
   22e84:      	adrp	x3, 0x83000 <wujihand_driver::WujiHandDriverNode::disconnect_hardware()+0x354>
   22e88:      	add	x0, x0, #192    ; 0xbf0c0 .data
   22e8c:      	add	x3, x3, #1720    ; 0x836b8 "Disconnected from WujiHand"
   22e90:      	mov	w1, #20
   22e94:      	bl	0x1d550 <$x+0x970>    ; rcutils_log
   22e98:      	ldr	x0, [sp, #16]
   22e9c:      	cbz	x0, 0x22dbc <wujihand_driver::WujiHandDriverNode::disconnect_hardware()+0x108>
   22ea0:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   22ea4:      	b	0x22dbc <wujihand_driver::WujiHandDriverNode::disconnect_hardware()+0x108>
   22ea8:      	bl	0x1cdc0 <$x+0x1e0>    ; rcutils_logging_initialize
   22eac:      	cbz	w0, 0x22d80 <wujihand_driver::WujiHandDriverNode::disconnect_hardware()+0xcc>
   22eb0:      	adrp	x19, 0xbe000 <wujihand_driver::WujiHandDriverNode::~WujiHandDriverNode()+0x40>
   22eb4:      	adrp	x0, 0x83000 <wujihand_driver::WujiHandDriverNode::disconnect_hardware()+0x384>
   22eb8:      	mov	x2, #117
   22ebc:      	add	x0, x0, #1600    ; 0x83640 "[rcutils|/src/Apex_Tools/native_ws/src/wujihand_driver/src/wujihand_driver_node.cpp:236] error initializing logging: "
   22ec0:      	ldr	x3, [x19, #4048]
   22ec4:      	mov	x1, #1
   22ec8:      	ldr	x3, [x3]
   22ecc:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   22ed0:      	add	x21, sp, #24
   22ed4:      	mov	x8, x21
   22ed8:      	bl	0x1d1b0 <$x+0x5d0>    ; rcutils_get_error_string
   22edc:      	add	x22, sp, #1048
   22ee0:      	mov	x8, x22
   22ee4:      	bl	0x1d1b0 <$x+0x5d0>    ; rcutils_get_error_string
   22ee8:      	mov	x0, x22
   22eec:      	bl	0x1cda0 <$x+0x1c0>    ; strlen@GLIBC_2.17
   22ef0:      	ldr	x3, [x19, #4048]
   22ef4:      	mov	x2, x0
   22ef8:      	mov	x1, #1
   22efc:      	mov	x0, x21
   22f00:      	ldr	x3, [x3]
   22f04:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   22f08:      	ldr	x19, [x19, #4048]
   22f0c:      	adrp	x0, 0x84000 <wujihand_driver::WujiHandDriverNode::disconnect_hardware()+0x3e0>
   22f10:      	mov	x2, #1
   22f14:      	add	x0, x0, #992    ; 0x843e0 .rodata
   22f18:      	mov	x1, x2
   22f1c:      	ldr	x3, [x19]
   22f20:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   22f24:      	bl	0x1d530 <$x+0x950>    ; rcutils_reset_error
   22f28:      	b	0x22d80 <wujihand_driver::WujiHandDriverNode::disconnect_hardware()+0xcc>
   22f2c:      	str	x21, [sp, #2112]
   22f30:      	str	x22, [sp, #2120]
   22f34:      	str	x23, [sp, #2128]
   22f38:      	str	x24, [sp, #2136]
   22f3c:      	str	x25, [sp, #2144]
   22f40:      	bl	0x1ce20 <$x+0x240>    ; __stack_chk_fail@GLIBC_2.17
   22f44:      	ldr	x2, [sp, #16]
   22f48:      	mov	x19, x0
   22f4c:      	mov	x21, x1
   22f50:      	cbz	x2, 0x22f5c <wujihand_driver::WujiHandDriverNode::disconnect_hardware()+0x2a8>
   22f54:      	mov	x0, x2
   22f58:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   22f5c:      	mov	x0, x19
   22f60:      	mov	x1, x21
   22f64:      	cmp	x1, #1
   22f68:      	b.ne	0x230a8 <wujihand_driver::WujiHandDriverNode::disconnect_hardware()+0x3f4>
   22f6c:      	bl	0x1cf10 <$x+0x330>    ; __cxa_begin_catch@CXXABI_1.3
   22f70:      	mov	x23, x0
   22f74:      	adrp	x1, 0xbe000 <wujihand_driver::WujiHandDriverNode::~WujiHandDriverNode()+0x104>
   22f78:      	ldr	x1, [x1, #3840]
   22f7c:      	ldrb	w0, [x1]
   22f80:      	cbnz	w0, 0x23004 <wujihand_driver::WujiHandDriverNode::disconnect_hardware()+0x350>
   22f84:      	bl	0x1cdc0 <$x+0x1e0>    ; rcutils_logging_initialize
   22f88:      	cbz	w0, 0x23004 <wujihand_driver::WujiHandDriverNode::disconnect_hardware()+0x350>
   22f8c:      	adrp	x19, 0xbe000 <wujihand_driver::WujiHandDriverNode::~WujiHandDriverNode()+0x11c>
   22f90:      	adrp	x0, 0x83000 <wujihand_driver::WujiHandDriverNode::~WujiHandDriverNode()+0x34>
   22f94:      	mov	x2, #117
   22f98:      	add	x0, x0, #1752    ; 0x836d8 "[rcutils|/src/Apex_Tools/native_ws/src/wujihand_driver/src/wujihand_driver_node.cpp:238] error initializing logging: "
   22f9c:      	ldr	x3, [x19, #4048]
   22fa0:      	mov	x1, #1
   22fa4:      	ldr	x3, [x3]
   22fa8:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   22fac:      	add	x21, sp, #24
   22fb0:      	mov	x8, x21
   22fb4:      	bl	0x1d1b0 <$x+0x5d0>    ; rcutils_get_error_string
   22fb8:      	add	x22, sp, #1048
   22fbc:      	mov	x8, x22
   22fc0:      	bl	0x1d1b0 <$x+0x5d0>    ; rcutils_get_error_string
   22fc4:      	mov	x0, x22
   22fc8:      	bl	0x1cda0 <$x+0x1c0>    ; strlen@GLIBC_2.17
   22fcc:      	ldr	x3, [x19, #4048]
   22fd0:      	mov	x2, x0
   22fd4:      	mov	x1, #1
   22fd8:      	mov	x0, x21
   22fdc:      	ldr	x3, [x3]
   22fe0:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   22fe4:      	ldr	x19, [x19, #4048]
   22fe8:      	adrp	x0, 0x84000 <wujihand_driver::WujiHandDriverNode::~WujiHandDriverNode()+0x90>
   22fec:      	mov	x2, #1
   22ff0:      	add	x0, x0, #992    ; 0x843e0 .rodata
   22ff4:      	mov	x1, x2
   22ff8:      	ldr	x3, [x19]
   22ffc:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   23000:      	bl	0x1d530 <$x+0x950>    ; rcutils_reset_error
   23004:      	add	x21, sp, #8
   23008:      	mov	x0, x20
   2300c:      	mov	x8, x21
   23010:      	bl	0x1dbc0 <$x+0xfe0>    ; rclcpp::Node::get_logger() const
   23014:      	ldr	x0, [sp, #8]
   23018:      	cbnz	x0, 0x230ac <wujihand_driver::WujiHandDriverNode::disconnect_hardware()+0x3f8>
   2301c:      	mov	w1, #30
   23020:      	bl	0x1d3c0 <$x+0x7e0>    ; rcutils_logging_logger_is_enabled_for
   23024:      	and	w19, w0, #0xff
   23028:      	ldr	x0, [sp, #16]
   2302c:      	cbz	x0, 0x23034 <wujihand_driver::WujiHandDriverNode::disconnect_hardware()+0x380>
   23030:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   23034:      	cbz	w19, 0x2308c <wujihand_driver::WujiHandDriverNode::disconnect_hardware()+0x3d8>
   23038:      	mov	x8, x21
   2303c:      	mov	x0, x20
   23040:      	bl	0x1dbc0 <$x+0xfe0>    ; rclcpp::Node::get_logger() const
   23044:      	ldr	x19, [sp, #8]
   23048:      	cbnz	x19, 0x230cc <wujihand_driver::WujiHandDriverNode::disconnect_hardware()+0x418>
   2304c:      	ldr	x1, [x23]
   23050:      	mov	x0, x23
   23054:      	ldr	x1, [x1, #16]
   23058:      	blr	x1
   2305c:      	mov	x4, x0
   23060:      	adrp	x1, 0xbf000 <wujihand_driver::WujiHandDriverNode::~WujiHandDriverNode()+0x1f0>
   23064:      	add	x1, x1, #664    ; 0xbf298 .data
   23068:      	add	x0, x1, #216    ; 0xbf0d8 .data
   2306c:      	adrp	x3, 0x83000 <wujihand_driver::WujiHandDriverNode::~WujiHandDriverNode()+0x10c>
   23070:      	mov	x2, x19
   23074:      	add	x3, x3, #1872    ; 0x83750 "Error during disconnect: %s"
   23078:      	mov	w1, #30
   2307c:      	bl	0x1d550 <$x+0x970>    ; rcutils_log
   23080:      	ldr	x0, [sp, #16]
   23084:      	cbz	x0, 0x2308c <wujihand_driver::WujiHandDriverNode::disconnect_hardware()+0x3d8>
   23088:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2308c:      	bl	0x1da80 <$x+0xea0>    ; __cxa_end_catch@CXXABI_1.3
   23090:      	b	0x22dbc <wujihand_driver::WujiHandDriverNode::disconnect_hardware()+0x108>
   23094:      	b	0x22f44 <wujihand_driver::WujiHandDriverNode::disconnect_hardware()+0x290>
   23098:      	b	0x22f64 <wujihand_driver::WujiHandDriverNode::disconnect_hardware()+0x2b0>
   2309c:      	mov	x19, x0
   230a0:      	bl	0x1da80 <$x+0xea0>    ; __cxa_end_catch@CXXABI_1.3
   230a4:      	mov	x0, x19
   230a8:      	bl	0x1dbe0 <$x+0x1000>    ; _Unwind_Resume@GCC_3.0
   230ac:      	ldr	x0, [x0]
   230b0:      	b	0x2301c <wujihand_driver::WujiHandDriverNode::disconnect_hardware()+0x368>
   230b4:      	ldr	x1, [sp, #16]
   230b8:      	mov	x19, x0
   230bc:      	cbz	x1, 0x230a0 <wujihand_driver::WujiHandDriverNode::disconnect_hardware()+0x3ec>
   230c0:      	mov	x0, x1
   230c4:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   230c8:      	b	0x230a0 <wujihand_driver::WujiHandDriverNode::disconnect_hardware()+0x3ec>
   230cc:      	ldr	x19, [x19]
   230d0:      	b	0x2304c <wujihand_driver::WujiHandDriverNode::disconnect_hardware()+0x398>
   230d4:      	b	0x230b4 <wujihand_driver::WujiHandDriverNode::disconnect_hardware()+0x400>
   230d8:      	nop
   230dc:      	nop

00000000000230e0 <wujihand_driver::WujiHandDriverNode::~WujiHandDriverNode()>:
   230e0:      	stp	x29, x30, [sp, #-48]!
   230e4:      	adrp	x1, 0xb9000 <wujihand_driver::WujiHandDriverNode::~WujiHandDriverNode()+0x25c>
   230e8:      	add	x1, x1, #3832    ; 0xb9ef8 .data.rel.ro
   230ec:      	mov	x29, sp
   230f0:      	stp	x19, x20, [sp, #16]
   230f4:      	mov	x19, x0
   230f8:      	stp	x21, x22, [sp, #32]
   230fc:      	str	x1, [x0]
   23100:      	bl	0x22cb4 <wujihand_driver::WujiHandDriverNode::disconnect_hardware()>
   23104:      	ldr	x0, [x19, #2888]
   23108:      	cbz	x0, 0x23118 <wujihand_driver::WujiHandDriverNode::~WujiHandDriverNode()+0x38>
   2310c:      	ldr	x1, [x19, #2904]
   23110:      	sub	x1, x1, x0
   23114:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   23118:      	ldr	x0, [x19, #2864]
   2311c:      	cbz	x0, 0x2312c <wujihand_driver::WujiHandDriverNode::~WujiHandDriverNode()+0x4c>
   23120:      	ldr	x1, [x19, #2880]
   23124:      	sub	x1, x1, x0
   23128:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2312c:      	ldr	x0, [x19, #2840]
   23130:      	cbz	x0, 0x23140 <wujihand_driver::WujiHandDriverNode::~WujiHandDriverNode()+0x60>
   23134:      	ldr	x1, [x19, #2856]
   23138:      	sub	x1, x1, x0
   2313c:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   23140:      	ldr	x20, [x19, #2816]
   23144:      	add	x22, x19, #2816
   23148:      	ldr	x21, [x22, #8]
   2314c:      	cmp	x20, x21
   23150:      	b.eq	0x23184 <wujihand_driver::WujiHandDriverNode::~WujiHandDriverNode()+0xa4>
   23154:      	nop
   23158:      	mov	x1, x20
   2315c:      	ldr	x0, [x1], #16
   23160:      	cmp	x0, x1
   23164:      	b.eq	0x23348 <wujihand_driver::WujiHandDriverNode::~WujiHandDriverNode()+0x268>
   23168:      	ldr	x1, [x20, #16]
   2316c:      	add	x20, x20, #32    ; 0x85020 "cy liveliness value: "
   23170:      	add	x1, x1, #1    ; 0xb9001 .data.rel.ro
   23174:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   23178:      	cmp	x21, x20
   2317c:      	b.ne	0x23158 <wujihand_driver::WujiHandDriverNode::~WujiHandDriverNode()+0x78>
   23180:      	ldr	x21, [x19, #2816]
   23184:      	cbz	x21, 0x23198 <wujihand_driver::WujiHandDriverNode::~WujiHandDriverNode()+0xb8>
   23188:      	ldr	x1, [x22, #16]
   2318c:      	mov	x0, x21
   23190:      	sub	x1, x1, x21
   23194:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   23198:      	ldr	x0, [x19, #2784]
   2319c:      	add	x1, x19, #2800
   231a0:      	cmp	x0, x1
   231a4:      	b.eq	0x231b4 <wujihand_driver::WujiHandDriverNode::~WujiHandDriverNode()+0xd4>
   231a8:      	ldr	x1, [x19, #2800]
   231ac:      	add	x1, x1, #1    ; 0xb9001 .data.rel.ro
   231b0:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   231b4:      	ldr	x0, [x19, #2664]
   231b8:      	cbnz	x0, 0x2335c <wujihand_driver::WujiHandDriverNode::~WujiHandDriverNode()+0x27c>
   231bc:      	ldr	x0, [x19, #2624]
   231c0:      	add	x1, x19, #2640
   231c4:      	cmp	x0, x1
   231c8:      	b.eq	0x231d8 <wujihand_driver::WujiHandDriverNode::~WujiHandDriverNode()+0xf8>
   231cc:      	ldr	x1, [x19, #2640]
   231d0:      	add	x1, x1, #1    ; 0xb9001 .data.rel.ro
   231d4:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   231d8:      	ldr	x0, [x19, #2592]
   231dc:      	add	x1, x19, #2608
   231e0:      	cmp	x0, x1
   231e4:      	b.eq	0x231f4 <wujihand_driver::WujiHandDriverNode::~WujiHandDriverNode()+0x114>
   231e8:      	ldr	x1, [x19, #2608]
   231ec:      	add	x1, x1, #1    ; 0xb9001 .data.rel.ro
   231f0:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   231f4:      	ldr	x0, [x19, #1216]
   231f8:      	add	x1, x19, #1232
   231fc:      	cmp	x0, x1
   23200:      	b.eq	0x23210 <wujihand_driver::WujiHandDriverNode::~WujiHandDriverNode()+0x130>
   23204:      	ldr	x1, [x19, #1232]
   23208:      	add	x1, x1, #1    ; 0xb9001 .data.rel.ro
   2320c:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   23210:      	ldr	x0, [x19, #1184]
   23214:      	add	x1, x19, #1200
   23218:      	cmp	x0, x1
   2321c:      	b.eq	0x2322c <wujihand_driver::WujiHandDriverNode::~WujiHandDriverNode()+0x14c>
   23220:      	ldr	x1, [x19, #1200]
   23224:      	add	x1, x1, #1    ; 0xb9001 .data.rel.ro
   23228:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2322c:      	ldr	x0, [x19, #1152]
   23230:      	add	x1, x19, #1168
   23234:      	cmp	x0, x1
   23238:      	b.eq	0x23248 <wujihand_driver::WujiHandDriverNode::~WujiHandDriverNode()+0x168>
   2323c:      	ldr	x1, [x19, #1168]
   23240:      	add	x1, x1, #1    ; 0xb9001 .data.rel.ro
   23244:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   23248:      	ldr	x0, [x19, #1120]
   2324c:      	add	x1, x19, #1136
   23250:      	cmp	x0, x1
   23254:      	b.eq	0x23264 <wujihand_driver::WujiHandDriverNode::~WujiHandDriverNode()+0x184>
   23258:      	ldr	x1, [x19, #1136]
   2325c:      	add	x1, x1, #1    ; 0xb9001 .data.rel.ro
   23260:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   23264:      	ldr	x0, [x19, #1088]
   23268:      	add	x1, x19, #1104
   2326c:      	cmp	x0, x1
   23270:      	b.eq	0x23280 <wujihand_driver::WujiHandDriverNode::~WujiHandDriverNode()+0x1a0>
   23274:      	ldr	x1, [x19, #1104]
   23278:      	add	x1, x1, #1    ; 0xb9001 .data.rel.ro
   2327c:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   23280:      	ldr	x0, [x19, #1080]
   23284:      	cbz	x0, 0x2328c <wujihand_driver::WujiHandDriverNode::~WujiHandDriverNode()+0x1ac>
   23288:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2328c:      	ldr	x0, [x19, #1064]
   23290:      	cbz	x0, 0x23298 <wujihand_driver::WujiHandDriverNode::~WujiHandDriverNode()+0x1b8>
   23294:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   23298:      	ldr	x0, [x19, #1048]
   2329c:      	cbz	x0, 0x232a4 <wujihand_driver::WujiHandDriverNode::~WujiHandDriverNode()+0x1c4>
   232a0:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   232a4:      	ldr	x0, [x19, #1032]
   232a8:      	cbz	x0, 0x232b0 <wujihand_driver::WujiHandDriverNode::~WujiHandDriverNode()+0x1d0>
   232ac:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   232b0:      	ldr	x0, [x19, #1016]
   232b4:      	cbz	x0, 0x232bc <wujihand_driver::WujiHandDriverNode::~WujiHandDriverNode()+0x1dc>
   232b8:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   232bc:      	ldr	x0, [x19, #1000]
   232c0:      	cbz	x0, 0x232c8 <wujihand_driver::WujiHandDriverNode::~WujiHandDriverNode()+0x1e8>
   232c4:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   232c8:      	ldr	x0, [x19, #984]
   232cc:      	cbz	x0, 0x232d4 <wujihand_driver::WujiHandDriverNode::~WujiHandDriverNode()+0x1f4>
   232d0:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   232d4:      	ldr	x0, [x19, #968]
   232d8:      	cbz	x0, 0x232e0 <wujihand_driver::WujiHandDriverNode::~WujiHandDriverNode()+0x200>
   232dc:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   232e0:      	ldr	x0, [x19, #952]
   232e4:      	cbz	x0, 0x232ec <wujihand_driver::WujiHandDriverNode::~WujiHandDriverNode()+0x20c>
   232e8:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   232ec:      	ldr	x0, [x19, #936]
   232f0:      	cbz	x0, 0x232f8 <wujihand_driver::WujiHandDriverNode::~WujiHandDriverNode()+0x218>
   232f4:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   232f8:      	ldr	x0, [x19, #920]
   232fc:      	cbz	x0, 0x23304 <wujihand_driver::WujiHandDriverNode::~WujiHandDriverNode()+0x224>
   23300:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   23304:      	ldr	x0, [x19, #904]
   23308:      	cbz	x0, 0x23318 <wujihand_driver::WujiHandDriverNode::~WujiHandDriverNode()+0x238>
   2330c:      	ldr	x1, [x0]
   23310:      	ldr	x1, [x1, #8]
   23314:      	blr	x1
   23318:      	ldr	x20, [x19, #896]
   2331c:      	cbz	x20, 0x23334 <wujihand_driver::WujiHandDriverNode::~WujiHandDriverNode()+0x254>
   23320:      	mov	x0, x20
   23324:      	bl	0x1d3d0 <$x+0x7f0>    ; wujihandcpp::protocol::Handler::~Handler()
   23328:      	mov	x0, x20
   2332c:      	mov	x1, #16
   23330:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   23334:      	mov	x0, x19
   23338:      	ldp	x19, x20, [sp, #16]
   2333c:      	ldp	x21, x22, [sp, #32]
   23340:      	ldp	x29, x30, [sp], #48
   23344:      	b	0x1cd30 <$x+0x150>    ; rclcpp::Node::~Node()
   23348:      	add	x20, x20, #32    ; 0x85020 "cy liveliness value: "
   2334c:      	cmp	x21, x20
   23350:      	b.ne	0x23158 <wujihand_driver::WujiHandDriverNode::~WujiHandDriverNode()+0x78>
   23354:      	ldr	x21, [x19, #2816]
   23358:      	b	0x23184 <wujihand_driver::WujiHandDriverNode::~WujiHandDriverNode()+0xa4>
   2335c:      	bl	0x1cd40 <$x+0x160>    ; std::terminate()@GLIBCXX_3.4

0000000000023360 <wujihand_driver::WujiHandDriverNode::~WujiHandDriverNode()>:
   23360:      	stp	x29, x30, [sp, #-32]!
   23364:      	mov	x29, sp
   23368:      	str	x19, [sp, #16]
   2336c:      	mov	x19, x0
   23370:      	bl	0x230e0 <wujihand_driver::WujiHandDriverNode::~WujiHandDriverNode()>
   23374:      	mov	x0, x19
   23378:      	mov	x1, #2912
   2337c:      	ldr	x19, [sp, #16]
   23380:      	ldp	x29, x30, [sp], #32
   23384:      	b	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   23388:      	nop
   2338c:      	nop

0000000000023390 <wujihand_driver::WujiHandDriverNode::set_enabled_callback(std::shared_ptr<wujihand_msgs::srv::SetEnabled_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::SetEnabled_Response_<std::allocator<void> > >)>:
   23390:      	sub	sp, sp, #240
   23394:      	adrp	x3, 0xbe000 <wujihand_driver::WujiHandDriverNode::set_enabled_callback(std::shared_ptr<wujihand_msgs::srv::SetEnabled_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::SetEnabled_Response_<std::allocator<void> > >)+0x270>
   23398:      	stp	x29, x30, [sp, #128]
   2339c:      	add	x29, sp, #128
   233a0:      	ldr	x3, [x3, #3856]
   233a4:      	stp	x19, x20, [sp, #144]
   233a8:      	mov	x19, x0
   233ac:      	stp	x21, x22, [sp, #160]
   233b0:      	mov	x20, x1
   233b4:      	ldrb	w0, [x0, #2584]
   233b8:      	stp	x25, x26, [sp, #192]
   233bc:      	mov	x21, x2
   233c0:      	stp	x27, x28, [sp, #208]
   233c4:      	str	d8, [sp, #224]
   233c8:      	ldr	x1, [x3]
   233cc:      	str	x1, [sp, #120]
   233d0:      	mov	x1, #0
   233d4:      	cbz	w0, 0x234d0 <wujihand_driver::WujiHandDriverNode::set_enabled_callback(std::shared_ptr<wujihand_msgs::srv::SetEnabled_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::SetEnabled_Response_<std::allocator<void> > >)+0x140>
   233d8:      	ldr	x0, [x19, #896]
   233dc:      	cbz	x0, 0x234d0 <wujihand_driver::WujiHandDriverNode::set_enabled_callback(std::shared_ptr<wujihand_msgs::srv::SetEnabled_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::SetEnabled_Response_<std::allocator<void> > >)+0x140>
   233e0:      	stp	x23, x24, [sp, #176]
   233e4:      	add	x23, x19, #2728
   233e8:      	mov	x0, x23
   233ec:      	bl	0x1cd90 <$x+0x1b0>    ; pthread_mutex_lock@GLIBC_2.17
   233f0:      	cbnz	w0, 0x23764 <wujihand_driver::WujiHandDriverNode::set_enabled_callback(std::shared_ptr<wujihand_msgs::srv::SetEnabled_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::SetEnabled_Response_<std::allocator<void> > >)+0x3d4>
   233f4:      	ldr	x0, [x20]
   233f8:      	ldrb	w1, [x0]
   233fc:      	cmp	w1, #255
   23400:      	b.eq	0x2352c <wujihand_driver::WujiHandDriverNode::set_enabled_callback(std::shared_ptr<wujihand_msgs::srv::SetEnabled_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::SetEnabled_Response_<std::allocator<void> > >)+0x19c>
   23404:      	cmp	w1, #4
   23408:      	b.hi	0x23538 <wujihand_driver::WujiHandDriverNode::set_enabled_callback(std::shared_ptr<wujihand_msgs::srv::SetEnabled_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::SetEnabled_Response_<std::allocator<void> > >)+0x1a8>
   2340c:      	ldrb	w0, [x0, #1]
   23410:      	cmp	w0, #255
   23414:      	b.eq	0x235b4 <wujihand_driver::WujiHandDriverNode::set_enabled_callback(std::shared_ptr<wujihand_msgs::srv::SetEnabled_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::SetEnabled_Response_<std::allocator<void> > >)+0x224>
   23418:      	cmp	w0, #3
   2341c:      	b.hi	0x2359c <wujihand_driver::WujiHandDriverNode::set_enabled_callback(std::shared_ptr<wujihand_msgs::srv::SetEnabled_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::SetEnabled_Response_<std::allocator<void> > >)+0x20c>
   23420:      	ldr	x0, [x19, #896]
   23424:      	bl	0x45700 <wujihandcpp::device::Hand::finger(int)>
   23428:      	stp	x0, x1, [sp, #40]
   2342c:      	add	x0, sp, #40
   23430:      	ldr	x1, [x20]
   23434:      	ldrb	w1, [x1, #1]
   23438:      	bl	0x45670 <wujihandcpp::device::Finger::joint(int)>
   2343c:      	ldr	x2, [x20]
   23440:      	add	x24, sp, #32
   23444:      	asr	x22, x1, #32
   23448:      	mov	x25, x0
   2344c:      	mov	x0, x24
   23450:      	add	w22, w22, #11
   23454:      	ldrb	w26, [x2, #2]
   23458:      	str	xzr, [sp, #32]
   2345c:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   23460:      	mov	x3, #25856
   23464:      	adrp	x4, 0x30000 <wujihand_driver::WujiHandDriverNode::set_enabled_callback(std::shared_ptr<wujihand_msgs::srv::SetEnabled_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::SetEnabled_Response_<std::allocator<void> > >)+0x108>
   23468:      	mov	w2, w22
   2346c:      	and	x1, x26, #0xff
   23470:      	mov	x0, x25
   23474:      	mov	x5, x24
   23478:      	add	x4, x4, #2720
   2347c:      	movk	x3, #7629, lsl #16
   23480:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   23484:      	mov	x0, x24
   23488:      	bl	0x5a880 <wujihandcpp::device::Latch::wait()>
   2348c:      	ldr	x1, [x20]
   23490:      	add	x19, x19, #1760
   23494:      	ldr	x0, [x21]
   23498:      	mov	w5, #1
   2349c:      	ldrb	w2, [x1]
   234a0:      	adrp	x3, 0x83000 <wujihand_driver::WujiHandDriverNode::set_enabled_callback(std::shared_ptr<wujihand_msgs::srv::SetEnabled_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::SetEnabled_Response_<std::allocator<void> > >)+0x290>
   234a4:      	ldrb	w7, [x1, #1]
   234a8:      	add	x3, x3, #2000    ; 0x837d0 "Joint updated"
   234ac:      	ldrb	w6, [x1, #2]
   234b0:      	mov	x4, #13
   234b4:      	mov	x1, #0
   234b8:      	add	x2, x7, w2, uxtw #2
   234bc:      	strb	w6, [x19, x2]
   234c0:      	strb	w5, [x0], #8
   234c4:      	ldr	x2, [x0, #8]
   234c8:      	bl	0x58d40 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_replace(unsigned long, unsigned long, char const*, unsigned long)>
   234cc:      	b	0x23558 <wujihand_driver::WujiHandDriverNode::set_enabled_callback(std::shared_ptr<wujihand_msgs::srv::SetEnabled_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::SetEnabled_Response_<std::allocator<void> > >)+0x1c8>
   234d0:      	ldr	x0, [x21]
   234d4:      	adrp	x1, 0xbe000 <wujihand_driver::WujiHandDriverNode::set_enabled_callback(std::shared_ptr<wujihand_msgs::srv::SetEnabled_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::SetEnabled_Response_<std::allocator<void> > >)+0x3b0>
   234d8:      	ldr	x1, [x1, #3856]
   234dc:      	strb	wzr, [x0]
   234e0:      	ldr	x3, [sp, #120]
   234e4:      	ldr	x2, [x1]
   234e8:      	subs	x3, x3, x2
   234ec:      	mov	x2, #0
   234f0:      	b.ne	0x2375c <wujihand_driver::WujiHandDriverNode::set_enabled_callback(std::shared_ptr<wujihand_msgs::srv::SetEnabled_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::SetEnabled_Response_<std::allocator<void> > >)+0x3cc>
   234f4:      	ldp	x29, x30, [sp, #128]
   234f8:      	add	x0, x0, #8    ; 0x84008 "rdware"
   234fc:      	ldp	x19, x20, [sp, #144]
   23500:      	adrp	x3, 0x83000 <wujihand_driver::WujiHandDriverNode::set_enabled_callback(std::shared_ptr<wujihand_msgs::srv::SetEnabled_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::SetEnabled_Response_<std::allocator<void> > >)+0x2f0>
   23504:      	ldp	x21, x22, [sp, #160]
   23508:      	add	x3, x3, #1952    ; 0x837a0 "Hardware not connected"
   2350c:      	ldp	x25, x26, [sp, #192]
   23510:      	mov	x4, #22
   23514:      	ldp	x27, x28, [sp, #208]
   23518:      	mov	x1, #0
   2351c:      	ldr	x2, [x0, #8]
   23520:      	ldr	d8, [sp, #224]
   23524:      	add	sp, sp, #240
   23528:      	b	0x58d40 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_replace(unsigned long, unsigned long, char const*, unsigned long)>
   2352c:      	ldrb	w1, [x0, #1]
   23530:      	cmp	w1, #255
   23534:      	b.eq	0x2369c <wujihand_driver::WujiHandDriverNode::set_enabled_callback(std::shared_ptr<wujihand_msgs::srv::SetEnabled_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::SetEnabled_Response_<std::allocator<void> > >)+0x30c>
   23538:      	ldr	x0, [x21]
   2353c:      	adrp	x3, 0x83000 <wujihand_driver::WujiHandDriverNode::set_enabled_callback(std::shared_ptr<wujihand_msgs::srv::SetEnabled_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::SetEnabled_Response_<std::allocator<void> > >)+0x32c>
   23540:      	mov	x4, #17
   23544:      	add	x3, x3, #2040    ; 0x837f8 "Invalid finger_id"
   23548:      	mov	x1, #0
   2354c:      	strb	wzr, [x0], #8
   23550:      	ldr	x2, [x0, #8]
   23554:      	bl	0x58d40 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_replace(unsigned long, unsigned long, char const*, unsigned long)>
   23558:      	adrp	x0, 0xbe000 <wujihand_driver::WujiHandDriverNode::set_enabled_callback(std::shared_ptr<wujihand_msgs::srv::SetEnabled_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::SetEnabled_Response_<std::allocator<void> > >)+0x434>
   2355c:      	ldr	x0, [x0, #3856]
   23560:      	ldr	x2, [sp, #120]
   23564:      	ldr	x1, [x0]
   23568:      	subs	x2, x2, x1
   2356c:      	mov	x1, #0
   23570:      	b.ne	0x23808 <wujihand_driver::WujiHandDriverNode::set_enabled_callback(std::shared_ptr<wujihand_msgs::srv::SetEnabled_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::SetEnabled_Response_<std::allocator<void> > >)+0x478>
   23574:      	mov	x0, x23
   23578:      	ldr	d8, [sp, #224]
   2357c:      	ldp	x29, x30, [sp, #128]
   23580:      	ldp	x19, x20, [sp, #144]
   23584:      	ldp	x21, x22, [sp, #160]
   23588:      	ldp	x23, x24, [sp, #176]
   2358c:      	ldp	x25, x26, [sp, #192]
   23590:      	ldp	x27, x28, [sp, #208]
   23594:      	add	sp, sp, #240
   23598:      	b	0x1d100 <$x+0x520>    ; pthread_mutex_unlock@GLIBC_2.17
   2359c:      	ldr	x0, [x21]
   235a0:      	adrp	x1, 0x83000 <wujihand_driver::WujiHandDriverNode::set_enabled_callback(std::shared_ptr<wujihand_msgs::srv::SetEnabled_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::SetEnabled_Response_<std::allocator<void> > >)+0x390>
   235a4:      	add	x1, x1, #2016    ; 0x837e0 "Invalid joint_id"
   235a8:      	strb	wzr, [x0], #8
   235ac:      	bl	0x22950 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::assign(char const*) (.isra.0)>
   235b0:      	b	0x23558 <wujihand_driver::WujiHandDriverNode::set_enabled_callback(std::shared_ptr<wujihand_msgs::srv::SetEnabled_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::SetEnabled_Response_<std::allocator<void> > >)+0x1c8>
   235b4:      	add	x0, sp, #40
   235b8:      	movi	v8.2s, #0
   235bc:      	str	x0, [sp, #8]
   235c0:      	adrp	x26, 0x30000 <wujihand_driver::WujiHandDriverNode::set_enabled_callback(std::shared_ptr<wujihand_msgs::srv::SetEnabled_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::SetEnabled_Response_<std::allocator<void> > >)+0x264>
   235c4:      	ldr	x0, [x19, #896]
   235c8:      	add	x26, x26, #2720
   235cc:      	mov	x22, #0
   235d0:      	bl	0x45700 <wujihandcpp::device::Hand::finger(int)>
   235d4:      	mov	x2, x0
   235d8:      	mov	x3, x1
   235dc:      	ldr	x0, [sp, #8]
   235e0:      	mov	w1, w22
   235e4:      	stp	x2, x3, [sp, #40]
   235e8:      	bl	0x45670 <wujihandcpp::device::Finger::joint(int)>
   235ec:      	asr	x2, x1, #32
   235f0:      	add	x24, sp, #24
   235f4:      	ldr	x3, [x20]
   235f8:      	add	w2, w2, #11
   235fc:      	mov	x28, x0
   23600:      	mov	x0, x24
   23604:      	str	w2, [sp]
   23608:      	ldrb	w27, [x3, #2]
   2360c:      	str	d8, [sp, #24]
   23610:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   23614:      	ldr	w2, [sp]
   23618:      	mov	x3, #25856
   2361c:      	bfxil	x25, x27, #0, #8
   23620:      	mov	x0, x28
   23624:      	mov	x5, x24
   23628:      	mov	x1, x25
   2362c:      	mov	x4, x26
   23630:      	movk	x3, #7629, lsl #16
   23634:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   23638:      	mov	x0, x24
   2363c:      	bl	0x5a880 <wujihandcpp::device::Latch::wait()>
   23640:      	ldr	x2, [x20]
   23644:      	add	x1, x19, #1760
   23648:      	ldrb	w0, [x2]
   2364c:      	ldrb	w3, [x2, #2]
   23650:      	add	x0, x22, w0, uxtw #2
   23654:      	add	x22, x22, #1    ; 0xbe001 .data.rel.ro
   23658:      	strb	w3, [x1, x0]
   2365c:      	cmp	x22, #4
   23660:      	b.eq	0x23674 <wujihand_driver::WujiHandDriverNode::set_enabled_callback(std::shared_ptr<wujihand_msgs::srv::SetEnabled_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::SetEnabled_Response_<std::allocator<void> > >)+0x2e4>
   23664:      	ldrb	w1, [x2]
   23668:      	ldr	x0, [x19, #896]
   2366c:      	bl	0x45700 <wujihandcpp::device::Hand::finger(int)>
   23670:      	b	0x235d4 <wujihand_driver::WujiHandDriverNode::set_enabled_callback(std::shared_ptr<wujihand_msgs::srv::SetEnabled_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::SetEnabled_Response_<std::allocator<void> > >)+0x244>
   23674:      	ldr	x0, [x21]
   23678:      	mov	w2, #1
   2367c:      	adrp	x3, 0x83000 <wujihand_driver::WujiHandDriverNode::set_enabled_callback(std::shared_ptr<wujihand_msgs::srv::SetEnabled_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::SetEnabled_Response_<std::allocator<void> > >)+0x46c>
   23680:      	mov	x4, #21
   23684:      	add	x3, x3, #1976    ; 0x837b8 "Finger joints updated"
   23688:      	mov	x1, #0
   2368c:      	strb	w2, [x0], #8
   23690:      	ldr	x2, [x0, #8]
   23694:      	bl	0x58d40 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_replace(unsigned long, unsigned long, char const*, unsigned long)>
   23698:      	b	0x23558 <wujihand_driver::WujiHandDriverNode::set_enabled_callback(std::shared_ptr<wujihand_msgs::srv::SetEnabled_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::SetEnabled_Response_<std::allocator<void> > >)+0x1c8>
   2369c:      	ldr	x27, [x19, #896]
   236a0:      	mov	x28, #25856
   236a4:      	ldrb	w0, [x0, #2]
   236a8:      	add	x24, sp, #40
   236ac:      	adrp	x1, 0x30000 <wujihand_driver::WujiHandDriverNode::set_enabled_callback(std::shared_ptr<wujihand_msgs::srv::SetEnabled_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::SetEnabled_Response_<std::allocator<void> > >)+0x350>
   236b0:      	mov	w25, #96
   236b4:      	add	x1, x1, #2992
   236b8:      	movk	x28, #7629, lsl #16
   236bc:      	str	w0, [sp]
   236c0:      	str	x1, [sp, #8]
   236c4:      	str	xzr, [sp, #40]
   236c8:      	sub	w22, w25, #64
   236cc:      	ldr	x0, [sp]
   236d0:      	bfxil	x26, x0, #0, #8
   236d4:      	mov	x0, x24
   236d8:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   236dc:      	ldr	x4, [sp, #8]
   236e0:      	mov	x1, x26
   236e4:      	mov	x5, x24
   236e8:      	mov	x3, x28
   236ec:      	mov	w2, w22
   236f0:      	mov	x0, x27
   236f4:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   236f8:      	add	w22, w22, #16
   236fc:      	cmp	w25, w22
   23700:      	b.ne	0x236cc <wujihand_driver::WujiHandDriverNode::set_enabled_callback(std::shared_ptr<wujihand_msgs::srv::SetEnabled_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::SetEnabled_Response_<std::allocator<void> > >)+0x33c>
   23704:      	add	w25, w25, #64
   23708:      	cmp	w25, #416
   2370c:      	b.ne	0x236c8 <wujihand_driver::WujiHandDriverNode::set_enabled_callback(std::shared_ptr<wujihand_msgs::srv::SetEnabled_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::SetEnabled_Response_<std::allocator<void> > >)+0x338>
   23710:      	mov	x0, x24
   23714:      	bl	0x5a880 <wujihandcpp::device::Latch::wait()>
   23718:      	ldr	x3, [x20]
   2371c:      	mov	w4, #1
   23720:      	adrp	x2, 0x83000 <wujihand_driver::WujiHandDriverNode::set_enabled_callback(std::shared_ptr<wujihand_msgs::srv::SetEnabled_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::SetEnabled_Response_<std::allocator<void> > >)+0x510>
   23724:      	add	x2, x2, #1928    ; 0x83788 "All joints disabled"
   23728:      	adrp	x1, 0x83000 <wujihand_driver::WujiHandDriverNode::reset_error_callback(std::shared_ptr<wujihand_msgs::srv::ResetError_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::ResetError_Response_<std::allocator<void> > >)+0x4>
   2372c:      	add	x1, x1, #1904    ; 0x83770 "All joints enabled"
   23730:      	ldr	b0, [x3, #2]
   23734:      	dup	v0.16b, v0.b[0]
   23738:      	str	s0, [x19, #1776]
   2373c:      	str	q0, [x19, #1760]
   23740:      	ldr	x0, [x21]
   23744:      	strb	w4, [x0], #8
   23748:      	ldrb	w3, [x3, #2]
   2374c:      	cmp	w3, #0
   23750:      	csel	x1, x1, x2, ne
   23754:      	bl	0x22950 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::assign(char const*) (.isra.0)>
   23758:      	b	0x23558 <wujihand_driver::WujiHandDriverNode::set_enabled_callback(std::shared_ptr<wujihand_msgs::srv::SetEnabled_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::SetEnabled_Response_<std::allocator<void> > >)+0x1c8>
   2375c:      	stp	x23, x24, [sp, #176]
   23760:      	bl	0x1ce20 <$x+0x240>    ; __stack_chk_fail@GLIBC_2.17
   23764:      	bl	0x1d180 <$x+0x5a0>    ; std::__throw_system_error(int)@GLIBCXX_3.4.11
   23768:      	cmp	x1, #1
   2376c:      	b.ne	0x23834 <wujihand_driver::WujiHandDriverNode::set_enabled_callback(std::shared_ptr<wujihand_msgs::srv::SetEnabled_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::SetEnabled_Response_<std::allocator<void> > >)+0x4a4>
   23770:      	bl	0x1cf10 <$x+0x330>    ; __cxa_begin_catch@CXXABI_1.3
   23774:      	add	x20, sp, #56
   23778:      	ldr	x2, [x21]
   2377c:      	mov	x19, x0
   23780:      	adrp	x1, 0x83000 <wujihand_driver::WujiHandDriverNode::reset_error_callback(std::shared_ptr<wujihand_msgs::srv::ResetError_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::ResetError_Response_<std::allocator<void> > >)+0x5c>
   23784:      	mov	x0, x20
   23788:      	add	x1, x1, #2064    ; 0x83810 "Error: "
   2378c:      	strb	wzr, [x2]
   23790:      	bl	0x215c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   23794:      	ldr	x1, [x19]
   23798:      	mov	x0, x19
   2379c:      	add	x19, sp, #88
   237a0:      	ldr	x1, [x1, #16]
   237a4:      	blr	x1
   237a8:      	mov	x1, x0
   237ac:      	mov	x8, x19
   237b0:      	mov	x0, x20
   237b4:      	bl	0x5a740 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >&&, char const*)>
   237b8:      	ldr	x0, [x21]
   237bc:      	mov	x1, x19
   237c0:      	add	x0, x0, #8    ; 0xbe008 .data.rel.ro
   237c4:      	bl	0x212c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::operator=(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >&&) (.isra.0)>
   237c8:      	ldr	x0, [sp, #88]
   237cc:      	add	x1, sp, #104
   237d0:      	cmp	x0, x1
   237d4:      	b.ne	0x23838 <wujihand_driver::WujiHandDriverNode::set_enabled_callback(std::shared_ptr<wujihand_msgs::srv::SetEnabled_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::SetEnabled_Response_<std::allocator<void> > >)+0x4a8>
   237d8:      	ldr	x0, [sp, #56]
   237dc:      	add	x1, sp, #72
   237e0:      	cmp	x0, x1
   237e4:      	b.ne	0x23848 <wujihand_driver::WujiHandDriverNode::set_enabled_callback(std::shared_ptr<wujihand_msgs::srv::SetEnabled_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::SetEnabled_Response_<std::allocator<void> > >)+0x4b8>
   237e8:      	bl	0x1da80 <$x+0xea0>    ; __cxa_end_catch@CXXABI_1.3
   237ec:      	adrp	x0, 0xbe000 <wujihand_driver::WujiHandDriverNode::reset_error_callback(std::shared_ptr<wujihand_msgs::srv::ResetError_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::ResetError_Response_<std::allocator<void> > >)+0x1b4>
   237f0:      	ldr	x0, [x0, #3856]
   237f4:      	ldr	x2, [sp, #120]
   237f8:      	ldr	x1, [x0]
   237fc:      	subs	x2, x2, x1
   23800:      	mov	x1, #0
   23804:      	b.eq	0x23858 <wujihand_driver::WujiHandDriverNode::set_enabled_callback(std::shared_ptr<wujihand_msgs::srv::SetEnabled_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::SetEnabled_Response_<std::allocator<void> > >)+0x4c8>
   23808:      	bl	0x1ce20 <$x+0x240>    ; __stack_chk_fail@GLIBC_2.17
   2380c:      	mov	x19, x0
   23810:      	mov	x20, x1
   23814:      	mov	x0, x23
   23818:      	bl	0x1d100 <$x+0x520>    ; pthread_mutex_unlock@GLIBC_2.17
   2381c:      	mov	x0, x19
   23820:      	mov	x1, x20
   23824:      	b	0x23768 <wujihand_driver::WujiHandDriverNode::set_enabled_callback(std::shared_ptr<wujihand_msgs::srv::SetEnabled_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::SetEnabled_Response_<std::allocator<void> > >)+0x3d8>
   23828:      	mov	x19, x0
   2382c:      	bl	0x1da80 <$x+0xea0>    ; __cxa_end_catch@CXXABI_1.3
   23830:      	mov	x0, x19
   23834:      	bl	0x1dbe0 <$x+0x1000>    ; _Unwind_Resume@GCC_3.0
   23838:      	ldr	x1, [sp, #104]
   2383c:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   23840:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   23844:      	b	0x237d8 <wujihand_driver::WujiHandDriverNode::set_enabled_callback(std::shared_ptr<wujihand_msgs::srv::SetEnabled_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::SetEnabled_Response_<std::allocator<void> > >)+0x448>
   23848:      	ldr	x1, [sp, #72]
   2384c:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   23850:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   23854:      	b	0x237e8 <wujihand_driver::WujiHandDriverNode::set_enabled_callback(std::shared_ptr<wujihand_msgs::srv::SetEnabled_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::SetEnabled_Response_<std::allocator<void> > >)+0x458>
   23858:      	ldp	x29, x30, [sp, #128]
   2385c:      	ldp	x19, x20, [sp, #144]
   23860:      	ldp	x21, x22, [sp, #160]
   23864:      	ldp	x23, x24, [sp, #176]
   23868:      	ldp	x25, x26, [sp, #192]
   2386c:      	ldp	x27, x28, [sp, #208]
   23870:      	ldr	d8, [sp, #224]
   23874:      	add	sp, sp, #240
   23878:      	ret
   2387c:      	ldr	x2, [sp, #56]
   23880:      	add	x1, sp, #72
   23884:      	mov	x19, x0
   23888:      	cmp	x2, x1
   2388c:      	b.eq	0x2382c <wujihand_driver::WujiHandDriverNode::set_enabled_callback(std::shared_ptr<wujihand_msgs::srv::SetEnabled_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::SetEnabled_Response_<std::allocator<void> > >)+0x49c>
   23890:      	ldr	x1, [sp, #72]
   23894:      	mov	x0, x2
   23898:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   2389c:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   238a0:      	b	0x2382c <wujihand_driver::WujiHandDriverNode::set_enabled_callback(std::shared_ptr<wujihand_msgs::srv::SetEnabled_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::SetEnabled_Response_<std::allocator<void> > >)+0x49c>

00000000000238a4 <wujihand_driver::WujiHandDriverNode::reset_error_callback(std::shared_ptr<wujihand_msgs::srv::ResetError_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::ResetError_Response_<std::allocator<void> > >)>:
   238a4:      	sub	sp, sp, #240
   238a8:      	adrp	x3, 0xbe000 <wujihand_driver::WujiHandDriverNode::reset_error_callback(std::shared_ptr<wujihand_msgs::srv::ResetError_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::ResetError_Response_<std::allocator<void> > >)+0x270>
   238ac:      	stp	x29, x30, [sp, #128]
   238b0:      	add	x29, sp, #128
   238b4:      	ldr	x3, [x3, #3856]
   238b8:      	stp	x19, x20, [sp, #144]
   238bc:      	mov	x19, x0
   238c0:      	stp	x21, x22, [sp, #160]
   238c4:      	mov	x20, x1
   238c8:      	ldrb	w0, [x0, #2584]
   238cc:      	stp	x23, x24, [sp, #176]
   238d0:      	mov	x21, x2
   238d4:      	stp	x27, x28, [sp, #208]
   238d8:      	str	d8, [sp, #224]
   238dc:      	ldr	x1, [x3]
   238e0:      	str	x1, [sp, #120]
   238e4:      	mov	x1, #0
   238e8:      	cbz	w0, 0x239c0 <wujihand_driver::WujiHandDriverNode::reset_error_callback(std::shared_ptr<wujihand_msgs::srv::ResetError_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::ResetError_Response_<std::allocator<void> > >)+0x11c>
   238ec:      	ldr	x0, [x19, #896]
   238f0:      	cbz	x0, 0x239c0 <wujihand_driver::WujiHandDriverNode::reset_error_callback(std::shared_ptr<wujihand_msgs::srv::ResetError_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::ResetError_Response_<std::allocator<void> > >)+0x11c>
   238f4:      	stp	x25, x26, [sp, #192]
   238f8:      	add	x25, x19, #2728
   238fc:      	mov	x0, x25
   23900:      	bl	0x1cd90 <$x+0x1b0>    ; pthread_mutex_lock@GLIBC_2.17
   23904:      	cbnz	w0, 0x23c04 <wujihand_driver::WujiHandDriverNode::reset_error_callback(std::shared_ptr<wujihand_msgs::srv::ResetError_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::ResetError_Response_<std::allocator<void> > >)+0x360>
   23908:      	ldr	x0, [x20]
   2390c:      	ldrb	w1, [x0]
   23910:      	cmp	w1, #255
   23914:      	b.eq	0x23a1c <wujihand_driver::WujiHandDriverNode::reset_error_callback(std::shared_ptr<wujihand_msgs::srv::ResetError_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::ResetError_Response_<std::allocator<void> > >)+0x178>
   23918:      	cmp	w1, #4
   2391c:      	b.hi	0x23a28 <wujihand_driver::WujiHandDriverNode::reset_error_callback(std::shared_ptr<wujihand_msgs::srv::ResetError_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::ResetError_Response_<std::allocator<void> > >)+0x184>
   23920:      	ldrb	w0, [x0, #1]
   23924:      	cmp	w0, #255
   23928:      	b.eq	0x23ab0 <wujihand_driver::WujiHandDriverNode::reset_error_callback(std::shared_ptr<wujihand_msgs::srv::ResetError_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::ResetError_Response_<std::allocator<void> > >)+0x20c>
   2392c:      	cmp	w0, #3
   23930:      	b.hi	0x23a8c <wujihand_driver::WujiHandDriverNode::reset_error_callback(std::shared_ptr<wujihand_msgs::srv::ResetError_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::ResetError_Response_<std::allocator<void> > >)+0x1e8>
   23934:      	ldr	x0, [x19, #896]
   23938:      	bl	0x45700 <wujihandcpp::device::Hand::finger(int)>
   2393c:      	stp	x0, x1, [sp, #40]
   23940:      	add	x0, sp, #40
   23944:      	ldr	x1, [x20]
   23948:      	ldrb	w1, [x1, #1]
   2394c:      	bl	0x45670 <wujihandcpp::device::Finger::joint(int)>
   23950:      	add	x20, sp, #32
   23954:      	asr	x19, x1, #32
   23958:      	mov	x22, x0
   2395c:      	mov	x0, x20
   23960:      	str	xzr, [sp, #32]
   23964:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   23968:      	add	w19, w19, #9
   2396c:      	mov	x3, #25856
   23970:      	adrp	x4, 0x30000 <wujihand_driver::WujiHandDriverNode::reset_error_callback(std::shared_ptr<wujihand_msgs::srv::ResetError_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::ResetError_Response_<std::allocator<void> > >)+0x100>
   23974:      	mov	w2, w19
   23978:      	mov	x0, x22
   2397c:      	mov	x5, x20
   23980:      	add	x4, x4, #3152
   23984:      	movk	x3, #7629, lsl #16
   23988:      	mov	x1, #1
   2398c:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   23990:      	mov	x0, x20
   23994:      	bl	0x5a880 <wujihandcpp::device::Latch::wait()>
   23998:      	ldr	x0, [x21]
   2399c:      	mov	w2, #1
   239a0:      	adrp	x3, 0x83000 <wujihand_driver::WujiHandDriverNode::reset_error_callback(std::shared_ptr<wujihand_msgs::srv::ResetError_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::ResetError_Response_<std::allocator<void> > >)+0x27c>
   239a4:      	mov	x4, #17
   239a8:      	add	x3, x3, #2120    ; 0x83848 "Joint error reset"
   239ac:      	mov	x1, #0
   239b0:      	strb	w2, [x0], #8
   239b4:      	ldr	x2, [x0, #8]
   239b8:      	bl	0x58d40 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_replace(unsigned long, unsigned long, char const*, unsigned long)>
   239bc:      	b	0x23a48 <wujihand_driver::WujiHandDriverNode::reset_error_callback(std::shared_ptr<wujihand_msgs::srv::ResetError_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::ResetError_Response_<std::allocator<void> > >)+0x1a4>
   239c0:      	ldr	x0, [x21]
   239c4:      	adrp	x1, 0xbe000 <wujihand_driver::WujiHandDriverNode::reset_error_callback(std::shared_ptr<wujihand_msgs::srv::ResetError_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::ResetError_Response_<std::allocator<void> > >)+0x38c>
   239c8:      	ldr	x1, [x1, #3856]
   239cc:      	strb	wzr, [x0]
   239d0:      	ldr	x3, [sp, #120]
   239d4:      	ldr	x2, [x1]
   239d8:      	subs	x3, x3, x2
   239dc:      	mov	x2, #0
   239e0:      	b.ne	0x23bfc <wujihand_driver::WujiHandDriverNode::reset_error_callback(std::shared_ptr<wujihand_msgs::srv::ResetError_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::ResetError_Response_<std::allocator<void> > >)+0x358>
   239e4:      	ldp	x29, x30, [sp, #128]
   239e8:      	add	x0, x0, #8    ; 0xbe008 .data.rel.ro
   239ec:      	ldp	x19, x20, [sp, #144]
   239f0:      	adrp	x3, 0x83000 <wujihand_driver::WujiHandDriverNode::reset_error_callback(std::shared_ptr<wujihand_msgs::srv::ResetError_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::ResetError_Response_<std::allocator<void> > >)+0x2cc>
   239f4:      	ldp	x21, x22, [sp, #160]
   239f8:      	add	x3, x3, #1952    ; 0x837a0 "Hardware not connected"
   239fc:      	ldp	x23, x24, [sp, #176]
   23a00:      	mov	x4, #22
   23a04:      	ldp	x27, x28, [sp, #208]
   23a08:      	mov	x1, #0
   23a0c:      	ldr	x2, [x0, #8]
   23a10:      	ldr	d8, [sp, #224]
   23a14:      	add	sp, sp, #240
   23a18:      	b	0x58d40 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_replace(unsigned long, unsigned long, char const*, unsigned long)>
   23a1c:      	ldrb	w0, [x0, #1]
   23a20:      	cmp	w0, #255
   23a24:      	b.eq	0x23b78 <wujihand_driver::WujiHandDriverNode::reset_error_callback(std::shared_ptr<wujihand_msgs::srv::ResetError_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::ResetError_Response_<std::allocator<void> > >)+0x2d4>
   23a28:      	ldr	x0, [x21]
   23a2c:      	adrp	x3, 0x83000 <wujihand_driver::WujiHandDriverNode::reset_error_callback(std::shared_ptr<wujihand_msgs::srv::ResetError_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::ResetError_Response_<std::allocator<void> > >)+0x308>
   23a30:      	mov	x4, #17
   23a34:      	add	x3, x3, #2040    ; 0x837f8 "Invalid finger_id"
   23a38:      	mov	x1, #0
   23a3c:      	strb	wzr, [x0], #8
   23a40:      	ldr	x2, [x0, #8]
   23a44:      	bl	0x58d40 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_replace(unsigned long, unsigned long, char const*, unsigned long)>
   23a48:      	adrp	x0, 0xbe000 <wujihand_driver::WujiHandDriverNode::reset_error_callback(std::shared_ptr<wujihand_msgs::srv::ResetError_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::ResetError_Response_<std::allocator<void> > >)+0x410>
   23a4c:      	ldr	x0, [x0, #3856]
   23a50:      	ldr	x2, [sp, #120]
   23a54:      	ldr	x1, [x0]
   23a58:      	subs	x2, x2, x1
   23a5c:      	mov	x1, #0
   23a60:      	b.ne	0x23ca8 <wujihand_driver::WujiHandDriverNode::reset_error_callback(std::shared_ptr<wujihand_msgs::srv::ResetError_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::ResetError_Response_<std::allocator<void> > >)+0x404>
   23a64:      	mov	x0, x25
   23a68:      	ldr	d8, [sp, #224]
   23a6c:      	ldp	x29, x30, [sp, #128]
   23a70:      	ldp	x19, x20, [sp, #144]
   23a74:      	ldp	x21, x22, [sp, #160]
   23a78:      	ldp	x23, x24, [sp, #176]
   23a7c:      	ldp	x25, x26, [sp, #192]
   23a80:      	ldp	x27, x28, [sp, #208]
   23a84:      	add	sp, sp, #240
   23a88:      	b	0x1d100 <$x+0x520>    ; pthread_mutex_unlock@GLIBC_2.17
   23a8c:      	ldr	x0, [x21]
   23a90:      	adrp	x3, 0x83000 <wujihand_driver::WujiHandDriverNode::reset_error_callback(std::shared_ptr<wujihand_msgs::srv::ResetError_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::ResetError_Response_<std::allocator<void> > >)+0x36c>
   23a94:      	mov	x4, #16
   23a98:      	add	x3, x3, #2016    ; 0x837e0 "Invalid joint_id"
   23a9c:      	mov	x1, #0
   23aa0:      	strb	wzr, [x0], #8
   23aa4:      	ldr	x2, [x0, #8]
   23aa8:      	bl	0x58d40 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_replace(unsigned long, unsigned long, char const*, unsigned long)>
   23aac:      	b	0x23a48 <wujihand_driver::WujiHandDriverNode::reset_error_callback(std::shared_ptr<wujihand_msgs::srv::ResetError_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::ResetError_Response_<std::allocator<void> > >)+0x1a4>
   23ab0:      	add	x0, sp, #40
   23ab4:      	movi	v8.2s, #0
   23ab8:      	str	x0, [sp, #8]
   23abc:      	mov	x28, #25856
   23ac0:      	ldr	x0, [x19, #896]
   23ac4:      	adrp	x26, 0x30000 <wujihand_driver::WujiHandDriverNode::reset_error_callback(std::shared_ptr<wujihand_msgs::srv::ResetError_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::ResetError_Response_<std::allocator<void> > >)+0x254>
   23ac8:      	mov	x23, #0
   23acc:      	add	x26, x26, #3152
   23ad0:      	movk	x28, #7629, lsl #16
   23ad4:      	bl	0x45700 <wujihandcpp::device::Hand::finger(int)>
   23ad8:      	mov	x2, x0
   23adc:      	mov	x3, x1
   23ae0:      	ldr	x0, [sp, #8]
   23ae4:      	mov	w1, w23
   23ae8:      	stp	x2, x3, [sp, #40]
   23aec:      	bl	0x45670 <wujihandcpp::device::Finger::joint(int)>
   23af0:      	asr	x22, x1, #32
   23af4:      	add	x24, sp, #24
   23af8:      	mov	x27, x0
   23afc:      	add	w22, w22, #9
   23b00:      	mov	x0, x24
   23b04:      	str	d8, [sp, #24]
   23b08:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   23b0c:      	mov	x5, x24
   23b10:      	mov	x4, x26
   23b14:      	mov	x3, x28
   23b18:      	mov	w2, w22
   23b1c:      	mov	x0, x27
   23b20:      	mov	x1, #1
   23b24:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   23b28:      	mov	x0, x24
   23b2c:      	bl	0x5a880 <wujihandcpp::device::Latch::wait()>
   23b30:      	add	x23, x23, #1
   23b34:      	cmp	x23, #4
   23b38:      	b.eq	0x23b50 <wujihand_driver::WujiHandDriverNode::reset_error_callback(std::shared_ptr<wujihand_msgs::srv::ResetError_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::ResetError_Response_<std::allocator<void> > >)+0x2ac>
   23b3c:      	ldr	x0, [x20]
   23b40:      	ldrb	w1, [x0]
   23b44:      	ldr	x0, [x19, #896]
   23b48:      	bl	0x45700 <wujihandcpp::device::Hand::finger(int)>
   23b4c:      	b	0x23ad8 <wujihand_driver::WujiHandDriverNode::reset_error_callback(std::shared_ptr<wujihand_msgs::srv::ResetError_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::ResetError_Response_<std::allocator<void> > >)+0x234>
   23b50:      	ldr	x0, [x21]
   23b54:      	mov	w2, #1
   23b58:      	adrp	x3, 0x83000 <wujihand_driver::WujiHandDriverNode::reset_error_callback(std::shared_ptr<wujihand_msgs::srv::ResetError_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::ResetError_Response_<std::allocator<void> > >)+0x434>
   23b5c:      	mov	x4, #19
   23b60:      	add	x3, x3, #2096    ; 0x83830 "Finger errors reset"
   23b64:      	mov	x1, #0
   23b68:      	strb	w2, [x0], #8
   23b6c:      	ldr	x2, [x0, #8]
   23b70:      	bl	0x58d40 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_replace(unsigned long, unsigned long, char const*, unsigned long)>
   23b74:      	b	0x23a48 <wujihand_driver::WujiHandDriverNode::reset_error_callback(std::shared_ptr<wujihand_msgs::srv::ResetError_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::ResetError_Response_<std::allocator<void> > >)+0x1a4>
   23b78:      	ldr	x24, [x19, #896]
   23b7c:      	adrp	x23, 0x30000 <wujihand_driver::WujiHandDriverNode::reset_error_callback(std::shared_ptr<wujihand_msgs::srv::ResetError_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::ResetError_Response_<std::allocator<void> > >)+0x30c>
   23b80:      	mov	x26, #25856
   23b84:      	add	x20, sp, #40
   23b88:      	add	x23, x23, #3136
   23b8c:      	mov	w22, #94
   23b90:      	movk	x26, #7629, lsl #16
   23b94:      	str	xzr, [sp, #40]
   23b98:      	sub	w19, w22, #64
   23b9c:      	mov	x0, x20
   23ba0:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   23ba4:      	mov	x5, x20
   23ba8:      	mov	x4, x23
   23bac:      	mov	x3, x26
   23bb0:      	mov	w2, w19
   23bb4:      	mov	x0, x24
   23bb8:      	mov	x1, #1
   23bbc:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   23bc0:      	add	w19, w19, #16
   23bc4:      	cmp	w19, w22
   23bc8:      	b.ne	0x23b9c <wujihand_driver::WujiHandDriverNode::reset_error_callback(std::shared_ptr<wujihand_msgs::srv::ResetError_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::ResetError_Response_<std::allocator<void> > >)+0x2f8>
   23bcc:      	add	w22, w19, #64
   23bd0:      	cmp	w19, #350
   23bd4:      	b.ne	0x23b98 <wujihand_driver::WujiHandDriverNode::reset_error_callback(std::shared_ptr<wujihand_msgs::srv::ResetError_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::ResetError_Response_<std::allocator<void> > >)+0x2f4>
   23bd8:      	mov	x0, x20
   23bdc:      	bl	0x5a880 <wujihandcpp::device::Latch::wait()>
   23be0:      	ldr	x0, [x21]
   23be4:      	mov	w2, #1
   23be8:      	adrp	x1, 0x83000 <wujihand_driver::WujiHandDriverNode::read_position_array_parameter(rclcpp::Node&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x24>
   23bec:      	add	x1, x1, #2072    ; 0x83818 "All errors reset"
   23bf0:      	strb	w2, [x0], #8
   23bf4:      	bl	0x22950 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::assign(char const*) (.isra.0)>
   23bf8:      	b	0x23a48 <wujihand_driver::WujiHandDriverNode::reset_error_callback(std::shared_ptr<wujihand_msgs::srv::ResetError_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::ResetError_Response_<std::allocator<void> > >)+0x1a4>
   23bfc:      	stp	x25, x26, [sp, #192]
   23c00:      	bl	0x1ce20 <$x+0x240>    ; __stack_chk_fail@GLIBC_2.17
   23c04:      	bl	0x1d180 <$x+0x5a0>    ; std::__throw_system_error(int)@GLIBCXX_3.4.11
   23c08:      	cmp	x1, #1
   23c0c:      	b.ne	0x23cd4 <wujihand_driver::WujiHandDriverNode::reset_error_callback(std::shared_ptr<wujihand_msgs::srv::ResetError_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::ResetError_Response_<std::allocator<void> > >)+0x430>
   23c10:      	bl	0x1cf10 <$x+0x330>    ; __cxa_begin_catch@CXXABI_1.3
   23c14:      	add	x20, sp, #56
   23c18:      	ldr	x2, [x21]
   23c1c:      	mov	x19, x0
   23c20:      	adrp	x1, 0x83000 <wujihand_driver::WujiHandDriverNode::read_position_array_parameter(rclcpp::Node&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x5c>
   23c24:      	mov	x0, x20
   23c28:      	add	x1, x1, #2064    ; 0x83810 "Error: "
   23c2c:      	strb	wzr, [x2]
   23c30:      	bl	0x215c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   23c34:      	ldr	x1, [x19]
   23c38:      	mov	x0, x19
   23c3c:      	add	x19, sp, #88
   23c40:      	ldr	x1, [x1, #16]
   23c44:      	blr	x1
   23c48:      	mov	x1, x0
   23c4c:      	mov	x8, x19
   23c50:      	mov	x0, x20
   23c54:      	bl	0x5a740 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >&&, char const*)>
   23c58:      	ldr	x0, [x21]
   23c5c:      	mov	x1, x19
   23c60:      	add	x0, x0, #8    ; 0xbe008 .data.rel.ro
   23c64:      	bl	0x212c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::operator=(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >&&) (.isra.0)>
   23c68:      	ldr	x0, [sp, #88]
   23c6c:      	add	x1, sp, #104
   23c70:      	cmp	x0, x1
   23c74:      	b.ne	0x23cd8 <wujihand_driver::WujiHandDriverNode::reset_error_callback(std::shared_ptr<wujihand_msgs::srv::ResetError_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::ResetError_Response_<std::allocator<void> > >)+0x434>
   23c78:      	ldr	x0, [sp, #56]
   23c7c:      	add	x1, sp, #72
   23c80:      	cmp	x0, x1
   23c84:      	b.ne	0x23ce8 <wujihand_driver::WujiHandDriverNode::reset_error_callback(std::shared_ptr<wujihand_msgs::srv::ResetError_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::ResetError_Response_<std::allocator<void> > >)+0x444>
   23c88:      	bl	0x1da80 <$x+0xea0>    ; __cxa_end_catch@CXXABI_1.3
   23c8c:      	adrp	x0, 0xbe000 <wujihand_driver::WujiHandDriverNode::read_position_array_parameter(rclcpp::Node&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x1b4>
   23c90:      	ldr	x0, [x0, #3856]
   23c94:      	ldr	x2, [sp, #120]
   23c98:      	ldr	x1, [x0]
   23c9c:      	subs	x2, x2, x1
   23ca0:      	mov	x1, #0
   23ca4:      	b.eq	0x23cf8 <wujihand_driver::WujiHandDriverNode::reset_error_callback(std::shared_ptr<wujihand_msgs::srv::ResetError_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::ResetError_Response_<std::allocator<void> > >)+0x454>
   23ca8:      	bl	0x1ce20 <$x+0x240>    ; __stack_chk_fail@GLIBC_2.17
   23cac:      	mov	x19, x0
   23cb0:      	mov	x20, x1
   23cb4:      	mov	x0, x25
   23cb8:      	bl	0x1d100 <$x+0x520>    ; pthread_mutex_unlock@GLIBC_2.17
   23cbc:      	mov	x0, x19
   23cc0:      	mov	x1, x20
   23cc4:      	b	0x23c08 <wujihand_driver::WujiHandDriverNode::reset_error_callback(std::shared_ptr<wujihand_msgs::srv::ResetError_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::ResetError_Response_<std::allocator<void> > >)+0x364>
   23cc8:      	mov	x19, x0
   23ccc:      	bl	0x1da80 <$x+0xea0>    ; __cxa_end_catch@CXXABI_1.3
   23cd0:      	mov	x0, x19
   23cd4:      	bl	0x1dbe0 <$x+0x1000>    ; _Unwind_Resume@GCC_3.0
   23cd8:      	ldr	x1, [sp, #104]
   23cdc:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   23ce0:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   23ce4:      	b	0x23c78 <wujihand_driver::WujiHandDriverNode::reset_error_callback(std::shared_ptr<wujihand_msgs::srv::ResetError_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::ResetError_Response_<std::allocator<void> > >)+0x3d4>
   23ce8:      	ldr	x1, [sp, #72]
   23cec:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   23cf0:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   23cf4:      	b	0x23c88 <wujihand_driver::WujiHandDriverNode::reset_error_callback(std::shared_ptr<wujihand_msgs::srv::ResetError_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::ResetError_Response_<std::allocator<void> > >)+0x3e4>
   23cf8:      	ldp	x29, x30, [sp, #128]
   23cfc:      	ldp	x19, x20, [sp, #144]
   23d00:      	ldp	x21, x22, [sp, #160]
   23d04:      	ldp	x23, x24, [sp, #176]
   23d08:      	ldp	x25, x26, [sp, #192]
   23d0c:      	ldp	x27, x28, [sp, #208]
   23d10:      	ldr	d8, [sp, #224]
   23d14:      	add	sp, sp, #240
   23d18:      	ret
   23d1c:      	ldr	x2, [sp, #56]
   23d20:      	add	x1, sp, #72
   23d24:      	mov	x19, x0
   23d28:      	cmp	x2, x1
   23d2c:      	b.eq	0x23ccc <wujihand_driver::WujiHandDriverNode::reset_error_callback(std::shared_ptr<wujihand_msgs::srv::ResetError_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::ResetError_Response_<std::allocator<void> > >)+0x428>
   23d30:      	ldr	x1, [sp, #72]
   23d34:      	mov	x0, x2
   23d38:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   23d3c:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   23d40:      	b	0x23ccc <wujihand_driver::WujiHandDriverNode::reset_error_callback(std::shared_ptr<wujihand_msgs::srv::ResetError_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::ResetError_Response_<std::allocator<void> > >)+0x428>

0000000000023d44 <wujihand_driver::WujiHandDriverNode::read_position_array_parameter(rclcpp::Node&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>:
   23d44:      	sub	sp, sp, #320
