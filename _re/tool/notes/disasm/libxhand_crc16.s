
libxhand_control.so:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000032ef0 <crc16(unsigned char const*, int)>:
   32ef0:      	mov	x2, x0
   32ef4:      	cmp	w1, #0
   32ef8:      	b.le	0x32f30 <crc16(unsigned char const*, int)+0x40>
   32efc:      	adrp	x5, 0x83000 <std::_Rb_tree<int, std::pair<int const, int>, std::_Select1st<std::pair<int const, int> >, std::less<int>, std::allocator<std::pair<int const, int> > >::_M_erase(std::_Rb_tree_node<std::pair<int const, int> >*) (.isra.0)+0x100>
   32f00:      	add	x5, x5, #2416    ; 0x83970 .rodata
   32f04:      	add	x4, x0, w1, sxtw
   32f08:      	mov	w0, #0
   32f0c:      	nop
   32f10:      	ldrb	w3, [x2], #1
   32f14:      	ubfiz	w1, w0, #8, #8
   32f18:      	eor	w0, w3, w0, lsr #8
   32f1c:      	ldrh	w0, [x5, w0, sxtw #1]
   32f20:      	eor	w0, w0, w1
   32f24:      	cmp	x2, x4
   32f28:      	b.ne	0x32f10 <crc16(unsigned char const*, int)+0x20>
   32f2c:      	ret
   32f30:      	mov	w0, #0
   32f34:      	ret
   32f38:      	nop
   32f3c:      	nop

0000000000032f40 <std::_Rb_tree<int, std::pair<int const, int>, std::_Select1st<std::pair<int const, int> >, std::less<int>, std::allocator<std::pair<int const, int> > >::_M_erase(std::_Rb_tree_node<std::pair<int const, int> >*) (.isra.0)>:
   32f40:      	cbz	x0, 0x33098 <std::_Rb_tree<int, std::pair<int const, int>, std::_Select1st<std::pair<int const, int> >, std::less<int>, std::allocator<std::pair<int const, int> > >::_M_erase(std::_Rb_tree_node<std::pair<int const, int> >*) (.isra.0)+0x158>
   32f44:      	stp	x29, x30, [sp, #-96]!
   32f48:      	mov	x29, sp
   32f4c:      	stp	x23, x24, [sp, #48]
   32f50:      	mov	x23, x0
   32f54:      	stp	x19, x20, [sp, #16]
   32f58:      	ldr	x24, [x23, #24]
   32f5c:      	cbz	x24, 0x33070 <std::_Rb_tree<int, std::pair<int const, int>, std::_Select1st<std::pair<int const, int> >, std::less<int>, std::allocator<std::pair<int const, int> > >::_M_erase(std::_Rb_tree_node<std::pair<int const, int> >*) (.isra.0)+0x130>
   32f60:      	stp	x25, x26, [sp, #64]
   32f64:      	ldr	x25, [x24, #24]
   32f68:      	cbz	x25, 0x33054 <std::_Rb_tree<int, std::pair<int const, int>, std::_Select1st<std::pair<int const, int> >, std::less<int>, std::allocator<std::pair<int const, int> > >::_M_erase(std::_Rb_tree_node<std::pair<int const, int> >*) (.isra.0)+0x114>
   32f6c:      	ldr	x26, [x25, #24]
   32f70:      	cbz	x26, 0x3303c <std::_Rb_tree<int, std::pair<int const, int>, std::_Select1st<std::pair<int const, int> >, std::less<int>, std::allocator<std::pair<int const, int> > >::_M_erase(std::_Rb_tree_node<std::pair<int const, int> >*) (.isra.0)+0xfc>
   32f74:      	ldr	x19, [x26, #24]
   32f78:      	cbz	x19, 0x3300c <std::_Rb_tree<int, std::pair<int const, int>, std::_Select1st<std::pair<int const, int> >, std::less<int>, std::allocator<std::pair<int const, int> > >::_M_erase(std::_Rb_tree_node<std::pair<int const, int> >*) (.isra.0)+0xcc>
   32f7c:      	ldr	x20, [x19, #24]
