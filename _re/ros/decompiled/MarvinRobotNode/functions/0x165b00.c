// rea decompile_all
// name: MarvinRobotNode::get_faults_callback
// address: 0x165b00
// body: available
// range: 0x165b00-0x166077 inclusive
// non_contiguous: false
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Ghidra Listing reports a terminal call at 0x16606c to 0x120f10 <EXTERNAL>::std::__throw_bad_alloc (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Ghidra Listing reports a terminal call at 0x166074 to 0x120ec0 <EXTERNAL>::__stack_chk_fail (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an analyzable body return null; other decompiler failures remain explicit.
// pseudocode: provider-specific; not original source


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* MarvinRobotNode::get_faults_callback(std::shared_ptr<marvin_msgs::srv::GetRobotFaults_Request_<std::allocator<void>
   > >, std::shared_ptr<marvin_msgs::srv::GetRobotFaults_Response_<std::allocator<void> > >) */

void __thiscall
MarvinRobotNode::get_faults_callback(MarvinRobotNode *this,undefined8 param_2,long *param_3)

{
  undefined8 *puVar1;
  int *piVar2;
  long *plVar3;
  int *piVar4;
  bool bVar5;
  void *pvVar6;
  char cVar7;
  long lVar8;
  void *pvVar9;
  long lVar10;
  int *piVar11;
  void *__dest;
  size_t __n;
  char *pcVar12;
  ulong uVar13;
  undefined8 *puVar14;
  undefined8 *puVar15;
  ulong __n_00;
  undefined8 *puVar16;
  void *pvVar17;
  int local_94;
  undefined8 *local_90;
  undefined8 *puStack_88;
  long local_80;
  undefined1 *local_70;
  undefined8 uStack_68;
  undefined1 local_60;
  undefined7 uStack_5f;
  undefined1 *local_50;
  long local_48;
  undefined1 local_40;
  undefined7 uStack_3f;
  long lStack_38;
  undefined8 local_30;
  void *local_28;
  void *pvStack_20;
  void *local_18;
  undefined1 local_10;
  long local_8;
  
  local_8 = ___stack_chk_guard;
  local_94 = 0;
  local_90 = (undefined8 *)0x0;
  puStack_88 = (undefined8 *)0x0;
  local_80 = 0;
  uStack_68 = 0;
  local_60 = 0;
  local_70 = &local_60;
  cVar7 = MarvinRobot::GetFaults
                    (*(MarvinRobot **)(this + 0x428),(vector *)&local_90,(string *)&local_70,
                     &local_94);
  pcVar12 = (char *)*param_3;
  *pcVar12 = cVar7;
  *(long *)(pcVar12 + 8) = (long)local_94;
  std::__cxx11::string::_M_assign((string *)(pcVar12 + 0x10));
  lVar8 = *param_3;
  puVar15 = *(undefined8 **)(lVar8 + 0x38);
  puVar16 = *(undefined8 **)(lVar8 + 0x30);
  puVar14 = puVar16;
  lVar10 = lVar8;
  if (puVar15 != puVar16) {
    do {
      while( true ) {
        pvVar9 = (void *)puVar14[5];
        if (pvVar9 != (void *)0x0) {
          operator_delete(pvVar9,puVar14[7] - (long)pvVar9);
        }
        if ((undefined8 *)*puVar14 == puVar14 + 2) break;
        puVar1 = puVar14 + 9;
        operator_delete((undefined8 *)*puVar14,puVar14[2] + 1);
        puVar14 = puVar1;
        if (puVar15 == puVar1) goto LAB_00165be4;
      }
      puVar14 = puVar14 + 9;
    } while (puVar14 != puVar15);
LAB_00165be4:
    lVar10 = *param_3;
    *(undefined8 **)(lVar8 + 0x38) = puVar16;
  }
  std::
  vector<marvin_msgs::msg::RobotFault_<std::allocator<void>>,std::allocator<marvin_msgs::msg::RobotFault_<std::allocator<void>>>>
  ::reserve((vector<marvin_msgs::msg::RobotFault_<std::allocator<void>>,std::allocator<marvin_msgs::msg::RobotFault_<std::allocator<void>>>>
             *)(lVar10 + 0x30),(long)puStack_88 - (long)local_90 >> 6);
  puVar14 = puStack_88;
  if (puStack_88 != local_90) {
    puVar15 = local_90;
LAB_00165c28:
    do {
      local_48 = 0;
      local_40 = 0;
      local_28 = (void *)0x0;
      pvStack_20 = (void *)0x0;
      local_18 = (void *)0x0;
      local_50 = &local_40;
      std::__cxx11::string::_M_replace((ulong)&local_50,0,(char *)0x0,0x1af9d8);
      local_30 = 0;
      local_10 = 0;
      std::__cxx11::string::_M_assign((string *)&local_50);
      local_30 = puVar15[4];
      if (&local_28 != (void **)(puVar15 + 5)) {
        pvVar9 = (void *)puVar15[5];
        pvVar17 = (void *)puVar15[6];
        __n_00 = (long)pvVar17 - (long)pvVar9;
        uVar13 = (long)local_18 - (long)local_28;
        if (uVar13 < __n_00) {
          if (__n_00 == 0) {
            __dest = (void *)0x0;
          }
          else {
            if (0x7ffffffffffffffc < __n_00) {
              if ((long)__n_00 < 0) {
                std::__throw_bad_array_new_length();
              }
                    /* WARNING: Subroutine does not return */
              std::__throw_bad_alloc();
            }
            __dest = operator_new(__n_00);
            uVar13 = (long)local_18 - (long)local_28;
          }
          pvVar6 = local_28;
          if (pvVar17 != pvVar9) {
            __dest = memcpy(__dest,pvVar9,__n_00);
          }
          if (pvVar6 != (void *)0x0) {
            operator_delete(pvVar6,uVar13);
          }
          pvStack_20 = (void *)((long)__dest + __n_00);
          local_28 = __dest;
          local_18 = pvStack_20;
        }
        else {
          __n = (long)pvStack_20 - (long)local_28;
          if (__n < __n_00) {
            lVar10 = 0;
            if (__n != 0) {
              memmove(local_28,pvVar9,__n);
              pvVar9 = (void *)puVar15[5];
              pvVar17 = (void *)puVar15[6];
              lVar10 = (long)pvStack_20 - (long)local_28;
            }
            pvVar9 = (void *)((long)pvVar9 + lVar10);
            if (pvVar9 == pvVar17) goto LAB_00165f80;
            memmove(pvStack_20,pvVar9,(long)pvVar17 - (long)pvVar9);
            pvStack_20 = (void *)((long)local_28 + __n_00);
          }
          else if (pvVar17 == pvVar9) {
LAB_00165f80:
            pvStack_20 = (void *)((long)local_28 + __n_00);
          }
          else {
            memmove(local_28,pvVar9,__n_00);
            pvStack_20 = (void *)((long)local_28 + __n_00);
          }
        }
      }
      local_10 = true;
      if (*(int *)((long)puVar15 + 0x24) == 0) {
        piVar11 = (int *)puVar15[5];
        piVar4 = (int *)puVar15[6];
        lVar10 = (long)piVar4 - (long)piVar11;
        if (0 < lVar10 >> 4) {
          piVar2 = piVar11 + (lVar10 >> 4) * 4;
          do {
            if (*piVar11 != 0) goto LAB_00165d24;
            if (piVar11[1] != 0) {
              local_10 = piVar4 != piVar11 + 1;
              goto LAB_00165d30;
            }
            if (piVar11[2] != 0) {
              local_10 = piVar4 != piVar11 + 2;
              goto LAB_00165d30;
            }
            if (piVar11[3] != 0) {
              local_10 = piVar4 != piVar11 + 3;
              goto LAB_00165d30;
            }
            piVar11 = piVar11 + 4;
          } while (piVar2 != piVar11);
          lVar10 = (long)piVar4 - (long)piVar11;
        }
        lVar10 = lVar10 >> 2;
        if (lVar10 == 2) {
LAB_00166038:
          if (*piVar11 == 0) {
            piVar11 = piVar11 + 1;
LAB_00166044:
            local_10 = false;
            if (*piVar11 == 0) goto LAB_00165d30;
          }
        }
        else {
          if (lVar10 != 3) {
            if (lVar10 != 1) {
              local_10 = false;
              goto LAB_00165d30;
            }
            goto LAB_00166044;
          }
          if (*piVar11 == 0) {
            piVar11 = piVar11 + 1;
            goto LAB_00166038;
          }
        }
LAB_00165d24:
        local_10 = piVar4 != piVar11;
      }
LAB_00165d30:
      lVar10 = *param_3;
      plVar3 = *(long **)(lVar10 + 0x38);
      if (plVar3 == *(long **)(lVar10 + 0x40)) {
        std::
        vector<marvin_msgs::msg::RobotFault_<std::allocator<void>>,std::allocator<marvin_msgs::msg::RobotFault_<std::allocator<void>>>>
        ::_M_realloc_insert<marvin_msgs::msg::RobotFault_<std::allocator<void>>>
                  ((vector<marvin_msgs::msg::RobotFault_<std::allocator<void>>,std::allocator<marvin_msgs::msg::RobotFault_<std::allocator<void>>>>
                    *)(lVar10 + 0x30),plVar3,(string *)&local_50);
        if (local_28 != (void *)0x0) {
          operator_delete(local_28,(long)local_18 - (long)local_28);
        }
        if (local_50 != &local_40) {
          puVar15 = puVar15 + 8;
          operator_delete(local_50,CONCAT71(uStack_3f,local_40) + 1);
          if (puVar14 == puVar15) break;
          goto LAB_00165c28;
        }
      }
      else {
        *plVar3 = (long)(plVar3 + 2);
        if (local_50 == &local_40) {
          plVar3[2] = CONCAT71(uStack_3f,local_40);
          plVar3[3] = lStack_38;
        }
        else {
          *plVar3 = (long)local_50;
          plVar3[2] = CONCAT71(uStack_3f,local_40);
        }
        *(undefined2 *)(plVar3 + 4) = (undefined2)local_30;
        plVar3[1] = local_48;
        *(undefined2 *)((long)plVar3 + 0x22) = local_30._2_2_;
        *(undefined4 *)((long)plVar3 + 0x24) = local_30._4_4_;
        lVar8 = *(long *)(lVar10 + 0x38);
        plVar3[6] = (long)pvStack_20;
        plVar3[5] = (long)local_28;
        plVar3[7] = (long)local_18;
        *(undefined1 *)(plVar3 + 8) = local_10;
        *(long *)(lVar10 + 0x38) = lVar8 + 0x48;
      }
      puVar15 = puVar15 + 8;
    } while (puVar14 != puVar15);
  }
  if (*(long *)(*param_3 + 0x18) == 0) {
    if (cVar7 == '\0') {
      pcVar12 = "Failed to query robot fault status.";
    }
    else {
      pcVar12 = "Robot fault status queried successfully.";
    }
    std::__cxx11::string::_M_replace(*param_3 + 0x10,0,(char *)0x0,(ulong)pcVar12);
  }
  puVar14 = local_90;
  puVar15 = puStack_88;
  puVar16 = puStack_88;
  if (local_70 != &local_60) {
    operator_delete(local_70,CONCAT71(uStack_5f,local_60) + 1);
    puVar14 = local_90;
    puVar15 = puStack_88;
    puVar16 = puStack_88;
  }
  for (; puVar1 = puStack_88, bVar5 = puVar14 != puStack_88, puStack_88 = puVar16, bVar5;
      puVar14 = puVar14 + 8) {
    while( true ) {
      pvVar9 = (void *)puVar14[5];
      if (pvVar9 != (void *)0x0) {
        operator_delete(pvVar9,puVar14[7] - (long)pvVar9);
      }
      puVar15 = (undefined8 *)*puVar14;
      if (puVar15 == puVar14 + 2) break;
      plVar3 = puVar14 + 2;
      puVar14 = puVar14 + 8;
      operator_delete(puVar15,*plVar3 + 1);
      puVar15 = local_90;
      if (puVar1 == puVar14) goto LAB_00165e58;
    }
    puVar15 = local_90;
    puVar16 = puStack_88;
    puStack_88 = puVar1;
  }
LAB_00165e58:
  if (puVar15 != (undefined8 *)0x0) {
    operator_delete(puVar15,local_80 - (long)puVar15);
  }
  if (local_8 - ___stack_chk_guard != 0) {
                    /* WARNING: Subroutine does not return */
    __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
  }
  return;
}

