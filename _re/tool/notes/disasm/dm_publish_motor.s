# DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) [clone .isra.0]

root/opt/kernelmind/apex_tool/install/lib/dm_gripper_py/dm_motor_test:	file format elf64-littleaarch64

Disassembly of section .text:

000000000003d120 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)>:
   3d120:	sub    sp, sp, #304
   3d124:	adrp   x3, 0x78000
   3d128:	movi   v3.4s, #0
   3d12c:	stp    x29, x30, [sp, #224]
   3d130:	add    x29, sp, #224
   3d134:	ldp    s0, s1, [x0]
   3d138:	stp    x21, x22, [sp, #256]
   3d13c:	mov    x21, x0
   3d140:	stp    x19, x20, [sp, #240]
   3d144:	mov    x20, x1
   3d148:	ldr    s4, [x0, #8]
   3d14c:	stp    x23, x24, [sp, #272]
   3d150:	mov    v0.s[1], v1.s[0]
   3d154:	str    x25, [sp, #288]
   3d158:	ldr    x3, [x3, #3864]	// GOT 0x78f18 -> __stack_chk_guard
   3d15c:	mov    x25, x2
   3d160:	ldr    b2, [x21, #13]
   3d164:	mov    v0.s[2], v4.s[0]
   3d168:	ldr    b1, [x21, #14]
   3d16c:	ldr    x0, [x3]
   3d170:	str    x0, [sp, #216]
   3d174:	mov    x0, #0
   3d178:	str    q3, [sp, #64]
   3d17c:	ucvtf  s2, s2
   3d180:	ucvtf  s1, s1
   3d184:	mov    x0, #20
   3d188:	stp    xzr, xzr, [sp, #80]
   3d18c:	mov    v0.s[3], v2.s[0]
   3d190:	str    q3, [sp, #96]
   3d194:	str    xzr, [sp, #112]
   3d198:	str    s1, [sp, #208]
   3d19c:	str    q0, [sp, #192]
   3d1a0:	bl     0x15120 <operator new(unsigned long)@plt>
   3d1a4:	mov    x19, x0
   3d1a8:	ldp    x2, x3, [sp, #192]
   3d1ac:	stp    x2, x3, [x0]
   3d1b0:	ldr    w1, [sp, #208]
   3d1b4:	ldr    x0, [sp, #96]
   3d1b8:	str    w1, [x19, #16]
   3d1bc:	cbz    x0, 0x3d1cc <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0xac>
   3d1c0:	ldr    x1, [sp, #112]
   3d1c4:	sub    x1, x1, x0
   3d1c8:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   3d1cc:	ldr    x24, [x20]
   3d1d0:	add    x0, x19, #20
   3d1d4:	stp    x19, x0, [sp, #96]
   3d1d8:	ldrb   w1, [x24, #112]
   3d1dc:	str    x0, [sp, #112]
   3d1e0:	cbz    w1, 0x3d3d0 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x2b0>
   3d1e4:	mov    x0, #56
   3d1e8:	bl     0x15120 <operator new(unsigned long)@plt>
   3d1ec:	ldp    x19, x22, [sp, #64]
   3d1f0:	stp    xzr, xzr, [x0]
   3d1f4:	mov    x23, x0
   3d1f8:	str    xzr, [x0, #16]
   3d1fc:	subs   x20, x22, x19
   3d200:	b.eq   0x3d3c8 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x2a8>
   3d204:	mov    x0, #9223372036854775800
   3d208:	cmp    x20, x0
   3d20c:	b.hi   0x3d964 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x844>
   3d210:	mov    x0, x20
   3d214:	bl     0x15120 <operator new(unsigned long)@plt>
   3d218:	ldp    x19, x22, [sp, #64]
   3d21c:	str    x0, [sp, #8]
   3d220:	ldr    d1, [sp, #8]
   3d224:	dup    v0.2d, v1.d[0]
   3d228:	fmov   x0, d1
   3d22c:	str    q0, [x23]
   3d230:	add    x20, x0, x20
   3d234:	str    x20, [x23, #16]
   3d238:	cmp    x19, x22
   3d23c:	b.eq   0x3d954 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x834>
   3d240:	fmov   x20, d1
   3d244:	nop    
   3d248:	add    x0, x20, #16
   3d24c:	ldr    x2, [x19, #8]
   3d250:	str    x0, [x20]
   3d254:	mov    x0, x20
   3d258:	ldr    x1, [x19]
   3d25c:	add    x2, x1, x2
   3d260:	bl     0x16f20 <void std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_construct<char*>(char*, char*, std::forward_iterator_tag) (.constprop.0)>
   3d264:	ldr    d0, [x19, #32]
   3d268:	add    x19, x19, #40
   3d26c:	add    x20, x20, #40
   3d270:	stur   d0, [x20, #-8]
   3d274:	cmp    x22, x19
   3d278:	b.ne   0x3d248 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x128>
   3d27c:	mov    x19, x23
   3d280:	ldr    w0, [sp, #88]
   3d284:	str    x20, [x23, #8]
   3d288:	mov    x22, #0
   3d28c:	str    w0, [x23, #24]
   3d290:	mov    x3, #0
   3d294:	stp    xzr, xzr, [x19, #32]!
   3d298:	ldr    x1, [sp, #96]
   3d29c:	str    xzr, [x19, #16]
   3d2a0:	ldr    x0, [sp, #104]
   3d2a4:	subs   x20, x0, x1
   3d2a8:	b.eq   0x3d2cc <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x1ac>
   3d2ac:	mov    x0, #9223372036854775804
   3d2b0:	cmp    x20, x0
   3d2b4:	b.hi   0x3d96c <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x84c>
   3d2b8:	mov    x0, x20
   3d2bc:	bl     0x15120 <operator new(unsigned long)@plt>
   3d2c0:	mov    x3, x0
   3d2c4:	ldp    x1, x0, [sp, #96]
   3d2c8:	sub    x22, x0, x1
   3d2cc:	dup    v0.2d, x3
   3d2d0:	add    x20, x3, x20
   3d2d4:	str    q0, [x23, #32]
   3d2d8:	str    x20, [x19, #16]
   3d2dc:	cmp    x1, x0
   3d2e0:	b.eq   0x3d2f4 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x1d4>
   3d2e4:	mov    x0, x3
   3d2e8:	mov    x2, x22
   3d2ec:	bl     0x152d0 <memmove@plt>
   3d2f0:	mov    x3, x0
   3d2f4:	ldrb   w0, [x24, #112]
   3d2f8:	add    x3, x3, x22
   3d2fc:	str    x3, [x19, #8]
   3d300:	stp    xzr, x23, [sp, #24]
   3d304:	cbz    w0, 0x3d844 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x724>
   3d308:	mov    x0, x24
   3d30c:	bl     0x151b0 <rclcpp::PublisherBase::get_subscription_count() const@plt>
   3d310:	mov    x20, x0
   3d314:	mov    x0, x24
   3d318:	bl     0x14cb0 <rclcpp::PublisherBase::get_intra_process_subscription_count() const@plt>
   3d31c:	cmp    x20, x0
   3d320:	ldr    x0, [sp, #32]
   3d324:	str    xzr, [sp, #32]
   3d328:	ldr    x19, [x24, #128]
   3d32c:	b.ls   0x3d748 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x628>
   3d330:	str    x0, [sp, #40]
   3d334:	cbz    x19, 0x3d884 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x764>
   3d338:	add    x22, x19, #8
   3d33c:	ldr    w20, [x22]
   3d340:	cbz    w20, 0x3d884 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x764>
   3d344:	add    w1, w20, #1
   3d348:	mov    w0, w20
   3d34c:	mov    x2, x22
   3d350:	bl     0x4fc60 <__aarch64_cas4_acq_rel>
   3d354:	cmp    w0, w20
   3d358:	mov    w20, w0
   3d35c:	b.ne   0x3d340 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x220>
   3d360:	ldr    w0, [x22]
   3d364:	cbz    w0, 0x3d888 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x768>
   3d368:	ldr    x0, [x24, #120]
   3d36c:	cbz    x0, 0x3d888 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x768>
   3d370:	ldr    x4, [sp, #40]
   3d374:	cbz    x4, 0x3dbd4 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0xab4>
   3d378:	ldr    x1, [x24, #136]
   3d37c:	add    x20, sp, #48
   3d380:	mov    x2, x20
   3d384:	add    x8, sp, #128
   3d388:	add    x3, x24, #482
   3d38c:	stp    xzr, x4, [sp, #40]
   3d390:	bl     0x3ad70 <std::shared_ptr<std_msgs::msg::Float32MultiArray_<std::allocator<void> > const> rclcpp::experimental::IntraProcessManager::do_intra_process_publish_and_return_shared<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void>, std::default_delete<std_msgs::msg::Float32MultiArray_<std::allocator<void> > > >(unsigned long, std::unique_ptr<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Float32MultiArray_<std::allocator<void> > > >, rclcpp::allocator::AllocRebind<std_msgs::msg::Float32MultiArray_<std::allocator<void> > >::allocator_type&)>
   3d394:	mov    x0, x20
   3d398:	bl     0x34940 <std::unique_ptr<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Float32MultiArray_<std::allocator<void> > > >::~unique_ptr()>
   3d39c:	mov    x0, x19
   3d3a0:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   3d3a4:	add    x0, sp, #40
   3d3a8:	bl     0x34940 <std::unique_ptr<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Float32MultiArray_<std::allocator<void> > > >::~unique_ptr()>
   3d3ac:	ldr    x1, [sp, #128]
   3d3b0:	mov    x0, x24
   3d3b4:	bl     0x34830 <rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> >::do_inter_process_publish(std_msgs::msg::Float32MultiArray_<std::allocator<void> > const&)>
   3d3b8:	ldr    x0, [sp, #136]
   3d3bc:	cbz    x0, 0x3d850 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x730>
   3d3c0:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   3d3c4:	b      0x3d850 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x730>
   3d3c8:	str    xzr, [sp, #8]
   3d3cc:	b      0x3d220 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x100>
   3d3d0:	mov    x0, x24
   3d3d4:	add    x1, sp, #64
   3d3d8:	bl     0x34830 <rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> >::do_inter_process_publish(std_msgs::msg::Float32MultiArray_<std::allocator<void> > const&)>
   3d3dc:	movi   v0.4s, #0
   3d3e0:	ldrb   w20, [x21, #12]
   3d3e4:	mov    x0, #4
   3d3e8:	stp    xzr, xzr, [sp, #144]
   3d3ec:	str    xzr, [sp, #176]
   3d3f0:	str    q0, [sp, #128]
   3d3f4:	str    q0, [sp, #160]
   3d3f8:	bl     0x15120 <operator new(unsigned long)@plt>
   3d3fc:	mov    x19, x0
   3d400:	ldr    x0, [sp, #160]
   3d404:	str    w20, [x19]
   3d408:	cbz    x0, 0x3d418 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x2f8>
   3d40c:	ldr    x1, [sp, #176]
   3d410:	sub    x1, x1, x0
   3d414:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   3d418:	ldr    x23, [x25]
   3d41c:	add    x0, x19, #4
   3d420:	ldrb   w1, [x23, #112]
   3d424:	stp    x19, x0, [sp, #160]
   3d428:	str    x0, [sp, #176]
   3d42c:	cbz    w1, 0x3d610 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x4f0>
   3d430:	mov    x0, #56
   3d434:	bl     0x15120 <operator new(unsigned long)@plt>
   3d438:	ldp    x19, x21, [sp, #128]
   3d43c:	stp    xzr, xzr, [x0]
   3d440:	mov    x22, x0
   3d444:	str    xzr, [x0, #16]
   3d448:	subs   x20, x21, x19
   3d44c:	b.eq   0x3d740 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x620>
   3d450:	mov    x0, #9223372036854775800
   3d454:	cmp    x20, x0
   3d458:	b.hi   0x3d974 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x854>
   3d45c:	mov    x0, x20
   3d460:	bl     0x15120 <operator new(unsigned long)@plt>
   3d464:	ldp    x19, x21, [sp, #128]
   3d468:	str    x0, [sp, #8]
   3d46c:	ldr    d1, [sp, #8]
   3d470:	dup    v0.2d, v1.d[0]
   3d474:	fmov   x0, d1
   3d478:	str    q0, [x22]
   3d47c:	add    x20, x0, x20
   3d480:	str    x20, [x22, #16]
   3d484:	cmp    x19, x21
   3d488:	b.eq   0x3d95c <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x83c>
   3d48c:	fmov   x20, d1
   3d490:	add    x1, x20, #16
   3d494:	mov    x0, x20
   3d498:	ldr    x2, [x19, #8]
   3d49c:	str    x1, [x20]
   3d4a0:	ldr    x1, [x19]
   3d4a4:	add    x2, x1, x2
   3d4a8:	bl     0x16f20 <void std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_construct<char*>(char*, char*, std::forward_iterator_tag) (.constprop.0)>
   3d4ac:	ldr    d0, [x19, #32]
   3d4b0:	add    x19, x19, #40
   3d4b4:	add    x20, x20, #40
   3d4b8:	stur   d0, [x20, #-8]
   3d4bc:	cmp    x21, x19
   3d4c0:	b.ne   0x3d490 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x370>
   3d4c4:	mov    x19, x22
   3d4c8:	ldr    w0, [sp, #152]
   3d4cc:	str    x20, [x22, #8]
   3d4d0:	mov    x21, #0
   3d4d4:	str    w0, [x22, #24]
   3d4d8:	mov    x3, #0
   3d4dc:	stp    xzr, xzr, [x19, #32]!
   3d4e0:	ldr    x1, [sp, #160]
   3d4e4:	str    xzr, [x19, #16]
   3d4e8:	ldr    x0, [sp, #168]
   3d4ec:	subs   x20, x0, x1
   3d4f0:	b.eq   0x3d514 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x3f4>
   3d4f4:	mov    x0, #9223372036854775804
   3d4f8:	cmp    x20, x0
   3d4fc:	b.hi   0x3d97c <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x85c>
   3d500:	mov    x0, x20
   3d504:	bl     0x15120 <operator new(unsigned long)@plt>
   3d508:	mov    x3, x0
   3d50c:	ldp    x1, x0, [sp, #160]
   3d510:	sub    x21, x0, x1
   3d514:	dup    v0.2d, x3
   3d518:	add    x20, x3, x20
   3d51c:	str    q0, [x22, #32]
   3d520:	str    x20, [x19, #16]
   3d524:	cmp    x1, x0
   3d528:	b.eq   0x3d53c <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x41c>
   3d52c:	mov    x0, x3
   3d530:	mov    x2, x21
   3d534:	bl     0x152d0 <memmove@plt>
   3d538:	mov    x3, x0
   3d53c:	ldrb   w0, [x23, #112]
   3d540:	add    x3, x3, x21
   3d544:	str    x3, [x19, #8]
   3d548:	stp    xzr, x22, [sp, #16]
   3d54c:	cbz    w0, 0x3d864 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x744>
   3d550:	mov    x0, x23
   3d554:	bl     0x151b0 <rclcpp::PublisherBase::get_subscription_count() const@plt>
   3d558:	mov    x20, x0
   3d55c:	mov    x0, x23
   3d560:	bl     0x14cb0 <rclcpp::PublisherBase::get_intra_process_subscription_count() const@plt>
   3d564:	cmp    x20, x0
   3d568:	ldr    x0, [sp, #24]
   3d56c:	str    xzr, [sp, #24]
   3d570:	ldr    x19, [x23, #128]
   3d574:	b.ls   0x3d7c8 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x6a8>
   3d578:	str    x0, [sp, #32]
   3d57c:	cbz    x19, 0x3d920 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x800>
   3d580:	add    x21, x19, #8
   3d584:	ldr    w20, [x21]
   3d588:	cbz    w20, 0x3d920 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x800>
   3d58c:	add    w1, w20, #1
   3d590:	mov    w0, w20
   3d594:	mov    x2, x21
   3d598:	bl     0x4fc60 <__aarch64_cas4_acq_rel>
   3d59c:	cmp    w0, w20
   3d5a0:	mov    w20, w0
   3d5a4:	b.ne   0x3d588 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x468>
   3d5a8:	ldr    w0, [x21]
   3d5ac:	cbz    w0, 0x3d924 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x804>
   3d5b0:	ldr    x0, [x23, #120]
   3d5b4:	cbz    x0, 0x3d924 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x804>
   3d5b8:	ldr    x4, [sp, #32]
   3d5bc:	cbz    x4, 0x3db14 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x9f4>
   3d5c0:	ldr    x1, [x23, #136]
   3d5c4:	add    x20, sp, #40
   3d5c8:	mov    x2, x20
   3d5cc:	add    x8, sp, #48
   3d5d0:	add    x3, x23, #482
   3d5d4:	stp    xzr, x4, [sp, #32]
   3d5d8:	bl     0x3c1d0 <std::shared_ptr<std_msgs::msg::Int32MultiArray_<std::allocator<void> > const> rclcpp::experimental::IntraProcessManager::do_intra_process_publish_and_return_shared<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void>, std::default_delete<std_msgs::msg::Int32MultiArray_<std::allocator<void> > > >(unsigned long, std::unique_ptr<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Int32MultiArray_<std::allocator<void> > > >, rclcpp::allocator::AllocRebind<std_msgs::msg::Int32MultiArray_<std::allocator<void> > >::allocator_type&)>
   3d5dc:	mov    x0, x20
   3d5e0:	bl     0x34b00 <std::unique_ptr<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Int32MultiArray_<std::allocator<void> > > >::~unique_ptr()>
   3d5e4:	mov    x0, x19
   3d5e8:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   3d5ec:	add    x0, sp, #32
   3d5f0:	bl     0x34b00 <std::unique_ptr<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Int32MultiArray_<std::allocator<void> > > >::~unique_ptr()>
   3d5f4:	ldr    x1, [sp, #48]
   3d5f8:	mov    x0, x23
   3d5fc:	bl     0x349f0 <rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> >::do_inter_process_publish(std_msgs::msg::Int32MultiArray_<std::allocator<void> > const&)>
   3d600:	ldr    x0, [sp, #56]
   3d604:	cbz    x0, 0x3d870 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x750>
   3d608:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   3d60c:	b      0x3d870 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x750>
   3d610:	mov    x0, x23
   3d614:	add    x1, sp, #128
   3d618:	bl     0x349f0 <rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> >::do_inter_process_publish(std_msgs::msg::Int32MultiArray_<std::allocator<void> > const&)>
   3d61c:	ldr    x0, [sp, #160]
   3d620:	cbz    x0, 0x3d630 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x510>
   3d624:	ldr    x1, [sp, #176]
   3d628:	sub    x1, x1, x0
   3d62c:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   3d630:	ldp    x19, x20, [sp, #128]
   3d634:	cmp    x19, x20
   3d638:	b.eq   0x3d66c <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x54c>
   3d63c:	nop    
   3d640:	mov    x1, x19
   3d644:	ldr    x0, [x1], #16
   3d648:	cmp    x0, x1
   3d64c:	b.eq   0x3d72c <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x60c>
   3d650:	ldr    x1, [x19, #16]
   3d654:	add    x19, x19, #40
   3d658:	add    x1, x1, #1
   3d65c:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   3d660:	cmp    x19, x20
   3d664:	b.ne   0x3d640 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x520>
   3d668:	ldr    x20, [sp, #128]
   3d66c:	cbz    x20, 0x3d680 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x560>
   3d670:	ldr    x1, [sp, #144]
   3d674:	mov    x0, x20
   3d678:	sub    x1, x1, x20
   3d67c:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   3d680:	ldr    x0, [sp, #96]
   3d684:	cbz    x0, 0x3d694 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x574>
   3d688:	ldr    x1, [sp, #112]
   3d68c:	sub    x1, x1, x0
   3d690:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   3d694:	ldp    x19, x20, [sp, #64]
   3d698:	cmp    x19, x20
   3d69c:	b.eq   0x3d6cc <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x5ac>
   3d6a0:	mov    x1, x19
   3d6a4:	ldr    x0, [x1], #16
   3d6a8:	cmp    x0, x1
   3d6ac:	b.eq   0x3d718 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x5f8>
   3d6b0:	ldr    x1, [x19, #16]
   3d6b4:	add    x19, x19, #40
   3d6b8:	add    x1, x1, #1
   3d6bc:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   3d6c0:	cmp    x20, x19
   3d6c4:	b.ne   0x3d6a0 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x580>
   3d6c8:	ldr    x20, [sp, #64]
   3d6cc:	cbz    x20, 0x3d6e0 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x5c0>
   3d6d0:	ldr    x1, [sp, #80]
   3d6d4:	mov    x0, x20
   3d6d8:	sub    x1, x1, x20
   3d6dc:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   3d6e0:	adrp   x0, 0x78000
   3d6e4:	ldr    x0, [x0, #3864]	// GOT 0x78f18 -> __stack_chk_guard
   3d6e8:	ldr    x2, [sp, #216]
   3d6ec:	ldr    x1, [x0]
   3d6f0:	subs   x2, x2, x1
   3d6f4:	mov    x1, #0
   3d6f8:	b.ne   0x3d994 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x874>
   3d6fc:	ldp    x29, x30, [sp, #224]
   3d700:	ldp    x19, x20, [sp, #240]
   3d704:	ldp    x21, x22, [sp, #256]
   3d708:	ldp    x23, x24, [sp, #272]
   3d70c:	ldr    x25, [sp, #288]
   3d710:	add    sp, sp, #304
   3d714:	ret    
   3d718:	add    x19, x19, #40
   3d71c:	cmp    x20, x19
   3d720:	b.ne   0x3d6a0 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x580>
   3d724:	ldr    x20, [sp, #64]
   3d728:	b      0x3d6cc <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x5ac>
   3d72c:	add    x19, x19, #40
   3d730:	cmp    x20, x19
   3d734:	b.ne   0x3d640 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x520>
   3d738:	ldr    x20, [sp, #128]
   3d73c:	b      0x3d66c <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x54c>
   3d740:	str    xzr, [sp, #8]
   3d744:	b      0x3d46c <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x34c>
   3d748:	str    x0, [sp, #48]
   3d74c:	cbz    x19, 0x3d8b8 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x798>
   3d750:	add    x22, x19, #8
   3d754:	ldr    w20, [x22]
   3d758:	cbz    w20, 0x3d8b8 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x798>
   3d75c:	add    w1, w20, #1
   3d760:	mov    w0, w20
   3d764:	mov    x2, x22
   3d768:	bl     0x4fc60 <__aarch64_cas4_acq_rel>
   3d76c:	cmp    w0, w20
   3d770:	mov    w20, w0
   3d774:	b.ne   0x3d758 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x638>
   3d778:	ldr    w0, [x22]
   3d77c:	cbz    w0, 0x3d8bc <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x79c>
   3d780:	ldr    x0, [x24, #120]
   3d784:	cbz    x0, 0x3d8bc <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x79c>
   3d788:	ldr    x4, [sp, #48]
   3d78c:	cbz    x4, 0x3dd3c <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0xc1c>
   3d790:	ldr    x1, [x24, #136]
   3d794:	add    x20, sp, #128
   3d798:	add    x3, x24, #482
   3d79c:	mov    x2, x20
   3d7a0:	str    xzr, [sp, #48]
   3d7a4:	str    x4, [sp, #128]
   3d7a8:	bl     0x3b430 <void rclcpp::experimental::IntraProcessManager::do_intra_process_publish<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void>, std::default_delete<std_msgs::msg::Float32MultiArray_<std::allocator<void> > > >(unsigned long, std::unique_ptr<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Float32MultiArray_<std::allocator<void> > > >, rclcpp::allocator::AllocRebind<std_msgs::msg::Float32MultiArray_<std::allocator<void> > >::allocator_type&)>
   3d7ac:	mov    x0, x20
   3d7b0:	bl     0x34940 <std::unique_ptr<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Float32MultiArray_<std::allocator<void> > > >::~unique_ptr()>
   3d7b4:	mov    x0, x19
   3d7b8:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   3d7bc:	add    x0, sp, #48
   3d7c0:	bl     0x34940 <std::unique_ptr<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Float32MultiArray_<std::allocator<void> > > >::~unique_ptr()>
   3d7c4:	b      0x3d850 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x730>
   3d7c8:	str    x0, [sp, #40]
   3d7cc:	cbz    x19, 0x3d8ec <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x7cc>
   3d7d0:	add    x21, x19, #8
   3d7d4:	ldr    w20, [x21]
   3d7d8:	cbz    w20, 0x3d8ec <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x7cc>
   3d7dc:	add    w1, w20, #1
   3d7e0:	mov    w0, w20
   3d7e4:	mov    x2, x21
   3d7e8:	bl     0x4fc60 <__aarch64_cas4_acq_rel>
   3d7ec:	cmp    w0, w20
   3d7f0:	mov    w20, w0
   3d7f4:	b.ne   0x3d7d8 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x6b8>
   3d7f8:	ldr    w0, [x21]
   3d7fc:	cbz    w0, 0x3d8f0 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x7d0>
   3d800:	ldr    x0, [x23, #120]
   3d804:	cbz    x0, 0x3d8f0 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x7d0>
   3d808:	ldr    x4, [sp, #40]
   3d80c:	cbz    x4, 0x3dc38 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0xb18>
   3d810:	ldr    x1, [x23, #136]
   3d814:	add    x20, sp, #48
   3d818:	add    x3, x23, #482
   3d81c:	mov    x2, x20
   3d820:	stp    xzr, x4, [sp, #40]
   3d824:	bl     0x3c890 <void rclcpp::experimental::IntraProcessManager::do_intra_process_publish<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void>, std::default_delete<std_msgs::msg::Int32MultiArray_<std::allocator<void> > > >(unsigned long, std::unique_ptr<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Int32MultiArray_<std::allocator<void> > > >, rclcpp::allocator::AllocRebind<std_msgs::msg::Int32MultiArray_<std::allocator<void> > >::allocator_type&)>
   3d828:	mov    x0, x20
   3d82c:	bl     0x34b00 <std::unique_ptr<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Int32MultiArray_<std::allocator<void> > > >::~unique_ptr()>
   3d830:	mov    x0, x19
   3d834:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   3d838:	add    x0, sp, #40
   3d83c:	bl     0x34b00 <std::unique_ptr<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Int32MultiArray_<std::allocator<void> > > >::~unique_ptr()>
   3d840:	b      0x3d870 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x750>
   3d844:	mov    x1, x23
   3d848:	mov    x0, x24
   3d84c:	bl     0x34830 <rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> >::do_inter_process_publish(std_msgs::msg::Float32MultiArray_<std::allocator<void> > const&)>
   3d850:	add    x0, sp, #32
   3d854:	bl     0x34940 <std::unique_ptr<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Float32MultiArray_<std::allocator<void> > > >::~unique_ptr()>
   3d858:	add    x0, sp, #24
   3d85c:	bl     0x34940 <std::unique_ptr<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Float32MultiArray_<std::allocator<void> > > >::~unique_ptr()>
   3d860:	b      0x3d3dc <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x2bc>
   3d864:	mov    x1, x22
   3d868:	mov    x0, x23
   3d86c:	bl     0x349f0 <rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> >::do_inter_process_publish(std_msgs::msg::Int32MultiArray_<std::allocator<void> > const&)>
   3d870:	add    x0, sp, #24
   3d874:	bl     0x34b00 <std::unique_ptr<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Int32MultiArray_<std::allocator<void> > > >::~unique_ptr()>
   3d878:	add    x0, sp, #16
   3d87c:	bl     0x34b00 <std::unique_ptr<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Int32MultiArray_<std::allocator<void> > > >::~unique_ptr()>
   3d880:	b      0x3d61c <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x4fc>
   3d884:	mov    x19, #0
   3d888:	mov    x0, #16
   3d88c:	bl     0x14d10 <__cxa_allocate_exception@plt>
   3d890:	adrp   x1, 0x50000
   3d894:	mov    x21, x0
   3d898:	add    x1, x1, #3504	// 0x50db0 "intra process publish called after destruction of intra process manager"
   3d89c:	bl     0x14be0 <std::runtime_error::runtime_error(char const*)@plt>
   3d8a0:	adrp   x2, 0x78000
   3d8a4:	adrp   x1, 0x78000
   3d8a8:	mov    x0, x21
   3d8ac:	ldr    x2, [x2, #3936]	// GOT 0x78f60 -> std::runtime_error::~runtime_error()
   3d8b0:	ldr    x1, [x1, #4072]	// GOT 0x78fe8 -> typeinfo for std::runtime_error
   3d8b4:	bl     0x156b0 <__cxa_throw@plt>
   3d8b8:	mov    x19, #0
   3d8bc:	mov    x0, #16
   3d8c0:	bl     0x14d10 <__cxa_allocate_exception@plt>
   3d8c4:	adrp   x1, 0x50000
   3d8c8:	mov    x21, x0
   3d8cc:	add    x1, x1, #3504	// 0x50db0 "intra process publish called after destruction of intra process manager"
   3d8d0:	bl     0x14be0 <std::runtime_error::runtime_error(char const*)@plt>
   3d8d4:	adrp   x2, 0x78000
   3d8d8:	adrp   x1, 0x78000
   3d8dc:	mov    x0, x21
   3d8e0:	ldr    x2, [x2, #3936]	// GOT 0x78f60 -> std::runtime_error::~runtime_error()
   3d8e4:	ldr    x1, [x1, #4072]	// GOT 0x78fe8 -> typeinfo for std::runtime_error
   3d8e8:	bl     0x156b0 <__cxa_throw@plt>
   3d8ec:	mov    x19, #0
   3d8f0:	mov    x0, #16
   3d8f4:	bl     0x14d10 <__cxa_allocate_exception@plt>
   3d8f8:	adrp   x1, 0x50000
   3d8fc:	mov    x21, x0
   3d900:	add    x1, x1, #3504	// 0x50db0 "intra process publish called after destruction of intra process manager"
   3d904:	bl     0x14be0 <std::runtime_error::runtime_error(char const*)@plt>
   3d908:	adrp   x2, 0x78000
   3d90c:	adrp   x1, 0x78000
   3d910:	mov    x0, x21
   3d914:	ldr    x2, [x2, #3936]	// GOT 0x78f60 -> std::runtime_error::~runtime_error()
   3d918:	ldr    x1, [x1, #4072]	// GOT 0x78fe8 -> typeinfo for std::runtime_error
   3d91c:	bl     0x156b0 <__cxa_throw@plt>
   3d920:	mov    x19, #0
   3d924:	mov    x0, #16
   3d928:	bl     0x14d10 <__cxa_allocate_exception@plt>
   3d92c:	adrp   x1, 0x50000
   3d930:	mov    x21, x0
   3d934:	add    x1, x1, #3504	// 0x50db0 "intra process publish called after destruction of intra process manager"
   3d938:	bl     0x14be0 <std::runtime_error::runtime_error(char const*)@plt>
   3d93c:	adrp   x2, 0x78000
   3d940:	adrp   x1, 0x78000
   3d944:	mov    x0, x21
   3d948:	ldr    x2, [x2, #3936]	// GOT 0x78f60 -> std::runtime_error::~runtime_error()
   3d94c:	ldr    x1, [x1, #4072]	// GOT 0x78fe8 -> typeinfo for std::runtime_error
   3d950:	bl     0x156b0 <__cxa_throw@plt>
   3d954:	fmov   x20, d1
   3d958:	b      0x3d27c <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x15c>
   3d95c:	fmov   x20, d1
   3d960:	b      0x3d4c4 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x3a4>
   3d964:	tbz    x20, #63, 0x3d984 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x864>
   3d968:	bl     0x14f60 <std::__throw_bad_array_new_length()@plt>
   3d96c:	tbz    x20, #63, 0x3d988 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x868>
   3d970:	bl     0x14f60 <std::__throw_bad_array_new_length()@plt>
   3d974:	tbz    x20, #63, 0x3d98c <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x86c>
   3d978:	bl     0x14f60 <std::__throw_bad_array_new_length()@plt>
   3d97c:	tbz    x20, #63, 0x3d990 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x870>
   3d980:	bl     0x14f60 <std::__throw_bad_array_new_length()@plt>
   3d984:	bl     0x14ba0 <std::__throw_bad_alloc()@plt>
   3d988:	bl     0x14ba0 <std::__throw_bad_alloc()@plt>
   3d98c:	bl     0x14ba0 <std::__throw_bad_alloc()@plt>
   3d990:	bl     0x14ba0 <std::__throw_bad_alloc()@plt>
   3d994:	bl     0x14b50 <__stack_chk_fail@plt>
   3d998:	mov    x19, x0
   3d99c:	add    x0, sp, #24
   3d9a0:	bl     0x34b00 <std::unique_ptr<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Int32MultiArray_<std::allocator<void> > > >::~unique_ptr()>
   3d9a4:	add    x0, sp, #16
   3d9a8:	bl     0x34b00 <std::unique_ptr<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Int32MultiArray_<std::allocator<void> > > >::~unique_ptr()>
   3d9ac:	b      0x3d9bc <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x89c>
   3d9b0:	mov    x19, x0
   3d9b4:	mov    x0, x22
   3d9b8:	bl     0x2a6c0 <std::vector<std_msgs::msg::MultiArrayDimension_<std::allocator<void> >, std::allocator<std_msgs::msg::MultiArrayDimension_<std::allocator<void> > > >::~vector()>
   3d9bc:	ldr    x0, [sp, #160]
   3d9c0:	ldr    x1, [sp, #176]
   3d9c4:	sub    x1, x1, x0
   3d9c8:	cbz    x0, 0x3d9d0 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x8b0>
   3d9cc:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   3d9d0:	ldp    x20, x21, [sp, #128]
   3d9d4:	cmp    x21, x20
   3d9d8:	b.eq   0x3db44 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0xa24>
   3d9dc:	mov    x1, x20
   3d9e0:	ldr    x0, [x1], #16
   3d9e4:	cmp    x0, x1
   3d9e8:	b.eq   0x3d9f8 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x8d8>
   3d9ec:	ldr    x1, [x20, #16]
   3d9f0:	add    x1, x1, #1
   3d9f4:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   3d9f8:	add    x20, x20, #40
   3d9fc:	b      0x3d9d4 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x8b4>
   3da00:	mov    x20, x0
   3da04:	cbz    x19, 0x3da10 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x8f0>
   3da08:	mov    x0, x19
   3da0c:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   3da10:	mov    x19, x20
   3da14:	add    x0, sp, #40
   3da18:	bl     0x34b00 <std::unique_ptr<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Int32MultiArray_<std::allocator<void> > > >::~unique_ptr()>
   3da1c:	b      0x3d99c <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x87c>
   3da20:	mov    x20, x0
   3da24:	mov    x0, x21
   3da28:	bl     0x14e90 <__cxa_free_exception@plt>
   3da2c:	cbnz   x19, 0x3da08 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x8e8>
   3da30:	b      0x3da10 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x8f0>
   3da34:	ldr    x1, [sp, #136]
   3da38:	mov    x20, x0
   3da3c:	cbnz   x1, 0x3dab0 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x990>
   3da40:	add    x0, sp, #32
   3da44:	bl     0x34940 <std::unique_ptr<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Float32MultiArray_<std::allocator<void> > > >::~unique_ptr()>
   3da48:	mov    x19, x20
   3da4c:	add    x0, sp, #24
   3da50:	bl     0x34940 <std::unique_ptr<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Float32MultiArray_<std::allocator<void> > > >::~unique_ptr()>
   3da54:	ldr    x0, [sp, #96]
   3da58:	ldr    x1, [sp, #112]
   3da5c:	sub    x1, x1, x0
   3da60:	cbz    x0, 0x3da68 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x948>
   3da64:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   3da68:	ldp    x20, x21, [sp, #64]
   3da6c:	cmp    x21, x20
   3da70:	b.eq   0x3db5c <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0xa3c>
   3da74:	mov    x1, x20
   3da78:	ldr    x0, [x1], #16
   3da7c:	cmp    x0, x1
   3da80:	b.eq   0x3da90 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x970>
   3da84:	ldr    x1, [x20, #16]
   3da88:	add    x1, x1, #1
   3da8c:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   3da90:	add    x20, x20, #40
   3da94:	b      0x3da6c <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x94c>
   3da98:	ldr    x1, [sp, #56]
   3da9c:	mov    x19, x0
   3daa0:	cbz    x1, 0x3d99c <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x87c>
   3daa4:	mov    x0, x1
   3daa8:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   3daac:	b      0x3d99c <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x87c>
   3dab0:	mov    x0, x1
   3dab4:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   3dab8:	b      0x3da40 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x920>
   3dabc:	mov    x20, x0
   3dac0:	cbz    x19, 0x3dacc <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x9ac>
   3dac4:	mov    x0, x19
   3dac8:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   3dacc:	add    x0, sp, #48
   3dad0:	bl     0x34940 <std::unique_ptr<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Float32MultiArray_<std::allocator<void> > > >::~unique_ptr()>
   3dad4:	b      0x3da40 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x920>
   3dad8:	mov    x20, x0
   3dadc:	mov    x0, x21
   3dae0:	bl     0x14e90 <__cxa_free_exception@plt>
   3dae4:	cbnz   x19, 0x3dac4 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x9a4>
   3dae8:	b      0x3dacc <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x9ac>
   3daec:	mov    x1, x0
   3daf0:	mov    x0, x20
   3daf4:	mov    x20, x1
   3daf8:	bl     0x34b00 <std::unique_ptr<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Int32MultiArray_<std::allocator<void> > > >::~unique_ptr()>
   3dafc:	mov    x0, x19
   3db00:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   3db04:	mov    x19, x20
   3db08:	add    x0, sp, #32
   3db0c:	bl     0x34b00 <std::unique_ptr<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Int32MultiArray_<std::allocator<void> > > >::~unique_ptr()>
   3db10:	b      0x3d99c <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x87c>
   3db14:	mov    x0, #16
   3db18:	bl     0x14d10 <__cxa_allocate_exception@plt>
   3db1c:	adrp   x1, 0x50000
   3db20:	mov    x21, x0
   3db24:	add    x1, x1, #3576	// 0x50df8 "cannot publish msg which is a null pointer"
   3db28:	bl     0x14be0 <std::runtime_error::runtime_error(char const*)@plt>
   3db2c:	adrp   x2, 0x78000
   3db30:	adrp   x1, 0x78000
   3db34:	mov    x0, x21
   3db38:	ldr    x2, [x2, #3936]	// GOT 0x78f60 -> std::runtime_error::~runtime_error()
   3db3c:	ldr    x1, [x1, #4072]	// GOT 0x78fe8 -> typeinfo for std::runtime_error
   3db40:	bl     0x156b0 <__cxa_throw@plt>
   3db44:	ldr    x0, [sp, #128]
   3db48:	ldr    x1, [sp, #144]
   3db4c:	sub    x1, x1, x0
   3db50:	cbz    x0, 0x3da54 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x934>
   3db54:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   3db58:	b      0x3da54 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x934>
   3db5c:	ldr    x0, [sp, #64]
   3db60:	ldr    x1, [sp, #80]
   3db64:	sub    x1, x1, x0
   3db68:	cbz    x0, 0x3db70 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0xa50>
   3db6c:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   3db70:	mov    x0, x19
   3db74:	bl     0x15710 <_Unwind_Resume@plt>
   3db78:	mov    x20, x0
   3db7c:	b      0x3dafc <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x9dc>
   3db80:	mov    x20, x0
   3db84:	mov    x0, x21
   3db88:	bl     0x14e90 <__cxa_free_exception@plt>
   3db8c:	b      0x3dafc <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x9dc>
   3db90:	mov    x20, x0
   3db94:	cbnz   x19, 0x3dbc0 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0xaa0>
   3db98:	b      0x3dbc8 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0xaa8>
   3db9c:	mov    x20, x0
   3dba0:	mov    x0, x21
   3dba4:	bl     0x14e90 <__cxa_free_exception@plt>
   3dba8:	cbnz   x19, 0x3dbc0 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0xaa0>
   3dbac:	b      0x3dbc8 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0xaa8>
   3dbb0:	mov    x1, x0
   3dbb4:	mov    x0, x20
   3dbb8:	mov    x20, x1
   3dbbc:	bl     0x34940 <std::unique_ptr<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Float32MultiArray_<std::allocator<void> > > >::~unique_ptr()>
   3dbc0:	mov    x0, x19
   3dbc4:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   3dbc8:	add    x0, sp, #40
   3dbcc:	bl     0x34940 <std::unique_ptr<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Float32MultiArray_<std::allocator<void> > > >::~unique_ptr()>
   3dbd0:	b      0x3da40 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x920>
   3dbd4:	mov    x0, #16
   3dbd8:	bl     0x14d10 <__cxa_allocate_exception@plt>
   3dbdc:	adrp   x1, 0x50000
   3dbe0:	mov    x21, x0
   3dbe4:	add    x1, x1, #3576	// 0x50df8 "cannot publish msg which is a null pointer"
   3dbe8:	bl     0x14be0 <std::runtime_error::runtime_error(char const*)@plt>
   3dbec:	adrp   x2, 0x78000
   3dbf0:	adrp   x1, 0x78000
   3dbf4:	mov    x0, x21
   3dbf8:	ldr    x2, [x2, #3936]	// GOT 0x78f60 -> std::runtime_error::~runtime_error()
   3dbfc:	ldr    x1, [x1, #4072]	// GOT 0x78fe8 -> typeinfo for std::runtime_error
   3dc00:	bl     0x156b0 <__cxa_throw@plt>
   3dc04:	mov    x20, x0
   3dc08:	cbnz   x19, 0x3dafc <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x9dc>
   3dc0c:	b      0x3db04 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x9e4>
   3dc10:	mov    x20, x0
   3dc14:	mov    x0, x21
   3dc18:	bl     0x14e90 <__cxa_free_exception@plt>
   3dc1c:	cbnz   x19, 0x3dafc <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x9dc>
   3dc20:	b      0x3db04 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x9e4>
   3dc24:	mov    x1, x0
   3dc28:	mov    x0, x20
   3dc2c:	mov    x20, x1
   3dc30:	bl     0x34b00 <std::unique_ptr<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Int32MultiArray_<std::allocator<void> > > >::~unique_ptr()>
   3dc34:	b      0x3da08 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x8e8>
   3dc38:	mov    x0, #16
   3dc3c:	bl     0x14d10 <__cxa_allocate_exception@plt>
   3dc40:	adrp   x1, 0x50000
   3dc44:	mov    x21, x0
   3dc48:	add    x1, x1, #3576	// 0x50df8 "cannot publish msg which is a null pointer"
   3dc4c:	bl     0x14be0 <std::runtime_error::runtime_error(char const*)@plt>
   3dc50:	adrp   x2, 0x78000
   3dc54:	adrp   x1, 0x78000
   3dc58:	mov    x0, x21
   3dc5c:	ldr    x2, [x2, #3936]	// GOT 0x78f60 -> std::runtime_error::~runtime_error()
   3dc60:	ldr    x1, [x1, #4072]	// GOT 0x78fe8 -> typeinfo for std::runtime_error
   3dc64:	bl     0x156b0 <__cxa_throw@plt>
   3dc68:	mov    x20, x0
   3dc6c:	b      0x3dbc0 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0xaa0>
   3dc70:	mov    x20, x0
   3dc74:	mov    x0, x21
   3dc78:	bl     0x14e90 <__cxa_free_exception@plt>
   3dc7c:	b      0x3dbc0 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0xaa0>
   3dc80:	mov    x20, x0
   3dc84:	b      0x3da08 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x8e8>
   3dc88:	mov    x20, x0
   3dc8c:	mov    x0, x21
   3dc90:	bl     0x14e90 <__cxa_free_exception@plt>
   3dc94:	b      0x3da08 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x8e8>
   3dc98:	bl     0x14c20 <__cxa_begin_catch@plt>
   3dc9c:	ldr    x0, [sp, #8]
   3dca0:	mov    x1, x20
   3dca4:	bl     0x35620 <void std::_Destroy_aux<false>::__destroy<std_msgs::msg::MultiArrayDimension_<std::allocator<void> >*>(std_msgs::msg::MultiArrayDimension_<std::allocator<void> >*, std_msgs::msg::MultiArrayDimension_<std::allocator<void> >*)>
   3dca8:	bl     0x154c0 <__cxa_rethrow@plt>
   3dcac:	mov    x19, x0
   3dcb0:	b      0x3d9bc <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x89c>
   3dcb4:	mov    x19, x0
   3dcb8:	bl     0x15620 <__cxa_end_catch@plt>
   3dcbc:	ldr    x0, [x22]
   3dcc0:	ldr    x1, [x22, #16]
   3dcc4:	sub    x1, x1, x0
   3dcc8:	cbz    x0, 0x3d9bc <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x89c>
   3dccc:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   3dcd0:	b      0x3d9bc <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x89c>
   3dcd4:	bl     0x14c20 <__cxa_begin_catch@plt>
   3dcd8:	ldr    x0, [sp, #8]
   3dcdc:	mov    x1, x20
   3dce0:	bl     0x35620 <void std::_Destroy_aux<false>::__destroy<std_msgs::msg::MultiArrayDimension_<std::allocator<void> >*>(std_msgs::msg::MultiArrayDimension_<std::allocator<void> >*, std_msgs::msg::MultiArrayDimension_<std::allocator<void> >*)>
   3dce4:	bl     0x154c0 <__cxa_rethrow@plt>
   3dce8:	mov    x19, x0
   3dcec:	b      0x3da54 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x934>
   3dcf0:	mov    x19, x0
   3dcf4:	bl     0x15620 <__cxa_end_catch@plt>
   3dcf8:	ldr    x0, [x23]
   3dcfc:	ldr    x1, [x23, #16]
   3dd00:	sub    x1, x1, x0
   3dd04:	cbz    x0, 0x3da54 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x934>
   3dd08:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   3dd0c:	b      0x3da54 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x934>
   3dd10:	mov    x20, x0
   3dd14:	b      0x3da40 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x920>
   3dd18:	mov    x19, x0
   3dd1c:	mov    x0, x23
   3dd20:	bl     0x2a6c0 <std::vector<std_msgs::msg::MultiArrayDimension_<std::allocator<void> >, std::allocator<std_msgs::msg::MultiArrayDimension_<std::allocator<void> > > >::~vector()>
   3dd24:	b      0x3da54 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x934>
   3dd28:	mov    x1, x0
   3dd2c:	mov    x0, x20
   3dd30:	mov    x20, x1
   3dd34:	bl     0x34940 <std::unique_ptr<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Float32MultiArray_<std::allocator<void> > > >::~unique_ptr()>
   3dd38:	b      0x3dac4 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x9a4>
   3dd3c:	mov    x0, #16
   3dd40:	bl     0x14d10 <__cxa_allocate_exception@plt>
   3dd44:	adrp   x1, 0x50000
   3dd48:	mov    x21, x0
   3dd4c:	add    x1, x1, #3576	// 0x50df8 "cannot publish msg which is a null pointer"
   3dd50:	bl     0x14be0 <std::runtime_error::runtime_error(char const*)@plt>
   3dd54:	adrp   x2, 0x78000
   3dd58:	adrp   x1, 0x78000
   3dd5c:	mov    x0, x21
   3dd60:	ldr    x2, [x2, #3936]	// GOT 0x78f60 -> std::runtime_error::~runtime_error()
   3dd64:	ldr    x1, [x1, #4072]	// GOT 0x78fe8 -> typeinfo for std::runtime_error
   3dd68:	bl     0x156b0 <__cxa_throw@plt>
   3dd6c:	mov    x20, x0
   3dd70:	mov    x0, x21
   3dd74:	bl     0x14e90 <__cxa_free_exception@plt>
   3dd78:	b      0x3dac4 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x9a4>
   3dd7c:	mov    x20, x0
   3dd80:	b      0x3dac4 <DmGripperNode::publish_motor(dm_motor_state_t const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&, std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > const&) (.isra.0)+0x9a4>
