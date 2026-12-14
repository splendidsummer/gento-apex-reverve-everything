
root/opt/kernelmind/apex_tool/install/lib/dm_gripper_py/dm_motor_test:	file format elf64-littleaarch64

Disassembly of section .text:

00000000000270e0 <std::_Function_handler<void (std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >), DmGripperNode::DmGripperNode()::'lambda0'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >&&)>:
   270e0:	stp    x29, x30, [sp, #-32]!
   270e4:	movi   d2, #0000000000000000
   270e8:	mov    x29, sp
   270ec:	stp    x19, x20, [sp, #16]
   270f0:	ldp    x2, x19, [x1]
   270f4:	ldr    x0, [x0]
   270f8:	stp    xzr, xzr, [x1]
   270fc:	ldr    s3, [x2]
   27100:	ldr    d0, [x0, #992]
   27104:	ldr    d1, [x0, #1000]
   27108:	fcmpe  s3, #0.0
   2710c:	b.mi   0x27124 <std::_Function_handler<void (std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >), DmGripperNode::DmGripperNode()::'lambda0'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >&&)+0x44>
   27110:	fmov   s4, #1.00000000
   27114:	fmov   d2, #1.00000000
   27118:	fcmpe  s3, s4
   2711c:	b.gt   0x27124 <std::_Function_handler<void (std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >), DmGripperNode::DmGripperNode()::'lambda0'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >&&)+0x44>
   27120:	fcvt   d2, s3
   27124:	fsub   d1, d1, d0
   27128:	fmadd  d0, d2, d1, d0
   2712c:	str    d0, [x0, #968]
   27130:	cbz    x19, 0x27158 <std::_Function_handler<void (std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >), DmGripperNode::DmGripperNode()::'lambda0'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >&&)+0x78>
   27134:	adrp   x20, 0x78000
   27138:	ldr    x0, [x20, #3960]	// GOT 0x78f78 -> __libc_single_threaded
   2713c:	ldrb   w0, [x0]
   27140:	cbz    w0, 0x271b0 <std::_Function_handler<void (std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >), DmGripperNode::DmGripperNode()::'lambda0'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >&&)+0xd0>
   27144:	ldr    w0, [x19, #8]
   27148:	sub    w1, w0, #1
   2714c:	str    w1, [x19, #8]
   27150:	cmp    w0, #1
   27154:	b.eq   0x27164 <std::_Function_handler<void (std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >), DmGripperNode::DmGripperNode()::'lambda0'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >&&)+0x84>
   27158:	ldp    x19, x20, [sp, #16]
   2715c:	ldp    x29, x30, [sp], #32
   27160:	ret    
   27164:	ldr    x1, [x19]
   27168:	mov    x0, x19
   2716c:	ldr    x1, [x1, #16]
   27170:	blr    x1
   27174:	ldr    x20, [x20, #3960]	// GOT 0x78f78 -> __libc_single_threaded
   27178:	ldrb   w0, [x20]
   2717c:	cbz    w0, 0x271c0 <std::_Function_handler<void (std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >), DmGripperNode::DmGripperNode()::'lambda0'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >&&)+0xe0>
   27180:	ldr    w0, [x19, #12]
   27184:	sub    w1, w0, #1
   27188:	str    w1, [x19, #12]
   2718c:	cmp    w0, #1
   27190:	b.ne   0x27158 <std::_Function_handler<void (std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >), DmGripperNode::DmGripperNode()::'lambda0'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >&&)+0x78>
   27194:	ldr    x1, [x19]
   27198:	mov    x0, x19
   2719c:	ldp    x19, x20, [sp, #16]
   271a0:	ldp    x29, x30, [sp], #32
   271a4:	ldr    x1, [x1, #24]
   271a8:	mov    x16, x1
   271ac:	br     x16
   271b0:	add    x1, x19, #8
   271b4:	mov    w0, #-1
   271b8:	bl     0x4fca0 <__aarch64_ldadd4_acq_rel>
   271bc:	b      0x27150 <std::_Function_handler<void (std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >), DmGripperNode::DmGripperNode()::'lambda0'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >&&)+0x70>
   271c0:	add    x1, x19, #12
   271c4:	mov    w0, #-1
   271c8:	bl     0x4fca0 <__aarch64_ldadd4_acq_rel>
   271cc:	b      0x2718c <std::_Function_handler<void (std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >), DmGripperNode::DmGripperNode()::'lambda0'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >&&)+0xac>
