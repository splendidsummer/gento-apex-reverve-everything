// rea decompile_all
// name: MarvinRobotNode::~MarvinRobotNode
// address: 0x14c820
// body: available
// range: 0x14c820-0x14ce13 inclusive
// non_contiguous: false
// provider: Ghidra 12.1.4 (ghidra)
// analysis_profile: a842f0c28ed58e8f7f911995842ec7f25c5d06dbed538e576eb5d2d7c030f97f
// limitations: The session serves operations only after Ghidra reports default auto-analysis complete; incomplete analysis does not expose partial results.; The imported Program and temporary project are ephemeral and deleted on close. Annotation operations edit session database metadata; original executable bytes are never written.; Cancelling an active Ghidra request terminates its ephemeral database and discards session annotations. The selected target remains open; the next provider query imports the original artifact again.; Default-space addresses use lowercase 0x-prefixed hexadecimal; other address spaces use <percent-encoded-space>:0x<hex>.; Ghidra Listing reports a terminal call at 0x14cd80 to 0x120dd0 <EXTERNAL>::rclcpp::Node::~Node (external=false, thunk=true, hasNoReturn=false); fallthrough is excluded by Ghidra's flow model. The reason for the terminal flow is not established by this observation.; Ghidra Listing reports a terminal call at 0x14ce10 to 0x120de0 <EXTERNAL>::std::terminate (external=false, thunk=true, hasNoReturn=true); fallthrough is excluded by Ghidra's flow model. This records Ghidra's FunctionManager flag, not an independent verification that the callee cannot return.; Pseudocode is Ghidra decompiler output, not original source and not text-equivalent to Hopper output.; External functions and functions without an analyzable body return null; other decompiler failures remain explicit.
// pseudocode: provider-specific; not original source


/* MarvinRobotNode::~MarvinRobotNode() */

void __thiscall MarvinRobotNode::~MarvinRobotNode(MarvinRobotNode *this)

