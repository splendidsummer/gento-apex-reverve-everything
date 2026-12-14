
wujihand_driver/wujihand_driver_node:	file format elf64-littleaarch64

Disassembly of section .text:

000000000005aa50 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)>:
   5aa50:      	sub	sp, sp, #352
   5aa54:      	adrp	x2, 0xbe000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x194>
   5aa58:      	stp	x29, x30, [sp, #240]
   5aa5c:      	add	x29, sp, #240
   5aa60:      	ldr	x2, [x2, #3856]
   5aa64:      	stp	x19, x20, [sp, #256]
   5aa68:      	mov	x20, x0
   5aa6c:      	stp	x21, x22, [sp, #272]
   5aa70:      	mov	x22, x1
   5aa74:      	ldrb	w0, [x0, #8]
   5aa78:      	stp	x23, x24, [sp, #288]
   5aa7c:      	stp	x25, x26, [sp, #304]
   5aa80:      	mov	x26, x8
   5aa84:      	str	d8, [sp, #336]
   5aa88:      	ldr	x3, [x2]
   5aa8c:      	str	x3, [sp, #232]
   5aa90:      	mov	x3, #0
   5aa94:      	cbz	w0, 0x5ab64 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x114>
   5aa98:      	ldr	d8, [x1]
   5aa9c:      	adrp	x24, 0x30000 <wujihandcpp::device::Latch::wait()+0x174>
   5aaa0:      	mov	x25, #25856
   5aaa4:      	add	x19, sp, #16
   5aaa8:      	add	x24, x24, #3168  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::write_async<wujihandcpp::data::joint::PositionFilterCutoffFreq>
   5aaac:      	movk	x25, #7629, lsl #16
   5aab0:      	fcvt	s8, d8
   5aab4:      	mov	w22, #89
   5aab8:      	str	xzr, [sp, #16]
   5aabc:      	sub	w21, w22, #64
   5aac0:      	mov	x0, x19
   5aac4:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5aac8:      	fmov	w0, s8
   5aacc:      	mov	w2, w21
   5aad0:      	mov	x5, x19
   5aad4:      	add	w21, w21, #16
   5aad8:      	mov	x4, x24
   5aadc:      	mov	x3, x25
   5aae0:      	bfxil	x23, x0, #0, #32
   5aae4:      	mov	x0, x20
   5aae8:      	mov	x1, x23
   5aaec:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   5aaf0:      	cmp	w22, w21
   5aaf4:      	b.ne	0x5aac0 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x70>
   5aaf8:      	add	w22, w22, #64
   5aafc:      	cmp	w22, #409
   5ab00:      	b.ne	0x5aabc <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x6c>
   5ab04:      	mov	x0, x19
   5ab08:      	bl	0x5a880 <wujihandcpp::device::Latch::wait()>
   5ab0c:      	mov	x0, #16
   5ab10:      	bl	0x1d500 <$x+0x920>    ; operator new(unsigned long)@GLIBCXX_3.4
   5ab14:      	adrp	x1, 0xb9000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x240>
   5ab18:      	add	x1, x1, #2824    ; 0xb9b08 .data.rel.ro
   5ab1c:      	str	x0, [x26]
   5ab20:      	stp	x1, x20, [x0]
   5ab24:      	adrp	x0, 0xbe000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x264>
   5ab28:      	ldr	x0, [x0, #3856]
   5ab2c:      	ldr	x2, [sp, #232]
   5ab30:      	ldr	x1, [x0]
   5ab34:      	subs	x2, x2, x1
   5ab38:      	mov	x1, #0
   5ab3c:      	b.ne	0x5b914 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0xec4>
   5ab40:      	mov	x0, x26
   5ab44:      	ldr	d8, [sp, #336]
   5ab48:      	ldp	x29, x30, [sp, #240]
   5ab4c:      	ldp	x19, x20, [sp, #256]
   5ab50:      	ldp	x21, x22, [sp, #272]
   5ab54:      	ldp	x23, x24, [sp, #288]
   5ab58:      	ldp	x25, x26, [sp, #304]
   5ab5c:      	add	sp, sp, #352
   5ab60:      	ret
   5ab64:      	adrp	x24, 0x30000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x6c>
   5ab68:      	mov	x25, #25856
   5ab6c:      	add	x23, sp, #24
   5ab70:      	add	x24, x24, #2720  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Joint>::write_async<wujihandcpp::data::joint::Enabled>
   5ab74:      	add	x19, sp, #16
   5ab78:      	mov	w21, #96
   5ab7c:      	movk	x25, #7629, lsl #16
   5ab80:      	str	xzr, [sp, #16]
   5ab84:      	stp	x27, x28, [sp, #320]
   5ab88:      	sub	w27, w21, #64
   5ab8c:      	mov	x28, x23
   5ab90:      	mov	w1, w27
   5ab94:      	mov	x0, x20
   5ab98:      	bl	0x1db80 <$x+0xfa0>    ; wujihandcpp::protocol::Handler::get(int)
   5ab9c:      	and	w0, w0, #0xff
   5aba0:      	strb	w0, [x28]
   5aba4:      	cbz	w0, 0x5b0b0 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x660>
   5aba8:      	add	w27, w27, #16
   5abac:      	add	x28, x28, #1
   5abb0:      	cmp	w27, w21
   5abb4:      	b.ne	0x5ab90 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x140>
   5abb8:      	add	w21, w21, #64
   5abbc:      	add	x23, x23, #4
   5abc0:      	cmp	w21, #416
   5abc4:      	b.ne	0x5ab88 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x138>
   5abc8:      	adrp	x24, 0x30000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0xd0>
   5abcc:      	mov	x25, #25856
   5abd0:      	add	x24, x24, #3040  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::read_async<wujihandcpp::data::joint::ActualPosition>
   5abd4:      	mov	x0, x19
   5abd8:      	mov	w23, #97
   5abdc:      	bl	0x5a880 <wujihandcpp::device::Latch::wait()>
   5abe0:      	movk	x25, #7629, lsl #16
   5abe4:      	str	xzr, [sp, #16]
   5abe8:      	sub	w21, w23, #64
   5abec:      	mov	x0, x19
   5abf0:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5abf4:      	mov	w1, w21
   5abf8:      	mov	x4, x19
   5abfc:      	add	w21, w21, #16
   5ac00:      	mov	x3, x24
   5ac04:      	mov	x2, x25
   5ac08:      	mov	x0, x20
   5ac0c:      	bl	0x1d430 <$x+0x850>    ; wujihandcpp::protocol::Handler::read_async(int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Handler::Buffer8)
   5ac10:      	cmp	w21, w23
   5ac14:      	b.ne	0x5abec <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x19c>
   5ac18:      	add	w23, w21, #64
   5ac1c:      	cmp	w21, #353
   5ac20:      	b.ne	0x5abe8 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x198>
   5ac24:      	mov	x0, x19
   5ac28:      	bl	0x5a880 <wujihandcpp::device::Latch::wait()>
   5ac2c:      	ldrb	w0, [sp, #24]
   5ac30:      	str	xzr, [sp, #16]
   5ac34:      	cbz	w0, 0x5b128 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x6d8>
   5ac38:      	ldrb	w0, [sp, #25]
   5ac3c:      	cbz	w0, 0x5b15c <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x70c>
   5ac40:      	ldrb	w0, [sp, #26]
   5ac44:      	cbz	w0, 0x5b190 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x740>
   5ac48:      	ldrb	w0, [sp, #27]
   5ac4c:      	cbz	w0, 0x5b1c4 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x774>
   5ac50:      	ldrb	w0, [sp, #28]
   5ac54:      	cbz	w0, 0x5b1f8 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x7a8>
   5ac58:      	ldrb	w0, [sp, #29]
   5ac5c:      	cbz	w0, 0x5b22c <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x7dc>
   5ac60:      	ldrb	w0, [sp, #30]
   5ac64:      	cbz	w0, 0x5b260 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x810>
   5ac68:      	ldrb	w0, [sp, #31]
   5ac6c:      	cbz	w0, 0x5b294 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x844>
   5ac70:      	ldrb	w0, [sp, #32]
   5ac74:      	cbz	w0, 0x5b2c8 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x878>
   5ac78:      	ldrb	w0, [sp, #33]
   5ac7c:      	cbz	w0, 0x5b2fc <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x8ac>
   5ac80:      	ldrb	w0, [sp, #34]
   5ac84:      	cbz	w0, 0x5b330 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x8e0>
   5ac88:      	ldrb	w0, [sp, #35]
   5ac8c:      	cbz	w0, 0x5b364 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x914>
   5ac90:      	ldrb	w0, [sp, #36]
   5ac94:      	cbz	w0, 0x5b398 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x948>
   5ac98:      	ldrb	w0, [sp, #37]
   5ac9c:      	cbz	w0, 0x5b3cc <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x97c>
   5aca0:      	ldrb	w0, [sp, #38]
   5aca4:      	cbz	w0, 0x5b400 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x9b0>
   5aca8:      	ldrb	w0, [sp, #39]
   5acac:      	cbz	w0, 0x5b434 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x9e4>
   5acb0:      	ldrb	w0, [sp, #40]
   5acb4:      	cbz	w0, 0x5b468 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0xa18>
   5acb8:      	ldrb	w0, [sp, #41]
   5acbc:      	cbz	w0, 0x5b49c <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0xa4c>
   5acc0:      	ldrb	w0, [sp, #42]
   5acc4:      	cbz	w0, 0x5b4d0 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0xa80>
   5acc8:      	ldrb	w0, [sp, #43]
   5accc:      	cbz	w0, 0x5b504 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0xab4>
   5acd0:      	add	x23, sp, #72
   5acd4:      	mov	w25, #97
   5acd8:      	mov	x27, x23
   5acdc:      	mov	x0, x19
   5ace0:      	bl	0x5a880 <wujihandcpp::device::Latch::wait()>
   5ace4:      	sub	w21, w25, #64
   5ace8:      	mov	x24, x27
   5acec:      	mov	w1, w21
   5acf0:      	mov	x0, x20
   5acf4:      	add	w21, w21, #16
   5acf8:      	bl	0x1db80 <$x+0xfa0>    ; wujihandcpp::protocol::Handler::get(int)
   5acfc:      	str	x0, [x24], #8
   5ad00:      	cmp	w21, w25
   5ad04:      	b.ne	0x5acec <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x29c>
   5ad08:      	add	x27, x27, #32
   5ad0c:      	add	w25, w21, #64
   5ad10:      	cmp	w21, #353
   5ad14:      	b.ne	0x5ace4 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x294>
   5ad18:      	mov	x0, #504
   5ad1c:      	bl	0x1d500 <$x+0x920>    ; operator new(unsigned long)@GLIBCXX_3.4
   5ad20:      	mov	x24, x0
   5ad24:      	adrp	x1, 0xb9000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x450>
   5ad28:      	ldp	x2, x3, [x22]
   5ad2c:      	add	x1, x1, #3864    ; 0xb9f18 .data.rel.ro
   5ad30:      	movi	v0.2d, #0000000000000000
   5ad34:      	str	x1, [x24]
   5ad38:      	add	x1, x24, #24
   5ad3c:      	stp	x2, x3, [x24, #8]
   5ad40:      	add	x2, x24, #88
   5ad44:      	add	x3, x24, #152
   5ad48:      	add	x0, x0, #512    ; 0xbe200 .data.rel.ro
   5ad4c:      	stp	q0, q0, [x1]
   5ad50:      	sub	x5, x0, #248
   5ad54:      	add	x8, x24, #24
   5ad58:      	stp	q0, q0, [x1, #32]
   5ad5c:      	mov	x7, x23
   5ad60:      	mov	x6, #8
   5ad64:      	stp	q0, q0, [x2]
   5ad68:      	mov	x4, #0
   5ad6c:      	stp	q0, q0, [x2, #32]
   5ad70:      	stp	q0, q0, [x3]
   5ad74:      	stp	q0, q0, [x3, #32]
   5ad78:      	stur	q0, [x24, #216]
   5ad7c:      	stur	q0, [x24, #232]
   5ad80:      	stur	q0, [x24, #248]
   5ad84:      	stp	q0, q0, [x5]
   5ad88:      	stp	q0, q0, [x5, #32]
   5ad8c:      	stur	q0, [x0, #-184]
   5ad90:      	mov	x5, x24
   5ad94:      	sub	x1, x8, x4
   5ad98:      	mov	x0, #0
   5ad9c:      	ldr	x3, [x7, x0, lsl #3]
   5ada0:      	str	x3, [x1]
   5ada4:      	add	x2, x1, x4
   5ada8:      	add	x0, x0, #1    ; 0xbe001 .data.rel.ro
   5adac:      	add	x1, x1, #16    ; 0xb9010 .data.rel.ro
   5adb0:      	str	x3, [x2, x6]
   5adb4:      	cmp	x0, #4
   5adb8:      	b.ne	0x5ad9c <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x34c>
   5adbc:      	sub	x4, x4, #64
   5adc0:      	add	x7, x7, #32
   5adc4:      	add	x6, x6, #64
   5adc8:      	cmn	x4, #320
   5adcc:      	b.ne	0x5ad90 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x340>
   5add0:      	movi	v0.4s, #0
   5add4:      	add	x0, x24, #344
   5add8:      	add	x2, x24, #160  ;; -> std::_Sp_counted_ptr_inplace<rclcpp::experimental::SubscriptionIntraProcess<std_msgs::msg::Bool_<std::allocator<void> >, std_msgs::msg::Bool_<std::allocator<void> >, std:
   5addc:      	adrp	x1, 0xb9000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x508>
   5ade0:      	add	x1, x1, #3912    ; 0xb9f48 .data.rel.ro
   5ade4:      	str	x1, [x24]
   5ade8:      	stp	q0, q0, [x0]
   5adec:      	stp	q0, q0, [x0, #32]
   5adf0:      	stp	q0, q0, [x0, #64]
   5adf4:      	stp	q0, q0, [x0, #96]
   5adf8:      	stp	q0, q0, [x0, #128]
   5adfc:      	mov	x0, #0
   5ae00:      	add	x1, x5, x0
   5ae04:      	add	x1, x1, #344    ; 0xb9158 .data.rel.ro
   5ae08:      	ldr	x3, [x23, x0]
   5ae0c:      	str	x3, [x1]
   5ae10:      	add	x0, x0, #8    ; 0xbe008 .data.rel.ro
   5ae14:      	cmp	x0, #32
   5ae18:      	b.ne	0x5ae00 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x3b0>
   5ae1c:      	add	x5, x5, #32
   5ae20:      	add	x23, x23, #32
   5ae24:      	cmp	x2, x5
   5ae28:      	b.ne	0x5adfc <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x3ac>
   5ae2c:      	mov	x0, #24
   5ae30:      	bl	0x1d500 <$x+0x920>    ; operator new(unsigned long)@GLIBCXX_3.4
   5ae34:      	adrp	x27, 0x30000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x33c>
   5ae38:      	mov	x28, #25856
   5ae3c:      	add	x25, sp, #48
   5ae40:      	add	x27, x27, #2720  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Joint>::write_async<wujihandcpp::data::joint::Enabled>
   5ae44:      	adrp	x1, 0xb9000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x570>
   5ae48:      	mov	w23, #96
   5ae4c:      	add	x1, x1, #3960    ; 0xb9f78 .data.rel.ro
   5ae50:      	movk	x28, #7629, lsl #16
   5ae54:      	stp	x1, x20, [x0]
   5ae58:      	str	x0, [sp, #8]
   5ae5c:      	str	xzr, [sp, #16]
   5ae60:      	str	x24, [x0, #16]
   5ae64:      	sub	w21, w23, #64
   5ae68:      	mov	x22, x25
   5ae6c:      	mov	w1, w21
   5ae70:      	mov	x0, x20
   5ae74:      	bl	0x1db80 <$x+0xfa0>    ; wujihandcpp::protocol::Handler::get(int)
   5ae78:      	and	w0, w0, #0xff
   5ae7c:      	strb	w0, [x22]
   5ae80:      	cbnz	w0, 0x5b088 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x638>
   5ae84:      	add	w21, w21, #16
   5ae88:      	add	x22, x22, #1
   5ae8c:      	cmp	w23, w21
   5ae90:      	b.ne	0x5ae6c <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x41c>
   5ae94:      	add	w23, w23, #64
   5ae98:      	add	x25, x25, #4
   5ae9c:      	cmp	w23, #416
   5aea0:      	b.ne	0x5ae64 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x414>
   5aea4:      	mov	x0, x19
   5aea8:      	bl	0x5a880 <wujihandcpp::device::Latch::wait()>
   5aeac:      	adrp	x23, 0x30000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x3b4>
   5aeb0:      	mov	x25, #25856
   5aeb4:      	add	x23, x23, #2736  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::write_async<wujihandcpp::data::joint::ControlMode>
   5aeb8:      	mov	w22, #87
   5aebc:      	movk	x25, #7629, lsl #16
   5aec0:      	str	xzr, [sp, #16]
   5aec4:      	sub	w21, w22, #64
   5aec8:      	mov	x0, x19
   5aecc:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5aed0:      	mov	x5, x19
   5aed4:      	mov	x4, x23
   5aed8:      	mov	x3, x25
   5aedc:      	mov	w2, w21
   5aee0:      	mov	x0, x20
   5aee4:      	mov	x1, #5
   5aee8:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   5aeec:      	add	w21, w21, #16
   5aef0:      	cmp	w22, w21
   5aef4:      	b.ne	0x5aec8 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x478>
   5aef8:      	add	w22, w22, #64
   5aefc:      	cmp	w22, #407
   5af00:      	b.ne	0x5aec4 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x474>
   5af04:      	mov	x0, x19
   5af08:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5af0c:      	mov	x3, #25856
   5af10:      	adrp	x4, 0x30000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x418>
   5af14:      	mov	x5, x19
   5af18:      	add	x4, x4, #2896  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::write_async<wujihandcpp::data::hand::RPdoId>
   5af1c:      	mov	x0, x20
   5af20:      	movk	x3, #7629, lsl #16
   5af24:      	mov	w2, #16
   5af28:      	mov	x1, #1
   5af2c:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   5af30:      	mov	x0, x19
   5af34:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5af38:      	mov	x3, #25856
   5af3c:      	adrp	x4, 0x30000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x444>
   5af40:      	mov	x5, x19
   5af44:      	add	x4, x4, #2912  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::write_async<wujihandcpp::data::hand::TPdoId>
   5af48:      	mov	x0, x20
   5af4c:      	movk	x3, #7629, lsl #16
   5af50:      	mov	w2, #17
   5af54:      	mov	x1, #2
   5af58:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   5af5c:      	mov	x0, x19
   5af60:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5af64:      	mov	x3, #25856
   5af68:      	adrp	x4, 0x30000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x470>
   5af6c:      	mov	x5, x19
   5af70:      	add	x4, x4, #2928  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::write_async<wujihandcpp::data::hand::PdoInterval>
   5af74:      	mov	x0, x20
   5af78:      	movk	x3, #7629, lsl #16
   5af7c:      	mov	w2, #18
   5af80:      	mov	x1, #2000
   5af84:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   5af88:      	mov	x0, x19
   5af8c:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5af90:      	mov	x3, #25856
   5af94:      	adrp	x4, 0x30000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x49c>
   5af98:      	mov	x5, x19
   5af9c:      	add	x4, x4, #2752  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::write_async<wujihandcpp::data::hand::PdoEnabled>
   5afa0:      	mov	x0, x20
   5afa4:      	movk	x3, #7629, lsl #16
   5afa8:      	mov	w2, #15
   5afac:      	mov	x1, #1
   5afb0:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   5afb4:      	mov	x0, x19
   5afb8:      	bl	0x5a880 <wujihandcpp::device::Latch::wait()>
   5afbc:      	ldrb	w0, [sp, #48]
   5afc0:      	str	xzr, [sp, #16]
   5afc4:      	cbnz	w0, 0x5b534 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0xae4>
   5afc8:      	ldrb	w0, [sp, #49]
   5afcc:      	cbnz	w0, 0x5b568 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0xb18>
   5afd0:      	ldrb	w0, [sp, #50]
   5afd4:      	cbnz	w0, 0x5b59c <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0xb4c>
   5afd8:      	ldrb	w0, [sp, #51]
   5afdc:      	cbnz	w0, 0x5b5d0 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0xb80>
   5afe0:      	ldrb	w0, [sp, #52]
   5afe4:      	cbnz	w0, 0x5b604 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0xbb4>
   5afe8:      	ldrb	w0, [sp, #53]
   5afec:      	cbnz	w0, 0x5b638 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0xbe8>
   5aff0:      	ldrb	w0, [sp, #54]
   5aff4:      	cbnz	w0, 0x5b66c <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0xc1c>
   5aff8:      	ldrb	w0, [sp, #55]
   5affc:      	cbnz	w0, 0x5b6a0 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0xc50>
   5b000:      	ldrb	w0, [sp, #56]
   5b004:      	cbnz	w0, 0x5b6d4 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0xc84>
   5b008:      	ldrb	w0, [sp, #57]
   5b00c:      	cbnz	w0, 0x5b708 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0xcb8>
   5b010:      	ldrb	w0, [sp, #58]
   5b014:      	cbnz	w0, 0x5b73c <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0xcec>
   5b018:      	ldrb	w0, [sp, #59]
   5b01c:      	cbnz	w0, 0x5b770 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0xd20>
   5b020:      	ldrb	w0, [sp, #60]
   5b024:      	cbnz	w0, 0x5b7a4 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0xd54>
   5b028:      	ldrb	w0, [sp, #61]
   5b02c:      	cbnz	w0, 0x5b7d8 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0xd88>
   5b030:      	ldrb	w0, [sp, #62]
   5b034:      	cbnz	w0, 0x5b80c <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0xdbc>
   5b038:      	ldrb	w0, [sp, #63]
   5b03c:      	cbnz	w0, 0x5b840 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0xdf0>
   5b040:      	ldrb	w0, [sp, #64]
   5b044:      	cbnz	w0, 0x5b874 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0xe24>
   5b048:      	ldrb	w0, [sp, #65]
   5b04c:      	cbnz	w0, 0x5b8a8 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0xe58>
   5b050:      	ldrb	w0, [sp, #66]
   5b054:      	cbnz	w0, 0x5b8dc <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0xe8c>
   5b058:      	ldrb	w0, [sp, #67]
   5b05c:      	cbnz	w0, 0x5b0f8 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x6a8>
   5b060:      	mov	x0, x19
   5b064:      	bl	0x5a880 <wujihandcpp::device::Latch::wait()>
   5b068:      	mov	x0, x20
   5b06c:      	mov	x1, x24
   5b070:      	mov	w2, #1
   5b074:      	bl	0x1cde0 <$x+0x200>    ; wujihandcpp::protocol::Handler::attach_realtime_controller(wujihandcpp::device::IRealtimeController*, bool)
   5b078:      	ldr	x0, [sp, #8]
   5b07c:      	ldp	x27, x28, [sp, #320]
   5b080:      	str	x0, [x26]
   5b084:      	b	0x5ab24 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0xd4>
   5b088:      	mov	x0, x19
   5b08c:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5b090:      	mov	x5, x19
   5b094:      	mov	x4, x27
   5b098:      	mov	x3, x28
   5b09c:      	mov	w2, w21
   5b0a0:      	mov	x0, x20
   5b0a4:      	mov	x1, #0
   5b0a8:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   5b0ac:      	b	0x5ae84 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x434>
   5b0b0:      	mov	x0, x19
   5b0b4:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5b0b8:      	mov	w2, w27
   5b0bc:      	mov	x5, x19
   5b0c0:      	mov	x4, x24
   5b0c4:      	mov	x3, x25
   5b0c8:      	mov	x0, x20
   5b0cc:      	mov	x1, #1
   5b0d0:      	add	w27, w27, #16
   5b0d4:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   5b0d8:      	add	x28, x28, #1
   5b0dc:      	cmp	w27, w21
   5b0e0:      	b.ne	0x5ab90 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x140>
   5b0e4:      	add	w21, w21, #64
   5b0e8:      	add	x23, x23, #4
   5b0ec:      	cmp	w21, #416
   5b0f0:      	b.ne	0x5ab88 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x138>
   5b0f4:      	b	0x5abc8 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x178>
   5b0f8:      	mov	x0, x19
   5b0fc:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5b100:      	mov	x3, #25856
   5b104:      	adrp	x4, 0x30000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x608>
   5b108:      	mov	x5, x19
   5b10c:      	add	x4, x4, #2720  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Joint>::write_async<wujihandcpp::data::joint::Enabled>
   5b110:      	mov	x0, x20
   5b114:      	movk	x3, #7629, lsl #16
   5b118:      	mov	w2, #336
   5b11c:      	mov	x1, #1
   5b120:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   5b124:      	b	0x5b060 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x610>
   5b128:      	mov	x0, x19
   5b12c:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5b130:      	mov	x3, #25856
   5b134:      	mov	x0, x20
   5b138:      	mov	x5, x19
   5b13c:      	adrp	x4, 0x30000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x640>
   5b140:      	movk	x3, #7629, lsl #16
   5b144:      	add	x4, x4, #2720  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Joint>::write_async<wujihandcpp::data::joint::Enabled>
   5b148:      	mov	w2, #32
   5b14c:      	mov	x1, #0
   5b150:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   5b154:      	ldrb	w0, [sp, #25]
   5b158:      	cbnz	w0, 0x5ac40 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x1f0>
   5b15c:      	mov	x0, x19
   5b160:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5b164:      	mov	x3, #25856
   5b168:      	mov	x0, x20
   5b16c:      	mov	x5, x19
   5b170:      	adrp	x4, 0x30000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x674>
   5b174:      	movk	x3, #7629, lsl #16
   5b178:      	add	x4, x4, #2720  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Joint>::write_async<wujihandcpp::data::joint::Enabled>
   5b17c:      	mov	w2, #48
   5b180:      	mov	x1, #0
   5b184:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   5b188:      	ldrb	w0, [sp, #26]
   5b18c:      	cbnz	w0, 0x5ac48 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x1f8>
   5b190:      	mov	x0, x19
   5b194:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5b198:      	mov	x3, #25856
   5b19c:      	mov	x0, x20
   5b1a0:      	mov	x5, x19
   5b1a4:      	adrp	x4, 0x30000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x6a8>
   5b1a8:      	movk	x3, #7629, lsl #16
   5b1ac:      	add	x4, x4, #2720  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Joint>::write_async<wujihandcpp::data::joint::Enabled>
   5b1b0:      	mov	w2, #64
   5b1b4:      	mov	x1, #0
   5b1b8:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   5b1bc:      	ldrb	w0, [sp, #27]
   5b1c0:      	cbnz	w0, 0x5ac50 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x200>
   5b1c4:      	mov	x0, x19
   5b1c8:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5b1cc:      	mov	x3, #25856
   5b1d0:      	mov	x0, x20
   5b1d4:      	mov	x5, x19
   5b1d8:      	adrp	x4, 0x30000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x6dc>
   5b1dc:      	movk	x3, #7629, lsl #16
   5b1e0:      	add	x4, x4, #2720  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Joint>::write_async<wujihandcpp::data::joint::Enabled>
   5b1e4:      	mov	w2, #80
   5b1e8:      	mov	x1, #0
   5b1ec:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   5b1f0:      	ldrb	w0, [sp, #28]
   5b1f4:      	cbnz	w0, 0x5ac58 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x208>
   5b1f8:      	mov	x0, x19
   5b1fc:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5b200:      	mov	x3, #25856
   5b204:      	mov	x0, x20
   5b208:      	mov	x5, x19
   5b20c:      	adrp	x4, 0x30000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x710>
   5b210:      	movk	x3, #7629, lsl #16
   5b214:      	add	x4, x4, #2720  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Joint>::write_async<wujihandcpp::data::joint::Enabled>
   5b218:      	mov	w2, #96
   5b21c:      	mov	x1, #0
   5b220:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   5b224:      	ldrb	w0, [sp, #29]
   5b228:      	cbnz	w0, 0x5ac60 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x210>
   5b22c:      	mov	x0, x19
   5b230:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5b234:      	mov	x3, #25856
   5b238:      	mov	x0, x20
   5b23c:      	mov	x5, x19
   5b240:      	adrp	x4, 0x30000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x744>
   5b244:      	movk	x3, #7629, lsl #16
   5b248:      	add	x4, x4, #2720  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Joint>::write_async<wujihandcpp::data::joint::Enabled>
   5b24c:      	mov	w2, #112
   5b250:      	mov	x1, #0
   5b254:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   5b258:      	ldrb	w0, [sp, #30]
   5b25c:      	cbnz	w0, 0x5ac68 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x218>
   5b260:      	mov	x0, x19
   5b264:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5b268:      	mov	x3, #25856
   5b26c:      	mov	x0, x20
   5b270:      	mov	x5, x19
   5b274:      	adrp	x4, 0x30000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x778>
   5b278:      	movk	x3, #7629, lsl #16
   5b27c:      	add	x4, x4, #2720  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Joint>::write_async<wujihandcpp::data::joint::Enabled>
   5b280:      	mov	w2, #128
   5b284:      	mov	x1, #0
   5b288:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   5b28c:      	ldrb	w0, [sp, #31]
   5b290:      	cbnz	w0, 0x5ac70 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x220>
   5b294:      	mov	x0, x19
   5b298:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5b29c:      	mov	x3, #25856
   5b2a0:      	mov	x0, x20
   5b2a4:      	mov	x5, x19
   5b2a8:      	adrp	x4, 0x30000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x7ac>
   5b2ac:      	movk	x3, #7629, lsl #16
   5b2b0:      	add	x4, x4, #2720  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Joint>::write_async<wujihandcpp::data::joint::Enabled>
   5b2b4:      	mov	w2, #144
   5b2b8:      	mov	x1, #0
   5b2bc:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   5b2c0:      	ldrb	w0, [sp, #32]
   5b2c4:      	cbnz	w0, 0x5ac78 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x228>
   5b2c8:      	mov	x0, x19
   5b2cc:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5b2d0:      	mov	x3, #25856
   5b2d4:      	mov	x0, x20
   5b2d8:      	mov	x5, x19
   5b2dc:      	adrp	x4, 0x30000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x7e0>
   5b2e0:      	movk	x3, #7629, lsl #16
   5b2e4:      	add	x4, x4, #2720  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Joint>::write_async<wujihandcpp::data::joint::Enabled>
   5b2e8:      	mov	w2, #160
   5b2ec:      	mov	x1, #0
   5b2f0:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   5b2f4:      	ldrb	w0, [sp, #33]
   5b2f8:      	cbnz	w0, 0x5ac80 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x230>
   5b2fc:      	mov	x0, x19
   5b300:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5b304:      	mov	x3, #25856
   5b308:      	mov	x0, x20
   5b30c:      	mov	x5, x19
   5b310:      	adrp	x4, 0x30000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x814>
   5b314:      	movk	x3, #7629, lsl #16
   5b318:      	add	x4, x4, #2720  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Joint>::write_async<wujihandcpp::data::joint::Enabled>
   5b31c:      	mov	w2, #176
   5b320:      	mov	x1, #0
   5b324:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   5b328:      	ldrb	w0, [sp, #34]
   5b32c:      	cbnz	w0, 0x5ac88 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x238>
   5b330:      	mov	x0, x19
   5b334:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5b338:      	mov	x3, #25856
   5b33c:      	mov	x0, x20
   5b340:      	mov	x5, x19
   5b344:      	adrp	x4, 0x30000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x848>
   5b348:      	movk	x3, #7629, lsl #16
   5b34c:      	add	x4, x4, #2720  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Joint>::write_async<wujihandcpp::data::joint::Enabled>
   5b350:      	mov	w2, #192
   5b354:      	mov	x1, #0
   5b358:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   5b35c:      	ldrb	w0, [sp, #35]
   5b360:      	cbnz	w0, 0x5ac90 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x240>
   5b364:      	mov	x0, x19
   5b368:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5b36c:      	mov	x3, #25856
   5b370:      	mov	x0, x20
   5b374:      	mov	x5, x19
   5b378:      	adrp	x4, 0x30000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x87c>
   5b37c:      	movk	x3, #7629, lsl #16
   5b380:      	add	x4, x4, #2720  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Joint>::write_async<wujihandcpp::data::joint::Enabled>
   5b384:      	mov	w2, #208
   5b388:      	mov	x1, #0
   5b38c:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   5b390:      	ldrb	w0, [sp, #36]
   5b394:      	cbnz	w0, 0x5ac98 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x248>
   5b398:      	mov	x0, x19
   5b39c:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5b3a0:      	mov	x3, #25856
   5b3a4:      	mov	x0, x20
   5b3a8:      	mov	x5, x19
   5b3ac:      	adrp	x4, 0x30000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x8b0>
   5b3b0:      	movk	x3, #7629, lsl #16
   5b3b4:      	add	x4, x4, #2720  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Joint>::write_async<wujihandcpp::data::joint::Enabled>
   5b3b8:      	mov	w2, #224
   5b3bc:      	mov	x1, #0
   5b3c0:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   5b3c4:      	ldrb	w0, [sp, #37]
   5b3c8:      	cbnz	w0, 0x5aca0 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x250>
   5b3cc:      	mov	x0, x19
   5b3d0:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5b3d4:      	mov	x3, #25856
   5b3d8:      	mov	x0, x20
   5b3dc:      	mov	x5, x19
   5b3e0:      	adrp	x4, 0x30000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x8e4>
   5b3e4:      	movk	x3, #7629, lsl #16
   5b3e8:      	add	x4, x4, #2720  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Joint>::write_async<wujihandcpp::data::joint::Enabled>
   5b3ec:      	mov	w2, #240
   5b3f0:      	mov	x1, #0
   5b3f4:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   5b3f8:      	ldrb	w0, [sp, #38]
   5b3fc:      	cbnz	w0, 0x5aca8 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x258>
   5b400:      	mov	x0, x19
   5b404:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5b408:      	mov	x3, #25856
   5b40c:      	mov	x0, x20
   5b410:      	mov	x5, x19
   5b414:      	adrp	x4, 0x30000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x918>
   5b418:      	movk	x3, #7629, lsl #16
   5b41c:      	add	x4, x4, #2720  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Joint>::write_async<wujihandcpp::data::joint::Enabled>
   5b420:      	mov	w2, #256
   5b424:      	mov	x1, #0
   5b428:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   5b42c:      	ldrb	w0, [sp, #39]
   5b430:      	cbnz	w0, 0x5acb0 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x260>
   5b434:      	mov	x0, x19
   5b438:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5b43c:      	mov	x3, #25856
   5b440:      	mov	x0, x20
   5b444:      	mov	x5, x19
   5b448:      	adrp	x4, 0x30000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x94c>
   5b44c:      	movk	x3, #7629, lsl #16
   5b450:      	add	x4, x4, #2720  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Joint>::write_async<wujihandcpp::data::joint::Enabled>
   5b454:      	mov	w2, #272
   5b458:      	mov	x1, #0
   5b45c:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   5b460:      	ldrb	w0, [sp, #40]
   5b464:      	cbnz	w0, 0x5acb8 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x268>
   5b468:      	mov	x0, x19
   5b46c:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5b470:      	mov	x3, #25856
   5b474:      	mov	x0, x20
   5b478:      	mov	x5, x19
   5b47c:      	adrp	x4, 0x30000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x980>
   5b480:      	movk	x3, #7629, lsl #16
   5b484:      	add	x4, x4, #2720  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Joint>::write_async<wujihandcpp::data::joint::Enabled>
   5b488:      	mov	w2, #288
   5b48c:      	mov	x1, #0
   5b490:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   5b494:      	ldrb	w0, [sp, #41]
   5b498:      	cbnz	w0, 0x5acc0 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x270>
   5b49c:      	mov	x0, x19
   5b4a0:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5b4a4:      	mov	x3, #25856
   5b4a8:      	mov	x0, x20
   5b4ac:      	mov	x5, x19
   5b4b0:      	adrp	x4, 0x30000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x9b4>
   5b4b4:      	movk	x3, #7629, lsl #16
   5b4b8:      	add	x4, x4, #2720  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Joint>::write_async<wujihandcpp::data::joint::Enabled>
   5b4bc:      	mov	w2, #304
   5b4c0:      	mov	x1, #0
   5b4c4:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   5b4c8:      	ldrb	w0, [sp, #42]
   5b4cc:      	cbnz	w0, 0x5acc8 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x278>
   5b4d0:      	mov	x0, x19
   5b4d4:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5b4d8:      	mov	x3, #25856
   5b4dc:      	mov	x0, x20
   5b4e0:      	mov	x5, x19
   5b4e4:      	adrp	x4, 0x30000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x9e8>
   5b4e8:      	movk	x3, #7629, lsl #16
   5b4ec:      	add	x4, x4, #2720  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Joint>::write_async<wujihandcpp::data::joint::Enabled>
   5b4f0:      	mov	w2, #320
   5b4f4:      	mov	x1, #0
   5b4f8:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   5b4fc:      	ldrb	w0, [sp, #43]
   5b500:      	cbnz	w0, 0x5acd0 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x280>
   5b504:      	mov	x0, x19
   5b508:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5b50c:      	mov	x3, #25856
   5b510:      	mov	x5, x19
   5b514:      	mov	x0, x20
   5b518:      	adrp	x4, 0x30000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0xa1c>
   5b51c:      	movk	x3, #7629, lsl #16
   5b520:      	add	x4, x4, #2720  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Joint>::write_async<wujihandcpp::data::joint::Enabled>
   5b524:      	mov	w2, #336
   5b528:      	mov	x1, #0
   5b52c:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   5b530:      	b	0x5acd0 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x280>
   5b534:      	mov	x0, x19
   5b538:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5b53c:      	mov	x3, #25856
   5b540:      	adrp	x4, 0x30000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0xa44>
   5b544:      	mov	x5, x19
   5b548:      	add	x4, x4, #2720  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Joint>::write_async<wujihandcpp::data::joint::Enabled>
   5b54c:      	mov	x0, x20
   5b550:      	movk	x3, #7629, lsl #16
   5b554:      	mov	w2, #32
   5b558:      	mov	x1, #1
   5b55c:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   5b560:      	ldrb	w0, [sp, #49]
   5b564:      	cbz	w0, 0x5afd0 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x580>
   5b568:      	mov	x0, x19
   5b56c:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5b570:      	mov	x3, #25856
   5b574:      	adrp	x4, 0x30000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0xa78>
   5b578:      	mov	x5, x19
   5b57c:      	add	x4, x4, #2720  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Joint>::write_async<wujihandcpp::data::joint::Enabled>
   5b580:      	mov	x0, x20
   5b584:      	movk	x3, #7629, lsl #16
   5b588:      	mov	w2, #48
   5b58c:      	mov	x1, #1
   5b590:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   5b594:      	ldrb	w0, [sp, #50]
   5b598:      	cbz	w0, 0x5afd8 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x588>
   5b59c:      	mov	x0, x19
   5b5a0:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5b5a4:      	mov	x3, #25856
   5b5a8:      	adrp	x4, 0x30000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0xaac>
   5b5ac:      	mov	x5, x19
   5b5b0:      	add	x4, x4, #2720  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Joint>::write_async<wujihandcpp::data::joint::Enabled>
   5b5b4:      	mov	x0, x20
   5b5b8:      	movk	x3, #7629, lsl #16
   5b5bc:      	mov	w2, #64
   5b5c0:      	mov	x1, #1
   5b5c4:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   5b5c8:      	ldrb	w0, [sp, #51]
   5b5cc:      	cbz	w0, 0x5afe0 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x590>
   5b5d0:      	mov	x0, x19
   5b5d4:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5b5d8:      	mov	x3, #25856
   5b5dc:      	adrp	x4, 0x30000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0xae0>
   5b5e0:      	mov	x5, x19
   5b5e4:      	add	x4, x4, #2720  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Joint>::write_async<wujihandcpp::data::joint::Enabled>
   5b5e8:      	mov	x0, x20
   5b5ec:      	movk	x3, #7629, lsl #16
   5b5f0:      	mov	w2, #80
   5b5f4:      	mov	x1, #1
   5b5f8:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   5b5fc:      	ldrb	w0, [sp, #52]
   5b600:      	cbz	w0, 0x5afe8 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x598>
   5b604:      	mov	x0, x19
   5b608:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5b60c:      	mov	x3, #25856
   5b610:      	adrp	x4, 0x30000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0xb14>
   5b614:      	mov	x5, x19
   5b618:      	add	x4, x4, #2720  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Joint>::write_async<wujihandcpp::data::joint::Enabled>
   5b61c:      	mov	x0, x20
   5b620:      	movk	x3, #7629, lsl #16
   5b624:      	mov	w2, #96
   5b628:      	mov	x1, #1
   5b62c:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   5b630:      	ldrb	w0, [sp, #53]
   5b634:      	cbz	w0, 0x5aff0 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x5a0>
   5b638:      	mov	x0, x19
   5b63c:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5b640:      	mov	x3, #25856
   5b644:      	adrp	x4, 0x30000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0xb48>
   5b648:      	mov	x5, x19
   5b64c:      	add	x4, x4, #2720  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Joint>::write_async<wujihandcpp::data::joint::Enabled>
   5b650:      	mov	x0, x20
   5b654:      	movk	x3, #7629, lsl #16
   5b658:      	mov	w2, #112
   5b65c:      	mov	x1, #1
   5b660:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   5b664:      	ldrb	w0, [sp, #54]
   5b668:      	cbz	w0, 0x5aff8 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x5a8>
   5b66c:      	mov	x0, x19
   5b670:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5b674:      	mov	x3, #25856
   5b678:      	adrp	x4, 0x30000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0xb7c>
   5b67c:      	mov	x5, x19
   5b680:      	add	x4, x4, #2720  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Joint>::write_async<wujihandcpp::data::joint::Enabled>
   5b684:      	mov	x0, x20
   5b688:      	movk	x3, #7629, lsl #16
   5b68c:      	mov	w2, #128
   5b690:      	mov	x1, #1
   5b694:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   5b698:      	ldrb	w0, [sp, #55]
   5b69c:      	cbz	w0, 0x5b000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x5b0>
   5b6a0:      	mov	x0, x19
   5b6a4:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5b6a8:      	mov	x3, #25856
   5b6ac:      	adrp	x4, 0x30000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0xbb0>
   5b6b0:      	mov	x5, x19
   5b6b4:      	add	x4, x4, #2720  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Joint>::write_async<wujihandcpp::data::joint::Enabled>
   5b6b8:      	mov	x0, x20
   5b6bc:      	movk	x3, #7629, lsl #16
   5b6c0:      	mov	w2, #144
   5b6c4:      	mov	x1, #1
   5b6c8:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   5b6cc:      	ldrb	w0, [sp, #56]
   5b6d0:      	cbz	w0, 0x5b008 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x5b8>
   5b6d4:      	mov	x0, x19
   5b6d8:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5b6dc:      	mov	x3, #25856
   5b6e0:      	adrp	x4, 0x30000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0xbe4>
   5b6e4:      	mov	x5, x19
   5b6e8:      	add	x4, x4, #2720  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Joint>::write_async<wujihandcpp::data::joint::Enabled>
   5b6ec:      	mov	x0, x20
   5b6f0:      	movk	x3, #7629, lsl #16
   5b6f4:      	mov	w2, #160
   5b6f8:      	mov	x1, #1
   5b6fc:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   5b700:      	ldrb	w0, [sp, #57]
   5b704:      	cbz	w0, 0x5b010 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x5c0>
   5b708:      	mov	x0, x19
   5b70c:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5b710:      	mov	x3, #25856
   5b714:      	adrp	x4, 0x30000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0xc18>
   5b718:      	mov	x5, x19
   5b71c:      	add	x4, x4, #2720  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Joint>::write_async<wujihandcpp::data::joint::Enabled>
   5b720:      	mov	x0, x20
   5b724:      	movk	x3, #7629, lsl #16
   5b728:      	mov	w2, #176
   5b72c:      	mov	x1, #1
   5b730:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   5b734:      	ldrb	w0, [sp, #58]
   5b738:      	cbz	w0, 0x5b018 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x5c8>
   5b73c:      	mov	x0, x19
   5b740:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5b744:      	mov	x3, #25856
   5b748:      	adrp	x4, 0x30000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0xc4c>
   5b74c:      	mov	x5, x19
   5b750:      	add	x4, x4, #2720  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Joint>::write_async<wujihandcpp::data::joint::Enabled>
   5b754:      	mov	x0, x20
   5b758:      	movk	x3, #7629, lsl #16
   5b75c:      	mov	w2, #192
   5b760:      	mov	x1, #1
   5b764:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   5b768:      	ldrb	w0, [sp, #59]
   5b76c:      	cbz	w0, 0x5b020 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x5d0>
   5b770:      	mov	x0, x19
   5b774:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5b778:      	mov	x3, #25856
   5b77c:      	adrp	x4, 0x30000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0xc80>
   5b780:      	mov	x5, x19
   5b784:      	add	x4, x4, #2720  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Joint>::write_async<wujihandcpp::data::joint::Enabled>
   5b788:      	mov	x0, x20
   5b78c:      	movk	x3, #7629, lsl #16
   5b790:      	mov	w2, #208
   5b794:      	mov	x1, #1
   5b798:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   5b79c:      	ldrb	w0, [sp, #60]
   5b7a0:      	cbz	w0, 0x5b028 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x5d8>
   5b7a4:      	mov	x0, x19
   5b7a8:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5b7ac:      	mov	x3, #25856
   5b7b0:      	adrp	x4, 0x30000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0xcb4>
   5b7b4:      	mov	x5, x19
   5b7b8:      	add	x4, x4, #2720  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Joint>::write_async<wujihandcpp::data::joint::Enabled>
   5b7bc:      	mov	x0, x20
   5b7c0:      	movk	x3, #7629, lsl #16
   5b7c4:      	mov	w2, #224
   5b7c8:      	mov	x1, #1
   5b7cc:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   5b7d0:      	ldrb	w0, [sp, #61]
   5b7d4:      	cbz	w0, 0x5b030 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x5e0>
   5b7d8:      	mov	x0, x19
   5b7dc:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5b7e0:      	mov	x3, #25856
   5b7e4:      	adrp	x4, 0x30000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0xce8>
   5b7e8:      	mov	x5, x19
   5b7ec:      	add	x4, x4, #2720  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Joint>::write_async<wujihandcpp::data::joint::Enabled>
   5b7f0:      	mov	x0, x20
   5b7f4:      	movk	x3, #7629, lsl #16
   5b7f8:      	mov	w2, #240
   5b7fc:      	mov	x1, #1
   5b800:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   5b804:      	ldrb	w0, [sp, #62]
   5b808:      	cbz	w0, 0x5b038 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x5e8>
   5b80c:      	mov	x0, x19
   5b810:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5b814:      	mov	x3, #25856
   5b818:      	adrp	x4, 0x30000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0xd1c>
   5b81c:      	mov	x5, x19
   5b820:      	add	x4, x4, #2720  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Joint>::write_async<wujihandcpp::data::joint::Enabled>
   5b824:      	mov	x0, x20
   5b828:      	movk	x3, #7629, lsl #16
   5b82c:      	mov	w2, #256
   5b830:      	mov	x1, #1
   5b834:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   5b838:      	ldrb	w0, [sp, #63]
   5b83c:      	cbz	w0, 0x5b040 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x5f0>
   5b840:      	mov	x0, x19
   5b844:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5b848:      	mov	x3, #25856
   5b84c:      	adrp	x4, 0x30000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0xd50>
   5b850:      	mov	x5, x19
   5b854:      	add	x4, x4, #2720  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Joint>::write_async<wujihandcpp::data::joint::Enabled>
   5b858:      	mov	x0, x20
   5b85c:      	movk	x3, #7629, lsl #16
   5b860:      	mov	w2, #272
   5b864:      	mov	x1, #1
   5b868:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   5b86c:      	ldrb	w0, [sp, #64]
   5b870:      	cbz	w0, 0x5b048 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x5f8>
   5b874:      	mov	x0, x19
   5b878:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5b87c:      	mov	x3, #25856
   5b880:      	adrp	x4, 0x30000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0xd84>
   5b884:      	mov	x5, x19
   5b888:      	add	x4, x4, #2720  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Joint>::write_async<wujihandcpp::data::joint::Enabled>
   5b88c:      	mov	x0, x20
   5b890:      	movk	x3, #7629, lsl #16
   5b894:      	mov	w2, #288
   5b898:      	mov	x1, #1
   5b89c:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   5b8a0:      	ldrb	w0, [sp, #65]
   5b8a4:      	cbz	w0, 0x5b050 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x600>
   5b8a8:      	mov	x0, x19
   5b8ac:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5b8b0:      	mov	x3, #25856
   5b8b4:      	adrp	x4, 0x30000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0xdb8>
   5b8b8:      	mov	x5, x19
   5b8bc:      	add	x4, x4, #2720  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Joint>::write_async<wujihandcpp::data::joint::Enabled>
   5b8c0:      	mov	x0, x20
   5b8c4:      	movk	x3, #7629, lsl #16
   5b8c8:      	mov	w2, #304
   5b8cc:      	mov	x1, #1
   5b8d0:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   5b8d4:      	ldrb	w0, [sp, #66]
   5b8d8:      	cbz	w0, 0x5b058 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x608>
   5b8dc:      	mov	x0, x19
   5b8e0:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5b8e4:      	mov	x3, #25856
   5b8e8:      	adrp	x4, 0x30000 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0xdec>
   5b8ec:      	mov	x5, x19
   5b8f0:      	add	x4, x4, #2720  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Joint>::write_async<wujihandcpp::data::joint::Enabled>
   5b8f4:      	mov	x0, x20
   5b8f8:      	movk	x3, #7629, lsl #16
   5b8fc:      	mov	w2, #320
   5b900:      	mov	x1, #1
   5b904:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   5b908:      	ldrb	w0, [sp, #67]
   5b90c:      	cbz	w0, 0x5b060 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x610>
   5b910:      	b	0x5b0f8 <std::unique_ptr<wujihandcpp::device::IController, std::default_delete<wujihandcpp::device::IController> > wujihandcpp::device::Hand::realtime_controller<true>(wujihandcpp::filter::LowPass const&)+0x6a8>
   5b914:      	stp	x27, x28, [sp, #320]
   5b918:      	bl	0x1ce20 <$x+0x240>    ; __stack_chk_fail@GLIBC_2.17
   5b91c:      	ldr	x1, [x24]
   5b920:      	mov	x19, x0
   5b924:      	mov	x0, x24
   5b928:      	ldr	x1, [x1, #8]
   5b92c:      	blr	x1
   5b930:      	ldr	x0, [sp, #8]
   5b934:      	ldr	x1, [x0]
   5b938:      	ldr	x1, [x1, #8]
   5b93c:      	blr	x1
   5b940:      	mov	x0, x19
   5b944:      	bl	0x1dbe0 <$x+0x1000>    ; _Unwind_Resume@GCC_3.0
   5b948:      	ldr	x1, [x24]
   5b94c:      	mov	x19, x0
   5b950:      	mov	x0, x24
   5b954:      	ldr	x1, [x1, #8]
   5b958:      	blr	x1
   5b95c:      	mov	x0, x19
   5b960:      	bl	0x1dbe0 <$x+0x1000>    ; _Unwind_Resume@GCC_3.0
   5b964:      	nop
   5b968:      	nop
   5b96c:      	nop
