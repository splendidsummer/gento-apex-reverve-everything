
wujihand_driver/wujihand_driver_node:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000069570 <void wujihandcpp::device::DataTuple<wujihandcpp::data::hand::Handedness, wujihandcpp::data::hand::FirmwareVersion, wujihandcpp::data::hand::FirmwareDate, wujihandcpp::data::hand::FullSystemFirmwareVersion, wujihandcpp::data::hand::ProductSNPart1, wujihandcpp::data::hand::ProductSNPart2, wujihandcpp::data::hand::ProductSNPart3, wujihandcpp::data::hand::ProductSNPart4, wujihandcpp::data::hand::ProductSNPart5, wujihandcpp::data::hand::ProductSNPart6, wujihandcpp::data::hand::SystemTime, wujihandcpp::data::hand::Temperature, wujihandcpp::data::hand::InputVoltage, wujihandcpp::data::hand::RPdoDirectlyDistribute, wujihandcpp::data::hand::TPdoProactivelyReport, wujihandcpp::data::hand::PdoEnabled, wujihandcpp::data::hand::RPdoId, wujihandcpp::data::hand::TPdoId, wujihandcpp::data::hand::PdoInterval, wujihandcpp::data::hand::RPdoTriggerOffset, wujihandcpp::data::hand::TPdoTriggerOffset>::iterate_internal<8, wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::StorageInitializer&, wujihandcpp::data::hand::ProductSNPart5, wujihandcpp::data::hand::ProductSNPart6, wujihandcpp::data::hand::SystemTime, wujihandcpp::data::hand::Temperature, wujihandcpp::data::hand::InputVoltage, wujihandcpp::data::hand::RPdoDirectlyDistribute, wujihandcpp::data::hand::TPdoProactivelyReport, wujihandcpp::data::hand::PdoEnabled, wujihandcpp::data::hand::RPdoId, wujihandcpp::data::hand::TPdoId, wujihandcpp::data::hand::PdoInterval, wujihandcpp::data::hand::RPdoTriggerOffset, wujihandcpp::data::hand::TPdoTriggerOffset>(wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::StorageInitializer&)>:
   69570:      	stp	x29, x30, [sp, #-32]!
   69574:      	mov	x2, #0
   69578:      	mov	w1, #0
   6957c:      	mov	x29, sp
   69580:      	str	x19, [sp, #16]
   69584:      	mov	x19, x0
   69588:      	mov	x0, #20994
   6958c:      	movk	x0, #517, lsl #16
   69590:      	ldp	w4, w3, [x19, #12]
   69594:      	bfxil	x2, x0, #0, #32
   69598:      	ldr	x0, [x19]
   6959c:      	cbz	w3, 0x695bc <void wujihandcpp::device::DataTuple<wujihandcpp::data::hand::Handedness, wujihandcpp::data::hand::FirmwareVersion, wujihandcpp::data::hand::FirmwareDate, wujihandcpp::data::hand::FullSystemFirmwareVersion, wujihandcpp::data::hand::ProductSNPart1, wujihandcpp::data::hand::ProductSNPart2, wujihandcpp::data::hand::ProductSNPart3, wujihandcpp::data::hand::ProductSNPart4, wujihandcpp::data::hand::ProductSNPart5, wujihandcpp::data::hand::ProductSNPart6, wujihandcpp::data::hand::SystemTime, wujihandcpp::data::hand::Temperature, wujihandcpp::data::hand::InputVoltage, wujihandcpp::data::hand::RPdoDirectlyDistribute, wujihandcpp::data::hand::TPdoProactivelyReport, wujihandcpp::data::hand::PdoEnabled, wujihandcpp::data::hand::RPdoId, wujihandcpp::data::hand::TPdoId, wujihandcpp::data::hand::PdoInterval, wujihandcpp::data::hand::RPdoTriggerOffset, wujihandcpp::data::hand::TPdoTriggerOffset>::iterate_internal<8, wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::StorageInitializer&, wujihandcpp::data::hand::ProductSNPart5, wujihandcpp::data::hand::ProductSNPart6, wujihandcpp::data::hand::SystemTime, wujihandcpp::data::hand::Temperature, wujihandcpp::data::hand::InputVoltage, wujihandcpp::data::hand::RPdoDirectlyDistribute, wujihandcpp::data::hand::TPdoProactivelyReport, wujihandcpp::data::hand::PdoEnabled, wujihandcpp::data::hand::RPdoId, wujihandcpp::data::hand::TPdoId, wujihandcpp::data::hand::PdoInterval, wujihandcpp::data::hand::RPdoTriggerOffset, wujihandcpp::data::hand::TPdoTriggerOffset>(wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::StorageInitializer&)+0x4c>
   695a0:      	ubfx	x5, x4, #8, #8
   695a4:      	and	w3, w3, #0xff
   695a8:      	and	w4, w4, #0xff
   695ac:      	ldr	w1, [x19, #8]
   695b0:      	madd	w3, w5, w3, w4
   695b4:      	lsr	x1, x1, x3
   695b8:      	and	w1, w1, #0x1
   695bc:      	bfi	x2, x1, #32, #30
   695c0:      	mov	w1, #8
   695c4:      	bl	0x1cec0 <$x+0x2e0>    ; wujihandcpp::protocol::Handler::init_storage_info(int, wujihandcpp::protocol::Handler::StorageInfo)
   695c8:      	ldp	w4, w3, [x19, #12]
   695cc:      	mov	x0, #20994
   695d0:      	movk	x0, #518, lsl #16
   695d4:      	mov	x2, #0
   695d8:      	bfxil	x2, x0, #0, #32
   695dc:      	mov	w1, #0
   695e0:      	ldr	x0, [x19]
   695e4:      	cbz	w3, 0x69604 <void wujihandcpp::device::DataTuple<wujihandcpp::data::hand::Handedness, wujihandcpp::data::hand::FirmwareVersion, wujihandcpp::data::hand::FirmwareDate, wujihandcpp::data::hand::FullSystemFirmwareVersion, wujihandcpp::data::hand::ProductSNPart1, wujihandcpp::data::hand::ProductSNPart2, wujihandcpp::data::hand::ProductSNPart3, wujihandcpp::data::hand::ProductSNPart4, wujihandcpp::data::hand::ProductSNPart5, wujihandcpp::data::hand::ProductSNPart6, wujihandcpp::data::hand::SystemTime, wujihandcpp::data::hand::Temperature, wujihandcpp::data::hand::InputVoltage, wujihandcpp::data::hand::RPdoDirectlyDistribute, wujihandcpp::data::hand::TPdoProactivelyReport, wujihandcpp::data::hand::PdoEnabled, wujihandcpp::data::hand::RPdoId, wujihandcpp::data::hand::TPdoId, wujihandcpp::data::hand::PdoInterval, wujihandcpp::data::hand::RPdoTriggerOffset, wujihandcpp::data::hand::TPdoTriggerOffset>::iterate_internal<8, wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::StorageInitializer&, wujihandcpp::data::hand::ProductSNPart5, wujihandcpp::data::hand::ProductSNPart6, wujihandcpp::data::hand::SystemTime, wujihandcpp::data::hand::Temperature, wujihandcpp::data::hand::InputVoltage, wujihandcpp::data::hand::RPdoDirectlyDistribute, wujihandcpp::data::hand::TPdoProactivelyReport, wujihandcpp::data::hand::PdoEnabled, wujihandcpp::data::hand::RPdoId, wujihandcpp::data::hand::TPdoId, wujihandcpp::data::hand::PdoInterval, wujihandcpp::data::hand::RPdoTriggerOffset, wujihandcpp::data::hand::TPdoTriggerOffset>(wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::StorageInitializer&)+0x94>
   695e8:      	ubfx	x5, x4, #8, #8
   695ec:      	and	w3, w3, #0xff
   695f0:      	and	w4, w4, #0xff
   695f4:      	ldr	w1, [x19, #8]
   695f8:      	madd	w3, w5, w3, w4
   695fc:      	lsr	x1, x1, x3
   69600:      	and	w1, w1, #0x1
   69604:      	bfi	x2, x1, #32, #30
   69608:      	mov	w1, #9
   6960c:      	bl	0x1cec0 <$x+0x2e0>    ; wujihandcpp::protocol::Handler::init_storage_info(int, wujihandcpp::protocol::Handler::StorageInfo)
   69610:      	ldp	w4, w3, [x19, #12]
   69614:      	mov	x0, #21002
   69618:      	movk	x0, #513, lsl #16
   6961c:      	mov	x2, #0
   69620:      	bfxil	x2, x0, #0, #32
   69624:      	mov	w1, #0
   69628:      	ldr	x0, [x19]
   6962c:      	cbz	w3, 0x6964c <void wujihandcpp::device::DataTuple<wujihandcpp::data::hand::Handedness, wujihandcpp::data::hand::FirmwareVersion, wujihandcpp::data::hand::FirmwareDate, wujihandcpp::data::hand::FullSystemFirmwareVersion, wujihandcpp::data::hand::ProductSNPart1, wujihandcpp::data::hand::ProductSNPart2, wujihandcpp::data::hand::ProductSNPart3, wujihandcpp::data::hand::ProductSNPart4, wujihandcpp::data::hand::ProductSNPart5, wujihandcpp::data::hand::ProductSNPart6, wujihandcpp::data::hand::SystemTime, wujihandcpp::data::hand::Temperature, wujihandcpp::data::hand::InputVoltage, wujihandcpp::data::hand::RPdoDirectlyDistribute, wujihandcpp::data::hand::TPdoProactivelyReport, wujihandcpp::data::hand::PdoEnabled, wujihandcpp::data::hand::RPdoId, wujihandcpp::data::hand::TPdoId, wujihandcpp::data::hand::PdoInterval, wujihandcpp::data::hand::RPdoTriggerOffset, wujihandcpp::data::hand::TPdoTriggerOffset>::iterate_internal<8, wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::StorageInitializer&, wujihandcpp::data::hand::ProductSNPart5, wujihandcpp::data::hand::ProductSNPart6, wujihandcpp::data::hand::SystemTime, wujihandcpp::data::hand::Temperature, wujihandcpp::data::hand::InputVoltage, wujihandcpp::data::hand::RPdoDirectlyDistribute, wujihandcpp::data::hand::TPdoProactivelyReport, wujihandcpp::data::hand::PdoEnabled, wujihandcpp::data::hand::RPdoId, wujihandcpp::data::hand::TPdoId, wujihandcpp::data::hand::PdoInterval, wujihandcpp::data::hand::RPdoTriggerOffset, wujihandcpp::data::hand::TPdoTriggerOffset>(wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::StorageInitializer&)+0xdc>
   69630:      	ubfx	x5, x4, #8, #8
   69634:      	and	w3, w3, #0xff
   69638:      	and	w4, w4, #0xff
   6963c:      	ldr	w1, [x19, #8]
   69640:      	madd	w3, w5, w3, w4
   69644:      	lsr	x1, x1, x3
   69648:      	and	w1, w1, #0x1
   6964c:      	bfi	x2, x1, #32, #30
   69650:      	mov	w1, #10
   69654:      	bl	0x1cec0 <$x+0x2e0>    ; wujihandcpp::protocol::Handler::init_storage_info(int, wujihandcpp::protocol::Handler::StorageInfo)
   69658:      	ldp	w4, w3, [x19, #12]
   6965c:      	mov	x0, #21002
   69660:      	movk	x0, #521, lsl #16
   69664:      	mov	x2, #0
   69668:      	bfxil	x2, x0, #0, #32
   6966c:      	mov	w1, #0
   69670:      	ldr	x0, [x19]
   69674:      	cbz	w3, 0x69694 <void wujihandcpp::device::DataTuple<wujihandcpp::data::hand::Handedness, wujihandcpp::data::hand::FirmwareVersion, wujihandcpp::data::hand::FirmwareDate, wujihandcpp::data::hand::FullSystemFirmwareVersion, wujihandcpp::data::hand::ProductSNPart1, wujihandcpp::data::hand::ProductSNPart2, wujihandcpp::data::hand::ProductSNPart3, wujihandcpp::data::hand::ProductSNPart4, wujihandcpp::data::hand::ProductSNPart5, wujihandcpp::data::hand::ProductSNPart6, wujihandcpp::data::hand::SystemTime, wujihandcpp::data::hand::Temperature, wujihandcpp::data::hand::InputVoltage, wujihandcpp::data::hand::RPdoDirectlyDistribute, wujihandcpp::data::hand::TPdoProactivelyReport, wujihandcpp::data::hand::PdoEnabled, wujihandcpp::data::hand::RPdoId, wujihandcpp::data::hand::TPdoId, wujihandcpp::data::hand::PdoInterval, wujihandcpp::data::hand::RPdoTriggerOffset, wujihandcpp::data::hand::TPdoTriggerOffset>::iterate_internal<8, wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::StorageInitializer&, wujihandcpp::data::hand::ProductSNPart5, wujihandcpp::data::hand::ProductSNPart6, wujihandcpp::data::hand::SystemTime, wujihandcpp::data::hand::Temperature, wujihandcpp::data::hand::InputVoltage, wujihandcpp::data::hand::RPdoDirectlyDistribute, wujihandcpp::data::hand::TPdoProactivelyReport, wujihandcpp::data::hand::PdoEnabled, wujihandcpp::data::hand::RPdoId, wujihandcpp::data::hand::TPdoId, wujihandcpp::data::hand::PdoInterval, wujihandcpp::data::hand::RPdoTriggerOffset, wujihandcpp::data::hand::TPdoTriggerOffset>(wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::StorageInitializer&)+0x124>
   69678:      	ubfx	x5, x4, #8, #8
   6967c:      	and	w3, w3, #0xff
   69680:      	and	w4, w4, #0xff
   69684:      	ldr	w1, [x19, #8]
   69688:      	madd	w3, w5, w3, w4
   6968c:      	lsr	x1, x1, x3
   69690:      	and	w1, w1, #0x1
   69694:      	bfi	x2, x1, #32, #30
   69698:      	mov	w1, #11
   6969c:      	bl	0x1cec0 <$x+0x2e0>    ; wujihandcpp::protocol::Handler::init_storage_info(int, wujihandcpp::protocol::Handler::StorageInfo)
   696a0:      	ldp	w4, w3, [x19, #12]
   696a4:      	mov	x0, #21002
   696a8:      	movk	x0, #522, lsl #16
   696ac:      	mov	x2, #0
   696b0:      	bfxil	x2, x0, #0, #32
   696b4:      	mov	w1, #0
   696b8:      	ldr	x0, [x19]
   696bc:      	cbz	w3, 0x696dc <void wujihandcpp::device::DataTuple<wujihandcpp::data::hand::Handedness, wujihandcpp::data::hand::FirmwareVersion, wujihandcpp::data::hand::FirmwareDate, wujihandcpp::data::hand::FullSystemFirmwareVersion, wujihandcpp::data::hand::ProductSNPart1, wujihandcpp::data::hand::ProductSNPart2, wujihandcpp::data::hand::ProductSNPart3, wujihandcpp::data::hand::ProductSNPart4, wujihandcpp::data::hand::ProductSNPart5, wujihandcpp::data::hand::ProductSNPart6, wujihandcpp::data::hand::SystemTime, wujihandcpp::data::hand::Temperature, wujihandcpp::data::hand::InputVoltage, wujihandcpp::data::hand::RPdoDirectlyDistribute, wujihandcpp::data::hand::TPdoProactivelyReport, wujihandcpp::data::hand::PdoEnabled, wujihandcpp::data::hand::RPdoId, wujihandcpp::data::hand::TPdoId, wujihandcpp::data::hand::PdoInterval, wujihandcpp::data::hand::RPdoTriggerOffset, wujihandcpp::data::hand::TPdoTriggerOffset>::iterate_internal<8, wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::StorageInitializer&, wujihandcpp::data::hand::ProductSNPart5, wujihandcpp::data::hand::ProductSNPart6, wujihandcpp::data::hand::SystemTime, wujihandcpp::data::hand::Temperature, wujihandcpp::data::hand::InputVoltage, wujihandcpp::data::hand::RPdoDirectlyDistribute, wujihandcpp::data::hand::TPdoProactivelyReport, wujihandcpp::data::hand::PdoEnabled, wujihandcpp::data::hand::RPdoId, wujihandcpp::data::hand::TPdoId, wujihandcpp::data::hand::PdoInterval, wujihandcpp::data::hand::RPdoTriggerOffset, wujihandcpp::data::hand::TPdoTriggerOffset>(wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::StorageInitializer&)+0x16c>
   696c0:      	ubfx	x5, x4, #8, #8
   696c4:      	and	w3, w3, #0xff
   696c8:      	and	w4, w4, #0xff
   696cc:      	ldr	w1, [x19, #8]
   696d0:      	madd	w3, w5, w3, w4
   696d4:      	lsr	x1, x1, x3
   696d8:      	and	w1, w1, #0x1
   696dc:      	bfi	x2, x1, #32, #30
   696e0:      	mov	w1, #12
   696e4:      	bl	0x1cec0 <$x+0x2e0>    ; wujihandcpp::protocol::Handler::init_storage_info(int, wujihandcpp::protocol::Handler::StorageInfo)
   696e8:      	ldp	w4, w3, [x19, #12]
   696ec:      	mov	x0, #21152
   696f0:      	movk	x0, #3, lsl #16
   696f4:      	mov	x2, #0
   696f8:      	bfxil	x2, x0, #0, #32
   696fc:      	mov	w1, #0
   69700:      	ldr	x0, [x19]
   69704:      	cbz	w3, 0x69724 <void wujihandcpp::device::DataTuple<wujihandcpp::data::hand::Handedness, wujihandcpp::data::hand::FirmwareVersion, wujihandcpp::data::hand::FirmwareDate, wujihandcpp::data::hand::FullSystemFirmwareVersion, wujihandcpp::data::hand::ProductSNPart1, wujihandcpp::data::hand::ProductSNPart2, wujihandcpp::data::hand::ProductSNPart3, wujihandcpp::data::hand::ProductSNPart4, wujihandcpp::data::hand::ProductSNPart5, wujihandcpp::data::hand::ProductSNPart6, wujihandcpp::data::hand::SystemTime, wujihandcpp::data::hand::Temperature, wujihandcpp::data::hand::InputVoltage, wujihandcpp::data::hand::RPdoDirectlyDistribute, wujihandcpp::data::hand::TPdoProactivelyReport, wujihandcpp::data::hand::PdoEnabled, wujihandcpp::data::hand::RPdoId, wujihandcpp::data::hand::TPdoId, wujihandcpp::data::hand::PdoInterval, wujihandcpp::data::hand::RPdoTriggerOffset, wujihandcpp::data::hand::TPdoTriggerOffset>::iterate_internal<8, wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::StorageInitializer&, wujihandcpp::data::hand::ProductSNPart5, wujihandcpp::data::hand::ProductSNPart6, wujihandcpp::data::hand::SystemTime, wujihandcpp::data::hand::Temperature, wujihandcpp::data::hand::InputVoltage, wujihandcpp::data::hand::RPdoDirectlyDistribute, wujihandcpp::data::hand::TPdoProactivelyReport, wujihandcpp::data::hand::PdoEnabled, wujihandcpp::data::hand::RPdoId, wujihandcpp::data::hand::TPdoId, wujihandcpp::data::hand::PdoInterval, wujihandcpp::data::hand::RPdoTriggerOffset, wujihandcpp::data::hand::TPdoTriggerOffset>(wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::StorageInitializer&)+0x1b4>
   69708:      	ubfx	x5, x4, #8, #8
   6970c:      	and	w3, w3, #0xff
   69710:      	and	w4, w4, #0xff
   69714:      	ldr	w1, [x19, #8]
   69718:      	madd	w3, w5, w3, w4
   6971c:      	lsr	x1, x1, x3
   69720:      	and	w1, w1, #0x1
   69724:      	bfi	x2, x1, #32, #30
   69728:      	mov	w1, #13
   6972c:      	bl	0x1cec0 <$x+0x2e0>    ; wujihandcpp::protocol::Handler::init_storage_info(int, wujihandcpp::protocol::Handler::StorageInfo)
   69730:      	ldp	w4, w3, [x19, #12]
   69734:      	mov	x0, #21152
   69738:      	movk	x0, #4, lsl #16
   6973c:      	mov	x2, #0
   69740:      	bfxil	x2, x0, #0, #32
   69744:      	mov	w1, #0
   69748:      	ldr	x0, [x19]
   6974c:      	cbz	w3, 0x6976c <void wujihandcpp::device::DataTuple<wujihandcpp::data::hand::Handedness, wujihandcpp::data::hand::FirmwareVersion, wujihandcpp::data::hand::FirmwareDate, wujihandcpp::data::hand::FullSystemFirmwareVersion, wujihandcpp::data::hand::ProductSNPart1, wujihandcpp::data::hand::ProductSNPart2, wujihandcpp::data::hand::ProductSNPart3, wujihandcpp::data::hand::ProductSNPart4, wujihandcpp::data::hand::ProductSNPart5, wujihandcpp::data::hand::ProductSNPart6, wujihandcpp::data::hand::SystemTime, wujihandcpp::data::hand::Temperature, wujihandcpp::data::hand::InputVoltage, wujihandcpp::data::hand::RPdoDirectlyDistribute, wujihandcpp::data::hand::TPdoProactivelyReport, wujihandcpp::data::hand::PdoEnabled, wujihandcpp::data::hand::RPdoId, wujihandcpp::data::hand::TPdoId, wujihandcpp::data::hand::PdoInterval, wujihandcpp::data::hand::RPdoTriggerOffset, wujihandcpp::data::hand::TPdoTriggerOffset>::iterate_internal<8, wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::StorageInitializer&, wujihandcpp::data::hand::ProductSNPart5, wujihandcpp::data::hand::ProductSNPart6, wujihandcpp::data::hand::SystemTime, wujihandcpp::data::hand::Temperature, wujihandcpp::data::hand::InputVoltage, wujihandcpp::data::hand::RPdoDirectlyDistribute, wujihandcpp::data::hand::TPdoProactivelyReport, wujihandcpp::data::hand::PdoEnabled, wujihandcpp::data::hand::RPdoId, wujihandcpp::data::hand::TPdoId, wujihandcpp::data::hand::PdoInterval, wujihandcpp::data::hand::RPdoTriggerOffset, wujihandcpp::data::hand::TPdoTriggerOffset>(wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::StorageInitializer&)+0x1fc>
   69750:      	ubfx	x5, x4, #8, #8
   69754:      	and	w3, w3, #0xff
   69758:      	and	w4, w4, #0xff
   6975c:      	ldr	w1, [x19, #8]
   69760:      	madd	w3, w5, w3, w4
   69764:      	lsr	x1, x1, x3
   69768:      	and	w1, w1, #0x1
   6976c:      	bfi	x2, x1, #32, #30
   69770:      	mov	w1, #14
   69774:      	bl	0x1cec0 <$x+0x2e0>    ; wujihandcpp::protocol::Handler::init_storage_info(int, wujihandcpp::protocol::Handler::StorageInfo)
   69778:      	ldp	w4, w3, [x19, #12]
   6977c:      	mov	x0, #21152
   69780:      	movk	x0, #5, lsl #16
   69784:      	mov	x2, #0
   69788:      	bfxil	x2, x0, #0, #32
   6978c:      	mov	w1, #0
   69790:      	ldr	x0, [x19]
   69794:      	cbz	w3, 0x697b4 <void wujihandcpp::device::DataTuple<wujihandcpp::data::hand::Handedness, wujihandcpp::data::hand::FirmwareVersion, wujihandcpp::data::hand::FirmwareDate, wujihandcpp::data::hand::FullSystemFirmwareVersion, wujihandcpp::data::hand::ProductSNPart1, wujihandcpp::data::hand::ProductSNPart2, wujihandcpp::data::hand::ProductSNPart3, wujihandcpp::data::hand::ProductSNPart4, wujihandcpp::data::hand::ProductSNPart5, wujihandcpp::data::hand::ProductSNPart6, wujihandcpp::data::hand::SystemTime, wujihandcpp::data::hand::Temperature, wujihandcpp::data::hand::InputVoltage, wujihandcpp::data::hand::RPdoDirectlyDistribute, wujihandcpp::data::hand::TPdoProactivelyReport, wujihandcpp::data::hand::PdoEnabled, wujihandcpp::data::hand::RPdoId, wujihandcpp::data::hand::TPdoId, wujihandcpp::data::hand::PdoInterval, wujihandcpp::data::hand::RPdoTriggerOffset, wujihandcpp::data::hand::TPdoTriggerOffset>::iterate_internal<8, wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::StorageInitializer&, wujihandcpp::data::hand::ProductSNPart5, wujihandcpp::data::hand::ProductSNPart6, wujihandcpp::data::hand::SystemTime, wujihandcpp::data::hand::Temperature, wujihandcpp::data::hand::InputVoltage, wujihandcpp::data::hand::RPdoDirectlyDistribute, wujihandcpp::data::hand::TPdoProactivelyReport, wujihandcpp::data::hand::PdoEnabled, wujihandcpp::data::hand::RPdoId, wujihandcpp::data::hand::TPdoId, wujihandcpp::data::hand::PdoInterval, wujihandcpp::data::hand::RPdoTriggerOffset, wujihandcpp::data::hand::TPdoTriggerOffset>(wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::StorageInitializer&)+0x244>
   69798:      	ubfx	x5, x4, #8, #8
   6979c:      	and	w3, w3, #0xff
   697a0:      	and	w4, w4, #0xff
   697a4:      	ldr	w1, [x19, #8]
   697a8:      	madd	w3, w5, w3, w4
   697ac:      	lsr	x1, x1, x3
   697b0:      	and	w1, w1, #0x1
   697b4:      	bfi	x2, x1, #32, #30
   697b8:      	mov	w1, #15
   697bc:      	bl	0x1cec0 <$x+0x2e0>    ; wujihandcpp::protocol::Handler::init_storage_info(int, wujihandcpp::protocol::Handler::StorageInfo)
   697c0:      	ldp	w4, w3, [x19, #12]
   697c4:      	mov	x0, #21156
   697c8:      	movk	x0, #257, lsl #16
   697cc:      	mov	x2, #0
   697d0:      	bfxil	x2, x0, #0, #32
   697d4:      	mov	w1, #0
   697d8:      	ldr	x0, [x19]
   697dc:      	cbz	w3, 0x697fc <void wujihandcpp::device::DataTuple<wujihandcpp::data::hand::Handedness, wujihandcpp::data::hand::FirmwareVersion, wujihandcpp::data::hand::FirmwareDate, wujihandcpp::data::hand::FullSystemFirmwareVersion, wujihandcpp::data::hand::ProductSNPart1, wujihandcpp::data::hand::ProductSNPart2, wujihandcpp::data::hand::ProductSNPart3, wujihandcpp::data::hand::ProductSNPart4, wujihandcpp::data::hand::ProductSNPart5, wujihandcpp::data::hand::ProductSNPart6, wujihandcpp::data::hand::SystemTime, wujihandcpp::data::hand::Temperature, wujihandcpp::data::hand::InputVoltage, wujihandcpp::data::hand::RPdoDirectlyDistribute, wujihandcpp::data::hand::TPdoProactivelyReport, wujihandcpp::data::hand::PdoEnabled, wujihandcpp::data::hand::RPdoId, wujihandcpp::data::hand::TPdoId, wujihandcpp::data::hand::PdoInterval, wujihandcpp::data::hand::RPdoTriggerOffset, wujihandcpp::data::hand::TPdoTriggerOffset>::iterate_internal<8, wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::StorageInitializer&, wujihandcpp::data::hand::ProductSNPart5, wujihandcpp::data::hand::ProductSNPart6, wujihandcpp::data::hand::SystemTime, wujihandcpp::data::hand::Temperature, wujihandcpp::data::hand::InputVoltage, wujihandcpp::data::hand::RPdoDirectlyDistribute, wujihandcpp::data::hand::TPdoProactivelyReport, wujihandcpp::data::hand::PdoEnabled, wujihandcpp::data::hand::RPdoId, wujihandcpp::data::hand::TPdoId, wujihandcpp::data::hand::PdoInterval, wujihandcpp::data::hand::RPdoTriggerOffset, wujihandcpp::data::hand::TPdoTriggerOffset>(wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::StorageInitializer&)+0x28c>
   697e0:      	ubfx	x5, x4, #8, #8
   697e4:      	and	w3, w3, #0xff
   697e8:      	and	w4, w4, #0xff
   697ec:      	ldr	w1, [x19, #8]
   697f0:      	madd	w3, w5, w3, w4
   697f4:      	lsr	x1, x1, x3
   697f8:      	and	w1, w1, #0x1
   697fc:      	bfi	x2, x1, #32, #30
   69800:      	mov	w1, #16
   69804:      	bl	0x1cec0 <$x+0x2e0>    ; wujihandcpp::protocol::Handler::init_storage_info(int, wujihandcpp::protocol::Handler::StorageInfo)
   69808:      	ldp	w4, w3, [x19, #12]
   6980c:      	mov	x0, #21156
   69810:      	movk	x0, #258, lsl #16
   69814:      	mov	x2, #0
   69818:      	bfxil	x2, x0, #0, #32
   6981c:      	mov	w1, #0
   69820:      	ldr	x0, [x19]
   69824:      	cbz	w3, 0x69844 <void wujihandcpp::device::DataTuple<wujihandcpp::data::hand::Handedness, wujihandcpp::data::hand::FirmwareVersion, wujihandcpp::data::hand::FirmwareDate, wujihandcpp::data::hand::FullSystemFirmwareVersion, wujihandcpp::data::hand::ProductSNPart1, wujihandcpp::data::hand::ProductSNPart2, wujihandcpp::data::hand::ProductSNPart3, wujihandcpp::data::hand::ProductSNPart4, wujihandcpp::data::hand::ProductSNPart5, wujihandcpp::data::hand::ProductSNPart6, wujihandcpp::data::hand::SystemTime, wujihandcpp::data::hand::Temperature, wujihandcpp::data::hand::InputVoltage, wujihandcpp::data::hand::RPdoDirectlyDistribute, wujihandcpp::data::hand::TPdoProactivelyReport, wujihandcpp::data::hand::PdoEnabled, wujihandcpp::data::hand::RPdoId, wujihandcpp::data::hand::TPdoId, wujihandcpp::data::hand::PdoInterval, wujihandcpp::data::hand::RPdoTriggerOffset, wujihandcpp::data::hand::TPdoTriggerOffset>::iterate_internal<8, wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::StorageInitializer&, wujihandcpp::data::hand::ProductSNPart5, wujihandcpp::data::hand::ProductSNPart6, wujihandcpp::data::hand::SystemTime, wujihandcpp::data::hand::Temperature, wujihandcpp::data::hand::InputVoltage, wujihandcpp::data::hand::RPdoDirectlyDistribute, wujihandcpp::data::hand::TPdoProactivelyReport, wujihandcpp::data::hand::PdoEnabled, wujihandcpp::data::hand::RPdoId, wujihandcpp::data::hand::TPdoId, wujihandcpp::data::hand::PdoInterval, wujihandcpp::data::hand::RPdoTriggerOffset, wujihandcpp::data::hand::TPdoTriggerOffset>(wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::StorageInitializer&)+0x2d4>
   69828:      	ubfx	x5, x4, #8, #8
   6982c:      	and	w3, w3, #0xff
   69830:      	and	w4, w4, #0xff
   69834:      	ldr	w1, [x19, #8]
   69838:      	madd	w3, w5, w3, w4
   6983c:      	lsr	x1, x1, x3
   69840:      	and	w1, w1, #0x1
   69844:      	bfi	x2, x1, #32, #30
   69848:      	mov	w1, #17
   6984c:      	bl	0x1cec0 <$x+0x2e0>    ; wujihandcpp::protocol::Handler::init_storage_info(int, wujihandcpp::protocol::Handler::StorageInfo)
   69850:      	ldp	w4, w3, [x19, #12]
   69854:      	mov	x0, #21156
   69858:      	movk	x0, #517, lsl #16
   6985c:      	mov	x2, #0
   69860:      	bfxil	x2, x0, #0, #32
   69864:      	mov	w1, #0
   69868:      	ldr	x0, [x19]
   6986c:      	cbz	w3, 0x6988c <void wujihandcpp::device::DataTuple<wujihandcpp::data::hand::Handedness, wujihandcpp::data::hand::FirmwareVersion, wujihandcpp::data::hand::FirmwareDate, wujihandcpp::data::hand::FullSystemFirmwareVersion, wujihandcpp::data::hand::ProductSNPart1, wujihandcpp::data::hand::ProductSNPart2, wujihandcpp::data::hand::ProductSNPart3, wujihandcpp::data::hand::ProductSNPart4, wujihandcpp::data::hand::ProductSNPart5, wujihandcpp::data::hand::ProductSNPart6, wujihandcpp::data::hand::SystemTime, wujihandcpp::data::hand::Temperature, wujihandcpp::data::hand::InputVoltage, wujihandcpp::data::hand::RPdoDirectlyDistribute, wujihandcpp::data::hand::TPdoProactivelyReport, wujihandcpp::data::hand::PdoEnabled, wujihandcpp::data::hand::RPdoId, wujihandcpp::data::hand::TPdoId, wujihandcpp::data::hand::PdoInterval, wujihandcpp::data::hand::RPdoTriggerOffset, wujihandcpp::data::hand::TPdoTriggerOffset>::iterate_internal<8, wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::StorageInitializer&, wujihandcpp::data::hand::ProductSNPart5, wujihandcpp::data::hand::ProductSNPart6, wujihandcpp::data::hand::SystemTime, wujihandcpp::data::hand::Temperature, wujihandcpp::data::hand::InputVoltage, wujihandcpp::data::hand::RPdoDirectlyDistribute, wujihandcpp::data::hand::TPdoProactivelyReport, wujihandcpp::data::hand::PdoEnabled, wujihandcpp::data::hand::RPdoId, wujihandcpp::data::hand::TPdoId, wujihandcpp::data::hand::PdoInterval, wujihandcpp::data::hand::RPdoTriggerOffset, wujihandcpp::data::hand::TPdoTriggerOffset>(wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::StorageInitializer&)+0x31c>
   69870:      	ubfx	x5, x4, #8, #8
   69874:      	and	w3, w3, #0xff
   69878:      	and	w4, w4, #0xff
   6987c:      	ldr	w1, [x19, #8]
   69880:      	madd	w3, w5, w3, w4
   69884:      	lsr	x1, x1, x3
   69888:      	and	w1, w1, #0x1
   6988c:      	bfi	x2, x1, #32, #30
   69890:      	mov	w1, #18
   69894:      	bl	0x1cec0 <$x+0x2e0>    ; wujihandcpp::protocol::Handler::init_storage_info(int, wujihandcpp::protocol::Handler::StorageInfo)
   69898:      	ldp	w4, w3, [x19, #12]
   6989c:      	mov	x0, #21156
   698a0:      	movk	x0, #518, lsl #16
   698a4:      	mov	x2, #0
   698a8:      	bfxil	x2, x0, #0, #32
   698ac:      	mov	w1, #0
   698b0:      	ldr	x0, [x19]
   698b4:      	cbz	w3, 0x698d4 <void wujihandcpp::device::DataTuple<wujihandcpp::data::hand::Handedness, wujihandcpp::data::hand::FirmwareVersion, wujihandcpp::data::hand::FirmwareDate, wujihandcpp::data::hand::FullSystemFirmwareVersion, wujihandcpp::data::hand::ProductSNPart1, wujihandcpp::data::hand::ProductSNPart2, wujihandcpp::data::hand::ProductSNPart3, wujihandcpp::data::hand::ProductSNPart4, wujihandcpp::data::hand::ProductSNPart5, wujihandcpp::data::hand::ProductSNPart6, wujihandcpp::data::hand::SystemTime, wujihandcpp::data::hand::Temperature, wujihandcpp::data::hand::InputVoltage, wujihandcpp::data::hand::RPdoDirectlyDistribute, wujihandcpp::data::hand::TPdoProactivelyReport, wujihandcpp::data::hand::PdoEnabled, wujihandcpp::data::hand::RPdoId, wujihandcpp::data::hand::TPdoId, wujihandcpp::data::hand::PdoInterval, wujihandcpp::data::hand::RPdoTriggerOffset, wujihandcpp::data::hand::TPdoTriggerOffset>::iterate_internal<8, wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::StorageInitializer&, wujihandcpp::data::hand::ProductSNPart5, wujihandcpp::data::hand::ProductSNPart6, wujihandcpp::data::hand::SystemTime, wujihandcpp::data::hand::Temperature, wujihandcpp::data::hand::InputVoltage, wujihandcpp::data::hand::RPdoDirectlyDistribute, wujihandcpp::data::hand::TPdoProactivelyReport, wujihandcpp::data::hand::PdoEnabled, wujihandcpp::data::hand::RPdoId, wujihandcpp::data::hand::TPdoId, wujihandcpp::data::hand::PdoInterval, wujihandcpp::data::hand::RPdoTriggerOffset, wujihandcpp::data::hand::TPdoTriggerOffset>(wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::StorageInitializer&)+0x364>
   698b8:      	ubfx	x5, x4, #8, #8
   698bc:      	and	w3, w3, #0xff
   698c0:      	and	w4, w4, #0xff
   698c4:      	ldr	w1, [x19, #8]
   698c8:      	madd	w3, w5, w3, w4
   698cc:      	lsr	x1, x1, x3
   698d0:      	and	w1, w1, #0x1
   698d4:      	bfi	x2, x1, #32, #30
   698d8:      	mov	w1, #19
   698dc:      	bl	0x1cec0 <$x+0x2e0>    ; wujihandcpp::protocol::Handler::init_storage_info(int, wujihandcpp::protocol::Handler::StorageInfo)
   698e0:      	ldp	w4, w3, [x19, #12]
   698e4:      	mov	x0, #21156
   698e8:      	movk	x0, #519, lsl #16
   698ec:      	mov	x2, #0
   698f0:      	bfxil	x2, x0, #0, #32
   698f4:      	mov	w1, #0
   698f8:      	ldr	x0, [x19]
   698fc:      	cbz	w3, 0x6991c <void wujihandcpp::device::DataTuple<wujihandcpp::data::hand::Handedness, wujihandcpp::data::hand::FirmwareVersion, wujihandcpp::data::hand::FirmwareDate, wujihandcpp::data::hand::FullSystemFirmwareVersion, wujihandcpp::data::hand::ProductSNPart1, wujihandcpp::data::hand::ProductSNPart2, wujihandcpp::data::hand::ProductSNPart3, wujihandcpp::data::hand::ProductSNPart4, wujihandcpp::data::hand::ProductSNPart5, wujihandcpp::data::hand::ProductSNPart6, wujihandcpp::data::hand::SystemTime, wujihandcpp::data::hand::Temperature, wujihandcpp::data::hand::InputVoltage, wujihandcpp::data::hand::RPdoDirectlyDistribute, wujihandcpp::data::hand::TPdoProactivelyReport, wujihandcpp::data::hand::PdoEnabled, wujihandcpp::data::hand::RPdoId, wujihandcpp::data::hand::TPdoId, wujihandcpp::data::hand::PdoInterval, wujihandcpp::data::hand::RPdoTriggerOffset, wujihandcpp::data::hand::TPdoTriggerOffset>::iterate_internal<8, wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::StorageInitializer&, wujihandcpp::data::hand::ProductSNPart5, wujihandcpp::data::hand::ProductSNPart6, wujihandcpp::data::hand::SystemTime, wujihandcpp::data::hand::Temperature, wujihandcpp::data::hand::InputVoltage, wujihandcpp::data::hand::RPdoDirectlyDistribute, wujihandcpp::data::hand::TPdoProactivelyReport, wujihandcpp::data::hand::PdoEnabled, wujihandcpp::data::hand::RPdoId, wujihandcpp::data::hand::TPdoId, wujihandcpp::data::hand::PdoInterval, wujihandcpp::data::hand::RPdoTriggerOffset, wujihandcpp::data::hand::TPdoTriggerOffset>(wujihandcpp::device::DataOperator<wujihandcpp::device::Hand>::StorageInitializer&)+0x3ac>
   69900:      	ubfx	x5, x4, #8, #8
   69904:      	and	w3, w3, #0xff
   69908:      	and	w4, w4, #0xff
   6990c:      	ldr	w1, [x19, #8]
   69910:      	madd	w3, w5, w3, w4
   69914:      	lsr	x1, x1, x3
   69918:      	and	w1, w1, #0x1
   6991c:      	ldr	x19, [sp, #16]
   69920:      	bfi	x2, x1, #32, #30
   69924:      	ldp	x29, x30, [sp], #32
   69928:      	mov	w1, #20
   6992c:      	b	0x1cec0 <$x+0x2e0>    ; wujihandcpp::protocol::Handler::init_storage_info(int, wujihandcpp::protocol::Handler::StorageInfo)
