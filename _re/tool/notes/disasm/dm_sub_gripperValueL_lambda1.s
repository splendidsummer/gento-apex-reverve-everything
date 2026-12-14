
root/opt/kernelmind/apex_tool/install/lib/dm_gripper_py/dm_motor_test:	file format elf64-littleaarch64

Disassembly of section .text:

00000000000271d0 <std::_Function_handler<void (std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >), DmGripperNode::DmGripperNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >&&)>:
   271d0:	stp    x29, x30, [sp, #-32]!
   271d4:	movi   d2, #0000000000000000
   271d8:	mov    x29, sp
   271dc:	stp    x19, x20, [sp, #16]
   271e0:	ldp    x2, x19, [x1]
   271e4:	ldr    x0, [x0]
   271e8:	stp    xzr, xzr, [x1]
   271ec:	ldr    s3, [x2]
   271f0:	ldr    d0, [x0, #976]
   271f4:	ldr    d1, [x0, #984]
   271f8:	fcmpe  s3, #0.0
   271fc:	b.mi   0x27214 <std::_Function_handler<void (std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >), DmGripperNode::DmGripperNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >&&)+0x44>
   27200:	fmov   s4, #1.00000000
   27204:	fmov   d2, #1.00000000
   27208:	fcmpe  s3, s4
   2720c:	b.gt   0x27214 <std::_Function_handler<void (std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >), DmGripperNode::DmGripperNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >&&)+0x44>
   27210:	fcvt   d2, s3
   27214:	fsub   d1, d1, d0
   27218:	fmadd  d0, d2, d1, d0
   2721c:	str    d0, [x0, #960]
   27220:	cbz    x19, 0x27248 <std::_Function_handler<void (std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >), DmGripperNode::DmGripperNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >&&)+0x78>
   27224:	adrp   x20, 0x78000
   27228:	ldr    x0, [x20, #3960]	// GOT 0x78f78 -> __libc_single_threaded
   2722c:	ldrb   w0, [x0]
   27230:	cbz    w0, 0x272a0 <std::_Function_handler<void (std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >), DmGripperNode::DmGripperNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >&&)+0xd0>
   27234:	ldr    w0, [x19, #8]
   27238:	sub    w1, w0, #1
   2723c:	str    w1, [x19, #8]
   27240:	cmp    w0, #1
   27244:	b.eq   0x27254 <std::_Function_handler<void (std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >), DmGripperNode::DmGripperNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >&&)+0x84>
   27248:	ldp    x19, x20, [sp, #16]
   2724c:	ldp    x29, x30, [sp], #32
   27250:	ret    
   27254:	ldr    x1, [x19]
   27258:	mov    x0, x19
   2725c:	ldr    x1, [x1, #16]
   27260:	blr    x1
   27264:	ldr    x20, [x20, #3960]	// GOT 0x78f78 -> __libc_single_threaded
   27268:	ldrb   w0, [x20]
   2726c:	cbz    w0, 0x272b0 <std::_Function_handler<void (std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >), DmGripperNode::DmGripperNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >&&)+0xe0>
   27270:	ldr    w0, [x19, #12]
   27274:	sub    w1, w0, #1
   27278:	str    w1, [x19, #12]
   2727c:	cmp    w0, #1
   27280:	b.ne   0x27248 <std::_Function_handler<void (std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >), DmGripperNode::DmGripperNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >&&)+0x78>
   27284:	ldr    x1, [x19]
   27288:	mov    x0, x19
   2728c:	ldp    x19, x20, [sp, #16]
   27290:	ldp    x29, x30, [sp], #32
   27294:	ldr    x1, [x1, #24]
   27298:	mov    x16, x1
   2729c:	br     x16
   272a0:	add    x1, x19, #8
   272a4:	mov    w0, #-1
   272a8:	bl     0x4fca0 <__aarch64_ldadd4_acq_rel>
   272ac:	b      0x27240 <std::_Function_handler<void (std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >), DmGripperNode::DmGripperNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >&&)+0x70>
   272b0:	add    x1, x19, #12
   272b4:	mov    w0, #-1
   272b8:	bl     0x4fca0 <__aarch64_ldadd4_acq_rel>
   272bc:	b      0x2727c <std::_Function_handler<void (std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >), DmGripperNode::DmGripperNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >&&)+0xac>
