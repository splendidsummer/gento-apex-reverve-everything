# (anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) [clone .isra.0]

root/opt/kernelmind/apex_tool/install/lib/apex_can_bridge/apex_can_bridge_node:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000018b80 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)>:
   18b80:	stp    x29, x30, [sp, #-80]!
   18b84:	mov    x13, #4144
   18b88:	mov    x29, sp
   18b8c:	stp    x19, x20, [sp, #16]
   18b90:	sub    sp, sp, x13
   18b94:	str    xzr, [sp, #1024]
   18b98:	adrp   x2, 0x68000
   18b9c:	mov    x19, x0
   18ba0:	ldr    w0, [x0, #200]
   18ba4:	ldr    x2, [x2, #3864]	// GOT 0x68f18 -> __stack_chk_guard
   18ba8:	mov    x20, x1
   18bac:	ldr    x1, [x2]
   18bb0:	str    x1, [sp, #4136]
   18bb4:	mov    x1, #0
   18bb8:	tbnz   w0, #31, 0x18c70 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0xf0>
   18bbc:	ldr    w0, [x20, #40]
   18bc0:	str    x21, [sp, #4176]
   18bc4:	str    x22, [sp, #4184]
   18bc8:	and    w21, w0, #0x1fffffff
   18bcc:	str    x23, [sp, #4192]
   18bd0:	str    x24, [sp, #4200]
   18bd4:	ldrb   w1, [x20, #47]
   18bd8:	cmp    w1, #8
   18bdc:	b.hi   0x18c00 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x80>
   18be0:	ldrb   w1, [x20, #45]
   18be4:	cbnz   w1, 0x18d54 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x1d4>
   18be8:	tst    w0, #0x1ffff800
   18bec:	b.ne   0x18c00 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x80>
   18bf0:	ldr    w0, [x19, #100]
   18bf4:	cmp    w0, #2
   18bf8:	b.eq   0x18d64 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x1e4>
   18bfc:	cbz    w0, 0x18d64 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x1e4>
   18c00:	adrp   x0, 0x68000
   18c04:	ldr    x23, [x19, #16]
   18c08:	ldr    x0, [x0, #3856]	// GOT 0x68f10 -> g_rcutils_logging_initialized
   18c0c:	ldrb   w0, [x0]
   18c10:	cbz    w0, 0x1902c <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x4ac>
   18c14:	ldr    x0, [x19]
   18c18:	cbz    x0, 0x18c20 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0xa0>
   18c1c:	ldr    x0, [x0]
   18c20:	mov    w1, #30
   18c24:	bl     0x130d0 <rcutils_logging_logger_is_enabled_for@plt>
   18c28:	tst    w0, #0xff
   18c2c:	b.ne   0x18e34 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x2b4>
   18c30:	ldr    x21, [sp, #4176]
   18c34:	ldr    x22, [sp, #4184]
   18c38:	ldr    x23, [sp, #4192]
   18c3c:	ldr    x24, [sp, #4200]
   18c40:	adrp   x0, 0x68000
   18c44:	ldr    x0, [x0, #3864]	// GOT 0x68f18 -> __stack_chk_guard
   18c48:	ldr    x2, [sp, #4136]
   18c4c:	ldr    x1, [x0]
   18c50:	subs   x2, x2, x1
   18c54:	mov    x1, #0
   18c58:	b.ne   0x19320 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x7a0>
   18c5c:	mov    x13, #4144
   18c60:	add    sp, sp, x13
   18c64:	ldp    x19, x20, [sp, #16]
   18c68:	ldp    x29, x30, [sp], #80
   18c6c:      	ret
   18c70:	adrp   x0, 0x68000
   18c74:	ldr    x20, [x19, #16]
   18c78:	ldr    x0, [x0, #3856]	// GOT 0x68f10 -> g_rcutils_logging_initialized
   18c7c:	ldrb   w0, [x0]
   18c80:	cbz    w0, 0x19170 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x5f0>
   18c84:	ldr    x0, [x19]
   18c88:	cbz    x0, 0x18c90 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x110>
   18c8c:	ldr    x0, [x0]
   18c90:	mov    w1, #40
   18c94:	bl     0x130d0 <rcutils_logging_logger_is_enabled_for@plt>
   18c98:	tst    w0, #0xff
   18c9c:	b.eq   0x18c40 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0xc0>
   18ca0:	str    x22, [sp, #4184]
   18ca4:	mov    x22, sp
   18ca8:	mov    x0, x20
   18cac:	mov    x8, x22
   18cb0:	str    x21, [sp, #4176]
   18cb4:	bl     0x130b0 <rclcpp::Clock::now()@plt>
   18cb8:	mov    x0, x22
   18cbc:	bl     0x12f20 <rclcpp::Time::nanoseconds() const@plt>
   18cc0:	mov    x20, x0
   18cc4:	mov    x0, x22
   18cc8:	bl     0x13240 <rclcpp::Time::~Time()@plt>
   18ccc:	adrp   x1, 0x69000
   18cd0:	add    x0, x1, #880	// 0x69370 .bss
   18cd4:	mov    x2, #37888
   18cd8:	movk   x2, #30517, lsl #16
   18cdc:	ldr    x0, [x0, #8]
   18ce0:	add    x0, x0, x2
   18ce4:	cmp    x0, x20
   18ce8:	b.gt   0x1920c <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x68c>
   18cec:	add    x1, x1, #880	// 0x69370 .bss
   18cf0:	ldr    x2, [x19]
   18cf4:	str    x20, [x1, #8]
   18cf8:	cbz    x2, 0x18d00 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x180>
   18cfc:	ldr    x2, [x2]
   18d00:	adrp   x0, 0x68000
   18d04:	ldr    x0, [x0, #3864]	// GOT 0x68f18 -> __stack_chk_guard
   18d08:	ldr    x3, [sp, #4136]
   18d0c:	ldr    x1, [x0]
   18d10:	subs   x3, x3, x1
   18d14:	mov    x1, #0
   18d18:	b.ne   0x19328 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x7a8>
   18d1c:	mov    x13, #4144
   18d20:	adrp   x0, 0x69000
   18d24:	ldr    x4, [x19, #32]
   18d28:	add    x0, x0, #472	// 0x691d8 .data
   18d2c:	ldr    x21, [sp, #4176]
   18d30:	add    x0, x0, #168
   18d34:	ldr    x22, [sp, #4184]
   18d38:	add    sp, sp, x13
   18d3c:	adrp   x3, 0x44000
   18d40:	mov    w1, #40
   18d44:	add    x3, x3, #1672	// 0x44688 "%s is not open"
   18d48:	ldp    x19, x20, [sp, #16]
   18d4c:	ldp    x29, x30, [sp], #80
   18d50:	b      0x13220 <rcutils_log@plt>
   18d54:	ldr    w0, [x19, #100]
   18d58:	sub    w0, w0, #1
   18d5c:	cmp    w0, #1
   18d60:	b.hi   0x18c00 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x80>
   18d64:	mov    w1, w21
   18d68:	add    x0, x19, #120
   18d6c:	bl     0x152c0 <(anonymous namespace)::contains_id(std::vector<unsigned int, std::allocator<unsigned int> > const&, unsigned int)>
   18d70:	tst    w0, #0xff
   18d74:	b.eq   0x18c00 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x80>
   18d78:	add    x23, x19, #216
   18d7c:	mov    x0, x23
   18d80:	bl     0x12c10 <pthread_mutex_lock@plt>
   18d84:	cbnz   w0, 0x19338 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x7b8>
   18d88:	ldrb   w3, [x20, #44]
   18d8c:	add    x1, x20, #48
   18d90:	ldrb   w0, [x20, #45]
   18d94:	ldr    w4, [x19, #96]
   18d98:	lsl    w3, w3, #30
   18d9c:	ldrb   w2, [x20, #47]
   18da0:	orr    w0, w3, w0, lsl #31
   18da4:	orr    w0, w0, w21
   18da8:	cmp    w4, #1
   18dac:	b.eq   0x18f10 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x390>
   18db0:	stp    xzr, xzr, [sp, #24]
   18db4:	add    x20, sp, #24
   18db8:	str    w0, [sp, #24]
   18dbc:	strb   w2, [sp, #28]
   18dc0:	cbz    w2, 0x18dd0 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x250>
   18dc4:	and    x2, x2, #0xff
   18dc8:	add    x0, x20, #8
   18dcc:	bl     0x12af0 <memcpy@plt>
   18dd0:	ldr    w0, [x19, #200]
   18dd4:	mov    x1, x20
   18dd8:	mov    x2, #16
   18ddc:	bl     0x13580 <write@plt>
   18de0:	cmp    x0, #16
   18de4:	b.eq   0x18e18 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x298>
   18de8:	adrp   x0, 0x68000
   18dec:	ldr    x21, [x19, #16]
   18df0:	ldr    x0, [x0, #3856]	// GOT 0x68f10 -> g_rcutils_logging_initialized
   18df4:	ldrb   w0, [x0]
   18df8:	cbz    w0, 0x19218 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x698>
   18dfc:	ldr    x0, [x19]
   18e00:	cbz    x0, 0x18e08 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x288>
   18e04:	ldr    x0, [x0]
   18e08:	mov    w1, #40
   18e0c:	bl     0x130d0 <rcutils_logging_logger_is_enabled_for@plt>
   18e10:	tst    w0, #0xff
   18e14:	b.ne   0x190b0 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x530>
   18e18:	mov    x0, x23
   18e1c:	bl     0x12e70 <pthread_mutex_unlock@plt>
   18e20:	ldr    x21, [sp, #4176]
   18e24:	ldr    x22, [sp, #4184]
   18e28:	ldr    x23, [sp, #4192]
   18e2c:	ldr    x24, [sp, #4200]
   18e30:	b      0x18c40 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0xc0>
   18e34:	mov    x22, sp
   18e38:	mov    x0, x23
   18e3c:	mov    x8, x22
   18e40:	bl     0x130b0 <rclcpp::Clock::now()@plt>
   18e44:	mov    x0, x22
   18e48:	bl     0x12f20 <rclcpp::Time::nanoseconds() const@plt>
   18e4c:	mov    x1, x0
   18e50:	mov    x0, x22
   18e54:	mov    x22, x1
   18e58:	bl     0x13240 <rclcpp::Time::~Time()@plt>
   18e5c:	adrp   x1, 0x69000
   18e60:	add    x0, x1, #880	// 0x69370 .bss
   18e64:	mov    x2, #37888
   18e68:	movk   x2, #30517, lsl #16
   18e6c:	ldr    x0, [x0, #16]
   18e70:	add    x0, x0, x2
   18e74:	cmp    x0, x22
   18e78:	b.gt   0x18c30 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0xb0>
   18e7c:	add    x1, x1, #880	// 0x69370 .bss
   18e80:	ldr    x2, [x19]
   18e84:	str    x22, [x1, #16]
   18e88:	cbz    x2, 0x18e90 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x310>
   18e8c:	ldr    x2, [x2]
   18e90:	adrp   x0, 0x68000
   18e94:	ldrb   w3, [x20, #45]
   18e98:	adrp   x1, 0x44000
   18e9c:	ldr    x0, [x0, #3864]	// GOT 0x68f18 -> __stack_chk_guard
   18ea0:	cmp    w3, #0
   18ea4:	add    x1, x1, #1320	// 0x44528 "false"
   18ea8:	adrp   x7, 0x44000
   18eac:	add    x7, x7, #1312	// 0x44520 "true"
   18eb0:	ldrb   w6, [x20, #47]
   18eb4:	csel   x7, x7, x1, ne
   18eb8:	ldr    x3, [sp, #4136]
   18ebc:	ldr    x1, [x0]
   18ec0:	subs   x3, x3, x1
   18ec4:	mov    x1, #0
   18ec8:	ldr    x4, [x19, #32]
   18ecc:	b.ne   0x19330 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x7b0>
   18ed0:	mov    w5, w21
   18ed4:	mov    x13, #4144
   18ed8:	ldr    x21, [sp, #4176]
   18edc:	adrp   x0, 0x69000
   18ee0:	ldr    x22, [sp, #4184]
   18ee4:	add    x0, x0, #472	// 0x691d8 .data
   18ee8:	ldr    x23, [sp, #4192]
   18eec:	add    x0, x0, #192
   18ef0:	ldr    x24, [sp, #4200]
   18ef4:	add    sp, sp, x13
   18ef8:	adrp   x3, 0x44000
   18efc:	mov    w1, #30
   18f00:	add    x3, x3, #1888	// 0x44760 "%s TX frame rejected: id=0x%X dlc=%u extended=%s"
   18f04:	ldp    x19, x20, [sp, #16]
   18f08:	ldp    x29, x30, [sp], #80
   18f0c:	b      0x13220 <rcutils_log@plt>
   18f10:	movi   v0.4s, #0
   18f14:	add    x20, sp, #3112
   18f18:	str    xzr, [x20, #64]
   18f1c:	stp    q0, q0, [x20]
   18f20:	stp    q0, q0, [x20, #32]
   18f24:	str    w0, [sp, #3112]
   18f28:	strb   w2, [sp, #3116]
   18f2c:	strb   w4, [sp, #3117]
   18f30:	cbnz   w2, 0x19160 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x5e0>
   18f34:	ldr    w0, [x19, #200]
   18f38:	mov    x1, x20
   18f3c:	mov    x2, #72
   18f40:	bl     0x13580 <write@plt>
   18f44:	cmp    x0, #72
   18f48:	b.eq   0x18e18 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x298>
   18f4c:	adrp   x0, 0x68000
   18f50:	ldr    x20, [x19, #16]
   18f54:	ldr    x0, [x0, #3856]	// GOT 0x68f10 -> g_rcutils_logging_initialized
   18f58:	ldrb   w0, [x0]
   18f5c:	cbz    w0, 0x1929c <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x71c>
   18f60:	ldr    x0, [x19]
   18f64:	cbz    x0, 0x18f6c <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x3ec>
   18f68:	ldr    x0, [x0]
   18f6c:	mov    w1, #40
   18f70:	bl     0x130d0 <rcutils_logging_logger_is_enabled_for@plt>
   18f74:	tst    w0, #0xff
   18f78:	b.eq   0x18e18 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x298>
   18f7c:	mov    x22, sp
   18f80:	mov    x0, x20
   18f84:	mov    x8, x22
   18f88:	bl     0x130b0 <rclcpp::Clock::now()@plt>
   18f8c:	mov    x0, x22
   18f90:	bl     0x12f20 <rclcpp::Time::nanoseconds() const@plt>
   18f94:	mov    x20, x0
   18f98:	mov    x0, x22
   18f9c:	bl     0x13240 <rclcpp::Time::~Time()@plt>
   18fa0:	adrp   x1, 0x69000
   18fa4:	add    x0, x1, #880	// 0x69370 .bss
   18fa8:	mov    x2, #37888
   18fac:	movk   x2, #30517, lsl #16
   18fb0:	ldr    x0, [x0, #24]
   18fb4:	add    x0, x0, x2
   18fb8:	cmp    x0, x20
   18fbc:	b.gt   0x18e18 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x298>
   18fc0:	add    x1, x1, #880	// 0x69370 .bss
   18fc4:	ldr    x21, [x19]
   18fc8:	str    x20, [x1, #24]
   18fcc:	cbz    x21, 0x18fd4 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x454>
   18fd0:	ldr    x21, [x21]
   18fd4:	adrp   x0, 0x44000
   18fd8:	add    x1, x19, #64
   18fdc:	add    x8, sp, #2088
   18fe0:	add    x0, x0, #2080	// 0x44820 "CAN TX"
   18fe4:	bl     0x157d4 <(anonymous namespace)::errno_text(char const*, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   18fe8:	ldr    x4, [sp, #2088]
   18fec:	adrp   x0, 0x69000
   18ff0:	add    x0, x0, #472	// 0x691d8 .data
   18ff4:	adrp   x3, 0x45000
   18ff8:	mov    x2, x21
   18ffc:	add    x0, x0, #216
   19000:	add    x3, x3, #840	// 0x45348 "%s"
   19004:	mov    w1, #40
   19008:	bl     0x13220 <rcutils_log@plt>
   1900c:	ldr    x0, [sp, #2088]
   19010:	add    x1, sp, #2104
   19014:	cmp    x0, x1
   19018:	b.eq   0x18e18 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x298>
   1901c:	ldr    x1, [sp, #2104]
   19020:	add    x1, x1, #1
   19024:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   19028:	b      0x18e18 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x298>
   1902c:	bl     0x12c30 <rcutils_logging_initialize@plt>
   19030:	cbz    w0, 0x18c14 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x94>
   19034:	adrp   x22, 0x68000
   19038:	mov    x2, #117
   1903c:	mov    x1, #1
   19040:	add    x24, sp, #3112
   19044:	ldr    x22, [x22, #4048]	// GOT 0x68fd0 -> stderr
   19048:	adrp   x0, 0x44000
   1904c:	add    x0, x0, #1688	// 0x44698 "[rcutils|/src/Apex_Tools/native_ws/src/apex_can_bridge/src/apex_can_bridge_node.cpp:175] error initializing logging: "
   19050:	ldr    x3, [x22]
   19054:	str    x25, [sp, #4208]
   19058:	add    x25, sp, #2088
   1905c:	bl     0x13760 <fwrite@plt>
   19060:	mov    x8, x24
   19064:	bl     0x12f00 <rcutils_get_error_string@plt>
   19068:	mov    x8, x25
   1906c:	bl     0x12f00 <rcutils_get_error_string@plt>
   19070:	mov    x0, x25
   19074:	bl     0x12c20 <strlen@plt>
   19078:	mov    x2, x0
   1907c:	ldr    x3, [x22]
   19080:	mov    x1, #1
   19084:	mov    x0, x24
   19088:	bl     0x13760 <fwrite@plt>
   1908c:	ldr    x3, [x22]
   19090:	mov    x2, #1
   19094:	mov    x1, x2
   19098:	adrp   x0, 0x44000
   1909c:	add    x0, x0, #1664	// 0x44680 "\n"
   190a0:	bl     0x13760 <fwrite@plt>
   190a4:	bl     0x131f0 <rcutils_reset_error@plt>
   190a8:	ldr    x25, [sp, #4208]
   190ac:	b      0x18c14 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x94>
   190b0:	mov    x22, sp
   190b4:	mov    x0, x21
   190b8:	mov    x8, x22
   190bc:	bl     0x130b0 <rclcpp::Clock::now()@plt>
   190c0:	mov    x0, x22
   190c4:	bl     0x12f20 <rclcpp::Time::nanoseconds() const@plt>
   190c8:	mov    x20, x0
   190cc:	mov    x0, x22
   190d0:	bl     0x13240 <rclcpp::Time::~Time()@plt>
   190d4:	adrp   x1, 0x69000
   190d8:	add    x0, x1, #880	// 0x69370 .bss
   190dc:	mov    x2, #37888
   190e0:	movk   x2, #30517, lsl #16
   190e4:	ldr    x0, [x0, #32]
   190e8:	add    x0, x0, x2
   190ec:	cmp    x0, x20
   190f0:	b.gt   0x18e18 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x298>
   190f4:	add    x1, x1, #880	// 0x69370 .bss
   190f8:	ldr    x21, [x19]
   190fc:	str    x20, [x1, #32]
   19100:	cbz    x21, 0x19108 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x588>
   19104:	ldr    x21, [x21]
   19108:	adrp   x0, 0x44000
   1910c:	add    x1, x19, #64
   19110:	add    x8, sp, #3112
   19114:	add    x0, x0, #2080	// 0x44820 "CAN TX"
   19118:	bl     0x157d4 <(anonymous namespace)::errno_text(char const*, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   1911c:	ldr    x4, [sp, #3112]
   19120:	adrp   x0, 0x69000
   19124:	add    x0, x0, #472	// 0x691d8 .data
   19128:	adrp   x3, 0x45000
   1912c:	mov    x2, x21
   19130:	add    x0, x0, #240
   19134:	add    x3, x3, #840	// 0x45348 "%s"
   19138:	mov    w1, #40
   1913c:	bl     0x13220 <rcutils_log@plt>
   19140:	ldr    x0, [sp, #3112]
   19144:	add    x1, sp, #3128
   19148:	cmp    x0, x1
   1914c:	b.eq   0x18e18 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x298>
   19150:	ldr    x1, [sp, #3128]
   19154:	add    x1, x1, #1
   19158:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   1915c:	b      0x18e18 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x298>
   19160:	and    x2, x2, #0xff
   19164:	add    x0, sp, #3120
   19168:	bl     0x12af0 <memcpy@plt>
   1916c:	b      0x18f34 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x3b4>
   19170:	bl     0x12c30 <rcutils_logging_initialize@plt>
   19174:	cbz    w0, 0x18c84 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x104>
   19178:	str    x21, [sp, #4176]
   1917c:	adrp   x21, 0x68000
   19180:	mov    x2, #117
   19184:	mov    x1, #1
   19188:	ldr    x21, [x21, #4048]	// GOT 0x68fd0 -> stderr
   1918c:	adrp   x0, 0x44000
   19190:	add    x0, x0, #1328	// 0x44530 "[rcutils|/src/Apex_Tools/native_ws/src/apex_can_bridge/src/apex_can_bridge_node.cpp:167] error initializing logging: "
   19194:	str    x22, [sp, #4184]
   19198:	add    x22, sp, #3112
   1919c:	str    x23, [sp, #4192]
   191a0:	ldr    x3, [x21]
   191a4:	str    x24, [sp, #4200]
   191a8:	add    x23, sp, #2088
   191ac:	bl     0x13760 <fwrite@plt>
   191b0:	mov    x8, x22
   191b4:	bl     0x12f00 <rcutils_get_error_string@plt>
   191b8:	mov    x8, x23
   191bc:	bl     0x12f00 <rcutils_get_error_string@plt>
   191c0:	mov    x0, x23
   191c4:	bl     0x12c20 <strlen@plt>
   191c8:	mov    x2, x0
   191cc:	ldr    x3, [x21]
   191d0:	mov    x0, x22
   191d4:	mov    x1, #1
   191d8:	bl     0x13760 <fwrite@plt>
   191dc:	ldr    x3, [x21]
   191e0:	mov    x2, #1
   191e4:	mov    x1, x2
   191e8:	adrp   x0, 0x44000
   191ec:	add    x0, x0, #1664	// 0x44680 "\n"
   191f0:	bl     0x13760 <fwrite@plt>
   191f4:	bl     0x131f0 <rcutils_reset_error@plt>
   191f8:	ldr    x21, [sp, #4176]
   191fc:	ldr    x22, [sp, #4184]
   19200:	ldr    x23, [sp, #4192]
   19204:	ldr    x24, [sp, #4200]
   19208:	b      0x18c84 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x104>
   1920c:	ldr    x21, [sp, #4176]
   19210:	ldr    x22, [sp, #4184]
   19214:	b      0x18c40 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0xc0>
   19218:	bl     0x12c30 <rcutils_logging_initialize@plt>
   1921c:	cbz    w0, 0x18dfc <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x27c>
   19220:	adrp   x22, 0x68000
   19224:	adrp   x0, 0x44000
   19228:	mov    x2, #117
   1922c:	add    x0, x0, #1944	// 0x44798 "[rcutils|/src/Apex_Tools/native_ws/src/apex_can_bridge/src/apex_can_bridge_node.cpp:218] error initializing logging: "
   19230:	ldr    x3, [x22, #4048]	// GOT 0x68fd0 -> stderr
   19234:	mov    x1, #1
   19238:	ldr    x3, [x3]
   1923c:	bl     0x13760 <fwrite@plt>
   19240:	add    x20, sp, #3112
   19244:	mov    x8, x20
   19248:	bl     0x12f00 <rcutils_get_error_string@plt>
   1924c:	add    x24, sp, #2088
   19250:	mov    x8, x24
   19254:	bl     0x12f00 <rcutils_get_error_string@plt>
   19258:	mov    x0, x24
   1925c:	bl     0x12c20 <strlen@plt>
   19260:	ldr    x3, [x22, #4048]	// GOT 0x68fd0 -> stderr
   19264:	mov    x2, x0
   19268:	mov    x1, #1
   1926c:	mov    x0, x20
   19270:	ldr    x3, [x3]
   19274:	bl     0x13760 <fwrite@plt>
   19278:	ldr    x22, [x22, #4048]	// GOT 0x68fd0 -> stderr
   1927c:	adrp   x0, 0x44000
   19280:	mov    x2, #1
   19284:	add    x0, x0, #1664	// 0x44680 "\n"
   19288:	mov    x1, x2
   1928c:	ldr    x3, [x22]
   19290:	bl     0x13760 <fwrite@plt>
   19294:	bl     0x131f0 <rcutils_reset_error@plt>
   19298:	b      0x18dfc <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x27c>
   1929c:	bl     0x12c30 <rcutils_logging_initialize@plt>
   192a0:	cbz    w0, 0x18f60 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x3e0>
   192a4:	adrp   x22, 0x68000
   192a8:	adrp   x0, 0x44000
   192ac:	mov    x2, #117
   192b0:	add    x0, x0, #1944	// 0x44798 "[rcutils|/src/Apex_Tools/native_ws/src/apex_can_bridge/src/apex_can_bridge_node.cpp:218] error initializing logging: "
   192b4:	ldr    x3, [x22, #4048]	// GOT 0x68fd0 -> stderr
   192b8:	mov    x1, #1
   192bc:	ldr    x3, [x3]
   192c0:	bl     0x13760 <fwrite@plt>
   192c4:	add    x21, sp, #1064
   192c8:	mov    x8, x21
   192cc:	bl     0x12f00 <rcutils_get_error_string@plt>
   192d0:	add    x24, sp, #40
   192d4:	mov    x8, x24
   192d8:	bl     0x12f00 <rcutils_get_error_string@plt>
   192dc:	mov    x0, x24
   192e0:	bl     0x12c20 <strlen@plt>
   192e4:	ldr    x3, [x22, #4048]	// GOT 0x68fd0 -> stderr
   192e8:	mov    x2, x0
   192ec:	mov    x1, #1
   192f0:	mov    x0, x21
   192f4:	ldr    x3, [x3]
   192f8:	bl     0x13760 <fwrite@plt>
   192fc:	ldr    x22, [x22, #4048]	// GOT 0x68fd0 -> stderr
   19300:	adrp   x0, 0x44000
   19304:	mov    x2, #1
   19308:	add    x0, x0, #1664	// 0x44680 "\n"
   1930c:	mov    x1, x2
   19310:	ldr    x3, [x22]
   19314:	bl     0x13760 <fwrite@plt>
   19318:	bl     0x131f0 <rcutils_reset_error@plt>
   1931c:	b      0x18f60 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x3e0>
   19320:	str    x21, [sp, #4176]
   19324:	str    x22, [sp, #4184]
   19328:	str    x23, [sp, #4192]
   1932c:	str    x24, [sp, #4200]
   19330:	str    x25, [sp, #4208]
   19334:	bl     0x12c80 <__stack_chk_fail@plt>
   19338:	str    x25, [sp, #4208]
   1933c:	bl     0x12ed0 <std::__throw_system_error(int)@plt>
   19340:	mov    x19, x0
   19344:	mov    x0, x23
   19348:	str    x25, [sp, #4208]
   1934c:	bl     0x12e70 <pthread_mutex_unlock@plt>
   19350:	mov    x0, x19
   19354:	bl     0x13770 <_Unwind_Resume@plt>
   19358:	ldr    x2, [sp, #3112]
   1935c:	add    x1, sp, #3128
   19360:	mov    x19, x0
   19364:	cmp    x2, x1
   19368:	b.eq   0x19344 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x7c4>
   1936c:	ldr    x1, [sp, #3128]
   19370:	mov    x0, x2
   19374:	add    x1, x1, #1
   19378:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   1937c:	b      0x19344 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x7c4>
   19380:	mov    x1, x0
   19384:	mov    x0, x22
   19388:	mov    x22, x1
   1938c:	bl     0x13240 <rclcpp::Time::~Time()@plt>
   19390:	mov    x0, x22
   19394:	bl     0x12d50 <__cxa_begin_catch@plt>
   19398:	adrp   x3, 0x68000
   1939c:	adrp   x0, 0x44000
   193a0:	mov    x2, #75
   193a4:	add    x0, x0, #1808	// 0x44710 "[rclcpp|logging.hpp] RCLCPP_WARN_THROTTLE could not get current time stamp\n"
   193a8:	ldr    x3, [x3, #4048]	// GOT 0x68fd0 -> stderr
   193ac:	mov    x1, #1
   193b0:	ldr    x3, [x3]
   193b4:	bl     0x13760 <fwrite@plt>
   193b8:	bl     0x13670 <__cxa_end_catch@plt>
   193bc:	mov    x22, #0
   193c0:	adrp   x0, 0x69000
   193c4:	add    x0, x0, #472	// 0x691d8 .data
   193c8:	mov    w1, #40
   193cc:	add    x0, x0, #192
   193d0:	adrp   x5, 0x44000
   193d4:	adrp   x4, 0x44000
   193d8:	add    x5, x5, #1528	// 0x445f8 "/src/Apex_Tools/native_ws/src/apex_can_bridge/src/apex_can_bridge_node.cpp"
   193dc:	add    x4, x4, #1608	// 0x44648 "send"
   193e0:	adrp   x3, 0x44000
   193e4:	adrp   x2, 0x44000
   193e8:	add    x3, x3, #1616	// 0x44650 "%s() at %s:%d getting current steady time failed\n"
   193ec:	add    x2, x2, #3080	// 0x44c08 .rodata
   193f0:	mov    w6, #175
   193f4:	bl     0x13220 <rcutils_log@plt>
   193f8:	adrp   x1, 0x69000
   193fc:	b      0x18e7c <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x2fc>
   19400:	b      0x19394 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x814>
   19404:	mov    x20, x0
   19408:	mov    x0, x22
   1940c:	bl     0x13240 <rclcpp::Time::~Time()@plt>
   19410:	mov    x0, x20
   19414:	bl     0x12d50 <__cxa_begin_catch@plt>
   19418:	adrp   x3, 0x68000
   1941c:	adrp   x0, 0x44000
   19420:	mov    x2, #76
   19424:	add    x0, x0, #1448	// 0x445a8 "[rclcpp|logging.hpp] RCLCPP_ERROR_THROTTLE could not get current time stamp\n"
   19428:	ldr    x3, [x3, #4048]	// GOT 0x68fd0 -> stderr
   1942c:	mov    x1, #1
   19430:	ldr    x3, [x3]
   19434:	bl     0x13760 <fwrite@plt>
   19438:	bl     0x13670 <__cxa_end_catch@plt>
   1943c:	adrp   x0, 0x69000
   19440:	add    x0, x0, #472	// 0x691d8 .data
   19444:	adrp   x5, 0x44000
   19448:	adrp   x4, 0x44000
   1944c:	adrp   x3, 0x44000
   19450:	adrp   x2, 0x44000
   19454:	add    x0, x0, #240
   19458:	add    x5, x5, #1528	// 0x445f8 "/src/Apex_Tools/native_ws/src/apex_can_bridge/src/apex_can_bridge_node.cpp"
   1945c:	add    x4, x4, #2064	// 0x44810 "write_frame"
   19460:	add    x3, x3, #1616	// 0x44650 "%s() at %s:%d getting current steady time failed\n"
   19464:	add    x2, x2, #3080	// 0x44c08 .rodata
   19468:	mov    w6, #218
   1946c:	mov    w1, #40
   19470:	bl     0x13220 <rcutils_log@plt>
   19474:	mov    x20, #0
   19478:	adrp   x1, 0x69000
   1947c:	b      0x190f4 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x574>
   19480:	b      0x19414 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x894>
   19484:	mov    x20, x0
   19488:	mov    x0, x22
   1948c:	bl     0x13240 <rclcpp::Time::~Time()@plt>
   19490:	mov    x0, x20
   19494:	bl     0x12d50 <__cxa_begin_catch@plt>
   19498:	adrp   x3, 0x68000
   1949c:	adrp   x0, 0x44000
   194a0:	mov    x2, #76
   194a4:	add    x0, x0, #1448	// 0x445a8 "[rclcpp|logging.hpp] RCLCPP_ERROR_THROTTLE could not get current time stamp\n"
   194a8:	ldr    x3, [x3, #4048]	// GOT 0x68fd0 -> stderr
   194ac:	mov    x1, #1
   194b0:	ldr    x3, [x3]
   194b4:	bl     0x13760 <fwrite@plt>
   194b8:	bl     0x13670 <__cxa_end_catch@plt>
   194bc:	adrp   x0, 0x69000
   194c0:	add    x0, x0, #472	// 0x691d8 .data
   194c4:	adrp   x5, 0x44000
   194c8:	adrp   x4, 0x44000
   194cc:	adrp   x3, 0x44000
   194d0:	adrp   x2, 0x44000
   194d4:	add    x0, x0, #216
   194d8:	add    x5, x5, #1528	// 0x445f8 "/src/Apex_Tools/native_ws/src/apex_can_bridge/src/apex_can_bridge_node.cpp"
   194dc:	add    x4, x4, #2064	// 0x44810 "write_frame"
   194e0:	add    x3, x3, #1616	// 0x44650 "%s() at %s:%d getting current steady time failed\n"
   194e4:	add    x2, x2, #3080	// 0x44c08 .rodata
   194e8:	mov    w6, #218
   194ec:	mov    w1, #40
   194f0:	bl     0x13220 <rcutils_log@plt>
   194f4:	mov    x20, #0
   194f8:	adrp   x1, 0x69000
   194fc:	b      0x18fc0 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x440>
   19500:	b      0x19494 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x914>
   19504:	mov    x19, x0
   19508:	bl     0x13670 <__cxa_end_catch@plt>
   1950c:	b      0x19344 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x7c4>
   19510:	mov    x20, x0
   19514:	mov    x0, x22
   19518:	bl     0x13240 <rclcpp::Time::~Time()@plt>
   1951c:	mov    x0, x20
   19520:	bl     0x12d50 <__cxa_begin_catch@plt>
   19524:	adrp   x3, 0x68000
   19528:	adrp   x0, 0x44000
   1952c:	mov    x2, #76
   19530:	add    x0, x0, #1448	// 0x445a8 "[rclcpp|logging.hpp] RCLCPP_ERROR_THROTTLE could not get current time stamp\n"
   19534:	ldr    x3, [x3, #4048]	// GOT 0x68fd0 -> stderr
   19538:	mov    x1, #1
   1953c:	ldr    x3, [x3]
   19540:	bl     0x13760 <fwrite@plt>
   19544:	bl     0x13670 <__cxa_end_catch@plt>
   19548:	mov    x20, #0
   1954c:	adrp   x0, 0x69000
   19550:	add    x0, x0, #472	// 0x691d8 .data
   19554:	mov    w1, #40
   19558:	add    x0, x0, #168
   1955c:	adrp   x5, 0x44000
   19560:	adrp   x4, 0x44000
   19564:	add    x5, x5, #1528	// 0x445f8 "/src/Apex_Tools/native_ws/src/apex_can_bridge/src/apex_can_bridge_node.cpp"
   19568:	add    x4, x4, #1608	// 0x44648 "send"
   1956c:	adrp   x3, 0x44000
   19570:	adrp   x2, 0x44000
   19574:	add    x3, x3, #1616	// 0x44650 "%s() at %s:%d getting current steady time failed\n"
   19578:	add    x2, x2, #3080	// 0x44c08 .rodata
   1957c:	mov    w6, #167
   19580:	bl     0x13220 <rcutils_log@plt>
   19584:	adrp   x1, 0x69000
   19588:	b      0x18cec <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x16c>
   1958c:	ldr    x2, [sp, #2088]
   19590:	add    x1, sp, #2104
   19594:	mov    x19, x0
   19598:	cmp    x2, x1
   1959c:	b.eq   0x19344 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x7c4>
   195a0:	ldr    x1, [sp, #2104]
   195a4:	mov    x0, x2
   195a8:	add    x1, x1, #1
   195ac:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   195b0:	b      0x19344 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x7c4>
   195b4:	b      0x19520 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x9a0>
   195b8:	mov    x19, x0
   195bc:	str    x25, [sp, #4208]
   195c0:	bl     0x13670 <__cxa_end_catch@plt>
   195c4:	mov    x0, x19
   195c8:	bl     0x13770 <_Unwind_Resume@plt>
   195cc:	mov    x19, x0
   195d0:	bl     0x13670 <__cxa_end_catch@plt>
   195d4:	b      0x19344 <(anonymous namespace)::CanChannel::send(can_msgs::msg::Frame_<std::allocator<void> > const&) (.isra.0)+0x7c4>
   195d8:	mov    x19, x0
   195dc:	str    x23, [sp, #4192]
   195e0:	str    x24, [sp, #4200]
   195e4:	str    x25, [sp, #4208]
   195e8:	bl     0x13670 <__cxa_end_catch@plt>
   195ec:	mov    x0, x19
   195f0:	bl     0x13770 <_Unwind_Resume@plt>
