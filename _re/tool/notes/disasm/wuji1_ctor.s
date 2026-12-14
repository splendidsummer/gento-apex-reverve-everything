   287c0:      	stp	x29, x30, [sp, #-96]!
   287c4:      	mov	x29, sp
   287c8:      	stp	x19, x20, [sp, #16]
   287cc:      	stp	x21, x22, [sp, #32]
   287d0:      	stp	x23, x24, [sp, #48]
   287d4:      	stp	x25, x26, [sp, #64]
   287d8:      	stp	x27, x28, [sp, #80]
   287dc:      	sub	sp, sp, #3040
   287e0:      	str	xzr, [sp, #1024]
   287e4:      	adrp	x2, 0xbe000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x27c>
   287e8:      	add	x21, sp, #976
   287ec:      	mov	x19, x0
   287f0:      	ldr	x2, [x2, #3856]
   287f4:      	mov	x0, x21
   287f8:      	adrp	x1, 0x83000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1a4>
   287fc:      	add	x1, x1, #3584    ; 0x83e00 "wujihand_driver"
   28800:      	ldr	x3, [x2]
   28804:      	str	x3, [sp, #3032]
   28808:      	mov	x3, #0
   2880c:      	add	x22, sp, #616
   28810:      	bl	0x215c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   28814:      	mov	x8, x22
   28818:      	bl	0x1d4b0 <$x+0x8d0>    ; rcutils_get_default_allocator
   2881c:      	add	x26, sp, #320
   28820:      	add	x20, sp, #2000
   28824:      	ldp	q0, q1, [x22]
   28828:      	mov	x1, x26
   2882c:      	ldr	x2, [x22, #32]
   28830:      	str	x2, [x26, #32]
   28834:      	mov	x0, x20
   28838:      	stp	q0, q1, [x26]
   2883c:      	bl	0x1dd90 <$x+0x11b0>    ; rclcpp::NodeOptions::NodeOptions(rcutils_allocator_s)
   28840:      	mov	x2, x20
   28844:      	mov	x1, x21
   28848:      	mov	x0, x19
   2884c:      	bl	0x1dcc0 <$x+0x10e0>    ; rclcpp::Node::Node(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::NodeOptions const&)
   28850:      	mov	x0, x20
   28854:      	bl	0x4c5a0 <rclcpp::NodeOptions::~NodeOptions()>
   28858:      	ldr	x0, [sp, #976]
   2885c:      	add	x22, sp, #992
   28860:      	cmp	x0, x22
   28864:      	b.eq	0x28874 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0xb4>
   28868:      	ldr	x1, [sp, #992]
   2886c:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   28870:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   28874:      	movi	v0.4s, #0
   28878:      	add	x18, x19, #1024    ; 0x84400 "dware not connected"
   2887c:      	adrp	x0, 0xb9000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x300>
   28880:      	add	x0, x0, #3832    ; 0xb9ef8 .data.rel.ro
   28884:      	str	x0, [x19]
   28888:      	add	x4, x19, #1088    ; 0x84440 "ujihand_driver/src/wujihand_driver_node.cpp:275] error initializing logging: "
   2888c:      	add	x5, x19, #1104    ; 0x84450 "rc/wujihand_driver_node.cpp:275] error initializing logging: "
   28890:      	add	x6, x19, #1120    ; 0x84460 "er_node.cpp:275] error initializing logging: "
   28894:      	stp	q0, q0, [x19, #896]
   28898:      	add	x7, x19, #1136    ; 0x84470 " error initializing logging: "
   2889c:      	add	x25, x19, #1152    ; 0x84480 "ing logging: "
   288a0:      	stp	q0, q0, [x19, #928]
   288a4:      	add	x9, x19, #1168    ; 0x84490 "[rclcpp|logging.hpp] RCLCPP_DEBUG_THROTTLE could not get current time stamp
"
   288a8:      	add	x11, x19, #1200    ; 0x844b0 "G_THROTTLE could not get current time stamp
"
   288ac:      	stp	q0, q0, [x19, #960]
   288b0:      	add	x13, x19, #1232    ; 0x844d0 " time stamp
"
   288b4:      	add	x16, x19, #2608    ; 0x84a30 "back passed to set_on_ready_callback is not callable."
   288b8:      	stp	q0, q0, [x19, #992]
   288bc:      	add	x17, x19, #2640    ; 0x84a50 "back is not callable."
   288c0:      	add	x8, x19, #1152    ; 0x84480 "ing logging: "
   288c4:      	stp	q0, q0, [x18]
   288c8:      	add	x10, x19, #1184    ; 0x844a0 "hpp] RCLCPP_DEBUG_THROTTLE could not get current time stamp
"
   288cc:      	add	x12, x19, #1216    ; 0x844c0 " not get current time stamp
"
   288d0:      	stp	q0, q0, [x18, #32]
   288d4:      	add	x14, x19, #2592    ; 0x84a20 "se.hpp"
   288d8:      	add	x15, x19, #2624    ; 0x84a40 "et_on_ready_callback is not callable."
   288dc:      	str	x5, [x19, #1088]
   288e0:      	add	x1, x19, #1760    ; 0x846e0 " go-home status JSON: %s"
   288e4:      	str	xzr, [x4, #8]
   288e8:      	add	x27, x19, #2592    ; 0x84a20 "se.hpp"
   288ec:      	strb	wzr, [x19, #1104]
   288f0:      	add	x2, x19, #2728    ; 0x84aa8 "t of bounds! Possible values: 0, 1, 2, 3, 4."
   288f4:      	str	x7, [x19, #1120]
   288f8:      	add	x23, x19, #2784    ; 0x84ae0 "value for policy kind {"
   288fc:      	str	xzr, [x6, #8]
   28900:      	mov	w3, #-1
   28904:      	stp	x6, x8, [sp, #16]
   28908:      	add	x24, x19, #2800    ; 0x84af0 " kind {"
   2890c:      	mov	x0, x23
   28910:      	stp	x10, x12, [sp, #32]
   28914:      	str	x4, [sp, #48]
   28918:      	str	x14, [sp, #64]
   2891c:      	stp	x17, x13, [sp, #88]
   28920:      	stp	x16, x9, [sp, #104]
   28924:      	stp	x11, x5, [sp, #120]
   28928:      	stp	x7, x15, [sp, #136]
   2892c:      	strb	wzr, [x19, #1136]
   28930:      	strb	wzr, [x19, #1168]
   28934:      	strb	wzr, [x19, #1200]
   28938:      	strb	wzr, [x19, #1232]
   2893c:      	stp	x9, xzr, [x25]
   28940:      	stp	x11, xzr, [x25, #32]
   28944:      	str	x13, [x19, #1216]
   28948:      	str	xzr, [x19, #1224]
   2894c:      	stp	xzr, xzr, [x1]
   28950:      	adrp	x1, 0x85000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x304>
   28954:      	add	x1, x1, #448    ; 0x851c0 .rodata
   28958:      	str	wzr, [x19, #1776]
   2895c:      	strb	wzr, [x19, #2584]
   28960:      	strb	wzr, [x19, #2608]
   28964:      	strb	wzr, [x19, #2640]
   28968:      	strh	wzr, [x19, #2680]
   2896c:      	strh	wzr, [x19, #2696]
   28970:      	strb	wzr, [x19, #2698]
   28974:      	strb	wzr, [x19, #2712]
   28978:      	stp	x16, xzr, [x27]
   2897c:      	stp	x17, xzr, [x27, #32]
   28980:      	str	wzr, [x19, #2656]
   28984:      	str	xzr, [x19, #2664]
   28988:      	str	w3, [x19, #2672]
   2898c:      	str	xzr, [x19, #2688]
   28990:      	str	xzr, [x19, #2704]
   28994:      	str	xzr, [x19, #2720]
   28998:      	stp	xzr, xzr, [x2]
   2899c:      	stp	xzr, xzr, [x2, #16]
   289a0:      	stp	xzr, xzr, [x2, #32]
   289a4:      	str	xzr, [x19, #2776]
   289a8:      	str	x24, [x19, #2784]
   289ac:      	str	xzr, [x23, #8]
   289b0:      	strb	wzr, [x19, #2800]
   289b4:      	bl	0x22950 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::assign(char const*) (.isra.0)>
   289b8:      	movi	v0.4s, #0
   289bc:      	add	x2, x19, #2816    ; 0x84b00 "unknown QoS policy kind"
   289c0:      	add	x0, x19, #2816    ; 0x84b00 "unknown QoS policy kind"
   289c4:      	adrp	x28, 0x83000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x370>
   289c8:      	add	x1, x28, #3600    ; 0x83e10 "serial_number"
   289cc:      	str	x0, [sp, #56]
   289d0:      	mov	x0, x21
   289d4:      	stp	q0, q0, [x2]
   289d8:      	stp	q0, q0, [x2, #32]
   289dc:      	str	q0, [x19, #2880]
   289e0:      	str	q0, [x19, #2896]
   289e4:      	bl	0x215c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   289e8:      	mov	x0, x20
   289ec:      	bl	0x22b70 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   289f0:      	adrp	x0, 0x85000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x3a4>
   289f4:      	add	x23, sp, #944
   289f8:      	add	x2, x0, #448    ; 0x851c0 .rodata
   289fc:      	mov	x8, x23
   28a00:      	mov	x3, x20
   28a04:      	mov	x1, x21
   28a08:      	mov	x0, x19
   28a0c:      	mov	w4, #0
   28a10:      	bl	0x59950 <auto rclcpp::Node::declare_parameter<char [1]>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, char const (&) [1], rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool)>
   28a14:      	ldr	x0, [sp, #944]
   28a18:      	add	x24, sp, #960
   28a1c:      	cmp	x0, x24
   28a20:      	b.eq	0x28a30 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x270>
   28a24:      	ldr	x1, [sp, #960]
   28a28:      	add	x1, x1, #1    ; 0x85001 "y value: "
   28a2c:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   28a30:      	mov	x0, x20
   28a34:      	bl	0x459e0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   28a38:      	ldr	x0, [sp, #976]
   28a3c:      	cmp	x0, x22
   28a40:      	b.eq	0x28a50 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x290>
   28a44:      	ldr	x1, [sp, #992]
   28a48:      	add	x1, x1, #1    ; 0x85001 "y value: "
   28a4c:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   28a50:      	adrp	x27, 0x83000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x3fc>
   28a54:      	mov	x0, x21
   28a58:      	add	x1, x27, #3616    ; 0x83e20 "publish_rate"
   28a5c:      	bl	0x215c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   28a60:      	mov	x0, x20
   28a64:      	bl	0x22b70 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   28a68:      	mov	x0, #70368744177664
   28a6c:      	mov	x2, x20
   28a70:      	movk	x0, #16527, lsl #48
   28a74:      	fmov	d0, x0
   28a78:      	mov	x1, x21
   28a7c:      	mov	x0, x19
   28a80:      	mov	w3, #0
   28a84:      	bl	0x22990 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   28a88:      	mov	x0, x20
   28a8c:      	bl	0x459e0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   28a90:      	ldr	x0, [sp, #976]
   28a94:      	cmp	x0, x22
   28a98:      	b.eq	0x28aa8 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2e8>
   28a9c:      	ldr	x1, [sp, #992]
   28aa0:      	add	x1, x1, #1    ; 0x85001 "y value: "
   28aa4:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   28aa8:      	adrp	x1, 0x83000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x454>
   28aac:      	mov	x0, x21
   28ab0:      	add	x1, x1, #3632    ; 0x83e30 "filter_cutoff_freq"
   28ab4:      	bl	0x215c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   28ab8:      	mov	x0, x20
   28abc:      	bl	0x22b70 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   28ac0:      	fmov	d0, #10.00000000
   28ac4:      	mov	x2, x20
   28ac8:      	mov	x1, x21
   28acc:      	mov	x0, x19
   28ad0:      	mov	w3, #0
   28ad4:      	bl	0x22990 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   28ad8:      	mov	x0, x20
   28adc:      	bl	0x459e0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   28ae0:      	ldr	x0, [sp, #976]
   28ae4:      	cmp	x0, x22
   28ae8:      	b.eq	0x28af8 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x338>
   28aec:      	ldr	x1, [sp, #992]
   28af0:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   28af4:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   28af8:      	adrp	x1, 0x83000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x4a4>
   28afc:      	mov	x0, x21
   28b00:      	add	x1, x1, #3656    ; 0x83e48 "diagnostics_rate"
   28b04:      	bl	0x215c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   28b08:      	mov	x0, x20
   28b0c:      	bl	0x22b70 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   28b10:      	fmov	d0, #10.00000000
   28b14:      	mov	x2, x20
   28b18:      	mov	x1, x21
   28b1c:      	mov	x0, x19
   28b20:      	mov	w3, #0
   28b24:      	bl	0x22990 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   28b28:      	mov	x0, x20
   28b2c:      	bl	0x459e0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   28b30:      	ldr	x0, [sp, #976]
   28b34:      	cmp	x0, x22
   28b38:      	b.eq	0x28b48 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x388>
   28b3c:      	ldr	x1, [sp, #992]
   28b40:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   28b44:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   28b48:      	mov	x0, x19
   28b4c:      	bl	0x1d940 <$x+0xd60>    ; rclcpp::Node::get_namespace() const
   28b50:      	mov	x1, x0
   28b54:      	mov	x0, x20
   28b58:      	bl	0x215c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   28b5c:      	ldr	x0, [sp, #2000]
   28b60:      	adrp	x2, 0x85000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x514>
   28b64:      	ldr	x1, [sp, #2008]
   28b68:      	add	x2, x2, #680    ; 0x852a8 .rodata
   28b6c:      	bl	0x21244 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::compare(char const*) const (.isra.0)>
   28b70:      	cbz	w0, 0x296c8 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0xf08>
   28b74:      	mov	x0, x19
   28b78:      	bl	0x1d940 <$x+0xd60>    ; rclcpp::Node::get_namespace() const
   28b7c:      	mov	x1, x0
   28b80:      	add	x25, sp, #752
   28b84:      	mov	x0, x25
   28b88:      	bl	0x215c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   28b8c:      	ldr	x0, [sp, #2000]
   28b90:      	add	x1, sp, #2016
   28b94:      	str	x1, [sp, #8]
   28b98:      	cmp	x0, x1
   28b9c:      	b.eq	0x28bac <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x3ec>
   28ba0:      	ldr	x1, [sp, #2016]
   28ba4:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   28ba8:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   28bac:      	adrp	x1, 0x83000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x558>
   28bb0:      	mov	x0, x23
   28bb4:      	add	x1, x1, #3680    ; 0x83e60 "footkey_topic"
   28bb8:      	bl	0x215c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   28bbc:      	adrp	x1, 0x83000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x568>
   28bc0:      	mov	x8, x21
   28bc4:      	add	x1, x1, #3696    ; 0x83e70 "/control/footkey"
   28bc8:      	mov	x0, x25
   28bcc:      	bl	0x5d950 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, char const*)>
   28bd0:      	mov	x0, x20
   28bd4:      	bl	0x22b70 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   28bd8:      	add	x8, sp, #784
   28bdc:      	mov	x3, x20
   28be0:      	mov	x2, x21
   28be4:      	mov	x1, x23
   28be8:      	mov	x0, x19
   28bec:      	mov	w4, #0
   28bf0:      	bl	0x59740 <auto rclcpp::Node::declare_parameter<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool)>
   28bf4:      	ldr	x0, [sp, #784]
   28bf8:      	add	x1, sp, #800
   28bfc:      	cmp	x0, x1
   28c00:      	b.eq	0x28c10 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x450>
   28c04:      	ldr	x1, [sp, #800]
   28c08:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   28c0c:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   28c10:      	mov	x0, x20
   28c14:      	bl	0x459e0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   28c18:      	ldr	x0, [sp, #976]
   28c1c:      	cmp	x0, x22
   28c20:      	b.eq	0x28c30 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x470>
   28c24:      	ldr	x1, [sp, #992]
   28c28:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   28c2c:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   28c30:      	ldr	x0, [sp, #944]
   28c34:      	cmp	x0, x24
   28c38:      	b.eq	0x28c48 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x488>
   28c3c:      	ldr	x1, [sp, #960]
   28c40:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   28c44:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   28c48:      	adrp	x1, 0x83000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x5f4>
   28c4c:      	mov	x0, x23
   28c50:      	add	x1, x1, #3720    ; 0x83e88 "playback_key_topic"
   28c54:      	bl	0x215c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   28c58:      	adrp	x1, 0x83000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x604>
   28c5c:      	mov	x8, x21
   28c60:      	add	x1, x1, #3744    ; 0x83ea0 "/playback_key"
   28c64:      	mov	x0, x25
   28c68:      	bl	0x5d950 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, char const*)>
   28c6c:      	mov	x0, x20
   28c70:      	bl	0x22b70 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   28c74:      	add	x8, sp, #816
   28c78:      	mov	x3, x20
   28c7c:      	mov	x2, x21
   28c80:      	mov	x1, x23
   28c84:      	mov	x0, x19
   28c88:      	mov	w4, #0
   28c8c:      	bl	0x59740 <auto rclcpp::Node::declare_parameter<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool)>
   28c90:      	ldr	x0, [sp, #816]
   28c94:      	add	x1, sp, #832
   28c98:      	cmp	x0, x1
   28c9c:      	b.eq	0x28cac <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x4ec>
   28ca0:      	ldr	x1, [sp, #832]
   28ca4:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   28ca8:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   28cac:      	mov	x0, x20
   28cb0:      	bl	0x459e0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   28cb4:      	ldr	x0, [sp, #976]
   28cb8:      	cmp	x0, x22
   28cbc:      	b.eq	0x28ccc <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x50c>
   28cc0:      	ldr	x1, [sp, #992]
   28cc4:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   28cc8:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   28ccc:      	ldr	x0, [sp, #944]
   28cd0:      	cmp	x0, x24
   28cd4:      	b.eq	0x28ce4 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x524>
   28cd8:      	ldr	x1, [sp, #960]
   28cdc:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   28ce0:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   28ce4:      	adrp	x1, 0x83000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x690>
   28ce8:      	mov	x0, x23
   28cec:      	add	x1, x1, #3760    ; 0x83eb0 "go_home_status_topic"
   28cf0:      	bl	0x215c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   28cf4:      	adrp	x1, 0x83000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x6a0>
   28cf8:      	mov	x0, x25
   28cfc:      	mov	x8, x21
   28d00:      	add	x1, x1, #3784    ; 0x83ec8 "/info/go_home_status"
   28d04:      	bl	0x5d950 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, char const*)>
   28d08:      	mov	x0, x20
   28d0c:      	bl	0x22b70 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   28d10:      	add	x8, sp, #848
   28d14:      	mov	x3, x20
   28d18:      	mov	x2, x21
   28d1c:      	mov	x1, x23
   28d20:      	mov	x0, x19
   28d24:      	mov	w4, #0
   28d28:      	bl	0x59740 <auto rclcpp::Node::declare_parameter<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool)>
   28d2c:      	ldr	x0, [sp, #848]
   28d30:      	add	x1, sp, #864
   28d34:      	cmp	x0, x1
   28d38:      	b.eq	0x28d48 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x588>
   28d3c:      	ldr	x1, [sp, #864]
   28d40:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   28d44:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   28d48:      	mov	x0, x20
   28d4c:      	bl	0x459e0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   28d50:      	ldr	x0, [sp, #976]
   28d54:      	cmp	x0, x22
   28d58:      	b.eq	0x28d68 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x5a8>
   28d5c:      	ldr	x1, [sp, #992]
   28d60:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   28d64:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   28d68:      	ldr	x0, [sp, #944]
   28d6c:      	cmp	x0, x24
   28d70:      	b.eq	0x28d80 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x5c0>
   28d74:      	ldr	x1, [sp, #960]
   28d78:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   28d7c:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   28d80:      	adrp	x1, 0x83000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x72c>
   28d84:      	mov	x0, x21
   28d88:      	add	x1, x1, #3808    ; 0x83ee0 "home_duration_sec"
   28d8c:      	bl	0x215c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   28d90:      	mov	x0, x20
   28d94:      	bl	0x22b70 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   28d98:      	fmov	d0, #2.00000000
   28d9c:      	mov	x2, x20
   28da0:      	mov	x1, x21
   28da4:      	mov	x0, x19
   28da8:      	mov	w3, #0
   28dac:      	bl	0x22990 <auto rclcpp::Node::declare_parameter<double>(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, double const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool) (.isra.0)>
   28db0:      	mov	x0, x20
   28db4:      	bl	0x459e0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   28db8:      	ldr	x0, [sp, #976]
   28dbc:      	cmp	x0, x22
   28dc0:      	b.eq	0x28dd0 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x610>
   28dc4:      	ldr	x1, [sp, #992]
   28dc8:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   28dcc:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   28dd0:      	adrp	x1, 0x83000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x77c>
   28dd4:      	mov	x0, x21
   28dd8:      	add	x1, x1, #3832    ; 0x83ef8 "left_home_positions"
   28ddc:      	bl	0x215c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   28de0:      	add	x1, sp, #656
   28de4:      	str	xzr, [sp, #672]
   28de8:      	mov	x0, #160
   28dec:      	stp	xzr, xzr, [x1]
   28df0:      	bl	0x1d500 <$x+0x920>    ; operator new(unsigned long)@GLIBCXX_3.4
   28df4:      	movi	v0.4s, #0
   28df8:      	mov	x1, x0
   28dfc:      	add	x2, x1, #160    ; 0x830a0 "_construct null not valid"
   28e00:      	mov	x0, x20
   28e04:      	dup	v1.2d, x1
   28e08:      	str	x2, [sp, #672]
   28e0c:      	stp	q0, q0, [x1]
   28e10:      	str	q1, [sp, #656]
   28e14:      	stp	q0, q0, [x1, #32]
   28e18:      	stp	q0, q0, [x1, #64]
   28e1c:      	stp	q0, q0, [x1, #96]
   28e20:      	stp	q0, q0, [x1, #128]
   28e24:      	str	x2, [sp, #664]
   28e28:      	bl	0x22b70 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   28e2c:      	add	x0, sp, #544
   28e30:      	add	x25, sp, #656
   28e34:      	mov	x8, x0
   28e38:      	mov	x2, x25
   28e3c:      	mov	x3, x20
   28e40:      	mov	x1, x21
   28e44:      	mov	w4, #0
   28e48:      	str	x0, [sp, #72]
   28e4c:      	mov	x0, x19
   28e50:      	bl	0x594d0 <auto rclcpp::Node::declare_parameter<std::vector<double, std::allocator<double> > >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::vector<double, std::allocator<double> > const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool)>
   28e54:      	ldr	x0, [sp, #544]
   28e58:      	cbz	x0, 0x28e68 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x6a8>
   28e5c:      	ldr	x1, [sp, #560]
   28e60:      	sub	x1, x1, x0
   28e64:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   28e68:      	mov	x0, x20
   28e6c:      	bl	0x459e0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   28e70:      	ldr	x0, [sp, #656]
   28e74:      	cbz	x0, 0x28e84 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x6c4>
   28e78:      	ldr	x1, [sp, #672]
   28e7c:      	sub	x1, x1, x0
   28e80:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   28e84:      	ldr	x0, [sp, #976]
   28e88:      	cmp	x0, x22
   28e8c:      	b.eq	0x28e9c <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x6dc>
   28e90:      	ldr	x1, [sp, #992]
   28e94:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   28e98:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   28e9c:      	adrp	x1, 0x83000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x848>
   28ea0:      	mov	x0, x21
   28ea4:      	add	x1, x1, #3856    ; 0x83f10 "right_home_positions"
   28ea8:      	bl	0x215c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   28eac:      	add	x1, sp, #656
   28eb0:      	str	xzr, [sp, #672]
   28eb4:      	mov	x0, #160
   28eb8:      	stp	xzr, xzr, [x1]
   28ebc:      	bl	0x1d500 <$x+0x920>    ; operator new(unsigned long)@GLIBCXX_3.4
   28ec0:      	movi	v0.4s, #0
   28ec4:      	mov	x1, x0
   28ec8:      	add	x2, x1, #160    ; 0x830a0 "_construct null not valid"
   28ecc:      	mov	x0, x20
   28ed0:      	dup	v1.2d, x1
   28ed4:      	str	x2, [sp, #672]
   28ed8:      	stp	q0, q0, [x1]
   28edc:      	str	q1, [sp, #656]
   28ee0:      	stp	q0, q0, [x1, #32]
   28ee4:      	stp	q0, q0, [x1, #64]
   28ee8:      	stp	q0, q0, [x1, #96]
   28eec:      	stp	q0, q0, [x1, #128]
   28ef0:      	str	x2, [sp, #664]
   28ef4:      	bl	0x22b70 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   28ef8:      	add	x0, sp, #568
   28efc:      	mov	x3, x20
   28f00:      	mov	x8, x0
   28f04:      	mov	x2, x25
   28f08:      	mov	x1, x21
   28f0c:      	mov	w4, #0
   28f10:      	str	x0, [sp, #80]
   28f14:      	mov	x0, x19
   28f18:      	bl	0x594d0 <auto rclcpp::Node::declare_parameter<std::vector<double, std::allocator<double> > >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::vector<double, std::allocator<double> > const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool)>
   28f1c:      	ldr	x0, [sp, #568]
   28f20:      	cbz	x0, 0x28f30 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x770>
   28f24:      	ldr	x1, [sp, #584]
   28f28:      	sub	x1, x1, x0
   28f2c:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   28f30:      	mov	x0, x20
   28f34:      	bl	0x459e0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   28f38:      	ldr	x0, [sp, #656]
   28f3c:      	cbz	x0, 0x28f4c <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x78c>
   28f40:      	ldr	x1, [sp, #672]
   28f44:      	sub	x1, x1, x0
   28f48:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   28f4c:      	ldr	x0, [sp, #976]
   28f50:      	cmp	x0, x22
   28f54:      	b.eq	0x28f64 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x7a4>
   28f58:      	ldr	x1, [sp, #992]
   28f5c:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   28f60:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   28f64:      	add	x1, x28, #3600    ; 0x83e10 "serial_number"
   28f68:      	mov	x0, x21
   28f6c:      	bl	0x215c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   28f70:      	mov	x8, x20
   28f74:      	mov	x1, x21
   28f78:      	mov	x0, x19
   28f7c:      	bl	0x1d790 <$x+0xbb0>    ; rclcpp::Node::get_parameter(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&) const
   28f80:      	mov	x0, x20
   28f84:      	bl	0x1de30 <$x+0x1250>    ; rclcpp::Parameter::as_string[abi:cxx11]() const
   28f88:      	mov	x1, x0
   28f8c:      	ldr	x0, [sp, #48]
   28f90:      	bl	0x581e0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_assign(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   28f94:      	mov	x0, x20
   28f98:      	bl	0x45b90 <rclcpp::Parameter::~Parameter()>
   28f9c:      	ldr	x0, [sp, #976]
   28fa0:      	cmp	x0, x22
   28fa4:      	b.eq	0x28fb4 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x7f4>
   28fa8:      	ldr	x1, [sp, #992]
   28fac:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   28fb0:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   28fb4:      	add	x1, x27, #3616    ; 0x83e20 "publish_rate"
   28fb8:      	mov	x0, x21
   28fbc:      	bl	0x215c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   28fc0:      	mov	x8, x20
   28fc4:      	mov	x1, x21
   28fc8:      	mov	x0, x19
   28fcc:      	bl	0x1d790 <$x+0xbb0>    ; rclcpp::Node::get_parameter(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&) const
   28fd0:      	mov	x0, x20
   28fd4:      	bl	0x1cf50 <$x+0x370>    ; rclcpp::Parameter::as_double() const
   28fd8:      	mov	x0, x20
   28fdc:      	str	d0, [x19, #1248]
   28fe0:      	bl	0x45b90 <rclcpp::Parameter::~Parameter()>
   28fe4:      	ldr	x0, [sp, #976]
   28fe8:      	cmp	x0, x22
   28fec:      	b.eq	0x28ffc <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x83c>
   28ff0:      	ldr	x1, [sp, #992]
   28ff4:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   28ff8:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   28ffc:      	adrp	x0, 0x83000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x9a8>
   29000:      	add	x1, x0, #3632    ; 0x83e30 "filter_cutoff_freq"
   29004:      	mov	x0, x21
   29008:      	bl	0x215c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   2900c:      	mov	x8, x20
   29010:      	mov	x1, x21
   29014:      	mov	x0, x19
   29018:      	bl	0x1d790 <$x+0xbb0>    ; rclcpp::Node::get_parameter(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&) const
   2901c:      	mov	x0, x20
   29020:      	bl	0x1cf50 <$x+0x370>    ; rclcpp::Parameter::as_double() const
   29024:      	mov	x0, x20
   29028:      	str	d0, [x19, #1256]
   2902c:      	bl	0x45b90 <rclcpp::Parameter::~Parameter()>
   29030:      	ldr	x0, [sp, #976]
   29034:      	cmp	x0, x22
   29038:      	b.eq	0x29048 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x888>
   2903c:      	ldr	x1, [sp, #992]
   29040:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   29044:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   29048:      	adrp	x0, 0x83000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x9f0>
   2904c:      	add	x1, x0, #3656    ; 0x83e48 "diagnostics_rate"
   29050:      	mov	x0, x21
   29054:      	bl	0x215c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   29058:      	mov	x8, x20
   2905c:      	mov	x1, x21
   29060:      	mov	x0, x19
   29064:      	bl	0x1d790 <$x+0xbb0>    ; rclcpp::Node::get_parameter(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&) const
   29068:      	mov	x0, x20
   2906c:      	bl	0x1cf50 <$x+0x370>    ; rclcpp::Parameter::as_double() const
   29070:      	mov	x0, x20
   29074:      	str	d0, [x19, #1264]
   29078:      	bl	0x45b90 <rclcpp::Parameter::~Parameter()>
   2907c:      	ldr	x0, [sp, #976]
   29080:      	cmp	x0, x22
   29084:      	b.eq	0x29094 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x8d4>
   29088:      	ldr	x1, [sp, #992]
   2908c:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   29090:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   29094:      	adrp	x0, 0x83000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0xa3c>
   29098:      	add	x1, x0, #3680    ; 0x83e60 "footkey_topic"
   2909c:      	mov	x0, x21
   290a0:      	bl	0x215c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   290a4:      	mov	x8, x20
   290a8:      	mov	x1, x21
   290ac:      	mov	x0, x19
   290b0:      	bl	0x1d790 <$x+0xbb0>    ; rclcpp::Node::get_parameter(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&) const
   290b4:      	mov	x0, x20
   290b8:      	bl	0x1de30 <$x+0x1250>    ; rclcpp::Parameter::as_string[abi:cxx11]() const
   290bc:      	mov	x1, x0
   290c0:      	ldr	x0, [sp, #24]
   290c4:      	bl	0x581e0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_assign(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   290c8:      	mov	x0, x20
   290cc:      	bl	0x45b90 <rclcpp::Parameter::~Parameter()>
   290d0:      	ldr	x0, [sp, #976]
   290d4:      	cmp	x0, x22
   290d8:      	b.eq	0x290e8 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x928>
   290dc:      	ldr	x1, [sp, #992]
   290e0:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   290e4:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   290e8:      	adrp	x0, 0x83000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0xa90>
   290ec:      	add	x1, x0, #3720    ; 0x83e88 "playback_key_topic"
   290f0:      	mov	x0, x21
   290f4:      	bl	0x215c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   290f8:      	mov	x8, x20
   290fc:      	mov	x1, x21
   29100:      	mov	x0, x19
   29104:      	bl	0x1d790 <$x+0xbb0>    ; rclcpp::Node::get_parameter(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&) const
   29108:      	mov	x0, x20
   2910c:      	bl	0x1de30 <$x+0x1250>    ; rclcpp::Parameter::as_string[abi:cxx11]() const
   29110:      	mov	x1, x0
   29114:      	ldr	x0, [sp, #32]
   29118:      	bl	0x581e0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_assign(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   2911c:      	mov	x0, x20
   29120:      	bl	0x45b90 <rclcpp::Parameter::~Parameter()>
   29124:      	ldr	x0, [sp, #976]
   29128:      	cmp	x0, x22
   2912c:      	b.eq	0x2913c <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x97c>
   29130:      	ldr	x1, [sp, #992]
   29134:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   29138:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2913c:      	adrp	x0, 0x83000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0xae4>
   29140:      	add	x1, x0, #3760    ; 0x83eb0 "go_home_status_topic"
   29144:      	mov	x0, x21
   29148:      	bl	0x215c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   2914c:      	mov	x8, x20
   29150:      	mov	x1, x21
   29154:      	mov	x0, x19
   29158:      	bl	0x1d790 <$x+0xbb0>    ; rclcpp::Node::get_parameter(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&) const
   2915c:      	mov	x0, x20
   29160:      	bl	0x1de30 <$x+0x1250>    ; rclcpp::Parameter::as_string[abi:cxx11]() const
   29164:      	mov	x1, x0
   29168:      	ldr	x0, [sp, #40]
   2916c:      	bl	0x581e0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_assign(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   29170:      	mov	x0, x20
   29174:      	bl	0x45b90 <rclcpp::Parameter::~Parameter()>
   29178:      	ldr	x0, [sp, #976]
   2917c:      	cmp	x0, x22
   29180:      	b.eq	0x29190 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x9d0>
   29184:      	ldr	x1, [sp, #992]
   29188:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   2918c:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   29190:      	adrp	x0, 0x83000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0xb38>
   29194:      	add	x1, x0, #3808    ; 0x83ee0 "home_duration_sec"
   29198:      	mov	x0, x21
   2919c:      	bl	0x215c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   291a0:      	mov	x8, x20
   291a4:      	mov	x1, x21
   291a8:      	mov	x0, x19
   291ac:      	bl	0x1d790 <$x+0xbb0>    ; rclcpp::Node::get_parameter(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&) const
   291b0:      	mov	x0, x20
   291b4:      	bl	0x1cf50 <$x+0x370>    ; rclcpp::Parameter::as_double() const
   291b8:      	mov	x0, x20
   291bc:      	str	d0, [x19, #1272]
   291c0:      	bl	0x45b90 <rclcpp::Parameter::~Parameter()>
   291c4:      	ldr	x0, [sp, #976]
   291c8:      	cmp	x0, x22
   291cc:      	b.eq	0x291dc <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0xa1c>
   291d0:      	ldr	x1, [sp, #992]
   291d4:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   291d8:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   291dc:      	adrp	x0, 0x83000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0xb84>
   291e0:      	add	x1, x0, #3832    ; 0x83ef8 "left_home_positions"
   291e4:      	mov	x0, x20
   291e8:      	bl	0x215c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   291ec:      	add	x27, sp, #160
   291f0:      	add	x28, x19, #1280    ; 0x84500 "playback control disabled"
   291f4:      	mov	x8, x27
   291f8:      	mov	x1, x20
   291fc:      	mov	x0, x19
   29200:      	bl	0x23d44 <wujihand_driver::WujiHandDriverNode::read_position_array_parameter(rclcpp::Node&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   29204:      	ldp	q2, q3, [x27]
   29208:      	ldp	q0, q1, [x27, #32]
   2920c:      	ldp	q4, q5, [x27, #64]
   29210:      	stp	q2, q3, [x28]
   29214:      	ldp	q2, q3, [x27, #96]
   29218:      	stp	q0, q1, [x28, #32]
   2921c:      	ldp	q0, q1, [x27, #128]
   29220:      	stp	q4, q5, [x28, #64]
   29224:      	ldr	x1, [sp, #8]
   29228:      	stp	q2, q3, [x28, #96]
   2922c:      	ldr	x0, [sp, #2000]
   29230:      	stp	q0, q1, [x28, #128]
   29234:      	cmp	x0, x1
   29238:      	b.eq	0x29248 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0xa88>
   2923c:      	ldr	x1, [sp, #2016]
   29240:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   29244:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   29248:      	adrp	x0, 0x83000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0xbf0>
   2924c:      	add	x1, x0, #3856    ; 0x83f10 "right_home_positions"
   29250:      	mov	x0, x20
   29254:      	bl	0x215c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   29258:      	add	x28, x19, #1440    ; 0x845a0 "|/src/Apex_Tools/native_ws/src/wujihand_driver/src/wujihand_driver_node.cpp:541] error initializing logging: "
   2925c:      	mov	x8, x27
   29260:      	mov	x1, x20
   29264:      	mov	x0, x19
   29268:      	bl	0x23d44 <wujihand_driver::WujiHandDriverNode::read_position_array_parameter(rclcpp::Node&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   2926c:      	ldp	q2, q3, [x27]
   29270:      	ldp	q0, q1, [x27, #32]
   29274:      	ldp	q4, q5, [x27, #64]
   29278:      	stp	q2, q3, [x28]
   2927c:      	ldp	q2, q3, [x27, #96]
   29280:      	stp	q0, q1, [x28, #32]
   29284:      	ldp	q0, q1, [x27, #128]
   29288:      	stp	q4, q5, [x28, #64]
   2928c:      	ldr	x1, [sp, #8]
   29290:      	stp	q2, q3, [x28, #96]
   29294:      	ldr	x0, [sp, #2000]
   29298:      	stp	q0, q1, [x28, #128]
   2929c:      	cmp	x0, x1
   292a0:      	b.eq	0x292b0 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0xaf0>
   292a4:      	ldr	x1, [sp, #2016]
   292a8:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   292ac:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   292b0:      	ldr	d3, [x19, #1248]
   292b4:      	mov	x0, #9218868437227405311
   292b8:      	fmov	d0, x0
   292bc:      	fabs	d1, d3
   292c0:      	fcmp	d1, d0
   292c4:      	b.hi	0x2b0cc <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x290c>
   292c8:      	ldr	d2, [x19, #1264]
   292cc:      	fabs	d1, d2
   292d0:      	fcmp	d1, d0
   292d4:      	b.hi	0x2b0cc <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x290c>
   292d8:      	ldr	d1, [x19, #1272]
   292dc:      	fabs	d4, d1
   292e0:      	fcmp	d4, d0
   292e4:      	b.hi	0x2b0cc <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x290c>
   292e8:      	ldr	d4, [x19, #1256]
   292ec:      	fabs	d5, d4
   292f0:      	fcmp	d5, d0
   292f4:      	b.hi	0x2b0cc <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x290c>
   292f8:      	fcmpe	d4, #0.0
   292fc:      	b.ls	0x2b0cc <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x290c>
   29300:      	fcmpe	d3, #0.0
   29304:      	b.ls	0x2b0cc <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x290c>
   29308:      	fcmpe	d2, #0.0
   2930c:      	b.ls	0x2b0cc <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x290c>
   29310:      	fcmpe	d1, #0.0
   29314:      	b.ls	0x2b0cc <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x290c>
   29318:      	movi	v0.4s, #0
   2931c:      	add	x3, x19, #1600    ; 0x84640 "[rcutils|/src/Apex_Tools/native_ws/src/wujihand_driver/src/wujihand_driver_node.cpp:355] error initializing logging: "
   29320:      	add	x2, x19, #1784    ; 0x846f8 .rodata
   29324:      	adrp	x1, 0x83000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0xccc>
   29328:      	mov	x0, x23
   2932c:      	add	x1, x1, #2816    ; 0x83b00 "handedness"
   29330:      	stp	q0, q0, [x3]
   29334:      	stp	q0, q0, [x3, #32]
   29338:      	stp	q0, q0, [x3, #64]
   2933c:      	stp	q0, q0, [x3, #96]
   29340:      	stp	q0, q0, [x3, #128]
   29344:      	stp	q0, q0, [x2]
   29348:      	stp	q0, q0, [x2, #32]
   2934c:      	stp	q0, q0, [x2, #64]
   29350:      	stp	q0, q0, [x2, #96]
   29354:      	stp	q0, q0, [x2, #128]
   29358:      	bl	0x215c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   2935c:      	adrp	x0, 0x85000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0xd0c>
   29360:      	add	x1, x0, #448    ; 0x851c0 .rodata
   29364:      	mov	x0, x21
   29368:      	bl	0x215c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   2936c:      	mov	x0, x20
   29370:      	bl	0x22b70 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   29374:      	add	x8, sp, #880
   29378:      	mov	x3, x20
   2937c:      	mov	x2, x21
   29380:      	mov	x1, x23
   29384:      	mov	x0, x19
   29388:      	mov	w4, #0
   2938c:      	bl	0x59740 <auto rclcpp::Node::declare_parameter<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool)>
   29390:      	ldr	x0, [sp, #880]
   29394:      	add	x1, sp, #896
   29398:      	cmp	x0, x1
   2939c:      	b.eq	0x293ac <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0xbec>
   293a0:      	ldr	x1, [sp, #896]
   293a4:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   293a8:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   293ac:      	mov	x0, x20
   293b0:      	bl	0x459e0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   293b4:      	ldr	x0, [sp, #976]
   293b8:      	cmp	x0, x22
   293bc:      	b.eq	0x293cc <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0xc0c>
   293c0:      	ldr	x1, [sp, #992]
   293c4:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   293c8:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   293cc:      	ldr	x0, [sp, #944]
   293d0:      	cmp	x0, x24
   293d4:      	b.eq	0x293e4 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0xc24>
   293d8:      	ldr	x1, [sp, #960]
   293dc:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   293e0:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   293e4:      	adrp	x1, 0x83000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0xd8c>
   293e8:      	mov	x0, x23
   293ec:      	add	x1, x1, #2832    ; 0x83b10 "firmware_version"
   293f0:      	bl	0x215c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   293f4:      	adrp	x0, 0x85000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0xda4>
   293f8:      	add	x1, x0, #448    ; 0x851c0 .rodata
   293fc:      	mov	x0, x21
   29400:      	bl	0x215c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   29404:      	mov	x0, x20
   29408:      	bl	0x22b70 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   2940c:      	add	x8, sp, #912
   29410:      	mov	x3, x20
   29414:      	mov	x2, x21
   29418:      	mov	x1, x23
   2941c:      	mov	x0, x19
   29420:      	mov	w4, #0
   29424:      	bl	0x59740 <auto rclcpp::Node::declare_parameter<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool)>
   29428:      	ldr	x0, [sp, #912]
   2942c:      	add	x1, sp, #928
   29430:      	cmp	x0, x1
   29434:      	b.eq	0x29444 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0xc84>
   29438:      	ldr	x1, [sp, #928]
   2943c:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   29440:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   29444:      	mov	x0, x20
   29448:      	bl	0x459e0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   2944c:      	ldr	x0, [sp, #976]
   29450:      	cmp	x0, x22
   29454:      	b.eq	0x29464 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0xca4>
   29458:      	ldr	x1, [sp, #992]
   2945c:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   29460:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   29464:      	ldr	x0, [sp, #944]
   29468:      	cmp	x0, x24
   2946c:      	b.eq	0x2947c <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0xcbc>
   29470:      	ldr	x1, [sp, #960]
   29474:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   29478:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2947c:      	adrp	x1, 0x83000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0xe24>
   29480:      	mov	x0, x21
   29484:      	add	x1, x1, #2856    ; 0x83b28 "joint_upper_limits"
   29488:      	bl	0x215c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   2948c:      	add	x1, sp, #656
   29490:      	str	xzr, [sp, #672]
   29494:      	mov	x0, #160
   29498:      	stp	xzr, xzr, [x1]
   2949c:      	bl	0x1d500 <$x+0x920>    ; operator new(unsigned long)@GLIBCXX_3.4
   294a0:      	movi	v0.4s, #0
   294a4:      	mov	x1, x0
   294a8:      	add	x2, x1, #160    ; 0x830a0 "_construct null not valid"
   294ac:      	mov	x0, x20
   294b0:      	dup	v1.2d, x1
   294b4:      	str	x2, [sp, #672]
   294b8:      	stp	q0, q0, [x1]
   294bc:      	str	q1, [sp, #656]
   294c0:      	stp	q0, q0, [x1, #32]
   294c4:      	stp	q0, q0, [x1, #64]
   294c8:      	stp	q0, q0, [x1, #96]
   294cc:      	stp	q0, q0, [x1, #128]
   294d0:      	str	x2, [sp, #664]
   294d4:      	bl	0x22b70 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   294d8:      	add	x28, sp, #592
   294dc:      	mov	x3, x20
   294e0:      	mov	x8, x28
   294e4:      	mov	x2, x25
   294e8:      	mov	x1, x21
   294ec:      	mov	x0, x19
   294f0:      	mov	w4, #0
   294f4:      	bl	0x594d0 <auto rclcpp::Node::declare_parameter<std::vector<double, std::allocator<double> > >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::vector<double, std::allocator<double> > const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool)>
   294f8:      	ldr	x0, [sp, #592]
   294fc:      	cbz	x0, 0x2950c <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0xd4c>
   29500:      	ldr	x1, [sp, #608]
   29504:      	sub	x1, x1, x0
   29508:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2950c:      	mov	x0, x20
   29510:      	bl	0x459e0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   29514:      	ldr	x0, [sp, #656]
   29518:      	cbz	x0, 0x29528 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0xd68>
   2951c:      	ldr	x1, [sp, #672]
   29520:      	sub	x1, x1, x0
   29524:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   29528:      	ldr	x0, [sp, #976]
   2952c:      	cmp	x0, x22
   29530:      	b.eq	0x29540 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0xd80>
   29534:      	ldr	x1, [sp, #992]
   29538:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   2953c:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   29540:      	adrp	x1, 0x83000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0xee8>
   29544:      	mov	x0, x21
   29548:      	add	x1, x1, #2936    ; 0x83b78 "joint_lower_limits"
   2954c:      	bl	0x215c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   29550:      	add	x1, sp, #592
   29554:      	str	xzr, [sp, #608]
   29558:      	mov	x0, #160
   2955c:      	stp	xzr, xzr, [x1]
   29560:      	bl	0x1d500 <$x+0x920>    ; operator new(unsigned long)@GLIBCXX_3.4
   29564:      	movi	v0.4s, #0
   29568:      	mov	x1, x0
   2956c:      	add	x2, x1, #160    ; 0x830a0 "_construct null not valid"
   29570:      	mov	x0, x20
   29574:      	dup	v1.2d, x1
   29578:      	str	x2, [sp, #608]
   2957c:      	stp	q0, q0, [x1]
   29580:      	str	q1, [sp, #592]
   29584:      	stp	q0, q0, [x1, #32]
   29588:      	stp	q0, q0, [x1, #64]
   2958c:      	stp	q0, q0, [x1, #96]
   29590:      	stp	q0, q0, [x1, #128]
   29594:      	str	x2, [sp, #600]
   29598:      	bl	0x22b70 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::ParameterDescriptor_(rosidl_runtime_cpp::MessageInitialization) (.constprop.0)>
   2959c:      	mov	x8, x25
   295a0:      	mov	x3, x20
   295a4:      	mov	x2, x28
   295a8:      	mov	x1, x21
   295ac:      	mov	x0, x19
   295b0:      	mov	w4, #0
   295b4:      	bl	0x594d0 <auto rclcpp::Node::declare_parameter<std::vector<double, std::allocator<double> > >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::vector<double, std::allocator<double> > const&, rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> > const&, bool)>
   295b8:      	ldr	x0, [sp, #656]
   295bc:      	cbz	x0, 0x295cc <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0xe0c>
   295c0:      	ldr	x1, [sp, #672]
   295c4:      	sub	x1, x1, x0
   295c8:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   295cc:      	mov	x0, x20
   295d0:      	bl	0x459e0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   295d4:      	ldr	x0, [sp, #592]
   295d8:      	cbz	x0, 0x295e8 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0xe28>
   295dc:      	ldr	x1, [sp, #608]
   295e0:      	sub	x1, x1, x0
   295e4:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   295e8:      	ldr	x0, [sp, #976]
   295ec:      	cmp	x0, x22
   295f0:      	b.eq	0x29600 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0xe40>
   295f4:      	ldr	x1, [sp, #992]
   295f8:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   295fc:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   29600:      	mov	x0, x19
   29604:      	bl	0x279a0 <wujihand_driver::WujiHandDriverNode::connect_hardware()>
   29608:      	tst	w0, #0xff
   2960c:      	b.ne	0x296d4 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0xf14>
   29610:      	adrp	x0, 0xbe000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x10a4>
   29614:      	ldr	x0, [x0, #3840]
   29618:      	ldrb	w0, [x0]
   2961c:      	cbz	w0, 0x2a838 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2078>
   29620:      	mov	x8, x25
   29624:      	mov	x0, x19
   29628:      	bl	0x1dbc0 <$x+0xfe0>    ; rclcpp::Node::get_logger() const
   2962c:      	ldr	x0, [sp, #656]
   29630:      	cbz	x0, 0x29638 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0xe78>
   29634:      	ldr	x0, [x0]
   29638:      	mov	w1, #40
   2963c:      	bl	0x1d3c0 <$x+0x7e0>    ; rcutils_logging_logger_is_enabled_for
   29640:      	ldr	x1, [sp, #664]
   29644:      	and	w20, w0, #0xff
   29648:      	cbz	x1, 0x29654 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0xe94>
   2964c:      	mov	x0, x1
   29650:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   29654:      	cbz	w20, 0x29698 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0xed8>
   29658:      	mov	x8, x25
   2965c:      	mov	x0, x19
   29660:      	bl	0x1dbc0 <$x+0xfe0>    ; rclcpp::Node::get_logger() const
   29664:      	ldr	x2, [sp, #656]
   29668:      	cbz	x2, 0x29670 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0xeb0>
   2966c:      	ldr	x2, [x2]
   29670:      	adrp	x0, 0xbf000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1108>
   29674:      	add	x0, x0, #664    ; 0xbf298 .data
   29678:      	adrp	x3, 0x83000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1020>
   2967c:      	add	x0, x0, #288    ; 0xbf120 .data
   29680:      	add	x3, x3, #4072    ; 0x83fe8 "Failed to connect to WujiHand hardware"
   29684:      	mov	w1, #40
   29688:      	bl	0x1d550 <$x+0x970>    ; rcutils_log
   2968c:      	ldr	x0, [sp, #664]
   29690:      	cbz	x0, 0x29698 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0xed8>
   29694:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   29698:      	mov	x0, #16
   2969c:      	bl	0x1d050 <$x+0x470>    ; __cxa_allocate_exception@CXXABI_1.3
   296a0:      	adrp	x1, 0x84000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x104c>
   296a4:      	mov	x20, x0
   296a8:      	add	x1, x1, #16    ; 0x84010 "Hardware connection failed"
   296ac:      	bl	0x1ceb0 <$x+0x2d0>    ; std::runtime_error::runtime_error(char const*)@GLIBCXX_3.4.21
   296b0:      	adrp	x2, 0xbe000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1144>
   296b4:      	adrp	x1, 0xbe000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1148>
   296b8:      	mov	x0, x20
   296bc:      	ldr	x2, [x2, #3936]
   296c0:      	ldr	x1, [x1, #4072]
   296c4:      	bl	0x1db50 <$x+0xf70>    ; __cxa_throw@CXXABI_1.3
   296c8:      	adrp	x1, 0x83000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1070>
   296cc:      	add	x1, x1, #3576    ; 0x83df8 "/tj"
   296d0:      	b	0x28b80 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x3c0>
   296d4:      	ldr	x1, [sp, #64]
   296d8:      	adrp	x0, 0x84000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1084>
   296dc:      	mov	x8, x20
   296e0:      	add	x0, x0, #48    ; 0x84030 "/hand_"
   296e4:      	bl	0x58760 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(char const*, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   296e8:      	ldr	x0, [sp, #16]
   296ec:      	mov	x1, x20
   296f0:      	bl	0x212c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::operator=(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >&&) (.isra.0)>
   296f4:      	ldr	x1, [sp, #8]
   296f8:      	ldr	x0, [sp, #2000]
   296fc:      	cmp	x0, x1
   29700:      	b.eq	0x29710 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0xf50>
   29704:      	ldr	x1, [sp, #2016]
   29708:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   2970c:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   29710:      	ldr	x0, [sp, #16]
   29714:      	adrp	x1, 0x84000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x10c0>
   29718:      	mov	x8, x23
   2971c:      	add	x1, x1, #56    ; 0x84038 "/joint_states"
   29720:      	bl	0x5d950 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, char const*)>
   29724:      	adrp	x0, 0x90000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1100>
   29728:      	add	x0, x0, #1520    ; 0x905f0 "message_age"
   2972c:      	add	x0, x0, #104    ; 0x90068 "KN8std_msgs3msg5Bool_ISaIvEEEEEE"
   29730:      	bl	0x1cd70 <$x+0x190>    ; rclcpp::QoSInitialization::from_rmw(rmw_qos_profile_s const&)
   29734:      	add	x2, sp, #512
   29738:      	stp	x0, x1, [x2, #80]
   2973c:      	mov	x1, x28
   29740:      	mov	x0, x25
   29744:      	bl	0x1dc50 <$x+0x1070>    ; rclcpp::SensorDataQoS::SensorDataQoS(rclcpp::QoSInitialization const&)
   29748:      	mov	x0, #2
   2974c:      	str	x0, [sp, #2000]
   29750:      	add	x0, sp, #2208
   29754:      	add	x2, sp, #2208
   29758:      	movi	v0.4s, #0
   2975c:      	add	x27, sp, #2160
   29760:      	mov	x1, #1
   29764:      	stp	xzr, xzr, [x0, #-200]
   29768:      	mov	x0, x19
   2976c:      	str	xzr, [sp, #2024]
   29770:      	str	xzr, [sp, #2032]
   29774:      	stp	xzr, xzr, [x2, #-168]
   29778:      	str	xzr, [sp, #2056]
   2977c:      	str	xzr, [sp, #2064]
   29780:      	stp	xzr, xzr, [x2, #-136]
   29784:      	str	xzr, [sp, #2088]
   29788:      	str	xzr, [sp, #2096]
   2978c:      	str	x1, [sp, #2104]
   29790:      	str	q0, [sp, #2112]
   29794:      	str	q0, [sp, #2128]
   29798:      	str	x27, [sp, #2144]
   2979c:      	str	xzr, [sp, #2152]
   297a0:      	strb	wzr, [sp, #2160]
   297a4:      	str	q0, [sp, #2176]
   297a8:      	str	xzr, [sp, #2192]
   297ac:      	stp	xzr, xzr, [x2, #-8]
   297b0:      	str	xzr, [sp, #2216]
   297b4:      	str	xzr, [sp, #2224]
   297b8:      	stur	q0, [x2, #24]
   297bc:      	stur	q0, [x2, #40]
   297c0:      	stur	q0, [x2, #56]
   297c4:      	bl	0x1cd60 <$x+0x180>    ; rclcpp::Node::get_sub_namespace[abi:cxx11]() const
   297c8:      	mov	x1, x0
   297cc:      	mov	x8, x21
   297d0:      	mov	x0, x23
   297d4:      	bl	0x5daa0 <rclcpp::extend_name_with_sub_namespace(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   297d8:      	add	x8, sp, #368
   297dc:      	mov	x4, x20
   297e0:      	mov	x3, x25
   297e4:      	mov	x2, x21
   297e8:      	mov	x1, x19
   297ec:      	mov	x0, x19
   297f0:      	bl	0x60af0 <std::shared_ptr<rclcpp::Publisher<sensor_msgs::msg::JointState_<std::allocator<void> >, std::allocator<void> > > rclcpp::detail::create_publisher<sensor_msgs::msg::JointState_<std::allocator<void> >, std::allocator<void>, rclcpp::Publisher<sensor_msgs::msg::JointState_<std::allocator<void> >, std::allocator<void> >, rclcpp::Node, rclcpp::Node>(rclcpp::Node&, rclcpp::Node&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::QoS const&, rclcpp::PublisherOptionsWithAllocator<std::allocator<void> > const&)>
   297f4:      	ldr	x0, [sp, #976]
   297f8:      	cmp	x0, x22
   297fc:      	b.eq	0x2980c <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x104c>
   29800:      	ldr	x1, [sp, #992]
   29804:      	add	x1, x1, #1    ; 0x84001 "Hand hardware"
   29808:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2980c:      	ldr	q0, [sp, #368]
   29810:      	stp	xzr, xzr, [sp, #368]
   29814:      	ldr	x0, [x19, #920]
   29818:      	str	q0, [x19, #912]
   2981c:      	cbz	x0, 0x29830 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1070>
   29820:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   29824:      	ldr	x0, [sp, #376]
   29828:      	cbz	x0, 0x29830 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1070>
   2982c:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   29830:      	mov	x0, x20
   29834:      	bl	0x4f0d0 <rclcpp::PublisherOptionsWithAllocator<std::allocator<void> >::~PublisherOptionsWithAllocator()>
   29838:      	ldr	x0, [sp, #944]
   2983c:      	cmp	x0, x24
   29840:      	b.eq	0x29850 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1090>
   29844:      	ldr	x1, [sp, #960]
   29848:      	add	x1, x1, #1    ; 0x84001 "Hand hardware"
   2984c:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   29850:      	ldr	x0, [sp, #16]
   29854:      	adrp	x1, 0x84000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1200>
   29858:      	mov	x8, x23
   2985c:      	add	x1, x1, #72    ; 0x84048 "/hand_diagnostics"
   29860:      	bl	0x5d950 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, char const*)>
   29864:      	mov	x0, x25
   29868:      	mov	x1, #10
   2986c:      	bl	0x1db90 <$x+0xfb0>    ; rclcpp::QoS::QoS(unsigned long)
   29870:      	add	x0, sp, #2208
   29874:      	add	x1, sp, #2208
   29878:      	movi	v0.4s, #0
   2987c:      	stp	xzr, xzr, [x0, #-200]
   29880:      	mov	x0, #2
   29884:      	str	x0, [sp, #2000]
   29888:      	mov	x0, #1
   2988c:      	str	xzr, [sp, #2024]
   29890:      	str	xzr, [sp, #2032]
   29894:      	stp	xzr, xzr, [x1, #-168]
   29898:      	str	xzr, [sp, #2056]
   2989c:      	str	xzr, [sp, #2064]
   298a0:      	stp	xzr, xzr, [x1, #-136]
   298a4:      	str	xzr, [sp, #2088]
   298a8:      	str	xzr, [sp, #2096]
   298ac:      	str	x0, [sp, #2104]
   298b0:      	mov	x0, x19
   298b4:      	str	q0, [sp, #2112]
   298b8:      	str	q0, [sp, #2128]
   298bc:      	str	x27, [sp, #2144]
   298c0:      	str	xzr, [sp, #2152]
   298c4:      	strb	wzr, [sp, #2160]
   298c8:      	str	q0, [sp, #2176]
   298cc:      	str	xzr, [sp, #2192]
   298d0:      	stp	xzr, xzr, [x1, #-8]
   298d4:      	str	xzr, [sp, #2216]
   298d8:      	str	xzr, [sp, #2224]
   298dc:      	stur	q0, [x1, #24]
   298e0:      	stur	q0, [x1, #40]
   298e4:      	stur	q0, [x1, #56]
   298e8:      	bl	0x1cd60 <$x+0x180>    ; rclcpp::Node::get_sub_namespace[abi:cxx11]() const
   298ec:      	mov	x1, x0
   298f0:      	mov	x8, x21
   298f4:      	mov	x0, x23
   298f8:      	bl	0x5daa0 <rclcpp::extend_name_with_sub_namespace(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   298fc:      	add	x8, sp, #384
   29900:      	mov	x4, x20
   29904:      	mov	x3, x25
   29908:      	mov	x2, x21
   2990c:      	mov	x1, x19
   29910:      	mov	x0, x19
   29914:      	bl	0x60ff0 <std::shared_ptr<rclcpp::Publisher<wujihand_msgs::msg::HandDiagnostics_<std::allocator<void> >, std::allocator<void> > > rclcpp::detail::create_publisher<wujihand_msgs::msg::HandDiagnostics_<std::allocator<void> >, std::allocator<void>, rclcpp::Publisher<wujihand_msgs::msg::HandDiagnostics_<std::allocator<void> >, std::allocator<void> >, rclcpp::Node, rclcpp::Node>(rclcpp::Node&, rclcpp::Node&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::QoS const&, rclcpp::PublisherOptionsWithAllocator<std::allocator<void> > const&)>
   29918:      	ldr	x0, [sp, #976]
   2991c:      	cmp	x0, x22
   29920:      	b.eq	0x29930 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1170>
   29924:      	ldr	x1, [sp, #992]
   29928:      	add	x1, x1, #1    ; 0x84001 "Hand hardware"
   2992c:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   29930:      	ldr	q0, [sp, #384]
   29934:      	stp	xzr, xzr, [sp, #384]
   29938:      	ldr	x0, [x19, #936]
   2993c:      	str	q0, [x19, #928]
   29940:      	cbz	x0, 0x29954 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1194>
   29944:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   29948:      	ldr	x0, [sp, #392]
   2994c:      	cbz	x0, 0x29954 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1194>
   29950:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   29954:      	mov	x0, x20
   29958:      	bl	0x4f0d0 <rclcpp::PublisherOptionsWithAllocator<std::allocator<void> >::~PublisherOptionsWithAllocator()>
   2995c:      	ldr	x0, [sp, #944]
   29960:      	cmp	x0, x24
   29964:      	b.eq	0x29974 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x11b4>
   29968:      	ldr	x1, [sp, #960]
   2996c:      	add	x1, x1, #1    ; 0x84001 "Hand hardware"
   29970:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   29974:      	ldr	x0, [sp, #16]
   29978:      	adrp	x1, 0x84000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1324>
   2997c:      	mov	x8, x21
   29980:      	add	x1, x1, #96    ; 0x84060 "/joint_commands"
   29984:      	bl	0x5d950 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, char const*)>
   29988:      	adrp	x0, 0x90000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1364>
   2998c:      	add	x0, x0, #1520    ; 0x905f0 "message_age"
   29990:      	add	x0, x0, #104    ; 0x90068 "KN8std_msgs3msg5Bool_ISaIvEEEEEE"
   29994:      	bl	0x1cd70 <$x+0x190>    ; rclcpp::QoSInitialization::from_rmw(rmw_qos_profile_s const&)
   29998:      	add	x2, sp, #512
   2999c:      	stp	x0, x1, [x2, #32]
   299a0:      	mov	x0, x25
   299a4:      	ldr	x1, [sp, #72]
   299a8:      	bl	0x1dc50 <$x+0x1070>    ; rclcpp::SensorDataQoS::SensorDataQoS(rclcpp::QoSInitialization const&)
   299ac:      	adrp	x0, 0x2c000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x11f8>
   299b0:      	add	x0, x0, #704
   299b4:      	str	x0, [sp, #592]
   299b8:      	mov	x0, x20
   299bc:      	str	xzr, [sp, #600]
   299c0:      	str	x19, [sp, #608]
   299c4:      	bl	0x46380 <rclcpp::SubscriptionOptionsBase::SubscriptionOptionsBase()>
   299c8:      	movi	v0.4s, #0
   299cc:      	mov	x0, #24
   299d0:      	str	q0, [sp, #2368]
   299d4:      	str	q0, [sp, #2384]
   299d8:      	str	q0, [sp, #2400]
   299dc:      	bl	0x1d500 <$x+0x920>    ; operator new(unsigned long)@GLIBCXX_3.4
   299e0:      	mov	x24, x0
   299e4:      	movi	v0.2s, #1
   299e8:      	adrp	x0, 0xba000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x146c>
   299ec:      	add	x1, x0, #456    ; 0xba1c8 .data.rel.ro
   299f0:      	mov	x0, #144
   299f4:      	str	x1, [x24]
   299f8:      	str	xzr, [sp, #568]
   299fc:      	str	d0, [x24, #8]
   29a00:      	bl	0x1d500 <$x+0x920>    ; operator new(unsigned long)@GLIBCXX_3.4
   29a04:      	movi	v1.2s, #1
   29a08:      	mov	x23, x0
   29a0c:      	mov	x27, x0
   29a10:      	adrp	x0, 0xba000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1494>
   29a14:      	movi	v0.4s, #0
   29a18:      	add	x0, x0, #512    ; 0xba200 .data.rel.ro
   29a1c:      	adrp	x1, 0xb9000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x149c>
   29a20:      	add	x1, x1, #3104    ; 0xb9c20 .data.rel.ro
   29a24:      	str	d1, [x23, #8]
   29a28:      	str	x0, [x27], #16
   29a2c:      	mov	x0, #24
   29a30:      	stp	x1, xzr, [x23, #16]
   29a34:      	str	xzr, [x23, #32]
   29a38:      	str	q0, [x23, #48]
   29a3c:      	stur	q0, [x23, #72]
   29a40:      	str	xzr, [x27, #80]
   29a44:      	bl	0x1d500 <$x+0x920>    ; operator new(unsigned long)@GLIBCXX_3.4
   29a48:      	movi	v0.2s, #1
   29a4c:      	mov	x1, x0
   29a50:      	mov	x2, x0
   29a54:      	adrp	x0, 0xba000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x14d8>
   29a58:      	add	x3, x0, #1912    ; 0xba778 .data.rel.ro
   29a5c:      	ldr	x0, [x23, #32]
   29a60:      	str	d0, [x1, #8]
   29a64:      	str	x3, [x2], #16
   29a68:      	stp	x2, x1, [x23, #24]
   29a6c:      	cbz	x0, 0x29a74 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x12b4>
   29a70:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   29a74:      	mov	x0, #24
   29a78:      	bl	0x1d500 <$x+0x920>    ; operator new(unsigned long)@GLIBCXX_3.4
   29a7c:      	movi	v0.2s, #1
   29a80:      	mov	x1, x0
   29a84:      	mov	x2, x0
   29a88:      	adrp	x0, 0xba000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x150c>
   29a8c:      	add	x3, x0, #1968    ; 0xba7b0 .data.rel.ro
   29a90:      	ldr	x0, [x23, #56]
   29a94:      	str	d0, [x1, #8]
   29a98:      	str	x3, [x2], #16
   29a9c:      	stp	x2, x1, [x23, #48]
   29aa0:      	cbz	x0, 0x29aa8 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x12e8>
   29aa4:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   29aa8:      	mov	x0, #24
   29aac:      	bl	0x1d500 <$x+0x920>    ; operator new(unsigned long)@GLIBCXX_3.4
   29ab0:      	movi	v0.2s, #1
   29ab4:      	mov	x1, x0
   29ab8:      	mov	x2, x0
   29abc:      	adrp	x0, 0xba000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1540>
   29ac0:      	add	x3, x0, #2024    ; 0xba7e8 .data.rel.ro
   29ac4:      	ldr	x0, [x23, #80]
   29ac8:      	str	d0, [x1, #8]
   29acc:      	str	x3, [x2], #16
   29ad0:      	stp	x2, x1, [x23, #72]
   29ad4:      	cbz	x0, 0x29adc <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x131c>
   29ad8:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   29adc:      	add	x0, x23, #104
   29ae0:      	mov	x8, x26
   29ae4:      	str	x0, [sp, #152]
   29ae8:      	bl	0x1d4b0 <$x+0x8d0>    ; rcutils_get_default_allocator
   29aec:      	ldp	q0, q1, [x26]
   29af0:      	add	x2, x23, #104
   29af4:      	ldr	x1, [x26, #32]
   29af8:      	str	x1, [x23, #136]
   29afc:      	mov	x0, x24
   29b00:      	stp	q0, q1, [x2]
   29b04:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   29b08:      	ldr	x5, [sp, #80]
   29b0c:      	add	x8, sp, #400
   29b10:      	mov	x4, x20
   29b14:      	mov	x3, x28
   29b18:      	mov	x2, x25
   29b1c:      	mov	x1, x21
   29b20:      	mov	x0, x19
   29b24:      	str	x27, [sp, #568]
   29b28:      	str	x23, [sp, #576]
   29b2c:      	bl	0x7d520 <std::shared_ptr<rclcpp::Subscription<sensor_msgs::msg::JointState_<std::allocator<void> >, std::allocator<void>, sensor_msgs::msg::JointState_<std::allocator<void> >, sensor_msgs::msg::JointState_<std::allocator<void> >, rclcpp::message_memory_strategy::MessageMemoryStrategy<sensor_msgs::msg::JointState_<std::allocator<void> >, std::allocator<void> > > > rclcpp::Node::create_subscription<sensor_msgs::msg::JointState_<std::allocator<void> >, std::_Bind<void (wujihand_driver::WujiHandDriverNode::* (wujihand_driver::WujiHandDriverNode*, std::_Placeholder<1>))(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)>, std::allocator<void>, rclcpp::Subscription<sensor_msgs::msg::JointState_<std::allocator<void> >, std::allocator<void>, sensor_msgs::msg::JointState_<std::allocator<void> >, sensor_msgs::msg::JointState_<std::allocator<void> >, rclcpp::message_memory_strategy::MessageMemoryStrategy<sensor_msgs::msg::JointState_<std::allocator<void> >, std::allocator<void> > >, rclcpp::message_memory_strategy::MessageMemoryStrategy<sensor_msgs::msg::JointState_<std::allocator<void> >, std::allocator<void> > >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::QoS const&, std::_Bind<void (wujihand_driver::WujiHandDriverNode::* (wujihand_driver::WujiHandDriverNode*, std::_Placeholder<1>))(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)>&&, rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void> > const&, rclcpp::message_memory_strategy::MessageMemoryStrategy<sensor_msgs::msg::JointState_<std::allocator<void> >, std::allocator<void> >::SharedPtr)>
   29b30:      	ldr	q0, [sp, #400]
   29b34:      	stp	xzr, xzr, [sp, #400]
   29b38:      	ldr	x0, [x19, #952]
   29b3c:      	str	q0, [x19, #944]
   29b40:      	cbz	x0, 0x29b54 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1394>
   29b44:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   29b48:      	ldr	x0, [sp, #408]
   29b4c:      	cbz	x0, 0x29b54 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1394>
   29b50:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   29b54:      	ldr	x0, [sp, #576]
   29b58:      	cbz	x0, 0x29b60 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x13a0>
   29b5c:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   29b60:      	mov	x0, x20
   29b64:      	bl	0x471a0 <rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void> >::~SubscriptionOptionsWithAllocator()>
   29b68:      	ldr	x0, [sp, #976]
   29b6c:      	cmp	x0, x22
   29b70:      	b.eq	0x29b80 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x13c0>
   29b74:      	ldr	x1, [sp, #992]
   29b78:      	add	x1, x1, #1    ; 0xb9001 .data.rel.ro
   29b7c:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   29b80:      	ldr	x0, [sp, #16]
   29b84:      	adrp	x1, 0x84000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1530>
   29b88:      	mov	x8, x21
   29b8c:      	add	x1, x1, #112    ; 0x84070 "/joint_commands_playback"
   29b90:      	bl	0x5d950 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, char const*)>
   29b94:      	adrp	x0, 0x90000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1570>
   29b98:      	add	x0, x0, #1520    ; 0x905f0 "message_age"
   29b9c:      	add	x0, x0, #104    ; 0x90068 "KN8std_msgs3msg5Bool_ISaIvEEEEEE"
   29ba0:      	bl	0x1cd70 <$x+0x190>    ; rclcpp::QoSInitialization::from_rmw(rmw_qos_profile_s const&)
   29ba4:      	mov	x2, x0
   29ba8:      	add	x0, sp, #512
   29bac:      	mov	x3, x1
   29bb0:      	ldr	x1, [sp, #72]
   29bb4:      	stp	x2, x3, [x0, #32]
   29bb8:      	mov	x0, x25
   29bbc:      	bl	0x1dc50 <$x+0x1070>    ; rclcpp::SensorDataQoS::SensorDataQoS(rclcpp::QoSInitialization const&)
   29bc0:      	adrp	x0, 0x2c000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x140c>
   29bc4:      	add	x0, x0, #1088
   29bc8:      	str	x0, [sp, #592]
   29bcc:      	mov	x0, x20
   29bd0:      	str	xzr, [sp, #600]
   29bd4:      	str	x19, [sp, #608]
   29bd8:      	bl	0x46380 <rclcpp::SubscriptionOptionsBase::SubscriptionOptionsBase()>
   29bdc:      	movi	v0.4s, #0
   29be0:      	mov	x0, #24
   29be4:      	str	q0, [sp, #2368]
   29be8:      	str	q0, [sp, #2384]
   29bec:      	str	q0, [sp, #2400]
   29bf0:      	bl	0x1d500 <$x+0x920>    ; operator new(unsigned long)@GLIBCXX_3.4
   29bf4:      	mov	x24, x0
   29bf8:      	movi	v0.2s, #1
   29bfc:      	adrp	x0, 0xba000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1680>
   29c00:      	add	x1, x0, #456    ; 0xba1c8 .data.rel.ro
   29c04:      	mov	x0, #144
   29c08:      	str	x1, [x24]
   29c0c:      	str	xzr, [sp, #568]
   29c10:      	str	d0, [x24, #8]
   29c14:      	bl	0x1d500 <$x+0x920>    ; operator new(unsigned long)@GLIBCXX_3.4
   29c18:      	movi	v1.2s, #1
   29c1c:      	mov	x23, x0
   29c20:      	mov	x27, x23
   29c24:      	adrp	x0, 0xba000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x16a8>
   29c28:      	movi	v0.4s, #0
   29c2c:      	add	x2, x0, #512    ; 0xba200 .data.rel.ro
   29c30:      	adrp	x0, 0xb9000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x16b0>
   29c34:      	add	x1, x0, #3104    ; 0xb9c20 .data.rel.ro
   29c38:      	str	d1, [x23, #8]
   29c3c:      	mov	x0, #24
   29c40:      	str	x2, [x27], #16
   29c44:      	stp	x1, xzr, [x23, #16]
   29c48:      	str	xzr, [x23, #32]
   29c4c:      	str	q0, [x23, #48]
   29c50:      	stur	q0, [x23, #72]
   29c54:      	str	xzr, [x27, #80]
   29c58:      	bl	0x1d500 <$x+0x920>    ; operator new(unsigned long)@GLIBCXX_3.4
   29c5c:      	movi	v0.2s, #1
   29c60:      	mov	x2, x0
   29c64:      	mov	x3, x2
   29c68:      	adrp	x0, 0xba000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x16ec>
   29c6c:      	add	x1, x0, #1912    ; 0xba778 .data.rel.ro
   29c70:      	ldr	x0, [x23, #32]
   29c74:      	str	d0, [x2, #8]
   29c78:      	str	x1, [x3], #16
   29c7c:      	stp	x3, x2, [x23, #24]
   29c80:      	cbz	x0, 0x29c88 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x14c8>
   29c84:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   29c88:      	mov	x0, #24
   29c8c:      	bl	0x1d500 <$x+0x920>    ; operator new(unsigned long)@GLIBCXX_3.4
   29c90:      	movi	v0.2s, #1
   29c94:      	mov	x1, x0
   29c98:      	mov	x2, x1
   29c9c:      	adrp	x0, 0xba000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1720>
   29ca0:      	add	x3, x0, #1968    ; 0xba7b0 .data.rel.ro
   29ca4:      	ldr	x0, [x23, #56]
   29ca8:      	str	d0, [x1, #8]
   29cac:      	str	x3, [x2], #16
   29cb0:      	stp	x2, x1, [x23, #48]
   29cb4:      	cbz	x0, 0x29cbc <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x14fc>
   29cb8:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   29cbc:      	mov	x0, #24
   29cc0:      	bl	0x1d500 <$x+0x920>    ; operator new(unsigned long)@GLIBCXX_3.4
   29cc4:      	movi	v0.2s, #1
   29cc8:      	mov	x1, x0
   29ccc:      	mov	x2, x1
   29cd0:      	adrp	x0, 0xba000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1754>
   29cd4:      	add	x3, x0, #2024    ; 0xba7e8 .data.rel.ro
   29cd8:      	ldr	x0, [x23, #80]
   29cdc:      	str	d0, [x1, #8]
   29ce0:      	str	x3, [x2], #16
   29ce4:      	stp	x2, x1, [x23, #72]
   29ce8:      	cbz	x0, 0x29cf0 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1530>
   29cec:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   29cf0:      	add	x0, x23, #104
   29cf4:      	mov	x8, x26
   29cf8:      	str	x0, [sp, #72]
   29cfc:      	bl	0x1d4b0 <$x+0x8d0>    ; rcutils_get_default_allocator
   29d00:      	ldp	q0, q1, [x26]
   29d04:      	add	x2, x23, #104
   29d08:      	ldr	x1, [x26, #32]
   29d0c:      	str	x1, [x23, #136]
   29d10:      	mov	x0, x24
   29d14:      	stp	q0, q1, [x2]
   29d18:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   29d1c:      	ldr	x5, [sp, #80]
   29d20:      	add	x8, sp, #416
   29d24:      	mov	x4, x20
   29d28:      	mov	x3, x28
   29d2c:      	mov	x2, x25
   29d30:      	mov	x1, x21
   29d34:      	mov	x0, x19
   29d38:      	str	x27, [sp, #568]
   29d3c:      	str	x23, [sp, #576]
   29d40:      	bl	0x7d520 <std::shared_ptr<rclcpp::Subscription<sensor_msgs::msg::JointState_<std::allocator<void> >, std::allocator<void>, sensor_msgs::msg::JointState_<std::allocator<void> >, sensor_msgs::msg::JointState_<std::allocator<void> >, rclcpp::message_memory_strategy::MessageMemoryStrategy<sensor_msgs::msg::JointState_<std::allocator<void> >, std::allocator<void> > > > rclcpp::Node::create_subscription<sensor_msgs::msg::JointState_<std::allocator<void> >, std::_Bind<void (wujihand_driver::WujiHandDriverNode::* (wujihand_driver::WujiHandDriverNode*, std::_Placeholder<1>))(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)>, std::allocator<void>, rclcpp::Subscription<sensor_msgs::msg::JointState_<std::allocator<void> >, std::allocator<void>, sensor_msgs::msg::JointState_<std::allocator<void> >, sensor_msgs::msg::JointState_<std::allocator<void> >, rclcpp::message_memory_strategy::MessageMemoryStrategy<sensor_msgs::msg::JointState_<std::allocator<void> >, std::allocator<void> > >, rclcpp::message_memory_strategy::MessageMemoryStrategy<sensor_msgs::msg::JointState_<std::allocator<void> >, std::allocator<void> > >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::QoS const&, std::_Bind<void (wujihand_driver::WujiHandDriverNode::* (wujihand_driver::WujiHandDriverNode*, std::_Placeholder<1>))(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)>&&, rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void> > const&, rclcpp::message_memory_strategy::MessageMemoryStrategy<sensor_msgs::msg::JointState_<std::allocator<void> >, std::allocator<void> >::SharedPtr)>
   29d44:      	ldr	q0, [sp, #416]
   29d48:      	stp	xzr, xzr, [sp, #416]
   29d4c:      	ldr	x0, [x19, #968]
   29d50:      	str	q0, [x19, #960]
   29d54:      	cbz	x0, 0x29d68 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x15a8>
   29d58:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   29d5c:      	ldr	x0, [sp, #424]
   29d60:      	cbz	x0, 0x29d68 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x15a8>
   29d64:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   29d68:      	ldr	x0, [sp, #576]
   29d6c:      	cbz	x0, 0x29d74 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x15b4>
   29d70:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   29d74:      	mov	x0, x20
   29d78:      	bl	0x471a0 <rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void> >::~SubscriptionOptionsWithAllocator()>
   29d7c:      	ldr	x0, [sp, #976]
   29d80:      	cmp	x0, x22
   29d84:      	b.eq	0x29d94 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x15d4>
   29d88:      	ldr	x1, [sp, #992]
   29d8c:      	add	x1, x1, #1    ; 0x84001 "Hand hardware"
   29d90:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   29d94:      	mov	x0, x25
   29d98:      	mov	x1, #10
   29d9c:      	bl	0x1db90 <$x+0xfb0>    ; rclcpp::QoS::QoS(unsigned long)
   29da0:      	adrp	x0, 0x22000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x15c4>
   29da4:      	add	x0, x0, #1876
   29da8:      	str	x0, [sp, #592]
   29dac:      	mov	x0, x20
   29db0:      	str	xzr, [sp, #600]
   29db4:      	str	x19, [sp, #608]
   29db8:      	bl	0x46380 <rclcpp::SubscriptionOptionsBase::SubscriptionOptionsBase()>
   29dbc:      	movi	v0.4s, #0
   29dc0:      	mov	x0, #24
   29dc4:      	str	q0, [sp, #2368]
   29dc8:      	str	q0, [sp, #2384]
   29dcc:      	str	q0, [sp, #2400]
   29dd0:      	bl	0x1d500 <$x+0x920>    ; operator new(unsigned long)@GLIBCXX_3.4
   29dd4:      	mov	x24, x0
   29dd8:      	movi	v0.2s, #1
   29ddc:      	adrp	x0, 0xba000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1860>
   29de0:      	add	x1, x0, #456    ; 0xba1c8 .data.rel.ro
   29de4:      	mov	x0, #144
   29de8:      	str	x1, [x24]
   29dec:      	str	xzr, [sp, #568]
   29df0:      	str	d0, [x24, #8]
   29df4:      	bl	0x1d500 <$x+0x920>    ; operator new(unsigned long)@GLIBCXX_3.4
   29df8:      	movi	v1.2s, #1
   29dfc:      	mov	x23, x0
   29e00:      	mov	x27, x0
   29e04:      	adrp	x0, 0xba000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1888>
   29e08:      	movi	v0.4s, #0
   29e0c:      	add	x0, x0, #568    ; 0xba238 .data.rel.ro
   29e10:      	adrp	x1, 0xb9000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1890>
   29e14:      	add	x1, x1, #3272    ; 0xb9cc8 .data.rel.ro
   29e18:      	str	d1, [x23, #8]
   29e1c:      	str	x0, [x27], #16
   29e20:      	mov	x0, #24
   29e24:      	stp	x1, xzr, [x23, #16]
   29e28:      	str	xzr, [x23, #32]
   29e2c:      	str	q0, [x23, #48]
   29e30:      	stur	q0, [x23, #72]
   29e34:      	str	xzr, [x27, #80]
   29e38:      	bl	0x1d500 <$x+0x920>    ; operator new(unsigned long)@GLIBCXX_3.4
   29e3c:      	movi	v0.2s, #1
   29e40:      	mov	x1, x0
   29e44:      	mov	x2, x0
   29e48:      	adrp	x0, 0xba000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x18cc>
   29e4c:      	add	x3, x0, #2080    ; 0xba820 .data.rel.ro
   29e50:      	ldr	x0, [x23, #32]
   29e54:      	str	d0, [x1, #8]
   29e58:      	str	x3, [x2], #16
   29e5c:      	stp	x2, x1, [x23, #24]
   29e60:      	cbz	x0, 0x29e68 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x16a8>
   29e64:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   29e68:      	mov	x0, #24
   29e6c:      	bl	0x1d500 <$x+0x920>    ; operator new(unsigned long)@GLIBCXX_3.4
   29e70:      	movi	v0.2s, #1
   29e74:      	mov	x1, x0
   29e78:      	mov	x2, x1
   29e7c:      	adrp	x0, 0xba000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1900>
   29e80:      	add	x3, x0, #1968    ; 0xba7b0 .data.rel.ro
   29e84:      	ldr	x0, [x23, #56]
   29e88:      	str	d0, [x1, #8]
   29e8c:      	str	x3, [x2], #16
   29e90:      	stp	x2, x1, [x23, #48]
   29e94:      	cbz	x0, 0x29e9c <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x16dc>
   29e98:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   29e9c:      	mov	x0, #24
   29ea0:      	bl	0x1d500 <$x+0x920>    ; operator new(unsigned long)@GLIBCXX_3.4
   29ea4:      	movi	v0.2s, #1
   29ea8:      	mov	x1, x0
   29eac:      	mov	x2, x1
   29eb0:      	adrp	x0, 0xba000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1934>
   29eb4:      	add	x3, x0, #2024    ; 0xba7e8 .data.rel.ro
   29eb8:      	ldr	x0, [x23, #80]
   29ebc:      	str	d0, [x1, #8]
   29ec0:      	str	x3, [x2], #16
   29ec4:      	stp	x2, x1, [x23, #72]
   29ec8:      	cbz	x0, 0x29ed0 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1710>
   29ecc:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   29ed0:      	add	x0, x23, #104
   29ed4:      	mov	x8, x26
   29ed8:      	str	x0, [sp, #72]
   29edc:      	bl	0x1d4b0 <$x+0x8d0>    ; rcutils_get_default_allocator
   29ee0:      	ldp	q0, q1, [x26]
   29ee4:      	add	x2, x23, #104
   29ee8:      	ldr	x1, [x26, #32]
   29eec:      	str	x1, [x23, #136]
   29ef0:      	mov	x0, x24
   29ef4:      	stp	q0, q1, [x2]
   29ef8:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   29efc:      	ldr	x1, [sp, #24]
   29f00:      	add	x8, sp, #432
   29f04:      	ldr	x5, [sp, #80]
   29f08:      	mov	x4, x20
   29f0c:      	mov	x3, x28
   29f10:      	mov	x2, x25
   29f14:      	mov	x0, x19
   29f18:      	str	x27, [sp, #568]
   29f1c:      	str	x23, [sp, #576]
   29f20:      	bl	0x7b920 <std::shared_ptr<rclcpp::Subscription<std_msgs::msg::Bool_<std::allocator<void> >, std::allocator<void>, std_msgs::msg::Bool_<std::allocator<void> >, std_msgs::msg::Bool_<std::allocator<void> >, rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Bool_<std::allocator<void> >, std::allocator<void> > > > rclcpp::Node::create_subscription<std_msgs::msg::Bool_<std::allocator<void> >, std::_Bind<void (wujihand_driver::WujiHandDriverNode::* (wujihand_driver::WujiHandDriverNode*, std::_Placeholder<1>))(std::shared_ptr<std_msgs::msg::Bool_<std::allocator<void> > >)>, std::allocator<void>, rclcpp::Subscription<std_msgs::msg::Bool_<std::allocator<void> >, std::allocator<void>, std_msgs::msg::Bool_<std::allocator<void> >, std_msgs::msg::Bool_<std::allocator<void> >, rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Bool_<std::allocator<void> >, std::allocator<void> > >, rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Bool_<std::allocator<void> >, std::allocator<void> > >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::QoS const&, std::_Bind<void (wujihand_driver::WujiHandDriverNode::* (wujihand_driver::WujiHandDriverNode*, std::_Placeholder<1>))(std::shared_ptr<std_msgs::msg::Bool_<std::allocator<void> > >)>&&, rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void> > const&, rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Bool_<std::allocator<void> >, std::allocator<void> >::SharedPtr)>
   29f24:      	ldr	q0, [sp, #432]
   29f28:      	stp	xzr, xzr, [sp, #432]
   29f2c:      	ldr	x0, [x19, #984]
   29f30:      	str	q0, [x19, #976]
   29f34:      	cbz	x0, 0x29f48 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1788>
   29f38:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   29f3c:      	ldr	x0, [sp, #440]
   29f40:      	cbz	x0, 0x29f48 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1788>
   29f44:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   29f48:      	ldr	x0, [sp, #576]
   29f4c:      	cbz	x0, 0x29f54 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1794>
   29f50:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   29f54:      	mov	x0, x20
   29f58:      	bl	0x471a0 <rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void> >::~SubscriptionOptionsWithAllocator()>
   29f5c:      	mov	x0, x25
   29f60:      	mov	x1, #1
   29f64:      	bl	0x1db90 <$x+0xfb0>    ; rclcpp::QoS::QoS(unsigned long)
   29f68:      	mov	x0, x25
   29f6c:      	bl	0x1d2b0 <$x+0x6d0>    ; rclcpp::QoS::reliable()
   29f70:      	bl	0x1dba0 <$x+0xfc0>    ; rclcpp::QoS::transient_local()
   29f74:      	adrp	x1, 0x22000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1798>
   29f78:      	add	x1, x1, #1856
   29f7c:      	str	x0, [sp, #72]
   29f80:      	mov	x0, x20
   29f84:      	str	x1, [sp, #592]
   29f88:      	str	xzr, [sp, #600]
   29f8c:      	str	x19, [sp, #608]
   29f90:      	bl	0x46380 <rclcpp::SubscriptionOptionsBase::SubscriptionOptionsBase()>
   29f94:      	movi	v0.4s, #0
   29f98:      	mov	x0, #24
   29f9c:      	str	q0, [sp, #2368]
   29fa0:      	str	q0, [sp, #2384]
   29fa4:      	str	q0, [sp, #2400]
   29fa8:      	bl	0x1d500 <$x+0x920>    ; operator new(unsigned long)@GLIBCXX_3.4
   29fac:      	mov	x24, x0
   29fb0:      	movi	v0.2s, #1
   29fb4:      	adrp	x0, 0xba000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1a38>
   29fb8:      	add	x1, x0, #456    ; 0xba1c8 .data.rel.ro
   29fbc:      	mov	x0, #144
   29fc0:      	str	x1, [x24]
   29fc4:      	str	xzr, [sp, #568]
   29fc8:      	str	d0, [x24, #8]
   29fcc:      	bl	0x1d500 <$x+0x920>    ; operator new(unsigned long)@GLIBCXX_3.4
   29fd0:      	movi	v1.2s, #1
   29fd4:      	mov	x23, x0
   29fd8:      	mov	x27, x23
   29fdc:      	adrp	x0, 0xba000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1a60>
   29fe0:      	movi	v0.4s, #0
   29fe4:      	add	x2, x0, #568    ; 0xba238 .data.rel.ro
   29fe8:      	adrp	x0, 0xb9000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1a68>
   29fec:      	add	x1, x0, #3272    ; 0xb9cc8 .data.rel.ro
   29ff0:      	str	d1, [x23, #8]
   29ff4:      	mov	x0, #24
   29ff8:      	str	x2, [x27], #16
   29ffc:      	stp	x1, xzr, [x23, #16]
   2a000:      	str	xzr, [x23, #32]
   2a004:      	str	q0, [x23, #48]
   2a008:      	stur	q0, [x23, #72]
   2a00c:      	str	xzr, [x27, #80]
   2a010:      	bl	0x1d500 <$x+0x920>    ; operator new(unsigned long)@GLIBCXX_3.4
   2a014:      	movi	v0.2s, #1
   2a018:      	mov	x2, x0
   2a01c:      	mov	x3, x2
   2a020:      	adrp	x0, 0xba000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1aa0>
   2a024:      	add	x1, x0, #2080    ; 0xba820 .data.rel.ro
   2a028:      	ldr	x0, [x23, #32]
   2a02c:      	str	d0, [x2, #8]
   2a030:      	str	x1, [x3], #16
   2a034:      	stp	x3, x2, [x23, #24]
   2a038:      	cbz	x0, 0x2a040 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1880>
   2a03c:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a040:      	mov	x0, #24
   2a044:      	bl	0x1d500 <$x+0x920>    ; operator new(unsigned long)@GLIBCXX_3.4
   2a048:      	movi	v0.2s, #1
   2a04c:      	adrp	x1, 0xba000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1acc>
   2a050:      	add	x2, x1, #1968    ; 0xba7b0 .data.rel.ro
   2a054:      	mov	x1, x0
   2a058:      	ldr	x3, [x23, #56]
   2a05c:      	str	d0, [x0, #8]
   2a060:      	str	x2, [x1], #16
   2a064:      	stp	x1, x0, [x23, #48]
   2a068:      	cbz	x3, 0x2a074 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x18b4>
   2a06c:      	mov	x0, x3
   2a070:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a074:      	mov	x0, #24
   2a078:      	bl	0x1d500 <$x+0x920>    ; operator new(unsigned long)@GLIBCXX_3.4
   2a07c:      	movi	v0.2s, #1
   2a080:      	mov	x1, x0
   2a084:      	mov	x2, x1
   2a088:      	adrp	x0, 0xba000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1b08>
   2a08c:      	add	x3, x0, #2024    ; 0xba7e8 .data.rel.ro
   2a090:      	ldr	x0, [x23, #80]
   2a094:      	str	d0, [x1, #8]
   2a098:      	str	x3, [x2], #16
   2a09c:      	stp	x2, x1, [x23, #72]
   2a0a0:      	cbz	x0, 0x2a0a8 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x18e8>
   2a0a4:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a0a8:      	add	x0, x23, #104
   2a0ac:      	mov	x8, x26
   2a0b0:      	str	x0, [sp, #152]
   2a0b4:      	bl	0x1d4b0 <$x+0x8d0>    ; rcutils_get_default_allocator
   2a0b8:      	ldp	q0, q1, [x26]
   2a0bc:      	add	x2, x23, #104
   2a0c0:      	ldr	x1, [x26, #32]
   2a0c4:      	str	x1, [x23, #136]
   2a0c8:      	mov	x0, x24
   2a0cc:      	stp	q0, q1, [x2]
   2a0d0:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a0d4:      	ldp	x2, x5, [sp, #72]
   2a0d8:      	add	x8, sp, #448
   2a0dc:      	ldr	x1, [sp, #32]
   2a0e0:      	mov	x4, x20
   2a0e4:      	mov	x3, x28
   2a0e8:      	mov	x0, x19
   2a0ec:      	str	x27, [sp, #568]
   2a0f0:      	str	x23, [sp, #576]
   2a0f4:      	bl	0x7b920 <std::shared_ptr<rclcpp::Subscription<std_msgs::msg::Bool_<std::allocator<void> >, std::allocator<void>, std_msgs::msg::Bool_<std::allocator<void> >, std_msgs::msg::Bool_<std::allocator<void> >, rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Bool_<std::allocator<void> >, std::allocator<void> > > > rclcpp::Node::create_subscription<std_msgs::msg::Bool_<std::allocator<void> >, std::_Bind<void (wujihand_driver::WujiHandDriverNode::* (wujihand_driver::WujiHandDriverNode*, std::_Placeholder<1>))(std::shared_ptr<std_msgs::msg::Bool_<std::allocator<void> > >)>, std::allocator<void>, rclcpp::Subscription<std_msgs::msg::Bool_<std::allocator<void> >, std::allocator<void>, std_msgs::msg::Bool_<std::allocator<void> >, std_msgs::msg::Bool_<std::allocator<void> >, rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Bool_<std::allocator<void> >, std::allocator<void> > >, rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Bool_<std::allocator<void> >, std::allocator<void> > >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::QoS const&, std::_Bind<void (wujihand_driver::WujiHandDriverNode::* (wujihand_driver::WujiHandDriverNode*, std::_Placeholder<1>))(std::shared_ptr<std_msgs::msg::Bool_<std::allocator<void> > >)>&&, rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void> > const&, rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Bool_<std::allocator<void> >, std::allocator<void> >::SharedPtr)>
   2a0f8:      	ldr	q0, [sp, #448]
   2a0fc:      	stp	xzr, xzr, [sp, #448]
   2a100:      	ldr	x0, [x19, #1000]
   2a104:      	str	q0, [x19, #992]
   2a108:      	cbz	x0, 0x2a11c <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x195c>
   2a10c:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a110:      	ldr	x0, [sp, #456]
   2a114:      	cbz	x0, 0x2a11c <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x195c>
   2a118:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a11c:      	ldr	x0, [sp, #576]
   2a120:      	cbz	x0, 0x2a128 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1968>
   2a124:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a128:      	mov	x0, x20
   2a12c:      	bl	0x471a0 <rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void> >::~SubscriptionOptionsWithAllocator()>
   2a130:      	mov	x0, x25
   2a134:      	mov	x1, #1
   2a138:      	bl	0x1db90 <$x+0xfb0>    ; rclcpp::QoS::QoS(unsigned long)
   2a13c:      	mov	x0, x25
   2a140:      	bl	0x1d2b0 <$x+0x6d0>    ; rclcpp::QoS::reliable()
   2a144:      	bl	0x1dba0 <$x+0xfc0>    ; rclcpp::QoS::transient_local()
   2a148:      	adrp	x1, 0x2d000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1994>
   2a14c:      	add	x1, x1, #1152
   2a150:      	mov	x24, x0
   2a154:      	mov	x0, x20
   2a158:      	str	x1, [sp, #592]
   2a15c:      	str	xzr, [sp, #600]
   2a160:      	str	x19, [sp, #608]
   2a164:      	bl	0x46380 <rclcpp::SubscriptionOptionsBase::SubscriptionOptionsBase()>
   2a168:      	movi	v0.4s, #0
   2a16c:      	mov	x0, #24
   2a170:      	str	q0, [sp, #2368]
   2a174:      	str	q0, [sp, #2384]
   2a178:      	str	q0, [sp, #2400]
   2a17c:      	bl	0x1d500 <$x+0x920>    ; operator new(unsigned long)@GLIBCXX_3.4
   2a180:      	mov	x2, x0
   2a184:      	movi	v0.2s, #1
   2a188:      	adrp	x0, 0xba000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1c08>
   2a18c:      	add	x1, x0, #456    ; 0xba1c8 .data.rel.ro
   2a190:      	mov	x0, #144
   2a194:      	str	x1, [x2]
   2a198:      	str	x2, [sp, #72]
   2a19c:      	str	d0, [x2, #8]
   2a1a0:      	str	xzr, [sp, #568]
   2a1a4:      	bl	0x1d500 <$x+0x920>    ; operator new(unsigned long)@GLIBCXX_3.4
   2a1a8:      	movi	v1.2s, #1
   2a1ac:      	mov	x23, x0
   2a1b0:      	mov	x27, x23
   2a1b4:      	adrp	x0, 0xba000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1c34>
   2a1b8:      	movi	v0.4s, #0
   2a1bc:      	add	x0, x0, #624    ; 0xba270 .data.rel.ro
   2a1c0:      	adrp	x1, 0xb9000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1c3c>
   2a1c4:      	add	x1, x1, #3440    ; 0xb9d70 .data.rel.ro
   2a1c8:      	str	d1, [x23, #8]
   2a1cc:      	str	x0, [x27], #16
   2a1d0:      	mov	x0, #24
   2a1d4:      	stp	x1, xzr, [x23, #16]
   2a1d8:      	str	xzr, [x23, #32]
   2a1dc:      	str	q0, [x23, #48]
   2a1e0:      	stur	q0, [x23, #72]
   2a1e4:      	str	xzr, [x27, #80]
   2a1e8:      	bl	0x1d500 <$x+0x920>    ; operator new(unsigned long)@GLIBCXX_3.4
   2a1ec:      	movi	v0.2s, #1
   2a1f0:      	mov	x1, x0
   2a1f4:      	mov	x2, x0
   2a1f8:      	adrp	x3, 0xba000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1c78>
   2a1fc:      	add	x3, x3, #2136    ; 0xba858 .data.rel.ro
   2a200:      	ldr	x0, [x23, #32]
   2a204:      	str	d0, [x1, #8]
   2a208:      	str	x3, [x2], #16
   2a20c:      	stp	x2, x1, [x23, #24]
   2a210:      	cbz	x0, 0x2a218 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1a58>
   2a214:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a218:      	mov	x0, #24
   2a21c:      	bl	0x1d500 <$x+0x920>    ; operator new(unsigned long)@GLIBCXX_3.4
   2a220:      	movi	v0.2s, #1
   2a224:      	mov	x2, x0
   2a228:      	mov	x3, x2
   2a22c:      	adrp	x0, 0xba000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1cac>
   2a230:      	add	x1, x0, #1968    ; 0xba7b0 .data.rel.ro
   2a234:      	ldr	x0, [x23, #56]
   2a238:      	str	d0, [x2, #8]
   2a23c:      	str	x1, [x3], #16
   2a240:      	stp	x3, x2, [x23, #48]
   2a244:      	cbz	x0, 0x2a24c <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1a8c>
   2a248:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a24c:      	mov	x0, #24
   2a250:      	bl	0x1d500 <$x+0x920>    ; operator new(unsigned long)@GLIBCXX_3.4
   2a254:      	movi	v0.2s, #1
   2a258:      	mov	x2, x0
   2a25c:      	mov	x3, x2
   2a260:      	adrp	x0, 0xba000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1ce0>
   2a264:      	add	x1, x0, #2024    ; 0xba7e8 .data.rel.ro
   2a268:      	ldr	x0, [x23, #80]
   2a26c:      	str	d0, [x2, #8]
   2a270:      	str	x1, [x3], #16
   2a274:      	stp	x3, x2, [x23, #72]
   2a278:      	cbz	x0, 0x2a280 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1ac0>
   2a27c:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a280:      	add	x0, x23, #104
   2a284:      	mov	x8, x26
   2a288:      	str	x0, [sp, #152]
   2a28c:      	bl	0x1d4b0 <$x+0x8d0>    ; rcutils_get_default_allocator
   2a290:      	ldp	q0, q1, [x26]
   2a294:      	add	x2, x23, #104
   2a298:      	ldr	x1, [x26, #32]
   2a29c:      	str	x1, [x23, #136]
   2a2a0:      	ldr	x0, [sp, #72]
   2a2a4:      	stp	q0, q1, [x2]
   2a2a8:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a2ac:      	str	x27, [sp, #568]
   2a2b0:      	ldr	x1, [sp, #40]
   2a2b4:      	mov	x2, x24
   2a2b8:      	ldr	x5, [sp, #80]
   2a2bc:      	add	x8, sp, #464
   2a2c0:      	mov	x4, x20
   2a2c4:      	mov	x3, x28
   2a2c8:      	mov	x0, x19
   2a2cc:      	str	x23, [sp, #576]
   2a2d0:      	bl	0x79d20 <std::shared_ptr<rclcpp::Subscription<std_msgs::msg::String_<std::allocator<void> >, std::allocator<void>, std_msgs::msg::String_<std::allocator<void> >, std_msgs::msg::String_<std::allocator<void> >, rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::String_<std::allocator<void> >, std::allocator<void> > > > rclcpp::Node::create_subscription<std_msgs::msg::String_<std::allocator<void> >, std::_Bind<void (wujihand_driver::WujiHandDriverNode::* (wujihand_driver::WujiHandDriverNode*, std::_Placeholder<1>))(std::shared_ptr<std_msgs::msg::String_<std::allocator<void> > >)>, std::allocator<void>, rclcpp::Subscription<std_msgs::msg::String_<std::allocator<void> >, std::allocator<void>, std_msgs::msg::String_<std::allocator<void> >, std_msgs::msg::String_<std::allocator<void> >, rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::String_<std::allocator<void> >, std::allocator<void> > >, rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::String_<std::allocator<void> >, std::allocator<void> > >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::QoS const&, std::_Bind<void (wujihand_driver::WujiHandDriverNode::* (wujihand_driver::WujiHandDriverNode*, std::_Placeholder<1>))(std::shared_ptr<std_msgs::msg::String_<std::allocator<void> > >)>&&, rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void> > const&, rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::String_<std::allocator<void> >, std::allocator<void> >::SharedPtr)>
   2a2d4:      	ldr	q0, [sp, #464]
   2a2d8:      	stp	xzr, xzr, [sp, #464]
   2a2dc:      	ldr	x0, [x19, #1016]
   2a2e0:      	str	q0, [x19, #1008]
   2a2e4:      	cbz	x0, 0x2a2f8 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1b38>
   2a2e8:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a2ec:      	ldr	x0, [sp, #472]
   2a2f0:      	cbz	x0, 0x2a2f8 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1b38>
   2a2f4:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a2f8:      	ldr	x0, [sp, #576]
   2a2fc:      	cbz	x0, 0x2a304 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1b44>
   2a300:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a304:      	mov	x0, x20
   2a308:      	bl	0x471a0 <rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void> >::~SubscriptionOptionsWithAllocator()>
   2a30c:      	ldr	x0, [sp, #16]
   2a310:      	adrp	x1, 0x84000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1cb8>
   2a314:      	mov	x8, x20
   2a318:      	add	x1, x1, #144    ; 0x84090 "/set_enabled"
   2a31c:      	bl	0x5d950 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, char const*)>
   2a320:      	add	x5, sp, #592
   2a324:      	adrp	x0, 0x90000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1cfc>
   2a328:      	add	x3, x0, #1520    ; 0x905f0 "message_age"
   2a32c:      	adrp	x0, 0x23000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1b50>
   2a330:      	add	x0, x0, #912
   2a334:      	add	x3, x3, #192    ; 0xba0c0 .data.rel.ro
   2a338:      	stp	xzr, xzr, [x5]
   2a33c:      	add	x8, sp, #480
   2a340:      	mov	x4, x28
   2a344:      	mov	x2, x25
   2a348:      	mov	x1, x20
   2a34c:      	str	x0, [sp, #656]
   2a350:      	mov	x0, x19
   2a354:      	str	xzr, [sp, #664]
   2a358:      	str	x19, [sp, #672]
   2a35c:      	bl	0x6ae30 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::SharedPtr rclcpp::Node::create_service<wujihand_msgs::srv::SetEnabled, std::_Bind<void (wujihand_driver::WujiHandDriverNode::* (wujihand_driver::WujiHandDriverNode*, std::_Placeholder<1>, std::_Placeholder<2>))(std::shared_ptr<wujihand_msgs::srv::SetEnabled_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::SetEnabled_Response_<std::allocator<void> > >)> >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::_Bind<void (wujihand_driver::WujiHandDriverNode::* (wujihand_driver::WujiHandDriverNode*, std::_Placeholder<1>, std::_Placeholder<2>))(std::shared_ptr<wujihand_msgs::srv::SetEnabled_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::SetEnabled_Response_<std::allocator<void> > >)>&&, rmw_qos_profile_s const&, std::shared_ptr<rclcpp::CallbackGroup>)>
   2a360:      	ldr	q0, [sp, #480]
   2a364:      	stp	xzr, xzr, [sp, #480]
   2a368:      	ldr	x0, [x19, #1032]
   2a36c:      	str	q0, [x19, #1024]
   2a370:      	cbz	x0, 0x2a384 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1bc4>
   2a374:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a378:      	ldr	x0, [sp, #488]
   2a37c:      	cbz	x0, 0x2a384 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1bc4>
   2a380:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a384:      	ldr	x0, [sp, #600]
   2a388:      	cbz	x0, 0x2a390 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1bd0>
   2a38c:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a390:      	ldr	x1, [sp, #8]
   2a394:      	ldr	x0, [sp, #2000]
   2a398:      	cmp	x0, x1
   2a39c:      	b.eq	0x2a3ac <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1bec>
   2a3a0:      	ldr	x1, [sp, #2016]
   2a3a4:      	add	x1, x1, #1    ; 0x84001 "Hand hardware"
   2a3a8:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2a3ac:      	ldr	x0, [sp, #16]
   2a3b0:      	adrp	x1, 0x84000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1d58>
   2a3b4:      	mov	x8, x20
   2a3b8:      	add	x1, x1, #160    ; 0x840a0 "/reset_error"
   2a3bc:      	bl	0x5d950 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, char const*)>
   2a3c0:      	add	x5, sp, #592
   2a3c4:      	adrp	x0, 0x90000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1d9c>
   2a3c8:      	add	x3, x0, #1520    ; 0x905f0 "message_age"
   2a3cc:      	adrp	x0, 0x23000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1bf0>
   2a3d0:      	add	x0, x0, #2212
   2a3d4:      	add	x3, x3, #192    ; 0xba0c0 .data.rel.ro
   2a3d8:      	stp	xzr, xzr, [x5]
   2a3dc:      	add	x8, sp, #496
   2a3e0:      	mov	x4, x28
   2a3e4:      	mov	x2, x25
   2a3e8:      	mov	x1, x20
   2a3ec:      	str	x0, [sp, #656]
   2a3f0:      	mov	x0, x19
   2a3f4:      	str	xzr, [sp, #664]
   2a3f8:      	str	x19, [sp, #672]
   2a3fc:      	bl	0x6c0a0 <rclcpp::Service<wujihand_msgs::srv::ResetError>::SharedPtr rclcpp::Node::create_service<wujihand_msgs::srv::ResetError, std::_Bind<void (wujihand_driver::WujiHandDriverNode::* (wujihand_driver::WujiHandDriverNode*, std::_Placeholder<1>, std::_Placeholder<2>))(std::shared_ptr<wujihand_msgs::srv::ResetError_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::ResetError_Response_<std::allocator<void> > >)> >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::_Bind<void (wujihand_driver::WujiHandDriverNode::* (wujihand_driver::WujiHandDriverNode*, std::_Placeholder<1>, std::_Placeholder<2>))(std::shared_ptr<wujihand_msgs::srv::ResetError_Request_<std::allocator<void> > >, std::shared_ptr<wujihand_msgs::srv::ResetError_Response_<std::allocator<void> > >)>&&, rmw_qos_profile_s const&, std::shared_ptr<rclcpp::CallbackGroup>)>
   2a400:      	ldr	q0, [sp, #496]
   2a404:      	stp	xzr, xzr, [sp, #496]
   2a408:      	ldr	x0, [x19, #1048]
   2a40c:      	str	q0, [x19, #1040]
   2a410:      	cbz	x0, 0x2a424 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1c64>
   2a414:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a418:      	ldr	x0, [sp, #504]
   2a41c:      	cbz	x0, 0x2a424 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1c64>
   2a420:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a424:      	ldr	x0, [sp, #600]
   2a428:      	cbz	x0, 0x2a430 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1c70>
   2a42c:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a430:      	ldr	x1, [sp, #8]
   2a434:      	ldr	x0, [sp, #2000]
   2a438:      	cmp	x0, x1
   2a43c:      	b.eq	0x2a44c <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1c8c>
   2a440:      	ldr	x1, [sp, #2016]
   2a444:      	add	x1, x1, #1    ; 0x84001 "Hand hardware"
   2a448:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2a44c:      	ldr	x1, [x19, #2816]
   2a450:      	add	x24, x19, #2816    ; 0x84b00 "unknown QoS policy kind"
   2a454:      	ldr	x0, [x24, #16]
   2a458:      	sub	x0, x0, x1
   2a45c:      	cmp	x0, #608
   2a460:      	b.hi	0x2a4f4 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1d34>
   2a464:      	ldr	x23, [x24, #8]
   2a468:      	mov	x0, #640
   2a46c:      	sub	x23, x23, x1
   2a470:      	bl	0x1d500 <$x+0x920>    ; operator new(unsigned long)@GLIBCXX_3.4
   2a474:      	ldr	x2, [x24, #8]
   2a478:      	mov	x24, x0
   2a47c:      	ldr	x0, [x19, #2816]
   2a480:      	mov	x3, x0
   2a484:      	cmp	x0, x2
   2a488:      	b.eq	0x2a4cc <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1d0c>
   2a48c:      	sub	x6, x2, x0
   2a490:      	mov	x2, x24
   2a494:      	add	x6, x24, x6
   2a498:      	mov	x1, x3
   2a49c:      	add	x4, x2, #16    ; 0xbe010 .data.rel.ro
   2a4a0:      	str	x4, [x2]
   2a4a4:      	ldr	x4, [x1], #16
   2a4a8:      	cmp	x4, x1
   2a4ac:      	b.eq	0x2a8b4 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x20f4>
   2a4b0:      	ldp	x5, x1, [x3, #8]
   2a4b4:      	stp	x4, x5, [x2]
   2a4b8:      	add	x2, x2, #32    ; 0xbe020 .data.rel.ro
   2a4bc:      	stur	x1, [x2, #-16]
   2a4c0:      	add	x3, x3, #32    ; 0xba020 .data.rel.ro
   2a4c4:      	cmp	x6, x2
   2a4c8:      	b.ne	0x2a498 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1cd8>
   2a4cc:      	cbz	x0, 0x2a4e0 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1d20>
   2a4d0:      	ldr	x1, [sp, #56]
   2a4d4:      	ldr	x1, [x1, #16]
   2a4d8:      	sub	x1, x1, x0
   2a4dc:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2a4e0:      	ldr	x0, [sp, #56]
   2a4e4:      	str	x24, [x19, #2816]
   2a4e8:      	add	x23, x24, x23
   2a4ec:      	add	x24, x24, #640    ; 0x84280 "[rcutils|/src/Apex_Tools/native_ws/src/wujihand_driver/src/wujihand_driver_node.cpp:269] error initializing logging: "
   2a4f0:      	stp	x23, x24, [x0, #8]
   2a4f4:      	add	x0, x19, #2840    ; 0x84b18 "/statistics"
   2a4f8:      	ldr	x1, [x0, #8]
   2a4fc:      	str	xzr, [sp, #656]
   2a500:      	ldr	x3, [x19, #2840]
   2a504:      	sub	x2, x1, x3
   2a508:      	cmp	x2, #152
   2a50c:      	b.ls	0x2a8d8 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2118>
   2a510:      	cmp	x2, #160
   2a514:      	b.ls	0x2a528 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1d68>
   2a518:      	add	x3, x3, #160    ; 0xba0a0 .data.rel.ro
   2a51c:      	cmp	x1, x3
   2a520:      	b.eq	0x2a528 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1d68>
   2a524:      	str	x3, [x0, #8]
   2a528:      	ldr	x3, [x19, #2888]
   2a52c:      	str	xzr, [sp, #656]
   2a530:      	ldr	x1, [x19, #2896]
   2a534:      	add	x0, x19, #2888    ; 0x84b48 " caught "
   2a538:      	sub	x2, x1, x3
   2a53c:      	cmp	x2, #152
   2a540:      	b.ls	0x2a940 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2180>
   2a544:      	cmp	x2, #160
   2a548:      	b.ls	0x2a55c <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1d9c>
   2a54c:      	add	x3, x3, #160    ; 0xba0a0 .data.rel.ro
   2a550:      	cmp	x1, x3
   2a554:      	b.eq	0x2a55c <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1d9c>
   2a558:      	str	x3, [x0, #8]
   2a55c:      	adrp	x24, 0xbf000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1ff0>
   2a560:      	add	x24, x24, #1248
   2a564:      	add	x23, x24, #8    ; 0xbf008 .data
   2a568:      	adrp	x26, 0x83000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1f0c>
   2a56c:      	add	x24, x24, #648    ; 0xbf288 .data
   2a570:      	add	x26, x26, #2240    ; 0x838c0 .rodata
   2a574:      	nop
   2a578:      	ldr	x0, [sp, #64]
   2a57c:      	mov	x8, x20
   2a580:      	mov	x1, x26
   2a584:      	bl	0x5d950 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, char const*)>
   2a588:      	ldp	x1, x2, [x23]
   2a58c:      	mov	x0, x20
   2a590:      	bl	0x586a0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_append(char const*, unsigned long)>
   2a594:      	mov	x1, x0
   2a598:      	str	x22, [sp, #976]
   2a59c:      	ldr	x2, [x1], #16
   2a5a0:      	cmp	x2, x1
   2a5a4:      	b.eq	0x2a7f0 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2030>
   2a5a8:      	str	x2, [sp, #976]
   2a5ac:      	ldr	x2, [x0, #16]
   2a5b0:      	str	x2, [sp, #992]
   2a5b4:      	ldr	x2, [x0, #8]
   2a5b8:      	str	x2, [sp, #984]
   2a5bc:      	ldr	x2, [sp, #56]
   2a5c0:      	strb	wzr, [x0, #16]
   2a5c4:      	str	x1, [x0]
   2a5c8:      	ldr	x1, [x2, #8]
   2a5cc:      	str	xzr, [x0, #8]
   2a5d0:      	ldr	x0, [x2, #16]
   2a5d4:      	cmp	x1, x0
   2a5d8:      	b.eq	0x2a810 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2050>
   2a5dc:      	add	x0, x1, #16    ; 0x84010 "Hardware connection failed"
   2a5e0:      	str	x0, [x1]
   2a5e4:      	ldr	x0, [sp, #976]
   2a5e8:      	cmp	x0, x22
   2a5ec:      	b.eq	0x2a800 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2040>
   2a5f0:      	str	x0, [x1]
   2a5f4:      	ldr	x0, [sp, #992]
   2a5f8:      	str	x0, [x1, #16]
   2a5fc:      	ldr	x3, [sp, #56]
   2a600:      	ldr	x2, [sp, #984]
   2a604:      	ldr	x0, [x3, #8]
   2a608:      	str	x2, [x1, #8]
   2a60c:      	add	x0, x0, #32
   2a610:      	str	x0, [x3, #8]
   2a614:      	ldr	x1, [sp, #8]
   2a618:      	ldr	x0, [sp, #2000]
   2a61c:      	cmp	x0, x1
   2a620:      	b.eq	0x2a7e0 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2020>
   2a624:      	ldr	x1, [sp, #2016]
   2a628:      	add	x23, x23, #32
   2a62c:      	add	x1, x1, #1    ; 0x84001 "Hand hardware"
   2a630:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2a634:      	cmp	x23, x24
   2a638:      	b.ne	0x2a578 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1db8>
   2a63c:      	ldr	d2, [x19, #1248]
   2a640:      	fmov	d0, #1.00000000
   2a644:      	mov	x0, #225833675390976
   2a648:      	add	x1, sp, #592
   2a64c:      	movk	x0, #16845, lsl #48
   2a650:      	fmov	d1, x0
   2a654:      	fdiv	d0, d0, d2
   2a658:      	adrp	x0, 0x2b000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1e9c>
   2a65c:      	stp	xzr, xzr, [x1]
   2a660:      	add	x0, x0, #384
   2a664:      	add	x8, sp, #512
   2a668:      	mov	x3, x28
   2a66c:      	mov	x2, x25
   2a670:      	str	x0, [sp, #656]
   2a674:      	mov	x0, x19
   2a678:      	str	xzr, [sp, #664]
   2a67c:      	str	x19, [sp, #672]
   2a680:      	fmul	d0, d0, d1
   2a684:      	fcvtzs	x1, d0
   2a688:      	bl	0x56260 <rclcpp::WallTimer<std::_Bind<void (wujihand_driver::WujiHandDriverNode::* (wujihand_driver::WujiHandDriverNode*))()>, nullptr>::SharedPtr rclcpp::Node::create_wall_timer<long, std::ratio<1l, 1000000000l>, std::_Bind<void (wujihand_driver::WujiHandDriverNode::* (wujihand_driver::WujiHandDriverNode*))()> >(std::chrono::duration<long, std::ratio<1l, 1000000000l> >, std::_Bind<void (wujihand_driver::WujiHandDriverNode::* (wujihand_driver::WujiHandDriverNode*))()>, std::shared_ptr<rclcpp::CallbackGroup>)>
   2a68c:      	add	x0, sp, #512
   2a690:      	ldr	q0, [sp, #512]
   2a694:      	stp	xzr, xzr, [x0]
   2a698:      	ldr	x0, [x19, #1064]
   2a69c:      	str	q0, [x19, #1056]
   2a6a0:      	cbz	x0, 0x2a6b4 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1ef4>
   2a6a4:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a6a8:      	ldr	x0, [sp, #520]
   2a6ac:      	cbz	x0, 0x2a6b4 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1ef4>
   2a6b0:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a6b4:      	ldr	x0, [sp, #600]
   2a6b8:      	cbz	x0, 0x2a6c0 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1f00>
   2a6bc:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a6c0:      	ldr	d2, [x19, #1264]
   2a6c4:      	fmov	d0, #1.00000000
   2a6c8:      	mov	x0, #225833675390976
   2a6cc:      	add	x1, sp, #592
   2a6d0:      	movk	x0, #16845, lsl #48
   2a6d4:      	fmov	d1, x0
   2a6d8:      	fdiv	d0, d0, d2
   2a6dc:      	adrp	x0, 0x21000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1ef8>
   2a6e0:      	stp	xzr, xzr, [x1]
   2a6e4:      	add	x0, x0, #304
   2a6e8:      	mov	x3, x28
   2a6ec:      	add	x8, sp, #528
   2a6f0:      	mov	x2, x25
   2a6f4:      	str	x0, [sp, #656]
   2a6f8:      	mov	x0, x19
   2a6fc:      	str	xzr, [sp, #664]
   2a700:      	str	x19, [sp, #672]
   2a704:      	fmul	d0, d0, d1
   2a708:      	fcvtzs	x1, d0
   2a70c:      	bl	0x56260 <rclcpp::WallTimer<std::_Bind<void (wujihand_driver::WujiHandDriverNode::* (wujihand_driver::WujiHandDriverNode*))()>, nullptr>::SharedPtr rclcpp::Node::create_wall_timer<long, std::ratio<1l, 1000000000l>, std::_Bind<void (wujihand_driver::WujiHandDriverNode::* (wujihand_driver::WujiHandDriverNode*))()> >(std::chrono::duration<long, std::ratio<1l, 1000000000l> >, std::_Bind<void (wujihand_driver::WujiHandDriverNode::* (wujihand_driver::WujiHandDriverNode*))()>, std::shared_ptr<rclcpp::CallbackGroup>)>
   2a710:      	add	x0, sp, #528
   2a714:      	ldr	q0, [sp, #528]
   2a718:      	stp	xzr, xzr, [x0]
   2a71c:      	ldr	x0, [x19, #1080]
   2a720:      	str	q0, [x19, #1072]
   2a724:      	cbz	x0, 0x2a738 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1f78>
   2a728:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a72c:      	ldr	x0, [sp, #536]
   2a730:      	cbz	x0, 0x2a738 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1f78>
   2a734:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a738:      	ldr	x0, [sp, #600]
   2a73c:      	cbz	x0, 0x2a744 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1f84>
   2a740:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a744:      	adrp	x0, 0xbe000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x21d4>
   2a748:      	ldr	x0, [x0, #3840]
   2a74c:      	ldrb	w0, [x0]
   2a750:      	cbz	w0, 0x2a954 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2194>
   2a754:      	mov	x8, x25
   2a758:      	mov	x0, x19
   2a75c:      	bl	0x1dbc0 <$x+0xfe0>    ; rclcpp::Node::get_logger() const
   2a760:      	ldr	x0, [sp, #656]
   2a764:      	cbz	x0, 0x2a76c <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1fac>
   2a768:      	ldr	x0, [x0]
   2a76c:      	mov	w1, #20
   2a770:      	bl	0x1d3c0 <$x+0x7e0>    ; rcutils_logging_logger_is_enabled_for
   2a774:      	and	w20, w0, #0xff
   2a778:      	ldr	x0, [sp, #664]
   2a77c:      	cbz	x0, 0x2a784 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1fc4>
   2a780:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a784:      	cbnz	w20, 0x2a8ec <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x212c>
   2a788:      	ldr	x0, [sp, #752]
   2a78c:      	add	x1, sp, #768
   2a790:      	cmp	x0, x1
   2a794:      	b.eq	0x2a7a4 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1fe4>
   2a798:      	ldr	x1, [sp, #768]
   2a79c:      	add	x1, x1, #1    ; 0x84001 "Hand hardware"
   2a7a0:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2a7a4:      	adrp	x0, 0xbe000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2234>
   2a7a8:      	ldr	x0, [x0, #3856]
   2a7ac:      	ldr	x2, [sp, #3032]
   2a7b0:      	ldr	x1, [x0]
   2a7b4:      	subs	x2, x2, x1
   2a7b8:      	mov	x1, #0
   2a7bc:      	b.ne	0x2a9d0 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2210>
   2a7c0:      	add	sp, sp, #3040
   2a7c4:      	ldp	x19, x20, [sp, #16]
   2a7c8:      	ldp	x21, x22, [sp, #32]
   2a7cc:      	ldp	x23, x24, [sp, #48]
   2a7d0:      	ldp	x25, x26, [sp, #64]
   2a7d4:      	ldp	x27, x28, [sp, #80]
   2a7d8:      	ldp	x29, x30, [sp], #96
   2a7dc:      	ret
   2a7e0:      	add	x23, x23, #32
   2a7e4:      	cmp	x24, x23
   2a7e8:      	b.ne	0x2a578 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1db8>
   2a7ec:      	b	0x2a63c <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1e7c>
   2a7f0:      	add	x4, sp, #1184
   2a7f4:      	ldp	x2, x3, [x0, #16]
   2a7f8:      	stp	x2, x3, [x4, #-192]
   2a7fc:      	b	0x2a5b4 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1df4>
   2a800:      	add	x0, sp, #1184
   2a804:      	ldp	x2, x3, [x0, #-192]
   2a808:      	stp	x2, x3, [x1, #16]
   2a80c:      	b	0x2a5fc <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1e3c>
   2a810:      	mov	x0, x2
   2a814:      	mov	x2, x21
   2a818:      	bl	0x58300 <void std::vector<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::allocator<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > > >::_M_realloc_insert<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >(__gnu_cxx::__normal_iterator<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >*, std::vector<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::allocator<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > > > >, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >&&)>
   2a81c:      	ldr	x0, [sp, #976]
   2a820:      	cmp	x0, x22
   2a824:      	b.eq	0x2a614 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1e54>
   2a828:      	ldr	x1, [sp, #992]
   2a82c:      	add	x1, x1, #1    ; 0x84001 "Hand hardware"
   2a830:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2a834:      	b	0x2a614 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1e54>
   2a838:      	bl	0x1cdc0 <$x+0x1e0>    ; rcutils_logging_initialize
   2a83c:      	cbz	w0, 0x29620 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0xe60>
   2a840:      	adrp	x22, 0xbe000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x22d0>
   2a844:      	adrp	x0, 0x83000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x21e8>
   2a848:      	mov	x2, #116
   2a84c:      	add	x0, x0, #3952    ; 0x83f70 "[rcutils|/src/Apex_Tools/native_ws/src/wujihand_driver/src/wujihand_driver_node.cpp:85] error initializing logging: "
   2a850:      	ldr	x3, [x22, #4048]
   2a854:      	mov	x1, #1
   2a858:      	ldr	x3, [x3]
   2a85c:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   2a860:      	mov	x8, x21
   2a864:      	bl	0x1d1b0 <$x+0x5d0>    ; rcutils_get_error_string
   2a868:      	mov	x8, x20
   2a86c:      	bl	0x1d1b0 <$x+0x5d0>    ; rcutils_get_error_string
   2a870:      	mov	x0, x20
   2a874:      	bl	0x1cda0 <$x+0x1c0>    ; strlen@GLIBC_2.17
   2a878:      	ldr	x3, [x22, #4048]
   2a87c:      	mov	x2, x0
   2a880:      	mov	x1, #1
   2a884:      	mov	x0, x21
   2a888:      	ldr	x3, [x3]
   2a88c:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   2a890:      	ldr	x22, [x22, #4048]
   2a894:      	adrp	x0, 0x84000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x223c>
   2a898:      	mov	x2, #1
   2a89c:      	add	x0, x0, #992    ; 0x843e0 .rodata
   2a8a0:      	mov	x1, x2
   2a8a4:      	ldr	x3, [x22]
   2a8a8:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   2a8ac:      	bl	0x1d530 <$x+0x950>    ; rcutils_reset_error
   2a8b0:      	b	0x29620 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0xe60>
   2a8b4:      	ldr	x1, [x3, #8]
   2a8b8:      	add	x2, x2, #32    ; 0xbe020 .data.rel.ro
   2a8bc:      	ldp	x4, x5, [x3, #16]
   2a8c0:      	stur	x1, [x2, #-24]
   2a8c4:      	stp	x4, x5, [x2, #-16]
   2a8c8:      	add	x3, x3, #32    ; 0xba020 .data.rel.ro
   2a8cc:      	cmp	x2, x6
   2a8d0:      	b.ne	0x2a498 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1cd8>
   2a8d4:      	b	0x2a4cc <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1d0c>
   2a8d8:      	mov	x3, #20
   2a8dc:      	sub	x2, x3, x2, asr #3
   2a8e0:      	mov	x3, x25
   2a8e4:      	bl	0x559e0 <std::vector<double, std::allocator<double> >::_M_fill_insert(__gnu_cxx::__normal_iterator<double*, std::vector<double, std::allocator<double> > >, unsigned long, double const&)>
   2a8e8:      	b	0x2a528 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1d68>
   2a8ec:      	mov	x8, x25
   2a8f0:      	mov	x0, x19
   2a8f4:      	bl	0x1dbc0 <$x+0xfe0>    ; rclcpp::Node::get_logger() const
   2a8f8:      	ldr	x2, [sp, #656]
   2a8fc:      	cbz	x2, 0x2a904 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2144>
   2a900:      	ldr	x2, [x2]
   2a904:      	adrp	x0, 0xbf000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2398>
   2a908:      	ldr	x5, [x19, #1088]
   2a90c:      	add	x0, x0, #664    ; 0xbf298 .data
   2a910:      	ldr	x4, [x19, #2592]
   2a914:      	adrp	x3, 0x84000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x22bc>
   2a918:      	ldr	d0, [x19, #1248]
   2a91c:      	add	x0, x0, #312    ; 0xbf138 .data
   2a920:      	ldr	d1, [x19, #1264]
   2a924:      	add	x3, x3, #296    ; 0x84128 "WujiHand %s started (serial=%s, state=%.1f Hz, diagnostics=%.1f Hz)"
   2a928:      	mov	w1, #20
   2a92c:      	bl	0x1d550 <$x+0x970>    ; rcutils_log
   2a930:      	ldr	x0, [sp, #664]
   2a934:      	cbz	x0, 0x2a788 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1fc8>
   2a938:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a93c:      	b	0x2a788 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1fc8>
   2a940:      	mov	x3, #20
   2a944:      	sub	x2, x3, x2, asr #3
   2a948:      	mov	x3, x25
   2a94c:      	bl	0x559e0 <std::vector<double, std::allocator<double> >::_M_fill_insert(__gnu_cxx::__normal_iterator<double*, std::vector<double, std::allocator<double> > >, unsigned long, double const&)>
   2a950:      	b	0x2a55c <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1d9c>
   2a954:      	bl	0x1cdc0 <$x+0x1e0>    ; rcutils_logging_initialize
   2a958:      	cbz	w0, 0x2a754 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1f94>
   2a95c:      	adrp	x22, 0xbe000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x23ec>
   2a960:      	adrp	x0, 0x84000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2308>
   2a964:      	mov	x2, #117
   2a968:      	add	x0, x0, #176    ; 0x840b0 "[rcutils|/src/Apex_Tools/native_ws/src/wujihand_driver/src/wujihand_driver_node.cpp:143] error initializing logging: "
   2a96c:      	ldr	x3, [x22, #4048]
   2a970:      	mov	x1, #1
   2a974:      	ldr	x3, [x3]
   2a978:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   2a97c:      	mov	x8, x21
   2a980:      	bl	0x1d1b0 <$x+0x5d0>    ; rcutils_get_error_string
   2a984:      	mov	x8, x20
   2a988:      	bl	0x1d1b0 <$x+0x5d0>    ; rcutils_get_error_string
   2a98c:      	mov	x0, x20
   2a990:      	bl	0x1cda0 <$x+0x1c0>    ; strlen@GLIBC_2.17
   2a994:      	ldr	x3, [x22, #4048]
   2a998:      	mov	x2, x0
   2a99c:      	mov	x1, #1
   2a9a0:      	mov	x0, x21
   2a9a4:      	ldr	x3, [x3]
   2a9a8:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   2a9ac:      	ldr	x22, [x22, #4048]
   2a9b0:      	adrp	x0, 0x84000 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2358>
   2a9b4:      	mov	x2, #1
   2a9b8:      	add	x0, x0, #992    ; 0x843e0 .rodata
   2a9bc:      	mov	x1, x2
   2a9c0:      	ldr	x3, [x22]
   2a9c4:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   2a9c8:      	bl	0x1d530 <$x+0x950>    ; rcutils_reset_error
   2a9cc:      	b	0x2a754 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x1f94>
   2a9d0:      	bl	0x1ce20 <$x+0x240>    ; __stack_chk_fail@GLIBC_2.17
   2a9d4:      	ldr	x1, [sp, #664]
   2a9d8:      	mov	x20, x0
   2a9dc:      	cbz	x1, 0x2a9e8 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2228>
   2a9e0:      	mov	x0, x1
   2a9e4:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2a9e8:      	ldr	x0, [sp, #752]
   2a9ec:      	add	x1, sp, #768
   2a9f0:      	cmp	x0, x1
   2a9f4:      	b.ne	0x2aa48 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2288>
   2a9f8:      	add	x0, x19, #2776    ; 0x84ad8 "unknown value for policy kind {"
   2a9fc:      	bl	0x45cb0 <sensor_msgs::msg::JointState_<std::allocator<void> >::~JointState_()>
   2aa00:      	ldr	x0, [x19, #2664]
   2aa04:      	cbz	x0, 0x2aa58 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2298>
   2aa08:      	bl	0x1cd40 <$x+0x160>    ; std::terminate()@GLIBCXX_3.4
   2aa0c:      	mov	x20, x0
   2aa10:      	ldr	x1, [sp, #8]
   2aa14:      	ldr	x0, [sp, #2000]
   2aa18:      	cmp	x0, x1
   2aa1c:      	b.eq	0x2a9e8 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2228>
   2aa20:      	ldr	x1, [sp, #2016]
   2aa24:      	add	x1, x1, #1    ; 0x84001 "Hand hardware"
   2aa28:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2aa2c:      	b	0x2a9e8 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2228>
   2aa30:      	ldr	x1, [sp, #600]
   2aa34:      	mov	x20, x0
   2aa38:      	cbnz	x1, 0x2a9e0 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2220>
   2aa3c:      	b	0x2a9e8 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2228>
   2aa40:      	b	0x2a9d4 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2214>
   2aa44:      	b	0x2aa30 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2270>
   2aa48:      	ldr	x1, [sp, #768]
   2aa4c:      	add	x1, x1, #1    ; 0x84001 "Hand hardware"
   2aa50:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2aa54:      	b	0x2a9f8 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2238>
   2aa58:      	ldr	x1, [sp, #88]
   2aa5c:      	ldr	x0, [x19, #2624]
   2aa60:      	cmp	x1, x0
   2aa64:      	b.eq	0x2aa78 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x22b8>
   2aa68:      	ldr	x1, [sp, #144]
   2aa6c:      	ldr	x1, [x1, #16]
   2aa70:      	add	x1, x1, #1    ; 0x84001 "Hand hardware"
   2aa74:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2aa78:      	ldr	x1, [sp, #104]
   2aa7c:      	ldr	x0, [x19, #2592]
   2aa80:      	cmp	x1, x0
   2aa84:      	b.eq	0x2aa98 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x22d8>
   2aa88:      	ldr	x1, [sp, #64]
   2aa8c:      	ldr	x1, [x1, #16]
   2aa90:      	add	x1, x1, #1    ; 0x84001 "Hand hardware"
   2aa94:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2aa98:      	ldr	x1, [sp, #96]
   2aa9c:      	ldr	x0, [x19, #1216]
   2aaa0:      	cmp	x1, x0
   2aaa4:      	b.eq	0x2aab8 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x22f8>
   2aaa8:      	ldr	x1, [sp, #40]
   2aaac:      	ldr	x1, [x1, #16]
   2aab0:      	add	x1, x1, #1    ; 0x84001 "Hand hardware"
   2aab4:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2aab8:      	ldr	x1, [sp, #120]
   2aabc:      	ldr	x0, [x19, #1184]
   2aac0:      	cmp	x1, x0
   2aac4:      	b.eq	0x2aad8 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2318>
   2aac8:      	ldr	x1, [sp, #32]
   2aacc:      	ldr	x1, [x1, #16]
   2aad0:      	add	x1, x1, #1    ; 0x84001 "Hand hardware"
   2aad4:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2aad8:      	ldr	x1, [sp, #112]
   2aadc:      	ldr	x0, [x19, #1152]
   2aae0:      	cmp	x1, x0
   2aae4:      	b.eq	0x2aaf8 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2338>
   2aae8:      	ldr	x1, [sp, #24]
   2aaec:      	ldr	x1, [x1, #16]
   2aaf0:      	add	x1, x1, #1    ; 0x84001 "Hand hardware"
   2aaf4:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2aaf8:      	ldr	x1, [sp, #136]
   2aafc:      	ldr	x0, [x19, #1120]
   2ab00:      	cmp	x1, x0
   2ab04:      	b.eq	0x2ab18 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2358>
   2ab08:      	ldr	x1, [sp, #16]
   2ab0c:      	ldr	x1, [x1, #16]
   2ab10:      	add	x1, x1, #1    ; 0x84001 "Hand hardware"
   2ab14:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2ab18:      	ldr	x1, [sp, #128]
   2ab1c:      	ldr	x0, [x19, #1088]
   2ab20:      	cmp	x1, x0
   2ab24:      	b.eq	0x2ab38 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2378>
   2ab28:      	ldr	x1, [sp, #48]
   2ab2c:      	ldr	x1, [x1, #16]
   2ab30:      	add	x1, x1, #1    ; 0x84001 "Hand hardware"
   2ab34:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2ab38:      	ldr	x0, [x19, #1080]
   2ab3c:      	cbz	x0, 0x2ab44 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2384>
   2ab40:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2ab44:      	ldr	x0, [x19, #1064]
   2ab48:      	cbz	x0, 0x2ab50 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2390>
   2ab4c:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2ab50:      	ldr	x0, [x19, #1048]
   2ab54:      	cbz	x0, 0x2ab5c <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x239c>
   2ab58:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2ab5c:      	ldr	x0, [x19, #1032]
   2ab60:      	cbz	x0, 0x2ab68 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x23a8>
   2ab64:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2ab68:      	ldr	x0, [x19, #1016]
   2ab6c:      	cbz	x0, 0x2ab74 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x23b4>
   2ab70:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2ab74:      	ldr	x0, [x19, #1000]
   2ab78:      	cbz	x0, 0x2ab80 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x23c0>
   2ab7c:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2ab80:      	ldr	x0, [x19, #984]
   2ab84:      	cbz	x0, 0x2ab8c <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x23cc>
   2ab88:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2ab8c:      	ldr	x0, [x19, #968]
   2ab90:      	cbz	x0, 0x2ab98 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x23d8>
   2ab94:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2ab98:      	ldr	x0, [x19, #952]
   2ab9c:      	cbz	x0, 0x2aba4 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x23e4>
   2aba0:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2aba4:      	ldr	x0, [x19, #936]
   2aba8:      	cbz	x0, 0x2abb0 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x23f0>
   2abac:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2abb0:      	ldr	x0, [x19, #920]
   2abb4:      	cbz	x0, 0x2abbc <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x23fc>
   2abb8:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2abbc:      	ldr	x0, [x19, #904]
   2abc0:      	cbz	x0, 0x2abd0 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2410>
   2abc4:      	ldr	x1, [x0]
   2abc8:      	ldr	x1, [x1, #8]
   2abcc:      	blr	x1
   2abd0:      	ldr	x21, [x19, #896]
   2abd4:      	cbz	x21, 0x2abec <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x242c>
   2abd8:      	mov	x0, x21
   2abdc:      	bl	0x1d3d0 <$x+0x7f0>    ; wujihandcpp::protocol::Handler::~Handler()
   2abe0:      	mov	x0, x21
   2abe4:      	mov	x1, #16
   2abe8:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2abec:      	mov	x0, x19
   2abf0:      	bl	0x1cd30 <$x+0x150>    ; rclcpp::Node::~Node()
   2abf4:      	mov	x0, x20
   2abf8:      	bl	0x1dbe0 <$x+0x1000>    ; _Unwind_Resume@GCC_3.0
   2abfc:      	mov	x20, x0
   2ac00:      	ldr	x0, [sp, #976]
   2ac04:      	cmp	x0, x22
   2ac08:      	b.eq	0x2ac18 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2458>
   2ac0c:      	ldr	x1, [sp, #992]
   2ac10:      	add	x1, x1, #1    ; 0x84001 "Hand hardware"
   2ac14:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2ac18:      	ldr	x0, [sp, #944]
   2ac1c:      	cmp	x0, x24
   2ac20:      	b.eq	0x2a9e8 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2228>
   2ac24:      	ldr	x1, [sp, #960]
   2ac28:      	add	x1, x1, #1    ; 0x84001 "Hand hardware"
   2ac2c:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2ac30:      	b	0x2a9e8 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2228>
   2ac34:      	mov	x20, x0
   2ac38:      	b	0x2ac18 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2458>
   2ac3c:      	mov	x20, x0
   2ac40:      	b	0x2a9e8 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2228>
   2ac44:      	ldr	x2, [sp, #2000]
   2ac48:      	add	x1, sp, #2016
   2ac4c:      	mov	x20, x0
   2ac50:      	cmp	x2, x1
   2ac54:      	b.eq	0x2a9f8 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2238>
   2ac58:      	ldr	x1, [sp, #2016]
   2ac5c:      	mov	x0, x2
   2ac60:      	add	x1, x1, #1    ; 0x84001 "Hand hardware"
   2ac64:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2ac68:      	b	0x2a9f8 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2238>
   2ac6c:      	mov	x1, x0
   2ac70:      	mov	x0, x20
   2ac74:      	mov	x20, x1
   2ac78:      	bl	0x459e0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   2ac7c:      	ldr	x0, [sp, #976]
   2ac80:      	cmp	x0, x22
   2ac84:      	b.eq	0x2a9f8 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2238>
   2ac88:      	ldr	x1, [sp, #992]
   2ac8c:      	add	x1, x1, #1    ; 0x84001 "Hand hardware"
   2ac90:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2ac94:      	b	0x2a9f8 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2238>
   2ac98:      	b	0x2ac6c <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x24ac>
   2ac9c:      	mov	x20, x0
   2aca0:      	b	0x2ac7c <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x24bc>
   2aca4:      	mov	x20, x0
   2aca8:      	b	0x2ac7c <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x24bc>
   2acac:      	b	0x2ac6c <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x24ac>
   2acb0:      	mov	x20, x0
   2acb4:      	b	0x2a9f8 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2238>
   2acb8:      	mov	x20, x0
   2acbc:      	b	0x2acd0 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2510>
   2acc0:      	mov	x1, x0
   2acc4:      	mov	x0, x20
   2acc8:      	mov	x20, x1
   2accc:      	bl	0x45b90 <rclcpp::Parameter::~Parameter()>
   2acd0:      	ldr	x0, [sp, #976]
   2acd4:      	cmp	x0, x22
   2acd8:      	b.eq	0x2a9e8 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2228>
   2acdc:      	ldr	x1, [sp, #992]
   2ace0:      	add	x1, x1, #1    ; 0x84001 "Hand hardware"
   2ace4:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2ace8:      	b	0x2a9e8 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2228>
   2acec:      	b	0x2acc0 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2500>
   2acf0:      	b	0x2ac6c <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x24ac>
   2acf4:      	mov	x20, x0
   2acf8:      	b	0x2ac7c <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x24bc>
   2acfc:      	mov	x20, x0
   2ad00:      	b	0x2ac7c <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x24bc>
   2ad04:      	ldr	x1, [sp, #600]
   2ad08:      	mov	x20, x0
   2ad0c:      	cbz	x1, 0x2aa10 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2250>
   2ad10:      	mov	x0, x1
   2ad14:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2ad18:      	b	0x2aa10 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2250>
   2ad1c:      	b	0x2ad04 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2544>
   2ad20:      	ldr	x1, [sp, #576]
   2ad24:      	mov	x21, x0
   2ad28:      	cbz	x1, 0x2ad74 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x25b4>
   2ad2c:      	mov	x0, x1
   2ad30:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2ad34:      	b	0x2ad74 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x25b4>
   2ad38:      	ldr	x1, [x23, #80]
   2ad3c:      	mov	x21, x0
   2ad40:      	cbz	x1, 0x2ad4c <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x258c>
   2ad44:      	mov	x0, x1
   2ad48:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2ad4c:      	ldr	x0, [x23, #56]
   2ad50:      	cbz	x0, 0x2ad58 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2598>
   2ad54:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2ad58:      	ldr	x0, [x23, #32]
   2ad5c:      	cbnz	x0, 0x2ad84 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x25c4>
   2ad60:      	ldr	x0, [sp, #72]
   2ad64:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2ad68:      	mov	x0, x23
   2ad6c:      	mov	x1, #144
   2ad70:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2ad74:      	mov	x0, x20
   2ad78:      	mov	x20, x21
   2ad7c:      	bl	0x471a0 <rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void> >::~SubscriptionOptionsWithAllocator()>
   2ad80:      	b	0x2a9e8 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2228>
   2ad84:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2ad88:      	b	0x2ad60 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x25a0>
   2ad8c:      	mov	x21, x0
   2ad90:      	ldr	x0, [sp, #72]
   2ad94:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2ad98:      	b	0x2ad74 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x25b4>
   2ad9c:      	mov	x21, x0
   2ada0:      	b	0x2ad74 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x25b4>
   2ada4:      	b	0x2ad20 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2560>
   2ada8:      	ldr	x1, [x23, #80]
   2adac:      	mov	x21, x0
   2adb0:      	cbz	x1, 0x2adbc <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x25fc>
   2adb4:      	mov	x0, x1
   2adb8:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2adbc:      	ldr	x0, [x23, #56]
   2adc0:      	cbz	x0, 0x2adc8 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2608>
   2adc4:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2adc8:      	ldr	x0, [x23, #32]
   2adcc:      	cbz	x0, 0x2add4 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2614>
   2add0:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2add4:      	mov	x0, x24
   2add8:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2addc:      	mov	x0, x23
   2ade0:      	mov	x1, #144
   2ade4:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2ade8:      	b	0x2ad74 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x25b4>
   2adec:      	mov	x20, x0
   2adf0:      	b	0x2ac18 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2458>
   2adf4:      	b	0x2a9d4 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2214>
   2adf8:      	mov	x21, x0
   2adfc:      	mov	x0, x24
   2ae00:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2ae04:      	b	0x2ad74 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x25b4>
   2ae08:      	mov	x21, x0
   2ae0c:      	b	0x2ad74 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x25b4>
   2ae10:      	b	0x2ad20 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2560>
   2ae14:      	ldr	x2, [sp, #976]
   2ae18:      	mov	x20, x0
   2ae1c:      	cmp	x2, x22
   2ae20:      	b.eq	0x2aa10 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2250>
   2ae24:      	ldr	x1, [sp, #992]
   2ae28:      	mov	x0, x2
   2ae2c:      	add	x1, x1, #1    ; 0x84001 "Hand hardware"
   2ae30:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2ae34:      	b	0x2aa10 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2250>
   2ae38:      	mov	x1, x0
   2ae3c:      	mov	x0, x20
   2ae40:      	mov	x20, x1
   2ae44:      	bl	0x1d200 <$x+0x620>    ; __cxa_free_exception@CXXABI_1.3
   2ae48:      	b	0x2a9e8 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2228>
   2ae4c:      	b	0x2a9d4 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2214>
   2ae50:      	ldr	x1, [sp, #576]
   2ae54:      	mov	x21, x0
   2ae58:      	cbz	x1, 0x2ae64 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x26a4>
   2ae5c:      	mov	x0, x1
   2ae60:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2ae64:      	mov	x0, x20
   2ae68:      	mov	x20, x21
   2ae6c:      	bl	0x471a0 <rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void> >::~SubscriptionOptionsWithAllocator()>
   2ae70:      	b	0x2acd0 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2510>
   2ae74:      	mov	x20, x0
   2ae78:      	b	0x2acd0 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2510>
   2ae7c:      	b	0x2acc0 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2500>
   2ae80:      	b	0x2acc0 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2500>
   2ae84:      	mov	x20, x0
   2ae88:      	b	0x2acd0 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2510>
   2ae8c:      	mov	x20, x0
   2ae90:      	b	0x2ac00 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2440>
   2ae94:      	mov	x20, x0
   2ae98:      	b	0x2ac18 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2458>
   2ae9c:      	mov	x1, x0
   2aea0:      	mov	x0, x20
   2aea4:      	mov	x20, x1
   2aea8:      	bl	0x459e0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   2aeac:      	b	0x2ac00 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2440>
   2aeb0:      	b	0x2ae50 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2690>
   2aeb4:      	ldr	x1, [x23, #80]
   2aeb8:      	mov	x21, x0
   2aebc:      	cbz	x1, 0x2aec8 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2708>
   2aec0:      	mov	x0, x1
   2aec4:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2aec8:      	ldr	x0, [x23, #56]
   2aecc:      	cbz	x0, 0x2aed4 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2714>
   2aed0:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2aed4:      	ldr	x0, [x23, #32]
   2aed8:      	cbz	x0, 0x2aee0 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2720>
   2aedc:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2aee0:      	mov	x0, x24
   2aee4:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2aee8:      	mov	x0, x23
   2aeec:      	mov	x1, #144
   2aef0:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2aef4:      	b	0x2ae64 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x26a4>
   2aef8:      	mov	x21, x0
   2aefc:      	mov	x0, x24
   2af00:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2af04:      	b	0x2ae64 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x26a4>
   2af08:      	mov	x21, x0
   2af0c:      	b	0x2ae64 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x26a4>
   2af10:      	mov	x20, x0
   2af14:      	b	0x2acd0 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2510>
   2af18:      	b	0x2ada8 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x25e8>
   2af1c:      	b	0x2adf8 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2638>
   2af20:      	mov	x21, x0
   2af24:      	b	0x2ad74 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x25b4>
   2af28:      	mov	x19, x0
   2af2c:      	mov	x0, x20
   2af30:      	bl	0x4c5a0 <rclcpp::NodeOptions::~NodeOptions()>
   2af34:      	ldr	x0, [sp, #976]
   2af38:      	add	x1, sp, #992
   2af3c:      	cmp	x0, x1
   2af40:      	b.eq	0x2af50 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2790>
   2af44:      	ldr	x1, [sp, #992]
   2af48:      	add	x1, x1, #1    ; 0x84001 "Hand hardware"
   2af4c:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2af50:      	mov	x0, x19
   2af54:      	bl	0x1dbe0 <$x+0x1000>    ; _Unwind_Resume@GCC_3.0
   2af58:      	mov	x20, x0
   2af5c:      	b	0x2acd0 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2510>
   2af60:      	mov	x21, x0
   2af64:      	b	0x2ae64 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x26a4>
   2af68:      	b	0x2aef8 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2738>
   2af6c:      	b	0x2aeb4 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x26f4>
   2af70:      	mov	x1, x0
   2af74:      	mov	x0, x20
   2af78:      	mov	x20, x1
   2af7c:      	bl	0x459e0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   2af80:      	ldr	x0, [sp, #592]
   2af84:      	ldr	x1, [sp, #608]
   2af88:      	sub	x1, x1, x0
   2af8c:      	cbz	x0, 0x2acd0 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2510>
   2af90:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2af94:      	b	0x2acd0 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2510>
   2af98:      	mov	x20, x0
   2af9c:      	b	0x2af80 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x27c0>
   2afa0:      	mov	x1, x0
   2afa4:      	mov	x0, x20
   2afa8:      	mov	x20, x1
   2afac:      	bl	0x4f0d0 <rclcpp::PublisherOptionsWithAllocator<std::allocator<void> >::~PublisherOptionsWithAllocator()>
   2afb0:      	b	0x2ac18 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2458>
   2afb4:      	ldr	x2, [sp, #976]
   2afb8:      	mov	x21, x0
   2afbc:      	cmp	x2, x22
   2afc0:      	b.eq	0x2afd4 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2814>
   2afc4:      	ldr	x1, [sp, #992]
   2afc8:      	mov	x0, x2
   2afcc:      	add	x1, x1, #1    ; 0x84001 "Hand hardware"
   2afd0:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2afd4:      	mov	x1, x21
   2afd8:      	b	0x2afa4 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x27e4>
   2afdc:      	b	0x2ae9c <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x26dc>
   2afe0:      	mov	x20, x0
   2afe4:      	b	0x2ac00 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2440>
   2afe8:      	mov	x20, x0
   2afec:      	b	0x2ac18 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2458>
   2aff0:      	b	0x2ae9c <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x26dc>
   2aff4:      	b	0x2afb4 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x27f4>
   2aff8:      	mov	x20, x0
   2affc:      	b	0x2ac18 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2458>
   2b000:      	mov	x1, x0
   2b004:      	b	0x2afa4 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x27e4>
   2b008:      	mov	x20, x0
   2b00c:      	b	0x2acd0 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2510>
   2b010:      	mov	x20, x0
   2b014:      	ldr	x0, [sp, #8]
   2b018:      	ldr	x2, [sp, #2000]
   2b01c:      	cmp	x2, x0
   2b020:      	b.eq	0x2a9e8 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2228>
   2b024:      	ldr	x1, [sp, #2016]
   2b028:      	mov	x0, x2
   2b02c:      	add	x1, x1, #1    ; 0x84001 "Hand hardware"
   2b030:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2b034:      	b	0x2a9e8 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2228>
   2b038:      	mov	x20, x0
   2b03c:      	b	0x2acd0 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2510>
   2b040:      	mov	x20, x0
   2b044:      	b	0x2acd0 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2510>
   2b048:      	mov	x1, x0
   2b04c:      	mov	x0, x20
   2b050:      	mov	x20, x1
   2b054:      	bl	0x459e0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   2b058:      	ldr	x0, [sp, #656]
   2b05c:      	ldr	x1, [sp, #672]
   2b060:      	sub	x1, x1, x0
   2b064:      	cbz	x0, 0x2acd0 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2510>
   2b068:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2b06c:      	b	0x2acd0 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2510>
   2b070:      	mov	x20, x0
   2b074:      	b	0x2b058 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2898>
   2b078:      	mov	x20, x0
   2b07c:      	b	0x2acd0 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2510>
   2b080:      	b	0x2b048 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2888>
   2b084:      	mov	x20, x0
   2b088:      	b	0x2acd0 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2510>
   2b08c:      	b	0x2b048 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2888>
   2b090:      	mov	x20, x0
   2b094:      	b	0x2b058 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2898>
   2b098:      	mov	x20, x0
   2b09c:      	b	0x2acd0 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2510>
   2b0a0:      	mov	x20, x0
   2b0a4:      	b	0x2b058 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2898>
   2b0a8:      	mov	x20, x0
   2b0ac:      	b	0x2acd0 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2510>
   2b0b0:      	mov	x1, x0
   2b0b4:      	mov	x0, x20
   2b0b8:      	mov	x20, x1
   2b0bc:      	bl	0x459e0 <rcl_interfaces::msg::ParameterDescriptor_<std::allocator<void> >::~ParameterDescriptor_()>
   2b0c0:      	b	0x2acd0 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2510>
   2b0c4:      	b	0x2acc0 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2500>
   2b0c8:      	b	0x2acc0 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2500>
   2b0cc:      	mov	x0, #16
   2b0d0:      	bl	0x1d050 <$x+0x470>    ; __cxa_allocate_exception@CXXABI_1.3
   2b0d4:      	adrp	x1, 0x83000 <wujihand_driver::WujiHandDriverNode::publish_state()+0xb4>
   2b0d8:      	mov	x20, x0
   2b0dc:      	add	x1, x1, #3880    ; 0x83f28 "publish_rate, diagnostics_rate, and home_duration_sec must be positive"
   2b0e0:      	bl	0x1dd80 <$x+0x11a0>    ; std::invalid_argument::invalid_argument(char const*)@GLIBCXX_3.4.21
   2b0e4:      	adrp	x2, 0xbe000 <wujihand_driver::WujiHandDriverNode::publish_state()+0x1b0>
   2b0e8:      	adrp	x1, 0xbe000 <wujihand_driver::WujiHandDriverNode::publish_state()+0x1b4>
   2b0ec:      	mov	x0, x20
   2b0f0:      	ldr	x2, [x2, #3984]
   2b0f4:      	ldr	x1, [x1, #4024]
   2b0f8:      	bl	0x1db50 <$x+0xf70>    ; __cxa_throw@CXXABI_1.3
   2b0fc:      	b	0x2b010 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2850>
   2b100:      	b	0x2ae38 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2678>
   2b104:      	mov	x20, x0
   2b108:      	b	0x2ac18 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2458>
   2b10c:      	b	0x2ae9c <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x26dc>
   2b110:      	mov	x20, x0
   2b114:      	b	0x2ac00 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2440>
   2b118:      	mov	x20, x0
   2b11c:      	b	0x2acd0 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2510>
   2b120:      	mov	x19, x0
   2b124:      	b	0x2af34 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2774>
   2b128:      	ldr	x2, [x19, #2784]
   2b12c:      	mov	x20, x0
   2b130:      	cmp	x24, x2
   2b134:      	b.eq	0x2aa00 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2240>
   2b138:      	ldr	x1, [x23, #16]
   2b13c:      	mov	x0, x2
   2b140:      	add	x1, x1, #1    ; 0xbe001 .data.rel.ro
   2b144:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2b148:      	b	0x2aa00 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2240>
   2b14c:      	mov	x20, x0
   2b150:      	b	0x2acd0 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2510>
   2b154:      	b	0x2acc0 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2500>
   2b158:      	b	0x2acc0 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2500>
   2b15c:      	mov	x20, x0
   2b160:      	b	0x2acd0 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2510>
   2b164:      	mov	x20, x0
   2b168:      	b	0x2ac00 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2440>
   2b16c:      	b	0x2ae9c <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x26dc>
   2b170:      	mov	x20, x0
   2b174:      	b	0x2ac18 <wujihand_driver::WujiHandDriverNode::WujiHandDriverNode()+0x2458>
   2b178:      	nop
   2b17c:      	nop

000000000002b180 <wujihand_driver::WujiHandDriverNode::publish_state()>:
   2b180:      	sub	sp, sp, #144
