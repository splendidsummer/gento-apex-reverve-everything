// rea decompile_all
// name: MarvinRobotNode::joint_cmd_callback_head
// address: 0x1a0b10
// body: available
// range: 0x1a0b10-0x1a0c2b inclusive
// non_contiguous: false
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Ghidra Listing reports a terminal call at 0x1a0b80 to 0x1314e0 MarvinRobotNode::joint_cmd_callback_head (external=false, thunk=false, hasNoReturn=false); fallthrough is excluded by Ghidra's flow model. The reason for the terminal flow is not established by this observation.; Ghidra Listing reports a terminal call at 0x1a0c28 to 0x120ec0 <EXTERNAL>::__stack_chk_fail (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an analyzable body return null; other decompiler failures remain explicit.
// pseudocode: provider-specific; not original source


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* MarvinRobotNode::joint_cmd_callback_head(std::shared_ptr<marvin_msgs::msg::JointcmdHead_<std::allocator<void>
   > >) */

void __thiscall MarvinRobotNode::joint_cmd_callback_head(MarvinRobotNode *this,undefined8 *param_2)

{
  long lVar1;
  undefined8 uVar2;
  double dVar3;
  undefined1 auStack_38 [24];
  Time aTStack_20 [24];
  long local_8;
  
  local_8 = ___stack_chk_guard;
  uVar2 = *param_2;
  if (this[0xbdb] == (MarvinRobotNode)0x0) {
LAB_001a0b48:
    if (this[0x789] != (MarvinRobotNode)0x0) {
      lVar1 = local_8 - ___stack_chk_guard;
      if (lVar1 == 0) {
        joint_cmd_callback_head(this,param_2);
        return;
      }
      goto LAB_001a0c20;
    }
  }
  else {
    rclcpp::Node::now();
    rclcpp::Time::Time(aTStack_20,uVar2,1);
    rclcpp::Time::operator-(auStack_38,aTStack_20);
    dVar3 = (double)rclcpp::Duration::seconds();
    rclcpp::Time::~Time(aTStack_20);
    rclcpp::Time::~Time(auStack_38);
    if (dVar3 <= 0.1) goto LAB_001a0b48;
  }
  lVar1 = local_8 - ___stack_chk_guard;
  if (lVar1 == 0) {
    return;
  }
LAB_001a0c20:
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(&__stack_chk_guard,0,lVar1);
}

