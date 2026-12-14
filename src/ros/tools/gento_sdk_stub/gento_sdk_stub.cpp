// Fake libGentoSDK.so for building/running marvin_robot_node on a host without the real
// (aarch64-only) SDK. Uses the real 4.7.1 headers; every call succeeds and feedback mirrors
// the last position command, so the ROS graph can be exercised end-to-end.
#include <cstdio>
#include <cstring>
#include <mutex>

#include "L1Robot.h"

namespace
{
std::mutex g_mutex;
ROBOT_RT g_rt{};
ROBOT_SG g_sg{};
FXStateType g_state[5] = {
  FX_STATE_IDLE, FX_STATE_IDLE, FX_STATE_IDLE, FX_STATE_IDLE, FX_STATE_IDLE};

StateCtr * state_ctr(FXObjType obj)
{
  switch (obj) {
    case FX_OBJ_ARM0: return &g_rt.m_ARMS[0].m_ARM_State;
    case FX_OBJ_ARM1: return &g_rt.m_ARMS[1].m_ARM_State;
    case FX_OBJ_HEAD: return &g_rt.m_HEAD.m_HEAD_State;
    case FX_OBJ_BODY: return &g_rt.m_BODY.m_BODY_State;
    case FX_OBJ_LIFT: return &g_rt.m_LIFT.m_LIFT_State;
    default: return nullptr;
  }
}

// RT m_CurState uses ArmState/BodyState codes: 0 idle, 1 position, 2 torque(PD), 3 release.
int switch_to(FXObjType obj, FXStateType api_state, unsigned short raw_state)
{
  std::lock_guard<std::mutex> lock(g_mutex);
  if (obj < FX_OBJ_ARM0 || obj > FX_OBJ_LIFT) {
    return -1;
  }
  g_state[obj] = api_state;
  StateCtr * s = state_ctr(obj);
  s->m_CurState = raw_state;
  s->m_CmdState = raw_state;
  return 0;
}

int set_pos(FXObjType obj, const double * cmd)
{
  std::lock_guard<std::mutex> lock(g_mutex);
  switch (obj) {
    case FX_OBJ_ARM0:
    case FX_OBJ_ARM1: {
        ARM_RT & arm = g_rt.m_ARMS[obj];
        for (int i = 0; i < 7; ++i) {
          arm.m_ARM_IN.m_ARM_CMD_Joint_Pos[i] = static_cast<float>(cmd[i]);
          arm.m_ARM_OUT.m_ARM_FBK_Joint_Cmd[i] = static_cast<float>(cmd[i]);
          arm.m_ARM_OUT.m_ARM_FBK_Joint_Pos[i] = static_cast<float>(cmd[i]);
        }
        return 0;
      }
    case FX_OBJ_HEAD:
      for (int i = 0; i < 3; ++i) {
        g_rt.m_HEAD.m_HEAD_IN.m_HEAD_CMD_Joint_Pos[i] = static_cast<float>(cmd[i]);
        g_rt.m_HEAD.m_HEAD_OUT.m_HEAD_FBK_Joint_Pos[i] = static_cast<float>(cmd[i]);
      }
      return 0;
    case FX_OBJ_BODY:
      for (int i = 0; i < 6; ++i) {
        g_rt.m_BODY.m_BODY_IN.m_BODY_CMD_Joint_Pos[i] = static_cast<float>(cmd[i]);
        g_rt.m_BODY.m_BODY_OUT.m_BODY_FBK_Joint_Pos[i] = static_cast<float>(cmd[i]);
      }
      return 0;
    case FX_OBJ_LIFT:
      for (int i = 0; i < 2; ++i) {
        g_rt.m_LIFT.m_LIFT_IN.m_LIFT_CMD_Joint_Pos[i] = static_cast<float>(cmd[i]);
        g_rt.m_LIFT.m_LIFT_OUT.m_LIFT_FBK_Joint_Pos[i] = static_cast<float>(cmd[i]);
      }
      return 0;
    default:
      return -1;
  }
}
}  // namespace

