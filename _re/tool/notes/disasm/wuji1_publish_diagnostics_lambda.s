
../../root/opt/kernelmind/apex_tool/install/lib/wujihand_driver/wujihand_driver_node:	file format elf64-littleaarch64

Disassembly of section .text:

000000000002c5c0 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const>:
   2c5c0:      	stp	x29, x30, [sp, #-96]!
   2c5c4:      	mov	x29, sp
   2c5c8:      	stp	x19, x20, [sp, #16]
   2c5cc:      	stp	x21, x22, [sp, #32]
   2c5d0:      	stp	x23, x24, [sp, #48]
   2c5d4:      	stp	x25, x26, [sp, #64]
   2c5d8:      	stp	x27, x28, [sp, #80]
   2c5dc:      	sub	sp, sp, #2288
   2c5e0:      	str	xzr, [sp, #1024]
   2c5e4:      	adrp	x2, 0xbe000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x26c>
   2c5e8:      	add	x3, sp, #1280
   2c5ec:      	str	x3, [sp, #72]
   2c5f0:      	ldr	x2, [x2, #3856]
   2c5f4:      	mov	x28, x0
   2c5f8:      	adrp	x1, 0x85000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x19c>
   2c5fc:      	add	x0, sp, #1264
   2c600:      	ldr	x4, [x2]
   2c604:      	str	x4, [sp, #2280]
   2c608:      	mov	x4, #0
   2c60c:      	add	x1, x1, #448    ; 0x851c0 .rodata
   2c610:      	str	xzr, [sp, #1256]
   2c614:      	str	x3, [sp, #1264]
   2c618:      	str	xzr, [sp, #1272]
   2c61c:      	strb	wzr, [sp, #1280]
   2c620:      	bl	0x22950 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::assign(char const*) (.isra.0)>
   2c624:      	add	x0, sp, #1312
   2c628:      	add	x19, sp, #1296
   2c62c:      	mov	x2, x0
   2c630:      	adrp	x1, 0x85000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x1d4>
   2c634:      	mov	x0, x19
   2c638:      	add	x1, x1, #448    ; 0x851c0 .rodata
   2c63c:      	str	x2, [sp, #80]
   2c640:      	str	x2, [sp, #1296]
   2c644:      	str	xzr, [sp, #1304]
   2c648:      	strb	wzr, [sp, #1312]
   2c64c:      	bl	0x22950 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::assign(char const*) (.isra.0)>
   2c650:      	add	x5, sp, #176
   2c654:      	str	x5, [sp, #56]
   2c658:      	mov	x8, x5
   2c65c:      	add	x5, sp, #1664
   2c660:      	movi	v0.4s, #0
   2c664:      	add	x1, sp, #1336
   2c668:      	str	xzr, [sp, #1328]
   2c66c:      	add	x2, sp, #1416
   2c670:      	stp	xzr, xzr, [x5, #-168]
   2c674:      	add	x3, sp, #1516
   2c678:      	add	x4, sp, #1496
   2c67c:      	stp	q0, q0, [x1]
   2c680:      	stp	q0, q0, [x2]
   2c684:      	stp	q0, q0, [x3]
   2c688:      	str	wzr, [sp, #1512]
   2c68c:      	stp	x4, x3, [sp, #112]
   2c690:      	add	x4, x3, #32
   2c694:      	stp	q0, q0, [x1, #32]
   2c698:      	stp	q0, q0, [x2, #32]
   2c69c:      	ldr	x0, [x28]
   2c6a0:      	stp	q0, q0, [x3, #32]
   2c6a4:      	str	q0, [x1, #64]
   2c6a8:      	str	q0, [x2, #64]
   2c6ac:      	str	q0, [x3, #64]
   2c6b0:      	stp	x1, x2, [sp, #96]
   2c6b4:      	bl	0x1da70 <$x+0xe90>    ; rclcpp::Node::now() const
   2c6b8:      	ldr	x20, [sp, #56]
   2c6bc:      	mov	x0, x20
   2c6c0:      	bl	0x1d150 <$x+0x570>    ; rclcpp::Time::operator builtin_interfaces::msg::Time_<std::allocator<void> >() const
   2c6c4:      	str	x0, [sp, #1256]
   2c6c8:      	mov	x0, x20
   2c6cc:      	bl	0x1d570 <$x+0x990>    ; rclcpp::Time::~Time()
   2c6d0:      	ldr	x1, [x28]
   2c6d4:      	mov	x0, x19
   2c6d8:      	add	x1, x1, #2592    ; 0x85a20 "EEEELb1EE"
   2c6dc:      	bl	0x581e0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_assign(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   2c6e0:      	ldr	x0, [x28]
   2c6e4:      	add	x0, x0, #2728
   2c6e8:      	str	x0, [sp, #64]
   2c6ec:      	bl	0x1cd90 <$x+0x1b0>    ; pthread_mutex_lock@GLIBC_2.17
   2c6f0:      	cbnz	w0, 0x2cc70 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x6b0>
   2c6f4:      	ldr	x1, [x28]
   2c6f8:      	add	x19, sp, #136
   2c6fc:      	mov	x0, x19
   2c700:      	str	xzr, [sp, #136]
   2c704:      	ldr	x20, [x1, #896]
   2c708:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   2c70c:      	mov	x2, #25856
   2c710:      	adrp	x3, 0x30000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x160>
   2c714:      	mov	x4, x19
   2c718:      	mov	x0, x20
   2c71c:      	add	x3, x3, #3056
   2c720:      	movk	x2, #7629, lsl #16
   2c724:      	mov	w1, #11
   2c728:      	bl	0x1d430 <$x+0x850>    ; wujihandcpp::protocol::Handler::read_async(int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Handler::Buffer8)
   2c72c:      	mov	x0, x19
   2c730:      	bl	0x5a880 <wujihandcpp::device::Latch::wait()>
   2c734:      	mov	x0, x20
   2c738:      	mov	w1, #11
   2c73c:      	bl	0x1db80 <$x+0xfa0>    ; wujihandcpp::protocol::Handler::get(int)
   2c740:      	ldr	x1, [x28]
   2c744:      	fmov	s0, w0
   2c748:      	add	x20, sp, #144
   2c74c:      	str	x20, [sp, #88]
   2c750:      	mov	x0, x20
   2c754:      	ldr	x19, [x1, #896]
   2c758:      	str	xzr, [sp, #144]
   2c75c:      	str	s0, [sp, #1328]
   2c760:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   2c764:      	mov	x2, #25856
   2c768:      	adrp	x3, 0x30000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x1b8>
   2c76c:      	mov	x0, x19
   2c770:      	mov	x4, x20
   2c774:      	add	x3, x3, #3072
   2c778:      	movk	x2, #7629, lsl #16
   2c77c:      	mov	w1, #12
   2c780:      	bl	0x1d430 <$x+0x850>    ; wujihandcpp::protocol::Handler::read_async(int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Handler::Buffer8)
   2c784:      	mov	x0, x20
   2c788:      	bl	0x5a880 <wujihandcpp::device::Latch::wait()>
   2c78c:      	mov	x0, x19
   2c790:      	mov	w1, #12
   2c794:      	bl	0x1db80 <$x+0xfa0>    ; wujihandcpp::protocol::Handler::get(int)
   2c798:      	fmov	s0, w0
   2c79c:      	mov	x26, #25856
   2c7a0:      	adrp	x0, 0x30000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x1f0>
   2c7a4:      	add	x25, sp, #152
   2c7a8:      	add	x0, x0, #3104
   2c7ac:      	add	x1, sp, #1256
   2c7b0:      	movk	x26, #7629, lsl #16
   2c7b4:      	stp	x1, x0, [sp, #24]
   2c7b8:      	mov	w0, #93
   2c7bc:      	str	w0, [sp, #12]
   2c7c0:      	stp	xzr, x1, [sp, #40]
   2c7c4:      	str	s0, [sp, #1332]
   2c7c8:      	ldp	x22, x21, [sp, #40]
   2c7cc:      	ldr	w0, [sp, #12]
   2c7d0:      	sub	w19, w0, #64
   2c7d4:      	adrp	x0, 0x30000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x224>
   2c7d8:      	add	x0, x0, #3120
   2c7dc:      	str	x0, [sp, #16]
   2c7e0:      	ldr	x1, [x28]
   2c7e4:      	mov	x0, x25
   2c7e8:      	ldr	x20, [x1, #896]
   2c7ec:      	str	xzr, [sp, #152]
   2c7f0:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   2c7f4:      	adrp	x1, 0x30000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x244>
   2c7f8:      	mov	x4, x25
   2c7fc:      	add	x3, x1, #3088
   2c800:      	mov	x0, x20
   2c804:      	mov	x2, x26
   2c808:      	mov	w1, w19
   2c80c:      	bl	0x1d430 <$x+0x850>    ; wujihandcpp::protocol::Handler::read_async(int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Handler::Buffer8)
   2c810:      	mov	x0, x25
   2c814:      	bl	0x1d070 <$x+0x490>    ; wujihandcpp::device::Latch::try_wait_internal()
   2c818:      	mov	w23, w0
   2c81c:      	cbnz	w0, 0x2d0f4 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xb34>
   2c820:      	mov	w1, w19
   2c824:      	mov	x0, x20
   2c828:      	bl	0x1db80 <$x+0xfa0>    ; wujihandcpp::protocol::Handler::get(int)
   2c82c:      	fmov	s0, w0
   2c830:      	add	x24, sp, #160
   2c834:      	mov	x0, x24
   2c838:      	str	xzr, [sp, #160]
   2c83c:      	str	s0, [x21, #80]
   2c840:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   2c844:      	ldr	x3, [sp, #32]
   2c848:      	add	w23, w19, #2
   2c84c:      	mov	x4, x24
   2c850:      	mov	x2, x26
   2c854:      	mov	w1, w23
   2c858:      	mov	x0, x20
   2c85c:      	bl	0x1d430 <$x+0x850>    ; wujihandcpp::protocol::Handler::read_async(int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Handler::Buffer8)
   2c860:      	mov	x0, x24
   2c864:      	bl	0x1d070 <$x+0x490>    ; wujihandcpp::device::Latch::try_wait_internal()
   2c868:      	mov	w27, w0
   2c86c:      	cbnz	w0, 0x2d050 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xa90>
   2c870:      	mov	w1, w23
   2c874:      	mov	x0, x20
   2c878:      	bl	0x1db80 <$x+0xfa0>    ; wujihandcpp::protocol::Handler::get(int)
   2c87c:      	ldr	x1, [sp, #24]
   2c880:      	add	x23, sp, #168
   2c884:      	sub	w27, w19, #2
   2c888:      	add	x2, x1, x22
   2c88c:      	ldr	x1, [x28]
   2c890:      	add	x1, x1, #1760
   2c894:      	ldrb	w1, [x1, x22]
   2c898:      	str	w0, [x21, #160]
   2c89c:      	mov	x0, x23
   2c8a0:      	strb	w1, [x2, #240]
   2c8a4:      	str	xzr, [sp, #168]
   2c8a8:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   2c8ac:      	ldr	x3, [sp, #16]
   2c8b0:      	mov	x4, x23
   2c8b4:      	mov	x2, x26
   2c8b8:      	mov	w1, w27
   2c8bc:      	mov	x0, x20
   2c8c0:      	bl	0x1d430 <$x+0x850>    ; wujihandcpp::protocol::Handler::read_async(int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Handler::Buffer8)
   2c8c4:      	mov	x0, x23
   2c8c8:      	bl	0x1d070 <$x+0x490>    ; wujihandcpp::device::Latch::try_wait_internal()
   2c8cc:      	mov	w1, w0
   2c8d0:      	cbnz	w0, 0x2d220 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xc60>
   2c8d4:      	mov	w1, w27
   2c8d8:      	mov	x0, x20
   2c8dc:      	bl	0x1db80 <$x+0xfa0>    ; wujihandcpp::protocol::Handler::get(int)
   2c8e0:      	fmov	d0, x0
   2c8e4:      	ldr	w0, [sp, #12]
   2c8e8:      	add	w19, w19, #16
   2c8ec:      	add	x22, x22, #1
   2c8f0:      	fcvt	s0, d0
   2c8f4:      	add	x21, x21, #4
   2c8f8:      	str	s0, [x21, #256]
   2c8fc:      	cmp	w0, w19
   2c900:      	b.ne	0x2c7e0 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x220>
   2c904:      	ldr	x1, [sp, #48]
   2c908:      	add	w0, w0, #64
   2c90c:      	str	w0, [sp, #12]
   2c910:      	add	x1, x1, #16
   2c914:      	str	x1, [sp, #48]
   2c918:      	ldr	x1, [sp, #40]
   2c91c:      	add	x1, x1, #4
   2c920:      	str	x1, [sp, #40]
   2c924:      	cmp	w0, #413
   2c928:      	b.ne	0x2c7c8 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x208>
   2c92c:      	ldr	x0, [sp, #64]
   2c930:      	bl	0x1d100 <$x+0x520>    ; pthread_mutex_unlock@GLIBC_2.17
   2c934:      	ldr	x0, [x28]
   2c938:      	ldr	x20, [x0, #928]
   2c93c:      	ldrb	w0, [x20, #112]
   2c940:      	cbz	w0, 0x2cb48 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x588>
   2c944:      	mov	x0, #344
   2c948:      	bl	0x1d500 <$x+0x920>    ; operator new(unsigned long)@GLIBCXX_3.4
   2c94c:      	mov	x21, x0
   2c950:      	mov	x19, x0
   2c954:      	add	x22, x0, #24
   2c958:      	ldr	x0, [sp, #1256]
   2c95c:      	str	x0, [x21], #8
   2c960:      	ldr	x1, [sp, #1264]
   2c964:      	str	x22, [x19, #8]
   2c968:      	ldr	x2, [sp, #1272]
   2c96c:      	mov	x0, x21
   2c970:      	add	x2, x1, x2
   2c974:      	bl	0x214e0 <void std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_construct<char*>(char*, char*, std::forward_iterator_tag) (.constprop.0)>
   2c978:      	ldr	x1, [sp, #1296]
   2c97c:      	add	x0, x19, #56
   2c980:      	ldr	x2, [sp, #1304]
   2c984:      	str	x0, [x19, #40]
   2c988:      	add	x0, x19, #40
   2c98c:      	add	x2, x1, x2
   2c990:      	bl	0x214e0 <void std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_construct<char*>(char*, char*, std::forward_iterator_tag) (.constprop.0)>
   2c994:      	ldp	x2, x4, [sp, #96]
   2c998:      	add	x1, x19, #80
   2c99c:      	ldr	d0, [sp, #1328]
   2c9a0:      	add	x0, x19, #160
   2c9a4:      	ldr	x3, [sp, #112]
   2c9a8:      	str	d0, [x19, #72]
   2c9ac:      	ldp	q2, q3, [x2]
   2c9b0:      	ldp	q1, q4, [x2, #32]
   2c9b4:      	ldr	q0, [x2, #64]
   2c9b8:      	stp	q2, q3, [x1]
   2c9bc:      	ldr	w3, [x3, #16]
   2c9c0:      	stp	q1, q4, [x1, #32]
   2c9c4:      	add	x2, x19, #260
   2c9c8:      	str	q0, [x1, #64]
   2c9cc:      	ldp	q2, q3, [x4]
   2c9d0:      	ldp	q1, q4, [x4, #32]
   2c9d4:      	ldr	q0, [x4, #64]
   2c9d8:      	stp	q2, q3, [x0]
   2c9dc:      	stp	q1, q4, [x0, #32]
   2c9e0:      	str	q0, [x0, #64]
   2c9e4:      	add	x0, sp, #1664
   2c9e8:      	ldr	x4, [sp, #120]
   2c9ec:      	ldp	x0, x1, [x0, #-168]
   2c9f0:      	stp	x0, x1, [x19, #240]
   2c9f4:      	ldp	q2, q3, [x4]
   2c9f8:      	ldp	q0, q1, [x4, #32]
   2c9fc:      	str	w3, [x19, #256]
   2ca00:      	ldrb	w0, [x20, #112]
   2ca04:      	stp	q0, q1, [x2, #32]
   2ca08:      	ldr	q0, [x4, #64]
   2ca0c:      	stp	xzr, x19, [sp, #144]
   2ca10:      	stp	q2, q3, [x2]
   2ca14:      	str	q0, [x2, #64]
   2ca18:      	cbz	w0, 0x2caac <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x4ec>
   2ca1c:      	mov	x0, x20
   2ca20:      	bl	0x1d590 <$x+0x9b0>    ; rclcpp::PublisherBase::get_subscription_count() const
   2ca24:      	mov	x21, x0
   2ca28:      	mov	x0, x20
   2ca2c:      	bl	0x1cff0 <$x+0x410>    ; rclcpp::PublisherBase::get_intra_process_subscription_count() const
   2ca30:      	cmp	x21, x0
   2ca34:      	ldr	x19, [x20, #128]
   2ca38:      	ldr	x0, [sp, #152]
   2ca3c:      	str	xzr, [sp, #152]
   2ca40:      	b.ls	0x2cb58 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x598>
   2ca44:      	str	x0, [sp, #160]
   2ca48:      	cbz	x19, 0x2cbc0 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x600>
   2ca4c:      	add	x22, x19, #8
   2ca50:      	ldr	w21, [x22]
   2ca54:      	cbz	w21, 0x2cbc0 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x600>
   2ca58:      	add	w1, w21, #1
   2ca5c:      	mov	w0, w21
   2ca60:      	mov	x2, x22
   2ca64:      	bl	0x82d90 <__aarch64_cas4_acq_rel>
   2ca68:      	cmp	w0, w21
   2ca6c:      	mov	w21, w0
   2ca70:      	b.ne	0x2ca54 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x494>
   2ca74:      	ldr	w0, [x22]
   2ca78:      	cbnz	w0, 0x2cc14 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x654>
   2ca7c:      	mov	x0, #16
   2ca80:      	bl	0x1d050 <$x+0x470>    ; __cxa_allocate_exception@CXXABI_1.3
   2ca84:      	adrp	x1, 0x85000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x628>
   2ca88:      	mov	x22, x0
   2ca8c:      	add	x1, x1, #1032    ; 0x85408 "intra process publish called after destruction of intra process manager"
   2ca90:      	bl	0x1ceb0 <$x+0x2d0>    ; std::runtime_error::runtime_error(char const*)@GLIBCXX_3.4.21
   2ca94:      	adrp	x2, 0xbe000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x71c>
   2ca98:      	adrp	x1, 0xbe000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x720>
   2ca9c:      	mov	x0, x22
   2caa0:      	ldr	x2, [x2, #3936]
   2caa4:      	ldr	x1, [x1, #4072]
   2caa8:      	bl	0x1db50 <$x+0xf70>    ; __cxa_throw@CXXABI_1.3
   2caac:      	mov	x1, x19
   2cab0:      	mov	x0, x20
   2cab4:      	bl	0x58060 <rclcpp::Publisher<wujihand_msgs::msg::HandDiagnostics_<std::allocator<void> >, std::allocator<void> >::do_inter_process_publish(wujihand_msgs::msg::HandDiagnostics_<std::allocator<void> > const&)>
   2cab8:      	mov	x0, x25
   2cabc:      	bl	0x58170 <std::unique_ptr<wujihand_msgs::msg::HandDiagnostics_<std::allocator<void> >, std::default_delete<wujihand_msgs::msg::HandDiagnostics_<std::allocator<void> > > >::~unique_ptr()>
   2cac0:      	ldr	x0, [sp, #88]
   2cac4:      	bl	0x58170 <std::unique_ptr<wujihand_msgs::msg::HandDiagnostics_<std::allocator<void> >, std::default_delete<wujihand_msgs::msg::HandDiagnostics_<std::allocator<void> > > >::~unique_ptr()>
   2cac8:      	ldr	x1, [sp, #80]
   2cacc:      	ldr	x0, [sp, #1296]
   2cad0:      	cmp	x0, x1
   2cad4:      	b.eq	0x2cae4 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x524>
   2cad8:      	ldr	x1, [sp, #1312]
   2cadc:      	add	x1, x1, #1    ; 0xbe001 .data.rel.ro
   2cae0:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2cae4:      	ldr	x1, [sp, #72]
   2cae8:      	ldr	x0, [sp, #1264]
   2caec:      	cmp	x0, x1
   2caf0:      	b.eq	0x2cb00 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x540>
   2caf4:      	ldr	x1, [sp, #1280]
   2caf8:      	add	x1, x1, #1    ; 0xbe001 .data.rel.ro
   2cafc:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2cb00:      	ldr	x0, [x28]
   2cb04:      	add	x0, x0, #2659
   2cb08:      	stlrb	wzr, [x0]
   2cb0c:      	adrp	x0, 0xbe000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x794>
   2cb10:      	ldr	x0, [x0, #3856]
   2cb14:      	ldr	x2, [sp, #2280]
   2cb18:      	ldr	x1, [x0]
   2cb1c:      	subs	x2, x2, x1
   2cb20:      	mov	x1, #0
   2cb24:      	b.ne	0x2cc74 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x6b4>
   2cb28:      	add	sp, sp, #2288
   2cb2c:      	ldp	x19, x20, [sp, #16]
   2cb30:      	ldp	x21, x22, [sp, #32]
   2cb34:      	ldp	x23, x24, [sp, #48]
   2cb38:      	ldp	x25, x26, [sp, #64]
   2cb3c:      	ldp	x27, x28, [sp, #80]
   2cb40:      	ldp	x29, x30, [sp], #96
   2cb44:      	ret
   2cb48:      	ldr	x1, [sp, #24]
   2cb4c:      	mov	x0, x20
   2cb50:      	bl	0x58060 <rclcpp::Publisher<wujihand_msgs::msg::HandDiagnostics_<std::allocator<void> >, std::allocator<void> >::do_inter_process_publish(wujihand_msgs::msg::HandDiagnostics_<std::allocator<void> > const&)>
   2cb54:      	b	0x2cac8 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x508>
   2cb58:      	str	x0, [sp, #168]
   2cb5c:      	cbz	x19, 0x2cbc8 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x608>
   2cb60:      	add	x22, x19, #8
   2cb64:      	ldr	w21, [x22]
   2cb68:      	cbz	w21, 0x2cbc8 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x608>
   2cb6c:      	add	w1, w21, #1
   2cb70:      	mov	w0, w21
   2cb74:      	mov	x2, x22
   2cb78:      	bl	0x82d90 <__aarch64_cas4_acq_rel>
   2cb7c:      	cmp	w0, w21
   2cb80:      	mov	w21, w0
   2cb84:      	b.ne	0x2cb68 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x5a8>
   2cb88:      	ldr	w0, [x22]
   2cb8c:      	cbnz	w0, 0x2cbd0 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x610>
   2cb90:      	mov	x0, #16
   2cb94:      	bl	0x1d050 <$x+0x470>    ; __cxa_allocate_exception@CXXABI_1.3
   2cb98:      	adrp	x1, 0x85000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x73c>
   2cb9c:      	mov	x22, x0
   2cba0:      	add	x1, x1, #1032    ; 0x85408 "intra process publish called after destruction of intra process manager"
   2cba4:      	bl	0x1ceb0 <$x+0x2d0>    ; std::runtime_error::runtime_error(char const*)@GLIBCXX_3.4.21
   2cba8:      	adrp	x2, 0xbe000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x830>
   2cbac:      	adrp	x1, 0xbe000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x834>
   2cbb0:      	mov	x0, x22
   2cbb4:      	ldr	x2, [x2, #3936]
   2cbb8:      	ldr	x1, [x1, #4072]
   2cbbc:      	bl	0x1db50 <$x+0xf70>    ; __cxa_throw@CXXABI_1.3
   2cbc0:      	mov	x19, #0
   2cbc4:      	b	0x2ca7c <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x4bc>
   2cbc8:      	mov	x19, #0
   2cbcc:      	b	0x2cb90 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x5d0>
   2cbd0:      	ldr	x0, [x20, #120]
   2cbd4:      	cbz	x0, 0x2cb90 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x5d0>
   2cbd8:      	ldr	x4, [sp, #168]
   2cbdc:      	cbz	x4, 0x2cf58 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x998>
   2cbe0:      	ldr	x1, [x20, #136]
   2cbe4:      	add	x3, x20, #482
   2cbe8:      	ldr	x20, [sp, #56]
   2cbec:      	stp	xzr, x4, [sp, #168]
   2cbf0:      	mov	x2, x20
   2cbf4:      	bl	0x672d0 <void rclcpp::experimental::IntraProcessManager::do_intra_process_publish<wujihand_msgs::msg::HandDiagnostics_<std::allocator<void> >, wujihand_msgs::msg::HandDiagnostics_<std::allocator<void> >, std::allocator<void>, std::default_delete<wujihand_msgs::msg::HandDiagnostics_<std::allocator<void> > > >(unsigned long, std::unique_ptr<wujihand_msgs::msg::HandDiagnostics_<std::allocator<void> >, std::default_delete<wujihand_msgs::msg::HandDiagnostics_<std::allocator<void> > > >, rclcpp::allocator::AllocRebind<wujihand_msgs::msg::HandDiagnostics_<std::allocator<void> > >::allocator_type&)>
   2cbf8:      	mov	x0, x20
   2cbfc:      	bl	0x58170 <std::unique_ptr<wujihand_msgs::msg::HandDiagnostics_<std::allocator<void> >, std::default_delete<wujihand_msgs::msg::HandDiagnostics_<std::allocator<void> > > >::~unique_ptr()>
   2cc00:      	mov	x0, x19
   2cc04:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2cc08:      	mov	x0, x23
   2cc0c:      	bl	0x58170 <std::unique_ptr<wujihand_msgs::msg::HandDiagnostics_<std::allocator<void> >, std::default_delete<wujihand_msgs::msg::HandDiagnostics_<std::allocator<void> > > >::~unique_ptr()>
   2cc10:      	b	0x2cab8 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x4f8>
   2cc14:      	ldr	x0, [x20, #120]
   2cc18:      	cbz	x0, 0x2ca7c <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x4bc>
   2cc1c:      	ldr	x4, [sp, #160]
   2cc20:      	cbz	x4, 0x2ced4 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x914>
   2cc24:      	ldr	x8, [sp, #56]
   2cc28:      	add	x3, x20, #482
   2cc2c:      	ldr	x1, [x20, #136]
   2cc30:      	mov	x2, x23
   2cc34:      	stp	xzr, x4, [sp, #160]
   2cc38:      	bl	0x66c70 <std::shared_ptr<wujihand_msgs::msg::HandDiagnostics_<std::allocator<void> > const> rclcpp::experimental::IntraProcessManager::do_intra_process_publish_and_return_shared<wujihand_msgs::msg::HandDiagnostics_<std::allocator<void> >, wujihand_msgs::msg::HandDiagnostics_<std::allocator<void> >, std::allocator<void>, std::default_delete<wujihand_msgs::msg::HandDiagnostics_<std::allocator<void> > > >(unsigned long, std::unique_ptr<wujihand_msgs::msg::HandDiagnostics_<std::allocator<void> >, std::default_delete<wujihand_msgs::msg::HandDiagnostics_<std::allocator<void> > > >, rclcpp::allocator::AllocRebind<wujihand_msgs::msg::HandDiagnostics_<std::allocator<void> > >::allocator_type&)>
   2cc3c:      	mov	x0, x23
   2cc40:      	bl	0x58170 <std::unique_ptr<wujihand_msgs::msg::HandDiagnostics_<std::allocator<void> >, std::default_delete<wujihand_msgs::msg::HandDiagnostics_<std::allocator<void> > > >::~unique_ptr()>
   2cc44:      	mov	x0, x19
   2cc48:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2cc4c:      	mov	x0, x24
   2cc50:      	bl	0x58170 <std::unique_ptr<wujihand_msgs::msg::HandDiagnostics_<std::allocator<void> >, std::default_delete<wujihand_msgs::msg::HandDiagnostics_<std::allocator<void> > > >::~unique_ptr()>
   2cc54:      	ldr	x1, [sp, #176]
   2cc58:      	mov	x0, x20
   2cc5c:      	bl	0x58060 <rclcpp::Publisher<wujihand_msgs::msg::HandDiagnostics_<std::allocator<void> >, std::allocator<void> >::do_inter_process_publish(wujihand_msgs::msg::HandDiagnostics_<std::allocator<void> > const&)>
   2cc60:      	ldr	x0, [sp, #184]
   2cc64:      	cbz	x0, 0x2cab8 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x4f8>
   2cc68:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2cc6c:      	b	0x2cab8 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x4f8>
   2cc70:      	bl	0x1d180 <$x+0x5a0>    ; std::__throw_system_error(int)@GLIBCXX_3.4.11
   2cc74:      	bl	0x1ce20 <$x+0x240>    ; __stack_chk_fail@GLIBC_2.17
   2cc78:      	ldr	x2, [x19, #8]
   2cc7c:      	mov	x20, x1
   2cc80:      	mov	x19, x0
   2cc84:      	cmp	x22, x2
   2cc88:      	b.eq	0x2ccc0 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x700>
   2cc8c:      	ldr	x1, [x21, #16]
   2cc90:      	mov	x0, x2
   2cc94:      	add	x1, x1, #1    ; 0xbe001 .data.rel.ro
   2cc98:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2cc9c:      	b	0x2ccc0 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x700>
   2cca0:      	mov	x20, x0
   2cca4:      	mov	x21, x1
   2cca8:      	mov	x0, x25
   2ccac:      	bl	0x58170 <std::unique_ptr<wujihand_msgs::msg::HandDiagnostics_<std::allocator<void> >, std::default_delete<wujihand_msgs::msg::HandDiagnostics_<std::allocator<void> > > >::~unique_ptr()>
   2ccb0:      	ldr	x0, [sp, #88]
   2ccb4:      	mov	x19, x20
   2ccb8:      	mov	x20, x21
   2ccbc:      	bl	0x58170 <std::unique_ptr<wujihand_msgs::msg::HandDiagnostics_<std::allocator<void> >, std::default_delete<wujihand_msgs::msg::HandDiagnostics_<std::allocator<void> > > >::~unique_ptr()>
   2ccc0:      	ldr	x1, [sp, #80]
   2ccc4:      	ldr	x0, [sp, #1296]
   2ccc8:      	cmp	x0, x1
   2cccc:      	b.eq	0x2ccdc <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x71c>
   2ccd0:      	ldr	x1, [sp, #1312]
   2ccd4:      	add	x1, x1, #1    ; 0xbe001 .data.rel.ro
   2ccd8:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2ccdc:      	ldr	x1, [sp, #72]
   2cce0:      	ldr	x0, [sp, #1264]
   2cce4:      	cmp	x0, x1
   2cce8:      	b.eq	0x2ccf8 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x738>
   2ccec:      	ldr	x1, [sp, #1280]
   2ccf0:      	add	x1, x1, #1    ; 0xbe001 .data.rel.ro
   2ccf4:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2ccf8:      	mov	x0, x19
   2ccfc:      	cmp	x20, #1
   2cd00:      	b.ne	0x2ceb4 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x8f4>
   2cd04:      	bl	0x1cf10 <$x+0x330>    ; __cxa_begin_catch@CXXABI_1.3
   2cd08:      	mov	x20, x0
   2cd0c:      	ldr	x0, [x28]
   2cd10:      	add	x8, sp, #176
   2cd14:      	str	x8, [sp, #56]
   2cd18:      	bl	0x1dcf0 <$x+0x1110>    ; rclcpp::Node::get_clock()
   2cd1c:      	ldp	x21, x0, [sp, #176]
   2cd20:      	cbz	x0, 0x2cd28 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x768>
   2cd24:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2cd28:      	adrp	x0, 0xbe000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x9b0>
   2cd2c:      	ldr	x0, [x0, #3840]
   2cd30:      	ldrb	w0, [x0]
   2cd34:      	cbnz	w0, 0x2cdbc <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x7fc>
   2cd38:      	bl	0x1cdc0 <$x+0x1e0>    ; rcutils_logging_initialize
   2cd3c:      	cbz	w0, 0x2cdbc <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x7fc>
   2cd40:      	adrp	x22, 0xbe000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x9c8>
   2cd44:      	adrp	x0, 0x84000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x8e4>
   2cd48:      	mov	x2, #117
   2cd4c:      	add	x0, x0, #1432    ; 0x84598 "[rcutils|/src/Apex_Tools/native_ws/src/wujihand_driver/src/wujihand_driver_node.cpp:541] error initializing logging: "
   2cd50:      	ldr	x3, [x22, #4048]
   2cd54:      	mov	x1, #1
   2cd58:      	ldr	x3, [x3]
   2cd5c:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   2cd60:      	add	x19, sp, #232
   2cd64:      	mov	x8, x19
   2cd68:      	bl	0x1d1b0 <$x+0x5d0>    ; rcutils_get_error_string
   2cd6c:      	add	x0, sp, #1256
   2cd70:      	str	x0, [sp, #24]
   2cd74:      	mov	x8, x0
   2cd78:      	bl	0x1d1b0 <$x+0x5d0>    ; rcutils_get_error_string
   2cd7c:      	ldr	x0, [sp, #24]
   2cd80:      	bl	0x1cda0 <$x+0x1c0>    ; strlen@GLIBC_2.17
   2cd84:      	mov	x2, x0
   2cd88:      	ldr	x3, [x22, #4048]
   2cd8c:      	mov	x0, x19
   2cd90:      	mov	x1, #1
   2cd94:      	ldr	x3, [x3]
   2cd98:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   2cd9c:      	ldr	x3, [x22, #4048]
   2cda0:      	adrp	x0, 0x84000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x940>
   2cda4:      	mov	x2, #1
   2cda8:      	add	x0, x0, #992    ; 0x843e0 .rodata
   2cdac:      	mov	x1, x2
   2cdb0:      	ldr	x3, [x3]
   2cdb4:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   2cdb8:      	bl	0x1d530 <$x+0x950>    ; rcutils_reset_error
   2cdbc:      	ldr	x0, [x28]
   2cdc0:      	ldr	x8, [sp, #56]
   2cdc4:      	bl	0x1dbc0 <$x+0xfe0>    ; rclcpp::Node::get_logger() const
   2cdc8:      	ldr	x0, [sp, #176]
   2cdcc:      	cbnz	x0, 0x2d030 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xa70>
   2cdd0:      	mov	w1, #30
   2cdd4:      	bl	0x1d3c0 <$x+0x7e0>    ; rcutils_logging_logger_is_enabled_for
   2cdd8:      	and	w19, w0, #0xff
   2cddc:      	ldr	x0, [sp, #184]
   2cde0:      	cbz	x0, 0x2cde8 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x828>
   2cde4:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2cde8:      	cbz	w19, 0x2ce8c <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x8cc>
   2cdec:      	ldr	x8, [sp, #56]
   2cdf0:      	mov	x0, x21
   2cdf4:      	bl	0x1d3a0 <$x+0x7c0>    ; rclcpp::Clock::now()
   2cdf8:      	ldr	x0, [sp, #56]
   2cdfc:      	bl	0x1d1c0 <$x+0x5e0>    ; rclcpp::Time::nanoseconds() const
   2ce00:      	mov	x19, x0
   2ce04:      	ldr	x0, [sp, #56]
   2ce08:      	bl	0x1d570 <$x+0x990>    ; rclcpp::Time::~Time()
   2ce0c:      	adrp	x1, 0xbf000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xa98>
   2ce10:      	add	x0, x1, #1248
   2ce14:      	mov	x2, #61952
   2ce18:      	movk	x2, #10757, lsl #16
   2ce1c:      	ldr	x0, [x0, #672]
   2ce20:      	movk	x2, #1, lsl #32
   2ce24:      	add	x0, x0, x2
   2ce28:      	cmp	x0, x19
   2ce2c:      	b.gt	0x2ce8c <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x8cc>
   2ce30:      	ldr	x0, [x28]
   2ce34:      	add	x1, x1, #1248
   2ce38:      	ldr	x8, [sp, #56]
   2ce3c:      	str	x19, [x1, #672]
   2ce40:      	bl	0x1dbc0 <$x+0xfe0>    ; rclcpp::Node::get_logger() const
   2ce44:      	ldr	x19, [sp, #176]
   2ce48:      	cbnz	x19, 0x2d37c <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xdbc>
   2ce4c:      	ldr	x1, [x20]
   2ce50:      	mov	x0, x20
   2ce54:      	ldr	x1, [x1, #16]
   2ce58:      	blr	x1
   2ce5c:      	mov	x4, x0
   2ce60:      	adrp	x1, 0xbf000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xaec>
   2ce64:      	add	x1, x1, #664    ; 0xbf298 .data
   2ce68:      	add	x0, x1, #432    ; 0xbf1b0 .data
   2ce6c:      	adrp	x3, 0x84000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xa0c>
   2ce70:      	mov	x2, x19
   2ce74:      	add	x3, x3, #1568    ; 0x84620 "Error reading diagnostics: %s"
   2ce78:      	mov	w1, #30
   2ce7c:      	bl	0x1d550 <$x+0x970>    ; rcutils_log
   2ce80:      	ldr	x0, [sp, #184]
   2ce84:      	cbz	x0, 0x2ce8c <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x8cc>
   2ce88:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2ce8c:      	bl	0x1da80 <$x+0xea0>    ; __cxa_end_catch@CXXABI_1.3
   2ce90:      	b	0x2cb00 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x540>
   2ce94:      	mov	x19, x0
   2ce98:      	mov	x20, x1
   2ce9c:      	ldr	x0, [sp, #64]
   2cea0:      	bl	0x1d100 <$x+0x520>    ; pthread_mutex_unlock@GLIBC_2.17
   2cea4:      	b	0x2ccc0 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x700>
   2cea8:      	mov	x19, x0
   2ceac:      	bl	0x1da80 <$x+0xea0>    ; __cxa_end_catch@CXXABI_1.3
   2ceb0:      	mov	x0, x19
   2ceb4:      	bl	0x1dbe0 <$x+0x1000>    ; _Unwind_Resume@GCC_3.0
   2ceb8:      	ldr	x2, [sp, #184]
   2cebc:      	mov	x20, x0
   2cec0:      	mov	x21, x1
   2cec4:      	cbz	x2, 0x2cca8 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x6e8>
   2cec8:      	mov	x0, x2
   2cecc:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2ced0:      	b	0x2cca8 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x6e8>
   2ced4:      	mov	x0, #16
   2ced8:      	bl	0x1d050 <$x+0x470>    ; __cxa_allocate_exception@CXXABI_1.3
   2cedc:      	adrp	x1, 0x85000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xa80>
   2cee0:      	mov	x22, x0
   2cee4:      	add	x1, x1, #1104    ; 0x85450 "cannot publish msg which is a null pointer"
   2cee8:      	bl	0x1ceb0 <$x+0x2d0>    ; std::runtime_error::runtime_error(char const*)@GLIBCXX_3.4.21
   2ceec:      	adrp	x2, 0xbe000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xb74>
   2cef0:      	adrp	x1, 0xbe000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xb78>
   2cef4:      	mov	x0, x22
   2cef8:      	ldr	x2, [x2, #3936]
   2cefc:      	ldr	x1, [x1, #4072]
   2cf00:      	bl	0x1db50 <$x+0xf70>    ; __cxa_throw@CXXABI_1.3
   2cf04:      	mov	x20, x0
   2cf08:      	mov	x21, x1
   2cf0c:      	ldr	x0, [sp, #56]
   2cf10:      	bl	0x58170 <std::unique_ptr<wujihand_msgs::msg::HandDiagnostics_<std::allocator<void> >, std::default_delete<wujihand_msgs::msg::HandDiagnostics_<std::allocator<void> > > >::~unique_ptr()>
   2cf14:      	mov	x0, x19
   2cf18:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2cf1c:      	mov	x0, x23
   2cf20:      	bl	0x58170 <std::unique_ptr<wujihand_msgs::msg::HandDiagnostics_<std::allocator<void> >, std::default_delete<wujihand_msgs::msg::HandDiagnostics_<std::allocator<void> > > >::~unique_ptr()>
   2cf24:      	b	0x2cca8 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x6e8>
   2cf28:      	mov	x20, x0
   2cf2c:      	mov	x21, x1
   2cf30:      	b	0x2cf44 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x984>
   2cf34:      	mov	x20, x0
   2cf38:      	mov	x21, x1
   2cf3c:      	mov	x0, x22
   2cf40:      	bl	0x1d200 <$x+0x620>    ; __cxa_free_exception@CXXABI_1.3
   2cf44:      	mov	x0, x19
   2cf48:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2cf4c:      	mov	x0, x24
   2cf50:      	bl	0x58170 <std::unique_ptr<wujihand_msgs::msg::HandDiagnostics_<std::allocator<void> >, std::default_delete<wujihand_msgs::msg::HandDiagnostics_<std::allocator<void> > > >::~unique_ptr()>
   2cf54:      	b	0x2cca8 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x6e8>
   2cf58:      	mov	x0, #16
   2cf5c:      	bl	0x1d050 <$x+0x470>    ; __cxa_allocate_exception@CXXABI_1.3
   2cf60:      	adrp	x1, 0x85000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xb04>
   2cf64:      	mov	x22, x0
   2cf68:      	add	x1, x1, #1104    ; 0x85450 "cannot publish msg which is a null pointer"
   2cf6c:      	bl	0x1ceb0 <$x+0x2d0>    ; std::runtime_error::runtime_error(char const*)@GLIBCXX_3.4.21
   2cf70:      	adrp	x2, 0xbe000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xbf8>
   2cf74:      	adrp	x1, 0xbe000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xbfc>
   2cf78:      	mov	x0, x22
   2cf7c:      	ldr	x2, [x2, #3936]
   2cf80:      	ldr	x1, [x1, #4072]
   2cf84:      	bl	0x1db50 <$x+0xf70>    ; __cxa_throw@CXXABI_1.3
   2cf88:      	mov	x20, x0
   2cf8c:      	mov	x21, x1
   2cf90:      	cbnz	x19, 0x2cf14 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x954>
   2cf94:      	b	0x2cf1c <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x95c>
   2cf98:      	mov	x20, x0
   2cf9c:      	mov	x21, x1
   2cfa0:      	b	0x2cf14 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x954>
   2cfa4:      	mov	x19, x0
   2cfa8:      	mov	x20, x1
   2cfac:      	ldr	x0, [sp, #56]
   2cfb0:      	bl	0x1d570 <$x+0x990>    ; rclcpp::Time::~Time()
   2cfb4:      	b	0x2ccc0 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x700>
   2cfb8:      	mov	x19, x0
   2cfbc:      	mov	x20, x1
   2cfc0:      	b	0x2ccc0 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x700>
   2cfc4:      	mov	x19, x0
   2cfc8:      	mov	x20, x1
   2cfcc:      	ldr	x0, [sp, #80]
   2cfd0:      	ldr	x2, [sp, #1296]
   2cfd4:      	cmp	x2, x0
   2cfd8:      	b.eq	0x2ccdc <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x71c>
   2cfdc:      	ldr	x1, [sp, #1312]
   2cfe0:      	mov	x0, x2
   2cfe4:      	add	x1, x1, #1    ; 0xbe001 .data.rel.ro
   2cfe8:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2cfec:      	b	0x2ccdc <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x71c>
   2cff0:      	mov	x19, x0
   2cff4:      	mov	x20, x1
   2cff8:      	ldr	x0, [sp, #72]
   2cffc:      	ldr	x2, [sp, #1264]
   2d000:      	cmp	x2, x0
   2d004:      	b.eq	0x2ccf8 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x738>
   2d008:      	ldr	x1, [sp, #1280]
   2d00c:      	mov	x0, x2
   2d010:      	add	x1, x1, #1    ; 0xbe001 .data.rel.ro
   2d014:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2d018:      	b	0x2ccf8 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x738>
   2d01c:      	mov	x20, x0
   2d020:      	mov	x21, x1
   2d024:      	mov	x0, x23
   2d028:      	bl	0x58170 <std::unique_ptr<wujihand_msgs::msg::HandDiagnostics_<std::allocator<void> >, std::default_delete<wujihand_msgs::msg::HandDiagnostics_<std::allocator<void> > > >::~unique_ptr()>
   2d02c:      	b	0x2cf44 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x984>
   2d030:      	ldr	x0, [x0]
   2d034:      	b	0x2cdd0 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x810>
   2d038:      	mov	x20, x0
   2d03c:      	mov	x21, x1
   2d040:      	mov	x0, x22
   2d044:      	bl	0x1d200 <$x+0x620>    ; __cxa_free_exception@CXXABI_1.3
   2d048:      	cbnz	x19, 0x2cf44 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x984>
   2d04c:      	b	0x2cf4c <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x98c>
   2d050:      	mov	x0, #16
   2d054:      	cmp	w27, #1
   2d058:      	b.eq	0x2d41c <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xe5c>
   2d05c:      	bl	0x1d050 <$x+0x470>    ; __cxa_allocate_exception@CXXABI_1.3
   2d060:      	add	x19, sp, #232
   2d064:      	mov	x21, x0
   2d068:      	mov	x8, x19
   2d06c:      	mov	w0, w27
   2d070:      	bl	0x451d0 <std::__cxx11::to_string(int)>
   2d074:      	add	x20, sp, #200
   2d078:      	adrp	x1, 0x85000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xc18>
   2d07c:      	mov	x0, x19
   2d080:      	mov	x8, x20
   2d084:      	add	x1, x1, #208    ; 0x850d0 " operations timed out while waiting for completion"
   2d088:      	bl	0x5a740 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >&&, char const*)>
   2d08c:      	mov	x1, x20
   2d090:      	mov	x0, x21
   2d094:      	bl	0x1d6b0 <$x+0xad0>    ; std::runtime_error::runtime_error(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@GLIBCXX_3.4.21
   2d098:      	ldr	x0, [sp, #200]
   2d09c:      	adrp	x2, 0xbd000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xd1c>
   2d0a0:      	add	x1, sp, #216
   2d0a4:      	add	x2, x2, #544    ; 0xbd220 .data.rel.ro
   2d0a8:      	str	x2, [x21]
   2d0ac:      	cmp	x0, x1
   2d0b0:      	b.eq	0x2d0c0 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xb00>
   2d0b4:      	ldr	x1, [sp, #216]
   2d0b8:      	add	x1, x1, #1    ; 0x85001 "y value: "
   2d0bc:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2d0c0:      	ldr	x0, [sp, #232]
   2d0c4:      	add	x1, sp, #248
   2d0c8:      	cmp	x0, x1
   2d0cc:      	b.eq	0x2d0dc <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xb1c>
   2d0d0:      	ldr	x1, [sp, #248]
   2d0d4:      	add	x1, x1, #1    ; 0x85001 "y value: "
   2d0d8:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2d0dc:      	adrp	x2, 0x30000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xb28>
   2d0e0:      	adrp	x1, 0xbb000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xd58>
   2d0e4:      	mov	x0, x21
   2d0e8:      	add	x2, x2, #864
   2d0ec:      	add	x1, x1, #3504    ; 0xbbdb0 .data.rel.ro
   2d0f0:      	bl	0x1db50 <$x+0xf70>    ; __cxa_throw@CXXABI_1.3
   2d0f4:      	mov	x0, #16
   2d0f8:      	cmp	w23, #1
   2d0fc:      	b.eq	0x2d198 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xbd8>
   2d100:      	bl	0x1d050 <$x+0x470>    ; __cxa_allocate_exception@CXXABI_1.3
   2d104:      	add	x19, sp, #232
   2d108:      	mov	x21, x0
   2d10c:      	mov	x8, x19
   2d110:      	mov	w0, w23
   2d114:      	bl	0x451d0 <std::__cxx11::to_string(int)>
   2d118:      	add	x20, sp, #200
   2d11c:      	adrp	x1, 0x85000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xcbc>
   2d120:      	mov	x0, x19
   2d124:      	mov	x8, x20
   2d128:      	add	x1, x1, #208    ; 0x850d0 " operations timed out while waiting for completion"
   2d12c:      	bl	0x5a740 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >&&, char const*)>
   2d130:      	mov	x1, x20
   2d134:      	mov	x0, x21
   2d138:      	bl	0x1d6b0 <$x+0xad0>    ; std::runtime_error::runtime_error(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@GLIBCXX_3.4.21
   2d13c:      	ldr	x0, [sp, #200]
   2d140:      	adrp	x2, 0xbd000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xdc0>
   2d144:      	add	x1, sp, #216
   2d148:      	add	x2, x2, #544    ; 0xbd220 .data.rel.ro
   2d14c:      	str	x2, [x21]
   2d150:      	cmp	x0, x1
   2d154:      	b.eq	0x2d164 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xba4>
   2d158:      	ldr	x1, [sp, #216]
   2d15c:      	add	x1, x1, #1    ; 0x85001 "y value: "
   2d160:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2d164:      	ldr	x0, [sp, #232]
   2d168:      	add	x1, sp, #248
   2d16c:      	cmp	x0, x1
   2d170:      	b.eq	0x2d180 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xbc0>
   2d174:      	ldr	x1, [sp, #248]
   2d178:      	add	x1, x1, #1    ; 0x85001 "y value: "
   2d17c:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2d180:      	adrp	x2, 0x30000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xbcc>
   2d184:      	adrp	x1, 0xbb000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xdfc>
   2d188:      	mov	x0, x21
   2d18c:      	add	x2, x2, #864
   2d190:      	add	x1, x1, #3504    ; 0xbbdb0 .data.rel.ro
   2d194:      	bl	0x1db50 <$x+0xf70>    ; __cxa_throw@CXXABI_1.3
   2d198:      	bl	0x1d050 <$x+0x470>    ; __cxa_allocate_exception@CXXABI_1.3
   2d19c:      	mov	x21, x0
   2d1a0:      	adrp	x1, 0x85000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xd40>
   2d1a4:      	add	x1, x1, #152    ; 0x85098 "Operation timed out while waiting for completion"
   2d1a8:      	bl	0x1dd10 <$x+0x1130>    ; std::runtime_error::runtime_error(char const*)@GLIBCXX_3.4.21
   2d1ac:      	adrp	x3, 0xbd000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xe2c>
   2d1b0:      	add	x3, x3, #544    ; 0xbd220 .data.rel.ro
   2d1b4:      	str	x3, [x21]
   2d1b8:      	adrp	x2, 0x30000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xc04>
   2d1bc:      	adrp	x1, 0xbb000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xe34>
   2d1c0:      	mov	x0, x21
   2d1c4:      	add	x2, x2, #864
   2d1c8:      	add	x1, x1, #3504    ; 0xbbdb0 .data.rel.ro
   2d1cc:      	bl	0x1db50 <$x+0xf70>    ; __cxa_throw@CXXABI_1.3
   2d1d0:      	mov	x19, x0
   2d1d4:      	mov	x20, x1
   2d1d8:      	mov	x0, x21
   2d1dc:      	bl	0x1d200 <$x+0x620>    ; __cxa_free_exception@CXXABI_1.3
   2d1e0:      	b	0x2ce9c <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x8dc>
   2d1e4:      	mov	x20, x0
   2d1e8:      	mov	x21, x1
   2d1ec:      	mov	x0, x22
   2d1f0:      	bl	0x1d200 <$x+0x620>    ; __cxa_free_exception@CXXABI_1.3
   2d1f4:      	cbnz	x19, 0x2cf14 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x954>
   2d1f8:      	b	0x2cf1c <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x95c>
   2d1fc:      	mov	x20, x0
   2d200:      	mov	x21, x1
   2d204:      	cbnz	x19, 0x2cf44 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x984>
   2d208:      	b	0x2cf4c <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x98c>
   2d20c:      	mov	x20, x0
   2d210:      	mov	x21, x1
   2d214:      	mov	x0, x22
   2d218:      	bl	0x1d200 <$x+0x620>    ; __cxa_free_exception@CXXABI_1.3
   2d21c:      	b	0x2cf14 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x954>
   2d220:      	cmp	w0, #1
   2d224:      	b.eq	0x2d2cc <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xd0c>
   2d228:      	mov	x0, #16
   2d22c:      	str	w1, [sp, #12]
   2d230:      	bl	0x1d050 <$x+0x470>    ; __cxa_allocate_exception@CXXABI_1.3
   2d234:      	add	x19, sp, #232
   2d238:      	ldr	w1, [sp, #12]
   2d23c:      	mov	x21, x0
   2d240:      	mov	x8, x19
   2d244:      	mov	w0, w1
   2d248:      	bl	0x451d0 <std::__cxx11::to_string(int)>
   2d24c:      	add	x20, sp, #200
   2d250:      	adrp	x1, 0x85000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xdf0>
   2d254:      	mov	x0, x19
   2d258:      	mov	x8, x20
   2d25c:      	add	x1, x1, #208    ; 0x850d0 " operations timed out while waiting for completion"
   2d260:      	bl	0x5a740 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >&&, char const*)>
   2d264:      	mov	x1, x20
   2d268:      	mov	x0, x21
   2d26c:      	bl	0x1d6b0 <$x+0xad0>    ; std::runtime_error::runtime_error(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@GLIBCXX_3.4.21
   2d270:      	ldr	x0, [sp, #200]
   2d274:      	adrp	x2, 0xbd000 <wujihand_driver::WujiHandDriverNode::go_home_status_callback(std::shared_ptr<std_msgs::msg::String_<std::allocator<void> > >)+0x34>
   2d278:      	add	x1, sp, #216
   2d27c:      	add	x2, x2, #544    ; 0xbd220 .data.rel.ro
   2d280:      	str	x2, [x21]
   2d284:      	cmp	x0, x1
   2d288:      	b.eq	0x2d298 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xcd8>
   2d28c:      	ldr	x1, [sp, #216]
   2d290:      	add	x1, x1, #1    ; 0x85001 "y value: "
   2d294:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2d298:      	ldr	x0, [sp, #232]
   2d29c:      	add	x1, sp, #248
   2d2a0:      	cmp	x0, x1
   2d2a4:      	b.eq	0x2d2b4 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xcf4>
   2d2a8:      	ldr	x1, [sp, #248]
   2d2ac:      	add	x1, x1, #1    ; 0x85001 "y value: "
   2d2b0:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2d2b4:      	adrp	x2, 0x30000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xd00>
   2d2b8:      	adrp	x1, 0xbb000 <wujihand_driver::WujiHandDriverNode::go_home_status_callback(std::shared_ptr<std_msgs::msg::String_<std::allocator<void> > >)+0x70>
   2d2bc:      	mov	x0, x21
   2d2c0:      	add	x2, x2, #864
   2d2c4:      	add	x1, x1, #3504    ; 0xbbdb0 .data.rel.ro
   2d2c8:      	bl	0x1db50 <$x+0xf70>    ; __cxa_throw@CXXABI_1.3
   2d2cc:      	mov	x0, #16
   2d2d0:      	bl	0x1d050 <$x+0x470>    ; __cxa_allocate_exception@CXXABI_1.3
   2d2d4:      	adrp	x1, 0x85000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xe74>
   2d2d8:      	mov	x21, x0
   2d2dc:      	add	x1, x1, #152    ; 0x85098 "Operation timed out while waiting for completion"
   2d2e0:      	bl	0x1dd10 <$x+0x1130>    ; std::runtime_error::runtime_error(char const*)@GLIBCXX_3.4.21
   2d2e4:      	adrp	x3, 0xbd000 <wujihand_driver::WujiHandDriverNode::go_home_status_callback(std::shared_ptr<std_msgs::msg::String_<std::allocator<void> > >)+0xa4>
   2d2e8:      	add	x3, x3, #544    ; 0xbd220 .data.rel.ro
   2d2ec:      	str	x3, [x21]
   2d2f0:      	adrp	x2, 0x30000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xd3c>
   2d2f4:      	adrp	x1, 0xbb000 <wujihand_driver::WujiHandDriverNode::go_home_status_callback(std::shared_ptr<std_msgs::msg::String_<std::allocator<void> > >)+0xac>
   2d2f8:      	mov	x0, x21
   2d2fc:      	add	x2, x2, #864
   2d300:      	add	x1, x1, #3504    ; 0xbbdb0 .data.rel.ro
   2d304:      	bl	0x1db50 <$x+0xf70>    ; __cxa_throw@CXXABI_1.3
   2d308:      	b	0x2d1d0 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xc10>
   2d30c:      	ldr	x3, [sp, #200]
   2d310:      	add	x2, sp, #216
   2d314:      	mov	x19, x0
   2d318:      	mov	x20, x1
   2d31c:      	cmp	x3, x2
   2d320:      	b.eq	0x2d334 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xd74>
   2d324:      	ldr	x1, [sp, #216]
   2d328:      	mov	x0, x3
   2d32c:      	add	x1, x1, #1    ; 0xbb001 .data.rel.ro
   2d330:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2d334:      	ldr	x0, [sp, #232]
   2d338:      	add	x1, sp, #248
   2d33c:      	cmp	x0, x1
   2d340:      	b.eq	0x2d1d8 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xc18>
   2d344:      	ldr	x1, [sp, #248]
   2d348:      	add	x1, x1, #1    ; 0xbb001 .data.rel.ro
   2d34c:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2d350:      	b	0x2d1d8 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xc18>
   2d354:      	mov	x19, x0
   2d358:      	mov	x20, x1
   2d35c:      	b	0x2d334 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xd74>
   2d360:      	b	0x2d1d0 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xc10>
   2d364:      	ldr	x1, [sp, #184]
   2d368:      	mov	x19, x0
   2d36c:      	cbz	x1, 0x2ceac <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x8ec>
   2d370:      	mov	x0, x1
   2d374:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2d378:      	b	0x2ceac <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x8ec>
   2d37c:      	ldr	x19, [x19]
   2d380:      	b	0x2ce4c <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x88c>
   2d384:      	mov	x19, x0
   2d388:      	ldr	x0, [sp, #56]
   2d38c:      	bl	0x1d570 <$x+0x990>    ; rclcpp::Time::~Time()
   2d390:      	mov	x0, x19
   2d394:      	bl	0x1cf10 <$x+0x330>    ; __cxa_begin_catch@CXXABI_1.3
   2d398:      	adrp	x3, 0xbe000 <wujihand_driver::WujiHandDriverNode::go_home_status_callback(std::shared_ptr<std_msgs::msg::String_<std::allocator<void> > >)+0x15c>
   2d39c:      	adrp	x0, 0x84000 <wujihand_driver::WujiHandDriverNode::go_home_status_callback(std::shared_ptr<std_msgs::msg::String_<std::allocator<void> > >)+0x78>
   2d3a0:      	mov	x2, #75
   2d3a4:      	add	x0, x0, #760    ; 0x842f8 "[rclcpp|logging.hpp] RCLCPP_WARN_THROTTLE could not get current time stamp
"
   2d3a8:      	ldr	x3, [x3, #4048]
   2d3ac:      	mov	x1, #1
   2d3b0:      	ldr	x3, [x3]
   2d3b4:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   2d3b8:      	bl	0x1da80 <$x+0xea0>    ; __cxa_end_catch@CXXABI_1.3
   2d3bc:      	adrp	x1, 0x85000 <wujihand_driver::WujiHandDriverNode::go_home_status_callback(std::shared_ptr<std_msgs::msg::String_<std::allocator<void> > >)+0x9c>
   2d3c0:      	adrp	x0, 0xbf000 <wujihand_driver::WujiHandDriverNode::go_home_status_callback(std::shared_ptr<std_msgs::msg::String_<std::allocator<void> > >)+0x188>
   2d3c4:      	add	x0, x0, #664    ; 0xbf298 .data
   2d3c8:      	add	x2, x1, #448    ; 0x851c0 .rodata
   2d3cc:      	adrp	x5, 0x84000 <wujihand_driver::WujiHandDriverNode::go_home_status_callback(std::shared_ptr<std_msgs::msg::String_<std::allocator<void> > >)+0xa8>
   2d3d0:      	adrp	x4, 0x84000 <wujihand_driver::WujiHandDriverNode::go_home_status_callback(std::shared_ptr<std_msgs::msg::String_<std::allocator<void> > >)+0xac>
   2d3d4:      	adrp	x3, 0x84000 <wujihand_driver::WujiHandDriverNode::go_home_status_callback(std::shared_ptr<std_msgs::msg::String_<std::allocator<void> > >)+0xb0>
   2d3d8:      	add	x0, x0, #432    ; 0xbf1b0 .data
   2d3dc:      	add	x5, x5, #840    ; 0x84348 "/src/Apex_Tools/native_ws/src/wujihand_driver/src/wujihand_driver_node.cpp"
   2d3e0:      	add	x4, x4, #1552    ; 0x84610 "operator()"
   2d3e4:      	add	x3, x3, #944    ; 0x843b0 "%s() at %s:%d getting current steady time failed
"
   2d3e8:      	mov	w6, #541
   2d3ec:      	mov	w1, #40
   2d3f0:      	bl	0x1d550 <$x+0x970>    ; rcutils_log
   2d3f4:      	mov	x19, #0
   2d3f8:      	adrp	x1, 0xbf000 <wujihand_driver::WujiHandDriverNode::go_home_status_callback(std::shared_ptr<std_msgs::msg::String_<std::allocator<void> > >)+0x1c0>
   2d3fc:      	b	0x2ce30 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x870>
   2d400:      	b	0x2d394 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xdd4>
   2d404:      	b	0x2d364 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xda4>
   2d408:      	mov	x19, x0
   2d40c:      	bl	0x1da80 <$x+0xea0>    ; __cxa_end_catch@CXXABI_1.3
   2d410:      	b	0x2ceac <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x8ec>
   2d414:      	b	0x2d354 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xd94>
   2d418:      	b	0x2d1d0 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xc10>
   2d41c:      	bl	0x1d050 <$x+0x470>    ; __cxa_allocate_exception@CXXABI_1.3
   2d420:      	mov	x21, x0
   2d424:      	adrp	x1, 0x85000 <wujihand_driver::WujiHandDriverNode::go_home_status_callback(std::shared_ptr<std_msgs::msg::String_<std::allocator<void> > >)+0x104>
   2d428:      	add	x1, x1, #152    ; 0x85098 "Operation timed out while waiting for completion"
   2d42c:      	bl	0x1dd10 <$x+0x1130>    ; std::runtime_error::runtime_error(char const*)@GLIBCXX_3.4.21
   2d430:      	adrp	x3, 0xbd000 <wujihand_driver::WujiHandDriverNode::go_home_status_callback(std::shared_ptr<std_msgs::msg::String_<std::allocator<void> > >)+0x1f0>
   2d434:      	add	x3, x3, #544    ; 0xbd220 .data.rel.ro
   2d438:      	str	x3, [x21]
   2d43c:      	adrp	x2, 0x30000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xe88>
   2d440:      	adrp	x1, 0xbb000 <wujihand_driver::WujiHandDriverNode::go_home_status_callback(std::shared_ptr<std_msgs::msg::String_<std::allocator<void> > >)+0x1f8>
   2d444:      	mov	x0, x21
   2d448:      	add	x2, x2, #864
   2d44c:      	add	x1, x1, #3504    ; 0xbbdb0 .data.rel.ro
   2d450:      	bl	0x1db50 <$x+0xf70>    ; __cxa_throw@CXXABI_1.3
   2d454:      	b	0x2d1d0 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xc10>
   2d458:      	b	0x2d30c <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xd4c>
   2d45c:      	b	0x2d354 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xd94>
   2d460:      	b	0x2d1d0 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xc10>
   2d464:      	b	0x2d30c <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xd4c>
   2d468:      	nop
   2d46c:      	nop

000000000002d470 <std::thread::_State_impl<std::thread::_Invoker<std::tuple<wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()> > >::_M_run()>:
   2d470:      	add	x0, x0, #8    ; 0xbf008 .data
   2d474:      	b	0x2c5c0 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const>
   2d478:      	nop
   2d47c:      	nop
