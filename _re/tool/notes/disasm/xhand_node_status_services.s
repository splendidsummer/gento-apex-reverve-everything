
xhand_node:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000047830 <XhandNode::publish_status()>:
   47830:      	stp	x29, x30, [sp, #-96]!
   47834:      	mov	x29, sp
   47838:      	stp	x19, x20, [sp, #16]
   4783c:      	stp	x21, x22, [sp, #32]
   47840:      	stp	x23, x24, [sp, #48]
   47844:      	stp	x25, x26, [sp, #64]
   47848:      	stp	x27, x28, [sp, #80]
   4784c:      	sub	sp, sp, #2016
   47850:      	str	xzr, [sp, #1024]
   47854:      	adrp	x1, 0x8d000 <XhandNode::publish_status()+0x13c>
   47858:      	add	x21, sp, #216
   4785c:      	mov	x19, x0
   47860:      	ldr	x1, [x1, #4048]
   47864:      	add	x27, sp, #232
   47868:      	adrp	x3, 0x61000 <XhandNode::publish_status()+0xa0>
   4786c:      	mov	x0, x21
   47870:      	ldr	x2, [x1]
   47874:      	str	x2, [sp, #2008]
   47878:      	mov	x2, #0
   4787c:      	add	x3, x3, #4016    ; 0x61fb0 .rodata
   47880:      	mov	x4, #0
   47884:      	mov	x1, #0
   47888:      	stp	x27, xzr, [sp, #216]
   4788c:      	strb	wzr, [sp, #232]
   47890:      	bl	0x18950 <$x+0x600>    ; std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_replace(unsigned long, unsigned long, char const*, unsigned long)@GLIBCXX_3.4.21
   47894:      	add	x22, sp, #288
   47898:      	mov	w1, #0
   4789c:      	mov	x0, x22
   478a0:      	strb	wzr, [sp, #280]
   478a4:      	str	xzr, [sp, #288]
   478a8:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   478ac:      	mov	w1, #3
   478b0:      	mov	x0, #32
   478b4:      	strb	w1, [sp, #280]
   478b8:      	bl	0x18560 <$x+0x210>    ; operator new(unsigned long)@GLIBCXX_3.4
   478bc:      	adrp	x1, 0x62000 <XhandNode::publish_status()+0xf8>
   478c0:      	mov	x20, x0
   478c4:      	add	x1, x1, #2256    ; 0x628d0 "side"
   478c8:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   478cc:      	add	x23, sp, #312
   478d0:      	mov	w1, #0
   478d4:      	mov	x0, x23
   478d8:      	stp	x20, xzr, [sp, #288]
   478dc:      	strb	wzr, [sp, #304]
   478e0:      	str	xzr, [sp, #312]
   478e4:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   478e8:      	mov	w1, #3
   478ec:      	mov	x0, #32
   478f0:      	strb	w1, [sp, #304]
   478f4:      	bl	0x18560 <$x+0x210>    ; operator new(unsigned long)@GLIBCXX_3.4
   478f8:      	ldr	x1, [x19, #896]
   478fc:      	add	x3, x0, #16
   47900:      	ldr	x2, [x19, #904]
   47904:      	str	x3, [x0]
   47908:      	mov	x24, x0
   4790c:      	add	x2, x1, x2
   47910:      	bl	0x1ade0 <void std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_construct<char*>(char*, char*, std::forward_iterator_tag) (.constprop.0)>
   47914:      	add	x20, sp, #1000
   47918:      	add	x1, sp, #280
   4791c:      	mov	x0, x20
   47920:      	mov	x2, #2
   47924:      	stp	x24, xzr, [sp, #312]
   47928:      	bl	0x42940 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::basic_json(std::initializer_list<nlohmann::detail::json_ref<nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > > > >, bool, nlohmann::detail::value_t) (.constprop.0)>
   4792c:      	add	x25, sp, #336
   47930:      	mov	x0, x25
   47934:      	mov	w1, #0
   47938:      	strb	wzr, [sp, #328]
   4793c:      	str	xzr, [sp, #336]
   47940:      	str	xzr, [sp, #1016]
   47944:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   47948:      	mov	w1, #3
   4794c:      	mov	x0, #32
   47950:      	strb	w1, [sp, #328]
   47954:      	bl	0x18560 <$x+0x210>    ; operator new(unsigned long)@GLIBCXX_3.4
   47958:      	adrp	x1, 0x63000 <XhandNode::publish_status()+0x198>
   4795c:      	mov	x24, x0
   47960:      	add	x1, x1, #688    ; 0x632b0 "serial"
   47964:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   47968:      	add	x26, sp, #360
   4796c:      	mov	w1, #0
   47970:      	mov	x0, x26
   47974:      	stp	x24, xzr, [sp, #336]
   47978:      	strb	wzr, [sp, #352]
   4797c:      	str	xzr, [sp, #360]
   47980:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   47984:      	mov	w1, #3
   47988:      	mov	x0, #32
   4798c:      	strb	w1, [sp, #352]
   47990:      	bl	0x18560 <$x+0x210>    ; operator new(unsigned long)@GLIBCXX_3.4
   47994:      	ldr	x1, [x19, #928]
   47998:      	add	x3, x0, #16
   4799c:      	ldr	x2, [x19, #936]
   479a0:      	str	x3, [x0]
   479a4:      	mov	x24, x0
   479a8:      	add	x2, x1, x2
   479ac:      	bl	0x1ade0 <void std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_construct<char*>(char*, char*, std::forward_iterator_tag) (.constprop.0)>
   479b0:      	add	x1, sp, #328
   479b4:      	add	x0, sp, #1024
   479b8:      	mov	x2, #2
   479bc:      	stp	x24, xzr, [sp, #360]
   479c0:      	bl	0x42940 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::basic_json(std::initializer_list<nlohmann::detail::json_ref<nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > > > >, bool, nlohmann::detail::value_t) (.constprop.0)>
   479c4:      	add	x0, sp, #384
   479c8:      	mov	w1, #0
   479cc:      	str	x0, [sp, #8]
   479d0:      	strb	wzr, [sp, #376]
   479d4:      	str	xzr, [sp, #384]
   479d8:      	str	xzr, [sp, #1040]
   479dc:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   479e0:      	mov	w1, #3
   479e4:      	mov	x0, #32
   479e8:      	strb	w1, [sp, #376]
   479ec:      	bl	0x18560 <$x+0x210>    ; operator new(unsigned long)@GLIBCXX_3.4
   479f0:      	adrp	x1, 0x62000 <XhandNode::publish_status()+0x22c>
   479f4:      	mov	x24, x0
   479f8:      	add	x1, x1, #2264    ; 0x628d8 "enabled"
   479fc:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   47a00:      	ldr	x3, [x19, #1192]
   47a04:      	mov	w4, #4
   47a08:      	stp	xzr, xzr, [sp, #408]
   47a0c:      	add	x1, sp, #376
   47a10:      	add	x0, sp, #1048
   47a14:      	ldrb	w3, [x3, #528]
   47a18:      	mov	x2, #2
   47a1c:      	stp	x24, xzr, [sp, #384]
   47a20:      	strb	w4, [sp, #400]
   47a24:      	strb	w3, [sp, #408]
   47a28:      	bl	0x42940 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::basic_json(std::initializer_list<nlohmann::detail::json_ref<nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > > > >, bool, nlohmann::detail::value_t) (.constprop.0)>
   47a2c:      	add	x0, sp, #432
   47a30:      	mov	w1, #0
   47a34:      	str	x0, [sp, #16]
   47a38:      	strb	wzr, [sp, #424]
   47a3c:      	str	xzr, [sp, #432]
   47a40:      	str	xzr, [sp, #1064]
   47a44:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   47a48:      	mov	w1, #3
   47a4c:      	mov	x0, #32
   47a50:      	strb	w1, [sp, #424]
   47a54:      	bl	0x18560 <$x+0x210>    ; operator new(unsigned long)@GLIBCXX_3.4
   47a58:      	adrp	x1, 0x62000 <XhandNode::publish_status()+0x294>
   47a5c:      	mov	x24, x0
   47a60:      	add	x1, x1, #2272    ; 0x628e0 "waiting_release"
   47a64:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   47a68:      	ldr	x3, [x19, #1192]
   47a6c:      	mov	w4, #4
   47a70:      	stp	xzr, xzr, [sp, #456]
   47a74:      	add	x1, sp, #424
   47a78:      	add	x0, sp, #1072
   47a7c:      	ldrb	w3, [x3, #529]
   47a80:      	mov	x2, #2
   47a84:      	stp	x24, xzr, [sp, #432]
   47a88:      	strb	w4, [sp, #448]
   47a8c:      	strb	w3, [sp, #456]
   47a90:      	bl	0x42940 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::basic_json(std::initializer_list<nlohmann::detail::json_ref<nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > > > >, bool, nlohmann::detail::value_t) (.constprop.0)>
   47a94:      	add	x0, sp, #480
   47a98:      	mov	w1, #0
   47a9c:      	str	x0, [sp, #24]
   47aa0:      	strb	wzr, [sp, #472]
   47aa4:      	str	xzr, [sp, #480]
   47aa8:      	str	xzr, [sp, #1088]
   47aac:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   47ab0:      	mov	w1, #3
   47ab4:      	mov	x0, #32
   47ab8:      	strb	w1, [sp, #472]
   47abc:      	bl	0x18560 <$x+0x210>    ; operator new(unsigned long)@GLIBCXX_3.4
   47ac0:      	adrp	x1, 0x62000 <XhandNode::publish_status()+0x2fc>
   47ac4:      	mov	x24, x0
   47ac8:      	add	x1, x1, #2288    ; 0x628f0 "waiting_grasp"
   47acc:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   47ad0:      	ldr	x3, [x19, #1192]
   47ad4:      	mov	w4, #4
   47ad8:      	stp	xzr, xzr, [sp, #504]
   47adc:      	add	x1, sp, #472
   47ae0:      	add	x0, sp, #1096
   47ae4:      	ldrb	w3, [x3, #530]
   47ae8:      	mov	x2, #2
   47aec:      	stp	x24, xzr, [sp, #480]
   47af0:      	strb	w4, [sp, #496]
   47af4:      	strb	w3, [sp, #504]
   47af8:      	bl	0x42940 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::basic_json(std::initializer_list<nlohmann::detail::json_ref<nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > > > >, bool, nlohmann::detail::value_t) (.constprop.0)>
   47afc:      	add	x0, sp, #528
   47b00:      	mov	w1, #0
   47b04:      	str	x0, [sp, #32]
   47b08:      	strb	wzr, [sp, #520]
   47b0c:      	str	xzr, [sp, #528]
   47b10:      	str	xzr, [sp, #1112]
   47b14:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   47b18:      	mov	w1, #3
   47b1c:      	mov	x0, #32
   47b20:      	strb	w1, [sp, #520]
   47b24:      	bl	0x18560 <$x+0x210>    ; operator new(unsigned long)@GLIBCXX_3.4
   47b28:      	adrp	x1, 0x62000 <XhandNode::publish_status()+0x364>
   47b2c:      	mov	x24, x0
   47b30:      	add	x1, x1, #2304    ; 0x62900 "auto_enable"
   47b34:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   47b38:      	add	x10, sp, #528
   47b3c:      	ldrb	w3, [x19, #993]
   47b40:      	mov	w4, #4
   47b44:      	add	x1, sp, #520
   47b48:      	add	x0, sp, #1120
   47b4c:      	mov	x2, #2
   47b50:      	stp	xzr, xzr, [x10, #24]
   47b54:      	stp	x24, xzr, [x10]
   47b58:      	strb	w4, [sp, #544]
   47b5c:      	strb	w3, [sp, #552]
   47b60:      	bl	0x42940 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::basic_json(std::initializer_list<nlohmann::detail::json_ref<nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > > > >, bool, nlohmann::detail::value_t) (.constprop.0)>
   47b64:      	add	x0, sp, #576
   47b68:      	mov	w1, #0
   47b6c:      	str	x0, [sp, #40]
   47b70:      	strb	wzr, [sp, #568]
   47b74:      	str	xzr, [sp, #576]
   47b78:      	str	xzr, [sp, #1136]
   47b7c:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   47b80:      	mov	w1, #3
   47b84:      	mov	x0, #32
   47b88:      	strb	w1, [sp, #568]
   47b8c:      	bl	0x18560 <$x+0x210>    ; operator new(unsigned long)@GLIBCXX_3.4
   47b90:      	adrp	x1, 0x62000 <XhandNode::publish_status()+0x3cc>
   47b94:      	mov	x24, x0
   47b98:      	add	x1, x1, #2320    ; 0x62910 "input_paused"
   47b9c:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   47ba0:      	ldr	x3, [x19, #1192]
   47ba4:      	add	x9, sp, #576
   47ba8:      	mov	w4, #4
   47bac:      	add	x1, sp, #568
   47bb0:      	add	x0, sp, #1144
   47bb4:      	mov	x2, #2
   47bb8:      	ldrb	w3, [x3, #533]
   47bbc:      	stp	xzr, xzr, [x9, #24]
   47bc0:      	stp	x24, xzr, [x9]
   47bc4:      	strb	w4, [sp, #592]
   47bc8:      	strb	w3, [sp, #600]
   47bcc:      	bl	0x42940 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::basic_json(std::initializer_list<nlohmann::detail::json_ref<nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > > > >, bool, nlohmann::detail::value_t) (.constprop.0)>
   47bd0:      	add	x0, sp, #624
   47bd4:      	mov	w1, #0
   47bd8:      	str	x0, [sp, #48]
   47bdc:      	strb	wzr, [sp, #616]
   47be0:      	str	xzr, [sp, #624]
   47be4:      	str	xzr, [sp, #1160]
   47be8:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   47bec:      	mov	w1, #3
   47bf0:      	mov	x0, #32
   47bf4:      	strb	w1, [sp, #616]
   47bf8:      	bl	0x18560 <$x+0x210>    ; operator new(unsigned long)@GLIBCXX_3.4
   47bfc:      	adrp	x1, 0x62000 <XhandNode::publish_status()+0x438>
   47c00:      	mov	x24, x0
   47c04:      	add	x1, x1, #2336    ; 0x62920 "auto_enable_pending"
   47c08:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   47c0c:      	ldr	x3, [x19, #1200]
   47c10:      	add	x8, sp, #624
   47c14:      	mov	w4, #4
   47c18:      	add	x1, sp, #616
   47c1c:      	add	x0, sp, #1168
   47c20:      	mov	x2, #2
   47c24:      	ldrb	w3, [x3]
   47c28:      	stp	xzr, xzr, [x8, #24]
   47c2c:      	stp	x24, xzr, [x8]
   47c30:      	strb	w4, [sp, #640]
   47c34:      	strb	w3, [sp, #648]
   47c38:      	bl	0x42940 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::basic_json(std::initializer_list<nlohmann::detail::json_ref<nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > > > >, bool, nlohmann::detail::value_t) (.constprop.0)>
   47c3c:      	add	x0, sp, #672
   47c40:      	mov	w1, #0
   47c44:      	str	x0, [sp, #56]
   47c48:      	strb	wzr, [sp, #664]
   47c4c:      	str	xzr, [sp, #672]
   47c50:      	str	xzr, [sp, #1184]
   47c54:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   47c58:      	mov	w1, #3
   47c5c:      	mov	x0, #32
   47c60:      	strb	w1, [sp, #664]
   47c64:      	bl	0x18560 <$x+0x210>    ; operator new(unsigned long)@GLIBCXX_3.4
   47c68:      	adrp	x1, 0x62000 <XhandNode::publish_status()+0x4a4>
   47c6c:      	mov	x24, x0
   47c70:      	add	x1, x1, #2360    ; 0x62938 "command_publisher_gid"
   47c74:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   47c78:      	add	x0, sp, #696
   47c7c:      	mov	w1, #0
   47c80:      	str	x0, [sp, #64]
   47c84:      	str	x24, [sp, #672]
   47c88:      	str	xzr, [sp, #680]
   47c8c:      	strb	wzr, [sp, #688]
   47c90:      	str	xzr, [sp, #696]
   47c94:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   47c98:      	mov	w1, #3
   47c9c:      	mov	x0, #32
   47ca0:      	strb	w1, [sp, #688]
   47ca4:      	bl	0x18560 <$x+0x210>    ; operator new(unsigned long)@GLIBCXX_3.4
   47ca8:      	ldr	x1, [x19, #1152]
   47cac:      	add	x3, x0, #16
   47cb0:      	ldr	x2, [x19, #1160]
   47cb4:      	str	x3, [x0]
   47cb8:      	add	x28, x19, #1152
   47cbc:      	mov	x24, x0
   47cc0:      	add	x2, x1, x2
   47cc4:      	bl	0x1ade0 <void std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_construct<char*>(char*, char*, std::forward_iterator_tag) (.constprop.0)>
   47cc8:      	add	x1, sp, #664
   47ccc:      	add	x0, sp, #1192
   47cd0:      	mov	x2, #2
   47cd4:      	str	x24, [sp, #696]
   47cd8:      	str	xzr, [sp, #704]
   47cdc:      	bl	0x42940 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::basic_json(std::initializer_list<nlohmann::detail::json_ref<nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > > > >, bool, nlohmann::detail::value_t) (.constprop.0)>
   47ce0:      	add	x0, sp, #720
   47ce4:      	mov	w1, #0
   47ce8:      	str	x0, [sp, #72]
   47cec:      	strb	wzr, [sp, #712]
   47cf0:      	str	xzr, [sp, #720]
   47cf4:      	str	xzr, [sp, #1208]
   47cf8:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   47cfc:      	mov	w1, #3
   47d00:      	mov	x0, #32
   47d04:      	strb	w1, [sp, #712]
   47d08:      	bl	0x18560 <$x+0x210>    ; operator new(unsigned long)@GLIBCXX_3.4
   47d0c:      	adrp	x1, 0x62000 <XhandNode::publish_status()+0x548>
   47d10:      	mov	x24, x0
   47d14:      	add	x1, x1, #2384    ; 0x62950 "command_source_fault"
   47d18:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   47d1c:      	add	x7, sp, #720
   47d20:      	ldrb	w3, [x28, #32]
   47d24:      	mov	w0, #4
   47d28:      	add	x1, sp, #712
   47d2c:      	mov	x2, #2
   47d30:      	strb	w0, [sp, #736]
   47d34:      	stp	x24, xzr, [x7]
   47d38:      	add	x0, sp, #1216
   47d3c:      	stp	xzr, xzr, [x7, #24]
   47d40:      	strb	w3, [sp, #744]
   47d44:      	bl	0x42940 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::basic_json(std::initializer_list<nlohmann::detail::json_ref<nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > > > >, bool, nlohmann::detail::value_t) (.constprop.0)>
   47d48:      	add	x28, sp, #768
   47d4c:      	mov	w1, #0
   47d50:      	mov	x0, x28
   47d54:      	strb	wzr, [sp, #760]
   47d58:      	str	xzr, [sp, #768]
   47d5c:      	str	xzr, [sp, #1232]
   47d60:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   47d64:      	mov	w1, #3
   47d68:      	mov	x0, #32
   47d6c:      	strb	w1, [sp, #760]
   47d70:      	bl	0x18560 <$x+0x210>    ; operator new(unsigned long)@GLIBCXX_3.4
   47d74:      	adrp	x1, 0x62000 <XhandNode::publish_status()+0x5b0>
   47d78:      	mov	x24, x0
   47d7c:      	add	x1, x1, #2408    ; 0x62968 "healthy"
   47d80:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   47d84:      	add	x6, sp, #768
   47d88:      	ldrb	w3, [x19, #995]
   47d8c:      	mov	w0, #4
   47d90:      	add	x1, sp, #760
   47d94:      	mov	x2, #2
   47d98:      	strb	w0, [sp, #784]
   47d9c:      	stp	x24, xzr, [x6]
   47da0:      	add	x0, sp, #1240
   47da4:      	stp	xzr, xzr, [x6, #24]
   47da8:      	strb	w3, [sp, #792]
   47dac:      	bl	0x42940 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::basic_json(std::initializer_list<nlohmann::detail::json_ref<nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > > > >, bool, nlohmann::detail::value_t) (.constprop.0)>
   47db0:      	add	x0, sp, #816
   47db4:      	mov	w1, #0
   47db8:      	str	x0, [sp, #80]
   47dbc:      	strb	wzr, [sp, #808]
   47dc0:      	str	xzr, [sp, #816]
   47dc4:      	str	xzr, [sp, #1256]
   47dc8:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   47dcc:      	mov	w0, #3
   47dd0:      	strb	w0, [sp, #808]
   47dd4:      	mov	x0, #32
   47dd8:      	bl	0x18560 <$x+0x210>    ; operator new(unsigned long)@GLIBCXX_3.4
   47ddc:      	adrp	x1, 0x62000 <XhandNode::publish_status()+0x618>
   47de0:      	mov	x24, x0
   47de4:      	add	x1, x1, #2416    ; 0x62970 "reason"
   47de8:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   47dec:      	add	x0, sp, #840
   47df0:      	mov	w1, #0
   47df4:      	str	x0, [sp, #88]
   47df8:      	str	x24, [sp, #816]
   47dfc:      	str	xzr, [sp, #824]
   47e00:      	strb	wzr, [sp, #832]
   47e04:      	str	xzr, [sp, #840]
   47e08:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   47e0c:      	mov	w0, #3
   47e10:      	strb	w0, [sp, #832]
   47e14:      	mov	x0, #32
   47e18:      	bl	0x18560 <$x+0x210>    ; operator new(unsigned long)@GLIBCXX_3.4
   47e1c:      	ldr	x1, [x19, #960]
   47e20:      	add	x3, x0, #16
   47e24:      	ldr	x2, [x19, #968]
   47e28:      	str	x3, [x0]
   47e2c:      	mov	x24, x0
   47e30:      	add	x2, x1, x2
   47e34:      	bl	0x1ade0 <void std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_construct<char*>(char*, char*, std::forward_iterator_tag) (.constprop.0)>
   47e38:      	add	x1, sp, #808
   47e3c:      	add	x0, sp, #1264
   47e40:      	mov	x2, #2
   47e44:      	str	x24, [sp, #840]
   47e48:      	str	xzr, [sp, #848]
   47e4c:      	bl	0x42940 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::basic_json(std::initializer_list<nlohmann::detail::json_ref<nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > > > >, bool, nlohmann::detail::value_t) (.constprop.0)>
   47e50:      	add	x0, sp, #864
   47e54:      	mov	w1, #0
   47e58:      	str	x0, [sp, #96]
   47e5c:      	strb	wzr, [sp, #856]
   47e60:      	str	xzr, [sp, #864]
   47e64:      	str	xzr, [sp, #1280]
   47e68:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   47e6c:      	mov	w0, #3
   47e70:      	strb	w0, [sp, #856]
   47e74:      	mov	x0, #32
   47e78:      	bl	0x18560 <$x+0x210>    ; operator new(unsigned long)@GLIBCXX_3.4
   47e7c:      	adrp	x1, 0x62000 <XhandNode::publish_status()+0x6b8>
   47e80:      	mov	x24, x0
   47e84:      	add	x1, x1, #2424    ; 0x62978 "valid_reads"
   47e88:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   47e8c:      	add	x5, sp, #864
   47e90:      	mov	w0, #6
   47e94:      	ldr	x3, [x19, #1032]
   47e98:      	add	x1, sp, #856
   47e9c:      	stp	x24, xzr, [x5]
   47ea0:      	mov	x2, #2
   47ea4:      	stp	x3, xzr, [x5, #24]
   47ea8:      	strb	w0, [sp, #880]
   47eac:      	add	x0, sp, #1288
   47eb0:      	bl	0x42940 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::basic_json(std::initializer_list<nlohmann::detail::json_ref<nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > > > >, bool, nlohmann::detail::value_t) (.constprop.0)>
   47eb4:      	add	x0, sp, #912
   47eb8:      	mov	w1, #0
   47ebc:      	str	x0, [sp, #104]
   47ec0:      	strb	wzr, [sp, #904]
   47ec4:      	str	xzr, [sp, #912]
   47ec8:      	str	xzr, [sp, #1304]
   47ecc:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   47ed0:      	mov	w0, #3
   47ed4:      	strb	w0, [sp, #904]
   47ed8:      	mov	x0, #32
   47edc:      	bl	0x18560 <$x+0x210>    ; operator new(unsigned long)@GLIBCXX_3.4
   47ee0:      	adrp	x1, 0x62000 <XhandNode::publish_status()+0x71c>
   47ee4:      	mov	x24, x0
   47ee8:      	add	x1, x1, #2440    ; 0x62988 "failed_reads"
   47eec:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   47ef0:      	add	x4, sp, #912
   47ef4:      	mov	w0, #6
   47ef8:      	ldr	x3, [x19, #1040]
   47efc:      	add	x1, sp, #904
   47f00:      	stp	x24, xzr, [x4]
   47f04:      	mov	x2, #2
   47f08:      	stp	x3, xzr, [x4, #24]
   47f0c:      	strb	w0, [sp, #928]
   47f10:      	add	x0, sp, #1312
   47f14:      	bl	0x42940 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::basic_json(std::initializer_list<nlohmann::detail::json_ref<nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > > > >, bool, nlohmann::detail::value_t) (.constprop.0)>
   47f18:      	add	x0, sp, #960
   47f1c:      	mov	w1, #0
   47f20:      	str	x0, [sp, #112]
   47f24:      	strb	wzr, [sp, #952]
   47f28:      	str	xzr, [sp, #960]
   47f2c:      	str	xzr, [sp, #1328]
   47f30:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   47f34:      	mov	w0, #3
   47f38:      	strb	w0, [sp, #952]
   47f3c:      	mov	x0, #32
   47f40:      	bl	0x18560 <$x+0x210>    ; operator new(unsigned long)@GLIBCXX_3.4
   47f44:      	adrp	x1, 0x62000 <XhandNode::publish_status()+0x780>
   47f48:      	mov	x24, x0
   47f4c:      	add	x1, x1, #2456    ; 0x62998 "sent_commands"
   47f50:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   47f54:      	add	x3, sp, #960
   47f58:      	mov	w1, #6
   47f5c:      	ldr	x2, [x19, #1048]
   47f60:      	add	x0, sp, #1336
   47f64:      	stp	x24, xzr, [x3]
   47f68:      	stp	x2, xzr, [x3, #24]
   47f6c:      	mov	x2, #2
   47f70:      	str	x0, [sp, #136]
   47f74:      	strb	w1, [sp, #976]
   47f78:      	add	x1, sp, #952
   47f7c:      	bl	0x42940 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::basic_json(std::initializer_list<nlohmann::detail::json_ref<nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > > > >, bool, nlohmann::detail::value_t) (.constprop.0)>
   47f80:      	add	x24, sp, #184
   47f84:      	mov	x1, x20
   47f88:      	mov	x0, x24
   47f8c:      	mov	x2, #15
   47f90:      	str	xzr, [sp, #1352]
   47f94:      	bl	0x42940 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::basic_json(std::initializer_list<nlohmann::detail::json_ref<nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > > > >, bool, nlohmann::detail::value_t) (.constprop.0)>
   47f98:      	add	x0, sp, #264
   47f9c:      	strb	wzr, [sp, #264]
   47fa0:      	mov	x1, x0
   47fa4:      	mov	x0, #32
   47fa8:      	str	x1, [sp, #120]
   47fac:      	stp	x1, xzr, [sp, #248]
   47fb0:      	bl	0x18560 <$x+0x210>    ; operator new(unsigned long)@GLIBCXX_3.4
   47fb4:      	movi	v0.2s, #1
   47fb8:      	mov	x2, x0
   47fbc:      	mov	x3, x0
   47fc0:      	adrp	x1, 0x8a000 <XhandNode::publish_status()+0x89c>
   47fc4:      	add	x1, x1, #2912    ; 0x8ab60 .data.rel.ro
   47fc8:      	add	x4, sp, #248
   47fcc:      	adrp	x0, 0x8a000 <XhandNode::publish_status()+0x8a8>
   47fd0:      	add	x0, x0, #2480    ; 0x8a9b0 .data.rel.ro
   47fd4:      	str	d0, [x2, #8]
   47fd8:      	str	x1, [x3], #16
   47fdc:      	add	x1, sp, #208
   47fe0:      	str	x0, [x2, #16]
   47fe4:      	add	x0, sp, #168
   47fe8:      	str	x4, [x3, #8]
   47fec:      	str	x4, [sp, #128]
   47ff0:      	str	x3, [sp, #160]
   47ff4:      	stp	x3, x2, [sp, #200]
   47ff8:      	bl	0x30c20 <std::__shared_count<(__gnu_cxx::_Lock_policy)2>::__shared_count(std::__shared_count<(__gnu_cxx::_Lock_policy)2> const&)>
   47ffc:      	add	x0, sp, #1376
   48000:      	movi	v0.4s, #0
   48004:      	ldr	q1, [sp, #160]
   48008:      	stp	xzr, xzr, [sp, #160]
   4800c:      	stp	q0, q0, [x0]
   48010:      	stp	q0, q0, [x0, #32]
   48014:      	str	q1, [sp, #1360]
   48018:      	bl	0x18370 <$x+0x20>    ; localeconv@GLIBC_2.17
   4801c:      	mov	w2, #0
   48020:      	ldr	x1, [x0, #8]
   48024:      	str	x0, [sp, #1440]
   48028:      	cbz	x1, 0x48030 <XhandNode::publish_status()+0x800>
   4802c:      	ldrb	w2, [x1]
   48030:      	strb	w2, [sp, #1448]
   48034:      	mov	w3, #0
   48038:      	ldr	x0, [x0]
   4803c:      	cbz	x0, 0x48044 <XhandNode::publish_status()+0x814>
   48040:      	ldrb	w3, [x0]
   48044:      	mov	x2, #512
   48048:      	mov	w1, #0
   4804c:      	add	x0, sp, #1450
   48050:      	strb	w3, [sp, #1449]
   48054:      	bl	0x18730 <$x+0x3e0>    ; memset@GLIBC_2.17
   48058:      	add	x0, sp, #1984
   4805c:      	mov	w2, #32
   48060:      	mov	x3, x0
   48064:      	mov	x1, #512
   48068:      	add	x0, sp, #1968
   4806c:      	str	x3, [sp, #144]
   48070:      	strb	w2, [sp, #1962]
   48074:      	str	x3, [sp, #1968]
   48078:      	bl	0x18a20 <$x+0x6d0>    ; std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_construct(unsigned long, char)@GLIBCXX_3.4.21
   4807c:      	ldr	x0, [sp, #208]
   48080:      	str	wzr, [sp, #2000]
   48084:      	cbz	x0, 0x4808c <XhandNode::publish_status()+0x85c>
   48088:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4808c:      	add	x0, sp, #1360
   48090:      	mov	x1, x24
   48094:      	mov	w5, #0
   48098:      	mov	w4, #0
   4809c:      	mov	w3, #0
   480a0:      	mov	w2, #0
   480a4:      	str	x0, [sp, #152]
   480a8:      	bl	0x43f80 <nlohmann::detail::serializer<nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > > >::dump(nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > > const&, bool, bool, unsigned int, unsigned int)>
   480ac:      	ldr	x1, [sp, #144]
   480b0:      	ldr	x0, [sp, #1968]
   480b4:      	cmp	x0, x1
   480b8:      	b.eq	0x480c8 <XhandNode::publish_status()+0x898>
   480bc:      	ldr	x1, [sp, #1984]
   480c0:      	add	x1, x1, #1
   480c4:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   480c8:      	ldr	x0, [sp, #1368]
   480cc:      	cbz	x0, 0x480d4 <XhandNode::publish_status()+0x8a4>
   480d0:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   480d4:      	ldr	x1, [sp, #128]
   480d8:      	mov	x0, x21
   480dc:      	bl	0x1acf0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::operator=(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >&&) (.isra.0)>
   480e0:      	ldr	x1, [sp, #120]
   480e4:      	ldr	x0, [sp, #248]
   480e8:      	cmp	x0, x1
   480ec:      	b.eq	0x480fc <XhandNode::publish_status()+0x8cc>
   480f0:      	ldr	x1, [sp, #264]
   480f4:      	add	x1, x1, #1
   480f8:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   480fc:      	ldrb	w1, [sp, #184]
   48100:      	add	x0, sp, #192
   48104:      	ldr	x24, [sp, #136]
   48108:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   4810c:      	nop
   48110:      	mov	x0, x24
   48114:      	ldrb	w1, [x0], #8
   48118:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   4811c:      	cmp	x20, x24
   48120:      	sub	x24, x24, #24
   48124:      	b.ne	0x48110 <XhandNode::publish_status()+0x8e0>
   48128:      	ldrb	w1, [sp, #976]
   4812c:      	add	x0, sp, #984
   48130:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   48134:      	ldrb	w1, [sp, #952]
   48138:      	ldr	x0, [sp, #112]
   4813c:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   48140:      	ldrb	w1, [sp, #928]
   48144:      	add	x0, sp, #936
   48148:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   4814c:      	ldrb	w1, [sp, #904]
   48150:      	ldr	x0, [sp, #104]
   48154:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   48158:      	ldrb	w1, [sp, #880]
   4815c:      	add	x0, sp, #888
   48160:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   48164:      	ldrb	w1, [sp, #856]
   48168:      	ldr	x0, [sp, #96]
   4816c:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   48170:      	ldrb	w1, [sp, #832]
   48174:      	ldr	x0, [sp, #88]
   48178:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   4817c:      	ldrb	w1, [sp, #808]
   48180:      	ldr	x0, [sp, #80]
   48184:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   48188:      	ldrb	w1, [sp, #784]
   4818c:      	add	x0, sp, #792
   48190:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   48194:      	ldrb	w1, [sp, #760]
   48198:      	mov	x0, x28
   4819c:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   481a0:      	ldrb	w1, [sp, #736]
   481a4:      	add	x0, sp, #744
   481a8:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   481ac:      	ldrb	w1, [sp, #712]
   481b0:      	ldr	x0, [sp, #72]
   481b4:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   481b8:      	ldrb	w1, [sp, #688]
   481bc:      	ldr	x0, [sp, #64]
   481c0:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   481c4:      	ldrb	w1, [sp, #664]
   481c8:      	ldr	x0, [sp, #56]
   481cc:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   481d0:      	ldrb	w1, [sp, #640]
   481d4:      	add	x0, sp, #648
   481d8:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   481dc:      	ldrb	w1, [sp, #616]
   481e0:      	ldr	x0, [sp, #48]
   481e4:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   481e8:      	ldrb	w1, [sp, #592]
   481ec:      	add	x0, sp, #600
   481f0:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   481f4:      	ldrb	w1, [sp, #568]
   481f8:      	ldr	x0, [sp, #40]
   481fc:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   48200:      	ldrb	w1, [sp, #544]
   48204:      	add	x0, sp, #552
   48208:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   4820c:      	ldrb	w1, [sp, #520]
   48210:      	ldr	x0, [sp, #32]
   48214:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   48218:      	ldrb	w1, [sp, #496]
   4821c:      	add	x0, sp, #504
   48220:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   48224:      	ldrb	w1, [sp, #472]
   48228:      	ldr	x0, [sp, #24]
   4822c:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   48230:      	ldrb	w1, [sp, #448]
   48234:      	add	x0, sp, #456
   48238:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   4823c:      	ldrb	w1, [sp, #424]
   48240:      	ldr	x0, [sp, #16]
   48244:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   48248:      	ldrb	w1, [sp, #400]
   4824c:      	add	x0, sp, #408
   48250:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   48254:      	ldrb	w1, [sp, #376]
   48258:      	ldr	x0, [sp, #8]
   4825c:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   48260:      	ldrb	w1, [sp, #352]
   48264:      	mov	x0, x26
   48268:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   4826c:      	ldrb	w1, [sp, #328]
   48270:      	mov	x0, x25
   48274:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   48278:      	ldrb	w1, [sp, #304]
   4827c:      	mov	x0, x23
   48280:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   48284:      	ldrb	w1, [sp, #280]
   48288:      	mov	x0, x22
   4828c:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   48290:      	ldr	x20, [x19, #1272]
   48294:      	ldrb	w0, [x20, #112]
   48298:      	cbz	w0, 0x4832c <XhandNode::publish_status()+0xafc>
   4829c:      	mov	x0, #32
   482a0:      	bl	0x18560 <$x+0x210>    ; operator new(unsigned long)@GLIBCXX_3.4
   482a4:      	ldp	x1, x2, [sp, #216]
   482a8:      	add	x3, x0, #16
   482ac:      	str	x3, [x0]
   482b0:      	mov	x19, x0
   482b4:      	add	x2, x1, x2
   482b8:      	bl	0x1ade0 <void std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_construct<char*>(char*, char*, std::forward_iterator_tag) (.constprop.0)>
   482bc:      	mov	x0, x20
   482c0:      	add	x1, sp, #200
   482c4:      	str	x19, [sp, #200]
   482c8:      	bl	0x47380 <_ZN6rclcpp9PublisherIN8std_msgs3msg7String_ISaIvEEES4_E7publishIS5_EENSt9enable_ifIXaasrN23rosidl_generator_traits10is_messageIT_EE5valuesrSt7is_sameISB_S5_E5valueEvE4typeESt10unique_ptrISB_St14default_deleteIS5_EE>
   482cc:      	ldr	x0, [sp, #200]
   482d0:      	cbz	x0, 0x482d8 <XhandNode::publish_status()+0xaa8>
   482d4:      	bl	0x1aca0 <std::default_delete<std_msgs::msg::String_<std::allocator<void> > >::operator()(std_msgs::msg::String_<std::allocator<void> >*) const (.constprop.0)>
   482d8:      	ldr	x0, [sp, #216]
   482dc:      	cmp	x0, x27
   482e0:      	b.eq	0x482f0 <XhandNode::publish_status()+0xac0>
   482e4:      	ldr	x1, [sp, #232]
   482e8:      	add	x1, x1, #1
   482ec:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   482f0:      	adrp	x0, 0x8d000 <XhandNode::publish_status()+0xbd4>
   482f4:      	ldr	x0, [x0, #4048]
   482f8:      	ldr	x2, [sp, #2008]
   482fc:      	ldr	x1, [x0]
   48300:      	subs	x2, x2, x1
   48304:      	mov	x1, #0
   48308:      	b.ne	0x4833c <XhandNode::publish_status()+0xb0c>
   4830c:      	add	sp, sp, #2016
   48310:      	ldp	x19, x20, [sp, #16]
   48314:      	ldp	x21, x22, [sp, #32]
   48318:      	ldp	x23, x24, [sp, #48]
   4831c:      	ldp	x25, x26, [sp, #64]
   48320:      	ldp	x27, x28, [sp, #80]
   48324:      	ldp	x29, x30, [sp], #96
   48328:      	ret
   4832c:      	mov	x1, x21
   48330:      	mov	x0, x20
   48334:      	bl	0x3c430 <rclcpp::Publisher<std_msgs::msg::String_<std::allocator<void> >, std::allocator<void> >::do_inter_process_publish(std_msgs::msg::String_<std::allocator<void> > const&)>
   48338:      	b	0x482d8 <XhandNode::publish_status()+0xaa8>
   4833c:      	bl	0x192d0 <$x+0xf80>    ; __stack_chk_fail@GLIBC_2.17
   48340:      	mov	x19, x0
   48344:      	mov	x1, #32
   48348:      	mov	x0, x24
   4834c:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   48350:      	ldrb	w1, [sp, #544]
   48354:      	add	x0, sp, #552
   48358:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   4835c:      	ldrb	w1, [sp, #520]
   48360:      	ldr	x0, [sp, #32]
   48364:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   48368:      	ldrb	w1, [sp, #496]
   4836c:      	add	x0, sp, #504
   48370:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   48374:      	ldrb	w1, [sp, #472]
   48378:      	ldr	x0, [sp, #24]
   4837c:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   48380:      	ldrb	w1, [sp, #448]
   48384:      	add	x0, sp, #456
   48388:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   4838c:      	ldrb	w1, [sp, #424]
   48390:      	ldr	x0, [sp, #16]
   48394:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   48398:      	ldrb	w1, [sp, #400]
   4839c:      	add	x0, sp, #408
   483a0:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   483a4:      	ldrb	w1, [sp, #376]
   483a8:      	ldr	x0, [sp, #8]
   483ac:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   483b0:      	ldrb	w1, [sp, #352]
   483b4:      	mov	x0, x26
   483b8:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   483bc:      	ldrb	w1, [sp, #328]
   483c0:      	mov	x0, x25
   483c4:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   483c8:      	ldrb	w1, [sp, #304]
   483cc:      	mov	x0, x23
   483d0:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   483d4:      	ldrb	w1, [sp, #280]
   483d8:      	mov	x0, x22
   483dc:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   483e0:      	ldr	x0, [sp, #216]
   483e4:      	cmp	x0, x27
   483e8:      	b.eq	0x483f8 <XhandNode::publish_status()+0xbc8>
   483ec:      	ldr	x1, [sp, #232]
   483f0:      	add	x1, x1, #1
   483f4:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   483f8:      	mov	x0, x19
   483fc:      	bl	0x18b60 <$x+0x810>    ; _Unwind_Resume@GCC_3.0
   48400:      	ldr	x1, [sp, #1368]
   48404:      	mov	x19, x0
   48408:      	cbz	x1, 0x48414 <XhandNode::publish_status()+0xbe4>
   4840c:      	mov	x0, x1
   48410:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   48414:      	ldr	x0, [sp, #208]
   48418:      	cbz	x0, 0x48420 <XhandNode::publish_status()+0xbf0>
   4841c:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   48420:      	add	x0, sp, #1360
   48424:      	str	x0, [sp, #152]
   48428:      	ldr	x1, [sp, #120]
   4842c:      	ldr	x0, [sp, #248]
   48430:      	cmp	x0, x1
   48434:      	b.ne	0x484f4 <XhandNode::publish_status()+0xcc4>
   48438:      	ldrb	w1, [sp, #184]
   4843c:      	add	x0, sp, #192
   48440:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   48444:      	ldr	x24, [sp, #152]
   48448:      	mov	x20, #15
   4844c:      	sub	x24, x24, #24
   48450:      	mov	x0, x24
   48454:      	ldrb	w1, [x0], #8
   48458:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   4845c:      	subs	x20, x20, #1
   48460:      	b.ne	0x4844c <XhandNode::publish_status()+0xc1c>
   48464:      	ldrb	w1, [sp, #976]
   48468:      	add	x0, sp, #984
   4846c:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   48470:      	ldrb	w1, [sp, #952]
   48474:      	ldr	x0, [sp, #112]
   48478:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   4847c:      	ldrb	w1, [sp, #928]
   48480:      	add	x0, sp, #936
   48484:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   48488:      	ldrb	w1, [sp, #904]
   4848c:      	ldr	x0, [sp, #104]
   48490:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   48494:      	b	0x485ec <XhandNode::publish_status()+0xdbc>
   48498:      	mov	x19, x0
   4849c:      	b	0x48368 <XhandNode::publish_status()+0xb38>
   484a0:      	mov	x19, x0
   484a4:      	mov	x1, #32
   484a8:      	mov	x0, x24
   484ac:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   484b0:      	b	0x48398 <XhandNode::publish_status()+0xb68>
   484b4:      	mov	x19, x0
   484b8:      	b	0x48398 <XhandNode::publish_status()+0xb68>
   484bc:      	mov	x19, x0
   484c0:      	mov	x1, #32
   484c4:      	mov	x0, x24
   484c8:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   484cc:      	b	0x48380 <XhandNode::publish_status()+0xb50>
   484d0:      	mov	x19, x0
   484d4:      	b	0x48380 <XhandNode::publish_status()+0xb50>
   484d8:      	mov	x19, x0
   484dc:      	mov	x1, #32
   484e0:      	mov	x0, x24
   484e4:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   484e8:      	b	0x483b0 <XhandNode::publish_status()+0xb80>
   484ec:      	mov	x19, x0
   484f0:      	b	0x483b0 <XhandNode::publish_status()+0xb80>
   484f4:      	ldr	x1, [sp, #264]
   484f8:      	add	x1, x1, #1
   484fc:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   48500:      	b	0x48438 <XhandNode::publish_status()+0xc08>
   48504:      	ldr	x1, [sp, #200]
   48508:      	mov	x19, x0
   4850c:      	cbz	x1, 0x483e0 <XhandNode::publish_status()+0xbb0>
   48510:      	mov	x0, x1
   48514:      	bl	0x1aca0 <std::default_delete<std_msgs::msg::String_<std::allocator<void> > >::operator()(std_msgs::msg::String_<std::allocator<void> >*) const (.constprop.0)>
   48518:      	b	0x483e0 <XhandNode::publish_status()+0xbb0>
   4851c:      	mov	x19, x0
   48520:      	mov	x1, #32
   48524:      	mov	x0, x24
   48528:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   4852c:      	ldrb	w1, [sp, #832]
   48530:      	ldr	x0, [sp, #88]
   48534:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   48538:      	ldrb	w1, [sp, #808]
   4853c:      	ldr	x0, [sp, #80]
   48540:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   48544:      	ldrb	w1, [sp, #784]
   48548:      	add	x0, sp, #792
   4854c:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   48550:      	ldrb	w1, [sp, #760]
   48554:      	mov	x0, x28
   48558:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   4855c:      	ldrb	w1, [sp, #736]
   48560:      	add	x0, sp, #744
   48564:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   48568:      	ldrb	w1, [sp, #712]
   4856c:      	ldr	x0, [sp, #72]
   48570:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   48574:      	ldrb	w1, [sp, #688]
   48578:      	ldr	x0, [sp, #64]
   4857c:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   48580:      	ldrb	w1, [sp, #664]
   48584:      	ldr	x0, [sp, #56]
   48588:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   4858c:      	ldrb	w1, [sp, #640]
   48590:      	add	x0, sp, #648
   48594:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   48598:      	ldrb	w1, [sp, #616]
   4859c:      	ldr	x0, [sp, #48]
   485a0:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   485a4:      	ldrb	w1, [sp, #592]
   485a8:      	add	x0, sp, #600
   485ac:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   485b0:      	ldrb	w1, [sp, #568]
   485b4:      	ldr	x0, [sp, #40]
   485b8:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   485bc:      	b	0x48350 <XhandNode::publish_status()+0xb20>
   485c0:      	mov	x19, x0
   485c4:      	mov	x1, #32
   485c8:      	mov	x0, x24
   485cc:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   485d0:      	b	0x48368 <XhandNode::publish_status()+0xb38>
   485d4:      	mov	x19, x0
   485d8:      	b	0x4847c <XhandNode::publish_status()+0xc4c>
   485dc:      	mov	x19, x0
   485e0:      	mov	x1, #32
   485e4:      	mov	x0, x24
   485e8:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   485ec:      	ldrb	w1, [sp, #880]
   485f0:      	add	x0, sp, #888
   485f4:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   485f8:      	ldrb	w1, [sp, #856]
   485fc:      	ldr	x0, [sp, #96]
   48600:      	bl	0x40f50 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
   48604:      	b	0x4852c <XhandNode::publish_status()+0xcfc>
   48608:      	mov	x19, x0
   4860c:      	b	0x485ec <XhandNode::publish_status()+0xdbc>
   48610:      	add	x1, sp, #1360
   48614:      	mov	x19, x0
   48618:      	str	x1, [sp, #152]
   4861c:      	b	0x48428 <XhandNode::publish_status()+0xbf8>
   48620:      	mov	x19, x0
   48624:      	b	0x48464 <XhandNode::publish_status()+0xc34>
   48628:      	mov	x19, x0
   4862c:      	mov	x1, #32
   48630:      	mov	x0, x24
   48634:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   48638:      	b	0x4847c <XhandNode::publish_status()+0xc4c>
   4863c:      	add	x1, sp, #1360
   48640:      	mov	x19, x0
   48644:      	str	x1, [sp, #152]
   48648:      	b	0x48444 <XhandNode::publish_status()+0xc14>
   4864c:      	mov	x19, x0
   48650:      	b	0x48350 <XhandNode::publish_status()+0xb20>
   48654:      	mov	x2, x0
   48658:      	mov	x1, #32
   4865c:      	mov	x0, x24
   48660:      	mov	x19, x2
   48664:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   48668:      	b	0x4858c <XhandNode::publish_status()+0xd5c>
   4866c:      	b	0x48654 <XhandNode::publish_status()+0xe24>
   48670:      	mov	x19, x0
   48674:      	b	0x4858c <XhandNode::publish_status()+0xd5c>
   48678:      	mov	x19, x0
   4867c:      	mov	x1, #32
   48680:      	mov	x0, x24
   48684:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   48688:      	b	0x485a4 <XhandNode::publish_status()+0xd74>
   4868c:      	mov	x19, x0
   48690:      	b	0x485a4 <XhandNode::publish_status()+0xd74>
   48694:      	mov	x19, x0
   48698:      	ldr	x0, [sp, #152]
   4869c:      	bl	0x30d00 <nlohmann::detail::serializer<nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > > >::~serializer()>
   486a0:      	b	0x48428 <XhandNode::publish_status()+0xbf8>
   486a4:      	mov	x19, x0
   486a8:      	b	0x48574 <XhandNode::publish_status()+0xd44>
   486ac:      	ldr	x2, [sp, #216]
   486b0:      	mov	x19, x0
   486b4:      	cmp	x2, x27
   486b8:      	b.eq	0x483f8 <XhandNode::publish_status()+0xbc8>
   486bc:      	ldr	x1, [sp, #232]
   486c0:      	mov	x0, x2
   486c4:      	add	x1, x1, #1
   486c8:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   486cc:      	b	0x483f8 <XhandNode::publish_status()+0xbc8>
   486d0:      	mov	x19, x0
   486d4:      	mov	x1, #32
   486d8:      	mov	x0, x20
   486dc:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   486e0:      	b	0x483e0 <XhandNode::publish_status()+0xbb0>
   486e4:      	mov	x19, x0
   486e8:      	b	0x483e0 <XhandNode::publish_status()+0xbb0>
   486ec:      	mov	x19, x0
   486f0:      	mov	x1, #32
   486f4:      	mov	x0, x24
   486f8:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   486fc:      	b	0x483c8 <XhandNode::publish_status()+0xb98>
   48700:      	b	0x486ec <XhandNode::publish_status()+0xebc>
   48704:      	mov	x19, x0
   48708:      	b	0x483c8 <XhandNode::publish_status()+0xb98>
   4870c:      	mov	x19, x0
   48710:      	mov	x1, #32
   48714:      	mov	x0, x24
   48718:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   4871c:      	b	0x483e0 <XhandNode::publish_status()+0xbb0>
   48720:      	mov	x19, x0
   48724:      	b	0x48544 <XhandNode::publish_status()+0xd14>
   48728:      	mov	x19, x0
   4872c:      	mov	x1, #32
   48730:      	mov	x0, x24
   48734:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   48738:      	b	0x4855c <XhandNode::publish_status()+0xd2c>
   4873c:      	mov	x19, x0
   48740:      	b	0x4855c <XhandNode::publish_status()+0xd2c>
   48744:      	mov	x19, x0
   48748:      	mov	x1, #32
   4874c:      	mov	x0, x24
   48750:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   48754:      	b	0x48574 <XhandNode::publish_status()+0xd44>
   48758:      	mov	x2, x0
   4875c:      	mov	x1, #32
   48760:      	mov	x0, x24
   48764:      	mov	x19, x2
   48768:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   4876c:      	b	0x48544 <XhandNode::publish_status()+0xd14>
   48770:      	b	0x48758 <XhandNode::publish_status()+0xf28>
   48774:      	mov	x19, x0
   48778:      	b	0x4852c <XhandNode::publish_status()+0xcfc>
   4877c:      	nop

0000000000048780 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)>:
   48780:      	stp	x29, x30, [sp, #-144]!
   48784:      	adrp	x3, 0x8d000 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x118>
   48788:      	movi	v0.4s, #0
   4878c:      	mov	x29, sp
   48790:      	stp	x19, x20, [sp, #16]
   48794:      	mov	x19, x0
   48798:      	stp	x21, x22, [sp, #32]
   4879c:      	stp	x23, x24, [sp, #48]
   487a0:      	str	x25, [sp, #64]
   487a4:      	stp	d10, d11, [sp, #96]
   487a8:      	sub	sp, sp, #480
   487ac:      	ldp	x4, x21, [x1]
   487b0:      	ldr	x3, [x3, #4048]
   487b4:      	ldr	x5, [x3]
   487b8:      	str	x5, [sp, #472]
   487bc:      	mov	x5, #0
   487c0:      	str	q0, [x1]
   487c4:      	ldp	x20, x22, [x2]
   487c8:      	str	q0, [x2]
   487cc:      	ldrb	w0, [x4]
   487d0:      	ldr	x23, [x19]
   487d4:      	cbz	w0, 0x488ac <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x12c>
   487d8:      	ldrb	w0, [x23, #994]
   487dc:      	cbz	w0, 0x48868 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xe8>
   487e0:      	ldr	x0, [x23, #1192]
   487e4:      	ldrb	w24, [x0, #528]
   487e8:      	cbz	w24, 0x488f4 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x174>
   487ec:      	mov	x0, x20
   487f0:      	mov	w2, #1
   487f4:      	adrp	x3, 0x62000 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xdc>
   487f8:      	mov	x4, #13
   487fc:      	add	x3, x3, #2664    ; 0x62a68 "Already armed"
   48800:      	mov	x1, #0
   48804:      	strb	w2, [x0], #8
   48808:      	ldr	x2, [x0, #8]
   4880c:      	bl	0x18950 <$x+0x600>    ; std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_replace(unsigned long, unsigned long, char const*, unsigned long)@GLIBCXX_3.4.21
   48810:      	ldr	x0, [x19]
   48814:      	bl	0x47830 <XhandNode::publish_status()>
   48818:      	cbz	x22, 0x48824 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xa4>
   4881c:      	mov	x0, x22
   48820:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   48824:      	adrp	x0, 0x8d000 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x1b8>
   48828:      	ldr	x0, [x0, #4048]
   4882c:      	ldr	x2, [sp, #472]
   48830:      	ldr	x1, [x0]
   48834:      	subs	x2, x2, x1
   48838:      	mov	x1, #0
   4883c:      	cbz	x21, 0x48888 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x108>
   48840:      	b.ne	0x493a4 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xc24>
   48844:      	add	sp, sp, #480
   48848:      	mov	x0, x21
   4884c:      	ldp	x19, x20, [sp, #16]
   48850:      	ldp	x21, x22, [sp, #32]
   48854:      	ldp	x23, x24, [sp, #48]
   48858:      	ldr	x25, [sp, #64]
   4885c:      	ldp	d10, d11, [sp, #96]
   48860:      	ldp	x29, x30, [sp], #144
   48864:      	b	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   48868:      	ldr	x2, [x20, #16]
   4886c:      	add	x0, x20, #8
   48870:      	adrp	x3, 0x62000 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x158>
   48874:      	mov	x4, #65
   48878:      	add	x3, x3, #2592    ; 0x62a20 "Legacy profile_confirmed=false keeps this configuration read-only"
   4887c:      	mov	x1, #0
   48880:      	bl	0x18950 <$x+0x600>    ; std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_replace(unsigned long, unsigned long, char const*, unsigned long)@GLIBCXX_3.4.21
   48884:      	b	0x48810 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x90>
   48888:      	b.ne	0x493a4 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xc24>
   4888c:      	add	sp, sp, #480
   48890:      	ldp	x19, x20, [sp, #16]
   48894:      	ldp	x21, x22, [sp, #32]
   48898:      	ldp	x23, x24, [sp, #48]
   4889c:      	ldr	x25, [sp, #64]
   488a0:      	ldp	d10, d11, [sp, #96]
   488a4:      	ldp	x29, x30, [sp], #144
   488a8:      	ret
   488ac:      	add	x24, sp, #440
   488b0:      	adrp	x1, 0x62000 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x198>
   488b4:      	mov	x0, x24
   488b8:      	add	x1, x1, #2544    ; 0x629f0 "operator disabled; no passive command sent"
   488bc:      	bl	0x1aed0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.0)>
   488c0:      	mov	x1, x24
   488c4:      	mov	x0, x23
   488c8:      	bl	0x31070 <XhandNode::disarm(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   488cc:      	ldr	x0, [sp, #440]
   488d0:      	add	x1, sp, #456
   488d4:      	cmp	x0, x1
   488d8:      	b.eq	0x488e8 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x168>
   488dc:      	ldr	x1, [sp, #456]
   488e0:      	add	x1, x1, #1    ; 0x62001 "hand_node.cpp:167] error initializing logging: "
   488e4:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   488e8:      	mov	w0, #1
   488ec:      	strb	w0, [x20]
   488f0:      	b	0x48810 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x90>
   488f4:      	bl	0x19000 <$x+0xcb0>    ; std::chrono::_V2::steady_clock::now()@GLIBCXX_3.4.19
   488f8:      	scvtf	d0, x0
   488fc:      	mov	x1, #225833675390976
   48900:      	adrp	x0, 0x6a000 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x208>
   48904:      	movk	x1, #16845, lsl #48
   48908:      	fmov	d10, x1
   4890c:      	ldr	x23, [x19]
   48910:      	fdiv	d0, d0, d10
   48914:      	ldr	d1, [x0, #1568]
   48918:      	ldr	d2, [x23, #1008]
   4891c:      	fsub	d0, d0, d2
   48920:      	fcmpe	d0, d1
   48924:      	b.gt	0x48930 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x1b0>
   48928:      	ldrb	w25, [x23, #995]
   4892c:      	cbnz	w25, 0x48950 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x1d0>
   48930:      	ldr	x2, [x20, #16]
   48934:      	add	x0, x20, #8
   48938:      	adrp	x3, 0x62000 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x220>
   4893c:      	mov	x4, #34
   48940:      	add	x3, x3, #2680    ; 0x62a78 "Fresh fault-free feedback required"
   48944:      	mov	x1, #0
   48948:      	bl	0x18950 <$x+0x600>    ; std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_replace(unsigned long, unsigned long, char const*, unsigned long)@GLIBCXX_3.4.21
   4894c:      	b	0x48810 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x90>
   48950:      	ldr	x0, [x23, #1200]
   48954:      	strb	wzr, [x0]
   48958:      	bl	0x19000 <$x+0xcb0>    ; std::chrono::_V2::steady_clock::now()@GLIBCXX_3.4.19
   4895c:      	scvtf	d0, x0
   48960:      	add	x2, x23, #1152
   48964:      	mov	x1, #9218868437227405311
   48968:      	mov	x0, x2
   4896c:      	fmov	d3, x1
   48970:      	ldr	x3, [x23, #1152]
   48974:      	mov	w2, #256
   48978:      	fdiv	d10, d0, d10
   4897c:      	str	xzr, [x0, #8]
   48980:      	movk	w2, #1, lsl #16
   48984:      	strb	wzr, [x3]
   48988:      	strb	wzr, [x0, #32]
   4898c:      	ldr	x1, [x23, #1192]
   48990:      	str	w2, [x1, #528]
   48994:      	strh	wzr, [x1, #532]
   48998:      	fabs	d0, d10
   4899c:      	fcmp	d0, d3
   489a0:      	b.hi	0x49160 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x9e0>
   489a4:      	adrp	x4, 0x6a000 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x2ac>
   489a8:      	add	x23, x23, #1056
   489ac:      	add	x3, x1, #192    ; 0x620c0 .rodata
   489b0:      	add	x2, x1, #288    ; 0x62120 " the 'on ready' callback: "
   489b4:      	add	x6, x1, #432    ; 0x621b0 "unhandled exception in user-provided callback "
   489b8:      	ldr	d4, [x4, #1560]
   489bc:      	mov	x0, #0
   489c0:      	ldr	d0, [x23, x0, lsl #3]
   489c4:      	fabs	d1, d0
   489c8:      	fcmp	d1, d3
   489cc:      	b.hi	0x49160 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x9e0>
   489d0:      	ldr	d1, [x3, x0, lsl #3]
   489d4:      	fsub	d2, d1, d4
   489d8:      	fcmpe	d0, d2
   489dc:      	b.mi	0x49160 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x9e0>
   489e0:      	ldr	d2, [x2, x0, lsl #3]
   489e4:      	fadd	d5, d2, d4
   489e8:      	fcmpe	d0, d5
   489ec:      	b.gt	0x49374 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xbf4>
   489f0:      	fcmpe	d0, d1
   489f4:      	b.mi	0x48a00 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x280>
   489f8:      	fcmpe	d0, d2
   489fc:      	fcsel	d1, d2, d0, gt
   48a00:      	str	d1, [x6, x0, lsl #3]
   48a04:      	add	x0, x0, #1    ; 0x6a001 "869707172737475767778798081828384858687888990919293949596979899"
   48a08:      	cmp	x0, #12
   48a0c:      	b.ne	0x489c0 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x240>
   48a10:      	ldrb	w0, [x1, #418]
   48a14:      	cbz	w0, 0x49114 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x994>
   48a18:      	adrp	x7, 0x6a000 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x320>
   48a1c:      	add	x7, x7, #1744    ; 0x6a6d0 "message_age"
   48a20:      	add	x9, sp, #512
   48a24:      	add	x24, sp, #440
   48a28:      	str	d8, [sp, #560]
   48a2c:      	movi	d5, #0000000000000000
   48a30:      	ldp	x4, x5, [x7, #32]
   48a34:      	str	d9, [sp, #568]
   48a38:      	str	d12, [sp, #592]
   48a3c:      	mov	x8, #3689348814741910323
   48a40:      	str	d13, [sp, #600]
   48a44:      	movk	x8, #16355, lsl #48
   48a48:      	str	d14, [sp, #608]
   48a4c:      	fmov	d11, d5
   48a50:      	str	d15, [sp, #616]
   48a54:      	stp	x4, x5, [x9, #-72]
   48a58:      	ldr	x4, [x7, #48]
   48a5c:      	str	x4, [x24, #16]
   48a60:      	str	x8, [sp, #104]
   48a64:      	mov	x4, #0
   48a68:      	ldr	d0, [x6]
   48a6c:      	ldp	d2, d3, [x1, #24]
   48a70:      	stp	d5, d5, [sp, #400]
   48a74:      	ldr	d1, [x1, #120]
   48a78:      	str	d0, [sp, #304]
   48a7c:      	ldr	d0, [x6, #8]
   48a80:      	fsub	d1, d1, d2
   48a84:      	str	d3, [sp, #128]
   48a88:      	str	d0, [sp, #312]
   48a8c:      	ldr	d0, [x6, #16]
   48a90:      	stp	d2, d1, [sp, #112]
   48a94:      	ldr	d1, [x6, #40]
   48a98:      	str	d0, [sp, #320]
   48a9c:      	ldr	d0, [x6, #24]
   48aa0:      	str	d1, [sp, #344]
   48aa4:      	str	d0, [sp, #328]
   48aa8:      	ldr	d0, [x6, #32]
   48aac:      	str	d0, [sp, #336]
   48ab0:      	ldr	d0, [x1, #128]
   48ab4:      	ldr	d2, [x1, #40]
   48ab8:      	ldr	d1, [x1, #136]
   48abc:      	fsub	d0, d0, d3
   48ac0:      	ldr	d3, [x1, #48]
   48ac4:      	fsub	d1, d1, d2
   48ac8:      	stp	d0, d2, [sp, #136]
   48acc:      	ldr	d2, [x1, #56]
   48ad0:      	stp	d1, d3, [sp, #152]
   48ad4:      	ldp	d0, d1, [x6, #48]
   48ad8:      	str	d2, [sp, #176]
   48adc:      	stp	d0, d1, [sp, #352]
   48ae0:      	ldp	d0, d1, [x1, #144]
   48ae4:      	fsub	d0, d0, d3
   48ae8:      	fsub	d1, d1, d2
   48aec:      	ldp	d3, d2, [x1, #64]
   48af0:      	str	d0, [sp, #168]
   48af4:      	stp	d1, d3, [sp, #184]
   48af8:      	ldp	d0, d1, [x6, #64]
   48afc:      	str	d2, [sp, #208]
   48b00:      	stp	d0, d1, [sp, #368]
   48b04:      	ldp	d0, d1, [x1, #160]
   48b08:      	fsub	d0, d0, d3
   48b0c:      	ldr	d3, [x1, #80]
   48b10:      	fsub	d1, d1, d2
   48b14:      	str	d3, [sp, #224]
   48b18:      	str	d0, [sp, #200]
   48b1c:      	ldr	d0, [x6, #80]
   48b20:      	str	d0, [sp, #384]
   48b24:      	ldr	d0, [x1, #176]
   48b28:      	ldr	d4, [x1, #88]
   48b2c:      	ldr	d2, [x1, #104]
   48b30:      	fsub	d0, d0, d3
   48b34:      	ldr	d3, [x1, #8]
   48b38:      	ldr	d6, [x1]
   48b3c:      	str	d1, [sp, #216]
   48b40:      	fsub	d2, d2, d3
   48b44:      	ldr	d1, [x6, #88]
   48b48:      	stp	d0, d4, [sp, #232]
   48b4c:      	ldr	d0, [x1, #184]
   48b50:      	str	d1, [sp, #392]
   48b54:      	stp	d3, d2, [sp, #272]
   48b58:      	fsub	d0, d0, d4
   48b5c:      	ldr	d2, [x1, #96]
   48b60:      	ldr	d7, [x1, #16]
   48b64:      	ldr	d1, [x1, #112]
   48b68:      	str	d0, [sp, #248]
   48b6c:      	ldr	d0, [x3, #16]
   48b70:      	fsub	d1, d1, d7
   48b74:      	str	d6, [sp, #256]
   48b78:      	str	d7, [sp, #288]
   48b7c:      	str	d0, [sp, #88]
   48b80:      	fsub	d0, d2, d6
   48b84:      	str	d1, [sp, #296]
   48b88:      	ldr	d1, [x3, #8]
   48b8c:      	str	d0, [sp, #264]
   48b90:      	ldr	d0, [x3, #24]
   48b94:      	str	d1, [sp, #80]
   48b98:      	str	d0, [sp, #96]
   48b9c:      	ldr	d0, [x3, #32]
   48ba0:      	str	d0, [sp, #8]
   48ba4:      	ldr	d0, [x3, #40]
   48ba8:      	str	d0, [sp, #16]
   48bac:      	ldr	d0, [x3, #48]
   48bb0:      	str	d0, [sp, #24]
   48bb4:      	ldr	d0, [x3, #56]
   48bb8:      	str	d10, [sp, #424]
   48bbc:      	str	d0, [sp, #32]
   48bc0:      	ldr	d0, [x3, #64]
   48bc4:      	str	d0, [sp, #40]
   48bc8:      	ldr	d0, [x3, #72]
   48bcc:      	str	d0, [sp, #48]
   48bd0:      	ldr	d0, [x3, #80]
   48bd4:      	str	d0, [sp, #56]
   48bd8:      	ldr	d0, [x3, #88]
   48bdc:      	str	d0, [sp, #64]
   48be0:      	ldr	d0, [x1, #192]
   48be4:      	str	d0, [sp, #72]
   48be8:      	ldr	d0, [sp, #104]
   48bec:      	fcmpe	d5, d0
   48bf0:      	b.ls	0x4931c <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xb9c>
   48bf4:      	adrp	x0, 0x6a000 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x4fc>
   48bf8:      	fsub	d8, d5, d0
   48bfc:      	ldr	d0, [x0, #1576]
   48c00:      	adrp	x0, 0x6a000 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x508>
   48c04:      	ldr	d1, [x0, #1584]
   48c08:      	fmadd	d8, d8, d1, d0
   48c0c:      	fcmpe	d8, #0.0
   48c10:      	b.mi	0x49314 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xb94>
   48c14:      	fmov	d0, #1.00000000
   48c18:      	fcmpe	d8, d0
   48c1c:      	b.gt	0x49384 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xc04>
   48c20:      	ldp	d0, d1, [sp, #256]
   48c24:      	fmadd	d28, d8, d1, d0
   48c28:      	ldr	d0, [sp, #72]
   48c2c:      	fcmpe	d0, d28
   48c30:      	b.gt	0x49228 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xaa8>
   48c34:      	ldr	d0, [x2]
   48c38:      	fcmpe	d28, d0
   48c3c:      	b.gt	0x49228 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xaa8>
   48c40:      	ldp	d0, d1, [sp, #272]
   48c44:      	fmadd	d27, d8, d1, d0
   48c48:      	ldr	d0, [sp, #80]
   48c4c:      	fcmpe	d0, d27
   48c50:      	b.gt	0x49220 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xaa0>
   48c54:      	ldr	d0, [x2, #8]
   48c58:      	fcmpe	d27, d0
   48c5c:      	b.gt	0x49220 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xaa0>
   48c60:      	ldp	d0, d1, [sp, #288]
   48c64:      	fmadd	d8, d8, d1, d0
   48c68:      	ldr	d0, [sp, #88]
   48c6c:      	fcmpe	d0, d8
   48c70:      	b.gt	0x49218 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xa98>
   48c74:      	ldr	d0, [x2, #16]
   48c78:      	fcmpe	d8, d0
   48c7c:      	b.gt	0x49218 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xa98>
   48c80:      	ldp	d0, d1, [sp, #112]
   48c84:      	fmadd	d16, d1, d5, d0
   48c88:      	ldr	d0, [sp, #96]
   48c8c:      	fcmpe	d0, d16
   48c90:      	b.gt	0x49210 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xa90>
   48c94:      	ldr	d0, [x2, #24]
   48c98:      	fcmpe	d16, d0
   48c9c:      	b.gt	0x49210 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xa90>
   48ca0:      	ldp	d0, d1, [sp, #128]
   48ca4:      	fmadd	d15, d1, d5, d0
   48ca8:      	ldr	d0, [sp, #8]
   48cac:      	fcmpe	d0, d15
   48cb0:      	b.gt	0x49208 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xa88>
   48cb4:      	ldr	d0, [x2, #32]
   48cb8:      	fcmpe	d15, d0
   48cbc:      	b.gt	0x49208 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xa88>
   48cc0:      	ldp	d0, d1, [sp, #144]
   48cc4:      	fmadd	d14, d1, d5, d0
   48cc8:      	ldr	d0, [sp, #16]
   48ccc:      	fcmpe	d0, d14
   48cd0:      	b.gt	0x49200 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xa80>
   48cd4:      	ldr	d0, [x2, #40]
   48cd8:      	fcmpe	d14, d0
   48cdc:      	b.gt	0x49200 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xa80>
   48ce0:      	ldp	d0, d1, [sp, #160]
   48ce4:      	fmadd	d13, d1, d5, d0
   48ce8:      	ldr	d0, [sp, #24]
   48cec:      	fcmpe	d0, d13
   48cf0:      	b.gt	0x491f8 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xa78>
   48cf4:      	ldr	d0, [x2, #48]
   48cf8:      	fcmpe	d13, d0
   48cfc:      	b.gt	0x491f8 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xa78>
   48d00:      	ldp	d0, d1, [sp, #176]
   48d04:      	fmadd	d26, d1, d5, d0
   48d08:      	ldr	d0, [sp, #32]
   48d0c:      	fcmpe	d0, d26
   48d10:      	b.gt	0x491f0 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xa70>
   48d14:      	ldr	d0, [x2, #56]
   48d18:      	fcmpe	d26, d0
   48d1c:      	b.gt	0x491f0 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xa70>
   48d20:      	ldp	d0, d1, [sp, #192]
   48d24:      	fmadd	d12, d1, d5, d0
   48d28:      	ldr	d0, [sp, #40]
   48d2c:      	fcmpe	d0, d12
   48d30:      	b.gt	0x491e8 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xa68>
   48d34:      	ldr	d0, [x2, #64]
   48d38:      	fcmpe	d12, d0
   48d3c:      	b.gt	0x491e8 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xa68>
   48d40:      	ldp	d0, d1, [sp, #208]
   48d44:      	fmadd	d10, d1, d5, d0
   48d48:      	ldr	d0, [sp, #48]
   48d4c:      	fcmpe	d0, d10
   48d50:      	b.gt	0x491e0 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xa60>
   48d54:      	ldr	d0, [x2, #72]
   48d58:      	fcmpe	d10, d0
   48d5c:      	b.gt	0x491e0 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xa60>
   48d60:      	ldp	d0, d1, [sp, #224]
   48d64:      	fmadd	d6, d1, d5, d0
   48d68:      	ldr	d0, [sp, #56]
   48d6c:      	fcmpe	d0, d6
   48d70:      	b.gt	0x491d8 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xa58>
   48d74:      	ldr	d0, [x2, #80]
   48d78:      	fcmpe	d6, d0
   48d7c:      	b.gt	0x491d8 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xa58>
   48d80:      	ldp	d0, d1, [sp, #240]
   48d84:      	fmadd	d1, d1, d5, d0
   48d88:      	ldr	d0, [sp, #64]
   48d8c:      	fcmpe	d0, d1
   48d90:      	str	d1, [sp]
   48d94:      	b.gt	0x491d0 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xa50>
   48d98:      	ldr	d0, [x2, #88]
   48d9c:      	fcmpe	d1, d0
   48da0:      	b.gt	0x491d0 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xa50>
   48da4:      	add	x0, x24, x4, lsl #3
   48da8:      	ldr	d0, [sp, #104]
   48dac:      	ldr	d7, [x0, #8]
   48db0:      	fcmpe	d7, d0
   48db4:      	b.ls	0x49304 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xb84>
   48db8:      	adrp	x0, 0x6a000 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x6c0>
   48dbc:      	fsub	d1, d7, d0
   48dc0:      	ldr	d0, [x0, #1576]
   48dc4:      	adrp	x0, 0x6a000 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x6cc>
   48dc8:      	ldr	d2, [x0, #1584]
   48dcc:      	fmadd	d1, d1, d2, d0
   48dd0:      	fcmpe	d1, #0.0
   48dd4:      	b.mi	0x49348 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xbc8>
   48dd8:      	fmov	d0, #1.00000000
   48ddc:      	fcmpe	d1, d0
   48de0:      	b.gt	0x4938c <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xc0c>
   48de4:      	ldr	d0, [sp, #264]
   48de8:      	fmul	d2, d1, d0
   48dec:      	ldr	d0, [sp, #280]
   48df0:      	fmul	d4, d1, d0
   48df4:      	ldr	d0, [sp, #296]
   48df8:      	fmul	d1, d1, d0
   48dfc:      	ldr	d0, [sp, #256]
   48e00:      	fadd	d2, d2, d0
   48e04:      	ldr	d0, [sp, #72]
   48e08:      	fcmpe	d2, d0
   48e0c:      	b.mi	0x491c8 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xa48>
   48e10:      	ldr	d0, [x2]
   48e14:      	fcmpe	d2, d0
   48e18:      	b.gt	0x491c8 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xa48>
   48e1c:      	ldr	d0, [sp, #272]
   48e20:      	fadd	d4, d4, d0
   48e24:      	ldr	d0, [sp, #80]
   48e28:      	fcmpe	d4, d0
   48e2c:      	b.mi	0x491c0 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xa40>
   48e30:      	ldr	d0, [x2, #8]
   48e34:      	fcmpe	d4, d0
   48e38:      	b.gt	0x491c0 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xa40>
   48e3c:      	ldr	d0, [sp, #288]
   48e40:      	fadd	d1, d1, d0
   48e44:      	ldr	d0, [sp, #88]
   48e48:      	fcmpe	d1, d0
   48e4c:      	b.mi	0x491b8 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xa38>
   48e50:      	ldr	d0, [x2, #16]
   48e54:      	fcmpe	d1, d0
   48e58:      	b.gt	0x491b8 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xa38>
   48e5c:      	ldp	d0, d3, [sp, #112]
   48e60:      	fmadd	d24, d7, d3, d0
   48e64:      	ldr	d0, [sp, #96]
   48e68:      	fcmpe	d24, d0
   48e6c:      	b.mi	0x491b0 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xa30>
   48e70:      	ldr	d0, [x2, #24]
   48e74:      	fcmpe	d24, d0
   48e78:      	b.gt	0x491b0 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xa30>
   48e7c:      	ldp	d0, d3, [sp, #128]
   48e80:      	fmadd	d23, d7, d3, d0
   48e84:      	ldr	d0, [sp, #8]
   48e88:      	fcmpe	d0, d23
   48e8c:      	b.gt	0x491a8 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xa28>
   48e90:      	ldr	d0, [x2, #32]
   48e94:      	fcmpe	d23, d0
   48e98:      	b.gt	0x491a8 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xa28>
   48e9c:      	ldp	d0, d3, [sp, #144]
   48ea0:      	fmadd	d22, d7, d3, d0
   48ea4:      	ldr	d0, [sp, #16]
   48ea8:      	fcmpe	d0, d22
   48eac:      	b.gt	0x491a0 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xa20>
   48eb0:      	ldr	d0, [x2, #40]
   48eb4:      	fcmpe	d22, d0
   48eb8:      	b.gt	0x491a0 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xa20>
   48ebc:      	ldp	d0, d3, [sp, #160]
   48ec0:      	fmadd	d21, d7, d3, d0
   48ec4:      	ldr	d0, [sp, #24]
   48ec8:      	fcmpe	d0, d21
   48ecc:      	b.gt	0x49198 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xa18>
   48ed0:      	ldr	d0, [x2, #48]
   48ed4:      	fcmpe	d21, d0
   48ed8:      	b.gt	0x49198 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xa18>
   48edc:      	ldp	d0, d3, [sp, #176]
   48ee0:      	fmadd	d3, d7, d3, d0
   48ee4:      	ldr	d0, [sp, #32]
   48ee8:      	fcmpe	d0, d3
   48eec:      	b.gt	0x49190 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xa10>
   48ef0:      	ldr	d0, [x2, #56]
   48ef4:      	fcmpe	d3, d0
   48ef8:      	b.gt	0x49190 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xa10>
   48efc:      	ldp	d0, d9, [sp, #192]
   48f00:      	fmadd	d20, d7, d9, d0
   48f04:      	ldr	d0, [sp, #40]
   48f08:      	fcmpe	d0, d20
   48f0c:      	b.gt	0x49188 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xa08>
   48f10:      	ldr	d0, [x2, #64]
   48f14:      	fcmpe	d20, d0
   48f18:      	b.gt	0x49188 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xa08>
   48f1c:      	ldp	d0, d9, [sp, #208]
   48f20:      	fmadd	d19, d7, d9, d0
   48f24:      	ldr	d0, [sp, #48]
   48f28:      	fcmpe	d0, d19
   48f2c:      	b.gt	0x49180 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xa00>
   48f30:      	ldr	d0, [x2, #72]
   48f34:      	fcmpe	d19, d0
   48f38:      	b.gt	0x49180 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xa00>
   48f3c:      	ldp	d0, d9, [sp, #224]
   48f40:      	fmadd	d18, d7, d9, d0
   48f44:      	ldr	d0, [sp, #56]
   48f48:      	fcmpe	d0, d18
   48f4c:      	b.gt	0x49178 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x9f8>
   48f50:      	ldr	d0, [x2, #80]
   48f54:      	fcmpe	d18, d0
   48f58:      	b.gt	0x49178 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x9f8>
   48f5c:      	ldp	d0, d9, [sp, #240]
   48f60:      	fmadd	d17, d7, d9, d0
   48f64:      	ldr	d0, [sp, #64]
   48f68:      	fcmpe	d0, d17
   48f6c:      	b.gt	0x49170 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x9f0>
   48f70:      	ldr	d0, [x2, #88]
   48f74:      	fcmpe	d17, d0
   48f78:      	b.gt	0x49170 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x9f0>
   48f7c:      	fsub	d2, d2, d28
   48f80:      	fsub	d4, d4, d27
   48f84:      	fsub	d1, d1, d8
   48f88:      	fsub	d24, d24, d16
   48f8c:      	fsub	d23, d23, d15
   48f90:      	fsub	d22, d22, d14
   48f94:      	fsub	d21, d21, d13
   48f98:      	fsub	d3, d3, d26
   48f9c:      	fmadd	d0, d2, d2, d11
   48fa0:      	fsub	d20, d20, d12
   48fa4:      	fsub	d19, d19, d10
   48fa8:      	fsub	d18, d18, d6
   48fac:      	ldr	d9, [sp]
   48fb0:      	fmadd	d0, d4, d4, d0
   48fb4:      	fsub	d17, d17, d9
   48fb8:      	fmadd	d0, d1, d1, d0
   48fbc:      	fmadd	d0, d24, d24, d0
   48fc0:      	fmadd	d0, d23, d23, d0
   48fc4:      	fmadd	d0, d22, d22, d0
   48fc8:      	fmadd	d0, d21, d21, d0
   48fcc:      	fmadd	d0, d3, d3, d0
   48fd0:      	fmadd	d0, d20, d20, d0
   48fd4:      	fmadd	d0, d19, d19, d0
   48fd8:      	fmadd	d0, d18, d18, d0
   48fdc:      	fmadd	d0, d17, d17, d0
   48fe0:      	fcmpe	d0, #0.0
   48fe4:      	b.gt	0x49230 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xab0>
   48fe8:      	fmul	d2, d2, d11
   48fec:      	fmul	d4, d4, d11
   48ff0:      	fmul	d1, d1, d11
   48ff4:      	fmul	d24, d24, d11
   48ff8:      	fmul	d23, d23, d11
   48ffc:      	fmul	d22, d22, d11
   49000:      	fmul	d21, d21, d11
   49004:      	fmul	d3, d3, d11
   49008:      	fmul	d20, d20, d11
   4900c:      	fmul	d19, d19, d11
   49010:      	fmul	d18, d18, d11
   49014:      	fmul	d17, d17, d11
   49018:      	movi	d9, #0000000000000000
   4901c:      	fadd	d2, d2, d28
   49020:      	ldr	d0, [sp, #304]
   49024:      	fadd	d4, d4, d27
   49028:      	fadd	d1, d1, d8
   4902c:      	fadd	d16, d16, d24
   49030:      	fadd	d15, d15, d23
   49034:      	fadd	d14, d14, d22
   49038:      	fadd	d13, d13, d21
   4903c:      	fsub	d2, d0, d2
   49040:      	ldr	d0, [sp, #312]
   49044:      	fadd	d3, d26, d3
   49048:      	fadd	d12, d12, d20
   4904c:      	fadd	d10, d10, d19
   49050:      	fadd	d6, d6, d18
   49054:      	fsub	d4, d0, d4
   49058:      	ldr	d0, [sp, #320]
   4905c:      	fmadd	d2, d2, d2, d11
   49060:      	fsub	d1, d0, d1
   49064:      	ldr	d0, [sp, #328]
   49068:      	fmadd	d2, d4, d4, d2
   4906c:      	ldr	d4, [sp, #368]
   49070:      	fsub	d16, d0, d16
   49074:      	ldr	d0, [sp, #336]
   49078:      	fsub	d12, d4, d12
   4907c:      	ldr	d4, [sp, #376]
   49080:      	fmadd	d1, d1, d1, d2
   49084:      	fsub	d15, d0, d15
   49088:      	ldr	d0, [sp, #344]
   4908c:      	fsub	d10, d4, d10
   49090:      	ldr	d4, [sp, #384]
   49094:      	fmadd	d16, d16, d16, d1
   49098:      	fsub	d14, d0, d14
   4909c:      	ldr	d0, [sp, #352]
   490a0:      	fsub	d6, d4, d6
   490a4:      	ldr	d4, [sp, #392]
   490a8:      	fmadd	d15, d15, d15, d16
   490ac:      	fsub	d13, d0, d13
   490b0:      	ldr	d0, [sp, #360]
   490b4:      	fmadd	d14, d14, d14, d15
   490b8:      	fsub	d3, d0, d3
   490bc:      	ldr	d0, [sp]
   490c0:      	fmadd	d13, d13, d13, d14
   490c4:      	fadd	d0, d0, d17
   490c8:      	fmadd	d3, d3, d3, d13
   490cc:      	fsub	d0, d4, d0
   490d0:      	fmadd	d12, d12, d12, d3
   490d4:      	fmadd	d10, d10, d10, d12
   490d8:      	fmadd	d6, d6, d6, d10
   490dc:      	fmadd	d0, d0, d0, d6
   490e0:      	cbz	x4, 0x4932c <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xbac>
   490e4:      	ldr	d1, [sp, #408]
   490e8:      	ldr	d10, [sp, #424]
   490ec:      	fcmpe	d1, d0
   490f0:      	b.gt	0x49364 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xbe4>
   490f4:      	ldr	d0, [sp, #400]
   490f8:      	ldr	d8, [sp, #560]
   490fc:      	ldr	d9, [sp, #568]
   49100:      	ldr	d12, [sp, #592]
   49104:      	ldr	d13, [sp, #600]
   49108:      	ldr	d14, [sp, #608]
   4910c:      	ldr	d15, [sp, #616]
   49110:      	str	d0, [x1, #552]
   49114:      	adrp	x3, 0x62000 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x9f8>
   49118:      	mov	w24, w25
   4911c:      	add	x3, x3, #2472    ; 0x629a8 "armed; release then press trigger to begin"
   49120:      	mov	w0, #1
   49124:      	mov	x4, #42
   49128:      	strb	w0, [x1, #528]
   4912c:      	str	xzr, [x1, #544]
   49130:      	str	d10, [x1, #536]
   49134:      	ldr	x0, [x19]
   49138:      	strb	w24, [x20]
   4913c:      	mov	x1, #0
   49140:      	add	x0, x0, #960    ; 0x6a3c0 .rodata
   49144:      	ldr	x2, [x0, #8]
   49148:      	bl	0x18950 <$x+0x600>    ; std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_replace(unsigned long, unsigned long, char const*, unsigned long)@GLIBCXX_3.4.21
   4914c:      	ldr	x1, [x19]
   49150:      	add	x0, x20, #8
   49154:      	add	x1, x1, #960    ; 0x623c0 "ionCallback"
   49158:      	bl	0x19300 <$x+0xfb0>    ; std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_assign(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@G
   4915c:      	b	0x48810 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x90>
   49160:      	adrp	x3, 0x62000 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xa44>
   49164:      	mov	x4, #23
   49168:      	add	x3, x3, #2520    ; 0x629d8 "feedback outside limits"
   4916c:      	b	0x49134 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x9b4>
   49170:      	fmov	d17, d0
   49174:      	b	0x48f7c <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x7fc>
   49178:      	fmov	d18, d0
   4917c:      	b	0x48f5c <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x7dc>
   49180:      	fmov	d19, d0
   49184:      	b	0x48f3c <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x7bc>
   49188:      	fmov	d20, d0
   4918c:      	b	0x48f1c <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x79c>
   49190:      	fmov	d3, d0
   49194:      	b	0x48efc <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x77c>
   49198:      	fmov	d21, d0
   4919c:      	b	0x48edc <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x75c>
   491a0:      	fmov	d22, d0
   491a4:      	b	0x48ebc <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x73c>
   491a8:      	fmov	d23, d0
   491ac:      	b	0x48e9c <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x71c>
   491b0:      	fmov	d24, d0
   491b4:      	b	0x48e7c <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x6fc>
   491b8:      	fmov	d1, d0
   491bc:      	b	0x48e5c <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x6dc>
   491c0:      	fmov	d4, d0
   491c4:      	b	0x48e3c <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x6bc>
   491c8:      	fmov	d2, d0
   491cc:      	b	0x48e1c <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x69c>
   491d0:      	str	d0, [sp]
   491d4:      	b	0x48da4 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x624>
   491d8:      	fmov	d6, d0
   491dc:      	b	0x48d80 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x600>
   491e0:      	fmov	d10, d0
   491e4:      	b	0x48d60 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x5e0>
   491e8:      	fmov	d12, d0
   491ec:      	b	0x48d40 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x5c0>
   491f0:      	fmov	d26, d0
   491f4:      	b	0x48d20 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x5a0>
   491f8:      	fmov	d13, d0
   491fc:      	b	0x48d00 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x580>
   49200:      	fmov	d14, d0
   49204:      	b	0x48ce0 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x560>
   49208:      	fmov	d15, d0
   4920c:      	b	0x48cc0 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x540>
   49210:      	fmov	d16, d0
   49214:      	b	0x48ca0 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x520>
   49218:      	fmov	d8, d0
   4921c:      	b	0x48c80 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x500>
   49220:      	fmov	d27, d0
   49224:      	b	0x48c60 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x4e0>
   49228:      	fmov	d28, d0
   4922c:      	b	0x48c40 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x4c0>
   49230:      	ldp	d9, d25, [sp, #304]
   49234:      	ldr	d30, [sp, #328]
   49238:      	fsub	d9, d9, d28
   4923c:      	fsub	d29, d25, d27
   49240:      	ldr	d25, [sp, #320]
   49244:      	fsub	d31, d30, d16
   49248:      	fmadd	d9, d9, d2, d11
   4924c:      	fsub	d25, d25, d8
   49250:      	fmadd	d9, d29, d4, d9
   49254:      	ldp	d30, d29, [sp, #336]
   49258:      	fmadd	d9, d25, d1, d9
   4925c:      	fsub	d30, d30, d15
   49260:      	fsub	d29, d29, d14
   49264:      	fmadd	d9, d31, d24, d9
   49268:      	ldp	d25, d31, [sp, #352]
   4926c:      	fmadd	d9, d30, d23, d9
   49270:      	fsub	d25, d25, d13
   49274:      	fsub	d31, d31, d26
   49278:      	fmadd	d9, d29, d22, d9
   4927c:      	ldp	d30, d29, [sp, #368]
   49280:      	fmadd	d9, d25, d21, d9
   49284:      	fsub	d30, d30, d12
   49288:      	fsub	d29, d29, d10
   4928c:      	fmadd	d9, d31, d3, d9
   49290:      	ldp	d25, d31, [sp, #384]
   49294:      	fsub	d25, d25, d6
   49298:      	str	d9, [sp, #416]
   4929c:      	ldr	d9, [sp]
   492a0:      	fsub	d31, d31, d9
   492a4:      	ldr	d9, [sp, #416]
   492a8:      	fmadd	d30, d30, d20, d9
   492ac:      	fmadd	d29, d29, d19, d30
   492b0:      	fmadd	d25, d25, d18, d29
   492b4:      	fmadd	d25, d31, d17, d25
   492b8:      	fdiv	d9, d25, d0
   492bc:      	fcmpe	d9, #0.0
   492c0:      	b.mi	0x48fe8 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x868>
   492c4:      	fmov	d0, #1.00000000
   492c8:      	fcmpe	d9, d0
   492cc:      	b.gt	0x4939c <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xc1c>
   492d0:      	fmul	d2, d2, d9
   492d4:      	fmul	d4, d4, d9
   492d8:      	fmul	d1, d1, d9
   492dc:      	fmul	d24, d24, d9
   492e0:      	fmul	d23, d23, d9
   492e4:      	fmul	d22, d22, d9
   492e8:      	fmul	d21, d21, d9
   492ec:      	fmul	d3, d3, d9
   492f0:      	fmul	d20, d20, d9
   492f4:      	fmul	d19, d19, d9
   492f8:      	fmul	d18, d18, d9
   492fc:      	fmul	d17, d17, d9
   49300:      	b	0x4901c <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x89c>
   49304:      	adrp	x0, 0x6a000 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xc08>
   49308:      	ldr	d0, [x0, #1568]
   4930c:      	fmul	d1, d7, d0
   49310:      	b	0x48dd0 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x650>
   49314:      	movi	d8, #0000000000000000
   49318:      	b	0x48c20 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x4a0>
   4931c:      	adrp	x0, 0x6a000 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xc20>
   49320:      	ldr	d0, [x0, #1568]
   49324:      	fmul	d8, d5, d0
   49328:      	b	0x48c0c <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x48c>
   4932c:      	fsub	d1, d7, d5
   49330:      	str	d0, [sp, #408]
   49334:      	mov	x4, #1
   49338:      	fmadd	d0, d9, d1, d5
   4933c:      	fmov	d5, d7
   49340:      	str	d0, [sp, #400]
   49344:      	b	0x48be8 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x468>
   49348:      	ldr	d0, [sp, #264]
   4934c:      	fmul	d2, d0, d11
   49350:      	ldr	d0, [sp, #280]
   49354:      	fmul	d4, d0, d11
   49358:      	ldr	d0, [sp, #296]
   4935c:      	fmul	d1, d0, d11
   49360:      	b	0x48dfc <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x67c>
   49364:      	fsub	d7, d7, d5
   49368:      	fmadd	d0, d9, d7, d5
   4936c:      	str	d0, [sp, #400]
   49370:      	b	0x490f4 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x974>
   49374:      	adrp	x3, 0x62000 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xc58>
   49378:      	mov	x4, #23
   4937c:      	add	x3, x3, #2520    ; 0x629d8 "feedback outside limits"
   49380:      	b	0x49134 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x9b4>
   49384:      	fmov	d8, #1.00000000
   49388:      	b	0x48c20 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x4a0>
   4938c:      	ldr	d2, [sp, #264]
   49390:      	ldr	d4, [sp, #280]
   49394:      	ldr	d1, [sp, #296]
   49398:      	b	0x48dfc <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x67c>
   4939c:      	fmov	d9, #1.00000000
   493a0:      	b	0x4901c <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0x89c>
   493a4:      	str	d8, [sp, #560]
   493a8:      	str	d9, [sp, #568]
   493ac:      	str	d12, [sp, #592]
   493b0:      	str	d13, [sp, #600]
   493b4:      	str	d14, [sp, #608]
   493b8:      	str	d15, [sp, #616]
   493bc:      	bl	0x192d0 <$x+0xf80>    ; __stack_chk_fail@GLIBC_2.17
   493c0:      	mov	x19, x0
   493c4:      	str	d8, [sp, #560]
   493c8:      	str	d9, [sp, #568]
   493cc:      	str	d12, [sp, #592]
   493d0:      	str	d13, [sp, #600]
   493d4:      	str	d14, [sp, #608]
   493d8:      	str	d15, [sp, #616]
   493dc:      	cbz	x22, 0x493e8 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xc68>
   493e0:      	mov	x0, x22
   493e4:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   493e8:      	cbz	x21, 0x493f4 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xc74>
   493ec:      	mov	x0, x21
   493f0:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   493f4:      	mov	x0, x19
   493f8:      	bl	0x18b60 <$x+0x810>    ; _Unwind_Resume@GCC_3.0
   493fc:      	ldr	x2, [sp, #440]
   49400:      	add	x1, sp, #456
   49404:      	mov	x19, x0
   49408:      	cmp	x2, x1
   4940c:      	b.eq	0x493c4 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xc44>
   49410:      	ldr	x1, [sp, #456]
   49414:      	mov	x0, x2
   49418:      	add	x1, x1, #1    ; 0x62001 "hand_node.cpp:167] error initializing logging: "
   4941c:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   49420:      	b	0x493c4 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda0'(std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::SetBool_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::SetBool_Response_<std::allocator<void> > >&&)+0xc44>
   49424:      	nop
   49428:      	nop
   4942c:      	nop

0000000000049430 <XhandNode::XhandNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)::operator()(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >) const (.isra.0)>:
   49430:      	stp	x29, x30, [sp, #-64]!
   49434:      	adrp	x2, 0x8d000 <XhandNode::XhandNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)::operator()(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >) const (.isra.0)+0x114>
   49438:      	mov	x3, #34
   4943c:      	mov	x29, sp
   49440:      	stp	x19, x20, [sp, #16]
   49444:      	mov	x19, x0
   49448:      	mov	x20, x1
   4944c:      	stp	x21, x22, [sp, #32]
   49450:      	stp	x23, x24, [sp, #48]
   49454:      	sub	sp, sp, #512
   49458:      	add	x21, sp, #216
   4945c:      	ldr	x2, [x2, #4048]
   49460:      	add	x23, sp, #8
   49464:      	mov	x1, x23
   49468:      	add	x22, sp, #232
   4946c:      	ldr	x0, [x2]
   49470:      	str	x0, [sp, #504]
   49474:      	mov	x0, #0
   49478:      	mov	x2, #0
   4947c:      	mov	x0, x21
   49480:      	str	x3, [sp, #8]
   49484:      	str	x22, [sp, #216]
   49488:      	ldr	x24, [x19]
   4948c:      	bl	0x18be0 <$x+0x890>    ; std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_create(unsigned long&, unsigned long)@GLIBCXX_3.4.21
   49490:      	adrp	x1, 0x62000 <XhandNode::XhandNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)::operator()(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >) const (.isra.0)+0xc4>
   49494:      	add	x1, x1, #2720    ; 0x62aa0 "explicit passive release requested"
   49498:      	mov	x2, x0
   4949c:      	str	x2, [sp, #216]
   494a0:      	ldr	x0, [sp, #8]
   494a4:      	str	x0, [sp, #232]
   494a8:      	ldp	q0, q1, [x1]
   494ac:      	mov	x0, x24
   494b0:      	ldrh	w1, [x1, #32]
   494b4:      	strh	w1, [x2, #32]
   494b8:      	mov	x1, x21
   494bc:      	stp	q0, q1, [x2]
   494c0:      	ldr	x2, [sp, #8]
   494c4:      	str	x2, [sp, #224]
   494c8:      	ldr	x3, [sp, #216]
   494cc:      	strb	wzr, [x3, x2]
   494d0:      	bl	0x31070 <XhandNode::disarm(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
   494d4:      	ldr	x0, [sp, #216]
   494d8:      	cmp	x0, x22
   494dc:      	b.eq	0x494ec <XhandNode::XhandNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)::operator()(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >) const (.isra.0)+0xbc>
   494e0:      	ldr	x1, [sp, #232]
   494e4:      	add	x1, x1, #1    ; 0x62001 "hand_node.cpp:167] error initializing logging: "
   494e8:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   494ec:      	mov	x2, #288
   494f0:      	mov	w1, #0
   494f4:      	mov	x0, x21
   494f8:      	bl	0x18730 <$x+0x3e0>    ; memset@GLIBC_2.17
   494fc:      	ldr	x1, [x19]
   49500:      	mov	w11, #1
   49504:      	mov	w2, #2
   49508:      	mov	w8, #3
   4950c:      	mov	w10, #4
   49510:      	mov	w9, #5
   49514:      	mov	w7, #6
   49518:      	mov	w6, #7
   4951c:      	mov	w5, #8
   49520:      	mov	w4, #9
   49524:      	mov	w3, #10
   49528:      	mov	w0, #11
   4952c:      	strh	w11, [sp, #240]
   49530:      	add	x24, sp, #48
   49534:      	strh	w2, [sp, #264]
   49538:      	mov	x2, x21
   4953c:      	strh	w8, [sp, #288]
   49540:      	mov	x8, x24
   49544:      	strh	w10, [sp, #312]
   49548:      	strh	w9, [sp, #336]
   4954c:      	strh	w7, [sp, #360]
   49550:      	strh	w6, [sp, #384]
   49554:      	strh	w5, [sp, #408]
   49558:      	strh	w4, [sp, #432]
   4955c:      	strh	w3, [sp, #456]
   49560:      	strh	w0, [sp, #480]
   49564:      	ldr	x0, [x1, #1216]
   49568:      	ldrb	w1, [x1, #992]
   4956c:      	bl	0x19200 <$x+0xeb0>    ; xhand_control::XHandControl::send_command(unsigned char, HandCommand_t const&)
   49570:      	ldr	x0, [x20]
   49574:      	ldr	w1, [sp, #48]
   49578:      	cmp	w1, #0
   4957c:      	cset	w1, eq
   49580:      	strb	w1, [x0]
   49584:      	b.ne	0x496dc <XhandNode::XhandNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)::operator()(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >) const (.isra.0)+0x2ac>
   49588:      	mov	x3, #24
   4958c:      	add	x22, sp, #16
   49590:      	add	x21, sp, #32
   49594:      	mov	x1, x23
   49598:      	mov	x0, x22
   4959c:      	mov	x2, #0
   495a0:      	stp	x3, x21, [sp, #8]
   495a4:      	bl	0x18be0 <$x+0x890>    ; std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_create(unsigned long&, unsigned long)@GLIBCXX_3.4.21
   495a8:      	adrp	x1, 0x62000 <XhandNode::XhandNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)::operator()(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >) const (.isra.0)+0x1dc>
   495ac:      	add	x1, x1, #2760    ; 0x62ac8 "Passive command accepted"
   495b0:      	str	x0, [sp, #16]
   495b4:      	ldr	x2, [sp, #8]
   495b8:      	str	x2, [sp, #32]
   495bc:      	ldp	x2, x3, [x1]
   495c0:      	stp	x2, x3, [x0]
   495c4:      	ldr	x1, [x1, #16]
   495c8:      	str	x1, [x0, #16]
   495cc:      	ldp	x0, x1, [sp, #8]
   495d0:      	str	x0, [sp, #24]
   495d4:      	strb	wzr, [x1, x0]
   495d8:      	ldr	x0, [x20]
   495dc:      	mov	x1, x22
   495e0:      	add	x0, x0, #8    ; 0x6a008 "72737475767778798081828384858687888990919293949596979899"
   495e4:      	bl	0x19300 <$x+0xfb0>    ; std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_assign(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@G
   495e8:      	ldr	x0, [sp, #16]
   495ec:      	cmp	x0, x21
   495f0:      	b.eq	0x49600 <XhandNode::XhandNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)::operator()(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >) const (.isra.0)+0x1d0>
   495f4:      	ldr	x1, [sp, #32]
   495f8:      	add	x1, x1, #1    ; 0x62001 "hand_node.cpp:167] error initializing logging: "
   495fc:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   49600:      	ldr	x0, [x19]
   49604:      	ldr	x1, [x20]
   49608:      	add	x0, x0, #960    ; 0x6a3c0 .rodata
   4960c:      	add	x1, x1, #8    ; 0x62008 "de.cpp:167] error initializing logging: "
   49610:      	bl	0x19300 <$x+0xfb0>    ; std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_assign(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@G
   49614:      	ldr	x0, [x19]
   49618:      	bl	0x47830 <XhandNode::publish_status()>
   4961c:      	ldr	x0, [sp, #184]
   49620:      	add	x1, sp, #200
   49624:      	cmp	x0, x1
   49628:      	b.eq	0x49638 <XhandNode::XhandNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)::operator()(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >) const (.isra.0)+0x208>
   4962c:      	ldr	x1, [sp, #200]
   49630:      	add	x1, x1, #1    ; 0x62001 "hand_node.cpp:167] error initializing logging: "
   49634:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   49638:      	ldr	x0, [sp, #152]
   4963c:      	add	x1, sp, #168
   49640:      	cmp	x0, x1
   49644:      	b.eq	0x49654 <XhandNode::XhandNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)::operator()(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >) const (.isra.0)+0x224>
   49648:      	ldr	x1, [sp, #168]
   4964c:      	add	x1, x1, #1    ; 0x62001 "hand_node.cpp:167] error initializing logging: "
   49650:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   49654:      	ldr	x0, [sp, #120]
   49658:      	add	x1, sp, #136
   4965c:      	cmp	x0, x1
   49660:      	b.eq	0x49670 <XhandNode::XhandNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)::operator()(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >) const (.isra.0)+0x240>
   49664:      	ldr	x1, [sp, #136]
   49668:      	add	x1, x1, #1    ; 0x62001 "hand_node.cpp:167] error initializing logging: "
   4966c:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   49670:      	ldr	x0, [sp, #88]
   49674:      	add	x1, sp, #104
   49678:      	cmp	x0, x1
   4967c:      	b.eq	0x4968c <XhandNode::XhandNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)::operator()(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >) const (.isra.0)+0x25c>
   49680:      	ldr	x1, [sp, #104]
   49684:      	add	x1, x1, #1    ; 0x62001 "hand_node.cpp:167] error initializing logging: "
   49688:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   4968c:      	ldr	x0, [sp, #56]
   49690:      	add	x1, sp, #72
   49694:      	cmp	x0, x1
   49698:      	b.eq	0x496a8 <XhandNode::XhandNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)::operator()(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >) const (.isra.0)+0x278>
   4969c:      	ldr	x1, [sp, #72]
   496a0:      	add	x1, x1, #1    ; 0x62001 "hand_node.cpp:167] error initializing logging: "
   496a4:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   496a8:      	adrp	x0, 0x8d000 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x58>
   496ac:      	ldr	x0, [x0, #4048]
   496b0:      	ldr	x2, [sp, #504]
   496b4:      	ldr	x1, [x0]
   496b8:      	subs	x2, x2, x1
   496bc:      	mov	x1, #0
   496c0:      	b.ne	0x496fc <XhandNode::XhandNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)::operator()(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >) const (.isra.0)+0x2cc>
   496c4:      	add	sp, sp, #512
   496c8:      	ldp	x19, x20, [sp, #16]
   496cc:      	ldp	x21, x22, [sp, #32]
   496d0:      	ldp	x23, x24, [sp, #48]
   496d4:      	ldp	x29, x30, [sp], #64
   496d8:      	ret
   496dc:      	ldp	x1, x2, [sp, #56]
   496e0:      	add	x22, sp, #16
   496e4:      	add	x21, sp, #32
   496e8:      	mov	x0, x22
   496ec:      	str	x21, [sp, #16]
   496f0:      	add	x2, x1, x2
   496f4:      	bl	0x1ade0 <void std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_construct<char*>(char*, char*, std::forward_iterator_tag) (.constprop.0)>
   496f8:      	b	0x495d8 <XhandNode::XhandNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)::operator()(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >) const (.isra.0)+0x1a8>
   496fc:      	bl	0x192d0 <$x+0xf80>    ; __stack_chk_fail@GLIBC_2.17
   49700:      	ldr	x2, [sp, #16]
   49704:      	mov	x19, x0
   49708:      	cmp	x2, x21
   4970c:      	b.ne	0x4974c <XhandNode::XhandNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)::operator()(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >) const (.isra.0)+0x31c>
   49710:      	mov	x0, x24
   49714:      	bl	0x2e510 <xhand_control::ErrorStruct::~ErrorStruct()>
   49718:      	mov	x0, x19
   4971c:      	bl	0x18b60 <$x+0x810>    ; _Unwind_Resume@GCC_3.0
   49720:      	mov	x19, x0
   49724:      	b	0x49710 <XhandNode::XhandNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)::operator()(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >) const (.isra.0)+0x2e0>
   49728:      	ldr	x2, [sp, #216]
   4972c:      	mov	x19, x0
   49730:      	cmp	x2, x22
   49734:      	b.eq	0x49718 <XhandNode::XhandNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)::operator()(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >) const (.isra.0)+0x2e8>
   49738:      	ldr	x1, [sp, #232]
   4973c:      	mov	x0, x2
   49740:      	add	x1, x1, #1    ; 0x62001 "hand_node.cpp:167] error initializing logging: "
   49744:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   49748:      	b	0x49718 <XhandNode::XhandNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)::operator()(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >) const (.isra.0)+0x2e8>
   4974c:      	ldr	x1, [sp, #32]
   49750:      	mov	x0, x2
   49754:      	add	x1, x1, #1    ; 0x62001 "hand_node.cpp:167] error initializing logging: "
   49758:      	bl	0x18500 <$x+0x1b0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
   4975c:      	b	0x49710 <XhandNode::XhandNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)::operator()(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >) const (.isra.0)+0x2e0>

0000000000049760 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)>:
   49760:      	sub	sp, sp, #80
   49764:      	mov	x3, x1
   49768:      	adrp	x4, 0x8d000 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x118>
   4976c:      	mov	x1, sp
   49770:      	movi	v0.4s, #0
   49774:      	stp	x29, x30, [sp, #32]
   49778:      	add	x29, sp, #32
   4977c:      	ldr	x4, [x4, #4048]
   49780:      	stp	x19, x20, [sp, #48]
   49784:      	ldr	x19, [x3, #8]
   49788:      	str	x21, [sp, #64]
   4978c:      	ldr	x5, [x4]
   49790:      	str	x5, [sp, #24]
   49794:      	mov	x5, #0
   49798:      	str	q0, [x3]
   4979c:      	ldr	q1, [x2]
   497a0:      	str	q0, [x2]
   497a4:      	str	q1, [sp]
   497a8:      	bl	0x49430 <XhandNode::XhandNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)::operator()(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >) const (.isra.0)>
   497ac:      	ldr	x20, [sp, #8]
   497b0:      	cbz	x20, 0x497d8 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x78>
   497b4:      	adrp	x21, 0x8d000 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x164>
   497b8:      	ldr	x0, [x21, #4008]
   497bc:      	ldrb	w0, [x0]
   497c0:      	cbz	w0, 0x498f4 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x194>
   497c4:      	ldr	w0, [x20, #8]
   497c8:      	sub	w1, w0, #1
   497cc:      	str	w1, [x20, #8]
   497d0:      	cmp	w0, #1
   497d4:      	b.eq	0x49830 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0xd0>
   497d8:      	cbz	x19, 0x49800 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0xa0>
   497dc:      	adrp	x21, 0x8d000 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x18c>
   497e0:      	ldr	x0, [x21, #4008]
   497e4:      	ldrb	w0, [x0]
   497e8:      	cbz	w0, 0x498e4 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x184>
   497ec:      	ldr	w0, [x19, #8]
   497f0:      	sub	w1, w0, #1
   497f4:      	str	w1, [x19, #8]
   497f8:      	cmp	w0, #1
   497fc:      	b.eq	0x49874 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x114>
   49800:      	adrp	x0, 0x8d000 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x1b0>
   49804:      	ldr	x0, [x0, #4048]
   49808:      	ldr	x2, [sp, #24]
   4980c:      	ldr	x1, [x0]
   49810:      	subs	x2, x2, x1
   49814:      	mov	x1, #0
   49818:      	b.ne	0x49924 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x1c4>
   4981c:      	ldp	x29, x30, [sp, #32]
   49820:      	ldp	x19, x20, [sp, #48]
   49824:      	ldr	x21, [sp, #64]
   49828:      	add	sp, sp, #80
   4982c:      	ret
   49830:      	ldr	x1, [x20]
   49834:      	mov	x0, x20
   49838:      	ldr	x1, [x1, #16]
   4983c:      	blr	x1
   49840:      	ldr	x21, [x21, #4008]
   49844:      	ldrb	w0, [x21]
   49848:      	cbz	w0, 0x49904 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x1a4>
   4984c:      	ldr	w0, [x20, #12]
   49850:      	sub	w1, w0, #1
   49854:      	str	w1, [x20, #12]
   49858:      	cmp	w0, #1
   4985c:      	b.ne	0x497d8 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x78>
   49860:      	ldr	x1, [x20]
   49864:      	mov	x0, x20
   49868:      	ldr	x1, [x1, #24]
   4986c:      	blr	x1
   49870:      	b	0x497d8 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x78>
   49874:      	ldr	x1, [x19]
   49878:      	mov	x0, x19
   4987c:      	ldr	x1, [x1, #16]
   49880:      	blr	x1
   49884:      	ldr	x21, [x21, #4008]
   49888:      	ldrb	w0, [x21]
   4988c:      	cbz	w0, 0x49914 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x1b4>
   49890:      	ldr	w0, [x19, #12]
   49894:      	sub	w1, w0, #1
   49898:      	str	w1, [x19, #12]
   4989c:      	cmp	w0, #1
   498a0:      	b.ne	0x49800 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0xa0>
   498a4:      	adrp	x0, 0x8d000 <void rclcpp::experimental::IntraProcessManager::add_shared_msg_to_buffers<statistics_msgs::msg::MetricsMessage_<std::allocator<void> >, std::allocator<void>, std::default_delete<statistics_msgs::msg::MetricsMessage_<std::allocator<void> > >, statistics_msgs::msg::MetricsMessage_<std::allocator<void> > >(std::shared_ptr<statistics_msgs::msg::MetricsMessage_<std::allocator<void> > const>, std::vector<unsigned long, std::allocator<unsigned long> >)+0x64>
   498a8:      	ldr	x0, [x0, #4048]
   498ac:      	ldr	x2, [sp, #24]
   498b0:      	ldr	x1, [x0]
   498b4:      	subs	x2, x2, x1
   498b8:      	mov	x1, #0
   498bc:      	b.ne	0x49924 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x1c4>
   498c0:      	ldr	x1, [x19]
   498c4:      	mov	x0, x19
   498c8:      	ldp	x29, x30, [sp, #32]
   498cc:      	ldp	x19, x20, [sp, #48]
   498d0:      	ldr	x1, [x1, #24]
   498d4:      	ldr	x21, [sp, #64]
   498d8:      	mov	x16, x1
   498dc:      	add	sp, sp, #80
   498e0:      	br	x16
   498e4:      	add	x1, x19, #8
   498e8:      	mov	w0, #-1
   498ec:      	bl	0x61620 <__aarch64_ldadd4_acq_rel>
   498f0:      	b	0x497f8 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x98>
   498f4:      	add	x1, x20, #8
   498f8:      	mov	w0, #-1
   498fc:      	bl	0x61620 <__aarch64_ldadd4_acq_rel>
   49900:      	b	0x497d0 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x70>
   49904:      	add	x1, x20, #12
   49908:      	mov	w0, #-1
   4990c:      	bl	0x61620 <__aarch64_ldadd4_acq_rel>
   49910:      	b	0x49858 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0xf8>
   49914:      	add	x1, x19, #12
   49918:      	mov	w0, #-1
   4991c:      	bl	0x61620 <__aarch64_ldadd4_acq_rel>
   49920:      	b	0x4989c <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x13c>
   49924:      	bl	0x192d0 <$x+0xf80>    ; __stack_chk_fail@GLIBC_2.17
   49928:      	ldr	x1, [sp, #8]
   4992c:      	mov	x20, x0
   49930:      	cbz	x1, 0x4993c <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x1dc>
   49934:      	mov	x0, x1
   49938:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   4993c:      	cbz	x19, 0x49948 <std::_Function_handler<void (std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >), XhandNode::XhandNode()::'lambda1'(std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >)>::_M_invoke(std::_Any_data const&, std::shared_ptr<std_srvs::srv::Trigger_Request_<std::allocator<void> > >&&, std::shared_ptr<std_srvs::srv::Trigger_Response_<std::allocator<void> > >&&)+0x1e8>
   49940:      	mov	x0, x19
   49944:      	bl	0x30dd0 <std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release()>
   49948:      	mov	x0, x20
   4994c:      	bl	0x18b60 <$x+0x810>    ; _Unwind_Resume@GCC_3.0
