   21910:      	sub	sp, sp, #192
   21914:      	mov	x2, x1
   21918:      	adrp	x3, 0xbe000 <wujihand_driver::WujiHandDriverNode::start_home(unsigned long)+0x1dc>
   2191c:      	mov	x1, sp
   21920:      	stp	x29, x30, [sp, #176]
   21924:      	add	x29, sp, #176
   21928:      	ldr	x0, [x0, #904]
   2192c:      	ldr	x3, [x3, #3856]
   21930:      	ldr	x4, [x0]
   21934:      	ldp	q17, q16, [x2]
   21938:      	ldr	x4, [x4, #32]
   2193c:      	ldp	q7, q6, [x2, #32]
   21940:      	ldp	q5, q4, [x2, #64]
   21944:      	ldp	q3, q2, [x2, #96]
   21948:      	ldp	q1, q0, [x2, #128]
   2194c:      	ldr	x2, [x3]
   21950:      	str	x2, [sp, #168]
   21954:      	mov	x2, #0
   21958:      	stp	q17, q16, [sp]
   2195c:      	stp	q7, q6, [sp, #32]
   21960:      	stp	q5, q4, [sp, #64]
   21964:      	stp	q3, q2, [sp, #96]
   21968:      	stp	q1, q0, [sp, #128]
   2196c:      	blr	x4
   21970:      	adrp	x0, 0xbe000 <wujihand_driver::WujiHandDriverNode::start_home(unsigned long)+0x234>
   21974:      	ldr	x0, [x0, #3856]
   21978:      	ldr	x2, [sp, #168]
   2197c:      	ldr	x1, [x0]
   21980:      	subs	x2, x2, x1
   21984:      	mov	x1, #0
   21988:      	b.ne	0x21998 <wujihand_driver::WujiHandDriverNode::send_target_positions(std::array<double, 20ul> const&)+0x88>
   2198c:      	ldp	x29, x30, [sp, #176]
   21990:      	add	sp, sp, #192
   21994:      	ret
   21998:      	bl	0x1ce20 <$x+0x240>    ; __stack_chk_fail@GLIBC_2.17
   2199c:      	nop

00000000000219a0 <wujihand_driver::WujiHandDriverNode::to_flat_index(unsigned long, unsigned long)>:
   219a0:      	add	x0, x1, x0, lsl #2
   219a4:      	ret
   219a8:      	nop
   219ac:      	nop

00000000000219b0 <wujihand_driver::WujiHandDriverNode::start_home(unsigned long)>:
   219b0:      	stp	x29, x30, [sp, #-64]!
