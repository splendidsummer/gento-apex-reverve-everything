// rea decompile_all
// name: MarvinRobot::MarvinRobot
// address: 0x1a8190
// body: available
// range: 0x1a8190-0x1a837b inclusive
// non_contiguous: false
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an analyzable body return null; other decompiler failures remain explicit.
// pseudocode: provider-specific; not original source


/* MarvinRobot::MarvinRobot() */

void __thiscall MarvinRobot::MarvinRobot(MarvinRobot *this)

{
  *this = (MarvinRobot)0x0;
  *(MarvinRobot **)(this + 0x330) = this + 0x340;
  *(undefined8 *)(this + 0x338) = 0;
  this[0x340] = (MarvinRobot)0x0;
  this[0x350] = (MarvinRobot)0x0;
  *(undefined8 *)(this + 0x354) = 0xffffffffffffffff;
  *(undefined8 *)(this + 0x360) = 0;
  *(undefined8 *)(this + 0x368) = 0;
  this[0x35c] = (MarvinRobot)0x0;
  *(undefined8 *)(this + 0x378) = 0xc04fc5e353f7ced9;
  *(undefined8 *)(this + 0x370) = 0x4052665604189375;
  *(undefined8 *)(this + 0x388) = 0xc0482eb851eb851f;
  *(undefined8 *)(this + 0x380) = 0xc035abc6a7ef9db2;
  *(undefined8 *)(this + 0x398) = 0x3f747ae147ae147b;
  *(undefined8 *)(this + 0x390) = 0x3f989374bc6a7efa;
  *(undefined8 *)(this + 0x3a0) = 0x3f80624dd2f1a9fc;
  *(undefined8 *)(this + 0x3d8) = 0x3f80624dd2f1a9fc;
  *(undefined8 *)(this + 0x3b0) = 0xc04fc5e353f7ced9;
  *(undefined8 *)(this + 0x3a8) = 0xc052665604189375;
  *(undefined8 *)(this + 0x3c0) = 0xc0482eb851eb851f;
  *(undefined8 *)(this + 0x3b8) = 0x4035abc6a7ef9db2;
  *(undefined8 *)(this + 0x3d0) = 0x3f747ae147ae147b;
  *(undefined8 *)(this + 0x3c8) = 0x3f989374bc6a7efa;
  *(undefined8 *)(this + 0x3f8) = 0x4008000000000000;
  *(undefined8 *)(this + 0x3f0) = 0x4014000000000000;
  *(undefined8 *)(this + 0x408) = 0x4008000000000000;
  *(undefined8 *)(this + 0x400) = 0x4000000000000000;
  *(undefined8 *)(this + 0x418) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x410) = 0x4000000000000000;
  *(undefined8 *)(this + 0x420) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x458) = 0x3fb999999999999a;
  *(undefined8 *)(this + 0x430) = 0x3fd3333333333333;
  *(undefined8 *)(this + 0x428) = 0x3fd999999999999a;
  *(undefined8 *)(this + 0x440) = 0x3fd3333333333333;
  *(undefined8 *)(this + 0x438) = 0x3fc999999999999a;
  *(undefined8 *)(this + 0x450) = 0x3fb999999999999a;
  *(undefined8 *)(this + 0x448) = 0x3fc999999999999a;
  *(undefined8 *)(this + 0x468) = 0x4008000000000000;
  *(undefined8 *)(this + 0x460) = 0x4014000000000000;
  *(undefined8 *)(this + 0x478) = 0x4008000000000000;
  *(undefined8 *)(this + 0x470) = 0x4000000000000000;
  *(undefined8 *)(this + 0x488) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x480) = 0x4000000000000000;
  *(undefined8 *)(this + 0x490) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x4c8) = 0x3fb999999999999a;
  *(undefined8 *)(this + 0x4a0) = 0x3fd3333333333333;
  *(undefined8 *)(this + 0x498) = 0x3fd999999999999a;
  *(undefined8 *)(this + 0x4b0) = 0x3fd3333333333333;
  *(undefined8 *)(this + 0x4a8) = 0x3fc999999999999a;
  *(undefined8 *)(this + 0x4c0) = 0x3fb999999999999a;
  *(undefined8 *)(this + 0x4b8) = 0x3fc999999999999a;
  *(undefined8 *)(this + 0x4d8) = 0x4028000000000000;
  *(undefined8 *)(this + 0x4d0) = 0x4028000000000000;
  *(undefined8 *)(this + 0x4e8) = 0x4020000000000000;
  *(undefined8 *)(this + 0x4e0) = 0x4028000000000000;
  *(undefined8 *)(this + 0x4f8) = 0x4010000000000000;
  *(undefined8 *)(this + 0x4f0) = 0x4018000000000000;
  *(undefined8 *)(this + 0x508) = 0x4010000000000000;
  *(undefined8 *)(this + 0x500) = 0x4010000000000000;
  *(undefined8 *)(this + 0x518) = 0x4008000000000000;
  *(undefined8 *)(this + 0x510) = 0x4010000000000000;
  *(undefined8 *)(this + 0x528) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x520) = 0x4000000000000000;
  *(undefined8 *)(this + 0x538) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x530) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x548) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x540) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x560) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x558) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x550) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x570) = 0x3fd3333333333333;
  *(undefined8 *)(this + 0x568) = 0x3fd999999999999a;
  *(undefined8 *)(this + 0x580) = 0x3fd3333333333333;
  *(undefined8 *)(this + 0x578) = 0x3fc999999999999a;
  *(undefined8 *)(this + 0x590) = 0x3fb999999999999a;
  *(undefined8 *)(this + 0x588) = 0x3fc999999999999a;
  *(undefined8 *)(this + 0x598) = 0x3fb999999999999a;
  *(undefined8 *)(this + 0x5d0) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x5a8) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x5a0) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x5b8) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x5b0) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x5c8) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x5c0) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0x5e0) = 0x3fd3333333333333;
  *(undefined8 *)(this + 0x5d8) = 0x3fd999999999999a;
  *(undefined8 *)(this + 0x5f0) = 0x3fd3333333333333;
  *(undefined8 *)(this + 0x5e8) = 0x3fc999999999999a;
  *(undefined8 *)(this + 0x600) = 0x3fb999999999999a;
  *(undefined8 *)(this + 0x5f8) = 0x3fc999999999999a;
  *(undefined8 *)(this + 0x608) = 0x3fb999999999999a;
  *(undefined8 *)(this + 0x670) = 0;
  *(undefined8 *)(this + 0x678) = 0;
  *(undefined8 *)(this + 0x618) = 0x100000001;
  *(undefined8 *)(this + 0x610) = 0x100000001;
  *(undefined8 *)(this + 0x628) = 0x100000001;
  *(undefined8 *)(this + 0x620) = 0x100000003;
  *(undefined4 *)(this + 0x630) = 0x1010101;
  *(undefined8 *)(this + 0x6b0) = 0xffffffffffffffff;
  *(undefined8 *)(this + 0x688) = 0xffffffffffffffff;
  *(undefined8 *)(this + 0x680) = 0xffffffffffffffff;
  *(undefined8 *)(this + 0x698) = 0xffffffffffffffff;
  *(undefined8 *)(this + 0x690) = 0xffffffffffffffff;
  *(undefined8 *)(this + 0x6a8) = 0xffffffffffffffff;
  *(undefined8 *)(this + 0x6a0) = 0xffffffffffffffff;
  *(undefined8 *)(this + 0x6c0) = 0xffffffffffffffff;
  *(undefined8 *)(this + 0x6b8) = 0xffffffffffffffff;
  *(undefined8 *)(this + 0x6d0) = 0xffffffffffffffff;
  *(undefined8 *)(this + 0x6c8) = 0xffffffffffffffff;
  *(undefined8 *)(this + 0x6e0) = 0xffffffffffffffff;
  *(undefined8 *)(this + 0x6d8) = 0xffffffffffffffff;
  *(undefined8 *)(this + 0x6e8) = 0xffffffffffffffff;
  *(undefined8 *)(this + 0x6f0) = 0xffffffffffffffff;
  *(undefined8 *)(this + 0x6f8) = 0xffffffffffffffff;
  *(undefined8 *)(this + 0x700) = 0xffffffffffffffff;
  *(undefined8 *)(this + 0x710) = 0xffffffffffffffff;
  *(undefined8 *)(this + 0x708) = 0xffffffffffffffff;
  *(undefined8 *)(this + 0x720) = 0xffffffffffffffff;
  *(undefined8 *)(this + 0x718) = 0xffffffffffffffff;
  *(undefined8 *)(this + 0x730) = 0xffffffffffffffff;
  *(undefined8 *)(this + 0x728) = 0xffffffffffffffff;
  return;
}

