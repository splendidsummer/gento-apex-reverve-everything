
zy_gripper_auto_test:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000015160 <rclcpp::GenericTimer<AutoTestPublisher::AutoTestPublisher()::'lambda'(), (void*)0>::execute_callback()>:
   15160:      	sub	sp, sp, #64
   15164:      	adrp	x2, 0x2d000 <rclcpp::GenericTimer<AutoTestPublisher::AutoTestPublisher()::'lambda'(), (void*)0>::execute_callback()+0x64>
   15168:      	mov	w1, #0
   1516c:      	stp	x29, x30, [sp, #16]
   15170:      	add	x29, sp, #16
   15174:      	ldr	x2, [x2, #3896]
   15178:      	stp	x19, x20, [sp, #32]
   1517c:      	mov	x19, x0
   15180:      	str	x21, [sp, #48]
   15184:      	add	x21, x0, #48
   15188:      	mov	x0, x21
   1518c:      	mov	x20, sp
   15190:      	ldr	x3, [x2]
   15194:      	str	x3, [sp, #8]
   15198:      	mov	x3, #0
   1519c:      	bl	0x8810 <$x+0x670>    ; ros_trace_callback_start
   151a0:      	ldr	x2, [x19, #48]
   151a4:      	fmov	s2, #0.50000000
   151a8:      	movi	v0.2s, #0
   151ac:      	fmov	s1, #1.00000000
   151b0:      	mov	x1, x20
   151b4:      	ldr	s3, [x2, #896]
   151b8:      	ldr	x0, [x2, #904]
   151bc:      	fcmpe	s3, s2
   151c0:      	fcsel	s0, s0, s1, gt
   151c4:      	str	s0, [sp]
   151c8:      	str	s0, [x2, #896]
   151cc:      	bl	0x14cd0 <_ZN6rclcpp9PublisherIN8std_msgs3msg8Float32_ISaIvEEES4_E7publishIS5_EENSt9enable_ifIXaasrN23rosidl_generator_traits10is_messageIT_EE5valuesrSt7is_sameISB_S5_E5valueEvE4typeERKSB_>
   151d0:      	ldr	x0, [x19, #48]
   151d4:      	mov	x1, x20
   151d8:      	ldr	x0, [x0, #920]
   151dc:      	bl	0x14cd0 <_ZN6rclcpp9PublisherIN8std_msgs3msg8Float32_ISaIvEEES4_E7publishIS5_EENSt9enable_ifIXaasrN23rosidl_generator_traits10is_messageIT_EE5valuesrSt7is_sameISB_S5_E5valueEvE4typeERKSB_>
   151e0:      	adrp	x0, 0x2d000 <std::_Hashtable<std::type_index, std::pair<std::type_index const, std::shared_ptr<void> >, std::allocator<std::pair<std::type_index const, std::shared_ptr<void> > >, std::__detail::_Select1st, std::equal_to<std::type_index>, std::hash<std::type_index>, std::__detail::_Mod_range_hashing, std::__detail::_Default_ranged_hash, std::__detail::_Prime_rehash_policy, std::__detail::_Hashtable_traits<false, false, true> >::_M_rehash(unsigned long, unsigned long const&)+0x20>
   151e4:      	ldr	x0, [x0, #3896]
   151e8:      	ldr	x2, [sp, #8]
   151ec:      	ldr	x1, [x0]
   151f0:      	subs	x2, x2, x1
   151f4:      	mov	x1, #0
   151f8:      	b.ne	0x15214 <rclcpp::GenericTimer<AutoTestPublisher::AutoTestPublisher()::'lambda'(), (void*)0>::execute_callback()+0xb4>
   151fc:      	ldp	x29, x30, [sp, #16]
   15200:      	mov	x0, x21
   15204:      	ldp	x19, x20, [sp, #32]
   15208:      	ldr	x21, [sp, #48]
   1520c:      	add	sp, sp, #64
   15210:      	b	0x8b20 <$x+0x980>    ; ros_trace_callback_end
   15214:      	bl	0x8330 <$x+0x190>    ; __stack_chk_fail@GLIBC_2.17
   15218:      	nop
   1521c:      	nop

0000000000015220 <std::_Hashtable<std::type_index, std::pair<std::type_index const, std::shared_ptr<void> >, std::allocator<std::pair<std::type_index const, std::shared_ptr<void> > >, std::__detail::_Select1st, std::equal_to<std::type_index>, std::hash<std::type_index>, std::__detail::_Mod_range_hashing, std::__detail::_Default_ranged_hash, std::__detail::_Prime_rehash_policy, std::__detail::_Hashtable_traits<false, false, true> >::_M_rehash(unsigned long, unsigned long const&)>:
   15220:      	stp	x29, x30, [sp, #-96]!
   15224:      	mov	x29, sp
   15228:      	stp	x19, x20, [sp, #16]
   1522c:      	stp	x21, x22, [sp, #32]
   15230:      	mov	x21, x1
   15234:      	mov	x22, x0
   15238:      	stp	x23, x24, [sp, #48]
   1523c:      	stp	x25, x26, [sp, #64]
   15240:      	stp	x27, x28, [sp, #80]
   15244:      	cmp	x1, #1
   15248:      	b.eq	0x15350 <std::_Hashtable<std::type_index, std::pair<std::type_index const, std::shared_ptr<void> >, std::allocator<std::pair<std::type_index const, std::shared_ptr<void> > >, std::__detail::_Select1st, std::equal_to<std::type_index>, std::hash<std::type_index>, std::__detail::_Mod_range_hashing, std::__detail::_Default_ranged_hash, std::__detail::_Prime_rehash_policy, std::__detail::_Hashtable_traits<false, false, true> >::_M_rehash(unsigned long, unsigned long const&)+0x130>
   1524c:      	mov	x19, x2
   15250:      	mov	x0, #1152921504606846975
   15254:      	cmp	x1, x0
   15258:      	b.hi	0x15360 <std::_Hashtable<std::type_index, std::pair<std::type_index const, std::shared_ptr<void> >, std::allocator<std::pair<std::type_index const, std::shared_ptr<void> > >, std::__detail::_Select1st, std::equal_to<std::type_index>, std::hash<std::type_index>, std::__detail::_Mod_range_hashing, std::__detail::_Default_ranged_hash, std::__detail::_Prime_rehash_policy, std::__detail::_Hashtable_traits<false, false, true> >::_M_rehash(unsigned long, unsigned long const&)+0x140>
   1525c:      	lsl	x20, x1, #3
   15260:      	mov	x0, x20
   15264:      	bl	0x86e0 <$x+0x540>    ; operator new(unsigned long)@GLIBCXX_3.4
   15268:      	add	x26, x22, #48
   1526c:      	mov	x2, x20
   15270:      	mov	x28, x0
   15274:      	mov	w1, #0
   15278:      	bl	0x84c0 <$x+0x320>    ; memset@GLIBC_2.17
   1527c:      	mov	x23, #26887
   15280:      	add	x25, x22, #16
   15284:      	mov	x24, #0
   15288:      	movk	x23, #50959, lsl #16
   1528c:      	ldr	x27, [x22, #16]
   15290:      	str	xzr, [x22, #16]
   15294:      	cbz	x27, 0x152f0 <std::_Hashtable<std::type_index, std::pair<std::type_index const, std::shared_ptr<void> >, std::allocator<std::pair<std::type_index const, std::shared_ptr<void> > >, std::__detail::_Select1st, std::equal_to<std::type_index>, std::hash<std::type_index>, std::__detail::_Mod_range_hashing, std::__detail::_Default_ranged_hash, std::__detail::_Prime_rehash_policy, std::__detail::_Hashtable_traits<false, false, true> >::_M_rehash(unsigned long, unsigned long const&)+0xd0>
   15298:      	ldr	x0, [x27, #8]
   1529c:      	mov	x20, x27
   152a0:      	ldr	x19, [x0, #8]
   152a4:      	ldrb	w0, [x19]
   152a8:      	cmp	w0, #42
   152ac:      	cinc	x19, x19, eq
   152b0:      	mov	x0, x19
   152b4:      	bl	0x82d0 <$x+0x130>    ; strlen@GLIBC_2.17
   152b8:      	mov	x1, x0
   152bc:      	mov	x2, x23
   152c0:      	mov	x0, x19
   152c4:      	ldr	x27, [x27]
   152c8:      	bl	0x8220 <$x+0x80>    ; std::_Hash_bytes(void const*, unsigned long, unsigned long)@CXXABI_1.3.5
   152cc:      	udiv	x2, x0, x21
   152d0:      	msub	x2, x2, x21, x0
   152d4:      	ldr	x0, [x28, x2, lsl #3]
   152d8:      	cbz	x0, 0x15324 <std::_Hashtable<std::type_index, std::pair<std::type_index const, std::shared_ptr<void> >, std::allocator<std::pair<std::type_index const, std::shared_ptr<void> > >, std::__detail::_Select1st, std::equal_to<std::type_index>, std::hash<std::type_index>, std::__detail::_Mod_range_hashing, std::__detail::_Default_ranged_hash, std::__detail::_Prime_rehash_policy, std::__detail::_Hashtable_traits<false, false, true> >::_M_rehash(unsigned long, unsigned long const&)+0x104>
   152dc:      	ldr	x0, [x0]
   152e0:      	str	x0, [x20]
   152e4:      	ldr	x0, [x28, x2, lsl #3]
   152e8:      	str	x20, [x0]
   152ec:      	cbnz	x27, 0x15298 <std::_Hashtable<std::type_index, std::pair<std::type_index const, std::shared_ptr<void> >, std::allocator<std::pair<std::type_index const, std::shared_ptr<void> > >, std::__detail::_Select1st, std::equal_to<std::type_index>, std::hash<std::type_index>, std::__detail::_Mod_range_hashing, std::__detail::_Default_ranged_hash, std::__detail::_Prime_rehash_policy, std::__detail::_Hashtable_traits<false, false, true> >::_M_rehash(unsigned long, unsigned long const&)+0x78>
   152f0:      	ldp	x0, x1, [x22]
   152f4:      	cmp	x26, x0
   152f8:      	b.eq	0x15304 <std::_Hashtable<std::type_index, std::pair<std::type_index const, std::shared_ptr<void> >, std::allocator<std::pair<std::type_index const, std::shared_ptr<void> > >, std::__detail::_Select1st, std::equal_to<std::type_index>, std::hash<std::type_index>, std::__detail::_Mod_range_hashing, std::__detail::_Default_ranged_hash, std::__detail::_Prime_rehash_policy, std::__detail::_Hashtable_traits<false, false, true> >::_M_rehash(unsigned long, unsigned long const&)+0xe4>
   152fc:      	lsl	x1, x1, #3
