   219b0:      	stp	x29, x30, [sp, #-64]!
   219b4:      	mov	x29, sp
   219b8:      	stp	x19, x20, [sp, #16]
   219bc:      	stp	x21, x22, [sp, #32]
   219c0:      	sub	sp, sp, #2080
   219c4:      	str	xzr, [sp, #1024]
   219c8:      	add	x4, x0, #1784
   219cc:      	adrp	x2, 0xbe000 <wujihand_driver::WujiHandDriverNode::start_home(unsigned long)+0x290>
   219d0:      	add	x3, x0, #1944
   219d4:      	ldr	x2, [x2, #3856]
   219d8:      	mov	x19, x0
   219dc:      	ldp	q0, q1, [x4]
   219e0:      	ldr	x0, [x2]
   219e4:      	str	x0, [sp, #2072]
   219e8:      	mov	x0, #0
   219ec:      	ldr	x0, [x19, #2592]
   219f0:      	mov	x20, x1
   219f4:      	ldr	x21, [x19, #2600]
   219f8:      	stp	q0, q1, [x3]
   219fc:      	ldp	q0, q1, [x4, #32]
   21a00:      	stp	q0, q1, [x3, #32]
   21a04:      	ldp	q0, q1, [x4, #64]
   21a08:      	stp	q0, q1, [x3, #64]
   21a0c:      	ldp	q0, q1, [x4, #96]
   21a10:      	stp	q0, q1, [x3, #96]
   21a14:      	ldp	q0, q1, [x4, #128]
   21a18:      	stp	q0, q1, [x3, #128]
   21a1c:      	cmp	x21, #4
   21a20:      	b.hi	0x21afc <wujihand_driver::WujiHandDriverNode::start_home(unsigned long)+0x14c>
   21a24:      	cbnz	x21, 0x21b88 <wujihand_driver::WujiHandDriverNode::start_home(unsigned long)+0x1d8>
   21a28:      	add	x2, x19, #1440
   21a2c:      	ldp	q0, q1, [x2]
   21a30:      	add	x0, x19, #2104
   21a34:      	stp	q0, q1, [x0]
   21a38:      	ldp	q0, q1, [x2, #32]
   21a3c:      	stp	q0, q1, [x0, #32]
   21a40:      	ldp	q0, q1, [x2, #64]
   21a44:      	stp	q0, q1, [x0, #64]
   21a48:      	ldp	q0, q1, [x2, #96]
   21a4c:      	stp	q0, q1, [x0, #96]
   21a50:      	ldp	q0, q1, [x2, #128]
   21a54:      	stp	q0, q1, [x0, #128]
   21a58:      	bl	0x1d740 <$x+0xb60>    ; std::chrono::_V2::steady_clock::now()@GLIBCXX_3.4.19
   21a5c:      	mov	w2, #257
   21a60:      	mov	w1, #1
   21a64:      	strh	w2, [x19, #2696]
   21a68:      	strb	wzr, [x19, #2698]
   21a6c:      	str	x20, [x19, #2704]
   21a70:      	strb	w1, [x19, #2712]
   21a74:      	str	x0, [x19, #2720]
   21a78:      	add	x0, x19, #2658
   21a7c:      	stlrb	wzr, [x0]
   21a80:      	adrp	x0, 0xbe000 <wujihand_driver::WujiHandDriverNode::update_home()+0xa0>
   21a84:      	ldr	x0, [x0, #3840]
   21a88:      	ldrb	w0, [x0]
   21a8c:      	cbz	w0, 0x21ba4 <wujihand_driver::WujiHandDriverNode::start_home(unsigned long)+0x1f4>
   21a90:      	add	x22, sp, #8
   21a94:      	mov	x0, x19
   21a98:      	mov	x8, x22
   21a9c:      	bl	0x1dbc0 <$x+0xfe0>    ; rclcpp::Node::get_logger() const
   21aa0:      	ldr	x0, [sp, #8]
   21aa4:      	cbz	x0, 0x21aac <wujihand_driver::WujiHandDriverNode::start_home(unsigned long)+0xfc>
   21aa8:      	ldr	x0, [x0]
   21aac:      	mov	w1, #20
   21ab0:      	bl	0x1d3c0 <$x+0x7e0>    ; rcutils_logging_logger_is_enabled_for
   21ab4:      	ldr	x1, [sp, #16]
   21ab8:      	and	w21, w0, #0xff
   21abc:      	cbz	x1, 0x21ac8 <wujihand_driver::WujiHandDriverNode::start_home(unsigned long)+0x118>
   21ac0:      	mov	x0, x1
   21ac4:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   21ac8:      	cbnz	w21, 0x21b3c <wujihand_driver::WujiHandDriverNode::start_home(unsigned long)+0x18c>
   21acc:      	adrp	x0, 0xbe000 <wujihand_driver::WujiHandDriverNode::update_home()+0xec>
   21ad0:      	ldr	x0, [x0, #3856]
   21ad4:      	ldr	x2, [sp, #2072]
   21ad8:      	ldr	x1, [x0]
   21adc:      	subs	x2, x2, x1
   21ae0:      	mov	x1, #0
   21ae4:      	b.ne	0x21c28 <wujihand_driver::WujiHandDriverNode::start_home(unsigned long)+0x278>
   21ae8:      	add	sp, sp, #2080
   21aec:      	ldp	x19, x20, [sp, #16]
   21af0:      	ldp	x21, x22, [sp, #32]
   21af4:      	ldp	x29, x30, [sp], #64
   21af8:      	ret
   21afc:      	ldr	w1, [x0]
   21b00:      	mov	w0, #25964
   21b04:      	movk	w0, #29798, lsl #16
   21b08:      	cmp	w1, w0
   21b0c:      	b.ne	0x21a28 <wujihand_driver::WujiHandDriverNode::start_home(unsigned long)+0x78>
   21b10:      	sub	x21, x21, #4
   21b14:      	mov	x0, #2147483647
   21b18:      	cmp	x21, x0
   21b1c:      	b.gt	0x21a28 <wujihand_driver::WujiHandDriverNode::start_home(unsigned long)+0x78>
   21b20:      	mov	x0, #-2147483648
   21b24:      	cmp	x21, x0
   21b28:      	b.lt	0x21a28 <wujihand_driver::WujiHandDriverNode::start_home(unsigned long)+0x78>
   21b2c:      	nop
   21b30:      	cbnz	w21, 0x21a28 <wujihand_driver::WujiHandDriverNode::start_home(unsigned long)+0x78>
   21b34:      	add	x2, x19, #1280
   21b38:      	b	0x21a2c <wujihand_driver::WujiHandDriverNode::start_home(unsigned long)+0x7c>
   21b3c:      	mov	x8, x22
   21b40:      	mov	x0, x19
   21b44:      	bl	0x1dbc0 <$x+0xfe0>    ; rclcpp::Node::get_logger() const
   21b48:      	ldr	x2, [sp, #8]
   21b4c:      	cbz	x2, 0x21b54 <wujihand_driver::WujiHandDriverNode::start_home(unsigned long)+0x1a4>
   21b50:      	ldr	x2, [x2]
   21b54:      	adrp	x3, 0x83000 <wujihand_driver::WujiHandDriverNode::update_home()+0x88>
   21b58:      	ldr	x4, [x19, #2592]
   21b5c:      	adrp	x0, 0xbf000 <wujihand_driver::WujiHandDriverNode::update_home()+0x180>
   21b60:      	ldr	d0, [x19, #1272]
   21b64:      	mov	x5, x20
   21b68:      	add	x3, x3, #336    ; 0x83150 "Starting Wuji %s home for motion_id=%llu (%.2f s)"
   21b6c:      	add	x0, x0, #664    ; 0xbf298 .data
   21b70:      	mov	w1, #20
   21b74:      	bl	0x1d550 <$x+0x970>    ; rcutils_log
   21b78:      	ldr	x0, [sp, #16]
   21b7c:      	cbz	x0, 0x21acc <wujihand_driver::WujiHandDriverNode::start_home(unsigned long)+0x11c>
   21b80:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   21b84:      	b	0x21acc <wujihand_driver::WujiHandDriverNode::start_home(unsigned long)+0x11c>
   21b88:      	adrp	x1, 0x83000 <wujihand_driver::WujiHandDriverNode::update_home()+0xbc>
   21b8c:      	mov	x2, x21
   21b90:      	add	x1, x1, #392    ; 0x83188 "left"
   21b94:      	bl	0x1d060 <$x+0x480>    ; memcmp@GLIBC_2.17
   21b98:      	cbnz	w0, 0x21a28 <wujihand_driver::WujiHandDriverNode::start_home(unsigned long)+0x78>
   21b9c:      	sub	x21, x21, #4
   21ba0:      	b	0x21b30 <wujihand_driver::WujiHandDriverNode::start_home(unsigned long)+0x180>
   21ba4:      	bl	0x1cdc0 <$x+0x1e0>    ; rcutils_logging_initialize
   21ba8:      	cbz	w0, 0x21a90 <wujihand_driver::WujiHandDriverNode::start_home(unsigned long)+0xe0>
   21bac:      	adrp	x21, 0xbe000 <wujihand_driver::WujiHandDriverNode::update_home()+0x1cc>
   21bb0:      	mov	x2, #117
   21bb4:      	mov	x1, #1
   21bb8:      	add	x22, sp, #24
   21bbc:      	ldr	x21, [x21, #4048]
   21bc0:      	adrp	x0, 0x83000 <wujihand_driver::WujiHandDriverNode::update_home()+0xf4>
   21bc4:      	add	x0, x0, #216    ; 0x830d8 "[rcutils|/src/Apex_Tools/native_ws/src/wujihand_driver/src/wujihand_driver_node.cpp:429] error initializing logging: "
   21bc8:      	ldr	x3, [x21]
   21bcc:      	str	x23, [sp, #2128]
   21bd0:      	add	x23, sp, #1048
   21bd4:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   21bd8:      	mov	x8, x22
   21bdc:      	bl	0x1d1b0 <$x+0x5d0>    ; rcutils_get_error_string
   21be0:      	mov	x8, x23
   21be4:      	bl	0x1d1b0 <$x+0x5d0>    ; rcutils_get_error_string
   21be8:      	mov	x0, x23
   21bec:      	bl	0x1cda0 <$x+0x1c0>    ; strlen@GLIBC_2.17
   21bf0:      	mov	x2, x0
   21bf4:      	ldr	x3, [x21]
   21bf8:      	mov	x1, #1
   21bfc:      	mov	x0, x22
   21c00:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   21c04:      	ldr	x3, [x21]
   21c08:      	mov	x2, #1
   21c0c:      	mov	x1, x2
   21c10:      	adrp	x0, 0x84000 <wujihand_driver::WujiHandDriverNode::update_home()+0x148>
   21c14:      	add	x0, x0, #992    ; 0x843e0 .rodata
   21c18:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   21c1c:      	bl	0x1d530 <$x+0x950>    ; rcutils_reset_error
   21c20:      	ldr	x23, [sp, #2128]
   21c24:      	b	0x21a90 <wujihand_driver::WujiHandDriverNode::start_home(unsigned long)+0xe0>
   21c28:      	str	x23, [sp, #2128]
   21c2c:      	bl	0x1ce20 <$x+0x240>    ; __stack_chk_fail@GLIBC_2.17
   21c30:      	ldr	x1, [sp, #16]
   21c34:      	str	x23, [sp, #2128]
   21c38:      	mov	x19, x0
   21c3c:      	cbz	x1, 0x21c48 <wujihand_driver::WujiHandDriverNode::start_home(unsigned long)+0x298>
   21c40:      	mov	x0, x1
   21c44:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   21c48:      	mov	x0, x19
   21c4c:      	bl	0x1dbe0 <$x+0x1000>    ; _Unwind_Resume@GCC_3.0
   21c50:      	b	0x21c30 <wujihand_driver::WujiHandDriverNode::start_home(unsigned long)+0x280>

0000000000021c54 <wujihand_driver::WujiHandDriverNode::update_home()>:
   21c54:      	stp	x29, x30, [sp, #-64]!
   21c58:      	mov	x29, sp
   21c5c:      	stp	x19, x20, [sp, #16]
   21c60:      	sub	sp, sp, #2240
   21c64:      	str	xzr, [sp, #1024]
   21c68:      	adrp	x1, 0xbe000 <wujihand_driver::WujiHandDriverNode::update_home()+0x288>
   21c6c:      	mov	x19, x0
   21c70:      	ldrb	w0, [x0, #2696]
   21c74:      	ldr	x1, [x1, #3856]
   21c78:      	ldr	x2, [x1]
   21c7c:      	str	x2, [sp, #2232]
   21c80:      	mov	x2, #0
   21c84:      	cbnz	w0, 0x21cb4 <wujihand_driver::WujiHandDriverNode::update_home()+0x60>
   21c88:      	adrp	x0, 0xbe000 <wujihand_driver::WujiHandDriverNode::update_home()+0x2a8>
   21c8c:      	ldr	x0, [x0, #3856]
   21c90:      	ldr	x2, [sp, #2232]
   21c94:      	ldr	x1, [x0]
   21c98:      	subs	x2, x2, x1
   21c9c:      	mov	x1, #0
   21ca0:      	b.ne	0x21f84 <wujihand_driver::WujiHandDriverNode::update_home()+0x330>
   21ca4:      	add	sp, sp, #2240
   21ca8:      	ldp	x19, x20, [sp, #16]
   21cac:      	ldp	x29, x30, [sp], #64
   21cb0:      	ret
   21cb4:      	str	d8, [sp, #2288]
   21cb8:      	bl	0x1d740 <$x+0xb60>    ; std::chrono::_V2::steady_clock::now()@GLIBCXX_3.4.19
   21cbc:      	ldr	x2, [x19, #2720]
   21cc0:      	mov	x1, #225833675390976
   21cc4:      	movk	x1, #16845, lsl #48
   21cc8:      	fmov	d0, x1
   21ccc:      	sub	x0, x0, x2
   21cd0:      	ldr	d1, [x19, #1272]
   21cd4:      	scvtf	d8, x0
   21cd8:      	fdiv	d8, d8, d0
   21cdc:      	fdiv	d8, d8, d1
   21ce0:      	fcmpe	d8, #0.0
   21ce4:      	b.mi	0x21d0c <wujihand_driver::WujiHandDriverNode::update_home()+0xb8>
   21ce8:      	fmov	d0, #1.00000000
   21cec:      	fcmpe	d8, d0
   21cf0:      	b.gt	0x21eb0 <wujihand_driver::WujiHandDriverNode::update_home()+0x25c>
   21cf4:      	fmov	d2, #2.00000000
   21cf8:      	fmov	d1, #3.00000000
   21cfc:      	fmul	d0, d8, d8
   21d00:      	fmsub	d1, d8, d2, d1
   21d04:      	fmul	d0, d0, d1
   21d08:      	b	0x21d14 <wujihand_driver::WujiHandDriverNode::update_home()+0xc0>
   21d0c:      	movi	d0, #0000000000000000
   21d10:      	fmov	d8, d0
   21d14:      	add	x2, x19, #2048
   21d18:      	add	x7, sp, #1200
   21d1c:      	sub	x0, x2, #104
   21d20:      	sub	x3, x2, #40
   21d24:      	add	x4, x2, #24    ; 0xbe018 .data.rel.ro
   21d28:      	add	x5, x2, #88    ; 0xbe058 .data.rel.ro
   21d2c:      	add	x6, x2, #152    ; 0xbe098 .data.rel.ro
   21d30:      	add	x8, sp, #1280
   21d34:      	ldp	q18, q17, [x0]
   21d38:      	add	x20, sp, #1200
   21d3c:      	ldp	q6, q5, [x3]
   21d40:      	mov	x1, x20
   21d44:      	ldp	q2, q1, [x4]
   21d48:      	ldp	q26, q25, [x5]
   21d4c:      	ldp	q22, q21, [x6]
   21d50:      	ldp	q16, q7, [x0, #32]
   21d54:      	ldp	q4, q3, [x3, #32]
   21d58:      	ldp	q28, q27, [x4, #32]
   21d5c:      	ldp	q24, q23, [x5, #32]
   21d60:      	ldp	q20, q19, [x6, #32]
   21d64:      	fsub	v28.2d, v28.2d, v18.2d
   21d68:      	fsub	v27.2d, v27.2d, v17.2d
   21d6c:      	fsub	v26.2d, v26.2d, v16.2d
   21d70:      	fsub	v25.2d, v25.2d, v7.2d
   21d74:      	fsub	v24.2d, v24.2d, v6.2d
   21d78:      	fsub	v23.2d, v23.2d, v5.2d
   21d7c:      	fsub	v22.2d, v22.2d, v4.2d
   21d80:      	fsub	v21.2d, v21.2d, v3.2d
   21d84:      	fsub	v20.2d, v20.2d, v2.2d
   21d88:      	fsub	v19.2d, v19.2d, v1.2d
   21d8c:      	fmla	v5.2d, v23.2d, v0.d[0]
   21d90:      	fmla	v4.2d, v22.2d, v0.d[0]
   21d94:      	fmla	v3.2d, v21.2d, v0.d[0]
   21d98:      	fmla	v2.2d, v20.2d, v0.d[0]
   21d9c:      	fmla	v1.2d, v19.2d, v0.d[0]
   21da0:      	fmla	v18.2d, v28.2d, v0.d[0]
   21da4:      	fmla	v17.2d, v27.2d, v0.d[0]
   21da8:      	stp	q4, q3, [sp, #112]
   21dac:      	fmla	v16.2d, v26.2d, v0.d[0]
   21db0:      	stp	q2, q1, [sp, #144]
   21db4:      	fmla	v7.2d, v25.2d, v0.d[0]
   21db8:      	stp	q18, q17, [x7]
   21dbc:      	fmla	v6.2d, v24.2d, v0.d[0]
   21dc0:      	stp	q18, q17, [sp, #16]
   21dc4:      	stp	q16, q7, [sp, #48]
   21dc8:      	stp	q6, q5, [sp, #80]
   21dcc:      	stp	q16, q7, [x7, #32]
   21dd0:      	ldr	x0, [x19, #904]
   21dd4:      	str	q6, [sp, #1264]
   21dd8:      	ldr	x2, [x0]
   21ddc:      	ldr	x2, [x2, #32]
   21de0:      	stp	q5, q4, [x8]
   21de4:      	stp	q3, q2, [x8, #32]
   21de8:      	str	q1, [sp, #1344]
   21dec:      	blr	x2
   21df0:      	add	x1, sp, #16
   21df4:      	fmov	d0, #1.00000000
   21df8:      	add	x0, x19, #1600
   21dfc:      	fcmpe	d8, d0
   21e00:      	ldp	q2, q3, [x1]
   21e04:      	ldp	q0, q1, [x1, #32]
   21e08:      	stp	q2, q3, [x0]
   21e0c:      	stp	q0, q1, [x0, #32]
   21e10:      	ldp	q4, q5, [x1, #64]
   21e14:      	ldp	q2, q3, [x1, #96]
   21e18:      	ldp	q0, q1, [x1, #128]
   21e1c:      	stp	q4, q5, [x0, #64]
   21e20:      	stp	q2, q3, [x0, #96]
   21e24:      	stp	q0, q1, [x0, #128]
   21e28:      	b.ge	0x21e34 <wujihand_driver::WujiHandDriverNode::update_home()+0x1e0>
   21e2c:      	ldr	d8, [sp, #2288]
   21e30:      	b	0x21c88 <wujihand_driver::WujiHandDriverNode::update_home()+0x34>
   21e34:      	str	x21, [sp, #2272]
   21e38:      	str	x22, [sp, #2280]
   21e3c:      	strb	wzr, [x19, #2696]
   21e40:      	add	x0, x19, #2656
   21e44:      	ldarb	w1, [x0]
   21e48:      	adrp	x0, 0xbe000 <wujihand_driver::WujiHandDriverNode::hold_actual_positions()+0x108>
   21e4c:      	tst	w1, #0xff
   21e50:      	cset	w1, eq
   21e54:      	strb	w1, [x19, #2698]
   21e58:      	ldr	x0, [x0, #3840]
   21e5c:      	ldrb	w0, [x0]
   21e60:      	cbz	w0, 0x21f0c <wujihand_driver::WujiHandDriverNode::update_home()+0x2b8>
   21e64:      	mov	x21, sp
   21e68:      	mov	x0, x19
   21e6c:      	mov	x8, x21
   21e70:      	bl	0x1dbc0 <$x+0xfe0>    ; rclcpp::Node::get_logger() const
   21e74:      	ldr	x0, [sp]
   21e78:      	cbz	x0, 0x21e80 <wujihand_driver::WujiHandDriverNode::update_home()+0x22c>
   21e7c:      	ldr	x0, [x0]
   21e80:      	mov	w1, #20
   21e84:      	bl	0x1d3c0 <$x+0x7e0>    ; rcutils_logging_logger_is_enabled_for
   21e88:      	ldr	x1, [sp, #8]
   21e8c:      	and	w20, w0, #0xff
   21e90:      	cbz	x1, 0x21e9c <wujihand_driver::WujiHandDriverNode::update_home()+0x248>
   21e94:      	mov	x0, x1
   21e98:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   21e9c:      	cbnz	w20, 0x21eb8 <wujihand_driver::WujiHandDriverNode::update_home()+0x264>
   21ea0:      	ldr	x21, [sp, #2272]
   21ea4:      	ldr	x22, [sp, #2280]
   21ea8:      	ldr	d8, [sp, #2288]
   21eac:      	b	0x21c88 <wujihand_driver::WujiHandDriverNode::update_home()+0x34>
   21eb0:      	fmov	d8, d0
   21eb4:      	b	0x21d14 <wujihand_driver::WujiHandDriverNode::update_home()+0xc0>
   21eb8:      	mov	x8, x21
   21ebc:      	mov	x0, x19
   21ec0:      	bl	0x1dbc0 <$x+0xfe0>    ; rclcpp::Node::get_logger() const
   21ec4:      	ldr	x2, [sp]
   21ec8:      	cbz	x2, 0x21ed0 <wujihand_driver::WujiHandDriverNode::update_home()+0x27c>
   21ecc:      	ldr	x2, [x2]
   21ed0:      	adrp	x0, 0xbf000 <wujihand_driver::WujiHandDriverNode::hold_actual_positions()+0x194>
   21ed4:      	ldr	x4, [x19, #2592]
   21ed8:      	add	x0, x0, #664    ; 0xbf298 .data
   21edc:      	adrp	x3, 0x83000 <wujihand_driver::WujiHandDriverNode::hold_actual_positions()+0xb0>
   21ee0:      	add	x0, x0, #24    ; 0xbf018 .data
   21ee4:      	add	x3, x3, #520    ; 0x83208 "Wuji %s home target sent (arrival not verified); release and press footkey to resume live control"
   21ee8:      	mov	w1, #20
   21eec:      	bl	0x1d550 <$x+0x970>    ; rcutils_log
   21ef0:      	ldr	x0, [sp, #8]
   21ef4:      	cbz	x0, 0x21ea0 <wujihand_driver::WujiHandDriverNode::update_home()+0x24c>
   21ef8:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   21efc:      	ldr	x21, [sp, #2272]
   21f00:      	ldr	x22, [sp, #2280]
   21f04:      	ldr	d8, [sp, #2288]
   21f08:      	b	0x21c88 <wujihand_driver::WujiHandDriverNode::update_home()+0x34>
   21f0c:      	bl	0x1cdc0 <$x+0x1e0>    ; rcutils_logging_initialize
   21f10:      	cbz	w0, 0x21e64 <wujihand_driver::WujiHandDriverNode::update_home()+0x210>
   21f14:      	adrp	x21, 0xbe000 <wujihand_driver::WujiHandDriverNode::hold_actual_positions()+0x1d4>
   21f18:      	mov	x2, #117
   21f1c:      	mov	x1, #1
   21f20:      	add	x22, sp, #176
   21f24:      	ldr	x21, [x21, #4048]
   21f28:      	adrp	x0, 0x83000 <wujihand_driver::WujiHandDriverNode::hold_actual_positions()+0xfc>
   21f2c:      	add	x0, x0, #400    ; 0x83190 "[rcutils|/src/Apex_Tools/native_ws/src/wujihand_driver/src/wujihand_driver_node.cpp:453] error initializing logging: "
   21f30:      	ldr	x3, [x21]
   21f34:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   21f38:      	mov	x8, x22
   21f3c:      	bl	0x1d1b0 <$x+0x5d0>    ; rcutils_get_error_string
   21f40:      	mov	x8, x20
   21f44:      	bl	0x1d1b0 <$x+0x5d0>    ; rcutils_get_error_string
   21f48:      	mov	x0, x20
   21f4c:      	bl	0x1cda0 <$x+0x1c0>    ; strlen@GLIBC_2.17
   21f50:      	mov	x2, x0
   21f54:      	ldr	x3, [x21]
   21f58:      	mov	x0, x22
   21f5c:      	mov	x1, #1
   21f60:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   21f64:      	ldr	x3, [x21]
   21f68:      	mov	x2, #1
   21f6c:      	mov	x1, x2
   21f70:      	adrp	x0, 0x84000 <wujihand_driver::WujiHandDriverNode::hold_actual_positions()+0x148>
   21f74:      	add	x0, x0, #992    ; 0x843e0 .rodata
   21f78:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   21f7c:      	bl	0x1d530 <$x+0x950>    ; rcutils_reset_error
   21f80:      	b	0x21e64 <wujihand_driver::WujiHandDriverNode::update_home()+0x210>
   21f84:      	str	x21, [sp, #2272]
   21f88:      	str	x22, [sp, #2280]
   21f8c:      	str	d8, [sp, #2288]
   21f90:      	bl	0x1ce20 <$x+0x240>    ; __stack_chk_fail@GLIBC_2.17
   21f94:      	ldr	x1, [sp, #8]
   21f98:      	mov	x19, x0
   21f9c:      	cbz	x1, 0x21fa8 <wujihand_driver::WujiHandDriverNode::update_home()+0x354>
   21fa0:      	mov	x0, x1
   21fa4:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   21fa8:      	mov	x0, x19
   21fac:      	bl	0x1dbe0 <$x+0x1000>    ; _Unwind_Resume@GCC_3.0
   21fb0:      	b	0x21f94 <wujihand_driver::WujiHandDriverNode::update_home()+0x340>

0000000000021fb4 <wujihand_driver::WujiHandDriverNode::hold_actual_positions()>:
   21fb4:      	stp	x29, x30, [sp, #-48]!
   21fb8:      	mov	x29, sp
   21fbc:      	stp	x19, x20, [sp, #16]
   21fc0:      	sub	sp, sp, #2080
   21fc4:      	str	xzr, [sp, #1024]
   21fc8:      	adrp	x1, 0xbe000 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x2c>
   21fcc:      	mov	x19, x0
   21fd0:      	ldrb	w0, [x0, #2584]
   21fd4:      	ldr	x1, [x1, #3856]
   21fd8:      	ldr	x2, [x1]
   21fdc:      	str	x2, [sp, #2072]
   21fe0:      	mov	x2, #0
   21fe4:      	cbz	w0, 0x2208c <wujihand_driver::WujiHandDriverNode::hold_actual_positions()+0xd8>
   21fe8:      	ldr	x0, [x19, #904]
   21fec:      	cbz	x0, 0x2208c <wujihand_driver::WujiHandDriverNode::hold_actual_positions()+0xd8>
   21ff0:      	add	x2, x19, #2048
   21ff4:      	add	x3, x19, #1536
   21ff8:      	ldr	x4, [x0]
   21ffc:      	add	x1, sp, #1040
   22000:      	ldur	q0, [x2, #-232]
   22004:      	ldur	q2, [x2, #-248]
   22008:      	str	q0, [sp, #1072]
   2200c:      	ldur	q1, [x2, #-216]
   22010:      	str	q2, [sp, #1056]
   22014:      	ldur	q0, [x2, #-184]
   22018:      	str	q1, [sp, #1088]
   2201c:      	ldur	q2, [x2, #-200]
   22020:      	str	q0, [sp, #1120]
   22024:      	ldur	q1, [x2, #-168]
   22028:      	str	q2, [sp, #1104]
   2202c:      	ldur	q0, [x2, #-136]
   22030:      	str	q1, [sp, #1136]
   22034:      	ldur	q2, [x2, #-152]
   22038:      	ldur	q1, [x2, #-120]
   2203c:      	ldr	x2, [x4, #32]
   22040:      	str	q0, [sp, #1168]
   22044:      	ldur	q0, [x3, #248]
   22048:      	str	q2, [sp, #1152]
   2204c:      	str	q1, [sp, #1184]
   22050:      	str	q0, [sp, #1040]
   22054:      	blr	x2
   22058:      	add	x0, x19, #1784
   2205c:      	add	x19, x19, #1600
   22060:      	ldp	q0, q1, [x0]
   22064:      	stp	q0, q1, [x19]
   22068:      	ldp	q0, q1, [x0, #32]
   2206c:      	stp	q0, q1, [x19, #32]
   22070:      	ldp	q0, q1, [x0, #64]
   22074:      	stp	q0, q1, [x19, #64]
   22078:      	ldp	q0, q1, [x0, #96]
   2207c:      	stp	q0, q1, [x19, #96]
   22080:      	ldp	q0, q1, [x0, #128]
   22084:      	stp	q0, q1, [x19, #128]
   22088:      	b	0x220e8 <wujihand_driver::WujiHandDriverNode::hold_actual_positions()+0x134>
   2208c:      	adrp	x0, 0xbe000 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0xec>
   22090:      	ldr	x0, [x0, #3840]
   22094:      	ldrb	w0, [x0]
   22098:      	str	x21, [sp, #2112]
   2209c:      	str	x22, [sp, #2120]
   220a0:      	cbz	w0, 0x22160 <wujihand_driver::WujiHandDriverNode::hold_actual_positions()+0x1ac>
   220a4:      	mov	x21, sp
   220a8:      	mov	x0, x19
   220ac:      	mov	x8, x21
   220b0:      	bl	0x1dbc0 <$x+0xfe0>    ; rclcpp::Node::get_logger() const
   220b4:      	ldr	x0, [sp]
   220b8:      	cbz	x0, 0x220c0 <wujihand_driver::WujiHandDriverNode::hold_actual_positions()+0x10c>
   220bc:      	ldr	x0, [x0]
   220c0:      	mov	w1, #30
   220c4:      	bl	0x1d3c0 <$x+0x7e0>    ; rcutils_logging_logger_is_enabled_for
   220c8:      	ldr	x1, [sp, #8]
   220cc:      	and	w20, w0, #0xff
   220d0:      	cbz	x1, 0x220dc <wujihand_driver::WujiHandDriverNode::hold_actual_positions()+0x128>
   220d4:      	mov	x0, x1
   220d8:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   220dc:      	cbnz	w20, 0x22114 <wujihand_driver::WujiHandDriverNode::hold_actual_positions()+0x160>
   220e0:      	ldr	x21, [sp, #2112]
   220e4:      	ldr	x22, [sp, #2120]
   220e8:      	adrp	x0, 0xbe000 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x148>
   220ec:      	ldr	x0, [x0, #3856]
   220f0:      	ldr	x2, [sp, #2072]
   220f4:      	ldr	x1, [x0]
   220f8:      	subs	x2, x2, x1
   220fc:      	mov	x1, #0
   22100:      	b.ne	0x221dc <wujihand_driver::WujiHandDriverNode::hold_actual_positions()+0x228>
   22104:      	add	sp, sp, #2080
   22108:      	ldp	x19, x20, [sp, #16]
   2210c:      	ldp	x29, x30, [sp], #48
   22110:      	ret
   22114:      	mov	x8, x21
   22118:      	mov	x0, x19
   2211c:      	bl	0x1dbc0 <$x+0xfe0>    ; rclcpp::Node::get_logger() const
   22120:      	ldr	x2, [sp]
   22124:      	cbz	x2, 0x2212c <wujihand_driver::WujiHandDriverNode::hold_actual_positions()+0x178>
   22128:      	ldr	x2, [x2]
   2212c:      	adrp	x0, 0xbf000 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x190>
   22130:      	add	x0, x0, #664    ; 0xbf298 .data
   22134:      	adrp	x3, 0x83000 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0xa8>
   22138:      	add	x0, x0, #48    ; 0xbf030 .data
   2213c:      	add	x3, x3, #744    ; 0x832e8 "Control disabled while hardware is unavailable"
   22140:      	mov	w1, #30
   22144:      	bl	0x1d550 <$x+0x970>    ; rcutils_log
   22148:      	ldr	x0, [sp, #8]
   2214c:      	cbz	x0, 0x220e0 <wujihand_driver::WujiHandDriverNode::hold_actual_positions()+0x12c>
   22150:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   22154:      	ldr	x21, [sp, #2112]
   22158:      	ldr	x22, [sp, #2120]
   2215c:      	b	0x220e8 <wujihand_driver::WujiHandDriverNode::hold_actual_positions()+0x134>
   22160:      	bl	0x1cdc0 <$x+0x1e0>    ; rcutils_logging_initialize
   22164:      	cbz	w0, 0x220a4 <wujihand_driver::WujiHandDriverNode::hold_actual_positions()+0xf0>
   22168:      	adrp	x20, 0xbe000 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x1c8>
   2216c:      	mov	x2, #117
   22170:      	mov	x1, #1
   22174:      	add	x21, sp, #16
   22178:      	ldr	x20, [x20, #4048]
   2217c:      	adrp	x0, 0x83000 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0xf0>
   22180:      	add	x0, x0, #624    ; 0x83270 "[rcutils|/src/Apex_Tools/native_ws/src/wujihand_driver/src/wujihand_driver_node.cpp:411] error initializing logging: "
   22184:      	add	x22, sp, #1040
   22188:      	ldr	x3, [x20]
   2218c:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   22190:      	mov	x8, x21
   22194:      	bl	0x1d1b0 <$x+0x5d0>    ; rcutils_get_error_string
   22198:      	mov	x8, x22
   2219c:      	bl	0x1d1b0 <$x+0x5d0>    ; rcutils_get_error_string
   221a0:      	mov	x0, x22
   221a4:      	bl	0x1cda0 <$x+0x1c0>    ; strlen@GLIBC_2.17
   221a8:      	mov	x2, x0
   221ac:      	ldr	x3, [x20]
   221b0:      	mov	x0, x21
   221b4:      	mov	x1, #1
   221b8:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   221bc:      	ldr	x3, [x20]
   221c0:      	mov	x2, #1
   221c4:      	mov	x1, x2
   221c8:      	adrp	x0, 0x84000 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x140>
   221cc:      	add	x0, x0, #992    ; 0x843e0 .rodata
   221d0:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   221d4:      	bl	0x1d530 <$x+0x950>    ; rcutils_reset_error
   221d8:      	b	0x220a4 <wujihand_driver::WujiHandDriverNode::hold_actual_positions()+0xf0>
   221dc:      	str	x21, [sp, #2112]
   221e0:      	str	x22, [sp, #2120]
   221e4:      	bl	0x1ce20 <$x+0x240>    ; __stack_chk_fail@GLIBC_2.17
   221e8:      	ldr	x1, [sp, #8]
   221ec:      	mov	x19, x0
   221f0:      	cbz	x1, 0x221fc <wujihand_driver::WujiHandDriverNode::hold_actual_positions()+0x248>
   221f4:      	mov	x0, x1
   221f8:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   221fc:      	mov	x0, x19
   22200:      	bl	0x1dbe0 <$x+0x1000>    ; _Unwind_Resume@GCC_3.0
   22204:      	b	0x221e8 <wujihand_driver::WujiHandDriverNode::hold_actual_positions()+0x234>
   22208:      	nop
   2220c:      	nop

0000000000022210 <wujihand_driver::WujiHandDriverNode::update_control_enabled()>:
   22210:      	stp	x29, x30, [sp, #-48]!
   22214:      	mov	x29, sp
   22218:      	stp	x19, x20, [sp, #16]
   2221c:      	sub	sp, sp, #2080
   22220:      	str	xzr, [sp, #1024]
   22224:      	adrp	x1, 0xbe000 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x284>
   22228:      	mov	x19, x0
   2222c:      	ldr	x1, [x1, #3856]
   22230:      	ldr	x0, [x1]
   22234:      	str	x0, [sp, #2072]
   22238:      	mov	x0, #0
   2223c:      	add	x0, x19, #2656
   22240:      	ldarb	w0, [x0]
   22244:      	and	w20, w0, #0xff
   22248:      	add	x0, x19, #2657
   2224c:      	ldarb	w0, [x0]
   22250:      	ldrb	w2, [x19, #2696]
   22254:      	add	x1, x19, #2658
   22258:      	cbnz	w2, 0x2231c <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x10c>
   2225c:      	str	x21, [sp, #2112]
   22260:      	and	w21, w0, #0xff
   22264:      	ldrb	w0, [x19, #2697]
   22268:      	str	x22, [sp, #2120]
   2226c:      	cbnz	w0, 0x22314 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x104>
   22270:      	orr	w0, w21, w20
   22274:      	cbz	w0, 0x22314 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x104>
   22278:      	mov	w0, #1
   2227c:      	bl	0x82dd0 <__aarch64_swp1_acq_rel>
   22280:      	tst	w0, #0xff
   22284:      	b.ne	0x222e0 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0xd0>
   22288:      	adrp	x0, 0xbe000 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x2e8>
   2228c:      	cmp	w21, #0
   22290:      	ccmp	w20, #0, #4, ne
   22294:      	ldr	x0, [x0, #3840]
   22298:      	ldrb	w0, [x0]
   2229c:      	b.eq	0x223c8 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x1b8>
   222a0:      	cbz	w0, 0x22508 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x2f8>
   222a4:      	add	x20, sp, #8
   222a8:      	mov	x0, x19
   222ac:      	mov	x8, x20
   222b0:      	bl	0x1dbc0 <$x+0xfe0>    ; rclcpp::Node::get_logger() const
   222b4:      	ldr	x0, [sp, #8]
   222b8:      	cbz	x0, 0x222c0 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0xb0>
   222bc:      	ldr	x0, [x0]
   222c0:      	mov	w1, #20
   222c4:      	bl	0x1d3c0 <$x+0x7e0>    ; rcutils_logging_logger_is_enabled_for
   222c8:      	ldr	x1, [sp, #16]
   222cc:      	and	w21, w0, #0xff
   222d0:      	cbz	x1, 0x222dc <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0xcc>
   222d4:      	mov	x0, x1
   222d8:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   222dc:      	cbnz	w21, 0x224bc <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x2ac>
   222e0:      	ldr	x21, [sp, #2112]
   222e4:      	ldr	x22, [sp, #2120]
   222e8:      	adrp	x0, 0xbe000 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x348>
   222ec:      	ldr	x0, [x0, #3856]
   222f0:      	ldr	x2, [sp, #2072]
   222f4:      	ldr	x1, [x0]
   222f8:      	subs	x2, x2, x1
   222fc:      	mov	x1, #0
   22300:      	b.ne	0x226f8 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x4e8>
   22304:      	add	sp, sp, #2080
   22308:      	ldp	x19, x20, [sp, #16]
   2230c:      	ldp	x29, x30, [sp], #48
   22310:      	ret
   22314:      	ldr	x21, [sp, #2112]
   22318:      	ldr	x22, [sp, #2120]
   2231c:      	mov	w0, #0
   22320:      	bl	0x82dd0 <__aarch64_swp1_acq_rel>
   22324:      	tst	w0, #0xff
   22328:      	b.eq	0x222e8 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0xd8>
   2232c:      	ldrb	w0, [x19, #2696]
   22330:      	cbnz	w0, 0x222e8 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0xd8>
   22334:      	mov	x0, x19
   22338:      	str	x21, [sp, #2112]
   2233c:      	str	x22, [sp, #2120]
   22340:      	bl	0x21fb4 <wujihand_driver::WujiHandDriverNode::hold_actual_positions()>
   22344:      	adrp	x0, 0xbe000 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x3a4>
   22348:      	ldr	x0, [x0, #3840]
   2234c:      	ldrb	w0, [x0]
   22350:      	cbz	w0, 0x22584 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x374>
   22354:      	add	x20, sp, #8
   22358:      	mov	x0, x19
   2235c:      	mov	x8, x20
   22360:      	bl	0x1dbc0 <$x+0xfe0>    ; rclcpp::Node::get_logger() const
   22364:      	ldr	x0, [sp, #8]
   22368:      	cbz	x0, 0x22370 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x160>
   2236c:      	ldr	x0, [x0]
   22370:      	mov	w1, #20
   22374:      	bl	0x1d3c0 <$x+0x7e0>    ; rcutils_logging_logger_is_enabled_for
   22378:      	ldr	x1, [sp, #16]
   2237c:      	and	w21, w0, #0xff
   22380:      	cbz	x1, 0x2238c <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x17c>
   22384:      	mov	x0, x1
   22388:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2238c:      	cbz	w21, 0x222e0 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0xd0>
   22390:      	mov	x8, x20
   22394:      	mov	x0, x19
   22398:      	bl	0x1dbc0 <$x+0xfe0>    ; rclcpp::Node::get_logger() const
   2239c:      	ldr	x2, [sp, #8]
   223a0:      	cbz	x2, 0x223a8 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x198>
   223a4:      	ldr	x2, [x2]
   223a8:      	adrp	x0, 0xbf000 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x40c>
   223ac:      	add	x0, x0, #664    ; 0xbf298 .data
   223b0:      	adrp	x3, 0x83000 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x324>
   223b4:      	add	x0, x0, #144    ; 0xbf090 .data
   223b8:      	add	x3, x3, #1384    ; 0x83568 "Control disabled; holding measured joint positions"
   223bc:      	mov	w1, #20
   223c0:      	bl	0x1d550 <$x+0x970>    ; rcutils_log
   223c4:      	b	0x224f0 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x2e0>
   223c8:      	cbz	w20, 0x22444 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x234>
   223cc:      	cbz	w0, 0x22600 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x3f0>
   223d0:      	add	x20, sp, #8
   223d4:      	mov	x0, x19
   223d8:      	mov	x8, x20
   223dc:      	bl	0x1dbc0 <$x+0xfe0>    ; rclcpp::Node::get_logger() const
   223e0:      	ldr	x0, [sp, #8]
   223e4:      	cbz	x0, 0x223ec <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x1dc>
   223e8:      	ldr	x0, [x0]
   223ec:      	mov	w1, #20
   223f0:      	bl	0x1d3c0 <$x+0x7e0>    ; rcutils_logging_logger_is_enabled_for
   223f4:      	ldr	x1, [sp, #16]
   223f8:      	and	w21, w0, #0xff
   223fc:      	cbz	x1, 0x22408 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x1f8>
   22400:      	mov	x0, x1
   22404:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   22408:      	cbz	w21, 0x222e0 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0xd0>
   2240c:      	mov	x8, x20
   22410:      	mov	x0, x19
   22414:      	bl	0x1dbc0 <$x+0xfe0>    ; rclcpp::Node::get_logger() const
   22418:      	ldr	x2, [sp, #8]
   2241c:      	cbz	x2, 0x22424 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x214>
   22420:      	ldr	x2, [x2]
   22424:      	adrp	x0, 0xbf000 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x488>
   22428:      	add	x0, x0, #664    ; 0xbf298 .data
   2242c:      	adrp	x3, 0x83000 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x3a0>
   22430:      	add	x0, x0, #96    ; 0xbf060 .data
   22434:      	add	x3, x3, #1080    ; 0x83438 "Control enabled by footkey"
   22438:      	mov	w1, #20
   2243c:      	bl	0x1d550 <$x+0x970>    ; rcutils_log
   22440:      	b	0x224f0 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x2e0>
   22444:      	cbz	w0, 0x2267c <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x46c>
   22448:      	add	x20, sp, #8
   2244c:      	mov	x0, x19
   22450:      	mov	x8, x20
   22454:      	bl	0x1dbc0 <$x+0xfe0>    ; rclcpp::Node::get_logger() const
   22458:      	ldr	x0, [sp, #8]
   2245c:      	cbz	x0, 0x22464 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x254>
   22460:      	ldr	x0, [x0]
   22464:      	mov	w1, #20
   22468:      	bl	0x1d3c0 <$x+0x7e0>    ; rcutils_logging_logger_is_enabled_for
   2246c:      	ldr	x1, [sp, #16]
   22470:      	and	w21, w0, #0xff
   22474:      	cbz	x1, 0x22480 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x270>
   22478:      	mov	x0, x1
   2247c:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   22480:      	cbz	w21, 0x222e0 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0xd0>
   22484:      	mov	x8, x20
   22488:      	mov	x0, x19
   2248c:      	bl	0x1dbc0 <$x+0xfe0>    ; rclcpp::Node::get_logger() const
   22490:      	ldr	x2, [sp, #8]
   22494:      	cbz	x2, 0x2249c <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x28c>
   22498:      	ldr	x2, [x2]
   2249c:      	adrp	x0, 0xbf000 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x500>
   224a0:      	add	x0, x0, #664    ; 0xbf298 .data
   224a4:      	adrp	x3, 0x83000 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x418>
   224a8:      	add	x0, x0, #120    ; 0xbf078 .data
   224ac:      	add	x3, x3, #1232    ; 0x834d0 "Control enabled by playback_key"
   224b0:      	mov	w1, #20
   224b4:      	bl	0x1d550 <$x+0x970>    ; rcutils_log
   224b8:      	b	0x224f0 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x2e0>
   224bc:      	mov	x8, x20
   224c0:      	mov	x0, x19
   224c4:      	bl	0x1dbc0 <$x+0xfe0>    ; rclcpp::Node::get_logger() const
   224c8:      	ldr	x2, [sp, #8]
   224cc:      	cbz	x2, 0x224d4 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x2c4>
   224d0:      	ldr	x2, [x2]
   224d4:      	adrp	x0, 0xbf000 <wujihand_driver::WujiHandDriverNode::playback_key_callback(std::shared_ptr<std_msgs::msg::Bool_<std::allocator<void> > >)+0x8>
   224d8:      	add	x0, x0, #664    ; 0xbf298 .data
   224dc:      	adrp	x3, 0x83000 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x450>
   224e0:      	add	x0, x0, #72    ; 0xbf048 .data
   224e4:      	add	x3, x3, #912    ; 0x83390 "Control enabled by footkey and playback_key"
   224e8:      	mov	w1, #20
   224ec:      	bl	0x1d550 <$x+0x970>    ; rcutils_log
   224f0:      	ldr	x0, [sp, #16]
   224f4:      	cbz	x0, 0x222e0 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0xd0>
   224f8:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   224fc:      	ldr	x21, [sp, #2112]
   22500:      	ldr	x22, [sp, #2120]
   22504:      	b	0x222e8 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0xd8>
   22508:      	bl	0x1cdc0 <$x+0x1e0>    ; rcutils_logging_initialize
   2250c:      	cbz	w0, 0x222a4 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x94>
   22510:      	adrp	x20, 0xbe000 <wujihand_driver::WujiHandDriverNode::footkey_callback(std::shared_ptr<std_msgs::msg::Bool_<std::allocator<void> > >)+0x2c>
   22514:      	mov	x2, #117
   22518:      	mov	x1, #1
   2251c:      	add	x21, sp, #24
   22520:      	ldr	x20, [x20, #4048]
   22524:      	adrp	x0, 0x83000 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x498>
   22528:      	add	x0, x0, #792    ; 0x83318 "[rcutils|/src/Apex_Tools/native_ws/src/wujihand_driver/src/wujihand_driver_node.cpp:394] error initializing logging: "
   2252c:      	add	x22, sp, #1048
   22530:      	ldr	x3, [x20]
   22534:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   22538:      	mov	x8, x21
   2253c:      	bl	0x1d1b0 <$x+0x5d0>    ; rcutils_get_error_string
   22540:      	mov	x8, x22
   22544:      	bl	0x1d1b0 <$x+0x5d0>    ; rcutils_get_error_string
   22548:      	mov	x0, x22
   2254c:      	bl	0x1cda0 <$x+0x1c0>    ; strlen@GLIBC_2.17
   22550:      	mov	x2, x0
   22554:      	ldr	x3, [x20]
   22558:      	mov	x0, x21
   2255c:      	mov	x1, #1
   22560:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   22564:      	ldr	x3, [x20]
   22568:      	mov	x2, #1
   2256c:      	mov	x1, x2
   22570:      	adrp	x0, 0x84000 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x4e8>
   22574:      	add	x0, x0, #992    ; 0x843e0 .rodata
   22578:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   2257c:      	bl	0x1d530 <$x+0x950>    ; rcutils_reset_error
   22580:      	b	0x222a4 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x94>
   22584:      	bl	0x1cdc0 <$x+0x1e0>    ; rcutils_logging_initialize
   22588:      	cbz	w0, 0x22354 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x144>
   2258c:      	adrp	x20, 0xbe000 <wujihand_driver::WujiHandDriverNode::footkey_callback(std::shared_ptr<std_msgs::msg::Bool_<std::allocator<void> > >)+0xa8>
   22590:      	mov	x2, #117
   22594:      	mov	x1, #1
   22598:      	add	x21, sp, #24
   2259c:      	ldr	x20, [x20, #4048]
   225a0:      	adrp	x0, 0x83000 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x514>
   225a4:      	add	x0, x0, #1264    ; 0x834f0 "[rcutils|/src/Apex_Tools/native_ws/src/wujihand_driver/src/wujihand_driver_node.cpp:405] error initializing logging: "
   225a8:      	add	x22, sp, #1048
   225ac:      	ldr	x3, [x20]
   225b0:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   225b4:      	mov	x8, x21
   225b8:      	bl	0x1d1b0 <$x+0x5d0>    ; rcutils_get_error_string
   225bc:      	mov	x8, x22
   225c0:      	bl	0x1d1b0 <$x+0x5d0>    ; rcutils_get_error_string
   225c4:      	mov	x0, x22
   225c8:      	bl	0x1cda0 <$x+0x1c0>    ; strlen@GLIBC_2.17
   225cc:      	mov	x2, x0
   225d0:      	ldr	x3, [x20]
   225d4:      	mov	x0, x21
   225d8:      	mov	x1, #1
   225dc:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   225e0:      	ldr	x3, [x20]
   225e4:      	mov	x2, #1
   225e8:      	mov	x1, x2
   225ec:      	adrp	x0, 0x84000 <wujihand_driver::WujiHandDriverNode::footkey_callback(std::shared_ptr<std_msgs::msg::Bool_<std::allocator<void> > >)+0x20>
   225f0:      	add	x0, x0, #992    ; 0x843e0 .rodata
   225f4:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   225f8:      	bl	0x1d530 <$x+0x950>    ; rcutils_reset_error
   225fc:      	b	0x22354 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x144>
   22600:      	bl	0x1cdc0 <$x+0x1e0>    ; rcutils_logging_initialize
   22604:      	cbz	w0, 0x223d0 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x1c0>
   22608:      	adrp	x20, 0xbe000 <wujihand_driver::WujiHandDriverNode::footkey_callback(std::shared_ptr<std_msgs::msg::Bool_<std::allocator<void> > >)+0x124>
   2260c:      	mov	x2, #117
   22610:      	mov	x1, #1
   22614:      	add	x21, sp, #24
   22618:      	ldr	x20, [x20, #4048]
   2261c:      	adrp	x0, 0x83000 <wujihand_driver::WujiHandDriverNode::footkey_callback(std::shared_ptr<std_msgs::msg::Bool_<std::allocator<void> > >)+0x4c>
   22620:      	add	x0, x0, #960    ; 0x833c0 "[rcutils|/src/Apex_Tools/native_ws/src/wujihand_driver/src/wujihand_driver_node.cpp:396] error initializing logging: "
   22624:      	add	x22, sp, #1048
   22628:      	ldr	x3, [x20]
   2262c:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   22630:      	mov	x8, x21
   22634:      	bl	0x1d1b0 <$x+0x5d0>    ; rcutils_get_error_string
   22638:      	mov	x8, x22
   2263c:      	bl	0x1d1b0 <$x+0x5d0>    ; rcutils_get_error_string
   22640:      	mov	x0, x22
   22644:      	bl	0x1cda0 <$x+0x1c0>    ; strlen@GLIBC_2.17
   22648:      	mov	x2, x0
   2264c:      	ldr	x3, [x20]
   22650:      	mov	x0, x21
   22654:      	mov	x1, #1
   22658:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   2265c:      	ldr	x3, [x20]
   22660:      	mov	x2, #1
   22664:      	mov	x1, x2
   22668:      	adrp	x0, 0x84000 <wujihand_driver::WujiHandDriverNode::footkey_callback(std::shared_ptr<std_msgs::msg::Bool_<std::allocator<void> > >)+0x9c>
   2266c:      	add	x0, x0, #992    ; 0x843e0 .rodata
   22670:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   22674:      	bl	0x1d530 <$x+0x950>    ; rcutils_reset_error
   22678:      	b	0x223d0 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x1c0>
   2267c:      	bl	0x1cdc0 <$x+0x1e0>    ; rcutils_logging_initialize
   22680:      	cbz	w0, 0x22448 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x238>
   22684:      	adrp	x20, 0xbe000 <wujihand_driver::WujiHandDriverNode::footkey_callback(std::shared_ptr<std_msgs::msg::Bool_<std::allocator<void> > >)+0x1a0>
   22688:      	mov	x2, #117
   2268c:      	mov	x1, #1
   22690:      	add	x21, sp, #24
   22694:      	ldr	x20, [x20, #4048]
   22698:      	adrp	x0, 0x83000 <wujihand_driver::WujiHandDriverNode::footkey_callback(std::shared_ptr<std_msgs::msg::Bool_<std::allocator<void> > >)+0xc8>
   2269c:      	add	x0, x0, #1112    ; 0x83458 "[rcutils|/src/Apex_Tools/native_ws/src/wujihand_driver/src/wujihand_driver_node.cpp:398] error initializing logging: "
   226a0:      	add	x22, sp, #1048
   226a4:      	ldr	x3, [x20]
   226a8:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   226ac:      	mov	x8, x21
   226b0:      	bl	0x1d1b0 <$x+0x5d0>    ; rcutils_get_error_string
   226b4:      	mov	x8, x22
   226b8:      	bl	0x1d1b0 <$x+0x5d0>    ; rcutils_get_error_string
   226bc:      	mov	x0, x22
   226c0:      	bl	0x1cda0 <$x+0x1c0>    ; strlen@GLIBC_2.17
   226c4:      	mov	x2, x0
   226c8:      	ldr	x3, [x20]
   226cc:      	mov	x0, x21
   226d0:      	mov	x1, #1
   226d4:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   226d8:      	ldr	x3, [x20]
   226dc:      	mov	x2, #1
   226e0:      	mov	x1, x2
   226e4:      	adrp	x0, 0x84000 <wujihand_driver::WujiHandDriverNode::footkey_callback(std::shared_ptr<std_msgs::msg::Bool_<std::allocator<void> > >)+0x118>
   226e8:      	add	x0, x0, #992    ; 0x843e0 .rodata
   226ec:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   226f0:      	bl	0x1d530 <$x+0x950>    ; rcutils_reset_error
   226f4:      	b	0x22448 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x238>
   226f8:      	str	x21, [sp, #2112]
   226fc:      	str	x22, [sp, #2120]
   22700:      	bl	0x1ce20 <$x+0x240>    ; __stack_chk_fail@GLIBC_2.17
   22704:      	ldr	x1, [sp, #16]
   22708:      	mov	x19, x0
   2270c:      	cbz	x1, 0x22718 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x508>
   22710:      	mov	x0, x1
   22714:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   22718:      	mov	x0, x19
   2271c:      	bl	0x1dbe0 <$x+0x1000>    ; _Unwind_Resume@GCC_3.0
   22720:      	b	0x22704 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x4f4>
   22724:      	b	0x22704 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x4f4>
   22728:      	b	0x22704 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x4f4>
   2272c:      	b	0x22704 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x4f4>
   22730:      	b	0x22704 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x4f4>
   22734:      	b	0x22704 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x4f4>
   22738:      	b	0x22704 <wujihand_driver::WujiHandDriverNode::update_control_enabled()+0x4f4>
   2273c:      	nop

0000000000022740 <wujihand_driver::WujiHandDriverNode::playback_key_callback(std::shared_ptr<std_msgs::msg::Bool_<std::allocator<void> > >)>:
   22740:      	ldr	x1, [x1]
   22744:      	ldrb	w1, [x1]
   22748:      	add	x2, x0, #2657    ; 0x84a61 "ble."
   2274c:      	stlrb	w1, [x2]
   22750:      	b	0x22210 <wujihand_driver::WujiHandDriverNode::update_control_enabled()>

0000000000022754 <wujihand_driver::WujiHandDriverNode::footkey_callback(std::shared_ptr<std_msgs::msg::Bool_<std::allocator<void> > >)>:
   22754:      	stp	x29, x30, [sp, #-48]!
   22758:      	mov	x29, sp
   2275c:      	stp	x19, x20, [sp, #16]
   22760:      	sub	sp, sp, #2080
   22764:      	str	xzr, [sp, #1024]
   22768:      	adrp	x2, 0xbe000 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x48>
   2276c:      	mov	x19, x0
   22770:      	ldr	x2, [x2, #3856]
   22774:      	ldr	x3, [x1]
   22778:      	ldr	x0, [x2]
   2277c:      	str	x0, [sp, #2072]
   22780:      	mov	x0, #0
   22784:      	ldrb	w2, [x3]
   22788:      	add	x0, x19, #2656
   2278c:      	stlrb	w2, [x0]
   22790:      	ldrb	w0, [x19, #2697]
   22794:      	cbz	w0, 0x227ac <wujihand_driver::WujiHandDriverNode::footkey_callback(std::shared_ptr<std_msgs::msg::Bool_<std::allocator<void> > >)+0x58>
   22798:      	ldr	x0, [x1]
   2279c:      	ldrb	w0, [x0]
   227a0:      	cbnz	w0, 0x227dc <wujihand_driver::WujiHandDriverNode::footkey_callback(std::shared_ptr<std_msgs::msg::Bool_<std::allocator<void> > >)+0x88>
   227a4:      	mov	w0, #1
   227a8:      	strb	w0, [x19, #2698]
   227ac:      	adrp	x0, 0xbe000 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x8c>
   227b0:      	ldr	x0, [x0, #3856]
   227b4:      	ldr	x2, [sp, #2072]
   227b8:      	ldr	x1, [x0]
   227bc:      	subs	x2, x2, x1
   227c0:      	mov	x1, #0
   227c4:      	b.ne	0x2291c <wujihand_driver::WujiHandDriverNode::footkey_callback(std::shared_ptr<std_msgs::msg::Bool_<std::allocator<void> > >)+0x1c8>
   227c8:      	add	sp, sp, #2080
   227cc:      	mov	x0, x19
   227d0:      	ldp	x19, x20, [sp, #16]
   227d4:      	ldp	x29, x30, [sp], #48
   227d8:      	b	0x22210 <wujihand_driver::WujiHandDriverNode::update_control_enabled()>
   227dc:      	ldrb	w0, [x19, #2698]
   227e0:      	cbz	w0, 0x227ac <wujihand_driver::WujiHandDriverNode::footkey_callback(std::shared_ptr<std_msgs::msg::Bool_<std::allocator<void> > >)+0x58>
   227e4:      	ldrb	w0, [x19, #2696]
   227e8:      	cbnz	w0, 0x227ac <wujihand_driver::WujiHandDriverNode::footkey_callback(std::shared_ptr<std_msgs::msg::Bool_<std::allocator<void> > >)+0x58>
   227ec:      	adrp	x0, 0xbe000 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0xcc>
   227f0:      	add	x1, x19, #2560
   227f4:      	ldr	x0, [x0, #3840]
   227f8:      	ldrb	w0, [x0]
   227fc:      	str	x21, [sp, #2112]
   22800:      	str	x22, [sp, #2120]
   22804:      	sturh	wzr, [x1, #137]
   22808:      	cbz	w0, 0x228a0 <wujihand_driver::WujiHandDriverNode::footkey_callback(std::shared_ptr<std_msgs::msg::Bool_<std::allocator<void> > >)+0x14c>
   2280c:      	add	x21, sp, #8
   22810:      	mov	x0, x19
   22814:      	mov	x8, x21
   22818:      	bl	0x1dbc0 <$x+0xfe0>    ; rclcpp::Node::get_logger() const
   2281c:      	ldr	x0, [sp, #8]
   22820:      	cbz	x0, 0x22828 <wujihand_driver::WujiHandDriverNode::footkey_callback(std::shared_ptr<std_msgs::msg::Bool_<std::allocator<void> > >)+0xd4>
   22824:      	ldr	x0, [x0]
   22828:      	mov	w1, #20
   2282c:      	bl	0x1d3c0 <$x+0x7e0>    ; rcutils_logging_logger_is_enabled_for
   22830:      	ldr	x1, [sp, #16]
   22834:      	and	w20, w0, #0xff
   22838:      	cbz	x1, 0x22844 <wujihand_driver::WujiHandDriverNode::footkey_callback(std::shared_ptr<std_msgs::msg::Bool_<std::allocator<void> > >)+0xf0>
   2283c:      	mov	x0, x1
   22840:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   22844:      	cbnz	w20, 0x22854 <wujihand_driver::WujiHandDriverNode::footkey_callback(std::shared_ptr<std_msgs::msg::Bool_<std::allocator<void> > >)+0x100>
   22848:      	ldr	x21, [sp, #2112]
   2284c:      	ldr	x22, [sp, #2120]
   22850:      	b	0x227ac <wujihand_driver::WujiHandDriverNode::footkey_callback(std::shared_ptr<std_msgs::msg::Bool_<std::allocator<void> > >)+0x58>
   22854:      	mov	x8, x21
   22858:      	mov	x0, x19
   2285c:      	bl	0x1dbc0 <$x+0xfe0>    ; rclcpp::Node::get_logger() const
   22860:      	ldr	x2, [sp, #8]
   22864:      	cbz	x2, 0x2286c <wujihand_driver::WujiHandDriverNode::footkey_callback(std::shared_ptr<std_msgs::msg::Bool_<std::allocator<void> > >)+0x118>
   22868:      	ldr	x2, [x2]
   2286c:      	adrp	x0, 0xbf000 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x150>
   22870:      	add	x0, x0, #664    ; 0xbf298 .data
   22874:      	adrp	x3, 0x83000 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x68>
   22878:      	add	x0, x0, #168    ; 0xbf0a8 .data
   2287c:      	add	x3, x3, #1560    ; 0x83618 "Footkey re-armed after Wuji home"
   22880:      	mov	w1, #20
   22884:      	bl	0x1d550 <$x+0x970>    ; rcutils_log
   22888:      	ldr	x0, [sp, #16]
   2288c:      	cbz	x0, 0x22848 <wujihand_driver::WujiHandDriverNode::footkey_callback(std::shared_ptr<std_msgs::msg::Bool_<std::allocator<void> > >)+0xf4>
   22890:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   22894:      	ldr	x21, [sp, #2112]
   22898:      	ldr	x22, [sp, #2120]
   2289c:      	b	0x227ac <wujihand_driver::WujiHandDriverNode::footkey_callback(std::shared_ptr<std_msgs::msg::Bool_<std::allocator<void> > >)+0x58>
   228a0:      	bl	0x1cdc0 <$x+0x1e0>    ; rcutils_logging_initialize
   228a4:      	cbz	w0, 0x2280c <wujihand_driver::WujiHandDriverNode::footkey_callback(std::shared_ptr<std_msgs::msg::Bool_<std::allocator<void> > >)+0xb8>
   228a8:      	adrp	x20, 0xbe000 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x188>
   228ac:      	mov	x2, #117
   228b0:      	mov	x1, #1
   228b4:      	add	x21, sp, #24
   228b8:      	ldr	x20, [x20, #4048]
   228bc:      	adrp	x0, 0x83000 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0xb0>
   228c0:      	add	x0, x0, #1440    ; 0x835a0 "[rcutils|/src/Apex_Tools/native_ws/src/wujihand_driver/src/wujihand_driver_node.cpp:337] error initializing logging: "
   228c4:      	add	x22, sp, #1048
   228c8:      	ldr	x3, [x20]
   228cc:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   228d0:      	mov	x8, x21
   228d4:      	bl	0x1d1b0 <$x+0x5d0>    ; rcutils_get_error_string
   228d8:      	mov	x8, x22
   228dc:      	bl	0x1d1b0 <$x+0x5d0>    ; rcutils_get_error_string
   228e0:      	mov	x0, x22
   228e4:      	bl	0x1cda0 <$x+0x1c0>    ; strlen@GLIBC_2.17
   228e8:      	mov	x2, x0
   228ec:      	ldr	x3, [x20]
   228f0:      	mov	x0, x21
   228f4:      	mov	x1, #1
   228f8:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   228fc:      	ldr	x3, [x20]
   22900:      	mov	x2, #1
   22904:      	mov	x1, x2
   22908:      	adrp	x0, 0x84000 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x100>
   2290c:      	add	x0, x0, #992    ; 0x843e0 .rodata
   22910:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   22914:      	bl	0x1d530 <$x+0x950>    ; rcutils_reset_error
   22918:      	b	0x2280c <wujihand_driver::WujiHandDriverNode::footkey_callback(std::shared_ptr<std_msgs::msg::Bool_<std::allocator<void> > >)+0xb8>
   2291c:      	str	x21, [sp, #2112]
   22920:      	str	x22, [sp, #2120]
   22924:      	bl	0x1ce20 <$x+0x240>    ; __stack_chk_fail@GLIBC_2.17
   22928:      	ldr	x1, [sp, #16]
   2292c:      	mov	x19, x0
   22930:      	cbz	x1, 0x2293c <wujihand_driver::WujiHandDriverNode::footkey_callback(std::shared_ptr<std_msgs::msg::Bool_<std::allocator<void> > >)+0x1e8>
   22934:      	mov	x0, x1
   22938:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2293c:      	mov	x0, x19
   22940:      	bl	0x1dbe0 <$x+0x1000>    ; _Unwind_Resume@GCC_3.0
   22944:      	b	0x22928 <wujihand_driver::WujiHandDriverNode::footkey_callback(std::shared_ptr<std_msgs::msg::Bool_<std::allocator<void> > >)+0x1d4>
   22948:      	nop
   2294c:      	nop

0000000000022950 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::assign(char const*) (.isra.0)>:
   22950:      	stp	x29, x30, [sp, #-32]!
   22954:      	mov	x29, sp
   22958:      	stp	x19, x20, [sp, #16]
   2295c:      	mov	x19, x0
   22960:      	mov	x20, x1
   22964:      	mov	x0, x1
   22968:      	bl	0x1cda0 <$x+0x1c0>    ; strlen@GLIBC_2.17
   2296c:      	mov	x3, x20
   22970:      	mov	x4, x0
   22974:      	mov	x0, x19
   22978:      	mov	x1, #0
   2297c:      	ldr	x2, [x19, #8]
   22980:      	ldp	x19, x20, [sp, #16]
   22984:      	ldp	x29, x30, [sp], #32
   22988:      	b	0x58d40 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_replace(unsigned long, unsigned long, char const*, unsigned long)>
   2298c:      	nop

0000000000022990 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>:
   22990:      	sub	sp, sp, #272
   22994:      	adrp	x4, 0xbe000 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)+0x94>
   22998:      	stp	x29, x30, [sp, #208]
   2299c:      	add	x29, sp, #208
   229a0:      	ldr	x4, [x4, #3856]
   229a4:      	stp	x19, x20, [sp, #224]
   229a8:      	add	x19, sp, #8
   229ac:      	stp	x21, x22, [sp, #240]
   229b0:      	mov	x21, x0
   229b4:      	mov	x20, x1
   229b8:      	str	x23, [sp, #256]
   229bc:      	mov	x22, x2
   229c0:      	and	w23, w3, #0xff
   229c4:      	ldr	x0, [x4]
   229c8:      	str	x0, [sp, #200]
   229cc:      	mov	x0, #0
   229d0:      	mov	x0, x19
   229d4:      	bl	0x1d040 <$x+0x460>    ; rclcpp::ParameterValue::ParameterValue(double)
   229d8:      	mov	w4, w23
   229dc:      	mov	x3, x22
   229e0:      	mov	x2, x19
   229e4:      	mov	x1, x20
   229e8:      	mov	x0, x21
   229ec:      	bl	0x1d960 <$x+0xd80>    ; rclcpp::Node::declare_parameter(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::ParameterValue const&, rcl_interfaces::msg::Paramete
   229f0:      	mov	x21, x0
   229f4:      	ldrb	w0, [x0]
   229f8:      	cmp	w0, #3
   229fc:      	b.ne	0x22a40 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0xb0>
   22a00:      	mov	x0, x19
   22a04:      	bl	0x45a80 <rcl_interfaces::msg::ParameterValue_<std::allocator<void> >::~ParameterValue_()>
   22a08:      	adrp	x0, 0xbe000 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)+0x108>
   22a0c:      	ldr	x0, [x0, #3856]
   22a10:      	ldr	x2, [sp, #200]
   22a14:      	ldr	x1, [x0]
   22a18:      	subs	x2, x2, x1
   22a1c:      	mov	x1, #0
   22a20:      	b.ne	0x22a3c <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0xac>
   22a24:      	ldp	x29, x30, [sp, #208]
   22a28:      	ldp	x19, x20, [sp, #224]
   22a2c:      	ldp	x21, x22, [sp, #240]
   22a30:      	ldr	x23, [sp, #256]
   22a34:      	add	sp, sp, #272
   22a38:      	ret
   22a3c:      	bl	0x1ce20 <$x+0x240>    ; __stack_chk_fail@GLIBC_2.17
   22a40:      	mov	x0, #16
   22a44:      	bl	0x1d050 <$x+0x470>    ; __cxa_allocate_exception@CXXABI_1.3
   22a48:      	mov	x23, x0
   22a4c:      	mov	x0, x21
   22a50:      	bl	0x1dae0 <$x+0xf00>    ; rclcpp::ParameterValue::get_type() const
   22a54:      	mov	w2, w0
   22a58:      	mov	w1, #3
   22a5c:      	mov	x0, x23
   22a60:      	bl	0x59040 <rclcpp::ParameterTypeException::ParameterTypeException(rclcpp::ParameterType, rclcpp::ParameterType)>
   22a64:      	adrp	x2, 0x30000 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x10c>
   22a68:      	adrp	x1, 0xbb000 <wujihand_driver::WujiHandDriverNode::disconnect_hardware()+0x18>
   22a6c:      	mov	x0, x23
   22a70:      	add	x2, x2, #704
   22a74:      	add	x1, x1, #3760    ; 0xbbeb0 .data.rel.ro
   22a78:      	bl	0x1db50 <$x+0xf70>    ; __cxa_throw@CXXABI_1.3
   22a7c:      	mov	x21, x0
   22a80:      	mov	x22, x1
   22a84:      	b	0x22b18 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x188>
   22a88:      	mov	x22, x1
   22a8c:      	cmp	x22, #1
   22a90:      	b.ne	0x22b34 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x1a4>
   22a94:      	bl	0x1cf10 <$x+0x330>    ; __cxa_begin_catch@CXXABI_1.3
   22a98:      	mov	x22, x0
   22a9c:      	mov	x0, #16
   22aa0:      	bl	0x1d050 <$x+0x470>    ; __cxa_allocate_exception@CXXABI_1.3
   22aa4:      	mov	x21, x0
   22aa8:      	mov	x0, x22
   22aac:      	ldr	x1, [x22]
   22ab0:      	ldr	x1, [x1, #16]
   22ab4:      	blr	x1
   22ab8:      	mov	x1, x0
   22abc:      	mov	x0, x19
   22ac0:      	bl	0x215c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   22ac4:      	mov	x2, x19
   22ac8:      	mov	x1, x20
   22acc:      	mov	x0, x21
   22ad0:      	bl	0x588d0 <rclcpp::exceptions::InvalidParameterTypeException::InvalidParameterTypeException(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >)>
   22ad4:      	ldr	x0, [sp, #8]
   22ad8:      	add	x1, sp, #24
   22adc:      	cmp	x0, x1
   22ae0:      	b.eq	0x22af0 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x160>
   22ae4:      	ldr	x1, [sp, #24]
   22ae8:      	add	x1, x1, #1    ; 0xbb001 .data.rel.ro
   22aec:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   22af0:      	adrp	x2, 0x30000 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x198>
   22af4:      	adrp	x1, 0xbb000 <wujihand_driver::WujiHandDriverNode::disconnect_hardware()+0xa4>
   22af8:      	mov	x0, x21
   22afc:      	add	x2, x2, #624
   22b00:      	add	x1, x1, #3592    ; 0xbbe08 .data.rel.ro
   22b04:      	bl	0x1db50 <$x+0xf70>    ; __cxa_throw@CXXABI_1.3
   22b08:      	mov	x21, x0
   22b0c:      	mov	x22, x1
   22b10:      	mov	x0, x23
   22b14:      	bl	0x1d200 <$x+0x620>    ; __cxa_free_exception@CXXABI_1.3
   22b18:      	mov	x0, x19
   22b1c:      	bl	0x45a80 <rcl_interfaces::msg::ParameterValue_<std::allocator<void> >::~ParameterValue_()>
   22b20:      	mov	x0, x21
   22b24:      	b	0x22a8c <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0xfc>
   22b28:      	mov	x19, x0
   22b2c:      	bl	0x1da80 <$x+0xea0>    ; __cxa_end_catch@CXXABI_1.3
   22b30:      	mov	x0, x19
   22b34:      	bl	0x1dbe0 <$x+0x1000>    ; _Unwind_Resume@GCC_3.0
   22b38:      	ldr	x2, [sp, #8]
   22b3c:      	add	x1, sp, #24
   22b40:      	mov	x19, x0
   22b44:      	cmp	x2, x1
   22b48:      	b.eq	0x22b5c <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x1cc>
   22b4c:      	ldr	x1, [sp, #24]
   22b50:      	mov	x0, x2
   22b54:      	add	x1, x1, #1    ; 0xbb001 .data.rel.ro
   22b58:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   22b5c:      	mov	x0, x21
   22b60:      	bl	0x1d200 <$x+0x620>    ; __cxa_free_exception@CXXABI_1.3
   22b64:      	b	0x22b2c <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x19c>
   22b68:      	mov	x19, x0
   22b6c:      	b	0x22b5c <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)+0x1cc>

0000000000022b70 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>:
   22b70:      	stp	x29, x30, [sp, #-80]!
