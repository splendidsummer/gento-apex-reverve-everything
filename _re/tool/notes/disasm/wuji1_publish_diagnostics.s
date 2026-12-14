   21130:      	sub	sp, sp, #64
   21134:      	adrp	x1, 0xbe000 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::operator=(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >&&) (.isra.0)+0xe8>
   21138:      	stp	x29, x30, [sp, #32]
   2113c:      	add	x29, sp, #32
   21140:      	ldr	x1, [x1, #3856]
   21144:      	str	x19, [sp, #48]
   21148:      	mov	x19, x0
   2114c:      	ldrb	w0, [x0, #2584]
   21150:      	ldr	x2, [x1]
   21154:      	str	x2, [sp, #24]
   21158:      	mov	x2, #0
   2115c:      	cbz	w0, 0x211e4 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()+0xb4>
   21160:      	ldr	x0, [x19, #896]
   21164:      	cbz	x0, 0x211e4 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()+0xb4>
   21168:      	add	x0, x19, #2659
   2116c:      	ldarb	w1, [x0]
   21170:      	tst	w1, #0xff
   21174:      	b.ne	0x211e4 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()+0xb4>
   21178:      	mov	w1, #1
   2117c:      	stlrb	w1, [x0]
   21180:      	ldr	x1, [x19, #2664]
   21184:      	add	x0, x19, #2664
   21188:      	cbnz	x1, 0x21210 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()+0xe0>
   2118c:      	mov	x0, #16
   21190:      	str	xzr, [sp, #8]
   21194:      	bl	0x1d500 <$x+0x920>    ; operator new(unsigned long)@GLIBCXX_3.4
   21198:      	mov	x3, x0
   2119c:      	adrp	x4, 0xbb000 <void std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_construct<char const*>(char const*, char const*, std::forward_iterator_tag) (.isra.0)+0x4>
   211a0:      	add	x4, x4, #1736    ; 0xbb6c8 .data.rel.ro
   211a4:      	add	x4, x4, #16    ; 0xbb010 .data.rel.ro
   211a8:      	add	x1, sp, #16
   211ac:      	stp	x4, x19, [x3]
   211b0:      	add	x0, sp, #8
   211b4:      	mov	x2, #0
   211b8:      	str	x3, [sp, #16]
   211bc:      	bl	0x1d410 <$x+0x830>    ; std::thread::_M_start_thread(std::unique_ptr<std::thread::_State, std::default_delete<std::thread::_State> >, void (*)())@GLIBCXX_3.4.22
   211c0:      	ldr	x0, [sp, #16]
   211c4:      	cbz	x0, 0x211d4 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()+0xa4>
   211c8:      	ldr	x1, [x0]
   211cc:      	ldr	x1, [x1, #8]
   211d0:      	blr	x1
   211d4:      	ldr	x0, [x19, #2664]
   211d8:      	cbnz	x0, 0x2121c <wujihand_driver::WujiHandDriverNode::publish_diagnostics()+0xec>
   211dc:      	ldr	x0, [sp, #8]
   211e0:      	str	x0, [x19, #2664]
   211e4:      	adrp	x0, 0xbe000 <void std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_construct<char const*>(char const*, char const*, std::forward_iterator_tag) (.isra.0)+0x58>
   211e8:      	ldr	x0, [x0, #3856]
   211ec:      	ldr	x2, [sp, #24]
   211f0:      	ldr	x1, [x0]
   211f4:      	subs	x2, x2, x1
   211f8:      	mov	x1, #0
   211fc:      	b.ne	0x21218 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()+0xe8>
   21200:      	ldp	x29, x30, [sp, #32]
   21204:      	ldr	x19, [sp, #48]
   21208:      	add	sp, sp, #64
   2120c:      	ret
   21210:      	bl	0x1db40 <$x+0xf60>    ; std::thread::join()@GLIBCXX_3.4.11
   21214:      	b	0x2118c <wujihand_driver::WujiHandDriverNode::publish_diagnostics()+0x5c>
   21218:      	bl	0x1ce20 <$x+0x240>    ; __stack_chk_fail@GLIBC_2.17
   2121c:      	bl	0x1cd40 <$x+0x160>    ; std::terminate()@GLIBCXX_3.4
   21220:      	ldr	x1, [sp, #16]
   21224:      	mov	x19, x0
   21228:      	cbz	x1, 0x2123c <wujihand_driver::WujiHandDriverNode::publish_diagnostics()+0x10c>
   2122c:      	ldr	x2, [x1]
   21230:      	mov	x0, x1
   21234:      	ldr	x1, [x2, #8]
   21238:      	blr	x1
   2123c:      	mov	x0, x19
   21240:      	bl	0x1dbe0 <$x+0x1000>    ; _Unwind_Resume@GCC_3.0

0000000000021244 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::compare(char const*) const (.isra.0)>:
   21244:      	stp	x29, x30, [sp, #-48]!
   21248:      	mov	x29, sp
   2124c:      	stp	x19, x20, [sp, #16]
   21250:      	mov	x19, x1
   21254:      	stp	x21, x22, [sp, #32]
   21258:      	mov	x21, x2
   2125c:      	mov	x22, x0
   21260:      	mov	x0, x2
   21264:      	bl	0x1cda0 <$x+0x1c0>    ; strlen@GLIBC_2.17
   21268:      	cmp	x0, x19
   2126c:      	mov	x20, x0
   21270:      	csel	x2, x0, x19, ls
   21274:      	cbz	x2, 0x21288 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::compare(char const*) const (.isra.0)+0x44>
   21278:      	mov	x1, x21
   2127c:      	mov	x0, x22
   21280:      	bl	0x1d060 <$x+0x480>    ; memcmp@GLIBC_2.17
   21284:      	cbnz	w0, 0x212a8 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::compare(char const*) const (.isra.0)+0x64>
   21288:      	sub	x19, x19, x20
   2128c:      	mov	x1, #2147483647
   21290:      	mov	w0, w1
   21294:      	cmp	x19, x1
   21298:      	b.gt	0x212a8 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::compare(char const*) const (.isra.0)+0x64>
   2129c:      	mov	x0, #-2147483648
   212a0:      	cmp	x19, x0
   212a4:      	csel	w0, w0, w19, lt
   212a8:      	ldp	x19, x20, [sp, #16]
   212ac:      	ldp	x21, x22, [sp, #32]
   212b0:      	ldp	x29, x30, [sp], #48
   212b4:      	ret
   212b8:      	nop
   212bc:      	nop

00000000000212c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::operator=(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >&&) (.isra.0)>:
   212c0:      	stp	x29, x30, [sp, #-32]!
