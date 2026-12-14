// RtudpReceiver::valid_frame

/* RtudpReceiver::valid_frame(unsigned char const*, unsigned long) */

bool RtudpReceiver::valid_frame(uchar *param_1,ulong param_2)

{
  byte *pbVar1;
  uint uVar2;
  uint uVar3;
  long lVar4;
  
  if (((param_2 == 0x2e9) && (*(int *)param_1 == 0x4f434950)) && (param_1[4] == '9')) {
    uVar3 = 0xffff;
    lVar4 = 0;
    do {
      pbVar1 = param_1 + lVar4;
      lVar4 = lVar4 + 1;
      uVar2 = (*pbVar1 ^ uVar3) >> 1;
      if (((*pbVar1 ^ uVar3) & 1) != 0) {
        uVar2 = (uVar2 ^ 0xffffa001) & 0xffff;
      }
      uVar3 = uVar2 >> 1;
      if ((uVar2 & 1) != 0) {
        uVar3 = (uVar2 >> 1 ^ 0xffffa001) & 0xffff;
      }
      uVar2 = uVar3 >> 1;
      if ((uVar3 & 1) != 0) {
        uVar2 = (uVar3 >> 1 ^ 0xffffa001) & 0xffff;
      }
      uVar3 = uVar2 >> 1;
      if ((uVar2 & 1) != 0) {
        uVar3 = (uVar2 >> 1 ^ 0xffffa001) & 0xffff;
      }
      uVar2 = uVar3 >> 1;
      if ((uVar3 & 1) != 0) {
        uVar2 = (uVar3 >> 1 ^ 0xffffa001) & 0xffff;
      }
      uVar3 = uVar2 >> 1;
      if ((uVar2 & 1) != 0) {
        uVar3 = (uVar2 >> 1 ^ 0xffffa001) & 0xffff;
      }
      uVar2 = uVar3 >> 1;
      if ((uVar3 & 1) != 0) {
        uVar2 = (uVar3 >> 1 ^ 0xffffa001) & 0xffff;
      }
      uVar3 = uVar2 >> 1;
      if ((uVar2 & 1) != 0) {
        uVar3 = (uVar2 >> 1 ^ 0xffffa001) & 0xffff;
      }
    } while (lVar4 != 0x2e7);
    return *(ushort *)(param_1 + 0x2e7) == uVar3;
  }
  return false;
}

