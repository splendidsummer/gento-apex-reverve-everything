
xhand_probe:	file format elf64-littleaarch64

Disassembly of section .text:

00000000000051b0 <main>:
    51b0:      	stp	x29, x30, [sp, #-96]!
    51b4:      	mov	x29, sp
    51b8:      	stp	x23, x24, [sp, #48]
    51bc:      	sub	sp, sp, #1280
    51c0:      	str	xzr, [sp, #1024]
    51c4:      	adrp	x2, 0x20000 <main+0x80>
    51c8:      	mov	x23, x1
    51cc:      	ldr	x2, [x2, #4088]
    51d0:      	ldr	x1, [x2]
    51d4:      	str	x1, [sp, #1272]
    51d8:      	mov	x1, #0
    51dc:      	cmp	w0, #3
    51e0:      	b.eq	0x5230 <main+0x80>
    51e4:      	adrp	x0, 0x20000 <main+0xa0>
    51e8:      	mov	w2, #2
    51ec:      	adrp	x1, 0xd000 <main+0x5c>
    51f0:      	add	x1, x1, #2176    ; 0xd880 "Usage: xhand_probe --read-only /dev/serial/by-id/DEVICE
"
    51f4:      	ldr	x0, [x0, #4080]
    51f8:      	str	w2, [sp, #8]
    51fc:      	bl	0x4c60 <$x+0x220>    ; std::basic_ostream<char, std::char_traits<char> >& std::operator<< <std::char_traits<char> >(std::basic_ostream<char, std::char_traits<char> >&, char const*)@GLIBCXX_3.4
    5200:      	adrp	x0, 0x20000 <main+0xbc>
    5204:      	ldr	x0, [x0, #4088]
    5208:      	ldr	x2, [sp, #1272]
    520c:      	ldr	x1, [x0]
    5210:      	subs	x2, x2, x1
    5214:      	mov	x1, #0
    5218:      	b.ne	0x5ac0 <main+0x910>
    521c:      	ldr	w0, [sp, #8]
    5220:      	add	sp, sp, #1280
    5224:      	ldp	x23, x24, [sp, #48]
    5228:      	ldp	x29, x30, [sp], #96
    522c:      	ret
    5230:      	ldr	x1, [x23, #8]
    5234:      	str	x28, [sp, #1368]
    5238:      	add	x28, sp, #872
    523c:      	str	x19, [sp, #1296]
    5240:      	mov	x0, x28
    5244:      	str	x20, [sp, #1304]
    5248:      	str	x21, [sp, #1312]
    524c:      	str	x22, [sp, #1320]
    5250:      	str	x25, [sp, #1344]
    5254:      	str	x26, [sp, #1352]
    5258:      	str	x27, [sp, #1360]
    525c:      	bl	0x6120 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.1)>
    5260:      	adrp	x1, 0xd000 <main+0xd0>
    5264:      	mov	x0, x28
    5268:      	add	x1, x1, #2136    ; 0xd858 "--read-only"
    526c:      	bl	0x4e00 <$x+0x3c0>    ; std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::compare(char const*) const@GLIBCXX_3.4.21
    5270:      	cbz	w0, 0x597c <main+0x7cc>
    5274:      	ldr	x0, [sp, #872]
    5278:      	add	x1, sp, #888
    527c:      	cmp	x0, x1
    5280:      	b.eq	0x5a9c <main+0x8ec>
    5284:      	mov	w19, #1
    5288:      	ldr	x1, [sp, #888]
    528c:      	add	x1, x1, #1
    5290:      	bl	0x4ae0 <$x+0xa0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
    5294:      	cbnz	w19, 0x5a9c <main+0x8ec>
    5298:      	ldr	x1, [x23, #16]
    529c:      	add	x21, sp, #1072
    52a0:      	mov	x0, x21
    52a4:      	bl	0x6120 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.1)>
    52a8:      	add	x0, sp, #64
    52ac:      	mov	x1, x21
    52b0:      	str	x0, [sp, #24]
    52b4:      	bl	0x6f50 <apex_xhand::SerialGuard::SerialGuard(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)>
    52b8:      	ldr	x0, [sp, #1072]
    52bc:      	add	x19, sp, #1088
    52c0:      	cmp	x0, x19
    52c4:      	b.eq	0x52d4 <main+0x124>
    52c8:      	ldr	x1, [sp, #1088]
    52cc:      	add	x1, x1, #1
    52d0:      	bl	0x4ae0 <$x+0xa0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
    52d4:      	add	x20, sp, #672
    52d8:      	mov	x0, x20
    52dc:      	bl	0x4d20 <$x+0x2e0>    ; xhand_control::XHandControl::XHandControl()
    52e0:      	ldr	x1, [x23, #16]
    52e4:      	mov	x0, x21
    52e8:      	bl	0x6120 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.1)>
    52ec:      	add	x25, sp, #504
    52f0:      	mov	w2, #50880
    52f4:      	mov	x8, x25
    52f8:      	mov	x1, x21
    52fc:      	mov	x0, x20
    5300:      	movk	w2, #45, lsl #16
    5304:      	bl	0x4df0 <$x+0x3b0>    ; xhand_control::XHandControl::open_serial(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, unsigned int)
    5308:      	ldr	x0, [sp, #1072]
    530c:      	cmp	x0, x19
    5310:      	b.eq	0x5320 <main+0x170>
    5314:      	ldr	x1, [sp, #1088]
    5318:      	add	x1, x1, #1
    531c:      	bl	0x4ae0 <$x+0xa0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
    5320:      	ldr	w0, [sp, #504]
    5324:      	cbnz	w0, 0x5bf8 <main+0xa48>
    5328:      	ldr	w0, [sp, #64]
    532c:      	mov	x1, #21516
    5330:      	bl	0x4e90 <$x+0x450>    ; ioctl@GLIBC_2.17
    5334:      	cbnz	w0, 0x5bc8 <main+0xa18>
    5338:      	mov	w1, #1
    533c:      	add	x8, sp, #88
    5340:      	mov	x0, x20
    5344:      	strb	w1, [sp, #68]
    5348:      	bl	0x4ef0 <$x+0x4b0>    ; xhand_control::XHandControl::list_hands_id()
    534c:      	ldp	x1, x0, [sp, #88]
    5350:      	sub	x0, x0, x1
    5354:      	cmp	x0, #1
    5358:      	b.ne	0x5d14 <main+0xb64>
    535c:      	ldrb	w22, [x1]
    5360:      	cmp	w22, #255
    5364:      	b.eq	0x5d14 <main+0xb64>
    5368:      	mov	x8, x28
    536c:      	mov	w1, w22
    5370:      	mov	x0, x20
    5374:      	bl	0x4af0 <$x+0xb0>    ; xhand_control::XHandControl::get_hand_type[abi:cxx11](unsigned char)
    5378:      	mov	x8, x21
    537c:      	mov	w1, w22
    5380:      	mov	x0, x20
    5384:      	bl	0x4d30 <$x+0x2f0>    ; xhand_control::XHandControl::get_serial_number[abi:cxx11](unsigned char)
    5388:      	ldr	w1, [sp, #872]
    538c:      	ldr	w0, [sp, #1072]
    5390:      	orr	w0, w1, w0
    5394:      	str	w0, [sp, #8]
    5398:      	cbnz	w0, 0x5e18 <main+0xc68>
    539c:      	ldr	x0, [sp, #1048]
    53a0:      	cmp	x0, #1
    53a4:      	b.ne	0x5e18 <main+0xc68>
    53a8:      	ldr	x0, [sp, #1248]
    53ac:      	cbz	x0, 0x5e18 <main+0xc68>
    53b0:      	ldr	x0, [sp, #1040]
    53b4:      	ldrb	w0, [x0]
    53b8:      	bl	0x4ee0 <$x+0x4a0>    ; toupper@GLIBC_2.17
    53bc:      	mov	w27, w0
    53c0:      	cmp	w27, #76
    53c4:      	mov	w0, #82
    53c8:      	ccmp	w27, w0, #4, ne
    53cc:      	b.ne	0x5de8 <main+0xc38>
    53d0:      	add	x26, sp, #144
    53d4:      	adrp	x1, 0xd000 <main+0x244>
    53d8:      	mov	x0, x26
    53dc:      	add	x1, x1, #2416    ; 0xd970 "port"
    53e0:      	strb	wzr, [sp, #144]
    53e4:      	str	xzr, [sp, #152]
    53e8:      	bl	0xa0e0 <void nlohmann::detail::external_constructor<(nlohmann::detail::value_t)3>::construct<nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >, char [5], 0>(nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >&, char const (&) [5])>
    53ec:      	add	x0, sp, #176
    53f0:      	mov	w1, #0
    53f4:      	str	x0, [sp, #32]
    53f8:      	str	xzr, [sp, #160]
    53fc:      	strb	wzr, [sp, #168]
    5400:      	str	xzr, [sp, #176]
    5404:      	bl	0x7860 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
    5408:      	mov	w1, #3
    540c:      	mov	x0, #32
    5410:      	strb	w1, [sp, #168]
    5414:      	bl	0x4b00 <$x+0xc0>    ; operator new(unsigned long)@GLIBCXX_3.4
    5418:      	ldr	x24, [x23, #16]
    541c:      	add	x3, x0, #16
    5420:      	str	x3, [x0]
    5424:      	mov	x19, x0
    5428:      	str	x3, [sp, #16]
    542c:      	cbz	x24, 0x5ae8 <main+0x938>
    5430:      	mov	x0, x24
    5434:      	bl	0x4e60 <$x+0x420>    ; strlen@GLIBC_2.17
    5438:      	str	x0, [sp, #72]
    543c:      	mov	x23, x0
    5440:      	cmp	x0, #15
    5444:      	ldr	x3, [sp, #16]
    5448:      	b.hi	0x59e8 <main+0x838>
    544c:      	cmp	x0, #1
    5450:      	b.ne	0x59e0 <main+0x830>
    5454:      	ldrb	w0, [x24]
    5458:      	strb	w0, [x19, #16]
    545c:      	ldr	x5, [x19]
    5460:      	add	x23, sp, #384
    5464:      	ldr	x2, [sp, #72]
    5468:      	str	x2, [x19, #8]
    546c:      	mov	x1, x26
    5470:      	mov	x0, x23
    5474:      	mov	w4, #2
    5478:      	mov	w3, #1
    547c:      	strb	wzr, [x5, x2]
    5480:      	mov	x2, #2
    5484:      	stp	x19, xzr, [sp, #176]
    5488:      	bl	0x9860 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::basic_json(std::initializer_list<nlohmann::detail::json_ref<nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > > > >, bool, nlohmann::detail::value_t)>
    548c:      	add	x24, sp, #200
    5490:      	mov	w1, #0
    5494:      	mov	x0, x24
    5498:      	strb	wzr, [sp, #192]
    549c:      	str	xzr, [sp, #200]
    54a0:      	str	xzr, [sp, #400]
    54a4:      	bl	0x7860 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
    54a8:      	mov	w1, #3
    54ac:      	mov	x0, #32
    54b0:      	strb	w1, [sp, #192]
    54b4:      	bl	0x4b00 <$x+0xc0>    ; operator new(unsigned long)@GLIBCXX_3.4
    54b8:      	adrp	x2, 0xd000 <main+0x328>
    54bc:      	add	x2, x2, #2424    ; 0xd978 "hand_id"
    54c0:      	mov	x5, x0
    54c4:      	mov	x6, #7
    54c8:      	add	x0, x0, #16
    54cc:      	mov	w7, #6
    54d0:      	ldr	w1, [x2]
    54d4:      	and	x22, x22, #0xff
    54d8:      	ldur	w8, [x2, #3]
    54dc:      	mov	w4, #2
    54e0:      	str	w1, [x5, #16]
    54e4:      	mov	w3, #1
    54e8:      	stp	x0, x6, [x5]
    54ec:      	add	x1, sp, #192
    54f0:      	add	x0, sp, #408
    54f4:      	stur	w8, [x5, #19]
    54f8:      	mov	x2, #2
    54fc:      	strb	wzr, [x5, #23]
    5500:      	stp	x5, xzr, [sp, #200]
    5504:      	strb	w7, [sp, #216]
    5508:      	stp	x22, xzr, [sp, #224]
    550c:      	bl	0x9860 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::basic_json(std::initializer_list<nlohmann::detail::json_ref<nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > > > >, bool, nlohmann::detail::value_t)>
    5510:      	add	x19, sp, #240
    5514:      	adrp	x1, 0xd000 <main+0x384>
    5518:      	mov	x0, x19
    551c:      	add	x1, x1, #2432    ; 0xd980 "side"
    5520:      	strb	wzr, [sp, #240]
    5524:      	str	xzr, [sp, #248]
    5528:      	str	xzr, [sp, #424]
    552c:      	bl	0xa0e0 <void nlohmann::detail::external_constructor<(nlohmann::detail::value_t)3>::construct<nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >, char [5], 0>(nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >&, char const (&) [5])>
    5530:      	cmp	w27, #76
    5534:      	add	x1, sp, #272
    5538:      	adrp	x0, 0xd000 <main+0x3a8>
    553c:      	adrp	x22, 0xd000 <main+0x3ac>
    5540:      	add	x0, x0, #2128    ; 0xd850 "right"
    5544:      	add	x22, x22, #2120    ; 0xd848 "left"
    5548:      	csel	x22, x22, x0, eq
    554c:      	mov	x0, x1
    5550:      	str	x1, [sp, #40]
    5554:      	mov	w1, #0
    5558:      	str	xzr, [sp, #256]
    555c:      	strb	wzr, [sp, #264]
    5560:      	str	xzr, [sp, #272]
    5564:      	bl	0x7860 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
    5568:      	mov	w1, #3
    556c:      	mov	x0, #32
    5570:      	strb	w1, [sp, #264]
    5574:      	bl	0x4b00 <$x+0xc0>    ; operator new(unsigned long)@GLIBCXX_3.4
    5578:      	mov	x5, x0
    557c:      	mov	x0, x22
    5580:      	add	x26, x5, #16
    5584:      	str	x5, [sp, #16]
    5588:      	str	x26, [x5]
    558c:      	bl	0x4e60 <$x+0x420>    ; strlen@GLIBC_2.17
    5590:      	mov	x1, x22
    5594:      	mov	x22, x0
    5598:      	mov	x2, x22
    559c:      	mov	x0, x26
    55a0:      	bl	0x4c30 <$x+0x1f0>    ; memcpy@GLIBC_2.17
    55a4:      	ldr	x5, [sp, #16]
    55a8:      	stp	x5, xzr, [sp, #272]
    55ac:      	mov	x1, x19
    55b0:      	add	x0, sp, #432
    55b4:      	mov	w4, #2
    55b8:      	str	x22, [x5, #8]
    55bc:      	mov	w3, #1
    55c0:      	strb	wzr, [x26, x22]
    55c4:      	mov	x2, #2
    55c8:      	bl	0x9860 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::basic_json(std::initializer_list<nlohmann::detail::json_ref<nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > > > >, bool, nlohmann::detail::value_t)>
    55cc:      	add	x0, sp, #296
    55d0:      	mov	w1, #0
    55d4:      	str	x0, [sp, #48]
    55d8:      	strb	wzr, [sp, #288]
    55dc:      	str	xzr, [sp, #296]
    55e0:      	str	xzr, [sp, #448]
    55e4:      	bl	0x7860 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
    55e8:      	mov	w1, #3
    55ec:      	mov	x0, #32
    55f0:      	strb	w1, [sp, #288]
    55f4:      	bl	0x4b00 <$x+0xc0>    ; operator new(unsigned long)@GLIBCXX_3.4
    55f8:      	adrp	x3, 0xd000 <main+0x468>
    55fc:      	add	x3, x3, #2440    ; 0xd988 "serial_number"
    5600:      	mov	x2, x0
    5604:      	add	x4, x0, #16
    5608:      	mov	x5, #13
    560c:      	add	x0, sp, #320
    5610:      	ldr	x1, [x3]
    5614:      	str	x4, [x2]
    5618:      	str	x1, [x2, #16]
    561c:      	mov	w1, #0
    5620:      	ldur	x3, [x3, #5]
    5624:      	stur	x3, [x4, #5]
    5628:      	str	x5, [x2, #8]
    562c:      	strb	wzr, [x2, #29]
    5630:      	str	x0, [sp, #56]
    5634:      	stp	x2, xzr, [sp, #296]
    5638:      	strb	wzr, [sp, #312]
    563c:      	str	xzr, [sp, #320]
    5640:      	bl	0x7860 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
    5644:      	mov	w1, #3
    5648:      	mov	x0, #32
    564c:      	strb	w1, [sp, #312]
    5650:      	bl	0x4b00 <$x+0xc0>    ; operator new(unsigned long)@GLIBCXX_3.4
    5654:      	ldr	x1, [sp, #1240]
    5658:      	add	x3, x0, #16
    565c:      	ldr	x22, [sp, #1248]
    5660:      	str	x3, [x0]
    5664:      	mov	x19, x0
    5668:      	mov	x26, x1
    566c:      	cmn	x1, x22
    5670:      	ccmp	x1, #0, #0, ne
    5674:      	b.eq	0x5af4 <main+0x944>
    5678:      	str	x22, [sp, #72]
    567c:      	cmp	x22, #15
    5680:      	b.hi	0x5a4c <main+0x89c>
    5684:      	cmp	x22, #1
    5688:      	b.ne	0x5a44 <main+0x894>
    568c:      	ldrb	w0, [x1]
    5690:      	strb	w0, [x19, #16]
    5694:      	ldr	x6, [x19]
    5698:      	add	x1, sp, #288
    569c:      	ldr	x5, [sp, #72]
    56a0:      	str	x5, [x19, #8]
    56a4:      	add	x0, sp, #456
    56a8:      	mov	w4, #2
    56ac:      	mov	w3, #1
    56b0:      	mov	x2, #2
    56b4:      	strb	wzr, [x6, x5]
    56b8:      	stp	x19, xzr, [sp, #320]
    56bc:      	bl	0x9860 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::basic_json(std::initializer_list<nlohmann::detail::json_ref<nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > > > >, bool, nlohmann::detail::value_t)>
    56c0:      	add	x19, sp, #344
    56c4:      	mov	w1, #0
    56c8:      	mov	x0, x19
    56cc:      	strb	wzr, [sp, #336]
    56d0:      	str	xzr, [sp, #344]
    56d4:      	str	xzr, [sp, #472]
    56d8:      	bl	0x7860 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
    56dc:      	mov	w1, #3
    56e0:      	mov	x0, #32
    56e4:      	strb	w1, [sp, #336]
    56e8:      	bl	0x4b00 <$x+0xc0>    ; operator new(unsigned long)@GLIBCXX_3.4
    56ec:      	adrp	x2, 0xd000 <main+0x55c>
    56f0:      	add	x2, x2, #2456    ; 0xd998 "sdk_version"
    56f4:      	mov	x1, x0
    56f8:      	add	x3, x0, #16
    56fc:      	mov	x4, #11
    5700:      	add	x8, sp, #112
    5704:      	ldr	x5, [x2]
    5708:      	str	x3, [x1]
    570c:      	ldur	w2, [x2, #7]
    5710:      	mov	x0, x20
    5714:      	str	x5, [x1, #16]
    5718:      	stur	w2, [x3, #7]
    571c:      	str	x4, [x1, #8]
    5720:      	strb	wzr, [x1, #27]
    5724:      	stp	x1, xzr, [sp, #344]
    5728:      	bl	0x4a70 <$x+0x30>    ; xhand_control::XHandControl::get_sdk_version[abi:cxx11]() const
    572c:      	add	x26, sp, #368
    5730:      	mov	w1, #0
    5734:      	mov	x0, x26
    5738:      	strb	wzr, [sp, #360]
    573c:      	str	xzr, [sp, #368]
    5740:      	bl	0x7860 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
    5744:      	mov	w1, #3
    5748:      	mov	x0, #32
    574c:      	strb	w1, [sp, #360]
    5750:      	bl	0x4b00 <$x+0xc0>    ; operator new(unsigned long)@GLIBCXX_3.4
    5754:      	ldr	x1, [sp, #112]
    5758:      	add	x3, sp, #128
    575c:      	add	x2, x0, #16
    5760:      	str	x2, [x0]
    5764:      	str	x3, [sp, #16]
    5768:      	cmp	x1, x3
    576c:      	b.eq	0x5a7c <main+0x8cc>
    5770:      	ldr	x2, [sp, #128]
    5774:      	str	x1, [x0]
    5778:      	str	x2, [x0, #16]
    577c:      	ldr	x5, [sp, #120]
    5780:      	str	x5, [x0, #8]
    5784:      	ldr	x2, [sp, #16]
    5788:      	add	x1, sp, #336
    578c:      	mov	w4, #2
    5790:      	mov	w3, #1
    5794:      	stp	x2, xzr, [sp, #112]
    5798:      	mov	x2, #2
    579c:      	strb	wzr, [sp, #128]
    57a0:      	stp	x0, xzr, [sp, #368]
    57a4:      	add	x0, sp, #480
    57a8:      	bl	0x9860 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::basic_json(std::initializer_list<nlohmann::detail::json_ref<nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > > > >, bool, nlohmann::detail::value_t)>
    57ac:      	add	x0, sp, #72
    57b0:      	mov	x1, x23
    57b4:      	mov	x27, x0
    57b8:      	mov	w4, #2
    57bc:      	mov	w3, #1
    57c0:      	mov	x2, #5
    57c4:      	str	xzr, [sp, #496]
    57c8:      	bl	0x9860 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::basic_json(std::initializer_list<nlohmann::detail::json_ref<nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > > > >, bool, nlohmann::detail::value_t)>
    57cc:      	mov	x22, x25
    57d0:      	sub	x22, x22, #24
    57d4:      	mov	x0, x22
    57d8:      	ldrb	w1, [x0], #8
    57dc:      	bl	0x7860 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
    57e0:      	cmp	x22, x23
    57e4:      	b.ne	0x57d0 <main+0x620>
    57e8:      	ldrb	w1, [sp, #360]
    57ec:      	mov	x0, x26
    57f0:      	bl	0x7860 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
    57f4:      	ldrb	w1, [sp, #336]
    57f8:      	mov	x0, x19
    57fc:      	bl	0x7860 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
    5800:      	ldr	x1, [sp, #16]
    5804:      	ldr	x0, [sp, #112]
    5808:      	cmp	x0, x1
    580c:      	b.eq	0x581c <main+0x66c>
    5810:      	ldr	x1, [sp, #128]
    5814:      	add	x1, x1, #1
    5818:      	bl	0x4ae0 <$x+0xa0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
    581c:      	ldrb	w1, [sp, #312]
    5820:      	adrp	x19, 0x20000 <main+0x6dc>
    5824:      	ldr	x0, [sp, #56]
    5828:      	bl	0x7860 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
    582c:      	ldrb	w1, [sp, #288]
    5830:      	ldr	x0, [sp, #48]
    5834:      	bl	0x7860 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
    5838:      	ldrb	w1, [sp, #264]
    583c:      	ldr	x0, [sp, #40]
    5840:      	bl	0x7860 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
    5844:      	ldrb	w1, [sp, #240]
    5848:      	add	x0, sp, #248
    584c:      	bl	0x7860 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
    5850:      	ldrb	w1, [sp, #216]
    5854:      	add	x0, sp, #224
    5858:      	bl	0x7860 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
    585c:      	ldrb	w1, [sp, #192]
    5860:      	mov	x0, x24
    5864:      	bl	0x7860 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
    5868:      	ldrb	w1, [sp, #168]
    586c:      	ldr	x0, [sp, #32]
    5870:      	bl	0x7860 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
    5874:      	ldrb	w1, [sp, #144]
    5878:      	add	x0, sp, #152
    587c:      	bl	0x7860 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
    5880:      	ldr	x0, [x19, #3992]
    5884:      	adrp	x1, 0xd000 <main+0x6f4>
    5888:      	mov	x2, #21
    588c:      	add	x1, x1, #2472    ; 0xd9a8 "APEX_XHAND_DISCOVERY "
    5890:      	bl	0x4e30 <$x+0x3f0>    ; std::basic_ostream<char, std::char_traits<char> >& std::__ostream_insert<char, std::char_traits<char> >(std::basic_ostream<char, std::char_traits<char> >&, char const*, long)@GLIBC
    5894:      	mov	x8, x23
    5898:      	mov	x0, x27
    589c:      	mov	w4, #0
    58a0:      	mov	w3, #0
    58a4:      	mov	w2, #32
    58a8:      	mov	w1, #-1
    58ac:      	bl	0xd450 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::dump(int, char, bool, nlohmann::detail::error_handler_t) const>
    58b0:      	ldp	x1, x2, [sp, #384]
    58b4:      	ldr	x0, [x19, #3992]
    58b8:      	bl	0x4e30 <$x+0x3f0>    ; std::basic_ostream<char, std::char_traits<char> >& std::__ostream_insert<char, std::char_traits<char> >(std::basic_ostream<char, std::char_traits<char> >&, char const*, long)@GLIBC
    58bc:      	mov	x19, x0
    58c0:      	ldr	x0, [x0]
    58c4:      	ldur	x0, [x0, #-24]
    58c8:      	add	x0, x19, x0
    58cc:      	ldr	x22, [x0, #240]
    58d0:      	cbz	x22, 0x5ae4 <main+0x934>
    58d4:      	ldrb	w0, [x22, #56]
    58d8:      	cbz	w0, 0x5a1c <main+0x86c>
    58dc:      	ldrb	w1, [x22, #67]
    58e0:      	mov	x0, x19
    58e4:      	bl	0x4c50 <$x+0x210>    ; std::basic_ostream<char, std::char_traits<char> >::put(char)@GLIBCXX_3.4
    58e8:      	bl	0x4c10 <$x+0x1d0>    ; std::basic_ostream<char, std::char_traits<char> >::flush()@GLIBCXX_3.4
    58ec:      	ldr	x0, [sp, #384]
    58f0:      	add	x1, sp, #400
    58f4:      	cmp	x0, x1
    58f8:      	b.eq	0x5908 <main+0x758>
    58fc:      	ldr	x1, [sp, #400]
    5900:      	add	x1, x1, #1
    5904:      	bl	0x4ae0 <$x+0xa0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
    5908:      	ldrb	w1, [sp, #72]
    590c:      	add	x0, sp, #80
    5910:      	bl	0x7860 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
    5914:      	mov	x0, x21
    5918:      	bl	0x7120 <std::pair<xhand_control::ErrorStruct, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >::~pair()>
    591c:      	mov	x0, x28
    5920:      	bl	0x7120 <std::pair<xhand_control::ErrorStruct, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >::~pair()>
    5924:      	ldr	x0, [sp, #88]
    5928:      	cbz	x0, 0x5938 <main+0x788>
    592c:      	ldr	x1, [sp, #104]
    5930:      	sub	x1, x1, x0
    5934:      	bl	0x4ae0 <$x+0xa0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
    5938:      	mov	x0, x25
    593c:      	bl	0x7060 <xhand_control::ErrorStruct::~ErrorStruct()>
    5940:      	mov	x0, x20
    5944:      	bl	0x4eb0 <$x+0x470>    ; xhand_control::XHandControl::close_device()
    5948:      	mov	x0, x20
    594c:      	bl	0x4db0 <$x+0x370>    ; xhand_control::XHandControl::~XHandControl()
    5950:      	ldr	x0, [sp, #24]
    5954:      	bl	0x7020 <apex_xhand::SerialGuard::~SerialGuard()>
    5958:      	ldr	x19, [sp, #1296]
    595c:      	ldr	x20, [sp, #1304]
    5960:      	ldr	x21, [sp, #1312]
    5964:      	ldr	x22, [sp, #1320]
    5968:      	ldr	x25, [sp, #1344]
    596c:      	ldr	x26, [sp, #1352]
    5970:      	ldr	x27, [sp, #1360]
    5974:      	ldr	x28, [sp, #1368]
    5978:      	b	0x5200 <main+0x50>
    597c:      	ldr	x1, [x23, #16]
    5980:      	add	x21, sp, #1072
    5984:      	mov	x0, x21
    5988:      	bl	0x6120 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) (.constprop.1)>
    598c:      	mov	x2, #0
    5990:      	mov	x0, x21
    5994:      	adrp	x1, 0xd000 <main+0x804>
    5998:      	mov	x3, #18
    599c:      	add	x1, x1, #2152    ; 0xd868 "/dev/serial/by-id/"
    59a0:      	bl	0x4b10 <$x+0xd0>    ; std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::rfind(char const*, unsigned long, unsigned long) const@GLIBCXX_3.4.21
    59a4:      	ldr	x2, [sp, #1072]
    59a8:      	cmp	x0, #0
    59ac:      	add	x1, sp, #1088
    59b0:      	cset	w19, ne
    59b4:      	cmp	x2, x1
    59b8:      	b.eq	0x59cc <main+0x81c>
    59bc:      	ldr	x1, [sp, #1088]
    59c0:      	mov	x0, x2
    59c4:      	add	x1, x1, #1
    59c8:      	bl	0x4ae0 <$x+0xa0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
    59cc:      	ldr	x0, [sp, #872]
    59d0:      	add	x1, sp, #888
    59d4:      	cmp	x0, x1
    59d8:      	b.eq	0x5294 <main+0xe4>
    59dc:      	b	0x5288 <main+0xd8>
    59e0:      	cbz	x0, 0x545c <main+0x2ac>
    59e4:      	b	0x5a08 <main+0x858>
    59e8:      	add	x1, sp, #72
    59ec:      	mov	x0, x19
    59f0:      	mov	x2, #0
    59f4:      	bl	0x4ce0 <$x+0x2a0>    ; std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_create(unsigned long&, unsigned long)@GLIBCXX_3.4.21
    59f8:      	mov	x3, x0
    59fc:      	str	x0, [x19]
    5a00:      	ldr	x1, [sp, #72]
    5a04:      	str	x1, [x19, #16]
    5a08:      	mov	x2, x23
    5a0c:      	mov	x1, x24
    5a10:      	mov	x0, x3
    5a14:      	bl	0x4c30 <$x+0x1f0>    ; memcpy@GLIBC_2.17
    5a18:      	b	0x545c <main+0x2ac>
    5a1c:      	mov	x0, x22
    5a20:      	bl	0x4be0 <$x+0x1a0>    ; std::ctype<char>::_M_widen_init() const@GLIBCXX_3.4.11
    5a24:      	ldr	x1, [x22]
    5a28:      	adrp	x0, 0x6000 <main+0x87c>
    5a2c:      	add	x0, x0, #1424
    5a30:      	ldr	x2, [x1, #48]
    5a34:      	cmp	x2, x0
    5a38:      	b.ne	0x5a88 <main+0x8d8>
    5a3c:      	mov	w1, #10
    5a40:      	b	0x58e0 <main+0x730>
    5a44:      	cbz	x22, 0x5694 <main+0x4e4>
    5a48:      	b	0x5a68 <main+0x8b8>
    5a4c:      	add	x1, sp, #72
    5a50:      	mov	x2, #0
    5a54:      	bl	0x4ce0 <$x+0x2a0>    ; std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_create(unsigned long&, unsigned long)@GLIBCXX_3.4.21
    5a58:      	mov	x3, x0
    5a5c:      	str	x0, [x19]
    5a60:      	ldr	x1, [sp, #72]
    5a64:      	str	x1, [x19, #16]
    5a68:      	mov	x2, x22
    5a6c:      	mov	x1, x26
    5a70:      	mov	x0, x3
    5a74:      	bl	0x4c30 <$x+0x1f0>    ; memcpy@GLIBC_2.17
    5a78:      	b	0x5694 <main+0x4e4>
    5a7c:      	ldp	x2, x3, [sp, #128]
    5a80:      	stp	x2, x3, [x0, #16]
    5a84:      	b	0x577c <main+0x5cc>
    5a88:      	mov	x0, x22
    5a8c:      	mov	w1, #10
    5a90:      	blr	x2
    5a94:      	and	w1, w0, #0xff
    5a98:      	b	0x58e0 <main+0x730>
    5a9c:      	ldr	x19, [sp, #1296]
    5aa0:      	ldr	x20, [sp, #1304]
    5aa4:      	ldr	x21, [sp, #1312]
    5aa8:      	ldr	x22, [sp, #1320]
    5aac:      	ldr	x25, [sp, #1344]
    5ab0:      	ldr	x26, [sp, #1352]
    5ab4:      	ldr	x27, [sp, #1360]
    5ab8:      	ldr	x28, [sp, #1368]
    5abc:      	b	0x51e4 <main+0x34>
    5ac0:      	str	x19, [sp, #1296]
    5ac4:      	str	x20, [sp, #1304]
    5ac8:      	str	x21, [sp, #1312]
    5acc:      	str	x22, [sp, #1320]
    5ad0:      	str	x25, [sp, #1344]
    5ad4:      	str	x26, [sp, #1352]
    5ad8:      	str	x27, [sp, #1360]
    5adc:      	str	x28, [sp, #1368]
    5ae0:      	bl	0x4ea0 <$x+0x460>    ; __stack_chk_fail@GLIBC_2.17
    5ae4:      	bl	0x4b70 <$x+0x130>    ; std::__throw_bad_cast()@GLIBCXX_3.4
    5ae8:      	adrp	x0, 0xd000 <main+0x958>
    5aec:      	add	x0, x0, #2056    ; 0xd808 "basic_string::_M_construct null not valid"
    5af0:      	bl	0x4a80 <$x+0x40>    ; std::__throw_logic_error(char const*)@GLIBCXX_3.4
    5af4:      	adrp	x0, 0xd000 <main+0x964>
    5af8:      	add	x0, x0, #2056    ; 0xd808 "basic_string::_M_construct null not valid"
    5afc:      	bl	0x4a80 <$x+0x40>    ; std::__throw_logic_error(char const*)@GLIBCXX_3.4
    5b00:      	mov	x2, x0
    5b04:      	mov	x23, x1
    5b08:      	ldrb	w1, [sp, #312]
    5b0c:      	mov	x22, x2
    5b10:      	ldr	x0, [sp, #56]
    5b14:      	bl	0x7860 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
    5b18:      	ldrb	w1, [sp, #288]
    5b1c:      	ldr	x0, [sp, #48]
    5b20:      	bl	0x7860 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
    5b24:      	ldrb	w1, [sp, #264]
    5b28:      	mov	x19, x22
    5b2c:      	ldr	x0, [sp, #40]
    5b30:      	bl	0x7860 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
    5b34:      	ldrb	w1, [sp, #240]
    5b38:      	add	x0, sp, #248
    5b3c:      	bl	0x7860 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
    5b40:      	ldrb	w1, [sp, #216]
    5b44:      	add	x0, sp, #224
    5b48:      	mov	x22, x19
    5b4c:      	bl	0x7860 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
    5b50:      	ldrb	w1, [sp, #192]
    5b54:      	mov	x0, x24
    5b58:      	bl	0x7860 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
    5b5c:      	ldrb	w1, [sp, #168]
    5b60:      	ldr	x0, [sp, #32]
    5b64:      	bl	0x7860 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
    5b68:      	ldrb	w1, [sp, #144]
    5b6c:      	add	x0, sp, #152
    5b70:      	bl	0x7860 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
    5b74:      	mov	x0, x21
    5b78:      	mov	x19, x23
    5b7c:      	mov	x21, x22
    5b80:      	bl	0x7120 <std::pair<xhand_control::ErrorStruct, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >::~pair()>
    5b84:      	mov	x0, x28
    5b88:      	bl	0x7120 <std::pair<xhand_control::ErrorStruct, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >::~pair()>
    5b8c:      	ldr	x0, [sp, #88]
    5b90:      	ldr	x1, [sp, #104]
    5b94:      	sub	x1, x1, x0
    5b98:      	cbz	x0, 0x5c34 <main+0xa84>
    5b9c:      	bl	0x4ae0 <$x+0xa0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
    5ba0:      	b	0x5c34 <main+0xa84>
    5ba4:      	mov	x22, x0
    5ba8:      	mov	x23, x1
    5bac:      	b	0x5b24 <main+0x974>
    5bb0:      	mov	x19, x0
    5bb4:      	mov	x23, x1
    5bb8:      	b	0x5b40 <main+0x990>
    5bbc:      	mov	x21, x0
    5bc0:      	mov	x19, x1
    5bc4:      	b	0x5b84 <main+0x9d4>
    5bc8:      	mov	x0, #16
    5bcc:      	bl	0x4ba0 <$x+0x160>    ; __cxa_allocate_exception@CXXABI_1.3
    5bd0:      	adrp	x1, 0xd000 <main+0xa40>
    5bd4:      	mov	x22, x0
    5bd8:      	add	x1, x1, #2240    ; 0xd8c0 "Cannot claim exclusive serial access"
    5bdc:      	bl	0x4b30 <$x+0xf0>    ; std::runtime_error::runtime_error(char const*)@GLIBCXX_3.4.21
    5be0:      	adrp	x2, 0x20000 <main+0xa9c>
    5be4:      	adrp	x1, 0x20000 <main+0xaa0>
    5be8:      	mov	x0, x22
    5bec:      	ldr	x2, [x2, #4024]
    5bf0:      	ldr	x1, [x1, #4064]
    5bf4:      	bl	0x4ca0 <$x+0x260>    ; __cxa_throw@CXXABI_1.3
    5bf8:      	mov	x0, #16
    5bfc:      	bl	0x4ba0 <$x+0x160>    ; __cxa_allocate_exception@CXXABI_1.3
    5c00:      	add	x1, sp, #512
    5c04:      	mov	x22, x0
    5c08:      	bl	0x4b40 <$x+0x100>    ; std::runtime_error::runtime_error(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)@GLIBCXX_3.4.21
    5c0c:      	adrp	x2, 0x20000 <main+0xac8>
    5c10:      	adrp	x1, 0x20000 <main+0xacc>
    5c14:      	mov	x0, x22
    5c18:      	ldr	x2, [x2, #4024]
    5c1c:      	ldr	x1, [x1, #4064]
    5c20:      	bl	0x4ca0 <$x+0x260>    ; __cxa_throw@CXXABI_1.3
    5c24:      	mov	x21, x0
    5c28:      	mov	x19, x1
    5c2c:      	mov	x0, x22
    5c30:      	bl	0x4de0 <$x+0x3a0>    ; __cxa_free_exception@CXXABI_1.3
    5c34:      	mov	x0, x25
    5c38:      	mov	x22, x21
    5c3c:      	bl	0x7060 <xhand_control::ErrorStruct::~ErrorStruct()>
    5c40:      	mov	x0, x20
    5c44:      	bl	0x4eb0 <$x+0x470>    ; xhand_control::XHandControl::close_device()
    5c48:      	mov	x0, x20
    5c4c:      	bl	0x4db0 <$x+0x370>    ; xhand_control::XHandControl::~XHandControl()
    5c50:      	ldr	x0, [sp, #24]
    5c54:      	bl	0x7020 <apex_xhand::SerialGuard::~SerialGuard()>
    5c58:      	mov	x0, x22
    5c5c:      	mov	x1, x19
    5c60:      	cmp	x1, #1
    5c64:      	b.ne	0x5d10 <main+0xb60>
    5c68:      	adrp	x20, 0x20000 <main+0xb24>
    5c6c:      	bl	0x4a90 <$x+0x50>    ; __cxa_begin_catch@CXXABI_1.3
    5c70:      	mov	x19, x0
    5c74:      	adrp	x1, 0xd000 <main+0xae4>
    5c78:      	ldr	x0, [x20, #4080]
    5c7c:      	add	x1, x1, #2496    ; 0xd9c0 "XHAND discovery failed: "
    5c80:      	mov	x2, #24
    5c84:      	bl	0x4e30 <$x+0x3f0>    ; std::basic_ostream<char, std::char_traits<char> >& std::__ostream_insert<char, std::char_traits<char> >(std::basic_ostream<char, std::char_traits<char> >&, char const*, long)@GLIBC
    5c88:      	ldr	x1, [x19]
    5c8c:      	mov	x0, x19
    5c90:      	ldr	x1, [x1, #16]
    5c94:      	blr	x1
    5c98:      	mov	x1, x0
    5c9c:      	ldr	x0, [x20, #4080]
    5ca0:      	bl	0x4c60 <$x+0x220>    ; std::basic_ostream<char, std::char_traits<char> >& std::operator<< <std::char_traits<char> >(std::basic_ostream<char, std::char_traits<char> >&, char const*)@GLIBCXX_3.4
    5ca4:      	mov	w3, #10
    5ca8:      	add	x1, sp, #88
    5cac:      	mov	x2, #1
    5cb0:      	strb	w3, [sp, #88]
    5cb4:      	bl	0x4e30 <$x+0x3f0>    ; std::basic_ostream<char, std::char_traits<char> >& std::__ostream_insert<char, std::char_traits<char> >(std::basic_ostream<char, std::char_traits<char> >&, char const*, long)@GLIBC
    5cb8:      	bl	0x4d40 <$x+0x300>    ; __cxa_end_catch@CXXABI_1.3
    5cbc:      	mov	w0, #1
    5cc0:      	str	w0, [sp, #8]
    5cc4:      	b	0x5958 <main+0x7a8>
    5cc8:      	b	0x5c24 <main+0xa74>
    5ccc:      	ldr	x2, [sp, #1072]
    5cd0:      	mov	x22, x0
    5cd4:      	mov	x21, x1
    5cd8:      	cmp	x2, x19
    5cdc:      	b.eq	0x5cf0 <main+0xb40>
    5ce0:      	ldr	x1, [sp, #1088]
    5ce4:      	mov	x0, x2
    5ce8:      	add	x1, x1, #1
    5cec:      	bl	0x4ae0 <$x+0xa0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
    5cf0:      	mov	x19, x21
    5cf4:      	b	0x5c40 <main+0xa90>
    5cf8:      	mov	x22, x0
    5cfc:      	mov	x19, x1
    5d00:      	b	0x5c40 <main+0xa90>
    5d04:      	mov	x19, x0
    5d08:      	bl	0x4d40 <$x+0x300>    ; __cxa_end_catch@CXXABI_1.3
    5d0c:      	mov	x0, x19
    5d10:      	bl	0x4cc0 <$x+0x280>    ; _Unwind_Resume@GCC_3.0
    5d14:      	mov	x0, #16
    5d18:      	bl	0x4ba0 <$x+0x160>    ; __cxa_allocate_exception@CXXABI_1.3
    5d1c:      	adrp	x1, 0xd000 <main+0xb8c>
    5d20:      	mov	x22, x0
    5d24:      	add	x1, x1, #2280    ; 0xd8e8 "Expected exactly one XHAND on this adapter"
    5d28:      	bl	0x4b30 <$x+0xf0>    ; std::runtime_error::runtime_error(char const*)@GLIBCXX_3.4.21
    5d2c:      	adrp	x2, 0x20000 <main+0xbe8>
    5d30:      	adrp	x1, 0x20000 <main+0xbec>
    5d34:      	mov	x0, x22
    5d38:      	ldr	x2, [x2, #4024]
    5d3c:      	ldr	x1, [x1, #4064]
    5d40:      	bl	0x4ca0 <$x+0x260>    ; __cxa_throw@CXXABI_1.3
    5d44:      	mov	x21, x0
    5d48:      	mov	x19, x1
    5d4c:      	b	0x5b8c <main+0x9dc>
    5d50:      	mov	x21, x0
    5d54:      	mov	x19, x1
    5d58:      	b	0x5c34 <main+0xa84>
    5d5c:      	mov	x21, x0
    5d60:      	mov	x19, x1
    5d64:      	mov	x0, x22
    5d68:      	bl	0x4de0 <$x+0x3a0>    ; __cxa_free_exception@CXXABI_1.3
    5d6c:      	b	0x5b8c <main+0x9dc>
    5d70:      	ldr	x3, [sp, #384]
    5d74:      	add	x2, sp, #400
    5d78:      	mov	x22, x0
    5d7c:      	mov	x23, x1
    5d80:      	cmp	x3, x2
    5d84:      	b.eq	0x5d98 <main+0xbe8>
    5d88:      	ldr	x1, [sp, #400]
    5d8c:      	mov	x0, x3
    5d90:      	add	x1, x1, #1
    5d94:      	bl	0x4ae0 <$x+0xa0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
    5d98:      	ldrb	w1, [sp, #72]
    5d9c:      	add	x0, sp, #80
    5da0:      	bl	0x7860 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
    5da4:      	b	0x5b74 <main+0x9c4>
    5da8:      	mov	x19, x0
    5dac:      	mov	x0, x19
    5db0:      	b	0x5d10 <main+0xb60>
    5db4:      	b	0x5c60 <main+0xab0>
    5db8:      	mov	x22, x0
    5dbc:      	mov	x23, x1
    5dc0:      	mov	x0, x19
    5dc4:      	mov	x1, #32
    5dc8:      	bl	0x4ae0 <$x+0xa0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
    5dcc:      	b	0x5b24 <main+0x974>
    5dd0:      	mov	x22, x0
    5dd4:      	mov	x23, x1
    5dd8:      	b	0x5b5c <main+0x9ac>
    5ddc:      	mov	x22, x0
    5de0:      	mov	x23, x1
    5de4:      	b	0x5b74 <main+0x9c4>
    5de8:      	mov	x0, #16
    5dec:      	bl	0x4ba0 <$x+0x160>    ; __cxa_allocate_exception@CXXABI_1.3
    5df0:      	adrp	x1, 0xd000 <main+0xc60>
    5df4:      	mov	x19, x0
    5df8:      	add	x1, x1, #2368    ; 0xd940 "Unknown hand type; not guessing by port order"
    5dfc:      	bl	0x4b30 <$x+0xf0>    ; std::runtime_error::runtime_error(char const*)@GLIBCXX_3.4.21
    5e00:      	adrp	x2, 0x20000 <main+0xcbc>
    5e04:      	adrp	x1, 0x20000 <main+0xcc0>
    5e08:      	mov	x0, x19
    5e0c:      	ldr	x2, [x2, #4024]
    5e10:      	ldr	x1, [x1, #4064]
    5e14:      	bl	0x4ca0 <$x+0x260>    ; __cxa_throw@CXXABI_1.3
    5e18:      	mov	x0, #16
    5e1c:      	bl	0x4ba0 <$x+0x160>    ; __cxa_allocate_exception@CXXABI_1.3
    5e20:      	adrp	x1, 0xd000 <main+0xc90>
    5e24:      	mov	x19, x0
    5e28:      	add	x1, x1, #2328    ; 0xd918 "Cannot read hand side and serial number"
    5e2c:      	bl	0x4b30 <$x+0xf0>    ; std::runtime_error::runtime_error(char const*)@GLIBCXX_3.4.21
    5e30:      	adrp	x2, 0x20000 <main+0xcec>
    5e34:      	adrp	x1, 0x20000 <main+0xcf0>
    5e38:      	mov	x0, x19
    5e3c:      	ldr	x2, [x2, #4024]
    5e40:      	ldr	x1, [x1, #4064]
    5e44:      	bl	0x4ca0 <$x+0x260>    ; __cxa_throw@CXXABI_1.3
    5e48:      	mov	x22, x0
    5e4c:      	mov	x23, x1
    5e50:      	mov	x0, x19
    5e54:      	bl	0x4de0 <$x+0x3a0>    ; __cxa_free_exception@CXXABI_1.3
    5e58:      	b	0x5b74 <main+0x9c4>
    5e5c:      	b	0x5e48 <main+0xc98>
    5e60:      	mov	x22, x0
    5e64:      	mov	x19, x1
    5e68:      	b	0x5c50 <main+0xaa0>
    5e6c:      	ldr	x3, [sp, #1072]
    5e70:      	add	x2, sp, #1088
    5e74:      	mov	x20, x0
    5e78:      	mov	x19, x1
    5e7c:      	cmp	x3, x2
    5e80:      	b.eq	0x5e94 <main+0xce4>
    5e84:      	ldr	x1, [sp, #1088]
    5e88:      	mov	x0, x3
    5e8c:      	add	x1, x1, #1
    5e90:      	bl	0x4ae0 <$x+0xa0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
    5e94:      	mov	x0, x20
    5e98:      	mov	x1, x19
    5e9c:      	b	0x5c60 <main+0xab0>
    5ea0:      	mov	x22, x0
    5ea4:      	mov	x23, x1
    5ea8:      	mov	x0, x19
    5eac:      	mov	x1, #32
    5eb0:      	bl	0x4ae0 <$x+0xa0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
    5eb4:      	b	0x5b74 <main+0x9c4>
    5eb8:      	ldr	x2, [sp, #872]
    5ebc:      	add	x1, sp, #888
    5ec0:      	mov	x19, x0
    5ec4:      	cmp	x2, x1
    5ec8:      	b.eq	0x5d0c <main+0xb5c>
    5ecc:      	ldr	x1, [sp, #888]
    5ed0:      	mov	x0, x2
    5ed4:      	add	x1, x1, #1
    5ed8:      	bl	0x4ae0 <$x+0xa0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
    5edc:      	mov	x0, x19
    5ee0:      	b	0x5d10 <main+0xb60>
    5ee4:      	mov	x22, x0
    5ee8:      	mov	x23, x1
    5eec:      	b	0x5d98 <main+0xbe8>
    5ef0:      	mov	x27, x0
    5ef4:      	mov	x23, x1
    5ef8:      	mov	x22, x25
    5efc:      	mov	x4, #5
    5f00:      	sub	x22, x22, #24
    5f04:      	str	x4, [sp, #8]
    5f08:      	mov	x0, x22
    5f0c:      	ldrb	w1, [x0], #8
    5f10:      	bl	0x7860 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
    5f14:      	ldr	x4, [sp, #8]
    5f18:      	subs	x4, x4, #1
    5f1c:      	b.ne	0x5f00 <main+0xd50>
    5f20:      	mov	x3, x27
    5f24:      	mov	x2, x23
    5f28:      	ldrb	w1, [sp, #360]
    5f2c:      	mov	x0, x26
    5f30:      	mov	x22, x3
    5f34:      	mov	x23, x2
    5f38:      	bl	0x7860 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
    5f3c:      	ldrb	w1, [sp, #336]
    5f40:      	mov	x0, x19
    5f44:      	bl	0x7860 <nlohmann::basic_json<std::map, std::vector, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool, long, unsigned long, double, std::allocator, nlohmann::adl_serializer, std::vector<unsigned char, std::allocator<unsigned char> > >::json_value::destroy(nlohmann::detail::value_t)>
    5f48:      	ldr	x1, [sp, #16]
    5f4c:      	ldr	x0, [sp, #112]
    5f50:      	cmp	x0, x1
    5f54:      	b.eq	0x5f64 <main+0xdb4>
    5f58:      	ldr	x1, [sp, #128]
    5f5c:      	add	x1, x1, #1
    5f60:      	bl	0x4ae0 <$x+0xa0>    ; operator delete(void*, unsigned long)@CXXABI_1.3.9
    5f64:      	mov	x2, x22
    5f68:      	b	0x5b08 <main+0x958>
    5f6c:      	mov	x3, x0
    5f70:      	mov	x2, x1
    5f74:      	b	0x5f28 <main+0xd78>
    5f78:      	mov	x22, x0
    5f7c:      	mov	x23, x1
    5f80:      	add	x0, sp, #128
    5f84:      	str	x0, [sp, #16]
    5f88:      	b	0x5f48 <main+0xd98>
    5f8c:      	nop
