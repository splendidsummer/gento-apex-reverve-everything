
root/opt/kernelmind/apex_tool/install/lib/dm_gripper_py/dm_motor_test:	file format elf64-littleaarch64

Disassembly of section .text:

000000000004b0e0 <DmGripperNode::DmGripperNode()>:
   4b0e0:	stp    x29, x30, [sp, #-112]!
   4b0e4:	mov    x29, sp
   4b0e8:	stp    x19, x20, [sp, #16]
   4b0ec:	stp    x21, x22, [sp, #32]
   4b0f0:	stp    x23, x24, [sp, #48]
   4b0f4:	stp    x25, x26, [sp, #64]
   4b0f8:	stp    x27, x28, [sp, #80]
   4b0fc:	stp    d8, d9, [sp, #96]
   4b100:	sub    sp, sp, #2640
   4b104:	str    xzr, [sp, #1024]
   4b108:	adrp   x2, 0x78000
   4b10c:	add    x21, sp, #576
   4b110:	mov    x19, x0
   4b114:	ldr    x2, [x2, #3864]	// GOT 0x78f18 -> __stack_chk_guard
   4b118:	mov    x0, x21
   4b11c:	adrp   x1, 0x51000
   4b120:	add    x1, x1, #1112	// 0x51458 "dm_gripper_motor_node"
   4b124:	ldr    x3, [x2]
   4b128:	str    x3, [sp, #2632]
   4b12c:	mov    x3, #0
   4b130:	add    x22, sp, #256
   4b134:	bl     0x17010 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   4b138:	mov    x8, x22
   4b13c:	bl     0x150e0 <rcutils_get_default_allocator@plt>
   4b140:	add    x23, sp, #64
   4b144:	add    x20, sp, #1600
   4b148:	ldp    q0, q1, [x22]
   4b14c:	mov    x1, x23
   4b150:	ldr    x2, [x22, #32]
   4b154:	str    x2, [x23, #32]
   4b158:	mov    x0, x20
   4b15c:	stp    q0, q1, [x23]
   4b160:	bl     0x158a0 <rclcpp::NodeOptions::NodeOptions(rcutils_allocator_s)@plt>
   4b164:	mov    x2, x20
   4b168:	mov    x1, x21
   4b16c:	mov    x0, x19
   4b170:	bl     0x157d0 <rclcpp::Node::Node(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::NodeOptions const&)@plt>
   4b174:	mov    x0, x20
   4b178:	bl     0x2e290 <rclcpp::NodeOptions::~NodeOptions()>
   4b17c:	ldr    x0, [sp, #576]
   4b180:	add    x22, sp, #592
   4b184:	cmp    x0, x22
   4b188:	b.eq   0x4b198 <DmGripperNode::DmGripperNode()+0xb8>
   4b18c:	ldr    x1, [sp, #592]
   4b190:	add    x1, x1, #1
   4b194:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4b198:	adrp   x0, 0x75000
   4b19c:	add    x0, x0, #3432	// 0x75d68 .data.rel.ro
   4b1a0:	str    x0, [x19]
   4b1a4:	adrp   x0, 0x57000
   4b1a8:	add    x25, x19, #896
   4b1ac:	add    x26, x19, #924
   4b1b0:	ldr    d4, [x0, #2496]	// 0x579c0 double 4.2439915824e-314
   4b1b4:	adrp   x0, 0x57000
   4b1b8:	movi   v1.2d, #0000000000000000
   4b1bc:	str    xzr, [x25, #16]
   4b1c0:	ldr    q2, [x0, #2464]	// 0x579a0 q 00000000000000009a9999999999f93f (d 0.0 1.6) (f 0 0 -1.58819e-23 1.95)
   4b1c4:	adrp   x0, 0x57000
   4b1c8:	movi   v0.4s, #0
   4b1cc:	stp    xzr, xzr, [x25]
   4b1d0:	add    x6, x19, #1056
   4b1d4:	ldr    q3, [x0, #2480]	// 0x579b0 q 0000000000000840b81e85eb51b8be3f (d 3.0 0.12) (f 0 2.125 -3.21864e+26 1.49)
   4b1d8:	str    wzr, [x25, #24]
   4b1dc:	stp    xzr, xzr, [x26]
   4b1e0:	add    x7, x19, #1120
   4b1e4:	mov    x2, #32
   4b1e8:	str    xzr, [x26, #16]
   4b1ec:	add    x24, sp, #544
   4b1f0:	str    wzr, [x26, #24]
   4b1f4:	adrp   x1, 0x51000
   4b1f8:	str    x2, [x19, #1040]
   4b1fc:	add    x1, x1, #1136	// 0x51470 "left_can_interface"
   4b200:	strb   wzr, [x19, #1048]
   4b204:	mov    x0, x24
   4b208:	str    d4, [x19, #952]
   4b20c:	stp    q1, q2, [x19, #960]
   4b210:	stp    q2, q1, [x19, #992]
   4b214:	str    q3, [x19, #1024]
   4b218:	stp    q0, q0, [x6]
   4b21c:	stp    q0, q0, [x6, #32]
   4b220:	stp    q0, q0, [x7]
   4b224:	stp    q0, q0, [x7, #32]
   4b228:	str    q0, [x19, #1184]
   4b22c:	bl     0x17010 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   4b230:	adrp   x1, 0x51000
   4b234:	mov    x0, x21
   4b238:	add    x1, x1, #1160	// 0x51488 "vcan0"
   4b23c:	bl     0x17010 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   4b240:	mov    x0, x20
   4b244:	bl     0x17100 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   4b248:	add    x28, sp, #480
   4b24c:	mov    x3, x20
   4b250:	mov    x8, x28
   4b254:	mov    x2, x21
   4b258:	mov    x1, x24
   4b25c:	mov    x0, x19
   4b260:	mov    w4, #0
   4b264:	bl     0x29970 <auto rclcpp::Node::declare_parameter<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool)>
   4b268:	mov    x0, x20
   4b26c:	bl     0x28300 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   4b270:	ldr    x0, [sp, #576]
   4b274:	cmp    x0, x22
   4b278:	b.eq   0x4b288 <DmGripperNode::DmGripperNode()+0x1a8>
   4b27c:	ldr    x1, [sp, #592]
   4b280:	add    x1, x1, #1
   4b284:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4b288:	ldr    x0, [sp, #544]
   4b28c:	add    x1, sp, #560
   4b290:	str    x1, [sp, #16]
   4b294:	cmp    x0, x1
   4b298:	b.eq   0x4b2a8 <DmGripperNode::DmGripperNode()+0x1c8>
   4b29c:	ldr    x1, [sp, #560]
   4b2a0:	add    x1, x1, #1
   4b2a4:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4b2a8:	adrp   x1, 0x51000
   4b2ac:	mov    x0, x24
   4b2b0:	add    x1, x1, #1168	// 0x51490 "right_can_interface"
   4b2b4:	bl     0x17010 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   4b2b8:	adrp   x1, 0x51000
   4b2bc:	mov    x0, x21
   4b2c0:	add    x1, x1, #1192	// 0x514a8 "vcan1"
   4b2c4:	bl     0x17010 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   4b2c8:	mov    x0, x20
   4b2cc:	bl     0x17100 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   4b2d0:	add    x0, sp, #512
   4b2d4:	mov    x3, x20
   4b2d8:	mov    x8, x0
   4b2dc:	mov    x2, x21
   4b2e0:	mov    x1, x24
   4b2e4:	mov    w4, #0
   4b2e8:	str    x0, [sp, #24]
   4b2ec:	mov    x0, x19
   4b2f0:	bl     0x29970 <auto rclcpp::Node::declare_parameter<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool)>
   4b2f4:	mov    x0, x20
   4b2f8:	bl     0x28300 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   4b2fc:	ldr    x0, [sp, #576]
   4b300:	cmp    x0, x22
   4b304:	b.eq   0x4b314 <DmGripperNode::DmGripperNode()+0x234>
   4b308:	ldr    x1, [sp, #592]
   4b30c:	add    x1, x1, #1
   4b310:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4b314:	ldr    x1, [sp, #16]
   4b318:	ldr    x0, [sp, #544]
   4b31c:	cmp    x0, x1
   4b320:	b.eq   0x4b330 <DmGripperNode::DmGripperNode()+0x250>
   4b324:	ldr    x1, [sp, #560]
   4b328:	add    x1, x1, #1
   4b32c:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4b330:	adrp   x1, 0x51000
   4b334:	mov    x0, x21
   4b338:	add    x1, x1, #1200	// 0x514b0 "left_motor_id"
   4b33c:	bl     0x17010 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   4b340:	mov    x0, x20
   4b344:	bl     0x17100 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   4b348:	mov    x3, x20
   4b34c:	mov    x1, x21
   4b350:	mov    x0, x19
   4b354:	mov    w4, #0
   4b358:	mov    x2, #1
   4b35c:	bl     0x2a030 <auto rclcpp::Node::declare_parameter<long>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, long const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   4b360:	str    w0, [x19, #952]
   4b364:	mov    x0, x20
   4b368:	bl     0x28300 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   4b36c:	ldr    x0, [sp, #576]
   4b370:	cmp    x0, x22
   4b374:	b.eq   0x4b384 <DmGripperNode::DmGripperNode()+0x2a4>
   4b378:	ldr    x1, [sp, #592]
   4b37c:	add    x1, x1, #1
   4b380:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4b384:	adrp   x1, 0x51000
   4b388:	mov    x0, x21
   4b38c:	add    x1, x1, #1216	// 0x514c0 "right_motor_id"
   4b390:	bl     0x17010 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   4b394:	mov    x0, x20
   4b398:	bl     0x17100 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   4b39c:	mov    x3, x20
   4b3a0:	mov    x1, x21
   4b3a4:	mov    x0, x19
   4b3a8:	mov    w4, #0
   4b3ac:	mov    x2, #2
   4b3b0:	bl     0x2a030 <auto rclcpp::Node::declare_parameter<long>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, long const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   4b3b4:	str    w0, [x19, #956]
   4b3b8:	mov    x0, x20
   4b3bc:	bl     0x28300 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   4b3c0:	ldr    x0, [sp, #576]
   4b3c4:	cmp    x0, x22
   4b3c8:	b.eq   0x4b3d8 <DmGripperNode::DmGripperNode()+0x2f8>
   4b3cc:	ldr    x1, [sp, #592]
   4b3d0:	add    x1, x1, #1
   4b3d4:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4b3d8:	adrp   x1, 0x51000
   4b3dc:	mov    x0, x21
   4b3e0:	add    x1, x1, #1232	// 0x514d0 "Motor1_min_pos"
   4b3e4:	bl     0x17010 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   4b3e8:	mov    x0, x20
   4b3ec:	bl     0x17100 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   4b3f0:	movi   d0, #0000000000000000
   4b3f4:	mov    x2, x20
   4b3f8:	mov    x1, x21
   4b3fc:	mov    x0, x19
   4b400:	mov    w3, #0
   4b404:	bl     0x29e40 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   4b408:	mov    x0, x20
   4b40c:	str    d0, [x19, #976]
   4b410:	bl     0x28300 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   4b414:	ldr    x0, [sp, #576]
   4b418:	cmp    x0, x22
   4b41c:	b.eq   0x4b42c <DmGripperNode::DmGripperNode()+0x34c>
   4b420:	ldr    x1, [sp, #592]
   4b424:	add    x1, x1, #1
   4b428:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4b42c:	adrp   x1, 0x51000
   4b430:	mov    x0, x21
   4b434:	add    x1, x1, #1248	// 0x514e0 "Motor1_max_pos"
   4b438:	bl     0x17010 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   4b43c:	mov    x0, x20
   4b440:	bl     0x17100 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   4b444:	adrp   x0, 0x57000
   4b448:	mov    x2, x20
   4b44c:	mov    x1, x21
   4b450:	mov    w3, #0
   4b454:	ldr    d0, [x0, #2472]	// 0x579a8 double 1.6
   4b458:	mov    x0, x19
   4b45c:	bl     0x29e40 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   4b460:	mov    x0, x20
   4b464:	str    d0, [x19, #984]
   4b468:	bl     0x28300 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   4b46c:	ldr    x0, [sp, #576]
   4b470:	cmp    x0, x22
   4b474:	b.eq   0x4b484 <DmGripperNode::DmGripperNode()+0x3a4>
   4b478:	ldr    x1, [sp, #592]
   4b47c:	add    x1, x1, #1
   4b480:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4b484:	adrp   x1, 0x51000
   4b488:	mov    x0, x21
   4b48c:	add    x1, x1, #1264	// 0x514f0 "Motor2_min_pos"
   4b490:	bl     0x17010 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   4b494:	mov    x0, x20
   4b498:	bl     0x17100 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   4b49c:	movi   d0, #0000000000000000
   4b4a0:	mov    x2, x20
   4b4a4:	mov    x1, x21
   4b4a8:	mov    x0, x19
   4b4ac:	mov    w3, #0
   4b4b0:	bl     0x29e40 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   4b4b4:	mov    x0, x20
   4b4b8:	str    d0, [x19, #992]
   4b4bc:	bl     0x28300 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   4b4c0:	ldr    x0, [sp, #576]
   4b4c4:	cmp    x0, x22
   4b4c8:	b.eq   0x4b4d8 <DmGripperNode::DmGripperNode()+0x3f8>
   4b4cc:	ldr    x1, [sp, #592]
   4b4d0:	add    x1, x1, #1
   4b4d4:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4b4d8:	adrp   x1, 0x51000
   4b4dc:	mov    x0, x21
   4b4e0:	add    x1, x1, #1280	// 0x51500 "Motor2_max_pos"
   4b4e4:	bl     0x17010 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   4b4e8:	mov    x0, x20
   4b4ec:	bl     0x17100 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   4b4f0:	adrp   x0, 0x57000
   4b4f4:	mov    x2, x20
   4b4f8:	mov    x1, x21
   4b4fc:	mov    w3, #0
   4b500:	ldr    d0, [x0, #2472]	// 0x579a8 double 1.6
   4b504:	mov    x0, x19
   4b508:	bl     0x29e40 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   4b50c:	mov    x0, x20
   4b510:	str    d0, [x19, #1000]
   4b514:	bl     0x28300 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   4b518:	ldr    x0, [sp, #576]
   4b51c:	cmp    x0, x22
   4b520:	b.eq   0x4b530 <DmGripperNode::DmGripperNode()+0x450>
   4b524:	ldr    x1, [sp, #592]
   4b528:	add    x1, x1, #1
   4b52c:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4b530:	adrp   x1, 0x51000
   4b534:	mov    x0, x21
   4b538:	add    x1, x1, #1296	// 0x51510 "vel_cmd"
   4b53c:	bl     0x17010 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   4b540:	mov    x0, x20
   4b544:	bl     0x17100 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   4b548:	movi   d0, #0000000000000000
   4b54c:	mov    x2, x20
   4b550:	mov    x1, x21
   4b554:	mov    x0, x19
   4b558:	mov    w3, #0
   4b55c:	bl     0x29e40 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   4b560:	mov    x0, x20
   4b564:	str    d0, [x19, #1008]
   4b568:	bl     0x28300 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   4b56c:	ldr    x0, [sp, #576]
   4b570:	cmp    x0, x22
   4b574:	b.eq   0x4b584 <DmGripperNode::DmGripperNode()+0x4a4>
   4b578:	ldr    x1, [sp, #592]
   4b57c:	add    x1, x1, #1
   4b580:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4b584:	adrp   x1, 0x51000
   4b588:	mov    x0, x21
   4b58c:	add    x1, x1, #1304	// 0x51518 "current_limit"
   4b590:	bl     0x17010 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   4b594:	mov    x0, x20
   4b598:	bl     0x17100 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   4b59c:	movi   d0, #0000000000000000
   4b5a0:	mov    x2, x20
   4b5a4:	mov    x1, x21
   4b5a8:	mov    x0, x19
   4b5ac:	mov    w3, #0
   4b5b0:	bl     0x29e40 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   4b5b4:	mov    x0, x20
   4b5b8:	str    d0, [x19, #1016]
   4b5bc:	bl     0x28300 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   4b5c0:	ldr    x0, [sp, #576]
   4b5c4:	cmp    x0, x22
   4b5c8:	b.eq   0x4b5d8 <DmGripperNode::DmGripperNode()+0x4f8>
   4b5cc:	ldr    x1, [sp, #592]
   4b5d0:	add    x1, x1, #1
   4b5d4:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4b5d8:	adrp   x1, 0x51000
   4b5dc:	mov    x0, x21
   4b5e0:	add    x1, x1, #1320	// 0x51528 "kp"
   4b5e4:	bl     0x17010 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   4b5e8:	mov    x0, x20
   4b5ec:	bl     0x17100 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   4b5f0:	fmov   d0, #3.00000000
   4b5f4:	mov    x2, x20
   4b5f8:	mov    x1, x21
   4b5fc:	mov    x0, x19
   4b600:	mov    w3, #0
   4b604:	bl     0x29e40 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   4b608:	mov    x0, x20
   4b60c:	str    d0, [x19, #1024]
   4b610:	bl     0x28300 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   4b614:	ldr    x0, [sp, #576]
   4b618:	cmp    x0, x22
   4b61c:	b.eq   0x4b62c <DmGripperNode::DmGripperNode()+0x54c>
   4b620:	ldr    x1, [sp, #592]
   4b624:	add    x1, x1, #1
   4b628:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4b62c:	adrp   x1, 0x51000
   4b630:	mov    x0, x21
   4b634:	add    x1, x1, #1328	// 0x51530 "kd"
   4b638:	bl     0x17010 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   4b63c:	mov    x0, x20
   4b640:	bl     0x17100 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   4b644:	adrp   x0, 0x57000
   4b648:	mov    x2, x20
   4b64c:	mov    x1, x21
   4b650:	mov    w3, #0
   4b654:	ldr    d0, [x0, #2488]	// 0x579b8 double 0.12
   4b658:	mov    x0, x19
   4b65c:	bl     0x29e40 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   4b660:	mov    x0, x20
   4b664:	str    d0, [x19, #1032]
   4b668:	bl     0x28300 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   4b66c:	ldr    x0, [sp, #576]
   4b670:	cmp    x0, x22
   4b674:	b.eq   0x4b684 <DmGripperNode::DmGripperNode()+0x5a4>
   4b678:	ldr    x1, [sp, #592]
   4b67c:	add    x1, x1, #1
   4b680:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4b684:	adrp   x27, 0x51000
   4b688:	mov    x0, x21
   4b68c:	add    x1, x27, #1336	// 0x51538 "control_rate_hz"
   4b690:	bl     0x17010 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   4b694:	mov    x0, x20
   4b698:	bl     0x17100 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   4b69c:	mov    x0, #70368744177664
   4b6a0:	mov    x2, x20
   4b6a4:	movk   x0, #16527, lsl #48
   4b6a8:	fmov   d0, x0
   4b6ac:	mov    x1, x21
   4b6b0:	mov    x0, x19
   4b6b4:	mov    w3, #0
   4b6b8:	bl     0x29e40 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   4b6bc:	add    x0, x27, #1336	// 0x51538 "control_rate_hz"
   4b6c0:	bl     0x28e10 <(anonymous namespace)::positive_rate(double, char const*)>
   4b6c4:	fmov   d8, d0
   4b6c8:	mov    x0, x20
   4b6cc:	bl     0x28300 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   4b6d0:	ldr    x0, [sp, #576]
   4b6d4:	cmp    x0, x22
   4b6d8:	b.eq   0x4b6e8 <DmGripperNode::DmGripperNode()+0x608>
   4b6dc:	ldr    x1, [sp, #592]
   4b6e0:	add    x1, x1, #1
   4b6e4:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4b6e8:	adrp   x27, 0x51000
   4b6ec:	mov    x0, x21
   4b6f0:	add    x1, x27, #1352	// 0x51548 "feedback_rate_hz"
   4b6f4:	bl     0x17010 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   4b6f8:	mov    x0, x20
   4b6fc:	bl     0x17100 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   4b700:	mov    x0, #4641240890982006784
   4b704:	fmov   d0, x0
   4b708:	mov    x2, x20
   4b70c:	mov    x1, x21
   4b710:	mov    x0, x19
   4b714:	mov    w3, #0
   4b718:	bl     0x29e40 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   4b71c:	add    x0, x27, #1352	// 0x51548 "feedback_rate_hz"
   4b720:	bl     0x28e10 <(anonymous namespace)::positive_rate(double, char const*)>
   4b724:	fmov   d9, d0
   4b728:	mov    x0, x20
   4b72c:	bl     0x28300 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   4b730:	ldr    x0, [sp, #576]
   4b734:	cmp    x0, x22
   4b738:	b.eq   0x4b748 <DmGripperNode::DmGripperNode()+0x668>
   4b73c:	ldr    x1, [sp, #592]
   4b740:	add    x1, x1, #1
   4b744:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4b748:	adrp   x1, 0x51000
   4b74c:	mov    x0, x21
   4b750:	add    x1, x1, #1376	// 0x51560 "rx_frames_per_cycle"
   4b754:	bl     0x17010 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   4b758:	mov    x0, x20
   4b75c:	bl     0x17100 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   4b760:	mov    x3, x20
   4b764:	mov    x1, x21
   4b768:	mov    x0, x19
   4b76c:	mov    w4, #0
   4b770:	mov    x2, #32
   4b774:	bl     0x2a030 <auto rclcpp::Node::declare_parameter<long>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, long const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   4b778:	mov    x1, x0
   4b77c:	mov    x0, x20
   4b780:	cmp    x1, #0
   4b784:	csinc  x1, x1, xzr, gt
   4b788:	str    x1, [x19, #1040]
   4b78c:	bl     0x28300 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   4b790:	ldr    x0, [sp, #576]
   4b794:	cmp    x0, x22
   4b798:	b.eq   0x4b7a8 <DmGripperNode::DmGripperNode()+0x6c8>
   4b79c:	ldr    x1, [sp, #592]
   4b7a0:	add    x1, x1, #1
   4b7a4:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4b7a8:	adrp   x1, 0x51000
   4b7ac:	mov    x0, x21
   4b7b0:	add    x1, x1, #1400	// 0x51578 "disable_on_shutdown"
   4b7b4:	bl     0x17010 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   4b7b8:	mov    x0, x20
   4b7bc:	bl     0x17100 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   4b7c0:	mov    x3, x20
   4b7c4:	mov    x1, x21
   4b7c8:	mov    x0, x19
   4b7cc:	mov    w4, #0
   4b7d0:	mov    w2, #0
   4b7d4:	bl     0x29b80 <auto rclcpp::Node::declare_parameter<bool>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, bool const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   4b7d8:	strb   w0, [x19, #1048]
   4b7dc:	mov    x0, x20
   4b7e0:	bl     0x28300 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   4b7e4:	ldr    x0, [sp, #576]
   4b7e8:	cmp    x0, x22
   4b7ec:	b.eq   0x4b7fc <DmGripperNode::DmGripperNode()+0x71c>
   4b7f0:	ldr    x1, [sp, #592]
   4b7f4:	add    x1, x1, #1
   4b7f8:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4b7fc:	adrp   x1, 0x51000
   4b800:	mov    x0, x21
   4b804:	add    x1, x1, #1424	// 0x51590 "auto_calibrate"
   4b808:	bl     0x17010 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   4b80c:	mov    x0, x20
   4b810:	bl     0x17100 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   4b814:	mov    x3, x20
   4b818:	mov    x1, x21
   4b81c:	mov    x0, x19
   4b820:	mov    w4, #0
   4b824:	mov    w2, #0
   4b828:	bl     0x29b80 <auto rclcpp::Node::declare_parameter<bool>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, bool const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   4b82c:	and    w27, w0, #0xff
   4b830:	mov    x0, x20
   4b834:	bl     0x28300 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   4b838:	ldr    x0, [sp, #576]
   4b83c:	cmp    x0, x22
   4b840:	b.eq   0x4b850 <DmGripperNode::DmGripperNode()+0x770>
   4b844:	ldr    x1, [sp, #592]
   4b848:	add    x1, x1, #1
   4b84c:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4b850:	ldr    d3, [x19, #976]
   4b854:	ldr    d2, [x19, #984]
   4b858:	fcmpe  d3, d2
   4b85c:	b.gt   0x4c854 <DmGripperNode::DmGripperNode()+0x1774>
   4b860:	ldr    d3, [x19, #992]
   4b864:	ldr    d2, [x19, #1000]
   4b868:	fcmpe  d3, d2
   4b86c:	b.gt   0x4c854 <DmGripperNode::DmGripperNode()+0x1774>
   4b870:	ldr    w2, [x19, #952]
   4b874:	mov    x0, x25
   4b878:	ldr    x1, [sp, #480]
   4b87c:	add    w3, w2, #16
   4b880:	bl     0x4f790 <dm_channel_open>
   4b884:	tbnz   w0, #31, 0x4cb1c <DmGripperNode::DmGripperNode()+0x1a3c>
   4b888:	ldr    w2, [x19, #956]
   4b88c:	mov    x0, x26
   4b890:	ldr    x1, [sp, #512]
   4b894:	add    w3, w2, #16
   4b898:	bl     0x4f790 <dm_channel_open>
   4b89c:	tbnz   w0, #31, 0x4c4d4 <DmGripperNode::DmGripperNode()+0x13f4>
   4b8a0:	ldr    d1, [x19, #976]
   4b8a4:	mov    x0, x19
   4b8a8:	ldr    d0, [x19, #992]
   4b8ac:	str    d1, [x19, #960]
   4b8b0:	str    d0, [x19, #968]
   4b8b4:	bl     0x2a960 <DmGripperNode::enable_both()>
   4b8b8:	cbnz   w27, 0x4c4c8 <DmGripperNode::DmGripperNode()+0x13e8>
   4b8bc:	add    x26, sp, #384
   4b8c0:	mov    x1, #10
   4b8c4:	mov    x0, x26
   4b8c8:	bl     0x15870 <rclcpp::KeepLast::KeepLast(unsigned long)@plt>
   4b8cc:	adrp   x1, 0x57000
   4b8d0:	add    x2, x1, #2504	// 0x579c8 "message_age"
   4b8d4:	add    x0, sp, #296
   4b8d8:	add    x2, x2, #104
   4b8dc:	mov    x1, x26
   4b8e0:	str    x0, [sp, #24]
   4b8e4:	bl     0x14990 <rclcpp::QoS::QoS(rclcpp::QoSInitialization const&, rmw_qos_profile_s const&)@plt>
   4b8e8:	adrp   x1, 0x51000
   4b8ec:	mov    x0, x21
   4b8f0:	add    x1, x1, #1576	// 0x51628 "control/gripperValueL"
   4b8f4:	bl     0x17010 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   4b8f8:	add    x4, sp, #1584
   4b8fc:	movi   v1.2s, #2
   4b900:	movi   v0.4s, #0
   4b904:	mov    x3, #1
   4b908:	mov    x2, #2
   4b90c:	add    x0, sp, #1784
   4b910:	stp    xzr, xzr, [x4, #16]
   4b914:	adrp   x1, 0x51000
   4b918:	add    x1, x1, #1600	// 0x51640 "/statistics"
   4b91c:	str    xzr, [sp, #1616]
   4b920:	str    xzr, [sp, #1624]
   4b924:	stp    xzr, xzr, [x4, #48]
   4b928:	str    xzr, [sp, #1648]
   4b92c:	str    xzr, [sp, #1656]
   4b930:	stp    xzr, xzr, [x4, #80]
   4b934:	str    xzr, [sp, #1680]
   4b938:	str    xzr, [sp, #1688]
   4b93c:	stp    xzr, xzr, [x4, #112]
   4b940:	str    xzr, [sp, #1712]
   4b944:	str    xzr, [sp, #1720]
   4b948:	str    x3, [sp, #1728]
   4b94c:	str    x0, [sp, #32]
   4b950:	stur   q0, [x4, #152]
   4b954:	str    x19, [sp, #240]
   4b958:	str    d1, [sp, #1752]
   4b95c:	str    q0, [sp, #1760]
   4b960:	str    x2, [sp, #1776]
   4b964:	bl     0x17010 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   4b968:	movi   v2.4s, #0
   4b96c:	mov    x1, #1000
   4b970:	str    x1, [sp, #1816]
   4b974:	add    x1, sp, #2096
   4b978:	add    x2, sp, #1840
   4b97c:	add    x4, sp, #1896
   4b980:	str    x2, [sp, #1824]
   4b984:	sub    x5, x1, #152
   4b988:	str    xzr, [sp, #1832]
   4b98c:	add    x3, sp, #1928
   4b990:	strb   wzr, [sp, #1840]
   4b994:	mov    x0, #24
   4b998:	str    q2, [sp, #1856]
   4b99c:	str    xzr, [sp, #1872]
   4b9a0:	stp    xzr, xzr, [x1, #-216]
   4b9a4:	strb   wzr, [sp, #1928]
   4b9a8:	stp    xzr, xzr, [x4]
   4b9ac:	stp    x3, xzr, [x4, #16]
   4b9b0:	stp    q2, q2, [x5]
   4b9b4:	stp    q2, q2, [x5, #32]
   4b9b8:	stp    x2, x3, [sp, #40]
   4b9bc:	str    xzr, [sp, #2008]
   4b9c0:	bl     0x15120 <operator new(unsigned long)@plt>
   4b9c4:	mov    x27, x0
   4b9c8:	movi   v0.2s, #1
   4b9cc:	adrp   x1, 0x75000
   4b9d0:	add    x1, x1, #4072	// 0x75fe8 .data.rel.ro
   4b9d4:	mov    x0, #144
   4b9d8:	str    xzr, [sp, #384]
   4b9dc:	str    x1, [x27]
   4b9e0:	str    d0, [x27, #8]
   4b9e4:	bl     0x15120 <operator new(unsigned long)@plt>
   4b9e8:	movi   v1.2s, #1
   4b9ec:	mov    x25, x0
   4b9f0:	mov    x28, x0
   4b9f4:	adrp   x0, 0x76000
   4b9f8:	movi   v0.4s, #0
   4b9fc:	add    x0, x0, #32	// 0x76020 .data.rel.ro
   4ba00:	adrp   x1, 0x75000
   4ba04:	add    x1, x1, #3208	// 0x75c88 .data.rel.ro
   4ba08:	str    d1, [x25, #8]
   4ba0c:	str    x0, [x28], #16
   4ba10:	mov    x0, #24
   4ba14:	stp    x1, xzr, [x25, #16]
   4ba18:	str    xzr, [x25, #32]
   4ba1c:	str    q0, [x25, #48]
   4ba20:	stur   q0, [x25, #72]
   4ba24:	str    xzr, [x28, #80]
   4ba28:	bl     0x15120 <operator new(unsigned long)@plt>
   4ba2c:	movi   v0.2s, #1
   4ba30:	mov    x1, x0
   4ba34:	mov    x2, x0
   4ba38:	adrp   x0, 0x76000
   4ba3c:	add    x3, x0, #1040	// 0x76410 .data.rel.ro
   4ba40:	ldr    x0, [x25, #32]
   4ba44:	str    d0, [x1, #8]
   4ba48:	str    x3, [x2], #16
   4ba4c:	stp    x2, x1, [x25, #24]
   4ba50:	cbz    x0, 0x4ba58 <DmGripperNode::DmGripperNode()+0x978>
   4ba54:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4ba58:	mov    x0, #24
   4ba5c:	bl     0x15120 <operator new(unsigned long)@plt>
   4ba60:	movi   v0.2s, #1
   4ba64:	mov    x1, x0
   4ba68:	mov    x2, x0
   4ba6c:	adrp   x0, 0x76000
   4ba70:	add    x3, x0, #1096	// 0x76448 .data.rel.ro
   4ba74:	ldr    x0, [x25, #56]
   4ba78:	str    d0, [x1, #8]
   4ba7c:	str    x3, [x2], #16
   4ba80:	stp    x2, x1, [x25, #48]
   4ba84:	cbz    x0, 0x4ba8c <DmGripperNode::DmGripperNode()+0x9ac>
   4ba88:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4ba8c:	mov    x0, #24
   4ba90:	bl     0x15120 <operator new(unsigned long)@plt>
   4ba94:	movi   v0.2s, #1
   4ba98:	mov    x1, x0
   4ba9c:	mov    x2, x0
   4baa0:	adrp   x0, 0x76000
   4baa4:	add    x3, x0, #1152	// 0x76480 .data.rel.ro
   4baa8:	ldr    x0, [x25, #80]
   4baac:	str    d0, [x1, #8]
   4bab0:	str    x3, [x2], #16
   4bab4:	stp    x2, x1, [x25, #72]
   4bab8:	cbz    x0, 0x4bac0 <DmGripperNode::DmGripperNode()+0x9e0>
   4babc:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4bac0:	add    x0, x25, #104
   4bac4:	mov    x8, x23
   4bac8:	str    x0, [sp, #56]
   4bacc:	bl     0x150e0 <rcutils_get_default_allocator@plt>
   4bad0:	add    x2, x25, #104
   4bad4:	mov    x0, x27
   4bad8:	ldp    q0, q1, [x23]
   4badc:	add    x27, sp, #240
   4bae0:	ldr    x1, [x23, #32]
   4bae4:	str    x1, [x2, #32]
   4bae8:	stp    q0, q1, [x2]
   4baec:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4baf0:	stp    x28, x25, [sp, #384]
   4baf4:	mov    x3, x27
   4baf8:	ldr    x2, [sp, #24]
   4bafc:	add    x8, sp, #112
   4bb00:	mov    x5, x26
   4bb04:	mov    x4, x20
   4bb08:	mov    x1, x21
   4bb0c:	mov    x0, x19
   4bb10:	bl     0x4af30 <std::shared_ptr<rclcpp::Subscription<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void>, std_msgs::msg::Float32_<std::allocator<void> >, std_msgs::msg::Float32_<std::allocator<void> >, rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void> > > > rclcpp::Node::create_subscription<std_msgs::msg::Float32_<std::allocator<void> >, DmGripperNode::DmGripperNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >), std::allocator<void>, rclcpp::Subscription<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void>, std_msgs::msg::Float32_<std::allocator<void> >, std_msgs::msg::Float32_<std::allocator<void> >, rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void> > >, rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void> > >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::QoS const&, DmGripperNode::DmGripperNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >)&&, rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void> > const&, rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void> >::SharedPtr)>
   4bb14:	ldr    q0, [sp, #112]
   4bb18:	stp    xzr, xzr, [sp, #112]
   4bb1c:	ldr    x0, [x19, #1064]
   4bb20:	str    q0, [x19, #1056]
   4bb24:	cbz    x0, 0x4bb38 <DmGripperNode::DmGripperNode()+0xa58>
   4bb28:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4bb2c:	ldr    x0, [sp, #120]
   4bb30:	cbz    x0, 0x4bb38 <DmGripperNode::DmGripperNode()+0xa58>
   4bb34:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4bb38:	ldr    x0, [sp, #392]
   4bb3c:	cbz    x0, 0x4bb44 <DmGripperNode::DmGripperNode()+0xa64>
   4bb40:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4bb44:	mov    x0, x20
   4bb48:	bl     0x2b0d0 <rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void> >::~SubscriptionOptionsWithAllocator()>
   4bb4c:	ldr    x0, [sp, #576]
   4bb50:	cmp    x0, x22
   4bb54:	b.eq   0x4bb64 <DmGripperNode::DmGripperNode()+0xa84>
   4bb58:	ldr    x1, [sp, #592]
   4bb5c:	add    x1, x1, #1
   4bb60:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4bb64:	adrp   x1, 0x51000
   4bb68:	mov    x0, x21
   4bb6c:	add    x1, x1, #1616	// 0x51650 "control/gripperValueR"
   4bb70:	bl     0x17010 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   4bb74:	add    x2, sp, #1584
   4bb78:	add    x4, sp, #1584
   4bb7c:	movi   v0.4s, #0
   4bb80:	adrp   x0, 0x51000
   4bb84:	movi   v1.2s, #2
   4bb88:	add    x1, x0, #1600	// 0x51640 "/statistics"
   4bb8c:	stp    xzr, xzr, [x2, #16]
   4bb90:	mov    x3, #1
   4bb94:	mov    x2, #2
   4bb98:	str    xzr, [sp, #1616]
   4bb9c:	str    xzr, [sp, #1624]
   4bba0:	stp    xzr, xzr, [x4, #48]
   4bba4:	str    xzr, [sp, #1648]
   4bba8:	str    xzr, [sp, #1656]
   4bbac:	stp    xzr, xzr, [x4, #80]
   4bbb0:	str    xzr, [sp, #1680]
   4bbb4:	str    xzr, [sp, #1688]
   4bbb8:	stp    xzr, xzr, [x4, #112]
   4bbbc:	ldr    x0, [sp, #32]
   4bbc0:	str    xzr, [sp, #1712]
   4bbc4:	str    xzr, [sp, #1720]
   4bbc8:	str    x3, [sp, #1728]
   4bbcc:	str    x19, [sp, #240]
   4bbd0:	stur   q0, [x4, #152]
   4bbd4:	str    d1, [sp, #1752]
   4bbd8:	str    q0, [sp, #1760]
   4bbdc:	str    x2, [sp, #1776]
   4bbe0:	bl     0x17010 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   4bbe4:	movi   v2.4s, #0
   4bbe8:	add    x2, sp, #1896
   4bbec:	ldr    x1, [sp, #40]
   4bbf0:	str    x1, [sp, #1824]
   4bbf4:	add    x1, sp, #2096
   4bbf8:	mov    x0, #1000
   4bbfc:	str    x0, [sp, #1816]
   4bc00:	mov    x0, #24
   4bc04:	str    xzr, [sp, #1832]
   4bc08:	strb   wzr, [sp, #1840]
   4bc0c:	str    q2, [sp, #1856]
   4bc10:	str    xzr, [sp, #1872]
   4bc14:	stp    xzr, xzr, [x1, #-216]
   4bc18:	strb   wzr, [sp, #1928]
   4bc1c:	ldr    x1, [sp, #48]
   4bc20:	stp    x1, xzr, [x2, #16]
   4bc24:	add    x1, sp, #2096
   4bc28:	sub    x3, x1, #152
   4bc2c:	stp    xzr, xzr, [x2]
   4bc30:	stp    q2, q2, [x3]
   4bc34:	stp    q2, q2, [x3, #32]
   4bc38:	str    xzr, [sp, #2008]
   4bc3c:	bl     0x15120 <operator new(unsigned long)@plt>
   4bc40:	mov    x2, x0
   4bc44:	movi   v0.2s, #1
   4bc48:	adrp   x0, 0x75000
   4bc4c:	add    x1, x0, #4072	// 0x75fe8 .data.rel.ro
   4bc50:	mov    x0, #144
   4bc54:	str    x2, [sp, #32]
   4bc58:	str    x1, [x2]
   4bc5c:	str    d0, [x2, #8]
   4bc60:	str    xzr, [sp, #384]
   4bc64:	bl     0x15120 <operator new(unsigned long)@plt>
   4bc68:	movi   v1.2s, #1
   4bc6c:	mov    x25, x0
   4bc70:	mov    x28, x25
   4bc74:	adrp   x0, 0x76000
   4bc78:	movi   v0.4s, #0
   4bc7c:	add    x2, x0, #32	// 0x76020 .data.rel.ro
   4bc80:	adrp   x0, 0x75000
   4bc84:	add    x1, x0, #3208	// 0x75c88 .data.rel.ro
   4bc88:	str    d1, [x25, #8]
   4bc8c:	mov    x0, #24
   4bc90:	str    x2, [x28], #16
   4bc94:	stp    x1, xzr, [x25, #16]
   4bc98:	str    xzr, [x25, #32]
   4bc9c:	str    q0, [x25, #48]
   4bca0:	stur   q0, [x25, #72]
   4bca4:	str    xzr, [x28, #80]
   4bca8:	bl     0x15120 <operator new(unsigned long)@plt>
   4bcac:	movi   v0.2s, #1
   4bcb0:	mov    x2, x0
   4bcb4:	mov    x3, x2
   4bcb8:	adrp   x0, 0x76000
   4bcbc:	add    x1, x0, #1040	// 0x76410 .data.rel.ro
   4bcc0:	ldr    x0, [x25, #32]
   4bcc4:	str    d0, [x2, #8]
   4bcc8:	str    x1, [x3], #16
   4bccc:	stp    x3, x2, [x25, #24]
   4bcd0:	cbz    x0, 0x4bcd8 <DmGripperNode::DmGripperNode()+0xbf8>
   4bcd4:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4bcd8:	mov    x0, #24
   4bcdc:	bl     0x15120 <operator new(unsigned long)@plt>
   4bce0:	movi   v0.2s, #1
   4bce4:	mov    x2, x0
   4bce8:	mov    x3, x2
   4bcec:	adrp   x0, 0x76000
   4bcf0:	add    x1, x0, #1096	// 0x76448 .data.rel.ro
   4bcf4:	ldr    x0, [x25, #56]
   4bcf8:	str    d0, [x2, #8]
   4bcfc:	str    x1, [x3], #16
   4bd00:	stp    x3, x2, [x25, #48]
   4bd04:	cbz    x0, 0x4bd0c <DmGripperNode::DmGripperNode()+0xc2c>
   4bd08:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4bd0c:	mov    x0, #24
   4bd10:	bl     0x15120 <operator new(unsigned long)@plt>
   4bd14:	movi   v0.2s, #1
   4bd18:	mov    x2, x0
   4bd1c:	mov    x3, x2
   4bd20:	adrp   x0, 0x76000
   4bd24:	add    x1, x0, #1152	// 0x76480 .data.rel.ro
   4bd28:	ldr    x0, [x25, #80]
   4bd2c:	str    d0, [x2, #8]
   4bd30:	str    x1, [x3], #16
   4bd34:	stp    x3, x2, [x25, #72]
   4bd38:	cbz    x0, 0x4bd40 <DmGripperNode::DmGripperNode()+0xc60>
   4bd3c:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4bd40:	add    x0, x25, #104
   4bd44:	mov    x8, x23
   4bd48:	str    x0, [sp, #40]
   4bd4c:	bl     0x150e0 <rcutils_get_default_allocator@plt>
   4bd50:	ldp    q0, q1, [x23]
   4bd54:	add    x2, x25, #104
   4bd58:	ldr    x1, [x23, #32]
   4bd5c:	str    x1, [x25, #136]
   4bd60:	ldr    x0, [sp, #32]
   4bd64:	stp    q0, q1, [x2]
   4bd68:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4bd6c:	stp    x28, x25, [sp, #384]
   4bd70:	add    x8, sp, #128
   4bd74:	ldr    x2, [sp, #24]
   4bd78:	mov    x5, x26
   4bd7c:	mov    x4, x20
   4bd80:	mov    x3, x27
   4bd84:	mov    x1, x21
   4bd88:	mov    x0, x19
   4bd8c:	bl     0x49d20 <std::shared_ptr<rclcpp::Subscription<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void>, std_msgs::msg::Float32_<std::allocator<void> >, std_msgs::msg::Float32_<std::allocator<void> >, rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void> > > > rclcpp::Node::create_subscription<std_msgs::msg::Float32_<std::allocator<void> >, DmGripperNode::DmGripperNode()::'lambda0'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >), std::allocator<void>, rclcpp::Subscription<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void>, std_msgs::msg::Float32_<std::allocator<void> >, std_msgs::msg::Float32_<std::allocator<void> >, rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void> > >, rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void> > >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::QoS const&, DmGripperNode::DmGripperNode()::'lambda0'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >)&&, rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void> > const&, rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void> >::SharedPtr)>
   4bd90:	ldr    q0, [sp, #128]
   4bd94:	stp    xzr, xzr, [sp, #128]
   4bd98:	ldr    x0, [x19, #1080]
   4bd9c:	str    q0, [x19, #1072]
   4bda0:	cbz    x0, 0x4bdb4 <DmGripperNode::DmGripperNode()+0xcd4>
   4bda4:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4bda8:	ldr    x0, [sp, #136]
   4bdac:	cbz    x0, 0x4bdb4 <DmGripperNode::DmGripperNode()+0xcd4>
   4bdb0:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4bdb4:	ldr    x0, [sp, #392]
   4bdb8:	cbz    x0, 0x4bdc0 <DmGripperNode::DmGripperNode()+0xce0>
   4bdbc:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4bdc0:	mov    x0, x20
   4bdc4:	bl     0x2b0d0 <rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void> >::~SubscriptionOptionsWithAllocator()>
   4bdc8:	ldr    x0, [sp, #576]
   4bdcc:	cmp    x0, x22
   4bdd0:	b.eq   0x4bde0 <DmGripperNode::DmGripperNode()+0xd00>
   4bdd4:	ldr    x1, [sp, #592]
   4bdd8:	add    x1, x1, #1
   4bddc:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4bde0:	adrp   x1, 0x51000
   4bde4:	mov    x0, x24
   4bde8:	add    x1, x1, #1640	// 0x51668 "info/gripper_feedback_L"
   4bdec:	bl     0x17010 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   4bdf0:	mov    x0, x26
   4bdf4:	mov    x1, #10
   4bdf8:	bl     0x156e0 <rclcpp::QoS::QoS(unsigned long)@plt>
   4bdfc:	mov    x2, #2
   4be00:	str    x2, [sp, #1600]
   4be04:	add    x2, sp, #1584
   4be08:	mov    x1, #1
   4be0c:	movi   v0.4s, #0
   4be10:	add    x23, sp, #1760
   4be14:	mov    x0, x19
   4be18:	stp    xzr, xzr, [x2, #24]
   4be1c:	str    xzr, [sp, #1624]
   4be20:	str    xzr, [sp, #1632]
   4be24:	stp    xzr, xzr, [x2, #56]
   4be28:	str    xzr, [sp, #1656]
   4be2c:	str    xzr, [sp, #1664]
   4be30:	stp    xzr, xzr, [x2, #88]
   4be34:	str    xzr, [sp, #1688]
   4be38:	str    xzr, [sp, #1696]
   4be3c:	str    x1, [sp, #1704]
   4be40:	add    x1, sp, #2096
   4be44:	str    q0, [sp, #1712]
   4be48:	str    q0, [sp, #1728]
   4be4c:	str    x23, [sp, #1744]
   4be50:	str    xzr, [sp, #1752]
   4be54:	strb   wzr, [sp, #1760]
   4be58:	str    q0, [sp, #1776]
   4be5c:	str    xzr, [sp, #1792]
   4be60:	stp    xzr, xzr, [x2, #216]
   4be64:	str    xzr, [sp, #1816]
   4be68:	str    xzr, [sp, #1824]
   4be6c:	stur   q0, [x2, #248]
   4be70:	stur   q0, [x1, #-248]
   4be74:	stur   q0, [x1, #-232]
   4be78:	bl     0x14ac0 <rclcpp::Node::get_sub_namespace[abi:cxx11]() const@plt>
   4be7c:	mov    x1, x0
   4be80:	mov    x8, x21
   4be84:	mov    x0, x24
   4be88:	bl     0x289d0 <rclcpp::extend_name_with_sub_namespace(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   4be8c:	add    x8, sp, #144
   4be90:	mov    x4, x20
   4be94:	mov    x3, x26
   4be98:	mov    x2, x21
   4be9c:	mov    x1, x19
   4bea0:	mov    x0, x19
   4bea4:	bl     0x37cf0 <std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > rclcpp::detail::create_publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void>, rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> >, rclcpp::Node, rclcpp::Node>(rclcpp::Node&, rclcpp::Node&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::QoS const&, rclcpp::PublisherOptionsWithAllocator<std::allocator<void> > const&)>
   4bea8:	ldr    x0, [sp, #576]
   4beac:	cmp    x0, x22
   4beb0:	b.eq   0x4bec0 <DmGripperNode::DmGripperNode()+0xde0>
   4beb4:	ldr    x1, [sp, #592]
   4beb8:	add    x1, x1, #1
   4bebc:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4bec0:	ldr    q0, [sp, #144]
   4bec4:	stp    xzr, xzr, [sp, #144]
   4bec8:	ldr    x0, [x19, #1096]
   4becc:	str    q0, [x19, #1088]
   4bed0:	cbz    x0, 0x4bee4 <DmGripperNode::DmGripperNode()+0xe04>
   4bed4:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4bed8:	ldr    x0, [sp, #152]
   4bedc:	cbz    x0, 0x4bee4 <DmGripperNode::DmGripperNode()+0xe04>
   4bee0:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4bee4:	mov    x0, x20
   4bee8:	bl     0x307f0 <rclcpp::PublisherOptionsWithAllocator<std::allocator<void> >::~PublisherOptionsWithAllocator()>
   4beec:	ldr    x1, [sp, #16]
   4bef0:	ldr    x0, [sp, #544]
   4bef4:	cmp    x0, x1
   4bef8:	b.eq   0x4bf08 <DmGripperNode::DmGripperNode()+0xe28>
   4befc:	ldr    x1, [sp, #560]
   4bf00:	add    x1, x1, #1
   4bf04:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4bf08:	adrp   x1, 0x51000
   4bf0c:	mov    x0, x24
   4bf10:	add    x1, x1, #1664	// 0x51680 "info/gripper_feedback_R"
   4bf14:	bl     0x17010 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   4bf18:	mov    x0, x26
   4bf1c:	mov    x1, #10
   4bf20:	bl     0x156e0 <rclcpp::QoS::QoS(unsigned long)@plt>
   4bf24:	mov    x2, #2
   4bf28:	str    x2, [sp, #1600]
   4bf2c:	add    x2, sp, #1584
   4bf30:	mov    x1, #1
   4bf34:	movi   v0.4s, #0
   4bf38:	mov    x0, x19
   4bf3c:	stp    xzr, xzr, [x2, #24]
   4bf40:	str    xzr, [sp, #1624]
   4bf44:	str    xzr, [sp, #1632]
   4bf48:	stp    xzr, xzr, [x2, #56]
   4bf4c:	str    xzr, [sp, #1656]
   4bf50:	str    xzr, [sp, #1664]
   4bf54:	stp    xzr, xzr, [x2, #88]
   4bf58:	str    xzr, [sp, #1688]
   4bf5c:	str    xzr, [sp, #1696]
   4bf60:	str    x1, [sp, #1704]
   4bf64:	add    x1, sp, #2096
   4bf68:	str    q0, [sp, #1712]
   4bf6c:	str    q0, [sp, #1728]
   4bf70:	str    x23, [sp, #1744]
   4bf74:	str    xzr, [sp, #1752]
   4bf78:	strb   wzr, [sp, #1760]
   4bf7c:	str    q0, [sp, #1776]
   4bf80:	str    xzr, [sp, #1792]
   4bf84:	stp    xzr, xzr, [x2, #216]
   4bf88:	str    xzr, [sp, #1816]
   4bf8c:	str    xzr, [sp, #1824]
   4bf90:	stur   q0, [x2, #248]
   4bf94:	stur   q0, [x1, #-248]
   4bf98:	stur   q0, [x1, #-232]
   4bf9c:	bl     0x14ac0 <rclcpp::Node::get_sub_namespace[abi:cxx11]() const@plt>
   4bfa0:	mov    x1, x0
   4bfa4:	mov    x8, x21
   4bfa8:	mov    x0, x24
   4bfac:	bl     0x289d0 <rclcpp::extend_name_with_sub_namespace(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   4bfb0:	add    x8, sp, #160
   4bfb4:	mov    x4, x20
   4bfb8:	mov    x3, x26
   4bfbc:	mov    x2, x21
   4bfc0:	mov    x1, x19
   4bfc4:	mov    x0, x19
   4bfc8:	bl     0x37cf0 <std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > rclcpp::detail::create_publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void>, rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> >, rclcpp::Node, rclcpp::Node>(rclcpp::Node&, rclcpp::Node&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::QoS const&, rclcpp::PublisherOptionsWithAllocator<std::allocator<void> > const&)>
   4bfcc:	ldr    x0, [sp, #576]
   4bfd0:	cmp    x0, x22
   4bfd4:	b.eq   0x4bfe4 <DmGripperNode::DmGripperNode()+0xf04>
   4bfd8:	ldr    x1, [sp, #592]
   4bfdc:	add    x1, x1, #1
   4bfe0:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4bfe4:	ldr    q0, [sp, #160]
   4bfe8:	stp    xzr, xzr, [sp, #160]
   4bfec:	ldr    x0, [x19, #1112]
   4bff0:	str    q0, [x19, #1104]
   4bff4:	cbz    x0, 0x4c008 <DmGripperNode::DmGripperNode()+0xf28>
   4bff8:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4bffc:	ldr    x0, [sp, #168]
   4c000:	cbz    x0, 0x4c008 <DmGripperNode::DmGripperNode()+0xf28>
   4c004:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4c008:	mov    x0, x20
   4c00c:	bl     0x307f0 <rclcpp::PublisherOptionsWithAllocator<std::allocator<void> >::~PublisherOptionsWithAllocator()>
   4c010:	ldr    x1, [sp, #16]
   4c014:	ldr    x0, [sp, #544]
   4c018:	cmp    x0, x1
   4c01c:	b.eq   0x4c02c <DmGripperNode::DmGripperNode()+0xf4c>
   4c020:	ldr    x1, [sp, #560]
   4c024:	add    x1, x1, #1
   4c028:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4c02c:	adrp   x1, 0x51000
   4c030:	mov    x0, x24
   4c034:	add    x1, x1, #1688	// 0x51698 "info/gripper_feedback_L_err"
   4c038:	bl     0x17010 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   4c03c:	mov    x0, x26
   4c040:	mov    x1, #5
   4c044:	bl     0x156e0 <rclcpp::QoS::QoS(unsigned long)@plt>
   4c048:	mov    x2, #2
   4c04c:	str    x2, [sp, #1600]
   4c050:	add    x2, sp, #1584
   4c054:	mov    x1, #1
   4c058:	movi   v0.4s, #0
   4c05c:	mov    x0, x19
   4c060:	stp    xzr, xzr, [x2, #24]
   4c064:	str    xzr, [sp, #1624]
   4c068:	str    xzr, [sp, #1632]
   4c06c:	stp    xzr, xzr, [x2, #56]
   4c070:	str    xzr, [sp, #1656]
   4c074:	str    xzr, [sp, #1664]
   4c078:	stp    xzr, xzr, [x2, #88]
   4c07c:	str    xzr, [sp, #1688]
   4c080:	str    xzr, [sp, #1696]
   4c084:	str    x1, [sp, #1704]
   4c088:	add    x1, sp, #2096
   4c08c:	str    q0, [sp, #1712]
   4c090:	str    q0, [sp, #1728]
   4c094:	str    x23, [sp, #1744]
   4c098:	str    xzr, [sp, #1752]
   4c09c:	strb   wzr, [sp, #1760]
   4c0a0:	str    q0, [sp, #1776]
   4c0a4:	str    xzr, [sp, #1792]
   4c0a8:	stp    xzr, xzr, [x2, #216]
   4c0ac:	str    xzr, [sp, #1816]
   4c0b0:	str    xzr, [sp, #1824]
   4c0b4:	stur   q0, [x2, #248]
   4c0b8:	stur   q0, [x1, #-248]
   4c0bc:	stur   q0, [x1, #-232]
   4c0c0:	bl     0x14ac0 <rclcpp::Node::get_sub_namespace[abi:cxx11]() const@plt>
   4c0c4:	mov    x1, x0
   4c0c8:	mov    x8, x21
   4c0cc:	mov    x0, x24
   4c0d0:	bl     0x289d0 <rclcpp::extend_name_with_sub_namespace(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   4c0d4:	add    x8, sp, #176
   4c0d8:	mov    x4, x20
   4c0dc:	mov    x3, x26
   4c0e0:	mov    x2, x21
   4c0e4:	mov    x1, x19
   4c0e8:	mov    x0, x19
   4c0ec:	bl     0x381f0 <std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > rclcpp::detail::create_publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void>, rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> >, rclcpp::Node, rclcpp::Node>(rclcpp::Node&, rclcpp::Node&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::QoS const&, rclcpp::PublisherOptionsWithAllocator<std::allocator<void> > const&)>
   4c0f0:	ldr    x0, [sp, #576]
   4c0f4:	cmp    x0, x22
   4c0f8:	b.eq   0x4c108 <DmGripperNode::DmGripperNode()+0x1028>
   4c0fc:	ldr    x1, [sp, #592]
   4c100:	add    x1, x1, #1
   4c104:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4c108:	ldr    q0, [sp, #176]
   4c10c:	stp    xzr, xzr, [sp, #176]
   4c110:	ldr    x0, [x19, #1128]
   4c114:	str    q0, [x19, #1120]
   4c118:	cbz    x0, 0x4c12c <DmGripperNode::DmGripperNode()+0x104c>
   4c11c:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4c120:	ldr    x0, [sp, #184]
   4c124:	cbz    x0, 0x4c12c <DmGripperNode::DmGripperNode()+0x104c>
   4c128:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4c12c:	mov    x0, x20
   4c130:	bl     0x307f0 <rclcpp::PublisherOptionsWithAllocator<std::allocator<void> >::~PublisherOptionsWithAllocator()>
   4c134:	ldr    x1, [sp, #16]
   4c138:	ldr    x0, [sp, #544]
   4c13c:	cmp    x0, x1
   4c140:	b.eq   0x4c150 <DmGripperNode::DmGripperNode()+0x1070>
   4c144:	ldr    x1, [sp, #560]
   4c148:	add    x1, x1, #1
   4c14c:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4c150:	adrp   x1, 0x51000
   4c154:	mov    x0, x24
   4c158:	add    x1, x1, #1720	// 0x516b8 "info/gripper_feedback_R_err"
   4c15c:	bl     0x17010 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   4c160:	mov    x0, x26
   4c164:	mov    x1, #5
   4c168:	bl     0x156e0 <rclcpp::QoS::QoS(unsigned long)@plt>
   4c16c:	mov    x2, #2
   4c170:	str    x2, [sp, #1600]
   4c174:	add    x2, sp, #1584
   4c178:	mov    x1, #1
   4c17c:	movi   v0.4s, #0
   4c180:	mov    x0, x19
   4c184:	stp    xzr, xzr, [x2, #24]
   4c188:	str    xzr, [sp, #1624]
   4c18c:	str    xzr, [sp, #1632]
   4c190:	stp    xzr, xzr, [x2, #56]
   4c194:	str    xzr, [sp, #1656]
   4c198:	str    xzr, [sp, #1664]
   4c19c:	stp    xzr, xzr, [x2, #88]
   4c1a0:	str    xzr, [sp, #1688]
   4c1a4:	str    xzr, [sp, #1696]
   4c1a8:	str    x1, [sp, #1704]
   4c1ac:	add    x1, sp, #2096
   4c1b0:	str    q0, [sp, #1712]
   4c1b4:	str    q0, [sp, #1728]
   4c1b8:	str    x23, [sp, #1744]
   4c1bc:	str    xzr, [sp, #1752]
   4c1c0:	strb   wzr, [sp, #1760]
   4c1c4:	str    q0, [sp, #1776]
   4c1c8:	str    xzr, [sp, #1792]
   4c1cc:	stp    xzr, xzr, [x2, #216]
   4c1d0:	str    xzr, [sp, #1816]
   4c1d4:	str    xzr, [sp, #1824]
   4c1d8:	stur   q0, [x2, #248]
   4c1dc:	stur   q0, [x1, #-248]
   4c1e0:	stur   q0, [x1, #-232]
   4c1e4:	bl     0x14ac0 <rclcpp::Node::get_sub_namespace[abi:cxx11]() const@plt>
   4c1e8:	mov    x1, x0
   4c1ec:	mov    x8, x21
   4c1f0:	mov    x0, x24
   4c1f4:	bl     0x289d0 <rclcpp::extend_name_with_sub_namespace(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   4c1f8:	add    x8, sp, #192
   4c1fc:	mov    x4, x20
   4c200:	mov    x3, x26
   4c204:	mov    x2, x21
   4c208:	mov    x1, x19
   4c20c:	mov    x0, x19
   4c210:	bl     0x381f0 <std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> > > rclcpp::detail::create_publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void>, rclcpp::Publisher<std_msgs::msg::Int32MultiArray_<std::allocator<void> >, std::allocator<void> >, rclcpp::Node, rclcpp::Node>(rclcpp::Node&, rclcpp::Node&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::QoS const&, rclcpp::PublisherOptionsWithAllocator<std::allocator<void> > const&)>
   4c214:	ldr    x0, [sp, #576]
   4c218:	cmp    x0, x22
   4c21c:	b.eq   0x4c22c <DmGripperNode::DmGripperNode()+0x114c>
   4c220:	ldr    x1, [sp, #592]
   4c224:	add    x1, x1, #1
   4c228:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4c22c:	ldr    q0, [sp, #192]
   4c230:	stp    xzr, xzr, [sp, #192]
   4c234:	ldr    x0, [x19, #1144]
   4c238:	str    q0, [x19, #1136]
   4c23c:	cbz    x0, 0x4c250 <DmGripperNode::DmGripperNode()+0x1170>
   4c240:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4c244:	ldr    x0, [sp, #200]
   4c248:	cbz    x0, 0x4c250 <DmGripperNode::DmGripperNode()+0x1170>
   4c24c:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4c250:	mov    x0, x20
   4c254:	bl     0x307f0 <rclcpp::PublisherOptionsWithAllocator<std::allocator<void> >::~PublisherOptionsWithAllocator()>
   4c258:	ldr    x1, [sp, #16]
   4c25c:	ldr    x0, [sp, #544]
   4c260:	cmp    x0, x1
   4c264:	b.eq   0x4c274 <DmGripperNode::DmGripperNode()+0x1194>
   4c268:	ldr    x1, [sp, #560]
   4c26c:	add    x1, x1, #1
   4c270:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4c274:	adrp   x1, 0x51000
   4c278:	mov    x0, x20
   4c27c:	add    x1, x1, #1752	// 0x516d8 "control/reset_grippers"
   4c280:	bl     0x17010 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   4c284:	adrp   x0, 0x57000
   4c288:	add    x23, sp, #224
   4c28c:	add    x3, x0, #2504	// 0x579c8 "message_age"
   4c290:	mov    x8, x27
   4c294:	add    x3, x3, #192
   4c298:	mov    x2, x23
   4c29c:	mov    x4, x26
   4c2a0:	mov    x1, x20
   4c2a4:	mov    x0, x19
   4c2a8:	str    x19, [sp, #224]
   4c2ac:	stp    xzr, xzr, [sp, #384]
   4c2b0:	bl     0x40150 <rclcpp::Service<std_srvs::srv::Trigger>::SharedPtr rclcpp::Node::create_service<std_srvs::srv::Trigger, DmGripperNode::DmGripperNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, DmGripperNode::DmGripperNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)&&, rmw_qos_profile_s const&, std::shared_ptr<rclcpp::CallbackGroup>)>
   4c2b4:	ldr    q0, [sp, #240]
   4c2b8:	stp    xzr, xzr, [sp, #240]
   4c2bc:	ldr    x0, [x19, #1160]
   4c2c0:	str    q0, [x19, #1152]
   4c2c4:	cbz    x0, 0x4c2d8 <DmGripperNode::DmGripperNode()+0x11f8>
   4c2c8:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4c2cc:	ldr    x0, [sp, #248]
   4c2d0:	cbz    x0, 0x4c2d8 <DmGripperNode::DmGripperNode()+0x11f8>
   4c2d4:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4c2d8:	ldr    x0, [sp, #392]
   4c2dc:	cbz    x0, 0x4c2e4 <DmGripperNode::DmGripperNode()+0x1204>
   4c2e0:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4c2e4:	ldr    x0, [sp, #1600]
   4c2e8:	add    x1, sp, #1616
   4c2ec:	cmp    x0, x1
   4c2f0:	b.eq   0x4c300 <DmGripperNode::DmGripperNode()+0x1220>
   4c2f4:	ldr    x1, [sp, #1616]
   4c2f8:	add    x1, x1, #1
   4c2fc:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4c300:	mov    x0, #225833675390976
   4c304:	add    x25, sp, #248
   4c308:	movk   x0, #16845, lsl #48
   4c30c:	fmov   d0, x0
   4c310:	add    x24, sp, #392
   4c314:	mov    x1, x25
   4c318:	fdiv   d0, d0, d8
   4c31c:	mov    x0, x24
   4c320:	stp    xzr, xzr, [sp, #240]
   4c324:	str    xzr, [sp, #384]
   4c328:	fcvtzs x22, d0
   4c32c:	bl     0x2a670 <std::__shared_count<(__gnu_cxx::_Lock_policy)2>::__shared_count(std::__shared_count<(__gnu_cxx::_Lock_policy)2> const&)>
   4c330:	ldr    x3, [x19, #24]
   4c334:	add    x8, sp, #208
   4c338:	ldr    x4, [x19, #72]
   4c33c:	mov    x2, x26
   4c340:	mov    x0, x22
   4c344:	mov    x1, x19
   4c348:	bl     0x33e70 <rclcpp::WallTimer<DmGripperNode::DmGripperNode()::'lambda2'(), nullptr>::SharedPtr rclcpp::create_wall_timer<long, std::ratio<1l, 1000000000l>, DmGripperNode::DmGripperNode()::'lambda2'()>(std::chrono::duration<long, std::ratio<1l, 1000000000l> >, DmGripperNode::DmGripperNode()::'lambda2'(), std::shared_ptr<rclcpp::CallbackGroup>, rclcpp::node_interfaces::NodeBaseInterface*, rclcpp::node_interfaces::NodeTimersInterface*)>
   4c34c:	ldr    x0, [sp, #392]
   4c350:	cbz    x0, 0x4c358 <DmGripperNode::DmGripperNode()+0x1278>
   4c354:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4c358:	ldr    q0, [sp, #208]
   4c35c:	stp    xzr, xzr, [sp, #208]
   4c360:	ldr    x0, [x19, #1176]
   4c364:	str    q0, [x19, #1168]
   4c368:	cbz    x0, 0x4c37c <DmGripperNode::DmGripperNode()+0x129c>
   4c36c:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4c370:	ldr    x0, [sp, #216]
   4c374:	cbz    x0, 0x4c37c <DmGripperNode::DmGripperNode()+0x129c>
   4c378:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4c37c:	ldr    x0, [sp, #248]
   4c380:	cbz    x0, 0x4c388 <DmGripperNode::DmGripperNode()+0x12a8>
   4c384:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4c388:	mov    x0, #225833675390976
   4c38c:	mov    x1, x25
   4c390:	movk   x0, #16845, lsl #48
   4c394:	fmov   d0, x0
   4c398:	mov    x0, x24
   4c39c:	stp    xzr, xzr, [sp, #240]
   4c3a0:	fdiv   d0, d0, d9
   4c3a4:	str    xzr, [sp, #384]
   4c3a8:	fcvtzs x22, d0
   4c3ac:	bl     0x2a670 <std::__shared_count<(__gnu_cxx::_Lock_policy)2>::__shared_count(std::__shared_count<(__gnu_cxx::_Lock_policy)2> const&)>
   4c3b0:	ldr    x3, [x19, #24]
   4c3b4:	mov    x8, x23
   4c3b8:	ldr    x4, [x19, #72]
   4c3bc:	mov    x2, x26
   4c3c0:	mov    x1, x19
   4c3c4:	mov    x0, x22
   4c3c8:	bl     0x34350 <rclcpp::WallTimer<DmGripperNode::DmGripperNode()::'lambda3'(), nullptr>::SharedPtr rclcpp::create_wall_timer<long, std::ratio<1l, 1000000000l>, DmGripperNode::DmGripperNode()::'lambda3'()>(std::chrono::duration<long, std::ratio<1l, 1000000000l> >, DmGripperNode::DmGripperNode()::'lambda3'(), std::shared_ptr<rclcpp::CallbackGroup>, rclcpp::node_interfaces::NodeBaseInterface*, rclcpp::node_interfaces::NodeTimersInterface*)>
   4c3cc:	ldr    x0, [sp, #392]
   4c3d0:	cbz    x0, 0x4c3d8 <DmGripperNode::DmGripperNode()+0x12f8>
   4c3d4:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4c3d8:	ldr    q0, [sp, #224]
   4c3dc:	stp    xzr, xzr, [sp, #224]
   4c3e0:	ldr    x0, [x19, #1192]
   4c3e4:	str    q0, [x19, #1184]
   4c3e8:	cbz    x0, 0x4c3fc <DmGripperNode::DmGripperNode()+0x131c>
   4c3ec:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4c3f0:	ldr    x0, [sp, #232]
   4c3f4:	cbz    x0, 0x4c3fc <DmGripperNode::DmGripperNode()+0x131c>
   4c3f8:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4c3fc:	ldr    x0, [sp, #248]
   4c400:	cbz    x0, 0x4c408 <DmGripperNode::DmGripperNode()+0x1328>
   4c404:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4c408:	adrp   x0, 0x78000
   4c40c:	ldr    x0, [x0, #3856]	// GOT 0x78f10 -> g_rcutils_logging_initialized
   4c410:	ldrb   w0, [x0]
   4c414:	cbz    w0, 0x4c60c <DmGripperNode::DmGripperNode()+0x152c>
   4c418:	mov    x8, x26
   4c41c:	mov    x0, x19
   4c420:	bl     0x156f0 <rclcpp::Node::get_logger() const@plt>
   4c424:	ldr    x0, [sp, #384]
   4c428:	cbz    x0, 0x4c430 <DmGripperNode::DmGripperNode()+0x1350>
   4c42c:	ldr    x0, [x0]
   4c430:	mov    w1, #20
   4c434:	bl     0x15020 <rcutils_logging_logger_is_enabled_for@plt>
   4c438:	ldr    x1, [sp, #392]
   4c43c:	and    w20, w0, #0xff
   4c440:	cbz    x1, 0x4c44c <DmGripperNode::DmGripperNode()+0x136c>
   4c444:	mov    x0, x1
   4c448:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4c44c:	cbnz   w20, 0x4c5a0 <DmGripperNode::DmGripperNode()+0x14c0>
   4c450:	ldr    x0, [sp, #512]
   4c454:	add    x1, sp, #528
   4c458:	cmp    x0, x1
   4c45c:	b.eq   0x4c46c <DmGripperNode::DmGripperNode()+0x138c>
   4c460:	ldr    x1, [sp, #528]
   4c464:	add    x1, x1, #1
   4c468:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4c46c:	ldr    x0, [sp, #480]
   4c470:	add    x1, sp, #496
   4c474:	cmp    x0, x1
   4c478:	b.eq   0x4c488 <DmGripperNode::DmGripperNode()+0x13a8>
   4c47c:	ldr    x1, [sp, #496]
   4c480:	add    x1, x1, #1
   4c484:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4c488:	adrp   x0, 0x78000
   4c48c:	ldr    x0, [x0, #3864]	// GOT 0x78f18 -> __stack_chk_guard
   4c490:	ldr    x2, [sp, #2632]
   4c494:	ldr    x1, [x0]
   4c498:	subs   x2, x2, x1
   4c49c:	mov    x1, #0
   4c4a0:	b.ne   0x4c688 <DmGripperNode::DmGripperNode()+0x15a8>
   4c4a4:	add    sp, sp, #2640
   4c4a8:	ldp    x19, x20, [sp, #16]
   4c4ac:	ldp    x21, x22, [sp, #32]
   4c4b0:	ldp    x23, x24, [sp, #48]
   4c4b4:	ldp    x25, x26, [sp, #64]
   4c4b8:	ldp    x27, x28, [sp, #80]
   4c4bc:	ldp    d8, d9, [sp, #96]
   4c4c0:	ldp    x29, x30, [sp], #112
   4c4c4:	ret    
   4c4c8:	mov    x0, x19
   4c4cc:	bl     0x2acc0 <DmGripperNode::calibrate_limits()>
   4c4d0:	b      0x4b8bc <DmGripperNode::DmGripperNode()+0x7dc>
   4c4d4:	mov    x0, x25
   4c4d8:	bl     0x4f980 <dm_channel_close>
   4c4dc:	mov    x0, #16
   4c4e0:	bl     0x14d10 <__cxa_allocate_exception@plt>
   4c4e4:	ldr    x1, [sp, #24]
   4c4e8:	mov    x23, x0
   4c4ec:	mov    x8, x20
   4c4f0:	adrp   x0, 0x51000
   4c4f4:	add    x0, x0, #1536	// 0x51600 "cannot open right CAN interface "
   4c4f8:	bl     0x28f80 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(char const*, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   4c4fc:	adrp   x1, 0x50000
   4c500:	mov    x0, x20
   4c504:	mov    x8, x21
   4c508:	add    x1, x1, #1064	// 0x50428 ": "
   4c50c:	bl     0x28d60 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >&&, char const*)>
   4c510:	bl     0x15310 <__errno_location@plt>
   4c514:	ldr    w0, [x0]
   4c518:	bl     0x14e40 <strerror@plt>
   4c51c:	mov    x1, x0
   4c520:	mov    x8, x24
   4c524:	mov    x0, x21
   4c528:	bl     0x28d60 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >&&, char const*)>
   4c52c:	mov    x1, x24
   4c530:	mov    x0, x23
   4c534:	bl     0x15600 <std::runtime_error::runtime_error(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@plt>
   4c538:	ldr    x1, [sp, #16]
   4c53c:	ldr    x0, [sp, #544]
   4c540:	cmp    x0, x1
   4c544:	b.eq   0x4c554 <DmGripperNode::DmGripperNode()+0x1474>
   4c548:	ldr    x1, [sp, #560]
   4c54c:	add    x1, x1, #1
   4c550:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4c554:	ldr    x0, [sp, #576]
   4c558:	cmp    x0, x22
   4c55c:	b.eq   0x4c56c <DmGripperNode::DmGripperNode()+0x148c>
   4c560:	ldr    x1, [sp, #592]
   4c564:	add    x1, x1, #1
   4c568:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4c56c:	ldr    x0, [sp, #1600]
   4c570:	add    x1, sp, #1616
   4c574:	cmp    x0, x1
   4c578:	b.eq   0x4c588 <DmGripperNode::DmGripperNode()+0x14a8>
   4c57c:	ldr    x1, [sp, #1616]
   4c580:	add    x1, x1, #1
   4c584:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4c588:	adrp   x2, 0x78000
   4c58c:	adrp   x1, 0x78000
   4c590:	mov    x0, x23
   4c594:	ldr    x2, [x2, #3936]	// GOT 0x78f60 -> std::runtime_error::~runtime_error()
   4c598:	ldr    x1, [x1, #4072]	// GOT 0x78fe8 -> typeinfo for std::runtime_error
   4c59c:	bl     0x156b0 <__cxa_throw@plt>
   4c5a0:	mov    x8, x26
   4c5a4:	mov    x0, x19
   4c5a8:	bl     0x156f0 <rclcpp::Node::get_logger() const@plt>
   4c5ac:	ldr    x20, [sp, #384]
   4c5b0:	cbz    x20, 0x4c5b8 <DmGripperNode::DmGripperNode()+0x14d8>
   4c5b4:	ldr    x20, [x20]
   4c5b8:	mov    x0, x19
   4c5bc:	bl     0x154e0 <rclcpp::Node::get_namespace() const@plt>
   4c5c0:	ldr    w6, [x19, #952]
   4c5c4:	fmov   d1, d9
   4c5c8:	fmov   d0, d8
   4c5cc:	ldr    w1, [x19, #956]
   4c5d0:	ldr    x5, [sp, #480]
   4c5d4:	str    w1, [sp]
   4c5d8:	ldr    x7, [sp, #512]
   4c5dc:	mov    x4, x0
   4c5e0:	adrp   x3, 0x51000
   4c5e4:	adrp   x0, 0x79000
   4c5e8:	mov    x2, x20
   4c5ec:	add    x3, x3, #1888	// 0x51760 "Native DM gripper ready: namespace=%s control=%.1f Hz feedback=%.1f Hz left=%s/%u right=%s/%u"
   4c5f0:	add    x0, x0, #696	// 0x792b8 .data
   4c5f4:	mov    w1, #20
   4c5f8:	bl     0x15180 <rcutils_log@plt>
   4c5fc:	ldr    x0, [sp, #392]
   4c600:	cbz    x0, 0x4c450 <DmGripperNode::DmGripperNode()+0x1370>
   4c604:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4c608:	b      0x4c450 <DmGripperNode::DmGripperNode()+0x1370>
   4c60c:	bl     0x14b00 <rcutils_logging_initialize@plt>
   4c610:	cbz    w0, 0x4c418 <DmGripperNode::DmGripperNode()+0x1338>
   4c614:	adrp   x22, 0x78000
   4c618:	adrp   x0, 0x51000
   4c61c:	mov    x2, #105
   4c620:	add    x0, x0, #1776	// 0x516f0 "[rcutils|/usr/src/gento-apex-tool/dm_gripper_py/src/dm_gripper_node.cpp:118] error initializing logging: "
   4c624:	ldr    x3, [x22, #4048]	// GOT 0x78fd0 -> stderr
   4c628:	mov    x1, #1
   4c62c:	ldr    x3, [x3]
   4c630:	bl     0x15700 <fwrite@plt>
   4c634:	mov    x8, x21
   4c638:	bl     0x14e30 <rcutils_get_error_string@plt>
   4c63c:	mov    x8, x20
   4c640:	bl     0x14e30 <rcutils_get_error_string@plt>
   4c644:	mov    x0, x20
   4c648:	bl     0x14af0 <strlen@plt>
   4c64c:	ldr    x3, [x22, #4048]	// GOT 0x78fd0 -> stderr
   4c650:	mov    x2, x0
   4c654:	mov    x1, #1
   4c658:	mov    x0, x21
   4c65c:	ldr    x3, [x3]
   4c660:	bl     0x15700 <fwrite@plt>
   4c664:	ldr    x22, [x22, #4048]	// GOT 0x78fd0 -> stderr
   4c668:	adrp   x0, 0x51000
   4c66c:	mov    x2, #1
   4c670:	add    x0, x0, #472	// 0x511d8 "\n"
   4c674:	mov    x1, x2
   4c678:	ldr    x3, [x22]
   4c67c:	bl     0x15700 <fwrite@plt>
   4c680:	bl     0x15150 <rcutils_reset_error@plt>
   4c684:	b      0x4c418 <DmGripperNode::DmGripperNode()+0x1338>
   4c688:	bl     0x14b50 <__stack_chk_fail@plt>
   4c68c:	mov    x21, x0
   4c690:	mov    x0, x20
   4c694:	bl     0x2b0d0 <rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void> >::~SubscriptionOptionsWithAllocator()>
   4c698:	ldr    x0, [sp, #576]
   4c69c:	cmp    x0, x22
   4c6a0:	b.eq   0x4c6b0 <DmGripperNode::DmGripperNode()+0x15d0>
   4c6a4:	ldr    x1, [sp, #592]
   4c6a8:	add    x1, x1, #1
   4c6ac:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4c6b0:	mov    x20, x21
   4c6b4:	ldr    x0, [sp, #512]
   4c6b8:	add    x1, sp, #528
   4c6bc:	cmp    x0, x1
   4c6c0:	b.eq   0x4c744 <DmGripperNode::DmGripperNode()+0x1664>
   4c6c4:	ldr    x1, [sp, #528]
   4c6c8:	add    x1, x1, #1
   4c6cc:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4c6d0:	b      0x4c744 <DmGripperNode::DmGripperNode()+0x1664>
   4c6d4:	ldr    x1, [sp, #1768]
   4c6d8:	mov    x21, x0
   4c6dc:	cbz    x1, 0x4c6e8 <DmGripperNode::DmGripperNode()+0x1608>
   4c6e0:	mov    x0, x1
   4c6e4:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4c6e8:	ldr    x0, [sp, #1744]
   4c6ec:	cbz    x0, 0x4c6f4 <DmGripperNode::DmGripperNode()+0x1614>
   4c6f0:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4c6f4:	mov    x0, x20
   4c6f8:	bl     0x28c50 <rclcpp::SubscriptionEventCallbacks::~SubscriptionEventCallbacks()>
   4c6fc:	b      0x4c698 <DmGripperNode::DmGripperNode()+0x15b8>
   4c700:	mov    x1, x0
   4c704:	mov    x0, x20
   4c708:	mov    x20, x1
   4c70c:	bl     0x28300 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   4c710:	ldr    x0, [sp, #576]
   4c714:	cmp    x0, x22
   4c718:	b.eq   0x4c728 <DmGripperNode::DmGripperNode()+0x1648>
   4c71c:	ldr    x1, [sp, #592]
   4c720:	add    x1, x1, #1
   4c724:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4c728:	ldr    x1, [sp, #16]
   4c72c:	ldr    x0, [sp, #544]
   4c730:	cmp    x0, x1
   4c734:	b.eq   0x4c744 <DmGripperNode::DmGripperNode()+0x1664>
   4c738:	ldr    x1, [sp, #560]
   4c73c:	add    x1, x1, #1
   4c740:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4c744:	ldr    x0, [sp, #480]
   4c748:	add    x1, sp, #496
   4c74c:	cmp    x0, x1
   4c750:	b.eq   0x4c760 <DmGripperNode::DmGripperNode()+0x1680>
   4c754:	ldr    x1, [sp, #496]
   4c758:	add    x1, x1, #1
   4c75c:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4c760:	ldr    x0, [x19, #1192]
   4c764:	cbz    x0, 0x4c76c <DmGripperNode::DmGripperNode()+0x168c>
   4c768:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4c76c:	ldr    x0, [x19, #1176]
   4c770:	cbz    x0, 0x4c778 <DmGripperNode::DmGripperNode()+0x1698>
   4c774:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4c778:	ldr    x0, [x19, #1160]
   4c77c:	cbz    x0, 0x4c784 <DmGripperNode::DmGripperNode()+0x16a4>
   4c780:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4c784:	ldr    x0, [x19, #1144]
   4c788:	cbz    x0, 0x4c790 <DmGripperNode::DmGripperNode()+0x16b0>
   4c78c:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4c790:	ldr    x0, [x19, #1128]
   4c794:	cbz    x0, 0x4c79c <DmGripperNode::DmGripperNode()+0x16bc>
   4c798:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4c79c:	ldr    x0, [x19, #1112]
   4c7a0:	cbz    x0, 0x4c7a8 <DmGripperNode::DmGripperNode()+0x16c8>
   4c7a4:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4c7a8:	ldr    x0, [x19, #1096]
   4c7ac:	cbz    x0, 0x4c7b4 <DmGripperNode::DmGripperNode()+0x16d4>
   4c7b0:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4c7b4:	ldr    x0, [x19, #1080]
   4c7b8:	cbz    x0, 0x4c7c0 <DmGripperNode::DmGripperNode()+0x16e0>
   4c7bc:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4c7c0:	ldr    x0, [x19, #1064]
   4c7c4:	cbz    x0, 0x4c7cc <DmGripperNode::DmGripperNode()+0x16ec>
   4c7c8:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4c7cc:	mov    x0, x19
   4c7d0:	bl     0x14a80 <rclcpp::Node::~Node()@plt>
   4c7d4:	mov    x0, x20
   4c7d8:	bl     0x15710 <_Unwind_Resume@plt>
   4c7dc:	mov    x20, x0
   4c7e0:	b      0x4c710 <DmGripperNode::DmGripperNode()+0x1630>
   4c7e4:	mov    x20, x0
   4c7e8:	b      0x4c728 <DmGripperNode::DmGripperNode()+0x1648>
   4c7ec:	mov    x20, x0
   4c7f0:	b      0x4c744 <DmGripperNode::DmGripperNode()+0x1664>
   4c7f4:	mov    x1, x0
   4c7f8:	mov    x0, x20
   4c7fc:	mov    x20, x1
   4c800:	bl     0x28300 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   4c804:	ldr    x0, [sp, #576]
   4c808:	cmp    x0, x22
   4c80c:	b.eq   0x4c81c <DmGripperNode::DmGripperNode()+0x173c>
   4c810:	ldr    x1, [sp, #592]
   4c814:	add    x1, x1, #1
   4c818:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4c81c:	ldr    x0, [sp, #544]
   4c820:	add    x1, sp, #560
   4c824:	cmp    x0, x1
   4c828:	b.eq   0x4c760 <DmGripperNode::DmGripperNode()+0x1680>
   4c82c:	ldr    x1, [sp, #560]
   4c830:	add    x1, x1, #1
   4c834:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4c838:	b      0x4c760 <DmGripperNode::DmGripperNode()+0x1680>
   4c83c:	mov    x20, x0
   4c840:	b      0x4c804 <DmGripperNode::DmGripperNode()+0x1724>
   4c844:	mov    x20, x0
   4c848:	b      0x4c81c <DmGripperNode::DmGripperNode()+0x173c>
   4c84c:	mov    x20, x0
   4c850:	b      0x4c760 <DmGripperNode::DmGripperNode()+0x1680>
   4c854:	mov    x0, #16
   4c858:	bl     0x14d10 <__cxa_allocate_exception@plt>
   4c85c:	adrp   x1, 0x51000
   4c860:	mov    x21, x0
   4c864:	add    x1, x1, #1440	// 0x515a0 "gripper minimum position must not exceed maximum position"
   4c868:	bl     0x15890 <std::invalid_argument::invalid_argument(char const*)@plt>
   4c86c:	adrp   x2, 0x78000
   4c870:	adrp   x1, 0x78000
   4c874:	mov    x0, x21
   4c878:	ldr    x2, [x2, #3984]	// GOT 0x78f90 -> std::invalid_argument::~invalid_argument()
   4c87c:	ldr    x1, [x1, #4024]	// GOT 0x78fb8 -> typeinfo for std::invalid_argument
   4c880:	bl     0x156b0 <__cxa_throw@plt>
   4c884:	mov    x1, x0
   4c888:	mov    x0, x20
   4c88c:	mov    x20, x1
   4c890:	bl     0x28300 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   4c894:	ldr    x0, [sp, #576]
   4c898:	cmp    x0, x22
   4c89c:	b.eq   0x4c6b4 <DmGripperNode::DmGripperNode()+0x15d4>
   4c8a0:	ldr    x1, [sp, #592]
   4c8a4:	add    x1, x1, #1
   4c8a8:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4c8ac:	b      0x4c6b4 <DmGripperNode::DmGripperNode()+0x15d4>
   4c8b0:	mov    x20, x0
   4c8b4:	mov    x0, x21
   4c8b8:	bl     0x14e90 <__cxa_free_exception@plt>
   4c8bc:	b      0x4c6b4 <DmGripperNode::DmGripperNode()+0x15d4>
   4c8c0:	ldr    x1, [sp, #392]
   4c8c4:	mov    x20, x0
   4c8c8:	cbz    x1, 0x4c6b4 <DmGripperNode::DmGripperNode()+0x15d4>
   4c8cc:	mov    x0, x1
   4c8d0:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4c8d4:	b      0x4c6b4 <DmGripperNode::DmGripperNode()+0x15d4>
   4c8d8:	mov    x20, x0
   4c8dc:	b      0x4c894 <DmGripperNode::DmGripperNode()+0x17b4>
   4c8e0:	mov    x20, x0
   4c8e4:	b      0x4c894 <DmGripperNode::DmGripperNode()+0x17b4>
   4c8e8:	mov    x1, x0
   4c8ec:	mov    x0, x20
   4c8f0:	mov    x20, x1
   4c8f4:	bl     0x307f0 <rclcpp::PublisherOptionsWithAllocator<std::allocator<void> >::~PublisherOptionsWithAllocator()>
   4c8f8:	ldr    x1, [sp, #16]
   4c8fc:	ldr    x0, [sp, #544]
   4c900:	cmp    x0, x1
   4c904:	b.eq   0x4c6b4 <DmGripperNode::DmGripperNode()+0x15d4>
   4c908:	ldr    x1, [sp, #560]
   4c90c:	add    x1, x1, #1
   4c910:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4c914:	b      0x4c6b4 <DmGripperNode::DmGripperNode()+0x15d4>
   4c918:	mov    x20, x0
   4c91c:	b      0x4c8f8 <DmGripperNode::DmGripperNode()+0x1818>
   4c920:	mov    x1, x0
   4c924:	b      0x4c8ec <DmGripperNode::DmGripperNode()+0x180c>
   4c928:	b      0x4c884 <DmGripperNode::DmGripperNode()+0x17a4>
   4c92c:	mov    x20, x0
   4c930:	b      0x4c894 <DmGripperNode::DmGripperNode()+0x17b4>
   4c934:	b      0x4c884 <DmGripperNode::DmGripperNode()+0x17a4>
   4c938:	mov    x20, x0
   4c93c:	b      0x4c894 <DmGripperNode::DmGripperNode()+0x17b4>
   4c940:	b      0x4c884 <DmGripperNode::DmGripperNode()+0x17a4>
   4c944:	mov    x20, x0
   4c948:	b      0x4c894 <DmGripperNode::DmGripperNode()+0x17b4>
   4c94c:	b      0x4c884 <DmGripperNode::DmGripperNode()+0x17a4>
   4c950:	mov    x20, x0
   4c954:	b      0x4c894 <DmGripperNode::DmGripperNode()+0x17b4>
   4c958:	b      0x4c884 <DmGripperNode::DmGripperNode()+0x17a4>
   4c95c:	mov    x20, x0
   4c960:	b      0x4c894 <DmGripperNode::DmGripperNode()+0x17b4>
   4c964:	b      0x4c884 <DmGripperNode::DmGripperNode()+0x17a4>
   4c968:	mov    x20, x0
   4c96c:	b      0x4c894 <DmGripperNode::DmGripperNode()+0x17b4>
   4c970:	b      0x4c884 <DmGripperNode::DmGripperNode()+0x17a4>
   4c974:	mov    x21, x0
   4c978:	ldr    x0, [sp, #32]
   4c97c:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4c980:	mov    x0, x21
   4c984:	b      0x4c68c <DmGripperNode::DmGripperNode()+0x15ac>
   4c988:	ldr    x1, [sp, #392]
   4c98c:	mov    x21, x0
   4c990:	cbz    x1, 0x4c980 <DmGripperNode::DmGripperNode()+0x18a0>
   4c994:	mov    x0, x1
   4c998:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4c99c:	mov    x0, x21
   4c9a0:	b      0x4c68c <DmGripperNode::DmGripperNode()+0x15ac>
   4c9a4:	ldr    x1, [sp, #392]
   4c9a8:	mov    x20, x0
   4c9ac:	cbz    x1, 0x4c9b8 <DmGripperNode::DmGripperNode()+0x18d8>
   4c9b0:	mov    x0, x1
   4c9b4:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4c9b8:	ldr    x0, [sp, #1600]
   4c9bc:	add    x1, sp, #1616
   4c9c0:	cmp    x0, x1
   4c9c4:	b.eq   0x4c6b4 <DmGripperNode::DmGripperNode()+0x15d4>
   4c9c8:	ldr    x1, [sp, #1616]
   4c9cc:	add    x1, x1, #1
   4c9d0:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4c9d4:	b      0x4c6b4 <DmGripperNode::DmGripperNode()+0x15d4>
   4c9d8:	mov    x20, x0
   4c9dc:	b      0x4c8f8 <DmGripperNode::DmGripperNode()+0x1818>
   4c9e0:	mov    x1, x0
   4c9e4:	b      0x4c8ec <DmGripperNode::DmGripperNode()+0x180c>
   4c9e8:	ldr    x2, [sp, #576]
   4c9ec:	mov    x21, x0
   4c9f0:	cmp    x2, x22
   4c9f4:	b.eq   0x4ca08 <DmGripperNode::DmGripperNode()+0x1928>
   4c9f8:	ldr    x1, [sp, #592]
   4c9fc:	mov    x0, x2
   4ca00:	add    x1, x1, #1
   4ca04:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4ca08:	mov    x1, x21
   4ca0c:	b      0x4c8ec <DmGripperNode::DmGripperNode()+0x180c>
   4ca10:	b      0x4c9e8 <DmGripperNode::DmGripperNode()+0x1908>
   4ca14:	mov    x20, x0
   4ca18:	b      0x4c8f8 <DmGripperNode::DmGripperNode()+0x1818>
   4ca1c:	ldr    x1, [x25, #80]
   4ca20:	mov    x21, x0
   4ca24:	cbz    x1, 0x4ca30 <DmGripperNode::DmGripperNode()+0x1950>
   4ca28:	mov    x0, x1
   4ca2c:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4ca30:	ldr    x0, [x25, #56]
   4ca34:	cbz    x0, 0x4ca3c <DmGripperNode::DmGripperNode()+0x195c>
   4ca38:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4ca3c:	ldr    x0, [x25, #32]
   4ca40:	cbz    x0, 0x4ca48 <DmGripperNode::DmGripperNode()+0x1968>
   4ca44:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4ca48:	ldr    x0, [sp, #32]
   4ca4c:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4ca50:	mov    x0, x25
   4ca54:	mov    x1, #144
   4ca58:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4ca5c:	mov    x0, x21
   4ca60:	b      0x4c68c <DmGripperNode::DmGripperNode()+0x15ac>
   4ca64:	b      0x4c9e8 <DmGripperNode::DmGripperNode()+0x1908>
   4ca68:	mov    x20, x0
   4ca6c:	b      0x4c894 <DmGripperNode::DmGripperNode()+0x17b4>
   4ca70:	ldr    x1, [sp, #392]
   4ca74:	mov    x20, x0
   4ca78:	cbz    x1, 0x4ca84 <DmGripperNode::DmGripperNode()+0x19a4>
   4ca7c:	mov    x0, x1
   4ca80:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4ca84:	ldr    x0, [sp, #248]
   4ca88:	cbz    x0, 0x4c6b4 <DmGripperNode::DmGripperNode()+0x15d4>
   4ca8c:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4ca90:	b      0x4c6b4 <DmGripperNode::DmGripperNode()+0x15d4>
   4ca94:	b      0x4c884 <DmGripperNode::DmGripperNode()+0x17a4>
   4ca98:	b      0x4ca70 <DmGripperNode::DmGripperNode()+0x1990>
   4ca9c:	b      0x4c68c <DmGripperNode::DmGripperNode()+0x15ac>
   4caa0:	mov    x1, x0
   4caa4:	b      0x4c8ec <DmGripperNode::DmGripperNode()+0x180c>
   4caa8:	b      0x4c6d4 <DmGripperNode::DmGripperNode()+0x15f4>
   4caac:	b      0x4c8c0 <DmGripperNode::DmGripperNode()+0x17e0>
   4cab0:	mov    x20, x0
   4cab4:	ldr    x0, [sp, #576]
   4cab8:	cmp    x0, x22
   4cabc:	b.eq   0x4cacc <DmGripperNode::DmGripperNode()+0x19ec>
   4cac0:	ldr    x1, [sp, #592]
   4cac4:	add    x1, x1, #1
   4cac8:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4cacc:	ldr    x0, [sp, #1600]
   4cad0:	add    x1, sp, #1616
   4cad4:	cmp    x0, x1
   4cad8:	b.eq   0x4cae8 <DmGripperNode::DmGripperNode()+0x1a08>
   4cadc:	ldr    x1, [sp, #1616]
   4cae0:	add    x1, x1, #1
   4cae4:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4cae8:	mov    x0, x23
   4caec:	bl     0x14e90 <__cxa_free_exception@plt>
   4caf0:	b      0x4c6b4 <DmGripperNode::DmGripperNode()+0x15d4>
   4caf4:	mov    x20, x0
   4caf8:	ldr    x0, [sp, #16]
   4cafc:	ldr    x2, [sp, #544]
   4cb00:	cmp    x2, x0
   4cb04:	b.eq   0x4cab4 <DmGripperNode::DmGripperNode()+0x19d4>
   4cb08:	ldr    x1, [sp, #560]
   4cb0c:	mov    x0, x2
   4cb10:	add    x1, x1, #1
   4cb14:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4cb18:	b      0x4cab4 <DmGripperNode::DmGripperNode()+0x19d4>
   4cb1c:	mov    x0, #16
   4cb20:	bl     0x14d10 <__cxa_allocate_exception@plt>
   4cb24:	mov    x1, x28
   4cb28:	mov    x23, x0
   4cb2c:	mov    x8, x20
   4cb30:	adrp   x0, 0x51000
   4cb34:	add    x0, x0, #1504	// 0x515e0 "cannot open left CAN interface "
   4cb38:	bl     0x28f80 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(char const*, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   4cb3c:	adrp   x1, 0x50000
   4cb40:	mov    x0, x20
   4cb44:	mov    x8, x21
   4cb48:	add    x1, x1, #1064	// 0x50428 ": "
   4cb4c:	bl     0x28d60 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >&&, char const*)>
   4cb50:	bl     0x15310 <__errno_location@plt>
   4cb54:	ldr    w0, [x0]
   4cb58:	bl     0x14e40 <strerror@plt>
   4cb5c:	mov    x1, x0
   4cb60:	mov    x8, x24
   4cb64:	mov    x0, x21
   4cb68:	bl     0x28d60 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >&&, char const*)>
   4cb6c:	mov    x1, x24
   4cb70:	mov    x0, x23
   4cb74:	bl     0x15600 <std::runtime_error::runtime_error(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@plt>
   4cb78:	ldr    x1, [sp, #16]
   4cb7c:	ldr    x0, [sp, #544]
   4cb80:	cmp    x0, x1
   4cb84:	b.eq   0x4cb94 <DmGripperNode::DmGripperNode()+0x1ab4>
   4cb88:	ldr    x1, [sp, #560]
   4cb8c:	add    x1, x1, #1
   4cb90:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4cb94:	ldr    x0, [sp, #576]
   4cb98:	cmp    x0, x22
   4cb9c:	b.eq   0x4cbac <DmGripperNode::DmGripperNode()+0x1acc>
   4cba0:	ldr    x1, [sp, #592]
   4cba4:	add    x1, x1, #1
   4cba8:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4cbac:	ldr    x0, [sp, #1600]
   4cbb0:	add    x1, sp, #1616
   4cbb4:	cmp    x0, x1
   4cbb8:	b.eq   0x4cbc8 <DmGripperNode::DmGripperNode()+0x1ae8>
   4cbbc:	ldr    x1, [sp, #1616]
   4cbc0:	add    x1, x1, #1
   4cbc4:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4cbc8:	adrp   x2, 0x78000
   4cbcc:	adrp   x1, 0x78000
   4cbd0:	mov    x0, x23
   4cbd4:	ldr    x2, [x2, #3936]	// GOT 0x78f60 -> std::runtime_error::~runtime_error()
   4cbd8:	ldr    x1, [x1, #4072]	// GOT 0x78fe8 -> typeinfo for std::runtime_error
   4cbdc:	bl     0x156b0 <__cxa_throw@plt>
   4cbe0:	b      0x4caf4 <DmGripperNode::DmGripperNode()+0x1a14>
   4cbe4:	mov    x20, x0
   4cbe8:	b      0x4cab4 <DmGripperNode::DmGripperNode()+0x19d4>
   4cbec:	mov    x20, x0
   4cbf0:	b      0x4cacc <DmGripperNode::DmGripperNode()+0x19ec>
   4cbf4:	mov    x20, x0
   4cbf8:	b      0x4cae8 <DmGripperNode::DmGripperNode()+0x1a08>
   4cbfc:	mov    x19, x0
   4cc00:	mov    x0, x20
   4cc04:	bl     0x2e290 <rclcpp::NodeOptions::~NodeOptions()>
   4cc08:	ldr    x0, [sp, #576]
   4cc0c:	add    x1, sp, #592
   4cc10:	cmp    x0, x1
   4cc14:	b.eq   0x4cc24 <DmGripperNode::DmGripperNode()+0x1b44>
   4cc18:	ldr    x1, [sp, #592]
   4cc1c:	add    x1, x1, #1
   4cc20:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4cc24:	mov    x0, x19
   4cc28:	bl     0x15710 <_Unwind_Resume@plt>
   4cc2c:	mov    x19, x0
   4cc30:	b      0x4cc08 <DmGripperNode::DmGripperNode()+0x1b28>
   4cc34:	ldr    x1, [x25, #80]
   4cc38:	mov    x21, x0
   4cc3c:	cbz    x1, 0x4cc48 <DmGripperNode::DmGripperNode()+0x1b68>
   4cc40:	mov    x0, x1
   4cc44:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4cc48:	ldr    x0, [x25, #56]
   4cc4c:	cbz    x0, 0x4cc54 <DmGripperNode::DmGripperNode()+0x1b74>
   4cc50:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4cc54:	ldr    x0, [x25, #32]
   4cc58:	cbz    x0, 0x4cc60 <DmGripperNode::DmGripperNode()+0x1b80>
   4cc5c:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4cc60:	mov    x0, x27
   4cc64:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4cc68:	mov    x0, x25
   4cc6c:	mov    x1, #144
   4cc70:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   4cc74:	mov    x0, x21
   4cc78:	b      0x4c68c <DmGripperNode::DmGripperNode()+0x15ac>
   4cc7c:	mov    x20, x0
   4cc80:	b      0x4cae8 <DmGripperNode::DmGripperNode()+0x1a08>
   4cc84:	mov    x20, x0
   4cc88:	b      0x4cacc <DmGripperNode::DmGripperNode()+0x19ec>
   4cc8c:	b      0x4c9e8 <DmGripperNode::DmGripperNode()+0x1908>
   4cc90:	mov    x21, x0
   4cc94:	mov    x0, x27
   4cc98:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4cc9c:	mov    x0, x21
   4cca0:	b      0x4c68c <DmGripperNode::DmGripperNode()+0x15ac>
   4cca4:	mov    x20, x0
   4cca8:	b      0x4c894 <DmGripperNode::DmGripperNode()+0x17b4>
   4ccac:	b      0x4c884 <DmGripperNode::DmGripperNode()+0x17a4>
   4ccb0:	mov    x20, x0
   4ccb4:	b      0x4c894 <DmGripperNode::DmGripperNode()+0x17b4>
   4ccb8:	b      0x4c884 <DmGripperNode::DmGripperNode()+0x17a4>
   4ccbc:	mov    x20, x0
   4ccc0:	b      0x4c894 <DmGripperNode::DmGripperNode()+0x17b4>
   4ccc4:	mov    x20, x0
   4ccc8:	b      0x4c6b4 <DmGripperNode::DmGripperNode()+0x15d4>
   4cccc:	b      0x4c988 <DmGripperNode::DmGripperNode()+0x18a8>
   4ccd0:	mov    x20, x0
   4ccd4:	b      0x4c8f8 <DmGripperNode::DmGripperNode()+0x1818>
   4ccd8:	mov    x20, x0
   4ccdc:	b      0x4c894 <DmGripperNode::DmGripperNode()+0x17b4>
   4cce0:	b      0x4c884 <DmGripperNode::DmGripperNode()+0x17a4>
   4cce4:	mov    x20, x0
   4cce8:	b      0x4c894 <DmGripperNode::DmGripperNode()+0x17b4>
   4ccec:	b      0x4c884 <DmGripperNode::DmGripperNode()+0x17a4>
   4ccf0:	mov    x20, x0
   4ccf4:	b      0x4c894 <DmGripperNode::DmGripperNode()+0x17b4>
   4ccf8:	b      0x4c884 <DmGripperNode::DmGripperNode()+0x17a4>
   4ccfc:	b      0x4c884 <DmGripperNode::DmGripperNode()+0x17a4>
