
root/opt/kernelmind/apex_tool/install/lib/apex_can_bridge/apex_can_bridge_node:	file format elf64-littleaarch64

Disassembly of section .text:

00000000000407e0 <ApexCanBridgeNode::ApexCanBridgeNode()>:
   407e0:	stp    x29, x30, [sp, #-96]!
   407e4:	mov    x29, sp
   407e8:	stp    x19, x20, [sp, #16]
   407ec:	stp    x21, x22, [sp, #32]
   407f0:	stp    x23, x24, [sp, #48]
   407f4:	stp    x25, x26, [sp, #64]
   407f8:	stp    x27, x28, [sp, #80]
   407fc:	sub    sp, sp, #2672
   40800:	str    xzr, [sp, #1024]
   40804:	adrp   x2, 0x68000
   40808:	add    x21, sp, #608
   4080c:	mov    x19, x0
   40810:	ldr    x2, [x2, #3864]	// GOT 0x68f18 -> __stack_chk_guard
   40814:	mov    x0, x21
   40818:	adrp   x1, 0x45000
   4081c:	add    x1, x1, #1224	// 0x454c8 "apex_can_bridge_node"
   40820:	ldr    x3, [x2]
   40824:	str    x3, [sp, #2664]
   40828:	mov    x3, #0
   4082c:	add    x22, sp, #192
   40830:	bl     0x156e4 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   40834:	mov    x8, x22
   40838:	bl     0x13180 <rcutils_get_default_allocator@plt>
   4083c:	ldp    q0, q1, [x22]
   40840:	add    x23, sp, #80
   40844:	ldr    x2, [x22, #32]
   40848:	add    x20, sp, #1632
   4084c:	mov    x1, x23
   40850:	mov    x0, x20
   40854:	stp    q0, q1, [x23]
   40858:	str    x2, [x23, #32]
   4085c:	bl     0x138e0 <rclcpp::NodeOptions::NodeOptions(rcutils_allocator_s)@plt>
   40860:	mov    x2, x20
   40864:	mov    x1, x21
   40868:	mov    x0, x19
   4086c:	bl     0x13820 <rclcpp::Node::Node(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::NodeOptions const&)@plt>
   40870:	mov    x0, x20
   40874:	bl     0x290c0 <rclcpp::NodeOptions::~NodeOptions()>
   40878:	ldr    x0, [sp, #608]
   4087c:	add    x1, sp, #624
   40880:	str    x1, [sp, #8]
   40884:	cmp    x0, x1
   40888:	b.eq   0x40898 <ApexCanBridgeNode::ApexCanBridgeNode()+0xb8>
   4088c:	ldr    x1, [sp, #624]
   40890:	add    x1, x1, #1
   40894:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   40898:	movi   v0.4s, #0
   4089c:	adrp   x0, 0x66000
   408a0:	add    x0, x0, #1256	// 0x664e8 .data.rel.ro
   408a4:	str    x0, [x19]
   408a8:	adrp   x1, 0x45000
   408ac:	mov    x0, x20
   408b0:	add    x1, x1, #928	// 0x453a0 "left"
   408b4:	stp    q0, q0, [x19, #896]
   408b8:	stp    q0, q0, [x19, #928]
   408bc:	str    q0, [x19, #960]
   408c0:	bl     0x156e4 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   408c4:	add    x0, sp, #320
   408c8:	mov    x8, x0
   408cc:	mov    x1, x20
   408d0:	str    x0, [sp, #56]
   408d4:	mov    x0, x19
   408d8:	bl     0x2fc60 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   408dc:	ldr    x0, [sp, #1632]
   408e0:	add    x22, sp, #1648
   408e4:	cmp    x0, x22
   408e8:	b.eq   0x408f8 <ApexCanBridgeNode::ApexCanBridgeNode()+0x118>
   408ec:	ldr    x1, [sp, #1648]
   408f0:	add    x1, x1, #1
   408f4:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   408f8:	adrp   x1, 0x45000
   408fc:	mov    x0, x20
   40900:	add    x1, x1, #2808	// 0x45af8 "right"
   40904:	bl     0x156e4 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   40908:	add    x0, sp, #464
   4090c:	mov    x1, x20
   40910:	mov    x8, x0
   40914:	str    x0, [sp, #64]
   40918:	mov    x0, x19
   4091c:	bl     0x2fc60 <ApexCanBridgeNode::load_channel(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   40920:	ldr    x0, [sp, #1632]
   40924:	cmp    x0, x22
   40928:	b.eq   0x40938 <ApexCanBridgeNode::ApexCanBridgeNode()+0x158>
   4092c:	ldr    x1, [sp, #1648]
   40930:	add    x1, x1, #1
   40934:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   40938:	adrp   x1, 0x45000
   4093c:	mov    x0, x21
   40940:	add    x1, x1, #2816	// 0x45b00 "/apex_can/get_leftend"
   40944:	bl     0x156e4 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   40948:	add    x24, sp, #232
   4094c:	mov    x1, #100
   40950:	mov    x0, x24
   40954:	bl     0x13740 <rclcpp::QoS::QoS(unsigned long)@plt>
   40958:	mov    x5, #2
   4095c:	str    x5, [sp, #1632]
   40960:	add    x5, sp, #1616
   40964:	mov    x4, #1
   40968:	movi   v0.4s, #0
   4096c:	add    x26, sp, #1792
   40970:	add    x25, sp, #128
   40974:	mov    x3, x20
   40978:	stp    xzr, xzr, [x5, #24]
   4097c:	mov    x8, x25
   40980:	mov    x2, x24
   40984:	str    xzr, [sp, #1656]
   40988:	mov    x1, x21
   4098c:	str    xzr, [sp, #1664]
   40990:	mov    x0, x19
   40994:	stp    xzr, xzr, [x5, #56]
   40998:	str    xzr, [sp, #1688]
   4099c:	str    xzr, [sp, #1696]
   409a0:	stp    xzr, xzr, [x5, #88]
   409a4:	str    xzr, [sp, #1720]
   409a8:	str    xzr, [sp, #1728]
   409ac:	str    x4, [sp, #1736]
   409b0:	add    x4, sp, #2128
   409b4:	str    q0, [sp, #1744]
   409b8:	str    q0, [sp, #1760]
   409bc:	str    x26, [sp, #1776]
   409c0:	str    xzr, [sp, #1784]
   409c4:	strb   wzr, [sp, #1792]
   409c8:	str    q0, [sp, #1808]
   409cc:	str    xzr, [sp, #1824]
   409d0:	stp    xzr, xzr, [x5, #216]
   409d4:	str    xzr, [sp, #1848]
   409d8:	str    xzr, [sp, #1856]
   409dc:	stur   q0, [x5, #248]
   409e0:	stur   q0, [x4, #-248]
   409e4:	stur   q0, [x4, #-232]
   409e8:	bl     0x31e10 <std::shared_ptr<rclcpp::Publisher<can_msgs::msg::Frame_<std::allocator<void> >, std::allocator<void> > > rclcpp::Node::create_publisher<can_msgs::msg::Frame_<std::allocator<void> >, std::allocator<void>, rclcpp::Publisher<can_msgs::msg::Frame_<std::allocator<void> >, std::allocator<void> > >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::QoS const&, rclcpp::PublisherOptionsWithAllocator<std::allocator<void> > const&)>
   409ec:	ldr    q0, [sp, #128]
   409f0:	stp    xzr, xzr, [sp, #128]
   409f4:	ldr    x0, [x19, #920]
   409f8:	str    q0, [x19, #912]
   409fc:	cbz    x0, 0x40a10 <ApexCanBridgeNode::ApexCanBridgeNode()+0x230>
   40a00:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   40a04:	ldr    x0, [sp, #136]
   40a08:	cbz    x0, 0x40a10 <ApexCanBridgeNode::ApexCanBridgeNode()+0x230>
   40a0c:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   40a10:	mov    x0, x20
   40a14:	bl     0x2b220 <rclcpp::PublisherOptionsWithAllocator<std::allocator<void> >::~PublisherOptionsWithAllocator()>
   40a18:	ldr    x1, [sp, #8]
   40a1c:	ldr    x0, [sp, #608]
   40a20:	cmp    x0, x1
   40a24:	b.eq   0x40a34 <ApexCanBridgeNode::ApexCanBridgeNode()+0x254>
   40a28:	ldr    x1, [sp, #624]
   40a2c:	add    x1, x1, #1
   40a30:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   40a34:	adrp   x1, 0x45000
   40a38:	mov    x0, x21
   40a3c:	add    x1, x1, #2840	// 0x45b18 "/apex_can/get_rightend"
   40a40:	bl     0x156e4 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   40a44:	mov    x0, x24
   40a48:	mov    x1, #100
   40a4c:	bl     0x13740 <rclcpp::QoS::QoS(unsigned long)@plt>
   40a50:	mov    x5, #2
   40a54:	str    x5, [sp, #1632]
   40a58:	add    x5, sp, #1616
   40a5c:	mov    x4, #1
   40a60:	movi   v0.4s, #0
   40a64:	add    x0, sp, #176
   40a68:	mov    x8, x0
   40a6c:	mov    x3, x20
   40a70:	stp    xzr, xzr, [x5, #24]
   40a74:	mov    x2, x24
   40a78:	mov    x1, x21
   40a7c:	str    xzr, [sp, #1656]
   40a80:	str    xzr, [sp, #1664]
   40a84:	stp    xzr, xzr, [x5, #56]
   40a88:	str    xzr, [sp, #1688]
   40a8c:	str    xzr, [sp, #1696]
   40a90:	stp    xzr, xzr, [x5, #88]
   40a94:	str    xzr, [sp, #1720]
   40a98:	str    xzr, [sp, #1728]
   40a9c:	str    x4, [sp, #1736]
   40aa0:	add    x4, sp, #2128
   40aa4:	str    q0, [sp, #1744]
   40aa8:	str    q0, [sp, #1760]
   40aac:	str    x26, [sp, #1776]
   40ab0:	str    xzr, [sp, #1784]
   40ab4:	strb   wzr, [sp, #1792]
   40ab8:	str    q0, [sp, #1808]
   40abc:	str    xzr, [sp, #1824]
   40ac0:	stp    xzr, xzr, [x5, #216]
   40ac4:	str    xzr, [sp, #1848]
   40ac8:	str    xzr, [sp, #1856]
   40acc:	str    x0, [sp, #16]
   40ad0:	mov    x0, x19
   40ad4:	stur   q0, [x5, #248]
   40ad8:	stur   q0, [x4, #-248]
   40adc:	stur   q0, [x4, #-232]
   40ae0:	bl     0x31e10 <std::shared_ptr<rclcpp::Publisher<can_msgs::msg::Frame_<std::allocator<void> >, std::allocator<void> > > rclcpp::Node::create_publisher<can_msgs::msg::Frame_<std::allocator<void> >, std::allocator<void>, rclcpp::Publisher<can_msgs::msg::Frame_<std::allocator<void> >, std::allocator<void> > >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::QoS const&, rclcpp::PublisherOptionsWithAllocator<std::allocator<void> > const&)>
   40ae4:	ldr    q0, [sp, #176]
   40ae8:	stp    xzr, xzr, [sp, #176]
   40aec:	ldr    x0, [x19, #936]
   40af0:	str    q0, [x19, #928]
   40af4:	cbz    x0, 0x40b08 <ApexCanBridgeNode::ApexCanBridgeNode()+0x328>
   40af8:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   40afc:	ldr    x0, [sp, #184]
   40b00:	cbz    x0, 0x40b08 <ApexCanBridgeNode::ApexCanBridgeNode()+0x328>
   40b04:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   40b08:	mov    x0, x20
   40b0c:	bl     0x2b220 <rclcpp::PublisherOptionsWithAllocator<std::allocator<void> >::~PublisherOptionsWithAllocator()>
   40b10:	ldr    x1, [sp, #8]
   40b14:	ldr    x0, [sp, #608]
   40b18:	cmp    x0, x1
   40b1c:	b.eq   0x40b2c <ApexCanBridgeNode::ApexCanBridgeNode()+0x34c>
   40b20:	ldr    x1, [sp, #624]
   40b24:	add    x1, x1, #1
   40b28:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   40b2c:	add    x0, sp, #160
   40b30:	mov    x8, x0
   40b34:	mov    x0, x19
   40b38:	str    x8, [sp, #40]
   40b3c:	bl     0x13750 <rclcpp::Node::get_logger() const@plt>
   40b40:	mov    x8, x25
   40b44:	mov    x0, x19
   40b48:	bl     0x13850 <rclcpp::Node::get_clock()@plt>
   40b4c:	ldr    x2, [sp, #160]
   40b50:	add    x27, sp, #240
   40b54:	add    x1, sp, #168
   40b58:	mov    x0, x27
   40b5c:	str    x2, [sp, #232]
   40b60:	bl     0x25f10 <std::__shared_count<(__gnu_cxx::_Lock_policy)2>::__shared_count(std::__shared_count<(__gnu_cxx::_Lock_policy)2> const&)>
   40b64:	str    x22, [sp, #1632]
   40b68:	ldp    x1, x2, [sp, #320]
   40b6c:	mov    x0, x20
   40b70:	ldr    x3, [sp, #128]
   40b74:	str    x3, [sp, #32]
   40b78:	ldr    x3, [sp, #136]
   40b7c:	str    x3, [sp, #24]
   40b80:	add    x2, x1, x2
   40b84:	stp    xzr, xzr, [sp, #128]
   40b88:	bl     0x154b0 <void std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_construct<char*>(char*, char*, std::forward_iterator_tag) (.constprop.0)>
   40b8c:	ldp    x1, x2, [sp, #352]
   40b90:	add    x28, sp, #1664
   40b94:	add    x25, sp, #1680
   40b98:	mov    x0, x28
   40b9c:	str    x25, [sp, #1664]
   40ba0:	add    x2, x1, x2
   40ba4:	bl     0x154b0 <void std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_construct<char*>(char*, char*, std::forward_iterator_tag) (.constprop.0)>
   40ba8:	add    x0, sp, #592
   40bac:	str    xzr, [sp, #1736]
   40bb0:	ldr    d0, [sp, #384]
   40bb4:	ldr    x1, [sp, #408]
   40bb8:	ldur   q1, [x0, #-200]
   40bbc:	add    x0, sp, #1616
   40bc0:	stp    xzr, xzr, [x0, #104]
   40bc4:	add    x0, sp, #1616
   40bc8:	stur   q1, [x0, #88]
   40bcc:	ldr    x0, [sp, #416]
   40bd0:	str    d0, [sp, #1696]
   40bd4:	subs   x26, x0, x1
   40bd8:	b.eq   0x417ac <ApexCanBridgeNode::ApexCanBridgeNode()+0xfcc>
   40bdc:	mov    x0, #9223372036854775804
   40be0:	cmp    x26, x0
   40be4:	b.hi   0x418b4 <ApexCanBridgeNode::ApexCanBridgeNode()+0x10d4>
   40be8:	mov    x0, x26
   40bec:	bl     0x131c0 <operator new(unsigned long)@plt>
   40bf0:	mov    x3, x0
   40bf4:	ldp    x1, x0, [sp, #408]
   40bf8:	sub    x2, x0, x1
   40bfc:	dup    v0.2d, x3
   40c00:	add    x4, sp, #1616
   40c04:	add    x26, x3, x26
   40c08:	str    x26, [sp, #1736]
   40c0c:	stur   q0, [x4, #104]
   40c10:	cmp    x1, x0
   40c14:	b.eq   0x40c2c <ApexCanBridgeNode::ApexCanBridgeNode()+0x44c>
   40c18:	mov    x0, x3
   40c1c:	str    x2, [sp, #48]
   40c20:	bl     0x13370 <memmove@plt>
   40c24:	mov    x3, x0
   40c28:	ldr    x2, [sp, #48]
   40c2c:	add    x0, sp, #1744
   40c30:	add    x3, x3, x2
   40c34:	stp    xzr, xzr, [x0]
   40c38:	ldp    x1, x0, [sp, #432]
   40c3c:	str    x3, [sp, #1728]
   40c40:	str    xzr, [sp, #1760]
   40c44:	subs   x26, x0, x1
   40c48:	b.eq   0x417b8 <ApexCanBridgeNode::ApexCanBridgeNode()+0xfd8>
   40c4c:	mov    x0, #9223372036854775804
   40c50:	cmp    x26, x0
   40c54:	b.hi   0x418bc <ApexCanBridgeNode::ApexCanBridgeNode()+0x10dc>
   40c58:	mov    x0, x26
   40c5c:	bl     0x131c0 <operator new(unsigned long)@plt>
   40c60:	mov    x3, x0
   40c64:	ldp    x1, x0, [sp, #432]
   40c68:	sub    x2, x0, x1
   40c6c:	dup    v0.2d, x3
   40c70:	add    x26, x3, x26
   40c74:	str    x26, [sp, #1760]
   40c78:	str    q0, [sp, #1744]
   40c7c:	cmp    x0, x1
   40c80:	b.eq   0x40c98 <ApexCanBridgeNode::ApexCanBridgeNode()+0x4b8>
   40c84:	mov    x0, x3
   40c88:	str    x2, [sp, #48]
   40c8c:	bl     0x13370 <memmove@plt>
   40c90:	mov    x3, x0
   40c94:	ldr    x2, [sp, #48]
   40c98:	add    x3, x3, x2
   40c9c:	add    x9, sp, #608
   40ca0:	adrp   x1, 0x36000
   40ca4:	adrp   x2, 0x1a000
   40ca8:	add    x1, x1, #1328	// 0x36530 .text
   40cac:	add    x2, x2, #3536	// 0x1add0 .text
   40cb0:	mov    x0, #264
   40cb4:	stp    x19, xzr, [x9]
   40cb8:	stp    x2, x1, [x9, #16]
   40cbc:	str    x3, [sp, #1752]
   40cc0:	bl     0x131c0 <operator new(unsigned long)@plt>
   40cc4:	ldr    x2, [sp, #232]
   40cc8:	mov    x26, x0
   40ccc:	str    x2, [x0], #8
   40cd0:	mov    x1, x27
   40cd4:	bl     0x25f10 <std::__shared_count<(__gnu_cxx::_Lock_policy)2>::__shared_count(std::__shared_count<(__gnu_cxx::_Lock_policy)2> const&)>
   40cd8:	ldp    x3, x0, [sp, #24]
   40cdc:	add    x2, x26, #48
   40ce0:	ldr    x1, [sp, #1632]
   40ce4:	stp    x0, x3, [x26, #16]
   40ce8:	add    x0, x26, #32
   40cec:	str    x2, [x26, #32]
   40cf0:	cmp    x1, x22
   40cf4:	b.eq   0x417dc <ApexCanBridgeNode::ApexCanBridgeNode()+0xffc>
   40cf8:	str    x1, [x26, #32]
   40cfc:	ldr    x1, [sp, #1648]
   40d00:	str    x1, [x0, #16]
   40d04:	ldr    x1, [sp, #1640]
   40d08:	str    x1, [x0, #8]
   40d0c:	ldr    x0, [sp, #1664]
   40d10:	add    x2, x26, #80
   40d14:	str    x2, [x26, #64]
   40d18:	add    x1, x26, #64
   40d1c:	str    x22, [sp, #1632]
   40d20:	str    xzr, [sp, #1640]
   40d24:	strb   wzr, [sp, #1648]
   40d28:	cmp    x0, x25
   40d2c:	b.eq   0x4180c <ApexCanBridgeNode::ApexCanBridgeNode()+0x102c>
   40d30:	str    x0, [x26, #64]
   40d34:	ldr    x0, [sp, #1680]
   40d38:	str    x0, [x1, #16]
   40d3c:	add    x2, sp, #1616
   40d40:	add    x0, sp, #1616
   40d44:	ldr    d4, [sp, #1696]
   40d48:	add    x8, x26, #104
   40d4c:	movi   v0.4s, #0
   40d50:	ldur   q5, [x0, #88]
   40d54:	ldur   q3, [x2, #104]
   40d58:	ldur   q2, [x2, #120]
   40d5c:	strb   wzr, [sp, #1680]
   40d60:	ldur   q1, [x2, #136]
   40d64:	str    x25, [sp, #1664]
   40d68:	ldr    x2, [sp, #1672]
   40d6c:	str    x2, [x1, #8]
   40d70:	stp    xzr, xzr, [x26, #168]
   40d74:	str    d4, [x26, #96]
   40d78:	stp    q5, q3, [x8]
   40d7c:	stp    q2, q1, [x8, #32]
   40d80:	ldr    x1, [sp, #632]
   40d84:	stp    xzr, x1, [x26, #184]
   40d88:	add    x1, sp, #1616
   40d8c:	ldr    x2, [sp, #624]
   40d90:	str    xzr, [sp, #1672]
   40d94:	stur   q0, [x1, #104]
   40d98:	stur   q0, [x1, #120]
   40d9c:	stur   q0, [x1, #136]
   40da0:	cbz    x2, 0x417ec <ApexCanBridgeNode::ApexCanBridgeNode()+0x100c>
   40da4:	add    x1, sp, #592
   40da8:	mov    w3, #-1
   40dac:	str    x2, [x26, #184]
   40db0:	str    w3, [x26, #200]
   40db4:	ldp    x4, x5, [x1, #16]
   40db8:	add    x1, x26, #216
   40dbc:	stp    x4, x5, [x26, #168]
   40dc0:	strb   wzr, [x26, #204]
   40dc4:	str    xzr, [x26, #208]
   40dc8:	stp    xzr, xzr, [x26, #216]
   40dcc:	stp    xzr, xzr, [x1, #16]
   40dd0:	stp    xzr, xzr, [x1, #32]
   40dd4:	mov    x0, x20
   40dd8:	bl     0x15190 <(anonymous namespace)::ChannelConfig::~ChannelConfig()>
   40ddc:	ldr    x0, [sp, #240]
   40de0:	cbz    x0, 0x40de8 <ApexCanBridgeNode::ApexCanBridgeNode()+0x608>
   40de4:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   40de8:	ldr    x3, [x19, #896]
   40dec:	str    x26, [x19, #896]
   40df0:	cbz    x3, 0x40e70 <ApexCanBridgeNode::ApexCanBridgeNode()+0x690>
   40df4:	add    x0, x3, #204
   40df8:	stlrb  wzr, [x0]
   40dfc:	ldr    x1, [x3, #208]
   40e00:	add    x0, x3, #208
   40e04:	cbnz   x1, 0x4185c <ApexCanBridgeNode::ApexCanBridgeNode()+0x107c>
   40e08:	ldr    w0, [x3, #200]
   40e0c:	tbz    w0, #31, 0x41870 <ApexCanBridgeNode::ApexCanBridgeNode()+0x1090>
   40e10:	ldr    x4, [x3, #184]
   40e14:	add    x1, x3, #168
   40e18:	cbz    x4, 0x40e30 <ApexCanBridgeNode::ApexCanBridgeNode()+0x650>
   40e1c:	mov    x0, x1
   40e20:	mov    w2, #3
   40e24:	str    x3, [sp, #24]
   40e28:	blr    x4
   40e2c:	ldr    x3, [sp, #24]
   40e30:	add    x0, x3, #32
   40e34:	str    x3, [sp, #24]
   40e38:	bl     0x15190 <(anonymous namespace)::ChannelConfig::~ChannelConfig()>
   40e3c:	ldr    x3, [sp, #24]
   40e40:	ldr    x0, [x3, #24]
   40e44:	cbz    x0, 0x40e50 <ApexCanBridgeNode::ApexCanBridgeNode()+0x670>
   40e48:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   40e4c:	ldr    x3, [sp, #24]
   40e50:	ldr    x0, [x3, #8]
   40e54:	cbz    x0, 0x40e64 <ApexCanBridgeNode::ApexCanBridgeNode()+0x684>
   40e58:	str    x3, [sp, #24]
   40e5c:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   40e60:	ldr    x3, [sp, #24]
   40e64:	mov    x0, x3
   40e68:	mov    x1, #264
   40e6c:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   40e70:	ldr    x0, [sp, #136]
   40e74:	cbz    x0, 0x40e7c <ApexCanBridgeNode::ApexCanBridgeNode()+0x69c>
   40e78:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   40e7c:	ldr    x0, [sp, #168]
   40e80:	cbz    x0, 0x40e88 <ApexCanBridgeNode::ApexCanBridgeNode()+0x6a8>
   40e84:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   40e88:	ldr    x8, [sp, #16]
   40e8c:	mov    x0, x19
   40e90:	bl     0x13750 <rclcpp::Node::get_logger() const@plt>
   40e94:	add    x0, sp, #144
   40e98:	mov    x8, x0
   40e9c:	mov    x0, x19
   40ea0:	str    x8, [sp, #48]
   40ea4:	bl     0x13850 <rclcpp::Node::get_clock()@plt>
   40ea8:	ldr    x2, [sp, #176]
   40eac:	add    x1, sp, #184
   40eb0:	mov    x0, x27
   40eb4:	str    x2, [sp, #232]
   40eb8:	bl     0x25f10 <std::__shared_count<(__gnu_cxx::_Lock_policy)2>::__shared_count(std::__shared_count<(__gnu_cxx::_Lock_policy)2> const&)>
   40ebc:	str    x22, [sp, #1632]
   40ec0:	ldp    x1, x2, [sp, #464]
   40ec4:	mov    x0, x20
   40ec8:	ldr    x3, [sp, #144]
   40ecc:	str    x3, [sp, #32]
   40ed0:	ldr    x3, [sp, #152]
   40ed4:	str    x3, [sp, #24]
   40ed8:	add    x2, x1, x2
   40edc:	stp    xzr, xzr, [sp, #144]
   40ee0:	bl     0x154b0 <void std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_construct<char*>(char*, char*, std::forward_iterator_tag) (.constprop.0)>
   40ee4:	ldp    x1, x2, [sp, #496]
   40ee8:	mov    x0, x28
   40eec:	str    x25, [sp, #1664]
   40ef0:	add    x2, x1, x2
   40ef4:	bl     0x154b0 <void std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_construct<char*>(char*, char*, std::forward_iterator_tag) (.constprop.0)>
   40ef8:	add    x0, sp, #592
   40efc:	str    xzr, [sp, #1736]
   40f00:	ldr    d0, [sp, #528]
   40f04:	ldr    x1, [sp, #552]
   40f08:	ldur   q1, [x0, #-56]
   40f0c:	add    x0, sp, #1616
   40f10:	stp    xzr, xzr, [x0, #104]
   40f14:	add    x0, sp, #1616
   40f18:	stur   q1, [x0, #88]
   40f1c:	ldr    x0, [sp, #560]
   40f20:	str    d0, [sp, #1696]
   40f24:	subs   x26, x0, x1
   40f28:	b.eq   0x417c4 <ApexCanBridgeNode::ApexCanBridgeNode()+0xfe4>
   40f2c:	mov    x0, #9223372036854775804
   40f30:	cmp    x26, x0
   40f34:	b.hi   0x418cc <ApexCanBridgeNode::ApexCanBridgeNode()+0x10ec>
   40f38:	mov    x0, x26
   40f3c:	bl     0x131c0 <operator new(unsigned long)@plt>
   40f40:	mov    x3, x0
   40f44:	ldr    x1, [sp, #552]
   40f48:	ldr    x0, [sp, #560]
   40f4c:	sub    x28, x0, x1
   40f50:	dup    v0.2d, x3
   40f54:	add    x2, sp, #1616
   40f58:	add    x26, x3, x26
   40f5c:	str    x26, [sp, #1736]
   40f60:	stur   q0, [x2, #104]
   40f64:	cmp    x0, x1
   40f68:	b.eq   0x40f7c <ApexCanBridgeNode::ApexCanBridgeNode()+0x79c>
   40f6c:	mov    x0, x3
   40f70:	mov    x2, x28
   40f74:	bl     0x13370 <memmove@plt>
   40f78:	mov    x3, x0
   40f7c:	add    x0, sp, #1744
   40f80:	add    x3, x3, x28
   40f84:	ldr    x1, [sp, #576]
   40f88:	stp    xzr, xzr, [x0]
   40f8c:	ldr    x0, [sp, #584]
   40f90:	str    x3, [sp, #1728]
   40f94:	str    xzr, [sp, #1760]
   40f98:	subs   x26, x0, x1
   40f9c:	b.eq   0x417d0 <ApexCanBridgeNode::ApexCanBridgeNode()+0xff0>
   40fa0:	mov    x0, #9223372036854775804
   40fa4:	cmp    x26, x0
   40fa8:	b.hi   0x418d4 <ApexCanBridgeNode::ApexCanBridgeNode()+0x10f4>
   40fac:	mov    x0, x26
   40fb0:	bl     0x131c0 <operator new(unsigned long)@plt>
   40fb4:	mov    x3, x0
   40fb8:	ldr    x1, [sp, #576]
   40fbc:	ldr    x0, [sp, #584]
   40fc0:	sub    x28, x0, x1
   40fc4:	dup    v0.2d, x3
   40fc8:	add    x26, x3, x26
   40fcc:	str    x26, [sp, #1760]
   40fd0:	str    q0, [sp, #1744]
   40fd4:	cmp    x1, x0
   40fd8:	b.eq   0x40fec <ApexCanBridgeNode::ApexCanBridgeNode()+0x80c>
   40fdc:	mov    x0, x3
   40fe0:	mov    x2, x28
   40fe4:	bl     0x13370 <memmove@plt>
   40fe8:	mov    x3, x0
   40fec:	add    x7, sp, #608
   40ff0:	add    x3, x3, x28
   40ff4:	adrp   x1, 0x36000
   40ff8:	adrp   x2, 0x1a000
   40ffc:	add    x1, x1, #1344	// 0x36540 .text
   41000:	add    x2, x2, #3600	// 0x1ae10 .text
   41004:	stp    x19, xzr, [x7]
   41008:	mov    x0, #264
   4100c:	stp    x2, x1, [x7, #16]
   41010:	str    x3, [sp, #1752]
   41014:	bl     0x131c0 <operator new(unsigned long)@plt>
   41018:	ldr    x2, [sp, #232]
   4101c:	mov    x26, x0
   41020:	str    x2, [x0], #8
   41024:	mov    x1, x27
   41028:	bl     0x25f10 <std::__shared_count<(__gnu_cxx::_Lock_policy)2>::__shared_count(std::__shared_count<(__gnu_cxx::_Lock_policy)2> const&)>
   4102c:	ldp    x3, x0, [sp, #24]
   41030:	add    x2, x26, #48
   41034:	ldr    x1, [sp, #1632]
   41038:	stp    x0, x3, [x26, #16]
   4103c:	add    x0, x26, #32
   41040:	str    x2, [x26, #32]
   41044:	cmp    x1, x22
   41048:	b.eq   0x4184c <ApexCanBridgeNode::ApexCanBridgeNode()+0x106c>
   4104c:	str    x1, [x26, #32]
   41050:	ldr    x1, [sp, #1648]
   41054:	str    x1, [x0, #16]
   41058:	ldr    x1, [sp, #1640]
   4105c:	str    x1, [x0, #8]
   41060:	ldr    x0, [sp, #1664]
   41064:	add    x2, x26, #80
   41068:	str    x2, [x26, #64]
   4106c:	add    x1, x26, #64
   41070:	str    x22, [sp, #1632]
   41074:	str    xzr, [sp, #1640]
   41078:	strb   wzr, [sp, #1648]
   4107c:	cmp    x0, x25
   41080:	b.eq   0x4183c <ApexCanBridgeNode::ApexCanBridgeNode()+0x105c>
   41084:	str    x0, [x26, #64]
   41088:	ldr    x0, [sp, #1680]
   4108c:	str    x0, [x1, #16]
   41090:	add    x2, sp, #1616
   41094:	add    x0, sp, #1616
   41098:	ldr    d4, [sp, #1696]
   4109c:	add    x6, x26, #104
   410a0:	movi   v0.4s, #0
   410a4:	ldur   q5, [x0, #88]
   410a8:	ldur   q3, [x2, #104]
   410ac:	ldur   q2, [x2, #120]
   410b0:	strb   wzr, [sp, #1680]
   410b4:	ldur   q1, [x2, #136]
   410b8:	str    x25, [sp, #1664]
   410bc:	ldr    x2, [sp, #1672]
   410c0:	str    x2, [x1, #8]
   410c4:	stp    xzr, xzr, [x26, #168]
   410c8:	str    d4, [x26, #96]
   410cc:	stp    q5, q3, [x6]
   410d0:	stp    q2, q1, [x6, #32]
   410d4:	ldr    x1, [sp, #632]
   410d8:	stp    xzr, x1, [x26, #184]
   410dc:	add    x1, sp, #1616
   410e0:	ldr    x2, [sp, #624]
   410e4:	str    xzr, [sp, #1672]
   410e8:	stur   q0, [x1, #104]
   410ec:	stur   q0, [x1, #120]
   410f0:	stur   q0, [x1, #136]
   410f4:	cbz    x2, 0x4181c <ApexCanBridgeNode::ApexCanBridgeNode()+0x103c>
   410f8:	add    x1, sp, #592
   410fc:	mov    w3, #-1
   41100:	str    x2, [x26, #184]
   41104:	str    w3, [x26, #200]
   41108:	ldp    x4, x5, [x1, #16]
   4110c:	add    x1, x26, #216
   41110:	stp    x4, x5, [x26, #168]
   41114:	strb   wzr, [x26, #204]
   41118:	str    xzr, [x26, #208]
   4111c:	stp    xzr, xzr, [x26, #216]
   41120:	stp    xzr, xzr, [x1, #16]
   41124:	stp    xzr, xzr, [x1, #32]
   41128:	mov    x0, x20
   4112c:	bl     0x15190 <(anonymous namespace)::ChannelConfig::~ChannelConfig()>
   41130:	ldr    x0, [sp, #240]
   41134:	cbz    x0, 0x4113c <ApexCanBridgeNode::ApexCanBridgeNode()+0x95c>
   41138:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4113c:	ldr    x22, [x19, #904]
   41140:	str    x26, [x19, #904]
   41144:	cbz    x22, 0x411a8 <ApexCanBridgeNode::ApexCanBridgeNode()+0x9c8>
   41148:	add    x0, x22, #204
   4114c:	stlrb  wzr, [x0]
   41150:	ldr    x1, [x22, #208]
   41154:	add    x0, x22, #208
   41158:	cbnz   x1, 0x41890 <ApexCanBridgeNode::ApexCanBridgeNode()+0x10b0>
   4115c:	ldr    w0, [x22, #200]
   41160:	tbz    w0, #31, 0x4189c <ApexCanBridgeNode::ApexCanBridgeNode()+0x10bc>
   41164:	ldr    x3, [x22, #184]
   41168:	add    x1, x22, #168
   4116c:	cbz    x3, 0x4117c <ApexCanBridgeNode::ApexCanBridgeNode()+0x99c>
   41170:	mov    x0, x1
   41174:	mov    w2, #3
   41178:	blr    x3
   4117c:	add    x0, x22, #32
   41180:	bl     0x15190 <(anonymous namespace)::ChannelConfig::~ChannelConfig()>
   41184:	ldr    x0, [x22, #24]
   41188:	cbz    x0, 0x41190 <ApexCanBridgeNode::ApexCanBridgeNode()+0x9b0>
   4118c:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   41190:	ldr    x0, [x22, #8]
   41194:	cbz    x0, 0x4119c <ApexCanBridgeNode::ApexCanBridgeNode()+0x9bc>
   41198:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4119c:	mov    x0, x22
   411a0:	mov    x1, #264
   411a4:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   411a8:	ldr    x0, [sp, #152]
   411ac:	cbz    x0, 0x411b4 <ApexCanBridgeNode::ApexCanBridgeNode()+0x9d4>
   411b0:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   411b4:	ldr    x0, [sp, #184]
   411b8:	cbz    x0, 0x411c0 <ApexCanBridgeNode::ApexCanBridgeNode()+0x9e0>
   411bc:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   411c0:	adrp   x1, 0x45000
   411c4:	mov    x0, x21
   411c8:	add    x1, x1, #2864	// 0x45b30 "/apex_can/send_leftend"
   411cc:	bl     0x156e4 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   411d0:	mov    x0, x24
   411d4:	mov    x1, #100
   411d8:	bl     0x13740 <rclcpp::QoS::QoS(unsigned long)@plt>
   411dc:	add    x4, sp, #1616
   411e0:	movi   v1.2s, #2
   411e4:	movi   v0.4s, #0
   411e8:	mov    x3, #1
   411ec:	mov    x2, #2
   411f0:	add    x28, sp, #1816
   411f4:	stp    xzr, xzr, [x4, #16]
   411f8:	adrp   x1, 0x45000
   411fc:	mov    x0, x28
   41200:	str    xzr, [sp, #1648]
   41204:	add    x1, x1, #2888	// 0x45b48 "/statistics"
   41208:	str    xzr, [sp, #1656]
   4120c:	stp    xzr, xzr, [x4, #48]
   41210:	str    xzr, [sp, #1680]
   41214:	str    xzr, [sp, #1688]
   41218:	stp    xzr, xzr, [x4, #80]
   4121c:	str    xzr, [sp, #1712]
   41220:	str    xzr, [sp, #1720]
   41224:	stp    xzr, xzr, [x4, #112]
   41228:	str    xzr, [sp, #1744]
   4122c:	str    xzr, [sp, #1752]
   41230:	str    x3, [sp, #1760]
   41234:	str    x19, [sp, #160]
   41238:	stur   q0, [x4, #152]
   4123c:	str    d1, [sp, #1784]
   41240:	str    q0, [sp, #1792]
   41244:	str    x2, [sp, #1808]
   41248:	bl     0x156e4 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   4124c:	movi   v0.4s, #0
   41250:	mov    x1, #1000
   41254:	str    x1, [sp, #1848]
   41258:	add    x1, sp, #2128
   4125c:	add    x2, sp, #1872
   41260:	add    x4, sp, #1928
   41264:	str    x2, [sp, #1856]
   41268:	sub    x5, x1, #152
   4126c:	str    xzr, [sp, #1864]
   41270:	add    x3, sp, #1960
   41274:	strb   wzr, [sp, #1872]
   41278:	mov    x0, #24
   4127c:	str    q0, [sp, #1888]
   41280:	str    xzr, [sp, #1904]
   41284:	stp    xzr, xzr, [x1, #-216]
   41288:	strb   wzr, [sp, #1960]
   4128c:	stp    xzr, xzr, [x4]
   41290:	stp    x3, xzr, [x4, #16]
   41294:	stp    q0, q0, [x5]
   41298:	stp    q0, q0, [x5, #32]
   4129c:	stp    x2, x3, [sp, #24]
   412a0:	str    xzr, [sp, #2040]
   412a4:	bl     0x131c0 <operator new(unsigned long)@plt>
   412a8:	mov    x25, x0
   412ac:	movi   v0.2s, #1
   412b0:	adrp   x27, 0x66000
   412b4:	add    x1, x27, #1616	// 0x66650 .data.rel.ro
   412b8:	mov    x0, #144
   412bc:	str    xzr, [sp, #176]
   412c0:	str    x1, [x25]
   412c4:	str    d0, [x25, #8]
   412c8:	bl     0x131c0 <operator new(unsigned long)@plt>
   412cc:	movi   v1.2s, #1
   412d0:	mov    x22, x0
   412d4:	mov    x26, x0
   412d8:	adrp   x0, 0x66000
   412dc:	movi   v0.4s, #0
   412e0:	add    x0, x0, #1672	// 0x66688 .data.rel.ro
   412e4:	adrp   x1, 0x66000
   412e8:	add    x1, x1, #1088	// 0x66440 .data.rel.ro
   412ec:	str    d1, [x22, #8]
   412f0:	str    x0, [x26], #16
   412f4:	mov    x0, #24
   412f8:	stp    x1, xzr, [x22, #16]
   412fc:	str    xzr, [x22, #32]
   41300:	str    q0, [x22, #48]
   41304:	stur   q0, [x22, #72]
   41308:	str    xzr, [x26, #80]
   4130c:	bl     0x131c0 <operator new(unsigned long)@plt>
   41310:	movi   v0.2s, #1
   41314:	mov    x1, x0
   41318:	mov    x2, x0
   4131c:	adrp   x0, 0x66000
   41320:	add    x3, x0, #2344	// 0x66928 .data.rel.ro
   41324:	ldr    x0, [x22, #32]
   41328:	str    d0, [x1, #8]
   4132c:	str    x3, [x2], #16
   41330:	stp    x2, x1, [x22, #24]
   41334:	cbz    x0, 0x4133c <ApexCanBridgeNode::ApexCanBridgeNode()+0xb5c>
   41338:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4133c:	mov    x0, #24
   41340:	bl     0x131c0 <operator new(unsigned long)@plt>
   41344:	movi   v0.2s, #1
   41348:	mov    x1, x0
   4134c:	mov    x2, x0
   41350:	adrp   x0, 0x66000
   41354:	add    x3, x0, #2400	// 0x66960 .data.rel.ro
   41358:	ldr    x0, [x22, #56]
   4135c:	str    d0, [x1, #8]
   41360:	str    x3, [x2], #16
   41364:	stp    x2, x1, [x22, #48]
   41368:	cbz    x0, 0x41370 <ApexCanBridgeNode::ApexCanBridgeNode()+0xb90>
   4136c:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   41370:	mov    x0, #24
   41374:	bl     0x131c0 <operator new(unsigned long)@plt>
   41378:	movi   v0.2s, #1
   4137c:	mov    x1, x0
   41380:	mov    x2, x0
   41384:	adrp   x0, 0x66000
   41388:	add    x3, x0, #2456	// 0x66998 .data.rel.ro
   4138c:	ldr    x0, [x22, #80]
   41390:	str    d0, [x1, #8]
   41394:	str    x3, [x2], #16
   41398:	stp    x2, x1, [x22, #72]
   4139c:	cbz    x0, 0x413a4 <ApexCanBridgeNode::ApexCanBridgeNode()+0xbc4>
   413a0:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   413a4:	add    x0, x22, #104
   413a8:	mov    x8, x23
   413ac:	str    x0, [sp, #72]
   413b0:	bl     0x13180 <rcutils_get_default_allocator@plt>
   413b4:	ldp    q0, q1, [x23]
   413b8:	add    x2, x22, #104
   413bc:	ldr    x1, [x23, #32]
   413c0:	str    x1, [x22, #136]
   413c4:	mov    x0, x25
   413c8:	stp    q0, q1, [x2]
   413cc:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   413d0:	ldp    x3, x8, [sp, #40]
   413d4:	mov    x4, x20
   413d8:	ldr    x5, [sp, #16]
   413dc:	mov    x2, x24
   413e0:	mov    x1, x21
   413e4:	mov    x0, x19
   413e8:	stp    x26, x22, [sp, #176]
   413ec:	bl     0x404c0 <std::shared_ptr<rclcpp::Subscription<can_msgs::msg::Frame_<std::allocator<void> >, std::allocator<void>, can_msgs::msg::Frame_<std::allocator<void> >, can_msgs::msg::Frame_<std::allocator<void> >, rclcpp::message_memory_strategy::MessageMemoryStrategy<can_msgs::msg::Frame_<std::allocator<void> >, std::allocator<void> > > > rclcpp::Node::create_subscription<can_msgs::msg::Frame_<std::allocator<void> >, ApexCanBridgeNode::ApexCanBridgeNode()::'lambda1'(can_msgs::msg::Frame_<std::allocator<void> > const&), std::allocator<void>, rclcpp::Subscription<can_msgs::msg::Frame_<std::allocator<void> >, std::allocator<void>, can_msgs::msg::Frame_<std::allocator<void> >, can_msgs::msg::Frame_<std::allocator<void> >, rclcpp::message_memory_strategy::MessageMemoryStrategy<can_msgs::msg::Frame_<std::allocator<void> >, std::allocator<void> > >, rclcpp::message_memory_strategy::MessageMemoryStrategy<can_msgs::msg::Frame_<std::allocator<void> >, std::allocator<void> > >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::QoS const&, ApexCanBridgeNode::ApexCanBridgeNode()::'lambda1'(can_msgs::msg::Frame_<std::allocator<void> > const&)&&, rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void> > const&, rclcpp::message_memory_strategy::MessageMemoryStrategy<can_msgs::msg::Frame_<std::allocator<void> >, std::allocator<void> >::SharedPtr)>
   413f0:	ldr    q0, [sp, #144]
   413f4:	stp    xzr, xzr, [sp, #144]
   413f8:	ldr    x0, [x19, #952]
   413fc:	str    q0, [x19, #944]
   41400:	cbz    x0, 0x41414 <ApexCanBridgeNode::ApexCanBridgeNode()+0xc34>
   41404:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   41408:	ldr    x0, [sp, #152]
   4140c:	cbz    x0, 0x41414 <ApexCanBridgeNode::ApexCanBridgeNode()+0xc34>
   41410:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   41414:	ldr    x0, [sp, #184]
   41418:	cbz    x0, 0x41420 <ApexCanBridgeNode::ApexCanBridgeNode()+0xc40>
   4141c:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   41420:	mov    x0, x20
   41424:	bl     0x26010 <rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void> >::~SubscriptionOptionsWithAllocator()>
   41428:	ldr    x1, [sp, #8]
   4142c:	ldr    x0, [sp, #608]
   41430:	cmp    x0, x1
   41434:	b.eq   0x41444 <ApexCanBridgeNode::ApexCanBridgeNode()+0xc64>
   41438:	ldr    x1, [sp, #624]
   4143c:	add    x1, x1, #1
   41440:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   41444:	adrp   x1, 0x45000
   41448:	mov    x0, x21
   4144c:	add    x1, x1, #2904	// 0x45b58 "/apex_can/send_rightend"
   41450:	bl     0x156e4 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   41454:	mov    x0, x24
   41458:	mov    x1, #100
   4145c:	bl     0x13740 <rclcpp::QoS::QoS(unsigned long)@plt>
   41460:	add    x2, sp, #1616
   41464:	add    x4, sp, #1616
   41468:	movi   v0.4s, #0
   4146c:	mov    x3, #1
   41470:	movi   v1.2s, #2
   41474:	adrp   x0, 0x45000
   41478:	stp    xzr, xzr, [x2, #16]
   4147c:	mov    x2, #2
   41480:	add    x1, x0, #2888	// 0x45b48 "/statistics"
   41484:	str    xzr, [sp, #1648]
   41488:	mov    x0, x28
   4148c:	str    xzr, [sp, #1656]
   41490:	stp    xzr, xzr, [x4, #48]
   41494:	str    xzr, [sp, #1680]
   41498:	str    xzr, [sp, #1688]
   4149c:	stp    xzr, xzr, [x4, #80]
   414a0:	str    xzr, [sp, #1712]
   414a4:	str    xzr, [sp, #1720]
   414a8:	stp    xzr, xzr, [x4, #112]
   414ac:	str    xzr, [sp, #1744]
   414b0:	str    xzr, [sp, #1752]
   414b4:	str    x3, [sp, #1760]
   414b8:	str    x19, [sp, #144]
   414bc:	stur   q0, [x4, #152]
   414c0:	str    d1, [sp, #1784]
   414c4:	str    q0, [sp, #1792]
   414c8:	str    x2, [sp, #1808]
   414cc:	bl     0x156e4 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   414d0:	movi   v0.4s, #0
   414d4:	add    x2, sp, #1928
   414d8:	ldr    x1, [sp, #24]
   414dc:	str    x1, [sp, #1856]
   414e0:	add    x1, sp, #2128
   414e4:	mov    x0, #1000
   414e8:	str    x0, [sp, #1848]
   414ec:	mov    x0, #24
   414f0:	str    xzr, [sp, #1864]
   414f4:	strb   wzr, [sp, #1872]
   414f8:	str    q0, [sp, #1888]
   414fc:	str    xzr, [sp, #1904]
   41500:	stp    xzr, xzr, [x1, #-216]
   41504:	strb   wzr, [sp, #1960]
   41508:	ldr    x1, [sp, #32]
   4150c:	stp    x1, xzr, [x2, #16]
   41510:	add    x1, sp, #2128
   41514:	sub    x3, x1, #152
   41518:	stp    xzr, xzr, [x2]
   4151c:	stp    q0, q0, [x3]
   41520:	stp    q0, q0, [x3, #32]
   41524:	str    xzr, [sp, #2040]
   41528:	bl     0x131c0 <operator new(unsigned long)@plt>
   4152c:	mov    x25, x0
   41530:	movi   v0.2s, #1
   41534:	add    x1, x27, #1616	// 0x66650 .data.rel.ro
   41538:	mov    x0, #144
   4153c:	str    xzr, [sp, #176]
   41540:	str    x1, [x25]
   41544:	str    d0, [x25, #8]
   41548:	bl     0x131c0 <operator new(unsigned long)@plt>
   4154c:	movi   v1.2s, #1
   41550:	mov    x22, x0
   41554:	mov    x26, x22
   41558:	adrp   x0, 0x66000
   4155c:	movi   v0.4s, #0
   41560:	add    x2, x0, #1672	// 0x66688 .data.rel.ro
   41564:	adrp   x0, 0x66000
   41568:	add    x1, x0, #1088	// 0x66440 .data.rel.ro
   4156c:	str    d1, [x22, #8]
   41570:	mov    x0, #24
   41574:	str    x2, [x26], #16
   41578:	stp    x1, xzr, [x22, #16]
   4157c:	str    xzr, [x22, #32]
   41580:	str    q0, [x22, #48]
   41584:	stur   q0, [x22, #72]
   41588:	str    xzr, [x26, #80]
   4158c:	bl     0x131c0 <operator new(unsigned long)@plt>
   41590:	movi   v0.2s, #1
   41594:	mov    x2, x0
   41598:	mov    x3, x2
   4159c:	adrp   x0, 0x66000
   415a0:	add    x1, x0, #2344	// 0x66928 .data.rel.ro
   415a4:	ldr    x0, [x22, #32]
   415a8:	str    d0, [x2, #8]
   415ac:	str    x1, [x3], #16
   415b0:	stp    x3, x2, [x22, #24]
   415b4:	cbz    x0, 0x415bc <ApexCanBridgeNode::ApexCanBridgeNode()+0xddc>
   415b8:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   415bc:	mov    x0, #24
   415c0:	bl     0x131c0 <operator new(unsigned long)@plt>
   415c4:	movi   v0.2s, #1
   415c8:	mov    x2, x0
   415cc:	mov    x3, x2
   415d0:	adrp   x0, 0x66000
   415d4:	add    x1, x0, #2400	// 0x66960 .data.rel.ro
   415d8:	ldr    x0, [x22, #56]
   415dc:	str    d0, [x2, #8]
   415e0:	str    x1, [x3], #16
   415e4:	stp    x3, x2, [x22, #48]
   415e8:	cbz    x0, 0x415f0 <ApexCanBridgeNode::ApexCanBridgeNode()+0xe10>
   415ec:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   415f0:	mov    x0, #24
   415f4:	bl     0x131c0 <operator new(unsigned long)@plt>
   415f8:	movi   v0.2s, #1
   415fc:	mov    x2, x0
   41600:	mov    x3, x2
   41604:	adrp   x0, 0x66000
   41608:	add    x1, x0, #2456	// 0x66998 .data.rel.ro
   4160c:	ldr    x0, [x22, #80]
   41610:	str    d0, [x2, #8]
   41614:	str    x1, [x3], #16
   41618:	stp    x3, x2, [x22, #72]
   4161c:	cbz    x0, 0x41624 <ApexCanBridgeNode::ApexCanBridgeNode()+0xe44>
   41620:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   41624:	add    x27, x22, #104
   41628:	mov    x8, x23
   4162c:	bl     0x13180 <rcutils_get_default_allocator@plt>
   41630:	ldp    q0, q1, [x23]
   41634:	mov    x0, x25
   41638:	ldr    x1, [x23, #32]
   4163c:	str    x1, [x27, #32]
   41640:	stp    q0, q1, [x27]
   41644:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   41648:	stp    x26, x22, [sp, #176]
   4164c:	mov    x4, x20
   41650:	ldp    x8, x3, [sp, #40]
   41654:	mov    x2, x24
   41658:	ldr    x5, [sp, #16]
   4165c:	mov    x1, x21
   41660:	mov    x0, x19
   41664:	bl     0x3d500 <std::shared_ptr<rclcpp::Subscription<can_msgs::msg::Frame_<std::allocator<void> >, std::allocator<void>, can_msgs::msg::Frame_<std::allocator<void> >, can_msgs::msg::Frame_<std::allocator<void> >, rclcpp::message_memory_strategy::MessageMemoryStrategy<can_msgs::msg::Frame_<std::allocator<void> >, std::allocator<void> > > > rclcpp::Node::create_subscription<can_msgs::msg::Frame_<std::allocator<void> >, ApexCanBridgeNode::ApexCanBridgeNode()::'lambda2'(can_msgs::msg::Frame_<std::allocator<void> > const&), std::allocator<void>, rclcpp::Subscription<can_msgs::msg::Frame_<std::allocator<void> >, std::allocator<void>, can_msgs::msg::Frame_<std::allocator<void> >, can_msgs::msg::Frame_<std::allocator<void> >, rclcpp::message_memory_strategy::MessageMemoryStrategy<can_msgs::msg::Frame_<std::allocator<void> >, std::allocator<void> > >, rclcpp::message_memory_strategy::MessageMemoryStrategy<can_msgs::msg::Frame_<std::allocator<void> >, std::allocator<void> > >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::QoS const&, ApexCanBridgeNode::ApexCanBridgeNode()::'lambda2'(can_msgs::msg::Frame_<std::allocator<void> > const&)&&, rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void> > const&, rclcpp::message_memory_strategy::MessageMemoryStrategy<can_msgs::msg::Frame_<std::allocator<void> >, std::allocator<void> >::SharedPtr)>
   41668:	ldr    q0, [sp, #160]
   4166c:	stp    xzr, xzr, [sp, #160]
   41670:	ldr    x0, [x19, #968]
   41674:	str    q0, [x19, #960]
   41678:	cbz    x0, 0x4168c <ApexCanBridgeNode::ApexCanBridgeNode()+0xeac>
   4167c:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   41680:	ldr    x0, [sp, #168]
   41684:	cbz    x0, 0x4168c <ApexCanBridgeNode::ApexCanBridgeNode()+0xeac>
   41688:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4168c:	ldr    x0, [sp, #184]
   41690:	cbz    x0, 0x41698 <ApexCanBridgeNode::ApexCanBridgeNode()+0xeb8>
   41694:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   41698:	mov    x0, x20
   4169c:	bl     0x26010 <rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void> >::~SubscriptionOptionsWithAllocator()>
   416a0:	ldr    x1, [sp, #8]
   416a4:	ldr    x0, [sp, #608]
   416a8:	cmp    x0, x1
   416ac:	b.eq   0x416bc <ApexCanBridgeNode::ApexCanBridgeNode()+0xedc>
   416b0:	ldr    x1, [sp, #624]
   416b4:	add    x1, x1, #1
   416b8:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   416bc:	ldr    x0, [x19, #896]
   416c0:	bl     0x2ec90 <(anonymous namespace)::CanChannel::open()>
   416c4:	tst    w0, #0xff
   416c8:	b.eq   0x41a38 <ApexCanBridgeNode::ApexCanBridgeNode()+0x1258>
   416cc:	ldr    x0, [x19, #904]
   416d0:	bl     0x2ec90 <(anonymous namespace)::CanChannel::open()>
   416d4:	tst    w0, #0xff
   416d8:	b.eq   0x41a38 <ApexCanBridgeNode::ApexCanBridgeNode()+0x1258>
   416dc:	adrp   x0, 0x68000
   416e0:	ldr    x0, [x0, #3856]	// GOT 0x68f10 -> g_rcutils_logging_initialized
   416e4:	ldrb   w0, [x0]
   416e8:	cbz    w0, 0x418dc <ApexCanBridgeNode::ApexCanBridgeNode()+0x10fc>
   416ec:	mov    x8, x24
   416f0:	mov    x0, x19
   416f4:	bl     0x13750 <rclcpp::Node::get_logger() const@plt>
   416f8:	ldr    x0, [sp, #232]
   416fc:	cbz    x0, 0x41704 <ApexCanBridgeNode::ApexCanBridgeNode()+0xf24>
   41700:	ldr    x0, [x0]
   41704:	mov    w1, #20
   41708:	bl     0x130d0 <rcutils_logging_logger_is_enabled_for@plt>
   4170c:	ldr    x1, [sp, #240]
   41710:	and    w20, w0, #0xff
   41714:	cbz    x1, 0x41720 <ApexCanBridgeNode::ApexCanBridgeNode()+0xf40>
   41718:	mov    x0, x1
   4171c:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   41720:	cbz    w20, 0x41760 <ApexCanBridgeNode::ApexCanBridgeNode()+0xf80>
   41724:	mov    x8, x24
   41728:	mov    x0, x19
   4172c:	bl     0x13750 <rclcpp::Node::get_logger() const@plt>
   41730:	ldr    x2, [sp, #232]
   41734:	cbz    x2, 0x4173c <ApexCanBridgeNode::ApexCanBridgeNode()+0xf5c>
   41738:	ldr    x2, [x2]
   4173c:	adrp   x3, 0x45000
   41740:	adrp   x0, 0x69000
   41744:	add    x3, x3, #3088	// 0x45c10 "Raw CAN bridge ready: send_leftend/get_leftend, send_rightend/get_rightend"
   41748:	add    x0, x0, #352	// 0x69160 .data
   4174c:	mov    w1, #20
   41750:	bl     0x13220 <rcutils_log@plt>
   41754:	ldr    x0, [sp, #240]
   41758:	cbz    x0, 0x41760 <ApexCanBridgeNode::ApexCanBridgeNode()+0xf80>
   4175c:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   41760:	ldr    x0, [sp, #64]
   41764:	bl     0x15190 <(anonymous namespace)::ChannelConfig::~ChannelConfig()>
   41768:	ldr    x0, [sp, #56]
   4176c:	bl     0x15190 <(anonymous namespace)::ChannelConfig::~ChannelConfig()>
   41770:	adrp   x0, 0x68000
   41774:	ldr    x0, [x0, #3864]	// GOT 0x68f18 -> __stack_chk_guard
   41778:	ldr    x2, [sp, #2664]
   4177c:	ldr    x1, [x0]
   41780:	subs   x2, x2, x1
   41784:	mov    x1, #0
   41788:	b.ne   0x41960 <ApexCanBridgeNode::ApexCanBridgeNode()+0x1180>
   4178c:	add    sp, sp, #2672
   41790:	ldp    x19, x20, [sp, #16]
   41794:	ldp    x21, x22, [sp, #32]
   41798:	ldp    x23, x24, [sp, #48]
   4179c:	ldp    x25, x26, [sp, #64]
   417a0:	ldp    x27, x28, [sp, #80]
   417a4:	ldp    x29, x30, [sp], #96
   417a8:	ret    
   417ac:	mov    x2, #0
   417b0:	mov    x3, #0
   417b4:	b      0x40bfc <ApexCanBridgeNode::ApexCanBridgeNode()+0x41c>
   417b8:	mov    x2, #0
   417bc:	mov    x3, #0
   417c0:	b      0x40c6c <ApexCanBridgeNode::ApexCanBridgeNode()+0x48c>
   417c4:	mov    x28, #0
   417c8:	mov    x3, #0
   417cc:	b      0x40f50 <ApexCanBridgeNode::ApexCanBridgeNode()+0x770>
   417d0:	mov    x28, #0
   417d4:	mov    x3, #0
   417d8:	b      0x40fc4 <ApexCanBridgeNode::ApexCanBridgeNode()+0x7e4>
   417dc:	add    x1, sp, #1616
   417e0:	ldp    x2, x3, [x1, #32]
   417e4:	stp    x2, x3, [x26, #48]
   417e8:	b      0x40d04 <ApexCanBridgeNode::ApexCanBridgeNode()+0x524>
   417ec:	mov    w1, #-1
   417f0:	str    w1, [x26, #200]
   417f4:	strb   wzr, [x26, #204]
   417f8:	str    xzr, [x26, #208]
   417fc:	stp    xzr, xzr, [x26, #216]
   41800:	stp    xzr, xzr, [x26, #232]
   41804:	stp    xzr, xzr, [x26, #248]
   41808:	b      0x40dd4 <ApexCanBridgeNode::ApexCanBridgeNode()+0x5f4>
   4180c:	add    x0, sp, #1616
   41810:	ldp    x2, x3, [x0, #64]
   41814:	stp    x2, x3, [x26, #80]
   41818:	b      0x40d3c <ApexCanBridgeNode::ApexCanBridgeNode()+0x55c>
   4181c:	mov    w1, #-1
   41820:	str    w1, [x26, #200]
   41824:	strb   wzr, [x26, #204]
   41828:	str    xzr, [x26, #208]
   4182c:	stp    xzr, xzr, [x26, #216]
   41830:	stp    xzr, xzr, [x26, #232]
   41834:	stp    xzr, xzr, [x26, #248]
   41838:	b      0x41128 <ApexCanBridgeNode::ApexCanBridgeNode()+0x948>
   4183c:	add    x0, sp, #1616
   41840:	ldp    x2, x3, [x0, #64]
   41844:	stp    x2, x3, [x26, #80]
   41848:	b      0x41090 <ApexCanBridgeNode::ApexCanBridgeNode()+0x8b0>
   4184c:	add    x1, sp, #1616
   41850:	ldp    x2, x3, [x1, #32]
   41854:	stp    x2, x3, [x26, #48]
   41858:	b      0x41058 <ApexCanBridgeNode::ApexCanBridgeNode()+0x878>
   4185c:	str    x3, [sp, #24]
   41860:	bl     0x13700 <std::thread::join()@plt>
   41864:	ldr    x3, [sp, #24]
   41868:	ldr    w0, [x3, #200]
   4186c:	tbnz   w0, #31, 0x41884 <ApexCanBridgeNode::ApexCanBridgeNode()+0x10a4>
   41870:	str    x3, [sp, #24]
   41874:	bl     0x134f0 <close@plt>
   41878:	ldr    x3, [sp, #24]
   4187c:	mov    w0, #-1
   41880:	str    w0, [x3, #200]
   41884:	ldr    x0, [x3, #208]
   41888:	cbz    x0, 0x40e10 <ApexCanBridgeNode::ApexCanBridgeNode()+0x630>
   4188c:	bl     0x12bc0 <std::terminate()@plt>
   41890:	bl     0x13700 <std::thread::join()@plt>
   41894:	ldr    w0, [x22, #200]
   41898:	tbnz   w0, #31, 0x418a8 <ApexCanBridgeNode::ApexCanBridgeNode()+0x10c8>
   4189c:	bl     0x134f0 <close@plt>
   418a0:	mov    w0, #-1
   418a4:	str    w0, [x22, #200]
   418a8:	ldr    x0, [x22, #208]
   418ac:	cbz    x0, 0x41164 <ApexCanBridgeNode::ApexCanBridgeNode()+0x984>
   418b0:	bl     0x12bc0 <std::terminate()@plt>
   418b4:	tbz    x26, #63, 0x418c4 <ApexCanBridgeNode::ApexCanBridgeNode()+0x10e4>
   418b8:	bl     0x13020 <std::__throw_bad_array_new_length()@plt>
   418bc:	tbz    x26, #63, 0x418c8 <ApexCanBridgeNode::ApexCanBridgeNode()+0x10e8>
   418c0:	bl     0x13020 <std::__throw_bad_array_new_length()@plt>
   418c4:	bl     0x12cd0 <std::__throw_bad_alloc()@plt>
   418c8:	bl     0x12cd0 <std::__throw_bad_alloc()@plt>
   418cc:	tbz    x26, #63, 0x41958 <ApexCanBridgeNode::ApexCanBridgeNode()+0x1178>
   418d0:	bl     0x13020 <std::__throw_bad_array_new_length()@plt>
   418d4:	tbz    x26, #63, 0x4195c <ApexCanBridgeNode::ApexCanBridgeNode()+0x117c>
   418d8:	bl     0x13020 <std::__throw_bad_array_new_length()@plt>
   418dc:	bl     0x12c30 <rcutils_logging_initialize@plt>
   418e0:	cbz    w0, 0x416ec <ApexCanBridgeNode::ApexCanBridgeNode()+0xf0c>
   418e4:	adrp   x22, 0x68000
   418e8:	adrp   x0, 0x45000
   418ec:	mov    x2, #117
   418f0:	add    x0, x0, #2968	// 0x45b98 "[rcutils|/src/Apex_Tools/native_ws/src/apex_can_bridge/src/apex_can_bridge_node.cpp:345] error initializing logging: "
   418f4:	ldr    x3, [x22, #4048]	// GOT 0x68fd0 -> stderr
   418f8:	mov    x1, #1
   418fc:	ldr    x3, [x3]
   41900:	bl     0x13760 <fwrite@plt>
   41904:	mov    x8, x21
   41908:	bl     0x12f00 <rcutils_get_error_string@plt>
   4190c:	mov    x8, x20
   41910:	bl     0x12f00 <rcutils_get_error_string@plt>
   41914:	mov    x0, x20
   41918:	bl     0x12c20 <strlen@plt>
   4191c:	ldr    x3, [x22, #4048]	// GOT 0x68fd0 -> stderr
   41920:	mov    x2, x0
   41924:	mov    x1, #1
   41928:	mov    x0, x21
   4192c:	ldr    x3, [x3]
   41930:	bl     0x13760 <fwrite@plt>
   41934:	ldr    x22, [x22, #4048]	// GOT 0x68fd0 -> stderr
   41938:	adrp   x0, 0x44000
   4193c:	mov    x2, #1
   41940:	add    x0, x0, #1664	// 0x44680 "\n"
   41944:	mov    x1, x2
   41948:	ldr    x3, [x22]
   4194c:	bl     0x13760 <fwrite@plt>
   41950:	bl     0x131f0 <rcutils_reset_error@plt>
   41954:	b      0x416ec <ApexCanBridgeNode::ApexCanBridgeNode()+0xf0c>
   41958:	bl     0x12cd0 <std::__throw_bad_alloc()@plt>
   4195c:	bl     0x12cd0 <std::__throw_bad_alloc()@plt>
   41960:	bl     0x12c80 <__stack_chk_fail@plt>
   41964:	mov    x20, x0
   41968:	ldr    x0, [sp, #1664]
   4196c:	cmp    x0, x25
   41970:	b.eq   0x41980 <ApexCanBridgeNode::ApexCanBridgeNode()+0x11a0>
   41974:	ldr    x1, [sp, #1680]
   41978:	add    x1, x1, #1
   4197c:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   41980:	ldr    x0, [sp, #1632]
   41984:	cmp    x0, x22
   41988:	b.eq   0x41998 <ApexCanBridgeNode::ApexCanBridgeNode()+0x11b8>
   4198c:	ldr    x1, [sp, #1648]
   41990:	add    x1, x1, #1
   41994:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   41998:	ldr    x0, [sp, #24]
   4199c:	cbz    x0, 0x419a4 <ApexCanBridgeNode::ApexCanBridgeNode()+0x11c4>
   419a0:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   419a4:	ldr    x0, [sp, #240]
   419a8:	cbz    x0, 0x419b0 <ApexCanBridgeNode::ApexCanBridgeNode()+0x11d0>
   419ac:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   419b0:	ldr    x0, [sp, #136]
   419b4:	cbz    x0, 0x419bc <ApexCanBridgeNode::ApexCanBridgeNode()+0x11dc>
   419b8:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   419bc:	ldr    x0, [sp, #168]
   419c0:	cbz    x0, 0x419c8 <ApexCanBridgeNode::ApexCanBridgeNode()+0x11e8>
   419c4:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   419c8:	mov    x1, x20
   419cc:	ldr    x0, [sp, #64]
   419d0:	mov    x20, x1
   419d4:	bl     0x15190 <(anonymous namespace)::ChannelConfig::~ChannelConfig()>
   419d8:	ldr    x0, [sp, #56]
   419dc:	bl     0x15190 <(anonymous namespace)::ChannelConfig::~ChannelConfig()>
   419e0:	ldr    x0, [x19, #968]
   419e4:	cbz    x0, 0x419ec <ApexCanBridgeNode::ApexCanBridgeNode()+0x120c>
   419e8:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   419ec:	ldr    x0, [x19, #952]
   419f0:	cbz    x0, 0x419f8 <ApexCanBridgeNode::ApexCanBridgeNode()+0x1218>
   419f4:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   419f8:	ldr    x0, [x19, #936]
   419fc:	cbz    x0, 0x41a04 <ApexCanBridgeNode::ApexCanBridgeNode()+0x1224>
   41a00:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   41a04:	ldr    x0, [x19, #920]
   41a08:	cbz    x0, 0x41a10 <ApexCanBridgeNode::ApexCanBridgeNode()+0x1230>
   41a0c:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   41a10:	ldr    x0, [x19, #904]
   41a14:	cbz    x0, 0x41a1c <ApexCanBridgeNode::ApexCanBridgeNode()+0x123c>
   41a18:	bl     0x14954 <std::default_delete<(anonymous namespace)::CanChannel>::operator()((anonymous namespace)::CanChannel*) const (.part.0)>
   41a1c:	ldr    x0, [x19, #896]
   41a20:	cbz    x0, 0x41a28 <ApexCanBridgeNode::ApexCanBridgeNode()+0x1248>
   41a24:	bl     0x14954 <std::default_delete<(anonymous namespace)::CanChannel>::operator()((anonymous namespace)::CanChannel*) const (.part.0)>
   41a28:	mov    x0, x19
   41a2c:	bl     0x12bb0 <rclcpp::Node::~Node()@plt>
   41a30:	mov    x0, x20
   41a34:	bl     0x13770 <_Unwind_Resume@plt>
   41a38:	mov    x0, #16
   41a3c:	bl     0x12e00 <__cxa_allocate_exception@plt>
   41a40:	adrp   x1, 0x45000
   41a44:	mov    x20, x0
   41a48:	add    x1, x1, #2928	// 0x45b70 "failed to open one or more CAN channels"
   41a4c:	bl     0x12d10 <std::runtime_error::runtime_error(char const*)@plt>
   41a50:	adrp   x2, 0x68000
   41a54:	adrp   x1, 0x68000
   41a58:	mov    x0, x20
   41a5c:	ldr    x2, [x2, #3936]	// GOT 0x68f60 -> std::runtime_error::~runtime_error()
   41a60:	ldr    x1, [x1, #4072]	// GOT 0x68fe8 -> typeinfo for std::runtime_error
   41a64:	bl     0x13710 <__cxa_throw@plt>
   41a68:	mov    x1, x0
   41a6c:	mov    x0, x20
   41a70:	mov    x20, x1
   41a74:	bl     0x12f60 <__cxa_free_exception@plt>
   41a78:	mov    x1, x20
   41a7c:	b      0x419cc <ApexCanBridgeNode::ApexCanBridgeNode()+0x11ec>
   41a80:	ldr    x1, [sp, #240]
   41a84:	mov    x20, x0
   41a88:	cbz    x1, 0x419c8 <ApexCanBridgeNode::ApexCanBridgeNode()+0x11e8>
   41a8c:	mov    x0, x1
   41a90:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   41a94:	b      0x419c8 <ApexCanBridgeNode::ApexCanBridgeNode()+0x11e8>
   41a98:	mov    x20, x0
   41a9c:	ldr    x1, [sp, #8]
   41aa0:	ldr    x0, [sp, #608]
   41aa4:	cmp    x0, x1
   41aa8:	b.eq   0x419c8 <ApexCanBridgeNode::ApexCanBridgeNode()+0x11e8>
   41aac:	ldr    x1, [sp, #624]
   41ab0:	add    x1, x1, #1
   41ab4:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   41ab8:	mov    x1, x20
   41abc:	b      0x419cc <ApexCanBridgeNode::ApexCanBridgeNode()+0x11ec>
   41ac0:	mov    x1, x0
   41ac4:	mov    x0, x20
   41ac8:	mov    x20, x1
   41acc:	bl     0x2b220 <rclcpp::PublisherOptionsWithAllocator<std::allocator<void> >::~PublisherOptionsWithAllocator()>
   41ad0:	b      0x41a9c <ApexCanBridgeNode::ApexCanBridgeNode()+0x12bc>
   41ad4:	mov    x20, x0
   41ad8:	b      0x41a9c <ApexCanBridgeNode::ApexCanBridgeNode()+0x12bc>
   41adc:	mov    x1, x0
   41ae0:	b      0x419cc <ApexCanBridgeNode::ApexCanBridgeNode()+0x11ec>
   41ae4:	ldr    x2, [sp, #1632]
   41ae8:	mov    x20, x0
   41aec:	cmp    x2, x22
   41af0:	b.eq   0x419d8 <ApexCanBridgeNode::ApexCanBridgeNode()+0x11f8>
   41af4:	ldr    x1, [sp, #1648]
   41af8:	mov    x0, x2
   41afc:	add    x1, x1, #1
   41b00:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   41b04:	b      0x419d8 <ApexCanBridgeNode::ApexCanBridgeNode()+0x11f8>
   41b08:	mov    x20, x0
   41b0c:	b      0x419d8 <ApexCanBridgeNode::ApexCanBridgeNode()+0x11f8>
   41b10:	ldr    x2, [sp, #1632]
   41b14:	add    x1, sp, #1648
   41b18:	mov    x20, x0
   41b1c:	cmp    x2, x1
   41b20:	b.eq   0x419e0 <ApexCanBridgeNode::ApexCanBridgeNode()+0x1200>
   41b24:	ldr    x1, [sp, #1648]
   41b28:	mov    x0, x2
   41b2c:	add    x1, x1, #1
   41b30:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   41b34:	b      0x419e0 <ApexCanBridgeNode::ApexCanBridgeNode()+0x1200>
   41b38:	mov    x20, x0
   41b3c:	b      0x419e0 <ApexCanBridgeNode::ApexCanBridgeNode()+0x1200>
   41b40:	mov    x20, x0
   41b44:	b      0x41980 <ApexCanBridgeNode::ApexCanBridgeNode()+0x11a0>
   41b48:	mov    x20, x0
   41b4c:	b      0x41998 <ApexCanBridgeNode::ApexCanBridgeNode()+0x11b8>
   41b50:	mov    x20, x0
   41b54:	b      0x419bc <ApexCanBridgeNode::ApexCanBridgeNode()+0x11dc>
   41b58:	ldr    x1, [sp, #184]
   41b5c:	mov    x21, x0
   41b60:	cbz    x1, 0x41b6c <ApexCanBridgeNode::ApexCanBridgeNode()+0x138c>
   41b64:	mov    x0, x1
   41b68:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   41b6c:	mov    x1, x21
   41b70:	mov    x0, x20
   41b74:	mov    x21, x1
   41b78:	bl     0x26010 <rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void> >::~SubscriptionOptionsWithAllocator()>
   41b7c:	b      0x41c08 <ApexCanBridgeNode::ApexCanBridgeNode()+0x1428>
   41b80:	mov    x21, x0
   41b84:	b      0x41c08 <ApexCanBridgeNode::ApexCanBridgeNode()+0x1428>
   41b88:	ldr    x3, [sp, #624]
   41b8c:	mov    x22, x0
   41b90:	cbz    x3, 0x41ba4 <ApexCanBridgeNode::ApexCanBridgeNode()+0x13c4>
   41b94:	mov    x1, x21
   41b98:	mov    x0, x21
   41b9c:	mov    w2, #3
   41ba0:	blr    x3
   41ba4:	mov    x0, x20
   41ba8:	mov    x20, x22
   41bac:	bl     0x15190 <(anonymous namespace)::ChannelConfig::~ChannelConfig()>
   41bb0:	ldr    x0, [sp, #24]
   41bb4:	cbz    x0, 0x41bbc <ApexCanBridgeNode::ApexCanBridgeNode()+0x13dc>
   41bb8:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   41bbc:	ldr    x0, [sp, #240]
   41bc0:	cbz    x0, 0x41bc8 <ApexCanBridgeNode::ApexCanBridgeNode()+0x13e8>
   41bc4:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   41bc8:	ldr    x0, [sp, #152]
   41bcc:	cbz    x0, 0x41bd4 <ApexCanBridgeNode::ApexCanBridgeNode()+0x13f4>
   41bd0:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   41bd4:	ldr    x0, [sp, #184]
   41bd8:	cbz    x0, 0x419c8 <ApexCanBridgeNode::ApexCanBridgeNode()+0x11e8>
   41bdc:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   41be0:	b      0x419c8 <ApexCanBridgeNode::ApexCanBridgeNode()+0x11e8>
   41be4:	ldr    x1, [sp, #1800]
   41be8:	mov    x21, x0
   41bec:	cbz    x1, 0x41bf8 <ApexCanBridgeNode::ApexCanBridgeNode()+0x1418>
   41bf0:	mov    x0, x1
   41bf4:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   41bf8:	ldr    x0, [sp, #1776]
   41bfc:	cbnz   x0, 0x41c7c <ApexCanBridgeNode::ApexCanBridgeNode()+0x149c>
   41c00:	mov    x0, x20
   41c04:	bl     0x248a0 <rclcpp::SubscriptionEventCallbacks::~SubscriptionEventCallbacks()>
   41c08:	ldr    x1, [sp, #8]
   41c0c:	ldr    x0, [sp, #608]
   41c10:	cmp    x0, x1
   41c14:	b.eq   0x41c24 <ApexCanBridgeNode::ApexCanBridgeNode()+0x1444>
   41c18:	ldr    x1, [sp, #624]
   41c1c:	add    x1, x1, #1
   41c20:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   41c24:	mov    x1, x21
   41c28:	b      0x419cc <ApexCanBridgeNode::ApexCanBridgeNode()+0x11ec>
   41c2c:	ldr    x2, [sp, #1720]
   41c30:	mov    x20, x0
   41c34:	ldr    x1, [sp, #1736]
   41c38:	sub    x1, x1, x2
   41c3c:	cbz    x2, 0x41c48 <ApexCanBridgeNode::ApexCanBridgeNode()+0x1468>
   41c40:	mov    x0, x2
   41c44:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   41c48:	ldr    x0, [sp, #1664]
   41c4c:	cmp    x0, x25
   41c50:	b.eq   0x41c60 <ApexCanBridgeNode::ApexCanBridgeNode()+0x1480>
   41c54:	ldr    x1, [sp, #1680]
   41c58:	add    x1, x1, #1
   41c5c:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   41c60:	ldr    x0, [sp, #1632]
   41c64:	cmp    x0, x22
   41c68:	b.eq   0x41bb0 <ApexCanBridgeNode::ApexCanBridgeNode()+0x13d0>
   41c6c:	ldr    x1, [sp, #1648]
   41c70:	add    x1, x1, #1
   41c74:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   41c78:	b      0x41bb0 <ApexCanBridgeNode::ApexCanBridgeNode()+0x13d0>
   41c7c:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   41c80:	b      0x41c00 <ApexCanBridgeNode::ApexCanBridgeNode()+0x1420>
   41c84:	mov    x20, x0
   41c88:	b      0x41bb0 <ApexCanBridgeNode::ApexCanBridgeNode()+0x13d0>
   41c8c:	mov    x20, x0
   41c90:	b      0x41c60 <ApexCanBridgeNode::ApexCanBridgeNode()+0x1480>
   41c94:	mov    x20, x0
   41c98:	b      0x41bd4 <ApexCanBridgeNode::ApexCanBridgeNode()+0x13f4>
   41c9c:	b      0x41ac0 <ApexCanBridgeNode::ApexCanBridgeNode()+0x12e0>
   41ca0:	mov    x19, x0
   41ca4:	mov    x0, x20
   41ca8:	bl     0x290c0 <rclcpp::NodeOptions::~NodeOptions()>
   41cac:	ldr    x0, [sp, #608]
   41cb0:	add    x1, sp, #624
   41cb4:	cmp    x0, x1
   41cb8:	b.eq   0x41cc8 <ApexCanBridgeNode::ApexCanBridgeNode()+0x14e8>
   41cbc:	ldr    x1, [sp, #624]
   41cc0:	add    x1, x1, #1
   41cc4:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   41cc8:	mov    x0, x19
   41ccc:	bl     0x13770 <_Unwind_Resume@plt>
   41cd0:	mov    x19, x0
   41cd4:	b      0x41cac <ApexCanBridgeNode::ApexCanBridgeNode()+0x14cc>
   41cd8:	ldr    x2, [sp, #1720]
   41cdc:	mov    x20, x0
   41ce0:	ldr    x1, [sp, #1736]
   41ce4:	sub    x1, x1, x2
   41ce8:	cbz    x2, 0x41968 <ApexCanBridgeNode::ApexCanBridgeNode()+0x1188>
   41cec:	mov    x0, x2
   41cf0:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   41cf4:	b      0x41968 <ApexCanBridgeNode::ApexCanBridgeNode()+0x1188>
   41cf8:	ldr    x3, [sp, #624]
   41cfc:	mov    x22, x0
   41d00:	cbz    x3, 0x41d14 <ApexCanBridgeNode::ApexCanBridgeNode()+0x1534>
   41d04:	mov    x1, x21
   41d08:	mov    x0, x21
   41d0c:	mov    w2, #3
   41d10:	blr    x3
   41d14:	mov    x0, x20
   41d18:	mov    x20, x22
   41d1c:	bl     0x15190 <(anonymous namespace)::ChannelConfig::~ChannelConfig()>
   41d20:	b      0x41998 <ApexCanBridgeNode::ApexCanBridgeNode()+0x11b8>
   41d24:	mov    x21, x0
   41d28:	b      0x41c08 <ApexCanBridgeNode::ApexCanBridgeNode()+0x1428>
   41d2c:	b      0x41be4 <ApexCanBridgeNode::ApexCanBridgeNode()+0x1404>
   41d30:	mov    x1, x0
   41d34:	b      0x41b70 <ApexCanBridgeNode::ApexCanBridgeNode()+0x1390>
   41d38:	mov    x21, x0
   41d3c:	mov    x0, x25
   41d40:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   41d44:	mov    x1, x21
   41d48:	b      0x41b70 <ApexCanBridgeNode::ApexCanBridgeNode()+0x1390>
   41d4c:	mov    x20, x0
   41d50:	b      0x41c48 <ApexCanBridgeNode::ApexCanBridgeNode()+0x1468>
   41d54:	ldr    x1, [x22, #80]
   41d58:	mov    x21, x0
   41d5c:	cbz    x1, 0x41d68 <ApexCanBridgeNode::ApexCanBridgeNode()+0x1588>
   41d60:	mov    x0, x1
   41d64:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   41d68:	ldr    x0, [x22, #56]
   41d6c:	cbz    x0, 0x41d74 <ApexCanBridgeNode::ApexCanBridgeNode()+0x1594>
   41d70:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   41d74:	ldr    x0, [x22, #32]
   41d78:	cbz    x0, 0x41d80 <ApexCanBridgeNode::ApexCanBridgeNode()+0x15a0>
   41d7c:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   41d80:	mov    x0, x25
   41d84:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   41d88:	mov    x1, #144
   41d8c:	mov    x0, x22
   41d90:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   41d94:	mov    x1, x21
   41d98:	b      0x41b70 <ApexCanBridgeNode::ApexCanBridgeNode()+0x1390>
   41d9c:	b      0x41a80 <ApexCanBridgeNode::ApexCanBridgeNode()+0x12a0>
   41da0:	b      0x41b58 <ApexCanBridgeNode::ApexCanBridgeNode()+0x1378>
   41da4:	b      0x41d38 <ApexCanBridgeNode::ApexCanBridgeNode()+0x1558>
   41da8:	b      0x41d54 <ApexCanBridgeNode::ApexCanBridgeNode()+0x1574>
   41dac:	mov    x1, x0
   41db0:	b      0x41b70 <ApexCanBridgeNode::ApexCanBridgeNode()+0x1390>