{
  long *plVar1;
  void *pvVar2;
  undefined8 *puVar3;
  MarvinRobot *pMVar4;
  undefined8 *puVar5;
  undefined8 *puVar6;
  
  pMVar4 = *(MarvinRobot **)(this + 0x428);
  *(undefined ***)this = &PTR__MarvinRobotNode_001f1ce8;
  *(undefined8 *)(this + 0x428) = 0;
  if (pMVar4 != (MarvinRobot *)0x0) {
    MarvinRobot::~MarvinRobot(pMVar4);
    operator_delete(pMVar4,0x738);
  }
  if (*(MarvinRobotNode **)(this + 0xc30) != this + 0xc40) {
    operator_delete(*(MarvinRobotNode **)(this + 0xc30),*(long *)(this + 0xc40) + 1);
  }
  if (*(MarvinRobotNode **)(this + 0xc08) != this + 0xc18) {
    operator_delete(*(MarvinRobotNode **)(this + 0xc08),*(long *)(this + 0xc18) + 1);
  }
  if (*(MarvinRobotNode **)(this + 0xbe0) != this + 0xbf0) {
    operator_delete(*(MarvinRobotNode **)(this + 0xbe0),*(long *)(this + 0xbf0) + 1);
  }
  if ((*(long *)(this + 0xbd0) != 0) || (*(long *)(this + 0xbc8) != 0)) {
                    /* WARNING: Subroutine does not return */
    std::terminate();
  }
  pvVar2 = *(void **)(this + 0x770);
  if (pvVar2 != (void *)0x0) {
    operator_delete(pvVar2,*(long *)(this + 0x780) - (long)pvVar2);
  }
  pvVar2 = *(void **)(this + 0x758);
  if (pvVar2 != (void *)0x0) {
    operator_delete(pvVar2,*(long *)(this + 0x768) - (long)pvVar2);
  }
  pvVar2 = *(void **)(this + 0x740);
  if (pvVar2 != (void *)0x0) {
    operator_delete(pvVar2,*(long *)(this + 0x750) - (long)pvVar2);
  }
  pvVar2 = *(void **)(this + 0x728);
  if (pvVar2 != (void *)0x0) {
    operator_delete(pvVar2,*(long *)(this + 0x738) - (long)pvVar2);
  }
  pvVar2 = *(void **)(this + 0x710);
  if (pvVar2 != (void *)0x0) {
    operator_delete(pvVar2,*(long *)(this + 0x720) - (long)pvVar2);
  }
  pvVar2 = *(void **)(this + 0x668);
  if (pvVar2 != (void *)0x0) {
    operator_delete(pvVar2,*(long *)(this + 0x678) - (long)pvVar2);
  }
  pvVar2 = *(void **)(this + 0x650);
  if (pvVar2 != (void *)0x0) {
    operator_delete(pvVar2,*(long *)(this + 0x660) - (long)pvVar2);
  }
  pvVar2 = *(void **)(this + 0x638);
  if (pvVar2 != (void *)0x0) {
    operator_delete(pvVar2,*(long *)(this + 0x648) - (long)pvVar2);
  }
  pvVar2 = *(void **)(this + 0x620);
  if (pvVar2 != (void *)0x0) {
    operator_delete(pvVar2,*(long *)(this + 0x630) - (long)pvVar2);
  }
  if (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x618) !=
      (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release
              (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x618));
  }
  if (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x608) !=
      (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release
              (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x608));
  }
  if (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x5f8) !=
      (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release
              (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x5f8));
  }
  if (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x5e8) !=
      (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release
              (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x5e8));
  }
  if (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x5d8) !=
      (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release
              (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x5d8));
  }
  if (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x5c8) !=
      (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release
              (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x5c8));
  }
  if (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x5b8) !=
      (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release
              (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x5b8));
  }
  if (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x5a8) !=
      (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release
              (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x5a8));
  }
  if (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x598) !=
      (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release
              (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x598));
  }
  if (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x588) !=
      (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release
              (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x588));
  }
  if (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x578) !=
      (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release
              (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x578));
  }
  if (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x568) !=
      (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release
              (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x568));
  }
  if (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x558) !=
      (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release
              (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x558));
  }
  if (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x548) !=
      (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release
              (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x548));
  }
  if (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x538) !=
      (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release
              (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x538));
  }
  if (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x528) !=
      (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release
              (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x528));
  }
  if (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x518) !=
      (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release
              (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x518));
  }
  if (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x508) !=
      (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release
              (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x508));
  }
  if (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x4f8) !=
      (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release
              (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x4f8));
  }
  if (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x4e8) !=
      (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release
              (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x4e8));
  }
  if (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x4d8) !=
      (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release
              (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x4d8));
  }
  if (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x4c8) !=
      (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release
              (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x4c8));
  }
  if (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x4b8) !=
      (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release
              (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x4b8));
  }
  if (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x4a8) !=
      (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release
              (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x4a8));
  }
  if (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x498) !=
      (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release
              (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x498));
  }
  if (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x488) !=
      (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release
              (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x488));
  }
  if (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x478) !=
      (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release
              (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x478));
  }
  if (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x468) !=
      (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release
              (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x468));
  }
  if (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x458) !=
      (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release
              (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x458));
  }
  if (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x448) !=
      (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release
              (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x448));
  }
  if (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x438) !=
      (_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> *)0x0) {
    std::_Sp_counted_base<(__gnu_cxx::_Lock_policy)2>::_M_release
              (*(_Sp_counted_base<(__gnu_cxx::_Lock_policy)2> **)(this + 0x438));
  }
  pMVar4 = *(MarvinRobot **)(this + 0x428);
  if (pMVar4 != (MarvinRobot *)0x0) {
    MarvinRobot::~MarvinRobot(pMVar4);
    operator_delete(pMVar4,0x738);
  }
  puVar5 = *(undefined8 **)(this + 0x410);
  puVar6 = *(undefined8 **)(this + 0x418);
  if (puVar5 != puVar6) {
    do {
      while (puVar3 = (undefined8 *)*puVar5, puVar3 != puVar5 + 2) {
        plVar1 = puVar5 + 2;
        puVar5 = puVar5 + 4;
        operator_delete(puVar3,*plVar1 + 1);
        if (puVar6 == puVar5) {
          puVar6 = *(undefined8 **)(this + 0x410);
          goto LAB_0014cb4c;
        }
      }
      puVar5 = puVar5 + 4;
    } while (puVar6 != puVar5);
    puVar6 = *(undefined8 **)(this + 0x410);
  }
LAB_0014cb4c:
  if (puVar6 != (undefined8 *)0x0) {
    operator_delete(puVar6,*(long *)(this + 0x420) - (long)puVar6);
  }
  puVar5 = *(undefined8 **)(this + 0x3f8);
  puVar6 = *(undefined8 **)(this + 0x400);
  if (puVar5 != puVar6) {
    do {
      while (puVar3 = (undefined8 *)*puVar5, puVar3 != puVar5 + 2) {
        plVar1 = puVar5 + 2;
        puVar5 = puVar5 + 4;
        operator_delete(puVar3,*plVar1 + 1);
        if (puVar6 == puVar5) {
          puVar6 = *(undefined8 **)(this + 0x3f8);
          goto LAB_0014cba4;
        }
      }
      puVar5 = puVar5 + 4;
    } while (puVar6 != puVar5);
    puVar6 = *(undefined8 **)(this + 0x3f8);
  }
