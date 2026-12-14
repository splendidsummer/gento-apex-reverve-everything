
zy_gripper_node:	file format elf64-littleaarch64

Disassembly of section .text:

00000000000466e0 <ZyGripperNode::receive_both()>:
   466e0:      	stp	x29, x30, [sp, #-64]!
   466e4:      	mov	x29, sp
   466e8:      	stp	x19, x20, [sp, #16]
   466ec:      	sub	sp, sp, #2080
   466f0:      	str	xzr, [sp, #1024]
   466f4:      	adrp	x2, 0x76000 <ZyGripperNode::receive_both()+0xd4>
   466f8:      	mov	x19, x0
   466fc:      	add	x0, x0, #896
   46700:      	ldr	x2, [x2, #3864]
   46704:      	ldr	x1, [x19, #1032]
   46708:      	ldr	x3, [x2]
   4670c:      	str	x3, [sp, #2072]
   46710:      	mov	x3, #0
   46714:      	bl	0x4e1b4 <zy_channel_receive>
   46718:      	tbnz	w0, #31, 0x46758 <ZyGripperNode::receive_both()+0x78>
   4671c:      	ldr	x1, [x19, #1032]
   46720:      	add	x0, x19, #920
   46724:      	bl	0x4e1b4 <zy_channel_receive>
   46728:      	tbnz	w0, #31, 0x467dc <ZyGripperNode::receive_both()+0xfc>
   4672c:      	adrp	x0, 0x76000 <ZyGripperNode::receive_both()+0x10c>
   46730:      	ldr	x0, [x0, #3864]
   46734:      	ldr	x2, [sp, #2072]
   46738:      	ldr	x1, [x0]
   4673c:      	subs	x2, x2, x1
   46740:      	mov	x1, #0
   46744:      	b.ne	0x46aa4 <ZyGripperNode::receive_both()+0x3c4>
   46748:      	add	sp, sp, #2080
   4674c:      	ldp	x19, x20, [sp, #16]
   46750:      	ldp	x29, x30, [sp], #64
   46754:      	ret
   46758:      	mov	x20, sp
   4675c:      	mov	x0, x19
   46760:      	mov	x8, x20
   46764:      	str	x21, [sp, #2112]
   46768:      	str	x22, [sp, #2120]
   4676c:      	bl	0x157d0 <$x+0xed0>    ; rclcpp::Node::get_clock()
   46770:      	ldp	x22, x0, [sp]
   46774:      	cbz	x0, 0x4677c <ZyGripperNode::receive_both()+0x9c>
   46778:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4677c:      	adrp	x0, 0x76000 <ZyGripperNode::receive_both()+0x15c>
   46780:      	ldr	x0, [x0, #3856]
   46784:      	ldrb	w0, [x0]
   46788:      	cbz	w0, 0x4698c <ZyGripperNode::receive_both()+0x2ac>
   4678c:      	mov	x0, x19
   46790:      	mov	x8, x20
   46794:      	bl	0x156c0 <$x+0xdc0>    ; rclcpp::Node::get_logger() const
   46798:      	ldr	x0, [sp]
   4679c:      	cbz	x0, 0x467a4 <ZyGripperNode::receive_both()+0xc4>
   467a0:      	ldr	x0, [x0]
   467a4:      	mov	w1, #40
   467a8:      	bl	0x14ff0 <$x+0x6f0>    ; rcutils_logging_logger_is_enabled_for
   467ac:      	ldr	x1, [sp, #8]
   467b0:      	and	w21, w0, #0xff
   467b4:      	cbz	x1, 0x467c0 <ZyGripperNode::receive_both()+0xe0>
   467b8:      	mov	x0, x1
   467bc:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   467c0:      	cbnz	w21, 0x468f0 <ZyGripperNode::receive_both()+0x210>
   467c4:      	ldr	x1, [x19, #1032]
   467c8:      	add	x0, x19, #920
   467cc:      	ldr	x21, [sp, #2112]
   467d0:      	ldr	x22, [sp, #2120]
   467d4:      	bl	0x4e1b4 <zy_channel_receive>
   467d8:      	tbz	w0, #31, 0x4672c <ZyGripperNode::receive_both()+0x4c>
   467dc:      	mov	x20, sp
   467e0:      	mov	x0, x19
   467e4:      	mov	x8, x20
   467e8:      	str	x21, [sp, #2112]
   467ec:      	str	x22, [sp, #2120]
   467f0:      	bl	0x157d0 <$x+0xed0>    ; rclcpp::Node::get_clock()
   467f4:      	ldp	x22, x0, [sp]
   467f8:      	cbz	x0, 0x46800 <ZyGripperNode::receive_both()+0x120>
   467fc:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   46800:      	adrp	x0, 0x76000 <ZyGripperNode::receive_both()+0x1e0>
   46804:      	ldr	x0, [x0, #3856]
   46808:      	ldrb	w0, [x0]
   4680c:      	cbz	w0, 0x46a18 <ZyGripperNode::receive_both()+0x338>
   46810:      	mov	x0, x19
   46814:      	mov	x8, x20
   46818:      	bl	0x156c0 <$x+0xdc0>    ; rclcpp::Node::get_logger() const
   4681c:      	ldr	x0, [sp]
   46820:      	cbz	x0, 0x46828 <ZyGripperNode::receive_both()+0x148>
   46824:      	ldr	x0, [x0]
   46828:      	mov	w1, #40
   4682c:      	bl	0x14ff0 <$x+0x6f0>    ; rcutils_logging_logger_is_enabled_for
   46830:      	ldr	x1, [sp, #8]
   46834:      	and	w21, w0, #0xff
   46838:      	cbz	x1, 0x46844 <ZyGripperNode::receive_both()+0x164>
   4683c:      	mov	x0, x1
   46840:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   46844:      	cbnz	w21, 0x46854 <ZyGripperNode::receive_both()+0x174>
   46848:      	ldr	x21, [sp, #2112]
   4684c:      	ldr	x22, [sp, #2120]
   46850:      	b	0x4672c <ZyGripperNode::receive_both()+0x4c>
   46854:      	mov	x0, x22
   46858:      	mov	x8, x20
   4685c:      	bl	0x14fd0 <$x+0x6d0>    ; rclcpp::Clock::now()
   46860:      	mov	x0, x20
   46864:      	bl	0x14e20 <$x+0x520>    ; rclcpp::Time::nanoseconds() const
   46868:      	mov	x21, x0
   4686c:      	mov	x0, x20
   46870:      	bl	0x15170 <$x+0x870>    ; rclcpp::Time::~Time()
   46874:      	adrp	x22, 0x77000 <ZyGripperNode::receive_both()+0x258>
   46878:      	adrp	x1, 0x77000 <ZyGripperNode::receive_both()+0x25c>
   4687c:      	adrp	x2, 0x77000 <ZyGripperNode::receive_both()+0x260>
   46880:      	ldr	x0, [x1, #888]
   46884:      	ldr	x2, [x2, #584]
   46888:      	add	x0, x0, x2
   4688c:      	cmp	x0, x21
   46890:      	b.gt	0x46848 <ZyGripperNode::receive_both()+0x168>
   46894:      	mov	x0, x19
   46898:      	mov	x8, x20
   4689c:      	str	x21, [x1, #888]
   468a0:      	bl	0x156c0 <$x+0xdc0>    ; rclcpp::Node::get_logger() const
   468a4:      	ldr	x19, [sp]
   468a8:      	cbz	x19, 0x468b0 <ZyGripperNode::receive_both()+0x1d0>
   468ac:      	ldr	x19, [x19]
   468b0:      	bl	0x152e0 <$x+0x9e0>    ; __errno_location@GLIBC_2.17
   468b4:      	ldr	w0, [x0]
   468b8:      	bl	0x14e10 <$x+0x510>    ; strerror@GLIBC_2.17
   468bc:      	mov	x4, x0
   468c0:      	adrp	x3, 0x4f000 <ZyGripperNode::receive_both()+0x204>
   468c4:      	mov	x2, x19
   468c8:      	add	x0, x22, #592    ; 0x77250 .data
   468cc:      	add	x3, x3, #1704    ; 0x4f6a8 "right ZY CAN receive failed: %s"
   468d0:      	mov	w1, #40
   468d4:      	bl	0x15150 <$x+0x850>    ; rcutils_log
   468d8:      	ldr	x0, [sp, #8]
   468dc:      	cbz	x0, 0x46848 <ZyGripperNode::receive_both()+0x168>
   468e0:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   468e4:      	ldr	x21, [sp, #2112]
   468e8:      	ldr	x22, [sp, #2120]
   468ec:      	b	0x4672c <ZyGripperNode::receive_both()+0x4c>
   468f0:      	mov	x0, x22
   468f4:      	mov	x8, x20
   468f8:      	bl	0x14fd0 <$x+0x6d0>    ; rclcpp::Clock::now()
   468fc:      	mov	x0, x20
   46900:      	bl	0x14e20 <$x+0x520>    ; rclcpp::Time::nanoseconds() const
   46904:      	mov	x21, x0
   46908:      	mov	x0, x20
   4690c:      	bl	0x15170 <$x+0x870>    ; rclcpp::Time::~Time()
   46910:      	adrp	x22, 0x77000 <ZyGripperNode::receive_both()+0x2f4>
   46914:      	adrp	x1, 0x77000 <ZyGripperNode::receive_both()+0x2f8>
   46918:      	adrp	x2, 0x77000 <ZyGripperNode::receive_both()+0x2fc>
   4691c:      	ldr	x0, [x1, #896]
   46920:      	ldr	x2, [x2, #616]
   46924:      	add	x0, x0, x2
   46928:      	cmp	x0, x21
   4692c:      	b.gt	0x467c4 <ZyGripperNode::receive_both()+0xe4>
   46930:      	mov	x8, x20
   46934:      	mov	x0, x19
   46938:      	str	x21, [x1, #896]
   4693c:      	bl	0x156c0 <$x+0xdc0>    ; rclcpp::Node::get_logger() const
   46940:      	ldr	x20, [sp]
   46944:      	cbz	x20, 0x4694c <ZyGripperNode::receive_both()+0x26c>
   46948:      	ldr	x20, [x20]
   4694c:      	bl	0x152e0 <$x+0x9e0>    ; __errno_location@GLIBC_2.17
   46950:      	ldr	w0, [x0]
   46954:      	bl	0x14e10 <$x+0x510>    ; strerror@GLIBC_2.17
   46958:      	mov	x4, x0
   4695c:      	adrp	x3, 0x4f000 <ZyGripperNode::receive_both()+0x2a0>
   46960:      	mov	x2, x20
   46964:      	add	x0, x22, #624    ; 0x77270 .data
   46968:      	add	x3, x3, #1560    ; 0x4f618 "left ZY CAN receive failed: %s"
   4696c:      	mov	w1, #40
   46970:      	bl	0x15150 <$x+0x850>    ; rcutils_log
   46974:      	ldr	x0, [sp, #8]
   46978:      	cbz	x0, 0x467c4 <ZyGripperNode::receive_both()+0xe4>
   4697c:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   46980:      	ldr	x21, [sp, #2112]
   46984:      	ldr	x22, [sp, #2120]
   46988:      	b	0x4671c <ZyGripperNode::receive_both()+0x3c>
   4698c:      	bl	0x14ad0 <$x+0x1d0>    ; rcutils_logging_initialize
   46990:      	cbz	w0, 0x4678c <ZyGripperNode::receive_both()+0xac>
   46994:      	adrp	x21, 0x76000 <ZyGripperNode::receive_both()+0x374>
   46998:      	mov	x2, #105
   4699c:      	mov	x1, #1
   469a0:      	adrp	x0, 0x4f000 <ZyGripperNode::receive_both()+0x2e4>
   469a4:      	ldr	x21, [x21, #4048]
   469a8:      	add	x0, x0, #1232    ; 0x4f4d0 "[rcutils|/usr/src/gento-apex-tool/zy_gripper_py/src/zy_gripper_node.cpp:192] error initializing logging: "
   469ac:      	ldr	x3, [x21]
   469b0:      	str	x23, [sp, #2128]
   469b4:      	add	x23, sp, #24
   469b8:      	str	x24, [sp, #2136]
   469bc:      	add	x24, sp, #1048
   469c0:      	bl	0x156d0 <$x+0xdd0>    ; fwrite@GLIBC_2.17
   469c4:      	mov	x8, x23
   469c8:      	bl	0x14e00 <$x+0x500>    ; rcutils_get_error_string
   469cc:      	mov	x8, x24
   469d0:      	bl	0x14e00 <$x+0x500>    ; rcutils_get_error_string
   469d4:      	mov	x0, x24
   469d8:      	bl	0x14ac0 <$x+0x1c0>    ; strlen@GLIBC_2.17
   469dc:      	mov	x2, x0
   469e0:      	ldr	x3, [x21]
   469e4:      	mov	x0, x23
   469e8:      	mov	x1, #1
   469ec:      	bl	0x156d0 <$x+0xdd0>    ; fwrite@GLIBC_2.17
   469f0:      	ldr	x3, [x21]
   469f4:      	mov	x2, #1
   469f8:      	mov	x1, x2
   469fc:      	adrp	x0, 0x4f000 <ZyGripperNode::receive_both()+0x340>
   46a00:      	add	x0, x0, #1552    ; 0x4f610 .rodata
   46a04:      	bl	0x156d0 <$x+0xdd0>    ; fwrite@GLIBC_2.17
   46a08:      	bl	0x15120 <$x+0x820>    ; rcutils_reset_error
   46a0c:      	ldr	x23, [sp, #2128]
   46a10:      	ldr	x24, [sp, #2136]
   46a14:      	b	0x4678c <ZyGripperNode::receive_both()+0xac>
   46a18:      	bl	0x14ad0 <$x+0x1d0>    ; rcutils_logging_initialize
   46a1c:      	cbz	w0, 0x46810 <ZyGripperNode::receive_both()+0x130>
   46a20:      	adrp	x21, 0x76000 <ZyGripperNode::receive_both()+0x400>
   46a24:      	mov	x2, #105
   46a28:      	mov	x1, #1
   46a2c:      	adrp	x0, 0x4f000 <ZyGripperNode::receive_both()+0x370>
   46a30:      	ldr	x21, [x21, #4048]
   46a34:      	add	x0, x0, #1592    ; 0x4f638 "[rcutils|/usr/src/gento-apex-tool/zy_gripper_py/src/zy_gripper_node.cpp:196] error initializing logging: "
   46a38:      	ldr	x3, [x21]
   46a3c:      	str	x23, [sp, #2128]
   46a40:      	add	x23, sp, #24
   46a44:      	str	x24, [sp, #2136]
   46a48:      	add	x24, sp, #1048
   46a4c:      	bl	0x156d0 <$x+0xdd0>    ; fwrite@GLIBC_2.17
   46a50:      	mov	x8, x23
   46a54:      	bl	0x14e00 <$x+0x500>    ; rcutils_get_error_string
   46a58:      	mov	x8, x24
   46a5c:      	bl	0x14e00 <$x+0x500>    ; rcutils_get_error_string
   46a60:      	mov	x0, x24
   46a64:      	bl	0x14ac0 <$x+0x1c0>    ; strlen@GLIBC_2.17
   46a68:      	mov	x2, x0
   46a6c:      	ldr	x3, [x21]
   46a70:      	mov	x0, x23
   46a74:      	mov	x1, #1
   46a78:      	bl	0x156d0 <$x+0xdd0>    ; fwrite@GLIBC_2.17
   46a7c:      	ldr	x3, [x21]
   46a80:      	mov	x2, #1
   46a84:      	mov	x1, x2
   46a88:      	adrp	x0, 0x4f000 <ZyGripperNode::receive_both()+0x3cc>
   46a8c:      	add	x0, x0, #1552    ; 0x4f610 .rodata
   46a90:      	bl	0x156d0 <$x+0xdd0>    ; fwrite@GLIBC_2.17
   46a94:      	bl	0x15120 <$x+0x820>    ; rcutils_reset_error
   46a98:      	ldr	x23, [sp, #2128]
   46a9c:      	ldr	x24, [sp, #2136]
   46aa0:      	b	0x46810 <ZyGripperNode::receive_both()+0x130>
   46aa4:      	str	x21, [sp, #2112]
   46aa8:      	str	x22, [sp, #2120]
   46aac:      	str	x23, [sp, #2128]
   46ab0:      	str	x24, [sp, #2136]
   46ab4:      	bl	0x14b20 <$x+0x220>    ; __stack_chk_fail@GLIBC_2.17
   46ab8:      	mov	x21, x0
   46abc:      	mov	x0, x20
   46ac0:      	bl	0x15170 <$x+0x870>    ; rclcpp::Time::~Time()
   46ac4:      	mov	x0, x21
   46ac8:      	bl	0x14bf0 <$x+0x2f0>    ; __cxa_begin_catch@CXXABI_1.3
   46acc:      	adrp	x3, 0x76000 <ZyGripperNode::receive_both()+0x4ac>
   46ad0:      	adrp	x0, 0x4f000 <ZyGripperNode::receive_both()+0x414>
   46ad4:      	mov	x2, #76
   46ad8:      	add	x0, x0, #1344    ; 0x4f540 "[rclcpp|logging.hpp] RCLCPP_ERROR_THROTTLE could not get current time stamp
"
   46adc:      	ldr	x3, [x3, #4048]
   46ae0:      	mov	x1, #1
   46ae4:      	ldr	x3, [x3]
   46ae8:      	bl	0x156d0 <$x+0xdd0>    ; fwrite@GLIBC_2.17
   46aec:      	bl	0x155f0 <$x+0xcf0>    ; __cxa_end_catch@CXXABI_1.3
   46af0:      	adrp	x22, 0x77000 <ZyGripperNode::receive_both()+0x4d4>
   46af4:      	mov	w1, #40
   46af8:      	add	x0, x22, #592    ; 0x77250 .data
   46afc:      	adrp	x5, 0x4f000 <ZyGripperNode::receive_both()+0x440>
   46b00:      	adrp	x4, 0x4f000 <ZyGripperNode::receive_both()+0x444>
   46b04:      	add	x5, x5, #1424    ; 0x4f590 "/usr/src/gento-apex-tool/zy_gripper_py/src/zy_gripper_node.cpp"
   46b08:      	add	x4, x4, #1488    ; 0x4f5d0 "receive_both"
   46b0c:      	adrp	x3, 0x4f000 <ZyGripperNode::receive_both()+0x450>
   46b10:      	adrp	x2, 0x4f000 <ZyGripperNode::receive_both()+0x454>
   46b14:      	add	x3, x3, #1504    ; 0x4f5e0 "%s() at %s:%d getting current steady time failed
"
   46b18:      	add	x2, x2, #2840    ; 0x4fb18 .rodata
   46b1c:      	mov	w6, #196
   46b20:      	bl	0x15150 <$x+0x850>    ; rcutils_log
   46b24:      	mov	x21, #0
   46b28:      	adrp	x1, 0x77000 <ZyGripperNode::receive_both()+0x50c>
   46b2c:      	b	0x46894 <ZyGripperNode::receive_both()+0x1b4>
   46b30:      	b	0x46ac8 <ZyGripperNode::receive_both()+0x3e8>
   46b34:      	ldr	x1, [sp, #8]
   46b38:      	str	x23, [sp, #2128]
   46b3c:      	str	x24, [sp, #2136]
   46b40:      	mov	x19, x0
   46b44:      	cbz	x1, 0x46b50 <ZyGripperNode::receive_both()+0x470>
   46b48:      	mov	x0, x1
   46b4c:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   46b50:      	mov	x0, x19
   46b54:      	bl	0x156e0 <$x+0xde0>    ; _Unwind_Resume@GCC_3.0
   46b58:      	b	0x46b34 <ZyGripperNode::receive_both()+0x454>
   46b5c:      	mov	x19, x0
   46b60:      	str	x23, [sp, #2128]
   46b64:      	str	x24, [sp, #2136]
   46b68:      	bl	0x155f0 <$x+0xcf0>    ; __cxa_end_catch@CXXABI_1.3
   46b6c:      	mov	x0, x19
   46b70:      	bl	0x156e0 <$x+0xde0>    ; _Unwind_Resume@GCC_3.0
   46b74:      	b	0x46b34 <ZyGripperNode::receive_both()+0x454>
   46b78:      	b	0x46b34 <ZyGripperNode::receive_both()+0x454>
   46b7c:      	mov	x21, x0
   46b80:      	mov	x0, x20
   46b84:      	bl	0x15170 <$x+0x870>    ; rclcpp::Time::~Time()
   46b88:      	mov	x0, x21
   46b8c:      	bl	0x14bf0 <$x+0x2f0>    ; __cxa_begin_catch@CXXABI_1.3
   46b90:      	adrp	x3, 0x76000 <ZyGripperNode::control_cycle()+0x40>
   46b94:      	adrp	x0, 0x4f000 <ZyGripperNode::receive_both()+0x4d8>
   46b98:      	mov	x2, #76
   46b9c:      	add	x0, x0, #1344    ; 0x4f540 "[rclcpp|logging.hpp] RCLCPP_ERROR_THROTTLE could not get current time stamp
"
   46ba0:      	ldr	x3, [x3, #4048]
   46ba4:      	mov	x1, #1
   46ba8:      	ldr	x3, [x3]
   46bac:      	bl	0x156d0 <$x+0xdd0>    ; fwrite@GLIBC_2.17
   46bb0:      	bl	0x155f0 <$x+0xcf0>    ; __cxa_end_catch@CXXABI_1.3
   46bb4:      	adrp	x22, 0x77000 <ZyGripperNode::control_cycle()+0x68>
   46bb8:      	mov	w1, #40
   46bbc:      	add	x0, x22, #624    ; 0x77270 .data
   46bc0:      	adrp	x5, 0x4f000 <ZyGripperNode::receive_both()+0x504>
   46bc4:      	adrp	x4, 0x4f000 <ZyGripperNode::receive_both()+0x508>
   46bc8:      	add	x5, x5, #1424    ; 0x4f590 "/usr/src/gento-apex-tool/zy_gripper_py/src/zy_gripper_node.cpp"
   46bcc:      	add	x4, x4, #1488    ; 0x4f5d0 "receive_both"
   46bd0:      	adrp	x3, 0x4f000 <ZyGripperNode::receive_both()+0x514>
   46bd4:      	adrp	x2, 0x4f000 <ZyGripperNode::receive_both()+0x518>
   46bd8:      	add	x3, x3, #1504    ; 0x4f5e0 "%s() at %s:%d getting current steady time failed
"
   46bdc:      	add	x2, x2, #2840    ; 0x4fb18 .rodata
   46be0:      	mov	w6, #192
   46be4:      	bl	0x15150 <$x+0x850>    ; rcutils_log
   46be8:      	mov	x21, #0
   46bec:      	adrp	x1, 0x77000 <ZyGripperNode::control_cycle()+0xa0>
   46bf0:      	b	0x46930 <ZyGripperNode::receive_both()+0x250>
   46bf4:      	b	0x46b8c <ZyGripperNode::receive_both()+0x4ac>
   46bf8:      	mov	x19, x0
   46bfc:      	str	x23, [sp, #2128]
   46c00:      	str	x24, [sp, #2136]
   46c04:      	bl	0x155f0 <$x+0xcf0>    ; __cxa_end_catch@CXXABI_1.3
   46c08:      	mov	x0, x19
   46c0c:      	bl	0x156e0 <$x+0xde0>    ; _Unwind_Resume@GCC_3.0

0000000000046c10 <ZyGripperNode::control_cycle()>:
   46c10:      	stp	x29, x30, [sp, #-64]!
   46c14:      	mov	x29, sp
   46c18:      	stp	x19, x20, [sp, #16]
   46c1c:      	stp	x21, x22, [sp, #32]
   46c20:      	sub	sp, sp, #2080
   46c24:      	str	xzr, [sp, #1024]
   46c28:      	adrp	x1, 0x76000 <ZyGripperNode::control_cycle()+0xd8>
   46c2c:      	mov	x19, x0
   46c30:      	ldrb	w0, [x0, #1040]
   46c34:      	ldr	x1, [x1, #3864]
   46c38:      	ldr	x2, [x1]
   46c3c:      	str	x2, [sp, #2072]
   46c40:      	mov	x2, #0
   46c44:      	cbnz	w0, 0x46dbc <ZyGripperNode::control_cycle()+0x1ac>
   46c48:      	ldr	d3, [x19, #952]
   46c4c:      	fmov	d0, #1.00000000
   46c50:      	ldr	d1, [x19, #1000]
   46c54:      	add	x0, x19, #896
   46c58:      	ldr	d2, [x19, #1008]
   46c5c:      	fsub	d0, d0, d3
   46c60:      	ldr	d3, [x19, #1016]
   46c64:      	ldr	d4, [x19, #1024]
   46c68:      	fcvt	s1, d1
   46c6c:      	fcvt	s2, d2
   46c70:      	fcvt	s3, d3
   46c74:      	fcvt	s0, d0
   46c78:      	fcvt	s4, d4
   46c7c:      	bl	0x4e014 <zy_channel_send>
   46c80:      	cbz	w0, 0x46ce8 <ZyGripperNode::control_cycle()+0xd8>
   46c84:      	mov	x20, sp
   46c88:      	mov	x0, x19
   46c8c:      	mov	x8, x20
   46c90:      	bl	0x157d0 <$x+0xed0>    ; rclcpp::Node::get_clock()
   46c94:      	ldp	x22, x0, [sp]
   46c98:      	cbz	x0, 0x46ca0 <ZyGripperNode::control_cycle()+0x90>
   46c9c:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   46ca0:      	adrp	x0, 0x76000 <ZyGripperNode::control_cycle()+0x150>
   46ca4:      	ldr	x0, [x0, #3856]
   46ca8:      	ldrb	w0, [x0]
   46cac:      	cbz	w0, 0x47070 <ZyGripperNode::control_cycle()+0x460>
   46cb0:      	mov	x0, x19
   46cb4:      	mov	x8, x20
   46cb8:      	bl	0x156c0 <$x+0xdc0>    ; rclcpp::Node::get_logger() const
   46cbc:      	ldr	x0, [sp]
   46cc0:      	cbz	x0, 0x46cc8 <ZyGripperNode::control_cycle()+0xb8>
   46cc4:      	ldr	x0, [x0]
   46cc8:      	mov	w1, #40
   46ccc:      	bl	0x14ff0 <$x+0x6f0>    ; rcutils_logging_logger_is_enabled_for
   46cd0:      	ldr	x1, [sp, #8]
   46cd4:      	and	w21, w0, #0xff
   46cd8:      	cbz	x1, 0x46ce4 <ZyGripperNode::control_cycle()+0xd4>
   46cdc:      	mov	x0, x1
   46ce0:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   46ce4:      	cbnz	w21, 0x46f50 <ZyGripperNode::control_cycle()+0x340>
   46ce8:      	ldr	d3, [x19, #960]
   46cec:      	fmov	d0, #1.00000000
   46cf0:      	ldr	d1, [x19, #1000]
   46cf4:      	add	x0, x19, #920
   46cf8:      	ldr	d2, [x19, #1008]
   46cfc:      	fsub	d0, d0, d3
   46d00:      	ldr	d3, [x19, #1016]
   46d04:      	ldr	d4, [x19, #1024]
   46d08:      	fcvt	s1, d1
   46d0c:      	fcvt	s2, d2
   46d10:      	fcvt	s3, d3
   46d14:      	fcvt	s0, d0
   46d18:      	fcvt	s4, d4
   46d1c:      	bl	0x4e014 <zy_channel_send>
   46d20:      	cbz	w0, 0x46d88 <ZyGripperNode::control_cycle()+0x178>
   46d24:      	mov	x20, sp
   46d28:      	mov	x0, x19
   46d2c:      	mov	x8, x20
   46d30:      	bl	0x157d0 <$x+0xed0>    ; rclcpp::Node::get_clock()
   46d34:      	ldp	x22, x0, [sp]
   46d38:      	cbz	x0, 0x46d40 <ZyGripperNode::control_cycle()+0x130>
   46d3c:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   46d40:      	adrp	x0, 0x76000 <ZyGripperNode::control_cycle()+0x1f0>
   46d44:      	ldr	x0, [x0, #3856]
   46d48:      	ldrb	w0, [x0]
   46d4c:      	cbz	w0, 0x46fe4 <ZyGripperNode::control_cycle()+0x3d4>
   46d50:      	mov	x0, x19
   46d54:      	mov	x8, x20
   46d58:      	bl	0x156c0 <$x+0xdc0>    ; rclcpp::Node::get_logger() const
   46d5c:      	ldr	x0, [sp]
   46d60:      	cbz	x0, 0x46d68 <ZyGripperNode::control_cycle()+0x158>
   46d64:      	ldr	x0, [x0]
   46d68:      	mov	w1, #40
   46d6c:      	bl	0x14ff0 <$x+0x6f0>    ; rcutils_logging_logger_is_enabled_for
   46d70:      	ldr	x1, [sp, #8]
   46d74:      	and	w21, w0, #0xff
   46d78:      	cbz	x1, 0x46d84 <ZyGripperNode::control_cycle()+0x174>
   46d7c:      	mov	x0, x1
   46d80:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   46d84:      	cbnz	w21, 0x46ebc <ZyGripperNode::control_cycle()+0x2ac>
   46d88:      	adrp	x0, 0x76000 <ZyGripperNode::control_cycle()+0x238>
   46d8c:      	ldr	x0, [x0, #3864]
   46d90:      	ldr	x2, [sp, #2072]
   46d94:      	ldr	x1, [x0]
   46d98:      	subs	x2, x2, x1
   46d9c:      	mov	x1, #0
   46da0:      	b.ne	0x47178 <ZyGripperNode::control_cycle()+0x568>
   46da4:      	add	sp, sp, #2080
   46da8:      	mov	x0, x19
   46dac:      	ldp	x19, x20, [sp, #16]
   46db0:      	ldp	x21, x22, [sp, #32]
   46db4:      	ldp	x29, x30, [sp], #64
   46db8:      	b	0x466e0 <ZyGripperNode::receive_both()>
   46dbc:      	bl	0x15340 <$x+0xa40>    ; std::chrono::_V2::steady_clock::now()@GLIBCXX_3.4.19
   46dc0:      	ldr	x1, [x19, #1056]
   46dc4:      	mov	x2, #225833675390976
   46dc8:      	movk	x2, #16845, lsl #48
   46dcc:      	fmov	d1, x2
   46dd0:      	sub	x1, x0, x1
   46dd4:      	ldr	d2, [x19, #1048]
   46dd8:      	scvtf	d0, x1
   46ddc:      	fdiv	d0, d0, d1
   46de0:      	fcmpe	d0, d2
   46de4:      	b.mi	0x46c48 <ZyGripperNode::control_cycle()+0x38>
   46de8:      	ldrb	w1, [x19, #1042]
   46dec:      	movi	d1, #0000000000000000
   46df0:      	fmov	d0, #1.00000000
   46df4:      	adrp	x2, 0x76000 <ZyGripperNode::control_cycle()+0x2a4>
   46df8:      	eor	w1, w1, #0x1
   46dfc:      	strb	w1, [x19, #1042]
   46e00:      	cmp	w1, #0
   46e04:      	add	x3, x19, #1024
   46e08:      	ldr	x1, [x2, #3856]
   46e0c:      	str	x0, [x19, #1056]
   46e10:      	fcsel	d0, d0, d1, ne
   46e14:      	ldrb	w0, [x1]
   46e18:      	dup	v0.2d, v0.d[0]
   46e1c:      	stur	q0, [x3, #-72]
   46e20:      	cbz	w0, 0x470fc <ZyGripperNode::control_cycle()+0x4ec>
   46e24:      	mov	x20, sp
   46e28:      	mov	x0, x19
   46e2c:      	mov	x8, x20
   46e30:      	bl	0x156c0 <$x+0xdc0>    ; rclcpp::Node::get_logger() const
   46e34:      	ldr	x0, [sp]
   46e38:      	cbz	x0, 0x46e40 <ZyGripperNode::control_cycle()+0x230>
   46e3c:      	ldr	x0, [x0]
   46e40:      	mov	w1, #20
   46e44:      	bl	0x14ff0 <$x+0x6f0>    ; rcutils_logging_logger_is_enabled_for
   46e48:      	ldr	x1, [sp, #8]
   46e4c:      	and	w21, w0, #0xff
   46e50:      	cbz	x1, 0x46e5c <ZyGripperNode::control_cycle()+0x24c>
   46e54:      	mov	x0, x1
   46e58:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   46e5c:      	cbz	w21, 0x46c48 <ZyGripperNode::control_cycle()+0x38>
   46e60:      	mov	x8, x20
   46e64:      	mov	x0, x19
   46e68:      	bl	0x156c0 <$x+0xdc0>    ; rclcpp::Node::get_logger() const
   46e6c:      	ldr	x2, [sp]
   46e70:      	cbz	x2, 0x46e78 <ZyGripperNode::control_cycle()+0x268>
   46e74:      	ldr	x2, [x2]
   46e78:      	adrp	x0, 0x4f000 <ZyGripperNode::control_cycle()+0x28c>
   46e7c:      	ldrb	w1, [x19, #1042]
   46e80:      	add	x0, x0, #1744    ; 0x4f6d0 "close"
   46e84:      	adrp	x4, 0x4f000 <ZyGripperNode::control_cycle()+0x298>
   46e88:      	add	x4, x4, #1736    ; 0x4f6c8 "open"
   46e8c:      	cmp	w1, #0
   46e90:      	adrp	x3, 0x4f000 <ZyGripperNode::control_cycle()+0x2a4>
   46e94:      	csel	x4, x4, x0, ne
   46e98:      	add	x3, x3, #1864    ; 0x4f748 "auto flip -> %s"
   46e9c:      	adrp	x0, 0x77000 <ZyGripperNode::control_cycle()+0x350>
   46ea0:      	mov	w1, #20
   46ea4:      	add	x0, x0, #536    ; 0x77218 .data
   46ea8:      	bl	0x15150 <$x+0x850>    ; rcutils_log
   46eac:      	ldr	x0, [sp, #8]
   46eb0:      	cbz	x0, 0x46c48 <ZyGripperNode::control_cycle()+0x38>
   46eb4:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   46eb8:      	b	0x46c48 <ZyGripperNode::control_cycle()+0x38>
   46ebc:      	mov	x0, x22
   46ec0:      	mov	x8, x20
   46ec4:      	bl	0x14fd0 <$x+0x6d0>    ; rclcpp::Clock::now()
   46ec8:      	mov	x0, x20
   46ecc:      	bl	0x14e20 <$x+0x520>    ; rclcpp::Time::nanoseconds() const
   46ed0:      	mov	x21, x0
   46ed4:      	mov	x0, x20
   46ed8:      	bl	0x15170 <$x+0x870>    ; rclcpp::Time::~Time()
   46edc:      	adrp	x22, 0x77000 <ZyGripperNode::control_cycle()+0x390>
   46ee0:      	adrp	x1, 0x77000 <ZyGripperNode::control_cycle()+0x394>
   46ee4:      	adrp	x2, 0x77000 <ZyGripperNode::control_cycle()+0x398>
   46ee8:      	ldr	x0, [x1, #872]
   46eec:      	ldr	x2, [x2, #472]
   46ef0:      	add	x0, x0, x2
   46ef4:      	cmp	x0, x21
   46ef8:      	b.gt	0x46d88 <ZyGripperNode::control_cycle()+0x178>
   46efc:      	mov	x8, x20
   46f00:      	mov	x0, x19
   46f04:      	str	x21, [x1, #872]
   46f08:      	bl	0x156c0 <$x+0xdc0>    ; rclcpp::Node::get_logger() const
   46f0c:      	ldr	x20, [sp]
   46f10:      	cbz	x20, 0x46f18 <ZyGripperNode::control_cycle()+0x308>
   46f14:      	ldr	x20, [x20]
   46f18:      	bl	0x152e0 <$x+0x9e0>    ; __errno_location@GLIBC_2.17
   46f1c:      	ldr	w0, [x0]
   46f20:      	bl	0x14e10 <$x+0x510>    ; strerror@GLIBC_2.17
   46f24:      	mov	x4, x0
   46f28:      	adrp	x3, 0x4f000 <ZyGripperNode::control_cycle()+0x33c>
   46f2c:      	mov	x2, x20
   46f30:      	add	x0, x22, #480    ; 0x771e0 .data
   46f34:      	add	x3, x3, #2152    ; 0x4f868 "right ZY CAN send failed: %s"
   46f38:      	mov	w1, #40
   46f3c:      	bl	0x15150 <$x+0x850>    ; rcutils_log
   46f40:      	ldr	x0, [sp, #8]
   46f44:      	cbz	x0, 0x46d88 <ZyGripperNode::control_cycle()+0x178>
   46f48:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   46f4c:      	b	0x46d88 <ZyGripperNode::control_cycle()+0x178>
   46f50:      	mov	x0, x22
   46f54:      	mov	x8, x20
   46f58:      	bl	0x14fd0 <$x+0x6d0>    ; rclcpp::Clock::now()
   46f5c:      	mov	x0, x20
   46f60:      	bl	0x14e20 <$x+0x520>    ; rclcpp::Time::nanoseconds() const
   46f64:      	mov	x21, x0
   46f68:      	mov	x0, x20
   46f6c:      	bl	0x15170 <$x+0x870>    ; rclcpp::Time::~Time()
   46f70:      	adrp	x22, 0x77000 <ZyGripperNode::control_cycle()+0x424>
   46f74:      	adrp	x1, 0x77000 <ZyGripperNode::control_cycle()+0x428>
   46f78:      	adrp	x2, 0x77000 <ZyGripperNode::control_cycle()+0x42c>
   46f7c:      	ldr	x0, [x1, #880]
   46f80:      	ldr	x2, [x2, #504]
   46f84:      	add	x0, x0, x2
   46f88:      	cmp	x0, x21
   46f8c:      	b.gt	0x46ce8 <ZyGripperNode::control_cycle()+0xd8>
   46f90:      	mov	x8, x20
   46f94:      	mov	x0, x19
   46f98:      	str	x21, [x1, #880]
   46f9c:      	bl	0x156c0 <$x+0xdc0>    ; rclcpp::Node::get_logger() const
   46fa0:      	ldr	x20, [sp]
   46fa4:      	cbz	x20, 0x46fac <ZyGripperNode::control_cycle()+0x39c>
   46fa8:      	ldr	x20, [x20]
   46fac:      	bl	0x152e0 <$x+0x9e0>    ; __errno_location@GLIBC_2.17
   46fb0:      	ldr	w0, [x0]
   46fb4:      	bl	0x14e10 <$x+0x510>    ; strerror@GLIBC_2.17
   46fb8:      	mov	x4, x0
   46fbc:      	adrp	x3, 0x4f000 <ZyGripperNode::control_cycle()+0x3d0>
   46fc0:      	mov	x2, x20
   46fc4:      	add	x0, x22, #512    ; 0x77200 .data
   46fc8:      	add	x3, x3, #2008    ; 0x4f7d8 "left ZY CAN send failed: %s"
   46fcc:      	mov	w1, #40
   46fd0:      	bl	0x15150 <$x+0x850>    ; rcutils_log
   46fd4:      	ldr	x0, [sp, #8]
   46fd8:      	cbz	x0, 0x46ce8 <ZyGripperNode::control_cycle()+0xd8>
   46fdc:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   46fe0:      	b	0x46ce8 <ZyGripperNode::control_cycle()+0xd8>
   46fe4:      	bl	0x14ad0 <$x+0x1d0>    ; rcutils_logging_initialize
   46fe8:      	cbz	w0, 0x46d50 <ZyGripperNode::control_cycle()+0x140>
   46fec:      	adrp	x21, 0x76000 <ZyGripperNode::control_cycle()+0x49c>
   46ff0:      	mov	x2, #105
   46ff4:      	mov	x1, #1
   46ff8:      	adrp	x0, 0x4f000 <ZyGripperNode::control_cycle()+0x40c>
   46ffc:      	ldr	x21, [x21, #4048]
   47000:      	add	x0, x0, #2040    ; 0x4f7f8 "[rcutils|/usr/src/gento-apex-tool/zy_gripper_py/src/zy_gripper_node.cpp:254] error initializing logging: "
   47004:      	ldr	x3, [x21]
   47008:      	str	x23, [sp, #2128]
   4700c:      	add	x23, sp, #24
   47010:      	str	x24, [sp, #2136]
   47014:      	add	x24, sp, #1048
   47018:      	bl	0x156d0 <$x+0xdd0>    ; fwrite@GLIBC_2.17
   4701c:      	mov	x8, x23
   47020:      	bl	0x14e00 <$x+0x500>    ; rcutils_get_error_string
   47024:      	mov	x8, x24
   47028:      	bl	0x14e00 <$x+0x500>    ; rcutils_get_error_string
   4702c:      	mov	x0, x24
   47030:      	bl	0x14ac0 <$x+0x1c0>    ; strlen@GLIBC_2.17
   47034:      	mov	x2, x0
   47038:      	ldr	x3, [x21]
   4703c:      	mov	x0, x23
   47040:      	mov	x1, #1
   47044:      	bl	0x156d0 <$x+0xdd0>    ; fwrite@GLIBC_2.17
   47048:      	ldr	x3, [x21]
   4704c:      	mov	x2, #1
   47050:      	mov	x1, x2
   47054:      	adrp	x0, 0x4f000 <ZyGripperNode::control_cycle()+0x464>
   47058:      	add	x0, x0, #1552    ; 0x4f610 .rodata
   4705c:      	bl	0x156d0 <$x+0xdd0>    ; fwrite@GLIBC_2.17
   47060:      	bl	0x15120 <$x+0x820>    ; rcutils_reset_error
   47064:      	ldr	x23, [sp, #2128]
   47068:      	ldr	x24, [sp, #2136]
   4706c:      	b	0x46d50 <ZyGripperNode::control_cycle()+0x140>
   47070:      	bl	0x14ad0 <$x+0x1d0>    ; rcutils_logging_initialize
   47074:      	cbz	w0, 0x46cb0 <ZyGripperNode::control_cycle()+0xa0>
   47078:      	adrp	x21, 0x76000 <ZyGripperNode::control_cycle()+0x524>
   4707c:      	mov	x2, #105
   47080:      	mov	x1, #1
   47084:      	adrp	x0, 0x4f000 <ZyGripperNode::control_cycle()+0x494>
   47088:      	ldr	x21, [x21, #4048]
   4708c:      	add	x0, x0, #1880    ; 0x4f758 "[rcutils|/usr/src/gento-apex-tool/zy_gripper_py/src/zy_gripper_node.cpp:247] error initializing logging: "
   47090:      	ldr	x3, [x21]
   47094:      	str	x23, [sp, #2128]
   47098:      	add	x23, sp, #24
   4709c:      	str	x24, [sp, #2136]
   470a0:      	add	x24, sp, #1048
   470a4:      	bl	0x156d0 <$x+0xdd0>    ; fwrite@GLIBC_2.17
   470a8:      	mov	x8, x23
   470ac:      	bl	0x14e00 <$x+0x500>    ; rcutils_get_error_string
   470b0:      	mov	x8, x24
   470b4:      	bl	0x14e00 <$x+0x500>    ; rcutils_get_error_string
   470b8:      	mov	x0, x24
   470bc:      	bl	0x14ac0 <$x+0x1c0>    ; strlen@GLIBC_2.17
   470c0:      	mov	x2, x0
   470c4:      	ldr	x3, [x21]
   470c8:      	mov	x0, x23
   470cc:      	mov	x1, #1
   470d0:      	bl	0x156d0 <$x+0xdd0>    ; fwrite@GLIBC_2.17
   470d4:      	ldr	x3, [x21]
   470d8:      	mov	x2, #1
   470dc:      	mov	x1, x2
   470e0:      	adrp	x0, 0x4f000 <ZyGripperNode::control_cycle()+0x4f0>
   470e4:      	add	x0, x0, #1552    ; 0x4f610 .rodata
   470e8:      	bl	0x156d0 <$x+0xdd0>    ; fwrite@GLIBC_2.17
   470ec:      	bl	0x15120 <$x+0x820>    ; rcutils_reset_error
   470f0:      	ldr	x23, [sp, #2128]
   470f4:      	ldr	x24, [sp, #2136]
   470f8:      	b	0x46cb0 <ZyGripperNode::control_cycle()+0xa0>
   470fc:      	bl	0x14ad0 <$x+0x1d0>    ; rcutils_logging_initialize
   47100:      	cbz	w0, 0x46e24 <ZyGripperNode::control_cycle()+0x214>
   47104:      	adrp	x20, 0x76000 <ZyGripperNode::control_cycle()+0x5b0>
   47108:      	mov	x2, #105
   4710c:      	mov	x1, #1
   47110:      	add	x21, sp, #1048
   47114:      	ldr	x20, [x20, #4048]
   47118:      	adrp	x0, 0x4f000 <ZyGripperNode::control_cycle()+0x528>
   4711c:      	add	x0, x0, #1752    ; 0x4f6d8 "[rcutils|/usr/src/gento-apex-tool/zy_gripper_py/src/zy_gripper_node.cpp:237] error initializing logging: "
   47120:      	add	x22, sp, #24
   47124:      	ldr	x3, [x20]
   47128:      	bl	0x156d0 <$x+0xdd0>    ; fwrite@GLIBC_2.17
   4712c:      	mov	x8, x21
   47130:      	bl	0x14e00 <$x+0x500>    ; rcutils_get_error_string
   47134:      	mov	x8, x22
   47138:      	bl	0x14e00 <$x+0x500>    ; rcutils_get_error_string
   4713c:      	mov	x0, x22
   47140:      	bl	0x14ac0 <$x+0x1c0>    ; strlen@GLIBC_2.17
   47144:      	mov	x2, x0
   47148:      	ldr	x3, [x20]
   4714c:      	mov	x0, x21
   47150:      	mov	x1, #1
   47154:      	bl	0x156d0 <$x+0xdd0>    ; fwrite@GLIBC_2.17
   47158:      	ldr	x3, [x20]
   4715c:      	mov	x2, #1
   47160:      	mov	x1, x2
   47164:      	adrp	x0, 0x4f000 <ZyGripperNode::control_cycle()+0x574>
   47168:      	add	x0, x0, #1552    ; 0x4f610 .rodata
   4716c:      	bl	0x156d0 <$x+0xdd0>    ; fwrite@GLIBC_2.17
   47170:      	bl	0x15120 <$x+0x820>    ; rcutils_reset_error
   47174:      	b	0x46e24 <ZyGripperNode::control_cycle()+0x214>
   47178:      	str	x23, [sp, #2128]
   4717c:      	str	x24, [sp, #2136]
   47180:      	bl	0x14b20 <$x+0x220>    ; __stack_chk_fail@GLIBC_2.17
   47184:      	ldr	x1, [sp, #8]
   47188:      	str	x23, [sp, #2128]
   4718c:      	str	x24, [sp, #2136]
   47190:      	mov	x19, x0
   47194:      	cbz	x1, 0x471a0 <ZyGripperNode::control_cycle()+0x590>
   47198:      	mov	x0, x1
   4719c:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   471a0:      	mov	x0, x19
   471a4:      	bl	0x156e0 <$x+0xde0>    ; _Unwind_Resume@GCC_3.0
   471a8:      	b	0x47184 <ZyGripperNode::control_cycle()+0x574>
   471ac:      	b	0x47184 <ZyGripperNode::control_cycle()+0x574>
   471b0:      	b	0x47184 <ZyGripperNode::control_cycle()+0x574>
   471b4:      	b	0x47184 <ZyGripperNode::control_cycle()+0x574>
   471b8:      	mov	x21, x0
   471bc:      	mov	x0, x20
   471c0:      	bl	0x15170 <$x+0x870>    ; rclcpp::Time::~Time()
   471c4:      	mov	x0, x21
   471c8:      	bl	0x14bf0 <$x+0x2f0>    ; __cxa_begin_catch@CXXABI_1.3
   471cc:      	adrp	x3, 0x76000 <ZyGripperNode::control_cycle()+0x678>
   471d0:      	adrp	x0, 0x4f000 <ZyGripperNode::control_cycle()+0x5e0>
   471d4:      	mov	x2, #76
   471d8:      	add	x0, x0, #1344    ; 0x4f540 "[rclcpp|logging.hpp] RCLCPP_ERROR_THROTTLE could not get current time stamp
"
   471dc:      	ldr	x3, [x3, #4048]
   471e0:      	mov	x1, #1
   471e4:      	ldr	x3, [x3]
   471e8:      	bl	0x156d0 <$x+0xdd0>    ; fwrite@GLIBC_2.17
   471ec:      	bl	0x155f0 <$x+0xcf0>    ; __cxa_end_catch@CXXABI_1.3
   471f0:      	adrp	x22, 0x77000 <ZyGripperNode::control_cycle()+0x6a0>
   471f4:      	mov	w1, #40
   471f8:      	add	x0, x22, #480    ; 0x771e0 .data
   471fc:      	adrp	x5, 0x4f000 <ZyGripperNode::control_cycle()+0x60c>
   47200:      	adrp	x4, 0x4f000 <ZyGripperNode::control_cycle()+0x610>
   47204:      	add	x5, x5, #1424    ; 0x4f590 "/usr/src/gento-apex-tool/zy_gripper_py/src/zy_gripper_node.cpp"
   47208:      	add	x4, x4, #1992    ; 0x4f7c8 "control_cycle"
   4720c:      	adrp	x3, 0x4f000 <ZyGripperNode::control_cycle()+0x61c>
   47210:      	adrp	x2, 0x4f000 <ZyGripperNode::control_cycle()+0x620>
   47214:      	add	x3, x3, #1504    ; 0x4f5e0 "%s() at %s:%d getting current steady time failed
"
   47218:      	add	x2, x2, #2840    ; 0x4fb18 .rodata
   4721c:      	mov	w6, #254
   47220:      	bl	0x15150 <$x+0x850>    ; rcutils_log
   47224:      	mov	x21, #0
   47228:      	adrp	x1, 0x77000 <ZyGripperNode::control_cycle()+0x6d8>
   4722c:      	b	0x46efc <ZyGripperNode::control_cycle()+0x2ec>
   47230:      	b	0x471c8 <ZyGripperNode::control_cycle()+0x5b8>
   47234:      	b	0x47184 <ZyGripperNode::control_cycle()+0x574>
   47238:      	mov	x21, x0
   4723c:      	mov	x0, x20
   47240:      	bl	0x15170 <$x+0x870>    ; rclcpp::Time::~Time()
   47244:      	mov	x0, x21
   47248:      	bl	0x14bf0 <$x+0x2f0>    ; __cxa_begin_catch@CXXABI_1.3
   4724c:      	adrp	x3, 0x76000 <rclcpp::GenericTimer<ZyGripperNode::ZyGripperNode()::'lambda2'(), (void*)0>::execute_callback()+0x18>
   47250:      	adrp	x0, 0x4f000 <ZyGripperNode::control_cycle()+0x660>
   47254:      	mov	x2, #76
   47258:      	add	x0, x0, #1344    ; 0x4f540 "[rclcpp|logging.hpp] RCLCPP_ERROR_THROTTLE could not get current time stamp
"
   4725c:      	ldr	x3, [x3, #4048]
   47260:      	mov	x1, #1
   47264:      	ldr	x3, [x3]
   47268:      	bl	0x156d0 <$x+0xdd0>    ; fwrite@GLIBC_2.17
   4726c:      	bl	0x155f0 <$x+0xcf0>    ; __cxa_end_catch@CXXABI_1.3
   47270:      	adrp	x22, 0x77000 <std::shared_ptr<rclcpp::Subscription<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void>, std_msgs::msg::Float32_<std::allocator<void> >, std_msgs::msg::Float32_<std::allocator<void> >, rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void> > > > rclcpp::detail::create_subscription<std_msgs::msg::Float32_<std::allocator<void> >, ZyGripperNode::ZyGripperNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >), std::allocator<void>, rclcpp::Subscription<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void>, std_msgs::msg::Float32_<std::allocator<void> >, std_msgs::msg::Float32_<std::allocator<void> >, rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void> > >, rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void> >, rclcpp::Node, rclcpp::Node, std_msgs::msg::Float32_<std::allocator<void> > >(rclcpp::Node&, rclcpp::Node&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::QoS const&, ZyGripperNode::ZyGripperNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >)&&, rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void> > const&, rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void> >::SharedPtr)>
   47274:      	mov	w1, #40
   47278:      	add	x0, x22, #512    ; 0x77200 .data
   4727c:      	adrp	x5, 0x4f000 <ZyGripperNode::control_cycle()+0x68c>
   47280:      	adrp	x4, 0x4f000 <ZyGripperNode::control_cycle()+0x690>
   47284:      	add	x5, x5, #1424    ; 0x4f590 "/usr/src/gento-apex-tool/zy_gripper_py/src/zy_gripper_node.cpp"
   47288:      	add	x4, x4, #1992    ; 0x4f7c8 "control_cycle"
   4728c:      	adrp	x3, 0x4f000 <ZyGripperNode::control_cycle()+0x69c>
   47290:      	adrp	x2, 0x4f000 <ZyGripperNode::control_cycle()+0x6a0>
   47294:      	add	x3, x3, #1504    ; 0x4f5e0 "%s() at %s:%d getting current steady time failed
"
   47298:      	add	x2, x2, #2840    ; 0x4fb18 .rodata
   4729c:      	mov	w6, #247
   472a0:      	bl	0x15150 <$x+0x850>    ; rcutils_log
   472a4:      	mov	x21, #0
   472a8:      	adrp	x1, 0x77000 <std::shared_ptr<rclcpp::Subscription<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void>, std_msgs::msg::Float32_<std::allocator<void> >, std_msgs::msg::Float32_<std::allocator<void> >, rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void> > > > rclcpp::detail::create_subscription<std_msgs::msg::Float32_<std::allocator<void> >, ZyGripperNode::ZyGripperNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >), std::allocator<void>, rclcpp::Subscription<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void>, std_msgs::msg::Float32_<std::allocator<void> >, std_msgs::msg::Float32_<std::allocator<void> >, rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void> > >, rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void> >, rclcpp::Node, rclcpp::Node, std_msgs::msg::Float32_<std::allocator<void> > >(rclcpp::Node&, rclcpp::Node&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::QoS const&, ZyGripperNode::ZyGripperNode()::'lambda'(std::shared_ptr<std_msgs::msg::Float32_<std::allocator<void> > >)&&, rclcpp::SubscriptionOptionsWithAllocator<std::allocator<void> > const&, rclcpp::message_memory_strategy::MessageMemoryStrategy<std_msgs::msg::Float32_<std::allocator<void> >, std::allocator<void> >::SharedPtr)+0x38>
   472ac:      	b	0x46f90 <ZyGripperNode::control_cycle()+0x380>
   472b0:      	b	0x47248 <ZyGripperNode::control_cycle()+0x638>
   472b4:      	mov	x19, x0
   472b8:      	str	x23, [sp, #2128]
   472bc:      	str	x24, [sp, #2136]
   472c0:      	bl	0x155f0 <$x+0xcf0>    ; __cxa_end_catch@CXXABI_1.3
   472c4:      	mov	x0, x19
   472c8:      	bl	0x156e0 <$x+0xde0>    ; _Unwind_Resume@GCC_3.0
   472cc:      	mov	x19, x0
   472d0:      	str	x23, [sp, #2128]
   472d4:      	str	x24, [sp, #2136]
   472d8:      	bl	0x155f0 <$x+0xcf0>    ; __cxa_end_catch@CXXABI_1.3
   472dc:      	mov	x0, x19
   472e0:      	bl	0x156e0 <$x+0xde0>    ; _Unwind_Resume@GCC_3.0
   472e4:      	nop
   472e8:      	nop
   472ec:      	nop
