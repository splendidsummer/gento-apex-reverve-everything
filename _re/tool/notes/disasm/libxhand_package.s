
libxhand_control.so:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000048440 <serial_communication::SerialCommunication::package(unsigned char, unsigned char, unsigned char const*, unsigned short, unsigned short)>:
   48440:      	stp	x29, x30, [sp, #-96]!
   48444:      	mov	x29, sp
   48448:      	stp	x23, x24, [sp, #48]
   4844c:      	and	w23, w4, #0xffff
   48450:      	stp	x19, x20, [sp, #16]
   48454:      	mov	x19, x8
   48458:      	stp	x21, x22, [sp, #32]
   4845c:      	add	w21, w23, #9
   48460:      	mov	x22, x3
   48464:      	stp	x25, x26, [sp, #64]
   48468:      	sxtw	x21, w21
   4846c:      	and	w26, w5, #0xffff
   48470:      	str	x27, [sp, #80]
   48474:      	and	w25, w2, #0xff
   48478:      	stp	xzr, xzr, [x8]
   4847c:      	and	w27, w1, #0xff
   48480:      	mov	x0, x21
   48484:      	str	xzr, [x8, #16]
   48488:      	bl	0x1e040 <_Znwm@plt>    ; operator new(unsigned long)@GLIBCXX_3.4
   4848c:      	add	x24, x0, x21
   48490:      	str	x0, [x19]
   48494:      	mov	x20, x0
   48498:      	str	x24, [x19, #16]
   4849c:      	mov	x2, x21
   484a0:      	mov	w1, #0
   484a4:      	bl	0x1d8e0 <memset@plt>    ; memset@GLIBC_2.17
   484a8:      	str	x24, [x19, #8]
   484ac:      	orr	w2, w27, w26
   484b0:      	mov	x4, x22
   484b4:      	mov	x0, x20
   484b8:      	mov	w5, w23
   484bc:      	mov	w3, w25
   484c0:      	mov	w1, #-2
   484c4:      	bl	0x1e940 <_Z19protocolCreatPacketPhhhhPKht@plt>    ; protocolCreatPacket(unsigned char*, unsigned char, unsigned char, unsigned char, unsigned char const*, unsigned short)
   484c8:      	mov	x0, x19
   484cc:      	ldp	x19, x20, [sp, #16]
   484d0:      	ldp	x21, x22, [sp, #32]
   484d4:      	ldp	x23, x24, [sp, #48]
   484d8:      	ldp	x25, x26, [sp, #64]
   484dc:      	ldr	x27, [sp, #80]
   484e0:      	ldp	x29, x30, [sp], #96
   484e4:      	ret
   484e8:      	ldr	x1, [x19]
   484ec:      	mov	x19, x0
   484f0:      	cbz	x1, 0x484fc <serial_communication::SerialCommunication::package(unsigned char, unsigned char, unsigned char const*, unsigned short, unsigned short)+0xbc>
   484f4:      	mov	x0, x1
   484f8:      	bl	0x1df80 <_ZdlPv@plt>    ; operator delete(void*)@GLIBCXX_3.4
   484fc:      	mov	x0, x19
   48500:      	bl	0x1ef00 <_Unwind_Resume@plt>    ; _Unwind_Resume@GCC_3.0
