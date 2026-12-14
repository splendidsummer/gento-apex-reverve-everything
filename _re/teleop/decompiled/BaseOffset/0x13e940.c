// marvin_qp_controller::IkRequestBaseOffset::set_yaw_active

/* marvin_qp_controller::IkRequestBaseOffset::set_yaw_active(bool) */

void __thiscall
marvin_qp_controller::IkRequestBaseOffset::set_yaw_active(IkRequestBaseOffset *this,bool param_1)

{
  if (this[5] != (IkRequestBaseOffset)param_1) {
    this[5] = (IkRequestBaseOffset)param_1;
    this[10] = (IkRequestBaseOffset)0x0;
    *(undefined8 *)(this + 0x18) = 0;
    *(undefined8 *)(this + 0x20) = 0;
    *(undefined8 *)(this + 0x28) = 0;
  }
  return;
}

