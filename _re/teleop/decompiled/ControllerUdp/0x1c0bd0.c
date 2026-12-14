// RtudpReceiver::poll

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* RtudpReceiver::poll() */

void __thiscall RtudpReceiver::poll(RtudpReceiver *this)

{
  uint uVar1;
  RtudpReceiver RVar2;
  int iVar3;
  ssize_t sVar4;
  long lVar5;
  uint uVar6;
  ushort *puVar7;
  RtudpReceiver RVar9;
  socklen_t local_614;
  undefined4 local_610;
  sockaddr local_608;
  undefined8 local_5f8;
  undefined8 uStack_5f0;
  int local_5e8;
  char local_5e4;
  char local_32b;
  char local_32a;
  char local_329;
  char local_328;
  ushort local_301 [4];
  undefined1 auStack_2f8 [752];
  long local_8;
  ushort *puVar8;
  
  RVar2 = this[0x71];
  local_8 = ___stack_chk_guard;
  if ((RVar2 == (RtudpReceiver)0x0) || (*(int *)(this + 0x20) < 0)) goto LAB_001c0cd8;
  memset(auStack_2f8,0,0x2ea);
  local_614 = 0x10;
  local_608.sa_family = 0;
  local_608.sa_data[0] = '\0';
  local_608.sa_data[1] = '\0';
  local_608.sa_data[2] = '\0';
  local_608.sa_data[3] = '\0';
  local_608.sa_data[4] = '\0';
  local_608.sa_data[5] = '\0';
  local_608.sa_data[6] = '\0';
  local_608.sa_data[7] = '\0';
  local_608.sa_data[8] = '\0';
  local_608.sa_data[9] = '\0';
  local_608.sa_data[10] = '\0';
  local_608.sa_data[0xb] = '\0';
  local_608.sa_data[0xc] = '\0';
  local_608.sa_data[0xd] = '\0';
  memset(&local_5e8,0,0x2e9);
  local_5f8 = 0;
  uStack_5f0 = 0;
  iVar3 = inet_pton(2,*(char **)(this + 0x28),(void *)((long)&local_5f8 + 4));
  if (iVar3 == 1) {
    RVar9 = (RtudpReceiver)0x0;
    while( true ) {
      local_614 = 0x10;
      sVar4 = recvfrom(*(int *)(this + 0x20),auStack_2f8,0x2ea,0,&local_608,&local_614);
      if (sVar4 < 0) break;
      if (sVar4 == 0x2e9) {
        if (local_608.sa_data._2_4_ == local_5f8._4_4_) {
          memcpy(&local_5e8,auStack_2f8,0x2e9);
          RVar9 = RVar2;
        }
      }
    }
    if (((RVar9 == (RtudpReceiver)0x0) || (local_5e8 != 0x4f434950)) || (local_5e4 != '9')) {
LAB_001c0cc8:
      if (this[0x70] == (RtudpReceiver)0x0) goto LAB_001c0cd8;
    }
    else {
      uVar6 = 0xffff;
      puVar8 = (ushort *)&local_5e8;
      do {
        puVar7 = (ushort *)((long)puVar8 + 1);
        uVar6 = (byte)*puVar8 ^ uVar6;
        uVar1 = uVar6 >> 1;
        if ((uVar6 & 1) != 0) {
          uVar1 = (uVar1 ^ 0xffffa001) & 0xffff;
        }
        uVar6 = uVar1 >> 1;
        if ((uVar1 & 1) != 0) {
          uVar6 = (uVar1 >> 1 ^ 0xffffa001) & 0xffff;
        }
        uVar1 = uVar6 >> 1;
        if ((uVar6 & 1) != 0) {
          uVar1 = (uVar6 >> 1 ^ 0xffffa001) & 0xffff;
        }
        uVar6 = uVar1 >> 1;
        if ((uVar1 & 1) != 0) {
          uVar6 = (uVar1 >> 1 ^ 0xffffa001) & 0xffff;
        }
        uVar1 = uVar6 >> 1;
        if ((uVar6 & 1) != 0) {
          uVar1 = (uVar6 >> 1 ^ 0xffffa001) & 0xffff;
        }
        uVar6 = uVar1 >> 1;
        if ((uVar1 & 1) != 0) {
          uVar6 = (uVar1 >> 1 ^ 0xffffa001) & 0xffff;
        }
        uVar1 = uVar6 >> 1;
        if ((uVar6 & 1) != 0) {
          uVar1 = (uVar6 >> 1 ^ 0xffffa001) & 0xffff;
        }
        uVar6 = uVar1 >> 1;
        if ((uVar1 & 1) != 0) {
          uVar6 = (uVar1 >> 1 ^ 0xffffa001) & 0xffff;
        }
        puVar8 = puVar7;
      } while (puVar7 != local_301);
      if (local_301[0] != uVar6) goto LAB_001c0cc8;
      if (*(long *)(this + 0x10) != 0) {
        local_610 = CONCAT13(local_328 != '\0',
                             CONCAT12(local_329 != '\0',
                                      CONCAT11(local_32a != '\0',local_32b != '\0')));
        (**(code **)(this + 0x18))(this,&local_610);
      }
      lVar5 = std::chrono::_V2::steady_clock::now();
      this[0x70] = (RtudpReceiver)0x1;
      *(long *)(this + 0x68) = lVar5 / 1000000;
    }
    lVar5 = std::chrono::_V2::steady_clock::now();
    if (lVar5 / 1000000 - *(long *)(this + 0x68) < 0x1f5) goto LAB_001c0cd8;
    if (*(long *)(this + 0x10) != 0) {
      local_610 = 0;
      (**(code **)(this + 0x18))(this,&local_610);
    }
  }
  else {
    if ((this[0x70] == (RtudpReceiver)0x0) ||
       (lVar5 = std::chrono::_V2::steady_clock::now(),
       lVar5 / 1000000 - *(long *)(this + 0x68) < 0x1f5)) goto LAB_001c0cd8;
    if (*(long *)(this + 0x10) != 0) {
      local_610 = 0;
      (**(code **)(this + 0x18))(this,&local_610);
    }
  }
  this[0x70] = (RtudpReceiver)0x0;
LAB_001c0cd8:
  if (local_8 - ___stack_chk_guard != 0) {
                    /* WARNING: Subroutine does not return */
    __stack_chk_fail(&__stack_chk_guard,0,local_8 - ___stack_chk_guard);
  }
  return;
}

