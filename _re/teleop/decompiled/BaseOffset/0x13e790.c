// marvin_qp_controller::IkRequestBaseOffset::set_closure_active

/* marvin_qp_controller::IkRequestBaseOffset::set_closure_active(bool) */

void __thiscall
marvin_qp_controller::IkRequestBaseOffset::set_closure_active
          (IkRequestBaseOffset *this,bool param_1)

{
  if (this[7] != (IkRequestBaseOffset)(param_1 & (byte)this[6])) {
    this[7] = (IkRequestBaseOffset)(param_1 & (byte)this[6]);
    reset_closure_reference(this);
    return;
  }
  return;
}

