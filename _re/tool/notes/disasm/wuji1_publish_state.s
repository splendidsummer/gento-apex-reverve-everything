   2b180:      	sub	sp, sp, #144
   2b184:      	adrp	x1, 0xbe000 <wujihand_driver::WujiHandDriverNode::publish_state()+0x250>
   2b188:      	stp	x29, x30, [sp, #80]
   2b18c:      	add	x29, sp, #80
   2b190:      	ldr	x1, [x1, #3856]
   2b194:      	stp	x19, x20, [sp, #96]
   2b198:      	ldrb	w2, [x0, #2584]
   2b19c:      	str	x23, [sp, #128]
   2b1a0:      	ldr	x3, [x1]
   2b1a4:      	str	x3, [sp, #72]
   2b1a8:      	mov	x3, #0
   2b1ac:      	cbz	w2, 0x2b358 <wujihand_driver::WujiHandDriverNode::publish_state()+0x1d8>
   2b1b0:      	ldr	x1, [x0, #904]
   2b1b4:      	stp	x21, x22, [sp, #112]
   2b1b8:      	mov	x21, x0
   2b1bc:      	cbz	x1, 0x2b388 <wujihand_driver::WujiHandDriverNode::publish_state()+0x208>
   2b1c0:      	add	x22, sp, #48
   2b1c4:      	mov	x8, x22
   2b1c8:      	bl	0x1da70 <$x+0xe90>    ; rclcpp::Node::now() const
   2b1cc:      	mov	x0, x21
   2b1d0:      	bl	0x21c54 <wujihand_driver::WujiHandDriverNode::update_home()>
   2b1d4:      	ldr	x0, [x21, #904]
   2b1d8:      	ldr	x1, [x0]
   2b1dc:      	ldr	x1, [x1, #16]
   2b1e0:      	blr	x1
   2b1e4:      	ldr	x1, [x21, #904]
   2b1e8:      	mov	x19, x0
   2b1ec:      	mov	x0, x1
   2b1f0:      	ldr	x1, [x1]
   2b1f4:      	ldr	x1, [x1, #24]
   2b1f8:      	blr	x1
   2b1fc:      	mov	x20, x0
   2b200:      	mov	x0, x22
   2b204:      	bl	0x1d150 <$x+0x570>    ; rclcpp::Time::operator builtin_interfaces::msg::Time_<std::allocator<void> >() const
   2b208:      	add	x4, x21, #2840    ; 0x84b18 "/statistics"
   2b20c:      	add	x7, x21, #2888    ; 0x84b48 " caught "
   2b210:      	add	x6, x21, #1784    ; 0x846f8 .rodata
   2b214:      	mov	x1, #32
   2b218:      	mov	x8, #0
   2b21c:      	str	x0, [x21, #2776]
   2b220:      	lsl	x2, x8, #3
   2b224:      	add	x0, x19, x2
   2b228:      	ldar	x3, [x0]
   2b22c:      	ldr	x0, [x4]
   2b230:      	str	x3, [x0, x2]
   2b234:      	add	x0, x20, x2
   2b238:      	ldar	x3, [x0]
   2b23c:      	fmov	d0, x3
   2b240:      	ldr	x5, [x7]
   2b244:      	ldr	x3, [x4]
   2b248:      	str	d0, [x5, x2]
   2b24c:      	ldr	d0, [x3, x2]
   2b250:      	str	d0, [x6, x2]
   2b254:      	add	x2, x2, #8    ; 0xbe008 .data.rel.ro
   2b258:      	cmp	x1, x2
   2b25c:      	b.ne	0x2b224 <wujihand_driver::WujiHandDriverNode::publish_state()+0xa4>
   2b260:      	add	x8, x8, #4
   2b264:      	add	x1, x1, #32    ; 0xbe020 .data.rel.ro
   2b268:      	cmp	x8, #20
   2b26c:      	b.ne	0x2b220 <wujihand_driver::WujiHandDriverNode::publish_state()+0xa0>
   2b270:      	ldr	x19, [x21, #912]
   2b274:      	add	x21, x21, #2776    ; 0x84ad8 "unknown value for policy kind {"
   2b278:      	ldrb	w0, [x19, #112]
   2b27c:      	cbz	w0, 0x2b390 <wujihand_driver::WujiHandDriverNode::publish_state()+0x210>
   2b280:      	mov	x0, #136
   2b284:      	bl	0x1d500 <$x+0x920>    ; operator new(unsigned long)@GLIBCXX_3.4
   2b288:      	mov	x1, x21
   2b28c:      	mov	x20, x0
   2b290:      	bl	0x5e420 <sensor_msgs::msg::JointState_<std::allocator<void> >::JointState_(sensor_msgs::msg::JointState_<std::allocator<void> > const&)>
   2b294:      	ldrb	w0, [x19, #112]
   2b298:      	stp	xzr, x20, [sp]
   2b29c:      	cbz	w0, 0x2b330 <wujihand_driver::WujiHandDriverNode::publish_state()+0x1b0>
   2b2a0:      	mov	x0, x19
   2b2a4:      	bl	0x1d590 <$x+0x9b0>    ; rclcpp::PublisherBase::get_subscription_count() const
   2b2a8:      	mov	x21, x0
   2b2ac:      	mov	x0, x19
   2b2b0:      	bl	0x1cff0 <$x+0x410>    ; rclcpp::PublisherBase::get_intra_process_subscription_count() const
   2b2b4:      	cmp	x21, x0
   2b2b8:      	ldr	x0, [sp, #8]
   2b2bc:      	ldr	x20, [x19, #128]
   2b2c0:      	str	xzr, [sp, #8]
   2b2c4:      	b.ls	0x2b3a0 <wujihand_driver::WujiHandDriverNode::publish_state()+0x220>
   2b2c8:      	str	x0, [sp, #16]
   2b2cc:      	cbz	x20, 0x2b408 <wujihand_driver::WujiHandDriverNode::publish_state()+0x288>
   2b2d0:      	add	x23, x20, #8    ; 0x85008 ": "
   2b2d4:      	ldr	w21, [x23]
   2b2d8:      	cbz	w21, 0x2b408 <wujihand_driver::WujiHandDriverNode::publish_state()+0x288>
   2b2dc:      	add	w1, w21, #1
   2b2e0:      	mov	w0, w21
   2b2e4:      	mov	x2, x23
   2b2e8:      	bl	0x82d90 <__aarch64_cas4_acq_rel>
   2b2ec:      	cmp	w0, w21
   2b2f0:      	mov	w21, w0
   2b2f4:      	b.ne	0x2b2d8 <wujihand_driver::WujiHandDriverNode::publish_state()+0x158>
   2b2f8:      	ldr	w0, [x23]
   2b2fc:      	cbnz	w0, 0x2b45c <wujihand_driver::WujiHandDriverNode::publish_state()+0x2dc>
   2b300:      	mov	x0, #16
   2b304:      	bl	0x1d050 <$x+0x470>    ; __cxa_allocate_exception@CXXABI_1.3
   2b308:      	adrp	x1, 0x85000 <wujihand_driver::WujiHandDriverNode::publish_state()+0x2f0>
   2b30c:      	mov	x21, x0
   2b310:      	add	x1, x1, #1032    ; 0x85408 "intra process publish called after destruction of intra process manager"
   2b314:      	bl	0x1ceb0 <$x+0x2d0>    ; std::runtime_error::runtime_error(char const*)@GLIBCXX_3.4.21
   2b318:      	adrp	x2, 0xbe000 <wujihand_driver::WujiHandDriverNode::publish_state()+0x3e4>
   2b31c:      	adrp	x1, 0xbe000 <wujihand_driver::WujiHandDriverNode::publish_state()+0x3e8>
   2b320:      	mov	x0, x21
   2b324:      	ldr	x2, [x2, #3936]
   2b328:      	ldr	x1, [x1, #4072]
   2b32c:      	bl	0x1db50 <$x+0xf70>    ; __cxa_throw@CXXABI_1.3
   2b330:      	mov	x1, x20
   2b334:      	mov	x0, x19
   2b338:      	bl	0x563e0 <rclcpp::Publisher<sensor_msgs::msg::JointState_<std::allocator<void> >, std::allocator<void> >::do_inter_process_publish(sensor_msgs::msg::JointState_<std::allocator<void> > const&)>
   2b33c:      	add	x0, sp, #8
   2b340:      	bl	0x564f0 <std::unique_ptr<sensor_msgs::msg::JointState_<std::allocator<void> >, std::default_delete<sensor_msgs::msg::JointState_<std::allocator<void> > > >::~unique_ptr()>
   2b344:      	mov	x0, sp
   2b348:      	bl	0x564f0 <std::unique_ptr<sensor_msgs::msg::JointState_<std::allocator<void> >, std::default_delete<sensor_msgs::msg::JointState_<std::allocator<void> > > >::~unique_ptr()>
   2b34c:      	mov	x0, x22
   2b350:      	bl	0x1d570 <$x+0x990>    ; rclcpp::Time::~Time()
   2b354:      	ldp	x21, x22, [sp, #112]
   2b358:      	adrp	x0, 0xbe000 <wujihand_driver::WujiHandDriverNode::publish_state()+0x424>
   2b35c:      	ldr	x0, [x0, #3856]
   2b360:      	ldr	x2, [sp, #72]
   2b364:      	ldr	x1, [x0]
   2b368:      	subs	x2, x2, x1
   2b36c:      	mov	x1, #0
   2b370:      	b.ne	0x2b4bc <wujihand_driver::WujiHandDriverNode::publish_state()+0x33c>
   2b374:      	ldp	x29, x30, [sp, #80]
   2b378:      	ldp	x19, x20, [sp, #96]
   2b37c:      	ldr	x23, [sp, #128]
   2b380:      	add	sp, sp, #144
   2b384:      	ret
   2b388:      	ldp	x21, x22, [sp, #112]
   2b38c:      	b	0x2b358 <wujihand_driver::WujiHandDriverNode::publish_state()+0x1d8>
   2b390:      	mov	x1, x21
   2b394:      	mov	x0, x19
   2b398:      	bl	0x563e0 <rclcpp::Publisher<sensor_msgs::msg::JointState_<std::allocator<void> >, std::allocator<void> >::do_inter_process_publish(sensor_msgs::msg::JointState_<std::allocator<void> > const&)>
   2b39c:      	b	0x2b34c <wujihand_driver::WujiHandDriverNode::publish_state()+0x1cc>
   2b3a0:      	str	x0, [sp, #24]
   2b3a4:      	cbz	x20, 0x2b410 <wujihand_driver::WujiHandDriverNode::publish_state()+0x290>
   2b3a8:      	add	x23, x20, #8    ; 0x85008 ": "
   2b3ac:      	ldr	w21, [x23]
   2b3b0:      	cbz	w21, 0x2b410 <wujihand_driver::WujiHandDriverNode::publish_state()+0x290>
   2b3b4:      	add	w1, w21, #1
   2b3b8:      	mov	w0, w21
   2b3bc:      	mov	x2, x23
   2b3c0:      	bl	0x82d90 <__aarch64_cas4_acq_rel>
   2b3c4:      	cmp	w0, w21
   2b3c8:      	mov	w21, w0
   2b3cc:      	b.ne	0x2b3b0 <wujihand_driver::WujiHandDriverNode::publish_state()+0x230>
   2b3d0:      	ldr	w0, [x23]
   2b3d4:      	cbnz	w0, 0x2b418 <wujihand_driver::WujiHandDriverNode::publish_state()+0x298>
   2b3d8:      	mov	x0, #16
   2b3dc:      	bl	0x1d050 <$x+0x470>    ; __cxa_allocate_exception@CXXABI_1.3
   2b3e0:      	adrp	x1, 0x85000 <wujihand_driver::WujiHandDriverNode::publish_state()+0x3c8>
   2b3e4:      	mov	x21, x0
   2b3e8:      	add	x1, x1, #1032    ; 0x85408 "intra process publish called after destruction of intra process manager"
   2b3ec:      	bl	0x1ceb0 <$x+0x2d0>    ; std::runtime_error::runtime_error(char const*)@GLIBCXX_3.4.21
   2b3f0:      	adrp	x2, 0xbe000 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x1c>
   2b3f4:      	adrp	x1, 0xbe000 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x20>
   2b3f8:      	mov	x0, x21
   2b3fc:      	ldr	x2, [x2, #3936]
   2b400:      	ldr	x1, [x1, #4072]
   2b404:      	bl	0x1db50 <$x+0xf70>    ; __cxa_throw@CXXABI_1.3
   2b408:      	mov	x20, #0
   2b40c:      	b	0x2b300 <wujihand_driver::WujiHandDriverNode::publish_state()+0x180>
   2b410:      	mov	x20, #0
   2b414:      	b	0x2b3d8 <wujihand_driver::WujiHandDriverNode::publish_state()+0x258>
   2b418:      	ldr	x0, [x19, #120]
   2b41c:      	cbz	x0, 0x2b3d8 <wujihand_driver::WujiHandDriverNode::publish_state()+0x258>
   2b420:      	ldr	x4, [sp, #24]
   2b424:      	cbz	x4, 0x2b54c <wujihand_driver::WujiHandDriverNode::publish_state()+0x3cc>
   2b428:      	ldr	x1, [x19, #136]
   2b42c:      	add	x21, sp, #32
   2b430:      	add	x3, x19, #482    ; 0x841e2 "cutils|/src/Apex_Tools/native_ws/src/wujihand_driver/src/wujihand_driver_node.cpp:265] error initializing logging: "
   2b434:      	mov	x2, x21
   2b438:      	stp	xzr, x4, [sp, #24]
   2b43c:      	bl	0x66070 <void rclcpp::experimental::IntraProcessManager::do_intra_process_publish<sensor_msgs::msg::JointState_<std::allocator<void> >, sensor_msgs::msg::JointState_<std::allocator<void> >, std::allocator<void>, std::default_delete<sensor_msgs::msg::JointState_<std::allocator<void> > > >(unsigned long, std::unique_ptr<sensor_msgs::msg::JointState_<std::allocator<void> >, std::default_delete<sensor_msgs::msg::JointState_<std::allocator<void> > > >, rclcpp::allocator::AllocRebind<sensor_msgs::msg::JointState_<std::allocator<void> > >::allocator_type&)>
   2b440:      	mov	x0, x21
   2b444:      	bl	0x564f0 <std::unique_ptr<sensor_msgs::msg::JointState_<std::allocator<void> >, std::default_delete<sensor_msgs::msg::JointState_<std::allocator<void> > > >::~unique_ptr()>
   2b448:      	mov	x0, x20
   2b44c:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2b450:      	add	x0, sp, #24
   2b454:      	bl	0x564f0 <std::unique_ptr<sensor_msgs::msg::JointState_<std::allocator<void> >, std::default_delete<sensor_msgs::msg::JointState_<std::allocator<void> > > >::~unique_ptr()>
   2b458:      	b	0x2b33c <wujihand_driver::WujiHandDriverNode::publish_state()+0x1bc>
   2b45c:      	ldr	x0, [x19, #120]
   2b460:      	cbz	x0, 0x2b300 <wujihand_driver::WujiHandDriverNode::publish_state()+0x180>
   2b464:      	ldr	x4, [sp, #16]
   2b468:      	cbz	x4, 0x2b5d0 <wujihand_driver::WujiHandDriverNode::publish_state()+0x450>
   2b46c:      	ldr	x1, [x19, #136]
   2b470:      	add	x21, sp, #24
   2b474:      	mov	x2, x21
   2b478:      	add	x8, sp, #32
   2b47c:      	add	x3, x19, #482    ; 0x841e2 "cutils|/src/Apex_Tools/native_ws/src/wujihand_driver/src/wujihand_driver_node.cpp:265] error initializing logging: "
   2b480:      	stp	xzr, x4, [sp, #16]
   2b484:      	bl	0x65b40 <std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > const> rclcpp::experimental::IntraProcessManager::do_intra_process_publish_and_return_shared<sensor_msgs::msg::JointState_<std::allocator<void> >, sensor_msgs::msg::JointState_<std::allocator<void> >, std::allocator<void>, std::default_delete<sensor_msgs::msg::JointState_<std::allocator<void> > > >(unsigned long, std::unique_ptr<sensor_msgs::msg::JointState_<std::allocator<void> >, std::default_delete<sensor_msgs::msg::JointState_<std::allocator<void> > > >, rclcpp::allocator::AllocRebind<sensor_msgs::msg::JointState_<std::allocator<void> > >::allocator_type&)>
   2b488:      	mov	x0, x21
   2b48c:      	bl	0x564f0 <std::unique_ptr<sensor_msgs::msg::JointState_<std::allocator<void> >, std::default_delete<sensor_msgs::msg::JointState_<std::allocator<void> > > >::~unique_ptr()>
   2b490:      	mov	x0, x20
   2b494:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2b498:      	add	x0, sp, #16
   2b49c:      	bl	0x564f0 <std::unique_ptr<sensor_msgs::msg::JointState_<std::allocator<void> >, std::default_delete<sensor_msgs::msg::JointState_<std::allocator<void> > > >::~unique_ptr()>
   2b4a0:      	ldr	x1, [sp, #32]
   2b4a4:      	mov	x0, x19
   2b4a8:      	bl	0x563e0 <rclcpp::Publisher<sensor_msgs::msg::JointState_<std::allocator<void> >, std::allocator<void> >::do_inter_process_publish(sensor_msgs::msg::JointState_<std::allocator<void> > const&)>
   2b4ac:      	ldr	x0, [sp, #40]
   2b4b0:      	cbz	x0, 0x2b33c <wujihand_driver::WujiHandDriverNode::publish_state()+0x1bc>
   2b4b4:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2b4b8:      	b	0x2b33c <wujihand_driver::WujiHandDriverNode::publish_state()+0x1bc>
   2b4bc:      	stp	x21, x22, [sp, #112]
   2b4c0:      	bl	0x1ce20 <$x+0x240>    ; __stack_chk_fail@GLIBC_2.17
   2b4c4:      	mov	x19, x0
   2b4c8:      	mov	x0, x21
   2b4cc:      	bl	0x1d200 <$x+0x620>    ; __cxa_free_exception@CXXABI_1.3
   2b4d0:      	cbz	x20, 0x2b4dc <wujihand_driver::WujiHandDriverNode::publish_state()+0x35c>
   2b4d4:      	mov	x0, x20
   2b4d8:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2b4dc:      	add	x0, sp, #16
   2b4e0:      	bl	0x564f0 <std::unique_ptr<sensor_msgs::msg::JointState_<std::allocator<void> >, std::default_delete<sensor_msgs::msg::JointState_<std::allocator<void> > > >::~unique_ptr()>
   2b4e4:      	add	x0, sp, #8
   2b4e8:      	bl	0x564f0 <std::unique_ptr<sensor_msgs::msg::JointState_<std::allocator<void> >, std::default_delete<sensor_msgs::msg::JointState_<std::allocator<void> > > >::~unique_ptr()>
   2b4ec:      	mov	x0, sp
   2b4f0:      	bl	0x564f0 <std::unique_ptr<sensor_msgs::msg::JointState_<std::allocator<void> >, std::default_delete<sensor_msgs::msg::JointState_<std::allocator<void> > > >::~unique_ptr()>
   2b4f4:      	mov	x0, x22
   2b4f8:      	bl	0x1d570 <$x+0x990>    ; rclcpp::Time::~Time()
   2b4fc:      	mov	x0, x19
   2b500:      	bl	0x1dbe0 <$x+0x1000>    ; _Unwind_Resume@GCC_3.0
   2b504:      	mov	x19, x0
   2b508:      	b	0x2b4e4 <wujihand_driver::WujiHandDriverNode::publish_state()+0x364>
   2b50c:      	mov	x19, x0
   2b510:      	b	0x2b4f4 <wujihand_driver::WujiHandDriverNode::publish_state()+0x374>
   2b514:      	mov	x19, x0
   2b518:      	cbnz	x20, 0x2b538 <wujihand_driver::WujiHandDriverNode::publish_state()+0x3b8>
   2b51c:      	b	0x2b540 <wujihand_driver::WujiHandDriverNode::publish_state()+0x3c0>
   2b520:      	mov	x19, x0
   2b524:      	cbnz	x20, 0x2b4d4 <wujihand_driver::WujiHandDriverNode::publish_state()+0x354>
   2b528:      	b	0x2b4dc <wujihand_driver::WujiHandDriverNode::publish_state()+0x35c>
   2b52c:      	mov	x19, x0
   2b530:      	mov	x0, x21
   2b534:      	bl	0x564f0 <std::unique_ptr<sensor_msgs::msg::JointState_<std::allocator<void> >, std::default_delete<sensor_msgs::msg::JointState_<std::allocator<void> > > >::~unique_ptr()>
   2b538:      	mov	x0, x20
   2b53c:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2b540:      	add	x0, sp, #24
   2b544:      	bl	0x564f0 <std::unique_ptr<sensor_msgs::msg::JointState_<std::allocator<void> >, std::default_delete<sensor_msgs::msg::JointState_<std::allocator<void> > > >::~unique_ptr()>
   2b548:      	b	0x2b4e4 <wujihand_driver::WujiHandDriverNode::publish_state()+0x364>
   2b54c:      	mov	x0, #16
   2b550:      	bl	0x1d050 <$x+0x470>    ; __cxa_allocate_exception@CXXABI_1.3
   2b554:      	adrp	x1, 0x85000 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x9c>
   2b558:      	mov	x21, x0
   2b55c:      	add	x1, x1, #1104    ; 0x85450 "cannot publish msg which is a null pointer"
   2b560:      	bl	0x1ceb0 <$x+0x2d0>    ; std::runtime_error::runtime_error(char const*)@GLIBCXX_3.4.21
   2b564:      	adrp	x2, 0xbe000 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x190>
   2b568:      	adrp	x1, 0xbe000 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x194>
   2b56c:      	mov	x0, x21
   2b570:      	ldr	x2, [x2, #3936]
   2b574:      	ldr	x1, [x1, #4072]
   2b578:      	bl	0x1db50 <$x+0xf70>    ; __cxa_throw@CXXABI_1.3
   2b57c:      	mov	x19, x0
   2b580:      	mov	x0, x21
   2b584:      	bl	0x1d200 <$x+0x620>    ; __cxa_free_exception@CXXABI_1.3
   2b588:      	cbnz	x20, 0x2b538 <wujihand_driver::WujiHandDriverNode::publish_state()+0x3b8>
   2b58c:      	b	0x2b540 <wujihand_driver::WujiHandDriverNode::publish_state()+0x3c0>
   2b590:      	ldr	x1, [sp, #40]
   2b594:      	mov	x19, x0
   2b598:      	cbz	x1, 0x2b4e4 <wujihand_driver::WujiHandDriverNode::publish_state()+0x364>
   2b59c:      	mov	x0, x1
   2b5a0:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2b5a4:      	b	0x2b4e4 <wujihand_driver::WujiHandDriverNode::publish_state()+0x364>
   2b5a8:      	mov	x19, x0
   2b5ac:      	mov	x0, x21
   2b5b0:      	bl	0x564f0 <std::unique_ptr<sensor_msgs::msg::JointState_<std::allocator<void> >, std::default_delete<sensor_msgs::msg::JointState_<std::allocator<void> > > >::~unique_ptr()>
   2b5b4:      	b	0x2b4d4 <wujihand_driver::WujiHandDriverNode::publish_state()+0x354>
   2b5b8:      	mov	x19, x0
   2b5bc:      	b	0x2b538 <wujihand_driver::WujiHandDriverNode::publish_state()+0x3b8>
   2b5c0:      	mov	x19, x0
   2b5c4:      	mov	x0, x21
   2b5c8:      	bl	0x1d200 <$x+0x620>    ; __cxa_free_exception@CXXABI_1.3
   2b5cc:      	b	0x2b538 <wujihand_driver::WujiHandDriverNode::publish_state()+0x3b8>
   2b5d0:      	mov	x0, #16
   2b5d4:      	bl	0x1d050 <$x+0x470>    ; __cxa_allocate_exception@CXXABI_1.3
   2b5d8:      	adrp	x1, 0x85000 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x120>
   2b5dc:      	mov	x21, x0
   2b5e0:      	add	x1, x1, #1104    ; 0x85450 "cannot publish msg which is a null pointer"
   2b5e4:      	bl	0x1ceb0 <$x+0x2d0>    ; std::runtime_error::runtime_error(char const*)@GLIBCXX_3.4.21
   2b5e8:      	adrp	x2, 0xbe000 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x214>
   2b5ec:      	adrp	x1, 0xbe000 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x218>
   2b5f0:      	mov	x0, x21
   2b5f4:      	ldr	x2, [x2, #3936]
   2b5f8:      	ldr	x1, [x1, #4072]
   2b5fc:      	bl	0x1db50 <$x+0xf70>    ; __cxa_throw@CXXABI_1.3
   2b600:      	mov	x19, x0
   2b604:      	b	0x2b4d4 <wujihand_driver::WujiHandDriverNode::publish_state()+0x354>
   2b608:      	mov	x19, x0
   2b60c:      	mov	x0, x21
   2b610:      	bl	0x1d200 <$x+0x620>    ; __cxa_free_exception@CXXABI_1.3
   2b614:      	b	0x2b4d4 <wujihand_driver::WujiHandDriverNode::publish_state()+0x354>
   2b618:      	nop
   2b61c:      	nop

000000000002b620 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)>:
   2b620:      	stp	x29, x30, [sp, #-96]!
