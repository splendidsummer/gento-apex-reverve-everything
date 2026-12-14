
xhand_node:	file format elf64-littleaarch64

Disassembly of section .text:

000000000002da80 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)>:
   2da80:      	stp	x29, x30, [sp, #-80]!
   2da84:      	adrp	x2, 0x8d000 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x184>
   2da88:      	mov	x4, x0
   2da8c:      	mov	x29, sp
   2da90:      	sub	sp, sp, #464
   2da94:      	ldr	x2, [x2, #4048]
   2da98:      	add	x5, x0, #192
   2da9c:      	add	x3, x0, #288
   2daa0:      	add	x6, x0, #432
   2daa4:      	ldr	x0, [x2]
   2daa8:      	str	x0, [sp, #456]
   2daac:      	mov	x0, #0
   2dab0:      	mov	x2, #0
   2dab4:      	mov	x0, #9218868437227405311
   2dab8:      	fmov	d5, x0
   2dabc:      	adrp	x0, 0x6a000 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x130>
   2dac0:      	ldr	d3, [x0, #1560]
   2dac4:      	nop
   2dac8:      	ldr	d0, [x1, x2, lsl #3]
   2dacc:      	fabs	d1, d0
   2dad0:      	fcmp	d1, d5
   2dad4:      	b.hi	0x2df78 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x4f8>
   2dad8:      	ldr	d1, [x5, x2, lsl #3]
   2dadc:      	fsub	d2, d1, d3
   2dae0:      	fcmpe	d0, d2
   2dae4:      	b.mi	0x2df78 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x4f8>
   2dae8:      	ldr	d2, [x3, x2, lsl #3]
   2daec:      	fadd	d4, d2, d3
   2daf0:      	fcmpe	d0, d4
   2daf4:      	b.gt	0x2df78 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x4f8>
   2daf8:      	fcmpe	d0, d1
   2dafc:      	b.mi	0x2db08 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x88>
   2db00:      	fcmpe	d0, d2
   2db04:      	fcsel	d1, d2, d0, gt
   2db08:      	str	d1, [x6, x2, lsl #3]
   2db0c:      	add	x2, x2, #1    ; 0x8d001 .data.rel.ro
   2db10:      	cmp	x2, #12
   2db14:      	b.ne	0x2dac8 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x48>
   2db18:      	ldrb	w0, [x4, #418]
   2db1c:      	cbz	w0, 0x2deec <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x46c>
   2db20:      	ldr	d0, [x6]
   2db24:      	adrp	x2, 0x6a000 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x198>
   2db28:      	ldr	d2, [x4, #24]
   2db2c:      	add	x2, x2, #1744    ; 0x6a6d0 "message_age"
   2db30:      	ldr	d1, [x4, #120]
   2db34:      	movi	d4, #0000000000000000
   2db38:      	str	d0, [sp, #312]
   2db3c:      	add	x7, sp, #432
   2db40:      	ldr	d0, [x6, #8]
   2db44:      	ldr	d3, [x6, #32]
   2db48:      	fsub	d1, d1, d2
   2db4c:      	ldp	x8, x9, [x2, #32]
   2db50:      	str	d0, [sp, #320]
   2db54:      	ldr	d0, [x6, #16]
   2db58:      	str	d3, [sp, #344]
   2db5c:      	ldr	d3, [x4, #32]
   2db60:      	str	d0, [sp, #328]
   2db64:      	ldr	d0, [x6, #24]
   2db68:      	ldr	x2, [x2, #48]
   2db6c:      	stp	d8, d9, [sp, #480]
   2db70:      	stp	d10, d11, [sp, #496]
   2db74:      	str	d12, [sp, #512]
   2db78:      	fmov	d12, d4
   2db7c:      	str	d13, [sp, #520]
   2db80:      	str	d14, [sp, #528]
   2db84:      	str	d15, [sp, #536]
   2db88:      	str	x2, [x7, #16]
   2db8c:      	mov	x2, #3689348814741910323
   2db90:      	movk	x2, #16355, lsl #48
   2db94:      	str	x2, [sp, #112]
   2db98:      	stp	d2, d1, [sp, #160]
   2db9c:      	mov	x2, #0
   2dba0:      	str	d3, [sp, #176]
   2dba4:      	str	d0, [sp, #336]
   2dba8:      	stp	d4, d4, [sp, #408]
   2dbac:      	stp	x8, x9, [sp, #432]
   2dbb0:      	ldp	d0, d1, [x4, #128]
   2dbb4:      	fsub	d0, d0, d3
   2dbb8:      	ldp	d2, d3, [x6, #40]
   2dbbc:      	str	d0, [sp, #184]
   2dbc0:      	stp	d2, d3, [sp, #352]
   2dbc4:      	ldr	d0, [x4, #144]
   2dbc8:      	ldp	d2, d3, [x4, #40]
   2dbcc:      	fsub	d1, d1, d2
   2dbd0:      	fsub	d0, d0, d3
   2dbd4:      	stp	d2, d1, [sp, #192]
   2dbd8:      	stp	d3, d0, [sp, #208]
   2dbdc:      	ldp	d2, d3, [x6, #56]
   2dbe0:      	ldp	d1, d0, [x4, #152]
   2dbe4:      	stp	d2, d3, [sp, #368]
   2dbe8:      	ldp	d2, d3, [x4, #56]
   2dbec:      	fsub	d1, d1, d2
   2dbf0:      	fsub	d0, d0, d3
   2dbf4:      	stp	d2, d1, [sp, #224]
   2dbf8:      	stp	d3, d0, [sp, #240]
   2dbfc:      	ldp	d2, d3, [x6, #72]
   2dc00:      	ldp	d1, d0, [x4, #168]
   2dc04:      	str	d2, [sp, #384]
   2dc08:      	ldr	d2, [x4, #72]
   2dc0c:      	str	d2, [sp, #256]
   2dc10:      	fsub	d1, d1, d2
   2dc14:      	str	d3, [sp, #392]
   2dc18:      	ldp	d3, d5, [x4, #80]
   2dc1c:      	str	d1, [sp, #264]
   2dc20:      	ldr	d1, [x6, #88]
   2dc24:      	fsub	d0, d0, d3
   2dc28:      	ldr	d7, [x4, #16]
   2dc2c:      	ldr	d2, [x4, #104]
   2dc30:      	str	d1, [sp, #400]
   2dc34:      	ldr	d1, [x4, #112]
   2dc38:      	stp	d3, d0, [sp, #272]
   2dc3c:      	ldr	d0, [x4, #184]
   2dc40:      	ldr	d3, [x4, #8]
   2dc44:      	fsub	d1, d1, d7
   2dc48:      	ldr	d6, [x4]
   2dc4c:      	fsub	d0, d0, d5
   2dc50:      	str	d7, [sp, #144]
   2dc54:      	fsub	d2, d2, d3
   2dc58:      	str	d5, [sp, #288]
   2dc5c:      	str	d1, [sp, #152]
   2dc60:      	str	d6, [sp, #304]
   2dc64:      	str	d0, [sp, #296]
   2dc68:      	ldp	d1, d0, [x5, #8]
   2dc6c:      	stp	d3, d2, [sp, #128]
   2dc70:      	ldr	d2, [x4, #96]
   2dc74:      	stp	d1, d0, [sp, #24]
   2dc78:      	fsub	d0, d2, d6
   2dc7c:      	str	d0, [sp, #120]
   2dc80:      	ldr	d0, [x5, #24]
   2dc84:      	str	d0, [sp, #40]
   2dc88:      	ldr	d0, [x5, #32]
   2dc8c:      	str	d0, [sp, #48]
   2dc90:      	ldr	d0, [x5, #40]
   2dc94:      	str	d0, [sp, #56]
   2dc98:      	ldr	d0, [x5, #48]
   2dc9c:      	str	d0, [sp, #64]
   2dca0:      	ldr	d0, [x5, #56]
   2dca4:      	str	d0, [sp, #72]
   2dca8:      	ldr	d0, [x5, #64]
   2dcac:      	str	d0, [sp, #80]
   2dcb0:      	ldr	d0, [x5, #72]
   2dcb4:      	str	d0, [sp, #88]
   2dcb8:      	ldr	d0, [x5, #80]
   2dcbc:      	str	d0, [sp, #96]
   2dcc0:      	ldr	d0, [x5, #88]
   2dcc4:      	str	d0, [sp, #104]
   2dcc8:      	ldr	d0, [x4, #192]
   2dccc:      	str	d0, [sp, #16]
   2dcd0:      	ldr	d0, [sp, #112]
   2dcd4:      	fcmpe	d4, d0
   2dcd8:      	b.ls	0x2df88 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x508>
   2dcdc:      	adrp	x1, 0x6a000 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x350>
   2dce0:      	fsub	d1, d4, d0
   2dce4:      	ldr	d0, [x1, #1576]
   2dce8:      	adrp	x1, 0x6a000 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x35c>
   2dcec:      	ldr	d2, [x1, #1584]
   2dcf0:      	fmadd	d1, d1, d2, d0
   2dcf4:      	fcmpe	d1, #0.0
   2dcf8:      	b.mi	0x2df80 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x500>
   2dcfc:      	fmov	d0, #1.00000000
   2dd00:      	fcmpe	d1, d0
   2dd04:      	b.gt	0x2e464 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x9e4>
   2dd08:      	ldr	d2, [sp, #120]
   2dd0c:      	ldr	d0, [sp, #304]
   2dd10:      	fmadd	d5, d1, d2, d0
   2dd14:      	ldr	d0, [sp, #16]
   2dd18:      	fcmpe	d0, d5
   2dd1c:      	b.gt	0x2df70 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x4f0>
   2dd20:      	ldr	d0, [x3]
   2dd24:      	fcmpe	d5, d0
   2dd28:      	b.gt	0x2df70 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x4f0>
   2dd2c:      	ldp	d0, d2, [sp, #128]
   2dd30:      	fmadd	d18, d1, d2, d0
   2dd34:      	ldr	d0, [sp, #24]
   2dd38:      	fcmpe	d0, d18
   2dd3c:      	b.gt	0x2df68 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x4e8>
   2dd40:      	ldr	d0, [x3, #8]
   2dd44:      	fcmpe	d18, d0
   2dd48:      	b.gt	0x2df68 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x4e8>
   2dd4c:      	ldp	d0, d2, [sp, #144]
   2dd50:      	fmadd	d1, d1, d2, d0
   2dd54:      	ldr	d0, [sp, #32]
   2dd58:      	fcmpe	d0, d1
   2dd5c:      	b.gt	0x2df60 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x4e0>
   2dd60:      	ldr	d0, [x3, #16]
   2dd64:      	fcmpe	d1, d0
   2dd68:      	b.gt	0x2df60 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x4e0>
   2dd6c:      	ldp	d0, d2, [sp, #160]
   2dd70:      	fmadd	d15, d2, d4, d0
   2dd74:      	ldr	d0, [sp, #40]
   2dd78:      	fcmpe	d0, d15
   2dd7c:      	b.gt	0x2df58 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x4d8>
   2dd80:      	ldr	d0, [x3, #24]
   2dd84:      	fcmpe	d15, d0
   2dd88:      	b.gt	0x2df58 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x4d8>
   2dd8c:      	ldp	d0, d2, [sp, #176]
   2dd90:      	fmadd	d14, d2, d4, d0
   2dd94:      	ldr	d0, [sp, #48]
   2dd98:      	fcmpe	d0, d14
   2dd9c:      	b.gt	0x2df50 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x4d0>
   2dda0:      	ldr	d0, [x3, #32]
   2dda4:      	fcmpe	d14, d0
   2dda8:      	b.gt	0x2df50 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x4d0>
   2ddac:      	ldp	d0, d2, [sp, #192]
   2ddb0:      	fmadd	d13, d2, d4, d0
   2ddb4:      	ldr	d0, [sp, #56]
   2ddb8:      	fcmpe	d0, d13
   2ddbc:      	b.gt	0x2df48 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x4c8>
   2ddc0:      	ldr	d0, [x3, #40]
   2ddc4:      	fcmpe	d13, d0
   2ddc8:      	b.gt	0x2df48 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x4c8>
   2ddcc:      	ldp	d0, d2, [sp, #208]
   2ddd0:      	fmadd	d10, d2, d4, d0
   2ddd4:      	ldr	d0, [sp, #64]
   2ddd8:      	fcmpe	d0, d10
   2dddc:      	b.gt	0x2df40 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x4c0>
   2dde0:      	ldr	d0, [x3, #48]
   2dde4:      	fcmpe	d10, d0
   2dde8:      	b.gt	0x2df40 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x4c0>
   2ddec:      	ldp	d0, d2, [sp, #224]
   2ddf0:      	fmadd	d28, d2, d4, d0
   2ddf4:      	ldr	d0, [sp, #72]
   2ddf8:      	fcmpe	d0, d28
   2ddfc:      	b.gt	0x2df38 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x4b8>
   2de00:      	ldr	d0, [x3, #56]
   2de04:      	fcmpe	d28, d0
   2de08:      	b.gt	0x2df38 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x4b8>
   2de0c:      	ldp	d0, d2, [sp, #240]
   2de10:      	fmadd	d9, d2, d4, d0
   2de14:      	ldr	d0, [sp, #80]
   2de18:      	fcmpe	d0, d9
   2de1c:      	b.gt	0x2df30 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x4b0>
   2de20:      	ldr	d0, [x3, #64]
   2de24:      	fcmpe	d9, d0
   2de28:      	b.gt	0x2df30 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x4b0>
   2de2c:      	ldp	d0, d2, [sp, #256]
   2de30:      	fmadd	d8, d2, d4, d0
   2de34:      	ldr	d0, [sp, #88]
   2de38:      	fcmpe	d0, d8
   2de3c:      	b.gt	0x2df28 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x4a8>
   2de40:      	ldr	d0, [x3, #72]
   2de44:      	fcmpe	d8, d0
   2de48:      	b.gt	0x2df28 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x4a8>
   2de4c:      	ldp	d0, d2, [sp, #272]
   2de50:      	fmadd	d6, d2, d4, d0
   2de54:      	ldr	d0, [sp, #96]
   2de58:      	fcmpe	d0, d6
   2de5c:      	b.gt	0x2df20 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x4a0>
   2de60:      	ldr	d0, [x3, #80]
   2de64:      	fcmpe	d6, d0
   2de68:      	b.gt	0x2df20 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x4a0>
   2de6c:      	ldp	d0, d2, [sp, #288]
   2de70:      	fmadd	d2, d2, d4, d0
   2de74:      	ldr	d0, [sp, #104]
   2de78:      	fcmpe	d0, d2
   2de7c:      	str	d2, [sp, #8]
   2de80:      	b.gt	0x2df18 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x498>
   2de84:      	ldr	d0, [x3, #88]
   2de88:      	fcmpe	d2, d0
   2de8c:      	b.gt	0x2df18 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x498>
   2de90:      	add	x1, x7, x2, lsl #3
   2de94:      	ldr	d0, [sp, #112]
   2de98:      	ldr	d7, [x1, #8]
   2de9c:      	fcmpe	d7, d0
   2dea0:      	b.ls	0x2e414 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x994>
   2dea4:      	adrp	x1, 0x6a000 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x518>
   2dea8:      	fsub	d3, d7, d0
   2deac:      	ldr	d0, [x1, #1576]
   2deb0:      	adrp	x1, 0x6a000 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x524>
   2deb4:      	ldr	d2, [x1, #1584]
   2deb8:      	fmadd	d3, d3, d2, d0
   2debc:      	fcmpe	d3, #0.0
   2dec0:      	b.mi	0x2df98 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x518>
   2dec4:      	fmov	d0, #1.00000000
   2dec8:      	fcmpe	d3, d0
   2decc:      	b.gt	0x2e454 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x9d4>
   2ded0:      	ldr	d0, [sp, #120]
   2ded4:      	fmul	d17, d3, d0
   2ded8:      	ldr	d0, [sp, #136]
   2dedc:      	fmul	d16, d3, d0
   2dee0:      	ldr	d0, [sp, #152]
   2dee4:      	fmul	d3, d3, d0
   2dee8:      	b	0x2dfb0 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x530>
   2deec:      	mov	w0, #1
   2def0:      	adrp	x1, 0x8d000 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x5f0>
   2def4:      	ldr	x1, [x1, #4048]
   2def8:      	ldr	x3, [sp, #456]
   2defc:      	ldr	x2, [x1]
   2df00:      	subs	x3, x3, x2
   2df04:      	mov	x2, #0
   2df08:      	b.ne	0x2e474 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x9f4>
   2df0c:      	add	sp, sp, #464
   2df10:      	ldp	x29, x30, [sp], #80
   2df14:      	ret
   2df18:      	str	d0, [sp, #8]
   2df1c:      	b	0x2de90 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x410>
   2df20:      	fmov	d6, d0
   2df24:      	b	0x2de6c <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x3ec>
   2df28:      	fmov	d8, d0
   2df2c:      	b	0x2de4c <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x3cc>
   2df30:      	fmov	d9, d0
   2df34:      	b	0x2de2c <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x3ac>
   2df38:      	fmov	d28, d0
   2df3c:      	b	0x2de0c <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x38c>
   2df40:      	fmov	d10, d0
   2df44:      	b	0x2ddec <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x36c>
   2df48:      	fmov	d13, d0
   2df4c:      	b	0x2ddcc <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x34c>
   2df50:      	fmov	d14, d0
   2df54:      	b	0x2ddac <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x32c>
   2df58:      	fmov	d15, d0
   2df5c:      	b	0x2dd8c <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x30c>
   2df60:      	fmov	d1, d0
   2df64:      	b	0x2dd6c <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x2ec>
   2df68:      	fmov	d18, d0
   2df6c:      	b	0x2dd4c <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x2cc>
   2df70:      	fmov	d5, d0
   2df74:      	b	0x2dd2c <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x2ac>
   2df78:      	mov	w0, #0
   2df7c:      	b	0x2def0 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x470>
   2df80:      	movi	d1, #0000000000000000
   2df84:      	b	0x2dd08 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x288>
   2df88:      	adrp	x1, 0x6a000 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x5fc>
   2df8c:      	ldr	d0, [x1, #1568]
   2df90:      	fmul	d1, d4, d0
   2df94:      	b	0x2dcf4 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x274>
   2df98:      	ldr	d0, [sp, #120]
   2df9c:      	fmul	d17, d0, d12
   2dfa0:      	ldr	d0, [sp, #136]
   2dfa4:      	fmul	d16, d0, d12
   2dfa8:      	ldr	d0, [sp, #152]
   2dfac:      	fmul	d3, d0, d12
   2dfb0:      	ldr	d0, [sp, #304]
   2dfb4:      	fadd	d17, d17, d0
   2dfb8:      	ldr	d0, [sp, #16]
   2dfbc:      	fcmpe	d0, d17
   2dfc0:      	b.gt	0x2e320 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x8a0>
   2dfc4:      	ldr	d0, [x3]
   2dfc8:      	fcmpe	d17, d0
   2dfcc:      	b.gt	0x2e320 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x8a0>
   2dfd0:      	ldr	d0, [sp, #128]
   2dfd4:      	fadd	d16, d0, d16
   2dfd8:      	ldr	d0, [sp, #24]
   2dfdc:      	fcmpe	d0, d16
   2dfe0:      	b.gt	0x2e318 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x898>
   2dfe4:      	ldr	d0, [x3, #8]
   2dfe8:      	fcmpe	d16, d0
   2dfec:      	b.gt	0x2e318 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x898>
   2dff0:      	ldr	d0, [sp, #144]
   2dff4:      	fadd	d3, d3, d0
   2dff8:      	ldr	d0, [sp, #32]
   2dffc:      	fcmpe	d0, d3
   2e000:      	b.gt	0x2e310 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x890>
   2e004:      	ldr	d0, [x3, #16]
   2e008:      	fcmpe	d3, d0
   2e00c:      	b.gt	0x2e310 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x890>
   2e010:      	ldp	d0, d2, [sp, #160]
   2e014:      	fmadd	d26, d7, d2, d0
   2e018:      	ldr	d0, [sp, #40]
   2e01c:      	fcmpe	d0, d26
   2e020:      	b.gt	0x2e308 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x888>
   2e024:      	ldr	d0, [x3, #24]
   2e028:      	fcmpe	d26, d0
   2e02c:      	b.gt	0x2e308 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x888>
   2e030:      	ldp	d0, d2, [sp, #176]
   2e034:      	fmadd	d25, d7, d2, d0
   2e038:      	ldr	d0, [sp, #48]
   2e03c:      	fcmpe	d0, d25
   2e040:      	b.gt	0x2e300 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x880>
   2e044:      	ldr	d0, [x3, #32]
   2e048:      	fcmpe	d25, d0
   2e04c:      	b.gt	0x2e300 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x880>
   2e050:      	ldp	d0, d2, [sp, #192]
   2e054:      	fmadd	d24, d7, d2, d0
   2e058:      	ldr	d0, [sp, #56]
   2e05c:      	fcmpe	d0, d24
   2e060:      	b.gt	0x2e2f8 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x878>
   2e064:      	ldr	d0, [x3, #40]
   2e068:      	fcmpe	d24, d0
   2e06c:      	b.gt	0x2e2f8 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x878>
   2e070:      	ldp	d0, d2, [sp, #208]
   2e074:      	fmadd	d23, d7, d2, d0
   2e078:      	ldr	d0, [sp, #64]
   2e07c:      	fcmpe	d0, d23
   2e080:      	b.gt	0x2e2f0 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x870>
   2e084:      	ldr	d0, [x3, #48]
   2e088:      	fcmpe	d23, d0
   2e08c:      	b.gt	0x2e2f0 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x870>
   2e090:      	ldp	d0, d2, [sp, #224]
   2e094:      	fmadd	d2, d7, d2, d0
   2e098:      	ldr	d0, [sp, #72]
   2e09c:      	fcmpe	d0, d2
   2e0a0:      	b.gt	0x2e2e8 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x868>
   2e0a4:      	ldr	d0, [x3, #56]
   2e0a8:      	fcmpe	d2, d0
   2e0ac:      	b.gt	0x2e2e8 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x868>
   2e0b0:      	ldp	d0, d11, [sp, #240]
   2e0b4:      	fmadd	d22, d7, d11, d0
   2e0b8:      	ldr	d0, [sp, #80]
   2e0bc:      	fcmpe	d0, d22
   2e0c0:      	b.gt	0x2e2e0 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x860>
   2e0c4:      	ldr	d0, [x3, #64]
   2e0c8:      	fcmpe	d22, d0
   2e0cc:      	b.gt	0x2e2e0 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x860>
   2e0d0:      	ldp	d0, d11, [sp, #256]
   2e0d4:      	fmadd	d21, d7, d11, d0
   2e0d8:      	ldr	d0, [sp, #88]
   2e0dc:      	fcmpe	d0, d21
   2e0e0:      	b.gt	0x2e2d8 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x858>
   2e0e4:      	ldr	d0, [x3, #72]
   2e0e8:      	fcmpe	d21, d0
   2e0ec:      	b.gt	0x2e2d8 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x858>
   2e0f0:      	ldp	d0, d11, [sp, #272]
   2e0f4:      	fmadd	d20, d7, d11, d0
   2e0f8:      	ldr	d0, [sp, #96]
   2e0fc:      	fcmpe	d0, d20
   2e100:      	b.gt	0x2e2d0 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x850>
   2e104:      	ldr	d0, [x3, #80]
   2e108:      	fcmpe	d20, d0
   2e10c:      	b.gt	0x2e2d0 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x850>
   2e110:      	ldp	d0, d11, [sp, #288]
   2e114:      	fmadd	d19, d7, d11, d0
   2e118:      	ldr	d0, [sp, #104]
   2e11c:      	fcmpe	d0, d19
   2e120:      	b.gt	0x2e2c8 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x848>
   2e124:      	ldr	d0, [x3, #88]
   2e128:      	fcmpe	d19, d0
   2e12c:      	b.gt	0x2e2c8 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x848>
   2e130:      	fsub	d17, d17, d5
   2e134:      	fsub	d16, d16, d18
   2e138:      	fsub	d3, d3, d1
   2e13c:      	fsub	d26, d26, d15
   2e140:      	fsub	d25, d25, d14
   2e144:      	fsub	d24, d24, d13
   2e148:      	fsub	d23, d23, d10
   2e14c:      	fsub	d2, d2, d28
   2e150:      	fmadd	d0, d17, d17, d12
   2e154:      	fsub	d22, d22, d9
   2e158:      	fsub	d21, d21, d8
   2e15c:      	fsub	d20, d20, d6
   2e160:      	ldr	d11, [sp, #8]
   2e164:      	fmadd	d0, d16, d16, d0
   2e168:      	fsub	d19, d19, d11
   2e16c:      	fmadd	d0, d3, d3, d0
   2e170:      	fmadd	d0, d26, d26, d0
   2e174:      	fmadd	d0, d25, d25, d0
   2e178:      	fmadd	d0, d24, d24, d0
   2e17c:      	fmadd	d0, d23, d23, d0
   2e180:      	fmadd	d0, d2, d2, d0
   2e184:      	fmadd	d0, d22, d22, d0
   2e188:      	fmadd	d0, d21, d21, d0
   2e18c:      	fmadd	d0, d20, d20, d0
   2e190:      	fmadd	d0, d19, d19, d0
   2e194:      	fcmpe	d0, #0.0
   2e198:      	b.gt	0x2e328 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x8a8>
   2e19c:      	fmul	d17, d17, d12
   2e1a0:      	fmul	d16, d16, d12
   2e1a4:      	fmul	d3, d3, d12
   2e1a8:      	fmul	d26, d26, d12
   2e1ac:      	fmul	d25, d25, d12
   2e1b0:      	fmul	d24, d24, d12
   2e1b4:      	fmul	d23, d23, d12
   2e1b8:      	fmul	d2, d2, d12
   2e1bc:      	fmul	d22, d22, d12
   2e1c0:      	fmul	d21, d21, d12
   2e1c4:      	fmul	d20, d20, d12
   2e1c8:      	fmul	d19, d19, d12
   2e1cc:      	movi	d11, #0000000000000000
   2e1d0:      	fadd	d5, d5, d17
   2e1d4:      	ldr	d0, [sp, #312]
   2e1d8:      	fadd	d18, d18, d16
   2e1dc:      	fadd	d1, d1, d3
   2e1e0:      	fadd	d15, d15, d26
   2e1e4:      	fadd	d14, d14, d25
   2e1e8:      	fadd	d13, d13, d24
   2e1ec:      	fadd	d10, d10, d23
   2e1f0:      	fsub	d5, d0, d5
   2e1f4:      	ldr	d0, [sp, #320]
   2e1f8:      	fadd	d2, d28, d2
   2e1fc:      	fadd	d9, d9, d22
   2e200:      	ldr	d3, [sp, #376]
   2e204:      	fadd	d8, d8, d21
   2e208:      	fsub	d18, d0, d18
   2e20c:      	ldr	d0, [sp, #328]
   2e210:      	fmadd	d5, d5, d5, d12
   2e214:      	fadd	d6, d6, d20
   2e218:      	fsub	d9, d3, d9
   2e21c:      	ldr	d3, [sp, #384]
   2e220:      	fsub	d1, d0, d1
   2e224:      	ldr	d0, [sp, #336]
   2e228:      	fmadd	d5, d18, d18, d5
   2e22c:      	fsub	d8, d3, d8
   2e230:      	fsub	d15, d0, d15
   2e234:      	ldr	d0, [sp, #344]
   2e238:      	ldr	d3, [sp, #392]
   2e23c:      	fmadd	d1, d1, d1, d5
   2e240:      	fsub	d14, d0, d14
   2e244:      	ldr	d0, [sp, #352]
   2e248:      	fsub	d6, d3, d6
   2e24c:      	ldr	d3, [sp, #400]
   2e250:      	fmadd	d15, d15, d15, d1
   2e254:      	fsub	d13, d0, d13
   2e258:      	ldr	d0, [sp, #360]
   2e25c:      	fmadd	d14, d14, d14, d15
   2e260:      	fsub	d10, d0, d10
   2e264:      	ldr	d0, [sp, #368]
   2e268:      	fmadd	d13, d13, d13, d14
   2e26c:      	fsub	d2, d0, d2
   2e270:      	ldr	d0, [sp, #8]
   2e274:      	fmadd	d10, d10, d10, d13
   2e278:      	fadd	d0, d0, d19
   2e27c:      	fmadd	d2, d2, d2, d10
   2e280:      	fsub	d0, d3, d0
   2e284:      	fmadd	d9, d9, d9, d2
   2e288:      	fmadd	d8, d8, d8, d9
   2e28c:      	fmadd	d6, d6, d6, d8
   2e290:      	fmadd	d5, d0, d0, d6
   2e294:      	cbz	x2, 0x2e3fc <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x97c>
   2e298:      	ldr	d0, [sp, #416]
   2e29c:      	fcmpe	d5, d0
   2e2a0:      	b.mi	0x2e424 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x9a4>
   2e2a4:      	ldr	d0, [sp, #408]
   2e2a8:      	ldp	d8, d9, [sp, #480]
   2e2ac:      	ldp	d10, d11, [sp, #496]
   2e2b0:      	ldr	d12, [sp, #512]
   2e2b4:      	ldr	d13, [sp, #520]
   2e2b8:      	ldr	d14, [sp, #528]
   2e2bc:      	ldr	d15, [sp, #536]
   2e2c0:      	str	d0, [x4, #552]
   2e2c4:      	b	0x2def0 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x470>
   2e2c8:      	fmov	d19, d0
   2e2cc:      	b	0x2e130 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x6b0>
   2e2d0:      	fmov	d20, d0
   2e2d4:      	b	0x2e110 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x690>
   2e2d8:      	fmov	d21, d0
   2e2dc:      	b	0x2e0f0 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x670>
   2e2e0:      	fmov	d22, d0
   2e2e4:      	b	0x2e0d0 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x650>
   2e2e8:      	fmov	d2, d0
   2e2ec:      	b	0x2e0b0 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x630>
   2e2f0:      	fmov	d23, d0
   2e2f4:      	b	0x2e090 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x610>
   2e2f8:      	fmov	d24, d0
   2e2fc:      	b	0x2e070 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x5f0>
   2e300:      	fmov	d25, d0
   2e304:      	b	0x2e050 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x5d0>
   2e308:      	fmov	d26, d0
   2e30c:      	b	0x2e030 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x5b0>
   2e310:      	fmov	d3, d0
   2e314:      	b	0x2e010 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x590>
   2e318:      	fmov	d16, d0
   2e31c:      	b	0x2dff0 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x570>
   2e320:      	fmov	d17, d0
   2e324:      	b	0x2dfd0 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x550>
   2e328:      	ldp	d11, d27, [sp, #312]
   2e32c:      	ldr	d30, [sp, #336]
   2e330:      	fsub	d11, d11, d5
   2e334:      	fsub	d29, d27, d18
   2e338:      	ldr	d27, [sp, #328]
   2e33c:      	fsub	d31, d30, d15
   2e340:      	fmadd	d11, d11, d17, d12
   2e344:      	fsub	d27, d27, d1
   2e348:      	fmadd	d11, d29, d16, d11
   2e34c:      	ldp	d30, d29, [sp, #344]
   2e350:      	fmadd	d11, d27, d3, d11
   2e354:      	fsub	d30, d30, d14
   2e358:      	fsub	d29, d29, d13
   2e35c:      	fmadd	d11, d31, d26, d11
   2e360:      	ldp	d27, d31, [sp, #360]
   2e364:      	fmadd	d11, d30, d25, d11
   2e368:      	fsub	d27, d27, d10
   2e36c:      	fsub	d31, d31, d28
   2e370:      	fmadd	d11, d29, d24, d11
   2e374:      	ldp	d30, d29, [sp, #376]
   2e378:      	fmadd	d11, d27, d23, d11
   2e37c:      	fsub	d30, d30, d9
   2e380:      	fsub	d29, d29, d8
   2e384:      	fmadd	d11, d31, d2, d11
   2e388:      	ldp	d27, d31, [sp, #392]
   2e38c:      	fsub	d27, d27, d6
   2e390:      	str	d11, [sp, #424]
   2e394:      	ldr	d11, [sp, #8]
   2e398:      	fsub	d31, d31, d11
   2e39c:      	ldr	d11, [sp, #424]
   2e3a0:      	fmadd	d30, d30, d22, d11
   2e3a4:      	fmadd	d29, d29, d21, d30
   2e3a8:      	fmadd	d27, d27, d20, d29
   2e3ac:      	fmadd	d27, d31, d19, d27
   2e3b0:      	fdiv	d11, d27, d0
   2e3b4:      	fcmpe	d11, #0.0
   2e3b8:      	b.mi	0x2e19c <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x71c>
   2e3bc:      	fmov	d0, #1.00000000
   2e3c0:      	fcmpe	d11, d0
   2e3c4:      	b.gt	0x2e46c <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x9ec>
   2e3c8:      	fmul	d17, d17, d11
   2e3cc:      	fmul	d16, d16, d11
   2e3d0:      	fmul	d3, d3, d11
   2e3d4:      	fmul	d26, d26, d11
   2e3d8:      	fmul	d25, d25, d11
   2e3dc:      	fmul	d24, d24, d11
   2e3e0:      	fmul	d23, d23, d11
   2e3e4:      	fmul	d2, d2, d11
   2e3e8:      	fmul	d22, d22, d11
   2e3ec:      	fmul	d21, d21, d11
   2e3f0:      	fmul	d20, d20, d11
   2e3f4:      	fmul	d19, d19, d11
   2e3f8:      	b	0x2e1d0 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x750>
   2e3fc:      	fsub	d0, d7, d4
   2e400:      	mov	x2, #1
   2e404:      	fmadd	d0, d11, d0, d4
   2e408:      	fmov	d4, d7
   2e40c:      	stp	d0, d5, [sp, #408]
   2e410:      	b	0x2dcd0 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x250>
   2e414:      	adrp	x1, 0x6a000 <rclcpp::SubscriptionEventCallbacks::~SubscriptionEventCallbacks()+0x74>
   2e418:      	ldr	d0, [x1, #1568]
   2e41c:      	fmul	d3, d7, d0
   2e420:      	b	0x2debc <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x43c>
   2e424:      	fsub	d7, d7, d4
   2e428:      	ldr	d12, [sp, #512]
   2e42c:      	ldp	d8, d9, [sp, #480]
   2e430:      	ldr	d13, [sp, #520]
   2e434:      	fmadd	d0, d11, d7, d4
   2e438:      	ldr	d14, [sp, #528]
   2e43c:      	ldp	d10, d11, [sp, #496]
   2e440:      	ldr	d15, [sp, #536]
   2e444:      	str	d0, [sp, #408]
   2e448:      	ldr	d0, [sp, #408]
   2e44c:      	str	d0, [x4, #552]
   2e450:      	b	0x2def0 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x470>
   2e454:      	ldr	d17, [sp, #120]
   2e458:      	ldr	d16, [sp, #136]
   2e45c:      	ldr	d3, [sp, #152]
   2e460:      	b	0x2dfb0 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x530>
   2e464:      	fmov	d1, #1.00000000
   2e468:      	b	0x2dd08 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x288>
   2e46c:      	fmov	d11, #1.00000000
   2e470:      	b	0x2e1d0 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)+0x750>
   2e474:      	stp	d8, d9, [sp, #480]
   2e478:      	stp	d10, d11, [sp, #496]
   2e47c:      	str	d12, [sp, #512]
   2e480:      	str	d13, [sp, #520]
   2e484:      	str	d14, [sp, #528]
   2e488:      	str	d15, [sp, #536]
   2e48c:      	bl	0x192d0 <$x+0xf80>    ; __stack_chk_fail@GLIBC_2.17
