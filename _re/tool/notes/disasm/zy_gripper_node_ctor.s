
zy_gripper_node:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000049350 <ZyGripperNode::ZyGripperNode()>:
   49350:      	stp	x29, x30, [sp, #-112]!
   49354:      	mov	x29, sp
   49358:      	stp	x19, x20, [sp, #16]
   4935c:      	stp	x21, x22, [sp, #32]
   49360:      	stp	x23, x24, [sp, #48]
   49364:      	stp	x25, x26, [sp, #64]
   49368:      	stp	x27, x28, [sp, #80]
   4936c:      	stp	d8, d9, [sp, #96]
   49370:      	sub	sp, sp, #2656
   49374:      	str	xzr, [sp, #1024]
   49378:      	adrp	x2, 0x76000 <ZyGripperNode::ZyGripperNode()+0xdc>
   4937c:      	add	x21, sp, #592
   49380:      	mov	x19, x0
   49384:      	ldr	x2, [x2, #3864]
   49388:      	mov	x0, x21
   4938c:      	adrp	x1, 0x4f000 <ZyGripperNode::ZyGripperNode()+0x54>
   49390:      	add	x1, x1, #2352    ; 0x4f930 "omni_gripper_motor_node"
   49394:      	ldr	x3, [x2]
   49398:      	str	x3, [sp, #2648]
   4939c:      	mov	x3, #0
   493a0:      	add	x22, sp, #272
   493a4:      	bl	0x16fd0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   493a8:      	mov	x8, x22
   493ac:      	bl	0x150b0 <$x+0x7b0>    ; rcutils_get_default_allocator
   493b0:      	ldp	q0, q1, [x22]
   493b4:      	add	x26, sp, #48
   493b8:      	ldr	x2, [x22, #32]
   493bc:      	add	x20, sp, #1616
   493c0:      	mov	x1, x26
   493c4:      	mov	x0, x20
   493c8:      	stp	q0, q1, [x26]
   493cc:      	str	x2, [x26, #32]
   493d0:      	bl	0x15870 <$x+0xf70>    ; rclcpp::NodeOptions::NodeOptions(rcutils_allocator_s)
   493d4:      	mov	x2, x20
   493d8:      	mov	x1, x21
   493dc:      	mov	x0, x19
   493e0:      	bl	0x157a0 <$x+0xea0>    ; rclcpp::Node::Node(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::NodeOptions const&)
   493e4:      	mov	x0, x20
   493e8:      	bl	0x2dc80 <rclcpp::NodeOptions::~NodeOptions()>
   493ec:      	ldr	x0, [sp, #592]
   493f0:      	add	x24, sp, #608
   493f4:      	cmp	x0, x24
   493f8:      	b.eq	0x49408 <ZyGripperNode::ZyGripperNode()+0xb8>
   493fc:      	ldr	x1, [sp, #608]
   49400:      	add	x1, x1, #1    ; 0x4f001 "nput node_timers cannot be null"
   49404:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   49408:      	add	x22, x19, #896
   4940c:      	adrp	x0, 0x73000 <ZyGripperNode::ZyGripperNode()+0x164>
   49410:      	add	x0, x0, #3432    ; 0x73d68 .data.rel.ro
   49414:      	add	x23, x19, #920
   49418:      	str	x0, [x19]
   4941c:      	adrp	x0, 0x56000 <ZyGripperNode::ZyGripperNode()+0x100>
   49420:      	adrp	x4, 0x56000 <ZyGripperNode::ZyGripperNode()+0x104>
   49424:      	stp	xzr, xzr, [x22]
   49428:      	ldr	d0, [x0, #64]
   4942c:      	str	xzr, [x22, #16]
   49430:      	add	x25, x19, #1024
   49434:      	stp	xzr, xzr, [x23]
   49438:      	sub	x14, x25, #56
   4943c:      	add	x15, x25, #40
   49440:      	str	xzr, [x23, #16]
   49444:      	fmov	d3, #2.00000000
   49448:      	ldr	q2, [x4, #48]
   4944c:      	str	d0, [x19, #944]
   49450:      	fmov	v1.2d, #1.00000000
   49454:      	stp	xzr, xzr, [x25, #-72]
   49458:      	add	x16, x25, #104
   4945c:      	movi	v0.4s, #0
   49460:      	stp	q2, q2, [x14]
   49464:      	mov	x3, #32
   49468:      	stp	q1, q1, [x14, #32]
   4946c:      	mov	w2, #1
   49470:      	add	x27, sp, #560
   49474:      	str	x3, [x19, #1032]
   49478:      	adrp	x1, 0x4f000 <ZyGripperNode::ZyGripperNode()+0x140>
   4947c:      	strh	wzr, [x19, #1040]
   49480:      	add	x1, x1, #2376    ; 0x4f948 "left_can_interface"
   49484:      	strb	w2, [x19, #1042]
   49488:      	mov	x0, x27
   4948c:      	str	xzr, [x19, #1056]
   49490:      	str	d3, [x19, #1048]
   49494:      	stp	q0, q0, [x15]
   49498:      	stp	q0, q0, [x15, #32]
   4949c:      	stp	q0, q0, [x16]
   494a0:      	stp	q0, q0, [x16, #32]
   494a4:      	stur	q0, [x25, #168]
   494a8:      	stur	q0, [x25, #184]
   494ac:      	stur	q0, [x25, #200]
   494b0:      	bl	0x16fd0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   494b4:      	adrp	x1, 0x4f000 <ZyGripperNode::ZyGripperNode()+0x17c>
   494b8:      	mov	x0, x21
   494bc:      	add	x1, x1, #2400    ; 0x4f960 "vcan0"
   494c0:      	bl	0x16fd0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   494c4:      	mov	x0, x20
   494c8:      	bl	0x170c0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   494cc:      	add	x0, sp, #496
   494d0:      	mov	x3, x20
   494d4:      	mov	x8, x0
   494d8:      	mov	x2, x21
   494dc:      	mov	x1, x27
   494e0:      	mov	w4, #0
   494e4:      	str	x0, [sp, #16]
   494e8:      	mov	x0, x19
   494ec:      	bl	0x29b20 <auto rclcpp::Node::declare_parameter<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool)>
   494f0:      	mov	x0, x20
   494f4:      	bl	0x28400 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   494f8:      	ldr	x0, [sp, #592]
   494fc:      	cmp	x0, x24
   49500:      	b.eq	0x49510 <ZyGripperNode::ZyGripperNode()+0x1c0>
   49504:      	ldr	x1, [sp, #608]
   49508:      	add	x1, x1, #1    ; 0x4f001 "nput node_timers cannot be null"
   4950c:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   49510:      	ldr	x0, [sp, #560]
   49514:      	add	x1, sp, #576
   49518:      	str	x1, [sp, #8]
   4951c:      	cmp	x0, x1
   49520:      	b.eq	0x49530 <ZyGripperNode::ZyGripperNode()+0x1e0>
   49524:      	ldr	x1, [sp, #576]
   49528:      	add	x1, x1, #1    ; 0x4f001 "nput node_timers cannot be null"
   4952c:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   49530:      	adrp	x1, 0x4f000 <ZyGripperNode::ZyGripperNode()+0x1f8>
   49534:      	mov	x0, x27
   49538:      	add	x1, x1, #2408    ; 0x4f968 "right_can_interface"
   4953c:      	bl	0x16fd0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   49540:      	adrp	x1, 0x4f000 <ZyGripperNode::ZyGripperNode()+0x208>
   49544:      	mov	x0, x21
   49548:      	add	x1, x1, #2432    ; 0x4f980 "vcan1"
   4954c:      	bl	0x16fd0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   49550:      	mov	x0, x20
   49554:      	bl	0x170c0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   49558:      	add	x0, sp, #528
   4955c:      	mov	x3, x20
   49560:      	mov	x8, x0
   49564:      	mov	x2, x21
   49568:      	mov	x1, x27
   4956c:      	mov	w4, #0
   49570:      	str	x0, [sp, #24]
   49574:      	mov	x0, x19
   49578:      	bl	0x29b20 <auto rclcpp::Node::declare_parameter<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool)>
   4957c:      	mov	x0, x20
   49580:      	bl	0x28400 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   49584:      	ldr	x0, [sp, #592]
   49588:      	cmp	x0, x24
   4958c:      	b.eq	0x4959c <ZyGripperNode::ZyGripperNode()+0x24c>
   49590:      	ldr	x1, [sp, #608]
   49594:      	add	x1, x1, #1    ; 0x4f001 "nput node_timers cannot be null"
   49598:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   4959c:      	ldr	x1, [sp, #8]
   495a0:      	ldr	x0, [sp, #560]
   495a4:      	cmp	x0, x1
   495a8:      	b.eq	0x495b8 <ZyGripperNode::ZyGripperNode()+0x268>
   495ac:      	ldr	x1, [sp, #576]
   495b0:      	add	x1, x1, #1    ; 0x4f001 "nput node_timers cannot be null"
   495b4:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   495b8:      	adrp	x1, 0x4f000 <ZyGripperNode::ZyGripperNode()+0x280>
   495bc:      	mov	x0, x21
   495c0:      	add	x1, x1, #2440    ; 0x4f988 "left_motor_id"
   495c4:      	bl	0x16fd0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   495c8:      	mov	x0, x20
   495cc:      	bl	0x170c0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   495d0:      	mov	x3, x20
   495d4:      	mov	x1, x21
   495d8:      	mov	x0, x19
   495dc:      	mov	w4, #0
   495e0:      	mov	x2, #8
   495e4:      	bl	0x2a110 <auto rclcpp::Node::declare_parameter<long>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, long const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   495e8:      	str	w0, [x19, #944]
   495ec:      	mov	x0, x20
   495f0:      	bl	0x28400 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   495f4:      	ldr	x0, [sp, #592]
   495f8:      	cmp	x0, x24
   495fc:      	b.eq	0x4960c <ZyGripperNode::ZyGripperNode()+0x2bc>
   49600:      	ldr	x1, [sp, #608]
   49604:      	add	x1, x1, #1    ; 0x4f001 "nput node_timers cannot be null"
   49608:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   4960c:      	adrp	x1, 0x4f000 <ZyGripperNode::ZyGripperNode()+0x2d4>
   49610:      	mov	x0, x21
   49614:      	add	x1, x1, #2456    ; 0x4f998 "right_motor_id"
   49618:      	bl	0x16fd0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   4961c:      	mov	x0, x20
   49620:      	bl	0x170c0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   49624:      	mov	x3, x20
   49628:      	mov	x1, x21
   4962c:      	mov	x0, x19
   49630:      	mov	w4, #0
   49634:      	mov	x2, #9
   49638:      	bl	0x2a110 <auto rclcpp::Node::declare_parameter<long>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, long const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   4963c:      	str	w0, [x19, #948]
   49640:      	mov	x0, x20
   49644:      	bl	0x28400 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   49648:      	ldr	x0, [sp, #592]
   4964c:      	cmp	x0, x24
   49650:      	b.eq	0x49660 <ZyGripperNode::ZyGripperNode()+0x310>
   49654:      	ldr	x1, [sp, #608]
   49658:      	add	x1, x1, #1    ; 0x4f001 "nput node_timers cannot be null"
   4965c:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   49660:      	adrp	x1, 0x4f000 <ZyGripperNode::ZyGripperNode()+0x328>
   49664:      	mov	x0, x21
   49668:      	add	x1, x1, #2472    ; 0x4f9a8 "Motor1_min_pos"
   4966c:      	bl	0x16fd0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   49670:      	mov	x0, x20
   49674:      	bl	0x170c0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   49678:      	movi	d0, #0000000000000000
   4967c:      	mov	x2, x20
   49680:      	mov	x1, x21
   49684:      	mov	x0, x19
   49688:      	mov	w3, #0
   4968c:      	bl	0x29f20 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   49690:      	mov	x0, x20
   49694:      	str	d0, [x19, #968]
   49698:      	bl	0x28400 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   4969c:      	ldr	x0, [sp, #592]
   496a0:      	cmp	x0, x24
   496a4:      	b.eq	0x496b4 <ZyGripperNode::ZyGripperNode()+0x364>
   496a8:      	ldr	x1, [sp, #608]
   496ac:      	add	x1, x1, #1    ; 0x4f001 "nput node_timers cannot be null"
   496b0:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   496b4:      	adrp	x1, 0x4f000 <ZyGripperNode::ZyGripperNode()+0x37c>
   496b8:      	mov	x0, x21
   496bc:      	add	x1, x1, #2488    ; 0x4f9b8 "Motor1_max_pos"
   496c0:      	bl	0x16fd0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   496c4:      	mov	x0, x20
   496c8:      	bl	0x170c0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   496cc:      	fmov	d0, #1.00000000
   496d0:      	mov	x2, x20
   496d4:      	mov	x1, x21
   496d8:      	mov	x0, x19
   496dc:      	mov	w3, #0
   496e0:      	bl	0x29f20 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   496e4:      	mov	x0, x20
   496e8:      	str	d0, [x19, #976]
   496ec:      	bl	0x28400 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   496f0:      	ldr	x0, [sp, #592]
   496f4:      	cmp	x0, x24
   496f8:      	b.eq	0x49708 <ZyGripperNode::ZyGripperNode()+0x3b8>
   496fc:      	ldr	x1, [sp, #608]
   49700:      	add	x1, x1, #1    ; 0x4f001 "nput node_timers cannot be null"
   49704:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   49708:      	adrp	x1, 0x4f000 <ZyGripperNode::ZyGripperNode()+0x3d0>
   4970c:      	mov	x0, x21
   49710:      	add	x1, x1, #2504    ; 0x4f9c8 "Motor2_min_pos"
   49714:      	bl	0x16fd0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   49718:      	mov	x0, x20
   4971c:      	bl	0x170c0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   49720:      	movi	d0, #0000000000000000
   49724:      	mov	x2, x20
   49728:      	mov	x1, x21
   4972c:      	mov	x0, x19
   49730:      	mov	w3, #0
   49734:      	bl	0x29f20 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   49738:      	mov	x0, x20
   4973c:      	str	d0, [x19, #984]
   49740:      	bl	0x28400 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   49744:      	ldr	x0, [sp, #592]
   49748:      	cmp	x0, x24
   4974c:      	b.eq	0x4975c <ZyGripperNode::ZyGripperNode()+0x40c>
   49750:      	ldr	x1, [sp, #608]
   49754:      	add	x1, x1, #1    ; 0x4f001 "nput node_timers cannot be null"
   49758:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   4975c:      	adrp	x1, 0x4f000 <ZyGripperNode::ZyGripperNode()+0x424>
   49760:      	mov	x0, x21
   49764:      	add	x1, x1, #2520    ; 0x4f9d8 "Motor2_max_pos"
   49768:      	bl	0x16fd0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   4976c:      	mov	x0, x20
   49770:      	bl	0x170c0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   49774:      	fmov	d0, #1.00000000
   49778:      	mov	x2, x20
   4977c:      	mov	x1, x21
   49780:      	mov	x0, x19
   49784:      	mov	w3, #0
   49788:      	bl	0x29f20 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   4978c:      	mov	x0, x20
   49790:      	str	d0, [x19, #992]
   49794:      	bl	0x28400 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   49798:      	ldr	x0, [sp, #592]
   4979c:      	cmp	x0, x24
   497a0:      	b.eq	0x497b0 <ZyGripperNode::ZyGripperNode()+0x460>
   497a4:      	ldr	x1, [sp, #608]
   497a8:      	add	x1, x1, #1    ; 0x4f001 "nput node_timers cannot be null"
   497ac:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   497b0:      	adrp	x1, 0x4f000 <ZyGripperNode::ZyGripperNode()+0x478>
   497b4:      	mov	x0, x21
   497b8:      	add	x1, x1, #2536    ; 0x4f9e8 "vel_cmd"
   497bc:      	bl	0x16fd0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   497c0:      	mov	x0, x20
   497c4:      	bl	0x170c0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   497c8:      	mov	x0, #4636737291354636288
   497cc:      	fmov	d0, x0
   497d0:      	mov	x2, x20
   497d4:      	mov	x1, x21
   497d8:      	mov	x0, x19
   497dc:      	mov	w3, #0
   497e0:      	bl	0x29f20 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   497e4:      	mov	x0, #4636737291354636288
   497e8:      	fmov	d1, x0
   497ec:      	fdiv	d0, d0, d1
   497f0:      	fcmpe	d0, #0.0
   497f4:      	b.mi	0x4aab4 <ZyGripperNode::ZyGripperNode()+0x1764>
   497f8:      	fmov	d1, #1.00000000
   497fc:      	fcmpe	d0, d1
   49800:      	b.gt	0x4ac60 <ZyGripperNode::ZyGripperNode()+0x1910>
   49804:      	mov	x0, x20
   49808:      	str	d0, [x19, #1000]
   4980c:      	bl	0x28400 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   49810:      	ldr	x0, [sp, #592]
   49814:      	cmp	x0, x24
   49818:      	b.eq	0x49828 <ZyGripperNode::ZyGripperNode()+0x4d8>
   4981c:      	ldr	x1, [sp, #608]
   49820:      	add	x1, x1, #1    ; 0x4f001 "nput node_timers cannot be null"
   49824:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   49828:      	adrp	x1, 0x4f000 <ZyGripperNode::ZyGripperNode()+0x4f0>
   4982c:      	mov	x0, x21
   49830:      	add	x1, x1, #2544    ; 0x4f9f0 "acc_cmd"
   49834:      	bl	0x16fd0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   49838:      	mov	x0, x20
   4983c:      	bl	0x170c0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   49840:      	mov	x0, #4636737291354636288
   49844:      	fmov	d0, x0
   49848:      	mov	x2, x20
   4984c:      	mov	x1, x21
   49850:      	mov	x0, x19
   49854:      	mov	w3, #0
   49858:      	bl	0x29f20 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   4985c:      	mov	x0, #4636737291354636288
   49860:      	fmov	d1, x0
   49864:      	fdiv	d0, d0, d1
   49868:      	fcmpe	d0, #0.0
   4986c:      	b.mi	0x4aaac <ZyGripperNode::ZyGripperNode()+0x175c>
   49870:      	fmov	d1, #1.00000000
   49874:      	fcmpe	d0, d1
   49878:      	b.gt	0x4ac50 <ZyGripperNode::ZyGripperNode()+0x1900>
   4987c:      	mov	x0, x20
   49880:      	str	d0, [x19, #1016]
   49884:      	bl	0x28400 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   49888:      	ldr	x0, [sp, #592]
   4988c:      	cmp	x0, x24
   49890:      	b.eq	0x498a0 <ZyGripperNode::ZyGripperNode()+0x550>
   49894:      	ldr	x1, [sp, #608]
   49898:      	add	x1, x1, #1    ; 0x4f001 "nput node_timers cannot be null"
   4989c:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   498a0:      	adrp	x1, 0x4f000 <ZyGripperNode::ZyGripperNode()+0x568>
   498a4:      	mov	x0, x21
   498a8:      	add	x1, x1, #2552    ; 0x4f9f8 "dec_cmd"
   498ac:      	bl	0x16fd0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   498b0:      	mov	x0, x20
   498b4:      	bl	0x170c0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   498b8:      	mov	x0, #4636737291354636288
   498bc:      	fmov	d0, x0
   498c0:      	mov	x2, x20
   498c4:      	mov	x1, x21
   498c8:      	mov	x0, x19
   498cc:      	mov	w3, #0
   498d0:      	bl	0x29f20 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   498d4:      	mov	x0, #4636737291354636288
   498d8:      	fmov	d1, x0
   498dc:      	fdiv	d0, d0, d1
   498e0:      	fcmpe	d0, #0.0
   498e4:      	b.mi	0x4aaa4 <ZyGripperNode::ZyGripperNode()+0x1754>
   498e8:      	fmov	d1, #1.00000000
   498ec:      	fcmpe	d0, d1
   498f0:      	b.gt	0x4ac58 <ZyGripperNode::ZyGripperNode()+0x1908>
   498f4:      	mov	x0, x20
   498f8:      	str	d0, [x19, #1024]
   498fc:      	bl	0x28400 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   49900:      	ldr	x0, [sp, #592]
   49904:      	cmp	x0, x24
   49908:      	b.eq	0x49918 <ZyGripperNode::ZyGripperNode()+0x5c8>
   4990c:      	ldr	x1, [sp, #608]
   49910:      	add	x1, x1, #1    ; 0x4f001 "nput node_timers cannot be null"
   49914:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   49918:      	adrp	x1, 0x4f000 <ZyGripperNode::ZyGripperNode()+0x5e0>
   4991c:      	mov	x0, x21
   49920:      	add	x1, x1, #2560    ; 0x4fa00 "current_limit"
   49924:      	bl	0x16fd0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   49928:      	mov	x0, x20
   4992c:      	bl	0x170c0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   49930:      	mov	x0, #149533581377536
   49934:      	mov	x2, x20
   49938:      	movk	x0, #16579, lsl #48
   4993c:      	fmov	d0, x0
   49940:      	mov	x1, x21
   49944:      	mov	x0, x19
   49948:      	mov	w3, #0
   4994c:      	bl	0x29f20 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   49950:      	mov	x0, #149533581377536
   49954:      	movk	x0, #16579, lsl #48
   49958:      	fmov	d1, x0
   4995c:      	fdiv	d0, d0, d1
   49960:      	fcmpe	d0, #0.0
   49964:      	b.mi	0x4aa9c <ZyGripperNode::ZyGripperNode()+0x174c>
   49968:      	fmov	d1, #1.00000000
   4996c:      	fcmpe	d0, d1
   49970:      	b.gt	0x4ac48 <ZyGripperNode::ZyGripperNode()+0x18f8>
   49974:      	mov	x0, x20
   49978:      	str	d0, [x19, #1008]
   4997c:      	bl	0x28400 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   49980:      	ldr	x0, [sp, #592]
   49984:      	cmp	x0, x24
   49988:      	b.eq	0x49998 <ZyGripperNode::ZyGripperNode()+0x648>
   4998c:      	ldr	x1, [sp, #608]
   49990:      	add	x1, x1, #1    ; 0x4f001 "nput node_timers cannot be null"
   49994:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   49998:      	adrp	x28, 0x4f000 <ZyGripperNode::ZyGripperNode()+0x660>
   4999c:      	mov	x0, x21
   499a0:      	add	x1, x28, #2576    ; 0x4fa10 "control_rate_hz"
   499a4:      	bl	0x16fd0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   499a8:      	mov	x0, x20
   499ac:      	bl	0x170c0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   499b0:      	mov	x0, #70368744177664
   499b4:      	mov	x2, x20
   499b8:      	movk	x0, #16527, lsl #48
   499bc:      	fmov	d0, x0
   499c0:      	mov	x1, x21
   499c4:      	mov	x0, x19
   499c8:      	mov	w3, #0
   499cc:      	bl	0x29f20 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   499d0:      	add	x0, x28, #2576    ; 0x4fa10 "control_rate_hz"
   499d4:      	bl	0x28fc0 <(anonymous namespace)::positive_rate(double, char const*)>
   499d8:      	fmov	d8, d0
   499dc:      	mov	x0, x20
   499e0:      	bl	0x28400 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   499e4:      	ldr	x0, [sp, #592]
   499e8:      	cmp	x0, x24
   499ec:      	b.eq	0x499fc <ZyGripperNode::ZyGripperNode()+0x6ac>
   499f0:      	ldr	x1, [sp, #608]
   499f4:      	add	x1, x1, #1    ; 0x4f001 "nput node_timers cannot be null"
   499f8:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   499fc:      	adrp	x28, 0x4f000 <ZyGripperNode::ZyGripperNode()+0x6c4>
   49a00:      	mov	x0, x21
   49a04:      	add	x1, x28, #2592    ; 0x4fa20 "feedback_rate_hz"
   49a08:      	bl	0x16fd0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   49a0c:      	mov	x0, x20
   49a10:      	bl	0x170c0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   49a14:      	mov	x0, #4641240890982006784
   49a18:      	fmov	d0, x0
   49a1c:      	mov	x2, x20
   49a20:      	mov	x1, x21
   49a24:      	mov	x0, x19
   49a28:      	mov	w3, #0
   49a2c:      	bl	0x29f20 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   49a30:      	add	x0, x28, #2592    ; 0x4fa20 "feedback_rate_hz"
   49a34:      	bl	0x28fc0 <(anonymous namespace)::positive_rate(double, char const*)>
   49a38:      	fmov	d9, d0
   49a3c:      	mov	x0, x20
   49a40:      	bl	0x28400 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   49a44:      	ldr	x0, [sp, #592]
   49a48:      	cmp	x0, x24
   49a4c:      	b.eq	0x49a5c <ZyGripperNode::ZyGripperNode()+0x70c>
   49a50:      	ldr	x1, [sp, #608]
   49a54:      	add	x1, x1, #1    ; 0x4f001 "nput node_timers cannot be null"
   49a58:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   49a5c:      	adrp	x1, 0x4f000 <ZyGripperNode::ZyGripperNode()+0x724>
   49a60:      	mov	x0, x21
   49a64:      	add	x1, x1, #2616    ; 0x4fa38 "rx_frames_per_cycle"
   49a68:      	bl	0x16fd0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   49a6c:      	mov	x0, x20
   49a70:      	bl	0x170c0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   49a74:      	mov	x3, x20
   49a78:      	mov	x1, x21
   49a7c:      	mov	x0, x19
   49a80:      	mov	w4, #0
   49a84:      	mov	x2, #32
   49a88:      	bl	0x2a110 <auto rclcpp::Node::declare_parameter<long>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, long const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   49a8c:      	mov	x1, x0
   49a90:      	mov	x0, x20
   49a94:      	cmp	x1, #0
   49a98:      	csinc	x1, x1, xzr, gt
   49a9c:      	str	x1, [x19, #1032]
   49aa0:      	bl	0x28400 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   49aa4:      	ldr	x0, [sp, #592]
   49aa8:      	cmp	x0, x24
   49aac:      	b.eq	0x49abc <ZyGripperNode::ZyGripperNode()+0x76c>
   49ab0:      	ldr	x1, [sp, #608]
   49ab4:      	add	x1, x1, #1    ; 0x4f001 "nput node_timers cannot be null"
   49ab8:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   49abc:      	adrp	x1, 0x4f000 <ZyGripperNode::ZyGripperNode()+0x784>
   49ac0:      	mov	x0, x21
   49ac4:      	add	x1, x1, #2640    ; 0x4fa50 "auto_flip"
   49ac8:      	bl	0x16fd0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   49acc:      	mov	x0, x20
   49ad0:      	bl	0x170c0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   49ad4:      	mov	x3, x20
   49ad8:      	mov	x1, x21
   49adc:      	mov	x0, x19
   49ae0:      	mov	w4, #0
   49ae4:      	mov	w2, #0
   49ae8:      	bl	0x29d30 <auto rclcpp::Node::declare_parameter<bool>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, bool const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   49aec:      	strb	w0, [x19, #1040]
   49af0:      	mov	x0, x20
   49af4:      	bl	0x28400 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   49af8:      	ldr	x0, [sp, #592]
   49afc:      	cmp	x0, x24
   49b00:      	b.eq	0x49b10 <ZyGripperNode::ZyGripperNode()+0x7c0>
   49b04:      	ldr	x1, [sp, #608]
   49b08:      	add	x1, x1, #1    ; 0x4f001 "nput node_timers cannot be null"
   49b0c:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   49b10:      	adrp	x1, 0x4f000 <ZyGripperNode::ZyGripperNode()+0x7d8>
   49b14:      	mov	x0, x21
   49b18:      	add	x1, x1, #2656    ; 0x4fa60 "flip_interval"
   49b1c:      	bl	0x16fd0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   49b20:      	mov	x0, x20
   49b24:      	bl	0x170c0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   49b28:      	fmov	d0, #2.00000000
   49b2c:      	mov	x2, x20
   49b30:      	mov	x1, x21
   49b34:      	mov	x0, x19
   49b38:      	mov	w3, #0
   49b3c:      	bl	0x29f20 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   49b40:      	mov	x0, x20
   49b44:      	str	d0, [x19, #1048]
   49b48:      	bl	0x28400 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   49b4c:      	ldr	x0, [sp, #592]
   49b50:      	cmp	x0, x24
   49b54:      	b.eq	0x49b64 <ZyGripperNode::ZyGripperNode()+0x814>
   49b58:      	ldr	x1, [sp, #608]
   49b5c:      	add	x1, x1, #1    ; 0x4f001 "nput node_timers cannot be null"
   49b60:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   49b64:      	adrp	x1, 0x4f000 <ZyGripperNode::ZyGripperNode()+0x82c>
   49b68:      	mov	x0, x21
   49b6c:      	add	x1, x1, #2672    ; 0x4fa70 "auto_calibrate"
   49b70:      	bl	0x16fd0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   49b74:      	mov	x0, x20
   49b78:      	bl	0x170c0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   49b7c:      	mov	x3, x20
   49b80:      	mov	x1, x21
   49b84:      	mov	x0, x19
   49b88:      	mov	w4, #0
   49b8c:      	mov	w2, #0
   49b90:      	bl	0x29d30 <auto rclcpp::Node::declare_parameter<bool>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, bool const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   49b94:      	and	w28, w0, #0xff
   49b98:      	mov	x0, x20
   49b9c:      	bl	0x28400 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   49ba0:      	ldr	x0, [sp, #592]
   49ba4:      	cmp	x0, x24
   49ba8:      	b.eq	0x49bb8 <ZyGripperNode::ZyGripperNode()+0x868>
   49bac:      	ldr	x1, [sp, #608]
   49bb0:      	add	x1, x1, #1    ; 0x4f001 "nput node_timers cannot be null"
   49bb4:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   49bb8:      	adrp	x1, 0x4f000 <ZyGripperNode::ZyGripperNode()+0x880>
   49bbc:      	mov	x0, x21
   49bc0:      	add	x1, x1, #2688    ; 0x4fa80 "zero_force_on_shutdown"
   49bc4:      	bl	0x16fd0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   49bc8:      	mov	x0, x20
   49bcc:      	bl	0x170c0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   49bd0:      	mov	x3, x20
   49bd4:      	mov	x1, x21
   49bd8:      	mov	x0, x19
   49bdc:      	mov	w4, #0
   49be0:      	mov	w2, #0
   49be4:      	bl	0x29d30 <auto rclcpp::Node::declare_parameter<bool>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, bool const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   49be8:      	strb	w0, [x19, #1041]
   49bec:      	mov	x0, x20
   49bf0:      	bl	0x28400 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   49bf4:      	ldr	x0, [sp, #592]
   49bf8:      	cmp	x0, x24
   49bfc:      	b.eq	0x49c0c <ZyGripperNode::ZyGripperNode()+0x8bc>
   49c00:      	ldr	x1, [sp, #608]
   49c04:      	add	x1, x1, #1    ; 0x4f001 "nput node_timers cannot be null"
   49c08:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   49c0c:      	ldr	d1, [x19, #968]
   49c10:      	ldr	d0, [x19, #976]
   49c14:      	fcmpe	d1, d0
   49c18:      	b.gt	0x4b4c0 <ZyGripperNode::ZyGripperNode()+0x2170>
   49c1c:      	ldr	d1, [x19, #984]
   49c20:      	ldr	d0, [x19, #992]
   49c24:      	fcmpe	d1, d0
   49c28:      	b.gt	0x4b4c0 <ZyGripperNode::ZyGripperNode()+0x2170>
   49c2c:      	ldr	w2, [x19, #944]
   49c30:      	mov	x0, x22
   49c34:      	ldr	x1, [sp, #496]
   49c38:      	bl	0x4de40 <zy_channel_open>
   49c3c:      	tbnz	w0, #31, 0x4b2e8 <ZyGripperNode::ZyGripperNode()+0x1f98>
   49c40:      	ldr	w2, [x19, #948]
   49c44:      	mov	x0, x23
   49c48:      	ldr	x1, [sp, #528]
   49c4c:      	bl	0x4de40 <zy_channel_open>
   49c50:      	tbnz	w0, #31, 0x4ac68 <ZyGripperNode::ZyGripperNode()+0x1918>
   49c54:      	add	x13, x19, #1000
   49c58:      	ldr	s0, [x22, #8]
   49c5c:      	mov	x0, x22
   49c60:      	ldp	d1, d2, [x13]
   49c64:      	ldp	d3, d4, [x13, #16]
   49c68:      	fcvt	s1, d1
   49c6c:      	fcvt	s2, d2
   49c70:      	fcvt	s3, d3
   49c74:      	fcvt	s4, d4
   49c78:      	bl	0x4e014 <zy_channel_send>
   49c7c:      	adrp	x0, 0x55000 <ZyGripperNode::ZyGripperNode()+0x95c>
   49c80:      	add	x27, sp, #400
   49c84:      	ldr	q0, [x0, #4080]
   49c88:      	str	q0, [sp, #400]
   49c8c:      	b	0x49ca0 <ZyGripperNode::ZyGripperNode()+0x950>
   49c90:      	bl	0x152e0 <$x+0x9e0>    ; __errno_location@GLIBC_2.17
   49c94:      	ldr	w0, [x0]
   49c98:      	cmp	w0, #4
   49c9c:      	b.ne	0x49cb4 <ZyGripperNode::ZyGripperNode()+0x964>
   49ca0:      	mov	x1, x27
   49ca4:      	mov	x0, x27
   49ca8:      	bl	0x14f70 <$x+0x670>    ; nanosleep@GLIBC_2.17
   49cac:      	cmn	w0, #1
   49cb0:      	b.eq	0x49c90 <ZyGripperNode::ZyGripperNode()+0x940>
   49cb4:      	add	x12, x19, #1000
   49cb8:      	ldr	s0, [x23, #8]
   49cbc:      	mov	x0, x23
   49cc0:      	ldp	d1, d2, [x12]
   49cc4:      	ldp	d3, d4, [x12, #16]
   49cc8:      	fcvt	s1, d1
   49ccc:      	fcvt	s2, d2
   49cd0:      	fcvt	s3, d3
   49cd4:      	fcvt	s4, d4
   49cd8:      	bl	0x4e014 <zy_channel_send>
   49cdc:      	adrp	x0, 0x55000 <ZyGripperNode::ZyGripperNode()+0x9bc>
   49ce0:      	ldr	q0, [x0, #4080]
   49ce4:      	str	q0, [sp, #400]
   49ce8:      	b	0x49cfc <ZyGripperNode::ZyGripperNode()+0x9ac>
   49cec:      	bl	0x152e0 <$x+0x9e0>    ; __errno_location@GLIBC_2.17
   49cf0:      	ldr	w0, [x0]
   49cf4:      	cmp	w0, #4
   49cf8:      	b.ne	0x49d10 <ZyGripperNode::ZyGripperNode()+0x9c0>
   49cfc:      	mov	x1, x27
   49d00:      	mov	x0, x27
   49d04:      	bl	0x14f70 <$x+0x670>    ; nanosleep@GLIBC_2.17
   49d08:      	cmn	w0, #1
   49d0c:      	b.eq	0x49cec <ZyGripperNode::ZyGripperNode()+0x99c>
   49d10:      	ldr	d1, [x19, #968]
   49d14:      	ldr	d0, [x19, #984]
   49d18:      	str	d1, [x19, #952]
   49d1c:      	str	d0, [x19, #960]
   49d20:      	cbnz	w28, 0x4aabc <ZyGripperNode::ZyGripperNode()+0x176c>
   49d24:      	mov	x0, x27
   49d28:      	mov	x1, #10
   49d2c:      	bl	0x15840 <$x+0xf40>    ; rclcpp::KeepLast::KeepLast(unsigned long)
   49d30:      	adrp	x1, 0x56000 <ZyGripperNode::ZyGripperNode()+0xa14>
   49d34:      	add	x2, x1, #72    ; 0x56048 "message_age"
   49d38:      	add	x0, sp, #312
   49d3c:      	add	x2, x2, #104    ; 0x76068 .data.rel.ro
   49d40:      	mov	x1, x27
   49d44:      	str	x0, [sp, #8]
   49d48:      	bl	0x14960 <$x+0x60>    ; rclcpp::QoS::QoS(rclcpp::QoSInitialization const&, rmw_qos_profile_s const&)
   49d4c:      	adrp	x1, 0x4f000 <ZyGripperNode::ZyGripperNode()+0xa14>
   49d50:      	mov	x0, x21
   49d54:      	add	x1, x1, #3032    ; 0x4fbd8 "control/gripperValueL"
   49d58:      	bl	0x16fd0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   49d5c:      	adrp	x0, 0x4f000 <ZyGripperNode::ZyGripperNode()+0xa24>
   49d60:      	add	x0, x0, #3056    ; 0x4fbf0 "/statistics"
   49d64:      	add	x9, sp, #1584
   49d68:      	movi	v0.2s, #2
   49d6c:      	movi	v1.4s, #0
   49d70:      	mov	x5, #1
   49d74:      	ldr	x1, [x0]
   49d78:      	str	x1, [sp, #1816]
   49d7c:      	ldur	w1, [x0, #7]
   49d80:      	add	x0, sp, #1584
   49d84:      	mov	x2, #1000
   49d88:      	mov	x4, #2
   49d8c:      	add	x6, sp, #1816
   49d90:      	add	x7, sp, #1856
   49d94:      	stp	xzr, xzr, [x0, #32]
   49d98:      	mov	x3, #11
   49d9c:      	add	x8, sp, #1944
   49da0:      	str	xzr, [sp, #1632]
   49da4:      	add	x10, sp, #1912
   49da8:      	str	xzr, [sp, #1640]
   49dac:      	mov	x0, #24
   49db0:      	stp	xzr, xzr, [x9, #64]
   49db4:      	str	xzr, [sp, #1664]
   49db8:      	str	xzr, [sp, #1672]
   49dbc:      	stp	xzr, xzr, [x9, #96]
   49dc0:      	str	xzr, [sp, #1696]
   49dc4:      	str	xzr, [sp, #1704]
   49dc8:      	stp	xzr, xzr, [x9, #128]
   49dcc:      	str	xzr, [sp, #1728]
   49dd0:      	str	xzr, [sp, #1736]
   49dd4:      	str	x5, [sp, #1744]
   49dd8:      	stp	x6, x7, [sp, #16]
   49ddc:      	stur	q1, [x9, #168]
   49de0:      	add	x9, sp, #1800
   49de4:      	str	d0, [sp, #1768]
   49de8:      	str	q1, [sp, #1776]
   49dec:      	str	x4, [sp, #1792]
   49df0:      	strb	wzr, [sp, #1827]
   49df4:      	strb	wzr, [sp, #1856]
   49df8:      	stp	x6, x3, [x9]
   49dfc:      	stp	x2, x7, [x9, #32]
   49e00:      	add	x2, sp, #2096
   49e04:      	sub	x11, x2, #136
   49e08:      	str	x8, [sp, #32]
   49e0c:      	str	x19, [sp, #256]
   49e10:      	str	xzr, [sp, #1848]
   49e14:      	str	q1, [sp, #1872]
   49e18:      	str	xzr, [sp, #1888]
   49e1c:      	stp	xzr, xzr, [x2, #-200]
   49e20:      	stur	w1, [x6, #7]
   49e24:      	strb	wzr, [sp, #1944]
   49e28:      	stp	xzr, xzr, [x10]
   49e2c:      	stp	x8, xzr, [x10, #16]
   49e30:      	stp	q1, q1, [x11]
   49e34:      	stp	q1, q1, [x11, #32]
   49e38:      	str	xzr, [sp, #2024]
   49e3c:      	bl	0x150f0 <$x+0x7f0>    ; operator new(unsigned long)@GLIBCXX_3.4
   49e40:      	mov	x23, x0
   49e44:      	movi	v0.2s, #1
   49e48:      	adrp	x1, 0x73000 <ZyGripperNode::ZyGripperNode()+0xba0>
   49e4c:      	add	x1, x1, #4072    ; 0x73fe8 .data.rel.ro
   49e50:      	mov	x0, #144
   49e54:      	str	xzr, [sp, #400]
   49e58:      	str	x1, [x23]
   49e5c:      	str	d0, [x23, #8]
   49e60:      	bl	0x150f0 <$x+0x7f0>    ; operator new(unsigned long)@GLIBCXX_3.4
   49e64:      	movi	v1.2s, #1
   49e68:      	mov	x22, x0
   49e6c:      	mov	x28, x0
   49e70:      	adrp	x0, 0x74000 <ZyGripperNode::ZyGripperNode()+0xbcc>
   49e74:      	movi	v0.4s, #0
   49e78:      	add	x0, x0, #32    ; 0x74020 .data.rel.ro
   49e7c:      	adrp	x1, 0x73000 <ZyGripperNode::ZyGripperNode()+0xbd4>
   49e80:      	add	x1, x1, #3208    ; 0x73c88 .data.rel.ro
   49e84:      	str	d1, [x22, #8]
   49e88:      	str	x0, [x28], #16
   49e8c:      	mov	x0, #24
   49e90:      	stp	x1, xzr, [x22, #16]
   49e94:      	str	xzr, [x22, #32]
   49e98:      	str	q0, [x22, #48]
   49e9c:      	stur	q0, [x22, #72]
   49ea0:      	str	xzr, [x28, #80]
   49ea4:      	bl	0x150f0 <$x+0x7f0>    ; operator new(unsigned long)@GLIBCXX_3.4
   49ea8:      	movi	v0.2s, #1
   49eac:      	mov	x1, x0
   49eb0:      	mov	x2, x0
   49eb4:      	adrp	x0, 0x74000 <ZyGripperNode::ZyGripperNode()+0xc10>
   49eb8:      	add	x3, x0, #1040    ; 0x74410 .data.rel.ro
   49ebc:      	ldr	x0, [x22, #32]
   49ec0:      	str	d0, [x1, #8]
   49ec4:      	str	x3, [x2], #16
   49ec8:      	stp	x2, x1, [x22, #24]
   49ecc:      	cbz	x0, 0x49ed4 <ZyGripperNode::ZyGripperNode()+0xb84>
   49ed0:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   49ed4:      	mov	x0, #24
   49ed8:      	bl	0x150f0 <$x+0x7f0>    ; operator new(unsigned long)@GLIBCXX_3.4
   49edc:      	movi	v0.2s, #1
   49ee0:      	mov	x1, x0
   49ee4:      	mov	x2, x0
   49ee8:      	adrp	x0, 0x74000 <ZyGripperNode::ZyGripperNode()+0xc44>
   49eec:      	add	x3, x0, #1096    ; 0x74448 .data.rel.ro
   49ef0:      	ldr	x0, [x22, #56]
   49ef4:      	str	d0, [x1, #8]
   49ef8:      	str	x3, [x2], #16
   49efc:      	stp	x2, x1, [x22, #48]
   49f00:      	cbz	x0, 0x49f08 <ZyGripperNode::ZyGripperNode()+0xbb8>
   49f04:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   49f08:      	mov	x0, #24
   49f0c:      	bl	0x150f0 <$x+0x7f0>    ; operator new(unsigned long)@GLIBCXX_3.4
   49f10:      	movi	v0.2s, #1
   49f14:      	mov	x1, x0
   49f18:      	mov	x2, x0
   49f1c:      	adrp	x0, 0x74000 <ZyGripperNode::ZyGripperNode()+0xc78>
   49f20:      	add	x3, x0, #1152    ; 0x74480 .data.rel.ro
   49f24:      	ldr	x0, [x22, #80]
   49f28:      	str	d0, [x1, #8]
   49f2c:      	str	x3, [x2], #16
   49f30:      	stp	x2, x1, [x22, #72]
   49f34:      	cbz	x0, 0x49f3c <ZyGripperNode::ZyGripperNode()+0xbec>
   49f38:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   49f3c:      	add	x0, x22, #104
   49f40:      	mov	x8, x26
   49f44:      	str	x0, [sp, #40]
   49f48:      	bl	0x150b0 <$x+0x7b0>    ; rcutils_get_default_allocator
   49f4c:      	add	x2, x22, #104
   49f50:      	mov	x0, x23
   49f54:      	ldp	q0, q1, [x26]
   49f58:      	add	x23, sp, #256
   49f5c:      	ldr	x1, [x26, #32]
   49f60:      	str	x1, [x2, #32]
   49f64:      	stp	q0, q1, [x2]
   49f68:      	str	x23, [sp, #40]
   49f6c:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   49f70:      	ldr	x2, [sp, #8]
   49f74:      	mov	x3, x23
   49f78:      	add	x8, sp, #96
   49f7c:      	mov	x5, x27
   49f80:      	mov	x4, x20
   49f84:      	mov	x1, x21
   49f88:      	mov	x0, x19
   49f8c:      	stp	x28, x22, [sp, #400]
   49f90:      	bl	0x47fc0 <std::shared_ptr<rclcpp::Subscription<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void>, std_msgs::msg::Float32_<std::allocator<void> >, std_msgs::msg::Float32_<std::allocator<void> >, rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void> > > > rclcpp::Node::create_subscription<std_msgs::msg::Float32_<std::allocator<void> >, ZyGripperNode::ZyGripperNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >), std::allocator<void>, rclcpp::Subscription<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void>, std_msgs::msg::Float32_<std::allocator<void> >, std_msgs::msg::Float32_<std::allocator<void> >, rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void> > >, rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void> > >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::QoS const&, ZyGripperNode::ZyGripperNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >)&&, rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void> > const&, rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void> >::SharedPtr)>
   49f94:      	ldr	q0, [sp, #96]
   49f98:      	stp	xzr, xzr, [sp, #96]
   49f9c:      	ldr	x0, [x19, #1072]
   49fa0:      	stur	q0, [x25, #40]
   49fa4:      	cbz	x0, 0x49fb8 <ZyGripperNode::ZyGripperNode()+0xc68>
   49fa8:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   49fac:      	ldr	x0, [sp, #104]
   49fb0:      	cbz	x0, 0x49fb8 <ZyGripperNode::ZyGripperNode()+0xc68>
   49fb4:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   49fb8:      	ldr	x0, [sp, #408]
   49fbc:      	cbz	x0, 0x49fc4 <ZyGripperNode::ZyGripperNode()+0xc74>
   49fc0:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   49fc4:      	mov	x0, x20
   49fc8:      	bl	0x2aac0 <rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void> >::~SubscriptionOptionsWithAllocator()>
   49fcc:      	ldr	x0, [sp, #592]
   49fd0:      	cmp	x0, x24
   49fd4:      	b.eq	0x49fe4 <ZyGripperNode::ZyGripperNode()+0xc94>
   49fd8:      	ldr	x1, [sp, #608]
   49fdc:      	add	x1, x1, #1
   49fe0:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   49fe4:      	adrp	x1, 0x4f000 <ZyGripperNode::ZyGripperNode()+0xcac>
   49fe8:      	mov	x0, x21
   49fec:      	add	x1, x1, #3072    ; 0x4fc00 "control/gripperValueR"
   49ff0:      	bl	0x16fd0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   49ff4:      	add	x1, sp, #1584
   49ff8:      	adrp	x0, 0x4f000 <ZyGripperNode::ZyGripperNode()+0xcc0>
   49ffc:      	add	x0, x0, #3056    ; 0x4fbf0 "/statistics"
   4a000:      	mov	x2, #1
   4a004:      	movi	v0.4s, #0
   4a008:      	add	x4, sp, #1792
   4a00c:      	stp	xzr, xzr, [x1, #32]
   4a010:      	movi	v1.2s, #2
   4a014:      	ldur	w1, [x0, #7]
   4a018:      	ldr	x0, [x0]
   4a01c:      	str	x0, [sp, #1816]
   4a020:      	add	x0, sp, #1584
   4a024:      	str	xzr, [sp, #1632]
   4a028:      	str	xzr, [sp, #1640]
   4a02c:      	add	x5, sp, #1912
   4a030:      	ldr	x3, [sp, #24]
   4a034:      	stp	xzr, xzr, [x0, #64]
   4a038:      	str	xzr, [sp, #1664]
   4a03c:      	str	xzr, [sp, #1672]
   4a040:      	stp	xzr, xzr, [x0, #96]
   4a044:      	str	xzr, [sp, #1696]
   4a048:      	str	xzr, [sp, #1704]
   4a04c:      	stp	xzr, xzr, [x0, #128]
   4a050:      	mov	x0, #2
   4a054:      	str	x2, [sp, #1744]
   4a058:      	add	x2, sp, #1584
   4a05c:      	str	xzr, [sp, #1728]
   4a060:      	str	xzr, [sp, #1736]
   4a064:      	str	x19, [sp, #256]
   4a068:      	stur	q0, [x2, #168]
   4a06c:      	str	d1, [sp, #1768]
   4a070:      	str	q0, [sp, #1776]
   4a074:      	strb	wzr, [sp, #1827]
   4a078:      	strb	wzr, [sp, #1856]
   4a07c:      	ldr	x2, [sp, #16]
   4a080:      	stp	x0, x2, [x4]
   4a084:      	mov	x0, #11
   4a088:      	stp	x3, xzr, [x4, #48]
   4a08c:      	add	x3, sp, #2096
   4a090:      	sub	x6, x3, #136
   4a094:      	str	x0, [sp, #1808]
   4a098:      	mov	x0, #1000
   4a09c:      	str	x0, [sp, #1832]
   4a0a0:      	mov	x0, #24
   4a0a4:      	str	q0, [sp, #1872]
   4a0a8:      	str	xzr, [sp, #1888]
   4a0ac:      	stp	xzr, xzr, [x3, #-200]
   4a0b0:      	stur	w1, [x2, #7]
   4a0b4:      	strb	wzr, [sp, #1944]
   4a0b8:      	ldr	x1, [sp, #32]
   4a0bc:      	stp	xzr, xzr, [x5]
   4a0c0:      	stp	x1, xzr, [x5, #16]
   4a0c4:      	stp	q0, q0, [x6]
   4a0c8:      	stp	q0, q0, [x6, #32]
   4a0cc:      	str	xzr, [sp, #2024]
   4a0d0:      	bl	0x150f0 <$x+0x7f0>    ; operator new(unsigned long)@GLIBCXX_3.4
   4a0d4:      	mov	x23, x0
   4a0d8:      	movi	v0.2s, #1
   4a0dc:      	adrp	x0, 0x73000 <ZyGripperNode::ZyGripperNode()+0xe30>
   4a0e0:      	add	x1, x0, #4072    ; 0x73fe8 .data.rel.ro
   4a0e4:      	mov	x0, #144
   4a0e8:      	str	xzr, [sp, #400]
   4a0ec:      	str	x1, [x23]
   4a0f0:      	str	d0, [x23, #8]
   4a0f4:      	bl	0x150f0 <$x+0x7f0>    ; operator new(unsigned long)@GLIBCXX_3.4
   4a0f8:      	movi	v1.2s, #1
   4a0fc:      	mov	x22, x0
   4a100:      	mov	x3, x22
   4a104:      	adrp	x0, 0x74000 <ZyGripperNode::ZyGripperNode()+0xe5c>
   4a108:      	movi	v0.4s, #0
   4a10c:      	add	x2, x0, #32    ; 0x74020 .data.rel.ro
   4a110:      	adrp	x0, 0x73000 <ZyGripperNode::ZyGripperNode()+0xe64>
   4a114:      	add	x1, x0, #3208    ; 0x73c88 .data.rel.ro
   4a118:      	str	d1, [x22, #8]
   4a11c:      	mov	x0, #24
   4a120:      	str	x2, [x3], #16
   4a124:      	stp	x1, xzr, [x22, #16]
   4a128:      	str	xzr, [x22, #32]
   4a12c:      	str	q0, [x22, #48]
   4a130:      	stur	q0, [x22, #72]
   4a134:      	str	xzr, [x3, #80]
   4a138:      	str	x3, [sp, #16]
   4a13c:      	bl	0x150f0 <$x+0x7f0>    ; operator new(unsigned long)@GLIBCXX_3.4
   4a140:      	movi	v0.2s, #1
   4a144:      	mov	x2, x0
   4a148:      	mov	x3, x2
   4a14c:      	adrp	x0, 0x74000 <ZyGripperNode::ZyGripperNode()+0xea4>
   4a150:      	add	x1, x0, #1040    ; 0x74410 .data.rel.ro
   4a154:      	ldr	x0, [x22, #32]
   4a158:      	str	d0, [x2, #8]
   4a15c:      	str	x1, [x3], #16
   4a160:      	stp	x3, x2, [x22, #24]
   4a164:      	cbz	x0, 0x4a16c <ZyGripperNode::ZyGripperNode()+0xe1c>
   4a168:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4a16c:      	mov	x0, #24
   4a170:      	bl	0x150f0 <$x+0x7f0>    ; operator new(unsigned long)@GLIBCXX_3.4
   4a174:      	movi	v0.2s, #1
   4a178:      	mov	x2, x0
   4a17c:      	mov	x3, x2
   4a180:      	adrp	x0, 0x74000 <ZyGripperNode::ZyGripperNode()+0xed8>
   4a184:      	add	x1, x0, #1096    ; 0x74448 .data.rel.ro
   4a188:      	ldr	x0, [x22, #56]
   4a18c:      	str	d0, [x2, #8]
   4a190:      	str	x1, [x3], #16
   4a194:      	stp	x3, x2, [x22, #48]
   4a198:      	cbz	x0, 0x4a1a0 <ZyGripperNode::ZyGripperNode()+0xe50>
   4a19c:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4a1a0:      	mov	x0, #24
   4a1a4:      	bl	0x150f0 <$x+0x7f0>    ; operator new(unsigned long)@GLIBCXX_3.4
   4a1a8:      	movi	v0.2s, #1
   4a1ac:      	mov	x1, x0
   4a1b0:      	mov	x3, x1
   4a1b4:      	adrp	x0, 0x74000 <ZyGripperNode::ZyGripperNode()+0xf0c>
   4a1b8:      	add	x2, x0, #1152    ; 0x74480 .data.rel.ro
   4a1bc:      	ldr	x0, [x22, #80]
   4a1c0:      	str	d0, [x1, #8]
   4a1c4:      	str	x2, [x3], #16
   4a1c8:      	stp	x3, x1, [x22, #72]
   4a1cc:      	cbz	x0, 0x4a1d4 <ZyGripperNode::ZyGripperNode()+0xe84>
   4a1d0:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4a1d4:      	add	x28, x22, #104
   4a1d8:      	mov	x8, x26
   4a1dc:      	bl	0x150b0 <$x+0x7b0>    ; rcutils_get_default_allocator
   4a1e0:      	ldp	q0, q1, [x26]
   4a1e4:      	mov	x0, x23
   4a1e8:      	ldr	x1, [x26, #32]
   4a1ec:      	str	x1, [x28, #32]
   4a1f0:      	stp	q0, q1, [x28]
   4a1f4:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4a1f8:      	ldp	x2, x6, [sp, #8]
   4a1fc:      	add	x8, sp, #112
   4a200:      	ldr	x3, [sp, #40]
   4a204:      	mov	x5, x27
   4a208:      	mov	x4, x20
   4a20c:      	mov	x1, x21
   4a210:      	mov	x0, x19
   4a214:      	stp	x6, x22, [sp, #400]
   4a218:      	bl	0x491a0 <std::shared_ptr<rclcpp::Subscription<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void>, std_msgs::msg::Float32_<std::allocator<void> >, std_msgs::msg::Float32_<std::allocator<void> >, rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void> > > > rclcpp::Node::create_subscription<std_msgs::msg::Float32_<std::allocator<void> >, ZyGripperNode::ZyGripperNode()::'lambda0'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >), std::allocator<void>, rclcpp::Subscription<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void>, std_msgs::msg::Float32_<std::allocator<void> >, std_msgs::msg::Float32_<std::allocator<void> >, rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void> > >, rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void> > >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::QoS const&, ZyGripperNode::ZyGripperNode()::'lambda0'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >)&&, rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void> > const&, rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void> >::SharedPtr)>
   4a21c:      	ldr	q0, [sp, #112]
   4a220:      	stp	xzr, xzr, [sp, #112]
   4a224:      	ldr	x0, [x19, #1088]
   4a228:      	stur	q0, [x25, #56]
   4a22c:      	cbz	x0, 0x4a240 <ZyGripperNode::ZyGripperNode()+0xef0>
   4a230:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4a234:      	ldr	x0, [sp, #120]
   4a238:      	cbz	x0, 0x4a240 <ZyGripperNode::ZyGripperNode()+0xef0>
   4a23c:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4a240:      	ldr	x0, [sp, #408]
   4a244:      	cbz	x0, 0x4a24c <ZyGripperNode::ZyGripperNode()+0xefc>
   4a248:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4a24c:      	mov	x0, x20
   4a250:      	bl	0x2aac0 <rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void> >::~SubscriptionOptionsWithAllocator()>
   4a254:      	ldr	x0, [sp, #592]
   4a258:      	cmp	x0, x24
   4a25c:      	b.eq	0x4a26c <ZyGripperNode::ZyGripperNode()+0xf1c>
   4a260:      	ldr	x1, [sp, #608]
   4a264:      	add	x1, x1, #1    ; 0x4f001 "nput node_timers cannot be null"
   4a268:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   4a26c:      	adrp	x1, 0x4f000 <ZyGripperNode::ZyGripperNode()+0xf30>
   4a270:      	mov	x0, x21
   4a274:      	add	x1, x1, #3096    ; 0x4fc18 "info/gripper_feedback_L"
   4a278:      	bl	0x16fd0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   4a27c:      	mov	x0, x27
   4a280:      	mov	x1, #10
   4a284:      	bl	0x156b0 <$x+0xdb0>    ; rclcpp::QoS::QoS(unsigned long)
   4a288:      	mov	x5, #2
   4a28c:      	str	x5, [sp, #1616]
   4a290:      	add	x5, sp, #1584
   4a294:      	mov	x4, #1
   4a298:      	movi	v0.4s, #0
   4a29c:      	add	x22, sp, #1776
   4a2a0:      	add	x8, sp, #128
   4a2a4:      	mov	x3, x20
   4a2a8:      	stp	xzr, xzr, [x5, #40]
   4a2ac:      	mov	x2, x27
   4a2b0:      	mov	x1, x21
   4a2b4:      	str	xzr, [sp, #1640]
   4a2b8:      	mov	x0, x19
   4a2bc:      	str	xzr, [sp, #1648]
   4a2c0:      	stp	xzr, xzr, [x5, #72]
   4a2c4:      	str	xzr, [sp, #1672]
   4a2c8:      	str	xzr, [sp, #1680]
   4a2cc:      	stp	xzr, xzr, [x5, #104]
   4a2d0:      	str	xzr, [sp, #1704]
   4a2d4:      	str	xzr, [sp, #1712]
   4a2d8:      	str	x4, [sp, #1720]
   4a2dc:      	add	x4, sp, #2096
   4a2e0:      	str	q0, [sp, #1728]
   4a2e4:      	str	q0, [sp, #1744]
   4a2e8:      	str	x22, [sp, #1760]
   4a2ec:      	str	xzr, [sp, #1768]
   4a2f0:      	strb	wzr, [sp, #1776]
   4a2f4:      	str	q0, [sp, #1792]
   4a2f8:      	str	xzr, [sp, #1808]
   4a2fc:      	stp	xzr, xzr, [x5, #232]
   4a300:      	str	xzr, [sp, #1832]
   4a304:      	str	xzr, [sp, #1840]
   4a308:      	stur	q0, [x4, #-248]
   4a30c:      	stur	q0, [x4, #-232]
   4a310:      	stur	q0, [x4, #-216]
   4a314:      	bl	0x37c20 <std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > rclcpp::Node::create_publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void>, rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::QoS const&, rclcpp::PublisherOptionsWithAllocator<std::allocator<void> > const&)>
   4a318:      	ldr	q0, [sp, #128]
   4a31c:      	stp	xzr, xzr, [sp, #128]
   4a320:      	ldr	x0, [x19, #1104]
   4a324:      	stur	q0, [x25, #72]
   4a328:      	cbz	x0, 0x4a33c <ZyGripperNode::ZyGripperNode()+0xfec>
   4a32c:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4a330:      	ldr	x0, [sp, #136]
   4a334:      	cbz	x0, 0x4a33c <ZyGripperNode::ZyGripperNode()+0xfec>
   4a338:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4a33c:      	mov	x0, x20
   4a340:      	bl	0x30270 <rclcpp::PublisherOptionsWithAllocator<std::allocator<void> >::~PublisherOptionsWithAllocator()>
   4a344:      	ldr	x0, [sp, #592]
   4a348:      	cmp	x0, x24
   4a34c:      	b.eq	0x4a35c <ZyGripperNode::ZyGripperNode()+0x100c>
   4a350:      	ldr	x1, [sp, #608]
   4a354:      	add	x1, x1, #1    ; 0x4f001 "nput node_timers cannot be null"
   4a358:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   4a35c:      	adrp	x1, 0x4f000 <ZyGripperNode::ZyGripperNode()+0x1020>
   4a360:      	mov	x0, x21
   4a364:      	add	x1, x1, #3120    ; 0x4fc30 "info/gripper_feedback_R"
   4a368:      	bl	0x16fd0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   4a36c:      	mov	x0, x27
   4a370:      	mov	x1, #10
   4a374:      	bl	0x156b0 <$x+0xdb0>    ; rclcpp::QoS::QoS(unsigned long)
   4a378:      	mov	x5, #2
   4a37c:      	str	x5, [sp, #1616]
   4a380:      	add	x5, sp, #1584
   4a384:      	mov	x4, #1
   4a388:      	movi	v0.4s, #0
   4a38c:      	add	x8, sp, #144
   4a390:      	mov	x3, x20
   4a394:      	mov	x2, x27
   4a398:      	stp	xzr, xzr, [x5, #40]
   4a39c:      	mov	x1, x21
   4a3a0:      	mov	x0, x19
   4a3a4:      	str	xzr, [sp, #1640]
   4a3a8:      	str	xzr, [sp, #1648]
   4a3ac:      	stp	xzr, xzr, [x5, #72]
   4a3b0:      	str	xzr, [sp, #1672]
   4a3b4:      	str	xzr, [sp, #1680]
   4a3b8:      	stp	xzr, xzr, [x5, #104]
   4a3bc:      	str	xzr, [sp, #1704]
   4a3c0:      	str	xzr, [sp, #1712]
   4a3c4:      	str	x4, [sp, #1720]
   4a3c8:      	add	x4, sp, #2096
   4a3cc:      	str	q0, [sp, #1728]
   4a3d0:      	str	q0, [sp, #1744]
   4a3d4:      	str	x22, [sp, #1760]
   4a3d8:      	str	xzr, [sp, #1768]
   4a3dc:      	strb	wzr, [sp, #1776]
   4a3e0:      	str	q0, [sp, #1792]
   4a3e4:      	str	xzr, [sp, #1808]
   4a3e8:      	stp	xzr, xzr, [x5, #232]
   4a3ec:      	str	xzr, [sp, #1832]
   4a3f0:      	str	xzr, [sp, #1840]
   4a3f4:      	stur	q0, [x4, #-248]
   4a3f8:      	stur	q0, [x4, #-232]
   4a3fc:      	stur	q0, [x4, #-216]
   4a400:      	bl	0x37c20 <std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > rclcpp::Node::create_publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void>, rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::QoS const&, rclcpp::PublisherOptionsWithAllocator<std::allocator<void> > const&)>
   4a404:      	ldr	q0, [sp, #144]
   4a408:      	stp	xzr, xzr, [sp, #144]
   4a40c:      	ldr	x0, [x19, #1120]
   4a410:      	stur	q0, [x25, #88]
   4a414:      	cbz	x0, 0x4a428 <ZyGripperNode::ZyGripperNode()+0x10d8>
   4a418:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4a41c:      	ldr	x0, [sp, #152]
   4a420:      	cbz	x0, 0x4a428 <ZyGripperNode::ZyGripperNode()+0x10d8>
   4a424:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4a428:      	mov	x0, x20
   4a42c:      	bl	0x30270 <rclcpp::PublisherOptionsWithAllocator<std::allocator<void> >::~PublisherOptionsWithAllocator()>
   4a430:      	ldr	x0, [sp, #592]
   4a434:      	cmp	x0, x24
   4a438:      	b.eq	0x4a448 <ZyGripperNode::ZyGripperNode()+0x10f8>
   4a43c:      	ldr	x1, [sp, #608]
   4a440:      	add	x1, x1, #1    ; 0x4f001 "nput node_timers cannot be null"
   4a444:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   4a448:      	adrp	x1, 0x4f000 <ZyGripperNode::ZyGripperNode()+0x110c>
   4a44c:      	mov	x0, x21
   4a450:      	add	x1, x1, #3144    ; 0x4fc48 "info/gripper_feedback_L_err"
   4a454:      	bl	0x16fd0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   4a458:      	mov	x0, x27
   4a45c:      	mov	x1, #5
   4a460:      	bl	0x156b0 <$x+0xdb0>    ; rclcpp::QoS::QoS(unsigned long)
   4a464:      	mov	x5, #2
   4a468:      	str	x5, [sp, #1616]
   4a46c:      	add	x5, sp, #1584
   4a470:      	mov	x4, #1
   4a474:      	movi	v0.4s, #0
   4a478:      	add	x8, sp, #160
   4a47c:      	mov	x3, x20
   4a480:      	mov	x2, x27
   4a484:      	stp	xzr, xzr, [x5, #40]
   4a488:      	mov	x1, x21
   4a48c:      	mov	x0, x19
   4a490:      	str	xzr, [sp, #1640]
   4a494:      	str	xzr, [sp, #1648]
   4a498:      	stp	xzr, xzr, [x5, #72]
   4a49c:      	str	xzr, [sp, #1672]
   4a4a0:      	str	xzr, [sp, #1680]
   4a4a4:      	stp	xzr, xzr, [x5, #104]
   4a4a8:      	str	xzr, [sp, #1704]
   4a4ac:      	str	xzr, [sp, #1712]
   4a4b0:      	str	x4, [sp, #1720]
   4a4b4:      	add	x4, sp, #2096
   4a4b8:      	str	q0, [sp, #1728]
   4a4bc:      	str	q0, [sp, #1744]
   4a4c0:      	str	x22, [sp, #1760]
   4a4c4:      	str	xzr, [sp, #1768]
   4a4c8:      	strb	wzr, [sp, #1776]
   4a4cc:      	str	q0, [sp, #1792]
   4a4d0:      	str	xzr, [sp, #1808]
   4a4d4:      	stp	xzr, xzr, [x5, #232]
   4a4d8:      	str	xzr, [sp, #1832]
   4a4dc:      	str	xzr, [sp, #1840]
   4a4e0:      	stur	q0, [x4, #-248]
   4a4e4:      	stur	q0, [x4, #-232]
   4a4e8:      	stur	q0, [x4, #-216]
   4a4ec:      	bl	0x38220 <std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > rclcpp::Node::create_publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void>, rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::QoS const&, rclcpp::PublisherOptionsWithAllocator<std::allocator<void> > const&)>
   4a4f0:      	ldr	q0, [sp, #160]
   4a4f4:      	stp	xzr, xzr, [sp, #160]
   4a4f8:      	ldr	x0, [x19, #1136]
   4a4fc:      	stur	q0, [x25, #104]
   4a500:      	cbz	x0, 0x4a514 <ZyGripperNode::ZyGripperNode()+0x11c4>
   4a504:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4a508:      	ldr	x0, [sp, #168]
   4a50c:      	cbz	x0, 0x4a514 <ZyGripperNode::ZyGripperNode()+0x11c4>
   4a510:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4a514:      	mov	x0, x20
   4a518:      	bl	0x30270 <rclcpp::PublisherOptionsWithAllocator<std::allocator<void> >::~PublisherOptionsWithAllocator()>
   4a51c:      	ldr	x0, [sp, #592]
   4a520:      	cmp	x0, x24
   4a524:      	b.eq	0x4a534 <ZyGripperNode::ZyGripperNode()+0x11e4>
   4a528:      	ldr	x1, [sp, #608]
   4a52c:      	add	x1, x1, #1    ; 0x4f001 "nput node_timers cannot be null"
   4a530:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   4a534:      	adrp	x1, 0x4f000 <ZyGripperNode::ZyGripperNode()+0x11f8>
   4a538:      	mov	x0, x21
   4a53c:      	add	x1, x1, #3176    ; 0x4fc68 "info/gripper_feedback_R_err"
   4a540:      	bl	0x16fd0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   4a544:      	mov	x0, x27
   4a548:      	mov	x1, #5
   4a54c:      	bl	0x156b0 <$x+0xdb0>    ; rclcpp::QoS::QoS(unsigned long)
   4a550:      	mov	x5, #2
   4a554:      	str	x5, [sp, #1616]
   4a558:      	add	x5, sp, #1584
   4a55c:      	mov	x4, #1
   4a560:      	movi	v0.4s, #0
   4a564:      	add	x8, sp, #176
   4a568:      	mov	x3, x20
   4a56c:      	mov	x2, x27
   4a570:      	stp	xzr, xzr, [x5, #40]
   4a574:      	mov	x1, x21
   4a578:      	mov	x0, x19
   4a57c:      	str	xzr, [sp, #1640]
   4a580:      	str	xzr, [sp, #1648]
   4a584:      	stp	xzr, xzr, [x5, #72]
   4a588:      	str	xzr, [sp, #1672]
   4a58c:      	str	xzr, [sp, #1680]
   4a590:      	stp	xzr, xzr, [x5, #104]
   4a594:      	str	xzr, [sp, #1704]
   4a598:      	str	xzr, [sp, #1712]
   4a59c:      	str	x4, [sp, #1720]
   4a5a0:      	add	x4, sp, #2096
   4a5a4:      	str	q0, [sp, #1728]
   4a5a8:      	str	q0, [sp, #1744]
   4a5ac:      	str	x22, [sp, #1760]
   4a5b0:      	str	xzr, [sp, #1768]
   4a5b4:      	strb	wzr, [sp, #1776]
   4a5b8:      	str	q0, [sp, #1792]
   4a5bc:      	str	xzr, [sp, #1808]
   4a5c0:      	stp	xzr, xzr, [x5, #232]
   4a5c4:      	str	xzr, [sp, #1832]
   4a5c8:      	str	xzr, [sp, #1840]
   4a5cc:      	stur	q0, [x4, #-248]
   4a5d0:      	stur	q0, [x4, #-232]
   4a5d4:      	stur	q0, [x4, #-216]
   4a5d8:      	bl	0x38220 <std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > rclcpp::Node::create_publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void>, rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::QoS const&, rclcpp::PublisherOptionsWithAllocator<std::allocator<void> > const&)>
   4a5dc:      	ldr	q0, [sp, #176]
   4a5e0:      	stp	xzr, xzr, [sp, #176]
   4a5e4:      	ldr	x0, [x19, #1152]
   4a5e8:      	stur	q0, [x25, #120]
   4a5ec:      	cbz	x0, 0x4a600 <ZyGripperNode::ZyGripperNode()+0x12b0>
   4a5f0:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4a5f4:      	ldr	x0, [sp, #184]
   4a5f8:      	cbz	x0, 0x4a600 <ZyGripperNode::ZyGripperNode()+0x12b0>
   4a5fc:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4a600:      	mov	x0, x20
   4a604:      	bl	0x30270 <rclcpp::PublisherOptionsWithAllocator<std::allocator<void> >::~PublisherOptionsWithAllocator()>
   4a608:      	ldr	x0, [sp, #592]
   4a60c:      	cmp	x0, x24
   4a610:      	b.eq	0x4a620 <ZyGripperNode::ZyGripperNode()+0x12d0>
   4a614:      	ldr	x1, [sp, #608]
   4a618:      	add	x1, x1, #1    ; 0x4f001 "nput node_timers cannot be null"
   4a61c:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   4a620:      	adrp	x1, 0x4f000 <ZyGripperNode::ZyGripperNode()+0x12e4>
   4a624:      	mov	x0, x21
   4a628:      	add	x1, x1, #3208    ; 0x4fc88 "info/gripper_state_L"
   4a62c:      	bl	0x16fd0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   4a630:      	mov	x0, x27
   4a634:      	mov	x1, #5
   4a638:      	bl	0x156b0 <$x+0xdb0>    ; rclcpp::QoS::QoS(unsigned long)
   4a63c:      	mov	x5, #2
   4a640:      	str	x5, [sp, #1616]
   4a644:      	add	x5, sp, #1584
   4a648:      	mov	x4, #1
   4a64c:      	movi	v0.4s, #0
   4a650:      	add	x8, sp, #192
   4a654:      	mov	x3, x20
   4a658:      	mov	x2, x27
   4a65c:      	stp	xzr, xzr, [x5, #40]
   4a660:      	mov	x1, x21
   4a664:      	mov	x0, x19
   4a668:      	str	xzr, [sp, #1640]
   4a66c:      	str	xzr, [sp, #1648]
   4a670:      	stp	xzr, xzr, [x5, #72]
   4a674:      	str	xzr, [sp, #1672]
   4a678:      	str	xzr, [sp, #1680]
   4a67c:      	stp	xzr, xzr, [x5, #104]
   4a680:      	str	xzr, [sp, #1704]
   4a684:      	str	xzr, [sp, #1712]
   4a688:      	str	x4, [sp, #1720]
   4a68c:      	add	x4, sp, #2096
   4a690:      	str	q0, [sp, #1728]
   4a694:      	str	q0, [sp, #1744]
   4a698:      	str	x22, [sp, #1760]
   4a69c:      	str	xzr, [sp, #1768]
   4a6a0:      	strb	wzr, [sp, #1776]
   4a6a4:      	str	q0, [sp, #1792]
   4a6a8:      	str	xzr, [sp, #1808]
   4a6ac:      	stp	xzr, xzr, [x5, #232]
   4a6b0:      	str	xzr, [sp, #1832]
   4a6b4:      	str	xzr, [sp, #1840]
   4a6b8:      	stur	q0, [x4, #-248]
   4a6bc:      	stur	q0, [x4, #-232]
   4a6c0:      	stur	q0, [x4, #-216]
   4a6c4:      	bl	0x38220 <std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > rclcpp::Node::create_publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void>, rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::QoS const&, rclcpp::PublisherOptionsWithAllocator<std::allocator<void> > const&)>
   4a6c8:      	ldr	q0, [sp, #192]
   4a6cc:      	stp	xzr, xzr, [sp, #192]
   4a6d0:      	ldr	x0, [x19, #1168]
   4a6d4:      	stur	q0, [x25, #136]
   4a6d8:      	cbz	x0, 0x4a6ec <ZyGripperNode::ZyGripperNode()+0x139c>
   4a6dc:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4a6e0:      	ldr	x0, [sp, #200]
   4a6e4:      	cbz	x0, 0x4a6ec <ZyGripperNode::ZyGripperNode()+0x139c>
   4a6e8:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4a6ec:      	mov	x0, x20
   4a6f0:      	bl	0x30270 <rclcpp::PublisherOptionsWithAllocator<std::allocator<void> >::~PublisherOptionsWithAllocator()>
   4a6f4:      	ldr	x0, [sp, #592]
   4a6f8:      	cmp	x0, x24
   4a6fc:      	b.eq	0x4a70c <ZyGripperNode::ZyGripperNode()+0x13bc>
   4a700:      	ldr	x1, [sp, #608]
   4a704:      	add	x1, x1, #1    ; 0x4f001 "nput node_timers cannot be null"
   4a708:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   4a70c:      	adrp	x1, 0x4f000 <ZyGripperNode::ZyGripperNode()+0x13d0>
   4a710:      	mov	x0, x21
   4a714:      	add	x1, x1, #3232    ; 0x4fca0 "info/gripper_state_R"
   4a718:      	bl	0x16fd0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   4a71c:      	mov	x0, x27
   4a720:      	mov	x1, #5
   4a724:      	bl	0x156b0 <$x+0xdb0>    ; rclcpp::QoS::QoS(unsigned long)
   4a728:      	mov	x5, #2
   4a72c:      	str	x5, [sp, #1616]
   4a730:      	add	x5, sp, #1584
   4a734:      	mov	x4, #1
   4a738:      	movi	v0.4s, #0
   4a73c:      	add	x8, sp, #208
   4a740:      	mov	x3, x20
   4a744:      	mov	x2, x27
   4a748:      	stp	xzr, xzr, [x5, #40]
   4a74c:      	mov	x1, x21
   4a750:      	mov	x0, x19
   4a754:      	str	xzr, [sp, #1640]
   4a758:      	str	xzr, [sp, #1648]
   4a75c:      	stp	xzr, xzr, [x5, #72]
   4a760:      	str	xzr, [sp, #1672]
   4a764:      	str	xzr, [sp, #1680]
   4a768:      	stp	xzr, xzr, [x5, #104]
   4a76c:      	str	xzr, [sp, #1704]
   4a770:      	str	xzr, [sp, #1712]
   4a774:      	str	x4, [sp, #1720]
   4a778:      	add	x4, sp, #2096
   4a77c:      	str	q0, [sp, #1728]
   4a780:      	str	q0, [sp, #1744]
   4a784:      	str	x22, [sp, #1760]
   4a788:      	str	xzr, [sp, #1768]
   4a78c:      	strb	wzr, [sp, #1776]
   4a790:      	str	q0, [sp, #1792]
   4a794:      	str	xzr, [sp, #1808]
   4a798:      	stp	xzr, xzr, [x5, #232]
   4a79c:      	str	xzr, [sp, #1832]
   4a7a0:      	str	xzr, [sp, #1840]
   4a7a4:      	stur	q0, [x4, #-248]
   4a7a8:      	stur	q0, [x4, #-232]
   4a7ac:      	stur	q0, [x4, #-216]
   4a7b0:      	bl	0x38220 <std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > rclcpp::Node::create_publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void>, rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::QoS const&, rclcpp::PublisherOptionsWithAllocator<std::allocator<void> > const&)>
   4a7b4:      	ldr	q0, [sp, #208]
   4a7b8:      	stp	xzr, xzr, [sp, #208]
   4a7bc:      	ldr	x0, [x19, #1184]
   4a7c0:      	stur	q0, [x25, #152]
   4a7c4:      	cbz	x0, 0x4a7d8 <ZyGripperNode::ZyGripperNode()+0x1488>
   4a7c8:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4a7cc:      	ldr	x0, [sp, #216]
   4a7d0:      	cbz	x0, 0x4a7d8 <ZyGripperNode::ZyGripperNode()+0x1488>
   4a7d4:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4a7d8:      	mov	x0, x20
   4a7dc:      	bl	0x30270 <rclcpp::PublisherOptionsWithAllocator<std::allocator<void> >::~PublisherOptionsWithAllocator()>
   4a7e0:      	ldr	x0, [sp, #592]
   4a7e4:      	cmp	x0, x24
   4a7e8:      	b.eq	0x4a7f8 <ZyGripperNode::ZyGripperNode()+0x14a8>
   4a7ec:      	ldr	x1, [sp, #608]
   4a7f0:      	add	x1, x1, #1    ; 0x4f001 "nput node_timers cannot be null"
   4a7f4:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   4a7f8:      	adrp	x1, 0x4f000 <ZyGripperNode::ZyGripperNode()+0x14bc>
   4a7fc:      	mov	x0, x20
   4a800:      	add	x1, x1, #3256    ; 0x4fcb8 "control/reset_grippers"
   4a804:      	bl	0x16fd0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   4a808:      	ldr	x8, [sp, #40]
   4a80c:      	adrp	x0, 0x56000 <ZyGripperNode::ZyGripperNode()+0x14ec>
   4a810:      	add	x23, sp, #240
   4a814:      	add	x3, x0, #72    ; 0x56048 "message_age"
   4a818:      	add	x3, x3, #192
   4a81c:      	mov	x2, x23
   4a820:      	mov	x4, x27
   4a824:      	mov	x1, x20
   4a828:      	mov	x0, x19
   4a82c:      	str	x19, [sp, #240]
   4a830:      	stp	xzr, xzr, [sp, #400]
   4a834:      	bl	0x3f170 <rclcpp::Service<std_srvs::srv::Trigger>::SharedPtr rclcpp::Node::create_service<std_srvs::srv::Trigger, ZyGripperNode::ZyGripperNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, ZyGripperNode::ZyGripperNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)&&, rmw_qos_profile_s const&, std::shared_ptr<rclcpp::CallbackGroup>)>
   4a838:      	ldr	q0, [sp, #256]
   4a83c:      	stp	xzr, xzr, [sp, #256]
   4a840:      	ldr	x0, [x19, #1200]
   4a844:      	stur	q0, [x25, #168]
   4a848:      	cbz	x0, 0x4a85c <ZyGripperNode::ZyGripperNode()+0x150c>
   4a84c:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4a850:      	ldr	x0, [sp, #264]
   4a854:      	cbz	x0, 0x4a85c <ZyGripperNode::ZyGripperNode()+0x150c>
   4a858:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4a85c:      	ldr	x0, [sp, #408]
   4a860:      	cbz	x0, 0x4a868 <ZyGripperNode::ZyGripperNode()+0x1518>
   4a864:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4a868:      	ldr	x0, [sp, #1616]
   4a86c:      	add	x1, sp, #1632
   4a870:      	cmp	x0, x1
   4a874:      	b.eq	0x4a884 <ZyGripperNode::ZyGripperNode()+0x1534>
   4a878:      	ldr	x1, [sp, #1632]
   4a87c:      	add	x1, x1, #1    ; 0x4f001 "nput node_timers cannot be null"
   4a880:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   4a884:      	bl	0x15340 <$x+0xa40>    ; std::chrono::_V2::steady_clock::now()@GLIBCXX_3.4.19
   4a888:      	str	x0, [x19, #1056]
   4a88c:      	mov	x1, #225833675390976
   4a890:      	add	x26, sp, #264
   4a894:      	movk	x1, #16845, lsl #48
   4a898:      	fmov	d0, x1
   4a89c:      	add	x24, sp, #408
   4a8a0:      	mov	x1, x26
   4a8a4:      	fdiv	d0, d0, d8
   4a8a8:      	mov	x0, x24
   4a8ac:      	stp	xzr, xzr, [sp, #256]
   4a8b0:      	str	xzr, [sp, #400]
   4a8b4:      	fcvtzs	x22, d0
   4a8b8:      	bl	0x2a750 <std::__shared_count<(__gnu_cxx::_Lock_policy)2>::__shared_count(std::__shared_count<(__gnu_cxx::_Lock_policy)2> const&)>
   4a8bc:      	ldr	x3, [x19, #24]
   4a8c0:      	add	x8, sp, #224
   4a8c4:      	ldr	x4, [x19, #72]
   4a8c8:      	mov	x2, x27
   4a8cc:      	mov	x0, x22
   4a8d0:      	mov	x1, x19
   4a8d4:      	bl	0x33a60 <rclcpp::WallTimer<ZyGripperNode::ZyGripperNode()::'lambda2'(), nullptr>::SharedPtr rclcpp::create_wall_timer<long, std::ratio<1l, 1000000000l>, ZyGripperNode::ZyGripperNode()::'lambda2'()>(std::chrono::duration<long, std::ratio<1l, 1000000000l> >, ZyGripperNode::ZyGripperNode()::'lambda2'(), std::shared_ptr<rclcpp::CallbackGroup>, rclcpp::node_interfaces::NodeBaseInterface*, rclcpp::node_interfaces::NodeTimersInterface*)>
   4a8d8:      	ldr	x0, [sp, #408]
   4a8dc:      	cbz	x0, 0x4a8e4 <ZyGripperNode::ZyGripperNode()+0x1594>
   4a8e0:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4a8e4:      	ldr	q0, [sp, #224]
   4a8e8:      	stp	xzr, xzr, [sp, #224]
   4a8ec:      	ldr	x0, [x19, #1216]
   4a8f0:      	stur	q0, [x25, #184]
   4a8f4:      	cbz	x0, 0x4a908 <ZyGripperNode::ZyGripperNode()+0x15b8>
   4a8f8:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4a8fc:      	ldr	x0, [sp, #232]
   4a900:      	cbz	x0, 0x4a908 <ZyGripperNode::ZyGripperNode()+0x15b8>
   4a904:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4a908:      	ldr	x0, [sp, #264]
   4a90c:      	cbz	x0, 0x4a914 <ZyGripperNode::ZyGripperNode()+0x15c4>
   4a910:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4a914:      	mov	x0, #225833675390976
   4a918:      	mov	x1, x26
   4a91c:      	movk	x0, #16845, lsl #48
   4a920:      	fmov	d0, x0
   4a924:      	mov	x0, x24
   4a928:      	stp	xzr, xzr, [sp, #256]
   4a92c:      	fdiv	d0, d0, d9
   4a930:      	str	xzr, [sp, #400]
   4a934:      	fcvtzs	x22, d0
   4a938:      	bl	0x2a750 <std::__shared_count<(__gnu_cxx::_Lock_policy)2>::__shared_count(std::__shared_count<(__gnu_cxx::_Lock_policy)2> const&)>
   4a93c:      	ldr	x3, [x19, #24]
   4a940:      	mov	x8, x23
   4a944:      	ldr	x4, [x19, #72]
   4a948:      	mov	x2, x27
   4a94c:      	mov	x1, x19
   4a950:      	mov	x0, x22
   4a954:      	bl	0x33f40 <rclcpp::WallTimer<ZyGripperNode::ZyGripperNode()::'lambda3'(), nullptr>::SharedPtr rclcpp::create_wall_timer<long, std::ratio<1l, 1000000000l>, ZyGripperNode::ZyGripperNode()::'lambda3'()>(std::chrono::duration<long, std::ratio<1l, 1000000000l> >, ZyGripperNode::ZyGripperNode()::'lambda3'(), std::shared_ptr<rclcpp::CallbackGroup>, rclcpp::node_interfaces::NodeBaseInterface*, rclcpp::node_interfaces::NodeTimersInterface*)>
   4a958:      	ldr	x0, [sp, #408]
   4a95c:      	cbz	x0, 0x4a964 <ZyGripperNode::ZyGripperNode()+0x1614>
   4a960:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4a964:      	ldr	q0, [sp, #240]
   4a968:      	stp	xzr, xzr, [sp, #240]
   4a96c:      	ldr	x0, [x19, #1232]
   4a970:      	stur	q0, [x25, #200]
   4a974:      	cbz	x0, 0x4a988 <ZyGripperNode::ZyGripperNode()+0x1638>
   4a978:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4a97c:      	ldr	x0, [sp, #248]
   4a980:      	cbz	x0, 0x4a988 <ZyGripperNode::ZyGripperNode()+0x1638>
   4a984:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4a988:      	ldr	x0, [sp, #264]
   4a98c:      	cbz	x0, 0x4a994 <ZyGripperNode::ZyGripperNode()+0x1644>
   4a990:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4a994:      	adrp	x23, 0x76000 <ZyGripperNode::ZyGripperNode()+0x16f4>
   4a998:      	ldr	x0, [x23, #3856]
   4a99c:      	ldrb	w0, [x0]
   4a9a0:      	cbz	w0, 0x4ae0c <ZyGripperNode::ZyGripperNode()+0x1abc>
   4a9a4:      	mov	x8, x27
   4a9a8:      	mov	x0, x19
   4a9ac:      	bl	0x156c0 <$x+0xdc0>    ; rclcpp::Node::get_logger() const
   4a9b0:      	ldr	x0, [sp, #400]
   4a9b4:      	cbz	x0, 0x4a9bc <ZyGripperNode::ZyGripperNode()+0x166c>
   4a9b8:      	ldr	x0, [x0]
   4a9bc:      	mov	w1, #20
   4a9c0:      	bl	0x14ff0 <$x+0x6f0>    ; rcutils_logging_logger_is_enabled_for
   4a9c4:      	ldr	x1, [sp, #408]
   4a9c8:      	and	w22, w0, #0xff
   4a9cc:      	cbz	x1, 0x4a9d8 <ZyGripperNode::ZyGripperNode()+0x1688>
   4a9d0:      	mov	x0, x1
   4a9d4:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4a9d8:      	cbnz	w22, 0x4ad74 <ZyGripperNode::ZyGripperNode()+0x1a24>
   4a9dc:      	ldrb	w0, [x19, #1040]
   4a9e0:      	cbz	w0, 0x4aa24 <ZyGripperNode::ZyGripperNode()+0x16d4>
   4a9e4:      	ldr	x23, [x23, #3856]
   4a9e8:      	ldrb	w0, [x23]
   4a9ec:      	cbz	w0, 0x4af04 <ZyGripperNode::ZyGripperNode()+0x1bb4>
   4a9f0:      	mov	x8, x27
   4a9f4:      	mov	x0, x19
   4a9f8:      	bl	0x156c0 <$x+0xdc0>    ; rclcpp::Node::get_logger() const
   4a9fc:      	ldr	x0, [sp, #400]
   4aa00:      	cbz	x0, 0x4aa08 <ZyGripperNode::ZyGripperNode()+0x16b8>
   4aa04:      	ldr	x0, [x0]
   4aa08:      	mov	w1, #30
   4aa0c:      	bl	0x14ff0 <$x+0x6f0>    ; rcutils_logging_logger_is_enabled_for
   4aa10:      	and	w20, w0, #0xff
   4aa14:      	ldr	x0, [sp, #408]
   4aa18:      	cbz	x0, 0x4aa20 <ZyGripperNode::ZyGripperNode()+0x16d0>
   4aa1c:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4aa20:      	cbnz	w20, 0x4adcc <ZyGripperNode::ZyGripperNode()+0x1a7c>
   4aa24:      	ldr	x0, [sp, #528]
   4aa28:      	add	x1, sp, #544
   4aa2c:      	cmp	x0, x1
   4aa30:      	b.eq	0x4aa40 <ZyGripperNode::ZyGripperNode()+0x16f0>
   4aa34:      	ldr	x1, [sp, #544]
   4aa38:      	add	x1, x1, #1    ; 0x4f001 "nput node_timers cannot be null"
   4aa3c:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   4aa40:      	ldr	x0, [sp, #496]
   4aa44:      	add	x1, sp, #512
   4aa48:      	cmp	x0, x1
   4aa4c:      	b.eq	0x4aa5c <ZyGripperNode::ZyGripperNode()+0x170c>
   4aa50:      	ldr	x1, [sp, #512]
   4aa54:      	add	x1, x1, #1    ; 0x4f001 "nput node_timers cannot be null"
   4aa58:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   4aa5c:      	adrp	x0, 0x76000 <ZyGripperNode::ZyGripperNode()+0x17bc>
   4aa60:      	ldr	x0, [x0, #3864]
   4aa64:      	ldr	x2, [sp, #2648]
   4aa68:      	ldr	x1, [x0]
   4aa6c:      	subs	x2, x2, x1
   4aa70:      	mov	x1, #0
   4aa74:      	b.ne	0x4af80 <ZyGripperNode::ZyGripperNode()+0x1c30>
   4aa78:      	add	sp, sp, #2656
   4aa7c:      	ldp	x19, x20, [sp, #16]
   4aa80:      	ldp	x21, x22, [sp, #32]
   4aa84:      	ldp	x23, x24, [sp, #48]
   4aa88:      	ldp	x25, x26, [sp, #64]
   4aa8c:      	ldp	x27, x28, [sp, #80]
   4aa90:      	ldp	d8, d9, [sp, #96]
   4aa94:      	ldp	x29, x30, [sp], #112
   4aa98:      	ret
   4aa9c:      	movi	d0, #0000000000000000
   4aaa0:      	b	0x49974 <ZyGripperNode::ZyGripperNode()+0x624>
   4aaa4:      	movi	d0, #0000000000000000
   4aaa8:      	b	0x498f4 <ZyGripperNode::ZyGripperNode()+0x5a4>
   4aaac:      	movi	d0, #0000000000000000
   4aab0:      	b	0x4987c <ZyGripperNode::ZyGripperNode()+0x52c>
   4aab4:      	movi	d0, #0000000000000000
   4aab8:      	b	0x49804 <ZyGripperNode::ZyGripperNode()+0x4b4>
   4aabc:      	adrp	x0, 0x76000 <ZyGripperNode::ZyGripperNode()+0x181c>
   4aac0:      	ldr	x0, [x0, #3856]
   4aac4:      	ldrb	w0, [x0]
   4aac8:      	cbz	w0, 0x4ae88 <ZyGripperNode::ZyGripperNode()+0x1b38>
   4aacc:      	mov	x8, x27
   4aad0:      	mov	x0, x19
   4aad4:      	bl	0x156c0 <$x+0xdc0>    ; rclcpp::Node::get_logger() const
   4aad8:      	ldr	x0, [sp, #400]
   4aadc:      	cbz	x0, 0x4aae4 <ZyGripperNode::ZyGripperNode()+0x1794>
   4aae0:      	ldr	x0, [x0]
   4aae4:      	mov	w1, #30
   4aae8:      	bl	0x14ff0 <$x+0x6f0>    ; rcutils_logging_logger_is_enabled_for
   4aaec:      	ldr	x1, [sp, #408]
   4aaf0:      	and	w28, w0, #0xff
   4aaf4:      	cbz	x1, 0x4ab00 <ZyGripperNode::ZyGripperNode()+0x17b0>
   4aaf8:      	mov	x0, x1
   4aafc:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4ab00:      	cbnz	w28, 0x4ad34 <ZyGripperNode::ZyGripperNode()+0x19e4>
   4ab04:      	mov	w28, #50
   4ab08:      	fmov	s4, #1.00000000
   4ab0c:      	movi	v0.2s, #0
   4ab10:      	fmov	s2, #0.50000000
   4ab14:      	mov	x0, x22
   4ab18:      	fmov	s3, s4
   4ab1c:      	fmov	s1, s4
   4ab20:      	bl	0x4e014 <zy_channel_send>
   4ab24:      	fmov	s4, #1.00000000
   4ab28:      	movi	v0.2s, #0
   4ab2c:      	fmov	s2, #0.50000000
   4ab30:      	mov	x0, x23
   4ab34:      	fmov	s3, s4
   4ab38:      	fmov	s1, s4
   4ab3c:      	bl	0x4e014 <zy_channel_send>
   4ab40:      	mov	x0, x19
   4ab44:      	bl	0x466e0 <ZyGripperNode::receive_both()>
   4ab48:      	adrp	x0, 0x55000 <ZyGripperNode::ZyGripperNode()+0x1824>
   4ab4c:      	ldr	q0, [x0, #4064]
   4ab50:      	str	q0, [sp, #400]
   4ab54:      	b	0x4ab68 <ZyGripperNode::ZyGripperNode()+0x1818>
   4ab58:      	bl	0x152e0 <$x+0x9e0>    ; __errno_location@GLIBC_2.17
   4ab5c:      	ldr	w0, [x0]
   4ab60:      	cmp	w0, #4
   4ab64:      	b.ne	0x4ab7c <ZyGripperNode::ZyGripperNode()+0x182c>
   4ab68:      	mov	x1, x27
   4ab6c:      	mov	x0, x27
   4ab70:      	bl	0x14f70 <$x+0x670>    ; nanosleep@GLIBC_2.17
   4ab74:      	cmn	w0, #1
   4ab78:      	b.eq	0x4ab58 <ZyGripperNode::ZyGripperNode()+0x1808>
   4ab7c:      	subs	w28, w28, #1
   4ab80:      	b.ne	0x4ab08 <ZyGripperNode::ZyGripperNode()+0x17b8>
   4ab84:      	ldr	s1, [x19, #904]
   4ab88:      	mov	w28, #50
   4ab8c:      	ldr	s0, [x19, #928]
   4ab90:      	fcvt	d1, s1
   4ab94:      	fcvt	d0, s0
   4ab98:      	str	d1, [x19, #968]
   4ab9c:      	str	d0, [x19, #984]
   4aba0:      	fmov	s4, #1.00000000
   4aba4:      	fmov	s2, #0.50000000
   4aba8:      	mov	x0, x22
   4abac:      	fmov	s3, s4
   4abb0:      	fmov	s1, s4
   4abb4:      	fmov	s0, s4
   4abb8:      	bl	0x4e014 <zy_channel_send>
   4abbc:      	fmov	s4, #1.00000000
   4abc0:      	fmov	s2, #0.50000000
   4abc4:      	mov	x0, x23
   4abc8:      	fmov	s3, s4
   4abcc:      	fmov	s1, s4
   4abd0:      	fmov	s0, s4
   4abd4:      	bl	0x4e014 <zy_channel_send>
   4abd8:      	mov	x0, x19
   4abdc:      	bl	0x466e0 <ZyGripperNode::receive_both()>
   4abe0:      	adrp	x0, 0x55000 <ZyGripperNode::ZyGripperNode()+0x18bc>
   4abe4:      	ldr	q0, [x0, #4064]
   4abe8:      	str	q0, [sp, #400]
   4abec:      	b	0x4ac00 <ZyGripperNode::ZyGripperNode()+0x18b0>
   4abf0:      	bl	0x152e0 <$x+0x9e0>    ; __errno_location@GLIBC_2.17
   4abf4:      	ldr	w0, [x0]
   4abf8:      	cmp	w0, #4
   4abfc:      	b.ne	0x4ac14 <ZyGripperNode::ZyGripperNode()+0x18c4>
   4ac00:      	mov	x1, x27
   4ac04:      	mov	x0, x27
   4ac08:      	bl	0x14f70 <$x+0x670>    ; nanosleep@GLIBC_2.17
   4ac0c:      	cmn	w0, #1
   4ac10:      	b.eq	0x4abf0 <ZyGripperNode::ZyGripperNode()+0x18a0>
   4ac14:      	subs	w28, w28, #1
   4ac18:      	b.ne	0x4aba0 <ZyGripperNode::ZyGripperNode()+0x1850>
   4ac1c:      	ldr	s1, [x19, #904]
   4ac20:      	ldr	s0, [x19, #928]
   4ac24:      	ldr	d3, [x19, #968]
   4ac28:      	fcvt	d1, s1
   4ac2c:      	ldr	d2, [x19, #984]
   4ac30:      	fcvt	d0, s0
   4ac34:      	str	d3, [x19, #952]
   4ac38:      	str	d2, [x19, #960]
   4ac3c:      	str	d1, [x19, #976]
   4ac40:      	str	d0, [x19, #992]
   4ac44:      	b	0x49d24 <ZyGripperNode::ZyGripperNode()+0x9d4>
   4ac48:      	fmov	d0, d1
   4ac4c:      	b	0x49974 <ZyGripperNode::ZyGripperNode()+0x624>
   4ac50:      	fmov	d0, d1
   4ac54:      	b	0x4987c <ZyGripperNode::ZyGripperNode()+0x52c>
   4ac58:      	fmov	d0, d1
   4ac5c:      	b	0x498f4 <ZyGripperNode::ZyGripperNode()+0x5a4>
   4ac60:      	fmov	d0, d1
   4ac64:      	b	0x49804 <ZyGripperNode::ZyGripperNode()+0x4b4>
   4ac68:      	mov	x0, x22
   4ac6c:      	bl	0x4dfd0 <zy_channel_close>
   4ac70:      	mov	x0, #16
   4ac74:      	bl	0x14ce0 <$x+0x3e0>    ; __cxa_allocate_exception@CXXABI_1.3
   4ac78:      	ldr	x1, [sp, #24]
   4ac7c:      	mov	x22, x0
   4ac80:      	mov	x8, x20
   4ac84:      	adrp	x0, 0x4f000 <ZyGripperNode::ZyGripperNode()+0x1948>
   4ac88:      	add	x0, x0, #2808    ; 0x4faf8 "cannot open right CAN interface "
   4ac8c:      	bl	0x29130 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(char const*, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   4ac90:      	adrp	x1, 0x4e000 <ZyGripperNode::ZyGripperNode()+0x1950>
   4ac94:      	mov	x0, x20
   4ac98:      	mov	x8, x21
   4ac9c:      	add	x1, x1, #2856    ; 0x4eb28 ": "
   4aca0:      	bl	0x28f10 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >&&, char const*)>
   4aca4:      	bl	0x152e0 <$x+0x9e0>    ; __errno_location@GLIBC_2.17
   4aca8:      	ldr	w0, [x0]
   4acac:      	bl	0x14e10 <$x+0x510>    ; strerror@GLIBC_2.17
   4acb0:      	mov	x1, x0
   4acb4:      	mov	x8, x27
   4acb8:      	mov	x0, x21
   4acbc:      	bl	0x28f10 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >&&, char const*)>
   4acc0:      	mov	x1, x27
   4acc4:      	mov	x0, x22
   4acc8:      	bl	0x155d0 <$x+0xcd0>    ; std::runtime_error::runtime_error(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@GLIBCXX_3.4.21
   4accc:      	ldr	x1, [sp, #8]
   4acd0:      	ldr	x0, [sp, #560]
   4acd4:      	cmp	x0, x1
   4acd8:      	b.eq	0x4ace8 <ZyGripperNode::ZyGripperNode()+0x1998>
   4acdc:      	ldr	x1, [sp, #576]
   4ace0:      	add	x1, x1, #1
   4ace4:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   4ace8:      	ldr	x0, [sp, #592]
   4acec:      	cmp	x0, x24
   4acf0:      	b.eq	0x4ad00 <ZyGripperNode::ZyGripperNode()+0x19b0>
   4acf4:      	ldr	x1, [sp, #608]
   4acf8:      	add	x1, x1, #1
   4acfc:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   4ad00:      	ldr	x0, [sp, #1616]
   4ad04:      	add	x1, sp, #1632
   4ad08:      	cmp	x0, x1
   4ad0c:      	b.eq	0x4ad1c <ZyGripperNode::ZyGripperNode()+0x19cc>
   4ad10:      	ldr	x1, [sp, #1632]
   4ad14:      	add	x1, x1, #1
   4ad18:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   4ad1c:      	adrp	x2, 0x76000 <ZyGripperNode::ZyGripperNode()+0x1a7c>
   4ad20:      	adrp	x1, 0x76000 <ZyGripperNode::ZyGripperNode()+0x1a80>
   4ad24:      	mov	x0, x22
   4ad28:      	ldr	x2, [x2, #3936]
   4ad2c:      	ldr	x1, [x1, #4072]
   4ad30:      	bl	0x15680 <$x+0xd80>    ; __cxa_throw@CXXABI_1.3
   4ad34:      	mov	x8, x27
   4ad38:      	mov	x0, x19
   4ad3c:      	bl	0x156c0 <$x+0xdc0>    ; rclcpp::Node::get_logger() const
   4ad40:      	ldr	x2, [sp, #400]
   4ad44:      	cbz	x2, 0x4ad4c <ZyGripperNode::ZyGripperNode()+0x19fc>
   4ad48:      	ldr	x2, [x2]
   4ad4c:      	adrp	x3, 0x4f000 <ZyGripperNode::ZyGripperNode()+0x1a10>
   4ad50:      	adrp	x0, 0x77000 <ZyGripperNode::ZyGripperNode()+0x1ab4>
   4ad54:      	add	x3, x3, #2960    ; 0x4fb90 "ZY auto calibration enabled; the grippers will move during startup"
   4ad58:      	add	x0, x0, #560    ; 0x77230 .data
   4ad5c:      	mov	w1, #30
   4ad60:      	bl	0x15150 <$x+0x850>    ; rcutils_log
   4ad64:      	ldr	x0, [sp, #408]
   4ad68:      	cbz	x0, 0x4ab04 <ZyGripperNode::ZyGripperNode()+0x17b4>
   4ad6c:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4ad70:      	b	0x4ab04 <ZyGripperNode::ZyGripperNode()+0x17b4>
   4ad74:      	mov	x8, x27
   4ad78:      	mov	x0, x19
   4ad7c:      	bl	0x156c0 <$x+0xdc0>    ; rclcpp::Node::get_logger() const
   4ad80:      	ldr	x2, [sp, #400]
   4ad84:      	cbz	x2, 0x4ad8c <ZyGripperNode::ZyGripperNode()+0x1a3c>
   4ad88:      	ldr	x2, [x2]
   4ad8c:      	fmov	d1, d9
   4ad90:      	fmov	d0, d8
   4ad94:      	ldr	w5, [x19, #944]
   4ad98:      	ldr	w7, [x19, #948]
   4ad9c:      	adrp	x3, 0x4f000 <ZyGripperNode::ZyGripperNode()+0x1a60>
   4ada0:      	ldr	x4, [sp, #496]
   4ada4:      	adrp	x0, 0x77000 <ZyGripperNode::ZyGripperNode()+0x1b08>
   4ada8:      	ldr	x6, [sp, #528]
   4adac:      	add	x3, x3, #3392    ; 0x4fd40 "Native ZY gripper ready: control=%.1f Hz feedback=%.1f Hz left=%s/%u right=%s/%u"
   4adb0:      	add	x0, x0, #672    ; 0x772a0 .data
   4adb4:      	mov	w1, #20
   4adb8:      	bl	0x15150 <$x+0x850>    ; rcutils_log
   4adbc:      	ldr	x0, [sp, #408]
   4adc0:      	cbz	x0, 0x4a9dc <ZyGripperNode::ZyGripperNode()+0x168c>
   4adc4:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4adc8:      	b	0x4a9dc <ZyGripperNode::ZyGripperNode()+0x168c>
   4adcc:      	mov	x8, x27
   4add0:      	mov	x0, x19
   4add4:      	bl	0x156c0 <$x+0xdc0>    ; rclcpp::Node::get_logger() const
   4add8:      	ldr	x2, [sp, #400]
   4addc:      	cbz	x2, 0x4ade4 <ZyGripperNode::ZyGripperNode()+0x1a94>
   4ade0:      	ldr	x2, [x2]
   4ade4:      	adrp	x3, 0x4f000 <ZyGripperNode::ZyGripperNode()+0x1aa8>
   4ade8:      	adrp	x0, 0x77000 <ZyGripperNode::ZyGripperNode()+0x1b4c>
   4adec:      	add	x3, x3, #3592    ; 0x4fe08 "auto_flip is enabled; teleop commands will be overwritten"
   4adf0:      	add	x0, x0, #648    ; 0x77288 .data
   4adf4:      	mov	w1, #30
   4adf8:      	bl	0x15150 <$x+0x850>    ; rcutils_log
   4adfc:      	ldr	x0, [sp, #408]
   4ae00:      	cbz	x0, 0x4aa24 <ZyGripperNode::ZyGripperNode()+0x16d4>
   4ae04:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4ae08:      	b	0x4aa24 <ZyGripperNode::ZyGripperNode()+0x16d4>
   4ae0c:      	bl	0x14ad0 <$x+0x1d0>    ; rcutils_logging_initialize
   4ae10:      	cbz	w0, 0x4a9a4 <ZyGripperNode::ZyGripperNode()+0x1654>
   4ae14:      	adrp	x28, 0x76000 <ZyGripperNode::ZyGripperNode()+0x1b74>
   4ae18:      	adrp	x0, 0x4f000 <ZyGripperNode::ZyGripperNode()+0x1adc>
   4ae1c:      	mov	x2, #105
   4ae20:      	add	x0, x0, #3280    ; 0x4fcd0 "[rcutils|/usr/src/gento-apex-tool/zy_gripper_py/src/zy_gripper_node.cpp:129] error initializing logging: "
   4ae24:      	ldr	x3, [x28, #4048]
   4ae28:      	mov	x1, #1
   4ae2c:      	ldr	x3, [x3]
   4ae30:      	bl	0x156d0 <$x+0xdd0>    ; fwrite@GLIBC_2.17
   4ae34:      	mov	x8, x21
   4ae38:      	bl	0x14e00 <$x+0x500>    ; rcutils_get_error_string
   4ae3c:      	mov	x8, x20
   4ae40:      	bl	0x14e00 <$x+0x500>    ; rcutils_get_error_string
   4ae44:      	mov	x0, x20
   4ae48:      	bl	0x14ac0 <$x+0x1c0>    ; strlen@GLIBC_2.17
   4ae4c:      	ldr	x3, [x28, #4048]
   4ae50:      	mov	x2, x0
   4ae54:      	mov	x1, #1
   4ae58:      	mov	x0, x21
   4ae5c:      	ldr	x3, [x3]
   4ae60:      	bl	0x156d0 <$x+0xdd0>    ; fwrite@GLIBC_2.17
   4ae64:      	ldr	x28, [x28, #4048]
   4ae68:      	adrp	x0, 0x4f000 <ZyGripperNode::ZyGripperNode()+0x1b2c>
   4ae6c:      	mov	x2, #1
   4ae70:      	add	x0, x0, #1552    ; 0x4f610 .rodata
   4ae74:      	mov	x1, x2
   4ae78:      	ldr	x3, [x28]
   4ae7c:      	bl	0x156d0 <$x+0xdd0>    ; fwrite@GLIBC_2.17
   4ae80:      	bl	0x15120 <$x+0x820>    ; rcutils_reset_error
   4ae84:      	b	0x4a9a4 <ZyGripperNode::ZyGripperNode()+0x1654>
   4ae88:      	bl	0x14ad0 <$x+0x1d0>    ; rcutils_logging_initialize
   4ae8c:      	cbz	w0, 0x4aacc <ZyGripperNode::ZyGripperNode()+0x177c>
   4ae90:      	adrp	x28, 0x76000 <ZyGripperNode::ZyGripperNode()+0x1bf0>
   4ae94:      	adrp	x0, 0x4f000 <ZyGripperNode::ZyGripperNode()+0x1b58>
   4ae98:      	mov	x2, #105
   4ae9c:      	add	x0, x0, #2848    ; 0x4fb20 "[rcutils|/usr/src/gento-apex-tool/zy_gripper_py/src/zy_gripper_node.cpp:203] error initializing logging: "
   4aea0:      	ldr	x3, [x28, #4048]
   4aea4:      	mov	x1, #1
   4aea8:      	ldr	x3, [x3]
   4aeac:      	bl	0x156d0 <$x+0xdd0>    ; fwrite@GLIBC_2.17
   4aeb0:      	mov	x8, x20
   4aeb4:      	bl	0x14e00 <$x+0x500>    ; rcutils_get_error_string
   4aeb8:      	mov	x8, x21
   4aebc:      	bl	0x14e00 <$x+0x500>    ; rcutils_get_error_string
   4aec0:      	mov	x0, x21
   4aec4:      	bl	0x14ac0 <$x+0x1c0>    ; strlen@GLIBC_2.17
   4aec8:      	ldr	x3, [x28, #4048]
   4aecc:      	mov	x2, x0
   4aed0:      	mov	x1, #1
   4aed4:      	mov	x0, x20
   4aed8:      	ldr	x3, [x3]
   4aedc:      	bl	0x156d0 <$x+0xdd0>    ; fwrite@GLIBC_2.17
   4aee0:      	ldr	x28, [x28, #4048]
   4aee4:      	adrp	x0, 0x4f000 <ZyGripperNode::ZyGripperNode()+0x1ba8>
   4aee8:      	mov	x2, #1
   4aeec:      	add	x0, x0, #1552    ; 0x4f610 .rodata
   4aef0:      	mov	x1, x2
   4aef4:      	ldr	x3, [x28]
   4aef8:      	bl	0x156d0 <$x+0xdd0>    ; fwrite@GLIBC_2.17
   4aefc:      	bl	0x15120 <$x+0x820>    ; rcutils_reset_error
   4af00:      	b	0x4aacc <ZyGripperNode::ZyGripperNode()+0x177c>
   4af04:      	bl	0x14ad0 <$x+0x1d0>    ; rcutils_logging_initialize
   4af08:      	cbz	w0, 0x4a9f0 <ZyGripperNode::ZyGripperNode()+0x16a0>
   4af0c:      	adrp	x28, 0x76000 <ZyGripperNode::ZyGripperNode()+0x1c6c>
   4af10:      	adrp	x0, 0x4f000 <ZyGripperNode::ZyGripperNode()+0x1bd4>
   4af14:      	mov	x2, #105
   4af18:      	add	x0, x0, #3480    ; 0x4fd98 "[rcutils|/usr/src/gento-apex-tool/zy_gripper_py/src/zy_gripper_node.cpp:134] error initializing logging: "
   4af1c:      	ldr	x3, [x28, #4048]
   4af20:      	mov	x1, #1
   4af24:      	ldr	x3, [x3]
   4af28:      	bl	0x156d0 <$x+0xdd0>    ; fwrite@GLIBC_2.17
   4af2c:      	mov	x8, x21
   4af30:      	bl	0x14e00 <$x+0x500>    ; rcutils_get_error_string
   4af34:      	mov	x8, x20
   4af38:      	bl	0x14e00 <$x+0x500>    ; rcutils_get_error_string
   4af3c:      	mov	x0, x20
   4af40:      	bl	0x14ac0 <$x+0x1c0>    ; strlen@GLIBC_2.17
   4af44:      	ldr	x3, [x28, #4048]
   4af48:      	mov	x2, x0
   4af4c:      	mov	x1, #1
   4af50:      	mov	x0, x21
   4af54:      	ldr	x3, [x3]
   4af58:      	bl	0x156d0 <$x+0xdd0>    ; fwrite@GLIBC_2.17
   4af5c:      	ldr	x28, [x28, #4048]
   4af60:      	adrp	x0, 0x4f000 <ZyGripperNode::ZyGripperNode()+0x1c24>
   4af64:      	mov	x2, #1
   4af68:      	add	x0, x0, #1552    ; 0x4f610 .rodata
   4af6c:      	mov	x1, x2
   4af70:      	ldr	x3, [x28]
   4af74:      	bl	0x156d0 <$x+0xdd0>    ; fwrite@GLIBC_2.17
   4af78:      	bl	0x15120 <$x+0x820>    ; rcutils_reset_error
   4af7c:      	b	0x4a9f0 <ZyGripperNode::ZyGripperNode()+0x16a0>
   4af80:      	bl	0x14b20 <$x+0x220>    ; __stack_chk_fail@GLIBC_2.17
   4af84:      	mov	x1, x0
   4af88:      	mov	x0, x20
   4af8c:      	mov	x20, x1
   4af90:      	bl	0x28400 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   4af94:      	ldr	x0, [sp, #592]
   4af98:      	cmp	x0, x24
   4af9c:      	b.eq	0x4afac <ZyGripperNode::ZyGripperNode()+0x1c5c>
   4afa0:      	ldr	x1, [sp, #608]
   4afa4:      	add	x1, x1, #1    ; 0x76001 .data.rel.ro
   4afa8:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   4afac:      	ldr	x0, [sp, #528]
   4afb0:      	add	x1, sp, #544
   4afb4:      	cmp	x0, x1
   4afb8:      	b.eq	0x4afc8 <ZyGripperNode::ZyGripperNode()+0x1c78>
   4afbc:      	ldr	x1, [sp, #544]
   4afc0:      	add	x1, x1, #1    ; 0x76001 .data.rel.ro
   4afc4:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   4afc8:      	ldr	x0, [sp, #496]
   4afcc:      	add	x1, sp, #512
   4afd0:      	cmp	x0, x1
   4afd4:      	b.eq	0x4afe4 <ZyGripperNode::ZyGripperNode()+0x1c94>
   4afd8:      	ldr	x1, [sp, #512]
   4afdc:      	add	x1, x1, #1    ; 0x76001 .data.rel.ro
   4afe0:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   4afe4:      	ldr	x0, [x19, #1232]
   4afe8:      	cbz	x0, 0x4aff0 <ZyGripperNode::ZyGripperNode()+0x1ca0>
   4afec:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4aff0:      	ldr	x0, [x19, #1216]
   4aff4:      	cbz	x0, 0x4affc <ZyGripperNode::ZyGripperNode()+0x1cac>
   4aff8:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4affc:      	ldr	x0, [x19, #1200]
   4b000:      	cbz	x0, 0x4b008 <ZyGripperNode::ZyGripperNode()+0x1cb8>
   4b004:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4b008:      	ldr	x0, [x19, #1184]
   4b00c:      	cbz	x0, 0x4b014 <ZyGripperNode::ZyGripperNode()+0x1cc4>
   4b010:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4b014:      	ldr	x0, [x19, #1168]
   4b018:      	cbz	x0, 0x4b020 <ZyGripperNode::ZyGripperNode()+0x1cd0>
   4b01c:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4b020:      	ldr	x0, [x19, #1152]
   4b024:      	cbz	x0, 0x4b02c <ZyGripperNode::ZyGripperNode()+0x1cdc>
   4b028:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4b02c:      	ldr	x0, [x19, #1136]
   4b030:      	cbz	x0, 0x4b038 <ZyGripperNode::ZyGripperNode()+0x1ce8>
   4b034:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4b038:      	ldr	x0, [x19, #1120]
   4b03c:      	cbz	x0, 0x4b044 <ZyGripperNode::ZyGripperNode()+0x1cf4>
   4b040:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4b044:      	ldr	x0, [x19, #1104]
   4b048:      	cbz	x0, 0x4b050 <ZyGripperNode::ZyGripperNode()+0x1d00>
   4b04c:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4b050:      	ldr	x0, [x19, #1088]
   4b054:      	cbz	x0, 0x4b05c <ZyGripperNode::ZyGripperNode()+0x1d0c>
   4b058:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4b05c:      	ldr	x0, [x19, #1072]
   4b060:      	cbz	x0, 0x4b068 <ZyGripperNode::ZyGripperNode()+0x1d18>
   4b064:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4b068:      	mov	x0, x19
   4b06c:      	bl	0x14a50 <$x+0x150>    ; rclcpp::Node::~Node()
   4b070:      	mov	x0, x20
   4b074:      	bl	0x156e0 <$x+0xde0>    ; _Unwind_Resume@GCC_3.0
   4b078:      	b	0x4af84 <ZyGripperNode::ZyGripperNode()+0x1c34>
   4b07c:      	mov	x20, x0
   4b080:      	b	0x4af94 <ZyGripperNode::ZyGripperNode()+0x1c44>
   4b084:      	ldr	x1, [x22, #80]
   4b088:      	mov	x21, x0
   4b08c:      	cbz	x1, 0x4b098 <ZyGripperNode::ZyGripperNode()+0x1d48>
   4b090:      	mov	x0, x1
   4b094:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4b098:      	ldr	x0, [x22, #56]
   4b09c:      	cbz	x0, 0x4b0a4 <ZyGripperNode::ZyGripperNode()+0x1d54>
   4b0a0:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4b0a4:      	ldr	x0, [x22, #32]
   4b0a8:      	cbz	x0, 0x4b0b0 <ZyGripperNode::ZyGripperNode()+0x1d60>
   4b0ac:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4b0b0:      	mov	x0, x23
   4b0b4:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4b0b8:      	mov	x0, x22
   4b0bc:      	mov	x1, #144
   4b0c0:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   4b0c4:      	b	0x4b1b0 <ZyGripperNode::ZyGripperNode()+0x1e60>
   4b0c8:      	mov	x20, x0
   4b0cc:      	ldr	x1, [sp, #8]
   4b0d0:      	ldr	x0, [sp, #560]
   4b0d4:      	cmp	x0, x1
   4b0d8:      	b.eq	0x4afc8 <ZyGripperNode::ZyGripperNode()+0x1c78>
   4b0dc:      	ldr	x1, [sp, #576]
   4b0e0:      	add	x1, x1, #1    ; 0x76001 .data.rel.ro
   4b0e4:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   4b0e8:      	b	0x4afc8 <ZyGripperNode::ZyGripperNode()+0x1c78>
   4b0ec:      	mov	x20, x0
   4b0f0:      	b	0x4afc8 <ZyGripperNode::ZyGripperNode()+0x1c78>
   4b0f4:      	mov	x19, x0
   4b0f8:      	mov	x0, x20
   4b0fc:      	bl	0x2dc80 <rclcpp::NodeOptions::~NodeOptions()>
   4b100:      	ldr	x0, [sp, #592]
   4b104:      	add	x1, sp, #608
   4b108:      	cmp	x0, x1
   4b10c:      	b.eq	0x4b11c <ZyGripperNode::ZyGripperNode()+0x1dcc>
   4b110:      	ldr	x1, [sp, #608]
   4b114:      	add	x1, x1, #1    ; 0x76001 .data.rel.ro
   4b118:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   4b11c:      	mov	x0, x19
   4b120:      	bl	0x156e0 <$x+0xde0>    ; _Unwind_Resume@GCC_3.0
   4b124:      	mov	x20, x0
   4b128:      	b	0x4afac <ZyGripperNode::ZyGripperNode()+0x1c5c>
   4b12c:      	mov	x1, x0
   4b130:      	mov	x0, x20
   4b134:      	mov	x20, x1
   4b138:      	bl	0x28400 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   4b13c:      	ldr	x0, [sp, #592]
   4b140:      	cmp	x0, x24
   4b144:      	b.eq	0x4b0cc <ZyGripperNode::ZyGripperNode()+0x1d7c>
   4b148:      	ldr	x1, [sp, #608]
   4b14c:      	add	x1, x1, #1    ; 0x76001 .data.rel.ro
   4b150:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   4b154:      	b	0x4b0cc <ZyGripperNode::ZyGripperNode()+0x1d7c>
   4b158:      	mov	x20, x0
   4b15c:      	b	0x4b13c <ZyGripperNode::ZyGripperNode()+0x1dec>
   4b160:      	mov	x19, x0
   4b164:      	b	0x4b100 <ZyGripperNode::ZyGripperNode()+0x1db0>
   4b168:      	mov	x20, x0
   4b16c:      	b	0x4afe4 <ZyGripperNode::ZyGripperNode()+0x1c94>
   4b170:      	mov	x20, x0
   4b174:      	ldr	x0, [sp, #560]
   4b178:      	add	x1, sp, #576
   4b17c:      	cmp	x0, x1
   4b180:      	b.eq	0x4afe4 <ZyGripperNode::ZyGripperNode()+0x1c94>
   4b184:      	ldr	x1, [sp, #576]
   4b188:      	add	x1, x1, #1    ; 0x76001 .data.rel.ro
   4b18c:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   4b190:      	b	0x4afe4 <ZyGripperNode::ZyGripperNode()+0x1c94>
   4b194:      	mov	x20, x0
   4b198:      	b	0x4af94 <ZyGripperNode::ZyGripperNode()+0x1c44>
   4b19c:      	mov	x21, x0
   4b1a0:      	b	0x4b1b0 <ZyGripperNode::ZyGripperNode()+0x1e60>
   4b1a4:      	mov	x21, x0
   4b1a8:      	mov	x0, x23
   4b1ac:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4b1b0:      	mov	x0, x20
   4b1b4:      	bl	0x2aac0 <rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void> >::~SubscriptionOptionsWithAllocator()>
   4b1b8:      	ldr	x0, [sp, #592]
   4b1bc:      	cmp	x0, x24
   4b1c0:      	b.eq	0x4b1d0 <ZyGripperNode::ZyGripperNode()+0x1e80>
   4b1c4:      	ldr	x1, [sp, #608]
   4b1c8:      	add	x1, x1, #1    ; 0x76001 .data.rel.ro
   4b1cc:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   4b1d0:      	mov	x20, x21
   4b1d4:      	b	0x4afac <ZyGripperNode::ZyGripperNode()+0x1c5c>
   4b1d8:      	mov	x1, x0
   4b1dc:      	mov	x0, x20
   4b1e0:      	mov	x20, x1
   4b1e4:      	bl	0x28400 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   4b1e8:      	ldr	x0, [sp, #592]
   4b1ec:      	cmp	x0, x24
   4b1f0:      	b.eq	0x4b174 <ZyGripperNode::ZyGripperNode()+0x1e24>
   4b1f4:      	ldr	x1, [sp, #608]
   4b1f8:      	add	x1, x1, #1    ; 0x76001 .data.rel.ro
   4b1fc:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   4b200:      	b	0x4b174 <ZyGripperNode::ZyGripperNode()+0x1e24>
   4b204:      	mov	x20, x0
   4b208:      	b	0x4b1e8 <ZyGripperNode::ZyGripperNode()+0x1e98>
   4b20c:      	ldr	x1, [sp, #408]
   4b210:      	mov	x20, x0
   4b214:      	cbz	x1, 0x4afac <ZyGripperNode::ZyGripperNode()+0x1c5c>
   4b218:      	mov	x0, x1
   4b21c:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4b220:      	b	0x4afac <ZyGripperNode::ZyGripperNode()+0x1c5c>
   4b224:      	b	0x4b20c <ZyGripperNode::ZyGripperNode()+0x1ebc>
   4b228:      	b	0x4b20c <ZyGripperNode::ZyGripperNode()+0x1ebc>
   4b22c:      	b	0x4b20c <ZyGripperNode::ZyGripperNode()+0x1ebc>
   4b230:      	mov	x20, x0
   4b234:      	b	0x4af94 <ZyGripperNode::ZyGripperNode()+0x1c44>
   4b238:      	mov	x20, x0
   4b23c:      	b	0x4af94 <ZyGripperNode::ZyGripperNode()+0x1c44>
   4b240:      	b	0x4af84 <ZyGripperNode::ZyGripperNode()+0x1c34>
   4b244:      	b	0x4af84 <ZyGripperNode::ZyGripperNode()+0x1c34>
   4b248:      	mov	x20, x0
   4b24c:      	b	0x4af94 <ZyGripperNode::ZyGripperNode()+0x1c44>
   4b250:      	b	0x4af84 <ZyGripperNode::ZyGripperNode()+0x1c34>
   4b254:      	mov	x20, x0
   4b258:      	b	0x4af94 <ZyGripperNode::ZyGripperNode()+0x1c44>
   4b25c:      	b	0x4af84 <ZyGripperNode::ZyGripperNode()+0x1c34>
   4b260:      	mov	x20, x0
   4b264:      	b	0x4af94 <ZyGripperNode::ZyGripperNode()+0x1c44>
   4b268:      	b	0x4af84 <ZyGripperNode::ZyGripperNode()+0x1c34>
   4b26c:      	mov	x20, x0
   4b270:      	b	0x4af94 <ZyGripperNode::ZyGripperNode()+0x1c44>
   4b274:      	b	0x4af84 <ZyGripperNode::ZyGripperNode()+0x1c34>
   4b278:      	mov	x20, x0
   4b27c:      	ldr	x0, [sp, #8]
   4b280:      	ldr	x2, [sp, #560]
   4b284:      	cmp	x2, x0
   4b288:      	b.eq	0x4b29c <ZyGripperNode::ZyGripperNode()+0x1f4c>
   4b28c:      	ldr	x1, [sp, #576]
   4b290:      	mov	x0, x2
   4b294:      	add	x1, x1, #1    ; 0x76001 .data.rel.ro
   4b298:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   4b29c:      	ldr	x0, [sp, #592]
   4b2a0:      	cmp	x0, x24
   4b2a4:      	b.eq	0x4b2b4 <ZyGripperNode::ZyGripperNode()+0x1f64>
   4b2a8:      	ldr	x1, [sp, #608]
   4b2ac:      	add	x1, x1, #1    ; 0x76001 .data.rel.ro
   4b2b0:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   4b2b4:      	ldr	x0, [sp, #1616]
   4b2b8:      	add	x1, sp, #1632
   4b2bc:      	cmp	x0, x1
   4b2c0:      	b.eq	0x4b2d0 <ZyGripperNode::ZyGripperNode()+0x1f80>
   4b2c4:      	ldr	x1, [sp, #1632]
   4b2c8:      	add	x1, x1, #1    ; 0x76001 .data.rel.ro
   4b2cc:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   4b2d0:      	mov	x0, x22
   4b2d4:      	bl	0x14e60 <$x+0x560>    ; __cxa_free_exception@CXXABI_1.3
   4b2d8:      	b	0x4afac <ZyGripperNode::ZyGripperNode()+0x1c5c>
   4b2dc:      	b	0x4b1a4 <ZyGripperNode::ZyGripperNode()+0x1e54>
   4b2e0:      	mov	x21, x0
   4b2e4:      	b	0x4b1b0 <ZyGripperNode::ZyGripperNode()+0x1e60>
   4b2e8:      	mov	x0, #16
   4b2ec:      	bl	0x14ce0 <$x+0x3e0>    ; __cxa_allocate_exception@CXXABI_1.3
   4b2f0:      	ldr	x1, [sp, #16]
   4b2f4:      	mov	x22, x0
   4b2f8:      	mov	x8, x20
   4b2fc:      	adrp	x0, 0x4f000 <ZyGripperNode::ZyGripperNode()+0x1fbc>
   4b300:      	add	x0, x0, #2776    ; 0x4fad8 "cannot open left CAN interface "
   4b304:      	bl	0x29130 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(char const*, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   4b308:      	adrp	x1, 0x4e000 <ZyGripperNode::ZyGripperNode()+0x1fc4>
   4b30c:      	mov	x0, x20
   4b310:      	mov	x8, x21
   4b314:      	add	x1, x1, #2856    ; 0x4eb28 ": "
   4b318:      	bl	0x28f10 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >&&, char const*)>
   4b31c:      	bl	0x152e0 <$x+0x9e0>    ; __errno_location@GLIBC_2.17
   4b320:      	ldr	w0, [x0]
   4b324:      	bl	0x14e10 <$x+0x510>    ; strerror@GLIBC_2.17
   4b328:      	mov	x1, x0
   4b32c:      	mov	x8, x27
   4b330:      	mov	x0, x21
   4b334:      	bl	0x28f10 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >&&, char const*)>
   4b338:      	mov	x1, x27
   4b33c:      	mov	x0, x22
   4b340:      	bl	0x155d0 <$x+0xcd0>    ; std::runtime_error::runtime_error(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@GLIBCXX_3.4.21
   4b344:      	ldr	x1, [sp, #8]
   4b348:      	ldr	x0, [sp, #560]
   4b34c:      	cmp	x0, x1
   4b350:      	b.eq	0x4b360 <ZyGripperNode::ZyGripperNode()+0x2010>
   4b354:      	ldr	x1, [sp, #576]
   4b358:      	add	x1, x1, #1
   4b35c:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   4b360:      	ldr	x0, [sp, #592]
   4b364:      	cmp	x0, x24
   4b368:      	b.eq	0x4b378 <ZyGripperNode::ZyGripperNode()+0x2028>
   4b36c:      	ldr	x1, [sp, #608]
   4b370:      	add	x1, x1, #1
   4b374:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   4b378:      	ldr	x0, [sp, #1616]
   4b37c:      	add	x1, sp, #1632
   4b380:      	cmp	x0, x1
   4b384:      	b.eq	0x4b394 <ZyGripperNode::ZyGripperNode()+0x2044>
   4b388:      	ldr	x1, [sp, #1632]
   4b38c:      	add	x1, x1, #1
   4b390:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   4b394:      	adrp	x2, 0x76000 <ZyGripperNode::ZyGripperNode()+0x20f0>
   4b398:      	adrp	x1, 0x76000 <ZyGripperNode::ZyGripperNode()+0x20f4>
   4b39c:      	mov	x0, x22
   4b3a0:      	ldr	x2, [x2, #3936]
   4b3a4:      	ldr	x1, [x1, #4072]
   4b3a8:      	bl	0x15680 <$x+0xd80>    ; __cxa_throw@CXXABI_1.3
   4b3ac:      	b	0x4b20c <ZyGripperNode::ZyGripperNode()+0x1ebc>
   4b3b0:      	mov	x20, x0
   4b3b4:      	b	0x4af94 <ZyGripperNode::ZyGripperNode()+0x1c44>
   4b3b8:      	b	0x4b278 <ZyGripperNode::ZyGripperNode()+0x1f28>
   4b3bc:      	mov	x20, x0
   4b3c0:      	b	0x4b29c <ZyGripperNode::ZyGripperNode()+0x1f4c>
   4b3c4:      	mov	x20, x0
   4b3c8:      	b	0x4b2b4 <ZyGripperNode::ZyGripperNode()+0x1f64>
   4b3cc:      	mov	x20, x0
   4b3d0:      	b	0x4b2d0 <ZyGripperNode::ZyGripperNode()+0x1f80>
   4b3d4:      	b	0x4b20c <ZyGripperNode::ZyGripperNode()+0x1ebc>
   4b3d8:      	ldr	x1, [sp, #408]
   4b3dc:      	mov	x21, x0
   4b3e0:      	cbz	x1, 0x4b1b0 <ZyGripperNode::ZyGripperNode()+0x1e60>
   4b3e4:      	mov	x0, x1
   4b3e8:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4b3ec:      	b	0x4b1b0 <ZyGripperNode::ZyGripperNode()+0x1e60>
   4b3f0:      	mov	x1, x0
   4b3f4:      	mov	x0, x20
   4b3f8:      	mov	x20, x1
   4b3fc:      	bl	0x30270 <rclcpp::PublisherOptionsWithAllocator<std::allocator<void> >::~PublisherOptionsWithAllocator()>
   4b400:      	b	0x4af94 <ZyGripperNode::ZyGripperNode()+0x1c44>
   4b404:      	mov	x20, x0
   4b408:      	b	0x4af94 <ZyGripperNode::ZyGripperNode()+0x1c44>
   4b40c:      	mov	x20, x0
   4b410:      	b	0x4b2d0 <ZyGripperNode::ZyGripperNode()+0x1f80>
   4b414:      	mov	x20, x0
   4b418:      	b	0x4af94 <ZyGripperNode::ZyGripperNode()+0x1c44>
   4b41c:      	mov	x20, x0
   4b420:      	b	0x4af94 <ZyGripperNode::ZyGripperNode()+0x1c44>
   4b424:      	b	0x4af84 <ZyGripperNode::ZyGripperNode()+0x1c34>
   4b428:      	ldr	x1, [sp, #408]
   4b42c:      	mov	x20, x0
   4b430:      	cbz	x1, 0x4b43c <ZyGripperNode::ZyGripperNode()+0x20ec>
   4b434:      	mov	x0, x1
   4b438:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4b43c:      	ldr	x0, [sp, #264]
   4b440:      	cbz	x0, 0x4afac <ZyGripperNode::ZyGripperNode()+0x1c5c>
   4b444:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4b448:      	b	0x4afac <ZyGripperNode::ZyGripperNode()+0x1c5c>
   4b44c:      	b	0x4b3d8 <ZyGripperNode::ZyGripperNode()+0x2088>
   4b450:      	b	0x4b3f0 <ZyGripperNode::ZyGripperNode()+0x20a0>
   4b454:      	mov	x20, x0
   4b458:      	b	0x4af94 <ZyGripperNode::ZyGripperNode()+0x1c44>
   4b45c:      	b	0x4b3f0 <ZyGripperNode::ZyGripperNode()+0x20a0>
   4b460:      	mov	x20, x0
   4b464:      	b	0x4af94 <ZyGripperNode::ZyGripperNode()+0x1c44>
   4b468:      	b	0x4b3f0 <ZyGripperNode::ZyGripperNode()+0x20a0>
   4b46c:      	mov	x20, x0
   4b470:      	b	0x4af94 <ZyGripperNode::ZyGripperNode()+0x1c44>
   4b474:      	b	0x4b3f0 <ZyGripperNode::ZyGripperNode()+0x20a0>
   4b478:      	mov	x20, x0
   4b47c:      	b	0x4af94 <ZyGripperNode::ZyGripperNode()+0x1c44>
   4b480:      	b	0x4b3f0 <ZyGripperNode::ZyGripperNode()+0x20a0>
   4b484:      	ldr	x1, [sp, #408]
   4b488:      	mov	x20, x0
   4b48c:      	cbz	x1, 0x4b498 <ZyGripperNode::ZyGripperNode()+0x2148>
   4b490:      	mov	x0, x1
   4b494:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4b498:      	ldr	x0, [sp, #1616]
   4b49c:      	add	x1, sp, #1632
   4b4a0:      	cmp	x0, x1
   4b4a4:      	b.eq	0x4afac <ZyGripperNode::ZyGripperNode()+0x1c5c>
   4b4a8:      	ldr	x1, [sp, #1632]
   4b4ac:      	add	x1, x1, #1    ; 0x76001 .data.rel.ro
   4b4b0:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   4b4b4:      	b	0x4afac <ZyGripperNode::ZyGripperNode()+0x1c5c>
   4b4b8:      	b	0x4b428 <ZyGripperNode::ZyGripperNode()+0x20d8>
   4b4bc:      	b	0x4b084 <ZyGripperNode::ZyGripperNode()+0x1d34>
   4b4c0:      	mov	x0, #16
   4b4c4:      	bl	0x14ce0 <$x+0x3e0>    ; __cxa_allocate_exception@CXXABI_1.3
   4b4c8:      	adrp	x1, 0x4f000 <ZyGripperNode::ZyGripperNode()+0x2188>
   4b4cc:      	mov	x21, x0
   4b4d0:      	add	x1, x1, #2712    ; 0x4fa98 "gripper minimum position must not exceed maximum position"
   4b4d4:      	bl	0x15860 <$x+0xf60>    ; std::invalid_argument::invalid_argument(char const*)@GLIBCXX_3.4.21
   4b4d8:      	adrp	x2, 0x76000 <rclcpp::experimental::SubscriptionIntraProcess<std_msgs::msg::Float32_<std::allocator<void> >, std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<std_msgs::msg::Float32_<std::allocator<void> > >, std::default_delete<std_msgs::msg::Float32_<std::allocator<void> > >, std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void> >::SubscriptionIntraProcess(rclcpp::AnySubscriptionCallback<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void> >, std::shared_ptr<std::allocator<void> >, std::shared_ptr<rclcpp::Context>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::QoS const&, rclcpp::IntraProcessBufferType)+0x14>
   4b4dc:      	adrp	x1, 0x76000 <rclcpp::experimental::SubscriptionIntraProcess<std_msgs::msg::Float32_<std::allocator<void> >, std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<std_msgs::msg::Float32_<std::allocator<void> > >, std::default_delete<std_msgs::msg::Float32_<std::allocator<void> > >, std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void> >::SubscriptionIntraProcess(rclcpp::AnySubscriptionCallback<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void> >, std::shared_ptr<std::allocator<void> >, std::shared_ptr<rclcpp::Context>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::QoS const&, rclcpp::IntraProcessBufferType)+0x18>
   4b4e0:      	mov	x0, x21
   4b4e4:      	ldr	x2, [x2, #3984]
   4b4e8:      	ldr	x1, [x1, #4024]
   4b4ec:      	bl	0x15680 <$x+0xd80>    ; __cxa_throw@CXXABI_1.3
   4b4f0:      	b	0x4af84 <ZyGripperNode::ZyGripperNode()+0x1c34>
   4b4f4:      	mov	x20, x0
   4b4f8:      	mov	x0, x21
   4b4fc:      	bl	0x14e60 <$x+0x560>    ; __cxa_free_exception@CXXABI_1.3
   4b500:      	b	0x4afac <ZyGripperNode::ZyGripperNode()+0x1c5c>
   4b504:      	mov	x20, x0
   4b508:      	b	0x4af94 <ZyGripperNode::ZyGripperNode()+0x1c44>
   4b50c:      	b	0x4af84 <ZyGripperNode::ZyGripperNode()+0x1c34>
   4b510:      	mov	x20, x0
   4b514:      	b	0x4af94 <ZyGripperNode::ZyGripperNode()+0x1c44>
   4b518:      	b	0x4af84 <ZyGripperNode::ZyGripperNode()+0x1c34>
   4b51c:      	mov	x20, x0
   4b520:      	b	0x4af94 <ZyGripperNode::ZyGripperNode()+0x1c44>
   4b524:      	b	0x4af84 <ZyGripperNode::ZyGripperNode()+0x1c34>
   4b528:      	mov	x20, x0
   4b52c:      	b	0x4af94 <ZyGripperNode::ZyGripperNode()+0x1c44>
   4b530:      	b	0x4af84 <ZyGripperNode::ZyGripperNode()+0x1c34>
   4b534:      	mov	x20, x0
   4b538:      	b	0x4af94 <ZyGripperNode::ZyGripperNode()+0x1c44>
   4b53c:      	b	0x4af84 <ZyGripperNode::ZyGripperNode()+0x1c34>
   4b540:      	mov	x20, x0
   4b544:      	b	0x4af94 <ZyGripperNode::ZyGripperNode()+0x1c44>
   4b548:      	b	0x4af84 <ZyGripperNode::ZyGripperNode()+0x1c34>
   4b54c:      	mov	x20, x0
   4b550:      	b	0x4af94 <ZyGripperNode::ZyGripperNode()+0x1c44>
   4b554:      	b	0x4af84 <ZyGripperNode::ZyGripperNode()+0x1c34>
   4b558:      	mov	x20, x0
   4b55c:      	b	0x4b2b4 <ZyGripperNode::ZyGripperNode()+0x1f64>
   4b560:      	mov	x20, x0
   4b564:      	b	0x4b29c <ZyGripperNode::ZyGripperNode()+0x1f4c>
