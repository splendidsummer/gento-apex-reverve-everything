// ControllerUdpNode::poll_udp

/* ControllerUdpNode::poll_udp() */

void __thiscall ControllerUdpNode::poll_udp(ControllerUdpNode *this)

{
  listen_udp_arm(this,*(int *)(this + 0x654),true);
  listen_udp_arm(this,*(int *)(this + 0x658),false);
  listen_udp_body(this);
  if (*(RtudpReceiver **)(this + 0x670) != (RtudpReceiver *)0x0) {
    RtudpReceiver::poll(*(RtudpReceiver **)(this + 0x670));
    return;
  }
  return;
}

