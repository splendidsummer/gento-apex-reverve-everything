// rea decompile_all
// name: MarvinRobot::forward_to_sdk
// address: 0x1a7c40
// body: available
// range: 0x1a7c40-0x1a818f inclusive
// non_contiguous: false
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Ghidra Listing reports a terminal call at 0x1a8180 to 0x1218b0 <EXTERNAL>::std::__throw_bad_cast (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Ghidra Listing reports a terminal call at 0x1a818c to 0x120ec0 <EXTERNAL>::__stack_chk_fail (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an analyzable body return null; other decompiler failures remain explicit.
// pseudocode: provider-specific; not original source


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* MarvinRobot::forward_to_sdk() */

void __thiscall MarvinRobot::forward_to_sdk(MarvinRobot *this)

{
  MarvinRobot MVar1;
  byte bVar2;
  int iVar3;
  ssize_t sVar4;
  ostream *poVar5;
  long *plVar6;
  long lVar7;
  undefined4 local_7c;
  pollfd local_78;
  undefined4 local_70;
  undefined2 local_6c;
  ushort local_6a;
  undefined8 local_68;
  undefined8 local_60;
  undefined8 local_58;
  undefined8 local_50;
  undefined8 local_48;
  undefined8 uStack_40;
  undefined8 uStack_38;
  undefined8 uStack_30;
  undefined8 local_28;
  undefined8 uStack_20;
  undefined8 uStack_18;
  undefined8 uStack_10;
  long local_8;
  
  local_78.fd = *(int *)(this + 0x354);
  local_70 = *(undefined4 *)(this + 0x358);
  local_8 = ___stack_chk_guard;
  local_78.events = 1;
  local_6c = 1;
LAB_001a7c98:
  MVar1 = this[0x35c];
  do {
    if (MVar1 != (MarvinRobot)0x0) {
LAB_001a7d58:
      if (local_8 - ___stack_chk_guard == 0) {
        return;
      }
                    /* WARNING: Subroutine does not return */
      __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
    }
    iVar3 = poll(&local_78,2,1);
    if (iVar3 < 0) {
      perror("poll");
      goto LAB_001a7d58;
    }
    if (iVar3 == 0) goto LAB_001a7c98;
    if ((local_78.revents & 1U) != 0) {
      local_68 = 0;
      local_60 = 0;
      sVar4 = read(*(int *)(this + 0x354),&local_68,0x10);
      if ((int)sVar4 == 0x10) {
        if (*this != (MarvinRobot)0x0) {
          lVar7 = 0;
          std::__ostream_insert<char,std::char_traits<char>>
                    ((ostream *)&std::cout,"[vcan0] CAN frame received: ID=0x",0x21);
          *(uint *)(__errno_location + *(long *)(std::cout + -0x18)) =
               *(uint *)(__errno_location + *(long *)(std::cout + -0x18)) & 0xffffffb5 | 8;
          poVar5 = std::ostream::_M_insert<unsigned_long>((ulong)&std::cout);
          std::__ostream_insert<char,std::char_traits<char>>(poVar5," DLC=",5);
          *(uint *)(poVar5 + *(long *)(*(long *)poVar5 + -0x18) + 0x18) =
               *(uint *)(poVar5 + *(long *)(*(long *)poVar5 + -0x18) + 0x18) & 0xffffffb5 | 2;
          poVar5 = (ostream *)std::ostream::operator<<(poVar5,(uint)local_68._4_1_);
          std::__ostream_insert<char,std::char_traits<char>>(poVar5," Data=[",7);
          if (local_68._4_1_ != '\0') {
            do {
              while( true ) {
                bVar2 = *(byte *)((long)&local_60 + lVar7);
                *(uint *)(__errno_location + *(long *)(std::cout + -0x18)) =
                     *(uint *)(__errno_location + *(long *)(std::cout + -0x18)) & 0xffffffb5 |
                     0x4008;
                std::ostream::operator<<((ostream *)&std::cout,(uint)bVar2);
                if ((int)lVar7 < (int)(local_68._4_1_ - 1)) break;
                lVar7 = lVar7 + 1;
                if ((uint)local_68._4_1_ == (uint)lVar7 ||
                    (int)(uint)local_68._4_1_ < (int)(uint)lVar7) goto LAB_001a7f10;
              }
              std::__ostream_insert<char,std::char_traits<char>>((ostream *)&std::cout," ",1);
              lVar7 = lVar7 + 1;
            } while ((int)lVar7 < (int)(uint)local_68._4_1_);
          }
LAB_001a7f10:
          std::__ostream_insert<char,std::char_traits<char>>((ostream *)&std::cout,"]",1);
          lVar7 = *(long *)(std::cout + -0x18);
          plVar6 = *(long **)(close + lVar7);
          *(uint *)(__errno_location + lVar7) = *(uint *)(__errno_location + lVar7) & 0xffffffb5 | 2
          ;
          if (plVar6 == (long *)0x0) goto LAB_001a8180;
          if ((char)plVar6[7] == '\0') {
            std::ctype<char>::_M_widen_init();
            if (*(code **)(*plVar6 + 0x30) != std::ctype<char>::do_widen) {
              (**(code **)(*plVar6 + 0x30))(plVar6,10);
            }
          }
          std::ostream::put(-0x10);
          std::ostream::flush();
        }
        bVar2 = local_68._4_1_;
        uStack_40 = 0;
        uStack_30 = 0;
        uStack_38 = 0;
        local_48 = local_68 & 0xffffffff;
        uStack_20 = 0;
        local_28 = 0;
        uStack_10 = 0;
        uStack_18 = 0;
        __memcpy_chk((long)&local_48 + 4,&local_60,local_68._4_1_,0x3c);
        local_7c = 0;
        FX_L1_Terminal_SetData(0,1,0,&local_48,bVar2 + 4,&local_7c);
      }
    }
    if ((local_6a & 1) == 0) goto LAB_001a7c98;
    local_58 = 0;
    local_50 = 0;
    sVar4 = read(*(int *)(this + 0x358),&local_58,0x10);
    if ((int)sVar4 != 0x10) goto LAB_001a7c98;
    if (*this != (MarvinRobot)0x0) {
      lVar7 = 0;
      std::__ostream_insert<char,std::char_traits<char>>
                ((ostream *)&std::cout,"[vcan1] CAN frame received: ID=0x",0x21);
      *(uint *)(__errno_location + *(long *)(std::cout + -0x18)) =
           *(uint *)(__errno_location + *(long *)(std::cout + -0x18)) & 0xffffffb5 | 8;
      poVar5 = std::ostream::_M_insert<unsigned_long>((ulong)&std::cout);
      std::__ostream_insert<char,std::char_traits<char>>(poVar5," DLC=",5);
      *(uint *)(poVar5 + *(long *)(*(long *)poVar5 + -0x18) + 0x18) =
           *(uint *)(poVar5 + *(long *)(*(long *)poVar5 + -0x18) + 0x18) & 0xffffffb5 | 2;
      poVar5 = (ostream *)std::ostream::operator<<(poVar5,(uint)local_58._4_1_);
      std::__ostream_insert<char,std::char_traits<char>>(poVar5," Data=[",7);
      if (local_58._4_1_ != '\0') {
        do {
          while( true ) {
            bVar2 = *(byte *)((long)&local_50 + lVar7);
            *(uint *)(__errno_location + *(long *)(std::cout + -0x18)) =
                 *(uint *)(__errno_location + *(long *)(std::cout + -0x18)) & 0xffffffb5 | 0x4008;
            std::ostream::operator<<((ostream *)&std::cout,(uint)bVar2);
            if ((int)lVar7 < (int)(local_58._4_1_ - 1)) break;
            lVar7 = lVar7 + 1;
            if ((uint)local_58._4_1_ == (uint)lVar7 || (int)(uint)local_58._4_1_ < (int)(uint)lVar7)
            goto LAB_001a8090;
          }
          std::__ostream_insert<char,std::char_traits<char>>((ostream *)&std::cout," ",1);
          lVar7 = lVar7 + 1;
        } while ((int)lVar7 < (int)(uint)local_58._4_1_);
      }
LAB_001a8090:
      std::__ostream_insert<char,std::char_traits<char>>((ostream *)&std::cout,"]",1);
      lVar7 = *(long *)(std::cout + -0x18);
      plVar6 = *(long **)(close + lVar7);
      *(uint *)(__errno_location + lVar7) = *(uint *)(__errno_location + lVar7) & 0xffffffb5 | 2;
      if (plVar6 == (long *)0x0) {
LAB_001a8180:
                    /* WARNING: Subroutine does not return */
        std::__throw_bad_cast();
      }
      if ((char)plVar6[7] == '\0') {
        std::ctype<char>::_M_widen_init();
        if (*(code **)(*plVar6 + 0x30) != std::ctype<char>::do_widen) {
          (**(code **)(*plVar6 + 0x30))(plVar6,10);
        }
      }
      std::ostream::put(-0x10);
      std::ostream::flush();
    }
    bVar2 = local_58._4_1_;
    uStack_40 = 0;
    uStack_30 = 0;
    uStack_38 = 0;
    local_48 = local_58 & 0xffffffff;
    uStack_20 = 0;
    local_28 = 0;
    uStack_10 = 0;
    uStack_18 = 0;
    __memcpy_chk((long)&local_48 + 4,&local_50,local_58._4_1_,0x3c);
    local_7c = 0;
    FX_L1_Terminal_SetData(1,1,0,&local_48,bVar2 + 4,&local_7c);
    MVar1 = this[0x35c];
  } while( true );
}

