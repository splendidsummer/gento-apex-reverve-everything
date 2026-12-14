
root/opt/kernelmind/apex_tool/install/lib/dm_gripper_py/dm_motor_test:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000030480 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), DmGripperNode::DmGripperNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)>:
   30480:	sub    sp, sp, #112
   30484:	adrp   x3, 0x78000
   30488:	movi   v0.4s, #0
   3048c:	stp    x29, x30, [sp, #32]
   30490:	add    x29, sp, #32
   30494:	ldr    x3, [x3, #3864]	// GOT 0x78f18 -> __stack_chk_guard
   30498:	stp    x19, x20, [sp, #48]
   3049c:	stp    x21, x22, [sp, #64]
   304a0:	stp    x23, x24, [sp, #80]
   304a4:	ldr    x23, [x1, #8]
   304a8:	str    x25, [sp, #96]
   304ac:	ldr    x4, [x3]
   304b0:	str    x4, [sp, #24]
   304b4:	mov    x4, #0
   304b8:	str    q0, [x1]
   304bc:	mov    w1, #-3
   304c0:	ldp    x20, x24, [x2]
   304c4:	str    q0, [x2]
   304c8:	ldr    x22, [x0]
   304cc:	add    x25, x22, #896
   304d0:	mov    x0, x25
   304d4:	bl     0x4fa74 <dm_channel_send_command>
   304d8:	add    x22, x22, #924
   304dc:	mov    w21, w0
   304e0:	mov    w1, #-3
   304e4:	mov    x0, x22
   304e8:	bl     0x4fa74 <dm_channel_send_command>
   304ec:	adrp   x1, 0x57000
   304f0:	mov    x19, sp
   304f4:	orr    w21, w21, w0
   304f8:	ldr    q0, [x1, #2384]	// 0x57950 q 000000000000000000e1f50500000000 (d 0.0 4.94065646e-316) (f 0 0 2.31223e-35 0)
   304fc:	str    q0, [sp]
   30500:	b      0x30514 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), DmGripperNode::DmGripperNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x94>
   30504:	bl     0x15310 <__errno_location@plt>
   30508:	ldr    w0, [x0]
   3050c:	cmp    w0, #4
   30510:	b.ne   0x30528 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), DmGripperNode::DmGripperNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0xa8>
   30514:	mov    x1, x19
   30518:	mov    x0, x19
   3051c:	bl     0x14fa0 <nanosleep@plt>
   30520:	cmn    w0, #1
   30524:	b.eq   0x30504 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), DmGripperNode::DmGripperNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x84>
   30528:	mov    x0, x25
   3052c:	mov    w1, #-4
   30530:	bl     0x4fa74 <dm_channel_send_command>
   30534:	adrp   x1, 0x57000
   30538:	mov    w25, w0
   3053c:	ldr    q0, [x1, #2384]	// 0x57950 q 000000000000000000e1f50500000000 (d 0.0 4.94065646e-316) (f 0 0 2.31223e-35 0)
   30540:	str    q0, [sp]
   30544:	b      0x30558 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), DmGripperNode::DmGripperNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0xd8>
   30548:	bl     0x15310 <__errno_location@plt>
   3054c:	ldr    w1, [x0]
   30550:	cmp    w1, #4
   30554:	b.ne   0x3056c <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), DmGripperNode::DmGripperNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0xec>
   30558:	mov    x1, x19
   3055c:	mov    x0, x19
   30560:	bl     0x14fa0 <nanosleep@plt>
   30564:	cmn    w0, #1
   30568:	b.eq   0x30548 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), DmGripperNode::DmGripperNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0xc8>
   3056c:	mov    x0, x22
   30570:	mov    w1, #-4
   30574:	bl     0x4fa74 <dm_channel_send_command>
   30578:	orr    w25, w25, w0
   3057c:	orr    w25, w25, w21
   30580:	cbz    w25, 0x30620 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), DmGripperNode::DmGripperNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x1a0>
   30584:	adrp   x19, 0x50000
   30588:	add    x19, x19, #2896	// 0x50b50 "Gripper motor reset failed."
   3058c:	mov    w1, #0
   30590:	strb   w1, [x20], #8
   30594:	mov    x0, x19
   30598:	bl     0x14af0 <strlen@plt>
   3059c:	mov    x4, x0
   305a0:	ldr    x2, [x20, #8]
   305a4:	mov    x3, x19
   305a8:	mov    x0, x20
   305ac:	mov    x1, #0
   305b0:	bl     0x15540 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_replace(unsigned long, unsigned long, char const*, unsigned long)@plt>
   305b4:	cbz    x24, 0x305c0 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), DmGripperNode::DmGripperNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x140>
   305b8:	mov    x0, x24
   305bc:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   305c0:	adrp   x0, 0x78000
   305c4:	ldr    x0, [x0, #3864]	// GOT 0x78f18 -> __stack_chk_guard
   305c8:	ldr    x2, [sp, #24]
   305cc:	ldr    x1, [x0]
   305d0:	subs   x2, x2, x1
   305d4:	mov    x1, #0
   305d8:	cbz    x23, 0x30600 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), DmGripperNode::DmGripperNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x180>
   305dc:	b.ne   0x30630 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), DmGripperNode::DmGripperNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x1b0>
   305e0:	mov    x0, x23
   305e4:	ldp    x29, x30, [sp, #32]
   305e8:	ldp    x19, x20, [sp, #48]
   305ec:	ldp    x21, x22, [sp, #64]
   305f0:	ldp    x23, x24, [sp, #80]
   305f4:	ldr    x25, [sp, #96]
   305f8:	add    sp, sp, #112
   305fc:	b      0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   30600:	b.ne   0x30630 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), DmGripperNode::DmGripperNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x1b0>
   30604:	ldp    x29, x30, [sp, #32]
   30608:	ldp    x19, x20, [sp, #48]
   3060c:	ldp    x21, x22, [sp, #64]
   30610:	ldp    x23, x24, [sp, #80]
   30614:	ldr    x25, [sp, #96]
   30618:	add    sp, sp, #112
   3061c:	ret    
   30620:	adrp   x19, 0x50000
   30624:	mov    w1, #1
   30628:	add    x19, x19, #2864	// 0x50b30 "Gripper motors have been reset."
   3062c:	b      0x30590 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), DmGripperNode::DmGripperNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x110>
   30630:	bl     0x14b50 <__stack_chk_fail@plt>
   30634:	mov    x19, x0
   30638:	cbz    x24, 0x30644 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), DmGripperNode::DmGripperNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x1c4>
   3063c:	mov    x0, x24
   30640:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   30644:	cbz    x23, 0x30650 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), DmGripperNode::DmGripperNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x1d0>
   30648:	mov    x0, x23
   3064c:	bl     0x2a750 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   30650:	mov    x0, x19
   30654:	bl     0x15710 <_Unwind_Resume@plt>
