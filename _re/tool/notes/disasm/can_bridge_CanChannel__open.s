# (anonymous namespace)::CanChannel::open()

root/opt/kernelmind/apex_tool/install/lib/apex_can_bridge/apex_can_bridge_node:	file format elf64-littleaarch64

Disassembly of section .text:

000000000002ec90 <(anonymous namespace)::CanChannel::open()>:
   2ec90:	stp    x29, x30, [sp, #-96]!
   2ec94:	mov    x29, sp
   2ec98:	stp    x19, x20, [sp, #16]
   2ec9c:	sub    sp, sp, #2176
   2eca0:	str    xzr, [sp, #1024]
   2eca4:	adrp   x1, 0x68000
   2eca8:	add    x20, x0, #64
   2ecac:	mov    x19, x0
   2ecb0:	ldr    x1, [x1, #3864]	// GOT 0x68f18 -> __stack_chk_guard
   2ecb4:	ldr    x0, [x20, #8]
   2ecb8:	ldr    x2, [x1]
   2ecbc:	str    x2, [sp, #2168]
   2ecc0:	mov    x2, #0
   2ecc4:	cbnz   x0, 0x2ed84 <(anonymous namespace)::CanChannel::open()+0xf4>
   2ecc8:	adrp   x0, 0x68000
   2eccc:	ldr    x0, [x0, #3856]	// GOT 0x68f10 -> g_rcutils_logging_initialized
   2ecd0:	ldrb   w0, [x0]
   2ecd4:	cbz    w0, 0x2f098 <(anonymous namespace)::CanChannel::open()+0x408>
   2ecd8:	ldr    x0, [x19]
   2ecdc:	cbz    x0, 0x2ece4 <(anonymous namespace)::CanChannel::open()+0x54>
   2ece0:	ldr    x0, [x0]
   2ece4:	mov    w1, #40
   2ece8:	bl     0x130d0 <rcutils_logging_logger_is_enabled_for@plt>
   2ecec:	tst    w0, #0xff
   2ecf0:	b.eq   0x2ed50 <(anonymous namespace)::CanChannel::open()+0xc0>
   2ecf4:	ldr    x2, [x19]
   2ecf8:	cbz    x2, 0x2ed00 <(anonymous namespace)::CanChannel::open()+0x70>
   2ecfc:	ldr    x2, [x2]
   2ed00:	adrp   x3, 0x45000
   2ed04:	ldr    x4, [x19, #32]
   2ed08:	add    x3, x3, #64	// 0x45040 "%s interface is empty"
   2ed0c:	adrp   x0, 0x69000
   2ed10:	mov    w1, #40
   2ed14:	add    x0, x0, #472	// 0x691d8 .data
   2ed18:	mov    w20, #0
   2ed1c:	bl     0x13220 <rcutils_log@plt>
   2ed20:	b      0x2ed54 <(anonymous namespace)::CanChannel::open()+0xc4>
   2ed24:	adrp   x0, 0x68000
   2ed28:	ldr    x0, [x0, #3856]	// GOT 0x68f10 -> g_rcutils_logging_initialized
   2ed2c:	ldrb   w0, [x0]
   2ed30:	cbz    w0, 0x2f138 <(anonymous namespace)::CanChannel::open()+0x4a8>
   2ed34:	ldr    x0, [x19]
   2ed38:	cbz    x0, 0x2ed40 <(anonymous namespace)::CanChannel::open()+0xb0>
   2ed3c:	ldr    x0, [x0]
   2ed40:	mov    w1, #40
   2ed44:	bl     0x130d0 <rcutils_logging_logger_is_enabled_for@plt>
   2ed48:	tst    w0, #0xff
   2ed4c:	b.ne   0x2ef50 <(anonymous namespace)::CanChannel::open()+0x2c0>
   2ed50:	mov    w20, #0
   2ed54:	adrp   x0, 0x68000
   2ed58:	ldr    x0, [x0, #3864]	// GOT 0x68f18 -> __stack_chk_guard
   2ed5c:	ldr    x2, [sp, #2168]
   2ed60:	ldr    x1, [x0]
   2ed64:	subs   x2, x2, x1
   2ed68:	mov    x1, #0
   2ed6c:	b.ne   0x2f708 <(anonymous namespace)::CanChannel::open()+0xa78>
   2ed70:	add    sp, sp, #2176
   2ed74:	mov    w0, w20
   2ed78:	ldp    x19, x20, [sp, #16]
   2ed7c:	ldp    x29, x30, [sp], #96
   2ed80:      	ret
   2ed84:	mov    w2, #1
   2ed88:	mov    w1, #2051
   2ed8c:	mov    w0, #29
   2ed90:	bl     0x12ad0 <socket@plt>
   2ed94:	str    w0, [x19, #200]
   2ed98:	tbnz   w0, #31, 0x2ed24 <(anonymous namespace)::CanChannel::open()+0x94>
   2ed9c:	ldr    w5, [x19, #96]
   2eda0:	cmp    w5, #1
   2eda4:	b.eq   0x2efb4 <(anonymous namespace)::CanChannel::open()+0x324>
   2eda8:	ldr    x1, [x19, #64]
   2edac:	add    x3, sp, #80
   2edb0:	mov    x2, #15
   2edb4:	mov    x0, x3
   2edb8:	stp    xzr, xzr, [sp, #80]
   2edbc:	stp    xzr, xzr, [sp, #96]
   2edc0:	str    xzr, [sp, #112]
   2edc4:	bl     0x13210 <strncpy@plt>
   2edc8:	mov    x2, x0
   2edcc:	ldr    w0, [x19, #200]
   2edd0:	mov    x1, #35123
   2edd4:	bl     0x13050 <ioctl@plt>
   2edd8:	tbz    w0, #31, 0x2eea8 <(anonymous namespace)::CanChannel::open()+0x218>
   2eddc:	adrp   x0, 0x68000
   2ede0:	ldr    x0, [x0, #3856]	// GOT 0x68f10 -> g_rcutils_logging_initialized
   2ede4:	ldrb   w0, [x0]
   2ede8:	cbz    w0, 0x2f47c <(anonymous namespace)::CanChannel::open()+0x7ec>
   2edec:	ldr    x0, [x19]
   2edf0:	cbz    x0, 0x2edf8 <(anonymous namespace)::CanChannel::open()+0x168>
   2edf4:	ldr    x0, [x0]
   2edf8:	mov    w1, #40
   2edfc:	bl     0x130d0 <rcutils_logging_logger_is_enabled_for@plt>
   2ee00:	tst    w0, #0xff
   2ee04:	b.eq   0x2ee78 <(anonymous namespace)::CanChannel::open()+0x1e8>
   2ee08:	str    x21, [sp, #2208]
   2ee0c:	ldr    x21, [x19]
   2ee10:	str    x22, [sp, #2216]
   2ee14:	cbz    x21, 0x2ee1c <(anonymous namespace)::CanChannel::open()+0x18c>
   2ee18:	ldr    x21, [x21]
   2ee1c:	mov    x1, x20
   2ee20:	add    x8, sp, #1144
   2ee24:	adrp   x0, 0x45000
   2ee28:	add    x0, x0, #480	// 0x451e0 "SIOCGIFINDEX"
   2ee2c:	bl     0x157d4 <(anonymous namespace)::errno_text(char const*, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   2ee30:	ldr    x4, [sp, #1144]
   2ee34:	adrp   x0, 0x69000
   2ee38:	add    x0, x0, #472	// 0x691d8 .data
   2ee3c:	adrp   x3, 0x45000
   2ee40:	mov    x2, x21
   2ee44:	add    x0, x0, #72
   2ee48:	add    x3, x3, #840	// 0x45348 "%s"
   2ee4c:	mov    w1, #40
   2ee50:	bl     0x13220 <rcutils_log@plt>
   2ee54:	ldr    x0, [sp, #1144]
   2ee58:	add    x1, sp, #1160
   2ee5c:	cmp    x0, x1
   2ee60:	b.eq   0x2f12c <(anonymous namespace)::CanChannel::open()+0x49c>
   2ee64:	ldr    x1, [sp, #1160]
   2ee68:	add    x1, x1, #1
   2ee6c:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   2ee70:	ldr    x21, [sp, #2208]
   2ee74:	ldr    x22, [sp, #2216]
   2ee78:	add    x0, x19, #204
   2ee7c:	stlrb  wzr, [x0]
   2ee80:	ldr    x1, [x19, #208]
   2ee84:	add    x0, x19, #208
   2ee88:	cbnz   x1, 0x2f124 <(anonymous namespace)::CanChannel::open()+0x494>
   2ee8c:	ldr    w0, [x19, #200]
   2ee90:	tbnz   w0, #31, 0x2ed50 <(anonymous namespace)::CanChannel::open()+0xc0>
   2ee94:	bl     0x134f0 <close@plt>
   2ee98:	mov    w20, #0
   2ee9c:	mov    w0, #-1
   2eea0:	str    w0, [x19, #200]
   2eea4:	b      0x2ed54 <(anonymous namespace)::CanChannel::open()+0xc4>
   2eea8:	ldr    w3, [sp, #96]
   2eeac:	mov    w4, #29
   2eeb0:	ldr    w0, [x19, #200]
   2eeb4:	add    x1, sp, #56
   2eeb8:	stp    xzr, xzr, [sp, #56]
   2eebc:	mov    w2, #24
   2eec0:	strh   w4, [sp, #56]
   2eec4:	str    w3, [sp, #60]
   2eec8:	str    xzr, [sp, #72]
   2eecc:	bl     0x137f0 <bind@plt>
   2eed0:	tbz    w0, #31, 0x2f1d4 <(anonymous namespace)::CanChannel::open()+0x544>
   2eed4:	adrp   x0, 0x68000
   2eed8:	ldr    x0, [x0, #3856]	// GOT 0x68f10 -> g_rcutils_logging_initialized
   2eedc:	ldrb   w0, [x0]
   2eee0:	cbz    w0, 0x2f52c <(anonymous namespace)::CanChannel::open()+0x89c>
   2eee4:	ldr    x0, [x19]
   2eee8:	cbz    x0, 0x2eef0 <(anonymous namespace)::CanChannel::open()+0x260>
   2eeec:	ldr    x0, [x0]
   2eef0:	mov    w1, #40
   2eef4:	bl     0x130d0 <rcutils_logging_logger_is_enabled_for@plt>
   2eef8:	tst    w0, #0xff
   2eefc:	b.eq   0x2ee78 <(anonymous namespace)::CanChannel::open()+0x1e8>
   2ef00:	str    x21, [sp, #2208]
   2ef04:	ldr    x21, [x19]
   2ef08:	str    x22, [sp, #2216]
   2ef0c:	cbz    x21, 0x2ef14 <(anonymous namespace)::CanChannel::open()+0x284>
   2ef10:	ldr    x21, [x21]
   2ef14:	mov    x1, x20
   2ef18:	add    x8, sp, #1144
   2ef1c:	adrp   x0, 0x45000
   2ef20:	add    x0, x0, #616	// 0x45268 "bind"
   2ef24:	bl     0x157d4 <(anonymous namespace)::errno_text(char const*, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   2ef28:	ldr    x4, [sp, #1144]
   2ef2c:	adrp   x0, 0x69000
   2ef30:	add    x0, x0, #472	// 0x691d8 .data
   2ef34:	adrp   x3, 0x45000
   2ef38:	mov    x2, x21
   2ef3c:	add    x0, x0, #96
   2ef40:	add    x3, x3, #840	// 0x45348 "%s"
   2ef44:	mov    w1, #40
   2ef48:	bl     0x13220 <rcutils_log@plt>
   2ef4c:	b      0x2ee54 <(anonymous namespace)::CanChannel::open()+0x1c4>
   2ef50:	ldr    x19, [x19]
   2ef54:	cbz    x19, 0x2ef5c <(anonymous namespace)::CanChannel::open()+0x2cc>
   2ef58:	ldr    x19, [x19]
   2ef5c:	mov    x1, x20
   2ef60:	add    x8, sp, #1144
   2ef64:	adrp   x0, 0x45000
   2ef68:	add    x0, x0, #208	// 0x450d0 "socket"
   2ef6c:	bl     0x157d4 <(anonymous namespace)::errno_text(char const*, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   2ef70:	ldr    x4, [sp, #1144]
   2ef74:	adrp   x0, 0x69000
   2ef78:	add    x0, x0, #472	// 0x691d8 .data
   2ef7c:	adrp   x3, 0x45000
   2ef80:	mov    x2, x19
   2ef84:	add    x0, x0, #24
   2ef88:	add    x3, x3, #840	// 0x45348 "%s"
   2ef8c:	mov    w1, #40
   2ef90:	bl     0x13220 <rcutils_log@plt>
   2ef94:	ldr    x0, [sp, #1144]
   2ef98:	add    x1, sp, #1160
   2ef9c:	cmp    x0, x1
   2efa0:	b.eq   0x2ed50 <(anonymous namespace)::CanChannel::open()+0xc0>
   2efa4:	ldr    x1, [sp, #1160]
   2efa8:	add    x1, x1, #1
   2efac:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   2efb0:	b      0x2ed50 <(anonymous namespace)::CanChannel::open()+0xc0>
   2efb4:	add    x3, sp, #56
   2efb8:	mov    w4, #4
   2efbc:	mov    w2, #5
   2efc0:	mov    w1, #101
   2efc4:	str    w5, [sp, #56]
   2efc8:	bl     0x12ec0 <setsockopt@plt>
   2efcc:	tbz    w0, #31, 0x2eda8 <(anonymous namespace)::CanChannel::open()+0x118>
   2efd0:	adrp   x0, 0x68000
   2efd4:	ldr    x0, [x0, #3856]	// GOT 0x68f10 -> g_rcutils_logging_initialized
   2efd8:	ldrb   w0, [x0]
   2efdc:	cbz    w0, 0x2f66c <(anonymous namespace)::CanChannel::open()+0x9dc>
   2efe0:	ldr    x0, [x19]
   2efe4:	cbz    x0, 0x2efec <(anonymous namespace)::CanChannel::open()+0x35c>
   2efe8:	ldr    x0, [x0]
   2efec:	mov    w1, #40
   2eff0:	bl     0x130d0 <rcutils_logging_logger_is_enabled_for@plt>
   2eff4:	tst    w0, #0xff
   2eff8:	b.eq   0x2f06c <(anonymous namespace)::CanChannel::open()+0x3dc>
   2effc:	str    x21, [sp, #2208]
   2f000:	ldr    x21, [x19]
   2f004:	str    x22, [sp, #2216]
   2f008:	cbz    x21, 0x2f010 <(anonymous namespace)::CanChannel::open()+0x380>
   2f00c:	ldr    x21, [x21]
   2f010:	mov    x1, x20
   2f014:	add    x8, sp, #1144
   2f018:	adrp   x0, 0x45000
   2f01c:	add    x0, x0, #336	// 0x45150 "CAN_RAW_FD_FRAMES"
   2f020:	bl     0x157d4 <(anonymous namespace)::errno_text(char const*, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   2f024:	ldr    x4, [sp, #1144]
   2f028:	adrp   x0, 0x69000
   2f02c:	add    x0, x0, #472	// 0x691d8 .data
   2f030:	adrp   x3, 0x45000
   2f034:	mov    x2, x21
   2f038:	add    x0, x0, #48
   2f03c:	add    x3, x3, #840	// 0x45348 "%s"
   2f040:	mov    w1, #40
   2f044:	bl     0x13220 <rcutils_log@plt>
   2f048:	ldr    x0, [sp, #1144]
   2f04c:	add    x1, sp, #1160
   2f050:	cmp    x0, x1
   2f054:	b.eq   0x2f520 <(anonymous namespace)::CanChannel::open()+0x890>
   2f058:	ldr    x1, [sp, #1160]
   2f05c:	add    x1, x1, #1
   2f060:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   2f064:	ldr    x21, [sp, #2208]
   2f068:	ldr    x22, [sp, #2216]
   2f06c:	add    x0, x19, #204
   2f070:	stlrb  wzr, [x0]
   2f074:	ldr    x1, [x19, #208]
   2f078:	add    x0, x19, #208
   2f07c:	cbnz   x1, 0x2f518 <(anonymous namespace)::CanChannel::open()+0x888>
   2f080:	ldr    w0, [x19, #200]
   2f084:	tbnz   w0, #31, 0x2ed50 <(anonymous namespace)::CanChannel::open()+0xc0>
   2f088:	bl     0x134f0 <close@plt>
   2f08c:	mov    w0, #-1
   2f090:	str    w0, [x19, #200]
   2f094:	b      0x2ed50 <(anonymous namespace)::CanChannel::open()+0xc0>
   2f098:	bl     0x12c30 <rcutils_logging_initialize@plt>
   2f09c:	cbz    w0, 0x2ecd8 <(anonymous namespace)::CanChannel::open()+0x48>
   2f0a0:	adrp   x20, 0x68000
   2f0a4:	mov    x2, #117
   2f0a8:	mov    x1, #1
   2f0ac:	adrp   x0, 0x44000
   2f0b0:	ldr    x20, [x20, #4048]	// GOT 0x68fd0 -> stderr
   2f0b4:	add    x0, x0, #4040	// 0x44fc8 "[rcutils|/src/Apex_Tools/native_ws/src/apex_can_bridge/src/apex_can_bridge_node.cpp:117] error initializing logging: "
   2f0b8:	ldr    x3, [x20]
   2f0bc:	str    x21, [sp, #2208]
   2f0c0:	add    x21, sp, #120
   2f0c4:	str    x22, [sp, #2216]
   2f0c8:	add    x22, sp, #1144
   2f0cc:	bl     0x13760 <fwrite@plt>
   2f0d0:	mov    x8, x21
   2f0d4:	bl     0x12f00 <rcutils_get_error_string@plt>
   2f0d8:	mov    x8, x22
   2f0dc:	bl     0x12f00 <rcutils_get_error_string@plt>
   2f0e0:	mov    x0, x22
   2f0e4:	bl     0x12c20 <strlen@plt>
   2f0e8:	mov    x2, x0
   2f0ec:	ldr    x3, [x20]
   2f0f0:	mov    x0, x21
   2f0f4:	mov    x1, #1
   2f0f8:	bl     0x13760 <fwrite@plt>
   2f0fc:	ldr    x3, [x20]
   2f100:	mov    x2, #1
   2f104:	mov    x1, x2
   2f108:	adrp   x0, 0x44000
   2f10c:	add    x0, x0, #1664	// 0x44680 "\n"
   2f110:	bl     0x13760 <fwrite@plt>
   2f114:	bl     0x131f0 <rcutils_reset_error@plt>
   2f118:	ldr    x21, [sp, #2208]
   2f11c:	ldr    x22, [sp, #2216]
   2f120:	b      0x2ecd8 <(anonymous namespace)::CanChannel::open()+0x48>
   2f124:	bl     0x13700 <std::thread::join()@plt>
   2f128:	b      0x2ee8c <(anonymous namespace)::CanChannel::open()+0x1fc>
   2f12c:	ldr    x21, [sp, #2208]
   2f130:	ldr    x22, [sp, #2216]
   2f134:	b      0x2ee78 <(anonymous namespace)::CanChannel::open()+0x1e8>
   2f138:	bl     0x12c30 <rcutils_logging_initialize@plt>
   2f13c:	cbz    w0, 0x2ed34 <(anonymous namespace)::CanChannel::open()+0xa4>
   2f140:	str    x21, [sp, #2208]
   2f144:	adrp   x21, 0x68000
   2f148:	mov    x2, #117
   2f14c:	mov    x1, #1
   2f150:	ldr    x21, [x21, #4048]	// GOT 0x68fd0 -> stderr
   2f154:	adrp   x0, 0x45000
   2f158:	add    x0, x0, #88	// 0x45058 "[rcutils|/src/Apex_Tools/native_ws/src/apex_can_bridge/src/apex_can_bridge_node.cpp:123] error initializing logging: "
   2f15c:	str    x22, [sp, #2216]
   2f160:	add    x22, sp, #120
   2f164:	str    x23, [sp, #2224]
   2f168:	ldr    x3, [x21]
   2f16c:	str    x24, [sp, #2232]
   2f170:	add    x23, sp, #1144
   2f174:	bl     0x13760 <fwrite@plt>
   2f178:	mov    x8, x22
   2f17c:	bl     0x12f00 <rcutils_get_error_string@plt>
   2f180:	mov    x8, x23
   2f184:	bl     0x12f00 <rcutils_get_error_string@plt>
   2f188:	mov    x0, x23
   2f18c:	bl     0x12c20 <strlen@plt>
   2f190:	mov    x2, x0
   2f194:	ldr    x3, [x21]
   2f198:	mov    x0, x22
   2f19c:	mov    x1, #1
   2f1a0:	bl     0x13760 <fwrite@plt>
   2f1a4:	ldr    x3, [x21]
   2f1a8:	mov    x2, #1
   2f1ac:	mov    x1, x2
   2f1b0:	adrp   x0, 0x44000
   2f1b4:	add    x0, x0, #1664	// 0x44680 "\n"
   2f1b8:	bl     0x13760 <fwrite@plt>
   2f1bc:	bl     0x131f0 <rcutils_reset_error@plt>
   2f1c0:	ldr    x21, [sp, #2208]
   2f1c4:	ldr    x22, [sp, #2216]
   2f1c8:	ldr    x23, [sp, #2224]
   2f1cc:	ldr    x24, [sp, #2232]
   2f1d0:	b      0x2ed34 <(anonymous namespace)::CanChannel::open()+0xa4>
   2f1d4:	ldr    x20, [x19, #144]
   2f1d8:	str    x22, [sp, #2216]
   2f1dc:	ldr    x22, [x19, #152]
   2f1e0:	str    x21, [sp, #2208]
   2f1e4:	str    x23, [sp, #2224]
   2f1e8:	str    x24, [sp, #2232]
   2f1ec:	str    x25, [sp, #2240]
   2f1f0:	add    x25, sp, #24
   2f1f4:	str    x26, [sp, #2248]
   2f1f8:	add    x26, sp, #32
   2f1fc:	cmp    x20, x22
   2f200:	b.eq   0x2f2f4 <(anonymous namespace)::CanChannel::open()+0x664>
   2f204:	add    x25, sp, #24
   2f208:	add    x26, sp, #32
   2f20c:	mov    x4, #0
   2f210:	mov    w23, #2047
   2f214:	mov    w24, #-1610612737
   2f218:	stp    xzr, xzr, [sp, #32]
   2f21c:	str    xzr, [sp, #48]
   2f220:	str    x27, [sp, #2256]
   2f224:	mov    x27, #0
   2f228:	b      0x2f248 <(anonymous namespace)::CanChannel::open()+0x5b8>
   2f22c:	b.eq   0x2f2ac <(anonymous namespace)::CanChannel::open()+0x61c>
   2f230:	ldr    x0, [sp, #24]
   2f234:	str    x0, [x4], #8
   2f238:	str    x4, [sp, #40]
   2f23c:	add    x20, x20, #4
   2f240:	cmp    x22, x20
   2f244:	b.eq   0x2f2c4 <(anonymous namespace)::CanChannel::open()+0x634>
   2f248:	ldr    w0, [x19, #100]
   2f24c:	ldr    w21, [x20]
   2f250:	cmp    w0, #1
   2f254:	b.eq   0x2f29c <(anonymous namespace)::CanChannel::open()+0x60c>
   2f258:	stp    w21, w23, [sp, #24]
   2f25c:	cmp    x27, x4
   2f260:	cbz    w0, 0x2f22c <(anonymous namespace)::CanChannel::open()+0x59c>
   2f264:	b.eq   0x2f45c <(anonymous namespace)::CanChannel::open()+0x7cc>
   2f268:	ldr    x0, [sp, #24]
   2f26c:	str    x0, [x4], #8
   2f270:	str    x4, [sp, #40]
   2f274:	orr    w21, w21, #0x80000000
   2f278:	stp    w21, w24, [sp, #24]
   2f27c:	cmp    x4, x27
   2f280:	b.ne   0x2f230 <(anonymous namespace)::CanChannel::open()+0x5a0>
   2f284:	mov    x1, x4
   2f288:	mov    x2, x25
   2f28c:	mov    x0, x26
   2f290:	bl     0x2eb60 <void std::vector<can_filter, std::allocator<can_filter> >::_M_realloc_insert<can_filter>(__gnu_cxx::__normal_iterator<can_filter*, std::vector<can_filter, std::allocator<can_filter> > >, can_filter&&)>
   2f294:	ldp    x4, x27, [sp, #40]
   2f298:	b      0x2f23c <(anonymous namespace)::CanChannel::open()+0x5ac>
   2f29c:	orr    w21, w21, #0x80000000
   2f2a0:	stp    w21, w24, [sp, #24]
   2f2a4:	cmp    x27, x4
   2f2a8:	b.ne   0x2f230 <(anonymous namespace)::CanChannel::open()+0x5a0>
   2f2ac:	mov    x1, x27
   2f2b0:	mov    x2, x25
   2f2b4:	mov    x0, x26
   2f2b8:	bl     0x2eb60 <void std::vector<can_filter, std::allocator<can_filter> >::_M_realloc_insert<can_filter>(__gnu_cxx::__normal_iterator<can_filter*, std::vector<can_filter, std::allocator<can_filter> > >, can_filter&&)>
   2f2bc:	ldp    x4, x27, [sp, #40]
   2f2c0:	b      0x2f23c <(anonymous namespace)::CanChannel::open()+0x5ac>
   2f2c4:	ldr    w0, [x19, #200]
   2f2c8:	mov    w2, #1
   2f2cc:	ldr    x20, [sp, #32]
   2f2d0:	mov    w1, #101
   2f2d4:	sub    w4, w4, w20
   2f2d8:	mov    x3, x20
   2f2dc:	bl     0x12ec0 <setsockopt@plt>
   2f2e0:	cbz    x20, 0x2f474 <(anonymous namespace)::CanChannel::open()+0x7e4>
   2f2e4:	sub    x1, x27, x20
   2f2e8:	mov    x0, x20
   2f2ec:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   2f2f0:	ldr    x27, [sp, #2256]
   2f2f4:	mov    w1, #1
   2f2f8:	add    x0, x19, #204
   2f2fc:	stlrb  w1, [x0]
   2f300:	mov    x0, #32
   2f304:	str    xzr, [sp, #24]
   2f308:	bl     0x131c0 <operator new(unsigned long)@plt>
   2f30c:	mov    x3, x0
   2f310:	adrp   x4, 0x66000
   2f314:	add    x4, x4, #3952	// 0x66f70 .data.rel.ro
   2f318:	add    x4, x4, #16
   2f31c:	adrp   x5, 0x3e000
   2f320:	add    x5, x5, #3808	// 0x3eee0 .text
   2f324:	stp    x4, x19, [x3]
   2f328:	mov    x1, x26
   2f32c:	stp    x5, xzr, [x3, #16]
   2f330:	mov    x0, x25
   2f334:	mov    x2, #0
   2f338:	str    x3, [sp, #32]
   2f33c:	bl     0x130f0 <std::thread::_M_start_thread(std::unique_ptr<std::thread::_State, std::default_delete<std::thread::_State> >, void (*)())@plt>
   2f340:	ldr    x0, [sp, #32]
   2f344:	cbz    x0, 0x2f354 <(anonymous namespace)::CanChannel::open()+0x6c4>
   2f348:	ldr    x1, [x0]
   2f34c:	ldr    x1, [x1, #8]
   2f350:	blr    x1
   2f354:	ldr    x0, [x19, #208]
   2f358:	cbnz   x0, 0x2f728 <(anonymous namespace)::CanChannel::open()+0xa98>
   2f35c:	adrp   x0, 0x68000
   2f360:	ldr    x1, [sp, #24]
   2f364:	str    x1, [x19, #208]
   2f368:	ldr    x0, [x0, #3856]	// GOT 0x68f10 -> g_rcutils_logging_initialized
   2f36c:	ldrb   w0, [x0]
   2f370:	cbz    w0, 0x2f5dc <(anonymous namespace)::CanChannel::open()+0x94c>
   2f374:	ldr    x0, [x19]
   2f378:	cbz    x0, 0x2f380 <(anonymous namespace)::CanChannel::open()+0x6f0>
   2f37c:	ldr    x0, [x0]
   2f380:	mov    w1, #20
   2f384:	bl     0x130d0 <rcutils_logging_logger_is_enabled_for@plt>
   2f388:	ands   w20, w0, #0xff
   2f38c:	b.eq   0x2f454 <(anonymous namespace)::CanChannel::open()+0x7c4>
   2f390:	ldr    x22, [x19]
   2f394:	cbz    x22, 0x2f39c <(anonymous namespace)::CanChannel::open()+0x70c>
   2f398:	ldr    x22, [x22]
   2f39c:	adrp   x0, 0x44000
   2f3a0:	ldp    w2, w1, [x19, #96]
   2f3a4:	add    x0, x0, #4032	// 0x44fc0 "classic"
   2f3a8:	adrp   x21, 0x44000
   2f3ac:	add    x21, x21, #4024	// 0x44fb8 "fd"
   2f3b0:	cmp    w2, #1
   2f3b4:	csel   x21, x21, x0, eq
   2f3b8:	ldr    x23, [x19, #32]
   2f3bc:	ldr    x24, [x19, #64]
   2f3c0:	ldp    x25, x19, [x19, #104]
   2f3c4:	cmp    w1, #1
   2f3c8:	b.eq   0x2f658 <(anonymous namespace)::CanChannel::open()+0x9c8>
   2f3cc:	cmp    w1, #2
   2f3d0:	b.eq   0x2f5c8 <(anonymous namespace)::CanChannel::open()+0x938>
   2f3d4:	adrp   x1, 0x45000
   2f3d8:	add    x0, sp, #1144
   2f3dc:	add    x1, x1, #768	// 0x45300 "standard"
   2f3e0:	bl     0x156e4 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   2f3e4:	ldr    x0, [sp, #1144]
   2f3e8:	stp    x19, x0, [sp]
   2f3ec:	adrp   x0, 0x69000
   2f3f0:	add    x0, x0, #472	// 0x691d8 .data
   2f3f4:	adrp   x3, 0x45000
   2f3f8:	mov    x7, x25
   2f3fc:	mov    x6, x21
   2f400:	mov    x5, x24
   2f404:	mov    x4, x23
   2f408:	mov    x2, x22
   2f40c:	add    x3, x3, #784	// 0x45310 "%s opened on %s mode=%s nominal=%ld data=%ld frame_type=%s"
   2f410:	add    x0, x0, #120
   2f414:	mov    w1, #20
   2f418:	bl     0x13220 <rcutils_log@plt>
   2f41c:	ldr    x0, [sp, #1144]
   2f420:	add    x1, sp, #1160
   2f424:	cmp    x0, x1
   2f428:	b.eq   0x2f438 <(anonymous namespace)::CanChannel::open()+0x7a8>
   2f42c:	ldr    x1, [sp, #1160]
   2f430:	add    x1, x1, #1
   2f434:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   2f438:	ldr    x21, [sp, #2208]
   2f43c:	ldr    x22, [sp, #2216]
   2f440:	ldr    x23, [sp, #2224]
   2f444:	ldr    x24, [sp, #2232]
   2f448:	ldr    x25, [sp, #2240]
   2f44c:	ldr    x26, [sp, #2248]
   2f450:	b      0x2ed54 <(anonymous namespace)::CanChannel::open()+0xc4>
   2f454:	mov    w20, #1
   2f458:	b      0x2f438 <(anonymous namespace)::CanChannel::open()+0x7a8>
   2f45c:	mov    x1, x27
   2f460:	mov    x2, x25
   2f464:	mov    x0, x26
   2f468:	bl     0x2eb60 <void std::vector<can_filter, std::allocator<can_filter> >::_M_realloc_insert<can_filter>(__gnu_cxx::__normal_iterator<can_filter*, std::vector<can_filter, std::allocator<can_filter> > >, can_filter&&)>
   2f46c:	ldp    x4, x27, [sp, #40]
   2f470:	b      0x2f274 <(anonymous namespace)::CanChannel::open()+0x5e4>
   2f474:	ldr    x27, [sp, #2256]
   2f478:	b      0x2f2f4 <(anonymous namespace)::CanChannel::open()+0x664>
   2f47c:	bl     0x12c30 <rcutils_logging_initialize@plt>
   2f480:	cbz    w0, 0x2edec <(anonymous namespace)::CanChannel::open()+0x15c>
   2f484:	str    x21, [sp, #2208]
   2f488:	adrp   x21, 0x68000
   2f48c:	mov    x2, #117
   2f490:	mov    x1, #1
   2f494:	ldr    x21, [x21, #4048]	// GOT 0x68fd0 -> stderr
   2f498:	adrp   x0, 0x45000
   2f49c:	add    x0, x0, #360	// 0x45168 "[rcutils|/src/Apex_Tools/native_ws/src/apex_can_bridge/src/apex_can_bridge_node.cpp:139] error initializing logging: "
   2f4a0:	str    x22, [sp, #2216]
   2f4a4:	add    x22, sp, #120
   2f4a8:	str    x23, [sp, #2224]
   2f4ac:	ldr    x3, [x21]
   2f4b0:	str    x24, [sp, #2232]
   2f4b4:	add    x23, sp, #1144
   2f4b8:	bl     0x13760 <fwrite@plt>
   2f4bc:	mov    x8, x22
   2f4c0:	bl     0x12f00 <rcutils_get_error_string@plt>
   2f4c4:	mov    x8, x23
   2f4c8:	bl     0x12f00 <rcutils_get_error_string@plt>
   2f4cc:	mov    x0, x23
   2f4d0:	bl     0x12c20 <strlen@plt>
   2f4d4:	mov    x2, x0
   2f4d8:	ldr    x3, [x21]
   2f4dc:	mov    x0, x22
   2f4e0:	mov    x1, #1
   2f4e4:	bl     0x13760 <fwrite@plt>
   2f4e8:	ldr    x3, [x21]
   2f4ec:	mov    x2, #1
   2f4f0:	mov    x1, x2
   2f4f4:	adrp   x0, 0x44000
   2f4f8:	add    x0, x0, #1664	// 0x44680 "\n"
   2f4fc:	bl     0x13760 <fwrite@plt>
   2f500:	bl     0x131f0 <rcutils_reset_error@plt>
   2f504:	ldr    x21, [sp, #2208]
   2f508:	ldr    x22, [sp, #2216]
   2f50c:	ldr    x23, [sp, #2224]
   2f510:	ldr    x24, [sp, #2232]
   2f514:	b      0x2edec <(anonymous namespace)::CanChannel::open()+0x15c>
   2f518:	bl     0x13700 <std::thread::join()@plt>
   2f51c:	b      0x2f080 <(anonymous namespace)::CanChannel::open()+0x3f0>
   2f520:	ldr    x21, [sp, #2208]
   2f524:	ldr    x22, [sp, #2216]
   2f528:	b      0x2f06c <(anonymous namespace)::CanChannel::open()+0x3dc>
   2f52c:	bl     0x12c30 <rcutils_logging_initialize@plt>
   2f530:	cbz    w0, 0x2eee4 <(anonymous namespace)::CanChannel::open()+0x254>
   2f534:	str    x21, [sp, #2208]
   2f538:	adrp   x21, 0x68000
   2f53c:	mov    x2, #117
   2f540:	mov    x1, #1
   2f544:	ldr    x21, [x21, #4048]	// GOT 0x68fd0 -> stderr
   2f548:	adrp   x0, 0x45000
   2f54c:	add    x0, x0, #496	// 0x451f0 "[rcutils|/src/Apex_Tools/native_ws/src/apex_can_bridge/src/apex_can_bridge_node.cpp:148] error initializing logging: "
   2f550:	str    x22, [sp, #2216]
   2f554:	add    x22, sp, #120
   2f558:	str    x23, [sp, #2224]
   2f55c:	ldr    x3, [x21]
   2f560:	str    x24, [sp, #2232]
   2f564:	add    x23, sp, #1144
   2f568:	bl     0x13760 <fwrite@plt>
   2f56c:	mov    x8, x22
   2f570:	bl     0x12f00 <rcutils_get_error_string@plt>
   2f574:	mov    x8, x23
   2f578:	bl     0x12f00 <rcutils_get_error_string@plt>
   2f57c:	mov    x0, x23
   2f580:	bl     0x12c20 <strlen@plt>
   2f584:	mov    x2, x0
   2f588:	ldr    x3, [x21]
   2f58c:	mov    x0, x22
   2f590:	mov    x1, #1
   2f594:	bl     0x13760 <fwrite@plt>
   2f598:	ldr    x3, [x21]
   2f59c:	mov    x2, #1
   2f5a0:	mov    x1, x2
   2f5a4:	adrp   x0, 0x44000
   2f5a8:	add    x0, x0, #1664	// 0x44680 "\n"
   2f5ac:	bl     0x13760 <fwrite@plt>
   2f5b0:	bl     0x131f0 <rcutils_reset_error@plt>
   2f5b4:	ldr    x21, [sp, #2208]
   2f5b8:	ldr    x22, [sp, #2216]
   2f5bc:	ldr    x23, [sp, #2224]
   2f5c0:	ldr    x24, [sp, #2232]
   2f5c4:	b      0x2eee4 <(anonymous namespace)::CanChannel::open()+0x254>
   2f5c8:	add    x0, sp, #1144
   2f5cc:	adrp   x1, 0x45000
   2f5d0:	add    x1, x1, #760	// 0x452f8 "both"
   2f5d4:	bl     0x156e4 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   2f5d8:	b      0x2f3e4 <(anonymous namespace)::CanChannel::open()+0x754>
   2f5dc:	bl     0x12c30 <rcutils_logging_initialize@plt>
   2f5e0:	cbz    w0, 0x2f374 <(anonymous namespace)::CanChannel::open()+0x6e4>
   2f5e4:	adrp   x20, 0x68000
   2f5e8:	mov    x2, #117
   2f5ec:	mov    x1, #1
   2f5f0:	add    x21, sp, #120
   2f5f4:	ldr    x20, [x20, #4048]	// GOT 0x68fd0 -> stderr
   2f5f8:	adrp   x0, 0x45000
   2f5fc:	add    x0, x0, #624	// 0x45270 "[rcutils|/src/Apex_Tools/native_ws/src/apex_can_bridge/src/apex_can_bridge_node.cpp:156] error initializing logging: "
   2f600:	add    x22, sp, #1144
   2f604:	ldr    x3, [x20]
   2f608:	bl     0x13760 <fwrite@plt>
   2f60c:	mov    x8, x21
   2f610:	bl     0x12f00 <rcutils_get_error_string@plt>
   2f614:	mov    x8, x22
   2f618:	bl     0x12f00 <rcutils_get_error_string@plt>
   2f61c:	mov    x0, x22
   2f620:	bl     0x12c20 <strlen@plt>
   2f624:	mov    x2, x0
   2f628:	ldr    x3, [x20]
   2f62c:	mov    x0, x21
   2f630:	mov    x1, #1
   2f634:	bl     0x13760 <fwrite@plt>
   2f638:	ldr    x3, [x20]
   2f63c:	mov    x2, #1
   2f640:	mov    x1, x2
   2f644:	adrp   x0, 0x44000
   2f648:	add    x0, x0, #1664	// 0x44680 "\n"
   2f64c:	bl     0x13760 <fwrite@plt>
   2f650:	bl     0x131f0 <rcutils_reset_error@plt>
   2f654:	b      0x2f374 <(anonymous namespace)::CanChannel::open()+0x6e4>
   2f658:	add    x0, sp, #1144
   2f65c:	adrp   x1, 0x45000
   2f660:	add    x1, x1, #744	// 0x452e8 "extended"
   2f664:	bl     0x156e4 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   2f668:	b      0x2f3e4 <(anonymous namespace)::CanChannel::open()+0x754>
   2f66c:	bl     0x12c30 <rcutils_logging_initialize@plt>
   2f670:	cbz    w0, 0x2efe0 <(anonymous namespace)::CanChannel::open()+0x350>
   2f674:	str    x21, [sp, #2208]
   2f678:	adrp   x21, 0x68000
   2f67c:	mov    x2, #117
   2f680:	mov    x1, #1
   2f684:	ldr    x21, [x21, #4048]	// GOT 0x68fd0 -> stderr
   2f688:	adrp   x0, 0x45000
   2f68c:	add    x0, x0, #216	// 0x450d8 "[rcutils|/src/Apex_Tools/native_ws/src/apex_can_bridge/src/apex_can_bridge_node.cpp:130] error initializing logging: "
   2f690:	str    x22, [sp, #2216]
   2f694:	add    x22, sp, #120
   2f698:	str    x23, [sp, #2224]
   2f69c:	ldr    x3, [x21]
   2f6a0:	str    x24, [sp, #2232]
   2f6a4:	add    x23, sp, #1144
   2f6a8:	bl     0x13760 <fwrite@plt>
   2f6ac:	mov    x8, x22
   2f6b0:	bl     0x12f00 <rcutils_get_error_string@plt>
   2f6b4:	mov    x8, x23
   2f6b8:	bl     0x12f00 <rcutils_get_error_string@plt>
   2f6bc:	mov    x0, x23
   2f6c0:	bl     0x12c20 <strlen@plt>
   2f6c4:	mov    x2, x0
   2f6c8:	ldr    x3, [x21]
   2f6cc:	mov    x0, x22
   2f6d0:	mov    x1, #1
   2f6d4:	bl     0x13760 <fwrite@plt>
   2f6d8:	ldr    x3, [x21]
   2f6dc:	mov    x2, #1
   2f6e0:	mov    x1, x2
   2f6e4:	adrp   x0, 0x44000
   2f6e8:	add    x0, x0, #1664	// 0x44680 "\n"
   2f6ec:	bl     0x13760 <fwrite@plt>
   2f6f0:	bl     0x131f0 <rcutils_reset_error@plt>
   2f6f4:	ldr    x21, [sp, #2208]
   2f6f8:	ldr    x22, [sp, #2216]
   2f6fc:	ldr    x23, [sp, #2224]
   2f700:	ldr    x24, [sp, #2232]
   2f704:	b      0x2efe0 <(anonymous namespace)::CanChannel::open()+0x350>
   2f708:	str    x21, [sp, #2208]
   2f70c:	str    x22, [sp, #2216]
   2f710:	str    x23, [sp, #2224]
   2f714:	str    x24, [sp, #2232]
   2f718:	str    x25, [sp, #2240]
   2f71c:	str    x26, [sp, #2248]
   2f720:	str    x27, [sp, #2256]
   2f724:	bl     0x12c80 <__stack_chk_fail@plt>
   2f728:	str    x27, [sp, #2256]
   2f72c:	bl     0x12bc0 <std::terminate()@plt>
   2f730:	ldr    x1, [sp, #32]
   2f734:	str    x27, [sp, #2256]
   2f738:	mov    x19, x0
   2f73c:	cbz    x1, 0x2f750 <(anonymous namespace)::CanChannel::open()+0xac0>
   2f740:	ldr    x2, [x1]
   2f744:	mov    x0, x1
   2f748:	ldr    x1, [x2, #8]
   2f74c:	blr    x1
   2f750:	mov    x0, x19
   2f754:	bl     0x13770 <_Unwind_Resume@plt>
   2f758:	str    x23, [sp, #2224]
   2f75c:	str    x24, [sp, #2232]
   2f760:	str    x25, [sp, #2240]
   2f764:	str    x26, [sp, #2248]
   2f768:	ldr    x2, [sp, #1144]
   2f76c:	add    x1, sp, #1160
   2f770:	str    x27, [sp, #2256]
   2f774:	mov    x19, x0
   2f778:	cmp    x2, x1
   2f77c:	b.eq   0x2f750 <(anonymous namespace)::CanChannel::open()+0xac0>
   2f780:	ldr    x1, [sp, #1160]
   2f784:	mov    x0, x2
   2f788:	add    x1, x1, #1
   2f78c:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   2f790:	b      0x2f750 <(anonymous namespace)::CanChannel::open()+0xac0>
   2f794:	b      0x2f758 <(anonymous namespace)::CanChannel::open()+0xac8>
   2f798:	b      0x2f768 <(anonymous namespace)::CanChannel::open()+0xad8>
   2f79c:	str    x21, [sp, #2208]
   2f7a0:	str    x22, [sp, #2216]
   2f7a4:	str    x23, [sp, #2224]
   2f7a8:	str    x24, [sp, #2232]
   2f7ac:	str    x25, [sp, #2240]
   2f7b0:	str    x26, [sp, #2248]
   2f7b4:	b      0x2f768 <(anonymous namespace)::CanChannel::open()+0xad8>
   2f7b8:	b      0x2f758 <(anonymous namespace)::CanChannel::open()+0xac8>
   2f7bc:	ldr    x2, [sp, #32]
   2f7c0:	mov    x19, x0
   2f7c4:	ldr    x1, [sp, #48]
   2f7c8:	sub    x1, x1, x2
   2f7cc:	cbz    x2, 0x2f750 <(anonymous namespace)::CanChannel::open()+0xac0>
   2f7d0:	mov    x0, x2
   2f7d4:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   2f7d8:	b      0x2f750 <(anonymous namespace)::CanChannel::open()+0xac0>