LAB_0014cba4:
  if (puVar6 != (undefined8 *)0x0) {
    operator_delete(puVar6,*(long *)(this + 0x408) - (long)puVar6);
  }
  puVar5 = *(undefined8 **)(this + 0x3e0);
  puVar6 = *(undefined8 **)(this + 1000);
  if (puVar5 != puVar6) {
    do {
      while (puVar3 = (undefined8 *)*puVar5, puVar3 != puVar5 + 2) {
        plVar1 = puVar5 + 2;
        puVar5 = puVar5 + 4;
        operator_delete(puVar3,*plVar1 + 1);
        if (puVar6 == puVar5) {
          puVar6 = *(undefined8 **)(this + 0x3e0);
          goto LAB_0014cbfc;
        }
      }
      puVar5 = puVar5 + 4;
    } while (puVar6 != puVar5);
    puVar6 = *(undefined8 **)(this + 0x3e0);
  }
LAB_0014cbfc:
  if (puVar6 != (undefined8 *)0x0) {
    operator_delete(puVar6,*(long *)(this + 0x3f0) - (long)puVar6);
  }
  puVar5 = *(undefined8 **)(this + 0x3c8);
  puVar6 = *(undefined8 **)(this + 0x3d0);
  if (puVar5 != puVar6) {
    do {
      while (puVar3 = (undefined8 *)*puVar5, puVar3 != puVar5 + 2) {
        plVar1 = puVar5 + 2;
        puVar5 = puVar5 + 4;
        operator_delete(puVar3,*plVar1 + 1);
        if (puVar6 == puVar5) {
          puVar6 = *(undefined8 **)(this + 0x3c8);
          goto LAB_0014cc54;
        }
      }
      puVar5 = puVar5 + 4;
    } while (puVar6 != puVar5);
    puVar6 = *(undefined8 **)(this + 0x3c8);
  }
LAB_0014cc54:
  if (puVar6 != (undefined8 *)0x0) {
    operator_delete(puVar6,*(long *)(this + 0x3d8) - (long)puVar6);
  }
  puVar5 = *(undefined8 **)(this + 0x3b0);
  puVar6 = *(undefined8 **)(this + 0x3b8);
  if (puVar5 != puVar6) {
    do {
      while (puVar3 = (undefined8 *)*puVar5, puVar3 != puVar5 + 2) {
        plVar1 = puVar5 + 2;
        puVar5 = puVar5 + 4;
        operator_delete(puVar3,*plVar1 + 1);
        if (puVar6 == puVar5) {
          puVar6 = *(undefined8 **)(this + 0x3b0);
          goto LAB_0014ccac;
        }
      }
      puVar5 = puVar5 + 4;
    } while (puVar6 != puVar5);
    puVar6 = *(undefined8 **)(this + 0x3b0);
  }
LAB_0014ccac:
  if (puVar6 != (undefined8 *)0x0) {
    operator_delete(puVar6,*(long *)(this + 0x3c0) - (long)puVar6);
  }
  puVar5 = *(undefined8 **)(this + 0x398);
  puVar6 = *(undefined8 **)(this + 0x3a0);
  if (puVar5 != puVar6) {
    do {
      while (puVar3 = (undefined8 *)*puVar5, puVar3 != puVar5 + 2) {
        plVar1 = puVar5 + 2;
        puVar5 = puVar5 + 4;
        operator_delete(puVar3,*plVar1 + 1);
        if (puVar6 == puVar5) {
          puVar6 = *(undefined8 **)(this + 0x398);
          goto LAB_0014cd04;
        }
      }
      puVar5 = puVar5 + 4;
    } while (puVar6 != puVar5);
    puVar6 = *(undefined8 **)(this + 0x398);
  }
LAB_0014cd04:
  if (puVar6 != (undefined8 *)0x0) {
    operator_delete(puVar6,*(long *)(this + 0x3a8) - (long)puVar6);
  }
  puVar5 = *(undefined8 **)(this + 0x380);
  puVar6 = *(undefined8 **)(this + 0x388);
  if (puVar5 != puVar6) {
    do {
      while (puVar3 = (undefined8 *)*puVar5, puVar3 != puVar5 + 2) {
        plVar1 = puVar5 + 2;
        puVar5 = puVar5 + 4;
        operator_delete(puVar3,*plVar1 + 1);
        if (puVar6 == puVar5) {
          puVar6 = *(undefined8 **)(this + 0x380);
          goto LAB_0014cd5c;
        }
      }
      puVar5 = puVar5 + 4;
    } while (puVar6 != puVar5);
    puVar6 = *(undefined8 **)(this + 0x380);
  }
LAB_0014cd5c:
  if (puVar6 != (undefined8 *)0x0) {
    operator_delete(puVar6,*(long *)(this + 0x390) - (long)puVar6);
  }
  rclcpp::Node::~Node((Node *)this);
  return;
}

