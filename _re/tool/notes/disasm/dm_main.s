
root/opt/kernelmind/apex_tool/install/lib/dm_gripper_py/dm_motor_test:	file format elf64-littleaarch64

Disassembly of section .text:

00000000000168a0 <main>:
   168a0:	stp    x29, x30, [sp, #-64]!
   168a4:	mov    x29, sp
   168a8:	stp    x19, x20, [sp, #16]
   168ac:	stp    x21, x22, [sp, #32]
   168b0:	sub    sp, sp, #2160
   168b4:	str    xzr, [sp, #1024]
   168b8:	adrp   x2, 0x78000
   168bc:	mov    w21, w0
   168c0:	add    x19, sp, #64
   168c4:	ldr    x2, [x2, #3864]	// GOT 0x78f18 -> __stack_chk_guard
   168c8:	mov    x22, x1
   168cc:	mov    x8, x19
   168d0:	add    x20, sp, #1128
   168d4:	ldr    x0, [x2]
   168d8:	str    x0, [sp, #2152]
   168dc:	mov    x0, #0
   168e0:	bl     0x150e0 <rcutils_get_default_allocator@plt>
   168e4:	mov    x1, sp
   168e8:	mov    x0, x20
   168ec:	ldp    q0, q1, [x19]
   168f0:	ldr    x2, [x19, #32]
   168f4:	str    x2, [x1, #32]
   168f8:	stp    q0, q1, [x1]
   168fc:	bl     0x154f0 <rclcpp::InitOptions::InitOptions(rcutils_allocator_s)@plt>
   16900:	mov    x1, x22
   16904:	mov    w0, w21
   16908:	mov    x2, x20
   1690c:	mov    w3, #0
   16910:	bl     0x14ea0 <rclcpp::init(int, char const* const*, rclcpp::InitOptions const&, rclcpp::SignalHandlerOptions)@plt>
   16914:	mov    x0, x20
   16918:	bl     0x14fe0 <rclcpp::InitOptions::~InitOptions()@plt>
   1691c:	mov    x0, #1216
   16920:	bl     0x15120 <operator new(unsigned long)@plt>
   16924:	movi   v0.2s, #1
   16928:	mov    x19, x0
   1692c:	mov    x21, x19
   16930:	adrp   x0, 0x75000
   16934:	add    x0, x0, #4016	// 0x75fb0 .data.rel.ro
   16938:	str    d0, [x19, #8]
   1693c:	str    x0, [x21], #16
   16940:	mov    x0, x21
   16944:	bl     0x4b0e0 <DmGripperNode::DmGripperNode()>
   16948:	ldr    x0, [x19, #32]
   1694c:	cbz    x0, 0x169f4 <main+0x154>
   16950:	add    x1, x0, #8
   16954:	ldr    w1, [x1]
   16958:	cbz    w1, 0x169f4 <main+0x154>
   1695c:	add    x22, sp, #48
   16960:	stp    x21, x19, [sp, #48]
   16964:	mov    x0, x22
   16968:	bl     0x15140 <rclcpp::spin(std::shared_ptr<rclcpp::Node>)@plt>
   1696c:	ldr    x0, [sp, #56]
   16970:	cbz    x0, 0x16978 <main+0xd8>
   16974:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   16978:	adrp   x1, 0x50000
   1697c:	mov    x0, x20
   16980:	add    x1, x1, #208	// 0x500d0 "user called rclcpp::shutdown()"
   16984:	stp    xzr, xzr, [sp, #48]
   16988:	bl     0x17010 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   1698c:	mov    x1, x20
   16990:	mov    x0, x22
   16994:	bl     0x15880 <rclcpp::shutdown(std::shared_ptr<rclcpp::Context>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@plt>
   16998:	ldr    x0, [sp, #1128]
   1699c:	add    x1, sp, #1144
   169a0:	cmp    x0, x1
   169a4:	b.eq   0x169b4 <main+0x114>
   169a8:	ldr    x1, [sp, #1144]
   169ac:	add    x1, x1, #1
   169b0:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   169b4:	ldr    x0, [sp, #56]
   169b8:	cbz    x0, 0x169c0 <main+0x120>
   169bc:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   169c0:	mov    w0, #0
   169c4:	adrp   x1, 0x78000
   169c8:	ldr    x1, [x1, #3864]	// GOT 0x78f18 -> __stack_chk_guard
   169cc:	ldr    x3, [sp, #2152]
   169d0:	ldr    x2, [x1]
   169d4:	subs   x3, x3, x2
   169d8:	mov    x2, #0
   169dc:	b.ne   0x16a38 <main+0x198>
   169e0:	add    sp, sp, #2160
   169e4:	ldp    x19, x20, [sp, #16]
   169e8:	ldp    x21, x22, [sp, #32]
   169ec:	ldp    x29, x30, [sp], #64
   169f0:	ret    
   169f4:	adrp   x1, 0x78000
   169f8:	str    x21, [x19, #24]
   169fc:	ldr    x1, [x1, #3960]	// GOT 0x78f78 -> __libc_single_threaded
   16a00:	ldrb   w1, [x1]
   16a04:	cbz    w1, 0x16a24 <main+0x184>
   16a08:	ldr    w1, [x19, #12]
   16a0c:	add    w1, w1, #1
   16a10:	str    w1, [x19, #12]
   16a14:	cbz    x0, 0x16a1c <main+0x17c>
   16a18:	bl     0x33db0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_weak_release()>
   16a1c:	str    x19, [x19, #32]
   16a20:	b      0x1695c <main+0xbc>
   16a24:	add    x1, x19, #12
   16a28:	mov    w0, #1
   16a2c:	bl     0x4fca0 <__aarch64_ldadd4_acq_rel>
   16a30:	ldr    x0, [x19, #32]
   16a34:	b      0x16a14 <main+0x174>
   16a38:	str    x23, [sp, #2208]
   16a3c:	str    x24, [sp, #2216]
   16a40:	bl     0x14b50 <__stack_chk_fail@plt>
   16a44:	str    x23, [sp, #2208]
   16a48:	str    x24, [sp, #2216]
   16a4c:	cmp    x1, #1
   16a50:	b.ne   0x16c18 <main+0x378>
   16a54:	bl     0x14c20 <__cxa_begin_catch@plt>
   16a58:	mov    x23, x0
   16a5c:	adrp   x1, 0x78000
   16a60:	ldr    x1, [x1, #3856]	// GOT 0x78f10 -> g_rcutils_logging_initialized
   16a64:	ldrb   w0, [x1]
   16a68:	cbz    w0, 0x16c44 <main+0x3a4>
   16a6c:	adrp   x24, 0x51000
   16a70:	mov    x0, x20
   16a74:	add    x1, x24, #1112	// 0x51458 "dm_gripper_motor_node"
   16a78:	bl     0x17010 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   16a7c:	add    x22, sp, #48
   16a80:	mov    x0, x20
   16a84:	mov    x8, x22
   16a88:	bl     0x14c80 <rclcpp::get_logger(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@plt>
   16a8c:	ldr    x0, [sp, #48]
   16a90:	cbnz   x0, 0x16cc4 <main+0x424>
   16a94:	mov    w1, #50
   16a98:	bl     0x15020 <rcutils_logging_logger_is_enabled_for@plt>
   16a9c:	and    w19, w0, #0xff
   16aa0:	ldr    x0, [sp, #56]
   16aa4:	cbz    x0, 0x16aac <main+0x20c>
   16aa8:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   16aac:	ldr    x0, [sp, #1128]
   16ab0:	add    x21, sp, #1144
   16ab4:	cmp    x0, x21
   16ab8:	b.eq   0x16ac8 <main+0x228>
   16abc:	ldr    x1, [sp, #1144]
   16ac0:	add    x1, x1, #1
   16ac4:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   16ac8:	cbz    w19, 0x16b34 <main+0x294>
   16acc:	add    x1, x24, #1112	// 0x51458 "dm_gripper_motor_node"
   16ad0:	mov    x0, x20
   16ad4:	bl     0x17010 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   16ad8:	mov    x8, x22
   16adc:	mov    x0, x20
   16ae0:	bl     0x14c80 <rclcpp::get_logger(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@plt>
   16ae4:	ldr    x19, [sp, #48]
   16ae8:	cbnz   x19, 0x16d58 <main+0x4b8>
   16aec:	ldr    x1, [x23]
   16af0:	mov    x0, x23
   16af4:	ldr    x1, [x1, #16]
   16af8:	blr    x1
   16afc:	mov    x4, x0
   16b00:	adrp   x3, 0x50000
   16b04:	adrp   x0, 0x79000
   16b08:	mov    x2, x19
   16b0c:	add    x3, x3, #2160	// 0x50870 "%s"
   16b10:	add    x0, x0, #816	// 0x79330 .data
   16b14:	mov    w1, #50
   16b18:	bl     0x15180 <rcutils_log@plt>
   16b1c:	ldr    x0, [sp, #56]
   16b20:	cbz    x0, 0x16b28 <main+0x288>
   16b24:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   16b28:	ldr    x0, [sp, #1128]
   16b2c:	cmp    x0, x21
   16b30:	b.ne   0x16d74 <main+0x4d4>
   16b34:	adrp   x1, 0x50000
   16b38:	mov    x0, x20
   16b3c:	add    x1, x1, #208	// 0x500d0 "user called rclcpp::shutdown()"
   16b40:	stp    xzr, xzr, [sp, #48]
   16b44:	bl     0x17010 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   16b48:	mov    x1, x20
   16b4c:	mov    x0, x22
   16b50:	bl     0x15880 <rclcpp::shutdown(std::shared_ptr<rclcpp::Context>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@plt>
   16b54:	ldr    x0, [sp, #1128]
   16b58:	cmp    x0, x21
   16b5c:	b.eq   0x16b6c <main+0x2cc>
   16b60:	ldr    x1, [sp, #1144]
   16b64:	add    x1, x1, #1
   16b68:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   16b6c:	ldr    x0, [sp, #56]
   16b70:	cbz    x0, 0x16b78 <main+0x2d8>
   16b74:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   16b78:	bl     0x15620 <__cxa_end_catch@plt>
   16b7c:	mov    w0, #1
   16b80:	ldr    x23, [sp, #2208]
   16b84:	ldr    x24, [sp, #2216]
   16b88:	b      0x169c4 <main+0x124>
   16b8c:	mov    x19, x0
   16b90:	mov    x0, x20
   16b94:	str    x23, [sp, #2208]
   16b98:	str    x24, [sp, #2216]
   16b9c:	bl     0x14fe0 <rclcpp::InitOptions::~InitOptions()@plt>
   16ba0:	mov    x0, x19
   16ba4:	bl     0x15710 <_Unwind_Resume@plt>
   16ba8:	mov    x21, x0
   16bac:	mov    x22, x1
   16bb0:	mov    x0, x19
   16bb4:	mov    x1, #1216
   16bb8:	str    x23, [sp, #2208]
   16bbc:	str    x24, [sp, #2216]
   16bc0:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   16bc4:	mov    x0, x21
   16bc8:	mov    x1, x22
   16bcc:	b      0x16a4c <main+0x1ac>
   16bd0:	ldr    x2, [sp, #56]
   16bd4:	str    x23, [sp, #2208]
   16bd8:	str    x24, [sp, #2216]
   16bdc:	mov    x19, x0
   16be0:	mov    x21, x1
   16be4:	cbz    x2, 0x16bf0 <main+0x350>
   16be8:	mov    x0, x2
   16bec:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   16bf0:	mov    x0, x19
   16bf4:	mov    x1, x21
   16bf8:	b      0x16a4c <main+0x1ac>
   16bfc:	mov    x19, x0
   16c00:	ldr    x0, [sp, #56]
   16c04:	str    x23, [sp, #2208]
   16c08:	str    x24, [sp, #2216]
   16c0c:	cbz    x0, 0x16c14 <main+0x374>
   16c10:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   16c14:	mov    x0, x19
   16c18:	bl     0x15710 <_Unwind_Resume@plt>
   16c1c:	ldr    x2, [sp, #1128]
   16c20:	add    x1, sp, #1144
   16c24:	mov    x19, x0
   16c28:	cmp    x2, x1
   16c2c:	b.eq   0x16c00 <main+0x360>
   16c30:	ldr    x1, [sp, #1144]
   16c34:	mov    x0, x2
   16c38:	add    x1, x1, #1
   16c3c:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   16c40:	b      0x16c00 <main+0x360>
   16c44:	bl     0x14b00 <rcutils_logging_initialize@plt>
   16c48:	cbz    w0, 0x16a6c <main+0x1cc>
   16c4c:	adrp   x19, 0x78000
   16c50:	adrp   x0, 0x50000
   16c54:	mov    x2, #105
   16c58:	add    x0, x0, #240	// 0x500f0 "[rcutils|/usr/src/gento-apex-tool/dm_gripper_py/src/dm_gripper_node.cpp:275] error initializing logging: "
   16c5c:	ldr    x3, [x19, #4048]	// GOT 0x78fd0 -> stderr
   16c60:	mov    x1, #1
   16c64:	ldr    x3, [x3]
   16c68:	bl     0x15700 <fwrite@plt>
   16c6c:	add    x21, sp, #104
   16c70:	mov    x8, x21
   16c74:	bl     0x14e30 <rcutils_get_error_string@plt>
   16c78:	mov    x8, x20
   16c7c:	bl     0x14e30 <rcutils_get_error_string@plt>
   16c80:	mov    x0, x20
   16c84:	bl     0x14af0 <strlen@plt>
   16c88:	ldr    x3, [x19, #4048]	// GOT 0x78fd0 -> stderr
   16c8c:	mov    x2, x0
   16c90:	mov    x1, #1
   16c94:	mov    x0, x21
   16c98:	ldr    x3, [x3]
   16c9c:	bl     0x15700 <fwrite@plt>
   16ca0:	ldr    x19, [x19, #4048]	// GOT 0x78fd0 -> stderr
   16ca4:	adrp   x0, 0x51000
   16ca8:	mov    x2, #1
   16cac:	add    x0, x0, #472	// 0x511d8 "\n"
   16cb0:	mov    x1, x2
   16cb4:	ldr    x3, [x19]
   16cb8:	bl     0x15700 <fwrite@plt>
   16cbc:	bl     0x15150 <rcutils_reset_error@plt>
   16cc0:	b      0x16a6c <main+0x1cc>
   16cc4:	ldr    x0, [x0]
   16cc8:	b      0x16a94 <main+0x1f4>
   16ccc:	mov    x19, x0
   16cd0:	ldr    x0, [sp, #1128]
   16cd4:	add    x1, sp, #1144
   16cd8:	cmp    x0, x1
   16cdc:	b.eq   0x16cec <main+0x44c>
   16ce0:	ldr    x1, [sp, #1144]
   16ce4:	add    x1, x1, #1
   16ce8:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   16cec:	bl     0x15620 <__cxa_end_catch@plt>
   16cf0:	mov    x0, x19
   16cf4:	b      0x16c18 <main+0x378>
   16cf8:	mov    x19, x0
   16cfc:	bl     0x15620 <__cxa_end_catch@plt>
   16d00:	b      0x16cf0 <main+0x450>
   16d04:	ldr    x1, [sp, #56]
   16d08:	mov    x19, x0
   16d0c:	cbz    x1, 0x16cd0 <main+0x430>
   16d10:	mov    x0, x1
   16d14:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   16d18:	b      0x16cd0 <main+0x430>
   16d1c:	ldr    x2, [sp, #1128]
   16d20:	mov    x19, x0
   16d24:	cmp    x2, x21
   16d28:	b.eq   0x16d3c <main+0x49c>
   16d2c:	ldr    x1, [sp, #1144]
   16d30:	mov    x0, x2
   16d34:	add    x1, x1, #1
   16d38:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   16d3c:	ldr    x0, [sp, #56]
   16d40:	cbz    x0, 0x16cec <main+0x44c>
   16d44:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   16d48:	bl     0x15620 <__cxa_end_catch@plt>
   16d4c:	b      0x16cf0 <main+0x450>
   16d50:	mov    x19, x0
   16d54:	b      0x16d3c <main+0x49c>
   16d58:	ldr    x19, [x19]
   16d5c:	b      0x16aec <main+0x24c>
   16d60:	mov    x19, x0
   16d64:	ldr    x0, [sp, #1128]
   16d68:	cmp    x0, x21
   16d6c:	b.ne   0x16ce0 <main+0x440>
   16d70:	b      0x16cec <main+0x44c>
   16d74:	ldr    x1, [sp, #1144]
   16d78:	add    x1, x1, #1
   16d7c:	bl     0x15160 <operator delete(void*, unsigned long)@plt>
   16d80:	b      0x16b34 <main+0x294>
   16d84:	ldr    x1, [sp, #56]
   16d88:	mov    x19, x0
   16d8c:	cbz    x1, 0x16d64 <main+0x4c4>
   16d90:	mov    x0, x1
   16d94:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   16d98:	b      0x16d64 <main+0x4c4>
