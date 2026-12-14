
wujihand_driver/wujihand_driver_node:	file format elf64-littleaarch64

Disassembly of section .text:

000000000005c9a0 <wujihandcpp::device::Hand::check_firmware_version()>:
   5c9a0:      	sub	sp, sp, #416
   5c9a4:      	adrp	x1, 0xbe000 <wujihandcpp::device::Hand::check_firmware_version()+0x18c>
   5c9a8:      	stp	x29, x30, [sp, #288]
   5c9ac:      	add	x29, sp, #288
   5c9b0:      	ldr	x1, [x1, #3856]
   5c9b4:      	stp	x19, x20, [sp, #304]
   5c9b8:      	mov	x19, x0
   5c9bc:      	stp	x21, x22, [sp, #320]
   5c9c0:      	add	x21, sp, #80
   5c9c4:      	mov	x0, x21
   5c9c8:      	stp	x23, x24, [sp, #336]
   5c9cc:      	mov	x24, #25856
   5c9d0:      	adrp	x23, 0x30000 <wujihandcpp::device::Hand::CompatibleControllerOperator::get_joint_actual_effort()+0x160>
   5c9d4:      	stp	x25, x26, [sp, #352]
   5c9d8:      	add	x23, x23, #2784  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::read_async<wujihandcpp::data::joint::FirmwareVersion>
   5c9dc:      	mov	w22, #85
   5c9e0:      	stp	d8, d9, [sp, #384]
   5c9e4:      	movk	x24, #7629, lsl #16
   5c9e8:      	adrp	x25, 0x30000 <wujihandcpp::device::Hand::CompatibleControllerOperator::get_joint_actual_effort()+0x178>
   5c9ec:      	stp	d10, d11, [sp, #400]
   5c9f0:      	ldr	x2, [x1]
   5c9f4:      	str	x2, [sp, #280]
   5c9f8:      	mov	x2, #0
   5c9fc:      	str	xzr, [sp, #80]
   5ca00:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5ca04:      	mov	x2, #25856
   5ca08:      	mov	x0, x19
   5ca0c:      	mov	x4, x21
   5ca10:      	add	x3, x25, #2768  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::read_async<wujihandcpp::data::hand::FirmwareVersion>
   5ca14:      	movk	x2, #7629, lsl #16
   5ca18:      	mov	w1, #1
   5ca1c:      	bl	0x1d430 <$x+0x850>    ; wujihandcpp::protocol::Handler::read_async(int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Handler::Buffer8)
   5ca20:      	sub	w20, w22, #64
   5ca24:      	mov	x0, x21
   5ca28:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5ca2c:      	mov	w1, w20
   5ca30:      	mov	x4, x21
   5ca34:      	add	w20, w20, #16
   5ca38:      	mov	x3, x23
   5ca3c:      	mov	x2, x24
   5ca40:      	mov	x0, x19
   5ca44:      	bl	0x1d430 <$x+0x850>    ; wujihandcpp::protocol::Handler::read_async(int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Handler::Buffer8)
   5ca48:      	cmp	w22, w20
   5ca4c:      	b.ne	0x5ca24 <wujihandcpp::device::Hand::check_firmware_version()+0x84>
   5ca50:      	add	w22, w22, #64
   5ca54:      	cmp	w22, #405
   5ca58:      	b.ne	0x5ca20 <wujihandcpp::device::Hand::check_firmware_version()+0x80>
   5ca5c:      	add	x24, sp, #88
   5ca60:      	mov	x0, x21
   5ca64:      	bl	0x5a880 <wujihandcpp::device::Latch::wait()>
   5ca68:      	str	xzr, [sp, #88]
   5ca6c:      	mov	x0, x24
   5ca70:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5ca74:      	mov	x4, x24
   5ca78:      	add	x3, x25, #2768  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::read_async<wujihandcpp::data::hand::FirmwareVersion>
   5ca7c:      	mov	x2, #25856
   5ca80:      	mov	w1, #1
   5ca84:      	movk	x2, #7629, lsl #16
   5ca88:      	mov	x0, x19
   5ca8c:      	bl	0x1d430 <$x+0x850>    ; wujihandcpp::protocol::Handler::read_async(int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Handler::Buffer8)
   5ca90:      	mov	x0, x24
   5ca94:      	bl	0x5a880 <wujihandcpp::device::Latch::wait()>
   5ca98:      	mov	x0, x19
   5ca9c:      	mov	w1, #1
   5caa0:      	bl	0x1db80 <$x+0xfa0>    ; wujihandcpp::protocol::Handler::get(int)
   5caa4:      	str	w0, [sp, #56]
   5caa8:      	and	w0, w0, #0xff
   5caac:      	cmp	w0, #3
   5cab0:      	b.eq	0x5cabc <wujihandcpp::device::Hand::check_firmware_version()+0x11c>
   5cab4:      	cmp	w0, #2
   5cab8:      	b.ls	0x5d608 <wujihandcpp::device::Hand::check_firmware_version()+0xc68>
   5cabc:      	mov	x0, x19
   5cac0:      	mov	w1, #21
   5cac4:      	mov	w22, #85
   5cac8:      	mov	w20, #1
   5cacc:      	stp	x27, x28, [sp, #368]
   5cad0:      	bl	0x1db80 <$x+0xfa0>    ; wujihandcpp::protocol::Handler::get(int)
   5cad4:      	str	w0, [sp, #64]
   5cad8:      	sub	w21, w22, #64
   5cadc:      	mov	w1, w21
   5cae0:      	mov	x0, x19
   5cae4:      	bl	0x1db80 <$x+0xfa0>    ; wujihandcpp::protocol::Handler::get(int)
   5cae8:      	add	w21, w21, #16
   5caec:      	ldr	w1, [sp, #64]
   5caf0:      	cmp	w1, w0
   5caf4:      	csel	w20, w20, wzr, eq
   5caf8:      	cmp	w21, w22
   5cafc:      	b.ne	0x5cadc <wujihandcpp::device::Hand::check_firmware_version()+0x13c>
   5cb00:      	add	w22, w21, #64
   5cb04:      	cmp	w21, #341
   5cb08:      	b.ne	0x5cad8 <wujihandcpp::device::Hand::check_firmware_version()+0x138>
   5cb0c:      	ldrb	w0, [sp, #56]
   5cb10:      	add	x1, sp, #112
   5cb14:      	str	x1, [sp, #32]
   5cb18:      	str	wzr, [sp, #72]
   5cb1c:      	stp	x1, xzr, [sp, #96]
   5cb20:      	strb	wzr, [sp, #112]
   5cb24:      	cmp	w0, #3
   5cb28:      	b.ne	0x5cb38 <wujihandcpp::device::Hand::check_firmware_version()+0x198>
   5cb2c:      	ldrb	w0, [sp, #57]
   5cb30:      	cmp	w0, #1
   5cb34:      	b.eq	0x5cdd8 <wujihandcpp::device::Hand::check_firmware_version()+0x438>
   5cb38:      	cset	w23, hi
   5cb3c:      	cbnz	w23, 0x5cde0 <wujihandcpp::device::Hand::check_firmware_version()+0x440>
   5cb40:      	ldr	w1, [sp, #56]
   5cb44:      	mov	w0, #259
   5cb48:      	movk	w0, #17408, lsl #16
   5cb4c:      	cmp	w1, w0
   5cb50:      	b.eq	0x5cde0 <wujihandcpp::device::Hand::check_firmware_version()+0x440>
   5cb54:      	add	x27, sp, #160
   5cb58:      	add	x0, sp, #56
   5cb5c:      	mov	x8, x27
   5cb60:      	bl	0x5a610 <wujihandcpp::data::FirmwareVersionData::to_string[abi:cxx11]() const>
   5cb64:      	adrp	x3, 0x85000 <wujihandcpp::device::Hand::check_firmware_version()+0x268>
   5cb68:      	mov	x0, x27
   5cb6c:      	add	x3, x3, #424    ; 0x851a8 "Using firmware version: "
   5cb70:      	mov	x4, #24
   5cb74:      	mov	x2, #0
   5cb78:      	mov	x1, #0
   5cb7c:      	bl	0x58d40 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_replace(unsigned long, unsigned long, char const*, unsigned long)>
   5cb80:      	mov	x1, x0
   5cb84:      	add	x26, sp, #208
   5cb88:      	str	x26, [sp, #192]
   5cb8c:      	ldr	x2, [x1], #16
   5cb90:      	cmp	x2, x1
   5cb94:      	b.eq	0x5cf24 <wujihandcpp::device::Hand::check_firmware_version()+0x584>
   5cb98:      	str	x2, [sp, #192]
   5cb9c:      	ldr	x2, [x0, #16]
   5cba0:      	str	x2, [sp, #208]
   5cba4:      	ldr	x2, [x0, #8]
   5cba8:      	str	x2, [sp, #200]
   5cbac:      	stp	x1, xzr, [x0]
   5cbb0:      	add	x21, sp, #128
   5cbb4:      	add	x1, sp, #192
   5cbb8:      	strb	wzr, [x0, #16]
   5cbbc:      	mov	x8, x21
   5cbc0:      	mov	x0, x1
   5cbc4:      	str	x1, [sp, #24]
   5cbc8:      	adrp	x1, 0x85000 <wujihandcpp::device::Hand::check_firmware_version()+0x2cc>
   5cbcc:      	add	x1, x1, #464    ; 0x851d0 " & "
   5cbd0:      	bl	0x5a740 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >&&, char const*)>
   5cbd4:      	ldr	x0, [sp, #192]
   5cbd8:      	cmp	x0, x26
   5cbdc:      	b.eq	0x5cbec <wujihandcpp::device::Hand::check_firmware_version()+0x24c>
   5cbe0:      	ldr	x1, [sp, #208]
   5cbe4:      	add	x1, x1, #1    ; 0x85001 "y value: "
   5cbe8:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5cbec:      	ldr	x0, [sp, #160]
   5cbf0:      	add	x1, sp, #176
   5cbf4:      	str	x1, [sp, #40]
   5cbf8:      	cmp	x0, x1
   5cbfc:      	b.eq	0x5cc0c <wujihandcpp::device::Hand::check_firmware_version()+0x26c>
   5cc00:      	ldr	x1, [sp, #176]
   5cc04:      	add	x1, x1, #1    ; 0x85001 "y value: "
   5cc08:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5cc0c:      	cbz	w20, 0x5d200 <wujihandcpp::device::Hand::check_firmware_version()+0x860>
   5cc10:      	ldr	x8, [sp, #24]
   5cc14:      	add	x0, sp, #64
   5cc18:      	bl	0x5a610 <wujihandcpp::data::FirmwareVersionData::to_string[abi:cxx11]() const>
   5cc1c:      	ldp	x1, x2, [sp, #192]
   5cc20:      	mov	x0, x21
   5cc24:      	bl	0x586a0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_append(char const*, unsigned long)>
   5cc28:      	ldr	x0, [sp, #192]
   5cc2c:      	cmp	x0, x26
   5cc30:      	b.eq	0x5cc40 <wujihandcpp::device::Hand::check_firmware_version()+0x2a0>
   5cc34:      	ldr	x1, [sp, #208]
   5cc38:      	add	x1, x1, #1    ; 0x85001 "y value: "
   5cc3c:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5cc40:      	ldr	x0, [sp, #104]
   5cc44:      	cbz	x0, 0x5cc80 <wujihandcpp::device::Hand::check_firmware_version()+0x2e0>
   5cc48:      	ldr	x8, [sp, #24]
   5cc4c:      	adrp	x0, 0x85000 <wujihandcpp::device::Hand::check_firmware_version()+0x350>
   5cc50:      	add	x1, sp, #96
   5cc54:      	add	x0, x0, #456    ; 0x851c8 ", SN: "
   5cc58:      	bl	0x58760 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(char const*, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   5cc5c:      	ldp	x1, x2, [sp, #192]
   5cc60:      	mov	x0, x21
   5cc64:      	bl	0x586a0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_append(char const*, unsigned long)>
   5cc68:      	ldr	x0, [sp, #192]
   5cc6c:      	cmp	x0, x26
   5cc70:      	b.eq	0x5cc80 <wujihandcpp::device::Hand::check_firmware_version()+0x2e0>
   5cc74:      	ldr	x1, [sp, #208]
   5cc78:      	add	x1, x1, #1    ; 0x85001 "y value: "
   5cc7c:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5cc80:      	ldp	x1, x2, [sp, #128]
   5cc84:      	mov	w0, #2
   5cc88:      	bl	0x1daf0 <$x+0xf10>    ; wujihandcpp::logging::log(wujihandcpp::logging::Level, char const*, unsigned long)
   5cc8c:      	ldr	x0, [sp, #128]
   5cc90:      	add	x1, sp, #144
   5cc94:      	cmp	x0, x1
   5cc98:      	b.eq	0x5cca8 <wujihandcpp::device::Hand::check_firmware_version()+0x308>
   5cc9c:      	ldr	x1, [sp, #144]
   5cca0:      	add	x1, x1, #1    ; 0x85001 "y value: "
   5cca4:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5cca8:      	cbz	w20, 0x5ccdc <wujihandcpp::device::Hand::check_firmware_version()+0x33c>
   5ccac:      	ldrb	w0, [sp, #64]
   5ccb0:      	cmp	w0, #6
   5ccb4:      	b.ne	0x5ccc4 <wujihandcpp::device::Hand::check_firmware_version()+0x324>
   5ccb8:      	ldrb	w0, [sp, #65]
   5ccbc:      	cmp	w0, #4
   5ccc0:      	b.eq	0x5d47c <wujihandcpp::device::Hand::check_firmware_version()+0xadc>
   5ccc4:      	b.hi	0x5cf94 <wujihandcpp::device::Hand::check_firmware_version()+0x5f4>
   5ccc8:      	ldr	w1, [sp, #64]
   5cccc:      	mov	w0, #1030
   5ccd0:      	movk	w0, #18944, lsl #16
   5ccd4:      	cmp	w1, w0
   5ccd8:      	b.eq	0x5cf94 <wujihandcpp::device::Hand::check_firmware_version()+0x5f4>
   5ccdc:      	ldrb	w0, [sp, #56]
   5cce0:      	cmp	w0, #3
   5cce4:      	b.ne	0x5cfd0 <wujihandcpp::device::Hand::check_firmware_version()+0x630>
   5cce8:      	ldrb	w0, [sp, #57]
   5ccec:      	cmp	w0, #2
   5ccf0:      	b.ne	0x5cfd0 <wujihandcpp::device::Hand::check_firmware_version()+0x630>
   5ccf4:      	ldrb	w0, [sp, #58]
   5ccf8:      	cbz	w0, 0x5d46c <wujihandcpp::device::Hand::check_firmware_version()+0xacc>
   5ccfc:      	nop
   5cd00:      	adrp	x0, 0x85000 <wujihandcpp::device::Hand::check_firmware_version()+0x404>
   5cd04:      	add	x0, x0, #496    ; 0x851f0 "RPdo directly distribute enabled"
   5cd08:      	add	x1, sp, #224
   5cd0c:      	mov	w2, #1
   5cd10:      	strb	w2, [x19, #9]
   5cd14:      	mov	x2, #32
   5cd18:      	ldrb	w3, [x0, #32]
   5cd1c:      	ldp	q0, q1, [x0]
   5cd20:      	strb	w3, [x1, #32]
   5cd24:      	mov	w0, #1
   5cd28:      	stp	q0, q1, [x1]
   5cd2c:      	bl	0x1daf0 <$x+0xf10>    ; wujihandcpp::logging::log(wujihandcpp::logging::Level, char const*, unsigned long)
   5cd30:      	cbz	w23, 0x5cd70 <wujihandcpp::device::Hand::check_firmware_version()+0x3d0>
   5cd34:      	ldrb	w0, [sp, #72]
   5cd38:      	cmp	w0, #1
   5cd3c:      	b.ne	0x5cf30 <wujihandcpp::device::Hand::check_firmware_version()+0x590>
   5cd40:      	ldrb	w0, [sp, #73]
   5cd44:      	cmp	w0, #1
   5cd48:      	b.ne	0x5cf30 <wujihandcpp::device::Hand::check_firmware_version()+0x590>
   5cd4c:      	ldrb	w0, [sp, #74]
   5cd50:      	cbnz	w0, 0x5cf38 <wujihandcpp::device::Hand::check_firmware_version()+0x598>
   5cd54:      	ldrb	w0, [sp, #75]
   5cd58:      	cmp	w0, #0
   5cd5c:      	cset	w0, ne
   5cd60:      	cbnz	w0, 0x5cf38 <wujihandcpp::device::Hand::check_firmware_version()+0x598>
   5cd64:      	ldr	w0, [sp, #72]
   5cd68:      	cmp	w0, #257
   5cd6c:      	b.eq	0x5cf38 <wujihandcpp::device::Hand::check_firmware_version()+0x598>
   5cd70:      	ldr	w1, [sp, #72]
   5cd74:      	str	w1, [x19, #12]
   5cd78:      	ldr	x1, [sp, #32]
   5cd7c:      	ldr	x0, [sp, #96]
   5cd80:      	cmp	x0, x1
   5cd84:      	b.eq	0x5cd94 <wujihandcpp::device::Hand::check_firmware_version()+0x3f4>
   5cd88:      	ldr	x1, [sp, #112]
   5cd8c:      	add	x1, x1, #1    ; 0x85001 "y value: "
   5cd90:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5cd94:      	adrp	x0, 0xbe000 <wujihandcpp::device::Hand::check_firmware_version()+0x57c>
   5cd98:      	ldr	x0, [x0, #3856]
   5cd9c:      	ldr	x2, [sp, #280]
   5cda0:      	ldr	x1, [x0]
   5cda4:      	subs	x2, x2, x1
   5cda8:      	mov	x1, #0
   5cdac:      	b.ne	0x5d4b8 <wujihandcpp::device::Hand::check_firmware_version()+0xb18>
   5cdb0:      	ldp	x29, x30, [sp, #288]
   5cdb4:      	ldp	x19, x20, [sp, #304]
   5cdb8:      	ldp	x21, x22, [sp, #320]
   5cdbc:      	ldp	x23, x24, [sp, #336]
   5cdc0:      	ldp	x25, x26, [sp, #352]
   5cdc4:      	ldp	x27, x28, [sp, #368]
   5cdc8:      	ldp	d8, d9, [sp, #384]
   5cdcc:      	ldp	d10, d11, [sp, #400]
   5cdd0:      	add	sp, sp, #416
   5cdd4:      	ret
   5cdd8:      	ldrb	w0, [sp, #58]
   5cddc:      	cbz	w0, 0x5d460 <wujihandcpp::device::Hand::check_firmware_version()+0xac0>
   5cde0:      	mov	x0, x24
   5cde4:      	str	xzr, [sp, #88]
   5cde8:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5cdec:      	mov	x2, #25856
   5cdf0:      	adrp	x3, 0x30000 <wujihandcpp::device::Hand::check_firmware_version()+0x3a0>
   5cdf4:      	mov	x4, x24
   5cdf8:      	add	x3, x3, #3008  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::read_async<wujihandcpp::data::hand::FullSystemFirmwareVersion>
   5cdfc:      	mov	x0, x19
   5ce00:      	movk	x2, #7629, lsl #16
   5ce04:      	mov	w1, #3
   5ce08:      	bl	0x1d430 <$x+0x850>    ; wujihandcpp::protocol::Handler::read_async(int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Handler::Buffer8)
   5ce0c:      	mov	x0, x24
   5ce10:      	bl	0x5a880 <wujihandcpp::device::Latch::wait()>
   5ce14:      	mov	x0, x19
   5ce18:      	mov	w1, #3
   5ce1c:      	bl	0x1db80 <$x+0xfa0>    ; wujihandcpp::protocol::Handler::get(int)
   5ce20:      	and	w2, w0, #0xff
   5ce24:      	str	w0, [sp, #72]
   5ce28:      	cmp	w2, #1
   5ce2c:      	b.eq	0x5cf04 <wujihandcpp::device::Hand::check_firmware_version()+0x564>
   5ce30:      	cset	w1, hi
   5ce34:      	cbnz	w1, 0x5cff0 <wujihandcpp::device::Hand::check_firmware_version()+0x650>
   5ce38:      	cmp	w0, #257
   5ce3c:      	b.eq	0x5cff0 <wujihandcpp::device::Hand::check_firmware_version()+0x650>
   5ce40:      	mov	w23, #1
   5ce44:      	cbz	w2, 0x5cb54 <wujihandcpp::device::Hand::check_firmware_version()+0x1b4>
   5ce48:      	add	x0, sp, #192
   5ce4c:      	mov	x21, x0
   5ce50:      	add	x0, sp, #72
   5ce54:      	mov	x8, x21
   5ce58:      	str	x21, [sp, #24]
   5ce5c:      	bl	0x5a610 <wujihandcpp::data::FirmwareVersionData::to_string[abi:cxx11]() const>
   5ce60:      	add	x27, sp, #160
   5ce64:      	adrp	x0, 0x85000 <wujihandcpp::device::Hand::check_firmware_version()+0x568>
   5ce68:      	mov	x8, x27
   5ce6c:      	add	x0, x0, #424    ; 0x851a8 "Using firmware version: "
   5ce70:      	mov	x1, x21
   5ce74:      	bl	0x58fb0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(char const*, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >&&)>
   5ce78:      	ldr	x0, [sp, #192]
   5ce7c:      	add	x26, sp, #208
   5ce80:      	cmp	x0, x26
   5ce84:      	b.eq	0x5ce94 <wujihandcpp::device::Hand::check_firmware_version()+0x4f4>
   5ce88:      	ldr	x1, [sp, #208]
   5ce8c:      	add	x1, x1, #1    ; 0x85001 "y value: "
   5ce90:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5ce94:      	ldr	x0, [sp, #104]
   5ce98:      	cbz	x0, 0x5ced4 <wujihandcpp::device::Hand::check_firmware_version()+0x534>
   5ce9c:      	ldr	x8, [sp, #24]
   5cea0:      	adrp	x0, 0x85000 <wujihandcpp::device::Hand::check_firmware_version()+0x5a4>
   5cea4:      	add	x1, sp, #96
   5cea8:      	add	x0, x0, #456    ; 0x851c8 ", SN: "
   5ceac:      	bl	0x58760 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(char const*, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   5ceb0:      	ldp	x1, x2, [sp, #192]
   5ceb4:      	mov	x0, x27
   5ceb8:      	bl	0x586a0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_append(char const*, unsigned long)>
   5cebc:      	ldr	x0, [sp, #192]
   5cec0:      	cmp	x0, x26
   5cec4:      	b.eq	0x5ced4 <wujihandcpp::device::Hand::check_firmware_version()+0x534>
   5cec8:      	ldr	x1, [sp, #208]
   5cecc:      	add	x1, x1, #1    ; 0x85001 "y value: "
   5ced0:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5ced4:      	ldp	x1, x2, [sp, #160]
   5ced8:      	mov	w0, #2
   5cedc:      	bl	0x1daf0 <$x+0xf10>    ; wujihandcpp::logging::log(wujihandcpp::logging::Level, char const*, unsigned long)
   5cee0:      	ldr	x0, [sp, #160]
   5cee4:      	add	x1, sp, #176
   5cee8:      	cmp	x0, x1
   5ceec:      	b.eq	0x5cefc <wujihandcpp::device::Hand::check_firmware_version()+0x55c>
   5cef0:      	ldr	x1, [sp, #176]
   5cef4:      	add	x1, x1, #1    ; 0x85001 "y value: "
   5cef8:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5cefc:      	mov	w23, #1
   5cf00:      	b	0x5cca8 <wujihandcpp::device::Hand::check_firmware_version()+0x308>
   5cf04:      	ubfx	w1, w0, #8, #8
   5cf08:      	cmp	w1, #1
   5cf0c:      	b.ne	0x5ce30 <wujihandcpp::device::Hand::check_firmware_version()+0x490>
   5cf10:      	tst	x0, #0xff0000
   5cf14:      	b.ne	0x5cff0 <wujihandcpp::device::Hand::check_firmware_version()+0x650>
   5cf18:      	cmp	wzr, w0, lsr #24
   5cf1c:      	cset	w1, ne
   5cf20:      	b	0x5ce34 <wujihandcpp::device::Hand::check_firmware_version()+0x494>
   5cf24:      	ldp	x2, x3, [x0, #16]
   5cf28:      	stp	x2, x3, [sp, #208]
   5cf2c:      	b	0x5cba4 <wujihandcpp::device::Hand::check_firmware_version()+0x204>
   5cf30:      	cset	w0, hi
   5cf34:      	b	0x5cd60 <wujihandcpp::device::Hand::check_firmware_version()+0x3c0>
   5cf38:      	adrp	x0, 0x85000 <wujihandcpp::device::Hand::check_firmware_version()+0x63c>
   5cf3c:      	add	x0, x0, #536    ; 0x85218 "TPdo proactively report enabled"
   5cf40:      	add	x20, sp, #224
   5cf44:      	mov	w21, #1
   5cf48:      	strb	w21, [x19, #11]
   5cf4c:      	mov	x1, x20
   5cf50:      	ldp	q0, q1, [x0]
   5cf54:      	mov	x2, #31
   5cf58:      	mov	w0, #1
   5cf5c:      	stp	q0, q1, [x20]
   5cf60:      	bl	0x1daf0 <$x+0xf10>    ; wujihandcpp::logging::log(wujihandcpp::logging::Level, char const*, unsigned long)
   5cf64:      	adrp	x3, 0x85000 <wujihandcpp::device::Hand::check_firmware_version()+0x668>
   5cf68:      	add	x3, x3, #568    ; 0x85238 "Exception detect enabled"
   5cf6c:      	strb	w21, [x19, #10]
   5cf70:      	mov	x1, x20
   5cf74:      	mov	x2, #24
   5cf78:      	mov	w0, #1
   5cf7c:      	ldr	q1, [x3]
   5cf80:      	ldur	q0, [x3, #9]
   5cf84:      	str	q1, [sp, #224]
   5cf88:      	stur	q0, [x20, #9]
   5cf8c:      	bl	0x1daf0 <$x+0xf10>    ; wujihandcpp::logging::log(wujihandcpp::logging::Level, char const*, unsigned long)
   5cf90:      	b	0x5cd70 <wujihandcpp::device::Hand::check_firmware_version()+0x3d0>
   5cf94:      	adrp	x0, 0x85000 <wujihandcpp::device::Hand::check_firmware_version()+0x698>
   5cf98:      	add	x0, x0, #600    ; 0x85258 "Firmware filter enabled"
   5cf9c:      	add	x1, sp, #224
   5cfa0:      	mov	w2, #1
   5cfa4:      	strb	w2, [x19, #8]
   5cfa8:      	mov	x2, #23
   5cfac:      	ldp	x4, x5, [x0]
   5cfb0:      	stp	x4, x5, [sp, #224]
   5cfb4:      	ldr	x3, [x0, #16]
   5cfb8:      	str	x3, [x1, #16]
   5cfbc:      	mov	w0, #1
   5cfc0:      	bl	0x1daf0 <$x+0xf10>    ; wujihandcpp::logging::log(wujihandcpp::logging::Level, char const*, unsigned long)
   5cfc4:      	ldrb	w0, [sp, #56]
   5cfc8:      	cmp	w0, #3
   5cfcc:      	b.eq	0x5cce8 <wujihandcpp::device::Hand::check_firmware_version()+0x348>
   5cfd0:      	cset	w0, hi
   5cfd4:      	cbnz	w0, 0x5cd00 <wujihandcpp::device::Hand::check_firmware_version()+0x360>
   5cfd8:      	ldr	w1, [sp, #56]
   5cfdc:      	mov	w0, #515
   5cfe0:      	movk	w0, #16896, lsl #16
   5cfe4:      	cmp	w1, w0
   5cfe8:      	b.ne	0x5cd30 <wujihandcpp::device::Hand::check_firmware_version()+0x390>
   5cfec:      	b	0x5cd00 <wujihandcpp::device::Hand::check_firmware_version()+0x360>
   5cff0:      	mov	x0, x24
   5cff4:      	str	xzr, [sp, #88]
   5cff8:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5cffc:      	mov	x2, #25856
   5d000:      	adrp	x3, 0x30000 <wujihandcpp::device::Hand::check_firmware_version()+0x5ac>
   5d004:      	mov	x4, x24
   5d008:      	add	x3, x3, #2800  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::read_async<wujihandcpp::data::hand::ProductSNPart1>
   5d00c:      	mov	x0, x19
   5d010:      	movk	x2, #7629, lsl #16
   5d014:      	mov	w1, #4
   5d018:      	bl	0x1d430 <$x+0x850>    ; wujihandcpp::protocol::Handler::read_async(int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Handler::Buffer8)
   5d01c:      	mov	x0, x24
   5d020:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5d024:      	mov	x2, #25856
   5d028:      	adrp	x3, 0x30000 <wujihandcpp::device::Hand::check_firmware_version()+0x5d4>
   5d02c:      	mov	x4, x24
   5d030:      	add	x3, x3, #2816  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::read_async<wujihandcpp::data::hand::ProductSNPart2>
   5d034:      	mov	x0, x19
   5d038:      	movk	x2, #7629, lsl #16
   5d03c:      	mov	w1, #5
   5d040:      	bl	0x1d430 <$x+0x850>    ; wujihandcpp::protocol::Handler::read_async(int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Handler::Buffer8)
   5d044:      	mov	x0, x24
   5d048:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5d04c:      	mov	x2, #25856
   5d050:      	adrp	x3, 0x30000 <wujihandcpp::device::Hand::check_firmware_version()+0x5fc>
   5d054:      	mov	x4, x24
   5d058:      	add	x3, x3, #2832  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::read_async<wujihandcpp::data::hand::ProductSNPart3>
   5d05c:      	mov	x0, x19
   5d060:      	movk	x2, #7629, lsl #16
   5d064:      	mov	w1, #6
   5d068:      	bl	0x1d430 <$x+0x850>    ; wujihandcpp::protocol::Handler::read_async(int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Handler::Buffer8)
   5d06c:      	mov	x0, x24
   5d070:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5d074:      	mov	x2, #25856
   5d078:      	adrp	x3, 0x30000 <wujihandcpp::device::Hand::check_firmware_version()+0x624>
   5d07c:      	mov	x4, x24
   5d080:      	add	x3, x3, #2848  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::read_async<wujihandcpp::data::hand::ProductSNPart4>
   5d084:      	mov	x0, x19
   5d088:      	movk	x2, #7629, lsl #16
   5d08c:      	mov	w1, #7
   5d090:      	bl	0x1d430 <$x+0x850>    ; wujihandcpp::protocol::Handler::read_async(int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Handler::Buffer8)
   5d094:      	mov	x0, x24
   5d098:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5d09c:      	mov	x2, #25856
   5d0a0:      	adrp	x3, 0x30000 <wujihandcpp::device::Hand::check_firmware_version()+0x64c>
   5d0a4:      	mov	x4, x24
   5d0a8:      	add	x3, x3, #2864  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::read_async<wujihandcpp::data::hand::ProductSNPart5>
   5d0ac:      	mov	x0, x19
   5d0b0:      	movk	x2, #7629, lsl #16
   5d0b4:      	mov	w1, #8
   5d0b8:      	bl	0x1d430 <$x+0x850>    ; wujihandcpp::protocol::Handler::read_async(int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Handler::Buffer8)
   5d0bc:      	mov	x0, x24
   5d0c0:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   5d0c4:      	mov	x2, #25856
   5d0c8:      	adrp	x3, 0x30000 <wujihandcpp::device::Hand::check_firmware_version()+0x674>
   5d0cc:      	mov	x4, x24
   5d0d0:      	add	x3, x3, #2880  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::read_async<wujihandcpp::data::hand::ProductSNPart6>
   5d0d4:      	mov	x0, x19
   5d0d8:      	movk	x2, #7629, lsl #16
   5d0dc:      	mov	w1, #9
   5d0e0:      	bl	0x1d430 <$x+0x850>    ; wujihandcpp::protocol::Handler::read_async(int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Handler::Buffer8)
   5d0e4:      	mov	x0, x24
   5d0e8:      	bl	0x5a880 <wujihandcpp::device::Latch::wait()>
   5d0ec:      	mov	x0, x19
   5d0f0:      	mov	w1, #4
   5d0f4:      	stp	xzr, xzr, [sp, #160]
   5d0f8:      	str	xzr, [sp, #176]
   5d0fc:      	bl	0x1db80 <$x+0xfa0>    ; wujihandcpp::protocol::Handler::get(int)
   5d100:      	fmov	d8, x0
   5d104:      	mov	w1, #5
   5d108:      	mov	x0, x19
   5d10c:      	bl	0x1db80 <$x+0xfa0>    ; wujihandcpp::protocol::Handler::get(int)
   5d110:      	fmov	d11, x0
   5d114:      	mov	w1, #6
   5d118:      	mov	x0, x19
   5d11c:      	bl	0x1db80 <$x+0xfa0>    ; wujihandcpp::protocol::Handler::get(int)
   5d120:      	fmov	d10, x0
   5d124:      	mov	w1, #7
   5d128:      	mov	x0, x19
   5d12c:      	bl	0x1db80 <$x+0xfa0>    ; wujihandcpp::protocol::Handler::get(int)
   5d130:      	fmov	d9, x0
   5d134:      	mov	w1, #8
   5d138:      	mov	x0, x19
   5d13c:      	bl	0x1db80 <$x+0xfa0>    ; wujihandcpp::protocol::Handler::get(int)
   5d140:      	mov	x21, x0
   5d144:      	mov	w1, #9
   5d148:      	mov	x0, x19
   5d14c:      	bl	0x1db80 <$x+0xfa0>    ; wujihandcpp::protocol::Handler::get(int)
   5d150:      	mov	v0.16b, v8.16b
   5d154:      	add	x27, sp, #160
   5d158:      	mov	x1, x27
   5d15c:      	mov	w3, #1
   5d160:      	mov	x2, #0
   5d164:      	stp	w21, w0, [sp, #176]
   5d168:      	mov	v0.s[1], v11.s[0]
   5d16c:      	mov	v0.s[2], v10.s[0]
   5d170:      	mov	v0.s[3], v9.s[0]
   5d174:      	str	q0, [sp, #160]
   5d178:      	b	0x5d194 <wujihandcpp::device::Hand::check_firmware_version()+0x7f4>
   5d17c:      	cmp	w0, #48
   5d180:      	add	x2, x2, #1
   5d184:      	csel	w3, w3, wzr, eq
   5d188:      	add	x1, x1, #1    ; 0x85001 "y value: "
   5d18c:      	cmp	x2, #24
   5d190:      	b.eq	0x5d4a4 <wujihandcpp::device::Hand::check_firmware_version()+0xb04>
   5d194:      	ldrb	w0, [x1]
   5d198:      	cbnz	w0, 0x5d17c <wujihandcpp::device::Hand::check_firmware_version()+0x7dc>
   5d19c:      	cmp	x2, #0
   5d1a0:      	cset	w0, ne
   5d1a4:      	eor	w3, w3, #0x1
   5d1a8:      	tst	w0, w3
   5d1ac:      	add	x0, sp, #192
   5d1b0:      	str	x0, [sp, #24]
   5d1b4:      	b.eq	0x5d490 <wujihandcpp::device::Hand::check_firmware_version()+0xaf0>
   5d1b8:      	add	x26, sp, #208
   5d1bc:      	add	x2, x27, x2
   5d1c0:      	mov	x1, x27
   5d1c4:      	str	x26, [sp, #192]
   5d1c8:      	bl	0x21400 <void std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_construct<char const*>(char const*, char const*, std::forward_iterator_tag) (.isra.0)>
   5d1cc:      	ldr	x1, [sp, #24]
   5d1d0:      	add	x0, sp, #96
   5d1d4:      	bl	0x212c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::operator=(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >&&) (.isra.0)>
   5d1d8:      	ldr	x0, [sp, #192]
   5d1dc:      	cmp	x0, x26
   5d1e0:      	b.eq	0x5d1f0 <wujihandcpp::device::Hand::check_firmware_version()+0x850>
   5d1e4:      	ldr	x1, [sp, #208]
   5d1e8:      	add	x1, x1, #1    ; 0x85001 "y value: "
   5d1ec:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5d1f0:      	ldrb	w2, [sp, #72]
   5d1f4:      	mov	w23, #1
   5d1f8:      	cbz	w2, 0x5cb54 <wujihandcpp::device::Hand::check_firmware_version()+0x1b4>
   5d1fc:      	b	0x5ce48 <wujihandcpp::device::Hand::check_firmware_version()+0x4a8>
   5d200:      	ldr	x1, [sp, #136]
   5d204:      	mov	x0, #9223372036854775807
   5d208:      	sub	x0, x0, x1
   5d20c:      	cmp	x0, #7
   5d210:      	b.ls	0x5d4c8 <wujihandcpp::device::Hand::check_firmware_version()+0xb28>
   5d214:      	adrp	x1, 0x85000 <wujihandcpp::device::Hand::check_firmware_version()+0x914>
   5d218:      	mov	x0, x21
   5d21c:      	add	x1, x1, #472    ; 0x851d8 "[Matrix]"
   5d220:      	mov	x2, #8
   5d224:      	bl	0x586a0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_append(char const*, unsigned long)>
   5d228:      	ldr	x0, [sp, #104]
   5d22c:      	cbnz	x0, 0x5d424 <wujihandcpp::device::Hand::check_firmware_version()+0xa84>
   5d230:      	ldp	x1, x2, [sp, #128]
   5d234:      	mov	w0, #2
   5d238:      	mov	w28, #85
   5d23c:      	bl	0x1daf0 <$x+0xf10>    ; wujihandcpp::logging::log(wujihandcpp::logging::Level, char const*, unsigned long)
   5d240:      	strb	wzr, [sp, #176]
   5d244:      	ldr	x0, [sp, #40]
   5d248:      	adrp	x1, 0x85000 <wujihandcpp::device::Hand::check_firmware_version()+0x948>
   5d24c:      	add	x1, x1, #488    ; 0x851e8 "  "
   5d250:      	str	x1, [sp, #8]
   5d254:      	str	x0, [sp, #160]
   5d258:      	add	x0, sp, #176
   5d25c:      	str	x0, [sp, #40]
   5d260:      	sub	w22, w28, #64
   5d264:      	str	xzr, [sp, #168]
   5d268:      	strb	wzr, [x0]
   5d26c:      	ldr	x0, [sp, #168]
   5d270:      	mov	x1, #9223372036854775807
   5d274:      	sub	x0, x1, x0
   5d278:      	cmp	x0, #1
   5d27c:      	b.ls	0x5d4ac <wujihandcpp::device::Hand::check_firmware_version()+0xb0c>
   5d280:      	ldr	x1, [sp, #8]
   5d284:      	mov	x0, x27
   5d288:      	mov	x2, #2
   5d28c:      	bl	0x586a0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_append(char const*, unsigned long)>
   5d290:      	mov	w1, w22
   5d294:      	mov	x0, x19
   5d298:      	bl	0x1db80 <$x+0xfa0>    ; wujihandcpp::protocol::Handler::get(int)
   5d29c:      	mov	x1, x0
   5d2a0:      	mov	x0, x24
   5d2a4:      	str	w1, [sp, #88]
   5d2a8:      	stp	x26, xzr, [sp, #192]
   5d2ac:      	strb	wzr, [sp, #208]
   5d2b0:      	bl	0x1d8e0 <$x+0xd00>    ; wujihandcpp::data::FirmwareVersionData::string_length() const
   5d2b4:      	ldr	x25, [sp, #200]
   5d2b8:      	mov	x21, x0
   5d2bc:      	cmp	x0, x25
   5d2c0:      	b.hi	0x5d3a4 <wujihandcpp::device::Hand::check_firmware_version()+0xa04>
   5d2c4:      	b.hs	0x5d2d4 <wujihandcpp::device::Hand::check_firmware_version()+0x934>
   5d2c8:      	ldr	x0, [sp, #192]
   5d2cc:      	str	x21, [sp, #200]
   5d2d0:      	strb	wzr, [x0, x21]
   5d2d4:      	ldr	x1, [sp, #192]
   5d2d8:      	mov	x0, x24
   5d2dc:      	bl	0x1d9c0 <$x+0xde0>    ; wujihandcpp::data::FirmwareVersionData::write_to_string(char*) const
   5d2e0:      	ldp	x1, x2, [sp, #192]
   5d2e4:      	mov	x0, x27
   5d2e8:      	bl	0x586a0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_append(char const*, unsigned long)>
   5d2ec:      	ldr	x0, [sp, #192]
   5d2f0:      	cmp	x0, x26
   5d2f4:      	b.eq	0x5d330 <wujihandcpp::device::Hand::check_firmware_version()+0x990>
   5d2f8:      	ldr	x1, [sp, #208]
   5d2fc:      	add	w22, w22, #16
   5d300:      	add	x1, x1, #1    ; 0x85001 "y value: "
   5d304:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5d308:      	cmp	w22, w28
   5d30c:      	b.ne	0x5d26c <wujihandcpp::device::Hand::check_firmware_version()+0x8cc>
   5d310:      	ldp	x1, x2, [sp, #160]
   5d314:      	add	w28, w28, #64
   5d318:      	mov	w0, #2
   5d31c:      	bl	0x1daf0 <$x+0xf10>    ; wujihandcpp::logging::log(wujihandcpp::logging::Level, char const*, unsigned long)
   5d320:      	cmp	w28, #405
   5d324:      	b.eq	0x5d354 <wujihandcpp::device::Hand::check_firmware_version()+0x9b4>
   5d328:      	ldr	x0, [sp, #160]
   5d32c:      	b	0x5d260 <wujihandcpp::device::Hand::check_firmware_version()+0x8c0>
   5d330:      	add	w22, w22, #16
   5d334:      	cmp	w28, w22
   5d338:      	b.ne	0x5d26c <wujihandcpp::device::Hand::check_firmware_version()+0x8cc>
   5d33c:      	ldp	x1, x2, [sp, #160]
   5d340:      	add	w28, w28, #64
   5d344:      	mov	w0, #2
   5d348:      	bl	0x1daf0 <$x+0xf10>    ; wujihandcpp::logging::log(wujihandcpp::logging::Level, char const*, unsigned long)
   5d34c:      	cmp	w28, #405
   5d350:      	b.ne	0x5d328 <wujihandcpp::device::Hand::check_firmware_version()+0x988>
   5d354:      	adrp	x3, 0x85000 <wujihandcpp::device::Hand::check_firmware_version()+0xa54>
   5d358:      	add	x3, x3, #624    ; 0x85270 "Inconsistent driver board firmware version detected"
   5d35c:      	add	x1, sp, #224
   5d360:      	mov	w0, #3
   5d364:      	mov	x2, #51
   5d368:      	ldp	q1, q2, [x3]
   5d36c:      	ldr	q0, [x3, #32]
   5d370:      	ldr	w3, [x3, #48]
   5d374:      	str	w3, [x1, #48]
   5d378:      	stp	q1, q2, [x1]
   5d37c:      	str	q0, [x1, #32]
   5d380:      	bl	0x1daf0 <$x+0xf10>    ; wujihandcpp::logging::log(wujihandcpp::logging::Level, char const*, unsigned long)
   5d384:      	ldr	x1, [sp, #40]
   5d388:      	ldr	x0, [sp, #160]
   5d38c:      	cmp	x0, x1
   5d390:      	b.eq	0x5cc8c <wujihandcpp::device::Hand::check_firmware_version()+0x2ec>
   5d394:      	ldr	x1, [sp, #176]
   5d398:      	add	x1, x1, #1    ; 0x85001 "y value: "
   5d39c:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5d3a0:      	b	0x5cc8c <wujihandcpp::device::Hand::check_firmware_version()+0x2ec>
   5d3a4:      	sub	x1, x0, x25
   5d3a8:      	mov	x0, #9223372036854775807
   5d3ac:      	sub	x0, x0, x25
   5d3b0:      	str	x1, [sp, #16]
   5d3b4:      	cmp	x0, x1
   5d3b8:      	b.lo	0x5d4bc <wujihandcpp::device::Hand::check_firmware_version()+0xb1c>
   5d3bc:      	ldr	x1, [sp, #192]
   5d3c0:      	mov	x2, #15
   5d3c4:      	ldr	x0, [sp, #208]
   5d3c8:      	cmp	x1, x26
   5d3cc:      	csel	x0, x0, x2, ne
   5d3d0:      	cmp	x21, x0
   5d3d4:      	b.hi	0x5d3f4 <wujihandcpp::device::Hand::check_firmware_version()+0xa54>
   5d3d8:      	ldr	x2, [sp, #16]
   5d3dc:      	add	x0, x1, x25
   5d3e0:      	cmp	x2, #1
   5d3e4:      	b.eq	0x5d41c <wujihandcpp::device::Hand::check_firmware_version()+0xa7c>
   5d3e8:      	mov	w1, #0
   5d3ec:      	bl	0x1d0e0 <$x+0x500>    ; memset@GLIBC_2.17
   5d3f0:      	b	0x5d2c8 <wujihandcpp::device::Hand::check_firmware_version()+0x928>
   5d3f4:      	ldp	x4, x0, [sp, #16]
   5d3f8:      	mov	x1, x25
   5d3fc:      	mov	x3, #0
   5d400:      	mov	x2, #0
   5d404:      	bl	0x58520 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_mutate(unsigned long, unsigned long, char const*, unsigned long)>
   5d408:      	ldr	x2, [sp, #16]
   5d40c:      	ldr	x1, [sp, #192]
   5d410:      	add	x0, x1, x25
   5d414:      	cmp	x2, #1
   5d418:      	b.ne	0x5d3e8 <wujihandcpp::device::Hand::check_firmware_version()+0xa48>
   5d41c:      	strb	wzr, [x1, x25]
   5d420:      	b	0x5d2c8 <wujihandcpp::device::Hand::check_firmware_version()+0x928>
   5d424:      	ldr	x8, [sp, #24]
   5d428:      	adrp	x0, 0x85000 <wujihandcpp::device::Hand::check_firmware_version()+0xb28>
   5d42c:      	add	x1, sp, #96
   5d430:      	add	x0, x0, #456    ; 0x851c8 ", SN: "
   5d434:      	bl	0x58760 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(char const*, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   5d438:      	ldp	x1, x2, [sp, #192]
   5d43c:      	mov	x0, x21
   5d440:      	bl	0x586a0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_append(char const*, unsigned long)>
   5d444:      	ldr	x0, [sp, #192]
   5d448:      	cmp	x0, x26
   5d44c:      	b.eq	0x5d230 <wujihandcpp::device::Hand::check_firmware_version()+0x890>
   5d450:      	ldr	x1, [sp, #208]
   5d454:      	add	x1, x1, #1    ; 0x85001 "y value: "
   5d458:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5d45c:      	b	0x5d230 <wujihandcpp::device::Hand::check_firmware_version()+0x890>
   5d460:      	ldrb	w0, [sp, #59]
   5d464:      	cmp	w0, #68
   5d468:      	b	0x5cb38 <wujihandcpp::device::Hand::check_firmware_version()+0x198>
   5d46c:      	ldrb	w0, [sp, #59]
   5d470:      	cmp	w0, #66
   5d474:      	b.ls	0x5cfd8 <wujihandcpp::device::Hand::check_firmware_version()+0x638>
   5d478:      	b	0x5cd00 <wujihandcpp::device::Hand::check_firmware_version()+0x360>
   5d47c:      	ldrb	w0, [sp, #66]
   5d480:      	cbnz	w0, 0x5cf94 <wujihandcpp::device::Hand::check_firmware_version()+0x5f4>
   5d484:      	ldrb	w0, [sp, #67]
   5d488:      	cmp	w0, #74
   5d48c:      	b	0x5ccc4 <wujihandcpp::device::Hand::check_firmware_version()+0x324>
   5d490:      	adrp	x1, 0x85000 <wujihandcpp::device::Hand::check_firmware_version()+0xb90>
   5d494:      	add	x1, x1, #448    ; 0x851c0 .rodata
   5d498:      	bl	0x215c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   5d49c:      	add	x26, sp, #208
   5d4a0:      	b	0x5d1cc <wujihandcpp::device::Hand::check_firmware_version()+0x82c>
   5d4a4:      	mov	w0, #1
   5d4a8:      	b	0x5d1a4 <wujihandcpp::device::Hand::check_firmware_version()+0x804>
   5d4ac:      	adrp	x0, 0x84000 <wujihandcpp::device::Hand::check_firmware_version()+0xba8>
   5d4b0:      	add	x0, x0, #3904    ; 0x84f40 "basic_string::append"
   5d4b4:      	bl	0x1d0b0 <$x+0x4d0>    ; std::__throw_length_error(char const*)@GLIBCXX_3.4
   5d4b8:      	bl	0x1ce20 <$x+0x240>    ; __stack_chk_fail@GLIBC_2.17
   5d4bc:      	adrp	x0, 0x85000 <wujihandcpp::device::Hand::check_firmware_version()+0xbbc>
   5d4c0:      	add	x0, x0, #120    ; 0x85078 "basic_string::_M_replace_aux"
   5d4c4:      	bl	0x1d0b0 <$x+0x4d0>    ; std::__throw_length_error(char const*)@GLIBCXX_3.4
   5d4c8:      	adrp	x0, 0x84000 <wujihandcpp::device::Hand::check_firmware_version()+0xbc4>
   5d4cc:      	add	x0, x0, #3904    ; 0x84f40 "basic_string::append"
   5d4d0:      	bl	0x1d0b0 <$x+0x4d0>    ; std::__throw_length_error(char const*)@GLIBCXX_3.4
   5d4d4:      	ldr	x2, [sp, #192]
   5d4d8:      	mov	x19, x0
   5d4dc:      	cmp	x2, x26
   5d4e0:      	b.eq	0x5d4f4 <wujihandcpp::device::Hand::check_firmware_version()+0xb54>
   5d4e4:      	ldr	x1, [sp, #208]
   5d4e8:      	mov	x0, x2
   5d4ec:      	add	x1, x1, #1    ; 0x85001 "y value: "
   5d4f0:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5d4f4:      	ldr	x0, [sp, #160]
   5d4f8:      	add	x1, sp, #176
   5d4fc:      	cmp	x0, x1
   5d500:      	b.eq	0x5d510 <wujihandcpp::device::Hand::check_firmware_version()+0xb70>
   5d504:      	ldr	x1, [sp, #176]
   5d508:      	add	x1, x1, #1    ; 0x85001 "y value: "
   5d50c:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5d510:      	ldr	x1, [sp, #32]
   5d514:      	ldr	x0, [sp, #96]
   5d518:      	cmp	x0, x1
   5d51c:      	b.eq	0x5d52c <wujihandcpp::device::Hand::check_firmware_version()+0xb8c>
   5d520:      	ldr	x1, [sp, #112]
   5d524:      	add	x1, x1, #1    ; 0x85001 "y value: "
   5d528:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5d52c:      	mov	x0, x19
   5d530:      	bl	0x1dbe0 <$x+0x1000>    ; _Unwind_Resume@GCC_3.0
   5d534:      	mov	x19, x0
   5d538:      	b	0x5d4f4 <wujihandcpp::device::Hand::check_firmware_version()+0xb54>
   5d53c:      	ldr	x2, [sp, #192]
   5d540:      	mov	x19, x0
   5d544:      	cmp	x2, x26
   5d548:      	b.eq	0x5d55c <wujihandcpp::device::Hand::check_firmware_version()+0xbbc>
   5d54c:      	ldr	x1, [sp, #208]
   5d550:      	mov	x0, x2
   5d554:      	add	x1, x1, #1    ; 0x85001 "y value: "
   5d558:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5d55c:      	ldr	x1, [sp, #40]
   5d560:      	ldr	x0, [sp, #160]
   5d564:      	cmp	x0, x1
   5d568:      	b.eq	0x5d578 <wujihandcpp::device::Hand::check_firmware_version()+0xbd8>
   5d56c:      	ldr	x1, [sp, #176]
   5d570:      	add	x1, x1, #1    ; 0x85001 "y value: "
   5d574:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5d578:      	ldr	x0, [sp, #128]
   5d57c:      	add	x1, sp, #144
   5d580:      	cmp	x0, x1
   5d584:      	b.eq	0x5d510 <wujihandcpp::device::Hand::check_firmware_version()+0xb70>
   5d588:      	ldr	x1, [sp, #144]
   5d58c:      	add	x1, x1, #1    ; 0x85001 "y value: "
   5d590:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5d594:      	b	0x5d510 <wujihandcpp::device::Hand::check_firmware_version()+0xb70>
   5d598:      	b	0x5d4d4 <wujihandcpp::device::Hand::check_firmware_version()+0xb34>
   5d59c:      	mov	x19, x0
   5d5a0:      	b	0x5d578 <wujihandcpp::device::Hand::check_firmware_version()+0xbd8>
   5d5a4:      	b	0x5d53c <wujihandcpp::device::Hand::check_firmware_version()+0xb9c>
   5d5a8:      	ldr	x2, [sp, #192]
   5d5ac:      	add	x1, sp, #208
   5d5b0:      	mov	x19, x0
   5d5b4:      	cmp	x2, x1
   5d5b8:      	b.eq	0x5d510 <wujihandcpp::device::Hand::check_firmware_version()+0xb70>
   5d5bc:      	ldr	x1, [sp, #208]
   5d5c0:      	mov	x0, x2
   5d5c4:      	add	x1, x1, #1    ; 0x85001 "y value: "
   5d5c8:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5d5cc:      	b	0x5d510 <wujihandcpp::device::Hand::check_firmware_version()+0xb70>
   5d5d0:      	ldr	x2, [sp, #192]
   5d5d4:      	mov	x19, x0
   5d5d8:      	cmp	x2, x26
   5d5dc:      	b.eq	0x5d578 <wujihandcpp::device::Hand::check_firmware_version()+0xbd8>
   5d5e0:      	ldr	x1, [sp, #208]
   5d5e4:      	mov	x0, x2
   5d5e8:      	add	x1, x1, #1    ; 0x85001 "y value: "
   5d5ec:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5d5f0:      	b	0x5d578 <wujihandcpp::device::Hand::check_firmware_version()+0xbd8>
   5d5f4:      	b	0x5d5d0 <wujihandcpp::device::Hand::check_firmware_version()+0xc30>
   5d5f8:      	mov	x19, x0
   5d5fc:      	b	0x5d4f4 <wujihandcpp::device::Hand::check_firmware_version()+0xb54>
   5d600:      	mov	x19, x0
   5d604:      	b	0x5d510 <wujihandcpp::device::Hand::check_firmware_version()+0xb70>
   5d608:      	add	x21, sp, #128
   5d60c:      	mov	x0, #16
   5d610:      	bl	0x1d050 <$x+0x470>    ; __cxa_allocate_exception@CXXABI_1.3
   5d614:      	mov	x20, x0
   5d618:      	mov	x8, x21
   5d61c:      	add	x0, sp, #56
   5d620:      	bl	0x5a610 <wujihandcpp::data::FirmwareVersionData::to_string[abi:cxx11]() const>
   5d624:      	stp	x27, x28, [sp, #368]
   5d628:      	add	x27, sp, #160
   5d62c:      	adrp	x0, 0x85000 <wujihandcpp::device::Hand::check_firmware_version()+0xd2c>
   5d630:      	mov	x1, x21
   5d634:      	mov	x8, x27
   5d638:      	add	x0, x0, #328    ; 0x85148 "The firmware version ("
   5d63c:      	bl	0x58fb0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(char const*, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >&&)>
   5d640:      	add	x0, sp, #192
   5d644:      	adrp	x1, 0x85000 <wujihandcpp::device::Hand::check_firmware_version()+0xd44>
   5d648:      	mov	x8, x0
   5d64c:      	add	x1, x1, #352    ; 0x85160 ") is outdated. Please contact after-sales service for an upgrade."
   5d650:      	mov	x0, x27
   5d654:      	str	x8, [sp, #24]
   5d658:      	bl	0x5a740 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >&&, char const*)>
   5d65c:      	ldr	x1, [sp, #24]
   5d660:      	mov	x0, x20
   5d664:      	bl	0x1da60 <$x+0xe80>    ; std::runtime_error::runtime_error(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@GLIBCXX_3.4.21
   5d668:      	ldr	x0, [sp, #192]
   5d66c:      	add	x1, sp, #208
   5d670:      	cmp	x0, x1
   5d674:      	b.eq	0x5d684 <wujihandcpp::device::Hand::check_firmware_version()+0xce4>
   5d678:      	ldr	x1, [sp, #208]
   5d67c:      	add	x1, x1, #1    ; 0x85001 "y value: "
   5d680:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5d684:      	ldr	x0, [sp, #160]
   5d688:      	add	x1, sp, #176
   5d68c:      	cmp	x0, x1
   5d690:      	b.eq	0x5d6a0 <wujihandcpp::device::Hand::check_firmware_version()+0xd00>
   5d694:      	ldr	x1, [sp, #176]
   5d698:      	add	x1, x1, #1    ; 0x85001 "y value: "
   5d69c:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5d6a0:      	ldr	x0, [sp, #128]
   5d6a4:      	add	x1, sp, #144
   5d6a8:      	cmp	x0, x1
   5d6ac:      	b.eq	0x5d6bc <wujihandcpp::device::Hand::check_firmware_version()+0xd1c>
   5d6b0:      	ldr	x1, [sp, #144]
   5d6b4:      	add	x1, x1, #1    ; 0x85001 "y value: "
   5d6b8:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5d6bc:      	adrp	x2, 0xbe000 <wujihandcpp::device::Hand::FilteredControllerOperator<wujihandcpp::filter::LowPass, true>::get_joint_actual_effort()+0xd0>
   5d6c0:      	adrp	x1, 0xbe000 <wujihandcpp::device::Hand::FilteredControllerOperator<wujihandcpp::filter::LowPass, true>::get_joint_actual_effort()+0xd4>
   5d6c4:      	mov	x0, x20
   5d6c8:      	ldr	x2, [x2, #3936]
   5d6cc:      	ldr	x1, [x1, #4072]
   5d6d0:      	bl	0x1db50 <$x+0xf70>    ; __cxa_throw@CXXABI_1.3
   5d6d4:      	b	0x5d5d0 <wujihandcpp::device::Hand::check_firmware_version()+0xc30>
   5d6d8:      	mov	x19, x0
   5d6dc:      	b	0x5d55c <wujihandcpp::device::Hand::check_firmware_version()+0xbbc>
   5d6e0:      	ldr	x2, [sp, #192]
   5d6e4:      	add	x1, sp, #208
   5d6e8:      	mov	x19, x0
   5d6ec:      	cmp	x2, x1
   5d6f0:      	b.eq	0x5d704 <wujihandcpp::device::Hand::check_firmware_version()+0xd64>
   5d6f4:      	ldr	x1, [sp, #208]
   5d6f8:      	mov	x0, x2
   5d6fc:      	add	x1, x1, #1    ; 0xbe001 .data.rel.ro
   5d700:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5d704:      	ldr	x0, [sp, #160]
   5d708:      	add	x1, sp, #176
   5d70c:      	cmp	x0, x1
   5d710:      	b.eq	0x5d720 <wujihandcpp::device::Hand::check_firmware_version()+0xd80>
   5d714:      	ldr	x1, [sp, #176]
   5d718:      	add	x1, x1, #1    ; 0xbe001 .data.rel.ro
   5d71c:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5d720:      	ldr	x0, [sp, #128]
   5d724:      	add	x1, sp, #144
   5d728:      	cmp	x0, x1
   5d72c:      	b.eq	0x5d73c <wujihandcpp::device::Hand::check_firmware_version()+0xd9c>
   5d730:      	ldr	x1, [sp, #144]
   5d734:      	add	x1, x1, #1    ; 0xbe001 .data.rel.ro
   5d738:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5d73c:      	mov	x0, x20
   5d740:      	bl	0x1d200 <$x+0x620>    ; __cxa_free_exception@CXXABI_1.3
   5d744:      	mov	x0, x19
   5d748:      	bl	0x1dbe0 <$x+0x1000>    ; _Unwind_Resume@GCC_3.0
   5d74c:      	mov	x19, x0
   5d750:      	b	0x5d704 <wujihandcpp::device::Hand::check_firmware_version()+0xd64>
   5d754:      	mov	x19, x0
   5d758:      	b	0x5d720 <wujihandcpp::device::Hand::check_firmware_version()+0xd80>
   5d75c:      	mov	x19, x0
   5d760:      	stp	x27, x28, [sp, #368]
   5d764:      	b	0x5d73c <wujihandcpp::device::Hand::check_firmware_version()+0xd9c>
   5d768:      	nop
   5d76c:      	nop

000000000005d770 <wujihandcpp::device::Hand::FilteredControllerOperator<wujihandcpp::filter::LowPass, true>::get_joint_actual_effort()>:
   5d770:      	sub	sp, sp, #160
   5d774:      	adrp	x1, 0xbe000 <wujihandcpp::device::Hand::FilteredControllerOperator<wujihandcpp::filter::LowPass, true>::get_joint_actual_effort()+0x188>
   5d778:      	stp	x29, x30, [sp, #112]
   5d77c:      	add	x29, sp, #112
   5d780:      	ldr	x1, [x1, #3856]
   5d784:      	stp	x19, x20, [sp, #128]
   5d788:      	ldr	x19, [x0, #8]
   5d78c:      	ldr	x0, [x1]
   5d790:      	str	x0, [sp, #104]
   5d794:      	mov	x0, #0
   5d798:      	ldrb	w0, [x19, #12]
   5d79c:      	cmp	w0, #1
   5d7a0:      	b.eq	0x5d7e0 <wujihandcpp::device::Hand::FilteredControllerOperator<wujihandcpp::filter::LowPass, true>::get_joint_actual_effort()+0x70>
   5d7a4:      	cmp	w0, #0
   5d7a8:      	cset	w0, eq
   5d7ac:      	cbnz	w0, 0x5d800 <wujihandcpp::device::Hand::FilteredControllerOperator<wujihandcpp::filter::LowPass, true>::get_joint_actual_effort()+0x90>
   5d7b0:      	adrp	x0, 0xbe000 <wujihandcpp::device::Hand::FilteredControllerOperator<wujihandcpp::filter::LowPass, true>::get_joint_actual_effort()+0x1c4>
   5d7b4:      	ldr	x0, [x0, #3856]
   5d7b8:      	ldr	x2, [sp, #104]
   5d7bc:      	ldr	x1, [x0]
   5d7c0:      	subs	x2, x2, x1
   5d7c4:      	mov	x1, #0
   5d7c8:      	b.ne	0x5d7f8 <wujihandcpp::device::Hand::FilteredControllerOperator<wujihandcpp::filter::LowPass, true>::get_joint_actual_effort()+0x88>
   5d7cc:      	mov	x0, x19
   5d7d0:      	ldp	x29, x30, [sp, #112]
   5d7d4:      	ldp	x19, x20, [sp, #128]
   5d7d8:      	add	sp, sp, #160
   5d7dc:      	b	0x1cc50 <$x+0x70>    ; wujihandcpp::protocol::Handler::realtime_get_joint_actual_effort()
   5d7e0:      	ldrb	w0, [x19, #13]
   5d7e4:      	cmp	w0, #2
   5d7e8:      	b.eq	0x5d7b0 <wujihandcpp::device::Hand::FilteredControllerOperator<wujihandcpp::filter::LowPass, true>::get_joint_actual_effort()+0x40>
   5d7ec:      	cmp	w0, #1
   5d7f0:      	cset	w0, ls
   5d7f4:      	b	0x5d7ac <wujihandcpp::device::Hand::FilteredControllerOperator<wujihandcpp::filter::LowPass, true>::get_joint_actual_effort()+0x3c>
   5d7f8:      	stp	x21, x22, [sp, #144]
   5d7fc:      	bl	0x1ce20 <$x+0x240>    ; __stack_chk_fail@GLIBC_2.17
   5d800:      	mov	x0, #16
   5d804:      	stp	x21, x22, [sp, #144]
   5d808:      	bl	0x1d050 <$x+0x470>    ; __cxa_allocate_exception@CXXABI_1.3
   5d80c:      	add	x22, sp, #8
   5d810:      	mov	x20, x0
   5d814:      	mov	x8, x22
   5d818:      	add	x0, x19, #12
   5d81c:      	bl	0x5a610 <wujihandcpp::data::FirmwareVersionData::to_string[abi:cxx11]() const>
   5d820:      	add	x21, sp, #40
   5d824:      	adrp	x0, 0x85000 <wujihandcpp::device::Hand::FilteredControllerOperator<wujihandcpp::filter::LowPass, true>::get_joint_actual_effort()+0x154>
   5d828:      	mov	x1, x22
   5d82c:      	mov	x8, x21
   5d830:      	add	x0, x0, #264    ; 0x85108 "Effort feedback requires firmware version >= 1.2.0 (current: "
   5d834:      	bl	0x58fb0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(char const*, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >&&)>
   5d838:      	add	x19, sp, #72
   5d83c:      	adrp	x1, 0x83000 <wujihandcpp::device::Hand::FilteredControllerOperator<wujihandcpp::filter::LowPass, true>::get_joint_actual_effort()+0x164>
   5d840:      	mov	x0, x21
   5d844:      	mov	x8, x19
   5d848:      	add	x1, x1, #384    ; 0x83180 .rodata
   5d84c:      	bl	0x5a740 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >&&, char const*)>
   5d850:      	mov	x1, x19
   5d854:      	mov	x0, x20
   5d858:      	bl	0x1da60 <$x+0xe80>    ; std::runtime_error::runtime_error(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@GLIBCXX_3.4.21
   5d85c:      	ldr	x0, [sp, #72]
   5d860:      	add	x1, sp, #88
   5d864:      	cmp	x0, x1
   5d868:      	b.eq	0x5d878 <wujihandcpp::device::Hand::FilteredControllerOperator<wujihandcpp::filter::LowPass, true>::get_joint_actual_effort()+0x108>
   5d86c:      	ldr	x1, [sp, #88]
   5d870:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   5d874:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5d878:      	ldr	x0, [sp, #40]
   5d87c:      	add	x1, sp, #56
   5d880:      	cmp	x0, x1
   5d884:      	b.eq	0x5d894 <wujihandcpp::device::Hand::FilteredControllerOperator<wujihandcpp::filter::LowPass, true>::get_joint_actual_effort()+0x124>
   5d888:      	ldr	x1, [sp, #56]
   5d88c:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   5d890:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5d894:      	ldr	x0, [sp, #8]
   5d898:      	add	x1, sp, #24
   5d89c:      	cmp	x0, x1
   5d8a0:      	b.eq	0x5d8b0 <wujihandcpp::device::Hand::FilteredControllerOperator<wujihandcpp::filter::LowPass, true>::get_joint_actual_effort()+0x140>
   5d8a4:      	ldr	x1, [sp, #24]
   5d8a8:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   5d8ac:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5d8b0:      	adrp	x2, 0xbe000 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, char const*)+0xe4>
   5d8b4:      	adrp	x1, 0xbe000 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, char const*)+0xe8>
   5d8b8:      	mov	x0, x20
   5d8bc:      	ldr	x2, [x2, #3936]
   5d8c0:      	ldr	x1, [x1, #4072]
   5d8c4:      	bl	0x1db50 <$x+0xf70>    ; __cxa_throw@CXXABI_1.3
   5d8c8:      	mov	x19, x0
   5d8cc:      	mov	x0, x20
   5d8d0:      	bl	0x1d200 <$x+0x620>    ; __cxa_free_exception@CXXABI_1.3
   5d8d4:      	mov	x0, x19
   5d8d8:      	bl	0x1dbe0 <$x+0x1000>    ; _Unwind_Resume@GCC_3.0
   5d8dc:      	ldr	x2, [sp, #72]
   5d8e0:      	add	x1, sp, #88
   5d8e4:      	mov	x19, x0
   5d8e8:      	cmp	x2, x1
   5d8ec:      	b.eq	0x5d900 <wujihandcpp::device::Hand::FilteredControllerOperator<wujihandcpp::filter::LowPass, true>::get_joint_actual_effort()+0x190>
   5d8f0:      	ldr	x1, [sp, #88]
   5d8f4:      	mov	x0, x2
   5d8f8:      	add	x1, x1, #1    ; 0xbe001 .data.rel.ro
   5d8fc:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5d900:      	ldr	x0, [sp, #40]
   5d904:      	add	x1, sp, #56
   5d908:      	cmp	x0, x1
   5d90c:      	b.eq	0x5d91c <wujihandcpp::device::Hand::FilteredControllerOperator<wujihandcpp::filter::LowPass, true>::get_joint_actual_effort()+0x1ac>
   5d910:      	ldr	x1, [sp, #56]
   5d914:      	add	x1, x1, #1    ; 0xbe001 .data.rel.ro
   5d918:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5d91c:      	ldr	x0, [sp, #8]
   5d920:      	add	x1, sp, #24
   5d924:      	cmp	x0, x1
   5d928:      	b.eq	0x5d8cc <wujihandcpp::device::Hand::FilteredControllerOperator<wujihandcpp::filter::LowPass, true>::get_joint_actual_effort()+0x15c>
   5d92c:      	ldr	x1, [sp, #24]
   5d930:      	add	x1, x1, #1    ; 0xbe001 .data.rel.ro
   5d934:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5d938:      	b	0x5d8cc <wujihandcpp::device::Hand::FilteredControllerOperator<wujihandcpp::filter::LowPass, true>::get_joint_actual_effort()+0x15c>
   5d93c:      	mov	x19, x0
   5d940:      	b	0x5d900 <wujihandcpp::device::Hand::FilteredControllerOperator<wujihandcpp::filter::LowPass, true>::get_joint_actual_effort()+0x190>
   5d944:      	mov	x19, x0
   5d948:      	b	0x5d91c <wujihandcpp::device::Hand::FilteredControllerOperator<wujihandcpp::filter::LowPass, true>::get_joint_actual_effort()+0x1ac>
   5d94c:      	nop

000000000005d950 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, char const*)>:
   5d950:      	stp	x29, x30, [sp, #-48]!
   5d954:      	mov	x4, x0
   5d958:      	mov	x0, x8
   5d95c:      	mov	x29, sp
   5d960:      	stp	x19, x20, [sp, #16]
   5d964:      	mov	x20, x1
   5d968:      	mov	x19, x8
   5d96c:      	stp	x21, x22, [sp, #32]
   5d970:      	add	x22, x8, #16
   5d974:      	ldr	x2, [x4, #8]
   5d978:      	str	x22, [x8]
   5d97c:      	ldr	x1, [x4]
   5d980:      	add	x2, x1, x2
   5d984:      	bl	0x214e0 <void std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_construct<char*>(char*, char*, std::forward_iterator_tag) (.constprop.0)>
   5d988:      	mov	x0, x20
   5d98c:      	bl	0x1cda0 <$x+0x1c0>    ; strlen@GLIBC_2.17
   5d990:      	mov	x4, x0
   5d994:      	ldr	x1, [x19, #8]
   5d998:      	mov	x0, #9223372036854775807
   5d99c:      	sub	x0, x0, x1
   5d9a0:      	cmp	x4, x0
   5d9a4:      	b.hi	0x5da60 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, char const*)+0x110>
   5d9a8:      	ldr	x2, [x19]
   5d9ac:      	add	x21, x4, x1
   5d9b0:      	cmp	x22, x2
   5d9b4:      	b.eq	0x5da30 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, char const*)+0xe0>
   5d9b8:      	ldr	x0, [x19, #16]
   5d9bc:      	cmp	x21, x0
   5d9c0:      	b.hi	0x5da00 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, char const*)+0xb0>
   5d9c4:      	cbz	x4, 0x5d9e4 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, char const*)+0x94>
   5d9c8:      	add	x0, x2, x1
   5d9cc:      	cmp	x4, #1
   5d9d0:      	b.eq	0x5da38 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, char const*)+0xe8>
   5d9d4:      	mov	x2, x4
   5d9d8:      	mov	x1, x20
   5d9dc:      	bl	0x1cc40 <$x+0x60>    ; memcpy@GLIBC_2.17
   5d9e0:      	ldr	x2, [x19]
   5d9e4:      	str	x21, [x19, #8]
   5d9e8:      	strb	wzr, [x2, x21]
   5d9ec:      	mov	x0, x19
   5d9f0:      	ldp	x19, x20, [sp, #16]
   5d9f4:      	ldp	x21, x22, [sp, #32]
   5d9f8:      	ldp	x29, x30, [sp], #48
   5d9fc:      	ret
   5da00:      	mov	x3, x20
   5da04:      	mov	x0, x19
   5da08:      	mov	x2, #0
   5da0c:      	bl	0x58520 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_mutate(unsigned long, unsigned long, char const*, unsigned long)>
   5da10:      	ldr	x2, [x19]
   5da14:      	str	x21, [x19, #8]
   5da18:      	mov	x0, x19
   5da1c:      	strb	wzr, [x2, x21]
   5da20:      	ldp	x19, x20, [sp, #16]
   5da24:      	ldp	x21, x22, [sp, #32]
   5da28:      	ldp	x29, x30, [sp], #48
   5da2c:      	ret
   5da30:      	mov	x0, #15
   5da34:      	b	0x5d9bc <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, char const*)+0x6c>
   5da38:      	ldrb	w0, [x20]
   5da3c:      	strb	w0, [x2, x1]
   5da40:      	mov	x0, x19
   5da44:      	str	x21, [x19, #8]
   5da48:      	ldr	x2, [x19]
   5da4c:      	strb	wzr, [x2, x21]
   5da50:      	ldp	x19, x20, [sp, #16]
   5da54:      	ldp	x21, x22, [sp, #32]
   5da58:      	ldp	x29, x30, [sp], #48
   5da5c:      	ret
   5da60:      	adrp	x0, 0x84000 <rclcpp::extend_name_with_sub_namespace(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x5c>
   5da64:      	add	x0, x0, #3904    ; 0x84f40 "basic_string::append"
   5da68:      	bl	0x1d0b0 <$x+0x4d0>    ; std::__throw_length_error(char const*)@GLIBCXX_3.4
   5da6c:      	ldr	x2, [x19]
   5da70:      	mov	x20, x0
   5da74:      	cmp	x22, x2
   5da78:      	b.eq	0x5da8c <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, char const*)+0x13c>
   5da7c:      	ldr	x1, [x19, #16]
   5da80:      	mov	x0, x2
   5da84:      	add	x1, x1, #1    ; 0xbe001 .data.rel.ro
   5da88:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5da8c:      	mov	x0, x20
   5da90:      	bl	0x1dbe0 <$x+0x1000>    ; _Unwind_Resume@GCC_3.0
   5da94:      	nop
   5da98:      	nop
   5da9c:      	nop

000000000005daa0 <rclcpp::extend_name_with_sub_namespace(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>:
   5daa0:      	sub	sp, sp, #144
   5daa4:      	adrp	x2, 0xbe000 <rclcpp::extend_name_with_sub_namespace(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x188>
   5daa8:      	stp	x29, x30, [sp, #80]
   5daac:      	add	x29, sp, #80
   5dab0:      	ldr	x2, [x2, #3856]
   5dab4:      	stp	x19, x20, [sp, #96]
   5dab8:      	mov	x20, x0
   5dabc:      	stp	x21, x22, [sp, #112]
   5dac0:      	add	x22, x8, #16
   5dac4:      	mov	x21, x1
   5dac8:      	ldr	x0, [x2]
   5dacc:      	str	x0, [sp, #72]
   5dad0:      	mov	x0, #0
   5dad4:      	mov	x19, x8
   5dad8:      	ldr	x2, [x20, #8]
   5dadc:      	str	x22, [x8]
   5dae0:      	mov	x0, x8
   5dae4:      	ldr	x1, [x20]
   5dae8:      	add	x2, x1, x2
   5daec:      	bl	0x214e0 <void std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_construct<char*>(char*, char*, std::forward_iterator_tag) (.constprop.0)>
   5daf0:      	ldr	x0, [x21, #8]
   5daf4:      	mov	x1, #2147483647
   5daf8:      	cmp	x0, x1
   5dafc:      	b.gt	0x5db44 <rclcpp::extend_name_with_sub_namespace(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0xa4>
   5db00:      	mov	x1, #-2147483648
   5db04:      	cmp	x0, x1
   5db08:      	b.lt	0x5db44 <rclcpp::extend_name_with_sub_namespace(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0xa4>
   5db0c:      	cbnz	w0, 0x5db44 <rclcpp::extend_name_with_sub_namespace(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0xa4>
   5db10:      	adrp	x0, 0xbe000 <decltype((declval<wujihandcpp::device::Finger::Sub>()) , ((void)())) wujihandcpp::device::DataOperator<wujihandcpp::device::Finger>::init_storage_info_internal<wujihandcpp::device::Finger>(wujihandcpp::device::Finger&, unsigned int, unsigned int, unsigned int)+0x24>
   5db14:      	ldr	x0, [x0, #3856]
   5db18:      	ldr	x2, [sp, #72]
   5db1c:      	ldr	x1, [x0]
   5db20:      	subs	x2, x2, x1
   5db24:      	mov	x1, #0
   5db28:      	b.ne	0x5dc14 <rclcpp::extend_name_with_sub_namespace(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x174>
   5db2c:      	mov	x0, x19
   5db30:      	ldp	x29, x30, [sp, #80]
   5db34:      	ldp	x19, x20, [sp, #96]
   5db38:      	ldp	x21, x22, [sp, #112]
   5db3c:      	add	sp, sp, #144
   5db40:      	ret
   5db44:      	ldr	x0, [x20]
   5db48:      	mov	w1, #126
   5db4c:      	ldrb	w0, [x0]
   5db50:      	cmp	w0, #47
   5db54:      	ccmp	w0, w1, #4, ne
   5db58:      	b.eq	0x5db10 <rclcpp::extend_name_with_sub_namespace(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x70>
   5db5c:      	str	x23, [sp, #128]
   5db60:      	add	x23, sp, #8
   5db64:      	adrp	x1, 0x85000 <rclcpp::extend_name_with_sub_namespace(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x164>
   5db68:      	mov	x0, x21
   5db6c:      	add	x1, x1, #680    ; 0x852a8 .rodata
   5db70:      	mov	x8, x23
   5db74:      	bl	0x5d950 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, char const*)>
   5db78:      	ldp	x1, x2, [x20]
   5db7c:      	mov	x0, x23
   5db80:      	bl	0x586a0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_append(char const*, unsigned long)>
   5db84:      	add	x20, sp, #56
   5db88:      	str	x20, [sp, #40]
   5db8c:      	mov	x2, x0
   5db90:      	ldr	x1, [x0], #16
   5db94:      	cmp	x1, x0
   5db98:      	b.eq	0x5dc08 <rclcpp::extend_name_with_sub_namespace(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x168>
   5db9c:      	ldr	x3, [x2, #16]
   5dba0:      	str	x1, [sp, #40]
   5dba4:      	str	x3, [sp, #56]
   5dba8:      	ldr	x1, [x2, #8]
   5dbac:      	str	x1, [sp, #48]
   5dbb0:      	stp	x0, xzr, [x2]
   5dbb4:      	add	x1, sp, #40
   5dbb8:      	mov	x0, x19
   5dbbc:      	strb	wzr, [x2, #16]
   5dbc0:      	bl	0x212c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::operator=(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >&&) (.isra.0)>
   5dbc4:      	ldr	x0, [sp, #40]
   5dbc8:      	cmp	x0, x20
   5dbcc:      	b.eq	0x5dbdc <rclcpp::extend_name_with_sub_namespace(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x13c>
   5dbd0:      	ldr	x1, [sp, #56]
   5dbd4:      	add	x1, x1, #1    ; 0x85001 "y value: "
   5dbd8:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5dbdc:      	ldr	x0, [sp, #8]
   5dbe0:      	add	x1, sp, #24
   5dbe4:      	cmp	x0, x1
   5dbe8:      	b.eq	0x5dc00 <rclcpp::extend_name_with_sub_namespace(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x160>
   5dbec:      	ldr	x1, [sp, #24]
   5dbf0:      	add	x1, x1, #1    ; 0x85001 "y value: "
   5dbf4:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5dbf8:      	ldr	x23, [sp, #128]
   5dbfc:      	b	0x5db10 <rclcpp::extend_name_with_sub_namespace(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x70>
   5dc00:      	ldr	x23, [sp, #128]
   5dc04:      	b	0x5db10 <rclcpp::extend_name_with_sub_namespace(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x70>
   5dc08:      	ldp	x4, x5, [x2, #16]
   5dc0c:      	stp	x4, x5, [sp, #56]
   5dc10:      	b	0x5dba8 <rclcpp::extend_name_with_sub_namespace(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x108>
   5dc14:      	str	x23, [sp, #128]
   5dc18:      	bl	0x1ce20 <$x+0x240>    ; __stack_chk_fail@GLIBC_2.17
   5dc1c:      	ldr	x2, [sp, #8]
   5dc20:      	add	x1, sp, #24
   5dc24:      	mov	x20, x0
   5dc28:      	cmp	x2, x1
   5dc2c:      	b.eq	0x5dc40 <rclcpp::extend_name_with_sub_namespace(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x1a0>
   5dc30:      	ldr	x1, [sp, #24]
   5dc34:      	mov	x0, x2
   5dc38:      	add	x1, x1, #1    ; 0x85001 "y value: "
   5dc3c:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5dc40:      	ldr	x0, [x19]
   5dc44:      	cmp	x22, x0
   5dc48:      	b.eq	0x5dc58 <rclcpp::extend_name_with_sub_namespace(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x1b8>
   5dc4c:      	ldr	x1, [x19, #16]
   5dc50:      	add	x1, x1, #1    ; 0x85001 "y value: "
   5dc54:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   5dc58:      	mov	x0, x20
   5dc5c:      	bl	0x1dbe0 <$x+0x1000>    ; _Unwind_Resume@GCC_3.0
   5dc60:      	mov	x20, x0
   5dc64:      	b	0x5dc40 <rclcpp::extend_name_with_sub_namespace(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)+0x1a0>
   5dc68:      	nop
   5dc6c:      	nop
