
xhand_node:	file format elf64-littleaarch64

Disassembly of section .text:

00000000000595a0 <XhandNode::XhandNode()>:
   595a0:      	stp	x29, x30, [sp, #-144]!
   595a4:      	mov	x29, sp
   595a8:      	stp	x19, x20, [sp, #16]
   595ac:      	stp	x21, x22, [sp, #32]
   595b0:      	stp	x23, x24, [sp, #48]
   595b4:      	stp	x25, x26, [sp, #64]
   595b8:      	stp	x27, x28, [sp, #80]
   595bc:      	stp	d8, d9, [sp, #96]
   595c0:      	stp	d10, d11, [sp, #112]
   595c4:      	str	d12, [sp, #128]
   595c8:      	sub	sp, sp, #3600
   595cc:      	str	xzr, [sp, #1024]
   595d0:      	adrp	x2, 0x8d000 <XhandNode::XhandNode()+0x100>
   595d4:      	add	x21, sp, #1536
   595d8:      	mov	x19, x0
   595dc:      	ldr	x2, [x2, #4048]
   595e0:      	mov	x0, x21
   595e4:      	adrp	x1, 0x62000 <XhandNode::XhandNode()+0x68>
   595e8:      	add	x1, x1, #3704    ; 0x62e78 "xhand_right"
   595ec:      	ldr	x3, [x2]
   595f0:      	str	x3, [sp, #3592]
   595f4:      	mov	x3, #0
   595f8:      	add	x22, sp, #280
   595fc:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   59600:      	mov	x8, x22
   59604:      	bl	0x18cd0 <$x+0x980>    ; rcutils_get_default_allocator
   59608:      	add	x1, sp, #112
   5960c:      	str	x1, [sp, #32]
   59610:      	ldp	q0, q1, [x22]
   59614:      	add	x20, sp, #2560
   59618:      	ldr	x2, [x22, #32]
   5961c:      	str	x2, [x1, #32]
   59620:      	mov	x0, x20
   59624:      	stp	q0, q1, [x1]
   59628:      	bl	0x19440 <$x+0x10f0>    ; rclcpp::NodeOptions::NodeOptions(rcutils_allocator_s)
   5962c:      	mov	x2, x20
   59630:      	mov	x1, x21
   59634:      	mov	x0, x19
   59638:      	bl	0x18d50 <$x+0xa00>    ; rclcpp::Node::Node(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::NodeOptions const&)
   5963c:      	mov	x0, x20
   59640:      	bl	0x34b00 <rclcpp::NodeOptions::~NodeOptions()>
   59644:      	ldr	x0, [sp, #1536]
   59648:      	add	x22, sp, #1552
   5964c:      	cmp	x0, x22
   59650:      	b.eq	0x59660 <XhandNode::XhandNode()+0xc0>
   59654:      	ldr	x1, [sp, #1552]
   59658:      	add	x1, x1, #1    ; 0x62001 "hand_node.cpp:167] error initializing logging: "
   5965c:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   59660:      	add	x2, x19, #928
   59664:      	add	x24, x19, #896
   59668:      	str	x2, [sp, #24]
   5966c:      	adrp	x2, 0x6a000 <XhandNode::XhandNode()+0x110>
   59670:      	add	x1, x19, #912
   59674:      	add	x6, x19, #928
   59678:      	ldr	q3, [x2, #1712]
   5967c:      	adrp	x0, 0x8a000 <XhandNode::XhandNode()+0x1a0>
   59680:      	adrp	x2, 0x6a000 <XhandNode::XhandNode()+0x124>
   59684:      	add	x0, x0, #2336    ; 0x8a920 .data.rel.ro
   59688:      	str	x0, [x19]
   5968c:      	add	x0, x19, #944
   59690:      	str	x1, [x19, #896]
   59694:      	add	x28, x19, #1024
   59698:      	str	xzr, [x24, #8]
   5969c:      	add	x3, x19, #976
   596a0:      	movi	v0.4s, #0
   596a4:      	strb	wzr, [x19, #912]
   596a8:      	ldr	q2, [x2, #1728]
   596ac:      	strb	wzr, [x19, #944]
   596b0:      	strb	wzr, [x19, #976]
   596b4:      	add	x2, x19, #1056
   596b8:      	stp	x0, xzr, [x6]
   596bc:      	add	x4, x19, #1152
   596c0:      	add	x5, x19, #1168
   596c4:      	stp	x3, xzr, [x6, #32]
   596c8:      	add	x7, x28, #168
   596cc:      	add	x23, sp, #1104
   596d0:      	movi	v1.4s, #0
   596d4:      	stp	x0, x1, [sp, #80]
   596d8:      	mov	w0, #256
   596dc:      	movk	w0, #1, lsl #16
   596e0:      	str	w0, [x19, #992]
   596e4:      	add	x1, x19, #960
   596e8:      	str	x24, [sp, #8]
   596ec:      	stur	q3, [x28, #-24]
   596f0:      	mov	x0, x23
   596f4:      	stur	q2, [x28, #-8]
   596f8:      	stur	q0, [x28, #8]
   596fc:      	str	xzr, [x19, #1048]
   59700:      	str	x1, [sp, #56]
   59704:      	adrp	x1, 0x62000 <XhandNode::XhandNode()+0x188>
   59708:      	stp	q1, q1, [x2]
   5970c:      	add	x1, x1, #2256    ; 0x628d0 "side"
   59710:      	stp	q1, q1, [x2, #32]
   59714:      	stp	x5, x3, [sp, #64]
   59718:      	add	x3, x19, #1536
   5971c:      	str	x3, [sp, #16]
   59720:      	stp	q1, q1, [x2, #64]
   59724:      	str	x4, [sp, #96]
   59728:      	str	x5, [x19, #1152]
   5972c:      	str	xzr, [x4, #8]
   59730:      	strb	wzr, [x19, #1168]
   59734:      	strb	wzr, [x4, #32]
   59738:      	stp	q0, q0, [x7]
   5973c:      	stp	q0, q0, [x7, #32]
   59740:      	stur	q0, [x28, #232]
   59744:      	stur	q0, [x28, #248]
   59748:      	stur	q0, [x3, #-248]
   5974c:      	stur	q0, [x3, #-232]
   59750:      	stur	q0, [x3, #-216]
   59754:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   59758:      	adrp	x25, 0x62000 <XhandNode::XhandNode()+0x1dc>
   5975c:      	mov	x0, x21
   59760:      	add	x1, x25, #3720    ; 0x62e88 "right"
   59764:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   59768:      	mov	x0, x20
   5976c:      	bl	0x1afc0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   59770:      	add	x27, sp, #904
   59774:      	mov	x3, x20
   59778:      	mov	x8, x27
   5977c:      	mov	x2, x21
   59780:      	mov	x1, x23
   59784:      	mov	x0, x19
   59788:      	mov	w4, #0
   5978c:      	bl	0x2f7a0 <auto rclcpp::Node::declare_parameter<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool)>
   59790:      	mov	x0, x24
   59794:      	mov	x1, x27
   59798:      	bl	0x1acf0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::operator=(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >&&) (.isra.0)>
   5979c:      	add	x26, sp, #920
   597a0:      	ldr	x0, [sp, #904]
   597a4:      	cmp	x0, x26
   597a8:      	b.eq	0x597b8 <XhandNode::XhandNode()+0x218>
   597ac:      	ldr	x1, [sp, #920]
   597b0:      	add	x1, x1, #1    ; 0x62001 "hand_node.cpp:167] error initializing logging: "
   597b4:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   597b8:      	mov	x0, x20
   597bc:      	bl	0x2d0c0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   597c0:      	ldr	x0, [sp, #1536]
   597c4:      	cmp	x0, x22
   597c8:      	b.eq	0x597d8 <XhandNode::XhandNode()+0x238>
   597cc:      	ldr	x1, [sp, #1552]
   597d0:      	add	x1, x1, #1    ; 0x62001 "hand_node.cpp:167] error initializing logging: "
   597d4:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   597d8:      	ldr	x0, [sp, #1104]
   597dc:      	add	x24, sp, #1120
   597e0:      	cmp	x0, x24
   597e4:      	b.eq	0x597f4 <XhandNode::XhandNode()+0x254>
   597e8:      	ldr	x1, [sp, #1120]
   597ec:      	add	x1, x1, #1    ; 0x62001 "hand_node.cpp:167] error initializing logging: "
   597f0:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   597f4:      	ldr	x0, [sp, #8]
   597f8:      	adrp	x1, 0x62000 <XhandNode::XhandNode()+0x27c>
   597fc:      	add	x1, x1, #3728    ; 0x62e90 "left"
   59800:      	bl	0x18f30 <$x+0xbe0>    ; std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::compare(char const*) const@GLIBCXX_3.4.21
   59804:      	cbz	w0, 0x59818 <XhandNode::XhandNode()+0x278>
   59808:      	ldr	x0, [sp, #8]
   5980c:      	add	x1, x25, #3720    ; 0x62e88 "right"
   59810:      	bl	0x18f30 <$x+0xbe0>    ; std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::compare(char const*) const@GLIBCXX_3.4.21
   59814:      	cbnz	w0, 0x5b8c4 <XhandNode::XhandNode()+0x2324>
   59818:      	adrp	x1, 0x62000 <XhandNode::XhandNode()+0x29c>
   5981c:      	mov	x0, x23
   59820:      	add	x1, x1, #3760    ; 0x62eb0 "serial_port"
   59824:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   59828:      	adrp	x25, 0x61000 <XhandNode::XhandNode()+0x2a8>
   5982c:      	mov	x0, x21
   59830:      	add	x1, x25, #4016    ; 0x61fb0 .rodata
   59834:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   59838:      	mov	x0, x20
   5983c:      	bl	0x1afc0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   59840:      	add	x0, sp, #408
   59844:      	mov	x3, x20
   59848:      	mov	x8, x0
   5984c:      	mov	x2, x21
   59850:      	mov	x1, x23
   59854:      	mov	w4, #0
   59858:      	str	x0, [sp, #40]
   5985c:      	mov	x0, x19
   59860:      	bl	0x2f7a0 <auto rclcpp::Node::declare_parameter<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool)>
   59864:      	mov	x0, x20
   59868:      	bl	0x2d0c0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   5986c:      	ldr	x0, [sp, #1536]
   59870:      	cmp	x0, x22
   59874:      	b.eq	0x59884 <XhandNode::XhandNode()+0x2e4>
   59878:      	ldr	x1, [sp, #1552]
   5987c:      	add	x1, x1, #1    ; 0x62001 "hand_node.cpp:167] error initializing logging: "
   59880:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   59884:      	ldr	x0, [sp, #1104]
   59888:      	cmp	x0, x24
   5988c:      	b.eq	0x5989c <XhandNode::XhandNode()+0x2fc>
   59890:      	ldr	x1, [sp, #1120]
   59894:      	add	x1, x1, #1    ; 0x62001 "hand_node.cpp:167] error initializing logging: "
   59898:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5989c:      	adrp	x1, 0x62000 <XhandNode::XhandNode()+0x320>
   598a0:      	mov	x0, x23
   598a4:      	add	x1, x1, #3776    ; 0x62ec0 "expected_serial"
   598a8:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   598ac:      	add	x1, x25, #4016    ; 0x61fb0 .rodata
   598b0:      	mov	x0, x21
   598b4:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   598b8:      	mov	x0, x20
   598bc:      	bl	0x1afc0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   598c0:      	add	x25, sp, #504
   598c4:      	mov	x3, x20
   598c8:      	mov	x8, x25
   598cc:      	mov	x2, x21
   598d0:      	mov	x1, x23
   598d4:      	mov	x0, x19
   598d8:      	mov	w4, #0
   598dc:      	bl	0x2f7a0 <auto rclcpp::Node::declare_parameter<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool)>
   598e0:      	ldr	x0, [sp, #24]
   598e4:      	mov	x1, x25
   598e8:      	bl	0x1acf0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::operator=(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >&&) (.isra.0)>
   598ec:      	ldr	x0, [sp, #504]
   598f0:      	add	x1, sp, #520
   598f4:      	cmp	x0, x1
   598f8:      	b.eq	0x59908 <XhandNode::XhandNode()+0x368>
   598fc:      	ldr	x1, [sp, #520]
   59900:      	add	x1, x1, #1    ; 0x62001 "hand_node.cpp:167] error initializing logging: "
   59904:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   59908:      	mov	x0, x20
   5990c:      	bl	0x2d0c0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   59910:      	ldr	x0, [sp, #1536]
   59914:      	cmp	x0, x22
   59918:      	b.eq	0x59928 <XhandNode::XhandNode()+0x388>
   5991c:      	ldr	x1, [sp, #1552]
   59920:      	add	x1, x1, #1    ; 0x62001 "hand_node.cpp:167] error initializing logging: "
   59924:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   59928:      	ldr	x0, [sp, #1104]
   5992c:      	cmp	x0, x24
   59930:      	b.eq	0x59940 <XhandNode::XhandNode()+0x3a0>
   59934:      	ldr	x1, [sp, #1120]
   59938:      	add	x1, x1, #1    ; 0x62001 "hand_node.cpp:167] error initializing logging: "
   5993c:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   59940:      	adrp	x1, 0x62000 <XhandNode::XhandNode()+0x3c4>
   59944:      	mov	x0, x21
   59948:      	add	x1, x1, #3800    ; 0x62ed8 "hand_id"
   5994c:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   59950:      	mov	x0, x20
   59954:      	bl	0x1afc0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   59958:      	mov	x3, x20
   5995c:      	mov	x1, x21
   59960:      	mov	x0, x19
   59964:      	mov	w4, #0
   59968:      	mov	w2, #0
   5996c:      	bl	0x30510 <auto rclcpp::Node::declare_parameter<int>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, int const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   59970:      	mov	x24, x0
   59974:      	mov	x0, x20
   59978:      	bl	0x2d0c0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   5997c:      	ldr	x0, [sp, #1536]
   59980:      	cmp	x0, x22
   59984:      	b.eq	0x59994 <XhandNode::XhandNode()+0x3f4>
   59988:      	ldr	x1, [sp, #1552]
   5998c:      	add	x1, x1, #1    ; 0x62001 "hand_node.cpp:167] error initializing logging: "
   59990:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   59994:      	cmp	x24, #254
   59998:      	b.hi	0x5bb6c <XhandNode::XhandNode()+0x25cc>
   5999c:      	strb	w24, [x19, #992]
   599a0:      	adrp	x1, 0x62000 <XhandNode::XhandNode()+0x424>
   599a4:      	mov	x0, x21
   599a8:      	add	x1, x1, #2304    ; 0x62900 "auto_enable"
   599ac:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   599b0:      	mov	x0, x20
   599b4:      	bl	0x1afc0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   599b8:      	mov	x3, x20
   599bc:      	mov	x1, x21
   599c0:      	mov	x0, x19
   599c4:      	mov	w4, #0
   599c8:      	mov	w2, #1
   599cc:      	bl	0x30250 <auto rclcpp::Node::declare_parameter<bool>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, bool const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   599d0:      	strb	w0, [x19, #993]
   599d4:      	mov	x0, x20
   599d8:      	bl	0x2d0c0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   599dc:      	ldr	x0, [sp, #1536]
   599e0:      	cmp	x0, x22
   599e4:      	b.eq	0x599f4 <XhandNode::XhandNode()+0x454>
   599e8:      	ldr	x1, [sp, #1552]
   599ec:      	add	x1, x1, #1    ; 0x62001 "hand_node.cpp:167] error initializing logging: "
   599f0:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   599f4:      	adrp	x1, 0x62000 <XhandNode::XhandNode()+0x478>
   599f8:      	mov	x0, x21
   599fc:      	add	x1, x1, #3808    ; 0x62ee0 "profile_confirmed"
   59a00:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   59a04:      	mov	x0, x20
   59a08:      	bl	0x1afc0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   59a0c:      	mov	x3, x20
   59a10:      	mov	x1, x21
   59a14:      	mov	x0, x19
   59a18:      	mov	w4, #0
   59a1c:      	mov	w2, #1
   59a20:      	bl	0x30250 <auto rclcpp::Node::declare_parameter<bool>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, bool const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   59a24:      	strb	w0, [x19, #994]
   59a28:      	mov	x0, x20
   59a2c:      	bl	0x2d0c0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   59a30:      	ldr	x0, [sp, #1536]
   59a34:      	cmp	x0, x22
   59a38:      	b.eq	0x59a48 <XhandNode::XhandNode()+0x4a8>
   59a3c:      	ldr	x1, [sp, #1552]
   59a40:      	add	x1, x1, #1    ; 0x62001 "hand_node.cpp:167] error initializing logging: "
   59a44:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   59a48:      	ldrb	w24, [x19, #993]
   59a4c:      	cbz	w24, 0x59a54 <XhandNode::XhandNode()+0x4b4>
   59a50:      	ldrb	w24, [x19, #994]
   59a54:      	mov	x0, #8
   59a58:      	bl	0x18560 <$x+0x210>    ; operator new(unsigned long)@GLIBCXX_3.4
   59a5c:      	mov	x1, x0
   59a60:      	strb	w24, [x0]
   59a64:      	ldr	x0, [x19, #1200]
   59a68:      	str	x1, [x19, #1200]
   59a6c:      	str	wzr, [x1, #4]
   59a70:      	cbz	x0, 0x59a7c <XhandNode::XhandNode()+0x4dc>
   59a74:      	mov	x1, #8
   59a78:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   59a7c:      	adrp	x1, 0x62000 <XhandNode::XhandNode()+0x500>
   59a80:      	mov	x0, x21
   59a84:      	add	x1, x1, #3832    ; 0x62ef8 "baudrate"
   59a88:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   59a8c:      	mov	x0, x20
   59a90:      	bl	0x1afc0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   59a94:      	mov	w2, #50880
   59a98:      	mov	x3, x20
   59a9c:      	mov	x1, x21
   59aa0:      	mov	x0, x19
   59aa4:      	mov	w4, #0
   59aa8:      	movk	w2, #45, lsl #16
   59aac:      	bl	0x30510 <auto rclcpp::Node::declare_parameter<int>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, int const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   59ab0:      	mov	x24, x0
   59ab4:      	mov	x0, x20
   59ab8:      	bl	0x2d0c0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   59abc:      	ldr	x0, [sp, #1536]
   59ac0:      	cmp	x0, x22
   59ac4:      	b.eq	0x59ad4 <XhandNode::XhandNode()+0x534>
   59ac8:      	ldr	x1, [sp, #1552]
   59acc:      	add	x1, x1, #1    ; 0x62001 "hand_node.cpp:167] error initializing logging: "
   59ad0:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   59ad4:      	mov	x0, #50880
   59ad8:      	movk	x0, #45, lsl #16
   59adc:      	cmp	x24, x0
   59ae0:      	b.ne	0x5b7a0 <XhandNode::XhandNode()+0x2200>
   59ae4:      	adrp	x1, 0x62000 <XhandNode::XhandNode()+0x568>
   59ae8:      	mov	x0, x21
   59aec:      	add	x1, x1, #3888    ; 0x62f30 "control_rate_hz"
   59af0:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   59af4:      	mov	x0, x20
   59af8:      	bl	0x1afc0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   59afc:      	fmov	d0, #20.00000000
   59b00:      	mov	x2, x20
   59b04:      	mov	x1, x21
   59b08:      	mov	x0, x19
   59b0c:      	mov	w3, #0
   59b10:      	bl	0x2ff90 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   59b14:      	mov	x0, x20
   59b18:      	str	d0, [x19, #1000]
   59b1c:      	bl	0x2d0c0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   59b20:      	ldr	x0, [sp, #1536]
   59b24:      	cmp	x0, x22
   59b28:      	b.eq	0x59b38 <XhandNode::XhandNode()+0x598>
   59b2c:      	ldr	x1, [sp, #1552]
   59b30:      	add	x1, x1, #1    ; 0x62001 "hand_node.cpp:167] error initializing logging: "
   59b34:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   59b38:      	ldr	d0, [x19, #1000]
   59b3c:      	mov	x0, #9218868437227405311
   59b40:      	fmov	d1, x0
   59b44:      	fabs	d2, d0
   59b48:      	fcmp	d2, d1
   59b4c:      	b.hi	0x5b998 <XhandNode::XhandNode()+0x23f8>
   59b50:      	fmov	d1, #1.00000000
   59b54:      	fcmpe	d0, d1
   59b58:      	b.mi	0x5b998 <XhandNode::XhandNode()+0x23f8>
   59b5c:      	fmov	d1, #30.00000000
   59b60:      	fcmpe	d0, d1
   59b64:      	b.gt	0x5b998 <XhandNode::XhandNode()+0x23f8>
   59b68:      	adrp	x1, 0x62000 <XhandNode::XhandNode()+0x5ec>
   59b6c:      	mov	x0, x21
   59b70:      	add	x1, x1, #3904    ; 0x62f40 "kp"
   59b74:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   59b78:      	mov	x0, x20
   59b7c:      	bl	0x1afc0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   59b80:      	mov	x3, x20
   59b84:      	mov	x1, x21
   59b88:      	mov	x0, x19
   59b8c:      	mov	w4, #0
   59b90:      	mov	w2, #225
   59b94:      	bl	0x30510 <auto rclcpp::Node::declare_parameter<int>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, int const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   59b98:      	str	w0, [x19, #1016]
   59b9c:      	mov	x0, x20
   59ba0:      	bl	0x2d0c0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   59ba4:      	ldr	x0, [sp, #1536]
   59ba8:      	cmp	x0, x22
   59bac:      	b.eq	0x59bbc <XhandNode::XhandNode()+0x61c>
   59bb0:      	ldr	x1, [sp, #1552]
   59bb4:      	add	x1, x1, #1    ; 0x62001 "hand_node.cpp:167] error initializing logging: "
   59bb8:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   59bbc:      	adrp	x1, 0x62000 <XhandNode::XhandNode()+0x640>
   59bc0:      	mov	x0, x21
   59bc4:      	add	x1, x1, #3960    ; 0x62f78 "ki"
   59bc8:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   59bcc:      	mov	x0, x20
   59bd0:      	bl	0x1afc0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   59bd4:      	mov	x3, x20
   59bd8:      	mov	x1, x21
   59bdc:      	mov	x0, x19
   59be0:      	mov	w4, #0
   59be4:      	mov	w2, #0
   59be8:      	bl	0x30510 <auto rclcpp::Node::declare_parameter<int>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, int const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   59bec:      	str	w0, [x19, #1020]
   59bf0:      	mov	x0, x20
   59bf4:      	bl	0x2d0c0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   59bf8:      	ldr	x0, [sp, #1536]
   59bfc:      	cmp	x0, x22
   59c00:      	b.eq	0x59c10 <XhandNode::XhandNode()+0x670>
   59c04:      	ldr	x1, [sp, #1552]
   59c08:      	add	x1, x1, #1    ; 0x62001 "hand_node.cpp:167] error initializing logging: "
   59c0c:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   59c10:      	adrp	x1, 0x62000 <XhandNode::XhandNode()+0x694>
   59c14:      	mov	x0, x21
   59c18:      	add	x1, x1, #3968    ; 0x62f80 "kd"
   59c1c:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   59c20:      	mov	x0, x20
   59c24:      	bl	0x1afc0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   59c28:      	mov	x3, x20
   59c2c:      	mov	x1, x21
   59c30:      	mov	x0, x19
   59c34:      	mov	w4, #0
   59c38:      	mov	w2, #0
   59c3c:      	bl	0x30510 <auto rclcpp::Node::declare_parameter<int>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, int const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   59c40:      	str	w0, [x19, #1024]
   59c44:      	mov	x0, x20
   59c48:      	bl	0x2d0c0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   59c4c:      	ldr	x0, [sp, #1536]
   59c50:      	cmp	x0, x22
   59c54:      	b.eq	0x59c64 <XhandNode::XhandNode()+0x6c4>
   59c58:      	ldr	x1, [sp, #1552]
   59c5c:      	add	x1, x1, #1    ; 0x62001 "hand_node.cpp:167] error initializing logging: "
   59c60:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   59c64:      	adrp	x1, 0x62000 <XhandNode::XhandNode()+0x6e8>
   59c68:      	mov	x0, x21
   59c6c:      	add	x1, x1, #3976    ; 0x62f88 "tor_max"
   59c70:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   59c74:      	mov	x0, x20
   59c78:      	bl	0x1afc0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   59c7c:      	mov	x3, x20
   59c80:      	mov	x1, x21
   59c84:      	mov	x0, x19
   59c88:      	mov	w4, #0
   59c8c:      	mov	w2, #100
   59c90:      	bl	0x30510 <auto rclcpp::Node::declare_parameter<int>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, int const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   59c94:      	str	w0, [x19, #1028]
   59c98:      	mov	x0, x20
   59c9c:      	bl	0x2d0c0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   59ca0:      	ldr	x0, [sp, #1536]
   59ca4:      	cmp	x0, x22
   59ca8:      	b.eq	0x59cb8 <XhandNode::XhandNode()+0x718>
   59cac:      	ldr	x1, [sp, #1552]
   59cb0:      	add	x1, x1, #1    ; 0x62001 "hand_node.cpp:167] error initializing logging: "
   59cb4:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   59cb8:      	ldr	w0, [x19, #1016]
   59cbc:      	sub	w0, w0, #1
   59cc0:      	cmp	w0, #224
   59cc4:      	b.hi	0x5b584 <XhandNode::XhandNode()+0x1fe4>
   59cc8:      	ldr	w0, [x19, #1020]
   59ccc:      	cbnz	w0, 0x5b584 <XhandNode::XhandNode()+0x1fe4>
   59cd0:      	ldr	w0, [x19, #1024]
   59cd4:      	cmp	w0, #225
   59cd8:      	b.hi	0x5b584 <XhandNode::XhandNode()+0x1fe4>
   59cdc:      	ldr	w0, [x19, #1028]
   59ce0:      	sub	w0, w0, #1
   59ce4:      	cmp	w0, #349
   59ce8:      	b.hi	0x5b584 <XhandNode::XhandNode()+0x1fe4>
   59cec:      	mov	x2, #432
   59cf0:      	mov	w1, #0
   59cf4:      	mov	x0, x23
   59cf8:      	bl	0x18730 <$x+0x3e0>    ; memset@GLIBC_2.17
   59cfc:      	adrp	x1, 0x62000 <XhandNode::XhandNode()+0x780>
   59d00:      	mov	x0, x20
   59d04:      	add	x1, x1, #4024    ; 0x62fb8 "open_deg"
   59d08:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   59d0c:      	mov	x8, x23
   59d10:      	mov	x1, x20
   59d14:      	mov	x0, x19
   59d18:      	bl	0x2fce0 <XhandNode::pose_param(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   59d1c:      	ldr	x0, [sp, #2560]
   59d20:      	add	x1, sp, #2576
   59d24:      	str	x1, [sp]
   59d28:      	cmp	x0, x1
   59d2c:      	b.eq	0x59d3c <XhandNode::XhandNode()+0x79c>
   59d30:      	ldr	x1, [sp, #2576]
   59d34:      	add	x1, x1, #1    ; 0x62001 "hand_node.cpp:167] error initializing logging: "
   59d38:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   59d3c:      	adrp	x1, 0x62000 <XhandNode::XhandNode()+0x7c0>
   59d40:      	mov	x0, x20
   59d44:      	add	x1, x1, #4040    ; 0x62fc8 "grasp_deg"
   59d48:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   59d4c:      	add	x8, sp, #1200
   59d50:      	mov	x1, x20
   59d54:      	mov	x0, x19
   59d58:      	bl	0x2fce0 <XhandNode::pose_param(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   59d5c:      	ldr	x1, [sp]
   59d60:      	ldr	x0, [sp, #2560]
   59d64:      	cmp	x0, x1
   59d68:      	b.eq	0x59d78 <XhandNode::XhandNode()+0x7d8>
   59d6c:      	ldr	x1, [sp, #2576]
   59d70:      	add	x1, x1, #1    ; 0x62001 "hand_node.cpp:167] error initializing logging: "
   59d74:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   59d78:      	adrp	x1, 0x62000 <XhandNode::XhandNode()+0x7fc>
   59d7c:      	mov	x0, x20
   59d80:      	add	x1, x1, #4056    ; 0x62fd8 "lower_deg"
   59d84:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   59d88:      	add	x8, sp, #1296
   59d8c:      	mov	x1, x20
   59d90:      	mov	x0, x19
   59d94:      	bl	0x2fce0 <XhandNode::pose_param(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   59d98:      	ldr	x1, [sp]
   59d9c:      	ldr	x0, [sp, #2560]
   59da0:      	cmp	x0, x1
   59da4:      	b.eq	0x59db4 <XhandNode::XhandNode()+0x814>
   59da8:      	ldr	x1, [sp, #2576]
   59dac:      	add	x1, x1, #1    ; 0x62001 "hand_node.cpp:167] error initializing logging: "
   59db0:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   59db4:      	adrp	x1, 0x62000 <XhandNode::XhandNode()+0x838>
   59db8:      	mov	x0, x20
   59dbc:      	add	x1, x1, #4072    ; 0x62fe8 "upper_deg"
   59dc0:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   59dc4:      	add	x8, sp, #1392
   59dc8:      	mov	x1, x20
   59dcc:      	mov	x0, x19
   59dd0:      	bl	0x2fce0 <XhandNode::pose_param(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   59dd4:      	ldr	x1, [sp]
   59dd8:      	ldr	x0, [sp, #2560]
   59ddc:      	cmp	x0, x1
   59de0:      	b.eq	0x59df0 <XhandNode::XhandNode()+0x850>
   59de4:      	ldr	x1, [sp, #2576]
   59de8:      	add	x1, x1, #1    ; 0x62001 "hand_node.cpp:167] error initializing logging: "
   59dec:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   59df0:      	adrp	x1, 0x62000 <XhandNode::XhandNode()+0x874>
   59df4:      	mov	x0, x21
   59df8:      	add	x1, x1, #4088    ; 0x62ff8 "max_speed_deg_s"
   59dfc:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   59e00:      	mov	x0, x20
   59e04:      	bl	0x1afc0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   59e08:      	mov	x0, #140737488355328
   59e0c:      	mov	x2, x20
   59e10:      	movk	x0, #16475, lsl #48
   59e14:      	fmov	d0, x0
   59e18:      	mov	x1, x21
   59e1c:      	mov	x0, x19
   59e20:      	mov	w3, #0
   59e24:      	bl	0x2ff90 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   59e28:      	adrp	x0, 0x6a000 <XhandNode::XhandNode()+0x8cc>
   59e2c:      	ldr	d1, [x0, #1648]
   59e30:      	mov	x0, x20
   59e34:      	fmul	d10, d0, d1
   59e38:      	bl	0x2d0c0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   59e3c:      	ldr	x0, [sp, #1536]
   59e40:      	cmp	x0, x22
   59e44:      	b.eq	0x59e54 <XhandNode::XhandNode()+0x8b4>
   59e48:      	ldr	x1, [sp, #1552]
   59e4c:      	add	x1, x1, #1    ; 0x62001 "hand_node.cpp:167] error initializing logging: "
   59e50:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   59e54:      	adrp	x1, 0x63000 <XhandNode::XhandNode()+0x8dc>
   59e58:      	mov	x0, x21
   59e5c:      	add	x1, x1, #8    ; 0x63008 "command_timeout_sec"
   59e60:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   59e64:      	mov	x0, x20
   59e68:      	bl	0x1afc0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   59e6c:      	fmov	d0, #1.00000000
   59e70:      	mov	x2, x20
   59e74:      	mov	x1, x21
   59e78:      	mov	x0, x19
   59e7c:      	mov	w3, #0
   59e80:      	bl	0x2ff90 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   59e84:      	fmov	d9, d0
   59e88:      	mov	x0, x20
   59e8c:      	bl	0x2d0c0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   59e90:      	ldr	x0, [sp, #1536]
   59e94:      	cmp	x0, x22
   59e98:      	b.eq	0x59ea8 <XhandNode::XhandNode()+0x908>
   59e9c:      	ldr	x1, [sp, #1552]
   59ea0:      	add	x1, x1, #1    ; 0x63001 "_deg_s"
   59ea4:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   59ea8:      	adrp	x1, 0x63000 <XhandNode::XhandNode()+0x930>
   59eac:      	mov	x0, x21
   59eb0:      	add	x1, x1, #32    ; 0x63020 "thumb_delay_enabled"
   59eb4:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   59eb8:      	mov	x0, x20
   59ebc:      	bl	0x1afc0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   59ec0:      	mov	x3, x20
   59ec4:      	mov	x1, x21
   59ec8:      	mov	x0, x19
   59ecc:      	mov	w4, #0
   59ed0:      	mov	w2, #1
   59ed4:      	bl	0x30250 <auto rclcpp::Node::declare_parameter<bool>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, bool const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   59ed8:      	mov	w1, w0
   59edc:      	mov	x0, x20
   59ee0:      	strb	w1, [sp, #48]
   59ee4:      	bl	0x2d0c0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   59ee8:      	ldr	x0, [sp, #1536]
   59eec:      	cmp	x0, x22
   59ef0:      	b.eq	0x59f00 <XhandNode::XhandNode()+0x960>
   59ef4:      	ldr	x1, [sp, #1552]
   59ef8:      	add	x1, x1, #1    ; 0x63001 "_deg_s"
   59efc:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   59f00:      	adrp	x1, 0x63000 <XhandNode::XhandNode()+0x988>
   59f04:      	mov	x0, x21
   59f08:      	add	x1, x1, #56    ; 0x63038 "transition_time_sec"
   59f0c:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   59f10:      	mov	x0, x20
   59f14:      	bl	0x1afc0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   59f18:      	fmov	d0, #1.00000000
   59f1c:      	mov	x2, x20
   59f20:      	mov	x1, x21
   59f24:      	mov	x0, x19
   59f28:      	mov	w3, #0
   59f2c:      	bl	0x2ff90 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   59f30:      	fmov	d8, d0
   59f34:      	mov	x0, x20
   59f38:      	bl	0x2d0c0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   59f3c:      	ldr	x0, [sp, #1536]
   59f40:      	cmp	x0, x22
   59f44:      	b.eq	0x59f54 <XhandNode::XhandNode()+0x9b4>
   59f48:      	ldr	x1, [sp, #1552]
   59f4c:      	add	x1, x1, #1    ; 0x63001 "_deg_s"
   59f50:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   59f54:      	adrp	x1, 0x63000 <XhandNode::XhandNode()+0x9dc>
   59f58:      	mov	x0, x27
   59f5c:      	add	x1, x1, #80    ; 0x63050 "grasp_mode"
   59f60:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   59f64:      	adrp	x25, 0x63000 <XhandNode::XhandNode()+0x9ec>
   59f68:      	mov	x0, x21
   59f6c:      	add	x1, x25, #96    ; 0x63060 "linear"
   59f70:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   59f74:      	mov	x0, x20
   59f78:      	bl	0x1afc0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   59f7c:      	add	x24, sp, #440
   59f80:      	mov	x3, x20
   59f84:      	mov	x8, x24
   59f88:      	mov	x2, x21
   59f8c:      	mov	x1, x27
   59f90:      	mov	x0, x19
   59f94:      	mov	w4, #0
   59f98:      	bl	0x2f7a0 <auto rclcpp::Node::declare_parameter<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool)>
   59f9c:      	mov	x0, x20
   59fa0:      	bl	0x2d0c0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   59fa4:      	ldr	x0, [sp, #1536]
   59fa8:      	cmp	x0, x22
   59fac:      	b.eq	0x59fbc <XhandNode::XhandNode()+0xa1c>
   59fb0:      	ldr	x1, [sp, #1552]
   59fb4:      	add	x1, x1, #1    ; 0x63001 "_deg_s"
   59fb8:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   59fbc:      	ldr	x0, [sp, #904]
   59fc0:      	cmp	x0, x26
   59fc4:      	b.eq	0x59fd4 <XhandNode::XhandNode()+0xa34>
   59fc8:      	ldr	x1, [sp, #920]
   59fcc:      	add	x1, x1, #1    ; 0x63001 "_deg_s"
   59fd0:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   59fd4:      	add	x1, x25, #96    ; 0x63060 "linear"
   59fd8:      	mov	x0, x24
   59fdc:      	bl	0x18f30 <$x+0xbe0>    ; std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::compare(char const*) const@GLIBCXX_3.4.21
   59fe0:      	cbz	w0, 0x59ff8 <XhandNode::XhandNode()+0xa58>
   59fe4:      	adrp	x1, 0x63000 <XhandNode::XhandNode()+0xa6c>
   59fe8:      	mov	x0, x24
   59fec:      	add	x1, x1, #120    ; 0x63078 "binary"
   59ff0:      	bl	0x18f30 <$x+0xbe0>    ; std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::compare(char const*) const@GLIBCXX_3.4.21
   59ff4:      	cbnz	w0, 0x5baac <XhandNode::XhandNode()+0x250c>
   59ff8:      	add	x1, x25, #96    ; 0x63060 "linear"
   59ffc:      	mov	x0, x24
   5a000:      	bl	0x18f30 <$x+0xbe0>    ; std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::compare(char const*) const@GLIBCXX_3.4.21
   5a004:      	cmp	w0, #0
   5a008:      	adrp	x1, 0x63000 <XhandNode::XhandNode()+0xa8c>
   5a00c:      	cset	w25, eq
   5a010:      	add	x1, x1, #104    ; 0x63068 "close_when_high"
   5a014:      	mov	x0, x21
   5a018:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   5a01c:      	mov	x0, x20
   5a020:      	bl	0x1afc0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   5a024:      	mov	x3, x20
   5a028:      	mov	x1, x21
   5a02c:      	mov	x0, x19
   5a030:      	mov	w4, #0
   5a034:      	mov	w2, #1
   5a038:      	bl	0x30250 <auto rclcpp::Node::declare_parameter<bool>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, bool const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   5a03c:      	mov	w24, w0
   5a040:      	mov	x0, x20
   5a044:      	bl	0x2d0c0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   5a048:      	ldr	x0, [sp, #1536]
   5a04c:      	cmp	x0, x22
   5a050:      	b.eq	0x5a060 <XhandNode::XhandNode()+0xac0>
   5a054:      	ldr	x1, [sp, #1552]
   5a058:      	add	x1, x1, #1    ; 0x63001 "_deg_s"
   5a05c:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5a060:      	adrp	x1, 0x63000 <XhandNode::XhandNode()+0xae4>
   5a064:      	mov	x0, x21
   5a068:      	add	x1, x1, #168    ; 0x630a8 "release_threshold"
   5a06c:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   5a070:      	mov	x0, x20
   5a074:      	bl	0x1afc0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   5a078:      	movi	d0, #0000000000000000
   5a07c:      	mov	x2, x20
   5a080:      	mov	x1, x21
   5a084:      	mov	x0, x19
   5a088:      	mov	w3, #0
   5a08c:      	bl	0x2ff90 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   5a090:      	fmov	d12, d0
   5a094:      	mov	x0, x20
   5a098:      	bl	0x2d0c0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   5a09c:      	ldr	x0, [sp, #1536]
   5a0a0:      	cmp	x0, x22
   5a0a4:      	b.eq	0x5a0b4 <XhandNode::XhandNode()+0xb14>
   5a0a8:      	ldr	x1, [sp, #1552]
   5a0ac:      	add	x1, x1, #1    ; 0x63001 "_deg_s"
   5a0b0:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5a0b4:      	adrp	x1, 0x63000 <XhandNode::XhandNode()+0xb38>
   5a0b8:      	mov	x0, x21
   5a0bc:      	add	x1, x1, #192    ; 0x630c0 "grasp_threshold"
   5a0c0:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   5a0c4:      	mov	x0, x20
   5a0c8:      	bl	0x1afc0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   5a0cc:      	fmov	d0, #1.00000000
   5a0d0:      	mov	x2, x20
   5a0d4:      	mov	x1, x21
   5a0d8:      	mov	x0, x19
   5a0dc:      	mov	w3, #0
   5a0e0:      	bl	0x2ff90 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   5a0e4:      	fmov	d11, d0
   5a0e8:      	mov	x0, x20
   5a0ec:      	bl	0x2d0c0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   5a0f0:      	ldr	x0, [sp, #1536]
   5a0f4:      	cmp	x0, x22
   5a0f8:      	b.eq	0x5a108 <XhandNode::XhandNode()+0xb68>
   5a0fc:      	ldr	x1, [sp, #1552]
   5a100:      	add	x1, x1, #1    ; 0x63001 "_deg_s"
   5a104:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5a108:      	add	x4, sp, #1488
   5a10c:      	ldrb	w3, [sp, #48]
   5a110:      	strb	w24, [sp, #1520]
   5a114:      	mov	x1, x23
   5a118:      	strb	w25, [sp, #1521]
   5a11c:      	mov	x2, #432
   5a120:      	strb	w3, [sp, #1522]
   5a124:      	mov	x0, x21
   5a128:      	stp	d12, d11, [x4]
   5a12c:      	stp	d10, d9, [x4, #16]
   5a130:      	str	d8, [sp, #1528]
   5a134:      	bl	0x18960 <$x+0x610>    ; memcpy@GLIBC_2.17
   5a138:      	mov	x0, #568
   5a13c:      	bl	0x18560 <$x+0x210>    ; operator new(unsigned long)@GLIBCXX_3.4
   5a140:      	mov	x23, x0
   5a144:      	mov	x1, x21
   5a148:      	mov	x2, #432
   5a14c:      	mov	x0, x20
   5a150:      	bl	0x18960 <$x+0x610>    ; memcpy@GLIBC_2.17
   5a154:      	mov	x1, x20
   5a158:      	mov	x2, #432
   5a15c:      	mov	x0, x23
   5a160:      	bl	0x18960 <$x+0x610>    ; memcpy@GLIBC_2.17
   5a164:      	movi	v1.4s, #0
   5a168:      	add	x1, x23, #432
   5a16c:      	movi	v2.2d, #0000000000000000
   5a170:      	add	x2, x23, #512
   5a174:      	mov	w3, #256
   5a178:      	mov	x0, #9218868437227405311
   5a17c:      	movk	w3, #1, lsl #16
   5a180:      	fmov	d0, x0
   5a184:      	stp	q1, q1, [x1]
   5a188:      	stp	q1, q1, [x1, #32]
   5a18c:      	stp	q1, q1, [x1, #64]
   5a190:      	str	w3, [x23, #528]
   5a194:      	strh	wzr, [x23, #532]
   5a198:      	stur	q2, [x2, #24]
   5a19c:      	stur	q2, [x2, #40]
   5a1a0:      	ldr	d16, [x23, #400]
   5a1a4:      	fabs	d1, d16
   5a1a8:      	fcmp	d1, d0
   5a1ac:      	b.hi	0x5b554 <XhandNode::XhandNode()+0x1fb4>
   5a1b0:      	fcmpe	d16, #0.0
   5a1b4:      	b.ls	0x5b554 <XhandNode::XhandNode()+0x1fb4>
   5a1b8:      	adrp	x0, 0x6a000 <XhandNode::XhandNode()+0xc58>
   5a1bc:      	ldr	d1, [x0, #1608]
   5a1c0:      	fcmpe	d16, d1
   5a1c4:      	b.gt	0x5b554 <XhandNode::XhandNode()+0x1fb4>
   5a1c8:      	ldr	d1, [x23, #408]
   5a1cc:      	fabs	d2, d1
   5a1d0:      	fcmp	d2, d0
   5a1d4:      	b.hi	0x5b554 <XhandNode::XhandNode()+0x1fb4>
   5a1d8:      	adrp	x0, 0x6a000 <XhandNode::XhandNode()+0xc78>
   5a1dc:      	ldr	d2, [x0, #1568]
   5a1e0:      	fcmpe	d1, d2
   5a1e4:      	b.mi	0x5b554 <XhandNode::XhandNode()+0x1fb4>
   5a1e8:      	fmov	d2, #5.00000000
   5a1ec:      	fcmpe	d1, d2
   5a1f0:      	b.gt	0x5b554 <XhandNode::XhandNode()+0x1fb4>
   5a1f4:      	ldr	d2, [x23, #384]
   5a1f8:      	fabs	d1, d2
   5a1fc:      	fcmp	d1, d0
   5a200:      	b.hi	0x5b554 <XhandNode::XhandNode()+0x1fb4>
   5a204:      	ldr	d1, [x23, #392]
   5a208:      	fabs	d3, d1
   5a20c:      	fcmp	d3, d0
   5a210:      	b.hi	0x5b554 <XhandNode::XhandNode()+0x1fb4>
   5a214:      	fcmpe	d2, #0.0
   5a218:      	b.mi	0x5b554 <XhandNode::XhandNode()+0x1fb4>
   5a21c:      	fmov	d0, #1.00000000
   5a220:      	fcmpe	d1, d0
   5a224:      	b.gt	0x5b554 <XhandNode::XhandNode()+0x1fb4>
   5a228:      	fcmpe	d2, d1
   5a22c:      	b.ge	0x5b554 <XhandNode::XhandNode()+0x1fb4>
   5a230:      	ldr	d17, [x23, #424]
   5a234:      	mov	x0, #9218868437227405311
   5a238:      	fmov	d2, x0
   5a23c:      	fabs	d0, d17
   5a240:      	fcmp	d0, d2
   5a244:      	b.hi	0x5ba54 <XhandNode::XhandNode()+0x24b4>
   5a248:      	adrp	x0, 0x6a000 <XhandNode::XhandNode()+0xce8>
   5a24c:      	ldr	d0, [x0, #1568]
   5a250:      	fcmpe	d17, d0
   5a254:      	b.mi	0x5ba54 <XhandNode::XhandNode()+0x24b4>
   5a258:      	fmov	d0, #10.00000000
   5a25c:      	fcmpe	d17, d0
   5a260:      	b.gt	0x5ba54 <XhandNode::XhandNode()+0x24b4>
   5a264:      	adrp	x2, 0x6a000 <XhandNode::XhandNode()+0xd04>
   5a268:      	mov	x0, x23
   5a26c:      	add	x1, x23, #96
   5a270:      	ldr	d7, [x2, #1616]
   5a274:      	adrp	x2, 0x6a000 <XhandNode::XhandNode()+0xd14>
   5a278:      	ldr	d6, [x2, #1624]
   5a27c:      	nop
   5a280:      	ldr	d1, [x0, #192]
   5a284:      	fabs	d0, d1
   5a288:      	fcmp	d0, d2
   5a28c:      	b.hi	0x5ba24 <XhandNode::XhandNode()+0x2484>
   5a290:      	ldr	d0, [x0, #288]
   5a294:      	fabs	d3, d0
   5a298:      	fcmp	d3, d2
   5a29c:      	b.hi	0x5ba24 <XhandNode::XhandNode()+0x2484>
   5a2a0:      	fcmpe	d1, d7
   5a2a4:      	b.mi	0x5ba24 <XhandNode::XhandNode()+0x2484>
   5a2a8:      	fcmpe	d0, d6
   5a2ac:      	b.gt	0x5ba24 <XhandNode::XhandNode()+0x2484>
   5a2b0:      	fcmpe	d1, d0
   5a2b4:      	b.ge	0x5ba24 <XhandNode::XhandNode()+0x2484>
   5a2b8:      	ldr	d4, [x0]
   5a2bc:      	fabs	d3, d4
   5a2c0:      	fcmp	d3, d2
   5a2c4:      	b.hi	0x5ba24 <XhandNode::XhandNode()+0x2484>
   5a2c8:      	ldr	d3, [x0, #96]
   5a2cc:      	fabs	d5, d3
   5a2d0:      	fcmp	d5, d2
   5a2d4:      	b.hi	0x5ba24 <XhandNode::XhandNode()+0x2484>
   5a2d8:      	fcmpe	d1, d4
   5a2dc:      	b.gt	0x5ba24 <XhandNode::XhandNode()+0x2484>
   5a2e0:      	fcmpe	d0, d4
   5a2e4:      	b.mi	0x5ba24 <XhandNode::XhandNode()+0x2484>
   5a2e8:      	fcmpe	d1, d3
   5a2ec:      	b.gt	0x5ba24 <XhandNode::XhandNode()+0x2484>
   5a2f0:      	fcmpe	d0, d3
   5a2f4:      	b.mi	0x5ba24 <XhandNode::XhandNode()+0x2484>
   5a2f8:      	add	x0, x0, #8    ; 0x6a008 "72737475767778798081828384858687888990919293949596979899"
   5a2fc:      	cmp	x1, x0
   5a300:      	b.ne	0x5a280 <XhandNode::XhandNode()+0xce0>
   5a304:      	fmov	d1, #1.00000000
   5a308:      	ldr	d3, [x23]
   5a30c:      	ldr	d0, [x23, #96]
   5a310:      	adrp	x0, 0x6a000 <XhandNode::XhandNode()+0xdb0>
   5a314:      	fdiv	d1, d1, d17
   5a318:      	ldr	d2, [x0, #1584]
   5a31c:      	fabd	d0, d0, d3
   5a320:      	fmul	d0, d0, d2
   5a324:      	fcmpe	d0, #0.0
   5a328:      	str	d1, [x23, #560]
   5a32c:      	b.gt	0x5ad90 <XhandNode::XhandNode()+0x17f0>
   5a330:      	ldr	d0, [x1, #8]
   5a334:      	adrp	x0, 0x6a000 <XhandNode::XhandNode()+0xdd4>
   5a338:      	ldr	d2, [x23, #8]
   5a33c:      	ldr	d1, [x0, #1584]
   5a340:      	fabd	d0, d0, d2
   5a344:      	fmul	d0, d0, d1
   5a348:      	fcmpe	d0, #0.0
   5a34c:      	b.gt	0x5adc4 <XhandNode::XhandNode()+0x1824>
   5a350:      	ldr	d0, [x1, #16]
   5a354:      	adrp	x0, 0x6a000 <XhandNode::XhandNode()+0xdf4>
   5a358:      	ldr	d2, [x23, #16]
   5a35c:      	ldr	d1, [x0, #1584]
   5a360:      	fabd	d0, d0, d2
   5a364:      	fmul	d0, d0, d1
   5a368:      	fcmpe	d0, #0.0
   5a36c:      	b.gt	0x5adfc <XhandNode::XhandNode()+0x185c>
   5a370:      	ldr	d0, [x1, #24]
   5a374:      	ldr	d1, [x23, #24]
   5a378:      	fabd	d0, d0, d1
   5a37c:      	fcmpe	d0, #0.0
   5a380:      	b.gt	0x5ae28 <XhandNode::XhandNode()+0x1888>
   5a384:      	nop
   5a388:      	ldr	d0, [x1, #32]
   5a38c:      	ldr	d1, [x23, #32]
   5a390:      	fabd	d0, d0, d1
   5a394:      	fcmpe	d0, #0.0
   5a398:      	b.gt	0x5ae54 <XhandNode::XhandNode()+0x18b4>
   5a39c:      	ldr	d0, [x1, #40]
   5a3a0:      	ldr	d1, [x23, #40]
   5a3a4:      	fabd	d0, d0, d1
   5a3a8:      	fcmpe	d0, #0.0
   5a3ac:      	b.gt	0x5ae80 <XhandNode::XhandNode()+0x18e0>
   5a3b0:      	ldr	d0, [x1, #48]
   5a3b4:      	ldr	d1, [x23, #48]
   5a3b8:      	fabd	d0, d0, d1
   5a3bc:      	fcmpe	d0, #0.0
   5a3c0:      	b.gt	0x5aeac <XhandNode::XhandNode()+0x190c>
   5a3c4:      	ldr	d0, [x1, #56]
   5a3c8:      	ldr	d1, [x23, #56]
   5a3cc:      	fabd	d0, d0, d1
   5a3d0:      	fcmpe	d0, #0.0
   5a3d4:      	b.gt	0x5aed8 <XhandNode::XhandNode()+0x1938>
   5a3d8:      	ldr	d0, [x1, #64]
   5a3dc:      	ldr	d1, [x23, #64]
   5a3e0:      	fabd	d0, d0, d1
   5a3e4:      	fcmpe	d0, #0.0
   5a3e8:      	b.gt	0x5af6c <XhandNode::XhandNode()+0x19cc>
   5a3ec:      	ldr	d0, [x1, #72]
   5a3f0:      	ldr	d1, [x23, #72]
   5a3f4:      	fabd	d0, d0, d1
   5a3f8:      	fcmpe	d0, #0.0
   5a3fc:      	b.gt	0x5aef0 <XhandNode::XhandNode()+0x1950>
   5a400:      	ldr	d0, [x1, #80]
   5a404:      	ldr	d1, [x23, #80]
   5a408:      	fabd	d0, d0, d1
   5a40c:      	fcmpe	d0, #0.0
   5a410:      	b.gt	0x5af28 <XhandNode::XhandNode()+0x1988>
   5a414:      	ldr	d0, [x1, #88]
   5a418:      	ldr	d1, [x23, #88]
   5a41c:      	fabd	d0, d0, d1
   5a420:      	fcmpe	d0, #0.0
   5a424:      	b.gt	0x5af54 <XhandNode::XhandNode()+0x19b4>
   5a428:      	ldr	x0, [x19, #1192]
   5a42c:      	str	x23, [x19, #1192]
   5a430:      	cbz	x0, 0x5a43c <XhandNode::XhandNode()+0xe9c>
   5a434:      	mov	x1, #568
   5a438:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5a43c:      	adrp	x0, 0x62000 <XhandNode::XhandNode()+0xebc>
   5a440:      	add	x1, x0, #3728    ; 0x62e90 "left"
   5a444:      	ldr	x0, [sp, #8]
   5a448:      	add	x23, sp, #472
   5a44c:      	bl	0x18f30 <$x+0xbe0>    ; std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::compare(char const*) const@GLIBCXX_3.4.21
   5a450:      	cmp	w0, #0
   5a454:      	adrp	x1, 0x62000 <XhandNode::XhandNode()+0xed4>
   5a458:      	adrp	x0, 0x62000 <XhandNode::XhandNode()+0xed8>
   5a45c:      	add	x1, x1, #3544    ; 0x62dd8 .rodata
   5a460:      	add	x0, x0, #3552    ; 0x62de0 .rodata
   5a464:      	csel	x1, x1, x0, eq
   5a468:      	mov	x0, x23
   5a46c:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   5a470:      	adrp	x0, 0x63000 <XhandNode::XhandNode()+0xef4>
   5a474:      	mov	x8, x27
   5a478:      	add	x0, x0, #328    ; 0x63148 "info/xhand_joint_states_"
   5a47c:      	mov	x1, x23
   5a480:      	bl	0x2e8e0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(char const*, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   5a484:      	add	x24, sp, #320
   5a488:      	mov	x1, #10
   5a48c:      	mov	x0, x24
   5a490:      	bl	0x18f40 <$x+0xbf0>    ; rclcpp::QoS::QoS(unsigned long)
   5a494:      	mov	x0, #2
   5a498:      	str	x0, [sp, #2560]
   5a49c:      	add	x0, sp, #2672
   5a4a0:      	add	x2, sp, #2672
   5a4a4:      	movi	v0.4s, #0
   5a4a8:      	add	x25, sp, #2720
   5a4ac:      	mov	x1, #1
   5a4b0:      	stp	xzr, xzr, [x0, #-104]
   5a4b4:      	mov	x0, x19
   5a4b8:      	str	xzr, [sp, #2584]
   5a4bc:      	str	xzr, [sp, #2592]
   5a4c0:      	stp	xzr, xzr, [x2, #-72]
   5a4c4:      	str	xzr, [sp, #2616]
   5a4c8:      	str	xzr, [sp, #2624]
   5a4cc:      	stp	xzr, xzr, [x2, #-40]
   5a4d0:      	str	xzr, [sp, #2648]
   5a4d4:      	str	xzr, [sp, #2656]
   5a4d8:      	str	x1, [sp, #2664]
   5a4dc:      	str	q0, [sp, #2672]
   5a4e0:      	str	q0, [sp, #2688]
   5a4e4:      	str	x25, [sp, #2704]
   5a4e8:      	str	xzr, [sp, #2712]
   5a4ec:      	strb	wzr, [sp, #2720]
   5a4f0:      	str	q0, [sp, #2736]
   5a4f4:      	str	xzr, [sp, #2752]
   5a4f8:      	stp	xzr, xzr, [x2, #88]
   5a4fc:      	str	xzr, [sp, #2776]
   5a500:      	str	xzr, [sp, #2784]
   5a504:      	stur	q0, [x2, #120]
   5a508:      	stur	q0, [x2, #136]
   5a50c:      	stur	q0, [x2, #152]
   5a510:      	bl	0x18880 <$x+0x530>    ; rclcpp::Node::get_sub_namespace[abi:cxx11]() const
   5a514:      	mov	x1, x0
   5a518:      	mov	x8, x21
   5a51c:      	mov	x0, x27
   5a520:      	bl	0x2d790 <rclcpp::extend_name_with_sub_namespace(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   5a524:      	add	x8, sp, #160
   5a528:      	mov	x4, x20
   5a52c:      	mov	x3, x24
   5a530:      	mov	x2, x21
   5a534:      	mov	x1, x19
   5a538:      	mov	x0, x19
   5a53c:      	bl	0x3eb60 <std::shared_ptr<rclcpp::Publisher<sensor_msgs::msg::JointState_<std::allocator<void> >, std::allocator<void> > > rclcpp::detail::create_publisher<sensor_msgs::msg::JointState_<std::allocator<void> >, std::allocator<void>, rclcpp::Publisher<sensor_msgs::msg::JointState_<std::allocator<void> >, std::allocator<void> >, rclcpp::Node, rclcpp::Node>(rclcpp::Node&, rclcpp::Node&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::QoS const&, rclcpp::PublisherOptionsWithAllocator<std::allocator<void> > const&)>
   5a540:      	ldr	x0, [sp, #1536]
   5a544:      	cmp	x0, x22
   5a548:      	b.eq	0x5a558 <XhandNode::XhandNode()+0xfb8>
   5a54c:      	ldr	x1, [sp, #1552]
   5a550:      	add	x1, x1, #1    ; 0x62001 "hand_node.cpp:167] error initializing logging: "
   5a554:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5a558:      	ldr	q0, [sp, #160]
   5a55c:      	stp	xzr, xzr, [sp, #160]
   5a560:      	ldr	x0, [x19, #1248]
   5a564:      	stur	q0, [x28, #216]
   5a568:      	cbz	x0, 0x5a57c <XhandNode::XhandNode()+0xfdc>
   5a56c:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5a570:      	ldr	x0, [sp, #168]
   5a574:      	cbz	x0, 0x5a57c <XhandNode::XhandNode()+0xfdc>
   5a578:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5a57c:      	mov	x0, x20
   5a580:      	bl	0x37190 <rclcpp::PublisherOptionsWithAllocator<std::allocator<void> >::~PublisherOptionsWithAllocator()>
   5a584:      	ldr	x0, [sp, #904]
   5a588:      	cmp	x0, x26
   5a58c:      	b.eq	0x5a59c <XhandNode::XhandNode()+0xffc>
   5a590:      	ldr	x1, [sp, #920]
   5a594:      	add	x1, x1, #1    ; 0x62001 "hand_node.cpp:167] error initializing logging: "
   5a598:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5a59c:      	adrp	x0, 0x63000 <XhandNode::XhandNode()+0x1020>
   5a5a0:      	mov	x8, x27
   5a5a4:      	add	x0, x0, #360    ; 0x63168 "info/xhand_current_ma_"
   5a5a8:      	mov	x1, x23
   5a5ac:      	bl	0x2e8e0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(char const*, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   5a5b0:      	mov	x0, x24
   5a5b4:      	mov	x1, #10
   5a5b8:      	bl	0x18f40 <$x+0xbf0>    ; rclcpp::QoS::QoS(unsigned long)
   5a5bc:      	mov	x0, #2
   5a5c0:      	str	x0, [sp, #2560]
   5a5c4:      	add	x0, sp, #2672
   5a5c8:      	add	x2, sp, #2672
   5a5cc:      	movi	v0.4s, #0
   5a5d0:      	mov	x1, #1
   5a5d4:      	stp	xzr, xzr, [x0, #-104]
   5a5d8:      	mov	x0, x19
   5a5dc:      	str	xzr, [sp, #2584]
   5a5e0:      	str	xzr, [sp, #2592]
   5a5e4:      	stp	xzr, xzr, [x2, #-72]
   5a5e8:      	str	xzr, [sp, #2616]
   5a5ec:      	str	xzr, [sp, #2624]
   5a5f0:      	stp	xzr, xzr, [x2, #-40]
   5a5f4:      	str	xzr, [sp, #2648]
   5a5f8:      	str	xzr, [sp, #2656]
   5a5fc:      	str	x1, [sp, #2664]
   5a600:      	str	q0, [sp, #2672]
   5a604:      	str	q0, [sp, #2688]
   5a608:      	str	x25, [sp, #2704]
   5a60c:      	str	xzr, [sp, #2712]
   5a610:      	strb	wzr, [sp, #2720]
   5a614:      	str	q0, [sp, #2736]
   5a618:      	str	xzr, [sp, #2752]
   5a61c:      	stp	xzr, xzr, [x2, #88]
   5a620:      	str	xzr, [sp, #2776]
   5a624:      	str	xzr, [sp, #2784]
   5a628:      	stur	q0, [x2, #120]
   5a62c:      	stur	q0, [x2, #136]
   5a630:      	stur	q0, [x2, #152]
   5a634:      	bl	0x18880 <$x+0x530>    ; rclcpp::Node::get_sub_namespace[abi:cxx11]() const
   5a638:      	mov	x1, x0
   5a63c:      	mov	x8, x21
   5a640:      	mov	x0, x27
   5a644:      	bl	0x2d790 <rclcpp::extend_name_with_sub_namespace(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   5a648:      	add	x8, sp, #176
   5a64c:      	mov	x4, x20
   5a650:      	mov	x3, x24
   5a654:      	mov	x2, x21
   5a658:      	mov	x1, x19
   5a65c:      	mov	x0, x19
   5a660:      	bl	0x3f060 <std::shared_ptr<rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> > > rclcpp::detail::create_publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void>, rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> >, rclcpp::Node, rclcpp::Node>(rclcpp::Node&, rclcpp::Node&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::QoS const&, rclcpp::PublisherOptionsWithAllocator<std::allocator<void> > const&)>
   5a664:      	ldr	x0, [sp, #1536]
   5a668:      	cmp	x0, x22
   5a66c:      	b.eq	0x5a67c <XhandNode::XhandNode()+0x10dc>
   5a670:      	ldr	x1, [sp, #1552]
   5a674:      	add	x1, x1, #1    ; 0x62001 "hand_node.cpp:167] error initializing logging: "
   5a678:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5a67c:      	ldr	q0, [sp, #176]
   5a680:      	stp	xzr, xzr, [sp, #176]
   5a684:      	ldr	x0, [x19, #1264]
   5a688:      	stur	q0, [x28, #232]
   5a68c:      	cbz	x0, 0x5a6a0 <XhandNode::XhandNode()+0x1100>
   5a690:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5a694:      	ldr	x0, [sp, #184]
   5a698:      	cbz	x0, 0x5a6a0 <XhandNode::XhandNode()+0x1100>
   5a69c:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5a6a0:      	mov	x0, x20
   5a6a4:      	bl	0x37190 <rclcpp::PublisherOptionsWithAllocator<std::allocator<void> >::~PublisherOptionsWithAllocator()>
   5a6a8:      	ldr	x0, [sp, #904]
   5a6ac:      	cmp	x0, x26
   5a6b0:      	b.eq	0x5a6c0 <XhandNode::XhandNode()+0x1120>
   5a6b4:      	ldr	x1, [sp, #920]
   5a6b8:      	add	x1, x1, #1    ; 0x62001 "hand_node.cpp:167] error initializing logging: "
   5a6bc:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5a6c0:      	adrp	x1, 0x63000 <XhandNode::XhandNode()+0x1144>
   5a6c4:      	mov	x0, x27
   5a6c8:      	add	x1, x1, #384    ; 0x63180 "~/status"
   5a6cc:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   5a6d0:      	mov	x0, x24
   5a6d4:      	mov	x1, #1
   5a6d8:      	bl	0x18f40 <$x+0xbf0>    ; rclcpp::QoS::QoS(unsigned long)
   5a6dc:      	mov	x0, x24
   5a6e0:      	bl	0x19140 <$x+0xdf0>    ; rclcpp::QoS::transient_local()
   5a6e4:      	add	x1, sp, #2672
   5a6e8:      	str	x0, [sp, #48]
   5a6ec:      	movi	v0.4s, #0
   5a6f0:      	mov	x0, #2
   5a6f4:      	stp	xzr, xzr, [x1, #-104]
   5a6f8:      	str	x0, [sp, #2560]
   5a6fc:      	mov	x0, #1
   5a700:      	str	xzr, [sp, #2584]
   5a704:      	str	xzr, [sp, #2592]
   5a708:      	stp	xzr, xzr, [x1, #-72]
   5a70c:      	str	xzr, [sp, #2616]
   5a710:      	str	xzr, [sp, #2624]
   5a714:      	stp	xzr, xzr, [x1, #-40]
   5a718:      	str	xzr, [sp, #2648]
   5a71c:      	str	xzr, [sp, #2656]
   5a720:      	str	x0, [sp, #2664]
   5a724:      	mov	x0, x19
   5a728:      	str	q0, [sp, #2672]
   5a72c:      	str	q0, [sp, #2688]
   5a730:      	str	x25, [sp, #2704]
   5a734:      	str	xzr, [sp, #2712]
   5a738:      	strb	wzr, [sp, #2720]
   5a73c:      	str	q0, [sp, #2736]
   5a740:      	str	xzr, [sp, #2752]
   5a744:      	stp	xzr, xzr, [x1, #88]
   5a748:      	str	xzr, [sp, #2776]
   5a74c:      	str	xzr, [sp, #2784]
   5a750:      	stur	q0, [x1, #120]
   5a754:      	stur	q0, [x1, #136]
   5a758:      	stur	q0, [x1, #152]
   5a75c:      	bl	0x18880 <$x+0x530>    ; rclcpp::Node::get_sub_namespace[abi:cxx11]() const
   5a760:      	mov	x1, x0
   5a764:      	mov	x8, x21
   5a768:      	mov	x0, x27
   5a76c:      	bl	0x2d790 <rclcpp::extend_name_with_sub_namespace(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   5a770:      	ldr	x3, [sp, #48]
   5a774:      	add	x8, sp, #192
   5a778:      	mov	x4, x20
   5a77c:      	mov	x2, x21
   5a780:      	mov	x1, x19
   5a784:      	mov	x0, x19
   5a788:      	bl	0x3f560 <std::shared_ptr<rclcpp::Publisher<std_msgs::msg::String_<std::allocator<void> >, std::allocator<void> > > rclcpp::detail::create_publisher<std_msgs::msg::String_<std::allocator<void> >, std::allocator<void>, rclcpp::Publisher<std_msgs::msg::String_<std::allocator<void> >, std::allocator<void> >, rclcpp::Node, rclcpp::Node>(rclcpp::Node&, rclcpp::Node&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::QoS const&, rclcpp::PublisherOptionsWithAllocator<std::allocator<void> > const&)>
   5a78c:      	ldr	x0, [sp, #1536]
   5a790:      	cmp	x0, x22
   5a794:      	b.eq	0x5a7a4 <XhandNode::XhandNode()+0x1204>
   5a798:      	ldr	x1, [sp, #1552]
   5a79c:      	add	x1, x1, #1    ; 0x63001 "_deg_s"
   5a7a0:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5a7a4:      	ldr	q0, [sp, #192]
   5a7a8:      	stp	xzr, xzr, [sp, #192]
   5a7ac:      	ldr	x0, [x19, #1280]
   5a7b0:      	stur	q0, [x28, #248]
   5a7b4:      	cbz	x0, 0x5a7c8 <XhandNode::XhandNode()+0x1228>
   5a7b8:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5a7bc:      	ldr	x0, [sp, #200]
   5a7c0:      	cbz	x0, 0x5a7c8 <XhandNode::XhandNode()+0x1228>
   5a7c4:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5a7c8:      	mov	x0, x20
   5a7cc:      	bl	0x37190 <rclcpp::PublisherOptionsWithAllocator<std::allocator<void> >::~PublisherOptionsWithAllocator()>
   5a7d0:      	ldr	x0, [sp, #904]
   5a7d4:      	cmp	x0, x26
   5a7d8:      	b.eq	0x5a7e8 <XhandNode::XhandNode()+0x1248>
   5a7dc:      	ldr	x1, [sp, #920]
   5a7e0:      	add	x1, x1, #1    ; 0x63001 "_deg_s"
   5a7e4:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5a7e8:      	adrp	x0, 0x63000 <XhandNode::XhandNode()+0x126c>
   5a7ec:      	mov	x1, x23
   5a7f0:      	mov	x8, x21
   5a7f4:      	add	x0, x0, #400    ; 0x63190 "control/gripperValue"
   5a7f8:      	bl	0x2e8e0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(char const*, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   5a7fc:      	mov	x0, x24
   5a800:      	mov	x1, #1
   5a804:      	bl	0x18f40 <$x+0xbf0>    ; rclcpp::QoS::QoS(unsigned long)
   5a808:      	mov	x0, x24
   5a80c:      	bl	0x188e0 <$x+0x590>    ; rclcpp::QoS::best_effort()
   5a810:      	bl	0x18eb0 <$x+0xb60>    ; rclcpp::QoS::durability_volatile()
   5a814:      	add	x3, sp, #2672
   5a818:      	movi	v1.2s, #2
   5a81c:      	movi	v0.4s, #0
   5a820:      	str	x0, [sp, #48]
   5a824:      	mov	x0, #1
   5a828:      	mov	x2, #2
   5a82c:      	stp	xzr, xzr, [x3, #-112]
   5a830:      	adrp	x1, 0x63000 <XhandNode::XhandNode()+0x12b4>
   5a834:      	add	x1, x1, #424    ; 0x631a8 "/statistics"
   5a838:      	str	xzr, [sp, #2576]
   5a83c:      	str	xzr, [sp, #2584]
   5a840:      	stp	xzr, xzr, [x3, #-80]
   5a844:      	str	xzr, [sp, #2608]
   5a848:      	str	xzr, [sp, #2616]
   5a84c:      	stp	xzr, xzr, [x3, #-48]
   5a850:      	str	xzr, [sp, #2640]
   5a854:      	str	xzr, [sp, #2648]
   5a858:      	stp	xzr, xzr, [x3, #-16]
   5a85c:      	str	xzr, [sp, #2672]
   5a860:      	str	xzr, [sp, #2680]
   5a864:      	str	x0, [sp, #2688]
   5a868:      	add	x0, sp, #2744
   5a86c:      	str	x19, [sp, #240]
   5a870:      	stur	q0, [x3, #24]
   5a874:      	str	d1, [sp, #2712]
   5a878:      	str	q0, [sp, #2720]
   5a87c:      	str	x2, [sp, #2736]
   5a880:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   5a884:      	movi	v0.4s, #0
   5a888:      	add	x2, sp, #2672
   5a88c:      	mov	x0, #1000
   5a890:      	add	x3, sp, #2856
   5a894:      	str	x0, [sp, #2776]
   5a898:      	add	x0, sp, #2800
   5a89c:      	str	x0, [sp, #2784]
   5a8a0:      	add	x1, sp, #2888
   5a8a4:      	str	xzr, [sp, #2792]
   5a8a8:      	mov	x0, #24
   5a8ac:      	strb	wzr, [sp, #2800]
   5a8b0:      	str	q0, [sp, #2816]
   5a8b4:      	str	xzr, [sp, #2832]
   5a8b8:      	stp	xzr, xzr, [x2, #168]
   5a8bc:      	strb	wzr, [sp, #2888]
   5a8c0:      	stp	xzr, xzr, [x3]
   5a8c4:      	stp	x1, xzr, [x3, #16]
   5a8c8:      	add	x1, sp, #3184
   5a8cc:      	stur	q0, [x2, #232]
   5a8d0:      	stur	q0, [x2, #248]
   5a8d4:      	stur	q0, [x1, #-248]
   5a8d8:      	stur	q0, [x1, #-232]
   5a8dc:      	str	xzr, [sp, #2968]
   5a8e0:      	bl	0x18560 <$x+0x210>    ; operator new(unsigned long)@GLIBCXX_3.4
   5a8e4:      	mov	x26, x0
   5a8e8:      	movi	v0.2s, #1
   5a8ec:      	adrp	x1, 0x8a000 <XhandNode::XhandNode()+0x140c>
   5a8f0:      	add	x1, x1, #2800    ; 0x8aaf0 .data.rel.ro
   5a8f4:      	mov	x0, #144
   5a8f8:      	str	xzr, [sp, #256]
   5a8fc:      	str	x1, [x26]
   5a900:      	str	d0, [x26, #8]
   5a904:      	bl	0x18560 <$x+0x210>    ; operator new(unsigned long)@GLIBCXX_3.4
   5a908:      	movi	v1.2s, #1
   5a90c:      	mov	x23, x0
   5a910:      	mov	x25, x23
   5a914:      	adrp	x0, 0x8a000 <XhandNode::XhandNode()+0x1434>
   5a918:      	movi	v0.4s, #0
   5a91c:      	add	x0, x0, #2856    ; 0x8ab28 .data.rel.ro
   5a920:      	adrp	x1, 0x8a000 <XhandNode::XhandNode()+0x1440>
   5a924:      	add	x1, x1, #1936    ; 0x8a790 .data.rel.ro
   5a928:      	str	d1, [x23, #8]
   5a92c:      	str	x0, [x25], #16
   5a930:      	mov	x0, #24
   5a934:      	stp	x1, xzr, [x23, #16]
   5a938:      	str	xzr, [x23, #32]
   5a93c:      	str	q0, [x23, #48]
   5a940:      	stur	q0, [x23, #72]
   5a944:      	str	xzr, [x25, #80]
   5a948:      	bl	0x18560 <$x+0x210>    ; operator new(unsigned long)@GLIBCXX_3.4
   5a94c:      	movi	v0.2s, #1
   5a950:      	mov	x1, x0
   5a954:      	mov	x2, x0
   5a958:      	adrp	x3, 0x8a000 <XhandNode::XhandNode()+0x1478>
   5a95c:      	add	x3, x3, #4032    ; 0x8afc0 .data.rel.ro
   5a960:      	ldr	x0, [x23, #32]
   5a964:      	str	d0, [x1, #8]
   5a968:      	str	x3, [x2], #16
   5a96c:      	stp	x2, x1, [x23, #24]
   5a970:      	cbz	x0, 0x5a978 <XhandNode::XhandNode()+0x13d8>
   5a974:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5a978:      	mov	x0, #24
   5a97c:      	bl	0x18560 <$x+0x210>    ; operator new(unsigned long)@GLIBCXX_3.4
   5a980:      	movi	v0.2s, #1
   5a984:      	mov	x1, x0
   5a988:      	mov	x2, x0
   5a98c:      	adrp	x3, 0x8a000 <XhandNode::XhandNode()+0x14ac>
   5a990:      	add	x3, x3, #4088    ; 0x8aff8 .data.rel.ro
   5a994:      	ldr	x0, [x23, #56]
   5a998:      	str	d0, [x1, #8]
   5a99c:      	str	x3, [x2], #16
   5a9a0:      	stp	x2, x1, [x23, #48]
   5a9a4:      	cbz	x0, 0x5a9ac <XhandNode::XhandNode()+0x140c>
   5a9a8:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5a9ac:      	mov	x0, #24
   5a9b0:      	bl	0x18560 <$x+0x210>    ; operator new(unsigned long)@GLIBCXX_3.4
   5a9b4:      	movi	v0.2s, #1
   5a9b8:      	mov	x1, x0
   5a9bc:      	mov	x2, x0
   5a9c0:      	adrp	x3, 0x8b000 <XhandNode::XhandNode()+0x14e4>
   5a9c4:      	add	x3, x3, #48    ; 0x8b030 .data.rel.ro
   5a9c8:      	ldr	x0, [x23, #80]
   5a9cc:      	str	d0, [x1, #8]
   5a9d0:      	str	x3, [x2], #16
   5a9d4:      	stp	x2, x1, [x23, #72]
   5a9d8:      	cbz	x0, 0x5a9e0 <XhandNode::XhandNode()+0x1440>
   5a9dc:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5a9e0:      	ldr	x8, [sp, #32]
   5a9e4:      	add	x0, x23, #104
   5a9e8:      	str	x0, [sp, #104]
   5a9ec:      	bl	0x18cd0 <$x+0x980>    ; rcutils_get_default_allocator
   5a9f0:      	ldr	x1, [sp, #32]
   5a9f4:      	add	x2, x23, #104
   5a9f8:      	add	x3, sp, #240
   5a9fc:      	mov	x0, x26
   5aa00:      	add	x26, sp, #256
   5aa04:      	ldp	q0, q1, [x1]
   5aa08:      	ldr	x1, [x1, #32]
   5aa0c:      	str	x1, [x2, #32]
   5aa10:      	stp	q0, q1, [x2]
   5aa14:      	str	x3, [sp, #32]
   5aa18:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5aa1c:      	ldr	x3, [sp, #32]
   5aa20:      	mov	x5, x26
   5aa24:      	ldr	x2, [sp, #48]
   5aa28:      	add	x8, sp, #208
   5aa2c:      	mov	x4, x20
   5aa30:      	mov	x1, x21
   5aa34:      	mov	x0, x19
   5aa38:      	stp	x25, x23, [sp, #256]
   5aa3c:      	bl	0x593f0 <std::shared_ptr<rclcpp::Subscription<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void>, std_msgs::msg::Float32_<std::allocator<void> >, std_msgs::msg::Float32_<std::allocator<void> >, rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void> > > > rclcpp::Node::create_subscription<std_msgs::msg::Float32_<std::allocator<void> >, XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&), std::allocator<void>, rclcpp::Subscription<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void>, std_msgs::msg::Float32_<std::allocator<void> >, std_msgs::msg::Float32_<std::allocator<void> >, rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void> > >, rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void> > >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::QoS const&, XhandNode::XhandNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > const>, rclcpp::MessageInfo const&)&&, rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void> > const&, rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void> >::SharedPtr)>
   5aa40:      	ldr	q0, [sp, #208]
   5aa44:      	stp	xzr, xzr, [sp, #208]
   5aa48:      	ldr	x0, [x19, #1232]
   5aa4c:      	stur	q0, [x28, #200]
   5aa50:      	cbz	x0, 0x5aa64 <XhandNode::XhandNode()+0x14c4>
   5aa54:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5aa58:      	ldr	x0, [sp, #216]
   5aa5c:      	cbz	x0, 0x5aa64 <XhandNode::XhandNode()+0x14c4>
   5aa60:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5aa64:      	ldr	x0, [sp, #264]
   5aa68:      	cbz	x0, 0x5aa70 <XhandNode::XhandNode()+0x14d0>
   5aa6c:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5aa70:      	mov	x0, x20
   5aa74:      	bl	0x31a70 <rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void> >::~SubscriptionOptionsWithAllocator()>
   5aa78:      	ldr	x0, [sp, #1536]
   5aa7c:      	cmp	x0, x22
   5aa80:      	b.eq	0x5aa90 <XhandNode::XhandNode()+0x14f0>
   5aa84:      	ldr	x1, [sp, #1552]
   5aa88:      	add	x1, x1, #1
   5aa8c:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5aa90:      	adrp	x1, 0x63000 <XhandNode::XhandNode()+0x1514>
   5aa94:      	mov	x0, x20
   5aa98:      	add	x1, x1, #440    ; 0x631b8 "~/set_enabled"
   5aa9c:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   5aaa0:      	ldr	x8, [sp, #32]
   5aaa4:      	adrp	x22, 0x6a000 <XhandNode::XhandNode()+0x1544>
   5aaa8:      	add	x3, x22, #1744    ; 0x6a6d0 "message_age"
   5aaac:      	mov	x4, x24
   5aab0:      	add	x3, x3, #128    ; 0x8b080 .data.rel.ro
   5aab4:      	mov	x2, x26
   5aab8:      	mov	x1, x20
   5aabc:      	mov	x0, x19
   5aac0:      	str	x19, [sp, #256]
   5aac4:      	stp	xzr, xzr, [sp, #320]
   5aac8:      	bl	0x4e780 <rclcpp::Service<std_srvs::srv::SetBool>::SharedPtr rclcpp::Node::create_service<std_srvs::srv::SetBool, XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)&&, rmw_qos_profile_s const&, std::shared_ptr<rclcpp::CallbackGroup>)>
   5aacc:      	ldr	x1, [sp, #16]
   5aad0:      	ldr	q0, [sp, #240]
   5aad4:      	stp	xzr, xzr, [sp, #240]
   5aad8:      	ldr	x0, [x19, #1296]
   5aadc:      	stur	q0, [x1, #-248]
   5aae0:      	cbz	x0, 0x5aaf4 <XhandNode::XhandNode()+0x1554>
   5aae4:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5aae8:      	ldr	x0, [sp, #248]
   5aaec:      	cbz	x0, 0x5aaf4 <XhandNode::XhandNode()+0x1554>
   5aaf0:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5aaf4:      	ldr	x0, [sp, #328]
   5aaf8:      	cbz	x0, 0x5ab00 <XhandNode::XhandNode()+0x1560>
   5aafc:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5ab00:      	ldr	x1, [sp]
   5ab04:      	ldr	x0, [sp, #2560]
   5ab08:      	cmp	x0, x1
   5ab0c:      	b.eq	0x5ab1c <XhandNode::XhandNode()+0x157c>
   5ab10:      	ldr	x1, [sp, #2576]
   5ab14:      	add	x1, x1, #1    ; 0x63001 "_deg_s"
   5ab18:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5ab1c:      	adrp	x1, 0x63000 <XhandNode::XhandNode()+0x15a0>
   5ab20:      	mov	x0, x20
   5ab24:      	add	x1, x1, #456    ; 0x631c8 "~/release_passive"
   5ab28:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   5ab2c:      	ldr	x2, [sp, #32]
   5ab30:      	add	x3, x22, #1744    ; 0x6a6d0 "message_age"
   5ab34:      	add	x3, x3, #128    ; 0x8b080 .data.rel.ro
   5ab38:      	mov	x8, x26
   5ab3c:      	mov	x4, x24
   5ab40:      	mov	x1, x20
   5ab44:      	mov	x0, x19
   5ab48:      	str	x19, [sp, #240]
   5ab4c:      	stp	xzr, xzr, [sp, #320]
   5ab50:      	bl	0x4f8d0 <rclcpp::Service<std_srvs::srv::Trigger>::SharedPtr rclcpp::Node::create_service<std_srvs::srv::Trigger, XhandNode::XhandNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, XhandNode::XhandNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)&&, rmw_qos_profile_s const&, std::shared_ptr<rclcpp::CallbackGroup>)>
   5ab54:      	ldr	x1, [sp, #16]
   5ab58:      	ldr	q0, [sp, #256]
   5ab5c:      	stp	xzr, xzr, [sp, #256]
   5ab60:      	ldr	x0, [x19, #1312]
   5ab64:      	stur	q0, [x1, #-232]
   5ab68:      	cbz	x0, 0x5ab7c <XhandNode::XhandNode()+0x15dc>
   5ab6c:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5ab70:      	ldr	x0, [sp, #264]
   5ab74:      	cbz	x0, 0x5ab7c <XhandNode::XhandNode()+0x15dc>
   5ab78:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5ab7c:      	ldr	x0, [sp, #328]
   5ab80:      	cbz	x0, 0x5ab88 <XhandNode::XhandNode()+0x15e8>
   5ab84:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5ab88:      	ldr	x1, [sp]
   5ab8c:      	ldr	x0, [sp, #2560]
   5ab90:      	cmp	x0, x1
   5ab94:      	b.eq	0x5aba4 <XhandNode::XhandNode()+0x1604>
   5ab98:      	ldr	x1, [sp, #2576]
   5ab9c:      	add	x1, x1, #1    ; 0x63001 "_deg_s"
   5aba0:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5aba4:      	ldr	x0, [sp, #40]
   5aba8:      	adrp	x1, 0x63000 <XhandNode::XhandNode()+0x162c>
   5abac:      	mov	x3, #18
   5abb0:      	add	x1, x1, #480    ; 0x631e0 "/dev/serial/by-id/"
   5abb4:      	mov	x2, #0
   5abb8:      	bl	0x18580 <$x+0x230>    ; std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::rfind(char const*, unsigned long, unsigned long) const@GLIBCXX_3.4.21
   5abbc:      	cbnz	x0, 0x5bed4 <XhandNode::XhandNode()+0x2934>
   5abc0:      	ldr	x0, [sp, #24]
   5abc4:      	ldr	x0, [x0, #8]
   5abc8:      	cbz	x0, 0x5bed4 <XhandNode::XhandNode()+0x2934>
   5abcc:      	mov	x0, #8
   5abd0:      	bl	0x18560 <$x+0x210>    ; operator new(unsigned long)@GLIBCXX_3.4
   5abd4:      	mov	x22, x0
   5abd8:      	strb	wzr, [x0, #4]
   5abdc:      	ldr	x0, [sp, #408]
   5abe0:      	mov	w2, #-1
   5abe4:      	str	w2, [x22]
   5abe8:      	mov	w1, #2306
   5abec:      	movk	w1, #8, lsl #16
   5abf0:      	bl	0x18910 <$x+0x5c0>    ; open@GLIBC_2.17
   5abf4:      	str	w0, [x22]
   5abf8:      	tbnz	w0, #31, 0x5bf1c <XhandNode::XhandNode()+0x297c>
   5abfc:      	mov	w1, #6
   5ac00:      	bl	0x193f0 <$x+0x10a0>    ; flock@GLIBC_2.17
   5ac04:      	cbnz	w0, 0x5b4b8 <XhandNode::XhandNode()+0x1f18>
   5ac08:      	ldr	x23, [x19, #1208]
   5ac0c:      	str	x22, [x19, #1208]
   5ac10:      	cbz	x23, 0x5ac34 <XhandNode::XhandNode()+0x1694>
   5ac14:      	ldr	w0, [x23]
   5ac18:      	tbnz	w0, #31, 0x5ac28 <XhandNode::XhandNode()+0x1688>
   5ac1c:      	ldrb	w1, [x23, #4]
   5ac20:      	cbnz	w1, 0x5b428 <XhandNode::XhandNode()+0x1e88>
   5ac24:      	bl	0x18db0 <$x+0xa60>    ; close@GLIBC_2.17
   5ac28:      	mov	x0, x23
   5ac2c:      	mov	x1, #8
   5ac30:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5ac34:      	mov	x0, #200
   5ac38:      	bl	0x18560 <$x+0x210>    ; operator new(unsigned long)@GLIBCXX_3.4
   5ac3c:      	mov	x22, x0
   5ac40:      	bl	0x18ce0 <$x+0x990>    ; xhand_control::XHandControl::XHandControl()
   5ac44:      	ldr	x23, [x19, #1216]
   5ac48:      	str	x22, [x19, #1216]
   5ac4c:      	cbz	x23, 0x5ac68 <XhandNode::XhandNode()+0x16c8>
   5ac50:      	mov	x0, x23
   5ac54:      	bl	0x18e10 <$x+0xac0>    ; xhand_control::XHandControl::~XHandControl()
   5ac58:      	mov	x0, x23
   5ac5c:      	mov	x1, #200
   5ac60:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5ac64:      	ldr	x22, [x19, #1216]
   5ac68:      	add	x23, sp, #536
   5ac6c:      	ldr	x1, [sp, #40]
   5ac70:      	mov	w2, #50880
   5ac74:      	mov	x0, x22
   5ac78:      	mov	x8, x23
   5ac7c:      	movk	w2, #45, lsl #16
   5ac80:      	bl	0x18f20 <$x+0xbd0>    ; xhand_control::XHandControl::open_serial(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, unsigned int)
   5ac84:      	ldr	w0, [sp, #536]
   5ac88:      	cbnz	w0, 0x5bd44 <XhandNode::XhandNode()+0x27a4>
   5ac8c:      	ldr	x22, [x19, #1208]
   5ac90:      	mov	x1, #21516
   5ac94:      	ldr	w0, [x22]
   5ac98:      	bl	0x19250 <$x+0xf00>    ; ioctl@GLIBC_2.17
   5ac9c:      	cbnz	w0, 0x5bd70 <XhandNode::XhandNode()+0x27d0>
   5aca0:      	ldr	x0, [x19, #1216]
   5aca4:      	mov	w1, #1
   5aca8:      	strb	w1, [x22, #4]
   5acac:      	mov	x8, x24
   5acb0:      	bl	0x19450 <$x+0x1100>    ; xhand_control::XHandControl::list_hands_id()
   5acb4:      	ldp	x1, x0, [sp, #320]
   5acb8:      	sub	x0, x0, x1
   5acbc:      	cmp	x0, #1
   5acc0:      	b.ne	0x5b968 <XhandNode::XhandNode()+0x23c8>
   5acc4:      	ldrb	w1, [x1]
   5acc8:      	ldrb	w0, [x19, #992]
   5accc:      	cmp	w1, w0
   5acd0:      	b.ne	0x5b968 <XhandNode::XhandNode()+0x23c8>
   5acd4:      	ldr	x0, [x19, #1216]
   5acd8:      	add	x22, sp, #704
   5acdc:      	mov	x8, x22
   5ace0:      	bl	0x18510 <$x+0x1c0>    ; xhand_control::XHandControl::get_hand_type[abi:cxx11](unsigned char)
   5ace4:      	ldrb	w1, [x19, #992]
   5ace8:      	mov	x8, x27
   5acec:      	ldr	x0, [x19, #1216]
   5acf0:      	bl	0x18cf0 <$x+0x9a0>    ; xhand_control::XHandControl::get_serial_number[abi:cxx11](unsigned char)
   5acf4:      	ldr	w0, [sp, #704]
   5acf8:      	cbnz	w0, 0x5ad60 <XhandNode::XhandNode()+0x17c0>
   5acfc:      	ldr	x0, [sp, #880]
   5ad00:      	cmp	x0, #1
   5ad04:      	b.ne	0x5ad60 <XhandNode::XhandNode()+0x17c0>
   5ad08:      	ldr	x0, [sp, #872]
   5ad0c:      	ldrb	w0, [x0]
   5ad10:      	bl	0x19410 <$x+0x10c0>    ; toupper@GLIBC_2.17
   5ad14:      	mov	w24, w0
   5ad18:      	adrp	x0, 0x62000 <XhandNode::XhandNode()+0x1798>
   5ad1c:      	add	x1, x0, #3728    ; 0x62e90 "left"
   5ad20:      	ldr	x0, [sp, #8]
   5ad24:      	bl	0x18f30 <$x+0xbe0>    ; std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::compare(char const*) const@GLIBCXX_3.4.21
   5ad28:      	cmp	w0, #0
   5ad2c:      	mov	w1, #76
   5ad30:      	mov	w0, #82
   5ad34:      	csel	w1, w1, w0, eq
   5ad38:      	cmp	w24, w1
   5ad3c:      	b.ne	0x5ad60 <XhandNode::XhandNode()+0x17c0>
   5ad40:      	ldr	w0, [sp, #904]
   5ad44:      	cbnz	w0, 0x5ad60 <XhandNode::XhandNode()+0x17c0>
   5ad48:      	ldr	x3, [x19, #936]
   5ad4c:      	ldr	x2, [sp, #1080]
   5ad50:      	ldr	x1, [x19, #928]
   5ad54:      	ldr	x0, [sp, #1072]
   5ad58:      	cmp	x2, x3
   5ad5c:      	b.eq	0x5af84 <XhandNode::XhandNode()+0x19e4>
   5ad60:      	mov	x0, #16
   5ad64:      	bl	0x187f0 <$x+0x4a0>    ; __cxa_allocate_exception@CXXABI_1.3
   5ad68:      	adrp	x1, 0x63000 <XhandNode::XhandNode()+0x17ec>
   5ad6c:      	mov	x20, x0
   5ad70:      	add	x1, x1, #800    ; 0x63320 "Hand side/serial mismatch; refusing commands"
   5ad74:      	bl	0x18650 <$x+0x300>    ; std::runtime_error::runtime_error(char const*)@GLIBCXX_3.4.21
   5ad78:      	adrp	x2, 0x8d000 <XhandNode::XhandNode()+0x18a4>
   5ad7c:      	adrp	x1, 0x8d000 <XhandNode::XhandNode()+0x18a8>
   5ad80:      	mov	x0, x20
   5ad84:      	ldr	x2, [x2, #4000]
   5ad88:      	ldr	x1, [x1, #4032]
   5ad8c:      	bl	0x18a90 <$x+0x740>    ; __cxa_throw@CXXABI_1.3
   5ad90:      	fdiv	d0, d16, d0
   5ad94:      	fcmpe	d1, d0
   5ad98:      	b.gt	0x5af1c <XhandNode::XhandNode()+0x197c>
   5ad9c:      	str	d1, [x23, #560]
   5ada0:      	ldr	d0, [x1, #8]
   5ada4:      	adrp	x0, 0x6a000 <XhandNode::XhandNode()+0x1844>
   5ada8:      	ldr	d2, [x23, #8]
   5adac:      	ldr	d1, [x0, #1584]
   5adb0:      	fabd	d0, d0, d2
   5adb4:      	fmul	d0, d0, d1
   5adb8:      	fcmpe	d0, #0.0
   5adbc:      	b.gt	0x5adc4 <XhandNode::XhandNode()+0x1824>
   5adc0:      	b	0x5a350 <XhandNode::XhandNode()+0xdb0>
   5adc4:      	fdiv	d0, d16, d0
   5adc8:      	ldr	d1, [x23, #560]
   5adcc:      	fcmpe	d1, d0
   5add0:      	b.gt	0x5b394 <XhandNode::XhandNode()+0x1df4>
   5add4:      	str	d1, [x23, #560]
   5add8:      	ldr	d0, [x1, #16]
   5addc:      	adrp	x0, 0x6a000 <XhandNode::XhandNode()+0x187c>
   5ade0:      	ldr	d2, [x23, #16]
   5ade4:      	ldr	d1, [x0, #1584]
   5ade8:      	fabd	d0, d0, d2
   5adec:      	fmul	d0, d0, d1
   5adf0:      	fcmpe	d0, #0.0
   5adf4:      	b.gt	0x5adfc <XhandNode::XhandNode()+0x185c>
   5adf8:      	b	0x5a370 <XhandNode::XhandNode()+0xdd0>
   5adfc:      	fdiv	d0, d16, d0
   5ae00:      	ldr	d1, [x23, #560]
   5ae04:      	fcmpe	d1, d0
   5ae08:      	b.gt	0x5b3a0 <XhandNode::XhandNode()+0x1e00>
   5ae0c:      	str	d1, [x23, #560]
   5ae10:      	ldr	d0, [x1, #24]
   5ae14:      	ldr	d1, [x23, #24]
   5ae18:      	fabd	d0, d0, d1
   5ae1c:      	fcmpe	d0, #0.0
   5ae20:      	b.gt	0x5ae28 <XhandNode::XhandNode()+0x1888>
   5ae24:      	b	0x5a388 <XhandNode::XhandNode()+0xde8>
   5ae28:      	fdiv	d0, d16, d0
   5ae2c:      	ldr	d1, [x23, #560]
   5ae30:      	fcmpe	d1, d0
   5ae34:      	b.gt	0x5b3ac <XhandNode::XhandNode()+0x1e0c>
   5ae38:      	str	d1, [x23, #560]
   5ae3c:      	ldr	d0, [x1, #32]
   5ae40:      	ldr	d1, [x23, #32]
   5ae44:      	fabd	d0, d0, d1
   5ae48:      	fcmpe	d0, #0.0
   5ae4c:      	b.gt	0x5ae54 <XhandNode::XhandNode()+0x18b4>
   5ae50:      	b	0x5a39c <XhandNode::XhandNode()+0xdfc>
   5ae54:      	fdiv	d0, d16, d0
   5ae58:      	ldr	d1, [x23, #560]
   5ae5c:      	fcmpe	d1, d0
   5ae60:      	b.gt	0x5b3c8 <XhandNode::XhandNode()+0x1e28>
   5ae64:      	str	d1, [x23, #560]
   5ae68:      	ldr	d0, [x1, #40]
   5ae6c:      	ldr	d1, [x23, #40]
   5ae70:      	fabd	d0, d0, d1
   5ae74:      	fcmpe	d0, #0.0
   5ae78:      	b.gt	0x5ae80 <XhandNode::XhandNode()+0x18e0>
   5ae7c:      	b	0x5a3b0 <XhandNode::XhandNode()+0xe10>
   5ae80:      	fdiv	d0, d16, d0
   5ae84:      	ldr	d1, [x23, #560]
   5ae88:      	fcmpe	d1, d0
   5ae8c:      	b.gt	0x5b3d4 <XhandNode::XhandNode()+0x1e34>
   5ae90:      	str	d1, [x23, #560]
   5ae94:      	ldr	d0, [x1, #48]
   5ae98:      	ldr	d1, [x23, #48]
   5ae9c:      	fabd	d0, d0, d1
   5aea0:      	fcmpe	d0, #0.0
   5aea4:      	b.gt	0x5aeac <XhandNode::XhandNode()+0x190c>
   5aea8:      	b	0x5a3c4 <XhandNode::XhandNode()+0xe24>
   5aeac:      	fdiv	d0, d16, d0
   5aeb0:      	ldr	d1, [x23, #560]
   5aeb4:      	fcmpe	d1, d0
   5aeb8:      	b.gt	0x5b3e0 <XhandNode::XhandNode()+0x1e40>
   5aebc:      	str	d1, [x23, #560]
   5aec0:      	ldr	d0, [x1, #56]
   5aec4:      	ldr	d1, [x23, #56]
   5aec8:      	fabd	d0, d0, d1
   5aecc:      	fcmpe	d0, #0.0
   5aed0:      	b.gt	0x5aed8 <XhandNode::XhandNode()+0x1938>
   5aed4:      	b	0x5a3d8 <XhandNode::XhandNode()+0xe38>
   5aed8:      	fdiv	d0, d16, d0
   5aedc:      	ldr	d1, [x23, #560]
   5aee0:      	fcmpe	d1, d0
   5aee4:      	b.gt	0x5b3ec <XhandNode::XhandNode()+0x1e4c>
   5aee8:      	str	d1, [x23, #560]
   5aeec:      	b	0x5a3d8 <XhandNode::XhandNode()+0xe38>
   5aef0:      	fdiv	d0, d16, d0
   5aef4:      	ldr	d1, [x23, #560]
   5aef8:      	fcmpe	d1, d0
   5aefc:      	b.gt	0x5b404 <XhandNode::XhandNode()+0x1e64>
   5af00:      	str	d1, [x23, #560]
   5af04:      	ldr	d0, [x1, #80]
   5af08:      	ldr	d1, [x23, #80]
   5af0c:      	fabd	d0, d0, d1
   5af10:      	fcmpe	d0, #0.0
   5af14:      	b.gt	0x5af28 <XhandNode::XhandNode()+0x1988>
   5af18:      	b	0x5a414 <XhandNode::XhandNode()+0xe74>
   5af1c:      	fmov	d1, d0
   5af20:      	str	d1, [x23, #560]
   5af24:      	b	0x5ada0 <XhandNode::XhandNode()+0x1800>
   5af28:      	fdiv	d0, d16, d0
   5af2c:      	ldr	d1, [x23, #560]
   5af30:      	fcmpe	d1, d0
   5af34:      	b.gt	0x5b410 <XhandNode::XhandNode()+0x1e70>
   5af38:      	str	d1, [x23, #560]
   5af3c:      	ldr	d0, [x1, #88]
   5af40:      	ldr	d1, [x23, #88]
   5af44:      	fabd	d0, d0, d1
   5af48:      	fcmpe	d0, #0.0
   5af4c:      	b.gt	0x5af54 <XhandNode::XhandNode()+0x19b4>
   5af50:      	b	0x5a428 <XhandNode::XhandNode()+0xe88>
   5af54:      	fdiv	d16, d16, d0
   5af58:      	ldr	d0, [x23, #560]
   5af5c:      	fcmpe	d0, d16
   5af60:      	b.gt	0x5b41c <XhandNode::XhandNode()+0x1e7c>
   5af64:      	str	d0, [x23, #560]
   5af68:      	b	0x5a428 <XhandNode::XhandNode()+0xe88>
   5af6c:      	fdiv	d0, d16, d0
   5af70:      	ldr	d1, [x23, #560]
   5af74:      	fcmpe	d1, d0
   5af78:      	b.gt	0x5b3f8 <XhandNode::XhandNode()+0x1e58>
   5af7c:      	str	d1, [x23, #560]
   5af80:      	b	0x5a3ec <XhandNode::XhandNode()+0xe4c>
   5af84:      	cbz	x2, 0x5af90 <XhandNode::XhandNode()+0x19f0>
   5af88:      	bl	0x19390 <$x+0x1040>    ; memcmp@GLIBC_2.17
   5af8c:      	cbnz	w0, 0x5ad60 <XhandNode::XhandNode()+0x17c0>
   5af90:      	ldrb	w0, [x19, #994]
   5af94:      	cbnz	w0, 0x5b37c <XhandNode::XhandNode()+0x1ddc>
   5af98:      	adrp	x3, 0x62000 <XhandNode::XhandNode()+0x1a18>
   5af9c:      	add	x3, x3, #3600    ; 0x62e10 "legacy read-only configuration"
   5afa0:      	mov	x4, #30
   5afa4:      	ldr	x0, [sp, #56]
   5afa8:      	mov	x1, #0
   5afac:      	ldr	x2, [x0, #8]
   5afb0:      	bl	0x18950 <$x+0x600>    ; std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_replace(unsigned long, unsigned long, char const*, unsigned long)@GLIBCXX_3.4.21
   5afb4:      	adrp	x0, 0x8d000 <XhandNode::XhandNode()+0x1ae0>
   5afb8:      	ldr	x0, [x0, #4064]
   5afbc:      	ldrb	w0, [x0]
   5afc0:      	cbz	w0, 0x5b43c <XhandNode::XhandNode()+0x1e9c>
   5afc4:      	mov	x8, x26
   5afc8:      	mov	x0, x19
   5afcc:      	bl	0x19230 <$x+0xee0>    ; rclcpp::Node::get_logger() const
   5afd0:      	ldr	x0, [sp, #256]
   5afd4:      	cbz	x0, 0x5afdc <XhandNode::XhandNode()+0x1a3c>
   5afd8:      	ldr	x0, [x0]
   5afdc:      	mov	w1, #20
   5afe0:      	bl	0x193c0 <$x+0x1070>    ; rcutils_logging_logger_is_enabled_for
   5afe4:      	ldr	x1, [sp, #264]
   5afe8:      	and	w21, w0, #0xff
   5afec:      	cbz	x1, 0x5aff8 <XhandNode::XhandNode()+0x1a58>
   5aff0:      	mov	x0, x1
   5aff4:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5aff8:      	cbz	w21, 0x5b074 <XhandNode::XhandNode()+0x1ad4>
   5affc:      	mov	x8, x26
   5b000:      	mov	x0, x19
   5b004:      	bl	0x19230 <$x+0xee0>    ; rclcpp::Node::get_logger() const
   5b008:      	ldr	x21, [sp, #256]
   5b00c:      	cbz	x21, 0x5b014 <XhandNode::XhandNode()+0x1a74>
   5b010:      	ldr	x21, [x21]
   5b014:      	mov	x8, x20
   5b018:      	ldr	x0, [x19, #1216]
   5b01c:      	bl	0x183e0 <$x+0x90>    ; xhand_control::XHandControl::get_sdk_version[abi:cxx11]() const
   5b020:      	ldrb	w6, [x19, #992]
   5b024:      	adrp	x3, 0x63000 <XhandNode::XhandNode()+0x1aa4>
   5b028:      	ldr	x5, [x19, #896]
   5b02c:      	adrp	x0, 0x8e000 <XhandNode::XhandNode()+0x1b58>
   5b030:      	ldr	x7, [x19, #928]
   5b034:      	mov	x2, x21
   5b038:      	ldr	x4, [sp, #2560]
   5b03c:      	add	x3, x3, #960    ; 0x633c0 "SDK=%s side=%s ID=%u serial=%s; NO startup motion"
   5b040:      	add	x0, x0, #640    ; 0x8e280 .data
   5b044:      	mov	w1, #20
   5b048:      	bl	0x187b0 <$x+0x460>    ; rcutils_log
   5b04c:      	ldr	x1, [sp]
   5b050:      	ldr	x0, [sp, #2560]
   5b054:      	cmp	x0, x1
   5b058:      	b.eq	0x5b068 <XhandNode::XhandNode()+0x1ac8>
   5b05c:      	ldr	x1, [sp, #2576]
   5b060:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5b064:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5b068:      	ldr	x0, [sp, #264]
   5b06c:      	cbz	x0, 0x5b074 <XhandNode::XhandNode()+0x1ad4>
   5b070:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5b074:      	ldr	d0, [x19, #1000]
   5b078:      	fmov	d8, #1.00000000
   5b07c:      	add	x1, sp, #248
   5b080:      	add	x0, sp, #264
   5b084:      	stp	xzr, xzr, [sp, #240]
   5b088:      	fdiv	d8, d8, d0
   5b08c:      	str	xzr, [sp, #256]
   5b090:      	bl	0x30c20 <std::__shared_count<(__gnu_cxx::_Lock_policy)2>::__shared_count(std::__shared_count<(__gnu_cxx::_Lock_policy)2> const&)>
   5b094:      	fmov	d0, d8
   5b098:      	ldr	x2, [x19, #24]
   5b09c:      	mov	x1, x26
   5b0a0:      	ldr	x3, [x19, #72]
   5b0a4:      	add	x8, sp, #224
   5b0a8:      	mov	x0, x19
   5b0ac:      	bl	0x3bed0 <rclcpp::WallTimer<XhandNode::XhandNode()::'lambda2'(), nullptr>::SharedPtr rclcpp::create_wall_timer<double, std::ratio<1l, 1l>, XhandNode::XhandNode()::'lambda2'()>(std::chrono::duration<double, std::ratio<1l, 1l> >, XhandNode::XhandNode()::'lambda2'(), std::shared_ptr<rclcpp::CallbackGroup>, rclcpp::node_interfaces::NodeBaseInterface*, rclcpp::node_interfaces::NodeTimersInterface*)>
   5b0b0:      	ldr	x0, [sp, #264]
   5b0b4:      	cbz	x0, 0x5b0bc <XhandNode::XhandNode()+0x1b1c>
   5b0b8:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5b0bc:      	ldr	x1, [sp, #16]
   5b0c0:      	ldr	q0, [sp, #224]
   5b0c4:      	stp	xzr, xzr, [sp, #224]
   5b0c8:      	ldr	x0, [x19, #1328]
   5b0cc:      	stur	q0, [x1, #-216]
   5b0d0:      	cbz	x0, 0x5b0e4 <XhandNode::XhandNode()+0x1b44>
   5b0d4:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5b0d8:      	ldr	x0, [sp, #232]
   5b0dc:      	cbz	x0, 0x5b0e4 <XhandNode::XhandNode()+0x1b44>
   5b0e0:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5b0e4:      	ldr	x0, [sp, #248]
   5b0e8:      	cbz	x0, 0x5b0f0 <XhandNode::XhandNode()+0x1b50>
   5b0ec:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5b0f0:      	ldr	x0, [sp, #1072]
   5b0f4:      	add	x1, sp, #1088
   5b0f8:      	cmp	x0, x1
   5b0fc:      	b.eq	0x5b10c <XhandNode::XhandNode()+0x1b6c>
   5b100:      	ldr	x1, [sp, #1088]
   5b104:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5b108:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5b10c:      	ldr	x0, [sp, #1040]
   5b110:      	add	x1, sp, #1056
   5b114:      	cmp	x0, x1
   5b118:      	b.eq	0x5b128 <XhandNode::XhandNode()+0x1b88>
   5b11c:      	ldr	x1, [sp, #1056]
   5b120:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5b124:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5b128:      	ldr	x0, [sp, #1008]
   5b12c:      	add	x1, sp, #1024
   5b130:      	cmp	x0, x1
   5b134:      	b.eq	0x5b144 <XhandNode::XhandNode()+0x1ba4>
   5b138:      	ldr	x1, [sp, #1024]
   5b13c:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5b140:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5b144:      	ldr	x0, [sp, #976]
   5b148:      	add	x1, sp, #992
   5b14c:      	cmp	x0, x1
   5b150:      	b.eq	0x5b160 <XhandNode::XhandNode()+0x1bc0>
   5b154:      	ldr	x1, [sp, #992]
   5b158:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5b15c:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5b160:      	ldr	x0, [sp, #944]
   5b164:      	add	x1, sp, #960
   5b168:      	cmp	x0, x1
   5b16c:      	b.eq	0x5b17c <XhandNode::XhandNode()+0x1bdc>
   5b170:      	ldr	x1, [sp, #960]
   5b174:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5b178:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5b17c:      	ldr	x0, [sp, #912]
   5b180:      	add	x1, sp, #928
   5b184:      	cmp	x0, x1
   5b188:      	b.eq	0x5b198 <XhandNode::XhandNode()+0x1bf8>
   5b18c:      	ldr	x1, [sp, #928]
   5b190:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5b194:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5b198:      	ldr	x0, [sp, #872]
   5b19c:      	add	x1, sp, #888
   5b1a0:      	cmp	x0, x1
   5b1a4:      	b.eq	0x5b1b4 <XhandNode::XhandNode()+0x1c14>
   5b1a8:      	ldr	x1, [sp, #888]
   5b1ac:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5b1b0:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5b1b4:      	ldr	x0, [sp, #840]
   5b1b8:      	add	x1, sp, #856
   5b1bc:      	cmp	x0, x1
   5b1c0:      	b.eq	0x5b1d0 <XhandNode::XhandNode()+0x1c30>
   5b1c4:      	ldr	x1, [sp, #856]
   5b1c8:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5b1cc:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5b1d0:      	ldr	x0, [sp, #808]
   5b1d4:      	add	x1, sp, #824
   5b1d8:      	cmp	x0, x1
   5b1dc:      	b.eq	0x5b1ec <XhandNode::XhandNode()+0x1c4c>
   5b1e0:      	ldr	x1, [sp, #824]
   5b1e4:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5b1e8:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5b1ec:      	ldr	x0, [sp, #776]
   5b1f0:      	add	x1, sp, #792
   5b1f4:      	cmp	x0, x1
   5b1f8:      	b.eq	0x5b208 <XhandNode::XhandNode()+0x1c68>
   5b1fc:      	ldr	x1, [sp, #792]
   5b200:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5b204:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5b208:      	ldr	x0, [sp, #744]
   5b20c:      	add	x1, sp, #760
   5b210:      	cmp	x0, x1
   5b214:      	b.eq	0x5b224 <XhandNode::XhandNode()+0x1c84>
   5b218:      	ldr	x1, [sp, #760]
   5b21c:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5b220:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5b224:      	ldr	x0, [sp, #712]
   5b228:      	add	x1, sp, #728
   5b22c:      	cmp	x0, x1
   5b230:      	b.eq	0x5b240 <XhandNode::XhandNode()+0x1ca0>
   5b234:      	ldr	x1, [sp, #728]
   5b238:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5b23c:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5b240:      	ldr	x0, [sp, #320]
   5b244:      	cbz	x0, 0x5b254 <XhandNode::XhandNode()+0x1cb4>
   5b248:      	ldr	x1, [sp, #336]
   5b24c:      	sub	x1, x1, x0
   5b250:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5b254:      	ldr	x0, [sp, #672]
   5b258:      	add	x1, sp, #688
   5b25c:      	cmp	x0, x1
   5b260:      	b.eq	0x5b270 <XhandNode::XhandNode()+0x1cd0>
   5b264:      	ldr	x1, [sp, #688]
   5b268:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5b26c:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5b270:      	ldr	x0, [sp, #640]
   5b274:      	add	x1, sp, #656
   5b278:      	cmp	x0, x1
   5b27c:      	b.eq	0x5b28c <XhandNode::XhandNode()+0x1cec>
   5b280:      	ldr	x1, [sp, #656]
   5b284:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5b288:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5b28c:      	ldr	x0, [sp, #608]
   5b290:      	add	x1, sp, #624
   5b294:      	cmp	x0, x1
   5b298:      	b.eq	0x5b2a8 <XhandNode::XhandNode()+0x1d08>
   5b29c:      	ldr	x1, [sp, #624]
   5b2a0:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5b2a4:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5b2a8:      	ldr	x0, [sp, #576]
   5b2ac:      	add	x1, sp, #592
   5b2b0:      	cmp	x0, x1
   5b2b4:      	b.eq	0x5b2c4 <XhandNode::XhandNode()+0x1d24>
   5b2b8:      	ldr	x1, [sp, #592]
   5b2bc:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5b2c0:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5b2c4:      	ldr	x0, [sp, #544]
   5b2c8:      	add	x1, sp, #560
   5b2cc:      	cmp	x0, x1
   5b2d0:      	b.eq	0x5b2e0 <XhandNode::XhandNode()+0x1d40>
   5b2d4:      	ldr	x1, [sp, #560]
   5b2d8:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5b2dc:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5b2e0:      	ldr	x0, [sp, #472]
   5b2e4:      	add	x1, sp, #488
   5b2e8:      	cmp	x0, x1
   5b2ec:      	b.eq	0x5b2fc <XhandNode::XhandNode()+0x1d5c>
   5b2f0:      	ldr	x1, [sp, #488]
   5b2f4:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5b2f8:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5b2fc:      	ldr	x0, [sp, #440]
   5b300:      	add	x1, sp, #456
   5b304:      	cmp	x0, x1
   5b308:      	b.eq	0x5b318 <XhandNode::XhandNode()+0x1d78>
   5b30c:      	ldr	x1, [sp, #456]
   5b310:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5b314:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5b318:      	ldr	x0, [sp, #408]
   5b31c:      	add	x1, sp, #424
   5b320:      	cmp	x0, x1
   5b324:      	b.eq	0x5b334 <XhandNode::XhandNode()+0x1d94>
   5b328:      	ldr	x1, [sp, #424]
   5b32c:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5b330:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5b334:      	adrp	x0, 0x8d000 <XhandNode::XhandNode()+0x1e5c>
   5b338:      	ldr	x0, [x0, #4048]
   5b33c:      	ldr	x2, [sp, #3592]
   5b340:      	ldr	x1, [x0]
   5b344:      	subs	x2, x2, x1
   5b348:      	mov	x1, #0
   5b34c:      	b.ne	0x5b4f8 <XhandNode::XhandNode()+0x1f58>
   5b350:      	add	sp, sp, #3600
   5b354:      	ldp	x19, x20, [sp, #16]
   5b358:      	ldp	x21, x22, [sp, #32]
   5b35c:      	ldp	x23, x24, [sp, #48]
   5b360:      	ldp	x25, x26, [sp, #64]
   5b364:      	ldp	x27, x28, [sp, #80]
   5b368:      	ldp	d8, d9, [sp, #96]
   5b36c:      	ldp	d10, d11, [sp, #112]
   5b370:      	ldr	d12, [sp, #128]
   5b374:      	ldp	x29, x30, [sp], #144
   5b378:      	ret
   5b37c:      	ldrb	w0, [x19, #993]
   5b380:      	cbz	w0, 0x5b3b8 <XhandNode::XhandNode()+0x1e18>
   5b384:      	adrp	x3, 0x62000 <XhandNode::XhandNode()+0x1e00>
   5b388:      	mov	x4, #66
   5b38c:      	add	x3, x3, #3632    ; 0x62e30 "waiting for three healthy feedback samples before automatic enable"
   5b390:      	b	0x5afa4 <XhandNode::XhandNode()+0x1a04>
   5b394:      	fmov	d1, d0
   5b398:      	str	d1, [x23, #560]
   5b39c:      	b	0x5add8 <XhandNode::XhandNode()+0x1838>
   5b3a0:      	fmov	d1, d0
   5b3a4:      	str	d1, [x23, #560]
   5b3a8:      	b	0x5ae10 <XhandNode::XhandNode()+0x1870>
   5b3ac:      	fmov	d1, d0
   5b3b0:      	str	d1, [x23, #560]
   5b3b4:      	b	0x5ae3c <XhandNode::XhandNode()+0x189c>
   5b3b8:      	adrp	x3, 0x62000 <XhandNode::XhandNode()+0x1e34>
   5b3bc:      	mov	x4, #37
   5b3c0:      	add	x3, x3, #3560    ; 0x62de8 "manual mode; explicit enable required"
   5b3c4:      	b	0x5afa4 <XhandNode::XhandNode()+0x1a04>
   5b3c8:      	fmov	d1, d0
   5b3cc:      	str	d1, [x23, #560]
   5b3d0:      	b	0x5ae68 <XhandNode::XhandNode()+0x18c8>
   5b3d4:      	fmov	d1, d0
   5b3d8:      	str	d1, [x23, #560]
   5b3dc:      	b	0x5ae94 <XhandNode::XhandNode()+0x18f4>
   5b3e0:      	fmov	d1, d0
   5b3e4:      	str	d1, [x23, #560]
   5b3e8:      	b	0x5aec0 <XhandNode::XhandNode()+0x1920>
   5b3ec:      	fmov	d1, d0
   5b3f0:      	str	d1, [x23, #560]
   5b3f4:      	b	0x5a3d8 <XhandNode::XhandNode()+0xe38>
   5b3f8:      	fmov	d1, d0
   5b3fc:      	str	d1, [x23, #560]
   5b400:      	b	0x5a3ec <XhandNode::XhandNode()+0xe4c>
   5b404:      	fmov	d1, d0
   5b408:      	str	d1, [x23, #560]
   5b40c:      	b	0x5af04 <XhandNode::XhandNode()+0x1964>
   5b410:      	fmov	d1, d0
   5b414:      	str	d1, [x23, #560]
   5b418:      	b	0x5af3c <XhandNode::XhandNode()+0x199c>
   5b41c:      	fmov	d0, d16
   5b420:      	str	d0, [x23, #560]
   5b424:      	b	0x5a428 <XhandNode::XhandNode()+0xe88>
   5b428:      	mov	x1, #21517
   5b42c:      	bl	0x19250 <$x+0xf00>    ; ioctl@GLIBC_2.17
   5b430:      	ldr	w0, [x23]
   5b434:      	bl	0x18db0 <$x+0xa60>    ; close@GLIBC_2.17
   5b438:      	b	0x5ac28 <XhandNode::XhandNode()+0x1688>
   5b43c:      	bl	0x19160 <$x+0xe10>    ; rcutils_logging_initialize
   5b440:      	cbz	w0, 0x5afc4 <XhandNode::XhandNode()+0x1a24>
   5b444:      	adrp	x24, 0x8d000 <XhandNode::XhandNode()+0x1f6c>
   5b448:      	adrp	x0, 0x63000 <XhandNode::XhandNode()+0x1ec8>
   5b44c:      	mov	x2, #104
   5b450:      	add	x0, x0, #848    ; 0x63350 "[rcutils|/src/Apex_Tools/native_ws/src/xhand_driver/src/xhand_node.cpp:147] error initializing logging: "
   5b454:      	ldr	x3, [x24, #3880]
   5b458:      	mov	x1, #1
   5b45c:      	ldr	x3, [x3]
   5b460:      	bl	0x18ab0 <$x+0x760>    ; fwrite@GLIBC_2.17
   5b464:      	mov	x8, x21
   5b468:      	bl	0x19470 <$x+0x1120>    ; rcutils_get_error_string
   5b46c:      	mov	x8, x20
   5b470:      	bl	0x19470 <$x+0x1120>    ; rcutils_get_error_string
   5b474:      	mov	x0, x20
   5b478:      	bl	0x190a0 <$x+0xd50>    ; strlen@GLIBC_2.17
   5b47c:      	ldr	x3, [x24, #3880]
   5b480:      	mov	x2, x0
   5b484:      	mov	x1, #1
   5b488:      	mov	x0, x21
   5b48c:      	ldr	x3, [x3]
   5b490:      	bl	0x18ab0 <$x+0x760>    ; fwrite@GLIBC_2.17
   5b494:      	ldr	x24, [x24, #3880]
   5b498:      	adrp	x0, 0x61000 <XhandNode::XhandNode()+0x1f10>
   5b49c:      	mov	x2, #1
   5b4a0:      	add	x0, x0, #4024    ; 0x61fb8 .rodata
   5b4a4:      	mov	x1, x2
   5b4a8:      	ldr	x3, [x24]
   5b4ac:      	bl	0x18ab0 <$x+0x760>    ; fwrite@GLIBC_2.17
   5b4b0:      	bl	0x18520 <$x+0x1d0>    ; rcutils_reset_error
   5b4b4:      	b	0x5afc4 <XhandNode::XhandNode()+0x1a24>
   5b4b8:      	ldr	w0, [x22]
   5b4bc:      	bl	0x18db0 <$x+0xa60>    ; close@GLIBC_2.17
   5b4c0:      	mov	w1, #-1
   5b4c4:      	str	w1, [x22]
   5b4c8:      	mov	x0, #16
   5b4cc:      	bl	0x187f0 <$x+0x4a0>    ; __cxa_allocate_exception@CXXABI_1.3
   5b4d0:      	mov	x20, x0
   5b4d4:      	adrp	x1, 0x63000 <XhandNode::XhandNode()+0x1f54>
   5b4d8:      	add	x1, x1, #576    ; 0x63240 "Serial port locked by another Apex XHAND process"
   5b4dc:      	bl	0x18650 <$x+0x300>    ; std::runtime_error::runtime_error(char const*)@GLIBCXX_3.4.21
   5b4e0:      	adrp	x2, 0x8d000 <XhandNode::XhandNode()+0x2008>
   5b4e4:      	adrp	x1, 0x8d000 <XhandNode::XhandNode()+0x200c>
   5b4e8:      	mov	x0, x20
   5b4ec:      	ldr	x2, [x2, #4000]
   5b4f0:      	ldr	x1, [x1, #4032]
   5b4f4:      	bl	0x18a90 <$x+0x740>    ; __cxa_throw@CXXABI_1.3
   5b4f8:      	bl	0x192d0 <$x+0xf80>    ; __stack_chk_fail@GLIBC_2.17
   5b4fc:      	mov	x1, x0
   5b500:      	mov	x0, x20
   5b504:      	mov	x20, x1
   5b508:      	bl	0x18ed0 <$x+0xb80>    ; __cxa_free_exception@CXXABI_1.3
   5b50c:      	mov	x0, x22
   5b510:      	mov	x1, #8
   5b514:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5b518:      	ldr	x0, [sp, #472]
   5b51c:      	add	x1, sp, #488
   5b520:      	cmp	x0, x1
   5b524:      	b.eq	0x5b534 <XhandNode::XhandNode()+0x1f94>
   5b528:      	ldr	x1, [sp, #488]
   5b52c:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5b530:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5b534:      	ldr	x0, [sp, #440]
   5b538:      	add	x1, sp, #456
   5b53c:      	cmp	x0, x1
   5b540:      	b.eq	0x5b5ec <XhandNode::XhandNode()+0x204c>
   5b544:      	ldr	x1, [sp, #456]
   5b548:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5b54c:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5b550:      	b	0x5b5ec <XhandNode::XhandNode()+0x204c>
   5b554:      	mov	x0, #16
   5b558:      	bl	0x187f0 <$x+0x4a0>    ; __cxa_allocate_exception@CXXABI_1.3
   5b55c:      	adrp	x1, 0x63000 <XhandNode::XhandNode()+0x1fdc>
   5b560:      	mov	x20, x0
   5b564:      	add	x1, x1, #208    ; 0x630d0 "Invalid grasp thresholds, speed or timeout"
   5b568:      	bl	0x185a0 <$x+0x250>    ; std::invalid_argument::invalid_argument(char const*)@GLIBCXX_3.4.21
   5b56c:      	adrp	x2, 0x8d000 <XhandNode::XhandNode()+0x2094>
   5b570:      	adrp	x1, 0x8d000 <XhandNode::XhandNode()+0x2098>
   5b574:      	mov	x0, x20
   5b578:      	ldr	x2, [x2, #3944]
   5b57c:      	ldr	x1, [x1, #3960]
   5b580:      	bl	0x18a90 <$x+0x740>    ; __cxa_throw@CXXABI_1.3
   5b584:      	mov	x0, #16
   5b588:      	bl	0x187f0 <$x+0x4a0>    ; __cxa_allocate_exception@CXXABI_1.3
   5b58c:      	adrp	x1, 0x62000 <XhandNode::XhandNode()+0x2008>
   5b590:      	mov	x21, x0
   5b594:      	add	x1, x1, #3984    ; 0x62f90 "Invalid gains or position-mode tor_max"
   5b598:      	bl	0x185a0 <$x+0x250>    ; std::invalid_argument::invalid_argument(char const*)@GLIBCXX_3.4.21
   5b59c:      	adrp	x2, 0x8d000 <XhandNode::XhandNode()+0x20c4>
   5b5a0:      	adrp	x1, 0x8d000 <XhandNode::XhandNode()+0x20c8>
   5b5a4:      	mov	x0, x21
   5b5a8:      	ldr	x2, [x2, #3944]
   5b5ac:      	ldr	x1, [x1, #3960]
   5b5b0:      	bl	0x18a90 <$x+0x740>    ; __cxa_throw@CXXABI_1.3
   5b5b4:      	mov	x1, x0
   5b5b8:      	mov	x0, x20
   5b5bc:      	mov	x20, x1
   5b5c0:      	bl	0x2d0c0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   5b5c4:      	ldr	x0, [sp, #1536]
   5b5c8:      	cmp	x0, x22
   5b5cc:      	b.eq	0x5b5ec <XhandNode::XhandNode()+0x204c>
   5b5d0:      	ldr	x1, [sp, #1552]
   5b5d4:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5b5d8:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5b5dc:      	b	0x5b5ec <XhandNode::XhandNode()+0x204c>
   5b5e0:      	mov	x20, x0
   5b5e4:      	mov	x0, x21
   5b5e8:      	bl	0x18ed0 <$x+0xb80>    ; __cxa_free_exception@CXXABI_1.3
   5b5ec:      	ldr	x0, [sp, #408]
   5b5f0:      	add	x1, sp, #424
   5b5f4:      	cmp	x0, x1
   5b5f8:      	b.eq	0x5b608 <XhandNode::XhandNode()+0x2068>
   5b5fc:      	ldr	x1, [sp, #424]
   5b600:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5b604:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5b608:      	ldr	x0, [x19, #1328]
   5b60c:      	cbz	x0, 0x5b614 <XhandNode::XhandNode()+0x2074>
   5b610:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5b614:      	ldr	x0, [x19, #1312]
   5b618:      	cbz	x0, 0x5b620 <XhandNode::XhandNode()+0x2080>
   5b61c:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5b620:      	ldr	x0, [x19, #1296]
   5b624:      	cbz	x0, 0x5b62c <XhandNode::XhandNode()+0x208c>
   5b628:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5b62c:      	ldr	x0, [x19, #1280]
   5b630:      	cbz	x0, 0x5b638 <XhandNode::XhandNode()+0x2098>
   5b634:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5b638:      	ldr	x0, [x19, #1264]
   5b63c:      	cbz	x0, 0x5b644 <XhandNode::XhandNode()+0x20a4>
   5b640:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5b644:      	ldr	x0, [x19, #1248]
   5b648:      	cbz	x0, 0x5b650 <XhandNode::XhandNode()+0x20b0>
   5b64c:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5b650:      	ldr	x0, [x19, #1232]
   5b654:      	cbz	x0, 0x5b65c <XhandNode::XhandNode()+0x20bc>
   5b658:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5b65c:      	ldr	x21, [x19, #1216]
   5b660:      	cbz	x21, 0x5b678 <XhandNode::XhandNode()+0x20d8>
   5b664:      	mov	x0, x21
   5b668:      	bl	0x18e10 <$x+0xac0>    ; xhand_control::XHandControl::~XHandControl()
   5b66c:      	mov	x0, x21
   5b670:      	mov	x1, #200
   5b674:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5b678:      	ldr	x21, [x19, #1208]
   5b67c:      	cbz	x21, 0x5b6ac <XhandNode::XhandNode()+0x210c>
   5b680:      	ldr	w0, [x21]
   5b684:      	tbnz	w0, #31, 0x5b6a0 <XhandNode::XhandNode()+0x2100>
   5b688:      	ldrb	w1, [x21, #4]
   5b68c:      	cbz	w1, 0x5b698 <XhandNode::XhandNode()+0x20f8>
   5b690:      	mov	x1, #21517
   5b694:      	bl	0x19250 <$x+0xf00>    ; ioctl@GLIBC_2.17
   5b698:      	ldr	w0, [x21]
   5b69c:      	bl	0x18db0 <$x+0xa60>    ; close@GLIBC_2.17
   5b6a0:      	mov	x0, x21
   5b6a4:      	mov	x1, #8
   5b6a8:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5b6ac:      	ldr	x0, [x19, #1200]
   5b6b0:      	cbz	x0, 0x5b6bc <XhandNode::XhandNode()+0x211c>
   5b6b4:      	mov	x1, #8
   5b6b8:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5b6bc:      	ldr	x0, [x19, #1192]
   5b6c0:      	cbz	x0, 0x5b6cc <XhandNode::XhandNode()+0x212c>
   5b6c4:      	mov	x1, #568
   5b6c8:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5b6cc:      	ldr	x1, [sp, #64]
   5b6d0:      	ldr	x0, [x19, #1152]
   5b6d4:      	cmp	x1, x0
   5b6d8:      	b.eq	0x5b6ec <XhandNode::XhandNode()+0x214c>
   5b6dc:      	ldr	x1, [sp, #96]
   5b6e0:      	ldr	x1, [x1, #16]
   5b6e4:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5b6e8:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5b6ec:      	ldr	x1, [sp, #72]
   5b6f0:      	ldr	x0, [x19, #960]
   5b6f4:      	cmp	x1, x0
   5b6f8:      	b.eq	0x5b70c <XhandNode::XhandNode()+0x216c>
   5b6fc:      	ldr	x1, [sp, #56]
   5b700:      	ldr	x1, [x1, #16]
   5b704:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5b708:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5b70c:      	ldr	x1, [sp, #80]
   5b710:      	ldr	x0, [x19, #928]
   5b714:      	cmp	x1, x0
   5b718:      	b.eq	0x5b72c <XhandNode::XhandNode()+0x218c>
   5b71c:      	ldr	x1, [sp, #24]
   5b720:      	ldr	x1, [x1, #16]
   5b724:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5b728:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5b72c:      	ldr	x1, [sp, #88]
   5b730:      	ldr	x0, [x19, #896]
   5b734:      	cmp	x1, x0
   5b738:      	b.eq	0x5b74c <XhandNode::XhandNode()+0x21ac>
   5b73c:      	ldr	x1, [sp, #8]
   5b740:      	ldr	x1, [x1, #16]
   5b744:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5b748:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5b74c:      	mov	x0, x19
   5b750:      	bl	0x18870 <$x+0x520>    ; rclcpp::Node::~Node()
   5b754:      	mov	x0, x20
   5b758:      	bl	0x18b60 <$x+0x810>    ; _Unwind_Resume@GCC_3.0
   5b75c:      	mov	x20, x0
   5b760:      	ldr	x0, [sp, #1104]
   5b764:      	add	x1, sp, #1120
   5b768:      	cmp	x0, x1
   5b76c:      	b.eq	0x5b608 <XhandNode::XhandNode()+0x2068>
   5b770:      	ldr	x1, [sp, #1120]
   5b774:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5b778:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5b77c:      	b	0x5b608 <XhandNode::XhandNode()+0x2068>
   5b780:      	mov	x20, x0
   5b784:      	b	0x5b608 <XhandNode::XhandNode()+0x2068>
   5b788:      	mov	x20, x0
   5b78c:      	b	0x5b5c4 <XhandNode::XhandNode()+0x2024>
   5b790:      	mov	x20, x0
   5b794:      	b	0x5b84c <XhandNode::XhandNode()+0x22ac>
   5b798:      	mov	x20, x0
   5b79c:      	b	0x5b5c4 <XhandNode::XhandNode()+0x2024>
   5b7a0:      	mov	x0, #16
   5b7a4:      	bl	0x187f0 <$x+0x4a0>    ; __cxa_allocate_exception@CXXABI_1.3
   5b7a8:      	adrp	x1, 0x62000 <XhandNode::XhandNode()+0x2224>
   5b7ac:      	mov	x21, x0
   5b7b0:      	add	x1, x1, #3848    ; 0x62f08 "This profile requires 3000000 baud"
   5b7b4:      	bl	0x185a0 <$x+0x250>    ; std::invalid_argument::invalid_argument(char const*)@GLIBCXX_3.4.21
   5b7b8:      	adrp	x2, 0x8d000 <XhandNode::XhandNode()+0x22e0>
   5b7bc:      	adrp	x1, 0x8d000 <XhandNode::XhandNode()+0x22e4>
   5b7c0:      	mov	x0, x21
   5b7c4:      	ldr	x2, [x2, #3944]
   5b7c8:      	ldr	x1, [x1, #3960]
   5b7cc:      	bl	0x18a90 <$x+0x740>    ; __cxa_throw@CXXABI_1.3
   5b7d0:      	b	0x5b5b4 <XhandNode::XhandNode()+0x2014>
   5b7d4:      	b	0x5b5e0 <XhandNode::XhandNode()+0x2040>
   5b7d8:      	mov	x20, x0
   5b7dc:      	ldr	x0, [sp]
   5b7e0:      	ldr	x2, [sp, #2560]
   5b7e4:      	cmp	x2, x0
   5b7e8:      	b.eq	0x5b5ec <XhandNode::XhandNode()+0x204c>
   5b7ec:      	ldr	x1, [sp, #2576]
   5b7f0:      	mov	x0, x2
   5b7f4:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5b7f8:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5b7fc:      	b	0x5b5ec <XhandNode::XhandNode()+0x204c>
   5b800:      	ldr	x2, [sp, #2560]
   5b804:      	add	x1, sp, #2576
   5b808:      	mov	x20, x0
   5b80c:      	cmp	x2, x1
   5b810:      	b.ne	0x5b7ec <XhandNode::XhandNode()+0x224c>
   5b814:      	b	0x5b5ec <XhandNode::XhandNode()+0x204c>
   5b818:      	b	0x5b5b4 <XhandNode::XhandNode()+0x2014>
   5b81c:      	mov	x20, x0
   5b820:      	b	0x5b5c4 <XhandNode::XhandNode()+0x2024>
   5b824:      	mov	x1, x0
   5b828:      	mov	x0, x20
   5b82c:      	mov	x20, x1
   5b830:      	bl	0x2d0c0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   5b834:      	ldr	x0, [sp, #1536]
   5b838:      	cmp	x0, x22
   5b83c:      	b.eq	0x5b84c <XhandNode::XhandNode()+0x22ac>
   5b840:      	ldr	x1, [sp, #1552]
   5b844:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5b848:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5b84c:      	ldr	x0, [sp, #1104]
   5b850:      	cmp	x0, x24
   5b854:      	b.ne	0x5b770 <XhandNode::XhandNode()+0x21d0>
   5b858:      	b	0x5b608 <XhandNode::XhandNode()+0x2068>
   5b85c:      	mov	x20, x0
   5b860:      	b	0x5b834 <XhandNode::XhandNode()+0x2294>
   5b864:      	mov	x1, x0
   5b868:      	mov	x0, x20
   5b86c:      	mov	x20, x1
   5b870:      	bl	0x2d0c0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   5b874:      	ldr	x0, [sp, #1536]
   5b878:      	cmp	x0, x22
   5b87c:      	b.eq	0x5b534 <XhandNode::XhandNode()+0x1f94>
   5b880:      	ldr	x1, [sp, #1552]
   5b884:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5b888:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5b88c:      	b	0x5b534 <XhandNode::XhandNode()+0x1f94>
   5b890:      	mov	x1, x0
   5b894:      	mov	x0, x20
   5b898:      	mov	x20, x1
   5b89c:      	bl	0x2d0c0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   5b8a0:      	ldr	x0, [sp, #1536]
   5b8a4:      	cmp	x0, x22
   5b8a8:      	b.eq	0x5b760 <XhandNode::XhandNode()+0x21c0>
   5b8ac:      	ldr	x1, [sp, #1552]
   5b8b0:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5b8b4:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5b8b8:      	b	0x5b760 <XhandNode::XhandNode()+0x21c0>
   5b8bc:      	mov	x20, x0
   5b8c0:      	b	0x5b8a0 <XhandNode::XhandNode()+0x2300>
   5b8c4:      	mov	x0, #16
   5b8c8:      	bl	0x187f0 <$x+0x4a0>    ; __cxa_allocate_exception@CXXABI_1.3
   5b8cc:      	adrp	x1, 0x62000 <XhandNode::XhandNode()+0x2348>
   5b8d0:      	mov	x20, x0
   5b8d4:      	add	x1, x1, #3736    ; 0x62e98 "side must be left/right"
   5b8d8:      	bl	0x185a0 <$x+0x250>    ; std::invalid_argument::invalid_argument(char const*)@GLIBCXX_3.4.21
   5b8dc:      	adrp	x2, 0x8d000 <XhandNode::XhandNode()+0x2404>
   5b8e0:      	adrp	x1, 0x8d000 <XhandNode::XhandNode()+0x2408>
   5b8e4:      	mov	x0, x20
   5b8e8:      	ldr	x2, [x2, #3944]
   5b8ec:      	ldr	x1, [x1, #3960]
   5b8f0:      	bl	0x18a90 <$x+0x740>    ; __cxa_throw@CXXABI_1.3
   5b8f4:      	mov	x1, x0
   5b8f8:      	mov	x0, x20
   5b8fc:      	mov	x20, x1
   5b900:      	bl	0x18ed0 <$x+0xb80>    ; __cxa_free_exception@CXXABI_1.3
   5b904:      	b	0x5b608 <XhandNode::XhandNode()+0x2068>
   5b908:      	mov	x20, x0
   5b90c:      	ldr	x0, [sp, #320]
   5b910:      	ldr	x1, [sp, #336]
   5b914:      	sub	x1, x1, x0
   5b918:      	cbz	x0, 0x5b920 <XhandNode::XhandNode()+0x2380>
   5b91c:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5b920:      	mov	x0, x23
   5b924:      	bl	0x2e510 <xhand_control::ErrorStruct::~ErrorStruct()>
   5b928:      	b	0x5b518 <XhandNode::XhandNode()+0x1f78>
   5b92c:      	mov	x20, x0
   5b930:      	mov	x0, x22
   5b934:      	bl	0x2e5d0 <std::pair<xhand_control::ErrorStruct, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >::~pair()>
   5b938:      	b	0x5b90c <XhandNode::XhandNode()+0x236c>
   5b93c:      	mov	x1, x0
   5b940:      	mov	x0, x20
   5b944:      	mov	x20, x1
   5b948:      	bl	0x18ed0 <$x+0xb80>    ; __cxa_free_exception@CXXABI_1.3
   5b94c:      	mov	x0, x27
   5b950:      	bl	0x2e5d0 <std::pair<xhand_control::ErrorStruct, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >::~pair()>
   5b954:      	b	0x5b930 <XhandNode::XhandNode()+0x2390>
   5b958:      	mov	x20, x0
   5b95c:      	b	0x5b94c <XhandNode::XhandNode()+0x23ac>
   5b960:      	mov	x20, x0
   5b964:      	b	0x5b920 <XhandNode::XhandNode()+0x2380>
   5b968:      	mov	x0, #16
   5b96c:      	bl	0x187f0 <$x+0x4a0>    ; __cxa_allocate_exception@CXXABI_1.3
   5b970:      	adrp	x1, 0x63000 <XhandNode::XhandNode()+0x23f0>
   5b974:      	mov	x20, x0
   5b978:      	add	x1, x1, #736    ; 0x632e0 "Expected exactly one configured hand on this serial adapter"
   5b97c:      	bl	0x18650 <$x+0x300>    ; std::runtime_error::runtime_error(char const*)@GLIBCXX_3.4.21
   5b980:      	adrp	x2, 0x8d000 <XhandNode::XhandNode()+0x24a8>
   5b984:      	adrp	x1, 0x8d000 <XhandNode::XhandNode()+0x24ac>
   5b988:      	mov	x0, x20
   5b98c:      	ldr	x2, [x2, #4000]
   5b990:      	ldr	x1, [x1, #4032]
   5b994:      	bl	0x18a90 <$x+0x740>    ; __cxa_throw@CXXABI_1.3
   5b998:      	mov	x0, #16
   5b99c:      	bl	0x187f0 <$x+0x4a0>    ; __cxa_allocate_exception@CXXABI_1.3
   5b9a0:      	adrp	x1, 0x62000 <XhandNode::XhandNode()+0x241c>
   5b9a4:      	mov	x21, x0
   5b9a8:      	add	x1, x1, #3912    ; 0x62f48 "XHAND query/control loop must be 1..30 Hz"
   5b9ac:      	bl	0x185a0 <$x+0x250>    ; std::invalid_argument::invalid_argument(char const*)@GLIBCXX_3.4.21
   5b9b0:      	adrp	x2, 0x8d000 <XhandNode::XhandNode()+0x24d8>
   5b9b4:      	adrp	x1, 0x8d000 <XhandNode::XhandNode()+0x24dc>
   5b9b8:      	mov	x0, x21
   5b9bc:      	ldr	x2, [x2, #3944]
   5b9c0:      	ldr	x1, [x1, #3960]
   5b9c4:      	bl	0x18a90 <$x+0x740>    ; __cxa_throw@CXXABI_1.3
   5b9c8:      	mov	x1, x0
   5b9cc:      	mov	x0, x20
   5b9d0:      	mov	x20, x1
   5b9d4:      	bl	0x18ed0 <$x+0xb80>    ; __cxa_free_exception@CXXABI_1.3
   5b9d8:      	b	0x5b90c <XhandNode::XhandNode()+0x236c>
   5b9dc:      	b	0x5b5e0 <XhandNode::XhandNode()+0x2040>
   5b9e0:      	mov	x20, x0
   5b9e4:      	b	0x5b5c4 <XhandNode::XhandNode()+0x2024>
   5b9e8:      	b	0x5b5b4 <XhandNode::XhandNode()+0x2014>
   5b9ec:      	mov	x20, x0
   5b9f0:      	mov	x0, x23
   5b9f4:      	mov	x1, #568
   5b9f8:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5b9fc:      	b	0x5b534 <XhandNode::XhandNode()+0x1f94>
   5ba00:      	mov	x1, x0
   5ba04:      	mov	x0, x20
   5ba08:      	mov	x20, x1
   5ba0c:      	bl	0x18ed0 <$x+0xb80>    ; __cxa_free_exception@CXXABI_1.3
   5ba10:      	b	0x5b9f0 <XhandNode::XhandNode()+0x2450>
   5ba14:      	mov	x20, x0
   5ba18:      	b	0x5b5c4 <XhandNode::XhandNode()+0x2024>
   5ba1c:      	b	0x5b5b4 <XhandNode::XhandNode()+0x2014>
   5ba20:      	b	0x5b5b4 <XhandNode::XhandNode()+0x2014>
   5ba24:      	mov	x0, #16
   5ba28:      	bl	0x187f0 <$x+0x4a0>    ; __cxa_allocate_exception@CXXABI_1.3
   5ba2c:      	adrp	x1, 0x63000 <XhandNode::XhandNode()+0x24ac>
   5ba30:      	mov	x20, x0
   5ba34:      	add	x1, x1, #296    ; 0x63128 "Pose outside configured limits"
   5ba38:      	bl	0x185a0 <$x+0x250>    ; std::invalid_argument::invalid_argument(char const*)@GLIBCXX_3.4.21
   5ba3c:      	adrp	x2, 0x8d000 <XhandNode::XhandNode()+0x2564>
   5ba40:      	adrp	x1, 0x8d000 <XhandNode::XhandNode()+0x2568>
   5ba44:      	mov	x0, x20
   5ba48:      	ldr	x2, [x2, #3944]
   5ba4c:      	ldr	x1, [x1, #3960]
   5ba50:      	bl	0x18a90 <$x+0x740>    ; __cxa_throw@CXXABI_1.3
   5ba54:      	mov	x0, #16
   5ba58:      	bl	0x187f0 <$x+0x4a0>    ; __cxa_allocate_exception@CXXABI_1.3
   5ba5c:      	adrp	x1, 0x63000 <XhandNode::XhandNode()+0x24dc>
   5ba60:      	mov	x20, x0
   5ba64:      	add	x1, x1, #256    ; 0x63100 "Transition time must be 0.2..10 seconds"
   5ba68:      	bl	0x185a0 <$x+0x250>    ; std::invalid_argument::invalid_argument(char const*)@GLIBCXX_3.4.21
   5ba6c:      	adrp	x2, 0x8d000 <XhandNode::XhandNode()+0x2594>
   5ba70:      	adrp	x1, 0x8d000 <XhandNode::XhandNode()+0x2598>
   5ba74:      	mov	x0, x20
   5ba78:      	ldr	x2, [x2, #3944]
   5ba7c:      	ldr	x1, [x1, #3960]
   5ba80:      	bl	0x18a90 <$x+0x740>    ; __cxa_throw@CXXABI_1.3
   5ba84:      	b	0x5ba00 <XhandNode::XhandNode()+0x2460>
   5ba88:      	b	0x5ba00 <XhandNode::XhandNode()+0x2460>
   5ba8c:      	b	0x5b7d8 <XhandNode::XhandNode()+0x2238>
   5ba90:      	b	0x5b7d8 <XhandNode::XhandNode()+0x2238>
   5ba94:      	b	0x5b5b4 <XhandNode::XhandNode()+0x2014>
   5ba98:      	mov	x20, x0
   5ba9c:      	b	0x5b5c4 <XhandNode::XhandNode()+0x2024>
   5baa0:      	b	0x5b5b4 <XhandNode::XhandNode()+0x2014>
   5baa4:      	mov	x20, x0
   5baa8:      	b	0x5b5c4 <XhandNode::XhandNode()+0x2024>
   5baac:      	mov	x0, #16
   5bab0:      	bl	0x187f0 <$x+0x4a0>    ; __cxa_allocate_exception@CXXABI_1.3
   5bab4:      	adrp	x1, 0x63000 <XhandNode::XhandNode()+0x2534>
   5bab8:      	mov	x21, x0
   5babc:      	add	x1, x1, #128    ; 0x63080 "grasp_mode must be linear or binary"
   5bac0:      	bl	0x185a0 <$x+0x250>    ; std::invalid_argument::invalid_argument(char const*)@GLIBCXX_3.4.21
   5bac4:      	adrp	x2, 0x8d000 <XhandNode::XhandNode()+0x25ec>
   5bac8:      	adrp	x1, 0x8d000 <XhandNode::XhandNode()+0x25f0>
   5bacc:      	mov	x0, x21
   5bad0:      	ldr	x2, [x2, #3944]
   5bad4:      	ldr	x1, [x1, #3960]
   5bad8:      	bl	0x18a90 <$x+0x740>    ; __cxa_throw@CXXABI_1.3
   5badc:      	mov	x1, x0
   5bae0:      	mov	x0, x20
   5bae4:      	mov	x20, x1
   5bae8:      	bl	0x2d0c0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   5baec:      	ldr	x0, [sp, #1536]
   5baf0:      	cmp	x0, x22
   5baf4:      	b.eq	0x5bb04 <XhandNode::XhandNode()+0x2564>
   5baf8:      	ldr	x1, [sp, #1552]
   5bafc:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5bb00:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5bb04:      	ldr	x0, [sp, #904]
   5bb08:      	cmp	x0, x26
   5bb0c:      	b.eq	0x5b5ec <XhandNode::XhandNode()+0x204c>
   5bb10:      	ldr	x1, [sp, #920]
   5bb14:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5bb18:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5bb1c:      	b	0x5b5ec <XhandNode::XhandNode()+0x204c>
   5bb20:      	mov	x20, x0
   5bb24:      	mov	x0, x21
   5bb28:      	bl	0x18ed0 <$x+0xb80>    ; __cxa_free_exception@CXXABI_1.3
   5bb2c:      	b	0x5b534 <XhandNode::XhandNode()+0x1f94>
   5bb30:      	mov	x20, x0
   5bb34:      	b	0x5baec <XhandNode::XhandNode()+0x254c>
   5bb38:      	mov	x20, x0
   5bb3c:      	b	0x5bb04 <XhandNode::XhandNode()+0x2564>
   5bb40:      	b	0x5b5b4 <XhandNode::XhandNode()+0x2014>
   5bb44:      	mov	x20, x0
   5bb48:      	b	0x5b5c4 <XhandNode::XhandNode()+0x2024>
   5bb4c:      	b	0x5b5b4 <XhandNode::XhandNode()+0x2014>
   5bb50:      	mov	x20, x0
   5bb54:      	b	0x5b5c4 <XhandNode::XhandNode()+0x2024>
   5bb58:      	mov	x20, x0
   5bb5c:      	b	0x5b5c4 <XhandNode::XhandNode()+0x2024>
   5bb60:      	b	0x5b5b4 <XhandNode::XhandNode()+0x2014>
   5bb64:      	mov	x20, x0
   5bb68:      	b	0x5b5c4 <XhandNode::XhandNode()+0x2024>
   5bb6c:      	mov	x0, #16
   5bb70:      	bl	0x187f0 <$x+0x4a0>    ; __cxa_allocate_exception@CXXABI_1.3
   5bb74:      	adrp	x1, 0x62000 <XhandNode::XhandNode()+0x25f0>
   5bb78:      	mov	x21, x0
   5bb7c:      	add	x1, x1, #3792    ; 0x62ed0 "Invalid hand_id"
   5bb80:      	bl	0x185a0 <$x+0x250>    ; std::invalid_argument::invalid_argument(char const*)@GLIBCXX_3.4.21
   5bb84:      	adrp	x2, 0x8d000 <XhandNode::XhandNode()+0x26ac>
   5bb88:      	adrp	x1, 0x8d000 <XhandNode::XhandNode()+0x26b0>
   5bb8c:      	mov	x0, x21
   5bb90:      	ldr	x2, [x2, #3944]
   5bb94:      	ldr	x1, [x1, #3960]
   5bb98:      	bl	0x18a90 <$x+0x740>    ; __cxa_throw@CXXABI_1.3
   5bb9c:      	b	0x5b5b4 <XhandNode::XhandNode()+0x2014>
   5bba0:      	mov	x1, x0
   5bba4:      	mov	x0, x20
   5bba8:      	mov	x20, x1
   5bbac:      	bl	0x2d0c0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   5bbb0:      	ldr	x0, [sp, #1536]
   5bbb4:      	cmp	x0, x22
   5bbb8:      	b.eq	0x5bbc8 <XhandNode::XhandNode()+0x2628>
   5bbbc:      	ldr	x1, [sp, #1552]
   5bbc0:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5bbc4:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5bbc8:      	ldr	x0, [sp, #1104]
   5bbcc:      	cmp	x0, x24
   5bbd0:      	b.eq	0x5b5ec <XhandNode::XhandNode()+0x204c>
   5bbd4:      	ldr	x1, [sp, #1120]
   5bbd8:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5bbdc:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5bbe0:      	b	0x5b5ec <XhandNode::XhandNode()+0x204c>
   5bbe4:      	mov	x20, x0
   5bbe8:      	b	0x5bbb0 <XhandNode::XhandNode()+0x2610>
   5bbec:      	mov	x20, x0
   5bbf0:      	b	0x5b5c4 <XhandNode::XhandNode()+0x2024>
   5bbf4:      	b	0x5b5e0 <XhandNode::XhandNode()+0x2040>
   5bbf8:      	mov	x20, x0
   5bbfc:      	b	0x5bbc8 <XhandNode::XhandNode()+0x2628>
   5bc00:      	mov	x20, x0
   5bc04:      	b	0x5b5ec <XhandNode::XhandNode()+0x204c>
   5bc08:      	mov	x20, x0
   5bc0c:      	b	0x5b874 <XhandNode::XhandNode()+0x22d4>
   5bc10:      	b	0x5b864 <XhandNode::XhandNode()+0x22c4>
   5bc14:      	mov	x20, x0
   5bc18:      	b	0x5b874 <XhandNode::XhandNode()+0x22d4>
   5bc1c:      	b	0x5b864 <XhandNode::XhandNode()+0x22c4>
   5bc20:      	mov	x20, x0
   5bc24:      	b	0x5b874 <XhandNode::XhandNode()+0x22d4>
   5bc28:      	mov	x20, x0
   5bc2c:      	b	0x5b534 <XhandNode::XhandNode()+0x1f94>
   5bc30:      	mov	x20, x0
   5bc34:      	b	0x5b518 <XhandNode::XhandNode()+0x1f78>
   5bc38:      	mov	x20, x0
   5bc3c:      	ldr	x0, [sp, #904]
   5bc40:      	cmp	x0, x26
   5bc44:      	b.eq	0x5b518 <XhandNode::XhandNode()+0x1f78>
   5bc48:      	ldr	x1, [sp, #920]
   5bc4c:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5bc50:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5bc54:      	b	0x5b518 <XhandNode::XhandNode()+0x1f78>
   5bc58:      	mov	x1, x0
   5bc5c:      	mov	x0, x20
   5bc60:      	mov	x20, x1
   5bc64:      	bl	0x37190 <rclcpp::PublisherOptionsWithAllocator<std::allocator<void> >::~PublisherOptionsWithAllocator()>
   5bc68:      	b	0x5bc3c <XhandNode::XhandNode()+0x269c>
   5bc6c:      	ldr	x2, [sp, #1536]
   5bc70:      	mov	x21, x0
   5bc74:      	cmp	x2, x22
   5bc78:      	b.eq	0x5bc8c <XhandNode::XhandNode()+0x26ec>
   5bc7c:      	ldr	x1, [sp, #1552]
   5bc80:      	mov	x0, x2
   5bc84:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5bc88:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5bc8c:      	mov	x1, x21
   5bc90:      	b	0x5bc5c <XhandNode::XhandNode()+0x26bc>
   5bc94:      	mov	x20, x0
   5bc98:      	b	0x5bc3c <XhandNode::XhandNode()+0x269c>
   5bc9c:      	mov	x1, x0
   5bca0:      	b	0x5bc5c <XhandNode::XhandNode()+0x26bc>
   5bca4:      	mov	x20, x0
   5bca8:      	ldr	x0, [sp, #264]
   5bcac:      	cbz	x0, 0x5b94c <XhandNode::XhandNode()+0x23ac>
   5bcb0:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5bcb4:      	b	0x5b94c <XhandNode::XhandNode()+0x23ac>
   5bcb8:      	mov	x20, x0
   5bcbc:      	ldr	x0, [sp]
   5bcc0:      	ldr	x2, [sp, #2560]
   5bcc4:      	cmp	x2, x0
   5bcc8:      	b.eq	0x5bca8 <XhandNode::XhandNode()+0x2708>
   5bccc:      	ldr	x1, [sp, #2576]
   5bcd0:      	mov	x0, x2
   5bcd4:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5bcd8:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5bcdc:      	b	0x5bca8 <XhandNode::XhandNode()+0x2708>
   5bce0:      	ldr	x1, [sp, #264]
   5bce4:      	mov	x20, x0
   5bce8:      	cbz	x1, 0x5b94c <XhandNode::XhandNode()+0x23ac>
   5bcec:      	mov	x0, x1
   5bcf0:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5bcf4:      	b	0x5b94c <XhandNode::XhandNode()+0x23ac>
   5bcf8:      	mov	x20, x0
   5bcfc:      	mov	x1, #200
   5bd00:      	mov	x0, x22
   5bd04:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5bd08:      	b	0x5b518 <XhandNode::XhandNode()+0x1f78>
   5bd0c:      	mov	x19, x0
   5bd10:      	mov	x0, x20
   5bd14:      	bl	0x34b00 <rclcpp::NodeOptions::~NodeOptions()>
   5bd18:      	ldr	x0, [sp, #1536]
   5bd1c:      	add	x1, sp, #1552
   5bd20:      	cmp	x0, x1
   5bd24:      	b.eq	0x5bd34 <XhandNode::XhandNode()+0x2794>
   5bd28:      	ldr	x1, [sp, #1552]
   5bd2c:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5bd30:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5bd34:      	mov	x0, x19
   5bd38:      	bl	0x18b60 <$x+0x810>    ; _Unwind_Resume@GCC_3.0
   5bd3c:      	mov	x19, x0
   5bd40:      	b	0x5bd18 <XhandNode::XhandNode()+0x2778>
   5bd44:      	mov	x0, #16
   5bd48:      	bl	0x187f0 <$x+0x4a0>    ; __cxa_allocate_exception@CXXABI_1.3
   5bd4c:      	add	x1, sp, #544
   5bd50:      	mov	x20, x0
   5bd54:      	bl	0x18680 <$x+0x330>    ; std::runtime_error::runtime_error(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@GLIBCXX_3.4.21
   5bd58:      	adrp	x2, 0x8d000 <XhandNode::XhandNode()+0x2880>
   5bd5c:      	adrp	x1, 0x8d000 <XhandNode::XhandNode()+0x2884>
   5bd60:      	mov	x0, x20
   5bd64:      	ldr	x2, [x2, #4000]
   5bd68:      	ldr	x1, [x1, #4032]
   5bd6c:      	bl	0x18a90 <$x+0x740>    ; __cxa_throw@CXXABI_1.3
   5bd70:      	mov	x0, #16
   5bd74:      	bl	0x187f0 <$x+0x4a0>    ; __cxa_allocate_exception@CXXABI_1.3
   5bd78:      	adrp	x1, 0x63000 <XhandNode::XhandNode()+0x27f8>
   5bd7c:      	mov	x20, x0
   5bd80:      	add	x1, x1, #696    ; 0x632b8 "Cannot claim exclusive serial access"
   5bd84:      	bl	0x18650 <$x+0x300>    ; std::runtime_error::runtime_error(char const*)@GLIBCXX_3.4.21
   5bd88:      	adrp	x2, 0x8d000 <XhandNode::XhandNode()+0x28b0>
   5bd8c:      	adrp	x1, 0x8d000 <XhandNode::XhandNode()+0x28b4>
   5bd90:      	mov	x0, x20
   5bd94:      	ldr	x2, [x2, #4000]
   5bd98:      	ldr	x1, [x1, #4032]
   5bd9c:      	bl	0x18a90 <$x+0x740>    ; __cxa_throw@CXXABI_1.3
   5bda0:      	mov	x1, x0
   5bda4:      	mov	x0, x20
   5bda8:      	mov	x20, x1
   5bdac:      	bl	0x18ed0 <$x+0xb80>    ; __cxa_free_exception@CXXABI_1.3
   5bdb0:      	b	0x5b920 <XhandNode::XhandNode()+0x2380>
   5bdb4:      	b	0x5bda0 <XhandNode::XhandNode()+0x2800>
   5bdb8:      	b	0x5bc6c <XhandNode::XhandNode()+0x26cc>
   5bdbc:      	mov	x20, x0
   5bdc0:      	b	0x5bc3c <XhandNode::XhandNode()+0x269c>
   5bdc4:      	mov	x1, x0
   5bdc8:      	b	0x5bc5c <XhandNode::XhandNode()+0x26bc>
   5bdcc:      	b	0x5bc6c <XhandNode::XhandNode()+0x26cc>
   5bdd0:      	mov	x21, x0
   5bdd4:      	ldr	x0, [sp, #1536]
   5bdd8:      	cmp	x0, x22
   5bddc:      	b.eq	0x5bdec <XhandNode::XhandNode()+0x284c>
   5bde0:      	ldr	x1, [sp, #1552]
   5bde4:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5bde8:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5bdec:      	mov	x20, x21
   5bdf0:      	b	0x5b518 <XhandNode::XhandNode()+0x1f78>
   5bdf4:      	ldr	x1, [sp, #2728]
   5bdf8:      	mov	x21, x0
   5bdfc:      	cbz	x1, 0x5be08 <XhandNode::XhandNode()+0x2868>
   5be00:      	mov	x0, x1
   5be04:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5be08:      	ldr	x0, [sp, #2704]
   5be0c:      	cbz	x0, 0x5be14 <XhandNode::XhandNode()+0x2874>
   5be10:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5be14:      	mov	x0, x20
   5be18:      	bl	0x2e490 <rclcpp::SubscriptionEventCallbacks::~SubscriptionEventCallbacks()>
   5be1c:      	b	0x5bdd4 <XhandNode::XhandNode()+0x2834>
   5be20:      	mov	x21, x0
   5be24:      	b	0x5be34 <XhandNode::XhandNode()+0x2894>
   5be28:      	mov	x21, x0
   5be2c:      	mov	x0, x26
   5be30:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5be34:      	mov	x0, x20
   5be38:      	bl	0x31a70 <rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void> >::~SubscriptionOptionsWithAllocator()>
   5be3c:      	b	0x5bdd4 <XhandNode::XhandNode()+0x2834>
   5be40:      	ldr	x1, [x23, #80]
   5be44:      	mov	x21, x0
   5be48:      	cbz	x1, 0x5be54 <XhandNode::XhandNode()+0x28b4>
   5be4c:      	mov	x0, x1
   5be50:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5be54:      	ldr	x0, [x23, #56]
   5be58:      	cbz	x0, 0x5be60 <XhandNode::XhandNode()+0x28c0>
   5be5c:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5be60:      	ldr	x0, [x23, #32]
   5be64:      	cbz	x0, 0x5be6c <XhandNode::XhandNode()+0x28cc>
   5be68:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5be6c:      	mov	x0, x26
   5be70:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5be74:      	mov	x0, x23
   5be78:      	mov	x1, #144
   5be7c:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5be80:      	b	0x5be34 <XhandNode::XhandNode()+0x2894>
   5be84:      	ldr	x1, [sp, #264]
   5be88:      	mov	x21, x0
   5be8c:      	cbz	x1, 0x5be34 <XhandNode::XhandNode()+0x2894>
   5be90:      	mov	x0, x1
   5be94:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5be98:      	b	0x5be34 <XhandNode::XhandNode()+0x2894>
   5be9c:      	ldr	x1, [sp, #328]
   5bea0:      	mov	x20, x0
   5bea4:      	cbz	x1, 0x5beb0 <XhandNode::XhandNode()+0x2910>
   5bea8:      	mov	x0, x1
   5beac:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5beb0:      	ldr	x1, [sp]
   5beb4:      	ldr	x0, [sp, #2560]
   5beb8:      	cmp	x0, x1
   5bebc:      	b.eq	0x5b518 <XhandNode::XhandNode()+0x1f78>
   5bec0:      	ldr	x1, [sp, #2576]
   5bec4:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5bec8:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5becc:      	b	0x5b518 <XhandNode::XhandNode()+0x1f78>
   5bed0:      	b	0x5be9c <XhandNode::XhandNode()+0x28fc>
   5bed4:      	mov	x0, #16
   5bed8:      	bl	0x187f0 <$x+0x4a0>    ; __cxa_allocate_exception@CXXABI_1.3
   5bedc:      	adrp	x1, 0x63000 <XhandNode::XhandNode()+0x295c>
   5bee0:      	mov	x21, x0
   5bee4:      	add	x1, x1, #632    ; 0x63278 "Configure a stable /dev/serial/by-id/ path and expected_serial"
   5bee8:      	bl	0x185a0 <$x+0x250>    ; std::invalid_argument::invalid_argument(char const*)@GLIBCXX_3.4.21
   5beec:      	adrp	x2, 0x8d000 <rclcpp::topic_statistics::SubscriptionTopicStatistics<std_msgs::msg::Float32_<std::allocator<void> > >::publish_message_and_reset_measurements()+0x34>
   5bef0:      	adrp	x1, 0x8d000 <rclcpp::topic_statistics::SubscriptionTopicStatistics<std_msgs::msg::Float32_<std::allocator<void> > >::publish_message_and_reset_measurements()+0x38>
   5bef4:      	mov	x0, x21
   5bef8:      	ldr	x2, [x2, #3944]
   5befc:      	ldr	x1, [x1, #3960]
   5bf00:      	bl	0x18a90 <$x+0x740>    ; __cxa_throw@CXXABI_1.3
   5bf04:      	mov	x20, x0
   5bf08:      	b	0x5b50c <XhandNode::XhandNode()+0x1f6c>
   5bf0c:      	mov	x20, x0
   5bf10:      	mov	x0, x21
   5bf14:      	bl	0x18ed0 <$x+0xb80>    ; __cxa_free_exception@CXXABI_1.3
   5bf18:      	b	0x5b518 <XhandNode::XhandNode()+0x1f78>
   5bf1c:      	mov	x0, #16
   5bf20:      	bl	0x187f0 <$x+0x4a0>    ; __cxa_allocate_exception@CXXABI_1.3
   5bf24:      	adrp	x1, 0x63000 <XhandNode::XhandNode()+0x29a4>
   5bf28:      	mov	x20, x0
   5bf2c:      	add	x1, x1, #504    ; 0x631f8 "Cannot open serial port: check path, ownership and dialout permission"
   5bf30:      	bl	0x18650 <$x+0x300>    ; std::runtime_error::runtime_error(char const*)@GLIBCXX_3.4.21
   5bf34:      	adrp	x2, 0x8d000 <rclcpp::topic_statistics::SubscriptionTopicStatistics<std_msgs::msg::Float32_<std::allocator<void> > >::publish_message_and_reset_measurements()+0x7c>
   5bf38:      	adrp	x1, 0x8d000 <rclcpp::topic_statistics::SubscriptionTopicStatistics<std_msgs::msg::Float32_<std::allocator<void> > >::publish_message_and_reset_measurements()+0x80>
   5bf3c:      	mov	x0, x20
   5bf40:      	ldr	x2, [x2, #4000]
   5bf44:      	ldr	x1, [x1, #4032]
   5bf48:      	bl	0x18a90 <$x+0x740>    ; __cxa_throw@CXXABI_1.3
   5bf4c:      	ldr	x1, [sp, #264]
   5bf50:      	mov	x20, x0
   5bf54:      	cbz	x1, 0x5bf60 <XhandNode::XhandNode()+0x29c0>
   5bf58:      	mov	x0, x1
   5bf5c:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5bf60:      	ldr	x0, [sp, #248]
   5bf64:      	cbz	x0, 0x5b94c <XhandNode::XhandNode()+0x23ac>
   5bf68:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5bf6c:      	b	0x5b94c <XhandNode::XhandNode()+0x23ac>
   5bf70:      	b	0x5b4fc <XhandNode::XhandNode()+0x1f5c>
   5bf74:      	mov	x20, x0
   5bf78:      	b	0x5b5c4 <XhandNode::XhandNode()+0x2024>
   5bf7c:      	b	0x5b5b4 <XhandNode::XhandNode()+0x2014>
