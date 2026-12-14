
root/opt/kernelmind/apex_tool/install/lib/dm_gripper_py/dm_motor_test:	file format elf64-littleaarch64

Disassembly of section .text:

000000000004f430 <dm_float_to_uint>:
   4f430:	fcmpe  s0, s1
   4f434:	b.mi   0x4f470 <dm_float_to_uint+0x40>
   4f438:	fcmpe  s0, s2
   4f43c:	b.gt   0x4f468 <dm_float_to_uint+0x38>
   4f440:	fsub   s2, s2, s1
   4f444:	fsub   s0, s0, s1
   4f448:	mov    w1, #1
   4f44c:	lsl    w0, w1, w0
   4f450:	sub    w0, w0, #1
   4f454:	fdiv   s0, s0, s2
   4f458:	scvtf  s1, w0
   4f45c:	fmul   s0, s0, s1
   4f460:	fcvtzu w0, s0
   4f464:	ret    
   4f468:	fmov   s0, s2
   4f46c:	b      0x4f440 <dm_float_to_uint+0x10>
   4f470:	fmov   s0, s1
   4f474:	b      0x4f440 <dm_float_to_uint+0x10>
   4f478:	nop    
   4f47c:	nop    

000000000004f480 <dm_uint_to_float>:
   4f480:	mov    w2, #1
   4f484:	and    w0, w0, #0xffff
   4f488:	lsl    w2, w2, w1
   4f48c:	sub    w2, w2, #1
   4f490:	ucvtf  s3, w0
   4f494:	fsub   s1, s1, s0
   4f498:	scvtf  s2, w2
   4f49c:	fdiv   s3, s3, s2
   4f4a0:	fmadd  s0, s1, s3, s0
   4f4a4:	ret    
   4f4a8:	nop    
   4f4ac:	nop    

