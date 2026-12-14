
libxhand_control.so:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000047410 <protocolCreatPacket(unsigned char*, unsigned char, unsigned char, unsigned char, unsigned char const*, unsigned short)>:
   47410:      	stp	x29, x30, [sp, #-48]!
   47414:      	and	w5, w5, #0xffff
   47418:      	mov	x29, sp
   4741c:      	stp	x19, x20, [sp, #16]
   47420:      	mov	x19, x0
   47424:      	mov	w0, #-21931
   47428:      	stp	x21, x22, [sp, #32]
   4742c:      	strh	w0, [x19]
   47430:      	strb	w1, [x19, #2]
   47434:      	strb	w2, [x19, #3]
   47438:      	strb	w3, [x19, #4]
   4743c:      	sturh	w5, [x19, #5]
   47440:      	cbz	w5, 0x474ac <protocolCreatPacket(unsigned char*, unsigned char, unsigned char, unsigned char, unsigned char const*, unsigned short)+0x9c>
   47444:      	mov	x1, #0
   47448:      	add	w2, w1, #7
   4744c:      	ldrb	w0, [x4, x1]
   47450:      	and	x2, x2, #0xffff
   47454:      	add	x1, x1, #1
   47458:      	strb	w0, [x19, x2]
   4745c:      	cmp	w5, w1
   47460:      	b.gt	0x47448 <protocolCreatPacket(unsigned char*, unsigned char, unsigned char, unsigned char, unsigned char const*, unsigned short)+0x38>
   47464:      	add	w0, w5, #7
   47468:      	add	w22, w5, #8
   4746c:      	add	w5, w5, #9
   47470:      	and	w1, w0, #0xffff
   47474:      	and	x21, x0, #0xffff
   47478:      	and	x22, x22, #0xffff
   4747c:      	and	w20, w5, #0xffff
   47480:      	mov	x0, x19
   47484:      	bl	0x1d7b0 <_Z5crc16PKhi@plt>    ; crc16(unsigned char const*, int)
   47488:      	and	w1, w0, #0xffff
   4748c:      	strb	w1, [x19, x21]
   47490:      	mov	w0, w20
   47494:      	lsr	w1, w1, #8
   47498:      	strb	w1, [x19, x22]
   4749c:      	ldp	x19, x20, [sp, #16]
   474a0:      	ldp	x21, x22, [sp, #32]
   474a4:      	ldp	x29, x30, [sp], #48
   474a8:      	ret
   474ac:      	mov	x21, #7
   474b0:      	mov	w20, #9
   474b4:      	mov	w1, w21
   474b8:      	mov	x22, #8
   474bc:      	b	0x47480 <protocolCreatPacket(unsigned char*, unsigned char, unsigned char, unsigned char, unsigned char const*, unsigned short)+0x70>

00000000000474c0 <std::thread::_State_impl<std::thread::_Invoker<std::tuple<serial_communication::SerialCommunication::open_device(std::shared_ptr<xhand_control::ErrorStruct>)::'lambda'()> > >::~_State_impl()>:
   474c0:      	adrp	x1, 0xae000 <serial_communication::SerialCommunication::open_device(std::shared_ptr<xhand_control::ErrorStruct>)::'lambda'()::operator()() const+0x3c>
   474c4:      	add	x1, x1, #304    ; 0xae130 .data.rel.ro
   474c8:      	add	x1, x1, #16
   474cc:      	str	x1, [x0]
   474d0:      	b	0x1d690 <_ZNSt6thread6_StateD2Ev@plt>    ; std::thread::_State::~_State()@GLIBCXX_3.4.22

00000000000474d4 <std::thread::_State_impl<std::thread::_Invoker<std::tuple<serial_communication::SerialCommunication::open_device(std::shared_ptr<xhand_control::ErrorStruct>)::'lambda'()> > >::~_State_impl()>:
   474d4:      	stp	x29, x30, [sp, #-32]!
   474d8:      	adrp	x1, 0xae000 <serial_communication::SerialCommunication::open_device(std::shared_ptr<xhand_control::ErrorStruct>)::'lambda'()::operator()() const+0x54>
   474dc:      	add	x1, x1, #304    ; 0xae130 .data.rel.ro
   474e0:      	mov	x29, sp
   474e4:      	add	x1, x1, #16
   474e8:      	str	x19, [sp, #16]
   474ec:      	str	x1, [x0]
   474f0:      	mov	x19, x0
   474f4:      	bl	0x1d690 <_ZNSt6thread6_StateD2Ev@plt>    ; std::thread::_State::~_State()@GLIBCXX_3.4.22
   474f8:      	mov	x0, x19
   474fc:      	ldr	x19, [sp, #16]
   47500:      	ldp	x29, x30, [sp], #32
   47504:      	b	0x1df80 <_ZdlPv@plt>    ; operator delete(void*)@GLIBCXX_3.4
   47508:      	nop
   4750c:      	nop

0000000000047510 <serial_communication::SerialCommunication::close_device()>:
   47510:      	stp	x29, x30, [sp, #-32]!
   47514:      	mov	x29, sp
   47518:      	str	x19, [sp, #16]
   4751c:      	mov	x19, x0
   47520:      	add	x0, x0, #3, lsl #12     // =12288
   47524:      	mov	w1, #1
   47528:      	add	x0, x0, #696
   4752c:      	stlrb	w1, [x0]
   47530:      	ldr	x0, [x19, #88]
   47534:      	cbz	x0, 0x47540 <serial_communication::SerialCommunication::close_device()+0x30>
   47538:      	ldr	x1, [x0]
   4753c:      	cbnz	x1, 0x47560 <serial_communication::SerialCommunication::close_device()+0x50>
   47540:      	ldr	x0, [x19, #24]
   47544:      	cbz	x0, 0x47554 <serial_communication::SerialCommunication::close_device()+0x44>
   47548:      	bl	0x1e3a0 <_ZNK6serial6Serial6isOpenEv@plt>    ; serial::Serial::isOpen() const
   4754c:      	tst	w0, #0xff
   47550:      	b.ne	0x47568 <serial_communication::SerialCommunication::close_device()+0x58>
   47554:      	ldr	x19, [sp, #16]
   47558:      	ldp	x29, x30, [sp], #32
   4755c:      	ret
   47560:      	bl	0x1ee10 <_ZNSt6thread4joinEv@plt>    ; std::thread::join()@GLIBCXX_3.4.11
   47564:      	b	0x47540 <serial_communication::SerialCommunication::close_device()+0x30>
   47568:      	ldr	x0, [x19, #24]
   4756c:      	bl	0x1e750 <_ZN6serial6Serial10flushInputEv@plt>    ; serial::Serial::flushInput()
   47570:      	ldr	x0, [x19, #24]
   47574:      	bl	0x1f1f0 <_ZN6serial6Serial11flushOutputEv@plt>    ; serial::Serial::flushOutput()
   47578:      	ldr	x0, [x19, #24]
   4757c:      	bl	0x1d6e0 <_ZN6serial6Serial5closeEv@plt>    ; serial::Serial::close()
   47580:      	ldr	x19, [sp, #16]
   47584:      	adrp	x0, 0x86000 <serial_communication::SerialCommunication::open_device(std::shared_ptr<xhand_control::ErrorStruct>)::'lambda'()::operator()() const+0x60>
   47588:      	ldp	x29, x30, [sp], #32
   4758c:      	add	x0, x0, #3016    ; 0x86bc8 "serial close"
   47590:      	b	0x1d290 <puts@plt>    ; puts@GLIBC_2.17

0000000000047594 <serial_communication::SerialCommunication::list_hands_id()>:
   47594:      	stp	x29, x30, [sp, #-32]!
   47598:      	mov	x29, sp
   4759c:      	stp	x19, x20, [sp, #16]
   475a0:      	mov	x19, x8
   475a4:      	ldrb	w1, [x0, #106]
   475a8:      	cmp	w1, #78
   475ac:      	b.ne	0x475c8 <serial_communication::SerialCommunication::list_hands_id()+0x34>
   475b0:      	stp	xzr, xzr, [x8]
   475b4:      	mov	x0, x19
   475b8:      	str	xzr, [x8, #16]
   475bc:      	ldp	x19, x20, [sp, #16]
   475c0:      	ldp	x29, x30, [sp], #32
   475c4:      	ret
   475c8:      	ldrb	w20, [x0, #107]
   475cc:      	mov	x0, #1
   475d0:      	stp	xzr, xzr, [x8]
   475d4:      	str	xzr, [x8, #16]
   475d8:      	bl	0x1e040 <_Znwm@plt>    ; operator new(unsigned long)@GLIBCXX_3.4
   475dc:      	add	x1, x0, #1    ; 0x86001 .rodata
   475e0:      	strb	w20, [x0]
   475e4:      	stp	x0, x1, [x19]
   475e8:      	mov	x0, x19
   475ec:      	str	x1, [x19, #16]
   475f0:      	ldp	x19, x20, [sp, #16]
   475f4:      	ldp	x29, x30, [sp], #32
   475f8:      	ret
   475fc:      	ldr	x1, [x19]
   47600:      	mov	x19, x0
   47604:      	cbz	x1, 0x47610 <serial_communication::SerialCommunication::list_hands_id()+0x7c>
   47608:      	mov	x0, x1
   4760c:      	bl	0x1df80 <_ZdlPv@plt>    ; operator delete(void*)@GLIBCXX_3.4
