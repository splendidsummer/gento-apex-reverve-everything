// rea decompile_all
// name: MarvinRobot::init_can
// address: 0x1ab384
// body: available
// range: 0x1ab384-0x1ab4c3 inclusive
// non_contiguous: false
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Ghidra Listing reports a terminal call at 0x1ab4bc to 0x120de0 <EXTERNAL>::std::terminate (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Ghidra Listing reports a terminal call at 0x1ab4c0 to 0x120ec0 <EXTERNAL>::__stack_chk_fail (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an analyzable body return null; other decompiler failures remain explicit.
// pseudocode: provider-specific; not original source


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* MarvinRobot::init_can(std::__cxx11::string const&, std::__cxx11::string const&) */

void __thiscall MarvinRobot::init_can(MarvinRobot *this,string *param_1,string *param_2)

{
  undefined4 uVar1;
  undefined8 local_20;
  undefined8 local_18;
  long *local_10;
  long local_8;
  
  local_8 = ___stack_chk_guard;
  uVar1 = open_can_socket(this,param_1);
  *(undefined4 *)(this + 0x354) = uVar1;
  uVar1 = open_can_socket(this,param_2);
  *(undefined4 *)(this + 0x358) = uVar1;
  this[0x35c] = (MarvinRobot)0x0;
  local_20 = 0;
  local_10 = operator_new(0x20);
  *local_10 = (long)&PTR___State_impl_001f3be0;
  local_10[1] = (long)this;
  local_10[2] = (long)forward_to_sdk;
  local_10[3] = 0;
  std::thread::_M_start_thread(&local_20,&local_10,0);
  if (local_10 != (long *)0x0) {
    (**(code **)(*local_10 + 8))();
  }
  if (*(long *)(this + 0x360) == 0) {
    *(undefined8 *)(this + 0x360) = local_20;
    local_18 = 0;
    local_10 = operator_new(0x20);
    *local_10 = (long)&PTR___State_impl_001f3be0;
    local_10[1] = (long)this;
    local_10[2] = (long)forward_to_sockets;
    local_10[3] = 0;
    std::thread::_M_start_thread(&local_18,&local_10,0);
    if (local_10 != (long *)0x0) {
      (**(code **)(*local_10 + 8))();
    }
    if (*(long *)(this + 0x368) == 0) {
      *(undefined8 *)(this + 0x368) = local_18;
      if (local_8 - ___stack_chk_guard == 0) {
        return;
      }
                    /* WARNING: Subroutine does not return */
      __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
    }
  }
                    /* WARNING: Subroutine does not return */
  std::terminate();
}

