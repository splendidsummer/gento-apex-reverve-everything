
zy_gripper_node:	file format elf64-littleaarch64

Disassembly of section .text:

000000000003d590 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)>:
   3d590:      	sub	sp, sp, #368
   3d594:      	adrp	x4, 0x76000 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0xe8>
   3d598:      	movi	v0.4s, #0
   3d59c:      	stp	x29, x30, [sp, #272]
   3d5a0:      	add	x29, sp, #272
   3d5a4:      	ldr	x4, [x4, #3864]
   3d5a8:      	stp	x19, x20, [sp, #288]
   3d5ac:      	ldr	d2, [x0]
   3d5b0:      	stp	x21, x22, [sp, #304]
   3d5b4:      	mov	x20, x1
   3d5b8:      	ldr	s1, [x0, #8]
   3d5bc:      	stp	x23, x24, [sp, #320]
   3d5c0:      	mov	x23, x0
   3d5c4:      	stp	x25, x26, [sp, #336]
   3d5c8:      	mov	x25, x2
   3d5cc:      	mov	x26, x3
   3d5d0:      	str	x27, [sp, #352]
   3d5d4:      	ldr	x0, [x4]
   3d5d8:      	str	x0, [sp, #264]
   3d5dc:      	mov	x0, #0
   3d5e0:      	str	q0, [sp, #48]
   3d5e4:      	mov	x0, #20
   3d5e8:      	stp	xzr, xzr, [sp, #64]
   3d5ec:      	str	q0, [sp, #80]
   3d5f0:      	str	xzr, [sp, #96]
   3d5f4:      	str	d2, [sp, #240]
   3d5f8:      	str	s1, [sp, #248]
   3d5fc:      	stur	xzr, [sp, #252]
   3d600:      	bl	0x150f0 <$x+0x7f0>    ; operator new(unsigned long)@GLIBCXX_3.4
   3d604:      	mov	x19, x0
   3d608:      	ldr	w1, [sp, #256]
   3d60c:      	ldp	x2, x3, [sp, #240]
   3d610:      	stp	x2, x3, [x0]
   3d614:      	add	x27, sp, #240
   3d618:      	ldr	x0, [sp, #80]
   3d61c:      	str	w1, [x19, #16]
   3d620:      	cbz	x0, 0x3d630 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0xa0>
   3d624:      	ldr	x1, [sp, #96]
   3d628:      	sub	x1, x1, x0
   3d62c:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   3d630:      	ldr	x24, [x20]
   3d634:      	add	x0, x19, #20
   3d638:      	stp	x19, x0, [sp, #80]
   3d63c:      	ldrb	w1, [x24, #112]
   3d640:      	str	x0, [sp, #96]
   3d644:      	cbz	w1, 0x3d834 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x2a4>
   3d648:      	mov	x0, #56
   3d64c:      	bl	0x150f0 <$x+0x7f0>    ; operator new(unsigned long)@GLIBCXX_3.4
   3d650:      	ldp	x19, x21, [sp, #48]
   3d654:      	stp	xzr, xzr, [x0]
   3d658:      	mov	x22, x0
   3d65c:      	str	xzr, [x0, #16]
   3d660:      	subs	x20, x21, x19
   3d664:      	b.eq	0x3d82c <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x29c>
   3d668:      	mov	x0, #9223372036854775800
   3d66c:      	cmp	x20, x0
   3d670:      	b.hi	0x3db70 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x5e0>
   3d674:      	mov	x0, x20
   3d678:      	bl	0x150f0 <$x+0x7f0>    ; operator new(unsigned long)@GLIBCXX_3.4
   3d67c:      	ldp	x19, x21, [sp, #48]
   3d680:      	str	x0, [sp, #8]
   3d684:      	ldr	d1, [sp, #8]
   3d688:      	dup	v0.2d, v1.d[0]
   3d68c:      	fmov	x0, d1
   3d690:      	str	q0, [x22]
   3d694:      	add	x20, x0, x20
   3d698:      	str	x20, [x22, #16]
   3d69c:      	cmp	x19, x21
   3d6a0:      	b.eq	0x3db68 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x5d8>
   3d6a4:      	fmov	x20, d1
   3d6a8:      	add	x0, x20, #16
   3d6ac:      	ldr	x2, [x19, #8]
   3d6b0:      	str	x0, [x20]
   3d6b4:      	mov	x0, x20
   3d6b8:      	ldr	x1, [x19]
   3d6bc:      	add	x2, x1, x2
   3d6c0:      	bl	0x16ee0 <void std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_construct<char*>(char*, char*, std::forward_iterator_tag) (.constprop.0)>
   3d6c4:      	ldr	d0, [x19, #32]
   3d6c8:      	add	x19, x19, #40
   3d6cc:      	add	x20, x20, #40
   3d6d0:      	stur	d0, [x20, #-8]
   3d6d4:      	cmp	x21, x19
   3d6d8:      	b.ne	0x3d6a8 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x118>
   3d6dc:      	mov	x19, x22
   3d6e0:      	ldr	w0, [sp, #72]
   3d6e4:      	str	x20, [x22, #8]
   3d6e8:      	mov	x21, #0
   3d6ec:      	str	w0, [x22, #24]
   3d6f0:      	mov	x3, #0
   3d6f4:      	stp	xzr, xzr, [x19, #32]!
   3d6f8:      	ldr	x1, [sp, #80]
   3d6fc:      	str	xzr, [x19, #16]
   3d700:      	ldr	x0, [sp, #88]
   3d704:      	subs	x20, x0, x1
   3d708:      	b.eq	0x3d72c <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x19c>
   3d70c:      	mov	x0, #9223372036854775804
   3d710:      	cmp	x20, x0
   3d714:      	b.hi	0x3db78 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x5e8>
   3d718:      	mov	x0, x20
   3d71c:      	bl	0x150f0 <$x+0x7f0>    ; operator new(unsigned long)@GLIBCXX_3.4
   3d720:      	mov	x3, x0
   3d724:      	ldp	x1, x0, [sp, #80]
   3d728:      	sub	x21, x0, x1
   3d72c:      	dup	v0.2d, x3
   3d730:      	add	x20, x3, x20
   3d734:      	str	q0, [x22, #32]
   3d738:      	str	x20, [x19, #16]
   3d73c:      	cmp	x1, x0
   3d740:      	b.eq	0x3d754 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x1c4>
   3d744:      	mov	x0, x3
   3d748:      	mov	x2, x21
   3d74c:      	bl	0x152a0 <$x+0x9a0>    ; memmove@GLIBC_2.17
   3d750:      	mov	x3, x0
   3d754:      	ldrb	w0, [x24, #112]
   3d758:      	add	x3, x3, x21
   3d75c:      	str	x3, [x19, #8]
   3d760:      	stp	xzr, x22, [sp, #24]
   3d764:      	cbz	w0, 0x3dadc <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x54c>
   3d768:      	mov	x0, x24
   3d76c:      	bl	0x15180 <$x+0x880>    ; rclcpp::PublisherBase::get_subscription_count() const
   3d770:      	mov	x19, x0
   3d774:      	mov	x0, x24
   3d778:      	bl	0x14c80 <$x+0x380>    ; rclcpp::PublisherBase::get_intra_process_subscription_count() const
   3d77c:      	cmp	x19, x0
   3d780:      	ldr	x0, [sp, #32]
   3d784:      	ldr	x21, [x24, #128]
   3d788:      	str	xzr, [sp, #32]
   3d78c:      	b.ls	0x3da58 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x4c8>
   3d790:      	str	x0, [sp, #40]
   3d794:      	cbz	x21, 0x3db34 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x5a4>
   3d798:      	add	x20, x21, #8
   3d79c:      	ldr	w19, [x20]
   3d7a0:      	cbz	w19, 0x3db34 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x5a4>
   3d7a4:      	add	w1, w19, #1
   3d7a8:      	mov	w0, w19
   3d7ac:      	mov	x2, x20
   3d7b0:      	bl	0x4e320 <__aarch64_cas4_acq_rel>
   3d7b4:      	cmp	w0, w19
   3d7b8:      	mov	w19, w0
   3d7bc:      	b.ne	0x3d7a0 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x210>
   3d7c0:      	ldr	w0, [x20]
   3d7c4:      	cbz	w0, 0x3db38 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x5a8>
   3d7c8:      	ldr	x0, [x24, #120]
   3d7cc:      	cbz	x0, 0x3db38 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x5a8>
   3d7d0:      	ldr	x4, [sp, #40]
   3d7d4:      	cbz	x4, 0x3dd54 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x7c4>
   3d7d8:      	ldr	x1, [x24, #136]
   3d7dc:      	add	x20, sp, #112
   3d7e0:      	mov	x2, x20
   3d7e4:      	add	x8, sp, #176
   3d7e8:      	add	x3, x24, #482
   3d7ec:      	str	xzr, [sp, #40]
   3d7f0:      	str	x4, [sp, #112]
   3d7f4:      	bl	0x3ab60 <std::shared_ptr<std_msgs::msg::Float32MultiArray_<std::allocator<void> > const> rclcpp::experimental::IntraProcessManager::do_intra_process_publish_and_return_shared<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void>, std::default_delete<std_msgs::msg::Float32MultiArray_<std::allocator<void> > > >(unsigned long, std::unique_ptr<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Float32MultiArray_<std::allocator<void> > > >, rclcpp::allocator::AllocRebind<std_msgs::msg::Float32MultiArray_<std::allocator<void> > >::allocator_type&)>
   3d7f8:      	mov	x0, x20
   3d7fc:      	bl	0x34530 <std::unique_ptr<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Float32MultiArray_<std::allocator<void> > > >::~unique_ptr()>
   3d800:      	mov	x0, x21
   3d804:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   3d808:      	add	x0, sp, #40
   3d80c:      	bl	0x34530 <std::unique_ptr<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Float32MultiArray_<std::allocator<void> > > >::~unique_ptr()>
   3d810:      	ldr	x1, [sp, #176]
   3d814:      	mov	x0, x24
   3d818:      	bl	0x34420 <rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> >::do_inter_process_publish(std_msgs::msg::Float32MultiArray_<std::allocator<void> > const&)>
   3d81c:      	ldr	x0, [sp, #184]
   3d820:      	cbz	x0, 0x3daec <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x55c>
   3d824:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   3d828:      	b	0x3daec <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x55c>
   3d82c:      	str	xzr, [sp, #8]
   3d830:      	b	0x3d684 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0xf4>
   3d834:      	mov	x0, x24
   3d838:      	add	x1, sp, #48
   3d83c:      	bl	0x34420 <rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> >::do_inter_process_publish(std_msgs::msg::Float32MultiArray_<std::allocator<void> > const&)>
   3d840:      	add	x20, sp, #112
   3d844:      	movi	v0.4s, #0
   3d848:      	ldrb	w3, [x23, #13]
   3d84c:      	add	x19, sp, #244
   3d850:      	mov	x1, x27
   3d854:      	mov	x2, x19
   3d858:      	add	x0, sp, #144
   3d85c:      	stp	xzr, xzr, [sp, #128]
   3d860:      	str	q0, [sp, #112]
   3d864:      	str	q0, [sp, #144]
   3d868:      	str	xzr, [sp, #160]
   3d86c:      	str	w3, [sp, #240]
   3d870:      	bl	0x1e250 <void std::vector<int, std::allocator<int> >::_M_assign_aux<int const*>(int const*, int const*, std::forward_iterator_tag) (.isra.0)>
   3d874:      	ldr	x0, [x25]
   3d878:      	mov	x1, x20
   3d87c:      	bl	0x3cf10 <_ZN6rclcpp9PublisherIN8std_msgs3msg16Int32MultiArray_ISaIvEEES4_E7publishIS5_EENSt9enable_ifIXaasrN23rosidl_generator_traits10is_messageIT_EE5valuesrSt7is_sameISB_S5_E5valueEvE4typeERKSB_>
   3d880:      	movi	v0.4s, #0
   3d884:      	ldrb	w3, [x23, #12]
   3d888:      	mov	x2, x19
   3d88c:      	mov	x1, x27
   3d890:      	add	x19, sp, #176
   3d894:      	add	x0, sp, #208
   3d898:      	stp	xzr, xzr, [sp, #192]
   3d89c:      	str	q0, [sp, #176]
   3d8a0:      	str	q0, [sp, #208]
   3d8a4:      	str	xzr, [sp, #224]
   3d8a8:      	str	w3, [sp, #240]
   3d8ac:      	bl	0x1e250 <void std::vector<int, std::allocator<int> >::_M_assign_aux<int const*>(int const*, int const*, std::forward_iterator_tag) (.isra.0)>
   3d8b0:      	ldr	x0, [x26]
   3d8b4:      	mov	x1, x19
   3d8b8:      	bl	0x3cf10 <_ZN6rclcpp9PublisherIN8std_msgs3msg16Int32MultiArray_ISaIvEEES4_E7publishIS5_EENSt9enable_ifIXaasrN23rosidl_generator_traits10is_messageIT_EE5valuesrSt7is_sameISB_S5_E5valueEvE4typeERKSB_>
   3d8bc:      	ldr	x0, [sp, #208]
   3d8c0:      	cbz	x0, 0x3d8d0 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x340>
   3d8c4:      	ldr	x1, [sp, #224]
   3d8c8:      	sub	x1, x1, x0
   3d8cc:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   3d8d0:      	ldp	x19, x20, [sp, #176]
   3d8d4:      	cmp	x19, x20
   3d8d8:      	b.eq	0x3d90c <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x37c>
   3d8dc:      	nop
   3d8e0:      	mov	x1, x19
   3d8e4:      	ldr	x0, [x1], #16
   3d8e8:      	cmp	x0, x1
   3d8ec:      	b.eq	0x3da44 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x4b4>
   3d8f0:      	ldr	x1, [x19, #16]
   3d8f4:      	add	x19, x19, #40
   3d8f8:      	add	x1, x1, #1
   3d8fc:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   3d900:      	cmp	x20, x19
   3d904:      	b.ne	0x3d8e0 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x350>
   3d908:      	ldr	x20, [sp, #176]
   3d90c:      	cbz	x20, 0x3d920 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x390>
   3d910:      	ldr	x1, [sp, #192]
   3d914:      	mov	x0, x20
   3d918:      	sub	x1, x1, x20
   3d91c:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   3d920:      	ldr	x0, [sp, #144]
   3d924:      	cbz	x0, 0x3d934 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x3a4>
   3d928:      	ldr	x1, [sp, #160]
   3d92c:      	sub	x1, x1, x0
   3d930:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   3d934:      	ldp	x19, x20, [sp, #112]
   3d938:      	cmp	x19, x20
   3d93c:      	b.eq	0x3d96c <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x3dc>
   3d940:      	mov	x1, x19
   3d944:      	ldr	x0, [x1], #16
   3d948:      	cmp	x0, x1
   3d94c:      	b.eq	0x3da30 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x4a0>
   3d950:      	ldr	x1, [x19, #16]
   3d954:      	add	x19, x19, #40
   3d958:      	add	x1, x1, #1
   3d95c:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   3d960:      	cmp	x20, x19
   3d964:      	b.ne	0x3d940 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x3b0>
   3d968:      	ldr	x20, [sp, #112]
   3d96c:      	cbz	x20, 0x3d980 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x3f0>
   3d970:      	ldr	x1, [sp, #128]
   3d974:      	mov	x0, x20
   3d978:      	sub	x1, x1, x20
   3d97c:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   3d980:      	ldr	x0, [sp, #80]
   3d984:      	cbz	x0, 0x3d994 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x404>
   3d988:      	ldr	x1, [sp, #96]
   3d98c:      	sub	x1, x1, x0
   3d990:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   3d994:      	ldp	x19, x20, [sp, #48]
   3d998:      	cmp	x19, x20
   3d99c:      	b.eq	0x3d9cc <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x43c>
   3d9a0:      	mov	x1, x19
   3d9a4:      	ldr	x0, [x1], #16
   3d9a8:      	cmp	x0, x1
   3d9ac:      	b.eq	0x3da1c <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x48c>
   3d9b0:      	ldr	x1, [x19, #16]
   3d9b4:      	add	x19, x19, #40
   3d9b8:      	add	x1, x1, #1
   3d9bc:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   3d9c0:      	cmp	x19, x20
   3d9c4:      	b.ne	0x3d9a0 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x410>
   3d9c8:      	ldr	x20, [sp, #48]
   3d9cc:      	cbz	x20, 0x3d9e0 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x450>
   3d9d0:      	ldr	x1, [sp, #64]
   3d9d4:      	mov	x0, x20
   3d9d8:      	sub	x1, x1, x20
   3d9dc:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   3d9e0:      	adrp	x0, 0x76000 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x534>
   3d9e4:      	ldr	x0, [x0, #3864]
   3d9e8:      	ldr	x2, [sp, #264]
   3d9ec:      	ldr	x1, [x0]
   3d9f0:      	subs	x2, x2, x1
   3d9f4:      	mov	x1, #0
   3d9f8:      	b.ne	0x3db88 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x5f8>
   3d9fc:      	ldp	x29, x30, [sp, #272]
   3da00:      	ldp	x19, x20, [sp, #288]
   3da04:      	ldp	x21, x22, [sp, #304]
   3da08:      	ldp	x23, x24, [sp, #320]
   3da0c:      	ldp	x25, x26, [sp, #336]
   3da10:      	ldr	x27, [sp, #352]
   3da14:      	add	sp, sp, #368
   3da18:      	ret
   3da1c:      	add	x19, x19, #40
   3da20:      	cmp	x20, x19
   3da24:      	b.ne	0x3d9a0 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x410>
   3da28:      	ldr	x20, [sp, #48]
   3da2c:      	b	0x3d9cc <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x43c>
   3da30:      	add	x19, x19, #40
   3da34:      	cmp	x20, x19
   3da38:      	b.ne	0x3d940 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x3b0>
   3da3c:      	ldr	x20, [sp, #112]
   3da40:      	b	0x3d96c <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x3dc>
   3da44:      	add	x19, x19, #40
   3da48:      	cmp	x20, x19
   3da4c:      	b.ne	0x3d8e0 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x350>
   3da50:      	ldr	x20, [sp, #176]
   3da54:      	b	0x3d90c <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x37c>
   3da58:      	str	x0, [sp, #112]
   3da5c:      	cbz	x21, 0x3db00 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x570>
   3da60:      	add	x20, x21, #8
   3da64:      	ldr	w19, [x20]
   3da68:      	cbz	w19, 0x3db00 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x570>
   3da6c:      	add	w1, w19, #1
   3da70:      	mov	w0, w19
   3da74:      	mov	x2, x20
   3da78:      	bl	0x4e320 <__aarch64_cas4_acq_rel>
   3da7c:      	cmp	w0, w19
   3da80:      	mov	w19, w0
   3da84:      	b.ne	0x3da68 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x4d8>
   3da88:      	ldr	w0, [x20]
   3da8c:      	cbz	w0, 0x3db04 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x574>
   3da90:      	ldr	x0, [x24, #120]
   3da94:      	cbz	x0, 0x3db04 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x574>
   3da98:      	ldr	x4, [sp, #112]
   3da9c:      	cbz	x4, 0x3dc7c <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x6ec>
   3daa0:      	ldr	x1, [x24, #136]
   3daa4:      	add	x19, sp, #176
   3daa8:      	add	x3, x24, #482
   3daac:      	mov	x2, x19
   3dab0:      	str	xzr, [sp, #112]
   3dab4:      	str	x4, [sp, #176]
   3dab8:      	bl	0x3b220 <void rclcpp::experimental::IntraProcessManager::do_intra_process_publish<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void>, std::default_delete<std_msgs::msg::Float32MultiArray_<std::allocator<void> > > >(unsigned long, std::unique_ptr<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Float32MultiArray_<std::allocator<void> > > >, rclcpp::allocator::AllocRebind<std_msgs::msg::Float32MultiArray_<std::allocator<void> > >::allocator_type&)>
   3dabc:      	mov	x0, x19
   3dac0:      	bl	0x34530 <std::unique_ptr<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Float32MultiArray_<std::allocator<void> > > >::~unique_ptr()>
   3dac4:      	mov	x0, x21
   3dac8:      	add	x20, sp, #112
   3dacc:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   3dad0:      	mov	x0, x20
   3dad4:      	bl	0x34530 <std::unique_ptr<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Float32MultiArray_<std::allocator<void> > > >::~unique_ptr()>
   3dad8:      	b	0x3daec <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x55c>
   3dadc:      	mov	x1, x22
   3dae0:      	mov	x0, x24
   3dae4:      	bl	0x34420 <rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> >::do_inter_process_publish(std_msgs::msg::Float32MultiArray_<std::allocator<void> > const&)>
   3dae8:      	add	x20, sp, #112
   3daec:      	add	x0, sp, #32
   3daf0:      	bl	0x34530 <std::unique_ptr<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Float32MultiArray_<std::allocator<void> > > >::~unique_ptr()>
   3daf4:      	add	x0, sp, #24
   3daf8:      	bl	0x34530 <std::unique_ptr<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Float32MultiArray_<std::allocator<void> > > >::~unique_ptr()>
   3dafc:      	b	0x3d844 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x2b4>
   3db00:      	mov	x21, #0
   3db04:      	mov	x0, #16
   3db08:      	bl	0x14ce0 <$x+0x3e0>    ; __cxa_allocate_exception@CXXABI_1.3
   3db0c:      	adrp	x1, 0x4f000 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x5c4>
   3db10:      	mov	x20, x0
   3db14:      	add	x1, x1, #544    ; 0x4f220 "intra process publish called after destruction of intra process manager"
   3db18:      	bl	0x14bb0 <$x+0x2b0>    ; std::runtime_error::runtime_error(char const*)@GLIBCXX_3.4.21
   3db1c:      	adrp	x2, 0x76000 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x670>
   3db20:      	adrp	x1, 0x76000 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x674>
   3db24:      	mov	x0, x20
   3db28:      	ldr	x2, [x2, #3936]
   3db2c:      	ldr	x1, [x1, #4072]
   3db30:      	bl	0x15680 <$x+0xd80>    ; __cxa_throw@CXXABI_1.3
   3db34:      	mov	x21, #0
   3db38:      	mov	x0, #16
   3db3c:      	bl	0x14ce0 <$x+0x3e0>    ; __cxa_allocate_exception@CXXABI_1.3
   3db40:      	adrp	x1, 0x4f000 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x5f8>
   3db44:      	mov	x20, x0
   3db48:      	add	x1, x1, #544    ; 0x4f220 "intra process publish called after destruction of intra process manager"
   3db4c:      	bl	0x14bb0 <$x+0x2b0>    ; std::runtime_error::runtime_error(char const*)@GLIBCXX_3.4.21
   3db50:      	adrp	x2, 0x76000 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x6a4>
   3db54:      	adrp	x1, 0x76000 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x6a8>
   3db58:      	mov	x0, x20
   3db5c:      	ldr	x2, [x2, #3936]
   3db60:      	ldr	x1, [x1, #4072]
   3db64:      	bl	0x15680 <$x+0xd80>    ; __cxa_throw@CXXABI_1.3
   3db68:      	fmov	x20, d1
   3db6c:      	b	0x3d6dc <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x14c>
   3db70:      	tbz	x20, #63, 0x3db80 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x5f0>
   3db74:      	bl	0x14f30 <$x+0x630>    ; std::__throw_bad_array_new_length()@GLIBCXX_3.4.29
   3db78:      	tbz	x20, #63, 0x3db84 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x5f4>
   3db7c:      	bl	0x14f30 <$x+0x630>    ; std::__throw_bad_array_new_length()@GLIBCXX_3.4.29
   3db80:      	bl	0x14b70 <$x+0x270>    ; std::__throw_bad_alloc()@GLIBCXX_3.4
   3db84:      	bl	0x14b70 <$x+0x270>    ; std::__throw_bad_alloc()@GLIBCXX_3.4
   3db88:      	bl	0x14b20 <$x+0x220>    ; __stack_chk_fail@GLIBC_2.17
   3db8c:      	mov	x19, x0
   3db90:      	mov	x0, x22
   3db94:      	bl	0x2a7a0 <std::vector<std_msgs::msg::MultiArrayDimension_<std::allocator<void> >, std::allocator<std_msgs::msg::MultiArrayDimension_<std::allocator<void> > > >::~vector()>
   3db98:      	ldr	x0, [sp, #80]
   3db9c:      	ldr	x1, [sp, #96]
   3dba0:      	sub	x1, x1, x0
   3dba4:      	cbz	x0, 0x3dbac <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x61c>
   3dba8:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   3dbac:      	ldp	x20, x21, [sp, #48]
   3dbb0:      	cmp	x21, x20
   3dbb4:      	b.eq	0x3dcac <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x71c>
   3dbb8:      	mov	x1, x20
   3dbbc:      	ldr	x0, [x1], #16
   3dbc0:      	cmp	x0, x1
   3dbc4:      	b.eq	0x3dbd4 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x644>
   3dbc8:      	ldr	x1, [x20, #16]
   3dbcc:      	add	x1, x1, #1    ; 0x76001 .data.rel.ro
   3dbd0:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   3dbd4:      	add	x20, x20, #40
   3dbd8:      	b	0x3dbb0 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x620>
   3dbdc:      	bl	0x14bf0 <$x+0x2f0>    ; __cxa_begin_catch@CXXABI_1.3
   3dbe0:      	ldr	x0, [sp, #8]
   3dbe4:      	mov	x1, x20
   3dbe8:      	bl	0x35210 <void std::_Destroy_aux<false>::__destroy<std_msgs::msg::MultiArrayDimension_<std::allocator<void> >*>(std_msgs::msg::MultiArrayDimension_<std::allocator<void> >*, std_msgs::msg::MultiArrayDimension_<std::allocator<void> >*)>
   3dbec:      	bl	0x154a0 <$x+0xba0>    ; __cxa_rethrow@CXXABI_1.3
   3dbf0:      	mov	x19, x0
   3dbf4:      	add	x0, sp, #32
   3dbf8:      	bl	0x34530 <std::unique_ptr<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Float32MultiArray_<std::allocator<void> > > >::~unique_ptr()>
   3dbfc:      	add	x0, sp, #24
   3dc00:      	bl	0x34530 <std::unique_ptr<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Float32MultiArray_<std::allocator<void> > > >::~unique_ptr()>
   3dc04:      	b	0x3db98 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x608>
   3dc08:      	mov	x19, x0
   3dc0c:      	bl	0x155f0 <$x+0xcf0>    ; __cxa_end_catch@CXXABI_1.3
   3dc10:      	ldr	x0, [x22]
   3dc14:      	ldr	x1, [x22, #16]
   3dc18:      	sub	x1, x1, x0
   3dc1c:      	cbz	x0, 0x3db98 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x608>
   3dc20:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   3dc24:      	b	0x3db98 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x608>
   3dc28:      	mov	x19, x0
   3dc2c:      	cbz	x21, 0x3dc38 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x6a8>
   3dc30:      	mov	x0, x21
   3dc34:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   3dc38:      	add	x0, sp, #40
   3dc3c:      	bl	0x34530 <std::unique_ptr<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Float32MultiArray_<std::allocator<void> > > >::~unique_ptr()>
   3dc40:      	b	0x3dbf4 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x664>
   3dc44:      	mov	x19, x0
   3dc48:      	mov	x0, x20
   3dc4c:      	bl	0x14e60 <$x+0x560>    ; __cxa_free_exception@CXXABI_1.3
   3dc50:      	cbnz	x21, 0x3dc30 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x6a0>
   3dc54:      	b	0x3dc38 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x6a8>
   3dc58:      	mov	x1, x0
   3dc5c:      	mov	x0, x19
   3dc60:      	mov	x19, x1
   3dc64:      	bl	0x34530 <std::unique_ptr<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Float32MultiArray_<std::allocator<void> > > >::~unique_ptr()>
   3dc68:      	mov	x0, x21
   3dc6c:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   3dc70:      	add	x0, sp, #112
   3dc74:      	bl	0x34530 <std::unique_ptr<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Float32MultiArray_<std::allocator<void> > > >::~unique_ptr()>
   3dc78:      	b	0x3dbf4 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x664>
   3dc7c:      	mov	x0, #16
   3dc80:      	bl	0x14ce0 <$x+0x3e0>    ; __cxa_allocate_exception@CXXABI_1.3
   3dc84:      	adrp	x1, 0x4f000 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x73c>
   3dc88:      	mov	x20, x0
   3dc8c:      	add	x1, x1, #616    ; 0x4f268 "cannot publish msg which is a null pointer"
   3dc90:      	bl	0x14bb0 <$x+0x2b0>    ; std::runtime_error::runtime_error(char const*)@GLIBCXX_3.4.21
   3dc94:      	adrp	x2, 0x76000 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x7e8>
   3dc98:      	adrp	x1, 0x76000 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x7ec>
   3dc9c:      	mov	x0, x20
   3dca0:      	ldr	x2, [x2, #3936]
   3dca4:      	ldr	x1, [x1, #4072]
   3dca8:      	bl	0x15680 <$x+0xd80>    ; __cxa_throw@CXXABI_1.3
   3dcac:      	ldr	x0, [sp, #48]
   3dcb0:      	ldr	x1, [sp, #64]
   3dcb4:      	sub	x1, x1, x0
   3dcb8:      	cbz	x0, 0x3dcc0 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x730>
   3dcbc:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   3dcc0:      	mov	x0, x19
   3dcc4:      	bl	0x156e0 <$x+0xde0>    ; _Unwind_Resume@GCC_3.0
   3dcc8:      	mov	x19, x0
   3dccc:      	b	0x3dc68 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x6d8>
   3dcd0:      	mov	x19, x0
   3dcd4:      	mov	x0, x20
   3dcd8:      	bl	0x14e60 <$x+0x560>    ; __cxa_free_exception@CXXABI_1.3
   3dcdc:      	b	0x3dc68 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x6d8>
   3dce0:      	mov	x19, x0
   3dce4:      	cbnz	x21, 0x3dc68 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x6d8>
   3dce8:      	b	0x3dc70 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x6e0>
   3dcec:      	mov	x19, x0
   3dcf0:      	mov	x0, x20
   3dcf4:      	bl	0x14e60 <$x+0x560>    ; __cxa_free_exception@CXXABI_1.3
   3dcf8:      	cbnz	x21, 0x3dc68 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x6d8>
   3dcfc:      	b	0x3dc70 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x6e0>
   3dd00:      	mov	x1, x0
   3dd04:      	mov	x0, x19
   3dd08:      	mov	x19, x1
   3dd0c:      	bl	0x28d50 <std_msgs::msg::Int32MultiArray_<std::allocator<void> >::~Int32MultiArray_()>
   3dd10:      	mov	x0, x20
   3dd14:      	bl	0x28d50 <std_msgs::msg::Int32MultiArray_<std::allocator<void> >::~Int32MultiArray_()>
   3dd18:      	b	0x3db98 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x608>
   3dd1c:      	mov	x19, x0
   3dd20:      	b	0x3db98 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x608>
   3dd24:      	mov	x19, x0
   3dd28:      	b	0x3dd10 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x780>
   3dd2c:      	ldr	x1, [sp, #184]
   3dd30:      	mov	x19, x0
   3dd34:      	cbz	x1, 0x3dbf4 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x664>
   3dd38:      	mov	x0, x1
   3dd3c:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   3dd40:      	b	0x3dbf4 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x664>
   3dd44:      	mov	x19, x0
   3dd48:      	mov	x0, x20
   3dd4c:      	bl	0x34530 <std::unique_ptr<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Float32MultiArray_<std::allocator<void> > > >::~unique_ptr()>
   3dd50:      	b	0x3dc30 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x6a0>
   3dd54:      	mov	x0, #16
   3dd58:      	bl	0x14ce0 <$x+0x3e0>    ; __cxa_allocate_exception@CXXABI_1.3
   3dd5c:      	adrp	x1, 0x4f000 <rclcpp::GenericTimer<ZyGripperNode::ZyGripperNode()::'lambda3'(), (void*)0>::execute_callback()+0x4>
   3dd60:      	mov	x20, x0
   3dd64:      	add	x1, x1, #616    ; 0x4f268 "cannot publish msg which is a null pointer"
   3dd68:      	bl	0x14bb0 <$x+0x2b0>    ; std::runtime_error::runtime_error(char const*)@GLIBCXX_3.4.21
   3dd6c:      	adrp	x2, 0x76000 <std::_Hashtable<std::type_index, std::pair<std::type_index const, std::shared_ptr<void> >, std::allocator<std::pair<std::type_index const, std::shared_ptr<void> > >, std::__detail::_Select1st, std::equal_to<std::type_index>, std::hash<std::type_index>, std::__detail::_Mod_range_hashing, std::__detail::_Default_ranged_hash, std::__detail::_Prime_rehash_policy, std::__detail::_Hashtable_traits<false, false, true> >::_M_rehash(unsigned long, unsigned long const&)+0x50>
   3dd70:      	adrp	x1, 0x76000 <std::_Hashtable<std::type_index, std::pair<std::type_index const, std::shared_ptr<void> >, std::allocator<std::pair<std::type_index const, std::shared_ptr<void> > >, std::__detail::_Select1st, std::equal_to<std::type_index>, std::hash<std::type_index>, std::__detail::_Mod_range_hashing, std::__detail::_Default_ranged_hash, std::__detail::_Prime_rehash_policy, std::__detail::_Hashtable_traits<false, false, true> >::_M_rehash(unsigned long, unsigned long const&)+0x54>
   3dd74:      	mov	x0, x20
   3dd78:      	ldr	x2, [x2, #3936]
   3dd7c:      	ldr	x1, [x1, #4072]
   3dd80:      	bl	0x15680 <$x+0xd80>    ; __cxa_throw@CXXABI_1.3
   3dd84:      	mov	x19, x0
   3dd88:      	b	0x3dc30 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x6a0>
   3dd8c:      	mov	x19, x0
   3dd90:      	mov	x0, x20
   3dd94:      	bl	0x14e60 <$x+0x560>    ; __cxa_free_exception@CXXABI_1.3
   3dd98:      	b	0x3dc30 <ZyGripperNode::publish_motor(zy_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x6a0>
   3dd9c:      	nop
