   2c2c0:      	sub	sp, sp, #64
   2c2c4:      	adrp	x2, 0xbe000 <wujihand_driver::WujiHandDriverNode::playback_command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)+0xcc>
   2c2c8:      	stp	x29, x30, [sp, #32]
   2c2cc:      	add	x29, sp, #32
   2c2d0:      	ldr	x2, [x2, #3856]
   2c2d4:      	stp	x19, x20, [sp, #48]
   2c2d8:      	mov	x19, x0
   2c2dc:      	ldr	q0, [x1]
   2c2e0:      	ldr	x0, [x2]
   2c2e4:      	str	x0, [sp, #24]
   2c2e8:      	mov	x0, #0
   2c2ec:      	mov	x1, v0.d[1]
   2c2f0:      	str	q0, [sp]
   2c2f4:      	cbz	x1, 0x2c314 <wujihand_driver::WujiHandDriverNode::command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)+0x54>
   2c2f8:      	adrp	x0, 0xbe000 <wujihand_driver::WujiHandDriverNode::playback_command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)+0x100>
   2c2fc:      	ldr	x0, [x0, #3960]
   2c300:      	ldrb	w0, [x0]
   2c304:      	cbz	w0, 0x2c37c <wujihand_driver::WujiHandDriverNode::command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)+0xbc>
   2c308:      	ldr	w0, [x1, #8]
   2c30c:      	add	w0, w0, #1
   2c310:      	str	w0, [x1, #8]
   2c314:      	mov	x0, x19
   2c318:      	mov	x1, sp
   2c31c:      	mov	w2, #0
   2c320:      	bl	0x2b620 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)>
   2c324:      	ldr	x19, [sp, #8]
   2c328:      	cbz	x19, 0x2c350 <wujihand_driver::WujiHandDriverNode::command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)+0x90>
   2c32c:      	adrp	x20, 0xbe000 <wujihand_driver::WujiHandDriverNode::playback_command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)+0x134>
   2c330:      	ldr	x0, [x20, #3960]
   2c334:      	ldrb	w0, [x0]
   2c338:      	cbz	w0, 0x2c3f8 <wujihand_driver::WujiHandDriverNode::command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)+0x138>
   2c33c:      	ldr	w0, [x19, #8]
   2c340:      	sub	w1, w0, #1
   2c344:      	str	w1, [x19, #8]
   2c348:      	cmp	w0, #1
   2c34c:      	b.eq	0x2c38c <wujihand_driver::WujiHandDriverNode::command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)+0xcc>
   2c350:      	adrp	x0, 0xbe000 <wujihand_driver::WujiHandDriverNode::playback_command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)+0x158>
   2c354:      	ldr	x0, [x0, #3856]
   2c358:      	ldr	x2, [sp, #24]
   2c35c:      	ldr	x1, [x0]
   2c360:      	subs	x2, x2, x1
   2c364:      	mov	x1, #0
   2c368:      	b.ne	0x2c418 <wujihand_driver::WujiHandDriverNode::command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)+0x158>
   2c36c:      	ldp	x29, x30, [sp, #32]
   2c370:      	ldp	x19, x20, [sp, #48]
   2c374:      	add	sp, sp, #64
   2c378:      	ret
   2c37c:      	add	x1, x1, #8    ; 0xbf008 .data
   2c380:      	mov	w0, #1
   2c384:      	bl	0x82e00 <__aarch64_ldadd4_acq_rel>
   2c388:      	b	0x2c314 <wujihand_driver::WujiHandDriverNode::command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)+0x54>
   2c38c:      	ldr	x1, [x19]
   2c390:      	mov	x0, x19
   2c394:      	ldr	x1, [x1, #16]
   2c398:      	blr	x1
   2c39c:      	ldr	x20, [x20, #3960]
   2c3a0:      	ldrb	w0, [x20]
   2c3a4:      	cbz	w0, 0x2c408 <wujihand_driver::WujiHandDriverNode::command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)+0x148>
   2c3a8:      	ldr	w0, [x19, #12]
   2c3ac:      	sub	w1, w0, #1
   2c3b0:      	str	w1, [x19, #12]
   2c3b4:      	cmp	w0, #1
   2c3b8:      	b.ne	0x2c350 <wujihand_driver::WujiHandDriverNode::command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)+0x90>
   2c3bc:      	adrp	x0, 0xbe000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x44>
   2c3c0:      	ldr	x0, [x0, #3856]
   2c3c4:      	ldr	x2, [sp, #24]
   2c3c8:      	ldr	x1, [x0]
   2c3cc:      	subs	x2, x2, x1
   2c3d0:      	mov	x1, #0
   2c3d4:      	b.ne	0x2c418 <wujihand_driver::WujiHandDriverNode::command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)+0x158>
   2c3d8:      	ldr	x1, [x19]
   2c3dc:      	mov	x0, x19
   2c3e0:      	ldp	x29, x30, [sp, #32]
   2c3e4:      	ldp	x19, x20, [sp, #48]
   2c3e8:      	ldr	x1, [x1, #24]
   2c3ec:      	add	sp, sp, #64
   2c3f0:      	mov	x16, x1
   2c3f4:      	br	x16
   2c3f8:      	add	x1, x19, #8    ; 0x84008 "rdware"
   2c3fc:      	mov	w0, #-1
   2c400:      	bl	0x82e00 <__aarch64_ldadd4_acq_rel>
   2c404:      	b	0x2c348 <wujihand_driver::WujiHandDriverNode::command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)+0x88>
   2c408:      	add	x1, x19, #12    ; 0x8400c "re"
   2c40c:      	mov	w0, #-1
   2c410:      	bl	0x82e00 <__aarch64_ldadd4_acq_rel>
   2c414:      	b	0x2c3b4 <wujihand_driver::WujiHandDriverNode::command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)+0xf4>
   2c418:      	bl	0x1ce20 <$x+0x240>    ; __stack_chk_fail@GLIBC_2.17
   2c41c:      	ldr	x1, [sp, #8]
   2c420:      	mov	x19, x0
   2c424:      	cbz	x1, 0x2c430 <wujihand_driver::WujiHandDriverNode::command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)+0x170>
   2c428:      	mov	x0, x1
   2c42c:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2c430:      	mov	x0, x19
   2c434:      	bl	0x1dbe0 <$x+0x1000>    ; _Unwind_Resume@GCC_3.0
   2c438:      	nop
   2c43c:      	nop

000000000002c440 <wujihand_driver::WujiHandDriverNode::playback_command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)>:
   2c440:      	sub	sp, sp, #64
   2c444:      	adrp	x2, 0xbe000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0xcc>
   2c448:      	stp	x29, x30, [sp, #32]
   2c44c:      	add	x29, sp, #32
   2c450:      	ldr	x2, [x2, #3856]
   2c454:      	stp	x19, x20, [sp, #48]
   2c458:      	mov	x19, x0
   2c45c:      	ldr	q0, [x1]
   2c460:      	ldr	x0, [x2]
   2c464:      	str	x0, [sp, #24]
   2c468:      	mov	x0, #0
   2c46c:      	mov	x1, v0.d[1]
   2c470:      	str	q0, [sp]
   2c474:      	cbz	x1, 0x2c494 <wujihand_driver::WujiHandDriverNode::playback_command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)+0x54>
   2c478:      	adrp	x0, 0xbe000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x100>
   2c47c:      	ldr	x0, [x0, #3960]
   2c480:      	ldrb	w0, [x0]
   2c484:      	cbz	w0, 0x2c4fc <wujihand_driver::WujiHandDriverNode::playback_command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)+0xbc>
   2c488:      	ldr	w0, [x1, #8]
   2c48c:      	add	w0, w0, #1
   2c490:      	str	w0, [x1, #8]
   2c494:      	mov	x0, x19
   2c498:      	mov	x1, sp
   2c49c:      	mov	w2, #1
   2c4a0:      	bl	0x2b620 <wujihand_driver::WujiHandDriverNode::process_joint_command(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >, bool)>
   2c4a4:      	ldr	x19, [sp, #8]
   2c4a8:      	cbz	x19, 0x2c4d0 <wujihand_driver::WujiHandDriverNode::playback_command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)+0x90>
   2c4ac:      	adrp	x20, 0xbe000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x134>
   2c4b0:      	ldr	x0, [x20, #3960]
   2c4b4:      	ldrb	w0, [x0]
   2c4b8:      	cbz	w0, 0x2c578 <wujihand_driver::WujiHandDriverNode::playback_command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)+0x138>
   2c4bc:      	ldr	w0, [x19, #8]
   2c4c0:      	sub	w1, w0, #1
   2c4c4:      	str	w1, [x19, #8]
   2c4c8:      	cmp	w0, #1
   2c4cc:      	b.eq	0x2c50c <wujihand_driver::WujiHandDriverNode::playback_command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)+0xcc>
   2c4d0:      	adrp	x0, 0xbe000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x158>
   2c4d4:      	ldr	x0, [x0, #3856]
   2c4d8:      	ldr	x2, [sp, #24]
   2c4dc:      	ldr	x1, [x0]
   2c4e0:      	subs	x2, x2, x1
   2c4e4:      	mov	x1, #0
   2c4e8:      	b.ne	0x2c598 <wujihand_driver::WujiHandDriverNode::playback_command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)+0x158>
   2c4ec:      	ldp	x29, x30, [sp, #32]
   2c4f0:      	ldp	x19, x20, [sp, #48]
   2c4f4:      	add	sp, sp, #64
   2c4f8:      	ret
   2c4fc:      	add	x1, x1, #8    ; 0xbf008 .data
   2c500:      	mov	w0, #1
   2c504:      	bl	0x82e00 <__aarch64_ldadd4_acq_rel>
   2c508:      	b	0x2c494 <wujihand_driver::WujiHandDriverNode::playback_command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)+0x54>
   2c50c:      	ldr	x1, [x19]
   2c510:      	mov	x0, x19
   2c514:      	ldr	x1, [x1, #16]
   2c518:      	blr	x1
   2c51c:      	ldr	x20, [x20, #3960]
   2c520:      	ldrb	w0, [x20]
   2c524:      	cbz	w0, 0x2c588 <wujihand_driver::WujiHandDriverNode::playback_command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)+0x148>
   2c528:      	ldr	w0, [x19, #12]
   2c52c:      	sub	w1, w0, #1
   2c530:      	str	w1, [x19, #12]
   2c534:      	cmp	w0, #1
   2c538:      	b.ne	0x2c4d0 <wujihand_driver::WujiHandDriverNode::playback_command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)+0x90>
   2c53c:      	adrp	x0, 0xbe000 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const+0x1c4>
   2c540:      	ldr	x0, [x0, #3856]
   2c544:      	ldr	x2, [sp, #24]
   2c548:      	ldr	x1, [x0]
   2c54c:      	subs	x2, x2, x1
   2c550:      	mov	x1, #0
   2c554:      	b.ne	0x2c598 <wujihand_driver::WujiHandDriverNode::playback_command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)+0x158>
   2c558:      	ldr	x1, [x19]
   2c55c:      	mov	x0, x19
   2c560:      	ldp	x29, x30, [sp, #32]
   2c564:      	ldp	x19, x20, [sp, #48]
   2c568:      	ldr	x1, [x1, #24]
   2c56c:      	add	sp, sp, #64
   2c570:      	mov	x16, x1
   2c574:      	br	x16
   2c578:      	add	x1, x19, #8    ; 0x84008 "rdware"
   2c57c:      	mov	w0, #-1
   2c580:      	bl	0x82e00 <__aarch64_ldadd4_acq_rel>
   2c584:      	b	0x2c4c8 <wujihand_driver::WujiHandDriverNode::playback_command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)+0x88>
   2c588:      	add	x1, x19, #12    ; 0x8400c "re"
   2c58c:      	mov	w0, #-1
   2c590:      	bl	0x82e00 <__aarch64_ldadd4_acq_rel>
   2c594:      	b	0x2c534 <wujihand_driver::WujiHandDriverNode::playback_command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)+0xf4>
   2c598:      	bl	0x1ce20 <$x+0x240>    ; __stack_chk_fail@GLIBC_2.17
   2c59c:      	ldr	x1, [sp, #8]
   2c5a0:      	mov	x19, x0
   2c5a4:      	cbz	x1, 0x2c5b0 <wujihand_driver::WujiHandDriverNode::playback_command_callback(std::shared_ptr<sensor_msgs::msg::JointState_<std::allocator<void> > >)+0x170>
   2c5a8:      	mov	x0, x1
   2c5ac:      	bl	0x462d0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   2c5b0:      	mov	x0, x19
   2c5b4:      	bl	0x1dbe0 <$x+0x1000>    ; _Unwind_Resume@GCC_3.0
   2c5b8:      	nop
   2c5bc:      	nop

000000000002c5c0 <wujihand_driver::WujiHandDriverNode::publish_diagnostics()::'lambda'()::operator()() const>:
   2c5c0:      	stp	x29, x30, [sp, #-96]!
