
xhand_node:	file format elf64-littleaarch64

Disassembly of section .text:

000000000005cd10 <XhandNode::tick()>:
   5cd10:      	stp	x29, x30, [sp, #-128]!
   5cd14:      	mov	x29, sp
   5cd18:      	stp	x19, x20, [sp, #16]
   5cd1c:      	stp	x23, x24, [sp, #48]
   5cd20:      	stp	x25, x26, [sp, #64]
   5cd24:      	stp	x27, x28, [sp, #80]
   5cd28:      	stp	d8, d9, [sp, #96]
   5cd2c:      	str	d10, [sp, #112]
   5cd30:      	sub	sp, sp, #3328
   5cd34:      	str	xzr, [sp, #1024]
   5cd38:      	adrp	x3, 0x8d000 <XhandNode::tick()+0xec>
   5cd3c:      	add	x8, sp, #944
   5cd40:      	str	x8, [sp, #32]
   5cd44:      	ldr	x3, [x3, #4048]
   5cd48:      	mov	x23, x0
   5cd4c:      	ldrb	w1, [x0, #992]
   5cd50:      	mov	w2, #1
   5cd54:      	ldr	x0, [x0, #1216]
   5cd58:      	ldr	x4, [x3]
   5cd5c:      	str	x4, [sp, #3320]
   5cd60:      	mov	x4, #0
   5cd64:      	bl	0x18f60 <$x+0xc10>    ; xhand_control::XHandControl::read_state(unsigned char, bool)
   5cd68:      	str	x21, [sp, #3360]
   5cd6c:      	ldr	w21, [sp, #944]
   5cd70:      	str	x22, [sp, #3368]
   5cd74:      	cmp	w21, #0
   5cd78:      	cbnz	w21, 0x5d4bc <XhandNode::tick()+0x7ac>
   5cd7c:      	mov	w0, #1
   5cd80:      	strb	w0, [x23, #995]
   5cd84:      	add	x19, sp, #360
   5cd88:      	add	x21, sp, #376
   5cd8c:      	adrp	x3, 0x61000 <XhandNode::tick()+0x90>
   5cd90:      	mov	x0, x19
   5cd94:      	add	x3, x3, #4016    ; 0x61fb0 .rodata
   5cd98:      	mov	x4, #0
   5cd9c:      	mov	x2, #0
   5cda0:      	mov	x1, #0
   5cda4:      	stp	xzr, x21, [sp, #352]
   5cda8:      	str	xzr, [sp, #368]
   5cdac:      	strb	wzr, [sp, #376]
   5cdb0:      	bl	0x18950 <$x+0x600>    ; std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_replace(unsigned long, unsigned long, char const*, unsigned long)@GLIBCXX_3.4.21
   5cdb4:      	movi	v0.4s, #0
   5cdb8:      	add	x1, sp, #560
   5cdbc:      	sub	x2, x1, #168
   5cdc0:      	add	x0, sp, #104
   5cdc4:      	mov	x8, x0
   5cdc8:      	add	x22, sp, #352
   5cdcc:      	str	x0, [sp, #16]
   5cdd0:      	mov	x0, x23
   5cdd4:      	stur	q0, [x1, #-104]
   5cdd8:      	stur	q0, [x1, #-88]
   5cddc:      	stp	q0, q0, [x2]
   5cde0:      	stp	q0, q0, [x2, #32]
   5cde4:      	str	q0, [sp, #128]
   5cde8:      	stp	xzr, xzr, [sp, #144]
   5cdec:      	str	q0, [sp, #160]
   5cdf0:      	str	xzr, [sp, #176]
   5cdf4:      	bl	0x19220 <$x+0xed0>    ; rclcpp::Node::now() const
   5cdf8:      	ldr	x21, [sp, #16]
   5cdfc:      	mov	x0, x21
   5ce00:      	bl	0x19130 <$x+0xde0>    ; rclcpp::Time::operator builtin_interfaces::msg::Time_<std::allocator<void> >() const
   5ce04:      	add	x20, sp, #656
   5ce08:      	add	x28, x23, #896
   5ce0c:      	str	x20, [sp, #24]
   5ce10:      	add	x22, sp, #352
   5ce14:      	str	x0, [sp, #352]
   5ce18:      	mov	x0, x21
   5ce1c:      	bl	0x18b00 <$x+0x7b0>    ; rclcpp::Time::~Time()
   5ce20:      	adrp	x0, 0x63000 <XhandNode::tick()+0x12c>
   5ce24:      	mov	x1, x28
   5ce28:      	mov	x8, x20
   5ce2c:      	add	x0, x0, #1160    ; 0x63488 "xhand_"
   5ce30:      	bl	0x2e8e0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(char const*, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   5ce34:      	mov	x0, x19
   5ce38:      	mov	x1, x20
   5ce3c:      	bl	0x1acf0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::operator=(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >&&) (.isra.0)>
   5ce40:      	add	x25, sp, #672
   5ce44:      	ldr	x0, [sp, #656]
   5ce48:      	cmp	x0, x25
   5ce4c:      	b.eq	0x5ce5c <XhandNode::tick()+0x14c>
   5ce50:      	ldr	x1, [sp, #672]
   5ce54:      	add	x1, x1, #1
   5ce58:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5ce5c:      	adrp	x0, 0x63000 <XhandNode::tick()+0x168>
   5ce60:      	add	x0, x0, #1168    ; 0x63490 "_joint_"
   5ce64:      	str	x0, [sp, #8]
   5ce68:      	add	x0, x23, #1056
   5ce6c:      	str	x0, [sp]
   5ce70:      	mov	x0, #70368744177664
   5ce74:      	movk	x0, #16527, lsl #48
   5ce78:      	adrp	x24, 0x69000 <XhandNode::tick()+0x19c>
   5ce7c:      	add	x20, sp, #1112
   5ce80:      	add	x24, x24, #3960    ; 0x69f78 "00010203040506070809101112131415161718192021222324252627282930313233343536373839404142434445464748495051525354555657585960616263646566676869707172737475767778798081828384858687888990919293949596979899"
   5ce84:      	add	x27, sp, #216
   5ce88:      	mov	w1, #2139095039
   5ce8c:      	fmov	d8, x0
   5ce90:      	fmov	s9, w1
   5ce94:      	mov	x0, #9218868437227405311
   5ce98:      	mov	x19, #0
   5ce9c:      	fmov	d10, x0
   5cea0:      	ldrb	w0, [x20]
   5cea4:      	ldur	s0, [x20, #2]
   5cea8:      	cmp	x0, x19
   5ceac:      	b.eq	0x5d1dc <XhandNode::tick()+0x4cc>
   5ceb0:      	strb	wzr, [x23, #995]
   5ceb4:      	fcvt	d0, s0
   5ceb8:      	adrp	x0, 0x63000 <XhandNode::tick()+0x1c4>
   5cebc:      	ldr	x2, [sp]
   5cec0:      	mov	x8, x27
   5cec4:      	add	x22, sp, #352
   5cec8:      	mov	x1, x28
   5cecc:      	add	x0, x0, #1160    ; 0x63488 "xhand_"
   5ced0:      	str	d0, [x2, x19, lsl #3]
   5ced4:      	bl	0x2e8e0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(char const*, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   5ced8:      	ldr	x1, [sp, #224]
   5cedc:      	mov	x0, #4611686018427387903
   5cee0:      	sub	x0, x0, x1
   5cee4:      	cmp	x0, #6
   5cee8:      	b.ls	0x5e2dc <XhandNode::tick()+0x15cc>
   5ceec:      	ldr	x1, [sp, #8]
   5cef0:      	mov	x0, x27
   5cef4:      	mov	x2, #7
   5cef8:      	bl	0x18cb0 <$x+0x960>    ; std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_append(char const*, unsigned long)@GLIBCXX_3.4.21
   5cefc:      	mov	x2, x0
   5cf00:      	add	x21, sp, #264
   5cf04:      	str	x21, [sp, #248]
   5cf08:      	ldr	x1, [x2], #16
   5cf0c:      	cmp	x1, x2
   5cf10:      	b.eq	0x5d228 <XhandNode::tick()+0x518>
   5cf14:      	str	x1, [sp, #248]
   5cf18:      	ldr	x1, [x0, #16]
   5cf1c:      	str	x1, [sp, #264]
   5cf20:      	ldr	x1, [x0, #8]
   5cf24:      	cmp	x19, #9
   5cf28:      	str	x1, [sp, #256]
   5cf2c:      	add	x26, sp, #488
   5cf30:      	stp	x2, xzr, [x0]
   5cf34:      	cset	x1, hi
   5cf38:      	add	x22, sp, #504
   5cf3c:      	strb	wzr, [x0, #16]
   5cf40:      	add	x1, x1, #1
   5cf44:      	mov	x0, x26
   5cf48:      	mov	w2, #0
   5cf4c:      	str	x22, [sp, #488]
   5cf50:      	bl	0x18a20 <$x+0x6d0>    ; std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_construct(unsigned long, char)@GLIBCXX_3.4.21
   5cf54:      	ldr	x1, [sp, #488]
   5cf58:      	cmp	x19, #9
   5cf5c:      	b.ls	0x5d21c <XhandNode::tick()+0x50c>
   5cf60:      	ldrb	w0, [x24, #1]
   5cf64:      	strb	w0, [x1, #1]
   5cf68:      	ldrb	w0, [x24]
   5cf6c:      	strb	w0, [x1]
   5cf70:      	mov	x6, #15
   5cf74:      	ldp	x3, x4, [sp, #248]
   5cf78:      	ldp	x1, x2, [sp, #488]
   5cf7c:      	ldr	x0, [sp, #264]
   5cf80:      	cmp	x3, x21
   5cf84:      	csel	x0, x0, x6, ne
   5cf88:      	add	x5, x4, x2
   5cf8c:      	cmp	x5, x0
   5cf90:      	b.ls	0x5cfa8 <XhandNode::tick()+0x298>
   5cf94:      	ldr	x0, [sp, #504]
   5cf98:      	cmp	x1, x22
   5cf9c:      	csel	x0, x0, x6, ne
   5cfa0:      	cmp	x5, x0
   5cfa4:      	b.ls	0x5d298 <XhandNode::tick()+0x588>
   5cfa8:      	add	x0, sp, #248
   5cfac:      	bl	0x18cb0 <$x+0x960>    ; std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_append(char const*, unsigned long)@GLIBCXX_3.4.21
   5cfb0:      	mov	x1, x0
   5cfb4:      	str	x25, [sp, #656]
   5cfb8:      	ldr	x2, [x1], #16
   5cfbc:      	cmp	x2, x1
   5cfc0:      	b.eq	0x5d238 <XhandNode::tick()+0x528>
   5cfc4:      	str	x2, [sp, #656]
   5cfc8:      	ldr	x2, [x0, #16]
   5cfcc:      	str	x2, [sp, #672]
   5cfd0:      	ldr	x2, [x0, #8]
   5cfd4:      	str	x2, [sp, #664]
   5cfd8:      	strb	wzr, [x0, #16]
   5cfdc:      	stp	x1, xzr, [x0]
   5cfe0:      	ldp	x1, x0, [sp, #400]
   5cfe4:      	cmp	x1, x0
   5cfe8:      	b.eq	0x5d260 <XhandNode::tick()+0x550>
   5cfec:      	add	x0, x1, #16
   5cff0:      	str	x0, [x1]
   5cff4:      	ldr	x0, [sp, #656]
   5cff8:      	cmp	x0, x25
   5cffc:      	b.eq	0x5d288 <XhandNode::tick()+0x578>
   5d000:      	str	x0, [x1]
   5d004:      	ldr	x0, [sp, #672]
   5d008:      	str	x0, [x1, #16]
   5d00c:      	ldr	x0, [sp, #400]
   5d010:      	ldr	x2, [sp, #664]
   5d014:      	str	x2, [x1, #8]
   5d018:      	add	x0, x0, #32    ; 0x63020 "thumb_delay_enabled"
   5d01c:      	str	x0, [sp, #400]
   5d020:      	ldr	x0, [sp, #488]
   5d024:      	cmp	x0, x22
   5d028:      	b.eq	0x5d038 <XhandNode::tick()+0x328>
   5d02c:      	ldr	x1, [sp, #504]
   5d030:      	add	x1, x1, #1
   5d034:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5d038:      	ldr	x0, [sp, #248]
   5d03c:      	cmp	x0, x21
   5d040:      	b.eq	0x5d050 <XhandNode::tick()+0x340>
   5d044:      	ldr	x1, [sp, #264]
   5d048:      	add	x1, x1, #1
   5d04c:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5d050:      	ldr	x0, [sp, #216]
   5d054:      	add	x21, sp, #232
   5d058:      	cmp	x0, x21
   5d05c:      	b.eq	0x5d06c <XhandNode::tick()+0x35c>
   5d060:      	ldr	x1, [sp, #232]
   5d064:      	add	x1, x1, #1
   5d068:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5d06c:      	ldur	s0, [x20, #2]
   5d070:      	ldp	x1, x0, [sp, #424]
   5d074:      	fcvt	d0, s0
   5d078:      	str	d0, [sp, #104]
   5d07c:      	cmp	x1, x0
   5d080:      	b.eq	0x5d2d4 <XhandNode::tick()+0x5c4>
   5d084:      	str	d0, [x1], #8
   5d088:      	str	x1, [sp, #424]
   5d08c:      	ldrsh	w0, [x20, #18]
   5d090:      	scvtf	d0, w0
   5d094:      	ldp	x1, x0, [sp, #448]
   5d098:      	fdiv	d0, d0, d8
   5d09c:      	str	d0, [sp, #104]
   5d0a0:      	cmp	x1, x0
   5d0a4:      	b.eq	0x5d2c0 <XhandNode::tick()+0x5b0>
   5d0a8:      	str	d0, [x1], #8
   5d0ac:      	str	x1, [sp, #448]
   5d0b0:      	ldrsh	w0, [x20, #6]
   5d0b4:      	ldp	x1, x2, [sp, #168]
   5d0b8:      	scvtf	s0, w0
   5d0bc:      	str	s0, [sp, #104]
   5d0c0:      	cmp	x1, x2
   5d0c4:      	b.eq	0x5d2ac <XhandNode::tick()+0x59c>
   5d0c8:      	str	s0, [x1], #4
   5d0cc:      	str	x1, [sp, #168]
   5d0d0:      	add	x19, x19, #1
   5d0d4:      	add	x20, x20, #24
   5d0d8:      	add	x24, x24, #2    ; 0x69002 "_msgs3msg8Float32_ISaIvEEEERKN6rclcpp11MessageInfoEE"
   5d0dc:      	cmp	x19, #12
   5d0e0:      	b.ne	0x5cea0 <XhandNode::tick()+0x190>
   5d0e4:      	ldrb	w0, [x23, #995]
   5d0e8:      	cbz	w0, 0x5d2e8 <XhandNode::tick()+0x5d8>
   5d0ec:      	ldr	x0, [x23, #1032]
   5d0f0:      	add	x22, sp, #352
   5d0f4:      	add	x0, x0, #1    ; 0x63001 "_deg_s"
   5d0f8:      	str	x0, [x23, #1032]
   5d0fc:      	bl	0x19000 <$x+0xcb0>    ; std::chrono::_V2::steady_clock::now()@GLIBCXX_3.4.19
   5d100:      	scvtf	d0, x0
   5d104:      	mov	x1, #225833675390976
   5d108:      	movk	x1, #16845, lsl #48
   5d10c:      	fmov	d1, x1
   5d110:      	ldr	x20, [x23, #1240]
   5d114:      	fdiv	d0, d0, d1
   5d118:      	ldrb	w0, [x20, #112]
   5d11c:      	str	d0, [x23, #1008]
   5d120:      	cbz	w0, 0x5e128 <XhandNode::tick()+0x1418>
   5d124:      	mov	x0, #136
   5d128:      	bl	0x18560 <$x+0x210>    ; operator new(unsigned long)@GLIBCXX_3.4
   5d12c:      	mov	x19, x0
   5d130:      	mov	x1, x22
   5d134:      	bl	0x3d360 <sensor_msgs::msg::JointState_<std::allocator<void> >::JointState_(sensor_msgs::msg::JointState_<std::allocator<void> > const&)>
   5d138:      	ldrb	w0, [x20, #112]
   5d13c:      	stp	xzr, x19, [sp, #56]
   5d140:      	cbz	w0, 0x5d6d0 <XhandNode::tick()+0x9c0>
   5d144:      	mov	x0, x20
   5d148:      	bl	0x191a0 <$x+0xe50>    ; rclcpp::PublisherBase::get_subscription_count() const
   5d14c:      	mov	x19, x0
   5d150:      	mov	x0, x20
   5d154:      	bl	0x18bd0 <$x+0x880>    ; rclcpp::PublisherBase::get_intra_process_subscription_count() const
   5d158:      	ldr	x2, [sp, #64]
   5d15c:      	str	xzr, [sp, #64]
   5d160:      	cmp	x19, x0
   5d164:      	add	x1, x20, #120
   5d168:      	ldr	x0, [sp, #16]
   5d16c:      	b.ls	0x5e16c <XhandNode::tick()+0x145c>
   5d170:      	str	x2, [sp, #72]
   5d174:      	bl	0x21d50 <std::__shared_ptr<rclcpp::experimental::IntraProcessManager, (__gnu_cxx::_Lock_policy)2>::__shared_ptr(std::__weak_ptr<rclcpp::experimental::IntraProcessManager, (__gnu_cxx::_Lock_policy)2> const&, std::nothrow_t) (.constprop.0)>
   5d178:      	ldr	x0, [sp, #104]
   5d17c:      	cbz	x0, 0x5e404 <XhandNode::tick()+0x16f4>
   5d180:      	ldr	x4, [sp, #72]
   5d184:      	cbz	x4, 0x5e49c <XhandNode::tick()+0x178c>
   5d188:      	ldr	x1, [x20, #136]
   5d18c:      	add	x19, sp, #80
   5d190:      	mov	x2, x19
   5d194:      	add	x8, sp, #88
   5d198:      	add	x3, x20, #482
   5d19c:      	stp	xzr, x4, [sp, #72]
   5d1a0:      	bl	0x4c740 <std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > const> rclcpp::experimental::IntraProcessManager::do_intra_process_publish_and_return_shared<sensor_msgs::msg::JointState_<std::allocator<void> >, sensor_msgs::msg::JointState_<std::allocator<void> >, std::allocator<void>, std::default_delete<sensor_msgs::msg::JointState_<std::allocator<void> > > >(unsigned long, std::unique_ptr<sensor_msgs::msg::JointState_<std::allocator<void> >, std::default_delete<sensor_msgs::msg::JointState_<std::allocator<void> > > >, rclcpp::allocator::AllocRebind<sensor_msgs::msg::JointState_<std::allocator<void> > >::allocator_type&)>
   5d1a4:      	mov	x0, x19
   5d1a8:      	bl	0x3c650 <std::unique_ptr<sensor_msgs::msg::JointState_<std::allocator<void> >, std::default_delete<sensor_msgs::msg::JointState_<std::allocator<void> > > >::~unique_ptr()>
   5d1ac:      	ldr	x0, [sp, #112]
   5d1b0:      	cbz	x0, 0x5d1b8 <XhandNode::tick()+0x4a8>
   5d1b4:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5d1b8:      	add	x0, sp, #72
   5d1bc:      	bl	0x3c650 <std::unique_ptr<sensor_msgs::msg::JointState_<std::allocator<void> >, std::default_delete<sensor_msgs::msg::JointState_<std::allocator<void> > > >::~unique_ptr()>
   5d1c0:      	ldr	x1, [sp, #88]
   5d1c4:      	mov	x0, x20
   5d1c8:      	bl	0x3c540 <rclcpp::Publisher<sensor_msgs::msg::JointState_<std::allocator<void> >, std::allocator<void> >::do_inter_process_publish(sensor_msgs::msg::JointState_<std::allocator<void> > const&)>
   5d1cc:      	ldr	x0, [sp, #96]
   5d1d0:      	cbz	x0, 0x5d6dc <XhandNode::tick()+0x9cc>
   5d1d4:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5d1d8:      	b	0x5d6dc <XhandNode::tick()+0x9cc>
   5d1dc:      	fabs	s1, s0
   5d1e0:      	fcmp	s1, s9
   5d1e4:      	b.hi	0x5ceb0 <XhandNode::tick()+0x1a0>
   5d1e8:      	ldrsh	w0, [x20, #18]
   5d1ec:      	scvtf	d1, w0
   5d1f0:      	fdiv	d1, d1, d8
   5d1f4:      	fabs	d1, d1
   5d1f8:      	fcmp	d1, d10
   5d1fc:      	b.hi	0x5ceb0 <XhandNode::tick()+0x1a0>
   5d200:      	ldrh	w0, [x20, #12]
   5d204:      	cbnz	w0, 0x5ceb0 <XhandNode::tick()+0x1a0>
   5d208:      	ldrh	w0, [x20, #14]
   5d20c:      	cbnz	w0, 0x5ceb0 <XhandNode::tick()+0x1a0>
   5d210:      	ldrh	w0, [x20, #16]
   5d214:      	cbz	w0, 0x5ceb4 <XhandNode::tick()+0x1a4>
   5d218:      	b	0x5ceb0 <XhandNode::tick()+0x1a0>
   5d21c:      	add	w0, w19, #48
   5d220:      	and	w0, w0, #0xff
   5d224:      	b	0x5cf6c <XhandNode::tick()+0x25c>
   5d228:      	add	x1, sp, #512
   5d22c:      	ldp	x4, x5, [x0, #16]
   5d230:      	stp	x4, x5, [x1, #-248]
   5d234:      	b	0x5cf20 <XhandNode::tick()+0x210>
   5d238:      	add	x4, sp, #560
   5d23c:      	ldp	x2, x3, [x0, #16]
   5d240:      	stp	x2, x3, [x4, #112]
   5d244:      	ldr	x2, [x0, #8]
   5d248:      	str	x2, [sp, #664]
   5d24c:      	strb	wzr, [x0, #16]
   5d250:      	stp	x1, xzr, [x0]
   5d254:      	ldp	x1, x0, [sp, #400]
   5d258:      	cmp	x1, x0
   5d25c:      	b.ne	0x5cfec <XhandNode::tick()+0x2dc>
   5d260:      	ldr	x2, [sp, #24]
   5d264:      	add	x0, sp, #392
   5d268:      	bl	0x3ce70 <void std::vector<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::allocator<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > > >::_M_realloc_insert<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >(__gnu_cxx::__normal_iterator<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >*, std::vector<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::allocator<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > > > >, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >&&)>
   5d26c:      	ldr	x0, [sp, #656]
   5d270:      	cmp	x0, x25
   5d274:      	b.eq	0x5d020 <XhandNode::tick()+0x310>
   5d278:      	ldr	x1, [sp, #672]
   5d27c:      	add	x1, x1, #1
   5d280:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5d284:      	b	0x5d020 <XhandNode::tick()+0x310>
   5d288:      	add	x0, sp, #560
   5d28c:      	ldp	x2, x3, [x0, #112]
   5d290:      	stp	x2, x3, [x1, #16]
   5d294:      	b	0x5d00c <XhandNode::tick()+0x2fc>
   5d298:      	mov	x0, x26
   5d29c:      	mov	x2, #0
   5d2a0:      	mov	x1, #0
   5d2a4:      	bl	0x18950 <$x+0x600>    ; std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_replace(unsigned long, unsigned long, char const*, unsigned long)@GLIBCXX_3.4.21
   5d2a8:      	b	0x5cfb0 <XhandNode::tick()+0x2a0>
   5d2ac:      	ldr	x2, [sp, #16]
   5d2b0:      	add	x22, sp, #352
   5d2b4:      	add	x0, sp, #160
   5d2b8:      	bl	0x3d1c0 <void std::vector<float, std::allocator<float> >::_M_realloc_insert<float>(__gnu_cxx::__normal_iterator<float*, std::vector<float, std::allocator<float> > >, float&&)>
   5d2bc:      	b	0x5d0d0 <XhandNode::tick()+0x3c0>
   5d2c0:      	ldr	x2, [sp, #16]
   5d2c4:      	add	x22, sp, #352
   5d2c8:      	add	x0, sp, #440
   5d2cc:      	bl	0x3d090 <void std::vector<double, std::allocator<double> >::_M_realloc_insert<double>(__gnu_cxx::__normal_iterator<double*, std::vector<double, std::allocator<double> > >, double&&)>
   5d2d0:      	b	0x5d0b0 <XhandNode::tick()+0x3a0>
   5d2d4:      	ldr	x2, [sp, #16]
   5d2d8:      	add	x22, sp, #352
   5d2dc:      	add	x0, sp, #416
   5d2e0:      	bl	0x3d090 <void std::vector<double, std::allocator<double> >::_M_realloc_insert<double>(__gnu_cxx::__normal_iterator<double*, std::vector<double, std::allocator<double> > >, double&&)>
   5d2e4:      	b	0x5d08c <XhandNode::tick()+0x37c>
   5d2e8:      	ldr	x0, [x23, #1040]
   5d2ec:      	adrp	x1, 0x63000 <XhandNode::tick()+0x5f4>
   5d2f0:      	add	x22, sp, #352
   5d2f4:      	add	x1, x1, #1176    ; 0x63498 "joint ID, nonfinite feedback or device error"
   5d2f8:      	add	x0, x0, #1    ; 0x63001 "_deg_s"
   5d2fc:      	str	x0, [x23, #1040]
   5d300:      	ldr	x0, [sp, #24]
   5d304:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   5d308:      	ldr	x0, [x23, #1200]
   5d30c:      	ldrb	w1, [x0]
   5d310:      	cbz	w1, 0x5d318 <XhandNode::tick()+0x608>
   5d314:      	str	wzr, [x0, #4]
   5d318:      	ldr	x2, [x23, #1192]
   5d31c:      	mov	w3, #256
   5d320:      	ldr	x1, [sp, #24]
   5d324:      	movk	w3, #1, lsl #16
   5d328:      	str	w3, [x2, #528]
   5d32c:      	add	x0, x23, #960
   5d330:      	strh	wzr, [x2, #532]
   5d334:      	bl	0x19300 <$x+0xfb0>    ; std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_assign(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@G
   5d338:      	ldr	x0, [sp, #656]
   5d33c:      	cmp	x0, x25
   5d340:      	b.eq	0x5d350 <XhandNode::tick()+0x640>
   5d344:      	ldr	x1, [sp, #672]
   5d348:      	add	x1, x1, #1    ; 0x63001 "_deg_s"
   5d34c:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5d350:      	add	x22, sp, #352
   5d354:      	mov	x0, x23
   5d358:      	bl	0x47830 <XhandNode::publish_status()>
   5d35c:      	ldr	x0, [sp, #160]
   5d360:      	cbz	x0, 0x5d370 <XhandNode::tick()+0x660>
   5d364:      	ldr	x1, [sp, #176]
   5d368:      	sub	x1, x1, x0
   5d36c:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5d370:      	ldp	x19, x20, [sp, #128]
   5d374:      	cmp	x19, x20
   5d378:      	b.eq	0x5d3ac <XhandNode::tick()+0x69c>
   5d37c:      	nop
   5d380:      	mov	x1, x19
   5d384:      	ldr	x0, [x1], #16
   5d388:      	cmp	x0, x1
   5d38c:      	b.eq	0x5d49c <XhandNode::tick()+0x78c>
   5d390:      	ldr	x1, [x19, #16]
   5d394:      	add	x19, x19, #40
   5d398:      	add	x1, x1, #1    ; 0x63001 "_deg_s"
   5d39c:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5d3a0:      	cmp	x19, x20
   5d3a4:      	b.ne	0x5d380 <XhandNode::tick()+0x670>
   5d3a8:      	ldr	x20, [sp, #128]
   5d3ac:      	cbz	x20, 0x5d3c0 <XhandNode::tick()+0x6b0>
   5d3b0:      	ldr	x1, [sp, #144]
   5d3b4:      	mov	x0, x20
   5d3b8:      	sub	x1, x1, x20
   5d3bc:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5d3c0:      	add	x0, sp, #352
   5d3c4:      	bl	0x2d980 <sensor_msgs::msg::JointState_<std::allocator<void> >::~JointState_()>
   5d3c8:      	ldr	x0, [sp, #1080]
   5d3cc:      	add	x1, sp, #1096
   5d3d0:      	cmp	x0, x1
   5d3d4:      	b.eq	0x5d3e4 <XhandNode::tick()+0x6d4>
   5d3d8:      	ldr	x1, [sp, #1096]
   5d3dc:      	add	x1, x1, #1    ; 0x63001 "_deg_s"
   5d3e0:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5d3e4:      	ldr	x0, [sp, #1048]
   5d3e8:      	add	x1, sp, #1064
   5d3ec:      	cmp	x0, x1
   5d3f0:      	b.eq	0x5d400 <XhandNode::tick()+0x6f0>
   5d3f4:      	ldr	x1, [sp, #1064]
   5d3f8:      	add	x1, x1, #1    ; 0x63001 "_deg_s"
   5d3fc:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5d400:      	ldr	x0, [sp, #1016]
   5d404:      	add	x1, sp, #1032
   5d408:      	cmp	x0, x1
   5d40c:      	b.eq	0x5d41c <XhandNode::tick()+0x70c>
   5d410:      	ldr	x1, [sp, #1032]
   5d414:      	add	x1, x1, #1    ; 0x63001 "_deg_s"
   5d418:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5d41c:      	ldr	x0, [sp, #984]
   5d420:      	add	x1, sp, #1000
   5d424:      	cmp	x0, x1
   5d428:      	b.eq	0x5d438 <XhandNode::tick()+0x728>
   5d42c:      	ldr	x1, [sp, #1000]
   5d430:      	add	x1, x1, #1    ; 0x63001 "_deg_s"
   5d434:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5d438:      	ldr	x0, [sp, #952]
   5d43c:      	add	x1, sp, #968
   5d440:      	cmp	x0, x1
   5d444:      	b.eq	0x5d4b0 <XhandNode::tick()+0x7a0>
   5d448:      	ldr	x1, [sp, #968]
   5d44c:      	add	x1, x1, #1    ; 0x63001 "_deg_s"
   5d450:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5d454:      	ldr	x21, [sp, #3360]
   5d458:      	ldr	x22, [sp, #3368]
   5d45c:      	adrp	x0, 0x8d000 <XhandNode::tick()+0x80c>
   5d460:      	ldr	x0, [x0, #4048]
   5d464:      	ldr	x2, [sp, #3320]
   5d468:      	ldr	x1, [x0]
   5d46c:      	subs	x2, x2, x1
   5d470:      	mov	x1, #0
   5d474:      	b.ne	0x5e2e8 <XhandNode::tick()+0x15d8>
   5d478:      	add	sp, sp, #3328
   5d47c:      	ldp	x19, x20, [sp, #16]
   5d480:      	ldp	x23, x24, [sp, #48]
   5d484:      	ldp	x25, x26, [sp, #64]
   5d488:      	ldp	x27, x28, [sp, #80]
   5d48c:      	ldp	d8, d9, [sp, #96]
   5d490:      	ldr	d10, [sp, #112]
   5d494:      	ldp	x29, x30, [sp], #128
   5d498:      	ret
   5d49c:      	add	x19, x19, #40
   5d4a0:      	cmp	x20, x19
   5d4a4:      	b.ne	0x5d380 <XhandNode::tick()+0x670>
   5d4a8:      	ldr	x20, [sp, #128]
   5d4ac:      	b	0x5d3ac <XhandNode::tick()+0x69c>
   5d4b0:      	ldr	x21, [sp, #3360]
   5d4b4:      	ldr	x22, [sp, #3368]
   5d4b8:      	b	0x5d45c <XhandNode::tick()+0x74c>
   5d4bc:      	ldr	x0, [x23, #1040]
   5d4c0:      	cneg	w20, w21, lt
   5d4c4:      	strb	wzr, [x23, #995]
   5d4c8:      	lsr	w21, w21, #31
   5d4cc:      	add	x0, x0, #1    ; 0x8d001 .data.rel.ro
   5d4d0:      	str	x0, [x23, #1040]
   5d4d4:      	cmp	w20, #9
   5d4d8:      	b.ls	0x5e2b4 <XhandNode::tick()+0x15a4>
   5d4dc:      	cmp	w20, #99
   5d4e0:      	b.ls	0x5e2d0 <XhandNode::tick()+0x15c0>
   5d4e4:      	cmp	w20, #999
   5d4e8:      	b.ls	0x5e2c0 <XhandNode::tick()+0x15b0>
   5d4ec:      	mov	w0, w20
   5d4f0:      	mov	w3, #9999
   5d4f4:      	cmp	w20, w3
   5d4f8:      	b.ls	0x5e2c8 <XhandNode::tick()+0x15b8>
   5d4fc:      	mov	x5, #22859
   5d500:      	mov	x4, #34463
   5d504:      	movk	x5, #14470, lsl #16
   5d508:      	mov	w19, #1
   5d50c:      	movk	x5, #50646, lsl #32
   5d510:      	movk	x4, #1, lsl #16
   5d514:      	movk	x5, #13421, lsl #48
   5d518:      	b	0x5d534 <XhandNode::tick()+0x824>
   5d51c:      	cmp	w0, #99
   5d520:      	b.ls	0x5e240 <XhandNode::tick()+0x1530>
   5d524:      	cmp	w1, #999
   5d528:      	b.ls	0x5e238 <XhandNode::tick()+0x1528>
   5d52c:      	cmp	w1, w3
   5d530:      	b.ls	0x5e230 <XhandNode::tick()+0x1520>
   5d534:      	umulh	x1, x0, x5
   5d538:      	mov	x2, x0
   5d53c:      	mov	w6, w19
   5d540:      	add	w19, w19, #4
   5d544:      	lsr	x0, x1, #11
   5d548:      	mov	w1, w0
   5d54c:      	cmp	x2, x4
   5d550:      	b.hi	0x5d51c <XhandNode::tick()+0x80c>
   5d554:      	add	x26, sp, #488
   5d558:      	add	x22, sp, #504
   5d55c:      	mov	x0, x26
   5d560:      	add	w1, w21, w19
   5d564:      	mov	w2, #45
   5d568:      	str	x22, [sp, #488]
   5d56c:      	bl	0x18a20 <$x+0x6d0>    ; std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_construct(unsigned long, char)@GLIBCXX_3.4.21
   5d570:      	ldr	x11, [sp, #488]
   5d574:      	and	x21, x21, #0xff
   5d578:      	sub	w0, w19, #1
   5d57c:      	add	x5, x11, x21
   5d580:      	cmp	w20, #99
   5d584:      	b.ls	0x5d5dc <XhandNode::tick()+0x8cc>
   5d588:      	adrp	x4, 0x6a000 <XhandNode::tick()+0x8ac>
   5d58c:      	mov	w10, #34079
   5d590:      	add	x4, x4, #72    ; 0x6a048 "00010203040506070809101112131415161718192021222324252627282930313233343536373839404142434445464748495051525354555657585960616263646566676869707172737475767778798081828384858687888990919293949596979899"
   5d594:      	movk	w10, #20971, lsl #16
   5d598:      	mov	w9, #100
   5d59c:      	mov	w8, #9999
   5d5a0:      	umull	x2, w20, w10
   5d5a4:      	sub	w3, w0, #1
   5d5a8:      	mov	w6, w20
   5d5ac:      	lsr	x2, x2, #37
   5d5b0:      	msub	w1, w2, w9, w20
   5d5b4:      	mov	w20, w2
   5d5b8:      	lsl	w1, w1, #1
   5d5bc:      	add	w7, w1, #1
   5d5c0:      	ldrb	w2, [x4, w1, uxtw]
   5d5c4:      	ldrb	w1, [x4, w7, uxtw]
   5d5c8:      	strb	w1, [x5, w0, uxtw]
   5d5cc:      	sub	w0, w0, #2
   5d5d0:      	strb	w2, [x5, w3, uxtw]
   5d5d4:      	cmp	w6, w8
   5d5d8:      	b.hi	0x5d5a0 <XhandNode::tick()+0x890>
   5d5dc:      	cmp	w20, #9
   5d5e0:      	b.hi	0x5d6b0 <XhandNode::tick()+0x9a0>
   5d5e4:      	add	w0, w20, #48
   5d5e8:      	and	w0, w0, #0xff
   5d5ec:      	strb	w0, [x11, x21]
   5d5f0:      	adrp	x3, 0x63000 <XhandNode::tick()+0x8f8>
   5d5f4:      	mov	x0, x26
   5d5f8:      	add	x3, x3, #1136    ; 0x63470 "feedback failed: "
   5d5fc:      	mov	x4, #17
   5d600:      	mov	x2, #0
   5d604:      	mov	x1, #0
   5d608:      	bl	0x18950 <$x+0x600>    ; std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_replace(unsigned long, unsigned long, char const*, unsigned long)@GLIBCXX_3.4.21
   5d60c:      	mov	x1, x0
   5d610:      	add	x25, sp, #672
   5d614:      	str	x25, [sp, #656]
   5d618:      	ldr	x2, [x1], #16
   5d61c:      	cmp	x2, x1
   5d620:      	b.eq	0x5e15c <XhandNode::tick()+0x144c>
   5d624:      	str	x2, [sp, #656]
   5d628:      	ldr	x2, [x0, #16]
   5d62c:      	str	x2, [sp, #672]
   5d630:      	ldr	x2, [x0, #8]
   5d634:      	str	x2, [sp, #664]
   5d638:      	strb	wzr, [x0, #16]
   5d63c:      	str	x1, [x0]
   5d640:      	ldr	x1, [x23, #1200]
   5d644:      	str	xzr, [x0, #8]
   5d648:      	ldrb	w0, [x1]
   5d64c:      	cbz	w0, 0x5d654 <XhandNode::tick()+0x944>
   5d650:      	str	wzr, [x1, #4]
   5d654:      	ldr	x2, [x23, #1192]
   5d658:      	mov	w3, #256
   5d65c:      	movk	w3, #1, lsl #16
   5d660:      	add	x1, sp, #656
   5d664:      	add	x0, x23, #960
   5d668:      	str	w3, [x2, #528]
   5d66c:      	strh	wzr, [x2, #532]
   5d670:      	bl	0x19300 <$x+0xfb0>    ; std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_assign(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@G
   5d674:      	ldr	x0, [sp, #656]
   5d678:      	cmp	x0, x25
   5d67c:      	b.eq	0x5d68c <XhandNode::tick()+0x97c>
   5d680:      	ldr	x1, [sp, #672]
   5d684:      	add	x1, x1, #1    ; 0x63001 "_deg_s"
   5d688:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5d68c:      	ldr	x0, [sp, #488]
   5d690:      	cmp	x0, x22
   5d694:      	b.eq	0x5d6a4 <XhandNode::tick()+0x994>
   5d698:      	ldr	x1, [sp, #504]
   5d69c:      	add	x1, x1, #1    ; 0x63001 "_deg_s"
   5d6a0:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5d6a4:      	mov	x0, x23
   5d6a8:      	bl	0x47830 <XhandNode::publish_status()>
   5d6ac:      	b	0x5d3c8 <XhandNode::tick()+0x6b8>
   5d6b0:      	lsl	w20, w20, #1
   5d6b4:      	adrp	x0, 0x6a000 <XhandNode::tick()+0x9d8>
   5d6b8:      	add	w1, w20, #1
   5d6bc:      	add	x0, x0, #72    ; 0x6a048 "00010203040506070809101112131415161718192021222324252627282930313233343536373839404142434445464748495051525354555657585960616263646566676869707172737475767778798081828384858687888990919293949596979899"
   5d6c0:      	ldrb	w1, [x0, w1, uxtw]
   5d6c4:      	ldrb	w0, [x0, w20, uxtw]
   5d6c8:      	strb	w1, [x5, #1]
   5d6cc:      	b	0x5d5ec <XhandNode::tick()+0x8dc>
   5d6d0:      	mov	x1, x19
   5d6d4:      	mov	x0, x20
   5d6d8:      	bl	0x3c540 <rclcpp::Publisher<sensor_msgs::msg::JointState_<std::allocator<void> >, std::allocator<void> >::do_inter_process_publish(sensor_msgs::msg::JointState_<std::allocator<void> > const&)>
   5d6dc:      	add	x0, sp, #64
   5d6e0:      	bl	0x3c650 <std::unique_ptr<sensor_msgs::msg::JointState_<std::allocator<void> >, std::default_delete<sensor_msgs::msg::JointState_<std::allocator<void> > > >::~unique_ptr()>
   5d6e4:      	add	x0, sp, #56
   5d6e8:      	bl	0x3c650 <std::unique_ptr<sensor_msgs::msg::JointState_<std::allocator<void> >, std::default_delete<sensor_msgs::msg::JointState_<std::allocator<void> > > >::~unique_ptr()>
   5d6ec:      	ldr	x0, [x23, #1256]
   5d6f0:      	str	x0, [sp, #8]
   5d6f4:      	ldrb	w0, [x0, #112]
   5d6f8:      	cbz	w0, 0x5e144 <XhandNode::tick()+0x1434>
   5d6fc:      	mov	x0, #56
   5d700:      	bl	0x18560 <$x+0x210>    ; operator new(unsigned long)@GLIBCXX_3.4
   5d704:      	ldp	x19, x24, [sp, #128]
   5d708:      	stp	xzr, xzr, [x0]
   5d70c:      	mov	x28, x0
   5d710:      	str	xzr, [x0, #16]
   5d714:      	subs	x20, x24, x19
   5d718:      	b.eq	0x5e154 <XhandNode::tick()+0x1444>
   5d71c:      	mov	x0, #9223372036854775800
   5d720:      	cmp	x20, x0
   5d724:      	b.hi	0x5e2ac <XhandNode::tick()+0x159c>
   5d728:      	mov	x0, x20
   5d72c:      	bl	0x18560 <$x+0x210>    ; operator new(unsigned long)@GLIBCXX_3.4
   5d730:      	ldp	x19, x24, [sp, #128]
   5d734:      	str	x0, [sp, #40]
   5d738:      	ldr	d1, [sp, #40]
   5d73c:      	dup	v0.2d, v1.d[0]
   5d740:      	fmov	x0, d1
   5d744:      	str	q0, [x28]
   5d748:      	add	x20, x0, x20
   5d74c:      	str	x20, [x28, #16]
   5d750:      	cmp	x19, x24
   5d754:      	b.eq	0x5e29c <XhandNode::tick()+0x158c>
   5d758:      	fmov	x20, d1
   5d75c:      	nop
   5d760:      	add	x0, x20, #16
   5d764:      	ldr	x2, [x19, #8]
   5d768:      	str	x0, [x20]
   5d76c:      	mov	x0, x20
   5d770:      	ldr	x1, [x19]
   5d774:      	add	x2, x1, x2
   5d778:      	bl	0x1ade0 <void std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_construct<char*>(char*, char*, std::forward_iterator_tag) (.constprop.0)>
   5d77c:      	ldr	d0, [x19, #32]
   5d780:      	add	x19, x19, #40
   5d784:      	add	x20, x20, #40
   5d788:      	stur	d0, [x20, #-8]
   5d78c:      	cmp	x24, x19
   5d790:      	b.ne	0x5d760 <XhandNode::tick()+0xa50>
   5d794:      	mov	x19, x28
   5d798:      	ldr	w0, [sp, #152]
   5d79c:      	str	x20, [x28, #8]
   5d7a0:      	mov	x24, #0
   5d7a4:      	str	w0, [x28, #24]
   5d7a8:      	mov	x3, #0
   5d7ac:      	stp	xzr, xzr, [x19, #32]!
   5d7b0:      	ldr	x1, [sp, #160]
   5d7b4:      	str	xzr, [x19, #16]
   5d7b8:      	ldr	x0, [sp, #168]
   5d7bc:      	subs	x20, x0, x1
   5d7c0:      	b.eq	0x5d7e4 <XhandNode::tick()+0xad4>
   5d7c4:      	mov	x0, #9223372036854775804
   5d7c8:      	cmp	x20, x0
   5d7cc:      	b.hi	0x5e2a4 <XhandNode::tick()+0x1594>
   5d7d0:      	mov	x0, x20
   5d7d4:      	bl	0x18560 <$x+0x210>    ; operator new(unsigned long)@GLIBCXX_3.4
   5d7d8:      	mov	x3, x0
   5d7dc:      	ldp	x1, x0, [sp, #160]
   5d7e0:      	sub	x24, x0, x1
   5d7e4:      	dup	v0.2d, x3
   5d7e8:      	add	x20, x3, x20
   5d7ec:      	str	q0, [x28, #32]
   5d7f0:      	str	x20, [x19, #16]
   5d7f4:      	cmp	x1, x0
   5d7f8:      	b.eq	0x5d80c <XhandNode::tick()+0xafc>
   5d7fc:      	mov	x0, x3
   5d800:      	mov	x2, x24
   5d804:      	bl	0x184a0 <$x+0x150>    ; memmove@GLIBC_2.17
   5d808:      	mov	x3, x0
   5d80c:      	ldr	x0, [sp, #8]
   5d810:      	add	x3, x3, x24
   5d814:      	stp	xzr, x28, [sp, #56]
   5d818:      	ldrb	w0, [x0, #112]
   5d81c:      	str	x3, [x19, #8]
   5d820:      	cbz	w0, 0x5e1bc <XhandNode::tick()+0x14ac>
   5d824:      	ldr	x20, [sp, #8]
   5d828:      	mov	x0, x20
   5d82c:      	bl	0x191a0 <$x+0xe50>    ; rclcpp::PublisherBase::get_subscription_count() const
   5d830:      	mov	x19, x0
   5d834:      	mov	x0, x20
   5d838:      	bl	0x18bd0 <$x+0x880>    ; rclcpp::PublisherBase::get_intra_process_subscription_count() const
   5d83c:      	ldr	x2, [sp, #64]
   5d840:      	str	xzr, [sp, #64]
   5d844:      	cmp	x19, x0
   5d848:      	add	x1, x20, #120
   5d84c:      	ldr	x0, [sp, #16]
   5d850:      	b.ls	0x5e248 <XhandNode::tick()+0x1538>
   5d854:      	str	x2, [sp, #72]
   5d858:      	bl	0x21d50 <std::__shared_ptr<rclcpp::experimental::IntraProcessManager, (__gnu_cxx::_Lock_policy)2>::__shared_ptr(std::__weak_ptr<rclcpp::experimental::IntraProcessManager, (__gnu_cxx::_Lock_policy)2> const&, std::nothrow_t) (.constprop.0)>
   5d85c:      	ldr	x0, [sp, #104]
   5d860:      	cbz	x0, 0x5e7d0 <XhandNode::tick()+0x1ac0>
   5d864:      	ldr	x4, [sp, #72]
   5d868:      	cbz	x4, 0x5e7a0 <XhandNode::tick()+0x1a90>
   5d86c:      	ldr	x3, [sp, #8]
   5d870:      	add	x19, sp, #80
   5d874:      	mov	x2, x19
   5d878:      	add	x8, sp, #88
   5d87c:      	ldr	x1, [x3, #136]
   5d880:      	add	x3, x3, #482    ; 0x631e2 "ev/serial/by-id/"
   5d884:      	stp	xzr, x4, [sp, #72]
   5d888:      	bl	0x4b140 <std::shared_ptr<std_msgs::msg::Float32MultiArray_<std::allocator<void> > const> rclcpp::experimental::IntraProcessManager::do_intra_process_publish_and_return_shared<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void>, std::default_delete<std_msgs::msg::Float32MultiArray_<std::allocator<void> > > >(unsigned long, std::unique_ptr<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Float32MultiArray_<std::allocator<void> > > >, rclcpp::allocator::AllocRebind<std_msgs::msg::Float32MultiArray_<std::allocator<void> > >::allocator_type&)>
   5d88c:      	mov	x0, x19
   5d890:      	bl	0x3c860 <std::unique_ptr<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Float32MultiArray_<std::allocator<void> > > >::~unique_ptr()>
   5d894:      	ldr	x0, [sp, #112]
   5d898:      	cbz	x0, 0x5d8a0 <XhandNode::tick()+0xb90>
   5d89c:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5d8a0:      	add	x0, sp, #72
   5d8a4:      	bl	0x3c860 <std::unique_ptr<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Float32MultiArray_<std::allocator<void> > > >::~unique_ptr()>
   5d8a8:      	ldr	x0, [sp, #8]
   5d8ac:      	ldr	x1, [sp, #88]
   5d8b0:      	bl	0x3c750 <rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> >::do_inter_process_publish(std_msgs::msg::Float32MultiArray_<std::allocator<void> > const&)>
   5d8b4:      	ldr	x0, [sp, #96]
   5d8b8:      	cbz	x0, 0x5d8c0 <XhandNode::tick()+0xbb0>
   5d8bc:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5d8c0:      	add	x0, sp, #64
   5d8c4:      	bl	0x3c860 <std::unique_ptr<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Float32MultiArray_<std::allocator<void> > > >::~unique_ptr()>
   5d8c8:      	add	x0, sp, #56
   5d8cc:      	bl	0x3c860 <std::unique_ptr<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Float32MultiArray_<std::allocator<void> > > >::~unique_ptr()>
   5d8d0:      	ldr	x0, [x23, #1200]
   5d8d4:      	ldr	d9, [x23, #1008]
   5d8d8:      	ldrb	w1, [x0]
   5d8dc:      	cbz	w1, 0x5d98c <XhandNode::tick()+0xc7c>
   5d8e0:      	ldr	w1, [x0, #4]
   5d8e4:      	add	w1, w1, #1
   5d8e8:      	str	w1, [x0, #4]
   5d8ec:      	cmp	w1, #2
   5d8f0:      	b.ls	0x5d98c <XhandNode::tick()+0xc7c>
   5d8f4:      	add	x1, x23, #1152
   5d8f8:      	strb	wzr, [x0]
   5d8fc:      	mov	x0, x1
   5d900:      	fabs	d1, d9
   5d904:      	ldr	x2, [x23, #1152]
   5d908:      	mov	x1, #9218868437227405311
   5d90c:      	str	xzr, [x0, #8]
   5d910:      	fmov	d0, x1
   5d914:      	mov	w1, #256
   5d918:      	strb	wzr, [x2]
   5d91c:      	fcmp	d1, d0
   5d920:      	strb	wzr, [x0, #32]
   5d924:      	movk	w1, #1, lsl #16
   5d928:      	ldr	x19, [x23, #1192]
   5d92c:      	str	w1, [x19, #528]
   5d930:      	strh	wzr, [x19, #532]
   5d934:      	b.hi	0x5d96c <XhandNode::tick()+0xc5c>
   5d938:      	ldr	x1, [sp]
   5d93c:      	mov	x0, x19
   5d940:      	bl	0x2da80 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)>
   5d944:      	tst	w0, #0xff
   5d948:      	b.eq	0x5d96c <XhandNode::tick()+0xc5c>
   5d94c:      	adrp	x3, 0x63000 <XhandNode::tick()+0xc54>
   5d950:      	mov	w0, #1
   5d954:      	add	x3, x3, #1016    ; 0x633f8 "automatically armed; release then press trigger to begin"
   5d958:      	mov	x4, #56
   5d95c:      	strb	w0, [x19, #528]
   5d960:      	str	d9, [x19, #536]
   5d964:      	str	xzr, [x19, #544]
   5d968:      	b	0x5d978 <XhandNode::tick()+0xc68>
   5d96c:      	adrp	x3, 0x63000 <XhandNode::tick()+0xc74>
   5d970:      	add	x3, x3, #1080    ; 0x63438 "feedback outside limits; automatic enable refused"
   5d974:      	mov	x4, #49
   5d978:      	ldr	x2, [x23, #968]
   5d97c:      	add	x0, x23, #960
   5d980:      	mov	x1, #0
   5d984:      	bl	0x18950 <$x+0x600>    ; std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_replace(unsigned long, unsigned long, char const*, unsigned long)@GLIBCXX_3.4.21
   5d988:      	ldr	d9, [x23, #1008]
   5d98c:      	ldr	x19, [x23, #1192]
   5d990:      	ldr	d1, [x23, #1000]
   5d994:      	ldrb	w0, [x19, #528]
   5d998:      	ldrb	w20, [x19, #533]
   5d99c:      	cbz	w0, 0x5e118 <XhandNode::tick()+0x1408>
   5d9a0:      	fabs	d2, d9
   5d9a4:      	mov	x0, #9218868437227405311
   5d9a8:      	fmov	d0, x0
   5d9ac:      	fcmp	d2, d0
   5d9b0:      	b.hi	0x5de14 <XhandNode::tick()+0x1104>
   5d9b4:      	fmov	d8, #1.00000000
   5d9b8:      	fdiv	d8, d8, d1
   5d9bc:      	fabs	d1, d8
   5d9c0:      	fcmp	d1, d0
   5d9c4:      	b.hi	0x5de14 <XhandNode::tick()+0x1104>
   5d9c8:      	fcmpe	d8, #0.0
   5d9cc:      	b.ls	0x5de14 <XhandNode::tick()+0x1104>
   5d9d0:      	ldr	d0, [x19, #536]
   5d9d4:      	fcmpe	d9, d0
   5d9d8:      	b.mi	0x5de14 <XhandNode::tick()+0x1104>
   5d9dc:      	ldrb	w0, [x19, #531]
   5d9e0:      	cbz	w0, 0x5d9f4 <XhandNode::tick()+0xce4>
   5d9e4:      	fsub	d9, d9, d0
   5d9e8:      	ldr	d0, [x19, #408]
   5d9ec:      	fcmpe	d9, d0
   5d9f0:      	b.gt	0x5e344 <XhandNode::tick()+0x1634>
   5d9f4:      	ldrb	w0, [x19, #529]
   5d9f8:      	cbnz	w0, 0x5e118 <XhandNode::tick()+0x1408>
   5d9fc:      	ldrb	w0, [x19, #530]
   5da00:      	cbnz	w0, 0x5e118 <XhandNode::tick()+0x1408>
   5da04:      	ldrb	w0, [x19, #532]
   5da08:      	cbz	w0, 0x5e324 <XhandNode::tick()+0x1614>
   5da0c:      	fcmpe	d8, #0.0
   5da10:      	b.mi	0x5e31c <XhandNode::tick()+0x160c>
   5da14:      	adrp	x0, 0x6a000 <XhandNode::tick()+0xd38>
   5da18:      	ldr	d0, [x0, #1632]
   5da1c:      	fcmpe	d8, d0
   5da20:      	b.gt	0x5e314 <XhandNode::tick()+0x1604>
   5da24:      	ldrb	w1, [x19, #418]
   5da28:      	ldr	d2, [x19, #400]
   5da2c:      	ldr	d1, [x19, #544]
   5da30:      	fmul	d2, d8, d2
   5da34:      	cbz	w1, 0x5da64 <XhandNode::tick()+0xd54>
   5da38:      	ldr	d0, [x19, #560]
   5da3c:      	ldr	d3, [x19, #552]
   5da40:      	fmul	d8, d8, d0
   5da44:      	fsub	d0, d1, d3
   5da48:      	fneg	d1, d8
   5da4c:      	fcmpe	d0, d1
   5da50:      	b.mi	0x5da5c <XhandNode::tick()+0xd4c>
   5da54:      	fcmpe	d8, d0
   5da58:      	fcsel	d1, d8, d0, mi
   5da5c:      	fadd	d1, d3, d1
   5da60:      	str	d1, [x19, #552]
   5da64:      	mov	x0, #3689348814741910323
   5da68:      	movk	x0, #16355, lsl #48
   5da6c:      	fmov	d0, x0
   5da70:      	fcmpe	d1, d0
   5da74:      	b.ls	0x5e304 <XhandNode::tick()+0x15f4>
   5da78:      	adrp	x0, 0x6a000 <XhandNode::tick()+0xd9c>
   5da7c:      	fsub	d3, d1, d0
   5da80:      	ldr	d4, [x0, #1584]
   5da84:      	adrp	x0, 0x6a000 <XhandNode::tick()+0xda8>
   5da88:      	ldr	d0, [x0, #1576]
   5da8c:      	fmadd	d0, d3, d4, d0
   5da90:      	fcmpe	d0, #0.0
   5da94:      	b.mi	0x5e2fc <XhandNode::tick()+0x15ec>
   5da98:      	fmov	d3, #1.00000000
   5da9c:      	fcmpe	d0, d3
   5daa0:      	b.gt	0x5e2f4 <XhandNode::tick()+0x15e4>
   5daa4:      	cmp	w1, #0
   5daa8:      	ldr	d4, [x19]
   5daac:      	ldr	d5, [x19, #96]
   5dab0:      	ldr	d3, [x19, #192]
   5dab4:      	fcsel	d0, d0, d1, ne
   5dab8:      	fsub	d5, d5, d4
   5dabc:      	fmadd	d4, d5, d0, d4
   5dac0:      	fcmpe	d3, d4
   5dac4:      	b.gt	0x5dad4 <XhandNode::tick()+0xdc4>
   5dac8:      	ldr	d3, [x19, #288]
   5dacc:      	fcmpe	d3, d4
   5dad0:      	fcsel	d3, d3, d4, mi
   5dad4:      	add	x1, x19, #96
   5dad8:      	str	d3, [sp, #656]
   5dadc:      	ldr	d4, [x19, #8]
   5dae0:      	add	x0, x19, #192
   5dae4:      	ldr	d3, [x0, #8]
   5dae8:      	ldr	d5, [x1, #8]
   5daec:      	fsub	d5, d5, d4
   5daf0:      	fmadd	d4, d5, d0, d4
   5daf4:      	fcmpe	d3, d4
   5daf8:      	b.gt	0x5db08 <XhandNode::tick()+0xdf8>
   5dafc:      	ldr	d3, [x19, #296]
   5db00:      	fcmpe	d3, d4
   5db04:      	fcsel	d3, d3, d4, mi
   5db08:      	str	d3, [sp, #664]
   5db0c:      	ldr	d4, [x19, #16]
   5db10:      	ldr	d5, [x1, #16]
   5db14:      	ldr	d3, [x0, #16]
   5db18:      	fsub	d5, d5, d4
   5db1c:      	fmadd	d0, d5, d0, d4
   5db20:      	fcmpe	d3, d0
   5db24:      	b.gt	0x5db34 <XhandNode::tick()+0xe24>
   5db28:      	ldr	d3, [x19, #304]
   5db2c:      	fcmpe	d3, d0
   5db30:      	fcsel	d3, d3, d0, mi
   5db34:      	str	d3, [sp, #672]
   5db38:      	ldr	d3, [x19, #24]
   5db3c:      	ldr	d4, [x1, #24]
   5db40:      	ldr	d0, [x0, #24]
   5db44:      	fsub	d4, d4, d3
   5db48:      	fmadd	d3, d1, d4, d3
   5db4c:      	fcmpe	d0, d3
   5db50:      	b.gt	0x5db60 <XhandNode::tick()+0xe50>
   5db54:      	ldr	d0, [x19, #312]
   5db58:      	fcmpe	d0, d3
   5db5c:      	fcsel	d0, d0, d3, mi
   5db60:      	str	d0, [sp, #680]
   5db64:      	ldr	d3, [x19, #32]
   5db68:      	ldr	d4, [x1, #32]
   5db6c:      	ldr	d0, [x0, #32]
   5db70:      	fsub	d4, d4, d3
   5db74:      	fmadd	d3, d1, d4, d3
   5db78:      	fcmpe	d0, d3
   5db7c:      	b.gt	0x5db8c <XhandNode::tick()+0xe7c>
   5db80:      	ldr	d0, [x19, #320]
   5db84:      	fcmpe	d0, d3
   5db88:      	fcsel	d0, d0, d3, mi
   5db8c:      	str	d0, [sp, #688]
   5db90:      	ldr	d3, [x19, #40]
   5db94:      	ldr	d4, [x1, #40]
   5db98:      	ldr	d0, [x0, #40]
   5db9c:      	fsub	d4, d4, d3
   5dba0:      	fmadd	d3, d1, d4, d3
   5dba4:      	fcmpe	d0, d3
   5dba8:      	b.gt	0x5dbb8 <XhandNode::tick()+0xea8>
   5dbac:      	ldr	d0, [x19, #328]
   5dbb0:      	fcmpe	d0, d3
   5dbb4:      	fcsel	d0, d0, d3, mi
   5dbb8:      	str	d0, [sp, #696]
   5dbbc:      	ldr	d3, [x19, #48]
   5dbc0:      	ldr	d4, [x1, #48]
   5dbc4:      	ldr	d0, [x0, #48]
   5dbc8:      	fsub	d4, d4, d3
   5dbcc:      	fmadd	d3, d4, d1, d3
   5dbd0:      	fcmpe	d0, d3
   5dbd4:      	b.gt	0x5dbe4 <XhandNode::tick()+0xed4>
   5dbd8:      	ldr	d0, [x19, #336]
   5dbdc:      	fcmpe	d0, d3
   5dbe0:      	fcsel	d0, d0, d3, mi
   5dbe4:      	str	d0, [sp, #704]
   5dbe8:      	ldr	d3, [x19, #56]
   5dbec:      	ldr	d4, [x1, #56]
   5dbf0:      	ldr	d0, [x0, #56]
   5dbf4:      	fsub	d4, d4, d3
   5dbf8:      	fmadd	d3, d4, d1, d3
   5dbfc:      	fcmpe	d0, d3
   5dc00:      	b.gt	0x5dc10 <XhandNode::tick()+0xf00>
   5dc04:      	ldr	d0, [x19, #344]
   5dc08:      	fcmpe	d0, d3
   5dc0c:      	fcsel	d0, d0, d3, mi
   5dc10:      	str	d0, [sp, #712]
   5dc14:      	ldr	d3, [x19, #64]
   5dc18:      	ldr	d4, [x1, #64]
   5dc1c:      	ldr	d0, [x0, #64]
   5dc20:      	fsub	d4, d4, d3
   5dc24:      	fmadd	d3, d4, d1, d3
   5dc28:      	fcmpe	d0, d3
   5dc2c:      	b.gt	0x5dc3c <XhandNode::tick()+0xf2c>
   5dc30:      	ldr	d0, [x19, #352]
   5dc34:      	fcmpe	d0, d3
   5dc38:      	fcsel	d0, d0, d3, mi
   5dc3c:      	str	d0, [sp, #720]
   5dc40:      	ldr	d3, [x19, #72]
   5dc44:      	ldr	d4, [x1, #72]
   5dc48:      	ldr	d0, [x0, #72]
   5dc4c:      	fsub	d4, d4, d3
   5dc50:      	fmadd	d3, d4, d1, d3
   5dc54:      	fcmpe	d0, d3
   5dc58:      	b.gt	0x5dc68 <XhandNode::tick()+0xf58>
   5dc5c:      	ldr	d0, [x19, #360]
   5dc60:      	fcmpe	d0, d3
   5dc64:      	fcsel	d0, d0, d3, mi
   5dc68:      	str	d0, [sp, #728]
   5dc6c:      	ldr	d3, [x19, #80]
   5dc70:      	ldr	d4, [x1, #80]
   5dc74:      	ldr	d0, [x0, #80]
   5dc78:      	fsub	d4, d4, d3
   5dc7c:      	fmadd	d3, d4, d1, d3
   5dc80:      	fcmpe	d0, d3
   5dc84:      	b.gt	0x5dc94 <XhandNode::tick()+0xf84>
   5dc88:      	ldr	d0, [x19, #368]
   5dc8c:      	fcmpe	d0, d3
   5dc90:      	fcsel	d0, d0, d3, mi
   5dc94:      	str	d0, [sp, #736]
   5dc98:      	ldr	d0, [x19, #88]
   5dc9c:      	ldr	d4, [x1, #88]
   5dca0:      	ldr	d3, [x0, #88]
   5dca4:      	fsub	d4, d4, d0
   5dca8:      	fmadd	d0, d1, d4, d0
   5dcac:      	fcmpe	d0, d3
   5dcb0:      	b.mi	0x5dcc0 <XhandNode::tick()+0xfb0>
   5dcb4:      	ldr	d3, [x19, #376]
   5dcb8:      	fcmpe	d0, d3
   5dcbc:      	fcsel	d3, d3, d0, gt
   5dcc0:      	fneg	d0, d2
   5dcc4:      	str	d3, [sp, #744]
   5dcc8:      	ldp	q9, q8, [x19, #432]
   5dccc:      	add	x3, x19, #432
   5dcd0:      	ldr	q3, [sp, #656]
   5dcd4:      	add	x2, sp, #248
   5dcd8:      	dup	v1.2d, v2.d[0]
   5dcdc:      	mov	w1, w20
   5dce0:      	dup	v0.2d, v0.d[0]
   5dce4:      	mov	x0, x23
   5dce8:      	fsub	v3.2d, v3.2d, v9.2d
   5dcec:      	ldp	q7, q6, [x19, #464]
   5dcf0:      	ldr	q5, [x19, #496]
   5dcf4:      	fcmgt	v4.2d, v0.2d, v3.2d
   5dcf8:      	fcmgt	v2.2d, v3.2d, v1.2d
   5dcfc:      	mov	v10.16b, v4.16b
   5dd00:      	orr	v2.16b, v2.16b, v4.16b
   5dd04:      	ldr	q4, [x19, #512]
   5dd08:      	bsl	v10.16b, v0.16b, v1.16b
   5dd0c:      	mvn	v2.16b, v2.16b
   5dd10:      	bsl	v2.16b, v3.16b, v10.16b
   5dd14:      	fadd	v9.2d, v9.2d, v2.2d
   5dd18:      	str	q9, [x19, #432]
   5dd1c:      	ldr	q3, [sp, #672]
   5dd20:      	fsub	v3.2d, v3.2d, v8.2d
   5dd24:      	fcmgt	v10.2d, v0.2d, v3.2d
   5dd28:      	fcmgt	v2.2d, v3.2d, v1.2d
   5dd2c:      	mov	v9.16b, v10.16b
   5dd30:      	orr	v2.16b, v2.16b, v10.16b
   5dd34:      	bsl	v9.16b, v0.16b, v1.16b
   5dd38:      	mvn	v2.16b, v2.16b
   5dd3c:      	bsl	v2.16b, v3.16b, v9.16b
   5dd40:      	fadd	v8.2d, v8.2d, v2.2d
   5dd44:      	str	q8, [x19, #448]
   5dd48:      	ldr	q3, [sp, #688]
   5dd4c:      	fsub	v3.2d, v3.2d, v7.2d
   5dd50:      	fcmgt	v9.2d, v0.2d, v3.2d
   5dd54:      	fcmgt	v2.2d, v3.2d, v1.2d
   5dd58:      	mov	v8.16b, v9.16b
   5dd5c:      	orr	v2.16b, v2.16b, v9.16b
   5dd60:      	bsl	v8.16b, v0.16b, v1.16b
   5dd64:      	mvn	v2.16b, v2.16b
   5dd68:      	bsl	v2.16b, v3.16b, v8.16b
   5dd6c:      	fadd	v7.2d, v7.2d, v2.2d
   5dd70:      	str	q7, [x19, #464]
   5dd74:      	ldr	q3, [sp, #704]
   5dd78:      	fsub	v3.2d, v3.2d, v6.2d
   5dd7c:      	fcmgt	v8.2d, v0.2d, v3.2d
   5dd80:      	fcmgt	v2.2d, v3.2d, v1.2d
   5dd84:      	mov	v7.16b, v8.16b
   5dd88:      	orr	v2.16b, v2.16b, v8.16b
   5dd8c:      	bsl	v7.16b, v0.16b, v1.16b
   5dd90:      	mvn	v2.16b, v2.16b
   5dd94:      	bsl	v2.16b, v3.16b, v7.16b
   5dd98:      	fadd	v6.2d, v6.2d, v2.2d
   5dd9c:      	str	q6, [x19, #480]
   5dda0:      	ldr	q3, [sp, #720]
   5dda4:      	fsub	v3.2d, v3.2d, v5.2d
   5dda8:      	fcmgt	v7.2d, v0.2d, v3.2d
   5ddac:      	fcmgt	v2.2d, v3.2d, v1.2d
   5ddb0:      	mov	v6.16b, v7.16b
   5ddb4:      	orr	v2.16b, v2.16b, v7.16b
   5ddb8:      	bsl	v6.16b, v0.16b, v1.16b
   5ddbc:      	mvn	v2.16b, v2.16b
   5ddc0:      	bsl	v2.16b, v3.16b, v6.16b
   5ddc4:      	fadd	v5.2d, v5.2d, v2.2d
   5ddc8:      	str	q5, [x19, #496]
   5ddcc:      	ldr	q3, [sp, #736]
   5ddd0:      	fsub	v3.2d, v3.2d, v4.2d
   5ddd4:      	fcmgt	v5.2d, v0.2d, v3.2d
   5ddd8:      	fcmgt	v2.2d, v3.2d, v1.2d
   5dddc:      	bif	v0.16b, v1.16b, v5.16b
   5dde0:      	orr	v1.16b, v2.16b, v5.16b
   5dde4:      	mvn	v1.16b, v1.16b
   5dde8:      	bit	v0.16b, v3.16b, v1.16b
   5ddec:      	fadd	v4.2d, v4.2d, v0.2d
   5ddf0:      	str	q4, [x19, #512]
   5ddf4:      	ldp	q0, q1, [x3]
   5ddf8:      	stp	q0, q1, [x2]
   5ddfc:      	ldp	q0, q1, [x3, #32]
   5de00:      	stp	q0, q1, [x2, #32]
   5de04:      	ldp	q0, q1, [x3, #64]
   5de08:      	stp	q0, q1, [x2, #64]
   5de0c:      	bl	0x30e80 <XhandNode::update_input_pause(bool)>
   5de10:      	b	0x5de68 <XhandNode::tick()+0x1158>
   5de14:      	mov	w0, #256
   5de18:      	strh	wzr, [x19, #532]
   5de1c:      	movk	w0, #1, lsl #16
   5de20:      	str	w0, [x19, #528]
   5de24:      	ldr	x19, [sp, #24]
   5de28:      	adrp	x1, 0x63000 <XhandNode::tick()+0x1130>
   5de2c:      	add	x1, x1, #1224    ; 0x634c8 "invalid initial feedback or control clock; re-enable required"
   5de30:      	strb	wzr, [sp, #344]
   5de34:      	mov	x0, x19
   5de38:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   5de3c:      	mov	x1, x19
   5de40:      	mov	x0, x23
   5de44:      	bl	0x31070 <XhandNode::disarm(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   5de48:      	ldr	x0, [sp, #656]
   5de4c:      	cmp	x0, x25
   5de50:      	b.eq	0x5de60 <XhandNode::tick()+0x1150>
   5de54:      	ldr	x1, [sp, #672]
   5de58:      	add	x1, x1, #1    ; 0x63001 "_deg_s"
   5de5c:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5de60:      	ldrb	w0, [sp, #344]
   5de64:      	cbz	w0, 0x5e07c <XhandNode::tick()+0x136c>
   5de68:      	ldr	x19, [sp, #24]
   5de6c:      	mov	x2, #288
   5de70:      	mov	w1, #0
   5de74:      	mov	x0, x19
   5de78:      	bl	0x18730 <$x+0x3e0>    ; memset@GLIBC_2.17
   5de7c:      	ldp	d3, d2, [sp, #248]
   5de80:      	mov	w0, #3
   5de84:      	ldp	d1, d0, [sp, #264]
   5de88:      	mov	w6, #1
   5de8c:      	fcvt	s3, d3
   5de90:      	fcvt	s2, d2
   5de94:      	ldrsh	w1, [x23, #1028]
   5de98:      	mov	w8, #2
   5de9c:      	fcvt	s1, d1
   5dea0:      	fcvt	s0, d0
   5dea4:      	ldrsh	w5, [x23, #1016]
   5dea8:      	mov	w14, #4
   5deac:      	ldrsh	w3, [x23, #1024]
   5deb0:      	mov	w13, #5
   5deb4:      	ldrsh	w4, [x23, #1020]
   5deb8:      	mov	w12, #6
   5debc:      	strh	w5, [sp, #658]
   5dec0:      	mov	w11, #7
   5dec4:      	strh	w4, [sp, #660]
   5dec8:      	mov	w10, #8
   5decc:      	strh	w3, [sp, #662]
   5ded0:      	mov	w9, #9
   5ded4:      	str	s3, [sp, #664]
   5ded8:      	mov	w7, #10
   5dedc:      	strh	w1, [sp, #668]
   5dee0:      	mov	x2, x19
   5dee4:      	strh	w0, [sp, #670]
   5dee8:      	strh	w6, [sp, #680]
   5deec:      	mov	w6, #11
   5def0:      	strh	w5, [sp, #682]
   5def4:      	strh	w4, [sp, #684]
   5def8:      	strh	w3, [sp, #686]
   5defc:      	str	s2, [sp, #688]
   5df00:      	strh	w1, [sp, #692]
   5df04:      	strh	w0, [sp, #694]
   5df08:      	strh	w8, [sp, #704]
   5df0c:      	mov	x8, x26
   5df10:      	strh	w5, [sp, #706]
   5df14:      	strh	w4, [sp, #708]
   5df18:      	strh	w3, [sp, #710]
   5df1c:      	str	s1, [sp, #712]
   5df20:      	strh	w1, [sp, #716]
   5df24:      	strh	w0, [sp, #718]
   5df28:      	strh	w0, [sp, #728]
   5df2c:      	strh	w5, [sp, #730]
   5df30:      	str	s0, [sp, #736]
   5df34:      	strh	w0, [sp, #742]
   5df38:      	strh	w4, [sp, #732]
   5df3c:      	ldp	d3, d2, [sp, #280]
   5df40:      	strh	w3, [sp, #734]
   5df44:      	ldp	d1, d0, [sp, #296]
   5df48:      	strh	w1, [sp, #740]
   5df4c:      	fcvt	s3, d3
   5df50:      	fcvt	s2, d2
   5df54:      	strh	w14, [sp, #752]
   5df58:      	fcvt	s1, d1
   5df5c:      	fcvt	s0, d0
   5df60:      	strh	w5, [sp, #754]
   5df64:      	strh	w4, [sp, #756]
   5df68:      	strh	w3, [sp, #758]
   5df6c:      	str	s3, [sp, #760]
   5df70:      	strh	w1, [sp, #764]
   5df74:      	strh	w0, [sp, #766]
   5df78:      	strh	w13, [sp, #776]
   5df7c:      	strh	w5, [sp, #778]
   5df80:      	strh	w4, [sp, #780]
   5df84:      	strh	w3, [sp, #782]
   5df88:      	str	s2, [sp, #784]
   5df8c:      	strh	w1, [sp, #788]
   5df90:      	strh	w0, [sp, #790]
   5df94:      	strh	w12, [sp, #800]
   5df98:      	strh	w5, [sp, #802]
   5df9c:      	strh	w4, [sp, #804]
   5dfa0:      	strh	w3, [sp, #806]
   5dfa4:      	str	s1, [sp, #808]
   5dfa8:      	strh	w1, [sp, #812]
   5dfac:      	strh	w0, [sp, #814]
   5dfb0:      	strh	w11, [sp, #824]
   5dfb4:      	strh	w5, [sp, #826]
   5dfb8:      	strh	w4, [sp, #828]
   5dfbc:      	str	s0, [sp, #832]
   5dfc0:      	strh	w0, [sp, #838]
   5dfc4:      	strh	w3, [sp, #830]
   5dfc8:      	ldp	d3, d2, [sp, #312]
   5dfcc:      	strh	w1, [sp, #836]
   5dfd0:      	ldp	d1, d0, [sp, #328]
   5dfd4:      	strh	w10, [sp, #848]
   5dfd8:      	fcvt	s3, d3
   5dfdc:      	fcvt	s2, d2
   5dfe0:      	strh	w5, [sp, #850]
   5dfe4:      	fcvt	s1, d1
   5dfe8:      	fcvt	s0, d0
   5dfec:      	strh	w4, [sp, #852]
   5dff0:      	strh	w3, [sp, #854]
   5dff4:      	str	s3, [sp, #856]
   5dff8:      	strh	w1, [sp, #860]
   5dffc:      	strh	w0, [sp, #862]
   5e000:      	strh	w9, [sp, #872]
   5e004:      	strh	w5, [sp, #874]
   5e008:      	strh	w4, [sp, #876]
   5e00c:      	strh	w3, [sp, #878]
   5e010:      	str	s2, [sp, #880]
   5e014:      	strh	w1, [sp, #884]
   5e018:      	strh	w0, [sp, #886]
   5e01c:      	strh	w7, [sp, #896]
   5e020:      	strh	w5, [sp, #898]
   5e024:      	strh	w4, [sp, #900]
   5e028:      	strh	w3, [sp, #902]
   5e02c:      	str	s1, [sp, #904]
   5e030:      	strh	w1, [sp, #908]
   5e034:      	strh	w0, [sp, #910]
   5e038:      	strh	w6, [sp, #920]
   5e03c:      	strh	w5, [sp, #922]
   5e040:      	strh	w4, [sp, #924]
   5e044:      	strh	w3, [sp, #926]
   5e048:      	str	s0, [sp, #928]
   5e04c:      	strh	w0, [sp, #934]
   5e050:      	strh	w1, [sp, #932]
   5e054:      	ldrb	w1, [x23, #992]
   5e058:      	ldr	x0, [x23, #1216]
   5e05c:      	bl	0x19200 <$x+0xeb0>    ; xhand_control::XHandControl::send_command(unsigned char, HandCommand_t const&)
   5e060:      	ldr	w0, [sp, #488]
   5e064:      	cbnz	w0, 0x5e1cc <XhandNode::tick()+0x14bc>
   5e068:      	ldr	x0, [x23, #1048]
   5e06c:      	add	x0, x0, #1    ; 0x6a001 "869707172737475767778798081828384858687888990919293949596979899"
   5e070:      	str	x0, [x23, #1048]
   5e074:      	mov	x0, x26
   5e078:      	bl	0x2e510 <xhand_control::ErrorStruct::~ErrorStruct()>
   5e07c:      	mov	x0, x23
   5e080:      	bl	0x47830 <XhandNode::publish_status()>
   5e084:      	ldr	x0, [sp, #160]
   5e088:      	cbz	x0, 0x5e098 <XhandNode::tick()+0x1388>
   5e08c:      	ldr	x1, [sp, #176]
   5e090:      	sub	x1, x1, x0
   5e094:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5e098:      	ldp	x19, x20, [sp, #128]
   5e09c:      	cmp	x19, x20
   5e0a0:      	b.eq	0x5e0d4 <XhandNode::tick()+0x13c4>
   5e0a4:      	nop
   5e0a8:      	mov	x1, x19
   5e0ac:      	ldr	x0, [x1], #16
   5e0b0:      	cmp	x0, x1
   5e0b4:      	b.eq	0x5e104 <XhandNode::tick()+0x13f4>
   5e0b8:      	ldr	x1, [x19, #16]
   5e0bc:      	add	x19, x19, #40
   5e0c0:      	add	x1, x1, #1    ; 0x63001 "_deg_s"
   5e0c4:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5e0c8:      	cmp	x20, x19
   5e0cc:      	b.ne	0x5e0a8 <XhandNode::tick()+0x1398>
   5e0d0:      	ldr	x20, [sp, #128]
   5e0d4:      	cbz	x20, 0x5e0e8 <XhandNode::tick()+0x13d8>
   5e0d8:      	ldr	x1, [sp, #144]
   5e0dc:      	mov	x0, x20
   5e0e0:      	sub	x1, x1, x20
   5e0e4:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5e0e8:      	mov	x0, x22
   5e0ec:      	bl	0x2d980 <sensor_msgs::msg::JointState_<std::allocator<void> >::~JointState_()>
   5e0f0:      	ldr	x0, [sp, #1080]
   5e0f4:      	add	x1, sp, #1096
   5e0f8:      	cmp	x0, x1
   5e0fc:      	b.ne	0x5d3d8 <XhandNode::tick()+0x6c8>
   5e100:      	b	0x5d3e4 <XhandNode::tick()+0x6d4>
   5e104:      	add	x19, x19, #40
   5e108:      	cmp	x20, x19
   5e10c:      	b.ne	0x5e0a8 <XhandNode::tick()+0x1398>
   5e110:      	ldr	x20, [sp, #128]
   5e114:      	b	0x5e0d4 <XhandNode::tick()+0x13c4>
   5e118:      	mov	w1, w20
   5e11c:      	mov	x0, x23
   5e120:      	bl	0x30e80 <XhandNode::update_input_pause(bool)>
   5e124:      	b	0x5e07c <XhandNode::tick()+0x136c>
   5e128:      	mov	x0, x20
   5e12c:      	mov	x1, x22
   5e130:      	bl	0x3c540 <rclcpp::Publisher<sensor_msgs::msg::JointState_<std::allocator<void> >, std::allocator<void> >::do_inter_process_publish(sensor_msgs::msg::JointState_<std::allocator<void> > const&)>
   5e134:      	ldr	x0, [x23, #1256]
   5e138:      	str	x0, [sp, #8]
   5e13c:      	ldrb	w0, [x0, #112]
   5e140:      	cbnz	w0, 0x5d6fc <XhandNode::tick()+0x9ec>
   5e144:      	ldr	x0, [sp, #8]
   5e148:      	add	x1, sp, #128
   5e14c:      	bl	0x3c750 <rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> >::do_inter_process_publish(std_msgs::msg::Float32MultiArray_<std::allocator<void> > const&)>
   5e150:      	b	0x5d8d0 <XhandNode::tick()+0xbc0>
   5e154:      	str	xzr, [sp, #40]
   5e158:      	b	0x5d738 <XhandNode::tick()+0xa28>
   5e15c:      	add	x4, sp, #560
   5e160:      	ldp	x2, x3, [x0, #16]
   5e164:      	stp	x2, x3, [x4, #112]
   5e168:      	b	0x5d630 <XhandNode::tick()+0x920>
   5e16c:      	str	x2, [sp, #80]
   5e170:      	bl	0x21d50 <std::__shared_ptr<rclcpp::experimental::IntraProcessManager, (__gnu_cxx::_Lock_policy)2>::__shared_ptr(std::__weak_ptr<rclcpp::experimental::IntraProcessManager, (__gnu_cxx::_Lock_policy)2> const&, std::nothrow_t) (.constprop.0)>
   5e174:      	ldr	x0, [sp, #104]
   5e178:      	cbz	x0, 0x5e8c4 <XhandNode::tick()+0x1bb4>
   5e17c:      	ldr	x4, [sp, #80]
   5e180:      	cbz	x4, 0x5e920 <XhandNode::tick()+0x1c10>
   5e184:      	ldr	x1, [x20, #136]
   5e188:      	add	x19, sp, #88
   5e18c:      	add	x3, x20, #482
   5e190:      	mov	x2, x19
   5e194:      	stp	xzr, x4, [sp, #80]
   5e198:      	bl	0x4ccc0 <void rclcpp::experimental::IntraProcessManager::do_intra_process_publish<sensor_msgs::msg::JointState_<std::allocator<void> >, sensor_msgs::msg::JointState_<std::allocator<void> >, std::allocator<void>, std::default_delete<sensor_msgs::msg::JointState_<std::allocator<void> > > >(unsigned long, std::unique_ptr<sensor_msgs::msg::JointState_<std::allocator<void> >, std::default_delete<sensor_msgs::msg::JointState_<std::allocator<void> > > >, rclcpp::allocator::AllocRebind<sensor_msgs::msg::JointState_<std::allocator<void> > >::allocator_type&)>
   5e19c:      	mov	x0, x19
   5e1a0:      	bl	0x3c650 <std::unique_ptr<sensor_msgs::msg::JointState_<std::allocator<void> >, std::default_delete<sensor_msgs::msg::JointState_<std::allocator<void> > > >::~unique_ptr()>
   5e1a4:      	ldr	x0, [sp, #112]
   5e1a8:      	cbz	x0, 0x5e1b0 <XhandNode::tick()+0x14a0>
   5e1ac:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5e1b0:      	add	x0, sp, #80
   5e1b4:      	bl	0x3c650 <std::unique_ptr<sensor_msgs::msg::JointState_<std::allocator<void> >, std::default_delete<sensor_msgs::msg::JointState_<std::allocator<void> > > >::~unique_ptr()>
   5e1b8:      	b	0x5d6dc <XhandNode::tick()+0x9cc>
   5e1bc:      	ldr	x0, [sp, #8]
   5e1c0:      	mov	x1, x28
   5e1c4:      	bl	0x3c750 <rclcpp::Publisher<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void> >::do_inter_process_publish(std_msgs::msg::Float32MultiArray_<std::allocator<void> > const&)>
   5e1c8:      	b	0x5d8c0 <XhandNode::tick()+0xbb0>
   5e1cc:      	add	x19, sp, #184
   5e1d0:      	mov	x8, x19
   5e1d4:      	bl	0x2c5a0 <std::__cxx11::to_string(int)>
   5e1d8:      	adrp	x0, 0x63000 <XhandNode::tick()+0x14dc>
   5e1dc:      	mov	x1, x19
   5e1e0:      	mov	x8, x27
   5e1e4:      	add	x0, x0, #1288    ; 0x63508 "send failed: "
   5e1e8:      	bl	0x2e7a0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(char const*, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >&&)>
   5e1ec:      	mov	x1, x27
   5e1f0:      	mov	x0, x23
   5e1f4:      	bl	0x31070 <XhandNode::disarm(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   5e1f8:      	ldr	x0, [sp, #216]
   5e1fc:      	cmp	x0, x21
   5e200:      	b.eq	0x5e210 <XhandNode::tick()+0x1500>
   5e204:      	ldr	x1, [sp, #232]
   5e208:      	add	x1, x1, #1    ; 0x63001 "_deg_s"
   5e20c:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5e210:      	ldr	x0, [sp, #184]
   5e214:      	add	x1, sp, #200
   5e218:      	cmp	x0, x1
   5e21c:      	b.eq	0x5e074 <XhandNode::tick()+0x1364>
   5e220:      	ldr	x1, [sp, #200]
   5e224:      	add	x1, x1, #1    ; 0x63001 "_deg_s"
   5e228:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5e22c:      	b	0x5e074 <XhandNode::tick()+0x1364>
   5e230:      	add	w19, w6, #7
   5e234:      	b	0x5d554 <XhandNode::tick()+0x844>
   5e238:      	add	w19, w6, #6
   5e23c:      	b	0x5d554 <XhandNode::tick()+0x844>
   5e240:      	add	w19, w6, #5
   5e244:      	b	0x5d554 <XhandNode::tick()+0x844>
   5e248:      	str	x2, [sp, #80]
   5e24c:      	bl	0x21d50 <std::__shared_ptr<rclcpp::experimental::IntraProcessManager, (__gnu_cxx::_Lock_policy)2>::__shared_ptr(std::__weak_ptr<rclcpp::experimental::IntraProcessManager, (__gnu_cxx::_Lock_policy)2> const&, std::nothrow_t) (.constprop.0)>
   5e250:      	ldr	x0, [sp, #104]
   5e254:      	cbz	x0, 0x5e708 <XhandNode::tick()+0x19f8>
   5e258:      	ldr	x4, [sp, #80]
   5e25c:      	cbz	x4, 0x5e6d8 <XhandNode::tick()+0x19c8>
   5e260:      	ldr	x2, [sp, #8]
   5e264:      	add	x19, sp, #88
   5e268:      	add	x3, x2, #482
   5e26c:      	ldr	x1, [x2, #136]
   5e270:      	mov	x2, x19
   5e274:      	stp	xzr, x4, [sp, #80]
   5e278:      	bl	0x4b800 <void rclcpp::experimental::IntraProcessManager::do_intra_process_publish<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::allocator<void>, std::default_delete<std_msgs::msg::Float32MultiArray_<std::allocator<void> > > >(unsigned long, std::unique_ptr<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Float32MultiArray_<std::allocator<void> > > >, rclcpp::allocator::AllocRebind<std_msgs::msg::Float32MultiArray_<std::allocator<void> > >::allocator_type&)>
   5e27c:      	mov	x0, x19
   5e280:      	bl	0x3c860 <std::unique_ptr<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Float32MultiArray_<std::allocator<void> > > >::~unique_ptr()>
   5e284:      	ldr	x0, [sp, #112]
   5e288:      	cbz	x0, 0x5e290 <XhandNode::tick()+0x1580>
   5e28c:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5e290:      	add	x0, sp, #80
   5e294:      	bl	0x3c860 <std::unique_ptr<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Float32MultiArray_<std::allocator<void> > > >::~unique_ptr()>
   5e298:      	b	0x5d8c0 <XhandNode::tick()+0xbb0>
   5e29c:      	fmov	x20, d1
   5e2a0:      	b	0x5d794 <XhandNode::tick()+0xa84>
   5e2a4:      	tbz	x20, #63, 0x5e2bc <XhandNode::tick()+0x15ac>
   5e2a8:      	bl	0x18890 <$x+0x540>    ; std::__throw_bad_array_new_length()@GLIBCXX_3.4.29
   5e2ac:      	tbz	x20, #63, 0x5e2d8 <XhandNode::tick()+0x15c8>
   5e2b0:      	bl	0x18890 <$x+0x540>    ; std::__throw_bad_array_new_length()@GLIBCXX_3.4.29
   5e2b4:      	mov	w19, #1
   5e2b8:      	b	0x5d554 <XhandNode::tick()+0x844>
   5e2bc:      	bl	0x184e0 <$x+0x190>    ; std::__throw_bad_alloc()@GLIBCXX_3.4
   5e2c0:      	mov	w19, #3
   5e2c4:      	b	0x5d554 <XhandNode::tick()+0x844>
   5e2c8:      	mov	w19, #4
   5e2cc:      	b	0x5d554 <XhandNode::tick()+0x844>
   5e2d0:      	mov	w19, #2
   5e2d4:      	b	0x5d554 <XhandNode::tick()+0x844>
   5e2d8:      	bl	0x184e0 <$x+0x190>    ; std::__throw_bad_alloc()@GLIBCXX_3.4
   5e2dc:      	adrp	x0, 0x61000 <XhandNode::tick()+0x15d8>
   5e2e0:      	add	x0, x0, #3328    ; 0x61d00 "basic_string::append"
   5e2e4:      	bl	0x18a60 <$x+0x710>    ; std::__throw_length_error(char const*)@GLIBCXX_3.4
   5e2e8:      	str	x21, [sp, #3360]
   5e2ec:      	str	x22, [sp, #3368]
   5e2f0:      	bl	0x192d0 <$x+0xf80>    ; __stack_chk_fail@GLIBC_2.17
   5e2f4:      	fmov	d0, d3
   5e2f8:      	b	0x5daa4 <XhandNode::tick()+0xd94>
   5e2fc:      	movi	d0, #0000000000000000
   5e300:      	b	0x5daa4 <XhandNode::tick()+0xd94>
   5e304:      	adrp	x0, 0x6a000 <XhandNode::tick()+0x1624>
   5e308:      	ldr	d0, [x0, #1568]
   5e30c:      	fmul	d0, d1, d0
   5e310:      	b	0x5da90 <XhandNode::tick()+0xd80>
   5e314:      	fmov	d8, d0
   5e318:      	b	0x5da24 <XhandNode::tick()+0xd14>
   5e31c:      	movi	d8, #0000000000000000
   5e320:      	b	0x5da24 <XhandNode::tick()+0xd14>
   5e324:      	ldr	x1, [sp]
   5e328:      	mov	x0, x19
   5e32c:      	bl	0x2da80 <apex_xhand::Grasp::seed(std::array<double, 12ul> const&)>
   5e330:      	tst	w0, #0xff
   5e334:      	b.eq	0x5de14 <XhandNode::tick()+0x1104>
   5e338:      	mov	w0, #1
   5e33c:      	strb	w0, [x19, #532]
   5e340:      	b	0x5da0c <XhandNode::tick()+0xcfc>
   5e344:      	add	x3, x19, #512
   5e348:      	mov	w4, #257
   5e34c:      	mov	w2, #1
   5e350:      	mov	w1, w20
   5e354:      	mov	x0, x23
   5e358:      	stur	w4, [x3, #17]
   5e35c:      	strb	w2, [x19, #533]
   5e360:      	str	xzr, [x19, #544]
   5e364:      	bl	0x30e80 <XhandNode::update_input_pause(bool)>
   5e368:      	b	0x5e07c <XhandNode::tick()+0x136c>
   5e36c:      	ldr	x2, [sp, #96]
   5e370:      	mov	x19, x0
   5e374:      	mov	x20, x1
   5e378:      	cbnz	x2, 0x5e3f8 <XhandNode::tick()+0x16e8>
   5e37c:      	add	x0, sp, #64
   5e380:      	bl	0x3c860 <std::unique_ptr<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Float32MultiArray_<std::allocator<void> > > >::~unique_ptr()>
   5e384:      	add	x0, sp, #56
   5e388:      	bl	0x3c860 <std::unique_ptr<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Float32MultiArray_<std::allocator<void> > > >::~unique_ptr()>
   5e38c:      	ldr	x0, [sp, #160]
   5e390:      	ldr	x1, [sp, #176]
   5e394:      	sub	x1, x1, x0
   5e398:      	cbz	x0, 0x5e3a0 <XhandNode::tick()+0x1690>
   5e39c:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5e3a0:      	ldp	x21, x24, [sp, #128]
   5e3a4:      	cmp	x24, x21
   5e3a8:      	b.eq	0x5e9ec <XhandNode::tick()+0x1cdc>
   5e3ac:      	mov	x1, x21
   5e3b0:      	ldr	x0, [x1], #16
   5e3b4:      	cmp	x0, x1
   5e3b8:      	b.eq	0x5e3c8 <XhandNode::tick()+0x16b8>
   5e3bc:      	ldr	x1, [x21, #16]
   5e3c0:      	add	x1, x1, #1    ; 0x63001 "_deg_s"
   5e3c4:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5e3c8:      	add	x21, x21, #40
   5e3cc:      	b	0x5e3a4 <XhandNode::tick()+0x1694>
   5e3d0:      	ldr	x2, [sp, #656]
   5e3d4:      	mov	x19, x0
   5e3d8:      	mov	x20, x1
   5e3dc:      	cmp	x2, x25
   5e3e0:      	b.eq	0x5e38c <XhandNode::tick()+0x167c>
   5e3e4:      	ldr	x1, [sp, #672]
   5e3e8:      	mov	x0, x2
   5e3ec:      	add	x1, x1, #1    ; 0x63001 "_deg_s"
   5e3f0:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5e3f4:      	b	0x5e38c <XhandNode::tick()+0x167c>
   5e3f8:      	mov	x0, x2
   5e3fc:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5e400:      	b	0x5e37c <XhandNode::tick()+0x166c>
   5e404:      	mov	x0, #16
   5e408:      	bl	0x187f0 <$x+0x4a0>    ; __cxa_allocate_exception@CXXABI_1.3
   5e40c:      	adrp	x1, 0x62000 <XhandNode::tick()+0x170c>
   5e410:      	mov	x24, x0
   5e414:      	add	x1, x1, #2136    ; 0x62858 "intra process publish called after destruction of intra process manager"
   5e418:      	bl	0x18650 <$x+0x300>    ; std::runtime_error::runtime_error(char const*)@GLIBCXX_3.4.21
   5e41c:      	adrp	x2, 0x8d000 <XhandNode::tick()+0x17c8>
   5e420:      	adrp	x1, 0x8d000 <XhandNode::tick()+0x17cc>
   5e424:      	mov	x0, x24
   5e428:      	ldr	x2, [x2, #4000]
   5e42c:      	ldr	x1, [x1, #4032]
   5e430:      	bl	0x18a90 <$x+0x740>    ; __cxa_throw@CXXABI_1.3
   5e434:      	mov	x19, x0
   5e438:      	mov	x20, x1
   5e43c:      	add	x0, sp, #64
   5e440:      	bl	0x3c650 <std::unique_ptr<sensor_msgs::msg::JointState_<std::allocator<void> >, std::default_delete<sensor_msgs::msg::JointState_<std::allocator<void> > > >::~unique_ptr()>
   5e444:      	add	x0, sp, #56
   5e448:      	bl	0x3c650 <std::unique_ptr<sensor_msgs::msg::JointState_<std::allocator<void> >, std::default_delete<sensor_msgs::msg::JointState_<std::allocator<void> > > >::~unique_ptr()>
   5e44c:      	b	0x5e38c <XhandNode::tick()+0x167c>
   5e450:      	mov	x21, x0
   5e454:      	mov	x20, x1
   5e458:      	ldr	x0, [sp, #112]
   5e45c:      	cbz	x0, 0x5e464 <XhandNode::tick()+0x1754>
   5e460:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5e464:      	mov	x19, x21
   5e468:      	add	x0, sp, #72
   5e46c:      	bl	0x3c650 <std::unique_ptr<sensor_msgs::msg::JointState_<std::allocator<void> >, std::default_delete<sensor_msgs::msg::JointState_<std::allocator<void> > > >::~unique_ptr()>
   5e470:      	b	0x5e43c <XhandNode::tick()+0x172c>
   5e474:      	mov	x21, x0
   5e478:      	mov	x20, x1
   5e47c:      	mov	x0, x24
   5e480:      	bl	0x18ed0 <$x+0xb80>    ; __cxa_free_exception@CXXABI_1.3
   5e484:      	b	0x5e458 <XhandNode::tick()+0x1748>
   5e488:      	mov	x21, x0
   5e48c:      	mov	x20, x1
   5e490:      	mov	x0, x19
   5e494:      	bl	0x3c650 <std::unique_ptr<sensor_msgs::msg::JointState_<std::allocator<void> >, std::default_delete<sensor_msgs::msg::JointState_<std::allocator<void> > > >::~unique_ptr()>
   5e498:      	b	0x5e458 <XhandNode::tick()+0x1748>
   5e49c:      	mov	x0, #16
   5e4a0:      	bl	0x187f0 <$x+0x4a0>    ; __cxa_allocate_exception@CXXABI_1.3
   5e4a4:      	adrp	x1, 0x62000 <XhandNode::tick()+0x17a4>
   5e4a8:      	mov	x24, x0
   5e4ac:      	add	x1, x1, #2208    ; 0x628a0 "cannot publish msg which is a null pointer"
   5e4b0:      	bl	0x18650 <$x+0x300>    ; std::runtime_error::runtime_error(char const*)@GLIBCXX_3.4.21
   5e4b4:      	adrp	x2, 0x8d000 <XhandNode::tick()+0x1860>
   5e4b8:      	adrp	x1, 0x8d000 <XhandNode::tick()+0x1864>
   5e4bc:      	mov	x0, x24
   5e4c0:      	ldr	x2, [x2, #4000]
   5e4c4:      	ldr	x1, [x1, #4032]
   5e4c8:      	bl	0x18a90 <$x+0x740>    ; __cxa_throw@CXXABI_1.3
   5e4cc:      	ldr	x2, [sp, #656]
   5e4d0:      	mov	x19, x0
   5e4d4:      	mov	x20, x1
   5e4d8:      	cmp	x2, x25
   5e4dc:      	b.eq	0x5e4f0 <XhandNode::tick()+0x17e0>
   5e4e0:      	ldr	x1, [sp, #672]
   5e4e4:      	mov	x0, x2
   5e4e8:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5e4ec:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5e4f0:      	ldr	x0, [sp, #488]
   5e4f4:      	cmp	x0, x22
   5e4f8:      	b.eq	0x5e508 <XhandNode::tick()+0x17f8>
   5e4fc:      	ldr	x1, [sp, #504]
   5e500:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5e504:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5e508:      	ldr	x0, [sp, #248]
   5e50c:      	cmp	x0, x21
   5e510:      	b.eq	0x5e520 <XhandNode::tick()+0x1810>
   5e514:      	ldr	x1, [sp, #264]
   5e518:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5e51c:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5e520:      	ldr	x0, [sp, #216]
   5e524:      	add	x1, sp, #232
   5e528:      	cmp	x0, x1
   5e52c:      	b.eq	0x5e53c <XhandNode::tick()+0x182c>
   5e530:      	ldr	x1, [sp, #232]
   5e534:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5e538:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5e53c:      	add	x22, sp, #352
   5e540:      	b	0x5e38c <XhandNode::tick()+0x167c>
   5e544:      	mov	x19, x0
   5e548:      	mov	x20, x1
   5e54c:      	ldr	x0, [sp, #32]
   5e550:      	bl	0x2e510 <xhand_control::ErrorStruct::~ErrorStruct()>
   5e554:      	ldr	x21, [sp, #3360]
   5e558:      	mov	x0, x19
   5e55c:      	ldr	x22, [sp, #3368]
   5e560:      	cmp	x20, #1
   5e564:      	b.ne	0x5e5b8 <XhandNode::tick()+0x18a8>
   5e568:      	bl	0x18460 <$x+0x110>    ; __cxa_begin_catch@CXXABI_1.3
   5e56c:      	strb	wzr, [x23, #995]
   5e570:      	ldr	x1, [x0]
   5e574:      	ldr	x1, [x1, #16]
   5e578:      	blr	x1
   5e57c:      	mov	x1, x0
   5e580:      	ldr	x0, [sp, #32]
   5e584:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   5e588:      	ldr	x1, [sp, #32]
   5e58c:      	mov	x0, x23
   5e590:      	bl	0x31070 <XhandNode::disarm(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   5e594:      	ldr	x0, [sp, #944]
   5e598:      	add	x1, sp, #960
   5e59c:      	cmp	x0, x1
   5e5a0:      	b.ne	0x5e63c <XhandNode::tick()+0x192c>
   5e5a4:      	mov	x0, x23
   5e5a8:      	bl	0x47830 <XhandNode::publish_status()>
   5e5ac:      	bl	0x18d30 <$x+0x9e0>    ; __cxa_end_catch@CXXABI_1.3
   5e5b0:      	b	0x5d45c <XhandNode::tick()+0x74c>
   5e5b4:      	b	0x5e474 <XhandNode::tick()+0x1764>
   5e5b8:      	str	x21, [sp, #3360]
   5e5bc:      	str	x22, [sp, #3368]
   5e5c0:      	bl	0x18b60 <$x+0x810>    ; _Unwind_Resume@GCC_3.0
   5e5c4:      	mov	x19, x0
   5e5c8:      	mov	x20, x1
   5e5cc:      	b	0x5e4f0 <XhandNode::tick()+0x17e0>
   5e5d0:      	mov	x19, x0
   5e5d4:      	mov	x20, x1
   5e5d8:      	ldr	x0, [sp, #16]
   5e5dc:      	add	x22, sp, #352
   5e5e0:      	bl	0x18b00 <$x+0x7b0>    ; rclcpp::Time::~Time()
   5e5e4:      	b	0x5e38c <XhandNode::tick()+0x167c>
   5e5e8:      	ldr	x2, [sp, #360]
   5e5ec:      	mov	x19, x0
   5e5f0:      	mov	x20, x1
   5e5f4:      	cmp	x2, x21
   5e5f8:      	b.eq	0x5e54c <XhandNode::tick()+0x183c>
   5e5fc:      	ldr	x1, [sp, #376]
   5e600:      	mov	x0, x2
   5e604:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5e608:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5e60c:      	b	0x5e54c <XhandNode::tick()+0x183c>
   5e610:      	ldr	x2, [sp, #656]
   5e614:      	mov	x19, x0
   5e618:      	mov	x20, x1
   5e61c:      	cmp	x2, x25
   5e620:      	b.eq	0x5e53c <XhandNode::tick()+0x182c>
   5e624:      	ldr	x1, [sp, #672]
   5e628:      	mov	x0, x2
   5e62c:      	add	x22, sp, #352
   5e630:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5e634:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5e638:      	b	0x5e38c <XhandNode::tick()+0x167c>
   5e63c:      	ldr	x1, [sp, #960]
   5e640:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5e644:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5e648:      	b	0x5e5a4 <XhandNode::tick()+0x1894>
   5e64c:      	ldr	x2, [sp, #944]
   5e650:      	add	x1, sp, #960
   5e654:      	mov	x19, x0
   5e658:      	cmp	x2, x1
   5e65c:      	b.eq	0x5e670 <XhandNode::tick()+0x1960>
   5e660:      	ldr	x1, [sp, #960]
   5e664:      	mov	x0, x2
   5e668:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5e66c:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5e670:      	str	x21, [sp, #3360]
   5e674:      	str	x22, [sp, #3368]
   5e678:      	bl	0x18d30 <$x+0x9e0>    ; __cxa_end_catch@CXXABI_1.3
   5e67c:      	mov	x0, x19
   5e680:      	bl	0x18b60 <$x+0x810>    ; _Unwind_Resume@GCC_3.0
   5e684:      	mov	x19, x0
   5e688:      	b	0x5e670 <XhandNode::tick()+0x1960>
   5e68c:      	bl	0x18460 <$x+0x110>    ; __cxa_begin_catch@CXXABI_1.3
   5e690:      	ldr	x0, [sp, #40]
   5e694:      	mov	x1, x20
   5e698:      	bl	0x3e1b0 <void std::_Destroy_aux<false>::__destroy<std_msgs::msg::MultiArrayDimension_<std::allocator<void> >*>(std_msgs::msg::MultiArrayDimension_<std::allocator<void> >*, std_msgs::msg::MultiArrayDimension_<std::allocator<void> >*)>
   5e69c:      	bl	0x18da0 <$x+0xa50>    ; __cxa_rethrow@CXXABI_1.3
   5e6a0:      	mov	x19, x0
   5e6a4:      	mov	x20, x1
   5e6a8:      	mov	x0, x28
   5e6ac:      	bl	0x30c70 <std::vector<std_msgs::msg::MultiArrayDimension_<std::allocator<void> >, std::allocator<std_msgs::msg::MultiArrayDimension_<std::allocator<void> > > >::~vector()>
   5e6b0:      	b	0x5e38c <XhandNode::tick()+0x167c>
   5e6b4:      	mov	x19, x0
   5e6b8:      	mov	x20, x1
   5e6bc:      	bl	0x18d30 <$x+0x9e0>    ; __cxa_end_catch@CXXABI_1.3
   5e6c0:      	ldr	x0, [x28]
   5e6c4:      	ldr	x1, [x28, #16]
   5e6c8:      	sub	x1, x1, x0
   5e6cc:      	cbz	x0, 0x5e38c <XhandNode::tick()+0x167c>
   5e6d0:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5e6d4:      	b	0x5e38c <XhandNode::tick()+0x167c>
   5e6d8:      	mov	x0, #16
   5e6dc:      	bl	0x187f0 <$x+0x4a0>    ; __cxa_allocate_exception@CXXABI_1.3
   5e6e0:      	adrp	x1, 0x62000 <XhandNode::tick()+0x19e0>
   5e6e4:      	mov	x24, x0
   5e6e8:      	add	x1, x1, #2208    ; 0x628a0 "cannot publish msg which is a null pointer"
   5e6ec:      	bl	0x18650 <$x+0x300>    ; std::runtime_error::runtime_error(char const*)@GLIBCXX_3.4.21
   5e6f0:      	adrp	x2, 0x8d000 <XhandNode::tick()+0x1a9c>
   5e6f4:      	adrp	x1, 0x8d000 <XhandNode::tick()+0x1aa0>
   5e6f8:      	mov	x0, x24
   5e6fc:      	ldr	x2, [x2, #4000]
   5e700:      	ldr	x1, [x1, #4032]
   5e704:      	bl	0x18a90 <$x+0x740>    ; __cxa_throw@CXXABI_1.3
   5e708:      	mov	x0, #16
   5e70c:      	bl	0x187f0 <$x+0x4a0>    ; __cxa_allocate_exception@CXXABI_1.3
   5e710:      	adrp	x1, 0x62000 <XhandNode::tick()+0x1a10>
   5e714:      	mov	x24, x0
   5e718:      	add	x1, x1, #2136    ; 0x62858 "intra process publish called after destruction of intra process manager"
   5e71c:      	bl	0x18650 <$x+0x300>    ; std::runtime_error::runtime_error(char const*)@GLIBCXX_3.4.21
   5e720:      	adrp	x2, 0x8d000 <XhandNode::tick()+0x1acc>
   5e724:      	adrp	x1, 0x8d000 <XhandNode::tick()+0x1ad0>
   5e728:      	mov	x0, x24
   5e72c:      	ldr	x2, [x2, #4000]
   5e730:      	ldr	x1, [x1, #4032]
   5e734:      	bl	0x18a90 <$x+0x740>    ; __cxa_throw@CXXABI_1.3
   5e738:      	mov	x21, x0
   5e73c:      	mov	x20, x1
   5e740:      	ldr	x0, [sp, #112]
   5e744:      	cbz	x0, 0x5e74c <XhandNode::tick()+0x1a3c>
   5e748:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5e74c:      	mov	x19, x21
   5e750:      	add	x0, sp, #80
   5e754:      	bl	0x3c860 <std::unique_ptr<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Float32MultiArray_<std::allocator<void> > > >::~unique_ptr()>
   5e758:      	b	0x5e37c <XhandNode::tick()+0x166c>
   5e75c:      	mov	x21, x0
   5e760:      	mov	x20, x1
   5e764:      	mov	x0, x24
   5e768:      	bl	0x18ed0 <$x+0xb80>    ; __cxa_free_exception@CXXABI_1.3
   5e76c:      	b	0x5e740 <XhandNode::tick()+0x1a30>
   5e770:      	b	0x5e75c <XhandNode::tick()+0x1a4c>
   5e774:      	mov	x21, x0
   5e778:      	mov	x20, x1
   5e77c:      	mov	x0, x19
   5e780:      	bl	0x3c860 <std::unique_ptr<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Float32MultiArray_<std::allocator<void> > > >::~unique_ptr()>
   5e784:      	ldr	x0, [sp, #112]
   5e788:      	cbz	x0, 0x5e790 <XhandNode::tick()+0x1a80>
   5e78c:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5e790:      	mov	x19, x21
   5e794:      	add	x0, sp, #72
   5e798:      	bl	0x3c860 <std::unique_ptr<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Float32MultiArray_<std::allocator<void> > > >::~unique_ptr()>
   5e79c:      	b	0x5e37c <XhandNode::tick()+0x166c>
   5e7a0:      	mov	x0, #16
   5e7a4:      	bl	0x187f0 <$x+0x4a0>    ; __cxa_allocate_exception@CXXABI_1.3
   5e7a8:      	adrp	x1, 0x62000 <XhandNode::tick()+0x1aa8>
   5e7ac:      	mov	x24, x0
   5e7b0:      	add	x1, x1, #2208    ; 0x628a0 "cannot publish msg which is a null pointer"
   5e7b4:      	bl	0x18650 <$x+0x300>    ; std::runtime_error::runtime_error(char const*)@GLIBCXX_3.4.21
   5e7b8:      	adrp	x2, 0x8d000 <XhandNode::tick()+0x1b64>
   5e7bc:      	adrp	x1, 0x8d000 <XhandNode::tick()+0x1b68>
   5e7c0:      	mov	x0, x24
   5e7c4:      	ldr	x2, [x2, #4000]
   5e7c8:      	ldr	x1, [x1, #4032]
   5e7cc:      	bl	0x18a90 <$x+0x740>    ; __cxa_throw@CXXABI_1.3
   5e7d0:      	mov	x0, #16
   5e7d4:      	bl	0x187f0 <$x+0x4a0>    ; __cxa_allocate_exception@CXXABI_1.3
   5e7d8:      	adrp	x1, 0x62000 <XhandNode::tick()+0x1ad8>
   5e7dc:      	mov	x24, x0
   5e7e0:      	add	x1, x1, #2136    ; 0x62858 "intra process publish called after destruction of intra process manager"
   5e7e4:      	bl	0x18650 <$x+0x300>    ; std::runtime_error::runtime_error(char const*)@GLIBCXX_3.4.21
   5e7e8:      	adrp	x2, 0x8d000 <XhandNode::tick()+0x1b94>
   5e7ec:      	adrp	x1, 0x8d000 <XhandNode::tick()+0x1b98>
   5e7f0:      	mov	x0, x24
   5e7f4:      	ldr	x2, [x2, #4000]
   5e7f8:      	ldr	x1, [x1, #4032]
   5e7fc:      	bl	0x18a90 <$x+0x740>    ; __cxa_throw@CXXABI_1.3
   5e800:      	mov	x19, x0
   5e804:      	mov	x20, x1
   5e808:      	b	0x5e37c <XhandNode::tick()+0x166c>
   5e80c:      	mov	x21, x0
   5e810:      	mov	x20, x1
   5e814:      	mov	x0, x24
   5e818:      	bl	0x18ed0 <$x+0xb80>    ; __cxa_free_exception@CXXABI_1.3
   5e81c:      	b	0x5e784 <XhandNode::tick()+0x1a74>
   5e820:      	mov	x21, x0
   5e824:      	mov	x20, x1
   5e828:      	b	0x5e784 <XhandNode::tick()+0x1a74>
   5e82c:      	b	0x5e80c <XhandNode::tick()+0x1afc>
   5e830:      	mov	x21, x0
   5e834:      	mov	x20, x1
   5e838:      	mov	x0, x19
   5e83c:      	bl	0x3c860 <std::unique_ptr<std_msgs::msg::Float32MultiArray_<std::allocator<void> >, std::default_delete<std_msgs::msg::Float32MultiArray_<std::allocator<void> > > >::~unique_ptr()>
   5e840:      	b	0x5e740 <XhandNode::tick()+0x1a30>
   5e844:      	ldr	x2, [sp, #96]
   5e848:      	mov	x19, x0
   5e84c:      	mov	x20, x1
   5e850:      	cbz	x2, 0x5e43c <XhandNode::tick()+0x172c>
   5e854:      	mov	x0, x2
   5e858:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5e85c:      	b	0x5e43c <XhandNode::tick()+0x172c>
   5e860:      	ldr	x2, [sp, #216]
   5e864:      	mov	x19, x0
   5e868:      	mov	x20, x1
   5e86c:      	cmp	x2, x21
   5e870:      	b.eq	0x5e884 <XhandNode::tick()+0x1b74>
   5e874:      	ldr	x1, [sp, #232]
   5e878:      	mov	x0, x2
   5e87c:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5e880:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5e884:      	ldr	x0, [sp, #184]
   5e888:      	add	x1, sp, #200
   5e88c:      	cmp	x0, x1
   5e890:      	b.eq	0x5e8a0 <XhandNode::tick()+0x1b90>
   5e894:      	ldr	x1, [sp, #200]
   5e898:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5e89c:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5e8a0:      	mov	x0, x26
   5e8a4:      	bl	0x2e510 <xhand_control::ErrorStruct::~ErrorStruct()>
   5e8a8:      	b	0x5e38c <XhandNode::tick()+0x167c>
   5e8ac:      	mov	x19, x0
   5e8b0:      	mov	x20, x1
   5e8b4:      	b	0x5e884 <XhandNode::tick()+0x1b74>
   5e8b8:      	mov	x19, x0
   5e8bc:      	mov	x20, x1
   5e8c0:      	b	0x5e8a0 <XhandNode::tick()+0x1b90>
   5e8c4:      	mov	x0, #16
   5e8c8:      	bl	0x187f0 <$x+0x4a0>    ; __cxa_allocate_exception@CXXABI_1.3
   5e8cc:      	adrp	x1, 0x62000 <XhandNode::tick()+0x1bcc>
   5e8d0:      	mov	x24, x0
   5e8d4:      	add	x1, x1, #2136    ; 0x62858 "intra process publish called after destruction of intra process manager"
   5e8d8:      	bl	0x18650 <$x+0x300>    ; std::runtime_error::runtime_error(char const*)@GLIBCXX_3.4.21
   5e8dc:      	adrp	x2, 0x8d000 <XhandNode::tick()+0x1c88>
   5e8e0:      	adrp	x1, 0x8d000 <XhandNode::tick()+0x1c8c>
   5e8e4:      	mov	x0, x24
   5e8e8:      	ldr	x2, [x2, #4000]
   5e8ec:      	ldr	x1, [x1, #4032]
   5e8f0:      	bl	0x18a90 <$x+0x740>    ; __cxa_throw@CXXABI_1.3
   5e8f4:      	mov	x21, x0
   5e8f8:      	mov	x20, x1
   5e8fc:      	mov	x0, x19
   5e900:      	bl	0x3c650 <std::unique_ptr<sensor_msgs::msg::JointState_<std::allocator<void> >, std::default_delete<sensor_msgs::msg::JointState_<std::allocator<void> > > >::~unique_ptr()>
   5e904:      	ldr	x0, [sp, #112]
   5e908:      	cbz	x0, 0x5e910 <XhandNode::tick()+0x1c00>
   5e90c:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   5e910:      	mov	x19, x21
   5e914:      	add	x0, sp, #80
   5e918:      	bl	0x3c650 <std::unique_ptr<sensor_msgs::msg::JointState_<std::allocator<void> >, std::default_delete<sensor_msgs::msg::JointState_<std::allocator<void> > > >::~unique_ptr()>
   5e91c:      	b	0x5e43c <XhandNode::tick()+0x172c>
   5e920:      	mov	x0, #16
   5e924:      	bl	0x187f0 <$x+0x4a0>    ; __cxa_allocate_exception@CXXABI_1.3
   5e928:      	adrp	x1, 0x62000 <XhandNode::tick()+0x1c28>
   5e92c:      	mov	x24, x0
   5e930:      	add	x1, x1, #2208    ; 0x628a0 "cannot publish msg which is a null pointer"
   5e934:      	bl	0x18650 <$x+0x300>    ; std::runtime_error::runtime_error(char const*)@GLIBCXX_3.4.21
   5e938:      	adrp	x2, 0x8d000 <XhandNode::tick()+0x1ce4>
   5e93c:      	adrp	x1, 0x8d000 <XhandNode::tick()+0x1ce8>
   5e940:      	mov	x0, x24
   5e944:      	ldr	x2, [x2, #4000]
   5e948:      	ldr	x1, [x1, #4032]
   5e94c:      	bl	0x18a90 <$x+0x740>    ; __cxa_throw@CXXABI_1.3
   5e950:      	mov	x21, x0
   5e954:      	mov	x20, x1
   5e958:      	b	0x5e904 <XhandNode::tick()+0x1bf4>
   5e95c:      	mov	x21, x0
   5e960:      	mov	x20, x1
   5e964:      	mov	x0, x24
   5e968:      	bl	0x18ed0 <$x+0xb80>    ; __cxa_free_exception@CXXABI_1.3
   5e96c:      	b	0x5e904 <XhandNode::tick()+0x1bf4>
   5e970:      	b	0x5e95c <XhandNode::tick()+0x1c4c>
   5e974:      	mov	x19, x0
   5e978:      	mov	x20, x1
   5e97c:      	b	0x5e38c <XhandNode::tick()+0x167c>
   5e980:      	mov	x19, x0
   5e984:      	mov	x20, x1
   5e988:      	b	0x5e508 <XhandNode::tick()+0x17f8>
   5e98c:      	mov	x19, x0
   5e990:      	mov	x20, x1
   5e994:      	b	0x5e520 <XhandNode::tick()+0x1810>
   5e998:      	mov	x20, x1
   5e99c:      	b	0x5e560 <XhandNode::tick()+0x1850>
   5e9a0:      	ldr	x2, [sp, #656]
   5e9a4:      	mov	x19, x0
   5e9a8:      	mov	x20, x1
   5e9ac:      	cmp	x2, x25
   5e9b0:      	b.eq	0x5e9c4 <XhandNode::tick()+0x1cb4>
   5e9b4:      	ldr	x1, [sp, #672]
   5e9b8:      	mov	x0, x2
   5e9bc:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5e9c0:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5e9c4:      	ldr	x0, [sp, #488]
   5e9c8:      	cmp	x0, x22
   5e9cc:      	b.eq	0x5e54c <XhandNode::tick()+0x183c>
   5e9d0:      	ldr	x1, [sp, #504]
   5e9d4:      	add	x1, x1, #1    ; 0x8d001 .data.rel.ro
   5e9d8:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5e9dc:      	b	0x5e54c <XhandNode::tick()+0x183c>
   5e9e0:      	mov	x19, x0
   5e9e4:      	mov	x20, x1
   5e9e8:      	b	0x5e9c4 <XhandNode::tick()+0x1cb4>
   5e9ec:      	ldr	x0, [sp, #128]
   5e9f0:      	ldr	x1, [sp, #144]
   5e9f4:      	sub	x1, x1, x0
   5e9f8:      	cbz	x0, 0x5ea00 <XhandNode::tick()+0x1cf0>
   5e9fc:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5ea00:      	mov	x0, x22
   5ea04:      	bl	0x2d980 <sensor_msgs::msg::JointState_<std::allocator<void> >::~JointState_()>
   5ea08:      	b	0x5e54c <XhandNode::tick()+0x183c>
