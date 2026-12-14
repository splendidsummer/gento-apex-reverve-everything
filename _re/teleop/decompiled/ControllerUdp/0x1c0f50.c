// RtudpReceiver::maintain_link

/* WARNING: Removing unreachable block (ram,0x001c10fc) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* RtudpReceiver::maintain_link() */

void __thiscall RtudpReceiver::maintain_link(RtudpReceiver *this)

{
  int iVar1;
  size_t __n;
  char *__cp;
  sockaddr local_18;
  long local_8;
  
  local_8 = ___stack_chk_guard;
  if ((this[0x71] == (RtudpReceiver)0x0) || (*(size_t *)(this + 0x30) == 0)) {
    return;
  }
  __n = *(size_t *)(this + 0x50);
  if (__n == 0) {
LAB_001c1088:
    if (*(int *)(this + 0x20) < 0) goto LAB_001c101c;
  }
  else {
    __cp = *(char **)(this + 0x48);
    if ((__n == *(size_t *)(this + 0x30)) &&
       (iVar1 = memcmp(__cp,*(void **)(this + 0x28),__n), iVar1 == 0)) goto LAB_001c1088;
    if (-1 < *(int *)(this + 0x20)) {
      local_18.sa_data[6] = '\0';
      local_18.sa_data[7] = '\0';
      local_18.sa_data[8] = '\0';
      local_18.sa_data[9] = '\0';
      local_18.sa_data[10] = '\0';
      local_18.sa_data[0xb] = '\0';
      local_18.sa_data[0xc] = '\0';
      local_18.sa_data[0xd] = '\0';
      local_18.sa_family = 2;
      local_18.sa_data[0] = '&';
      local_18.sa_data[1] = -0x71;
      local_18.sa_data[2] = '\0';
      local_18.sa_data[3] = '\0';
      local_18.sa_data[4] = '\0';
      local_18.sa_data[5] = '\0';
      iVar1 = inet_pton(2,__cp,local_18.sa_data + 2);
      if (iVar1 == 1) {
        sendto(*(int *)(this + 0x20),"RELEASELINK",0xb,0,&local_18,0x10);
      }
      __cp = *(char **)(this + 0x48);
    }
    *(undefined8 *)(this + 0x50) = 0;
    *__cp = '\0';
    if ((this[0x70] != (RtudpReceiver)0x0) && (*(long *)(this + 0x10) != 0)) {
      local_18._0_8_ = local_18._0_8_ & 0xffffffff00000000;
      (**(code **)(this + 0x18))(this,&local_18);
    }
    if ((*(int *)(this + 0x20) < 0) || (*(long *)(this + 0x30) == 0)) goto LAB_001c101c;
  }
  local_18.sa_data[6] = '\0';
  local_18.sa_data[7] = '\0';
  local_18.sa_data[8] = '\0';
  local_18.sa_data[9] = '\0';
  local_18.sa_data[10] = '\0';
  local_18.sa_data[0xb] = '\0';
  local_18.sa_data[0xc] = '\0';
  local_18.sa_data[0xd] = '\0';
  local_18.sa_family = 2;
  local_18.sa_data[0] = '&';
  local_18.sa_data[1] = -0x71;
  local_18.sa_data[2] = '\0';
  local_18.sa_data[3] = '\0';
  local_18.sa_data[4] = '\0';
  local_18.sa_data[5] = '\0';
  iVar1 = inet_pton(2,*(char **)(this + 0x28),local_18.sa_data + 2);
  if (iVar1 == 1) {
    sendto(*(int *)(this + 0x20),"APLYLINK",8,0,&local_18,0x10);
  }
LAB_001c101c:
  if (local_8 - ___stack_chk_guard != 0) {
                    /* WARNING: Subroutine does not return */
    __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
  }
  std::__cxx11::string::_M_assign((string *)(this + 0x48));
  return;
}

