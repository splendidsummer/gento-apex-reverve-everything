// rea decompile_all
// name: MarvinRobotNode::joint_cmd_callback_head
// address: 0x1314e0
// body: available
// range: 0x1314e0-0x131583 inclusive
// non_contiguous: false
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Ghidra Listing reports a terminal call at 0x13152c to 0x1211a0 <EXTERNAL>::memset (external=false, thunk=true, hasNoReturn=false); fallthrough is excluded by Ghidra's flow model. The reason for the terminal flow is not established by this observation.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an analyzable body return null; other decompiler failures remain explicit.
// pseudocode: provider-specific; not original source


/* MarvinRobotNode::joint_cmd_callback_head(std::shared_ptr<marvin_msgs::msg::JointcmdHead_<std::allocator<void>
   > >) [clone .part.0] */

void __thiscall MarvinRobotNode::joint_cmd_callback_head(MarvinRobotNode *this,long *param_2)

{
  long lVar1;
  ulong uVar2;
  size_t __n;
  long lVar3;
  
  lVar3 = *param_2;
  uVar2 = *(long *)(this + 0x3d0) - *(long *)(this + 0x3c8);
  if (0x60 < uVar2) {
    *(undefined8 *)(this + 0x6f8) = *(undefined8 *)(lVar3 + 0x28);
    *(undefined8 *)(this + 0x700) = *(undefined8 *)(lVar3 + 0x30);
    *(undefined8 *)(this + 0x708) = *(undefined8 *)(lVar3 + 0x38);
    return;
  }
  if (uVar2 == 0) {
    lVar1 = 0;
  }
  else {
    *(undefined8 *)(this + 0x6f8) = *(undefined8 *)(lVar3 + 0x28);
    lVar1 = 1;
    if ((long)uVar2 >> 5 != 1) {
      *(undefined8 *)(this + 0x700) = *(undefined8 *)(lVar3 + 0x30);
      if ((long)uVar2 >> 5 == 3) {
        *(undefined8 *)(this + 0x708) = *(undefined8 *)(lVar3 + 0x38);
        return;
      }
      lVar1 = 2;
    }
  }
  __n = (3 - lVar1) * 8;
  if (3 < lVar1 + 1U) {
    __n = 8;
  }
  memset(this + (lVar1 + 0xdf) * 8,0,__n);
  return;
}

