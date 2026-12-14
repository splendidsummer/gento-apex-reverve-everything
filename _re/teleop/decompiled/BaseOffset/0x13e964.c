// marvin_qp_controller::IkRequestBaseOffset::reset_if_frame_changed

/* marvin_qp_controller::IkRequestBaseOffset::reset_if_frame_changed(std::__cxx11::string const&) */

void __thiscall
marvin_qp_controller::IkRequestBaseOffset::reset_if_frame_changed
          (IkRequestBaseOffset *this,string *param_1)

{
  int iVar1;
  size_t __n;
  
  __n = *(size_t *)(this + 0x78);
  if (__n == *(size_t *)(param_1 + 8)) {
    if (__n == 0) {
      return;
    }
    iVar1 = memcmp(*(void **)(this + 0x70),*(void **)param_1,__n);
    if (iVar1 == 0) {
      return;
    }
  }
  std::__cxx11::string::_M_assign((string *)(this + 0x70));
  *(undefined2 *)(this + 2) = 0;
  this[10] = (IkRequestBaseOffset)0x0;
  *(undefined8 *)(this + 0x18) = 0;
  *(undefined8 *)(this + 0x20) = 0;
  *(undefined8 *)(this + 0x28) = 0;
  return;
}

