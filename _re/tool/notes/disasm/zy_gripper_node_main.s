
zy_gripper_node:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000016860 <main>:
   16860:      	stp	x29, x30, [sp, #-64]!
   16864:      	mov	x29, sp
   16868:      	stp	x19, x20, [sp, #16]
   1686c:      	stp	x21, x22, [sp, #32]
   16870:      	sub	sp, sp, #2160
   16874:      	str	xzr, [sp, #1024]
   16878:      	adrp	x2, 0x76000 <main+0x198>
   1687c:      	mov	w21, w0
   16880:      	add	x19, sp, #64
   16884:      	ldr	x2, [x2, #3864]
   16888:      	mov	x22, x1
   1688c:      	mov	x8, x19
   16890:      	add	x20, sp, #1128
   16894:      	ldr	x0, [x2]
   16898:      	str	x0, [sp, #2152]
   1689c:      	mov	x0, #0
   168a0:      	bl	0x150b0 <$x+0x7b0>    ; rcutils_get_default_allocator
   168a4:      	mov	x1, sp
   168a8:      	mov	x0, x20
   168ac:      	ldp	q0, q1, [x19]
   168b0:      	ldr	x2, [x19, #32]
   168b4:      	str	x2, [x1, #32]
   168b8:      	stp	q0, q1, [x1]
   168bc:      	bl	0x154c0 <$x+0xbc0>    ; rclcpp::InitOptions::InitOptions(rcutils_allocator_s)
   168c0:      	mov	x1, x22
   168c4:      	mov	w0, w21
   168c8:      	mov	x2, x20
   168cc:      	mov	w3, #0
   168d0:      	bl	0x14e70 <$x+0x570>    ; rclcpp::init(int, char const* const*, rclcpp::InitOptions const&, rclcpp::SignalHandlerOptions)
   168d4:      	mov	x0, x20
   168d8:      	bl	0x14fb0 <$x+0x6b0>    ; rclcpp::InitOptions::~InitOptions()
   168dc:      	mov	x0, #1256
   168e0:      	bl	0x150f0 <$x+0x7f0>    ; operator new(unsigned long)@GLIBCXX_3.4
   168e4:      	movi	v0.2s, #1
   168e8:      	mov	x19, x0
   168ec:      	mov	x21, x19
   168f0:      	adrp	x0, 0x73000 <main+0x204>
   168f4:      	add	x0, x0, #4016    ; 0x73fb0 .data.rel.ro
   168f8:      	str	d0, [x19, #8]
   168fc:      	str	x0, [x21], #16
   16900:      	mov	x0, x21
   16904:      	bl	0x49350 <ZyGripperNode::ZyGripperNode()>
   16908:      	ldr	x0, [x19, #32]
   1690c:      	cbz	x0, 0x169b4 <main+0x154>
   16910:      	add	x1, x0, #8
   16914:      	ldr	w1, [x1]
   16918:      	cbz	w1, 0x169b4 <main+0x154>
   1691c:      	add	x22, sp, #48
   16920:      	stp	x21, x19, [sp, #48]
   16924:      	mov	x0, x22
   16928:      	bl	0x15110 <$x+0x810>    ; rclcpp::spin(std::shared_ptr<rclcpp::Node>)
   1692c:      	ldr	x0, [sp, #56]
   16930:      	cbz	x0, 0x16938 <main+0xd8>
   16934:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   16938:      	adrp	x1, 0x4e000 <main+0x1b8>
   1693c:      	mov	x0, x20
   16940:      	add	x1, x1, #1992    ; 0x4e7c8 "user called rclcpp::shutdown()"
   16944:      	stp	xzr, xzr, [sp, #48]
   16948:      	bl	0x16fd0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   1694c:      	mov	x1, x20
   16950:      	mov	x0, x22
   16954:      	bl	0x15850 <$x+0xf50>    ; rclcpp::shutdown(std::shared_ptr<rclcpp::Context>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)
   16958:      	ldr	x0, [sp, #1128]
   1695c:      	add	x1, sp, #1144
   16960:      	cmp	x0, x1
   16964:      	b.eq	0x16974 <main+0x114>
   16968:      	ldr	x1, [sp, #1144]
   1696c:      	add	x1, x1, #1
   16970:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   16974:      	ldr	x0, [sp, #56]
   16978:      	cbz	x0, 0x16980 <main+0x120>
   1697c:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   16980:      	mov	w0, #0
   16984:      	adrp	x1, 0x76000 <main+0x2a4>
   16988:      	ldr	x1, [x1, #3864]
   1698c:      	ldr	x3, [sp, #2152]
   16990:      	ldr	x2, [x1]
   16994:      	subs	x3, x3, x2
   16998:      	mov	x2, #0
   1699c:      	b.ne	0x169f8 <main+0x198>
   169a0:      	add	sp, sp, #2160
   169a4:      	ldp	x19, x20, [sp, #16]
   169a8:      	ldp	x21, x22, [sp, #32]
   169ac:      	ldp	x29, x30, [sp], #64
   169b0:      	ret
   169b4:      	adrp	x1, 0x76000 <main+0x2d4>
   169b8:      	str	x21, [x19, #24]
   169bc:      	ldr	x1, [x1, #3960]
   169c0:      	ldrb	w1, [x1]
   169c4:      	cbz	w1, 0x169e4 <main+0x184>
   169c8:      	ldr	w1, [x19, #12]
   169cc:      	add	w1, w1, #1
   169d0:      	str	w1, [x19, #12]
   169d4:      	cbz	x0, 0x169dc <main+0x17c>
   169d8:      	bl	0x339a0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_weak_release()>
   169dc:      	str	x19, [x19, #32]
   169e0:      	b	0x1691c <main+0xbc>
   169e4:      	add	x1, x19, #12
   169e8:      	mov	w0, #1
   169ec:      	bl	0x4e360 <__aarch64_ldadd4_acq_rel>
   169f0:      	ldr	x0, [x19, #32]
   169f4:      	b	0x169d4 <main+0x174>
   169f8:      	str	x23, [sp, #2208]
   169fc:      	str	x24, [sp, #2216]
   16a00:      	bl	0x14b20 <$x+0x220>    ; __stack_chk_fail@GLIBC_2.17
   16a04:      	str	x23, [sp, #2208]
   16a08:      	str	x24, [sp, #2216]
   16a0c:      	cmp	x1, #1
   16a10:      	b.ne	0x16bd8 <main+0x378>
   16a14:      	bl	0x14bf0 <$x+0x2f0>    ; __cxa_begin_catch@CXXABI_1.3
   16a18:      	mov	x23, x0
   16a1c:      	adrp	x1, 0x76000 <main+0x33c>
   16a20:      	ldr	x1, [x1, #3856]
   16a24:      	ldrb	w0, [x1]
   16a28:      	cbz	w0, 0x16c04 <main+0x3a4>
   16a2c:      	adrp	x24, 0x4f000 <main+0x2b0>
   16a30:      	mov	x0, x20
   16a34:      	add	x1, x24, #2352    ; 0x4f930 "omni_gripper_motor_node"
   16a38:      	bl	0x16fd0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   16a3c:      	add	x22, sp, #48
   16a40:      	mov	x0, x20
   16a44:      	mov	x8, x22
   16a48:      	bl	0x14c50 <$x+0x350>    ; rclcpp::get_logger(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)
   16a4c:      	ldr	x0, [sp, #48]
   16a50:      	cbnz	x0, 0x16c84 <main+0x424>
   16a54:      	mov	w1, #50
   16a58:      	bl	0x14ff0 <$x+0x6f0>    ; rcutils_logging_logger_is_enabled_for
   16a5c:      	and	w19, w0, #0xff
   16a60:      	ldr	x0, [sp, #56]
   16a64:      	cbz	x0, 0x16a6c <main+0x20c>
   16a68:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   16a6c:      	ldr	x0, [sp, #1128]
   16a70:      	add	x21, sp, #1144
   16a74:      	cmp	x0, x21
   16a78:      	b.eq	0x16a88 <main+0x228>
   16a7c:      	ldr	x1, [sp, #1144]
   16a80:      	add	x1, x1, #1    ; 0x76001 .data.rel.ro
   16a84:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   16a88:      	cbz	w19, 0x16af4 <main+0x294>
   16a8c:      	add	x1, x24, #2352    ; 0x4f930 "omni_gripper_motor_node"
   16a90:      	mov	x0, x20
   16a94:      	bl	0x16fd0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   16a98:      	mov	x8, x22
   16a9c:      	mov	x0, x20
   16aa0:      	bl	0x14c50 <$x+0x350>    ; rclcpp::get_logger(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)
   16aa4:      	ldr	x19, [sp, #48]
   16aa8:      	cbnz	x19, 0x16d18 <main+0x4b8>
   16aac:      	ldr	x1, [x23]
   16ab0:      	mov	x0, x23
   16ab4:      	ldr	x1, [x1, #16]
   16ab8:      	blr	x1
   16abc:      	mov	x4, x0
   16ac0:      	adrp	x3, 0x4e000 <main+0x340>
   16ac4:      	adrp	x0, 0x77000 <main+0x3e8>
   16ac8:      	mov	x2, x19
   16acc:      	add	x3, x3, #3296    ; 0x4ece0 "%s"
   16ad0:      	add	x0, x0, #792    ; 0x77318 .data
   16ad4:      	mov	w1, #50
   16ad8:      	bl	0x15150 <$x+0x850>    ; rcutils_log
   16adc:      	ldr	x0, [sp, #56]
   16ae0:      	cbz	x0, 0x16ae8 <main+0x288>
   16ae4:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   16ae8:      	ldr	x0, [sp, #1128]
   16aec:      	cmp	x0, x21
   16af0:      	b.ne	0x16d34 <main+0x4d4>
   16af4:      	adrp	x1, 0x4e000 <main+0x374>
   16af8:      	mov	x0, x20
   16afc:      	add	x1, x1, #1992    ; 0x4e7c8 "user called rclcpp::shutdown()"
   16b00:      	stp	xzr, xzr, [sp, #48]
   16b04:      	bl	0x16fd0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   16b08:      	mov	x1, x20
   16b0c:      	mov	x0, x22
   16b10:      	bl	0x15850 <$x+0xf50>    ; rclcpp::shutdown(std::shared_ptr<rclcpp::Context>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)
   16b14:      	ldr	x0, [sp, #1128]
   16b18:      	cmp	x0, x21
   16b1c:      	b.eq	0x16b2c <main+0x2cc>
   16b20:      	ldr	x1, [sp, #1144]
   16b24:      	add	x1, x1, #1
   16b28:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   16b2c:      	ldr	x0, [sp, #56]
   16b30:      	cbz	x0, 0x16b38 <main+0x2d8>
   16b34:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   16b38:      	bl	0x155f0 <$x+0xcf0>    ; __cxa_end_catch@CXXABI_1.3
   16b3c:      	mov	w0, #1
   16b40:      	ldr	x23, [sp, #2208]
   16b44:      	ldr	x24, [sp, #2216]
   16b48:      	b	0x16984 <main+0x124>
   16b4c:      	mov	x19, x0
   16b50:      	mov	x0, x20
   16b54:      	str	x23, [sp, #2208]
   16b58:      	str	x24, [sp, #2216]
   16b5c:      	bl	0x14fb0 <$x+0x6b0>    ; rclcpp::InitOptions::~InitOptions()
   16b60:      	mov	x0, x19
   16b64:      	bl	0x156e0 <$x+0xde0>    ; _Unwind_Resume@GCC_3.0
   16b68:      	mov	x21, x0
   16b6c:      	mov	x22, x1
   16b70:      	mov	x0, x19
   16b74:      	mov	x1, #1256
   16b78:      	str	x23, [sp, #2208]
   16b7c:      	str	x24, [sp, #2216]
   16b80:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   16b84:      	mov	x0, x21
   16b88:      	mov	x1, x22
   16b8c:      	b	0x16a0c <main+0x1ac>
   16b90:      	ldr	x2, [sp, #56]
   16b94:      	str	x23, [sp, #2208]
   16b98:      	str	x24, [sp, #2216]
   16b9c:      	mov	x19, x0
   16ba0:      	mov	x21, x1
   16ba4:      	cbz	x2, 0x16bb0 <main+0x350>
   16ba8:      	mov	x0, x2
   16bac:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   16bb0:      	mov	x0, x19
   16bb4:      	mov	x1, x21
   16bb8:      	b	0x16a0c <main+0x1ac>
   16bbc:      	mov	x19, x0
   16bc0:      	ldr	x0, [sp, #56]
   16bc4:      	str	x23, [sp, #2208]
   16bc8:      	str	x24, [sp, #2216]
   16bcc:      	cbz	x0, 0x16bd4 <main+0x374>
   16bd0:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   16bd4:      	mov	x0, x19
   16bd8:      	bl	0x156e0 <$x+0xde0>    ; _Unwind_Resume@GCC_3.0
   16bdc:      	ldr	x2, [sp, #1128]
   16be0:      	add	x1, sp, #1144
   16be4:      	mov	x19, x0
   16be8:      	cmp	x2, x1
   16bec:      	b.eq	0x16bc0 <main+0x360>
   16bf0:      	ldr	x1, [sp, #1144]
   16bf4:      	mov	x0, x2
   16bf8:      	add	x1, x1, #1
   16bfc:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   16c00:      	b	0x16bc0 <main+0x360>
   16c04:      	bl	0x14ad0 <$x+0x1d0>    ; rcutils_logging_initialize
   16c08:      	cbz	w0, 0x16a2c <main+0x1cc>
   16c0c:      	adrp	x19, 0x76000 <init_have_lse_atomics+0x2c>
   16c10:      	adrp	x0, 0x4e000 <main+0x490>
   16c14:      	mov	x2, #105
   16c18:      	add	x0, x0, #2024    ; 0x4e7e8 "[rcutils|/usr/src/gento-apex-tool/zy_gripper_py/src/zy_gripper_node.cpp:326] error initializing logging: "
   16c1c:      	ldr	x3, [x19, #4048]
   16c20:      	mov	x1, #1
   16c24:      	ldr	x3, [x3]
   16c28:      	bl	0x156d0 <$x+0xdd0>    ; fwrite@GLIBC_2.17
   16c2c:      	add	x21, sp, #104
   16c30:      	mov	x8, x21
   16c34:      	bl	0x14e00 <$x+0x500>    ; rcutils_get_error_string
   16c38:      	mov	x8, x20
   16c3c:      	bl	0x14e00 <$x+0x500>    ; rcutils_get_error_string
   16c40:      	mov	x0, x20
   16c44:      	bl	0x14ac0 <$x+0x1c0>    ; strlen@GLIBC_2.17
   16c48:      	ldr	x3, [x19, #4048]
   16c4c:      	mov	x2, x0
   16c50:      	mov	x1, #1
   16c54:      	mov	x0, x21
   16c58:      	ldr	x3, [x3]
   16c5c:      	bl	0x156d0 <$x+0xdd0>    ; fwrite@GLIBC_2.17
   16c60:      	ldr	x19, [x19, #4048]
   16c64:      	adrp	x0, 0x4f000 <main+0x4e8>
   16c68:      	mov	x2, #1
   16c6c:      	add	x0, x0, #1552    ; 0x4f610 .rodata
   16c70:      	mov	x1, x2
   16c74:      	ldr	x3, [x19]
   16c78:      	bl	0x156d0 <$x+0xdd0>    ; fwrite@GLIBC_2.17
   16c7c:      	bl	0x15120 <$x+0x820>    ; rcutils_reset_error
   16c80:      	b	0x16a2c <main+0x1cc>
   16c84:      	ldr	x0, [x0]
   16c88:      	b	0x16a54 <main+0x1f4>
   16c8c:      	mov	x19, x0
   16c90:      	ldr	x0, [sp, #1128]
   16c94:      	add	x1, sp, #1144
   16c98:      	cmp	x0, x1
   16c9c:      	b.eq	0x16cac <main+0x44c>
   16ca0:      	ldr	x1, [sp, #1144]
   16ca4:      	add	x1, x1, #1
   16ca8:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   16cac:      	bl	0x155f0 <$x+0xcf0>    ; __cxa_end_catch@CXXABI_1.3
   16cb0:      	mov	x0, x19
   16cb4:      	b	0x16bd8 <main+0x378>
   16cb8:      	mov	x19, x0
   16cbc:      	bl	0x155f0 <$x+0xcf0>    ; __cxa_end_catch@CXXABI_1.3
   16cc0:      	b	0x16cb0 <main+0x450>
   16cc4:      	ldr	x1, [sp, #56]
   16cc8:      	mov	x19, x0
   16ccc:      	cbz	x1, 0x16c90 <main+0x430>
   16cd0:      	mov	x0, x1
   16cd4:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   16cd8:      	b	0x16c90 <main+0x430>
   16cdc:      	ldr	x2, [sp, #1128]
   16ce0:      	mov	x19, x0
   16ce4:      	cmp	x2, x21
   16ce8:      	b.eq	0x16cfc <main+0x49c>
   16cec:      	ldr	x1, [sp, #1144]
   16cf0:      	mov	x0, x2
   16cf4:      	add	x1, x1, #1
   16cf8:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   16cfc:      	ldr	x0, [sp, #56]
   16d00:      	cbz	x0, 0x16cac <main+0x44c>
   16d04:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   16d08:      	bl	0x155f0 <$x+0xcf0>    ; __cxa_end_catch@CXXABI_1.3
   16d0c:      	b	0x16cb0 <main+0x450>
   16d10:      	mov	x19, x0
   16d14:      	b	0x16cfc <main+0x49c>
   16d18:      	ldr	x19, [x19]
   16d1c:      	b	0x16aac <main+0x24c>
   16d20:      	mov	x19, x0
   16d24:      	ldr	x0, [sp, #1128]
   16d28:      	cmp	x0, x21
   16d2c:      	b.ne	0x16ca0 <main+0x440>
   16d30:      	b	0x16cac <main+0x44c>
   16d34:      	ldr	x1, [sp, #1144]
   16d38:      	add	x1, x1, #1
   16d3c:      	bl	0x15130 <$x+0x830>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   16d40:      	b	0x16af4 <main+0x294>
   16d44:      	ldr	x1, [sp, #56]
   16d48:      	mov	x19, x0
   16d4c:      	cbz	x1, 0x16d24 <main+0x4c4>
   16d50:      	mov	x0, x1
   16d54:      	bl	0x2a830 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   16d58:      	b	0x16d24 <main+0x4c4>
