
wujihand_driver/wujihand_driver_node:	file format elf64-littleaarch64

Disassembly of section .text:

000000000005dc70 <decltype((declval<wujihandcpp::device::Finger::Sub>()) , ((void)())) wujihandcpp::device::DataOperator<wujihandcpp::device::Finger>::init_storage_info_internal<wujihandcpp::device::Finger>(wujihandcpp::device::Finger&, unsigned int, unsigned int, unsigned int)>:
   5dc70:      	stp	x29, x30, [sp, #-256]!
   5dc74:      	mov	x29, sp
   5dc78:      	str	x0, [sp, #248]
   5dc7c:      	lsl	w0, w2, #8
   5dc80:      	stp	x19, x20, [sp, #16]
   5dc84:      	stp	x21, x22, [sp, #32]
   5dc88:      	stp	x23, x24, [sp, #48]
   5dc8c:      	stp	x25, x26, [sp, #64]
   5dc90:      	stp	x27, x28, [sp, #80]
   5dc94:      	str	w0, [sp, #96]
   5dc98:      	mov	w0, w1
   5dc9c:      	str	wzr, [sp, #100]
   5dca0:      	str	x0, [sp, #240]
   5dca4:      	ldr	x0, [sp, #248]
   5dca8:      	stp	x3, x6, [sp, #104]
   5dcac:      	ldr	w2, [sp, #100]
   5dcb0:      	ldr	w3, [sp, #96]
   5dcb4:      	mov	w4, #513
   5dcb8:      	ldrh	w19, [x0, #8]
   5dcbc:      	ldr	w20, [x0, #12]
   5dcc0:      	and	w18, w3, #0xff
   5dcc4:      	ubfx	x21, x3, #8, #8
   5dcc8:      	str	w3, [sp, #96]
   5dccc:      	add	w19, w19, w2, lsl #4
   5dcd0:      	add	w20, w2, w20
   5dcd4:      	and	w19, w19, #0xffff
   5dcd8:      	lsl	w21, w21, #2
   5dcdc:      	add	w1, w19, #1
   5dce0:      	add	w21, w21, w3, uxtb
   5dce4:      	and	w1, w1, #0xffff
   5dce8:      	stp	x7, x8, [sp, #120]
   5dcec:      	bfxil	x28, x1, #0, #16
   5dcf0:      	bfxil	x27, x1, #0, #16
   5dcf4:      	ldr	x23, [x0]
   5dcf8:      	lsr	w2, w28, #16
   5dcfc:      	ldr	x0, [sp, #240]
   5dd00:      	and	w2, w2, #0xfffffc00
   5dd04:      	orr	w2, w2, w4
   5dd08:      	mov	w1, w20
   5dd0c:      	stp	x9, x10, [sp, #136]
   5dd10:      	lsr	x21, x0, x21
   5dd14:      	bfi	x28, x2, #16, #16
   5dd18:      	and	w22, w21, #0x1
   5dd1c:      	mov	x0, x23
   5dd20:      	str	w18, [sp, #192]
   5dd24:      	bfi	x28, x22, #32, #30
   5dd28:      	stp	x11, x12, [sp, #200]
   5dd2c:      	mov	x2, x28
   5dd30:      	stp	x13, x14, [sp, #216]
   5dd34:      	and	x21, x21, #0x1
   5dd38:      	str	x15, [sp, #232]
   5dd3c:      	bl	0x1cec0 <$x+0x2e0>    ; wujihandcpp::protocol::Handler::init_storage_info(int, wujihandcpp::protocol::Handler::StorageInfo)
   5dd40:      	lsr	w2, w27, #16
   5dd44:      	mov	w4, #514
   5dd48:      	and	w2, w2, #0xfffffc00
   5dd4c:      	add	w1, w20, #1
   5dd50:      	orr	w2, w2, w4
   5dd54:      	mov	x0, x23
   5dd58:      	bfi	x27, x2, #16, #16
   5dd5c:      	bfi	x27, x22, #32, #30
   5dd60:      	mov	x2, x27
   5dd64:      	bl	0x1cec0 <$x+0x2e0>    ; wujihandcpp::protocol::Handler::init_storage_info(int, wujihandcpp::protocol::Handler::StorageInfo)
   5dd68:      	ldr	x3, [sp, #104]
   5dd6c:      	add	w2, w19, #2
   5dd70:      	mov	w4, #257
   5dd74:      	add	w1, w20, #2
   5dd78:      	mov	x0, x23
   5dd7c:      	bfxil	x3, x2, #0, #16
   5dd80:      	lsr	w2, w3, #16
   5dd84:      	and	w2, w2, #0xfffffc00
   5dd88:      	orr	w2, w2, w4
   5dd8c:      	bfi	x3, x2, #16, #16
   5dd90:      	bfi	x3, x22, #32, #30
   5dd94:      	str	x3, [sp, #184]
   5dd98:      	mov	x2, x3
   5dd9c:      	bl	0x1cec0 <$x+0x2e0>    ; wujihandcpp::protocol::Handler::init_storage_info(int, wujihandcpp::protocol::Handler::StorageInfo)
   5dda0:      	ldp	x6, x7, [sp, #112]
   5dda4:      	add	w2, w19, #5
   5dda8:      	and	w2, w2, #0xffff
   5ddac:      	mov	w4, #264
   5ddb0:      	ldr	x8, [sp, #128]
   5ddb4:      	add	w1, w20, #3
   5ddb8:      	mov	x0, x23
   5ddbc:      	bfxil	x6, x2, #0, #16
   5ddc0:      	bfxil	x7, x2, #0, #16
   5ddc4:      	bfxil	x8, x2, #0, #16
   5ddc8:      	stp	x8, x7, [sp, #104]
   5ddcc:      	lsr	w2, w6, #16
   5ddd0:      	and	w2, w2, #0xfffffc00
   5ddd4:      	orr	w2, w2, w4
   5ddd8:      	bfi	x6, x2, #16, #16
   5dddc:      	bfi	x6, x22, #32, #30
   5dde0:      	str	x6, [sp, #176]
   5dde4:      	mov	x2, x6
   5dde8:      	bl	0x1cec0 <$x+0x2e0>    ; wujihandcpp::protocol::Handler::init_storage_info(int, wujihandcpp::protocol::Handler::StorageInfo)
   5ddec:      	ldr	x7, [sp, #112]
   5ddf0:      	mov	w4, #531
   5ddf4:      	add	w1, w20, #4
   5ddf8:      	mov	x0, x23
   5ddfc:      	lsr	w2, w7, #16
   5de00:      	and	w2, w2, #0xfffffc00
   5de04:      	orr	w2, w2, w4
   5de08:      	bfi	x7, x2, #16, #16
   5de0c:      	bfi	x7, x22, #32, #30
   5de10:      	str	x7, [sp, #168]
   5de14:      	mov	x2, x7
   5de18:      	bl	0x1cec0 <$x+0x2e0>    ; wujihandcpp::protocol::Handler::init_storage_info(int, wujihandcpp::protocol::Handler::StorageInfo)
   5de1c:      	ldr	x8, [sp, #104]
   5de20:      	mov	w16, #532
   5de24:      	add	w1, w20, #5
   5de28:      	mov	x0, x23
   5de2c:      	lsr	w2, w8, #16
   5de30:      	and	w2, w2, #0xfffffc00
   5de34:      	orr	w2, w2, w16
   5de38:      	bfi	x8, x2, #16, #16
   5de3c:      	bfi	x8, x22, #32, #30
   5de40:      	str	x8, [sp, #160]
   5de44:      	mov	x2, x8
   5de48:      	bl	0x1cec0 <$x+0x2e0>    ; wujihandcpp::protocol::Handler::init_storage_info(int, wujihandcpp::protocol::Handler::StorageInfo)
   5de4c:      	ldr	x9, [sp, #136]
   5de50:      	add	w1, w19, #7
   5de54:      	mov	w17, #258
   5de58:      	add	x16, x21, #64
   5de5c:      	mov	x0, x23
   5de60:      	bfxil	x9, x1, #0, #16
   5de64:      	add	w1, w20, #6
   5de68:      	lsr	w2, w9, #16
   5de6c:      	and	w2, w2, #0xfffffc00
   5de70:      	orr	w2, w2, w17
   5de74:      	bfi	x9, x2, #16, #16
   5de78:      	bfi	x9, x16, #32, #30
   5de7c:      	str	x9, [sp, #152]
   5de80:      	mov	x2, x9
   5de84:      	bl	0x1cec0 <$x+0x2e0>    ; wujihandcpp::protocol::Handler::init_storage_info(int, wujihandcpp::protocol::Handler::StorageInfo)
   5de88:      	ldr	x10, [sp, #144]
   5de8c:      	add	w2, w19, #11
   5de90:      	and	w2, w2, #0xffff
   5de94:      	mov	w16, #520
   5de98:      	ldr	x11, [sp, #200]
   5de9c:      	bfxil	x10, x2, #0, #16
   5dea0:      	add	w1, w20, #7
   5dea4:      	mov	x0, x23
   5dea8:      	bfxil	x11, x2, #0, #16
   5deac:      	lsr	w2, w10, #16
   5deb0:      	and	w2, w2, #0xfffffc00
   5deb4:      	str	x11, [sp, #104]
   5deb8:      	orr	w2, w2, w16
   5debc:      	bfi	x10, x2, #16, #16
   5dec0:      	bfi	x10, x22, #32, #30
   5dec4:      	str	x10, [sp, #144]
   5dec8:      	mov	x2, x10
   5decc:      	bl	0x1cec0 <$x+0x2e0>    ; wujihandcpp::protocol::Handler::init_storage_info(int, wujihandcpp::protocol::Handler::StorageInfo)
   5ded0:      	ldr	x11, [sp, #104]
   5ded4:      	mov	w16, #521
   5ded8:      	add	w1, w20, #8
   5dedc:      	mov	x0, x23
   5dee0:      	lsr	w2, w11, #16
   5dee4:      	and	w2, w2, #0xfffffc00
   5dee8:      	orr	w2, w2, w16
   5deec:      	bfi	x11, x2, #16, #16
   5def0:      	bfi	x11, x22, #32, #30
   5def4:      	str	x11, [sp, #136]
   5def8:      	mov	x2, x11
   5defc:      	bl	0x1cec0 <$x+0x2e0>    ; wujihandcpp::protocol::Handler::init_storage_info(int, wujihandcpp::protocol::Handler::StorageInfo)
   5df00:      	ldr	x12, [sp, #208]
   5df04:      	add	w2, w19, #13
   5df08:      	mov	w16, #260
   5df0c:      	add	w1, w20, #9
   5df10:      	mov	x0, x23
   5df14:      	bfxil	x12, x2, #0, #16
   5df18:      	lsr	w2, w12, #16
   5df1c:      	and	w2, w2, #0xfffffc00
   5df20:      	orr	w2, w2, w16
   5df24:      	bfi	x12, x2, #16, #16
   5df28:      	bfi	x12, x22, #32, #30
   5df2c:      	str	x12, [sp, #128]
   5df30:      	mov	x2, x12
   5df34:      	bl	0x1cec0 <$x+0x2e0>    ; wujihandcpp::protocol::Handler::init_storage_info(int, wujihandcpp::protocol::Handler::StorageInfo)
   5df38:      	ldr	x13, [sp, #216]
   5df3c:      	add	w2, w19, #63
   5df40:      	add	w1, w20, #10
   5df44:      	mov	x0, x23
   5df48:      	bfxil	x13, x2, #0, #16
   5df4c:      	lsr	w2, w13, #16
   5df50:      	and	w2, w2, #0xfffffc00
   5df54:      	orr	w2, w2, #0x200
   5df58:      	bfi	x13, x2, #16, #16
   5df5c:      	bfi	x13, x22, #32, #30
   5df60:      	str	x13, [sp, #120]
   5df64:      	mov	x2, x13
   5df68:      	bl	0x1cec0 <$x+0x2e0>    ; wujihandcpp::protocol::Handler::init_storage_info(int, wujihandcpp::protocol::Handler::StorageInfo)
   5df6c:      	ldr	x14, [sp, #224]
   5df70:      	add	w2, w19, #64
   5df74:      	add	x16, x21, #2
   5df78:      	add	w1, w20, #11
   5df7c:      	mov	x0, x23
   5df80:      	bfxil	x14, x2, #0, #16
   5df84:      	lsr	w2, w14, #16
   5df88:      	and	w2, w2, #0xfffffc00
   5df8c:      	orr	w2, w2, #0x100
   5df90:      	bfi	x14, x2, #16, #16
   5df94:      	bfi	x14, x16, #32, #30
   5df98:      	str	x14, [sp, #112]
   5df9c:      	mov	x2, x14
   5dfa0:      	bl	0x1cec0 <$x+0x2e0>    ; wujihandcpp::protocol::Handler::init_storage_info(int, wujihandcpp::protocol::Handler::StorageInfo)
   5dfa4:      	ldr	w3, [sp, #96]
   5dfa8:      	ldr	w18, [sp, #192]
   5dfac:      	cmp	w3, #0
   5dfb0:      	cset	w22, ne
   5dfb4:      	cmp	w18, #0
   5dfb8:      	cset	w1, eq
   5dfbc:      	ands	w0, w22, w1
   5dfc0:      	str	w0, [sp, #104]
   5dfc4:      	ldp	x14, x13, [sp, #112]
   5dfc8:      	ldp	x12, x11, [sp, #128]
   5dfcc:      	ldp	x10, x9, [sp, #144]
   5dfd0:      	ldp	x8, x7, [sp, #160]
   5dfd4:      	ldp	x6, x3, [sp, #176]
   5dfd8:      	ldr	x15, [sp, #232]
   5dfdc:      	b.eq	0x5e284 <decltype((declval<wujihandcpp::device::Finger::Sub>()) , ((void)())) wujihandcpp::device::DataOperator<wujihandcpp::device::Finger>::init_storage_info_internal<wujihandcpp::device::Finger>(wujihandcpp::device::Finger&, unsigned int, unsigned int, unsigned int)+0x614>
   5dfe0:      	lsr	w17, w25, #16
   5dfe4:      	add	w16, w19, #100
   5dfe8:      	and	w17, w17, #0xfffffc00
   5dfec:      	add	w2, w19, #122
   5dff0:      	orr	w17, w17, #0x200
   5dff4:      	and	w16, w16, #0xffff
   5dff8:      	and	w2, w2, #0xffff
   5dffc:      	add	w1, w20, #12
   5e000:      	bfi	x25, x17, #16, #16
   5e004:      	cbnz	x21, 0x5e184 <decltype((declval<wujihandcpp::device::Finger::Sub>()) , ((void)())) wujihandcpp::device::DataOperator<wujihandcpp::device::Finger>::init_storage_info_internal<wujihandcpp::device::Finger>(wujihandcpp::device::Finger&, unsigned int, unsigned int, unsigned int)+0x514>
   5e008:      	bfxil	x25, x16, #0, #16
   5e00c:      	mov	x21, #12
   5e010:      	bfxil	x24, x2, #0, #16
   5e014:      	mov	x0, x23
   5e018:      	bfi	x25, x21, #32, #30
   5e01c:      	stp	x3, x6, [sp, #112]
   5e020:      	mov	x2, x25
   5e024:      	stp	x7, x8, [sp, #128]
   5e028:      	stp	x9, x10, [sp, #144]
   5e02c:      	stp	x11, x12, [sp, #160]
   5e030:      	stp	x13, x14, [sp, #176]
   5e034:      	str	x15, [sp, #192]
   5e038:      	bl	0x1cec0 <$x+0x2e0>    ; wujihandcpp::protocol::Handler::init_storage_info(int, wujihandcpp::protocol::Handler::StorageInfo)
   5e03c:      	lsr	w2, w24, #16
   5e040:      	add	w1, w20, #13
   5e044:      	and	w2, w2, #0xfffffc00
   5e048:      	mov	x0, x23
   5e04c:      	orr	w2, w2, #0x200
   5e050:      	bfi	x24, x2, #16, #16
   5e054:      	bfi	x24, x21, #32, #30
   5e058:      	mov	x2, x24
   5e05c:      	bl	0x1cec0 <$x+0x2e0>    ; wujihandcpp::protocol::Handler::init_storage_info(int, wujihandcpp::protocol::Handler::StorageInfo)
   5e060:      	lsr	w1, w26, #16
   5e064:      	mov	w2, #540
   5e068:      	and	w1, w1, #0xfffffc00
   5e06c:      	add	w19, w19, #14
   5e070:      	ldp	x3, x6, [sp, #112]
   5e074:      	orr	w1, w1, w2
   5e078:      	ldp	x7, x8, [sp, #128]
   5e07c:      	mov	w2, w21
   5e080:      	ldp	x9, x10, [sp, #144]
   5e084:      	and	w19, w19, #0xffff
   5e088:      	ldp	x11, x12, [sp, #160]
   5e08c:      	bfi	x26, x1, #16, #16
   5e090:      	ldp	x13, x14, [sp, #176]
   5e094:      	ldr	x15, [sp, #192]
   5e098:      	bfxil	x26, x19, #0, #16
   5e09c:      	mov	x0, x23
   5e0a0:      	add	w1, w20, #14
   5e0a4:      	bfi	x26, x2, #32, #30
   5e0a8:      	stp	x3, x6, [sp, #112]
   5e0ac:      	mov	x2, x26
   5e0b0:      	stp	x7, x8, [sp, #128]
   5e0b4:      	stp	x9, x10, [sp, #144]
   5e0b8:      	stp	x11, x12, [sp, #160]
   5e0bc:      	stp	x13, x14, [sp, #176]
   5e0c0:      	str	x15, [sp, #192]
   5e0c4:      	bl	0x1cec0 <$x+0x2e0>    ; wujihandcpp::protocol::Handler::init_storage_info(int, wujihandcpp::protocol::Handler::StorageInfo)
   5e0c8:      	ldr	w0, [sp, #104]
   5e0cc:      	ldp	x3, x6, [sp, #112]
   5e0d0:      	ldp	x7, x8, [sp, #128]
   5e0d4:      	ldp	x9, x10, [sp, #144]
   5e0d8:      	ldp	x11, x12, [sp, #160]
   5e0dc:      	ldp	x13, x14, [sp, #176]
   5e0e0:      	ldr	x15, [sp, #192]
   5e0e4:      	cbnz	w0, 0x5e32c <decltype((declval<wujihandcpp::device::Finger::Sub>()) , ((void)())) wujihandcpp::device::DataOperator<wujihandcpp::device::Finger>::init_storage_info_internal<wujihandcpp::device::Finger>(wujihandcpp::device::Finger&, unsigned int, unsigned int, unsigned int)+0x6bc>
   5e0e8:      	lsr	w1, w15, #16
   5e0ec:      	mov	w16, #540
   5e0f0:      	and	w1, w1, #0xfffffc00
   5e0f4:      	mov	w2, #4
   5e0f8:      	orr	w1, w1, w16
   5e0fc:      	bfi	x15, x1, #16, #16
   5e100:      	bfxil	x15, x19, #0, #16
   5e104:      	add	w1, w20, #15
   5e108:      	mov	x0, x23
   5e10c:      	stp	x6, x7, [sp, #120]
   5e110:      	bfi	x15, x2, #32, #30
   5e114:      	stp	x15, x3, [sp, #104]
   5e118:      	ldr	w3, [sp, #100]
   5e11c:      	ldr	w2, [sp, #96]
   5e120:      	add	w19, w3, #16
   5e124:      	str	w19, [sp, #100]
   5e128:      	add	w2, w2, #1
   5e12c:      	str	w2, [sp, #96]
   5e130:      	mov	x2, x15
   5e134:      	stp	x8, x9, [sp, #136]
   5e138:      	stp	x10, x11, [sp, #152]
   5e13c:      	stp	x12, x13, [sp, #168]
   5e140:      	str	x14, [sp, #184]
   5e144:      	bl	0x1cec0 <$x+0x2e0>    ; wujihandcpp::protocol::Handler::init_storage_info(int, wujihandcpp::protocol::Handler::StorageInfo)
   5e148:      	cmp	w19, #64
   5e14c:      	ldp	x15, x3, [sp, #104]
   5e150:      	ldp	x6, x7, [sp, #120]
   5e154:      	ldp	x8, x9, [sp, #136]
   5e158:      	ldp	x10, x11, [sp, #152]
   5e15c:      	ldp	x12, x13, [sp, #168]
   5e160:      	ldr	x14, [sp, #184]
   5e164:      	b.ne	0x5dca4 <decltype((declval<wujihandcpp::device::Finger::Sub>()) , ((void)())) wujihandcpp::device::DataOperator<wujihandcpp::device::Finger>::init_storage_info_internal<wujihandcpp::device::Finger>(wujihandcpp::device::Finger&, unsigned int, unsigned int, unsigned int)+0x34>
   5e168:      	ldp	x19, x20, [sp, #16]
   5e16c:      	ldp	x21, x22, [sp, #32]
   5e170:      	ldp	x23, x24, [sp, #48]
   5e174:      	ldp	x25, x26, [sp, #64]
   5e178:      	ldp	x27, x28, [sp, #80]
   5e17c:      	ldp	x29, x30, [sp], #256
   5e180:      	ret
   5e184:      	bfxil	x25, x16, #0, #16
   5e188:      	mov	x22, #13
   5e18c:      	bfxil	x24, x2, #0, #16
   5e190:      	mov	x0, x23
   5e194:      	bfi	x25, x22, #32, #30
   5e198:      	stp	x3, x6, [sp, #112]
   5e19c:      	mov	x2, x25
   5e1a0:      	stp	x7, x8, [sp, #128]
   5e1a4:      	stp	x9, x10, [sp, #144]
   5e1a8:      	stp	x11, x12, [sp, #160]
   5e1ac:      	stp	x13, x14, [sp, #176]
   5e1b0:      	str	x15, [sp, #192]
   5e1b4:      	bl	0x1cec0 <$x+0x2e0>    ; wujihandcpp::protocol::Handler::init_storage_info(int, wujihandcpp::protocol::Handler::StorageInfo)
   5e1b8:      	lsr	w2, w24, #16
   5e1bc:      	add	w1, w20, #13
   5e1c0:      	and	w2, w2, #0xfffffc00
   5e1c4:      	mov	x0, x23
   5e1c8:      	orr	w2, w2, #0x200
   5e1cc:      	bfi	x24, x2, #16, #16
   5e1d0:      	bfi	x24, x22, #32, #30
   5e1d4:      	mov	x2, x24
   5e1d8:      	bl	0x1cec0 <$x+0x2e0>    ; wujihandcpp::protocol::Handler::init_storage_info(int, wujihandcpp::protocol::Handler::StorageInfo)
   5e1dc:      	ldp	x3, x6, [sp, #112]
   5e1e0:      	mov	w18, w22
   5e1e4:      	ldp	x7, x8, [sp, #128]
   5e1e8:      	mov	w2, #12
   5e1ec:      	ldp	x9, x10, [sp, #144]
   5e1f0:      	mov	w1, #28
   5e1f4:      	ldp	x11, x12, [sp, #160]
   5e1f8:      	ldp	x13, x14, [sp, #176]
   5e1fc:      	ldr	x15, [sp, #192]
   5e200:      	bfi	x26, x1, #16, #8
   5e204:      	add	w19, w19, #14
   5e208:      	mov	x1, #2
   5e20c:      	and	w19, w19, #0xffff
   5e210:      	bfi	x26, x1, #24, #2
   5e214:      	cbz	x21, 0x5e098 <decltype((declval<wujihandcpp::device::Finger::Sub>()) , ((void)())) wujihandcpp::device::DataOperator<wujihandcpp::device::Finger>::init_storage_info_internal<wujihandcpp::device::Finger>(wujihandcpp::device::Finger&, unsigned int, unsigned int, unsigned int)+0x428>
   5e218:      	bfxil	x26, x19, #0, #16
   5e21c:      	mov	x0, x23
   5e220:      	add	w1, w20, #14
   5e224:      	stp	x3, x6, [sp, #112]
   5e228:      	bfi	x26, x18, #32, #30
   5e22c:      	mov	x2, x26
   5e230:      	stp	x7, x8, [sp, #128]
   5e234:      	stp	x9, x10, [sp, #144]
   5e238:      	stp	x11, x12, [sp, #160]
   5e23c:      	stp	x13, x14, [sp, #176]
   5e240:      	str	x15, [sp, #192]
   5e244:      	bl	0x1cec0 <$x+0x2e0>    ; wujihandcpp::protocol::Handler::init_storage_info(int, wujihandcpp::protocol::Handler::StorageInfo)
   5e248:      	ldr	w0, [sp, #104]
   5e24c:      	ldp	x3, x6, [sp, #112]
   5e250:      	ldp	x7, x8, [sp, #128]
   5e254:      	ldp	x9, x10, [sp, #144]
   5e258:      	ldp	x11, x12, [sp, #160]
   5e25c:      	ldp	x13, x14, [sp, #176]
   5e260:      	ldr	x15, [sp, #192]
   5e264:      	cbnz	w0, 0x5e38c <decltype((declval<wujihandcpp::device::Finger::Sub>()) , ((void)())) wujihandcpp::device::DataOperator<wujihandcpp::device::Finger>::init_storage_info_internal<wujihandcpp::device::Finger>(wujihandcpp::device::Finger&, unsigned int, unsigned int, unsigned int)+0x71c>
   5e268:      	lsr	w1, w15, #16
   5e26c:      	mov	w16, #540
   5e270:      	and	w1, w1, #0xfffffc00
   5e274:      	mov	w2, #5
   5e278:      	orr	w1, w1, w16
   5e27c:      	bfi	x15, x1, #16, #16
   5e280:      	b	0x5e100 <decltype((declval<wujihandcpp::device::Finger::Sub>()) , ((void)())) wujihandcpp::device::DataOperator<wujihandcpp::device::Finger>::init_storage_info_internal<wujihandcpp::device::Finger>(wujihandcpp::device::Finger&, unsigned int, unsigned int, unsigned int)+0x490>
   5e284:      	lsr	w2, w25, #16
   5e288:      	add	w16, w19, #100
   5e28c:      	and	w2, w2, #0xfffffc00
   5e290:      	add	w1, w19, #122
   5e294:      	orr	w2, w2, #0x200
   5e298:      	and	w17, w16, #0xffff
   5e29c:      	and	w16, w1, #0xffff
   5e2a0:      	stp	x3, x6, [sp, #112]
   5e2a4:      	bfi	x25, x2, #16, #16
   5e2a8:      	stp	x7, x8, [sp, #128]
   5e2ac:      	add	w1, w20, #12
   5e2b0:      	bfxil	x25, x17, #0, #16
   5e2b4:      	stp	x9, x10, [sp, #144]
   5e2b8:      	bfxil	x24, x16, #0, #16
   5e2bc:      	stp	x11, x12, [sp, #160]
   5e2c0:      	stp	x13, x14, [sp, #176]
   5e2c4:      	str	x15, [sp, #192]
   5e2c8:      	cbz	x21, 0x5e348 <decltype((declval<wujihandcpp::device::Finger::Sub>()) , ((void)())) wujihandcpp::device::DataOperator<wujihandcpp::device::Finger>::init_storage_info_internal<wujihandcpp::device::Finger>(wujihandcpp::device::Finger&, unsigned int, unsigned int, unsigned int)+0x6d8>
   5e2cc:      	mov	x22, #5
   5e2d0:      	mov	x0, x23
   5e2d4:      	bfi	x25, x22, #32, #30
   5e2d8:      	mov	x2, x25
   5e2dc:      	bl	0x1cec0 <$x+0x2e0>    ; wujihandcpp::protocol::Handler::init_storage_info(int, wujihandcpp::protocol::Handler::StorageInfo)
   5e2e0:      	lsr	w2, w24, #16
   5e2e4:      	add	w1, w20, #13
   5e2e8:      	and	w2, w2, #0xfffffc00
   5e2ec:      	mov	x0, x23
   5e2f0:      	orr	w2, w2, #0x200
   5e2f4:      	bfi	x24, x2, #16, #16
   5e2f8:      	bfi	x24, x22, #32, #30
   5e2fc:      	mov	x2, x24
   5e300:      	bl	0x1cec0 <$x+0x2e0>    ; wujihandcpp::protocol::Handler::init_storage_info(int, wujihandcpp::protocol::Handler::StorageInfo)
   5e304:      	mov	w18, w22
   5e308:      	mov	w2, #4
   5e30c:      	mov	w1, #27
   5e310:      	ldp	x3, x6, [sp, #112]
   5e314:      	ldp	x7, x8, [sp, #128]
   5e318:      	ldp	x9, x10, [sp, #144]
   5e31c:      	ldp	x11, x12, [sp, #160]
   5e320:      	ldp	x13, x14, [sp, #176]
   5e324:      	ldr	x15, [sp, #192]
   5e328:      	b	0x5e200 <decltype((declval<wujihandcpp::device::Finger::Sub>()) , ((void)())) wujihandcpp::device::DataOperator<wujihandcpp::device::Finger>::init_storage_info_internal<wujihandcpp::device::Finger>(wujihandcpp::device::Finger&, unsigned int, unsigned int, unsigned int)+0x590>
   5e32c:      	lsr	w1, w15, #16
   5e330:      	mov	w16, #539
   5e334:      	and	w1, w1, #0xfffffc00
   5e338:      	mov	w2, #12
   5e33c:      	orr	w1, w1, w16
   5e340:      	bfi	x15, x1, #16, #16
   5e344:      	b	0x5e100 <decltype((declval<wujihandcpp::device::Finger::Sub>()) , ((void)())) wujihandcpp::device::DataOperator<wujihandcpp::device::Finger>::init_storage_info_internal<wujihandcpp::device::Finger>(wujihandcpp::device::Finger&, unsigned int, unsigned int, unsigned int)+0x490>
   5e348:      	mov	x21, #4
   5e34c:      	mov	x0, x23
   5e350:      	bfi	x25, x21, #32, #30
   5e354:      	mov	x2, x25
   5e358:      	bl	0x1cec0 <$x+0x2e0>    ; wujihandcpp::protocol::Handler::init_storage_info(int, wujihandcpp::protocol::Handler::StorageInfo)
   5e35c:      	lsr	w2, w24, #16
   5e360:      	add	w1, w20, #13
   5e364:      	and	w2, w2, #0xfffffc00
   5e368:      	mov	x0, x23
   5e36c:      	orr	w2, w2, #0x200
   5e370:      	bfi	x24, x2, #16, #16
   5e374:      	bfi	x24, x21, #32, #30
   5e378:      	mov	x2, x24
   5e37c:      	bl	0x1cec0 <$x+0x2e0>    ; wujihandcpp::protocol::Handler::init_storage_info(int, wujihandcpp::protocol::Handler::StorageInfo)
   5e380:      	lsr	w1, w26, #16
   5e384:      	mov	w2, #539
   5e388:      	b	0x5e068 <decltype((declval<wujihandcpp::device::Finger::Sub>()) , ((void)())) wujihandcpp::device::DataOperator<wujihandcpp::device::Finger>::init_storage_info_internal<wujihandcpp::device::Finger>(wujihandcpp::device::Finger&, unsigned int, unsigned int, unsigned int)+0x3f8>
   5e38c:      	lsr	w1, w15, #16
   5e390:      	mov	w16, #539
   5e394:      	and	w1, w1, #0xfffffc00
   5e398:      	mov	w2, #13
   5e39c:      	orr	w1, w1, w16
   5e3a0:      	bfi	x15, x1, #16, #16
   5e3a4:      	b	0x5e100 <decltype((declval<wujihandcpp::device::Finger::Sub>()) , ((void)())) wujihandcpp::device::DataOperator<wujihandcpp::device::Finger>::init_storage_info_internal<wujihandcpp::device::Finger>(wujihandcpp::device::Finger&, unsigned int, unsigned int, unsigned int)+0x490>
   5e3a8:      	nop
   5e3ac:      	nop

000000000005e3b0 <void std::_Destroy_aux<false>::__destroy<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >*>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >*, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >*)>:
   5e3b0:      	stp	x29, x30, [sp, #-32]!
   5e3b4:      	mov	x29, sp
   5e3b8:      	stp	x19, x20, [sp, #16]
   5e3bc:      	mov	x19, x0
   5e3c0:      	mov	x20, x1
   5e3c4:      	cmp	x0, x1
   5e3c8:      	b.eq	0x5e3f8 <void std::_Destroy_aux<false>::__destroy<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >*>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >*, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >*)+0x48>
   5e3cc:      	nop
   5e3d0:      	mov	x2, x19
   5e3d4:      	ldr	x0, [x2], #16
   5e3d8:      	cmp	x0, x2
   5e3dc:      	b.eq	0x5e404 <void std::_Destroy_aux<false>::__destroy<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >*>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >*, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >*)+0x54>
   5e3e0:      	ldr	x1, [x19, #16]
   5e3e4:      	add	x19, x19, #32
   5e3e8:      	add	x1, x1, #1
   5e3ec:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5e3f0:      	cmp	x20, x19
   5e3f4:      	b.ne	0x5e3d0 <void std::_Destroy_aux<false>::__destroy<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >*>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >*, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >*)+0x20>
   5e3f8:      	ldp	x19, x20, [sp, #16]
   5e3fc:      	ldp	x29, x30, [sp], #32
