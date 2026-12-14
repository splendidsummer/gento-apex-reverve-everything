   2b620:      	stp	x29, x30, [sp, #-96]!
   2b624:      	mov	x29, sp
   2b628:      	stp	x19, x20, [sp, #16]
   2b62c:      	stp	x21, x22, [sp, #32]
   2b630:      	sub	sp, sp, #2160
   2b634:      	str	xzr, [sp, #1024]
   2b638:      	adrp	x3, 0xbe000 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x264>
   2b63c:      	mov	x20, x1
   2b640:      	mov	x19, x0
   2b644:      	ldr	x3, [x3, #3856]
   2b648:      	ldr	x1, [x1]
   2b64c:      	ldr	x0, [x3]
   2b650:      	str	x0, [sp, #2152]
   2b654:      	mov	x0, #0
   2b658:      	ldp	x0, x3, [x1, #64]
   2b65c:      	cmp	x3, x0
   2b660:      	b.eq	0x2b670 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x50>
   2b664:      	sub	x4, x3, x0
   2b668:      	cmp	x4, #160
   2b66c:      	b.ls	0x2b6ec <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0xcc>
   2b670:      	adrp	x0, 0xbe000 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x29c>
   2b674:      	ldr	x0, [x0, #3840]
   2b678:      	ldrb	w0, [x0]
   2b67c:      	cbz	w0, 0x2b900 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x2e0>
   2b680:      	add	x21, sp, #40
   2b684:      	mov	x0, x19
   2b688:      	mov	x8, x21
   2b68c:      	bl	0x1dbc0 <$x+0xfe0>    ; rclcpp::Node::get_logger() const
   2b690:      	ldr	x0, [sp, #40]
   2b694:      	cbz	x0, 0x2b69c <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x7c>
   2b698:      	ldr	x0, [x0]
   2b69c:      	mov	w1, #30
   2b6a0:      	bl	0x1d3c0 <$x+0x7e0>    ; rcutils_logging_logger_is_enabled_for
   2b6a4:      	ldr	x1, [sp, #48]
   2b6a8:      	and	w20, w0, #0xff
   2b6ac:      	cbz	x1, 0x2b6b8 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x98>
   2b6b0:      	mov	x0, x1
   2b6b4:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2b6b8:      	cbnz	w20, 0x2b8ac <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x28c>
   2b6bc:      	adrp	x0, 0xbe000 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x2e8>
   2b6c0:      	ldr	x0, [x0, #3856]
   2b6c4:      	ldr	x2, [sp, #2152]
   2b6c8:      	ldr	x1, [x0]
   2b6cc:      	subs	x2, x2, x1
   2b6d0:      	mov	x1, #0
   2b6d4:      	b.ne	0x2bfe4 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x9c4>
   2b6d8:      	add	sp, sp, #2160
   2b6dc:      	ldp	x19, x20, [sp, #16]
   2b6e0:      	ldp	x21, x22, [sp, #32]
   2b6e4:      	ldp	x29, x30, [sp], #96
   2b6e8:      	ret
   2b6ec:      	ldp	x5, x1, [x1, #40]
   2b6f0:      	and	w2, w2, #0xff
   2b6f4:      	asr	x4, x4, #3
   2b6f8:      	cmp	x1, x5
   2b6fc:      	b.eq	0x2b70c <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0xec>
   2b700:      	sub	x1, x1, x5
   2b704:      	cmp	x4, x1, asr #5
   2b708:      	b.ne	0x2b670 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x50>
   2b70c:      	asr	x1, x4, #2
   2b710:      	cbz	x1, 0x2b774 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x154>
   2b714:      	add	x4, x0, x1, lsl #5
   2b718:      	mov	x1, #9218868437227405311
   2b71c:      	fmov	d0, x1
   2b720:      	ldr	d1, [x0]
   2b724:      	fabs	d1, d1
   2b728:      	fcmp	d1, d0
   2b72c:      	b.hi	0x2b8f4 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x2d4>
   2b730:      	ldr	d1, [x0, #8]
   2b734:      	fabs	d1, d1
   2b738:      	fcmp	d1, d0
   2b73c:      	b.hi	0x2b8f0 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x2d0>
   2b740:      	ldr	d1, [x0, #16]
   2b744:      	fabs	d1, d1
   2b748:      	fcmp	d1, d0
   2b74c:      	b.hi	0x2ba60 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x440>
   2b750:      	ldr	d1, [x0, #24]
   2b754:      	fabs	d1, d1
   2b758:      	fcmp	d1, d0
   2b75c:      	b.hi	0x2ba68 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x448>
   2b760:      	add	x0, x0, #32    ; 0xbe020 .data.rel.ro
   2b764:      	cmp	x4, x0
   2b768:      	b.ne	0x2b720 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x100>
   2b76c:      	sub	x4, x3, x0
   2b770:      	asr	x4, x4, #3
   2b774:      	cmp	x4, #2
   2b778:      	b.eq	0x2ba8c <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x46c>
   2b77c:      	cmp	x4, #3
   2b780:      	b.eq	0x2ba70 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x450>
   2b784:      	cmp	x4, #1
   2b788:      	b.ne	0x2b7a8 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x188>
   2b78c:      	ldr	d1, [x0]
   2b790:      	mov	x1, #9218868437227405311
   2b794:      	fmov	d0, x1
   2b798:      	fabs	d1, d1
   2b79c:      	fcmp	d1, d0
   2b7a0:      	b.hi	0x2b8f4 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x2d4>
   2b7a4:      	nop
   2b7a8:      	ldrb	w0, [x19, #2584]
   2b7ac:      	cbz	w0, 0x2b97c <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x35c>
   2b7b0:      	ldr	x0, [x19, #904]
   2b7b4:      	cbz	x0, 0x2b97c <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x35c>
   2b7b8:      	add	x0, x19, #2658    ; 0x84a62 "le."
   2b7bc:      	ldarb	w0, [x0]
   2b7c0:      	tst	w0, #0xff
   2b7c4:      	b.ne	0x2baac <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x48c>
   2b7c8:      	add	x21, sp, #40
   2b7cc:      	mov	x0, x19
   2b7d0:      	mov	x8, x21
   2b7d4:      	bl	0x1dcf0 <$x+0x1110>    ; rclcpp::Node::get_clock()
   2b7d8:      	ldp	x22, x0, [sp, #40]
   2b7dc:      	cbz	x0, 0x2b7e4 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x1c4>
   2b7e0:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2b7e4:      	adrp	x0, 0xbe000 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x410>
   2b7e8:      	ldr	x0, [x0, #3840]
   2b7ec:      	ldrb	w0, [x0]
   2b7f0:      	cbz	w0, 0x2becc <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x8ac>
   2b7f4:      	mov	x0, x19
   2b7f8:      	mov	x8, x21
   2b7fc:      	bl	0x1dbc0 <$x+0xfe0>    ; rclcpp::Node::get_logger() const
   2b800:      	ldr	x0, [sp, #40]
   2b804:      	cbz	x0, 0x2b80c <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x1ec>
   2b808:      	ldr	x0, [x0]
   2b80c:      	mov	w1, #10
   2b810:      	bl	0x1d3c0 <$x+0x7e0>    ; rcutils_logging_logger_is_enabled_for
   2b814:      	ldr	x1, [sp, #48]
   2b818:      	and	w20, w0, #0xff
   2b81c:      	cbz	x1, 0x2b828 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x208>
   2b820:      	mov	x0, x1
   2b824:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2b828:      	cbz	w20, 0x2b6bc <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x9c>
   2b82c:      	mov	x0, x22
   2b830:      	mov	x8, x21
   2b834:      	bl	0x1d3a0 <$x+0x7c0>    ; rclcpp::Clock::now()
   2b838:      	mov	x0, x21
   2b83c:      	bl	0x1d1c0 <$x+0x5e0>    ; rclcpp::Time::nanoseconds() const
   2b840:      	mov	x22, x0
   2b844:      	mov	x0, x21
   2b848:      	bl	0x1d570 <$x+0x990>    ; rclcpp::Time::~Time()
   2b84c:      	adrp	x20, 0xbf000 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x47c>
   2b850:      	adrp	x1, 0xbf000 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x480>
   2b854:      	add	x0, x1, #1248
   2b858:      	mov	x2, #51712
   2b85c:      	movk	x2, #15258, lsl #16
   2b860:      	ldr	x0, [x0, #656]
   2b864:      	add	x0, x0, x2
   2b868:      	cmp	x0, x22
   2b86c:      	b.gt	0x2b6bc <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x9c>
   2b870:      	add	x1, x1, #1248
   2b874:      	mov	x8, x21
   2b878:      	mov	x0, x19
   2b87c:      	str	x22, [x1, #656]
   2b880:      	bl	0x1dbc0 <$x+0xfe0>    ; rclcpp::Node::get_logger() const
   2b884:      	ldr	x2, [sp, #40]
   2b888:      	cbz	x2, 0x2b890 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x270>
   2b88c:      	ldr	x2, [x2]
   2b890:      	add	x0, x20, #664    ; 0xbf298 .data
   2b894:      	adrp	x3, 0x84000 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x3d8>
   2b898:      	add	x0, x0, #384    ; 0xbe180 .data.rel.ro
   2b89c:      	add	x3, x3, #1248    ; 0x844e0 "Ignoring joint command: footkey/playback control disabled"
   2b8a0:      	mov	w1, #10
   2b8a4:      	bl	0x1d550 <$x+0x970>    ; rcutils_log
   2b8a8:      	b	0x2b8e0 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x2c0>
   2b8ac:      	mov	x8, x21
   2b8b0:      	mov	x0, x19
   2b8b4:      	bl	0x1dbc0 <$x+0xfe0>    ; rclcpp::Node::get_logger() const
   2b8b8:      	ldr	x2, [sp, #40]
   2b8bc:      	cbz	x2, 0x2b8c4 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x2a4>
   2b8c0:      	ldr	x2, [x2]
   2b8c4:      	adrp	x0, 0xbf000 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x4f4>
   2b8c8:      	add	x0, x0, #664    ; 0xbf298 .data
   2b8cc:      	adrp	x3, 0x84000 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x410>
   2b8d0:      	add	x0, x0, #336    ; 0xbf150 .data
   2b8d4:      	add	x3, x3, #600    ; 0x84258 "Rejected malformed joint command"
   2b8d8:      	mov	w1, #30
   2b8dc:      	bl	0x1d550 <$x+0x970>    ; rcutils_log
   2b8e0:      	ldr	x0, [sp, #48]
   2b8e4:      	cbz	x0, 0x2b6bc <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x9c>
   2b8e8:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2b8ec:      	b	0x2b6bc <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x9c>
   2b8f0:      	add	x0, x0, #8    ; 0xbf008 .data
   2b8f4:      	cmp	x0, x3
   2b8f8:      	b.ne	0x2b670 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x50>
   2b8fc:      	b	0x2b7a8 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x188>
   2b900:      	bl	0x1cdc0 <$x+0x1e0>    ; rcutils_logging_initialize
   2b904:      	cbz	w0, 0x2b680 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x60>
   2b908:      	adrp	x20, 0xbe000 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x534>
   2b90c:      	mov	x2, #117
   2b910:      	mov	x1, #1
   2b914:      	add	x21, sp, #96
   2b918:      	ldr	x20, [x20, #4048]
   2b91c:      	adrp	x0, 0x84000 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x460>
   2b920:      	add	x0, x0, #480    ; 0x841e0 "[rcutils|/src/Apex_Tools/native_ws/src/wujihand_driver/src/wujihand_driver_node.cpp:265] error initializing logging: "
   2b924:      	add	x22, sp, #1120
   2b928:      	ldr	x3, [x20]
   2b92c:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   2b930:      	mov	x8, x21
   2b934:      	bl	0x1d1b0 <$x+0x5d0>    ; rcutils_get_error_string
   2b938:      	mov	x8, x22
   2b93c:      	bl	0x1d1b0 <$x+0x5d0>    ; rcutils_get_error_string
   2b940:      	mov	x0, x22
   2b944:      	bl	0x1cda0 <$x+0x1c0>    ; strlen@GLIBC_2.17
   2b948:      	mov	x2, x0
   2b94c:      	ldr	x3, [x20]
   2b950:      	mov	x0, x21
   2b954:      	mov	x1, #1
   2b958:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   2b95c:      	ldr	x3, [x20]
   2b960:      	mov	x2, #1
   2b964:      	mov	x1, x2
   2b968:      	adrp	x0, 0x84000 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x4ac>
   2b96c:      	add	x0, x0, #992    ; 0x843e0 .rodata
   2b970:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   2b974:      	bl	0x1d530 <$x+0x950>    ; rcutils_reset_error
   2b978:      	b	0x2b680 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x60>
   2b97c:      	add	x21, sp, #40
   2b980:      	mov	x0, x19
   2b984:      	mov	x8, x21
   2b988:      	bl	0x1dcf0 <$x+0x1110>    ; rclcpp::Node::get_clock()
   2b98c:      	ldp	x22, x0, [sp, #40]
   2b990:      	cbz	x0, 0x2b998 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x378>
   2b994:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2b998:      	adrp	x0, 0xbe000 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x5c4>
   2b99c:      	ldr	x0, [x0, #3840]
   2b9a0:      	ldrb	w0, [x0]
   2b9a4:      	cbz	w0, 0x2be00 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x7e0>
   2b9a8:      	mov	x0, x19
   2b9ac:      	mov	x8, x21
   2b9b0:      	bl	0x1dbc0 <$x+0xfe0>    ; rclcpp::Node::get_logger() const
   2b9b4:      	ldr	x0, [sp, #40]
   2b9b8:      	cbz	x0, 0x2b9c0 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x3a0>
   2b9bc:      	ldr	x0, [x0]
   2b9c0:      	mov	w1, #30
   2b9c4:      	bl	0x1d3c0 <$x+0x7e0>    ; rcutils_logging_logger_is_enabled_for
   2b9c8:      	ldr	x1, [sp, #48]
   2b9cc:      	and	w20, w0, #0xff
   2b9d0:      	cbz	x1, 0x2b9dc <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x3bc>
   2b9d4:      	mov	x0, x1
   2b9d8:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2b9dc:      	cbz	w20, 0x2b6bc <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x9c>
   2b9e0:      	mov	x0, x22
   2b9e4:      	mov	x8, x21
   2b9e8:      	bl	0x1d3a0 <$x+0x7c0>    ; rclcpp::Clock::now()
   2b9ec:      	mov	x0, x21
   2b9f0:      	bl	0x1d1c0 <$x+0x5e0>    ; rclcpp::Time::nanoseconds() const
   2b9f4:      	mov	x22, x0
   2b9f8:      	mov	x0, x21
   2b9fc:      	bl	0x1d570 <$x+0x990>    ; rclcpp::Time::~Time()
   2ba00:      	adrp	x20, 0xbf000 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x630>
   2ba04:      	adrp	x1, 0xbf000 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x634>
   2ba08:      	add	x0, x1, #1248
   2ba0c:      	mov	x2, #51712
   2ba10:      	movk	x2, #15258, lsl #16
   2ba14:      	ldr	x0, [x0, #648]
   2ba18:      	add	x0, x0, x2
   2ba1c:      	cmp	x0, x22
   2ba20:      	b.gt	0x2b6bc <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x9c>
   2ba24:      	add	x1, x1, #1248
   2ba28:      	mov	x8, x21
   2ba2c:      	mov	x0, x19
   2ba30:      	str	x22, [x1, #648]
   2ba34:      	bl	0x1dbc0 <$x+0xfe0>    ; rclcpp::Node::get_logger() const
   2ba38:      	ldr	x2, [sp, #40]
   2ba3c:      	cbz	x2, 0x2ba44 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x424>
   2ba40:      	ldr	x2, [x2]
   2ba44:      	add	x0, x20, #664    ; 0xbf298 .data
   2ba48:      	adrp	x3, 0x84000 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x58c>
   2ba4c:      	add	x0, x0, #360    ; 0xbe168 .data.rel.ro
   2ba50:      	add	x3, x3, #1000    ; 0x843e8 "Cannot send command: hardware not connected"
   2ba54:      	mov	w1, #30
   2ba58:      	bl	0x1d550 <$x+0x970>    ; rcutils_log
   2ba5c:      	b	0x2b8e0 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x2c0>
   2ba60:      	add	x0, x0, #16    ; 0xbe010 .data.rel.ro
   2ba64:      	b	0x2b8f4 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x2d4>
   2ba68:      	add	x0, x0, #24    ; 0xbe018 .data.rel.ro
   2ba6c:      	b	0x2b8f4 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x2d4>
   2ba70:      	ldr	d1, [x0]
   2ba74:      	mov	x1, #9218868437227405311
   2ba78:      	fmov	d0, x1
   2ba7c:      	fabs	d1, d1
   2ba80:      	fcmp	d1, d0
   2ba84:      	b.hi	0x2b8f4 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x2d4>
   2ba88:      	add	x0, x0, #8    ; 0xbe008 .data.rel.ro
   2ba8c:      	ldr	d1, [x0]
   2ba90:      	mov	x1, #9218868437227405311
   2ba94:      	fmov	d0, x1
   2ba98:      	fabs	d1, d1
   2ba9c:      	fcmp	d1, d0
   2baa0:      	b.hi	0x2b8f4 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x2d4>
   2baa4:      	add	x0, x0, #8    ; 0xbe008 .data.rel.ro
   2baa8:      	b	0x2b78c <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x16c>
   2baac:      	add	x0, x19, #2657    ; 0x84a61 "ble."
   2bab0:      	ldarb	w0, [x0]
   2bab4:      	ands	w22, w0, #0xff
   2bab8:      	cset	w0, ne
   2babc:      	cmp	w0, w2
   2bac0:      	b.eq	0x2bbd4 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x5b4>
   2bac4:      	add	x21, sp, #40
   2bac8:      	mov	x0, x19
   2bacc:      	mov	x8, x21
   2bad0:      	str	x23, [sp, #2208]
   2bad4:      	str	x24, [sp, #2216]
   2bad8:      	bl	0x1dcf0 <$x+0x1110>    ; rclcpp::Node::get_clock()
   2badc:      	ldp	x23, x0, [sp, #40]
   2bae0:      	cbz	x0, 0x2bae8 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x4c8>
   2bae4:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2bae8:      	adrp	x0, 0xbe000 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x714>
   2baec:      	ldr	x0, [x0, #3840]
   2baf0:      	ldrb	w0, [x0]
   2baf4:      	cbz	w0, 0x2bf58 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x938>
   2baf8:      	mov	x0, x19
   2bafc:      	mov	x8, x21
   2bb00:      	bl	0x1dbc0 <$x+0xfe0>    ; rclcpp::Node::get_logger() const
   2bb04:      	ldr	x0, [sp, #40]
   2bb08:      	cbz	x0, 0x2bb10 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x4f0>
   2bb0c:      	ldr	x0, [x0]
   2bb10:      	mov	w1, #10
   2bb14:      	bl	0x1d3c0 <$x+0x7e0>    ; rcutils_logging_logger_is_enabled_for
   2bb18:      	ldr	x1, [sp, #48]
   2bb1c:      	and	w20, w0, #0xff
   2bb20:      	cbz	x1, 0x2bb2c <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x50c>
   2bb24:      	mov	x0, x1
   2bb28:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2bb2c:      	cbz	w20, 0x2bdf4 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x7d4>
   2bb30:      	mov	x0, x23
   2bb34:      	mov	x8, x21
   2bb38:      	bl	0x1d3a0 <$x+0x7c0>    ; rclcpp::Clock::now()
   2bb3c:      	mov	x0, x21
   2bb40:      	bl	0x1d1c0 <$x+0x5e0>    ; rclcpp::Time::nanoseconds() const
   2bb44:      	mov	x23, x0
   2bb48:      	mov	x0, x21
   2bb4c:      	bl	0x1d570 <$x+0x990>    ; rclcpp::Time::~Time()
   2bb50:      	adrp	x20, 0xbf000 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x780>
   2bb54:      	adrp	x1, 0xbf000 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x784>
   2bb58:      	add	x0, x1, #1248
   2bb5c:      	mov	x2, #51712
   2bb60:      	movk	x2, #15258, lsl #16
   2bb64:      	ldr	x0, [x0, #664]
   2bb68:      	add	x0, x0, x2
   2bb6c:      	cmp	x0, x23
   2bb70:      	b.gt	0x2bdf4 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x7d4>
   2bb74:      	add	x1, x1, #1248
   2bb78:      	mov	x8, x21
   2bb7c:      	mov	x0, x19
   2bb80:      	str	x23, [x1, #664]
   2bb84:      	bl	0x1dbc0 <$x+0xfe0>    ; rclcpp::Node::get_logger() const
   2bb88:      	ldr	x2, [sp, #40]
   2bb8c:      	cbz	x2, 0x2bb94 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x574>
   2bb90:      	ldr	x2, [x2]
   2bb94:      	cmp	w22, #0
   2bb98:      	add	x0, x20, #664    ; 0xbf298 .data
   2bb9c:      	adrp	x1, 0x84000 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x6e0>
   2bba0:      	adrp	x3, 0x84000 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x6e4>
   2bba4:      	add	x1, x1, #416    ; 0x841a0 "Ignoring playback joint command while playback is inactive"
   2bba8:      	add	x3, x3, #368    ; 0x84170 "Ignoring live joint command during playback"
   2bbac:      	add	x0, x0, #408    ; 0xbe198 .data.rel.ro
   2bbb0:      	csel	x3, x3, x1, ne
   2bbb4:      	mov	w1, #10
   2bbb8:      	bl	0x1d550 <$x+0x970>    ; rcutils_log
   2bbbc:      	ldr	x0, [sp, #48]
   2bbc0:      	cbz	x0, 0x2bdf4 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x7d4>
   2bbc4:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2bbc8:      	ldr	x23, [sp, #2208]
   2bbcc:      	ldr	x24, [sp, #2216]
   2bbd0:      	b	0x2b6bc <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x9c>
   2bbd4:      	ldr	x1, [x20]
   2bbd8:      	add	x0, x19, #1600    ; 0x84640 "[rcutils|/src/Apex_Tools/native_ws/src/wujihand_driver/src/wujihand_driver_node.cpp:355] error initializing logging: "
   2bbdc:      	ldr	q0, [x19, #1600]
   2bbe0:      	str	x0, [sp, #16]
   2bbe4:      	ldr	x2, [x1, #40]
   2bbe8:      	str	q0, [sp, #1120]
   2bbec:      	ldr	q2, [x19, #1616]
   2bbf0:      	ldr	q1, [x19, #1632]
   2bbf4:      	ldr	q0, [x19, #1648]
   2bbf8:      	str	q2, [sp, #1136]
   2bbfc:      	str	q1, [sp, #1152]
   2bc00:      	ldr	x0, [x1, #48]
   2bc04:      	str	q0, [sp, #1168]
   2bc08:      	ldr	q2, [x19, #1664]
   2bc0c:      	ldr	q1, [x19, #1680]
   2bc10:      	ldr	q0, [x19, #1696]
   2bc14:      	str	q2, [sp, #1184]
   2bc18:      	str	q1, [sp, #1200]
   2bc1c:      	str	q0, [sp, #1216]
   2bc20:      	ldr	q2, [x19, #1712]
   2bc24:      	ldr	q1, [x19, #1728]
   2bc28:      	ldr	q0, [x19, #1744]
   2bc2c:      	str	q2, [sp, #1232]
   2bc30:      	str	q1, [sp, #1248]
   2bc34:      	str	q0, [sp, #1264]
   2bc38:      	cmp	x2, x0
   2bc3c:      	b.eq	0x2be8c <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x86c>
   2bc40:      	add	x0, x19, #2592    ; 0x84a20 "se.hpp"
   2bc44:      	add	x8, sp, #64
   2bc48:      	adrp	x1, 0x83000 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x788>
   2bc4c:      	add	x1, x1, #2240    ; 0x838c0 .rodata
   2bc50:      	str	x27, [sp, #2240]
   2bc54:      	mov	x27, #0
   2bc58:      	str	x28, [sp, #2248]
   2bc5c:      	bl	0x5d950 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > std::operator+<char, std::char_traits<char>, std::allocator<char> >(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, char const*)>
   2bc60:      	ldr	x28, [x20]
   2bc64:      	add	x6, x28, #40    ; 0x83028 "ge callbacks"
   2bc68:      	ldr	x0, [x6, #8]
   2bc6c:      	ldr	x4, [x28, #40]
   2bc70:      	cmp	x4, x0
   2bc74:      	b.eq	0x2bd80 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x760>
   2bc78:      	str	x25, [sp, #2224]
   2bc7c:      	add	x25, sp, #112
   2bc80:      	str	x26, [sp, #2232]
   2bc84:      	add	x26, sp, #96
   2bc88:      	adrp	x0, 0xbf000 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x8b8>
   2bc8c:      	add	x0, x0, #1248
   2bc90:      	str	x0, [sp, #24]
   2bc94:      	str	x23, [sp, #2208]
   2bc98:      	str	x24, [sp, #2216]
   2bc9c:      	nop
   2bca0:      	ldp	x1, x0, [x28, #64]
   2bca4:      	sub	x0, x0, x1
   2bca8:      	cmp	x27, x0, asr #3
   2bcac:      	b.hs	0x2bd70 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x750>
   2bcb0:      	ldr	x0, [sp, #24]
   2bcb4:      	lsl	x24, x27, #5
   2bcb8:      	mov	x22, #0
   2bcbc:      	add	x21, x0, #8    ; 0xbf008 .data
   2bcc0:      	b	0x2bd18 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x6f8>
   2bcc4:      	ldp	x1, x2, [sp, #64]
   2bcc8:      	mov	x0, x26
   2bccc:      	str	x25, [sp, #96]
   2bcd0:      	add	x2, x1, x2
   2bcd4:      	bl	0x214e0 <void std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_construct<char*>(char*, char*, std::forward_iterator_tag) (.constprop.0)>
   2bcd8:      	ldp	x1, x2, [x21]
   2bcdc:      	mov	x0, x26
   2bce0:      	bl	0x586a0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_append(char const*, unsigned long)>
   2bce4:      	ldp	x0, x2, [x23]
   2bce8:      	ldp	x28, x3, [sp, #96]
   2bcec:      	cmp	x2, x3
   2bcf0:      	b.eq	0x2bdbc <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x79c>
   2bcf4:      	cmp	x28, x25
   2bcf8:      	b.ne	0x2c000 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x9e0>
   2bcfc:      	ldr	x28, [x20]
   2bd00:      	add	x22, x22, #1    ; 0xbe001 .data.rel.ro
   2bd04:      	add	x21, x21, #32    ; 0x84020 "ion failed"
   2bd08:      	add	x6, x28, #40    ; 0x83028 "ge callbacks"
   2bd0c:      	ldr	x4, [x28, #40]
   2bd10:      	cmp	x22, #20
   2bd14:      	b.eq	0x2bd5c <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x73c>
   2bd18:      	add	x23, x4, x24
   2bd1c:      	ldp	x1, x5, [x21]
   2bd20:      	ldr	x2, [x23, #8]
   2bd24:      	ldr	x0, [x4, x24]
   2bd28:      	cmp	x2, x5
   2bd2c:      	b.ne	0x2bcc4 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x6a4>
   2bd30:      	cbz	x2, 0x2bd44 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x724>
   2bd34:      	stp	x4, x6, [sp]
   2bd38:      	bl	0x1d060 <$x+0x480>    ; memcmp@GLIBC_2.17
   2bd3c:      	ldp	x4, x6, [sp]
   2bd40:      	cbnz	w0, 0x2bcc4 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x6a4>
   2bd44:      	ldr	x0, [x28, #64]
   2bd48:      	add	x1, sp, #1120
   2bd4c:      	ldr	d0, [x0, x27, lsl #3]
   2bd50:      	ldr	x0, [sp, #16]
   2bd54:      	str	d0, [x1, x22, lsl #3]
   2bd58:      	str	d0, [x0, x22, lsl #3]
   2bd5c:      	ldr	x0, [x6, #8]
   2bd60:      	add	x27, x27, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   2bd64:      	sub	x0, x0, x4
   2bd68:      	cmp	x27, x0, asr #5
   2bd6c:      	b.lo	0x2bca0 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x680>
   2bd70:      	ldr	x23, [sp, #2208]
   2bd74:      	ldr	x24, [sp, #2216]
   2bd78:      	ldr	x25, [sp, #2224]
   2bd7c:      	ldr	x26, [sp, #2232]
   2bd80:      	add	x1, sp, #80
   2bd84:      	ldr	x0, [sp, #64]
   2bd88:      	cmp	x0, x1
   2bd8c:      	b.eq	0x2bd9c <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x77c>
   2bd90:      	ldr	x1, [sp, #80]
   2bd94:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   2bd98:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2bd9c:      	ldr	x27, [sp, #2240]
   2bda0:      	add	x1, sp, #1120
   2bda4:      	ldr	x28, [sp, #2248]
   2bda8:      	ldr	x0, [x19, #904]
   2bdac:      	ldr	x2, [x0]
   2bdb0:      	ldr	x2, [x2, #32]
   2bdb4:      	blr	x2
   2bdb8:      	b	0x2b6bc <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x9c>
   2bdbc:      	cbz	x2, 0x2bdcc <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x7ac>
   2bdc0:      	mov	x1, x28
   2bdc4:      	bl	0x1d060 <$x+0x480>    ; memcmp@GLIBC_2.17
   2bdc8:      	cbnz	w0, 0x2bcf4 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x6d4>
   2bdcc:      	cmp	x28, x25
   2bdd0:      	b.eq	0x2bde4 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x7c4>
   2bdd4:      	ldr	x2, [sp, #112]
   2bdd8:      	mov	x0, x28
   2bddc:      	add	x1, x2, #1    ; 0xbe001 .data.rel.ro
   2bde0:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2bde4:      	ldr	x28, [x20]
   2bde8:      	add	x6, x28, #40    ; 0x83028 "ge callbacks"
   2bdec:      	ldr	x4, [x28, #40]
   2bdf0:      	b	0x2bd44 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x724>
   2bdf4:      	ldr	x23, [sp, #2208]
   2bdf8:      	ldr	x24, [sp, #2216]
   2bdfc:      	b	0x2b6bc <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x9c>
   2be00:      	bl	0x1cdc0 <$x+0x1e0>    ; rcutils_logging_initialize
   2be04:      	cbz	w0, 0x2b9a8 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x388>
   2be08:      	adrp	x20, 0xbe000 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0xa34>
   2be0c:      	mov	x2, #117
   2be10:      	mov	x1, #1
   2be14:      	adrp	x0, 0x84000 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x958>
   2be18:      	ldr	x20, [x20, #4048]
   2be1c:      	add	x0, x0, #640    ; 0x84280 "[rcutils|/src/Apex_Tools/native_ws/src/wujihand_driver/src/wujihand_driver_node.cpp:269] error initializing logging: "
   2be20:      	ldr	x3, [x20]
   2be24:      	str	x23, [sp, #2208]
   2be28:      	add	x23, sp, #96
   2be2c:      	str	x24, [sp, #2216]
   2be30:      	add	x24, sp, #1120
   2be34:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   2be38:      	mov	x8, x23
   2be3c:      	bl	0x1d1b0 <$x+0x5d0>    ; rcutils_get_error_string
   2be40:      	mov	x8, x24
   2be44:      	bl	0x1d1b0 <$x+0x5d0>    ; rcutils_get_error_string
   2be48:      	mov	x0, x24
   2be4c:      	bl	0x1cda0 <$x+0x1c0>    ; strlen@GLIBC_2.17
   2be50:      	mov	x2, x0
   2be54:      	ldr	x3, [x20]
   2be58:      	mov	x0, x23
   2be5c:      	mov	x1, #1
   2be60:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   2be64:      	ldr	x3, [x20]
   2be68:      	mov	x2, #1
   2be6c:      	mov	x1, x2
   2be70:      	adrp	x0, 0x84000 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x9b4>
   2be74:      	add	x0, x0, #992    ; 0x843e0 .rodata
   2be78:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   2be7c:      	bl	0x1d530 <$x+0x950>    ; rcutils_reset_error
   2be80:      	ldr	x23, [sp, #2208]
   2be84:      	ldr	x24, [sp, #2216]
   2be88:      	b	0x2b9a8 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x388>
   2be8c:      	ldp	x3, x2, [x1, #64]
   2be90:      	mov	x0, #0
   2be94:      	add	x1, sp, #1120
   2be98:      	sub	x2, x2, x3
   2be9c:      	asr	x2, x2, #3
   2bea0:      	cbz	x2, 0x2bda8 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x788>
   2bea4:      	nop
   2bea8:      	ldr	x4, [sp, #16]
   2beac:      	ldr	d0, [x3, x0, lsl #3]
   2beb0:      	str	d0, [x1, x0, lsl #3]
   2beb4:      	str	d0, [x4, x0, lsl #3]
   2beb8:      	add	x0, x0, #1    ; 0x84001 "Hand hardware"
   2bebc:      	cmp	x0, x2
   2bec0:      	ccmp	x0, #20, #4, lo
   2bec4:      	b.ne	0x2bea8 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x888>
   2bec8:      	b	0x2bda8 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x788>
   2becc:      	bl	0x1cdc0 <$x+0x1e0>    ; rcutils_logging_initialize
   2bed0:      	cbz	w0, 0x2b7f4 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x1d4>
   2bed4:      	adrp	x20, 0xbe000 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0xb00>
   2bed8:      	mov	x2, #117
   2bedc:      	mov	x1, #1
   2bee0:      	adrp	x0, 0x84000 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0xa24>
   2bee4:      	ldr	x20, [x20, #4048]
   2bee8:      	add	x0, x0, #1048    ; 0x84418 "[rcutils|/src/Apex_Tools/native_ws/src/wujihand_driver/src/wujihand_driver_node.cpp:275] error initializing logging: "
   2beec:      	ldr	x3, [x20]
   2bef0:      	str	x23, [sp, #2208]
   2bef4:      	add	x23, sp, #96
   2bef8:      	str	x24, [sp, #2216]
   2befc:      	add	x24, sp, #1120
   2bf00:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   2bf04:      	mov	x8, x23
   2bf08:      	bl	0x1d1b0 <$x+0x5d0>    ; rcutils_get_error_string
   2bf0c:      	mov	x8, x24
   2bf10:      	bl	0x1d1b0 <$x+0x5d0>    ; rcutils_get_error_string
   2bf14:      	mov	x0, x24
   2bf18:      	bl	0x1cda0 <$x+0x1c0>    ; strlen@GLIBC_2.17
   2bf1c:      	mov	x2, x0
   2bf20:      	ldr	x3, [x20]
   2bf24:      	mov	x0, x23
   2bf28:      	mov	x1, #1
   2bf2c:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   2bf30:      	ldr	x3, [x20]
   2bf34:      	mov	x2, #1
   2bf38:      	mov	x1, x2
   2bf3c:      	adrp	x0, 0x84000 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0xa80>
   2bf40:      	add	x0, x0, #992    ; 0x843e0 .rodata
   2bf44:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   2bf48:      	bl	0x1d530 <$x+0x950>    ; rcutils_reset_error
   2bf4c:      	ldr	x23, [sp, #2208]
   2bf50:      	ldr	x24, [sp, #2216]
   2bf54:      	b	0x2b7f4 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x1d4>
   2bf58:      	bl	0x1cdc0 <$x+0x1e0>    ; rcutils_logging_initialize
   2bf5c:      	cbz	w0, 0x2baf8 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x4d8>
   2bf60:      	adrp	x20, 0xbe000 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0xb8c>
   2bf64:      	mov	x2, #117
   2bf68:      	mov	x1, #1
   2bf6c:      	add	x24, sp, #96
   2bf70:      	ldr	x20, [x20, #4048]
   2bf74:      	adrp	x0, 0x84000 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0xab8>
   2bf78:      	add	x0, x0, #1312    ; 0x84520 "[rcutils|/src/Apex_Tools/native_ws/src/wujihand_driver/src/wujihand_driver_node.cpp:282] error initializing logging: "
   2bf7c:      	ldr	x3, [x20]
   2bf80:      	str	x25, [sp, #2224]
   2bf84:      	str	x26, [sp, #2232]
   2bf88:      	add	x25, sp, #1120
   2bf8c:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   2bf90:      	mov	x8, x24
   2bf94:      	bl	0x1d1b0 <$x+0x5d0>    ; rcutils_get_error_string
   2bf98:      	mov	x8, x25
   2bf9c:      	bl	0x1d1b0 <$x+0x5d0>    ; rcutils_get_error_string
   2bfa0:      	mov	x0, x25
   2bfa4:      	bl	0x1cda0 <$x+0x1c0>    ; strlen@GLIBC_2.17
   2bfa8:      	mov	x2, x0
   2bfac:      	ldr	x3, [x20]
   2bfb0:      	mov	x1, #1
   2bfb4:      	mov	x0, x24
   2bfb8:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   2bfbc:      	ldr	x3, [x20]
   2bfc0:      	mov	x2, #1
   2bfc4:      	mov	x1, x2
   2bfc8:      	adrp	x0, 0x84000 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0xb0c>
   2bfcc:      	add	x0, x0, #992    ; 0x843e0 .rodata
   2bfd0:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   2bfd4:      	bl	0x1d530 <$x+0x950>    ; rcutils_reset_error
   2bfd8:      	ldr	x25, [sp, #2224]
   2bfdc:      	ldr	x26, [sp, #2232]
   2bfe0:      	b	0x2baf8 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x4d8>
   2bfe4:      	str	x23, [sp, #2208]
   2bfe8:      	str	x24, [sp, #2216]
   2bfec:      	str	x25, [sp, #2224]
   2bff0:      	str	x26, [sp, #2232]
   2bff4:      	str	x27, [sp, #2240]
   2bff8:      	str	x28, [sp, #2248]
   2bffc:      	bl	0x1ce20 <$x+0x240>    ; __stack_chk_fail@GLIBC_2.17
   2c000:      	ldr	x1, [sp, #112]
   2c004:      	mov	x0, x28
   2c008:      	add	x22, x22, #1    ; 0xbe001 .data.rel.ro
   2c00c:      	add	x21, x21, #32    ; 0x84020 "ion failed"
   2c010:      	add	x1, x1, #1    ; 0x83001 "dMessage to non-rclcpp::SerializedMessage callbacks"
   2c014:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2c018:      	ldr	x28, [x20]
   2c01c:      	add	x6, x28, #40    ; 0x83028 "ge callbacks"
   2c020:      	ldr	x4, [x28, #40]
   2c024:      	cmp	x22, #20
   2c028:      	b.ne	0x2bd18 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x6f8>
   2c02c:      	b	0x2bd5c <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x73c>
   2c030:      	str	x23, [sp, #2208]
   2c034:      	str	x24, [sp, #2216]
   2c038:      	ldr	x1, [sp, #48]
   2c03c:      	str	x25, [sp, #2224]
   2c040:      	str	x26, [sp, #2232]
   2c044:      	mov	x19, x0
   2c048:      	str	x27, [sp, #2240]
   2c04c:      	str	x28, [sp, #2248]
   2c050:      	cbz	x1, 0x2c05c <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0xa3c>
   2c054:      	mov	x0, x1
   2c058:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2c05c:      	mov	x0, x19
   2c060:      	bl	0x1dbe0 <$x+0x1000>    ; _Unwind_Resume@GCC_3.0
   2c064:      	b	0x2c038 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0xa18>
   2c068:      	mov	x20, x0
   2c06c:      	mov	x0, x21
   2c070:      	bl	0x1d570 <$x+0x990>    ; rclcpp::Time::~Time()
   2c074:      	mov	x0, x20
   2c078:      	bl	0x1cf10 <$x+0x330>    ; __cxa_begin_catch@CXXABI_1.3
   2c07c:      	adrp	x3, 0xbe000 <wujihand_driver::WujiHandDriverNode::command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)+0x4>
   2c080:      	adrp	x0, 0x84000 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0xbc0>
   2c084:      	mov	x2, #76
   2c088:      	add	x0, x0, #1168    ; 0x84490 "[rclcpp|logging.hpp] RCLCPP_DEBUG_THROTTLE could not get current time stamp
"
   2c08c:      	ldr	x3, [x3, #4048]
   2c090:      	mov	x1, #1
   2c094:      	ldr	x3, [x3]
   2c098:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   2c09c:      	bl	0x1da80 <$x+0xea0>    ; __cxa_end_catch@CXXABI_1.3
   2c0a0:      	adrp	x20, 0xbf000 <wujihand_driver::WujiHandDriverNode::command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)+0x2c>
   2c0a4:      	add	x0, x20, #664    ; 0xbf298 .data
   2c0a8:      	mov	w1, #40
   2c0ac:      	add	x0, x0, #408    ; 0x84198 "ack"
   2c0b0:      	adrp	x5, 0x84000 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0xbf0>
   2c0b4:      	adrp	x4, 0x84000 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0xbf4>
   2c0b8:      	add	x5, x5, #840    ; 0x84348 "/src/Apex_Tools/native_ws/src/wujihand_driver/src/wujihand_driver_node.cpp"
   2c0bc:      	add	x4, x4, #920    ; 0x84398 "process_joint_command"
   2c0c0:      	adrp	x3, 0x84000 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0xc00>
   2c0c4:      	adrp	x2, 0x85000 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0xc08>
   2c0c8:      	add	x3, x3, #944    ; 0x843b0 "%s() at %s:%d getting current steady time failed
"
   2c0cc:      	add	x2, x2, #448    ; 0x851c0 .rodata
   2c0d0:      	mov	w6, #282
   2c0d4:      	bl	0x1d550 <$x+0x970>    ; rcutils_log
   2c0d8:      	mov	x23, #0
   2c0dc:      	adrp	x1, 0xbf000 <wujihand_driver::WujiHandDriverNode::command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)+0x68>
   2c0e0:      	b	0x2bb74 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x554>
   2c0e4:      	b	0x2c078 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0xa58>
   2c0e8:      	mov	x19, x0
   2c0ec:      	str	x25, [sp, #2224]
   2c0f0:      	str	x26, [sp, #2232]
   2c0f4:      	str	x27, [sp, #2240]
   2c0f8:      	str	x28, [sp, #2248]
   2c0fc:      	bl	0x1da80 <$x+0xea0>    ; __cxa_end_catch@CXXABI_1.3
   2c100:      	mov	x0, x19
   2c104:      	bl	0x1dbe0 <$x+0x1000>    ; _Unwind_Resume@GCC_3.0
   2c108:      	ldr	x2, [sp, #96]
   2c10c:      	mov	x19, x0
   2c110:      	cmp	x2, x25
   2c114:      	b.eq	0x2c128 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0xb08>
   2c118:      	ldr	x1, [sp, #112]
   2c11c:      	mov	x0, x2
   2c120:      	add	x1, x1, #1    ; 0xbf001 .data
   2c124:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2c128:      	ldr	x0, [sp, #64]
   2c12c:      	add	x1, sp, #80
   2c130:      	cmp	x0, x1
   2c134:      	b.eq	0x2c05c <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0xa3c>
   2c138:      	ldr	x1, [sp, #80]
   2c13c:      	add	x1, x1, #1    ; 0xbf001 .data
   2c140:      	bl	0x1d540 <$x+0x960>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   2c144:      	b	0x2c05c <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0xa3c>
   2c148:      	mov	x19, x0
   2c14c:      	b	0x2c128 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0xb08>
   2c150:      	mov	x20, x0
   2c154:      	mov	x0, x21
   2c158:      	bl	0x1d570 <$x+0x990>    ; rclcpp::Time::~Time()
   2c15c:      	mov	x0, x20
   2c160:      	bl	0x1cf10 <$x+0x330>    ; __cxa_begin_catch@CXXABI_1.3
   2c164:      	adrp	x3, 0xbe000 <wujihand_driver::WujiHandDriverNode::command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)+0xec>
   2c168:      	adrp	x0, 0x84000 <wujihand_driver::WujiHandDriverNode::command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)+0x8>
   2c16c:      	mov	x2, #75
   2c170:      	add	x0, x0, #760    ; 0x842f8 "[rclcpp|logging.hpp] RCLCPP_WARN_THROTTLE could not get current time stamp
"
   2c174:      	ldr	x3, [x3, #4048]
   2c178:      	mov	x1, #1
   2c17c:      	ldr	x3, [x3]
   2c180:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   2c184:      	bl	0x1da80 <$x+0xea0>    ; __cxa_end_catch@CXXABI_1.3
   2c188:      	adrp	x20, 0xbf000 <wujihand_driver::WujiHandDriverNode::command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)+0x114>
   2c18c:      	add	x0, x20, #664    ; 0xbf298 .data
   2c190:      	mov	w1, #40
   2c194:      	add	x0, x0, #360    ; 0x84168 "Hz)"
   2c198:      	adrp	x5, 0x84000 <wujihand_driver::WujiHandDriverNode::command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)+0x38>
   2c19c:      	adrp	x4, 0x84000 <wujihand_driver::WujiHandDriverNode::command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)+0x3c>
   2c1a0:      	add	x5, x5, #840    ; 0x84348 "/src/Apex_Tools/native_ws/src/wujihand_driver/src/wujihand_driver_node.cpp"
   2c1a4:      	add	x4, x4, #920    ; 0x84398 "process_joint_command"
   2c1a8:      	adrp	x3, 0x84000 <wujihand_driver::WujiHandDriverNode::command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)+0x48>
   2c1ac:      	adrp	x2, 0x85000 <wujihand_driver::WujiHandDriverNode::command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)+0x50>
   2c1b0:      	add	x3, x3, #944    ; 0x843b0 "%s() at %s:%d getting current steady time failed
"
   2c1b4:      	add	x2, x2, #448    ; 0x851c0 .rodata
   2c1b8:      	mov	w6, #269
   2c1bc:      	bl	0x1d550 <$x+0x970>    ; rcutils_log
   2c1c0:      	mov	x22, #0
   2c1c4:      	adrp	x1, 0xbf000 <wujihand_driver::WujiHandDriverNode::command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)+0x150>
   2c1c8:      	b	0x2ba24 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x404>
   2c1cc:      	b	0x2c160 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0xb40>
   2c1d0:      	b	0x2c030 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0xa10>
   2c1d4:      	b	0x2c038 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0xa18>
   2c1d8:      	b	0x2c030 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0xa10>
   2c1dc:      	b	0x2c030 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0xa10>
   2c1e0:      	b	0x2c030 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0xa10>
   2c1e4:      	mov	x20, x0
   2c1e8:      	mov	x0, x21
   2c1ec:      	bl	0x1d570 <$x+0x990>    ; rclcpp::Time::~Time()
   2c1f0:      	mov	x0, x20
   2c1f4:      	bl	0x1cf10 <$x+0x330>    ; __cxa_begin_catch@CXXABI_1.3
   2c1f8:      	adrp	x3, 0xbe000 <wujihand_driver::WujiHandDriverNode::playback_command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)>
   2c1fc:      	adrp	x0, 0x84000 <wujihand_driver::WujiHandDriverNode::command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)+0x9c>
   2c200:      	mov	x2, #76
   2c204:      	add	x0, x0, #1168    ; 0x84490 "[rclcpp|logging.hpp] RCLCPP_DEBUG_THROTTLE could not get current time stamp
"
   2c208:      	ldr	x3, [x3, #4048]
   2c20c:      	mov	x1, #1
   2c210:      	ldr	x3, [x3]
   2c214:      	bl	0x1dbd0 <$x+0xff0>    ; fwrite@GLIBC_2.17
   2c218:      	bl	0x1da80 <$x+0xea0>    ; __cxa_end_catch@CXXABI_1.3
   2c21c:      	adrp	x20, 0xbf000 <wujihand_driver::WujiHandDriverNode::playback_command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)+0x28>
   2c220:      	add	x0, x20, #664    ; 0xbf298 .data
   2c224:      	mov	w1, #40
   2c228:      	add	x0, x0, #384    ; 0x84180 "int command during playback"
   2c22c:      	adrp	x5, 0x84000 <wujihand_driver::WujiHandDriverNode::command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)+0xcc>
   2c230:      	adrp	x4, 0x84000 <wujihand_driver::WujiHandDriverNode::command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)+0xd0>
   2c234:      	add	x5, x5, #840    ; 0x84348 "/src/Apex_Tools/native_ws/src/wujihand_driver/src/wujihand_driver_node.cpp"
   2c238:      	add	x4, x4, #920    ; 0x84398 "process_joint_command"
   2c23c:      	adrp	x3, 0x84000 <wujihand_driver::WujiHandDriverNode::command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)+0xdc>
   2c240:      	adrp	x2, 0x85000 <wujihand_driver::WujiHandDriverNode::command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)+0xe4>
   2c244:      	add	x3, x3, #944    ; 0x843b0 "%s() at %s:%d getting current steady time failed
"
   2c248:      	add	x2, x2, #448    ; 0x851c0 .rodata
   2c24c:      	mov	w6, #275
   2c250:      	bl	0x1d550 <$x+0x970>    ; rcutils_log
   2c254:      	mov	x22, #0
   2c258:      	adrp	x1, 0xbf000 <wujihand_driver::WujiHandDriverNode::playback_command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)+0x64>
   2c25c:      	b	0x2b870 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0x250>
   2c260:      	b	0x2c1f4 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0xbd4>
   2c264:      	b	0x2c030 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)+0xa10>
   2c268:      	mov	x19, x0
   2c26c:      	str	x23, [sp, #2208]
   2c270:      	str	x24, [sp, #2216]
   2c274:      	str	x25, [sp, #2224]
   2c278:      	str	x26, [sp, #2232]
   2c27c:      	str	x27, [sp, #2240]
   2c280:      	str	x28, [sp, #2248]
   2c284:      	bl	0x1da80 <$x+0xea0>    ; __cxa_end_catch@CXXABI_1.3
   2c288:      	mov	x0, x19
   2c28c:      	bl	0x1dbe0 <$x+0x1000>    ; _Unwind_Resume@GCC_3.0
   2c290:      	mov	x19, x0
   2c294:      	str	x23, [sp, #2208]
   2c298:      	str	x24, [sp, #2216]
   2c29c:      	str	x25, [sp, #2224]
   2c2a0:      	str	x26, [sp, #2232]
   2c2a4:      	str	x27, [sp, #2240]
   2c2a8:      	str	x28, [sp, #2248]
   2c2ac:      	bl	0x1da80 <$x+0xea0>    ; __cxa_end_catch@CXXABI_1.3
   2c2b0:      	mov	x0, x19
   2c2b4:      	bl	0x1dbe0 <$x+0x1000>    ; _Unwind_Resume@GCC_3.0
   2c2b8:      	nop
   2c2bc:      	nop

000000000002c2c0 <wujihand_driver::WujiHandDriverNode::command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)>:
   2c2c0:      	sub	sp, sp, #64