000000000004f4b0 <dm_encode_mit>:
   4f4b0:	fmov   s5, #-12.50000000
   4f4b4:	fcmpe  s0, s5
   4f4b8:	b.mi   0x4f630 <dm_encode_mit+0x180>
   4f4bc:	fmov   s5, #12.50000000
   4f4c0:	fcmpe  s0, s5
   4f4c4:	b.gt   0x4f624 <dm_encode_mit+0x174>
   4f4c8:	fadd   s0, s0, s5
   4f4cc:	fmov   s6, #25.00000000
   4f4d0:	mov    w1, #65280
   4f4d4:	movk   w1, #18303, lsl #16
   4f4d8:	fmov   s5, w1
   4f4dc:	fdiv   s0, s0, s6
   4f4e0:	fmul   s0, s0, s5
   4f4e4:	fcvtzu w1, s0
   4f4e8:	ubfx   x2, x1, #8, #8
   4f4ec:	and    w1, w1, #0xff
   4f4f0:	fmov   d0, x2
   4f4f4:	fmov   s5, w1
   4f4f8:	fmov   s6, #-30.00000000
   4f4fc:	fcmpe  s1, s6
   4f500:	b.mi   0x4f63c <dm_encode_mit+0x18c>
   4f504:	fmov   s6, #30.00000000
   4f508:	fcmpe  s1, s6
   4f50c:	b.gt   0x4f66c <dm_encode_mit+0x1bc>
   4f510:	fadd   s1, s1, s6
   4f514:	mov    w1, #1114636288
   4f518:	fmov   s7, w1
   4f51c:	mov    w1, #61440
   4f520:	movk   w1, #17791, lsl #16
   4f524:	fmov   s6, w1
   4f528:	fdiv   s1, s1, s7
   4f52c:	fmul   s1, s1, s6
   4f530:	fcvtzu w1, s1
   4f534:	ubfx   x5, x1, #4, #8
   4f538:	ubfiz  w1, w1, #4, #4
   4f53c:	fcmpe  s2, #0.0
   4f540:	fmov   s6, wzr
   4f544:	b.mi   0x4f580 <dm_encode_mit+0xd0>
   4f548:	mov    w2, #1140457472
   4f54c:	fmov   s1, w2
   4f550:	fcmpe  s2, s1
   4f554:	b.gt   0x4f654 <dm_encode_mit+0x1a4>
   4f558:	fdiv   s2, s2, s1
   4f55c:	mov    w2, #61440
   4f560:	movk   w2, #17791, lsl #16
   4f564:	fmov   s1, w2
   4f568:	fmul   s2, s2, s1
   4f56c:	fcvtzu w2, s2
   4f570:	ubfx   x3, x2, #8, #4
   4f574:	and    w2, w2, #0xff
   4f578:	orr    w1, w1, w3
   4f57c:	fmov   s6, w2
   4f580:	fcmpe  s3, #0.0
   4f584:	b.mi   0x4f648 <dm_encode_mit+0x198>
   4f588:	fmov   s1, #5.00000000
   4f58c:	fcmpe  s3, s1
   4f590:	b.gt   0x4f660 <dm_encode_mit+0x1b0>
   4f594:	fdiv   s3, s3, s1
   4f598:	mov    w2, #61440
   4f59c:	movk   w2, #17791, lsl #16
   4f5a0:	fmov   s1, w2
   4f5a4:	fmul   s3, s3, s1
   4f5a8:	fcvtzu w2, s3
   4f5ac:	ubfx   x4, x2, #4, #8
   4f5b0:	ubfiz  w2, w2, #4, #4
   4f5b4:	fmov   s2, #-10.00000000
   4f5b8:	fmov   s1, wzr
   4f5bc:	fcmpe  s4, s2
   4f5c0:	b.mi   0x4f600 <dm_encode_mit+0x150>
   4f5c4:	fmov   s1, #10.00000000
   4f5c8:	fcmpe  s4, s1
   4f5cc:	b.gt   0x4f678 <dm_encode_mit+0x1c8>
   4f5d0:	fadd   s4, s4, s1
   4f5d4:	fmov   s2, #20.00000000
   4f5d8:	mov    w3, #61440
   4f5dc:	movk   w3, #17791, lsl #16
   4f5e0:	fmov   s1, w3
   4f5e4:	fdiv   s4, s4, s2
   4f5e8:	fmul   s4, s4, s1
   4f5ec:	fcvtzu w3, s4
   4f5f0:	ubfx   x6, x3, #8, #4
   4f5f4:	and    w3, w3, #0xff
   4f5f8:	orr    w2, w2, w6
   4f5fc:	fmov   s1, w3
   4f600:	mov    v0.b[1], v5.b[0]
   4f604:	mov    v0.b[2], w5
   4f608:	mov    v0.b[3], w1
   4f60c:	mov    v0.b[4], v6.b[0]
   4f610:	mov    v0.b[5], w4
   4f614:	mov    v0.b[6], w2
   4f618:	mov    v0.b[7], v1.b[0]
   4f61c:	str    d0, [x0]
   4f620:	ret    
   4f624:	movi   v5.2s, #255
   4f628:	fmov   s0, s5
   4f62c:	b      0x4f4f8 <dm_encode_mit+0x48>
   4f630:	fmov   s5, wzr
   4f634:	fmov   s0, wzr
   4f638:	b      0x4f4f8 <dm_encode_mit+0x48>
   4f63c:	mov    w1, #0
   4f640:	mov    w5, #0
   4f644:	b      0x4f53c <dm_encode_mit+0x8c>
   4f648:	mov    w2, #0
   4f64c:	mov    w4, #0
   4f650:	b      0x4f5b4 <dm_encode_mit+0x104>
   4f654:	movi   v6.2s, #255
   4f658:	orr    w1, w1, #0xf
   4f65c:	b      0x4f580 <dm_encode_mit+0xd0>
   4f660:	mov    w2, #240
   4f664:	mov    w4, #255
   4f668:	b      0x4f5b4 <dm_encode_mit+0x104>
   4f66c:	mov    w1, #240
   4f670:	mov    w5, #255
   4f674:	b      0x4f53c <dm_encode_mit+0x8c>
   4f678:	movi   v1.2s, #255
   4f67c:	orr    w2, w2, #0xf
   4f680:	b      0x4f600 <dm_encode_mit+0x150>

