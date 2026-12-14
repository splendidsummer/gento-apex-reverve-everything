
root/opt/kernelmind/apex_tool/install/lib/apex_can_bridge/apex_can_bridge_node:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000014b10 <main>:
   14b10:	stp    x29, x30, [sp, #-64]!
   14b14:	mov    x29, sp
   14b18:	stp    x19, x20, [sp, #16]
   14b1c:	stp    x21, x22, [sp, #32]
   14b20:	sub    sp, sp, #2160
   14b24:	str    xzr, [sp, #1024]
   14b28:	adrp   x2, 0x68000
   14b2c:	mov    w21, w0
   14b30:	add    x19, sp, #64
   14b34:	ldr    x2, [x2, #3864]	// GOT 0x68f18 -> __stack_chk_guard
   14b38:	mov    x22, x1
   14b3c:	mov    x8, x19
   14b40:	add    x20, sp, #1128
   14b44:	ldr    x0, [x2]
   14b48:	str    x0, [sp, #2152]
   14b4c:	mov    x0, #0
   14b50:	bl     0x13180 <rcutils_get_default_allocator@plt>
   14b54:	mov    x1, sp
   14b58:	mov    x0, x20
   14b5c:	ldp    q0, q1, [x19]
   14b60:	ldr    x2, [x19, #32]
   14b64:	str    x2, [x1, #32]
   14b68:	stp    q0, q1, [x1]
   14b6c:	bl     0x13570 <rclcpp::InitOptions::InitOptions(rcutils_allocator_s)@plt>
   14b70:	mov    x1, x22
   14b74:	mov    w0, w21
   14b78:	mov    x2, x20
   14b7c:	mov    w3, #0
   14b80:	bl     0x12f70 <rclcpp::init(int, char const* const*, rclcpp::InitOptions const&, rclcpp::SignalHandlerOptions)@plt>
   14b84:	mov    x0, x20
   14b88:	bl     0x130a0 <rclcpp::InitOptions::~InitOptions()@plt>
   14b8c:	mov    x0, #992
   14b90:	bl     0x131c0 <operator new(unsigned long)@plt>
   14b94:	movi   v0.2s, #1
   14b98:	mov    x19, x0
   14b9c:	mov    x21, x19
   14ba0:	adrp   x0, 0x66000
   14ba4:	add    x0, x0, #1560	// 0x66618 .data.rel.ro
   14ba8:	str    d0, [x19, #8]
   14bac:	str    x0, [x21], #16
   14bb0:	mov    x0, x21
   14bb4:	bl     0x407e0 <ApexCanBridgeNode::ApexCanBridgeNode()>
   14bb8:	ldr    x0, [x19, #32]
   14bbc:	cbz    x0, 0x14c64 <main+0x154>
   14bc0:	add    x1, x0, #8
   14bc4:	ldr    w1, [x1]
   14bc8:	cbz    w1, 0x14c64 <main+0x154>
   14bcc:	add    x22, sp, #48
   14bd0:	stp    x21, x19, [sp, #48]
   14bd4:	mov    x0, x22
   14bd8:	bl     0x131e0 <rclcpp::spin(std::shared_ptr<rclcpp::Node>)@plt>
   14bdc:	ldr    x0, [sp, #56]
   14be0:	cbz    x0, 0x14be8 <main+0xd8>
   14be4:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   14be8:	adrp   x1, 0x44000
   14bec:	mov    x0, x20
   14bf0:	add    x1, x1, #2088	// 0x44828 "user called rclcpp::shutdown()"
   14bf4:	stp    xzr, xzr, [sp, #48]
   14bf8:	bl     0x156e4 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   14bfc:	mov    x1, x20
   14c00:	mov    x0, x22
   14c04:	bl     0x138c0 <rclcpp::shutdown(std::shared_ptr<rclcpp::Context>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@plt>
   14c08:	ldr    x0, [sp, #1128]
   14c0c:	add    x1, sp, #1144
   14c10:	cmp    x0, x1
   14c14:	b.eq   0x14c24 <main+0x114>
   14c18:	ldr    x1, [sp, #1144]
   14c1c:	add    x1, x1, #1
   14c20:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   14c24:	ldr    x0, [sp, #56]
   14c28:	cbz    x0, 0x14c30 <main+0x120>
   14c2c:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   14c30:	mov    w0, #0
   14c34:	adrp   x1, 0x68000
   14c38:	ldr    x1, [x1, #3864]	// GOT 0x68f18 -> __stack_chk_guard
   14c3c:	ldr    x3, [sp, #2152]
   14c40:	ldr    x2, [x1]
   14c44:	subs   x3, x3, x2
   14c48:	mov    x2, #0
   14c4c:	b.ne   0x14ca8 <main+0x198>
   14c50:	add    sp, sp, #2160
   14c54:	ldp    x19, x20, [sp, #16]
   14c58:	ldp    x21, x22, [sp, #32]
   14c5c:	ldp    x29, x30, [sp], #64
   14c60:      	ret
   14c64:	adrp   x1, 0x68000
   14c68:	str    x21, [x19, #24]
   14c6c:	ldr    x1, [x1, #3960]	// GOT 0x68f78 -> __libc_single_threaded
   14c70:	ldrb   w1, [x1]
   14c74:	cbz    w1, 0x14c94 <main+0x184>
   14c78:	ldr    w1, [x19, #12]
   14c7c:	add    w1, w1, #1
   14c80:	str    w1, [x19, #12]
   14c84:	cbz    x0, 0x14c8c <main+0x17c>
   14c88:	bl     0x2e990 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_weak_release()>
   14c8c:	str    x19, [x19, #32]
   14c90:	b      0x14bcc <main+0xbc>
   14c94:	add    x1, x19, #12
   14c98:	mov    w0, #1
   14c9c:	bl     0x440d0 <__aarch64_ldadd4_acq_rel>
   14ca0:	ldr    x0, [x19, #32]
   14ca4:	b      0x14c84 <main+0x174>
   14ca8:	str    x23, [sp, #2208]
   14cac:	str    x24, [sp, #2216]
   14cb0:	bl     0x12c80 <__stack_chk_fail@plt>
   14cb4:	str    x23, [sp, #2208]
   14cb8:	str    x24, [sp, #2216]
   14cbc:	cmp    x1, #1
   14cc0:	b.ne   0x14e8c <main+0x37c>
   14cc4:	bl     0x12d50 <__cxa_begin_catch@plt>
   14cc8:	mov    x23, x0
   14ccc:	adrp   x1, 0x68000
   14cd0:	ldr    x1, [x1, #3856]	// GOT 0x68f10 -> g_rcutils_logging_initialized
   14cd4:	ldrb   w0, [x1]
   14cd8:	cbz    w0, 0x14eb8 <main+0x3a8>
   14cdc:	adrp   x24, 0x45000
   14ce0:	mov    x0, x20
   14ce4:	add    x1, x24, #1224	// 0x454c8 "apex_can_bridge_node"
   14ce8:	bl     0x156e4 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   14cec:	add    x22, sp, #48
   14cf0:	mov    x0, x20
   14cf4:	mov    x8, x22
   14cf8:	bl     0x12da0 <rclcpp::get_logger(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@plt>
   14cfc:	ldr    x0, [sp, #48]
   14d00:	cbnz   x0, 0x14f38 <main+0x428>
   14d04:	mov    w1, #50
   14d08:	bl     0x130d0 <rcutils_logging_logger_is_enabled_for@plt>
   14d0c:	and    w19, w0, #0xff
   14d10:	ldr    x0, [sp, #56]
   14d14:	cbz    x0, 0x14d1c <main+0x20c>
   14d18:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   14d1c:	ldr    x0, [sp, #1128]
   14d20:	add    x21, sp, #1144
   14d24:	cmp    x0, x21
   14d28:	b.eq   0x14d38 <main+0x228>
   14d2c:	ldr    x1, [sp, #1144]
   14d30:	add    x1, x1, #1
   14d34:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   14d38:	cbz    w19, 0x14da8 <main+0x298>
   14d3c:	add    x1, x24, #1224	// 0x454c8 "apex_can_bridge_node"
   14d40:	mov    x0, x20
   14d44:	bl     0x156e4 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   14d48:	mov    x8, x22
   14d4c:	mov    x0, x20
   14d50:	bl     0x12da0 <rclcpp::get_logger(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@plt>
   14d54:	ldr    x19, [sp, #48]
   14d58:	cbnz   x19, 0x14fcc <main+0x4bc>
   14d5c:	ldr    x1, [x23]
   14d60:	mov    x0, x23
   14d64:	ldr    x1, [x1, #16]
   14d68:	blr    x1
   14d6c:	mov    x4, x0
   14d70:	adrp   x1, 0x69000
   14d74:	add    x1, x1, #472	// 0x691d8 .data
   14d78:	add    x0, x1, #336
   14d7c:	adrp   x3, 0x45000
   14d80:	mov    x2, x19
   14d84:	add    x3, x3, #840	// 0x45348 "%s"
   14d88:	mov    w1, #50
   14d8c:	bl     0x13220 <rcutils_log@plt>
   14d90:	ldr    x0, [sp, #56]
   14d94:	cbz    x0, 0x14d9c <main+0x28c>
   14d98:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   14d9c:	ldr    x0, [sp, #1128]
   14da0:	cmp    x0, x21
   14da4:	b.ne   0x14fe8 <main+0x4d8>
   14da8:	adrp   x1, 0x44000
   14dac:	mov    x0, x20
   14db0:	add    x1, x1, #2088	// 0x44828 "user called rclcpp::shutdown()"
   14db4:	stp    xzr, xzr, [sp, #48]
   14db8:	bl     0x156e4 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   14dbc:	mov    x1, x20
   14dc0:	mov    x0, x22
   14dc4:	bl     0x138c0 <rclcpp::shutdown(std::shared_ptr<rclcpp::Context>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@plt>
   14dc8:	ldr    x0, [sp, #1128]
   14dcc:	cmp    x0, x21
   14dd0:	b.eq   0x14de0 <main+0x2d0>
   14dd4:	ldr    x1, [sp, #1144]
   14dd8:	add    x1, x1, #1
   14ddc:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   14de0:	ldr    x0, [sp, #56]
   14de4:	cbz    x0, 0x14dec <main+0x2dc>
   14de8:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   14dec:	bl     0x13670 <__cxa_end_catch@plt>
   14df0:	mov    w0, #1
   14df4:	ldr    x23, [sp, #2208]
   14df8:	ldr    x24, [sp, #2216]
   14dfc:	b      0x14c34 <main+0x124>
   14e00:	mov    x19, x0
   14e04:	mov    x0, x20
   14e08:	str    x23, [sp, #2208]
   14e0c:	str    x24, [sp, #2216]
   14e10:	bl     0x130a0 <rclcpp::InitOptions::~InitOptions()@plt>
   14e14:	mov    x0, x19
   14e18:	bl     0x13770 <_Unwind_Resume@plt>
   14e1c:	mov    x21, x0
   14e20:	mov    x22, x1
   14e24:	mov    x0, x19
   14e28:	mov    x1, #992
   14e2c:	str    x23, [sp, #2208]
   14e30:	str    x24, [sp, #2216]
   14e34:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   14e38:	mov    x0, x21
   14e3c:	mov    x1, x22
   14e40:	b      0x14cbc <main+0x1ac>
   14e44:	ldr    x2, [sp, #56]
   14e48:	str    x23, [sp, #2208]
   14e4c:	str    x24, [sp, #2216]
   14e50:	mov    x19, x0
   14e54:	mov    x21, x1
   14e58:	cbz    x2, 0x14e64 <main+0x354>
   14e5c:	mov    x0, x2
   14e60:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   14e64:	mov    x0, x19
   14e68:	mov    x1, x21
   14e6c:	b      0x14cbc <main+0x1ac>
   14e70:	mov    x19, x0
   14e74:	ldr    x0, [sp, #56]
   14e78:	str    x23, [sp, #2208]
   14e7c:	str    x24, [sp, #2216]
   14e80:	cbz    x0, 0x14e88 <main+0x378>
   14e84:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   14e88:	mov    x0, x19
   14e8c:	bl     0x13770 <_Unwind_Resume@plt>
   14e90:	ldr    x2, [sp, #1128]
   14e94:	add    x1, sp, #1144
   14e98:	mov    x19, x0
   14e9c:	cmp    x2, x1
   14ea0:	b.eq   0x14e74 <main+0x364>
   14ea4:	ldr    x1, [sp, #1144]
   14ea8:	mov    x0, x2
   14eac:	add    x1, x1, #1
   14eb0:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   14eb4:	b      0x14e74 <main+0x364>
   14eb8:	bl     0x12c30 <rcutils_logging_initialize@plt>
   14ebc:	cbz    w0, 0x14cdc <main+0x1cc>
   14ec0:	adrp   x19, 0x68000
   14ec4:	adrp   x0, 0x44000
   14ec8:	mov    x2, #117
   14ecc:	add    x0, x0, #2120	// 0x44848 "[rcutils|/src/Apex_Tools/native_ws/src/apex_can_bridge/src/apex_can_bridge_node.cpp:423] error initializing logging: "
   14ed0:	ldr    x3, [x19, #4048]	// GOT 0x68fd0 -> stderr
   14ed4:	mov    x1, #1
   14ed8:	ldr    x3, [x3]
   14edc:	bl     0x13760 <fwrite@plt>
   14ee0:	add    x21, sp, #104
   14ee4:	mov    x8, x21
   14ee8:	bl     0x12f00 <rcutils_get_error_string@plt>
   14eec:	mov    x8, x20
   14ef0:	bl     0x12f00 <rcutils_get_error_string@plt>
   14ef4:	mov    x0, x20
   14ef8:	bl     0x12c20 <strlen@plt>
   14efc:	ldr    x3, [x19, #4048]	// GOT 0x68fd0 -> stderr
   14f00:	mov    x2, x0
   14f04:	mov    x1, #1
   14f08:	mov    x0, x21
   14f0c:	ldr    x3, [x3]
   14f10:	bl     0x13760 <fwrite@plt>
   14f14:	ldr    x19, [x19, #4048]	// GOT 0x68fd0 -> stderr
   14f18:	adrp   x0, 0x44000
   14f1c:	mov    x2, #1
   14f20:	add    x0, x0, #1664	// 0x44680 "\n"
   14f24:	mov    x1, x2
   14f28:	ldr    x3, [x19]
   14f2c:	bl     0x13760 <fwrite@plt>
   14f30:	bl     0x131f0 <rcutils_reset_error@plt>
   14f34:	b      0x14cdc <main+0x1cc>
   14f38:	ldr    x0, [x0]
   14f3c:	b      0x14d04 <main+0x1f4>
   14f40:	mov    x19, x0
   14f44:	ldr    x0, [sp, #1128]
   14f48:	add    x1, sp, #1144
   14f4c:	cmp    x0, x1
   14f50:	b.eq   0x14f60 <main+0x450>
   14f54:	ldr    x1, [sp, #1144]
   14f58:	add    x1, x1, #1
   14f5c:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   14f60:	bl     0x13670 <__cxa_end_catch@plt>
   14f64:	mov    x0, x19
   14f68:	b      0x14e8c <main+0x37c>
   14f6c:	mov    x19, x0
   14f70:	bl     0x13670 <__cxa_end_catch@plt>
   14f74:	b      0x14f64 <main+0x454>
   14f78:	ldr    x1, [sp, #56]
   14f7c:	mov    x19, x0
   14f80:	cbz    x1, 0x14f44 <main+0x434>
   14f84:	mov    x0, x1
   14f88:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   14f8c:	b      0x14f44 <main+0x434>
   14f90:	ldr    x2, [sp, #1128]
   14f94:	mov    x19, x0
   14f98:	cmp    x2, x21
   14f9c:	b.eq   0x14fb0 <main+0x4a0>
   14fa0:	ldr    x1, [sp, #1144]
   14fa4:	mov    x0, x2
   14fa8:	add    x1, x1, #1
   14fac:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   14fb0:	ldr    x0, [sp, #56]
   14fb4:	cbz    x0, 0x14f60 <main+0x450>
   14fb8:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   14fbc:	bl     0x13670 <__cxa_end_catch@plt>
   14fc0:	b      0x14f64 <main+0x454>
   14fc4:	mov    x19, x0
   14fc8:	b      0x14fb0 <main+0x4a0>
   14fcc:	ldr    x19, [x19]
   14fd0:	b      0x14d5c <main+0x24c>
   14fd4:	mov    x19, x0
   14fd8:	ldr    x0, [sp, #1128]
   14fdc:	cmp    x0, x21
   14fe0:	b.ne   0x14f54 <main+0x444>
   14fe4:	b      0x14f60 <main+0x450>
   14fe8:	ldr    x1, [sp, #1144]
   14fec:	add    x1, x1, #1
   14ff0:	bl     0x13200 <operator delete(void*, unsigned long)@plt>
   14ff4:	b      0x14da8 <main+0x298>
   14ff8:	ldr    x1, [sp, #56]
   14ffc:	mov    x19, x0
   15000:	cbz    x1, 0x14fd8 <main+0x4c8>
   15004:	mov    x0, x1
   15008:	bl     0x25f60 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   1500c:	b      0x14fd8 <main+0x4c8>
