
zy_gripper_node:	file format elf64-littleaarch64

Disassembly of section .text:

00000000000271e0 <std::_Function_handler<void (std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >), ZyGripperNode::ZyGripperNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >&&)>:
   271e0:      	stp	x29, x30, [sp, #-32]!
   271e4:      	movi	d2, #0000000000000000
   271e8:      	mov	x29, sp
   271ec:      	stp	x19, x20, [sp, #16]
   271f0:      	ldp	x2, x19, [x1]
   271f4:      	ldr	x0, [x0]
   271f8:      	stp	xzr, xzr, [x1]
   271fc:      	ldr	s3, [x2]
   27200:      	ldr	d0, [x0, #968]
   27204:      	ldr	d1, [x0, #976]
   27208:      	fcmpe	s3, #0.0
   2720c:      	b.mi	0x27224 <std::_Function_handler<void (std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >), ZyGripperNode::ZyGripperNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >&&)+0x44>
   27210:      	fmov	s4, #1.00000000
   27214:      	fmov	d2, #1.00000000
   27218:      	fcmpe	s3, s4
   2721c:      	b.gt	0x27224 <std::_Function_handler<void (std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >), ZyGripperNode::ZyGripperNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >&&)+0x44>
   27220:      	fcvt	d2, s3
   27224:      	fsub	d1, d1, d0
   27228:      	fmadd	d0, d2, d1, d0
   2722c:      	str	d0, [x0, #952]
   27230:      	cbz	x19, 0x27258 <std::_Function_handler<void (std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >), ZyGripperNode::ZyGripperNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >&&)+0x78>
   27234:      	adrp	x20, 0x76000 <std::_Function_handler<void (std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >), ZyGripperNode::ZyGripperNode()::'lambda0'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >&&)+0xa0>
   27238:      	ldr	x0, [x20, #3960]
   2723c:      	ldrb	w0, [x0]
   27240:      	cbz	w0, 0x272b0 <std::_Function_handler<void (std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >), ZyGripperNode::ZyGripperNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >&&)+0xd0>
   27244:      	ldr	w0, [x19, #8]
   27248:      	sub	w1, w0, #1
   2724c:      	str	w1, [x19, #8]
   27250:      	cmp	w0, #1
   27254:      	b.eq	0x27264 <std::_Function_handler<void (std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >), ZyGripperNode::ZyGripperNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >&&)+0x84>
   27258:      	ldp	x19, x20, [sp, #16]
   2725c:      	ldp	x29, x30, [sp], #32
   27260:      	ret
   27264:      	ldr	x1, [x19]
   27268:      	mov	x0, x19
   2726c:      	ldr	x1, [x1, #16]
   27270:      	blr	x1
   27274:      	ldr	x20, [x20, #3960]
   27278:      	ldrb	w0, [x20]
   2727c:      	cbz	w0, 0x272c0 <std::_Function_handler<void (std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >), ZyGripperNode::ZyGripperNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >&&)+0xe0>
   27280:      	ldr	w0, [x19, #12]
   27284:      	sub	w1, w0, #1
   27288:      	str	w1, [x19, #12]
   2728c:      	cmp	w0, #1
   27290:      	b.ne	0x27258 <std::_Function_handler<void (std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >), ZyGripperNode::ZyGripperNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >&&)+0x78>
   27294:      	ldr	x1, [x19]
   27298:      	mov	x0, x19
   2729c:      	ldp	x19, x20, [sp, #16]
   272a0:      	ldp	x29, x30, [sp], #32
   272a4:      	ldr	x1, [x1, #24]
   272a8:      	mov	x16, x1
   272ac:      	br	x16
   272b0:      	add	x1, x19, #8
   272b4:      	mov	w0, #-1
   272b8:      	bl	0x4e360 <__aarch64_ldadd4_acq_rel>
   272bc:      	b	0x27250 <std::_Function_handler<void (std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >), ZyGripperNode::ZyGripperNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >&&)+0x70>
   272c0:      	add	x1, x19, #12
   272c4:      	mov	w0, #-1
   272c8:      	bl	0x4e360 <__aarch64_ldadd4_acq_rel>
   272cc:      	b	0x2728c <std::_Function_handler<void (std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >), ZyGripperNode::ZyGripperNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >&&)+0xac>

00000000000272d0 <std::_Function_handler<void (std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >), ZyGripperNode::ZyGripperNode()::'lambda0'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >&&)>:
   272d0:      	stp	x29, x30, [sp, #-32]!
   272d4:      	movi	d2, #0000000000000000
   272d8:      	mov	x29, sp
   272dc:      	stp	x19, x20, [sp, #16]
   272e0:      	ldp	x2, x19, [x1]
   272e4:      	ldr	x0, [x0]
   272e8:      	stp	xzr, xzr, [x1]
   272ec:      	ldr	s3, [x2]
   272f0:      	ldr	d0, [x0, #984]
   272f4:      	ldr	d1, [x0, #992]
   272f8:      	fcmpe	s3, #0.0
   272fc:      	b.mi	0x27314 <std::_Function_handler<void (std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >), ZyGripperNode::ZyGripperNode()::'lambda0'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >&&)+0x44>
   27300:      	fmov	s4, #1.00000000
   27304:      	fmov	d2, #1.00000000
   27308:      	fcmpe	s3, s4
   2730c:      	b.gt	0x27314 <std::_Function_handler<void (std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >), ZyGripperNode::ZyGripperNode()::'lambda0'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >&&)+0x44>
   27310:      	fcvt	d2, s3
   27314:      	fsub	d1, d1, d0
   27318:      	fmadd	d0, d2, d1, d0
   2731c:      	str	d0, [x0, #960]
   27320:      	cbz	x19, 0x27348 <std::_Function_handler<void (std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >), ZyGripperNode::ZyGripperNode()::'lambda0'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >&&)+0x78>
   27324:      	adrp	x20, 0x76000 <rclcpp::Subscription<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void>, std_msgs::msg::Float32_<std::allocator<void> >, std_msgs::msg::Float32_<std::allocator<void> >, rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void> > >::return_serialized_message(std::shared_ptr<rclcpp::SerializedMessage>&)+0xa0>
   27328:      	ldr	x0, [x20, #3960]
   2732c:      	ldrb	w0, [x0]
   27330:      	cbz	w0, 0x273a0 <std::_Function_handler<void (std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >), ZyGripperNode::ZyGripperNode()::'lambda0'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >&&)+0xd0>
   27334:      	ldr	w0, [x19, #8]
   27338:      	sub	w1, w0, #1
   2733c:      	str	w1, [x19, #8]
   27340:      	cmp	w0, #1
   27344:      	b.eq	0x27354 <std::_Function_handler<void (std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >), ZyGripperNode::ZyGripperNode()::'lambda0'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >&&)+0x84>
   27348:      	ldp	x19, x20, [sp, #16]
   2734c:      	ldp	x29, x30, [sp], #32
   27350:      	ret
   27354:      	ldr	x1, [x19]
   27358:      	mov	x0, x19
   2735c:      	ldr	x1, [x1, #16]
   27360:      	blr	x1
   27364:      	ldr	x20, [x20, #3960]
   27368:      	ldrb	w0, [x20]
   2736c:      	cbz	w0, 0x273b0 <std::_Function_handler<void (std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >), ZyGripperNode::ZyGripperNode()::'lambda0'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >&&)+0xe0>
   27370:      	ldr	w0, [x19, #12]
   27374:      	sub	w1, w0, #1
   27378:      	str	w1, [x19, #12]
   2737c:      	cmp	w0, #1
   27380:      	b.ne	0x27348 <std::_Function_handler<void (std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >), ZyGripperNode::ZyGripperNode()::'lambda0'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >&&)+0x78>
   27384:      	ldr	x1, [x19]
   27388:      	mov	x0, x19
   2738c:      	ldp	x19, x20, [sp, #16]
   27390:      	ldp	x29, x30, [sp], #32
   27394:      	ldr	x1, [x1, #24]
   27398:      	mov	x16, x1
   2739c:      	br	x16
   273a0:      	add	x1, x19, #8
   273a4:      	mov	w0, #-1
   273a8:      	bl	0x4e360 <__aarch64_ldadd4_acq_rel>
   273ac:      	b	0x27340 <std::_Function_handler<void (std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >), ZyGripperNode::ZyGripperNode()::'lambda0'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >&&)+0x70>
   273b0:      	add	x1, x19, #12
   273b4:      	mov	w0, #-1
   273b8:      	bl	0x4e360 <__aarch64_ldadd4_acq_rel>
   273bc:      	b	0x2737c <std::_Function_handler<void (std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >), ZyGripperNode::ZyGripperNode()::'lambda0'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >&&)+0xac>