000000000004f684 <dm_decode_feedback>:
   4f684:	cmp    x4, #0
   4f688:	mov    w5, w0
   4f68c:	cset   w6, eq
   4f690:	cmp    x1, #0
   4f694:	cset   w7, eq
   4f698:	orr    w0, w6, w7
   4f69c:	cbnz   w0, 0x4f780 <dm_decode_feedback+0xfc>
   4f6a0:	and    w5, w5, #0x7ff
   4f6a4:	ldrb   w6, [x1]
   4f6a8:	cmp    w5, w2
   4f6ac:	ccmp   w5, w3, #4, ne
   4f6b0:	b.eq   0x4f6c8 <dm_decode_feedback+0x44>
   4f6b4:	cbnz   w5, 0x4f77c <dm_decode_feedback+0xf8>
   4f6b8:	and    w6, w6, #0xf
   4f6bc:	cmp    w6, w3
   4f6c0:	ccmp   w6, w2, #4, ne
   4f6c4:	b.ne   0x4f77c <dm_decode_feedback+0xf8>
   4f6c8:	mov    w0, #61440
   4f6cc:	ldrb   w5, [x1, #4]
   4f6d0:	movk   w0, #17791, lsl #16
   4f6d4:	ldrb   w3, [x1, #3]
   4f6d8:	fmov   s3, w0
   4f6dc:	ldurh  w0, [x1, #1]
   4f6e0:	ldrb   w2, [x1, #5]
   4f6e4:	lsr    w7, w5, #4
   4f6e8:	rev16  w0, w0
   4f6ec:	ubfiz  w5, w5, #8, #4
   4f6f0:	orr    w3, w7, w3, lsl #4
   4f6f4:	orr    w2, w2, w5
   4f6f8:	and    w0, w0, #0xffff
   4f6fc:	fmov   s0, w0
   4f700:	ucvtf  s2, w3
   4f704:	ucvtf  s1, w2
   4f708:	ucvtf  s0, s0
   4f70c:	mov    w6, #65280
   4f710:	movk   w6, #18303, lsl #16
   4f714:	fmov   s16, w6
   4f718:	mov    w0, #1114636288
   4f71c:	fmov   s18, #20.00000000
   4f720:	fdiv   s2, s2, s3
   4f724:	fmov   s7, w0
   4f728:	fdiv   s1, s1, s3
   4f72c:	fmov   s17, #25.00000000
   4f730:	fmov   s6, #-30.00000000
   4f734:	fmov   s5, #-10.00000000
   4f738:	fdiv   s0, s0, s16
   4f73c:	fmov   s4, #-12.50000000
   4f740:	mov    w3, #1
   4f744:	mov    w0, #1
   4f748:	fmadd  s2, s2, s7, s6
   4f74c:	fmadd  s1, s1, s18, s5
   4f750:	fmadd  s0, s0, s17, s4
   4f754:	str    s1, [x4, #8]
   4f758:	stp    s0, s2, [x4]
   4f75c:	ldrb   w2, [x1]
   4f760:	lsr    w2, w2, #4
   4f764:	strb   w2, [x4, #12]
   4f768:	ldrb   w2, [x1, #6]
   4f76c:	strb   w2, [x4, #13]
   4f770:	ldrb   w1, [x1, #7]
   4f774:	strb   w1, [x4, #14]
   4f778:	strb   w3, [x4, #15]
   4f77c:	ret    
   4f780:	mov    w0, #0
   4f784:	ret    
   4f788:	nop    
   4f78c:	nop    

000000000004f790 <dm_channel_open>:
   4f790:	sub    sp, sp, #160
   4f794:	adrp   x4, 0x78000
   4f798:	stp    x29, x30, [sp, #80]
   4f79c:	add    x29, sp, #80
   4f7a0:	ldr    x4, [x4, #3864]	// GOT 0x78f18 -> __stack_chk_guard
   4f7a4:	stp    x19, x20, [sp, #96]
   4f7a8:	mov    x19, x0
   4f7ac:	ldr    x0, [x4]
   4f7b0:	str    x0, [sp, #72]
   4f7b4:	mov    x0, #0
   4f7b8:	cbz    x19, 0x4f950 <dm_channel_open+0x1c0>
   4f7bc:	stp    x21, x22, [sp, #112]
   4f7c0:	mov    x21, x1
   4f7c4:	mov    w22, w3
   4f7c8:	stp    x23, x24, [sp, #128]
   4f7cc:	mov    w23, w2
   4f7d0:	stp    x25, x26, [sp, #144]
   4f7d4:	mov    w25, #-1
   4f7d8:	stp    xzr, xzr, [x19, #8]
   4f7dc:	stp    w25, w2, [x19]
   4f7e0:	str    w3, [x19, #8]
   4f7e4:	str    wzr, [x19, #24]
   4f7e8:	cbz    x1, 0x4f924 <dm_channel_open+0x194>
   4f7ec:	ldrb   w0, [x1]
   4f7f0:	cbz    w0, 0x4f924 <dm_channel_open+0x194>
   4f7f4:	mov    w2, #1
   4f7f8:	mov    w1, #2051
   4f7fc:	mov    w0, #29
   4f800:	bl     0x14970 <socket@plt>
   4f804:	mov    w20, w0
   4f808:	tbnz   w0, #31, 0x4f90c <dm_channel_open+0x17c>
   4f80c:	mov    w26, #1
   4f810:	add    x3, sp, #4
   4f814:	mov    w4, #4
   4f818:	mov    w2, #5
   4f81c:	mov    w1, #101
   4f820:	str    w26, [sp, #4]
   4f824:	bl     0x14df0 <setsockopt@plt>
   4f828:	tbnz   w0, #31, 0x4f8f4 <dm_channel_open+0x164>
   4f82c:	add    x24, sp, #32
   4f830:	mov    x1, x21
   4f834:	mov    x2, #15
   4f838:	mov    x0, x24
   4f83c:	stp    xzr, xzr, [sp, #40]
   4f840:	stp    xzr, xzr, [sp, #56]
   4f844:	bl     0x15170 <strncpy@plt>
   4f848:	mov    x2, x24
   4f84c:	mov    w0, w20
   4f850:	mov    x1, #35123
   4f854:	bl     0x14f90 <ioctl@plt>
   4f858:	tbnz   w0, #31, 0x4f8f4 <dm_channel_open+0x164>
   4f85c:	add    x1, sp, #8
   4f860:	ldr    w3, [sp, #48]
   4f864:	stp    xzr, xzr, [sp, #8]
   4f868:	mov    w4, #29
   4f86c:	mov    w0, w20
   4f870:	str    xzr, [x1, #16]
   4f874:	mov    w2, #24
   4f878:	strh   w4, [sp, #8]
   4f87c:	str    w3, [sp, #12]
   4f880:	bl     0x157a0 <bind@plt>
   4f884:	tbnz   w0, #31, 0x4f8f4 <dm_channel_open+0x164>
   4f888:	mov    w5, #2047
   4f88c:	mov    x6, #8791798054912
   4f890:	str    w20, [x19]
   4f894:	mov    x3, x24
   4f898:	mov    w2, w26
   4f89c:	mov    w0, w20
   4f8a0:	mov    w4, #24
   4f8a4:	mov    w1, #101
   4f8a8:	stp    w23, w5, [sp, #32]
   4f8ac:	stp    w22, w5, [sp, #40]
   4f8b0:	str    x6, [sp, #48]
   4f8b4:	bl     0x14df0 <setsockopt@plt>
   4f8b8:	ldp    x21, x22, [sp, #112]
   4f8bc:	mov    w0, #0
   4f8c0:	ldp    x23, x24, [sp, #128]
   4f8c4:	ldp    x25, x26, [sp, #144]
   4f8c8:	adrp   x1, 0x78000
   4f8cc:	ldr    x1, [x1, #3864]	// GOT 0x78f18 -> __stack_chk_guard
   4f8d0:	ldr    x3, [sp, #72]
   4f8d4:	ldr    x2, [x1]
   4f8d8:	subs   x3, x3, x2
   4f8dc:	mov    x2, #0
   4f8e0:	b.ne   0x4f968 <dm_channel_open+0x1d8>
   4f8e4:	ldp    x29, x30, [sp, #80]
   4f8e8:	ldp    x19, x20, [sp, #96]
   4f8ec:	add    sp, sp, #160
   4f8f0:	ret    
   4f8f4:	bl     0x15310 <__errno_location@plt>
   4f8f8:	mov    x21, x0
   4f8fc:	mov    w0, w20
   4f900:	ldr    w20, [x21]
   4f904:	bl     0x15460 <close@plt>
   4f908:	str    w20, [x21]
   4f90c:	mov    w0, w25
   4f910:	ldp    x21, x22, [sp, #112]
   4f914:	ldp    x23, x24, [sp, #128]
   4f918:	str    w25, [x19]
   4f91c:	ldp    x25, x26, [sp, #144]
   4f920:	b      0x4f8c8 <dm_channel_open+0x138>
   4f924:	bl     0x15310 <__errno_location@plt>
   4f928:	mov    x2, x0
   4f92c:	mov    w3, #22
   4f930:	mov    w1, #-1
   4f934:	ldp    x21, x22, [sp, #112]
   4f938:	mov    w0, w1
   4f93c:	ldp    x23, x24, [sp, #128]
   4f940:	ldp    x25, x26, [sp, #144]
   4f944:	str    w3, [x2]
   4f948:	str    w1, [x19]
   4f94c:	b      0x4f8c8 <dm_channel_open+0x138>
   4f950:	bl     0x15310 <__errno_location@plt>
   4f954:	mov    x1, x0
   4f958:	mov    w2, #22
   4f95c:	mov    w0, #-1
   4f960:	str    w2, [x1]
   4f964:	b      0x4f8c8 <dm_channel_open+0x138>
   4f968:	stp    x21, x22, [sp, #112]
   4f96c:	stp    x23, x24, [sp, #128]
   4f970:	stp    x25, x26, [sp, #144]
   4f974:	bl     0x14b50 <__stack_chk_fail@plt>
   4f978:	nop    
   4f97c:	nop    

000000000004f980 <dm_channel_close>:
   4f980:	cbz    x0, 0x4f9c0 <dm_channel_close+0x40>
   4f984:	stp    x29, x30, [sp, #-32]!
   4f988:	mov    x29, sp
   4f98c:	str    x19, [sp, #16]
   4f990:	mov    x19, x0
   4f994:	ldr    w0, [x0]
   4f998:	tbz    w0, #31, 0x4f9a8 <dm_channel_close+0x28>
   4f99c:	ldr    x19, [sp, #16]
   4f9a0:	ldp    x29, x30, [sp], #32
   4f9a4:	ret    
   4f9a8:	bl     0x15460 <close@plt>
   4f9ac:	mov    w0, #-1
   4f9b0:	str    w0, [x19]
   4f9b4:	ldr    x19, [sp, #16]
   4f9b8:	ldp    x29, x30, [sp], #32
   4f9bc:	ret    
   4f9c0:	ret    

000000000004f9c4 <dm_channel_send_mit>:
   4f9c4:	sub    sp, sp, #48
   4f9c8:	adrp   x1, 0x78000
   4f9cc:	mov    x7, x0
   4f9d0:	add    x0, sp, #16
   4f9d4:	stp    x29, x30, [sp, #32]
   4f9d8:	add    x29, sp, #32
   4f9dc:	ldr    x1, [x1, #3864]	// GOT 0x78f18 -> __stack_chk_guard
   4f9e0:	ldr    x2, [x1]
   4f9e4:	str    x2, [sp, #24]
   4f9e8:	mov    x2, #0
   4f9ec:	bl     0x4f4b0 <dm_encode_mit>
   4f9f0:	cbz    x7, 0x4fa58 <dm_channel_send_mit+0x94>
   4f9f4:	ldr    w0, [x7]
   4f9f8:	tbnz   w0, #31, 0x4fa58 <dm_channel_send_mit+0x94>
   4f9fc:	ldr    w5, [x7, #4]
   4fa00:	mov    w4, #8
   4fa04:	ldr    x3, [sp, #16]
   4fa08:	mov    x1, sp
   4fa0c:	mov    x2, #16
   4fa10:	str    w5, [sp]
   4fa14:	strb   w4, [sp, #4]
   4fa18:	sturh  wzr, [sp, #5]
   4fa1c:	strb   wzr, [sp, #7]
   4fa20:	str    x3, [sp, #8]
   4fa24:	bl     0x15500 <write@plt>
   4fa28:	cmp    x0, #16
   4fa2c:	csetm  w0, ne
   4fa30:	adrp   x1, 0x78000
   4fa34:	ldr    x1, [x1, #3864]	// GOT 0x78f18 -> __stack_chk_guard
   4fa38:	ldr    x3, [sp, #24]
   4fa3c:	ldr    x2, [x1]
   4fa40:	subs   x3, x3, x2
   4fa44:	mov    x2, #0
   4fa48:	b.ne   0x4fa70 <dm_channel_send_mit+0xac>
   4fa4c:	ldp    x29, x30, [sp, #32]
   4fa50:	add    sp, sp, #48
   4fa54:	ret    
   4fa58:	bl     0x15310 <__errno_location@plt>
   4fa5c:	mov    x1, x0
   4fa60:	mov    w2, #22
   4fa64:	mov    w0, #-1
   4fa68:	str    w2, [x1]
   4fa6c:	b      0x4fa30 <dm_channel_send_mit+0x6c>
   4fa70:	bl     0x14b50 <__stack_chk_fail@plt>

000000000004fa74 <dm_channel_send_command>:
   4fa74:	sub    sp, sp, #48
   4fa78:	adrp   x2, 0x78000
   4fa7c:	and    w1, w1, #0xff
   4fa80:	mov    x4, #72057594037927935
   4fa84:	stp    x29, x30, [sp, #32]
   4fa88:	add    x29, sp, #32
   4fa8c:	bfi    x4, x1, #56, #8
   4fa90:	ldr    x3, [x2, #3864]	// GOT 0x78f18 -> __stack_chk_guard
   4fa94:	mov    x2, x0
   4fa98:	ldr    x0, [x3]
   4fa9c:	str    x0, [sp, #24]
   4faa0:	mov    x0, #0
   4faa4:	cbz    x2, 0x4fb08 <dm_channel_send_command+0x94>
   4faa8:	ldr    w0, [x2]
   4faac:	tbnz   w0, #31, 0x4fb08 <dm_channel_send_command+0x94>
   4fab0:	ldr    w5, [x2, #4]
   4fab4:	mov    w3, #8
   4fab8:	add    x1, sp, #8
   4fabc:	mov    x2, #16
   4fac0:	str    w5, [sp, #8]
   4fac4:	strb   w3, [sp, #12]
   4fac8:	sturh  wzr, [sp, #13]
   4facc:	strb   wzr, [sp, #15]
   4fad0:	str    x4, [sp, #16]
   4fad4:	bl     0x15500 <write@plt>
   4fad8:	cmp    x0, #16
   4fadc:	csetm  w0, ne
   4fae0:	adrp   x1, 0x78000
   4fae4:	ldr    x1, [x1, #3864]	// GOT 0x78f18 -> __stack_chk_guard
   4fae8:	ldr    x3, [sp, #24]
   4faec:	ldr    x2, [x1]
   4faf0:	subs   x3, x3, x2
   4faf4:	mov    x2, #0
   4faf8:	b.ne   0x4fb20 <dm_channel_send_command+0xac>
   4fafc:	ldp    x29, x30, [sp, #32]
   4fb00:	add    sp, sp, #48
   4fb04:	ret    
   4fb08:	bl     0x15310 <__errno_location@plt>
   4fb0c:	mov    x1, x0
   4fb10:	mov    w2, #22
   4fb14:	mov    w0, #-1
   4fb18:	str    w2, [x1]
   4fb1c:	b      0x4fae0 <dm_channel_send_command+0x6c>
   4fb20:	bl     0x14b50 <__stack_chk_fail@plt>

000000000004fb24 <dm_channel_receive>:
   4fb24:	sub    sp, sp, #160
   4fb28:	adrp   x2, 0x78000
   4fb2c:	stp    x29, x30, [sp, #80]
   4fb30:	add    x29, sp, #80
   4fb34:	ldr    x2, [x2, #3864]	// GOT 0x78f18 -> __stack_chk_guard
   4fb38:	stp    x19, x20, [sp, #96]
   4fb3c:	mov    x20, x0
   4fb40:	stp    x21, x22, [sp, #112]
   4fb44:	ldr    x0, [x2]
   4fb48:	str    x0, [sp, #72]
   4fb4c:	mov    x0, #0
   4fb50:	cbz    x20, 0x4fc38 <dm_channel_receive+0x114>
   4fb54:	ldr    w0, [x20]
   4fb58:	tbnz   w0, #31, 0x4fc38 <dm_channel_receive+0x114>
   4fb5c:	stp    x23, x24, [sp, #128]
   4fb60:	mov    x22, x1
   4fb64:	mov    x23, sp
   4fb68:	stp    x25, x26, [sp, #144]
   4fb6c:	mov    x19, #0
   4fb70:	add    x26, x20, #12
   4fb74:	add    x25, sp, #8
   4fb78:	mov    w21, #0
   4fb7c:	mov    x24, #34359738368
   4fb80:	cbnz   x1, 0x4fbd0 <dm_channel_receive+0xac>
   4fb84:	b      0x4fc2c <dm_channel_receive+0x108>
   4fb88:	cmp    x0, #72
   4fb8c:	ccmp   x0, #16, #4, ne
   4fb90:	b.ne   0x4fbc0 <dm_channel_receive+0x9c>
   4fb94:	ldr    x0, [sp]
   4fb98:	and    x0, x0, #0xffe0000000
   4fb9c:	cmp    x0, x24
   4fba0:	b.ne   0x4fbc0 <dm_channel_receive+0x9c>
   4fba4:	ldp    w2, w3, [x20, #4]
   4fba8:	mov    x4, x26
   4fbac:	ldr    w0, [sp]
   4fbb0:	mov    x1, x25
   4fbb4:	bl     0x4f684 <dm_decode_feedback>
   4fbb8:	tst    w0, #0xff
   4fbbc:	cinc   w21, w21, ne
   4fbc0:	add    x19, x19, #1
   4fbc4:	cmp    x22, x19
   4fbc8:	b.eq   0x4fc2c <dm_channel_receive+0x108>
   4fbcc:	ldr    w0, [x20]
   4fbd0:	mov    x1, x23
   4fbd4:	mov    x2, #72
   4fbd8:	bl     0x14e20 <read@plt>
   4fbdc:	tbz    x0, #63, 0x4fb88 <dm_channel_receive+0x64>
   4fbe0:	bl     0x15310 <__errno_location@plt>
   4fbe4:	ldr    w0, [x0]
   4fbe8:	ldp    x23, x24, [sp, #128]
   4fbec:	cmp    w0, #11
   4fbf0:	ldp    x25, x26, [sp, #144]
   4fbf4:	csinv  w21, w21, wzr, eq
   4fbf8:	adrp   x0, 0x78000
   4fbfc:	ldr    x0, [x0, #3864]	// GOT 0x78f18 -> __stack_chk_guard
   4fc00:	ldr    x2, [sp, #72]
   4fc04:	ldr    x1, [x0]
   4fc08:	subs   x2, x2, x1
   4fc0c:	mov    x1, #0
   4fc10:	b.ne   0x4fc4c <dm_channel_receive+0x128>
   4fc14:	mov    w0, w21
   4fc18:	ldp    x29, x30, [sp, #80]
   4fc1c:	ldp    x19, x20, [sp, #96]
   4fc20:	ldp    x21, x22, [sp, #112]
   4fc24:	add    sp, sp, #160
   4fc28:	ret    
   4fc2c:	ldp    x23, x24, [sp, #128]
   4fc30:	ldp    x25, x26, [sp, #144]
   4fc34:	b      0x4fbf8 <dm_channel_receive+0xd4>
   4fc38:	bl     0x15310 <__errno_location@plt>
   4fc3c:	mov    w21, #-1
   4fc40:	mov    w1, #22
   4fc44:	str    w1, [x0]
   4fc48:	b      0x4fbf8 <dm_channel_receive+0xd4>
   4fc4c:	stp    x23, x24, [sp, #128]
   4fc50:	stp    x25, x26, [sp, #144]
   4fc54:	bl     0x14b50 <__stack_chk_fail@plt>
