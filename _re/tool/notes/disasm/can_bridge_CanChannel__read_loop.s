# (anonymous namespace)::CanChannel::read_loop()

root/opt/kernelmind/apex_tool/install/lib/apex_can_bridge/apex_can_bridge_node:	file format elf64-littleaarch64

Disassembly of section .text:

000000000003eee0 <(anonymous namespace)::CanChannel::read_loop()>:
   3eee0:	stp    x29, x30, [sp, #-96]!
   3eee4:	mov    x29, sp
   3eee8:	stp    x19, x20, [sp, #16]
   3eeec:	stp    x21, x22, [sp, #32]
   3eef0:	stp    x23, x24, [sp, #48]
   3eef4:	stp    x25, x26, [sp, #64]
   3eef8:	stp    x27, x28, [sp, #80]
   3eefc:	sub    sp, sp, #2176
   3ef00:	str    xzr, [sp, #1024]
   3ef04:	adrp   x1, 0x68000
   3ef08:	adrp   x21, 0x68000
   3ef0c:	adrp   x22, 0x69000
   3ef10:	ldr    x1, [x1, #3864]	// GOT 0x68f18 -> __stack_chk_guard
   3ef14:	add    x24, x22, #472	// 0x691d8 .data
   3ef18:	ldr    x23, [x21, #3856]	// GOT 0x68f10 -> g_rcutils_logging_initialized
   3ef1c:	mov    x19, x0
   3ef20:	add    x20, x0, #204
   3ef24:	add    x25, x24, #312
   3ef28:	ldr    x0, [x1]
   3ef2c:	str    x0, [sp, #2168]
   3ef30:	mov    x0, #0
   3ef34:      	nop
   3ef38:	ldarb  w0, [x20]
   3ef3c:	tst    w0, #0xff
   3ef40:	b.eq   0x3f068 <(anonymous namespace)::CanChannel::read_loop()+0x188>
   3ef44:	ldr    w1, [x19, #96]
   3ef48:	ldr    w0, [x19, #200]
   3ef4c:	cmp    w1, #1
   3ef50:	b.eq   0x3f0a4 <(anonymous namespace)::CanChannel::read_loop()+0x1c4>
   3ef54:	add    x1, sp, #48
   3ef58:	mov    x2, #16
   3ef5c:	stp    xzr, xzr, [sp, #48]
   3ef60:	bl     0x12ef0 <read@plt>
   3ef64:	cmp    x0, #16
   3ef68:	b.eq   0x3f1a8 <(anonymous namespace)::CanChannel::read_loop()+0x2c8>
   3ef6c:	tbz    x0, #63, 0x3ef38 <(anonymous namespace)::CanChannel::read_loop()+0x58>
   3ef70:	bl     0x133b0 <__errno_location@plt>
   3ef74:	mov    x27, x0
   3ef78:	ldr    w0, [x0]
   3ef7c:	cmp    w0, #11
   3ef80:	b.eq   0x3f1c0 <(anonymous namespace)::CanChannel::read_loop()+0x2e0>
   3ef84:	ldrb   w0, [x23]
   3ef88:	ldr    x27, [x19, #16]
   3ef8c:	cbz    w0, 0x3f230 <(anonymous namespace)::CanChannel::read_loop()+0x350>
   3ef90:	ldr    x0, [x19]
   3ef94:	cbz    x0, 0x3ef9c <(anonymous namespace)::CanChannel::read_loop()+0xbc>
   3ef98:	ldr    x0, [x0]
   3ef9c:	mov    w1, #40
   3efa0:	bl     0x130d0 <rcutils_logging_logger_is_enabled_for@plt>
   3efa4:	tst    w0, #0xff
   3efa8:	b.eq   0x3ef38 <(anonymous namespace)::CanChannel::read_loop()+0x58>
   3efac:	add    x26, sp, #16
   3efb0:	mov    x0, x27
   3efb4:	mov    x8, x26
   3efb8:	bl     0x130b0 <rclcpp::Clock::now()@plt>
   3efbc:	mov    x0, x26
   3efc0:	bl     0x12f20 <rclcpp::Time::nanoseconds() const@plt>
   3efc4:	mov    x1, x0
   3efc8:	mov    x0, x26
   3efcc:	mov    x26, x1
   3efd0:	bl     0x13240 <rclcpp::Time::~Time()@plt>
   3efd4:	adrp   x1, 0x69000
   3efd8:	add    x0, x1, #880	// 0x69370 .bss
   3efdc:	mov    x2, #37888
   3efe0:	movk   x2, #30517, lsl #16
   3efe4:	ldr    x0, [x0, #56]
   3efe8:	add    x0, x0, x2
   3efec:	cmp    x0, x26
   3eff0:	b.gt   0x3ef38 <(anonymous namespace)::CanChannel::read_loop()+0x58>
   3eff4:	add    x1, x1, #880	// 0x69370 .bss
   3eff8:	ldr    x27, [x19]
   3effc:	str    x26, [x1, #56]
   3f000:	cbz    x27, 0x3f008 <(anonymous namespace)::CanChannel::read_loop()+0x128>
   3f004:	ldr    x27, [x27]
   3f008:	add    x1, x19, #64
   3f00c:	add    x8, sp, #1144
   3f010:	adrp   x0, 0x45000
   3f014:	add    x0, x0, #2800	// 0x45af0 "CAN RX"
   3f018:	bl     0x157d4 <(anonymous namespace)::errno_text(char const*, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   3f01c:	ldr    x4, [sp, #1144]
   3f020:	add    x0, x22, #472	// 0x691d8 .data
   3f024:	adrp   x3, 0x45000
   3f028:	mov    x2, x27
   3f02c:	add    x0, x0, #312
   3f030:	add    x3, x3, #840	// 0x45348 "%s"
   3f034:	mov    w1, #40
   3f038:	bl     0x13220 <rcutils_log@plt>
   3f03c:	ldr    x0, [sp, #1144]
   3f040:	add    x1, sp, #1160
   3f044:	cmp    x0, x1
   3f048:	b.eq   0x3ef38 <(anonymous namespace)::CanChannel::read_loop()+0x58>
   3f04c:	ldr    x1, [sp, #1160]
   3f050:	add    x1, x1, #1
   3f054:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   3f058:	ldarb  w0, [x20]
   3f05c:	tst    w0, #0xff
   3f060:	b.ne   0x3ef44 <(anonymous namespace)::CanChannel::read_loop()+0x64>
   3f064:      	nop
   3f068:	adrp   x0, 0x68000
   3f06c:	ldr    x0, [x0, #3864]	// GOT 0x68f18 -> __stack_chk_guard
   3f070:	ldr    x2, [sp, #2168]
   3f074:	ldr    x1, [x0]
   3f078:	subs   x2, x2, x1
   3f07c:	mov    x1, #0
   3f080:	b.ne   0x3f338 <(anonymous namespace)::CanChannel::read_loop()+0x458>
   3f084:	add    sp, sp, #2176
   3f088:	ldp    x19, x20, [sp, #16]
   3f08c:	ldp    x21, x22, [sp, #32]
   3f090:	ldp    x23, x24, [sp, #48]
   3f094:	ldp    x25, x26, [sp, #64]
   3f098:	ldp    x27, x28, [sp, #80]
   3f09c:	ldp    x29, x30, [sp], #96
   3f0a0:      	ret
   3f0a4:	movi   v0.4s, #0
   3f0a8:	add    x1, sp, #48
   3f0ac:	str    xzr, [x1, #64]
   3f0b0:	mov    x2, #72
   3f0b4:	stp    q0, q0, [x1]
   3f0b8:	stp    q0, q0, [x1, #32]
   3f0bc:	bl     0x12ef0 <read@plt>
   3f0c0:	cmp    x0, #16
   3f0c4:	b.eq   0x3f1a8 <(anonymous namespace)::CanChannel::read_loop()+0x2c8>
   3f0c8:	cmp    x0, #72
   3f0cc:	b.eq   0x3f1a8 <(anonymous namespace)::CanChannel::read_loop()+0x2c8>
   3f0d0:	tbz    x0, #63, 0x3ef38 <(anonymous namespace)::CanChannel::read_loop()+0x58>
   3f0d4:	bl     0x133b0 <__errno_location@plt>
   3f0d8:	mov    x27, x0
   3f0dc:	ldr    w0, [x0]
   3f0e0:	cmp    w0, #11
   3f0e4:	b.eq   0x3f1f8 <(anonymous namespace)::CanChannel::read_loop()+0x318>
   3f0e8:	ldr    x0, [x21, #3856]
   3f0ec:	ldr    x27, [x19, #16]
   3f0f0:	ldrb   w0, [x0]
   3f0f4:	cbz    w0, 0x3f2b4 <(anonymous namespace)::CanChannel::read_loop()+0x3d4>
   3f0f8:	ldr    x0, [x19]
   3f0fc:	cbz    x0, 0x3f104 <(anonymous namespace)::CanChannel::read_loop()+0x224>
   3f100:	ldr    x0, [x0]
   3f104:	mov    w1, #40
   3f108:	bl     0x130d0 <rcutils_logging_logger_is_enabled_for@plt>
   3f10c:	tst    w0, #0xff
   3f110:	b.eq   0x3ef38 <(anonymous namespace)::CanChannel::read_loop()+0x58>
   3f114:	add    x26, sp, #16
   3f118:	mov    x0, x27
   3f11c:	mov    x8, x26
   3f120:	bl     0x130b0 <rclcpp::Clock::now()@plt>
   3f124:	mov    x0, x26
   3f128:	bl     0x12f20 <rclcpp::Time::nanoseconds() const@plt>
   3f12c:	mov    x1, x0
   3f130:	mov    x0, x26
   3f134:	mov    x26, x1
   3f138:	bl     0x13240 <rclcpp::Time::~Time()@plt>
   3f13c:	adrp   x1, 0x69000
   3f140:	add    x0, x1, #880	// 0x69370 .bss
   3f144:	mov    x2, #37888
   3f148:	movk   x2, #30517, lsl #16
   3f14c:	ldr    x0, [x0, #48]
   3f150:	add    x0, x0, x2
   3f154:	cmp    x0, x26
   3f158:	b.gt   0x3ef38 <(anonymous namespace)::CanChannel::read_loop()+0x58>
   3f15c:	add    x1, x1, #880	// 0x69370 .bss
   3f160:	ldr    x27, [x19]
   3f164:	str    x26, [x1, #48]
   3f168:	cbz    x27, 0x3f170 <(anonymous namespace)::CanChannel::read_loop()+0x290>
   3f16c:	ldr    x27, [x27]
   3f170:	add    x1, x19, #64
   3f174:	add    x8, sp, #1144
   3f178:	adrp   x0, 0x45000
   3f17c:	add    x0, x0, #2664	// 0x45a68 "CAN FD RX"
   3f180:	bl     0x157d4 <(anonymous namespace)::errno_text(char const*, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   3f184:	ldr    x4, [sp, #1144]
   3f188:	add    x0, x22, #472	// 0x691d8 .data
   3f18c:	adrp   x3, 0x45000
   3f190:	mov    x2, x27
   3f194:	add    x0, x0, #288
   3f198:	add    x3, x3, #840	// 0x45348 "%s"
   3f19c:	mov    w1, #40
   3f1a0:	bl     0x13220 <rcutils_log@plt>
   3f1a4:	b      0x3f03c <(anonymous namespace)::CanChannel::read_loop()+0x15c>
   3f1a8:	ldrb   w2, [sp, #52]
   3f1ac:	add    x3, sp, #56
   3f1b0:	ldr    w1, [sp, #48]
   3f1b4:	mov    x0, x19
   3f1b8:	bl     0x3eaa0 <(anonymous namespace)::CanChannel::publish_frame(unsigned int, unsigned char, unsigned char const*, unsigned char) (.constprop.0)>
   3f1bc:	b      0x3ef38 <(anonymous namespace)::CanChannel::read_loop()+0x58>
   3f1c0:	adrp   x0, 0x4a000
   3f1c4:	add    x26, sp, #16
   3f1c8:	ldr    q0, [x0, #2672]	// 0x4aa70 q 000000000000000040420f0000000000
   3f1cc:	str    q0, [sp, #16]
   3f1d0:	b      0x3f1e0 <(anonymous namespace)::CanChannel::read_loop()+0x300>
   3f1d4:	ldr    w0, [x27]
   3f1d8:	cmp    w0, #4
   3f1dc:	b.ne   0x3ef38 <(anonymous namespace)::CanChannel::read_loop()+0x58>
   3f1e0:	mov    x1, x26
   3f1e4:	mov    x0, x26
   3f1e8:	bl     0x13060 <nanosleep@plt>
   3f1ec:	cmn    w0, #1
   3f1f0:	b.eq   0x3f1d4 <(anonymous namespace)::CanChannel::read_loop()+0x2f4>
   3f1f4:	b      0x3ef38 <(anonymous namespace)::CanChannel::read_loop()+0x58>
   3f1f8:	adrp   x0, 0x4a000
   3f1fc:	add    x26, sp, #16
   3f200:	ldr    q0, [x0, #2672]	// 0x4aa70 q 000000000000000040420f0000000000
   3f204:	str    q0, [sp, #16]
   3f208:	b      0x3f218 <(anonymous namespace)::CanChannel::read_loop()+0x338>
   3f20c:	ldr    w0, [x27]
   3f210:	cmp    w0, #4
   3f214:	b.ne   0x3ef38 <(anonymous namespace)::CanChannel::read_loop()+0x58>
   3f218:	mov    x1, x26
   3f21c:	mov    x0, x26
   3f220:	bl     0x13060 <nanosleep@plt>
   3f224:	cmn    w0, #1
   3f228:	b.eq   0x3f20c <(anonymous namespace)::CanChannel::read_loop()+0x32c>
   3f22c:	b      0x3ef38 <(anonymous namespace)::CanChannel::read_loop()+0x58>
   3f230:	bl     0x12c30 <rcutils_logging_initialize@plt>
   3f234:	cbz    w0, 0x3ef90 <(anonymous namespace)::CanChannel::read_loop()+0xb0>
   3f238:	adrp   x26, 0x68000
   3f23c:	add    x4, sp, #1144
   3f240:	mov    x2, #117
   3f244:	mov    x1, #1
   3f248:	ldr    x26, [x26, #4048]	// GOT 0x68fd0 -> stderr
   3f24c:	add    x28, sp, #120
   3f250:	adrp   x0, 0x45000
   3f254:	add    x0, x0, #2680	// 0x45a78 "[rcutils|/src/Apex_Tools/native_ws/src/apex_can_bridge/src/apex_can_bridge_node.cpp:265] error initializing logging: "
   3f258:	str    x4, [sp, #8]
   3f25c:	ldr    x3, [x26]
   3f260:	bl     0x13760 <fwrite@plt>
   3f264:	mov    x8, x28
   3f268:	bl     0x12f00 <rcutils_get_error_string@plt>
   3f26c:	ldr    x4, [sp, #8]
   3f270:	mov    x8, x4
   3f274:	bl     0x12f00 <rcutils_get_error_string@plt>
   3f278:	ldr    x0, [sp, #8]
   3f27c:	bl     0x12c20 <strlen@plt>
   3f280:	mov    x2, x0
   3f284:	ldr    x3, [x26]
   3f288:	mov    x0, x28
   3f28c:	mov    x1, #1
   3f290:	bl     0x13760 <fwrite@plt>
   3f294:	ldr    x3, [x26]
   3f298:	mov    x2, #1
   3f29c:	mov    x1, x2
   3f2a0:	adrp   x0, 0x44000
   3f2a4:	add    x0, x0, #1664	// 0x44680 "\n"
   3f2a8:	bl     0x13760 <fwrite@plt>
   3f2ac:	bl     0x131f0 <rcutils_reset_error@plt>
   3f2b0:	b      0x3ef90 <(anonymous namespace)::CanChannel::read_loop()+0xb0>
   3f2b4:	bl     0x12c30 <rcutils_logging_initialize@plt>
   3f2b8:	cbz    w0, 0x3f0f8 <(anonymous namespace)::CanChannel::read_loop()+0x218>
   3f2bc:	adrp   x26, 0x68000
   3f2c0:	add    x4, sp, #1144
   3f2c4:	mov    x2, #117
   3f2c8:	mov    x1, #1
   3f2cc:	ldr    x26, [x26, #4048]	// GOT 0x68fd0 -> stderr
   3f2d0:	add    x28, sp, #120
   3f2d4:	adrp   x0, 0x45000
   3f2d8:	add    x0, x0, #2528	// 0x459e0 "[rcutils|/src/Apex_Tools/native_ws/src/apex_can_bridge/src/apex_can_bridge_node.cpp:255] error initializing logging: "
   3f2dc:	str    x4, [sp, #8]
   3f2e0:	ldr    x3, [x26]
   3f2e4:	bl     0x13760 <fwrite@plt>
   3f2e8:	mov    x8, x28
   3f2ec:	bl     0x12f00 <rcutils_get_error_string@plt>
   3f2f0:	ldr    x4, [sp, #8]
   3f2f4:	mov    x8, x4
   3f2f8:	bl     0x12f00 <rcutils_get_error_string@plt>
   3f2fc:	ldr    x0, [sp, #8]
   3f300:	bl     0x12c20 <strlen@plt>
   3f304:	mov    x2, x0
   3f308:	ldr    x3, [x26]
   3f30c:	mov    x0, x28
   3f310:	mov    x1, #1
   3f314:	bl     0x13760 <fwrite@plt>
   3f318:	ldr    x3, [x26]
   3f31c:	mov    x2, #1
   3f320:	mov    x1, x2
   3f324:	adrp   x0, 0x44000
   3f328:	add    x0, x0, #1664	// 0x44680 "\n"
   3f32c:	bl     0x13760 <fwrite@plt>
   3f330:	bl     0x131f0 <rcutils_reset_error@plt>
   3f334:	b      0x3f0f8 <(anonymous namespace)::CanChannel::read_loop()+0x218>
   3f338:	bl     0x12c80 <__stack_chk_fail@plt>
   3f33c:	mov    x1, x0
   3f340:	mov    x0, x26
   3f344:	mov    x26, x1
   3f348:	bl     0x13240 <rclcpp::Time::~Time()@plt>
   3f34c:	mov    x0, x26
   3f350:	bl     0x12d50 <__cxa_begin_catch@plt>
   3f354:	adrp   x3, 0x68000
   3f358:	adrp   x0, 0x44000
   3f35c:	mov    x2, #76
   3f360:	add    x0, x0, #1448	// 0x445a8 "[rclcpp|logging.hpp] RCLCPP_ERROR_THROTTLE could not get current time stamp\n"
   3f364:	ldr    x3, [x3, #4048]	// GOT 0x68fd0 -> stderr
   3f368:	mov    x1, #1
   3f36c:	ldr    x3, [x3]
   3f370:	bl     0x13760 <fwrite@plt>
   3f374:	bl     0x13670 <__cxa_end_catch@plt>
   3f378:	mov    x26, #0
   3f37c:	mov    w1, #40
   3f380:	mov    x0, x25
   3f384:	adrp   x5, 0x44000
   3f388:	adrp   x4, 0x45000
   3f38c:	add    x5, x5, #1528	// 0x445f8 "/src/Apex_Tools/native_ws/src/apex_can_bridge/src/apex_can_bridge_node.cpp"
   3f390:	add    x4, x4, #2648	// 0x45a58 "read_loop"
   3f394:	adrp   x3, 0x44000
   3f398:	adrp   x2, 0x44000
   3f39c:	add    x3, x3, #1616	// 0x44650 "%s() at %s:%d getting current steady time failed\n"
   3f3a0:	add    x2, x2, #3080	// 0x44c08 .rodata
   3f3a4:	mov    w6, #265
   3f3a8:	bl     0x13220 <rcutils_log@plt>
   3f3ac:	adrp   x1, 0x69000
   3f3b0:	b      0x3eff4 <(anonymous namespace)::CanChannel::read_loop()+0x114>
   3f3b4:	ldr    x2, [sp, #1144]
   3f3b8:	add    x1, sp, #1160
   3f3bc:	mov    x19, x0
   3f3c0:	cmp    x2, x1
   3f3c4:	b.eq   0x3f3d8 <(anonymous namespace)::CanChannel::read_loop()+0x4f8>
   3f3c8:	ldr    x1, [sp, #1160]
   3f3cc:	mov    x0, x2
   3f3d0:	add    x1, x1, #1
   3f3d4:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   3f3d8:	mov    x0, x19
   3f3dc:	bl     0x13770 <_Unwind_Resume@plt>
   3f3e0:	mov    x19, x0
   3f3e4:	bl     0x13670 <__cxa_end_catch@plt>
   3f3e8:	mov    x0, x19
   3f3ec:	bl     0x13770 <_Unwind_Resume@plt>
   3f3f0:	b      0x3f3b4 <(anonymous namespace)::CanChannel::read_loop()+0x4d4>
   3f3f4:	mov    x1, x0
   3f3f8:	mov    x0, x26
   3f3fc:	mov    x26, x1
   3f400:	bl     0x13240 <rclcpp::Time::~Time()@plt>
   3f404:	mov    x0, x26
   3f408:	bl     0x12d50 <__cxa_begin_catch@plt>
   3f40c:	adrp   x3, 0x68000
   3f410:	adrp   x0, 0x44000
   3f414:	mov    x2, #76
   3f418:	add    x0, x0, #1448	// 0x445a8 "[rclcpp|logging.hpp] RCLCPP_ERROR_THROTTLE could not get current time stamp\n"
   3f41c:	ldr    x3, [x3, #4048]	// GOT 0x68fd0 -> stderr
   3f420:	mov    x1, #1
   3f424:	ldr    x3, [x3]
   3f428:	bl     0x13760 <fwrite@plt>
   3f42c:	bl     0x13670 <__cxa_end_catch@plt>
   3f430:	mov    x26, #0
   3f434:	mov    w1, #40
   3f438:	add    x0, x24, #288
   3f43c:	adrp   x5, 0x44000
   3f440:	adrp   x4, 0x45000
   3f444:	add    x5, x5, #1528	// 0x445f8 "/src/Apex_Tools/native_ws/src/apex_can_bridge/src/apex_can_bridge_node.cpp"
   3f448:	add    x4, x4, #2648	// 0x45a58 "read_loop"
   3f44c:	adrp   x3, 0x44000
   3f450:	adrp   x2, 0x44000
   3f454:	add    x3, x3, #1616	// 0x44650 "%s() at %s:%d getting current steady time failed\n"
   3f458:	add    x2, x2, #3080	// 0x44c08 .rodata
   3f45c:	mov    w6, #255
   3f460:	bl     0x13220 <rcutils_log@plt>
   3f464:	adrp   x1, 0x69000
   3f468:	b      0x3f15c <(anonymous namespace)::CanChannel::read_loop()+0x27c>
   3f46c:	b      0x3f408 <(anonymous namespace)::CanChannel::read_loop()+0x528>
   3f470:	b      0x3f350 <(anonymous namespace)::CanChannel::read_loop()+0x470>
   3f474:	mov    x19, x0
   3f478:	bl     0x13670 <__cxa_end_catch@plt>
   3f47c:	mov    x0, x19
   3f480:	bl     0x13770 <_Unwind_Resume@plt>
