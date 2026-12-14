
zy_gripper_node:	file format elf64-littleaarch64

Disassembly of section .text:

000000000004dca0 <zy_encode_command>:
   4dca0:      	fcmpe	s0, #0.0
   4dca4:      	strb	wzr, [x0]
   4dca8:      	mov	w1, #0
   4dcac:      	b.mi	0x4dcd4 <zy_encode_command+0x34>
   4dcb0:      	fmov	s5, #1.00000000
   4dcb4:      	mov	w1, #255
   4dcb8:      	fcmpe	s0, s5
   4dcbc:      	b.gt	0x4dcd4 <zy_encode_command+0x34>
   4dcc0:      	mov	w1, #1132396544
   4dcc4:      	fmov	s5, w1
   4dcc8:      	fmul	s0, s0, s5
   4dccc:      	fcvtzu	w1, s0
   4dcd0:      	and	w1, w1, #0xff
   4dcd4:      	fcmpe	s1, #0.0
   4dcd8:      	strb	w1, [x0, #1]
   4dcdc:      	mov	w1, #0
   4dce0:      	b.mi	0x4dd08 <zy_encode_command+0x68>
   4dce4:      	fmov	s0, #1.00000000
   4dce8:      	mov	w1, #255
   4dcec:      	fcmpe	s1, s0
   4dcf0:      	b.gt	0x4dd08 <zy_encode_command+0x68>
   4dcf4:      	mov	w1, #1132396544
   4dcf8:      	fmov	s0, w1
   4dcfc:      	fmul	s1, s1, s0
   4dd00:      	fcvtzu	w1, s1
   4dd04:      	and	w1, w1, #0xff
   4dd08:      	fcmpe	s2, #0.0
   4dd0c:      	strb	w1, [x0, #2]
   4dd10:      	mov	w1, #0
   4dd14:      	b.mi	0x4dd3c <zy_encode_command+0x9c>
   4dd18:      	fmov	s0, #1.00000000
   4dd1c:      	mov	w1, #255
   4dd20:      	fcmpe	s2, s0
   4dd24:      	b.gt	0x4dd3c <zy_encode_command+0x9c>
   4dd28:      	mov	w1, #1132396544
   4dd2c:      	fmov	s0, w1
   4dd30:      	fmul	s2, s2, s0
   4dd34:      	fcvtzu	w1, s2
   4dd38:      	and	w1, w1, #0xff
   4dd3c:      	fcmpe	s3, #0.0
   4dd40:      	strb	w1, [x0, #3]
   4dd44:      	mov	w1, #0
   4dd48:      	b.mi	0x4dd70 <zy_encode_command+0xd0>
   4dd4c:      	fmov	s0, #1.00000000
   4dd50:      	mov	w1, #255
   4dd54:      	fcmpe	s3, s0
   4dd58:      	b.gt	0x4dd70 <zy_encode_command+0xd0>
   4dd5c:      	mov	w1, #1132396544
   4dd60:      	fmov	s0, w1
   4dd64:      	fmul	s3, s3, s0
   4dd68:      	fcvtzu	w1, s3
   4dd6c:      	and	w1, w1, #0xff
   4dd70:      	fcmpe	s4, #0.0
   4dd74:      	strb	w1, [x0, #4]
   4dd78:      	mov	w1, #0
   4dd7c:      	b.mi	0x4dda4 <zy_encode_command+0x104>
   4dd80:      	fmov	s0, #1.00000000
   4dd84:      	mov	w1, #255
   4dd88:      	fcmpe	s4, s0
   4dd8c:      	b.gt	0x4dda4 <zy_encode_command+0x104>
   4dd90:      	mov	w1, #1132396544
   4dd94:      	fmov	s0, w1
   4dd98:      	fmul	s4, s4, s0
   4dd9c:      	fcvtzu	w1, s4
   4dda0:      	and	w1, w1, #0xff
   4dda4:      	strb	w1, [x0, #5]
   4dda8:      	strh	wzr, [x0, #6]
   4ddac:      	ret

000000000004ddb0 <zy_decode_feedback>:
   4ddb0:      	cmp	x1, #0
   4ddb4:      	and	w2, w2, #0xff
   4ddb8:      	ccmp	x4, #0, #4, ne
   4ddbc:      	cset	w5, eq
   4ddc0:      	cmp	w2, #4
   4ddc4:      	cset	w6, ls
   4ddc8:      	mov	w2, w0
   4ddcc:      	orr	w0, w5, w6
   4ddd0:      	cbz	w0, 0x4dddc <zy_decode_feedback+0x2c>
   4ddd4:      	mov	w0, #0
   4ddd8:      	ret
   4dddc:      	and	w2, w2, #0x7ff
   4dde0:      	cmp	w2, w3
   4dde4:      	b.ne	0x4ddd8 <zy_decode_feedback+0x28>
   4dde8:      	ldrb	w2, [x1]
   4ddec:      	mov	w0, #1132396544
   4ddf0:      	strb	w2, [x4, #13]
   4ddf4:      	fmov	s1, w0
   4ddf8:      	mov	w2, #1
   4ddfc:      	mov	w0, #1
   4de00:      	ldrb	w3, [x1, #1]
   4de04:      	strb	w3, [x4, #12]
   4de08:      	ldr	b0, [x1, #2]
   4de0c:      	ucvtf	s0, s0
   4de10:      	fdiv	s0, s0, s1
   4de14:      	str	s0, [x4]
   4de18:      	ldr	b0, [x1, #3]
   4de1c:      	ucvtf	s0, s0
   4de20:      	fdiv	s0, s0, s1
   4de24:      	str	s0, [x4, #4]
   4de28:      	ldr	b0, [x1, #4]
   4de2c:      	strb	w2, [x4, #14]
   4de30:      	ucvtf	s0, s0
   4de34:      	fdiv	s0, s0, s1
   4de38:      	str	s0, [x4, #8]
   4de3c:      	ret

000000000004de40 <zy_channel_open>:
   4de40:      	sub	sp, sp, #144
   4de44:      	adrp	x3, 0x76000 <zy_channel_open+0xa8>
   4de48:      	cmp	x0, #0
   4de4c:      	ccmp	x1, #0, #4, ne
   4de50:      	stp	x29, x30, [sp, #80]
   4de54:      	add	x29, sp, #80
   4de58:      	ldr	x3, [x3, #3864]
   4de5c:      	stp	x19, x20, [sp, #96]
   4de60:      	mov	x19, x0
   4de64:      	ldr	x0, [x3]
   4de68:      	str	x0, [sp, #72]
   4de6c:      	mov	x0, #0
   4de70:      	b.eq	0x4df6c <zy_channel_open+0x12c>
   4de74:      	stp	x21, x22, [sp, #112]
   4de78:      	mov	x21, x1
   4de7c:      	ldrb	w0, [x1]
   4de80:      	cbz	w0, 0x4df68 <zy_channel_open+0x128>
   4de84:      	str	x23, [sp, #128]
   4de88:      	mov	w22, w2
   4de8c:      	mov	w23, #-1
   4de90:      	stp	w23, w22, [x19]
   4de94:      	stp	xzr, xzr, [x19, #8]
   4de98:      	mov	w2, #1
   4de9c:      	mov	w1, #2051
   4dea0:      	mov	w0, #29
   4dea4:      	bl	0x14940 <$x+0x40>
   4dea8:      	mov	w20, w0
   4deac:      	tbnz	w0, #31, 0x4df84 <zy_channel_open+0x144>
   4deb0:      	add	x3, sp, #32
   4deb4:      	mov	x1, x21
   4deb8:      	mov	x2, #15
   4debc:      	mov	x0, x3
   4dec0:      	stp	xzr, xzr, [sp, #40]
   4dec4:      	stp	xzr, xzr, [sp, #56]
   4dec8:      	bl	0x15140 <$x+0x840>
   4decc:      	mov	x1, #35123
   4ded0:      	mov	x2, x0
   4ded4:      	mov	w0, w20
   4ded8:      	bl	0x14f60 <$x+0x660>
   4dedc:      	tbnz	w0, #31, 0x4df94 <zy_channel_open+0x154>
   4dee0:      	add	x1, sp, #8
   4dee4:      	ldr	w3, [sp, #48]
   4dee8:      	stp	xzr, xzr, [sp, #8]
   4deec:      	mov	w4, #29
   4def0:      	mov	w0, w20
   4def4:      	str	xzr, [x1, #16]
   4def8:      	mov	w2, #24
   4defc:      	strh	w4, [sp, #8]
   4df00:      	str	w3, [sp, #12]
   4df04:      	bl	0x15770 <$x+0xe70>
   4df08:      	tbnz	w0, #31, 0x4df94 <zy_channel_open+0x154>
   4df0c:      	mov	w5, #2047
   4df10:      	mov	x3, sp
   4df14:      	mov	w0, w20
   4df18:      	mov	w4, #8
   4df1c:      	mov	w2, #1
   4df20:      	mov	w1, #101
   4df24:      	stp	w22, w5, [sp]
   4df28:      	bl	0x14dc0 <$x+0x4c0>
   4df2c:      	mov	w0, #0
   4df30:      	ldp	x21, x22, [sp, #112]
   4df34:      	ldr	x23, [sp, #128]
   4df38:      	str	w20, [x19]
   4df3c:      	adrp	x1, 0x76000 <zy_channel_close+0x10>
   4df40:      	ldr	x1, [x1, #3864]
   4df44:      	ldr	x3, [sp, #72]
   4df48:      	ldr	x2, [x1]
   4df4c:      	subs	x3, x3, x2
   4df50:      	mov	x2, #0
   4df54:      	b.ne	0x4dfbc <zy_channel_open+0x17c>
   4df58:      	ldp	x29, x30, [sp, #80]
   4df5c:      	ldp	x19, x20, [sp, #96]
   4df60:      	add	sp, sp, #144
   4df64:      	ret
   4df68:      	ldp	x21, x22, [sp, #112]
   4df6c:      	bl	0x152e0 <$x+0x9e0>
   4df70:      	mov	x1, x0
   4df74:      	mov	w2, #22
   4df78:      	mov	w0, #-1
   4df7c:      	str	w2, [x1]
   4df80:      	b	0x4df3c <zy_channel_open+0xfc>
   4df84:      	mov	w0, w23
   4df88:      	ldp	x21, x22, [sp, #112]
   4df8c:      	ldr	x23, [sp, #128]
   4df90:      	b	0x4df3c <zy_channel_open+0xfc>
   4df94:      	bl	0x152e0 <$x+0x9e0>
   4df98:      	mov	x19, x0
   4df9c:      	mov	w0, w20
   4dfa0:      	ldr	w20, [x19]
   4dfa4:      	bl	0x15440 <$x+0xb40>
   4dfa8:      	mov	w0, w23
   4dfac:      	ldp	x21, x22, [sp, #112]
   4dfb0:      	ldr	x23, [sp, #128]
   4dfb4:      	str	w20, [x19]
   4dfb8:      	b	0x4df3c <zy_channel_open+0xfc>
   4dfbc:      	stp	x21, x22, [sp, #112]
   4dfc0:      	str	x23, [sp, #128]
   4dfc4:      	bl	0x14b20 <$x+0x220>
   4dfc8:      	nop
   4dfcc:      	nop

000000000004dfd0 <zy_channel_close>:
   4dfd0:      	cbz	x0, 0x4e010 <zy_channel_close+0x40>
   4dfd4:      	stp	x29, x30, [sp, #-32]!
   4dfd8:      	mov	x29, sp
   4dfdc:      	str	x19, [sp, #16]
   4dfe0:      	mov	x19, x0
   4dfe4:      	ldr	w0, [x0]
   4dfe8:      	tbz	w0, #31, 0x4dff8 <zy_channel_close+0x28>
   4dfec:      	ldr	x19, [sp, #16]
   4dff0:      	ldp	x29, x30, [sp], #32
   4dff4:      	ret
   4dff8:      	bl	0x15440 <$x+0xb40>
   4dffc:      	mov	w0, #-1
   4e000:      	str	w0, [x19]
   4e004:      	ldr	x19, [sp, #16]
   4e008:      	ldp	x29, x30, [sp], #32
   4e00c:      	ret
   4e010:      	ret

000000000004e014 <zy_channel_send>:
   4e014:      	sub	sp, sp, #48
   4e018:      	adrp	x1, 0x76000 <zy_channel_send+0xa4>
   4e01c:      	stp	x29, x30, [sp, #32]
   4e020:      	add	x29, sp, #32
   4e024:      	ldr	x1, [x1, #3864]
   4e028:      	ldr	x2, [x1]
   4e02c:      	str	x2, [sp, #24]
   4e030:      	mov	x2, #0
   4e034:      	cbz	x0, 0x4e198 <zy_channel_send+0x184>
   4e038:      	mov	x1, x0
   4e03c:      	ldr	w0, [x0]
   4e040:      	tbnz	w0, #31, 0x4e198 <zy_channel_send+0x184>
   4e044:      	fcmpe	s0, #0.0
   4e048:      	ldr	w2, [x1, #4]
   4e04c:      	stp	xzr, xzr, [sp, #8]
   4e050:      	mov	w1, #8
   4e054:      	str	w2, [sp, #8]
   4e058:      	strb	w1, [sp, #12]
   4e05c:      	mov	w1, #0
   4e060:      	b.mi	0x4e088 <zy_channel_send+0x74>
   4e064:      	fmov	s5, #1.00000000
   4e068:      	mov	w1, #255
   4e06c:      	fcmpe	s0, s5
   4e070:      	b.gt	0x4e088 <zy_channel_send+0x74>
   4e074:      	mov	w1, #1132396544
   4e078:      	fmov	s5, w1
   4e07c:      	fmul	s0, s0, s5
   4e080:      	fcvtzu	w1, s0
   4e084:      	and	w1, w1, #0xff
   4e088:      	fcmpe	s1, #0.0
   4e08c:      	strb	w1, [sp, #17]
   4e090:      	mov	w1, #0
   4e094:      	b.mi	0x4e0bc <zy_channel_send+0xa8>
   4e098:      	fmov	s0, #1.00000000
   4e09c:      	mov	w1, #255
   4e0a0:      	fcmpe	s1, s0
   4e0a4:      	b.gt	0x4e0bc <zy_channel_send+0xa8>
   4e0a8:      	mov	w1, #1132396544
   4e0ac:      	fmov	s0, w1
   4e0b0:      	fmul	s1, s1, s0
   4e0b4:      	fcvtzu	w1, s1
   4e0b8:      	and	w1, w1, #0xff
   4e0bc:      	fcmpe	s2, #0.0
   4e0c0:      	strb	w1, [sp, #18]
   4e0c4:      	mov	w1, #0
   4e0c8:      	b.mi	0x4e0f0 <zy_channel_send+0xdc>
   4e0cc:      	fmov	s0, #1.00000000
   4e0d0:      	mov	w1, #255
   4e0d4:      	fcmpe	s2, s0
   4e0d8:      	b.gt	0x4e0f0 <zy_channel_send+0xdc>
   4e0dc:      	mov	w1, #1132396544
   4e0e0:      	fmov	s0, w1
   4e0e4:      	fmul	s2, s2, s0
   4e0e8:      	fcvtzu	w1, s2
   4e0ec:      	and	w1, w1, #0xff
   4e0f0:      	fcmpe	s3, #0.0
   4e0f4:      	strb	w1, [sp, #19]
   4e0f8:      	mov	w1, #0
   4e0fc:      	b.mi	0x4e124 <zy_channel_send+0x110>
   4e100:      	fmov	s0, #1.00000000
   4e104:      	mov	w1, #255
   4e108:      	fcmpe	s3, s0
   4e10c:      	b.gt	0x4e124 <zy_channel_send+0x110>
   4e110:      	mov	w1, #1132396544
   4e114:      	fmov	s0, w1
   4e118:      	fmul	s3, s3, s0
   4e11c:      	fcvtzu	w1, s3
   4e120:      	and	w1, w1, #0xff
   4e124:      	fcmpe	s4, #0.0
   4e128:      	strb	w1, [sp, #20]
   4e12c:      	mov	w3, #0
   4e130:      	b.mi	0x4e158 <zy_channel_send+0x144>
   4e134:      	fmov	s0, #1.00000000
   4e138:      	mov	w3, #255
   4e13c:      	fcmpe	s4, s0
   4e140:      	b.gt	0x4e158 <zy_channel_send+0x144>
   4e144:      	mov	w1, #1132396544
   4e148:      	fmov	s0, w1
   4e14c:      	fmul	s4, s4, s0
   4e150:      	fcvtzu	w1, s4
   4e154:      	and	w3, w1, #0xff
   4e158:      	add	x1, sp, #8
   4e15c:      	mov	x2, #16
   4e160:      	strb	w3, [sp, #21]
   4e164:      	bl	0x154d0 <$x+0xbd0>
   4e168:      	cmp	x0, #16
   4e16c:      	csetm	w0, ne
   4e170:      	adrp	x1, 0x76000 <zy_channel_receive+0x5c>
   4e174:      	ldr	x1, [x1, #3864]
   4e178:      	ldr	x3, [sp, #24]
   4e17c:      	ldr	x2, [x1]
   4e180:      	subs	x3, x3, x2
   4e184:      	mov	x2, #0
   4e188:      	b.ne	0x4e1b0 <zy_channel_send+0x19c>
   4e18c:      	ldp	x29, x30, [sp, #32]
   4e190:      	add	sp, sp, #48
   4e194:      	ret
   4e198:      	bl	0x152e0 <$x+0x9e0>
   4e19c:      	mov	x1, x0
   4e1a0:      	mov	w2, #22
   4e1a4:      	mov	w0, #-1
   4e1a8:      	str	w2, [x1]
   4e1ac:      	b	0x4e170 <zy_channel_send+0x15c>
   4e1b0:      	bl	0x14b20 <$x+0x220>

000000000004e1b4 <zy_channel_receive>:
   4e1b4:      	sub	sp, sp, #112
   4e1b8:      	adrp	x2, 0x76000 <zy_channel_receive+0xa4>
   4e1bc:      	stp	x29, x30, [sp, #32]
   4e1c0:      	add	x29, sp, #32
   4e1c4:      	ldr	x2, [x2, #3864]
   4e1c8:      	stp	x19, x20, [sp, #48]
   4e1cc:      	mov	x20, x0
   4e1d0:      	stp	x21, x22, [sp, #64]
   4e1d4:      	ldr	x0, [x2]
   4e1d8:      	str	x0, [sp, #24]
   4e1dc:      	mov	x0, #0
   4e1e0:      	cbz	x20, 0x4e2f8 <zy_channel_receive+0x144>
   4e1e4:      	ldr	w0, [x20]
   4e1e8:      	tbnz	w0, #31, 0x4e2f8 <zy_channel_receive+0x144>
   4e1ec:      	stp	x23, x24, [sp, #80]
   4e1f0:      	mov	x22, x1
   4e1f4:      	add	x24, sp, #8
   4e1f8:      	str	d8, [sp, #96]
   4e1fc:      	mov	w1, #1132396544
   4e200:      	mov	x19, #0
   4e204:      	mov	w21, #0
   4e208:      	mov	w23, #1
   4e20c:      	fmov	s8, w1
   4e210:      	cbnz	x22, 0x4e290 <zy_channel_receive+0xdc>
   4e214:      	b	0x4e2ec <zy_channel_receive+0x138>
   4e218:      	cmp	x0, #16
   4e21c:      	b.ne	0x4e280 <zy_channel_receive+0xcc>
   4e220:      	ldrb	w0, [sp, #12]
   4e224:      	cmp	w0, #4
   4e228:      	b.ls	0x4e280 <zy_channel_receive+0xcc>
   4e22c:      	ldr	w0, [sp, #8]
   4e230:      	ldr	w1, [x20, #4]
   4e234:      	and	w0, w0, #0x7ff
   4e238:      	cmp	w1, w0
   4e23c:      	b.ne	0x4e280 <zy_channel_receive+0xcc>
   4e240:      	ldr	b2, [sp, #18]
   4e244:      	add	w21, w21, #1
   4e248:      	ldr	b1, [sp, #19]
   4e24c:      	ldr	b0, [sp, #20]
   4e250:      	ucvtf	s2, s2
   4e254:      	ldrh	w0, [sp, #16]
   4e258:      	ucvtf	s1, s1
   4e25c:      	strb	w23, [x20, #22]
   4e260:      	ucvtf	s0, s0
   4e264:      	rev16	w0, w0
   4e268:      	strh	w0, [x20, #20]
   4e26c:      	fdiv	s2, s2, s8
   4e270:      	fdiv	s1, s1, s8
   4e274:      	fdiv	s0, s0, s8
   4e278:      	stp	s2, s1, [x20, #8]
   4e27c:      	str	s0, [x20, #16]
   4e280:      	add	x19, x19, #1
   4e284:      	cmp	x22, x19
   4e288:      	b.eq	0x4e2ec <zy_channel_receive+0x138>
   4e28c:      	ldr	w0, [x20]
   4e290:      	mov	x1, x24
   4e294:      	mov	x2, #16
   4e298:      	bl	0x14df0 <$x+0x4f0>
   4e29c:      	tbz	x0, #63, 0x4e218 <zy_channel_receive+0x64>
   4e2a0:      	bl	0x152e0 <$x+0x9e0>
   4e2a4:      	ldr	w0, [x0]
   4e2a8:      	ldp	x23, x24, [sp, #80]
   4e2ac:      	cmp	w0, #11
   4e2b0:      	csinv	w21, w21, wzr, eq
   4e2b4:      	ldr	d8, [sp, #96]
   4e2b8:      	adrp	x0, 0x76000 <__aarch64_cas4_acq_rel+0x38>
   4e2bc:      	ldr	x0, [x0, #3864]
   4e2c0:      	ldr	x2, [sp, #24]
   4e2c4:      	ldr	x1, [x0]
   4e2c8:      	subs	x2, x2, x1
   4e2cc:      	mov	x1, #0
   4e2d0:      	b.ne	0x4e30c <zy_channel_receive+0x158>
   4e2d4:      	mov	w0, w21
   4e2d8:      	ldp	x29, x30, [sp, #32]
   4e2dc:      	ldp	x19, x20, [sp, #48]
   4e2e0:      	ldp	x21, x22, [sp, #64]
   4e2e4:      	add	sp, sp, #112
   4e2e8:      	ret
   4e2ec:      	ldp	x23, x24, [sp, #80]
   4e2f0:      	ldr	d8, [sp, #96]
   4e2f4:      	b	0x4e2b8 <zy_channel_receive+0x104>
   4e2f8:      	bl	0x152e0 <$x+0x9e0>
   4e2fc:      	mov	w21, #-1
   4e300:      	mov	w1, #22
   4e304:      	str	w1, [x0]
   4e308:      	b	0x4e2b8 <zy_channel_receive+0x104>
   4e30c:      	stp	x23, x24, [sp, #80]
   4e310:      	str	d8, [sp, #96]
   4e314:      	bl	0x14b20 <$x+0x220>
