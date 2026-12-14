// marvin_qp_controller::resolve_qp_config_path

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* marvin_qp_controller::resolve_qp_config_path(std::__cxx11::string const&, std::__cxx11::string
   const&, std::__cxx11::string const&) */

void __thiscall
marvin_qp_controller::resolve_qp_config_path
          (marvin_qp_controller *this,string *param_1,string *param_2,string *param_3)

{
  long lVar1;
  undefined8 *puVar2;
  long *plVar3;
  long *in_x8;
  long *local_68;
  long local_60;
  long local_58 [2];
  long *local_48;
  long local_40;
  long local_38;
  undefined8 uStack_30;
  long *local_28;
  long local_20;
  long local_18;
  undefined8 uStack_10;
  long local_8;
  
                    /* catch() { ... } // from try @ 0023aab4 with catch @ 0023aad0 */
                    /* catch() { ... } // from try @ 0023ab20 with catch @ 0023aae8 */
  local_8 = ___stack_chk_guard;
                    /* try { // try from 0023ab08 to 0033ab0b has its CatchHandler @ 0023ab24 */
  if ((*(long *)(param_1 + 8) == 0) || (**(char **)param_1 == '/')) {
                    /* try { // try from 0023ab20 to 0033ab3b has its CatchHandler @ 0023aae8 */
                    /* catch() { ... } // from try @ 0023ab08 with catch @ 0023ab24 */
    *in_x8 = (long)(in_x8 + 2);
    std::__cxx11::string::_M_construct<char*>();
  }
  else {
                    /* try { // try from 0023ab74 to 0033ab8f has its CatchHandler @ 0023ab3c */
                    /* catch() { ... } // from try @ 0023ab5c with catch @ 0023ab78 */
    lVar1 = std::__cxx11::string::find((char)param_1,0x2f);
    if (lVar1 == -1) {
      lVar1 = *(long *)this;
                    /* catch() { ... } // from try @ 0023abc8 with catch @ 0023ab90 */
      if (*(long *)(param_2 + 8) != 0) {
        local_68 = local_58;
        std::__cxx11::string::_M_construct<char*>(&local_68,lVar1,lVar1 + *(long *)(this + 8));
                    /* try { // try from 0023abb0 to 0033abb3 has its CatchHandler @ 0023abcc */
        if (0x3fffffffffffffffU - local_60 < 8) {
                    /* WARNING: Subroutine does not return */
          std::__throw_length_error("basic_string::append");
        }
                    /* try { // try from 0023abc8 to 0033abe3 has its CatchHandler @ 0023ab90 */
                    /* catch() { ... } // from try @ 0023abb0 with catch @ 0023abcc */
        std::__cxx11::string::_M_append((char *)&local_68,0x2cba50);
        puVar2 = (undefined8 *)std::__cxx11::string::_M_append((char *)&local_68,*(ulong *)param_2);
                    /* catch() { ... } // from try @ 0023ac1c with catch @ 0023abe4 */
        if ((long *)*puVar2 == puVar2 + 2) {
                    /* try { // try from 0023ae14 to 0033ae2f has its CatchHandler @ 0023addc */
          local_38 = puVar2[2];
          uStack_30 = puVar2[3];
          local_48 = &local_38;
                    /* catch() { ... } // from try @ 0023adfc with catch @ 0023ae18 */
        }
        else {
          local_38 = puVar2[2];
          local_48 = (long *)*puVar2;
        }
        local_40 = puVar2[1];
                    /* try { // try from 0023ac04 to 0033ac07 has its CatchHandler @ 0023ac20 */
        *puVar2 = puVar2 + 2;
        puVar2[1] = 0;
        *(undefined1 *)(puVar2 + 2) = 0;
                    /* try { // try from 0023ac1c to 0033ac37 has its CatchHandler @ 0023abe4 */
        if (local_40 == 0x3fffffffffffffff) {
                    /* WARNING: Subroutine does not return */
          std::__throw_length_error("basic_string::append");
        }
                    /* catch() { ... } // from try @ 0023ac04 with catch @ 0023ac20 */
        puVar2 = (undefined8 *)std::__cxx11::string::_M_append((char *)&local_48,0x2aeac8);
                    /* catch() { ... } // from try @ 0023ac70 with catch @ 0023ac38 */
        if ((long *)*puVar2 == puVar2 + 2) {
          local_18 = puVar2[2];
          uStack_10 = puVar2[3];
          local_28 = &local_18;
        }
        else {
          local_18 = puVar2[2];
          local_28 = (long *)*puVar2;
        }
                    /* try { // try from 0023ac58 to 0033ac5b has its CatchHandler @ 0023ac74 */
        local_20 = puVar2[1];
        *puVar2 = puVar2 + 2;
        puVar2[1] = 0;
        *(undefined1 *)(puVar2 + 2) = 0;
                    /* try { // try from 0023ac70 to 0033ac8b has its CatchHandler @ 0023ac38 */
        plVar3 = (long *)std::__cxx11::string::_M_append((char *)&local_28,*(ulong *)param_1);
                    /* catch() { ... } // from try @ 0023ac58 with catch @ 0023ac74 */
        *in_x8 = (long)(in_x8 + 2);
        if ((long *)*plVar3 == plVar3 + 2) {
                    /* try { // try from 0023adfc to 0033adff has its CatchHandler @ 0023ae18 */
          lVar1 = plVar3[3];
          in_x8[2] = plVar3[2];
          in_x8[3] = lVar1;
        }
        else {
                    /* catch() { ... } // from try @ 0023acc4 with catch @ 0023ac8c */
          lVar1 = plVar3[2];
          *in_x8 = *plVar3;
          in_x8[2] = lVar1;
        }
        in_x8[1] = plVar3[1];
        *plVar3 = (long)(plVar3 + 2);
        plVar3[1] = 0;
        *(undefined1 *)(plVar3 + 2) = 0;
                    /* try { // try from 0023acac to 0033acaf has its CatchHandler @ 0023acc8 */
        if (local_28 != &local_18) {
          operator_delete(local_28,local_18 + 1);
        }
                    /* try { // try from 0023acc4 to 0033acdf has its CatchHandler @ 0023ac8c */
                    /* catch() { ... } // from try @ 0023acac with catch @ 0023acc8 */
        if (local_48 != &local_38) {
          operator_delete(local_48,local_38 + 1);
        }
                    /* catch() { ... } // from try @ 0023ad18 with catch @ 0023ace0 */
        if (local_68 != local_58) {
          operator_delete(local_68,local_58[0] + 1);
        }
        goto LAB_0023ab38;
      }
                    /* try { // try from 0023ada8 to 0033adab has its CatchHandler @ 0023adc4 */
      local_28 = &local_18;
      std::__cxx11::string::_M_construct<char*>(&local_28,lVar1,lVar1 + *(long *)(this + 8));
                    /* try { // try from 0023adc0 to 0033addb has its CatchHandler @ 0023ad88 */
                    /* catch() { ... } // from try @ 0023ada8 with catch @ 0023adc4 */
      if (0x3fffffffffffffffU - local_20 < 8) {
                    /* try { // try from 0023ae50 to 0033ae53 has its CatchHandler @ 0023ae6c */
                    /* WARNING: Subroutine does not return */
        std::__throw_length_error("basic_string::append");
      }
                    /* catch() { ... } // from try @ 0023ae14 with catch @ 0023addc */
      std::__cxx11::string::_M_append((char *)&local_28,0x2cba50);
      plVar3 = (long *)std::__cxx11::string::_M_append((char *)&local_28,*(ulong *)param_1);
    }
    else {
                    /* try { // try from 0023ad00 to 0033ad03 has its CatchHandler @ 0023ad1c */
      local_28 = &local_18;
      std::__cxx11::string::_M_construct<char*>
                (&local_28,*(long *)this,*(long *)this + *(long *)(this + 8));
                    /* try { // try from 0023ad18 to 0033ad33 has its CatchHandler @ 0023ace0 */
                    /* catch() { ... } // from try @ 0023ad00 with catch @ 0023ad1c */
      if (0x3fffffffffffffffU - local_20 < 8) {
                    /* WARNING: Subroutine does not return */
                    /* catch() { ... } // from try @ 0023ae68 with catch @ 0023ae30 */
        std::__throw_length_error("basic_string::append");
      }
                    /* catch() { ... } // from try @ 0023ad6c with catch @ 0023ad34 */
      std::__cxx11::string::_M_append((char *)&local_28,0x2cba50);
      plVar3 = (long *)std::__cxx11::string::_M_append((char *)&local_28,*(ulong *)param_1);
    }
    *in_x8 = (long)(in_x8 + 2);
                    /* try { // try from 0023ad54 to 0033ad57 has its CatchHandler @ 0023ad70 */
    if ((long *)*plVar3 == plVar3 + 2) {
      lVar1 = plVar3[3];
      in_x8[2] = plVar3[2];
      in_x8[3] = lVar1;
    }
    else {
      lVar1 = plVar3[2];
      *in_x8 = *plVar3;
      in_x8[2] = lVar1;
    }
                    /* try { // try from 0023ad6c to 0033ad87 has its CatchHandler @ 0023ad34 */
                    /* catch() { ... } // from try @ 0023ad54 with catch @ 0023ad70 */
    in_x8[1] = plVar3[1];
    *plVar3 = (long)(plVar3 + 2);
    plVar3[1] = 0;
    *(undefined1 *)(plVar3 + 2) = 0;
    if (local_28 != &local_18) {
                    /* catch() { ... } // from try @ 0023adc0 with catch @ 0023ad88 */
      operator_delete(local_28,local_18 + 1);
    }
  }
LAB_0023ab38:
                    /* catch() { ... } // from try @ 0023ab74 with catch @ 0023ab3c */
  if (local_8 - ___stack_chk_guard != 0) {
                    /* WARNING: Subroutine does not return */
    __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
  }
                    /* try { // try from 0023ab5c to 0033ab5f has its CatchHandler @ 0023ab78 */
  return;
}

