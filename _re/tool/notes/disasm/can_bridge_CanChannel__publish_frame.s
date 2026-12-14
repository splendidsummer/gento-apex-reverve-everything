# (anonymous namespace)::CanChannel::publish_frame(unsigned int, unsigned char, unsigned char const*, unsigned char) [clone .constprop.0]

root/opt/kernelmind/apex_tool/install/lib/apex_can_bridge/apex_can_bridge_node:	file format elf64-littleaarch64

Disassembly of section .text:

000000000003eaa0 <(anonymous namespace)::CanChannel::publish_frame(unsigned int, unsigned char, unsigned char const*, unsigned char) (.constprop.0)>:
   3eaa0:	stp    x29, x30, [sp, #-80]!
   3eaa4:	mov    x29, sp
   3eaa8:	stp    x19, x20, [sp, #16]
   3eaac:	stp    x21, x22, [sp, #32]
   3eab0:	stp    x23, x24, [sp, #48]
   3eab4:	sub    sp, sp, #2080
   3eab8:	str    xzr, [sp, #1024]
   3eabc:	adrp   x4, 0x68000
   3eac0:	mov    x19, x0
   3eac4:	mov    w20, w1
   3eac8:	ldr    x4, [x4, #3864]	// GOT 0x68f18 -> __stack_chk_guard
   3eacc:	mov    x21, x3
   3ead0:	and    w22, w2, #0xff
   3ead4:	ldr    x0, [x4]
   3ead8:	str    x0, [sp, #2072]
   3eadc:	mov    x0, #0
   3eae0:	tbnz   w1, #31, 0x3eb74 <(anonymous namespace)::CanChannel::publish_frame(unsigned int, unsigned char, unsigned char const*, unsigned char) (.constprop.0)+0xd4>
   3eae4:	and    w24, w1, #0x7ff
   3eae8:	cmp    w22, #8
   3eaec:	b.hi   0x3eb10 <(anonymous namespace)::CanChannel::publish_frame(unsigned int, unsigned char, unsigned char const*, unsigned char) (.constprop.0)+0x70>
   3eaf0:	ldr    w0, [x19, #100]
   3eaf4:	tst    w0, #0xfffffffd
   3eaf8:	b.ne   0x3eb10 <(anonymous namespace)::CanChannel::publish_frame(unsigned int, unsigned char, unsigned char const*, unsigned char) (.constprop.0)+0x70>
   3eafc:	mov    w1, w24
   3eb00:	add    x0, x19, #144
   3eb04:	bl     0x152c0 <(anonymous namespace)::contains_id(std::vector<unsigned int, std::allocator<unsigned int> > const&, unsigned int)>
   3eb08:	tst    w0, #0xff
   3eb0c:	b.ne   0x3eba4 <(anonymous namespace)::CanChannel::publish_frame(unsigned int, unsigned char, unsigned char const*, unsigned char) (.constprop.0)+0x104>
   3eb10:	adrp   x0, 0x68000
   3eb14:	ldr    x21, [x19, #16]
   3eb18:	ldr    x0, [x0, #3856]	// GOT 0x68f10 -> g_rcutils_logging_initialized
   3eb1c:	ldrb   w0, [x0]
   3eb20:	cbz    w0, 0x3ed50 <(anonymous namespace)::CanChannel::publish_frame(unsigned int, unsigned char, unsigned char const*, unsigned char) (.constprop.0)+0x2b0>
   3eb24:	ldr    x0, [x19]
   3eb28:	cbz    x0, 0x3eb30 <(anonymous namespace)::CanChannel::publish_frame(unsigned int, unsigned char, unsigned char const*, unsigned char) (.constprop.0)+0x90>
   3eb2c:	ldr    x0, [x0]
   3eb30:	mov    w1, #30
   3eb34:	bl     0x130d0 <rcutils_logging_logger_is_enabled_for@plt>
   3eb38:	tst    w0, #0xff
   3eb3c:	b.ne   0x3ec7c <(anonymous namespace)::CanChannel::publish_frame(unsigned int, unsigned char, unsigned char const*, unsigned char) (.constprop.0)+0x1dc>
   3eb40:	adrp   x0, 0x68000
   3eb44:	ldr    x0, [x0, #3864]	// GOT 0x68f18 -> __stack_chk_guard
   3eb48:	ldr    x2, [sp, #2072]
   3eb4c:	ldr    x1, [x0]
   3eb50:	subs   x2, x2, x1
   3eb54:	mov    x1, #0
   3eb58:	b.ne   0x3eddc <(anonymous namespace)::CanChannel::publish_frame(unsigned int, unsigned char, unsigned char const*, unsigned char) (.constprop.0)+0x33c>
   3eb5c:	add    sp, sp, #2080
   3eb60:	ldp    x19, x20, [sp, #16]
   3eb64:	ldp    x21, x22, [sp, #32]
   3eb68:	ldp    x23, x24, [sp, #48]
   3eb6c:	ldp    x29, x30, [sp], #80
   3eb70:      	ret
   3eb74:	and    w24, w1, #0x1fffffff
   3eb78:	cmp    w22, #8
   3eb7c:	b.hi   0x3eb10 <(anonymous namespace)::CanChannel::publish_frame(unsigned int, unsigned char, unsigned char const*, unsigned char) (.constprop.0)+0x70>
   3eb80:	ldr    w0, [x19, #100]
   3eb84:	sub    w0, w0, #1
   3eb88:	cmp    w0, #1
   3eb8c:	b.hi   0x3eb10 <(anonymous namespace)::CanChannel::publish_frame(unsigned int, unsigned char, unsigned char const*, unsigned char) (.constprop.0)+0x70>
   3eb90:	mov    w1, w24
   3eb94:	add    x0, x19, #144
   3eb98:	bl     0x152c0 <(anonymous namespace)::contains_id(std::vector<unsigned int, std::allocator<unsigned int> > const&, unsigned int)>
   3eb9c:	tst    w0, #0xff
   3eba0:	b.eq   0x3eb10 <(anonymous namespace)::CanChannel::publish_frame(unsigned int, unsigned char, unsigned char const*, unsigned char) (.constprop.0)+0x70>
   3eba4:	adrp   x3, 0x44000
   3eba8:	add    x0, sp, #1056
   3ebac:	add    x3, x3, #3080	// 0x44c08 .rodata
   3ebb0:	mov    x4, #0
   3ebb4:	mov    x2, #0
   3ebb8:	mov    x1, #0
   3ebbc:	str    xzr, [sp, #1048]
   3ebc0:	str    xzr, [sp, #1064]
   3ebc4:	strb   wzr, [sp, #1072]
   3ebc8:	str    x25, [sp, #2144]
   3ebcc:	add    x25, sp, #1072
   3ebd0:	str    x25, [sp, #1056]
   3ebd4:	str    x26, [sp, #2152]
   3ebd8:	bl     0x135c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_replace(unsigned long, unsigned long, char const*, unsigned long)@plt>
   3ebdc:	ldr    x0, [x19, #16]
   3ebe0:	mov    x23, sp
   3ebe4:	mov    x8, x23
   3ebe8:	str    xzr, [sp, #1088]
   3ebec:	str    xzr, [sp, #1096]
   3ebf0:	bl     0x130b0 <rclcpp::Clock::now()@plt>
   3ebf4:	mov    x0, x23
   3ebf8:	bl     0x12eb0 <rclcpp::Time::operator builtin_interfaces::msg::Time_<std::allocator<void> >() const@plt>
   3ebfc:	str    x0, [sp, #1048]
   3ec00:	mov    x0, x23
   3ec04:	bl     0x13240 <rclcpp::Time::~Time()@plt>
   3ec08:	str    w24, [sp, #1088]
   3ec0c:	ubfx   x2, x20, #30, #1
   3ec10:	lsr    w1, w20, #31
   3ec14:	ubfx   x20, x20, #29, #1
   3ec18:	strb   w2, [sp, #1092]
   3ec1c:	strb   w1, [sp, #1093]
   3ec20:	add    x0, sp, #1096
   3ec24:	strb   w20, [sp, #1094]
   3ec28:	strb   w22, [sp, #1095]
   3ec2c:	str    xzr, [sp, #1096]
   3ec30:	cbz    w22, 0x3ec40 <(anonymous namespace)::CanChannel::publish_frame(unsigned int, unsigned char, unsigned char const*, unsigned char) (.constprop.0)+0x1a0>
   3ec34:	and    x2, x22, #0xff
   3ec38:	mov    x1, x21
   3ec3c:	bl     0x12af0 <memcpy@plt>
   3ec40:	ldr    x1, [x19, #184]
   3ec44:	add    x0, x19, #168
   3ec48:	cbz    x1, 0x3ede8 <(anonymous namespace)::CanChannel::publish_frame(unsigned int, unsigned char, unsigned char const*, unsigned char) (.constprop.0)+0x348>
   3ec4c:	ldr    x2, [x0, #24]
   3ec50:	add    x1, sp, #1048
   3ec54:	blr    x2
   3ec58:	ldr    x0, [sp, #1056]
   3ec5c:	cmp    x0, x25
   3ec60:	b.eq   0x3ed44 <(anonymous namespace)::CanChannel::publish_frame(unsigned int, unsigned char, unsigned char const*, unsigned char) (.constprop.0)+0x2a4>
   3ec64:	ldr    x1, [sp, #1072]
   3ec68:	add    x1, x1, #1
   3ec6c:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   3ec70:	ldr    x25, [sp, #2144]
   3ec74:	ldr    x26, [sp, #2152]
   3ec78:	b      0x3eb40 <(anonymous namespace)::CanChannel::publish_frame(unsigned int, unsigned char, unsigned char const*, unsigned char) (.constprop.0)+0xa0>
   3ec7c:	mov    x23, sp
   3ec80:	mov    x0, x21
   3ec84:	mov    x8, x23
   3ec88:	bl     0x130b0 <rclcpp::Clock::now()@plt>
   3ec8c:	mov    x0, x23
   3ec90:	bl     0x12f20 <rclcpp::Time::nanoseconds() const@plt>
   3ec94:	mov    x21, x0
   3ec98:	mov    x0, x23
   3ec9c:	bl     0x13240 <rclcpp::Time::~Time()@plt>
   3eca0:	adrp   x0, 0x69000
   3eca4:	add    x1, x0, #880	// 0x69370 .bss
   3eca8:	mov    x2, #37888
   3ecac:	movk   x2, #30517, lsl #16
   3ecb0:	ldr    x1, [x1, #40]
   3ecb4:	add    x1, x1, x2
   3ecb8:	cmp    x1, x21
   3ecbc:	b.gt   0x3eb40 <(anonymous namespace)::CanChannel::publish_frame(unsigned int, unsigned char, unsigned char const*, unsigned char) (.constprop.0)+0xa0>
   3ecc0:	add    x0, x0, #880	// 0x69370 .bss
   3ecc4:	ldr    x2, [x19]
   3ecc8:	str    x21, [x0, #40]
   3eccc:	cbz    x2, 0x3ecd4 <(anonymous namespace)::CanChannel::publish_frame(unsigned int, unsigned char, unsigned char const*, unsigned char) (.constprop.0)+0x234>
   3ecd0:	ldr    x2, [x2]
   3ecd4:	adrp   x0, 0x68000
   3ecd8:	cmp    w20, #0
   3ecdc:	adrp   x1, 0x44000
   3ece0:	ldr    x0, [x0, #3864]	// GOT 0x68f18 -> __stack_chk_guard
   3ece4:	add    x1, x1, #1320	// 0x44528 "false"
   3ece8:	adrp   x7, 0x44000
   3ecec:	add    x7, x7, #1312	// 0x44520 "true"
   3ecf0:	csel   x7, x7, x1, lt
   3ecf4:	ldr    x3, [sp, #2072]
   3ecf8:	ldr    x1, [x0]
   3ecfc:	subs   x3, x3, x1
   3ed00:	mov    x1, #0
   3ed04:	ldr    x4, [x19, #32]
   3ed08:	b.ne   0x3eddc <(anonymous namespace)::CanChannel::publish_frame(unsigned int, unsigned char, unsigned char const*, unsigned char) (.constprop.0)+0x33c>
   3ed0c:	add    sp, sp, #2080
   3ed10:	mov    w6, w22
   3ed14:	mov    w5, w24
   3ed18:	adrp   x0, 0x69000
   3ed1c:	add    x0, x0, #472	// 0x691d8 .data
   3ed20:	ldp    x19, x20, [sp, #16]
   3ed24:	add    x0, x0, #264
   3ed28:	ldp    x21, x22, [sp, #32]
   3ed2c:	adrp   x3, 0x45000
   3ed30:	ldp    x23, x24, [sp, #48]
   3ed34:	add    x3, x3, #2472	// 0x459a8 "%s RX frame rejected: id=0x%X dlc=%u extended=%s"
   3ed38:	ldp    x29, x30, [sp], #80
   3ed3c:	mov    w1, #30
   3ed40:	b      0x13220 <rcutils_log@plt>
   3ed44:	ldr    x25, [sp, #2144]
   3ed48:	ldr    x26, [sp, #2152]
   3ed4c:	b      0x3eb40 <(anonymous namespace)::CanChannel::publish_frame(unsigned int, unsigned char, unsigned char const*, unsigned char) (.constprop.0)+0xa0>
   3ed50:	bl     0x12c30 <rcutils_logging_initialize@plt>
   3ed54:	cbz    w0, 0x3eb24 <(anonymous namespace)::CanChannel::publish_frame(unsigned int, unsigned char, unsigned char const*, unsigned char) (.constprop.0)+0x84>
   3ed58:	adrp   x23, 0x68000
   3ed5c:	mov    x2, #117
   3ed60:	mov    x1, #1
   3ed64:	adrp   x0, 0x45000
   3ed68:	ldr    x23, [x23, #4048]	// GOT 0x68fd0 -> stderr
   3ed6c:	add    x0, x0, #2336	// 0x45920 "[rcutils|/src/Apex_Tools/native_ws/src/apex_can_bridge/src/apex_can_bridge_node.cpp:283] error initializing logging: "
   3ed70:	ldr    x3, [x23]
   3ed74:	str    x25, [sp, #2144]
   3ed78:	add    x25, sp, #1048
   3ed7c:	str    x26, [sp, #2152]
   3ed80:	add    x26, sp, #24
   3ed84:	bl     0x13760 <fwrite@plt>
   3ed88:	mov    x8, x25
   3ed8c:	bl     0x12f00 <rcutils_get_error_string@plt>
   3ed90:	mov    x8, x26
   3ed94:	bl     0x12f00 <rcutils_get_error_string@plt>
   3ed98:	mov    x0, x26
   3ed9c:	bl     0x12c20 <strlen@plt>
   3eda0:	mov    x2, x0
   3eda4:	ldr    x3, [x23]
   3eda8:	mov    x0, x25
   3edac:	mov    x1, #1
   3edb0:	bl     0x13760 <fwrite@plt>
   3edb4:	ldr    x3, [x23]
   3edb8:	mov    x2, #1
   3edbc:	mov    x1, x2
   3edc0:	adrp   x0, 0x44000
   3edc4:	add    x0, x0, #1664	// 0x44680 "\n"
   3edc8:	bl     0x13760 <fwrite@plt>
   3edcc:	bl     0x131f0 <rcutils_reset_error@plt>
   3edd0:	ldr    x25, [sp, #2144]
   3edd4:	ldr    x26, [sp, #2152]
   3edd8:	b      0x3eb24 <(anonymous namespace)::CanChannel::publish_frame(unsigned int, unsigned char, unsigned char const*, unsigned char) (.constprop.0)+0x84>
   3eddc:	str    x25, [sp, #2144]
   3ede0:	str    x26, [sp, #2152]
   3ede4:	bl     0x12c80 <__stack_chk_fail@plt>
   3ede8:	bl     0x12cf0 <std::__throw_bad_function_call()@plt>
   3edec:	mov    x21, x0
   3edf0:	mov    x0, x23
   3edf4:	bl     0x13240 <rclcpp::Time::~Time()@plt>
   3edf8:	mov    x0, x21
   3edfc:	bl     0x12d50 <__cxa_begin_catch@plt>
   3ee00:	adrp   x3, 0x68000
   3ee04:	adrp   x0, 0x44000
   3ee08:	mov    x2, #75
   3ee0c:	add    x0, x0, #1808	// 0x44710 "[rclcpp|logging.hpp] RCLCPP_WARN_THROTTLE could not get current time stamp\n"
   3ee10:	ldr    x3, [x3, #4048]	// GOT 0x68fd0 -> stderr
   3ee14:	mov    x1, #1
   3ee18:	ldr    x3, [x3]
   3ee1c:	bl     0x13760 <fwrite@plt>
   3ee20:	bl     0x13670 <__cxa_end_catch@plt>
   3ee24:	mov    x21, #0
   3ee28:	adrp   x0, 0x69000
   3ee2c:	add    x0, x0, #472	// 0x691d8 .data
   3ee30:	add    x0, x0, #264
   3ee34:	adrp   x5, 0x44000
   3ee38:	adrp   x4, 0x45000
   3ee3c:	add    x5, x5, #1528	// 0x445f8 "/src/Apex_Tools/native_ws/src/apex_can_bridge/src/apex_can_bridge_node.cpp"
   3ee40:	add    x4, x4, #2456	// 0x45998 "publish_frame"
   3ee44:	adrp   x3, 0x44000
   3ee48:	adrp   x2, 0x44000
   3ee4c:	add    x3, x3, #1616	// 0x44650 "%s() at %s:%d getting current steady time failed\n"
   3ee50:	add    x2, x2, #3080	// 0x44c08 .rodata
   3ee54:	mov    w6, #283
   3ee58:	mov    w1, #40
   3ee5c:	bl     0x13220 <rcutils_log@plt>
   3ee60:	adrp   x0, 0x69000
   3ee64:	b      0x3ecc0 <(anonymous namespace)::CanChannel::publish_frame(unsigned int, unsigned char, unsigned char const*, unsigned char) (.constprop.0)+0x220>
   3ee68:	mov    x19, x0
   3ee6c:	mov    x0, x23
   3ee70:	bl     0x13240 <rclcpp::Time::~Time()@plt>
   3ee74:	ldr    x0, [sp, #1056]
   3ee78:	cmp    x0, x25
   3ee7c:	b.eq   0x3eeb0 <(anonymous namespace)::CanChannel::publish_frame(unsigned int, unsigned char, unsigned char const*, unsigned char) (.constprop.0)+0x410>
   3ee80:	ldr    x1, [sp, #1072]
   3ee84:	add    x1, x1, #1
   3ee88:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   3ee8c:	b      0x3eeb0 <(anonymous namespace)::CanChannel::publish_frame(unsigned int, unsigned char, unsigned char const*, unsigned char) (.constprop.0)+0x410>
   3ee90:	ldr    x2, [sp, #1056]
   3ee94:	mov    x19, x0
   3ee98:	cmp    x2, x25
   3ee9c:	b.eq   0x3eeb0 <(anonymous namespace)::CanChannel::publish_frame(unsigned int, unsigned char, unsigned char const*, unsigned char) (.constprop.0)+0x410>
   3eea0:	ldr    x1, [sp, #1072]
   3eea4:	mov    x0, x2
   3eea8:	add    x1, x1, #1
   3eeac:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   3eeb0:	mov    x0, x19
   3eeb4:	bl     0x13770 <_Unwind_Resume@plt>
   3eeb8:	b      0x3edfc <(anonymous namespace)::CanChannel::publish_frame(unsigned int, unsigned char, unsigned char const*, unsigned char) (.constprop.0)+0x35c>
   3eebc:	mov    x19, x0
   3eec0:	b      0x3ee74 <(anonymous namespace)::CanChannel::publish_frame(unsigned int, unsigned char, unsigned char const*, unsigned char) (.constprop.0)+0x3d4>
   3eec4:	mov    x19, x0
   3eec8:	str    x25, [sp, #2144]
   3eecc:	str    x26, [sp, #2152]
   3eed0:	bl     0x13670 <__cxa_end_catch@plt>
   3eed4:	b      0x3eeb0 <(anonymous namespace)::CanChannel::publish_frame(unsigned int, unsigned char, unsigned char const*, unsigned char) (.constprop.0)+0x410>
