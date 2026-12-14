// rea decompile_all
// name: MarvinRobot::forward_to_sockets
// address: 0x1a9f70
// body: available
// range: 0x1a9f70-0x1aa153 inclusive
// non_contiguous: false
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Ghidra Listing reports a terminal call at 0x1aa0dc to 0x1218b0 <EXTERNAL>::std::__throw_bad_cast (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Ghidra Listing reports a terminal call at 0x1aa150 to 0x120ec0 <EXTERNAL>::__stack_chk_fail (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an analyzable body return null; other decompiler failures remain explicit.
// pseudocode: provider-specific; not original source


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* MarvinRobot::forward_to_sockets() */

void __thiscall MarvinRobot::forward_to_sockets(MarvinRobot *this)

{
  MarvinRobot MVar1;
  char cVar2;
  int iVar3;
  ssize_t sVar4;
  int *piVar5;
  long *plVar6;
  timespec local_40;
  undefined8 local_28;
  undefined8 uStack_20;
  undefined8 local_18;
  undefined8 uStack_10;
  long local_8;
  
  local_8 = ___stack_chk_guard;
LAB_001a9fb8:
  MVar1 = this[0x35c];
  do {
    if (MVar1 != (MarvinRobot)0x0) {
      if (local_8 - ___stack_chk_guard == 0) {
        return;
      }
                    /* WARNING: Subroutine does not return */
      __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
    }
    local_28 = 0;
    uStack_20 = 0;
    local_18 = 0;
    uStack_10 = 0;
    cVar2 = sdk_read_canA(this,(can_frame *)&local_28);
    if (cVar2 == '\0') {
      cVar2 = sdk_read_canB(this,(can_frame *)&local_18);
      if (cVar2 == '\0') {
        local_40.tv_nsec = 1000000;
        local_40.tv_sec = 0;
        break;
      }
      if ((*(int *)(this + 0x358) < 0) ||
         (sVar4 = write(*(int *)(this + 0x358),(can_frame *)&local_18,0x10), (int)sVar4 == 0x10))
      goto LAB_001a9fb8;
      std::__ostream_insert<char,std::char_traits<char>>
                ((ostream *)&std::cerr,"[vcan1] Failed to write CAN frame",0x21);
      plVar6 = *(long **)(*(long *)(std::cerr + -0x18) + 0x1f9bf8);
    }
    else {
      if ((*(int *)(this + 0x354) < 0) ||
         (sVar4 = write(*(int *)(this + 0x354),(can_frame *)&local_28,0x10), (int)sVar4 == 0x10))
      goto LAB_001a9fb8;
      std::__ostream_insert<char,std::char_traits<char>>
                ((ostream *)&std::cerr,"[vcan0] Failed to write CAN frame",0x21);
      plVar6 = *(long **)(*(long *)(std::cerr + -0x18) + 0x1f9bf8);
    }
    if (plVar6 == (long *)0x0) {
                    /* WARNING: Subroutine does not return */
      std::__throw_bad_cast();
    }
    if ((char)plVar6[7] == '\0') {
      std::ctype<char>::_M_widen_init();
      if (*(code **)(*plVar6 + 0x30) != std::ctype<char>::do_widen) {
        (**(code **)(*plVar6 + 0x30))(plVar6,10);
      }
    }
    std::ostream::put('\b');
    std::ostream::flush();
    MVar1 = this[0x35c];
  } while( true );
  while (piVar5 = __errno_location(), *piVar5 == 4) {
    iVar3 = nanosleep(&local_40,&local_40);
    if (iVar3 != -1) break;
  }
  goto LAB_001a9fb8;
}

