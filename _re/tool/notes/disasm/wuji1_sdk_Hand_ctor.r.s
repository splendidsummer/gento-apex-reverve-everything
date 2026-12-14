
wujihand_driver/wujihand_driver_node:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000069930 <wujihandcpp::device::Hand::Hand(char const*, int, unsigned short, unsigned int)>:
   69930:      	sub	sp, sp, #144
   69934:      	adrp	x5, 0xbe000 <wujihandcpp::device::Hand::Hand(char const*, int, unsigned short, unsigned int)+0x158>
   69938:      	and	w6, w3, #0xffff
   6993c:      	mov	x3, x1
   69940:      	mov	w1, w6
   69944:      	stp	x29, x30, [sp, #64]
   69948:      	add	x29, sp, #64
   6994c:      	ldr	x5, [x5, #3856]
   69950:      	stp	x19, x20, [sp, #80]
   69954:      	mov	x20, x0
   69958:      	stp	x21, x22, [sp, #96]
   6995c:      	stp	x23, x24, [sp, #112]
   69960:      	stp	x25, x26, [sp, #128]
   69964:      	mov	w25, w4
   69968:      	ldr	x4, [x5]
   6996c:      	str	x4, [sp, #56]
   69970:      	mov	x4, #0
   69974:      	mov	x4, #341
   69978:      	bl	0x1d760 <$x+0xb80>    ; wujihandcpp::protocol::Handler::Handler(unsigned short, int, char const*, unsigned long)
   6997c:      	str	xzr, [x20, #8]
   69980:      	mov	x0, x20
   69984:      	mov	x2, #20624
   69988:      	mov	w1, #0
   6998c:      	str	x20, [sp, #32]
   69990:      	str	w25, [sp, #40]
   69994:      	stur	xzr, [sp, #44]
   69998:      	bl	0x1cec0 <$x+0x2e0>    ; wujihandcpp::protocol::Handler::init_storage_info(int, wujihandcpp::protocol::Handler::StorageInfo)
   6999c:      	mov	x2, #20993
   699a0:      	mov	x0, x20
   699a4:      	mov	w1, #1
   699a8:      	movk	x2, #513, lsl #16
   699ac:      	bl	0x1cec0 <$x+0x2e0>    ; wujihandcpp::protocol::Handler::init_storage_info(int, wujihandcpp::protocol::Handler::StorageInfo)
   699b0:      	mov	x2, #20993
   699b4:      	mov	x0, x20
   699b8:      	mov	w1, #2
   699bc:      	movk	x2, #514, lsl #16
   699c0:      	bl	0x1cec0 <$x+0x2e0>    ; wujihandcpp::protocol::Handler::init_storage_info(int, wujihandcpp::protocol::Handler::StorageInfo)
   699c4:      	mov	x2, #20993
   699c8:      	mov	x0, x20
   699cc:      	mov	w1, #3
   699d0:      	movk	x2, #515, lsl #16
   699d4:      	bl	0x1cec0 <$x+0x2e0>    ; wujihandcpp::protocol::Handler::init_storage_info(int, wujihandcpp::protocol::Handler::StorageInfo)
   699d8:      	mov	x2, #20994
   699dc:      	mov	x0, x20
   699e0:      	mov	w1, #4
   699e4:      	movk	x2, #513, lsl #16
   699e8:      	bl	0x1cec0 <$x+0x2e0>    ; wujihandcpp::protocol::Handler::init_storage_info(int, wujihandcpp::protocol::Handler::StorageInfo)
   699ec:      	mov	x2, #20994
   699f0:      	mov	x0, x20
   699f4:      	mov	w1, #5
   699f8:      	movk	x2, #514, lsl #16
   699fc:      	bl	0x1cec0 <$x+0x2e0>    ; wujihandcpp::protocol::Handler::init_storage_info(int, wujihandcpp::protocol::Handler::StorageInfo)
   69a00:      	mov	x2, #20994
   69a04:      	mov	x0, x20
   69a08:      	mov	w1, #6
   69a0c:      	movk	x2, #515, lsl #16
   69a10:      	bl	0x1cec0 <$x+0x2e0>    ; wujihandcpp::protocol::Handler::init_storage_info(int, wujihandcpp::protocol::Handler::StorageInfo)
   69a14:      	mov	x2, #20994
   69a18:      	mov	x0, x20
   69a1c:      	mov	w1, #7
   69a20:      	movk	x2, #516, lsl #16
   69a24:      	bl	0x1cec0 <$x+0x2e0>    ; wujihandcpp::protocol::Handler::init_storage_info(int, wujihandcpp::protocol::Handler::StorageInfo)
   69a28:      	add	x21, sp, #32
   69a2c:      	mov	x0, x21
   69a30:      	bl	0x69570 <void wujihandcpp::device::DataTuple<wujihandcpp::data::hand::Handedness, wujihandcpp::data::hand::FirmwareVersion, wujihandcpp::data::hand::FirmwareDate, wujihandcpp::data::hand::FullSystemFirmwareVersion, wujihandcpp::data::hand::ProductSNPart1, wujihandcpp::data::hand::ProductSNPart2, wujihandcpp::data::hand::ProductSNPart3, wujihandcpp::data::hand::ProductSNPart4, wujihandcpp::data::hand::ProductSNPart5, wujihandcpp::data::hand::ProductSNPart6, wujihandcpp::data::hand::SystemTime, wujihandcpp::data::hand::Temperature, wujihandcpp::data::hand::InputVoltage, wujihandcpp::data::hand::RPdoDirectlyDistribute, wujihandcpp::data::hand::TPdoProactivelyReport, wujihandcpp::data::hand::PdoEnabled, wujihandcpp::data::hand::RPdoId, wujihandcpp::data::hand::TPdoId, wujihandcpp::data::hand::PdoInterval, wujihandcpp::data::hand::RPdoTriggerOffset, wujihandcpp::data::hand::TPdoTriggerOffset>::iterate_internal<8, wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::StorageInitializer&, wujihandcpp::data::hand::ProductSNPart5, wujihandcpp::data::hand::ProductSNPart6, wujihandcpp::data::hand::SystemTime, wujihandcpp::data::hand::Temperature, wujihandcpp::data::hand::InputVoltage, wujihandcpp::data::hand::RPdoDirectlyDistribute, wujihandcpp::data::hand::TPdoProactivelyReport, wujihandcpp::data::hand::PdoEnabled, wujihandcpp::data::hand::RPdoId, wujihandcpp::data::hand::TPdoId, wujihandcpp::data::hand::PdoInterval, wujihandcpp::data::hand::RPdoTriggerOffset, wujihandcpp::data::hand::TPdoTriggerOffset>(wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::StorageInitializer&)>
   69a34:      	add	x26, sp, #16
   69a38:      	mov	w23, #21
   69a3c:      	mov	w19, #8192
   69a40:      	mov	w22, #0
   69a44:      	mov	w2, w22
   69a48:      	mov	w1, w25
   69a4c:      	mov	x0, x26
   69a50:      	mov	w3, #5
   69a54:      	str	x20, [sp, #16]
   69a58:      	strh	w19, [sp, #24]
   69a5c:      	str	w23, [sp, #28]
   69a60:      	bl	0x5dc70 <decltype((declval<wujihandcpp::device::Finger::Sub>()) , ((void)())) wujihandcpp::device::DataOperator<wujihandcpp::device::Finger>::init_storage_info_internal<wujihandcpp::device::Finger>(wujihandcpp::device::Finger&, unsigned int, unsigned int, unsigned int)>
   69a64:      	add	w19, w19, #2048
   69a68:      	add	w22, w22, #1
   69a6c:      	and	w19, w19, #0xffff
   69a70:      	add	w23, w23, #64
   69a74:      	cmp	w22, #5
   69a78:      	b.ne	0x69a44 <wujihandcpp::device::Hand::Hand(char const*, int, unsigned short, unsigned int)+0x114>
   69a7c:      	mov	x0, x20
   69a80:      	bl	0x1d800 <$x+0xc20>    ; wujihandcpp::protocol::Handler::start_transmit_receive()
   69a84:      	mov	x0, x20
   69a88:      	bl	0x5c9a0 <wujihandcpp::device::Hand::check_firmware_version()>
   69a8c:      	adrp	x25, 0x30000 <wujihandcpp::device::Hand::Hand(char const*, int, unsigned short, unsigned int)+0x78>
   69a90:      	mov	x26, #25856
   69a94:      	add	x22, sp, #8
   69a98:      	add	x25, x25, #2992  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::write_async<wujihandcpp::data::joint::Enabled>
   69a9c:      	mov	w23, #96
   69aa0:      	movk	x26, #7629, lsl #16
   69aa4:      	str	xzr, [sp, #8]
   69aa8:      	sub	w19, w23, #64
   69aac:      	mov	x0, x22
   69ab0:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   69ab4:      	mov	x5, x22
   69ab8:      	mov	x4, x25
   69abc:      	mov	x3, x26
   69ac0:      	mov	w2, w19
   69ac4:      	mov	x0, x20
   69ac8:      	mov	x1, #0
   69acc:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   69ad0:      	add	w19, w19, #16
   69ad4:      	cmp	w23, w19
   69ad8:      	b.ne	0x69aac <wujihandcpp::device::Hand::Hand(char const*, int, unsigned short, unsigned int)+0x17c>
   69adc:      	add	w23, w23, #64
   69ae0:      	cmp	w23, #416
   69ae4:      	b.ne	0x69aa8 <wujihandcpp::device::Hand::Hand(char const*, int, unsigned short, unsigned int)+0x178>
   69ae8:      	mov	x0, x22
   69aec:      	bl	0x5a880 <wujihandcpp::device::Latch::wait()>
   69af0:      	ldrb	w1, [x20, #8]
   69af4:      	mov	w23, #9
   69af8:      	mov	w0, #6
   69afc:      	adrp	x25, 0x30000 <wujihandcpp::device::Hand::Hand(char const*, int, unsigned short, unsigned int)+0xe8>
   69b00:      	cmp	w1, #0
   69b04:      	mov	x26, #25856
   69b08:      	add	x25, x25, #2736  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::write_async<wujihandcpp::data::joint::ControlMode>
   69b0c:      	csel	w23, w23, w0, ne
   69b10:      	mov	w22, #87
   69b14:      	movk	x26, #7629, lsl #16
   69b18:      	str	xzr, [sp, #32]
   69b1c:      	sub	w19, w22, #64
   69b20:      	mov	x0, x21
   69b24:      	bfxil	x24, x23, #0, #16
   69b28:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   69b2c:      	mov	x1, x24
   69b30:      	mov	x5, x21
   69b34:      	mov	x4, x25
   69b38:      	mov	x3, x26
   69b3c:      	mov	w2, w19
   69b40:      	mov	x0, x20
   69b44:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   69b48:      	add	w19, w19, #16
   69b4c:      	cmp	w22, w19
   69b50:      	b.ne	0x69b20 <wujihandcpp::device::Hand::Hand(char const*, int, unsigned short, unsigned int)+0x1f0>
   69b54:      	add	w22, w22, #64
   69b58:      	cmp	w22, #407
   69b5c:      	b.ne	0x69b1c <wujihandcpp::device::Hand::Hand(char const*, int, unsigned short, unsigned int)+0x1ec>
   69b60:      	ldrb	w0, [x20, #8]
   69b64:      	cbz	w0, 0x69cb0 <wujihandcpp::device::Hand::Hand(char const*, int, unsigned short, unsigned int)+0x380>
   69b68:      	mov	x0, x21
   69b6c:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   69b70:      	mov	x3, #25856
   69b74:      	adrp	x4, 0x30000 <wujihandcpp::device::Hand::Hand(char const*, int, unsigned short, unsigned int)+0x160>
   69b78:      	mov	x5, x21
   69b7c:      	add	x4, x4, #2896  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::write_async<wujihandcpp::data::hand::RPdoId>
   69b80:      	mov	x0, x20
   69b84:      	movk	x3, #7629, lsl #16
   69b88:      	mov	w2, #16
   69b8c:      	mov	x1, #1
   69b90:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   69b94:      	ldrb	w19, [x20, #10]
   69b98:      	mov	x0, x21
   69b9c:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   69ba0:      	add	w19, w19, #1
   69ba4:      	mov	x3, #25856
   69ba8:      	adrp	x4, 0x30000 <wujihandcpp::device::Hand::Hand(char const*, int, unsigned short, unsigned int)+0x194>
   69bac:      	and	x1, x19, #0x1ff
   69bb0:      	mov	x5, x21
   69bb4:      	add	x4, x4, #2912  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::write_async<wujihandcpp::data::hand::TPdoId>
   69bb8:      	mov	x0, x20
   69bbc:      	movk	x3, #7629, lsl #16
   69bc0:      	mov	w2, #17
   69bc4:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   69bc8:      	ldrb	w2, [x20, #9]
   69bcc:      	mov	w1, #2000
   69bd0:      	mov	x0, x21
   69bd4:      	mov	w19, #1000
   69bd8:      	cmp	w2, #0
   69bdc:      	csel	w19, w19, w1, ne
   69be0:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   69be4:      	mov	x3, #25856
   69be8:      	adrp	x4, 0x30000 <wujihandcpp::device::Hand::Hand(char const*, int, unsigned short, unsigned int)+0x1d4>
   69bec:      	mov	w1, w19
   69bf0:      	add	x4, x4, #2928  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::write_async<wujihandcpp::data::hand::PdoInterval>
   69bf4:      	mov	x5, x21
   69bf8:      	mov	x0, x20
   69bfc:      	movk	x3, #7629, lsl #16
   69c00:      	mov	w2, #18
   69c04:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   69c08:      	mov	x0, x21
   69c0c:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   69c10:      	mov	x3, #25856
   69c14:      	adrp	x4, 0x30000 <wujihandcpp::device::Hand::Hand(char const*, int, unsigned short, unsigned int)+0x200>
   69c18:      	mov	x5, x21
   69c1c:      	add	x4, x4, #2752  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::write_async<wujihandcpp::data::hand::PdoEnabled>
   69c20:      	mov	x0, x20
   69c24:      	movk	x3, #7629, lsl #16
   69c28:      	mov	w2, #15
   69c2c:      	mov	x1, #1
   69c30:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   69c34:      	ldrb	w0, [x20, #9]
   69c38:      	cbnz	w0, 0x69d14 <wujihandcpp::device::Hand::Hand(char const*, int, unsigned short, unsigned int)+0x3e4>
   69c3c:      	ldrb	w0, [x20, #11]
   69c40:      	cbz	w0, 0x69c70 <wujihandcpp::device::Hand::Hand(char const*, int, unsigned short, unsigned int)+0x340>
   69c44:      	mov	x0, x21
   69c48:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   69c4c:      	mov	x3, #25856
   69c50:      	adrp	x4, 0x30000 <wujihandcpp::device::Hand::Hand(char const*, int, unsigned short, unsigned int)+0x23c>
   69c54:      	mov	x5, x21
   69c58:      	add	x4, x4, #2976  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::write_async<wujihandcpp::data::hand::TPdoProactivelyReport>
   69c5c:      	mov	x0, x20
   69c60:      	movk	x3, #7629, lsl #16
   69c64:      	mov	w2, #14
   69c68:      	mov	x1, #1
   69c6c:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   69c70:      	mov	x0, x21
   69c74:      	bl	0x5a880 <wujihandcpp::device::Latch::wait()>
   69c78:      	adrp	x0, 0xbe000 <wujihandcpp::device::Hand::Hand(char const*, int, unsigned short, unsigned int)+0x49c>
   69c7c:      	ldr	x0, [x0, #3856]
   69c80:      	ldr	x2, [sp, #56]
   69c84:      	ldr	x1, [x0]
   69c88:      	subs	x2, x2, x1
   69c8c:      	mov	x1, #0
   69c90:      	b.ne	0x69d44 <wujihandcpp::device::Hand::Hand(char const*, int, unsigned short, unsigned int)+0x414>
   69c94:      	ldp	x29, x30, [sp, #64]
   69c98:      	ldp	x19, x20, [sp, #80]
   69c9c:      	ldp	x21, x22, [sp, #96]
   69ca0:      	ldp	x23, x24, [sp, #112]
   69ca4:      	ldp	x25, x26, [sp, #128]
   69ca8:      	add	sp, sp, #144
   69cac:      	ret
   69cb0:      	adrp	x23, 0x30000 <wujihandcpp::device::Hand::Hand(char const*, int, unsigned short, unsigned int)+0x29c>
   69cb4:      	mov	x24, #25856
   69cb8:      	mov	x25, #70368744177664
   69cbc:      	add	x23, x23, #2944  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::write_async<wujihandcpp::data::joint::EffortLimit>
   69cc0:      	mov	w22, #91
   69cc4:      	movk	x24, #7629, lsl #16
   69cc8:      	movk	x25, #16527, lsl #48
   69ccc:      	sub	w19, w22, #64
   69cd0:      	mov	x0, x21
   69cd4:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   69cd8:      	mov	x5, x21
   69cdc:      	mov	x4, x23
   69ce0:      	mov	x3, x24
   69ce4:      	mov	w2, w19
   69ce8:      	mov	x1, x25
   69cec:      	mov	x0, x20
   69cf0:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   69cf4:      	add	w19, w19, #16
   69cf8:      	cmp	w19, w22
   69cfc:      	b.ne	0x69cd0 <wujihandcpp::device::Hand::Hand(char const*, int, unsigned short, unsigned int)+0x3a0>
   69d00:      	add	w22, w22, #64
   69d04:      	cmp	w22, #411
   69d08:      	b.ne	0x69ccc <wujihandcpp::device::Hand::Hand(char const*, int, unsigned short, unsigned int)+0x39c>
   69d0c:      	ldrb	w0, [x20, #9]
   69d10:      	cbz	w0, 0x69c3c <wujihandcpp::device::Hand::Hand(char const*, int, unsigned short, unsigned int)+0x30c>
   69d14:      	mov	x0, x21
   69d18:      	bl	0x1d6e0 <$x+0xb00>    ; wujihandcpp::device::Latch::count_up()
   69d1c:      	mov	x3, #25856
   69d20:      	adrp	x4, 0x30000 <wujihandcpp::device::Hand::Hand(char const*, int, unsigned short, unsigned int)+0x30c>
   69d24:      	mov	x5, x21
   69d28:      	add	x4, x4, #2960  ;; -> wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::write_async<wujihandcpp::data::hand::RPdoDirectlyDistribute>
   69d2c:      	mov	x0, x20
   69d30:      	movk	x3, #7629, lsl #16
   69d34:      	mov	w2, #13
   69d38:      	mov	x1, #1
   69d3c:      	bl	0x1d360 <$x+0x780>    ; wujihandcpp::protocol::Handler::write_async(wujihandcpp::protocol::Handler::Buffer8, int, long, void (*)(wujihandcpp::protocol::Handler::Buffer8, bool), wujihandcpp::protocol::Hand
   69d40:      	b	0x69c3c <wujihandcpp::device::Hand::Hand(char const*, int, unsigned short, unsigned int)+0x30c>
   69d44:      	bl	0x1ce20 <$x+0x240>    ; __stack_chk_fail@GLIBC_2.17
   69d48:      	mov	x19, x0
   69d4c:      	cmp	x1, #1
   69d50:      	b.ne	0x69d98 <wujihandcpp::device::Hand::Hand(char const*, int, unsigned short, unsigned int)+0x468>
   69d54:      	bl	0x1cf10 <$x+0x330>    ; __cxa_begin_catch@CXXABI_1.3
   69d58:      	mov	x0, #16
   69d5c:      	bl	0x1d050 <$x+0x470>    ; __cxa_allocate_exception@CXXABI_1.3
   69d60:      	adrp	x1, 0x85000 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::operator()(rcl_service_s*) const>
   69d64:      	mov	x21, x0
   69d68:      	add	x1, x1, #1152    ; 0x85480 "Hand initialization timed out: joint configuration incomplete"
   69d6c:      	bl	0x1dd10 <$x+0x1130>    ; std::runtime_error::runtime_error(char const*)@GLIBCXX_3.4.21
   69d70:      	adrp	x3, 0xbd000 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::operator()(rcl_service_s*) const+0xf0>
   69d74:      	add	x3, x3, #544    ; 0xbd220 .data.rel.ro
   69d78:      	str	x3, [x21]
   69d7c:      	adrp	x2, 0x30000 <wujihandcpp::device::Hand::Hand(char const*, int, unsigned short, unsigned int)+0x368>
   69d80:      	adrp	x1, 0xbb000 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::operator()(rcl_service_s*) const+0xf8>
   69d84:      	mov	x0, x21
   69d88:      	add	x2, x2, #864  ;; -> wujihandcpp::device::TimeoutError::~TimeoutError()
   69d8c:      	add	x1, x1, #3504    ; 0xbbdb0 .data.rel.ro
   69d90:      	bl	0x1db50 <$x+0xf70>    ; __cxa_throw@CXXABI_1.3
   69d94:      	mov	x19, x0
   69d98:      	mov	x0, x20
   69d9c:      	bl	0x1d3d0 <$x+0x7f0>    ; wujihandcpp::protocol::Handler::~Handler()
   69da0:      	mov	x0, x19
   69da4:      	bl	0x1dbe0 <$x+0x1000>    ; _Unwind_Resume@GCC_3.0
   69da8:      	mov	x19, x0
   69dac:      	mov	x0, x21
   69db0:      	bl	0x1d200 <$x+0x620>    ; __cxa_free_exception@CXXABI_1.3
   69db4:      	bl	0x1da80 <$x+0xea0>    ; __cxa_end_catch@CXXABI_1.3
   69db8:      	b	0x69d98 <wujihandcpp::device::Hand::Hand(char const*, int, unsigned short, unsigned int)+0x468>
   69dbc:      	mov	x19, x0
   69dc0:      	bl	0x1da80 <$x+0xea0>    ; __cxa_end_catch@CXXABI_1.3
   69dc4:      	b	0x69d98 <wujihandcpp::device::Hand::Hand(char const*, int, unsigned short, unsigned int)+0x468>
   69dc8:      	nop
   69dcc:      	nop

0000000000069dd0 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::operator()(rcl_service_s*) const>:
   69dd0:      	stp	x29, x30, [sp, #-80]!
   69dd4:      	mov	x29, sp
   69dd8:      	stp	x19, x20, [sp, #16]
   69ddc:      	sub	sp, sp, #2096
   69de0:      	str	xzr, [sp, #1024]
   69de4:      	adrp	x2, 0xbe000 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::operator()(rcl_service_s*) const+0x168>
   69de8:      	mov	x19, x1
   69dec:      	mov	x20, x0
   69df0:      	ldr	x2, [x2, #3856]
   69df4:      	ldr	x1, [x0]
   69df8:      	ldr	x3, [x2]
   69dfc:      	str	x3, [sp, #2088]
   69e00:      	mov	x3, #0
   69e04:      	mov	x0, x19
   69e08:      	bl	0x1db10 <$x+0xf30>    ; rcl_service_fini
   69e0c:      	cbz	w0, 0x69f6c <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::operator()(rcl_service_s*) const+0x19c>
   69e10:      	adrp	x0, 0xbe000 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::operator()(rcl_service_s*) const+0x194>
   69e14:      	ldr	x0, [x0, #3840]
   69e18:      	ldrb	w0, [x0]
   69e1c:      	str	x21, [sp, #2128]
   69e20:      	str	x22, [sp, #2136]
   69e24:      	str	x23, [sp, #2144]
   69e28:      	str	x24, [sp, #2152]
   69e2c:      	str	x25, [sp, #2160]
   69e30:      	cbz	w0, 0x69fb8 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::operator()(rcl_service_s*) const+0x1e8>
   69e34:      	add	x21, sp, #1064
   69e38:      	ldr	x0, [x20]
   69e3c:      	add	x22, sp, #8
   69e40:      	mov	x8, x22
   69e44:      	adrp	x25, 0x82000 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::operator()(rcl_service_s*) const+0xd8>
   69e48:      	bl	0x1cf70 <$x+0x390>    ; rclcpp::get_node_logger(rcl_node_s const*)
   69e4c:      	add	x1, x25, #3816    ; 0x82ee8 "rclcpp"
   69e50:      	mov	x0, x21
   69e54:      	bl	0x215c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   69e58:      	add	x24, sp, #24
   69e5c:      	mov	x1, x21
   69e60:      	mov	x8, x24
   69e64:      	mov	x0, x22
   69e68:      	bl	0x58ae0 <rclcpp::Logger::get_child(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   69e6c:      	ldr	x0, [sp, #24]
   69e70:      	cbz	x0, 0x69e78 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::operator()(rcl_service_s*) const+0xa8>
   69e74:      	ldr	x0, [x0]
   69e78:      	mov	w1, #40
   69e7c:      	bl	0x1d3c0 <$x+0x7e0>    ; rcutils_logging_logger_is_enabled_for
   69e80:      	ldr	x1, [sp, #32]
   69e84:      	and	w23, w0, #0xff
   69e88:      	cbz	x1, 0x69e94 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::operator()(rcl_service_s*) const+0xc4>
   69e8c:      	mov	x0, x1
   69e90:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   69e94:      	ldr	x0, [sp, #1064]
   69e98:      	add	x1, sp, #1080
   69e9c:      	cmp	x0, x1
   69ea0:      	b.eq	0x69eb0 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::operator()(rcl_service_s*) const+0xe0>
   69ea4:      	ldr	x1, [sp, #1080]
   69ea8:      	add	x1, x1, #1    ; 0xbb001 .data.rel.ro
   69eac:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   69eb0:      	ldr	x0, [sp, #16]
   69eb4:      	cbz	x0, 0x69ebc <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::operator()(rcl_service_s*) const+0xec>
   69eb8:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   69ebc:      	cbz	w23, 0x69f54 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::operator()(rcl_service_s*) const+0x184>
   69ec0:      	ldr	x0, [x20]
   69ec4:      	mov	x8, x22
   69ec8:      	add	x20, sp, #40
   69ecc:      	bl	0x1cf70 <$x+0x390>    ; rclcpp::get_node_logger(rcl_node_s const*)
   69ed0:      	add	x1, x25, #3816    ; 0x82ee8 "rclcpp"
   69ed4:      	mov	x0, x20
   69ed8:      	bl	0x215c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   69edc:      	mov	x8, x24
   69ee0:      	mov	x1, x20
   69ee4:      	mov	x0, x22
   69ee8:      	bl	0x58ae0 <rclcpp::Logger::get_child(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   69eec:      	ldr	x20, [sp, #24]
   69ef0:      	cbz	x20, 0x69ef8 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::operator()(rcl_service_s*) const+0x128>
   69ef4:      	ldr	x20, [x20]
   69ef8:      	mov	x8, x21
   69efc:      	bl	0x1d1b0 <$x+0x5d0>    ; rcutils_get_error_string
   69f00:      	adrp	x3, 0x85000 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::operator()(rcl_service_s*) const+0x1a0>
   69f04:      	adrp	x0, 0xbf000 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::operator()(rcl_service_s*) const+0x28c>
   69f08:      	mov	x4, x21
   69f0c:      	mov	x2, x20
   69f10:      	add	x3, x3, #1312    ; 0x85520 "Error in destruction of rcl service handle: %s"
   69f14:      	add	x0, x0, #400    ; 0xbf190 .data
   69f18:      	mov	w1, #40
   69f1c:      	bl	0x1d550 <$x+0x970>    ; rcutils_log
   69f20:      	ldr	x0, [sp, #32]
   69f24:      	cbz	x0, 0x69f2c <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::operator()(rcl_service_s*) const+0x15c>
   69f28:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   69f2c:      	ldr	x0, [sp, #40]
   69f30:      	add	x1, sp, #56
   69f34:      	cmp	x0, x1
   69f38:      	b.eq	0x69f48 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::operator()(rcl_service_s*) const+0x178>
   69f3c:      	ldr	x1, [sp, #56]
   69f40:      	add	x1, x1, #1    ; 0xbb001 .data.rel.ro
   69f44:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   69f48:      	ldr	x0, [sp, #16]
   69f4c:      	cbz	x0, 0x69f54 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::operator()(rcl_service_s*) const+0x184>
   69f50:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   69f54:      	bl	0x1d530 <$x+0x950>    ; rcutils_reset_error
   69f58:      	ldr	x21, [sp, #2128]
   69f5c:      	ldr	x22, [sp, #2136]
   69f60:      	ldr	x23, [sp, #2144]
   69f64:      	ldr	x24, [sp, #2152]
   69f68:      	ldr	x25, [sp, #2160]
   69f6c:      	adrp	x0, 0xbe000 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::operator()(rcl_service_s*) const+0x2f0>
   69f70:      	ldr	x0, [x0, #3856]
   69f74:      	ldr	x2, [sp, #2088]
   69f78:      	ldr	x1, [x0]
   69f7c:      	subs	x2, x2, x1
   69f80:      	mov	x1, #0
   69f84:      	cbz	x19, 0x69fa4 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::operator()(rcl_service_s*) const+0x1d4>
   69f88:      	b.ne	0x6a034 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::operator()(rcl_service_s*) const+0x264>
   69f8c:      	add	sp, sp, #2096
   69f90:      	mov	x0, x19
   69f94:      	mov	x1, #8
   69f98:      	ldp	x19, x20, [sp, #16]
   69f9c:      	ldp	x29, x30, [sp], #80
   69fa0:      	b	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   69fa4:      	b.ne	0x6a034 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::operator()(rcl_service_s*) const+0x264>
   69fa8:      	add	sp, sp, #2096
   69fac:      	ldp	x19, x20, [sp, #16]
   69fb0:      	ldp	x29, x30, [sp], #80
   69fb4:      	ret
   69fb8:      	add	x21, sp, #1064
   69fbc:      	bl	0x1cdc0 <$x+0x1e0>    ; rcutils_logging_initialize
   69fc0:      	cbz	w0, 0x69e38 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::operator()(rcl_service_s*) const+0x68>
   69fc4:      	adrp	x22, 0xbe000 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::~()+0x8>
   69fc8:      	mov	x2, #92
   69fcc:      	mov	x1, #1
   69fd0:      	add	x23, sp, #40
   69fd4:      	ldr	x22, [x22, #4048]
   69fd8:      	adrp	x0, 0x85000 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::operator()(rcl_service_s*) const+0x278>
   69fdc:      	add	x0, x0, #1216    ; 0x854c0 "[rcutils|/opt/ros/humble/include/rclcpp/rclcpp/service.hpp:320] error initializing logging: "
   69fe0:      	ldr	x3, [x22]
   69fe4:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   69fe8:      	mov	x8, x23
   69fec:      	bl	0x1d1b0 <$x+0x5d0>    ; rcutils_get_error_string
   69ff0:      	mov	x8, x21
   69ff4:      	bl	0x1d1b0 <$x+0x5d0>    ; rcutils_get_error_string
   69ff8:      	mov	x0, x21
   69ffc:      	bl	0x1cda0 <$x+0x1c0>    ; strlen@GLIBC_2.17
   6a000:      	mov	x2, x0
   6a004:      	ldr	x3, [x22]
   6a008:      	mov	x0, x23
   6a00c:      	mov	x1, #1
   6a010:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   6a014:      	ldr	x3, [x22]
   6a018:      	mov	x2, #1
   6a01c:      	mov	x1, x2
   6a020:      	adrp	x0, 0x84000 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::operator()(rcl_service_s*) const+0x2b8>
   6a024:      	add	x0, x0, #992    ; 0x843e0 .rodata
   6a028:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   6a02c:      	bl	0x1d530 <$x+0x950>    ; rcutils_reset_error
   6a030:      	b	0x69e38 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::operator()(rcl_service_s*) const+0x68>
   6a034:      	str	x21, [sp, #2128]
   6a038:      	str	x22, [sp, #2136]
   6a03c:      	str	x23, [sp, #2144]
   6a040:      	str	x24, [sp, #2152]
   6a044:      	str	x25, [sp, #2160]
   6a048:      	bl	0x1ce20 <$x+0x240>    ; __stack_chk_fail@GLIBC_2.17
   6a04c:      	mov	x19, x0
   6a050:      	ldr	x0, [sp, #16]
   6a054:      	cbz	x0, 0x6a05c <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::operator()(rcl_service_s*) const+0x28c>
   6a058:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   6a05c:      	mov	x0, x19
   6a060:      	bl	0x1dbe0 <$x+0x1000>    ; _Unwind_Resume@GCC_3.0
   6a064:      	mov	x19, x0
   6a068:      	ldr	x0, [sp, #40]
   6a06c:      	add	x1, sp, #56
   6a070:      	cmp	x0, x1
   6a074:      	b.eq	0x6a050 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::operator()(rcl_service_s*) const+0x280>
   6a078:      	ldr	x1, [sp, #56]
   6a07c:      	add	x1, x1, #1    ; 0xbb001 .data.rel.ro
   6a080:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   6a084:      	b	0x6a050 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::operator()(rcl_service_s*) const+0x280>
   6a088:      	ldr	x1, [sp, #32]
   6a08c:      	mov	x19, x0
   6a090:      	cbz	x1, 0x6a09c <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::operator()(rcl_service_s*) const+0x2cc>
   6a094:      	mov	x0, x1
   6a098:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   6a09c:      	ldr	x0, [sp, #1064]
   6a0a0:      	add	x1, sp, #1080
   6a0a4:      	cmp	x0, x1
   6a0a8:      	b.eq	0x6a050 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::operator()(rcl_service_s*) const+0x280>
   6a0ac:      	ldr	x1, [sp, #1080]
   6a0b0:      	add	x1, x1, #1    ; 0xbb001 .data.rel.ro
   6a0b4:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   6a0b8:      	b	0x6a050 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::operator()(rcl_service_s*) const+0x280>
   6a0bc:      	mov	x19, x0
   6a0c0:      	b	0x6a09c <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::operator()(rcl_service_s*) const+0x2cc>
   6a0c4:      	ldr	x1, [sp, #32]
   6a0c8:      	mov	x19, x0
   6a0cc:      	cbz	x1, 0x6a068 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::operator()(rcl_service_s*) const+0x298>
   6a0d0:      	mov	x0, x1
   6a0d4:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   6a0d8:      	b	0x6a068 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::operator()(rcl_service_s*) const+0x298>
   6a0dc:      	mov	x19, x0
   6a0e0:      	b	0x6a050 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::operator()(rcl_service_s*) const+0x280>
   6a0e4:      	nop
   6a0e8:      	nop
   6a0ec:      	nop

000000000006a0f0 <std::_Sp_counted_deleter<rcl_service_s*, rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*), std::allocator<void>, (__gnu_cxx::_Lock_policy)2>::_M_dispose()>:
   6a0f0:      	mov	x1, x0
   6a0f4:      	stp	x29, x30, [sp, #-16]!
   6a0f8:      	add	x0, x0, #16    ; 0x84010 "Hardware connection failed"
   6a0fc:      	mov	x29, sp
   6a100:      	ldr	x1, [x1, #64]
   6a104:      	bl	0x69dd0 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::operator()(rcl_service_s*) const>
   6a108:      	ldp	x29, x30, [sp], #16
   6a10c:      	ret

000000000006a110 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::~()>:
   6a110:      	stp	x29, x30, [sp, #-32]!
   6a114:      	add	x1, x0, #32    ; 0x84020 "ion failed"
   6a118:      	mov	x29, sp
   6a11c:      	stp	x19, x20, [sp, #16]
   6a120:      	mov	x19, x0
   6a124:      	ldr	x0, [x0, #16]
   6a128:      	cmp	x0, x1
   6a12c:      	b.eq	0x6a13c <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::~()+0x2c>
   6a130:      	ldr	x1, [x19, #32]
   6a134:      	add	x1, x1, #1    ; 0xbb001 .data.rel.ro
   6a138:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   6a13c:      	ldr	x19, [x19, #8]
   6a140:      	cbz	x19, 0x6a168 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::~()+0x58>
   6a144:      	adrp	x20, 0xbe000 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0xb4>
   6a148:      	ldr	x0, [x20, #3960]
   6a14c:      	ldrb	w0, [x0]
   6a150:      	cbz	w0, 0x6a1c0 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::~()+0xb0>
   6a154:      	ldr	w0, [x19, #8]
   6a158:      	sub	w1, w0, #1
   6a15c:      	str	w1, [x19, #8]
   6a160:      	cmp	w0, #1
   6a164:      	b.eq	0x6a174 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::~()+0x64>
   6a168:      	ldp	x19, x20, [sp, #16]
   6a16c:      	ldp	x29, x30, [sp], #32
   6a170:      	ret
   6a174:      	ldr	x1, [x19]
   6a178:      	mov	x0, x19
   6a17c:      	ldr	x1, [x1, #16]
   6a180:      	blr	x1
   6a184:      	ldr	x20, [x20, #3960]
   6a188:      	ldrb	w0, [x20]
   6a18c:      	cbz	w0, 0x6a1d0 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::~()+0xc0>
   6a190:      	ldr	w0, [x19, #12]
   6a194:      	sub	w1, w0, #1
   6a198:      	str	w1, [x19, #12]
   6a19c:      	cmp	w0, #1
   6a1a0:      	b.ne	0x6a168 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::~()+0x58>
   6a1a4:      	ldr	x1, [x19]
   6a1a8:      	mov	x0, x19
   6a1ac:      	ldp	x19, x20, [sp, #16]
   6a1b0:      	ldp	x29, x30, [sp], #32
   6a1b4:      	ldr	x1, [x1, #24]
   6a1b8:      	mov	x16, x1
   6a1bc:      	br	x16
   6a1c0:      	add	x1, x19, #8
   6a1c4:      	mov	w0, #-1
   6a1c8:      	bl	0x82e00 <__aarch64_ldadd4_acq_rel>
   6a1cc:      	b	0x6a160 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::~()+0x50>
   6a1d0:      	add	x1, x19, #12
   6a1d4:      	mov	w0, #-1
   6a1d8:      	bl	0x82e00 <__aarch64_ldadd4_acq_rel>
   6a1dc:      	b	0x6a19c <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::~()+0x8c>

000000000006a1e0 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)>:
   6a1e0:      	stp	x29, x30, [sp, #-96]!
   6a1e4:      	adrp	x5, 0xbe000 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x154>
   6a1e8:      	mov	x29, sp
   6a1ec:      	stp	x19, x20, [sp, #16]
   6a1f0:      	mov	x19, x0
   6a1f4:      	mov	x20, x3
   6a1f8:      	stp	x21, x22, [sp, #32]
   6a1fc:      	mov	x22, x2
   6a200:      	stp	x23, x24, [sp, #48]
   6a204:      	mov	x23, x1
   6a208:      	stp	x25, x26, [sp, #64]
   6a20c:      	stp	x27, x28, [sp, #80]
   6a210:      	sub	sp, sp, #416
   6a214:      	ldr	x5, [x5, #3856]
   6a218:      	ldr	q0, [x1]
   6a21c:      	ldr	x1, [x5]
   6a220:      	str	x1, [sp, #408]
   6a224:      	mov	x1, #0
   6a228:      	str	x4, [sp, #24]
   6a22c:      	mov	x1, v0.d[1]
   6a230:      	str	q0, [sp, #96]
   6a234:      	cbz	x1, 0x6a254 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x74>
   6a238:      	adrp	x0, 0xbe000 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x1a8>
   6a23c:      	ldr	x0, [x0, #3960]
   6a240:      	ldrb	w0, [x0]
   6a244:      	cbz	w0, 0x6a58c <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x3ac>
   6a248:      	ldr	w0, [x1, #8]
   6a24c:      	add	w0, w0, #1
   6a250:      	str	w0, [x1, #8]
   6a254:      	add	x26, sp, #96
   6a258:      	mov	x0, x19
   6a25c:      	mov	x1, x26
   6a260:      	bl	0x1cfb0 <$x+0x3d0>    ; rclcpp::ServiceBase::ServiceBase(std::shared_ptr<rcl_node_s>)
   6a264:      	ldr	x0, [sp, #104]
   6a268:      	cbz	x0, 0x6a270 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x90>
   6a26c:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   6a270:      	mov	x21, x19
   6a274:      	stp	xzr, xzr, [x19, #152]
   6a278:      	adrp	x0, 0xb9000 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x1d4>
   6a27c:      	add	x0, x0, #3608    ; 0xb9e18 .data.rel.ro
   6a280:      	adrp	x3, 0xbb000 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x1e4>
   6a284:      	str	x0, [x21], #168
   6a288:      	mov	w0, #-1
   6a28c:      	add	x3, x3, #656    ; 0xbb290 .data.rel.ro
   6a290:      	mov	x1, x20
   6a294:      	strb	w0, [x21, #32]
   6a298:      	mov	x0, x26
   6a29c:      	str	x21, [sp, #96]
   6a2a0:      	ldrb	w2, [x20, #32]
   6a2a4:      	strb	w2, [x21, #32]
   6a2a8:      	and	x2, x2, #0xff
   6a2ac:      	ldr	x2, [x3, x2, lsl #3]
   6a2b0:      	blr	x2
   6a2b4:      	bl	0x1d170 <$x+0x590>    ; rosidl_service_type_support_t const* rosidl_typesupport_cpp::get_service_type_support_handle<wujihand_msgs::srv::SetEnabled>()
   6a2b8:      	mov	x24, x0
   6a2bc:      	mov	x0, #8
   6a2c0:      	str	x24, [sp, #16]
   6a2c4:      	bl	0x1d500 <$x+0x920>    ; operator new(unsigned long)@GLIBCXX_3.4
   6a2c8:      	ldur	q0, [x19, #8]
   6a2cc:      	str	x0, [sp, #8]
   6a2d0:      	mov	x1, v0.d[1]
   6a2d4:      	str	q0, [sp, #112]
   6a2d8:      	cbz	x1, 0x6a2f8 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x118>
   6a2dc:      	adrp	x0, 0xbe000 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x24c>
   6a2e0:      	ldr	x0, [x0, #3960]
   6a2e4:      	ldrb	w0, [x0]
   6a2e8:      	cbz	w0, 0x6a59c <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x3bc>
   6a2ec:      	ldr	w0, [x1, #8]
   6a2f0:      	add	w0, w0, #1
   6a2f4:      	str	w0, [x1, #8]
   6a2f8:      	ldp	x1, x2, [x22]
   6a2fc:      	add	x25, sp, #144
   6a300:      	add	x0, sp, #128
   6a304:      	str	x25, [sp, #128]
   6a308:      	add	x2, x1, x2
   6a30c:      	bl	0x214e0 <void std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_construct<char*>(char*, char*, std::forward_iterator_tag) (.constprop.0)>
   6a310:      	ldp	x1, x2, [sp, #128]
   6a314:      	add	x24, sp, #192
   6a318:      	ldr	q0, [sp, #112]
   6a31c:      	add	x0, sp, #176
   6a320:      	stp	xzr, xzr, [sp, #112]
   6a324:      	add	x2, x1, x2
   6a328:      	str	q0, [sp, #160]
   6a32c:      	str	x24, [sp, #176]
   6a330:      	bl	0x214e0 <void std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_construct<char*>(char*, char*, std::forward_iterator_tag) (.constprop.0)>
   6a334:      	ldp	x1, x2, [sp, #176]
   6a338:      	add	x0, sp, #240
   6a33c:      	ldr	q0, [sp, #160]
   6a340:      	mov	x3, x0
   6a344:      	add	x0, sp, #224
   6a348:      	str	x3, [sp, #48]
   6a34c:      	stp	xzr, xzr, [sp, #160]
   6a350:      	add	x2, x1, x2
   6a354:      	str	q0, [sp, #208]
   6a358:      	str	x3, [sp, #224]
   6a35c:      	bl	0x214e0 <void std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_construct<char*>(char*, char*, std::forward_iterator_tag) (.constprop.0)>
   6a360:      	ldp	x1, x2, [sp, #224]
   6a364:      	add	x3, sp, #288
   6a368:      	ldr	q0, [sp, #208]
   6a36c:      	add	x28, sp, #272
   6a370:      	mov	x0, x28
   6a374:      	str	x3, [sp, #32]
   6a378:      	stp	xzr, xzr, [sp, #208]
   6a37c:      	add	x2, x1, x2
   6a380:      	str	q0, [sp, #256]
   6a384:      	str	x3, [sp, #272]
   6a388:      	bl	0x214e0 <void std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_construct<char*>(char*, char*, std::forward_iterator_tag) (.constprop.0)>
   6a38c:      	mov	x0, #72
   6a390:      	bl	0x1d500 <$x+0x920>    ; operator new(unsigned long)@GLIBCXX_3.4
   6a394:      	ldp	x1, x2, [sp, #272]
   6a398:      	add	x3, sp, #336
   6a39c:      	ldr	q0, [sp, #256]
   6a3a0:      	add	x27, sp, #320
   6a3a4:      	mov	x20, x0
   6a3a8:      	mov	x0, x27
   6a3ac:      	str	x3, [sp, #40]
   6a3b0:      	add	x2, x1, x2
   6a3b4:      	stp	xzr, xzr, [sp, #256]
   6a3b8:      	str	q0, [sp, #304]
   6a3bc:      	str	x3, [sp, #320]
   6a3c0:      	bl	0x214e0 <void std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_construct<char*>(char*, char*, std::forward_iterator_tag) (.constprop.0)>
   6a3c4:      	ldp	x1, x2, [sp, #320]
   6a3c8:      	movi	v0.2s, #1
   6a3cc:      	ldr	q1, [sp, #304]
   6a3d0:      	add	x4, sp, #384
   6a3d4:      	adrp	x3, 0xba000 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x334>
   6a3d8:      	add	x3, x3, #2192    ; 0xba890 .data.rel.ro
   6a3dc:      	str	x3, [x20]
   6a3e0:      	add	x0, sp, #368
   6a3e4:      	add	x2, x1, x2
   6a3e8:      	str	d0, [x20, #8]
   6a3ec:      	stp	x4, x0, [sp, #56]
   6a3f0:      	stp	xzr, xzr, [sp, #304]
   6a3f4:      	str	q1, [sp, #352]
   6a3f8:      	str	x4, [sp, #368]
   6a3fc:      	bl	0x214e0 <void std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_construct<char*>(char*, char*, std::forward_iterator_tag) (.constprop.0)>
   6a400:      	ldp	x1, x2, [sp, #368]
   6a404:      	add	x3, x20, #48    ; 0xbe030 .data.rel.ro
   6a408:      	ldr	q0, [sp, #352]
   6a40c:      	str	x3, [x20, #32]
   6a410:      	add	x0, x20, #16    ; 0xbe010 .data.rel.ro
   6a414:      	str	x0, [sp, #72]
   6a418:      	add	x0, x20, #32    ; 0xbe020 .data.rel.ro
   6a41c:      	stp	xzr, xzr, [sp, #352]
   6a420:      	add	x2, x1, x2
   6a424:      	str	q0, [x20, #16]
   6a428:      	bl	0x214e0 <void std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_construct<char*>(char*, char*, std::forward_iterator_tag) (.constprop.0)>
   6a42c:      	ldr	x1, [sp, #56]
   6a430:      	ldr	x0, [sp, #368]
   6a434:      	ldr	x2, [sp, #8]
   6a438:      	str	x2, [x20, #64]
   6a43c:      	cmp	x0, x1
   6a440:      	b.eq	0x6a450 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x270>
   6a444:      	ldr	x1, [sp, #384]
   6a448:      	add	x1, x1, #1    ; 0xbb001 .data.rel.ro
   6a44c:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   6a450:      	ldr	x0, [sp, #360]
   6a454:      	cbz	x0, 0x6a45c <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x27c>
   6a458:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   6a45c:      	ldr	x1, [sp, #40]
   6a460:      	ldr	x0, [sp, #320]
   6a464:      	cmp	x0, x1
   6a468:      	b.eq	0x6a478 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x298>
   6a46c:      	ldr	x1, [sp, #336]
   6a470:      	add	x1, x1, #1    ; 0xbb001 .data.rel.ro
   6a474:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   6a478:      	ldr	x0, [sp, #312]
   6a47c:      	cbz	x0, 0x6a484 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x2a4>
   6a480:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   6a484:      	ldr	x1, [sp, #32]
   6a488:      	ldr	x0, [sp, #272]
   6a48c:      	cmp	x0, x1
   6a490:      	b.eq	0x6a4a0 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x2c0>
   6a494:      	ldr	x1, [sp, #288]
   6a498:      	add	x1, x1, #1    ; 0xbb001 .data.rel.ro
   6a49c:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   6a4a0:      	ldr	x0, [sp, #264]
   6a4a4:      	cbz	x0, 0x6a4ac <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x2cc>
   6a4a8:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   6a4ac:      	ldr	x1, [sp, #48]
   6a4b0:      	ldr	x0, [sp, #224]
   6a4b4:      	cmp	x0, x1
   6a4b8:      	b.eq	0x6a4c8 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x2e8>
   6a4bc:      	ldr	x1, [sp, #240]
   6a4c0:      	add	x1, x1, #1    ; 0xbb001 .data.rel.ro
   6a4c4:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   6a4c8:      	ldr	x0, [sp, #216]
   6a4cc:      	cbz	x0, 0x6a4d4 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x2f4>
   6a4d0:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   6a4d4:      	ldr	x0, [sp, #176]
   6a4d8:      	cmp	x0, x24
   6a4dc:      	b.eq	0x6a4ec <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x30c>
   6a4e0:      	ldr	x1, [sp, #192]
   6a4e4:      	add	x1, x1, #1    ; 0xbb001 .data.rel.ro
   6a4e8:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   6a4ec:      	ldr	x0, [sp, #168]
   6a4f0:      	cbz	x0, 0x6a4f8 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x318>
   6a4f4:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   6a4f8:      	ldr	x0, [x19, #32]
   6a4fc:      	ldr	x1, [sp, #8]
   6a500:      	stp	x1, x20, [x19, #24]
   6a504:      	cbz	x0, 0x6a50c <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x32c>
   6a508:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   6a50c:      	ldr	x0, [sp, #128]
   6a510:      	cmp	x0, x25
   6a514:      	b.eq	0x6a524 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x344>
   6a518:      	ldr	x1, [sp, #144]
   6a51c:      	add	x1, x1, #1    ; 0xbb001 .data.rel.ro
   6a520:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   6a524:      	ldr	x0, [sp, #120]
   6a528:      	cbz	x0, 0x6a530 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x350>
   6a52c:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   6a530:      	bl	0x1d390 <$x+0x7b0>    ; rcl_get_zero_initialized_service
   6a534:      	mov	x5, x0
   6a538:      	ldp	x2, x4, [sp, #16]
   6a53c:      	ldr	x0, [x19, #24]
   6a540:      	ldr	x3, [x22]
   6a544:      	ldr	x1, [x23]
   6a548:      	str	x5, [x0]
   6a54c:      	bl	0x1cd10 <$x+0x130>    ; rcl_service_init
   6a550:      	mov	w20, w0
   6a554:      	cbz	w0, 0x6a654 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x474>
   6a558:      	add	x23, sp, #352
   6a55c:      	cmp	w0, #104
   6a560:      	b.eq	0x6a5ac <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x3cc>
   6a564:      	adrp	x1, 0x85000 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x3f0>
   6a568:      	mov	x0, x23
   6a56c:      	add	x1, x1, #1360    ; 0x85550 "could not create service"
   6a570:      	bl	0x215c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   6a574:      	adrp	x3, 0xbe000 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x4e4>
   6a578:      	mov	x1, x23
   6a57c:      	mov	w0, w20
   6a580:      	mov	x2, #0
   6a584:      	ldr	x3, [x3, #3928]
   6a588:      	bl	0x1ddc0 <$x+0x11e0>    ; rclcpp::exceptions::throw_from_rcl_error(int, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rcutils_error_state_s const*, void (*)())
   6a58c:      	add	x1, x1, #8    ; 0x85008 ": "
   6a590:      	mov	w0, #1
   6a594:      	bl	0x82e00 <__aarch64_ldadd4_acq_rel>
   6a598:      	b	0x6a254 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x74>
   6a59c:      	add	x1, x1, #8    ; 0x85008 ": "
   6a5a0:      	mov	w0, #1
   6a5a4:      	bl	0x82e00 <__aarch64_ldadd4_acq_rel>
   6a5a8:      	b	0x6a2f8 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x118>
   6a5ac:      	mov	x0, x19
   6a5b0:      	bl	0x1d0c0 <$x+0x4e0>    ; rclcpp::ServiceBase::get_rcl_node_handle()
   6a5b4:      	mov	x23, x0
   6a5b8:      	bl	0x1d530 <$x+0x950>    ; rcutils_reset_error
   6a5bc:      	mov	x0, x23
   6a5c0:      	bl	0x1d3e0 <$x+0x800>    ; rcl_node_get_name
   6a5c4:      	add	x24, sp, #304
   6a5c8:      	mov	x1, x0
   6a5cc:      	mov	x0, x24
   6a5d0:      	bl	0x215c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   6a5d4:      	mov	x0, x23
   6a5d8:      	bl	0x1cfd0 <$x+0x3f0>    ; rcl_node_get_namespace
   6a5dc:      	add	x23, sp, #352
   6a5e0:      	mov	x1, x0
   6a5e4:      	mov	x0, x23
   6a5e8:      	bl	0x215c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   6a5ec:      	mov	x1, x24
   6a5f0:      	mov	x0, x22
   6a5f4:      	add	x8, sp, #256
   6a5f8:      	mov	x2, x23
   6a5fc:      	mov	w3, #1
   6a600:      	bl	0x1d160 <$x+0x580>    ; rclcpp::expand_topic_or_service_name(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>
   6a604:      	ldr	x0, [sp, #256]
   6a608:      	cmp	x0, x28
   6a60c:      	b.eq	0x6a61c <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x43c>
   6a610:      	ldr	x1, [sp, #272]
   6a614:      	add	x1, x1, #1    ; 0x85001 "y value: "
   6a618:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   6a61c:      	ldr	x1, [sp, #64]
   6a620:      	ldr	x0, [sp, #352]
   6a624:      	cmp	x0, x1
   6a628:      	b.eq	0x6a638 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x458>
   6a62c:      	ldr	x1, [sp, #368]
   6a630:      	add	x1, x1, #1    ; 0x85001 "y value: "
   6a634:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   6a638:      	ldr	x0, [sp, #304]
   6a63c:      	cmp	x0, x27
   6a640:      	b.eq	0x6a564 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x384>
   6a644:      	ldr	x1, [sp, #320]
   6a648:      	add	x1, x1, #1    ; 0x85001 "y value: "
   6a64c:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   6a650:      	b	0x6a564 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x384>
   6a654:      	mov	x8, x26
   6a658:      	mov	x0, x19
   6a65c:      	bl	0x1d7c0 <$x+0xbe0>    ; rclcpp::ServiceBase::get_service_handle()
   6a660:      	ldr	x0, [sp, #96]
   6a664:      	mov	x1, x21
   6a668:      	bl	0x1d010 <$x+0x430>    ; ros_trace_rclcpp_service_callback_added
   6a66c:      	ldr	x0, [sp, #104]
   6a670:      	cbz	x0, 0x6a678 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x498>
   6a674:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   6a678:      	ldrb	w3, [x21, #32]
   6a67c:      	adrp	x2, 0xbb000 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x5e0>
   6a680:      	add	x2, x2, #616    ; 0xbb268 .data.rel.ro
   6a684:      	str	x21, [sp, #96]
   6a688:      	mov	x0, x26
   6a68c:      	mov	x1, x21
   6a690:      	ldr	x2, [x2, x3, lsl #3]
   6a694:      	blr	x2
   6a698:      	adrp	x0, 0xbe000 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x608>
   6a69c:      	ldr	x0, [x0, #3856]
   6a6a0:      	ldr	x2, [sp, #408]
   6a6a4:      	ldr	x1, [x0]
   6a6a8:      	subs	x2, x2, x1
   6a6ac:      	mov	x1, #0
   6a6b0:      	b.ne	0x6a6d4 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x4f4>
   6a6b4:      	add	sp, sp, #416
   6a6b8:      	ldp	x19, x20, [sp, #16]
   6a6bc:      	ldp	x21, x22, [sp, #32]
   6a6c0:      	ldp	x23, x24, [sp, #48]
   6a6c4:      	ldp	x25, x26, [sp, #64]
   6a6c8:      	ldp	x27, x28, [sp, #80]
   6a6cc:      	ldp	x29, x30, [sp], #96
   6a6d0:      	ret
   6a6d4:      	bl	0x1ce20 <$x+0x240>    ; __stack_chk_fail@GLIBC_2.17
   6a6d8:      	mov	x20, x0
   6a6dc:      	ldr	x0, [sp, #64]
   6a6e0:      	ldr	x2, [sp, #352]
   6a6e4:      	cmp	x2, x0
   6a6e8:      	b.ne	0x6a740 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x560>
   6a6ec:      	ldrb	w3, [x21, #32]
   6a6f0:      	adrp	x2, 0xbb000 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x654>
   6a6f4:      	add	x2, x2, #1696    ; 0xbb6a0 .data.rel.ro
   6a6f8:      	mov	x1, x21
   6a6fc:      	add	x0, sp, #88
   6a700:      	ldr	x2, [x2, x3, lsl #3]
   6a704:      	blr	x2
   6a708:      	ldr	x0, [x19, #160]
   6a70c:      	cbz	x0, 0x6a714 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x534>
   6a710:      	bl	0x55920 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_weak_release()>
   6a714:      	mov	x0, x19
   6a718:      	bl	0x1dc20 <$x+0x1040>    ; rclcpp::ServiceBase::~ServiceBase()
   6a71c:      	mov	x0, x20
   6a720:      	bl	0x1dbe0 <$x+0x1000>    ; _Unwind_Resume@GCC_3.0
   6a724:      	ldr	x1, [sp, #104]
   6a728:      	mov	x19, x0
   6a72c:      	cbz	x1, 0x6a738 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x558>
   6a730:      	mov	x0, x1
   6a734:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   6a738:      	mov	x0, x19
   6a73c:      	bl	0x1dbe0 <$x+0x1000>    ; _Unwind_Resume@GCC_3.0
   6a740:      	ldr	x1, [sp, #368]
   6a744:      	mov	x0, x2
   6a748:      	add	x1, x1, #1    ; 0x85001 "y value: "
   6a74c:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   6a750:      	b	0x6a6ec <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x50c>
   6a754:      	mov	x20, x0
   6a758:      	b	0x6a6ec <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x50c>
   6a75c:      	ldrb	w3, [x21, #32]
   6a760:      	adrp	x2, 0xbb000 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x6c4>
   6a764:      	add	x2, x2, #1696    ; 0xbb6a0 .data.rel.ro
   6a768:      	mov	x20, x0
   6a76c:      	mov	x1, x21
   6a770:      	add	x0, sp, #88
   6a774:      	ldr	x2, [x2, x3, lsl #3]
   6a778:      	blr	x2
   6a77c:      	b	0x6a708 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x528>
   6a780:      	ldr	x1, [sp, #216]
   6a784:      	mov	x20, x0
   6a788:      	cbnz	x1, 0x6a7b8 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x5d8>
   6a78c:      	add	x0, sp, #160
   6a790:      	bl	0x6a110 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::~()>
   6a794:      	add	x0, sp, #112
   6a798:      	bl	0x6a110 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::~()>
   6a79c:      	b	0x6a6ec <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x50c>
   6a7a0:      	ldr	x1, [sp, #168]
   6a7a4:      	mov	x20, x0
   6a7a8:      	cbz	x1, 0x6a794 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x5b4>
   6a7ac:      	mov	x0, x1
   6a7b0:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   6a7b4:      	b	0x6a794 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x5b4>
   6a7b8:      	mov	x0, x1
   6a7bc:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   6a7c0:      	b	0x6a78c <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x5ac>
   6a7c4:      	ldr	x0, [x20, #24]
   6a7c8:      	cbz	x0, 0x6a7d0 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x5f0>
   6a7cc:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   6a7d0:      	bl	0x1cd40 <$x+0x160>    ; std::terminate()@GLIBCXX_3.4
   6a7d4:      	ldr	x1, [sp, #104]
   6a7d8:      	mov	x20, x0
   6a7dc:      	cbz	x1, 0x6a6ec <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x50c>
   6a7e0:      	mov	x0, x1
   6a7e4:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   6a7e8:      	b	0x6a6ec <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x50c>
   6a7ec:      	bl	0x1cf10 <$x+0x330>    ; __cxa_begin_catch@CXXABI_1.3
   6a7f0:      	add	x22, sp, #256
   6a7f4:      	ldr	x1, [sp, #8]
   6a7f8:      	mov	x0, x22
   6a7fc:      	bl	0x69dd0 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::operator()(rcl_service_s*) const>
   6a800:      	bl	0x1d910 <$x+0xd30>    ; __cxa_rethrow@CXXABI_1.3
   6a804:      	ldr	x1, [sp, #264]
   6a808:      	mov	x20, x0
   6a80c:      	cbz	x1, 0x6a818 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x638>
   6a810:      	mov	x0, x1
   6a814:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   6a818:      	add	x0, sp, #208
   6a81c:      	bl	0x6a110 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::~()>
   6a820:      	b	0x6a78c <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x5ac>
   6a824:      	ldr	x0, [sp, #360]
   6a828:      	cbz	x0, 0x6a7d0 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x5f0>
   6a82c:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   6a830:      	b	0x6a7d0 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x5f0>
   6a834:      	ldr	x1, [sp, #312]
   6a838:      	mov	x22, x0
   6a83c:      	cbz	x1, 0x6a848 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x668>
   6a840:      	mov	x0, x1
   6a844:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   6a848:      	mov	x0, x20
   6a84c:      	mov	x1, #72
   6a850:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   6a854:      	mov	x0, x22
   6a858:      	b	0x6a7ec <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x60c>
   6a85c:      	mov	x20, x0
   6a860:      	ldr	x0, [sp, #304]
   6a864:      	cmp	x0, x27
   6a868:      	b.eq	0x6a6ec <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x50c>
   6a86c:      	ldr	x1, [sp, #320]
   6a870:      	add	x1, x1, #1    ; 0x85001 "y value: "
   6a874:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   6a878:      	b	0x6a6ec <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x50c>
   6a87c:      	mov	x20, x0
   6a880:      	ldr	x0, [sp, #64]
   6a884:      	ldr	x2, [sp, #352]
   6a888:      	cmp	x2, x0
   6a88c:      	b.eq	0x6a860 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x680>
   6a890:      	ldr	x1, [sp, #368]
   6a894:      	mov	x0, x2
   6a898:      	add	x1, x1, #1    ; 0x85001 "y value: "
   6a89c:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   6a8a0:      	b	0x6a860 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x680>
   6a8a4:      	mov	x20, x0
   6a8a8:      	bl	0x1da80 <$x+0xea0>    ; __cxa_end_catch@CXXABI_1.3
   6a8ac:      	mov	x0, x22
   6a8b0:      	bl	0x6a110 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)::'lambda'(rcl_service_s*)::~()>
   6a8b4:      	b	0x6a818 <rclcpp::Service<wujihand_msgs::srv::SetEnabled>::Service(std::shared_ptr<rcl_node_s>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, rclcpp::AnyServiceCallback<wujihand_msgs::srv::SetEnabled>, rcl_service_options_s&)+0x638>
   6a8b8:      	nop
   6a8bc:      	nop
