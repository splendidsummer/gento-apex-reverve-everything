// marvin_qp_controller::IkRequestBaseOffset::reset

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* marvin_qp_controller::IkRequestBaseOffset::reset() */

void __thiscall marvin_qp_controller::IkRequestBaseOffset::reset(IkRequestBaseOffset *this)

{
  long lVar1;
  undefined1 *puVar2;
  
  lVar1 = ___stack_chk_guard;
  puVar2 = *(undefined1 **)(this + 0x70);
  *(undefined2 *)(this + 2) = 0;
  *(undefined8 *)(this + 0x78) = 0;
  *puVar2 = 0;
  *(undefined2 *)(this + 8) = 0;
  this[10] = (IkRequestBaseOffset)0x0;
  *(undefined8 *)(this + 0x28) = 0;
  *(undefined8 *)(this + 0xa0) = 0;
  *(undefined8 *)(this + 0x20) = 0;
  *(undefined8 *)(this + 0x18) = 0;
  *(undefined8 *)(this + 0x98) = 0;
  *(undefined8 *)(this + 0x90) = 0;
  *(undefined8 *)(this + 0xb0) = 0;
  *(undefined8 *)(this + 0xa8) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0xc0) = 0;
  *(undefined8 *)(this + 0xb8) = 0;
  *(undefined8 *)(this + 0xd0) = 0;
  *(undefined8 *)(this + 200) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0xe0) = 0;
  *(undefined8 *)(this + 0xd8) = 0;
  *(undefined8 *)(this + 0xe8) = 0x3ff0000000000000;
  *(undefined8 *)(this + 0xf8) = 0;
  *(undefined8 *)(this + 0xf0) = 0;
  *(undefined8 *)(this + 0x100) = 0;
  if (lVar1 - ___stack_chk_guard == 0) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail(lVar1 - ___stack_chk_guard,&__stack_chk_guard,0,puVar2,0);
}

