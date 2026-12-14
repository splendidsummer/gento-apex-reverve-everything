   20a80:      	stp	x29, x30, [sp, #-80]!
   20a84:      	mov	x29, sp
   20a88:      	stp	x19, x20, [sp, #16]
   20a8c:      	stp	x21, x22, [sp, #32]
   20a90:      	sub	sp, sp, #2192
   20a94:      	str	xzr, [sp, #1024]
   20a98:      	adrp	x2, 0xbe000 <main+0x290>
   20a9c:      	mov	w21, w0
   20aa0:      	add	x19, sp, #96
   20aa4:      	ldr	x2, [x2, #3856]
   20aa8:      	mov	x22, x1
   20aac:      	mov	x8, x19
   20ab0:      	add	x20, sp, #1160
   20ab4:      	ldr	x0, [x2]
   20ab8:      	str	x0, [sp, #2184]
   20abc:      	mov	x0, #0
   20ac0:      	bl	0x1d4b0 <$x+0x8d0>    ; rcutils_get_default_allocator
   20ac4:      	mov	x1, sp
   20ac8:      	mov	x0, x20
   20acc:      	ldp	q0, q1, [x19]
   20ad0:      	ldr	x2, [x19, #32]
   20ad4:      	str	x2, [x1, #32]
   20ad8:      	stp	q0, q1, [x1]
   20adc:      	bl	0x1d950 <$x+0xd70>    ; rclcpp::InitOptions::InitOptions(rcutils_allocator_s)
   20ae0:      	mov	x1, x22
   20ae4:      	mov	w0, w21
   20ae8:      	mov	x2, x20
   20aec:      	mov	w3, #0
   20af0:      	bl	0x1d210 <$x+0x630>    ; rclcpp::init(int, char const* const*, rclcpp::InitOptions const&, rclcpp::SignalHandlerOptions)
   20af4:      	mov	x0, x20
   20af8:      	add	x21, sp, #64
   20afc:      	bl	0x1d370 <$x+0x790>    ; rclcpp::InitOptions::~InitOptions()
   20b00:      	mov	x0, x21
   20b04:      	add	x1, sp, #56
   20b08:      	bl	0x82c70 <std::__shared_ptr<wujihand_driver::WujiHandDriverNode, (__gnu_cxx::_Lock_policy)2>::__shared_ptr<std::allocator<wujihand_driver::WujiHandDriverNode> >(std::_Sp_alloc_shared_tag<std::allocator<wujihand_driver::WujiHandDriverNode> >)>
   20b0c:      	ldr	q0, [sp, #64]
   20b10:      	mov	x1, v0.d[1]
   20b14:      	str	q0, [sp, #80]
   20b18:      	cbz	x1, 0x20b38 <main+0xb8>
   20b1c:      	adrp	x0, 0xbe000 <main+0x314>
   20b20:      	ldr	x0, [x0, #3960]
   20b24:      	ldrb	w0, [x0]
   20b28:      	cbz	w0, 0x20bdc <main+0x15c>
   20b2c:      	ldr	w0, [x1, #8]
   20b30:      	add	w0, w0, #1
   20b34:      	str	w0, [x1, #8]
   20b38:      	add	x19, sp, #80
   20b3c:      	mov	x0, x19
   20b40:      	bl	0x1d520 <$x+0x940>    ; rclcpp::spin(std::shared_ptr<rclcpp::Node>)
   20b44:      	ldr	x0, [sp, #88]
   20b48:      	cbz	x0, 0x20b50 <main+0xd0>
   20b4c:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   20b50:      	ldr	x0, [sp, #72]
   20b54:      	cbz	x0, 0x20b5c <main+0xdc>
   20b58:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   20b5c:      	adrp	x1, 0x90000 <main+0x29c>
   20b60:      	mov	x2, x21
   20b64:      	mov	x0, x20
   20b68:      	add	x1, x1, #1976    ; 0x907b8 "user called rclcpp::shutdown()"
   20b6c:      	stp	xzr, xzr, [sp, #80]
   20b70:      	bl	0x82ba0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&)>
   20b74:      	mov	x1, x20
   20b78:      	mov	x0, x19
   20b7c:      	bl	0x1dd70 <$x+0x1190>    ; rclcpp::shutdown(std::shared_ptr<rclcpp::Context>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)
   20b80:      	ldr	x0, [sp, #1160]
   20b84:      	add	x1, sp, #1176
   20b88:      	cmp	x0, x1
   20b8c:      	b.eq	0x20b9c <main+0x11c>
   20b90:      	ldr	x1, [sp, #1176]
   20b94:      	add	x1, x1, #1    ; 0x90001 "14default_deleteIS8_EEEE"
   20b98:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   20b9c:      	ldr	x0, [sp, #88]
   20ba0:      	cbz	x0, 0x20ba8 <main+0x128>
   20ba4:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   20ba8:      	mov	w0, #0
   20bac:      	adrp	x1, 0xbe000 <main+0x3a4>
   20bb0:      	ldr	x1, [x1, #3856]
   20bb4:      	ldr	x3, [sp, #2184]
   20bb8:      	ldr	x2, [x1]
   20bbc:      	subs	x3, x3, x2
   20bc0:      	mov	x2, #0
   20bc4:      	b.ne	0x20bec <main+0x16c>
   20bc8:      	add	sp, sp, #2192
   20bcc:      	ldp	x19, x20, [sp, #16]
   20bd0:      	ldp	x21, x22, [sp, #32]
   20bd4:      	ldp	x29, x30, [sp], #80
   20bd8:      	ret
   20bdc:      	add	x1, x1, #8    ; 0xbe008 .data.rel.ro
   20be0:      	mov	w0, #1
   20be4:      	bl	0x82e00 <__aarch64_ldadd4_acq_rel>
   20be8:      	b	0x20b38 <main+0xb8>
   20bec:      	str	x23, [sp, #2240]
   20bf0:      	str	x24, [sp, #2248]
   20bf4:      	str	x25, [sp, #2256]
   20bf8:      	bl	0x1ce20 <$x+0x240>    ; __stack_chk_fail@GLIBC_2.17
   20bfc:      	mov	x19, x0
   20c00:      	mov	x0, x20
   20c04:      	str	x23, [sp, #2240]
   20c08:      	str	x24, [sp, #2248]
   20c0c:      	str	x25, [sp, #2256]
   20c10:      	bl	0x1d370 <$x+0x790>    ; rclcpp::InitOptions::~InitOptions()
   20c14:      	mov	x0, x19
   20c18:      	bl	0x1dbe0 <$x+0x1000>    ; _Unwind_Resume@GCC_3.0
   20c1c:      	str	x23, [sp, #2240]
   20c20:      	str	x24, [sp, #2248]
   20c24:      	str	x25, [sp, #2256]
   20c28:      	cmp	x1, #1
   20c2c:      	b.ne	0x20df4 <main+0x374>
   20c30:      	bl	0x1cf10 <$x+0x330>    ; __cxa_begin_catch@CXXABI_1.3
   20c34:      	mov	x23, x0
   20c38:      	adrp	x1, 0xbe000 <main+0x430>
   20c3c:      	ldr	x1, [x1, #3840]
   20c40:      	ldrb	w0, [x1]
   20c44:      	cbz	w0, 0x20e00 <main+0x380>
   20c48:      	adrp	x25, 0x83000 <main+0x354>
   20c4c:      	mov	x2, x21
   20c50:      	add	x1, x25, #3584    ; 0x83e00 "wujihand_driver"
   20c54:      	mov	x0, x20
   20c58:      	bl	0x82ba0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&)>
   20c5c:      	add	x19, sp, #80
   20c60:      	mov	x0, x20
   20c64:      	mov	x8, x19
   20c68:      	bl	0x1cfa0 <$x+0x3c0>    ; rclcpp::get_logger(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)
   20c6c:      	ldr	x0, [sp, #80]
   20c70:      	cbnz	x0, 0x20e90 <main+0x410>
   20c74:      	mov	w1, #50
   20c78:      	bl	0x1d3c0 <$x+0x7e0>    ; rcutils_logging_logger_is_enabled_for
   20c7c:      	and	w24, w0, #0xff
   20c80:      	ldr	x0, [sp, #88]
   20c84:      	cbz	x0, 0x20c8c <main+0x20c>
   20c88:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   20c8c:      	ldr	x0, [sp, #1160]
   20c90:      	add	x22, sp, #1176
   20c94:      	cmp	x0, x22
   20c98:      	b.eq	0x20ca8 <main+0x228>
   20c9c:      	ldr	x1, [sp, #1176]
   20ca0:      	add	x1, x1, #1    ; 0xbe001 .data.rel.ro
   20ca4:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   20ca8:      	cbz	w24, 0x20d18 <main+0x298>
   20cac:      	add	x1, x25, #3584    ; 0x83e00 "wujihand_driver"
   20cb0:      	mov	x2, x21
   20cb4:      	mov	x0, x20
   20cb8:      	bl	0x82ba0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&)>
   20cbc:      	mov	x8, x19
   20cc0:      	mov	x0, x20
   20cc4:      	bl	0x1cfa0 <$x+0x3c0>    ; rclcpp::get_logger(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)
   20cc8:      	ldr	x24, [sp, #80]
   20ccc:      	cbnz	x24, 0x20ed8 <main+0x458>
   20cd0:      	ldr	x1, [x23]
   20cd4:      	mov	x0, x23
   20cd8:      	ldr	x1, [x1, #16]
   20cdc:      	blr	x1
   20ce0:      	mov	x4, x0
   20ce4:      	adrp	x3, 0x90000 <main+0x424>
   20ce8:      	adrp	x0, 0xbf000 <init_have_lse_atomics+0x4>
   20cec:      	mov	x2, x24
   20cf0:      	add	x3, x3, #2112    ; 0x90840 "Exception: %s"
   20cf4:      	add	x0, x0, #1216    ; 0xbf4c0 .data
   20cf8:      	mov	w1, #50
   20cfc:      	bl	0x1d550 <$x+0x970>    ; rcutils_log
   20d00:      	ldr	x0, [sp, #88]
   20d04:      	cbz	x0, 0x20d0c <main+0x28c>
   20d08:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   20d0c:      	ldr	x0, [sp, #1160]
   20d10:      	cmp	x0, x22
   20d14:      	b.ne	0x20f30 <main+0x4b0>
   20d18:      	adrp	x1, 0x90000 <main+0x458>
   20d1c:      	mov	x2, x21
   20d20:      	mov	x0, x20
   20d24:      	add	x1, x1, #1976    ; 0x907b8 "user called rclcpp::shutdown()"
   20d28:      	stp	xzr, xzr, [sp, #80]
   20d2c:      	bl	0x82ba0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&)>
   20d30:      	mov	x1, x20
   20d34:      	mov	x0, x19
   20d38:      	bl	0x1dd70 <$x+0x1190>    ; rclcpp::shutdown(std::shared_ptr<rclcpp::Context>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)
   20d3c:      	ldr	x0, [sp, #1160]
   20d40:      	cmp	x0, x22
   20d44:      	b.eq	0x20d54 <main+0x2d4>
   20d48:      	ldr	x1, [sp, #1176]
   20d4c:      	add	x1, x1, #1    ; 0x90001 "14default_deleteIS8_EEEE"
   20d50:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   20d54:      	ldr	x0, [sp, #88]
   20d58:      	cbz	x0, 0x20d60 <main+0x2e0>
   20d5c:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   20d60:      	bl	0x1da80 <$x+0xea0>    ; __cxa_end_catch@CXXABI_1.3
   20d64:      	mov	w0, #1
   20d68:      	ldr	x23, [sp, #2240]
   20d6c:      	ldr	x24, [sp, #2248]
   20d70:      	ldr	x25, [sp, #2256]
   20d74:      	b	0x20bac <main+0x12c>
   20d78:      	ldr	x2, [sp, #88]
   20d7c:      	str	x23, [sp, #2240]
   20d80:      	str	x24, [sp, #2248]
   20d84:      	mov	x19, x0
   20d88:      	str	x25, [sp, #2256]
   20d8c:      	mov	x22, x1
   20d90:      	cbz	x2, 0x20d9c <main+0x31c>
   20d94:      	mov	x0, x2
   20d98:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   20d9c:      	ldr	x0, [sp, #72]
   20da0:      	cbz	x0, 0x20da8 <main+0x328>
   20da4:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   20da8:      	mov	x0, x19
   20dac:      	mov	x1, x22
   20db0:      	b	0x20c28 <main+0x1a8>
   20db4:      	ldr	x2, [sp, #1160]
   20db8:      	add	x1, sp, #1176
   20dbc:      	mov	x19, x0
   20dc0:      	cmp	x2, x1
   20dc4:      	b.eq	0x20dd8 <main+0x358>
   20dc8:      	ldr	x1, [sp, #1176]
   20dcc:      	mov	x0, x2
   20dd0:      	add	x1, x1, #1    ; 0x90001 "14default_deleteIS8_EEEE"
   20dd4:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   20dd8:      	ldr	x0, [sp, #88]
   20ddc:      	str	x23, [sp, #2240]
   20de0:      	str	x24, [sp, #2248]
   20de4:      	str	x25, [sp, #2256]
   20de8:      	cbz	x0, 0x20df0 <main+0x370>
   20dec:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   20df0:      	mov	x0, x19
   20df4:      	bl	0x1dbe0 <$x+0x1000>    ; _Unwind_Resume@GCC_3.0
   20df8:      	mov	x19, x0
   20dfc:      	b	0x20dd8 <main+0x358>
   20e00:      	bl	0x1cdc0 <$x+0x1e0>    ; rcutils_logging_initialize
   20e04:      	cbz	w0, 0x20c48 <main+0x1c8>
   20e08:      	adrp	x19, 0xbe000 <__do_global_dtors_aux>
   20e0c:      	adrp	x0, 0x90000 <_start+0xc>
   20e10:      	mov	x2, #100
   20e14:      	add	x0, x0, #2008    ; 0x907d8 "[rcutils|/src/Apex_Tools/native_ws/src/wujihand_driver/src/main.cpp:24] error initializing logging: "
   20e18:      	ldr	x3, [x19, #4048]
   20e1c:      	mov	x1, #1
   20e20:      	ldr	x3, [x3]
   20e24:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   20e28:      	add	x22, sp, #136
   20e2c:      	mov	x8, x22
   20e30:      	bl	0x1d1b0 <$x+0x5d0>    ; rcutils_get_error_string
   20e34:      	mov	x8, x20
   20e38:      	bl	0x1d1b0 <$x+0x5d0>    ; rcutils_get_error_string
   20e3c:      	mov	x0, x20
   20e40:      	bl	0x1cda0 <$x+0x1c0>    ; strlen@GLIBC_2.17
   20e44:      	ldr	x3, [x19, #4048]
   20e48:      	mov	x2, x0
   20e4c:      	mov	x1, #1
   20e50:      	mov	x0, x22
   20e54:      	ldr	x3, [x3]
   20e58:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   20e5c:      	ldr	x19, [x19, #4048]
   20e60:      	adrp	x0, 0x84000 <_start+0x30>
   20e64:      	mov	x2, #1
   20e68:      	add	x0, x0, #992    ; 0x843e0 .rodata
   20e6c:      	mov	x1, x2
   20e70:      	ldr	x3, [x19]
   20e74:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   20e78:      	bl	0x1d530 <$x+0x950>    ; rcutils_reset_error
   20e7c:      	b	0x20c48 <main+0x1c8>
   20e80:      	mov	x19, x0
   20e84:      	bl	0x1da80 <$x+0xea0>    ; __cxa_end_catch@CXXABI_1.3
   20e88:      	mov	x0, x19
   20e8c:      	b	0x20df4 <main+0x374>
   20e90:      	ldr	x0, [x0]
   20e94:      	b	0x20c74 <main+0x1f4>
   20e98:      	mov	x19, x0
   20e9c:      	ldr	x0, [sp, #1160]
   20ea0:      	add	x1, sp, #1176
   20ea4:      	cmp	x0, x1
   20ea8:      	b.eq	0x20e84 <main+0x404>
   20eac:      	ldr	x1, [sp, #1176]
   20eb0:      	add	x1, x1, #1    ; 0x90001 "14default_deleteIS8_EEEE"
   20eb4:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   20eb8:      	bl	0x1da80 <$x+0xea0>    ; __cxa_end_catch@CXXABI_1.3
   20ebc:      	b	0x20e88 <main+0x408>
   20ec0:      	ldr	x1, [sp, #88]
   20ec4:      	mov	x19, x0
   20ec8:      	cbz	x1, 0x20e9c <main+0x41c>
   20ecc:      	mov	x0, x1
   20ed0:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   20ed4:      	b	0x20e9c <main+0x41c>
   20ed8:      	ldr	x24, [x24]
   20edc:      	b	0x20cd0 <main+0x250>
   20ee0:      	ldr	x2, [sp, #1160]
   20ee4:      	mov	x19, x0
   20ee8:      	cmp	x2, x22
   20eec:      	b.eq	0x20f00 <main+0x480>
   20ef0:      	ldr	x1, [sp, #1176]
   20ef4:      	mov	x0, x2
   20ef8:      	add	x1, x1, #1    ; 0x90001 "14default_deleteIS8_EEEE"
   20efc:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   20f00:      	ldr	x0, [sp, #88]
   20f04:      	cbz	x0, 0x20e84 <main+0x404>
   20f08:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   20f0c:      	bl	0x1da80 <$x+0xea0>    ; __cxa_end_catch@CXXABI_1.3
   20f10:      	b	0x20e88 <main+0x408>
   20f14:      	mov	x19, x0
   20f18:      	b	0x20f00 <main+0x480>
   20f1c:      	mov	x19, x0
   20f20:      	ldr	x0, [sp, #1160]
   20f24:      	cmp	x0, x22
   20f28:      	b.ne	0x20eac <main+0x42c>
   20f2c:      	b	0x20e84 <main+0x404>
   20f30:      	ldr	x1, [sp, #1176]
   20f34:      	add	x1, x1, #1    ; 0x90001 "14default_deleteIS8_EEEE"
   20f38:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   20f3c:      	b	0x20d18 <main+0x298>
   20f40:      	ldr	x1, [sp, #88]
   20f44:      	mov	x19, x0
   20f48:      	cbz	x1, 0x20f20 <main+0x4a0>
   20f4c:      	mov	x0, x1
   20f50:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   20f54:      	b	0x20f20 <main+0x4a0>
   20f58:      	nop
   20f5c:      	nop

0000000000020f60 <init_have_lse_atomics>:
   20f60:      	stp	x29, x30, [sp, #-16]!
