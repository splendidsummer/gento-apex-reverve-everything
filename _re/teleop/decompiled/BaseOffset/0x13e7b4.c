// marvin_qp_controller::IkRequestBaseOffset::configure_closure

/* marvin_qp_controller::IkRequestBaseOffset::configure_closure(bool) */

void __thiscall
marvin_qp_controller::IkRequestBaseOffset::configure_closure(IkRequestBaseOffset *this,bool param_1)

{
  this[6] = (IkRequestBaseOffset)param_1;
  if ((!param_1) && (this[7] != (IkRequestBaseOffset)0x0)) {
    this[7] = (IkRequestBaseOffset)0x0;
    reset_closure_reference(this);
    return;
  }
  return;
}

