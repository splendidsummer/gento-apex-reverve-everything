# DmGripperNode::control_cycle()

root/opt/kernelmind/apex_tool/install/lib/dm_gripper_py/dm_motor_test:	file format elf64-littleaarch64

Disassembly of section .text:

00000000000486c0 <DmGripperNode::control_cycle()>:
   486c0:	stp    x29, x30, [sp, #-80]!
   486c4:	mov    x29, sp
   486c8:	stp    x19, x20, [sp, #16]
   486cc:	stp    x21, x22, [sp, #32]
   486d0:	stp    x23, x24, [sp, #48]
   486d4:	sub    sp, sp, #2080
   486d8:	str    xzr, [sp, #1024]
   486dc:	adrp   x1, 0x78000
   486e0:	mov    x19, x0
   486e4:	ldr    d0, [x0, #960]
   486e8:	ldr    x1, [x1, #3864]	// GOT 0x78f18 -> __stack_chk_guard
   486ec:	add    x22, x0, #896
   486f0:	fcvt   s0, d0
   486f4:	mov    x0, x22
   486f8:	ldr    x2, [x1]
   486fc:	str    x2, [sp, #2072]
   48700:	mov    x2, #0
   48704:	add    x2, x19, #1008
   48708:	ldp    d1, d4, [x2]
   4870c:	ldp    d2, d3, [x2, #16]
   48710:	fcvt   s1, d1
   48714:	fcvt   s4, d4
   48718:	fcvt   s2, d2
   4871c:	fcvt   s3, d3
   48720:	bl     0x4f9c4 <dm_channel_send_mit>
   48724:	tbnz   w0, #31, 0x487b0 <DmGripperNode::control_cycle()+0xf0>
   48728:	add    x1, x19, #1008
   4872c:	ldr    d0, [x19, #968]
   48730:	add    x21, x19, #924
   48734:	mov    x0, x21
   48738:	ldp    d1, d4, [x1]
   4873c:	fcvt   s0, d0
   48740:	ldp    d2, d3, [x1, #16]
   48744:	fcvt   s1, d1
   48748:	fcvt   s4, d4
   4874c:	fcvt   s2, d2
   48750:	fcvt   s3, d3
   48754:	bl     0x4f9c4 <dm_channel_send_mit>
   48758:	tbnz   w0, #31, 0x489a0 <DmGripperNode::control_cycle()+0x2e0>
   4875c:	ldr    x1, [x19, #1040]
   48760:	mov    x0, x22
   48764:	bl     0x4fb24 <dm_channel_receive>
   48768:	tbnz   w0, #31, 0x488a8 <DmGripperNode::control_cycle()+0x1e8>
   4876c:	ldr    x1, [x19, #1040]
   48770:	mov    x0, x21
   48774:	bl     0x4fb24 <dm_channel_receive>
   48778:	tbnz   w0, #31, 0x48a98 <DmGripperNode::control_cycle()+0x3d8>
   4877c:	adrp   x0, 0x78000
   48780:	ldr    x0, [x0, #3864]	// GOT 0x78f18 -> __stack_chk_guard
   48784:	ldr    x2, [sp, #2072]
   48788:	ldr    x1, [x0]
   4878c:	subs   x2, x2, x1
   48790:	mov    x1, #0
   48794:	b.ne   0x48db0 <DmGripperNode::control_cycle()+0x6f0>
   48798:	add    sp, sp, #2080
   4879c:	ldp    x19, x20, [sp, #16]
   487a0:	ldp    x21, x22, [sp, #32]
   487a4:	ldp    x23, x24, [sp, #48]
   487a8:	ldp    x29, x30, [sp], #80
   487ac:	ret    
   487b0:	mov    x20, sp
   487b4:	mov    x0, x19
   487b8:	mov    x8, x20
   487bc:	bl     0x15800 <rclcpp::Node::get_clock()@plt>
   487c0:	ldp    x23, x0, [sp]
   487c4:	cbz    x0, 0x487cc <DmGripperNode::control_cycle()+0x10c>
   487c8:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   487cc:	adrp   x0, 0x78000
   487d0:	ldr    x0, [x0, #3856]	// GOT 0x78f10 -> g_rcutils_logging_initialized
   487d4:	ldrb   w0, [x0]
   487d8:	cbz    w0, 0x48c1c <DmGripperNode::control_cycle()+0x55c>
   487dc:	mov    x0, x19
   487e0:	mov    x8, x20
   487e4:	bl     0x156f0 <rclcpp::Node::get_logger() const@plt>
   487e8:	ldr    x0, [sp]
   487ec:	cbz    x0, 0x487f4 <DmGripperNode::control_cycle()+0x134>
   487f0:	ldr    x0, [x0]
   487f4:	mov    w1, #40
   487f8:	bl     0x15020 <rcutils_logging_logger_is_enabled_for@plt>
   487fc:	ldr    x1, [sp, #8]
   48800:	and    w21, w0, #0xff
   48804:	cbz    x1, 0x48810 <DmGripperNode::control_cycle()+0x150>
   48808:	mov    x0, x1
   4880c:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   48810:	cbz    w21, 0x48728 <DmGripperNode::control_cycle()+0x68>
   48814:	mov    x0, x23
   48818:	mov    x8, x20
   4881c:	bl     0x15000 <rclcpp::Clock::now()@plt>
   48820:	mov    x0, x20
   48824:	bl     0x14e50 <rclcpp::Time::nanoseconds() const@plt>
   48828:	mov    x21, x0
   4882c:	mov    x0, x20
   48830:	bl     0x151a0 <rclcpp::Time::~Time()@plt>
   48834:	adrp   x23, 0x79000
   48838:	adrp   x1, 0x79000
   4883c:	adrp   x2, 0x79000
   48840:	ldr    x0, [x1, #920]
   48844:	ldr    x2, [x2, #568]	// 0x79238 x=0x77359400
   48848:	add    x0, x0, x2
   4884c:	cmp    x0, x21
   48850:	b.gt   0x48728 <DmGripperNode::control_cycle()+0x68>
   48854:	mov    x8, x20
   48858:	mov    x0, x19
   4885c:	str    x21, [x1, #920]
   48860:	bl     0x156f0 <rclcpp::Node::get_logger() const@plt>
   48864:	ldr    x20, [sp]
   48868:	cbz    x20, 0x48870 <DmGripperNode::control_cycle()+0x1b0>
   4886c:	ldr    x20, [x20]
   48870:	bl     0x15310 <__errno_location@plt>
   48874:	ldr    w0, [x0]
   48878:	bl     0x14e40 <strerror@plt>
   4887c:	mov    x4, x0
   48880:	adrp   x3, 0x51000
   48884:	mov    x2, x20
   48888:	add    x0, x23, #576	// 0x79240 .data
   4888c:	add    x3, x3, #480	// 0x511e0 "left DM CAN send failed: %s"
   48890:	mov    w1, #40
   48894:	bl     0x15180 <rcutils_log@plt>
   48898:	ldr    x0, [sp, #8]
   4889c:	cbz    x0, 0x48728 <DmGripperNode::control_cycle()+0x68>
   488a0:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   488a4:	b      0x48728 <DmGripperNode::control_cycle()+0x68>
   488a8:	mov    x20, sp
   488ac:	mov    x0, x19
   488b0:	mov    x8, x20
   488b4:	bl     0x15800 <rclcpp::Node::get_clock()@plt>
   488b8:	ldp    x23, x0, [sp]
   488bc:	cbz    x0, 0x488c4 <DmGripperNode::control_cycle()+0x204>
   488c0:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   488c4:	adrp   x0, 0x78000
   488c8:	ldr    x0, [x0, #3856]	// GOT 0x78f10 -> g_rcutils_logging_initialized
   488cc:	ldrb   w0, [x0]
   488d0:	cbz    w0, 0x48ca8 <DmGripperNode::control_cycle()+0x5e8>
   488d4:	mov    x0, x19
   488d8:	mov    x8, x20
   488dc:	bl     0x156f0 <rclcpp::Node::get_logger() const@plt>
   488e0:	ldr    x0, [sp]
   488e4:	cbz    x0, 0x488ec <DmGripperNode::control_cycle()+0x22c>
   488e8:	ldr    x0, [x0]
   488ec:	mov    w1, #40
   488f0:	bl     0x15020 <rcutils_logging_logger_is_enabled_for@plt>
   488f4:	ldr    x1, [sp, #8]
   488f8:	and    w22, w0, #0xff
   488fc:	cbz    x1, 0x48908 <DmGripperNode::control_cycle()+0x248>
   48900:	mov    x0, x1
   48904:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   48908:	cbz    w22, 0x4876c <DmGripperNode::control_cycle()+0xac>
   4890c:	mov    x0, x23
   48910:	mov    x8, x20
   48914:	bl     0x15000 <rclcpp::Clock::now()@plt>
   48918:	mov    x0, x20
   4891c:	bl     0x14e50 <rclcpp::Time::nanoseconds() const@plt>
   48920:	mov    x22, x0
   48924:	mov    x0, x20
   48928:	bl     0x151a0 <rclcpp::Time::~Time()@plt>
   4892c:	adrp   x23, 0x79000
   48930:	adrp   x1, 0x79000
   48934:	adrp   x2, 0x79000
   48938:	ldr    x0, [x1, #904]
   4893c:	ldr    x2, [x2, #504]	// 0x791f8 x=0x77359400
   48940:	add    x0, x0, x2
   48944:	cmp    x0, x22
   48948:	b.gt   0x4876c <DmGripperNode::control_cycle()+0xac>
   4894c:	mov    x8, x20
   48950:	mov    x0, x19
   48954:	str    x22, [x1, #904]
   48958:	bl     0x156f0 <rclcpp::Node::get_logger() const@plt>
   4895c:	ldr    x20, [sp]
   48960:	cbz    x20, 0x48968 <DmGripperNode::control_cycle()+0x2a8>
   48964:	ldr    x20, [x20]
   48968:	bl     0x15310 <__errno_location@plt>
   4896c:	ldr    w0, [x0]
   48970:	bl     0x14e40 <strerror@plt>
   48974:	mov    x4, x0
   48978:	adrp   x3, 0x51000
   4897c:	mov    x2, x20
   48980:	add    x0, x23, #512	// 0x79200 .data
   48984:	add    x3, x3, #768	// 0x51300 "left DM CAN receive failed: %s"
   48988:	mov    w1, #40
   4898c:	bl     0x15180 <rcutils_log@plt>
   48990:	ldr    x0, [sp, #8]
   48994:	cbz    x0, 0x4876c <DmGripperNode::control_cycle()+0xac>
   48998:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4899c:	b      0x4876c <DmGripperNode::control_cycle()+0xac>
   489a0:	mov    x20, sp
   489a4:	mov    x0, x19
   489a8:	mov    x8, x20
   489ac:	bl     0x15800 <rclcpp::Node::get_clock()@plt>
   489b0:	ldp    x24, x0, [sp]
   489b4:	cbz    x0, 0x489bc <DmGripperNode::control_cycle()+0x2fc>
   489b8:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   489bc:	adrp   x0, 0x78000
   489c0:	ldr    x0, [x0, #3856]	// GOT 0x78f10 -> g_rcutils_logging_initialized
   489c4:	ldrb   w0, [x0]
   489c8:	cbz    w0, 0x48b90 <DmGripperNode::control_cycle()+0x4d0>
   489cc:	mov    x0, x19
   489d0:	mov    x8, x20
   489d4:	bl     0x156f0 <rclcpp::Node::get_logger() const@plt>
   489d8:	ldr    x0, [sp]
   489dc:	cbz    x0, 0x489e4 <DmGripperNode::control_cycle()+0x324>
   489e0:	ldr    x0, [x0]
   489e4:	mov    w1, #40
   489e8:	bl     0x15020 <rcutils_logging_logger_is_enabled_for@plt>
   489ec:	ldr    x1, [sp, #8]
   489f0:	and    w23, w0, #0xff
   489f4:	cbz    x1, 0x48a00 <DmGripperNode::control_cycle()+0x340>
   489f8:	mov    x0, x1
   489fc:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   48a00:	cbz    w23, 0x4875c <DmGripperNode::control_cycle()+0x9c>
   48a04:	mov    x0, x24
   48a08:	mov    x8, x20
   48a0c:	bl     0x15000 <rclcpp::Clock::now()@plt>
   48a10:	mov    x0, x20
   48a14:	bl     0x14e50 <rclcpp::Time::nanoseconds() const@plt>
   48a18:	mov    x23, x0
   48a1c:	mov    x0, x20
   48a20:	bl     0x151a0 <rclcpp::Time::~Time()@plt>
   48a24:	adrp   x24, 0x79000
   48a28:	adrp   x1, 0x79000
   48a2c:	adrp   x2, 0x79000
   48a30:	ldr    x0, [x1, #912]
   48a34:	ldr    x2, [x2, #536]	// 0x79218 x=0x77359400
   48a38:	add    x0, x0, x2
   48a3c:	cmp    x0, x23
   48a40:	b.gt   0x4875c <DmGripperNode::control_cycle()+0x9c>
   48a44:	mov    x8, x20
   48a48:	mov    x0, x19
   48a4c:	str    x23, [x1, #912]
   48a50:	bl     0x156f0 <rclcpp::Node::get_logger() const@plt>
   48a54:	ldr    x20, [sp]
   48a58:	cbz    x20, 0x48a60 <DmGripperNode::control_cycle()+0x3a0>
   48a5c:	ldr    x20, [x20]
   48a60:	bl     0x15310 <__errno_location@plt>
   48a64:	ldr    w0, [x0]
   48a68:	bl     0x14e40 <strerror@plt>
   48a6c:	mov    x4, x0
   48a70:	adrp   x3, 0x51000
   48a74:	mov    x2, x20
   48a78:	add    x0, x24, #544	// 0x79220 .data
   48a7c:	add    x3, x3, #624	// 0x51270 "right DM CAN send failed: %s"
   48a80:	mov    w1, #40
   48a84:	bl     0x15180 <rcutils_log@plt>
   48a88:	ldr    x0, [sp, #8]
   48a8c:	cbz    x0, 0x4875c <DmGripperNode::control_cycle()+0x9c>
   48a90:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   48a94:	b      0x4875c <DmGripperNode::control_cycle()+0x9c>
   48a98:	mov    x20, sp
   48a9c:	mov    x0, x19
   48aa0:	mov    x8, x20
   48aa4:	bl     0x15800 <rclcpp::Node::get_clock()@plt>
   48aa8:	ldp    x22, x0, [sp]
   48aac:	cbz    x0, 0x48ab4 <DmGripperNode::control_cycle()+0x3f4>
   48ab0:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   48ab4:	adrp   x0, 0x78000
   48ab8:	ldr    x0, [x0, #3856]	// GOT 0x78f10 -> g_rcutils_logging_initialized
   48abc:	ldrb   w0, [x0]
   48ac0:	cbz    w0, 0x48d34 <DmGripperNode::control_cycle()+0x674>
   48ac4:	mov    x0, x19
   48ac8:	mov    x8, x20
   48acc:	bl     0x156f0 <rclcpp::Node::get_logger() const@plt>
   48ad0:	ldr    x0, [sp]
   48ad4:	cbz    x0, 0x48adc <DmGripperNode::control_cycle()+0x41c>
   48ad8:	ldr    x0, [x0]
   48adc:	mov    w1, #40
   48ae0:	bl     0x15020 <rcutils_logging_logger_is_enabled_for@plt>
   48ae4:	ldr    x1, [sp, #8]
   48ae8:	and    w21, w0, #0xff
   48aec:	cbz    x1, 0x48af8 <DmGripperNode::control_cycle()+0x438>
   48af0:	mov    x0, x1
   48af4:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   48af8:	cbz    w21, 0x4877c <DmGripperNode::control_cycle()+0xbc>
   48afc:	mov    x0, x22
   48b00:	mov    x8, x20
   48b04:	bl     0x15000 <rclcpp::Clock::now()@plt>
   48b08:	mov    x0, x20
   48b0c:	bl     0x14e50 <rclcpp::Time::nanoseconds() const@plt>
   48b10:	mov    x21, x0
   48b14:	mov    x0, x20
   48b18:	bl     0x151a0 <rclcpp::Time::~Time()@plt>
   48b1c:	adrp   x22, 0x79000
   48b20:	adrp   x1, 0x79000
   48b24:	adrp   x2, 0x79000
   48b28:	ldr    x0, [x1, #896]
   48b2c:	ldr    x2, [x2, #472]	// 0x791d8 x=0x77359400
   48b30:	add    x0, x0, x2
   48b34:	cmp    x0, x21
   48b38:	b.gt   0x4877c <DmGripperNode::control_cycle()+0xbc>
   48b3c:	mov    x0, x19
   48b40:	mov    x8, x20
   48b44:	str    x21, [x1, #896]
   48b48:	bl     0x156f0 <rclcpp::Node::get_logger() const@plt>
   48b4c:	ldr    x19, [sp]
   48b50:	cbz    x19, 0x48b58 <DmGripperNode::control_cycle()+0x498>
   48b54:	ldr    x19, [x19]
   48b58:	bl     0x15310 <__errno_location@plt>
   48b5c:	ldr    w0, [x0]
   48b60:	bl     0x14e40 <strerror@plt>
   48b64:	mov    x4, x0
   48b68:	adrp   x3, 0x51000
   48b6c:	mov    x2, x19
   48b70:	add    x0, x22, #480	// 0x791e0 .data
   48b74:	add    x3, x3, #912	// 0x51390 "right DM CAN receive failed: %s"
   48b78:	mov    w1, #40
   48b7c:	bl     0x15180 <rcutils_log@plt>
   48b80:	ldr    x0, [sp, #8]
   48b84:	cbz    x0, 0x4877c <DmGripperNode::control_cycle()+0xbc>
   48b88:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   48b8c:	b      0x4877c <DmGripperNode::control_cycle()+0xbc>
   48b90:	bl     0x14b00 <rcutils_logging_initialize@plt>
   48b94:	cbz    w0, 0x489cc <DmGripperNode::control_cycle()+0x30c>
   48b98:	adrp   x23, 0x78000
   48b9c:	mov    x2, #105
   48ba0:	mov    x1, #1
   48ba4:	adrp   x0, 0x51000
   48ba8:	ldr    x23, [x23, #4048]	// GOT 0x78fd0 -> stderr
   48bac:	add    x0, x0, #512	// 0x51200 "[rcutils|/usr/src/gento-apex-tool/dm_gripper_py/src/dm_gripper_node.cpp:206] error initializing logging: "
   48bb0:	ldr    x3, [x23]
   48bb4:	str    x25, [sp, #2144]
   48bb8:	add    x25, sp, #24
   48bbc:	str    x26, [sp, #2152]
   48bc0:	add    x26, sp, #1048
   48bc4:	bl     0x15700 <fwrite@plt>
   48bc8:	mov    x8, x25
   48bcc:	bl     0x14e30 <rcutils_get_error_string@plt>
   48bd0:	mov    x8, x26
   48bd4:	bl     0x14e30 <rcutils_get_error_string@plt>
   48bd8:	mov    x0, x26
   48bdc:	bl     0x14af0 <strlen@plt>
   48be0:	mov    x2, x0
   48be4:	ldr    x3, [x23]
   48be8:	mov    x0, x25
   48bec:	mov    x1, #1
   48bf0:	bl     0x15700 <fwrite@plt>
   48bf4:	ldr    x3, [x23]
   48bf8:	mov    x2, #1
   48bfc:	mov    x1, x2
   48c00:	adrp   x0, 0x51000
   48c04:	add    x0, x0, #472	// 0x511d8 "\n"
   48c08:	bl     0x15700 <fwrite@plt>
   48c0c:	bl     0x15150 <rcutils_reset_error@plt>
   48c10:	ldr    x25, [sp, #2144]
   48c14:	ldr    x26, [sp, #2152]
   48c18:	b      0x489cc <DmGripperNode::control_cycle()+0x30c>
   48c1c:	bl     0x14b00 <rcutils_logging_initialize@plt>
   48c20:	cbz    w0, 0x487dc <DmGripperNode::control_cycle()+0x11c>
   48c24:	adrp   x21, 0x78000
   48c28:	mov    x2, #105
   48c2c:	mov    x1, #1
   48c30:	add    x24, sp, #24
   48c34:	ldr    x21, [x21, #4048]	// GOT 0x78fd0 -> stderr
   48c38:	adrp   x0, 0x51000
   48c3c:	add    x0, x0, #152	// 0x51098 "[rcutils|/usr/src/gento-apex-tool/dm_gripper_py/src/dm_gripper_node.cpp:199] error initializing logging: "
   48c40:	ldr    x3, [x21]
   48c44:	str    x25, [sp, #2144]
   48c48:	str    x26, [sp, #2152]
   48c4c:	add    x25, sp, #1048
   48c50:	bl     0x15700 <fwrite@plt>
   48c54:	mov    x8, x24
   48c58:	bl     0x14e30 <rcutils_get_error_string@plt>
   48c5c:	mov    x8, x25
   48c60:	bl     0x14e30 <rcutils_get_error_string@plt>
   48c64:	mov    x0, x25
   48c68:	bl     0x14af0 <strlen@plt>
   48c6c:	mov    x2, x0
   48c70:	ldr    x3, [x21]
   48c74:	mov    x1, #1
   48c78:	mov    x0, x24
   48c7c:	bl     0x15700 <fwrite@plt>
   48c80:	ldr    x3, [x21]
   48c84:	mov    x2, #1
   48c88:	mov    x1, x2
   48c8c:	adrp   x0, 0x51000
   48c90:	add    x0, x0, #472	// 0x511d8 "\n"
   48c94:	bl     0x15700 <fwrite@plt>
   48c98:	bl     0x15150 <rcutils_reset_error@plt>
   48c9c:	ldr    x25, [sp, #2144]
   48ca0:	ldr    x26, [sp, #2152]
   48ca4:	b      0x487dc <DmGripperNode::control_cycle()+0x11c>
   48ca8:	bl     0x14b00 <rcutils_logging_initialize@plt>
   48cac:	cbz    w0, 0x488d4 <DmGripperNode::control_cycle()+0x214>
   48cb0:	adrp   x22, 0x78000
   48cb4:	mov    x2, #105
   48cb8:	mov    x1, #1
   48cbc:	add    x24, sp, #24
   48cc0:	ldr    x22, [x22, #4048]	// GOT 0x78fd0 -> stderr
   48cc4:	adrp   x0, 0x51000
   48cc8:	add    x0, x0, #656	// 0x51290 "[rcutils|/usr/src/gento-apex-tool/dm_gripper_py/src/dm_gripper_node.cpp:210] error initializing logging: "
   48ccc:	ldr    x3, [x22]
   48cd0:	str    x25, [sp, #2144]
   48cd4:	str    x26, [sp, #2152]
   48cd8:	add    x25, sp, #1048
   48cdc:	bl     0x15700 <fwrite@plt>
   48ce0:	mov    x8, x24
   48ce4:	bl     0x14e30 <rcutils_get_error_string@plt>
   48ce8:	mov    x8, x25
   48cec:	bl     0x14e30 <rcutils_get_error_string@plt>
   48cf0:	mov    x0, x25
   48cf4:	bl     0x14af0 <strlen@plt>
   48cf8:	mov    x2, x0
   48cfc:	ldr    x3, [x22]
   48d00:	mov    x1, #1
   48d04:	mov    x0, x24
   48d08:	bl     0x15700 <fwrite@plt>
   48d0c:	ldr    x3, [x22]
   48d10:	mov    x2, #1
   48d14:	mov    x1, x2
   48d18:	adrp   x0, 0x51000
   48d1c:	add    x0, x0, #472	// 0x511d8 "\n"
   48d20:	bl     0x15700 <fwrite@plt>
   48d24:	bl     0x15150 <rcutils_reset_error@plt>
   48d28:	ldr    x25, [sp, #2144]
   48d2c:	ldr    x26, [sp, #2152]
   48d30:	b      0x488d4 <DmGripperNode::control_cycle()+0x214>
   48d34:	bl     0x14b00 <rcutils_logging_initialize@plt>
   48d38:	cbz    w0, 0x48ac4 <DmGripperNode::control_cycle()+0x404>
   48d3c:	adrp   x21, 0x78000
   48d40:	mov    x2, #105
   48d44:	mov    x1, #1
   48d48:	add    x23, sp, #24
   48d4c:	ldr    x21, [x21, #4048]	// GOT 0x78fd0 -> stderr
   48d50:	adrp   x0, 0x51000
   48d54:	add    x0, x0, #800	// 0x51320 "[rcutils|/usr/src/gento-apex-tool/dm_gripper_py/src/dm_gripper_node.cpp:214] error initializing logging: "
   48d58:	add    x24, sp, #1048
   48d5c:	ldr    x3, [x21]
   48d60:	bl     0x15700 <fwrite@plt>
   48d64:	mov    x8, x23
   48d68:	bl     0x14e30 <rcutils_get_error_string@plt>
   48d6c:	mov    x8, x24
   48d70:	bl     0x14e30 <rcutils_get_error_string@plt>
   48d74:	mov    x0, x24
   48d78:	bl     0x14af0 <strlen@plt>
   48d7c:	mov    x2, x0
   48d80:	ldr    x3, [x21]
   48d84:	mov    x0, x23
   48d88:	mov    x1, #1
   48d8c:	bl     0x15700 <fwrite@plt>
   48d90:	ldr    x3, [x21]
   48d94:	mov    x2, #1
   48d98:	mov    x1, x2
   48d9c:	adrp   x0, 0x51000
   48da0:	add    x0, x0, #472	// 0x511d8 "\n"
   48da4:	bl     0x15700 <fwrite@plt>
   48da8:	bl     0x15150 <rcutils_reset_error@plt>
   48dac:	b      0x48ac4 <DmGripperNode::control_cycle()+0x404>
   48db0:	str    x25, [sp, #2144]
   48db4:	str    x26, [sp, #2152]
   48db8:	bl     0x14b50 <__stack_chk_fail@plt>
   48dbc:	ldr    x1, [sp, #8]
   48dc0:	str    x25, [sp, #2144]
   48dc4:	str    x26, [sp, #2152]
   48dc8:	mov    x19, x0
   48dcc:	cbz    x1, 0x48dd8 <DmGripperNode::control_cycle()+0x718>
   48dd0:	mov    x0, x1
   48dd4:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   48dd8:	mov    x0, x19
   48ddc:	bl     0x15710 <_Unwind_Resume@plt>
   48de0:	b      0x48dbc <DmGripperNode::control_cycle()+0x6fc>
   48de4:	b      0x48dbc <DmGripperNode::control_cycle()+0x6fc>
   48de8:	b      0x48dbc <DmGripperNode::control_cycle()+0x6fc>
   48dec:	mov    x21, x0
   48df0:	mov    x0, x20
   48df4:	bl     0x151a0 <rclcpp::Time::~Time()@plt>
   48df8:	mov    x0, x21
   48dfc:	bl     0x14c20 <__cxa_begin_catch@plt>
   48e00:	adrp   x3, 0x78000
   48e04:	adrp   x0, 0x51000
   48e08:	mov    x2, #76
   48e0c:	add    x0, x0, #264	// 0x51108 "[rclcpp|logging.hpp] RCLCPP_ERROR_THROTTLE could not get current time stamp\n"
   48e10:	ldr    x3, [x3, #4048]	// GOT 0x78fd0 -> stderr
   48e14:	mov    x1, #1
   48e18:	ldr    x3, [x3]
   48e1c:	bl     0x15700 <fwrite@plt>
   48e20:	bl     0x15620 <__cxa_end_catch@plt>
   48e24:	adrp   x22, 0x79000
   48e28:	mov    w1, #40
   48e2c:	add    x0, x22, #480	// 0x791e0 .data
   48e30:	adrp   x5, 0x51000
   48e34:	adrp   x4, 0x51000
   48e38:	add    x5, x5, #344	// 0x51158 "/usr/src/gento-apex-tool/dm_gripper_py/src/dm_gripper_node.cpp"
   48e3c:	add    x4, x4, #408	// 0x51198 "control_cycle"
   48e40:	adrp   x3, 0x51000
   48e44:	adrp   x2, 0x51000
   48e48:	add    x3, x3, #424	// 0x511a8 "%s() at %s:%d getting current steady time failed\n"
   48e4c:	add    x2, x2, #1568	// 0x51620 .rodata
   48e50:	mov    w6, #214
   48e54:	bl     0x15180 <rcutils_log@plt>
   48e58:	mov    x21, #0
   48e5c:	adrp   x1, 0x79000
   48e60:	b      0x48b3c <DmGripperNode::control_cycle()+0x47c>
   48e64:	b      0x48dfc <DmGripperNode::control_cycle()+0x73c>
   48e68:	b      0x48dbc <DmGripperNode::control_cycle()+0x6fc>
   48e6c:	mov    x21, x0
   48e70:	mov    x0, x20
   48e74:	bl     0x151a0 <rclcpp::Time::~Time()@plt>
   48e78:	mov    x0, x21
   48e7c:	bl     0x14c20 <__cxa_begin_catch@plt>
   48e80:	adrp   x3, 0x78000
   48e84:	adrp   x0, 0x51000
   48e88:	mov    x2, #76
   48e8c:	add    x0, x0, #264	// 0x51108 "[rclcpp|logging.hpp] RCLCPP_ERROR_THROTTLE could not get current time stamp\n"
   48e90:	ldr    x3, [x3, #4048]	// GOT 0x78fd0 -> stderr
   48e94:	mov    x1, #1
   48e98:	ldr    x3, [x3]
   48e9c:	bl     0x15700 <fwrite@plt>
   48ea0:	bl     0x15620 <__cxa_end_catch@plt>
   48ea4:	adrp   x23, 0x79000
   48ea8:	mov    w1, #40
   48eac:	add    x0, x23, #576	// 0x79240 .data
   48eb0:	adrp   x5, 0x51000
   48eb4:	adrp   x4, 0x51000
   48eb8:	add    x5, x5, #344	// 0x51158 "/usr/src/gento-apex-tool/dm_gripper_py/src/dm_gripper_node.cpp"
   48ebc:	add    x4, x4, #408	// 0x51198 "control_cycle"
   48ec0:	adrp   x3, 0x51000
   48ec4:	adrp   x2, 0x51000
   48ec8:	add    x3, x3, #424	// 0x511a8 "%s() at %s:%d getting current steady time failed\n"
   48ecc:	add    x2, x2, #1568	// 0x51620 .rodata
   48ed0:	mov    w6, #199
   48ed4:	bl     0x15180 <rcutils_log@plt>
   48ed8:	mov    x21, #0
   48edc:	adrp   x1, 0x79000
   48ee0:	b      0x48854 <DmGripperNode::control_cycle()+0x194>
   48ee4:	mov    x19, x0
   48ee8:	str    x25, [sp, #2144]
   48eec:	str    x26, [sp, #2152]
   48ef0:	bl     0x15620 <__cxa_end_catch@plt>
   48ef4:	mov    x0, x19
   48ef8:	bl     0x15710 <_Unwind_Resume@plt>
   48efc:	b      0x48e7c <DmGripperNode::control_cycle()+0x7bc>
   48f00:	b      0x48dbc <DmGripperNode::control_cycle()+0x6fc>
   48f04:	mov    x23, x0
   48f08:	mov    x0, x20
   48f0c:	bl     0x151a0 <rclcpp::Time::~Time()@plt>
   48f10:	mov    x0, x23
   48f14:	bl     0x14c20 <__cxa_begin_catch@plt>
   48f18:	adrp   x3, 0x78000
   48f1c:	adrp   x0, 0x51000
   48f20:	mov    x2, #76
   48f24:	add    x0, x0, #264	// 0x51108 "[rclcpp|logging.hpp] RCLCPP_ERROR_THROTTLE could not get current time stamp\n"
   48f28:	ldr    x3, [x3, #4048]	// GOT 0x78fd0 -> stderr
   48f2c:	mov    x1, #1
   48f30:	ldr    x3, [x3]
   48f34:	bl     0x15700 <fwrite@plt>
   48f38:	bl     0x15620 <__cxa_end_catch@plt>
   48f3c:	adrp   x24, 0x79000
   48f40:	mov    w1, #40
   48f44:	add    x0, x24, #544	// 0x79220 .data
   48f48:	adrp   x5, 0x51000
   48f4c:	adrp   x4, 0x51000
   48f50:	add    x5, x5, #344	// 0x51158 "/usr/src/gento-apex-tool/dm_gripper_py/src/dm_gripper_node.cpp"
   48f54:	add    x4, x4, #408	// 0x51198 "control_cycle"
   48f58:	adrp   x3, 0x51000
   48f5c:	adrp   x2, 0x51000
   48f60:	add    x3, x3, #424	// 0x511a8 "%s() at %s:%d getting current steady time failed\n"
   48f64:	add    x2, x2, #1568	// 0x51620 .rodata
   48f68:	mov    w6, #206
   48f6c:	bl     0x15180 <rcutils_log@plt>
   48f70:	mov    x23, #0
   48f74:	adrp   x1, 0x79000
   48f78:	b      0x48a44 <DmGripperNode::control_cycle()+0x384>
   48f7c:	b      0x48f14 <DmGripperNode::control_cycle()+0x854>
   48f80:	b      0x48dbc <DmGripperNode::control_cycle()+0x6fc>
   48f84:	mov    x22, x0
   48f88:	mov    x0, x20
   48f8c:	bl     0x151a0 <rclcpp::Time::~Time()@plt>
   48f90:	mov    x0, x22
   48f94:	bl     0x14c20 <__cxa_begin_catch@plt>
   48f98:	adrp   x3, 0x78000
   48f9c:	adrp   x0, 0x51000
   48fa0:	mov    x2, #76
   48fa4:	add    x0, x0, #264	// 0x51108 "[rclcpp|logging.hpp] RCLCPP_ERROR_THROTTLE could not get current time stamp\n"
   48fa8:	ldr    x3, [x3, #4048]	// GOT 0x78fd0 -> stderr
   48fac:	mov    x1, #1
   48fb0:	ldr    x3, [x3]
   48fb4:	bl     0x15700 <fwrite@plt>
   48fb8:	bl     0x15620 <__cxa_end_catch@plt>
   48fbc:	adrp   x23, 0x79000
   48fc0:	mov    w1, #40
   48fc4:	add    x0, x23, #512	// 0x79200 .data
   48fc8:	adrp   x5, 0x51000
   48fcc:	adrp   x4, 0x51000
   48fd0:	add    x5, x5, #344	// 0x51158 "/usr/src/gento-apex-tool/dm_gripper_py/src/dm_gripper_node.cpp"
   48fd4:	add    x4, x4, #408	// 0x51198 "control_cycle"
   48fd8:	adrp   x3, 0x51000
   48fdc:	adrp   x2, 0x51000
   48fe0:	add    x3, x3, #424	// 0x511a8 "%s() at %s:%d getting current steady time failed\n"
   48fe4:	add    x2, x2, #1568	// 0x51620 .rodata
   48fe8:	mov    w6, #210
   48fec:	bl     0x15180 <rcutils_log@plt>
   48ff0:	mov    x22, #0
   48ff4:	adrp   x1, 0x79000
   48ff8:	b      0x4894c <DmGripperNode::control_cycle()+0x28c>
   48ffc:	b      0x48dbc <DmGripperNode::control_cycle()+0x6fc>
   49000:	b      0x48f94 <DmGripperNode::control_cycle()+0x8d4>
   49004:	mov    x19, x0
   49008:	str    x25, [sp, #2144]
   4900c:	str    x26, [sp, #2152]
   49010:	bl     0x15620 <__cxa_end_catch@plt>
   49014:	mov    x0, x19
   49018:	bl     0x15710 <_Unwind_Resume@plt>
   4901c:	mov    x19, x0
   49020:	str    x25, [sp, #2144]
   49024:	str    x26, [sp, #2152]
   49028:	bl     0x15620 <__cxa_end_catch@plt>
   4902c:	mov    x0, x19
   49030:	bl     0x15710 <_Unwind_Resume@plt>
   49034:	mov    x19, x0
   49038:	str    x25, [sp, #2144]
   4903c:	str    x26, [sp, #2152]
   49040:	bl     0x15620 <__cxa_end_catch@plt>
   49044:	mov    x0, x19
   49048:	bl     0x15710 <_Unwind_Resume@plt>