extern "C" {

int FX_L1_System_Link(unsigned char a, unsigned char b, unsigned char c, unsigned char d, unsigned int)
{
  std::printf("[gento_sdk_stub] Link %u.%u.%u.%u\n", a, b, c, d);
  g_rt.m_DEVICE.m_DEVICE_FBK_Robot_IMU[2] = 9.81f;
  for (int i = 0; i < 2; ++i) {
    for (int j = 0; j < 7; ++j) {
      g_sg.m_ARMS[i].m_ARM_GET.m_ARM_FBK_Joint_Temp[j] = 30;
    }
  }
  return 1;
}

void FX_L1_System_Unlink(void) {}
int FX_L1_System_GetSDKVersion(void) {return 0x040701;}
int FX_L1_System_GetControllerVersion(void) {return 0x040700;}

FXStateType FX_L1_Fbk_CurrentState(FXObjType obj)
{
  std::lock_guard<std::mutex> lock(g_mutex);
  return (obj >= FX_OBJ_ARM0 && obj <= FX_OBJ_LIFT) ? g_state[obj] : FX_STATE_UNKNOWN;
}
const ROBOT_RT * FX_L1_Fbk_GetRT(void) {return &g_rt;}
const ROBOT_SG * FX_L1_Fbk_GetSG(void) {return &g_sg;}
int FX_L1_Fbk_GetSystemMsg(char * msg, int max_len)
{
  std::snprintf(msg, static_cast<size_t>(max_len), "gento_sdk_stub: no faults");
  return static_cast<int>(std::strlen(msg));
}

int FX_L1_State_GetServoErrorCode(FXObjType, unsigned int error_code[7])
{
  std::memset(error_code, 0, sizeof(unsigned int) * 7);
  return 0;
}
int FX_L1_State_ResetError(FXObjType, unsigned int, unsigned int * system_errorcode)
{
  *system_errorcode = 0;
  return 0;
}
int FX_L1_State_SwitchToIdle(FXObjType obj, unsigned int)
{
  return switch_to(obj, FX_STATE_IDLE, 0);
}
int FX_L1_State_SwitchToPositionMode(FXObjType obj, unsigned int, double, double)
{
  return switch_to(obj, FX_STATE_POSITION, 1);
}
int FX_L1_State_SwitchToPDMode(FXObjType obj, unsigned int, double, double, double *, double *)
{
  return switch_to(obj, FX_STATE_PD, 2);
}
int FX_L1_State_SwitchToCollaborativeRelease(FXObjType obj, unsigned int)
{
  return switch_to(obj, FX_STATE_RELEASE, 3);
}

int FX_L1_Terminal_GetData(FXObjType, unsigned int, FXChnType *, unsigned char *, unsigned int *)
{
  return 0;
}
int FX_L1_Terminal_SetData(
  FXObjType, FXChnType, unsigned int, unsigned char *, unsigned int, unsigned int *)
{
  return 0;
}

int FX_L1_Config_SetPDCmdCycleTime(int) {return 0;}

int FX_L1_Runtime_SetJointPosCmd(unsigned int, FXObjType obj, double pos_cmd[7])
{
  return set_pos(obj, pos_cmd);
}
int FX_L1_Runtime_SetJointPosPDCmd(unsigned int, FXObjType obj, double pos_cmd[7])
{
  return set_pos(obj, pos_cmd);
}
int FX_L1_Runtime_SetSpeedRatio(unsigned int, FXObjType, double, double) {return 0;}
int FX_L1_Runtime_SetJointKD(unsigned int, FXObjType, double *, double *) {return 0;}
int FX_L1_Runtime_SetPD(unsigned int, FXObjType, double *, double *) {return 0;}
int FX_L1_Runtime_SetToolD(unsigned int, FXObjType, double *) {return 0;}

}  // extern "C"
