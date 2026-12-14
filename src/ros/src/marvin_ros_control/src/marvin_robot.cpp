// Reconstruction of marvin_ros2_control/src/marvin_robot.cpp (Apex 1.1.7.4, Gento SDK 4.7.1).
// See ros/README.md for evidence, binary addresses and confidence levels.
#include "marvin_ros_control/marvin_robot.hpp"

#include <net/if.h>
#include <poll.h>
#include <sys/ioctl.h>
#include <sys/socket.h>
#include <unistd.h>

#include <algorithm>
#include <cerrno>
#include <cstdio>
#include <cstring>
#include <ctime>
#include <iostream>
#include <sstream>

#include "rclcpp/rclcpp.hpp"

namespace
{
constexpr double kDeg2Rad = 0.017453292519943295;
constexpr double kRad2Deg = 57.29577951308232;
constexpr unsigned int kSwitchTimeoutMs = 2000;
constexpr unsigned int kResetTimeoutMs = 1000;
constexpr unsigned int kRuntimeThread = 1;

std::string format_sdk_version(int version)
{
  std::ostringstream oss;
  oss << ((version >> 16) & 0xff) << "." << ((version >> 8) & 0xff) << "." << (version & 0xff);
  return oss.str();
}

bool switch_obj_to_target(
  FXObjType obj, int target, double vel_ratio, double acc_ratio, double * k, double * d,
  int * error_code)
{
  int ret;
  switch (target) {
    case 0:
      ret = FX_L1_State_SwitchToIdle(obj, kSwitchTimeoutMs);
      break;
    case 1:
      ret = FX_L1_State_SwitchToPositionMode(obj, kSwitchTimeoutMs, vel_ratio, acc_ratio);
      break;
    case 2:
      ret = FX_L1_State_SwitchToPDMode(obj, kSwitchTimeoutMs, vel_ratio, acc_ratio, k, d);
      break;
    case 3:
      ret = FX_L1_State_SwitchToCollaborativeRelease(obj, kSwitchTimeoutMs);
      break;
    default:
      std::cout << "[ERROR] marvin_robot: unsupported target state " << target << std::endl;
      ret = -5;
      break;
  }
  if (ret != 0 && *error_code == 0) {
    *error_code = ret;
  }
  return ret == 0;
}

void record_error(int ret, int & error_code)
{
  if (ret != 0 && error_code == 0) {
    error_code = ret;
  }
}

void print_can_frame(const char * tag, const can_frame & frame)
{
  std::cout << tag << " CAN frame received: ID=0x" << std::hex << frame.can_id << " DLC="
            << std::dec << static_cast<int>(frame.can_dlc) << " Data=[";
  for (int i = 0; i < frame.can_dlc; ++i) {
    std::cout << std::hex << std::uppercase << static_cast<int>(frame.data[i]);
    if (i < frame.can_dlc - 1) {
      std::cout << " ";
    }
  }
  std::cout << "]" << std::dec << std::nouppercase << std::endl;
}

void forward_frame_to_sdk(FXObjType obj, const can_frame & frame)
{
  unsigned char buf[64] = {};
  std::memcpy(buf, &frame.can_id, 4);
  std::memcpy(buf + 4, frame.data, frame.can_dlc);
  unsigned int send_time = 0;
  FX_L1_Terminal_SetData(obj, FX_CHN_CANFD, 0, buf, frame.can_dlc + 4u, &send_time);
}

bool read_frame_from_sdk(FXObjType obj, can_frame & frame)
{
  unsigned char buf[64] = {};
  FXChnType chn = FX_CHN_CANFD;
  unsigned int recv_time = 0;
  const int n = FX_L1_Terminal_GetData(obj, 0, &chn, buf, &recv_time);
  if (n <= 4) {
    return false;
  }
  std::memcpy(&frame.can_id, buf, 4);
  const uint8_t dlc = static_cast<uint8_t>(std::min(n - 4, 8));
  frame.can_dlc = dlc;
  std::memcpy(frame.data, buf + 4, dlc);
  return true;
}
}  // namespace

MarvinRobot::MarvinRobot() = default;

MarvinRobot::~MarvinRobot()
{
  disconnect();
}

bool MarvinRobot::init(const std::string & robot_ip, int pd_cmd_cycle_time_ms)
{
  const int sdk_version = FX_L1_System_GetSDKVersion();
  if (sdk_version != kRequiredSdkVersion) {
    std::cout << "[ERROR] marvin_robot: Gento SDK version mismatch. "
              << "Compiled with " << format_sdk_version(kRequiredSdkVersion)
              << ", loaded library version " << format_sdk_version(sdk_version)
              << "; Gento SDK 4.7.1 is required." << std::endl;
    return false;
  }

  const std::vector<int> ip = parse_ip(robot_ip);
  if (ip.size() != 4) {
    std::cout << "[ERROR] marvin_robot: Invalid IP address format." << std::endl;
    return false;
  }

  const int link_ms = FX_L1_System_Link(
    static_cast<unsigned char>(ip[0]), static_cast<unsigned char>(ip[1]),
    static_cast<unsigned char>(ip[2]), static_cast<unsigned char>(ip[3]), 0);
  std::cout << "Link ms: " << link_ms << std::endl;
  if (link_ms < 0) {
    std::cout << "[ERROR] marvin_robot: Failed to link to robot at IP: " << robot_ip << std::endl;
    connected_ = false;
    return false;
  }
  connected_ = true;
  std::cout << "[INFO] marvin_robot: Successfully linked to robot at IP: " << robot_ip
            << ", latency: " << link_ms << " ms" << std::endl;

  const int ret_a = FX_L1_Runtime_SetJointKD(kRuntimeThread, FX_OBJ_ARM0, arm_a_k_, arm_a_d_);
  const int ret_b = FX_L1_Runtime_SetJointKD(kRuntimeThread, FX_OBJ_ARM1, arm_b_k_, arm_b_d_);
  const int ret_cycle = FX_L1_Config_SetPDCmdCycleTime(pd_cmd_cycle_time_ms);
  if (ret_a != 0 || ret_b != 0 || ret_cycle != 0) {
    std::cout << "[ERROR] marvin_robot: Failed to apply initial SDK runtime configuration."
              << std::endl;
    disconnect();
    return false;
  }
  usleep(5000);

  init_can("vcan0", "vcan1");
  return true;
}

void MarvinRobot::disconnect()
{
  stop_can_ = true;
  if (sdk_forward_thread_.joinable()) {
    sdk_forward_thread_.join();
  }
  if (socket_forward_thread_.joinable()) {
    socket_forward_thread_.join();
  }
  if (can_fd_a_ >= 0) {
    close(can_fd_a_);
    can_fd_a_ = -1;
  }
  if (can_fd_b_ >= 0) {
    close(can_fd_b_);
    can_fd_b_ = -1;
  }
  if (connected_) {
    connected_ = false;
    FX_L1_System_Unlink();
    std::cout << "[INFO] marvin_robot: Disconnected from robot controller." << std::endl;
  }
}

bool MarvinRobot::is_connected() const
{
  return connected_;
}

int MarvinRobot::GetSDKVersion() const
{
  return FX_L1_System_GetSDKVersion();
}

int MarvinRobot::GetControllerVersion() const
{
  return FX_L1_System_GetControllerVersion();
}

std::vector<int> MarvinRobot::parse_ip(const std::string & ip) const
{
  std::vector<int> parts;
  std::stringstream ss(ip);
  std::string token;
  while (std::getline(ss, token, '.')) {
    if (token.empty() || token.size() > 3 ||
      !std::all_of(token.begin(), token.end(), [](unsigned char c) {return std::isdigit(c);}))
    {
      return {};
    }
    const int value = std::stoi(token);
    if (value < 0 || value > 255) {
      return {};
    }
    parts.push_back(value);
  }
  return parts;
}

// ---------------------------------------------------------------------------
// SocketCAN <-> SDK terminal (CANFD) bridge: vcan0 <-> left arm, vcan1 <-> right arm.
// ---------------------------------------------------------------------------

int MarvinRobot::open_can_socket(const std::string & ifname)
{
  auto logger = rclcpp::get_logger("CAN");
  const int fd = socket(PF_CAN, SOCK_RAW, CAN_RAW);
  if (fd < 0) {
    RCLCPP_ERROR(logger, "Failed to create CAN socket for interface %s", ifname.c_str());
    return -1;
  }

  ifreq ifr{};
  std::strncpy(ifr.ifr_name, ifname.c_str(), IFNAMSIZ - 1);
  if (ioctl(fd, SIOCGIFINDEX, &ifr) < 0) {
    RCLCPP_ERROR(logger, "No such interface: %s", ifname.c_str());
    close(fd);
    return -1;
  }

  sockaddr_can addr{};
  addr.can_family = AF_CAN;
  addr.can_ifindex = ifr.ifr_ifindex;
  if (bind(fd, reinterpret_cast<sockaddr *>(&addr), sizeof(addr)) < 0) {
    RCLCPP_ERROR(logger, "Failed to bind to CAN interface: %s", ifname.c_str());
    close(fd);
    return -1;
  }

  RCLCPP_INFO(logger, "Successfully opened CAN socket on interface %s", ifname.c_str());
  return fd;
}

bool MarvinRobot::init_can(const std::string & if_a, const std::string & if_b)
{
  can_fd_a_ = open_can_socket(if_a);
  can_fd_b_ = open_can_socket(if_b);
  stop_can_ = false;
  sdk_forward_thread_ = std::thread(&MarvinRobot::forward_to_sdk, this);
  socket_forward_thread_ = std::thread(&MarvinRobot::forward_to_sockets, this);
  return can_fd_a_ >= 0 && can_fd_b_ >= 0;
}

void MarvinRobot::forward_to_sdk()
{
  pollfd fds[2];
  fds[0].fd = can_fd_a_;
  fds[0].events = POLLIN;
  fds[1].fd = can_fd_b_;
  fds[1].events = POLLIN;

  while (!stop_can_) {
    const int ret = poll(fds, 2, 1);
    if (ret < 0) {
      perror("poll");
      return;
    }
    if (ret == 0) {
      continue;
    }
    if (fds[0].revents & POLLIN) {
      can_frame frame{};
      if (read(can_fd_a_, &frame, sizeof(frame)) == static_cast<ssize_t>(sizeof(frame))) {
        if (debug_can_print_) {
          print_can_frame("[vcan0]", frame);
        }
        forward_frame_to_sdk(FX_OBJ_ARM0, frame);
      }
    }
    if (fds[1].revents & POLLIN) {
      can_frame frame{};
      if (read(can_fd_b_, &frame, sizeof(frame)) == static_cast<ssize_t>(sizeof(frame))) {
        if (debug_can_print_) {
          print_can_frame("[vcan1]", frame);
        }
        forward_frame_to_sdk(FX_OBJ_ARM1, frame);
      }
    }
  }
}

void MarvinRobot::forward_to_sockets()
{
  while (!stop_can_) {
    can_frame frame_a{};
    if (sdk_read_canA(frame_a)) {
      if (can_fd_a_ >= 0 &&
        write(can_fd_a_, &frame_a, sizeof(frame_a)) != static_cast<ssize_t>(sizeof(frame_a)))
      {
        std::cerr << "[vcan0] Failed to write CAN frame" << std::endl;
      }
      continue;
    }
    can_frame frame_b{};
    if (sdk_read_canB(frame_b)) {
      if (can_fd_b_ >= 0 &&
        write(can_fd_b_, &frame_b, sizeof(frame_b)) != static_cast<ssize_t>(sizeof(frame_b)))
      {
        std::cerr << "[vcan1] Failed to write CAN frame" << std::endl;
      }
      continue;
    }
    timespec ts{0, 1000000};
    while (nanosleep(&ts, &ts) == -1 && errno == EINTR) {
    }
  }
}

bool MarvinRobot::sdk_read_canA(can_frame & frame)
{
  return read_frame_from_sdk(FX_OBJ_ARM0, frame);
}

bool MarvinRobot::sdk_read_canB(can_frame & frame)
{
  return read_frame_from_sdk(FX_OBJ_ARM1, frame);
}

bool MarvinRobot::sdk_write_canA(const can_frame & frame)
{
  forward_frame_to_sdk(FX_OBJ_ARM0, frame);
  return true;
}

bool MarvinRobot::sdk_write_canB(const can_frame & frame)
{
  forward_frame_to_sdk(FX_OBJ_ARM1, frame);
  return true;
}

// ---------------------------------------------------------------------------
// Configuration
// ---------------------------------------------------------------------------

void MarvinRobot::SetActiveComponents(bool arm, bool head, bool body, bool lift)
{
  arm_active_ = arm;
  head_active_ = head;
  body_active_ = body;
  lift_active_ = lift;
}

bool MarvinRobot::SetModeTargets(int mode, const std::vector<long> & targets)
{
  if (targets.size() < 4) {
    std::cout << "[ERROR] marvin_robot: mode target config must have arm, head, body, lift."
              << std::endl;
    return false;
  }
  int * dst = nullptr;
  if (mode == 1) {
    dst = mode1_targets_;
  } else if (mode == 3) {
    dst = mode3_targets_;
  } else {
    return false;
  }
  for (int i = 0; i < 4; ++i) {
    dst[i] = static_cast<int>(targets[i]);
  }
  return true;
}

bool MarvinRobot::SetKDA(std::vector<double> & k, std::vector<double> & d)
{
  if (k.size() != 7 || d.size() != 7) {
    std::cout << "[ERROR] marvin_robot: K and D must have exactly 7 elements each." << std::endl;
    return false;
  }
  std::copy(k.begin(), k.end(), arm_a_k_);
  std::copy(d.begin(), d.end(), arm_a_d_);
  return true;
}

bool MarvinRobot::SetKDB(std::vector<double> & k, std::vector<double> & d)
{
  if (k.size() != 7 || d.size() != 7) {
    std::cout << "[ERROR] marvin_robot: K and D must have exactly 7 elements each." << std::endl;
    return false;
  }
  std::copy(k.begin(), k.end(), arm_b_k_);
  std::copy(d.begin(), d.end(), arm_b_d_);
  return true;
}

bool MarvinRobot::SetKDL(std::vector<double> & k, std::vector<double> & d)
{
  if (k.size() != 6 || d.size() != 6) {
    std::cout << "[ERROR] marvin_robot: K and D must have exactly 6 elements each." << std::endl;
    return false;
  }
  std::copy(k.begin(), k.end(), body_k_);
  std::copy(d.begin(), d.end(), body_d_);

  double k7[7] = {};
  double d7[7] = {};
  std::copy(body_k_, body_k_ + 6, k7);
  std::copy(body_d_, body_d_ + 6, d7);
  const bool ok = FX_L1_Runtime_SetPD(kRuntimeThread, FX_OBJ_BODY, k7, d7) == 0;
  if (!ok) {
    std::cout << "[ERROR] marvin_robot: Failed to set body PD gains." << std::endl;
  }
  usleep(5000);
  return ok;
}

bool MarvinRobot::set_speed_arm(int vel_ratio, int acc_ratio)
{
  const int ret_a = FX_L1_Runtime_SetSpeedRatio(kRuntimeThread, FX_OBJ_ARM0, vel_ratio, acc_ratio);
  const int ret_b = FX_L1_Runtime_SetSpeedRatio(kRuntimeThread, FX_OBJ_ARM1, vel_ratio, acc_ratio);
  const bool ok = ret_a == 0 && ret_b == 0;
  if (!ok) {
    std::cout << "[ERROR] marvin_robot: Failed to set arm speed ratio." << std::endl;
  }
  usleep(5000);
  return ok;
}

bool MarvinRobot::set_speed_body(int vel_ratio, int acc_ratio)
{
  const int ret_body =
    FX_L1_Runtime_SetSpeedRatio(kRuntimeThread, FX_OBJ_BODY, vel_ratio, acc_ratio);
  const int ret_lift =
    FX_L1_Runtime_SetSpeedRatio(kRuntimeThread, FX_OBJ_LIFT, vel_ratio, acc_ratio);
  const bool ok = ret_body == 0 && ret_lift == 0;
  if (!ok) {
    std::cout << "[ERROR] marvin_robot: Failed to set body speed ratio." << std::endl;
  }
  usleep(5000);
  return ok;
}

bool MarvinRobot::set_speed_head(int vel_ratio, int acc_ratio)
{
  const bool ok =
    FX_L1_Runtime_SetSpeedRatio(kRuntimeThread, FX_OBJ_HEAD, vel_ratio, acc_ratio) == 0;
  if (!ok) {
    std::cout << "[ERROR] marvin_robot: Failed to set head speed ratio." << std::endl;
  }
  usleep(5000);
  return ok;
}

bool MarvinRobot::init_tool_dyna(double * left_dyna, double * right_dyna)
{
  const int ret_a = FX_L1_Runtime_SetToolD(kRuntimeThread, FX_OBJ_ARM0, left_dyna);
  const int ret_b = FX_L1_Runtime_SetToolD(kRuntimeThread, FX_OBJ_ARM1, right_dyna);
  return ret_a == 0 && ret_b == 0;
}

// ---------------------------------------------------------------------------
// State machine
// ---------------------------------------------------------------------------

bool MarvinRobot::SetMode(int mode, int & error_code)
{
  double body_k7[7] = {};
  double body_d7[7] = {};
  std::copy(body_k_, body_k_ + 6, body_k7);
  std::copy(body_d_, body_d_ + 6, body_d7);
  error_code = 0;
  bool ok = true;

  if (mode == 0) {
    if (arm_active_) {
      const int ret_a = FX_L1_State_SwitchToIdle(FX_OBJ_ARM0, kSwitchTimeoutMs);
      record_error(ret_a, error_code);
      const int ret_b = FX_L1_State_SwitchToIdle(FX_OBJ_ARM1, kSwitchTimeoutMs);
      record_error(ret_b, error_code);
      ok = ret_a == 0 && ret_b == 0;
    }
    if (body_active_) {
      const int ret = FX_L1_State_SwitchToIdle(FX_OBJ_BODY, kSwitchTimeoutMs);
      record_error(ret, error_code);
      ok = ok && ret == 0;
    }
    if (lift_active_) {
      const int ret = FX_L1_State_SwitchToIdle(FX_OBJ_LIFT, kSwitchTimeoutMs);
      record_error(ret, error_code);
      ok = ok && ret == 0;
    }
    if (head_active_) {
      const int ret = FX_L1_State_SwitchToIdle(FX_OBJ_HEAD, kSwitchTimeoutMs);
      record_error(ret, error_code);
      ok = ok && ret == 0;
    }
  } else if (mode == 1) {
    constexpr double ratio = 10.0;
    if (arm_active_) {
      const bool a = switch_obj_to_target(
        FX_OBJ_ARM0, mode1_targets_[0], ratio, ratio, arm_a_k_, arm_a_d_, &error_code);
      const bool b = switch_obj_to_target(
        FX_OBJ_ARM1, mode1_targets_[0], ratio, ratio, arm_b_k_, arm_b_d_, &error_code);
      ok = a && b;
    }
    usleep(500000);
    if (body_active_) {
      ok = switch_obj_to_target(
        FX_OBJ_BODY, mode1_targets_[2], ratio, ratio, body_k7, body_d7, &error_code) && ok;
    }
    if (lift_active_) {
      ok = switch_obj_to_target(
        FX_OBJ_LIFT, mode1_targets_[3], ratio, ratio, body_k7, body_d7, &error_code) && ok;
    }
    if (head_active_) {
      ok = switch_obj_to_target(
        FX_OBJ_HEAD, mode1_targets_[1], ratio, ratio, body_k7, body_d7, &error_code) && ok;
    }
  } else if (mode == 3) {
    constexpr double ratio = 100.0;
    if (arm_active_) {
      const int ret_a = FX_L1_Runtime_SetJointKD(kRuntimeThread, FX_OBJ_ARM0, arm_a_k_, arm_a_d_);
      const int ret_b = FX_L1_Runtime_SetJointKD(kRuntimeThread, FX_OBJ_ARM1, arm_b_k_, arm_b_d_);
      record_error(ret_a, error_code);
      record_error(ret_b, error_code);
      ok = ret_a == 0 && ret_b == 0;
    }
    usleep(100000);
    if (arm_active_) {
      const bool a = switch_obj_to_target(
        FX_OBJ_ARM0, mode3_targets_[0], ratio, ratio, arm_a_k_, arm_a_d_, &error_code);
      const bool b = switch_obj_to_target(
        FX_OBJ_ARM1, mode3_targets_[0], ratio, ratio, arm_b_k_, arm_b_d_, &error_code);
      ok = ok && a && b;
    }
    usleep(500000);
    if (body_active_) {
      ok = switch_obj_to_target(
        FX_OBJ_BODY, mode3_targets_[2], ratio, ratio, body_k7, body_d7, &error_code) && ok;
    }
    if (lift_active_) {
      ok = switch_obj_to_target(
        FX_OBJ_LIFT, mode3_targets_[3], ratio, ratio, body_k7, body_d7, &error_code) && ok;
    }
    if (head_active_) {
      ok = switch_obj_to_target(
        FX_OBJ_HEAD, mode3_targets_[1], ratio, ratio, body_k7, body_d7, &error_code) && ok;
    }
  } else {
    std::cout << "[ERROR] marvin_robot: Invalid mode." << std::endl;
    error_code = -5;
    return false;
  }

  usleep(100000);
  return ok;
}

bool MarvinRobot::SetMode(int mode)
{
  int error_code = 0;
  return SetMode(mode, error_code);
}

bool MarvinRobot::servo_off()
{
  if (arm_active_) {
    FX_L1_State_SwitchToIdle(FX_OBJ_ARM0, kSwitchTimeoutMs);
    FX_L1_State_SwitchToIdle(FX_OBJ_ARM1, kSwitchTimeoutMs);
  }
  if (body_active_) {
    FX_L1_State_SwitchToIdle(FX_OBJ_BODY, kSwitchTimeoutMs);
  }
  if (lift_active_) {
    FX_L1_State_SwitchToIdle(FX_OBJ_LIFT, kSwitchTimeoutMs);
  }
  if (head_active_) {
    FX_L1_State_SwitchToIdle(FX_OBJ_HEAD, kSwitchTimeoutMs);
  }
  usleep(100000);
  return true;
}

bool MarvinRobot::ClearFault()
{
  unsigned int system_error = 0;
  bool ok = true;
  if (arm_active_) {
    const int ret_a = FX_L1_State_ResetError(FX_OBJ_ARM0, kResetTimeoutMs, &system_error);
    usleep(100000);
    const int ret_b = FX_L1_State_ResetError(FX_OBJ_ARM1, kResetTimeoutMs, &system_error);
    ok = ret_a == 0 && ret_b == 0;
    usleep(100000);
  }
  if (body_active_) {
    ok = FX_L1_State_ResetError(FX_OBJ_BODY, kResetTimeoutMs, &system_error) == 0 && ok;
    usleep(100000);
  }
  if (lift_active_) {
    ok = FX_L1_State_ResetError(FX_OBJ_LIFT, kResetTimeoutMs, &system_error) == 0 && ok;
    usleep(100000);
  }
  if (head_active_) {
    ok = FX_L1_State_ResetError(FX_OBJ_HEAD, kResetTimeoutMs, &system_error) == 0 && ok;
    usleep(100000);
  }
  return ok;
}

// ---------------------------------------------------------------------------
// Commands
// ---------------------------------------------------------------------------

bool MarvinRobot::PosCmd(
  const std::array<double, 7> & arm_a, const std::array<double, 7> & arm_b,
  const std::array<double, 3> & head, const std::vector<double> & body,
  const std::vector<double> & lift)
{
  double cmd_a[7];
  double cmd_b[7];
  for (int i = 0; i < 7; ++i) {
    cmd_a[i] = arm_a[i] * kRad2Deg;
    cmd_b[i] = arm_b[i] * kRad2Deg;
  }
  double cmd_body[7] = {};
  for (size_t i = 0; i < body.size() && i < 6; ++i) {
    cmd_body[i] = body[i] * kRad2Deg;
  }
  double cmd_lift[7] = {};
  for (size_t i = 0; i < lift.size() && i < 2; ++i) {
    cmd_lift[i] = lift[i] * 1000.0;
  }
  // ROS head order [0,1,2] maps to SDK order [1,0,2].
  double cmd_head[7] = {head[1] * kRad2Deg, head[0] * kRad2Deg, head[2] * kRad2Deg};

  int ret_a = 0, ret_b = 0, ret_body = 0, ret_lift = 0, ret_head = 0;
  if (arm_active_) {
    ret_a = FX_L1_Fbk_CurrentState(FX_OBJ_ARM0) == FX_STATE_PD ?
      FX_L1_Runtime_SetJointPosPDCmd(kRuntimeThread, FX_OBJ_ARM0, cmd_a) :
      FX_L1_Runtime_SetJointPosCmd(kRuntimeThread, FX_OBJ_ARM0, cmd_a);
    ret_b = FX_L1_Fbk_CurrentState(FX_OBJ_ARM1) == FX_STATE_PD ?
      FX_L1_Runtime_SetJointPosPDCmd(kRuntimeThread, FX_OBJ_ARM1, cmd_b) :
      FX_L1_Runtime_SetJointPosCmd(kRuntimeThread, FX_OBJ_ARM1, cmd_b);
  }
  if (body_active_) {
    ret_body = FX_L1_Fbk_CurrentState(FX_OBJ_BODY) == FX_STATE_PD ?
      FX_L1_Runtime_SetJointPosPDCmd(kRuntimeThread, FX_OBJ_BODY, cmd_body) :
      FX_L1_Runtime_SetJointPosCmd(kRuntimeThread, FX_OBJ_BODY, cmd_body);
  }
  if (lift_active_) {
    ret_lift = FX_L1_Runtime_SetJointPosCmd(kRuntimeThread, FX_OBJ_LIFT, cmd_lift);
  }
  if (head_active_) {
    ret_head = FX_L1_Runtime_SetJointPosCmd(kRuntimeThread, FX_OBJ_HEAD, cmd_head);
  }
  return ret_a == 0 && ret_b == 0 && ret_body == 0 && ret_lift == 0 && ret_head == 0;
}

bool MarvinRobot::emptyCmd()
{
  return true;
}

// ---------------------------------------------------------------------------
// Feedback
// ---------------------------------------------------------------------------

bool MarvinRobot::ReadState_arm(
  std::vector<float> & pos, std::vector<float> & vel, std::vector<float> & eff)
{
  const ROBOT_RT * rt = FX_L1_Fbk_GetRT();
  const ROBOT_SG * sg = FX_L1_Fbk_GetSG();
  if (rt == nullptr || sg == nullptr) {
    return false;
  }
  const ARM_RT & a = rt->m_ARMS[0];
  const ARM_RT & b = rt->m_ARMS[1];
  err_code_[0] = static_cast<int>(a.m_ARM_State.m_ERRCode);
  err_code_[1] = static_cast<int>(b.m_ARM_State.m_ERRCode);
  cur_state_[0] = a.m_ARM_State.m_CurState;
  cur_state_[1] = b.m_ARM_State.m_CurState;
  cmd_state_[0] = a.m_ARM_State.m_CmdState;
  cmd_state_[1] = b.m_ARM_State.m_CmdState;
  arm_low_speed_flag_[0] = sg->m_ARMS[0].m_ARM_GET.m_ARM_FBK_LowSpdFlag;
  arm_low_speed_flag_[1] = sg->m_ARMS[1].m_ARM_GET.m_ARM_FBK_LowSpdFlag;

  pos.clear();
  vel.clear();
  eff.clear();
  for (int i = 0; i < 7; ++i) {
    arm_a_pos_[i] = a.m_ARM_OUT.m_ARM_FBK_Joint_Pos[i] * kDeg2Rad;
    arm_a_vel_[i] = a.m_ARM_OUT.m_ARM_FBK_Joint_Vel[i] * kDeg2Rad;
    arm_a_eff_[i] = a.m_ARM_OUT.m_ARM_FBK_Joint_SensorTor[i];
    pos.push_back(static_cast<float>(arm_a_pos_[i]));
    vel.push_back(static_cast<float>(arm_a_vel_[i]));
    eff.push_back(static_cast<float>(arm_a_eff_[i]));
  }
  for (int i = 0; i < 7; ++i) {
    arm_b_pos_[i] = b.m_ARM_OUT.m_ARM_FBK_Joint_Pos[i] * kDeg2Rad;
    arm_b_vel_[i] = b.m_ARM_OUT.m_ARM_FBK_Joint_Vel[i] * kDeg2Rad;
    arm_b_eff_[i] = b.m_ARM_OUT.m_ARM_FBK_Joint_SensorTor[i];
    pos.push_back(static_cast<float>(arm_b_pos_[i]));
    vel.push_back(static_cast<float>(arm_b_vel_[i]));
    eff.push_back(static_cast<float>(arm_b_eff_[i]));
  }
  return true;
}

bool MarvinRobot::ReadState_body(
  std::vector<float> & pos, std::vector<float> & vel, std::vector<float> & eff)
{
  const ROBOT_RT * rt = FX_L1_Fbk_GetRT();
  if (rt == nullptr) {
    return false;
  }
  const BODY_RT & body = rt->m_BODY;
  err_code_[3] = static_cast<int>(body.m_BODY_State.m_ERRCode);
  cur_state_[3] = body.m_BODY_State.m_CurState;
  cmd_state_[3] = body.m_BODY_State.m_CmdState;

  pos.clear();
  vel.clear();
  eff.clear();
  for (int i = 0; i < 6; ++i) {
    body_pos_[i] = body.m_BODY_OUT.m_BODY_FBK_Joint_Pos[i] * kDeg2Rad;
    body_vel_[i] = body.m_BODY_OUT.m_BODY_FBK_Joint_Vel[i] * kDeg2Rad;
    body_eff_[i] = body.m_BODY_OUT.m_BODY_FBK_Joint_SensorTor[i];
    pos.push_back(static_cast<float>(body_pos_[i]));
    vel.push_back(static_cast<float>(body_vel_[i]));
    eff.push_back(static_cast<float>(body_eff_[i]));
  }
  return true;
}

bool MarvinRobot::ReadState_head(std::vector<float> & pos)
{
  const ROBOT_RT * rt = FX_L1_Fbk_GetRT();
  if (rt == nullptr) {
    return false;
  }
  const HEAD_RT & head = rt->m_HEAD;
  err_code_[2] = static_cast<int>(head.m_HEAD_State.m_ERRCode);
  cur_state_[2] = head.m_HEAD_State.m_CurState;
  cmd_state_[2] = head.m_HEAD_State.m_CmdState;

  const float * fbk = head.m_HEAD_OUT.m_HEAD_FBK_Joint_Pos;
  head_pos_[0] = fbk[1] * kDeg2Rad;
  head_pos_[1] = fbk[0] * kDeg2Rad;
  head_pos_[2] = fbk[2] * kDeg2Rad;
  pos.clear();
  for (double v : head_pos_) {
    pos.push_back(static_cast<float>(v));
  }
  return true;
}

bool MarvinRobot::ReadState_lift(
  std::vector<float> & pos, std::vector<float> & vel, std::vector<float> & eff)
{
  const ROBOT_RT * rt = FX_L1_Fbk_GetRT();
  if (rt == nullptr) {
    return false;
  }
  const LIFT_RT & lift = rt->m_LIFT;
  err_code_[4] = static_cast<int>(lift.m_LIFT_State.m_ERRCode);
  cur_state_[4] = lift.m_LIFT_State.m_CurState;
  cmd_state_[4] = lift.m_LIFT_State.m_CmdState;

  pos.clear();
  vel.clear();
  eff.clear();
  for (int i = 0; i < 2; ++i) {
    pos.push_back(lift.m_LIFT_OUT.m_LIFT_FBK_Joint_Pos[i] * 0.001f);
    vel.push_back(0.0f);
    eff.push_back(0.0f);
  }
  return true;
}

bool MarvinRobot::ReadCmdPos_arm(std::vector<double> & arm_a, std::vector<double> & arm_b)
{
  const ROBOT_RT * rt = FX_L1_Fbk_GetRT();
  if (rt == nullptr) {
    return false;
  }
  arm_a.clear();
  arm_b.clear();
  for (int i = 0; i < 7; ++i) {
    arm_a.push_back(rt->m_ARMS[0].m_ARM_IN.m_ARM_CMD_Joint_Pos[i] * kDeg2Rad);
    arm_b.push_back(rt->m_ARMS[1].m_ARM_IN.m_ARM_CMD_Joint_Pos[i] * kDeg2Rad);
  }
  return true;
}

bool MarvinRobot::ReadControllerCmdPos_arm(
  std::vector<double> & arm_a, std::vector<double> & arm_b)
{
  const ROBOT_RT * rt = FX_L1_Fbk_GetRT();
  if (rt == nullptr) {
    return false;
  }
  arm_a.clear();
  arm_b.clear();
  for (int i = 0; i < 7; ++i) {
    arm_a.push_back(rt->m_ARMS[0].m_ARM_OUT.m_ARM_FBK_Joint_Cmd[i] * kDeg2Rad);
    arm_b.push_back(rt->m_ARMS[1].m_ARM_OUT.m_ARM_FBK_Joint_Cmd[i] * kDeg2Rad);
  }
  return true;
}

bool MarvinRobot::ReadCmdPos_body(std::vector<double> & body)
{
  const ROBOT_RT * rt = FX_L1_Fbk_GetRT();
  if (rt == nullptr) {
    return false;
  }
  body.clear();
  for (int i = 0; i < 6; ++i) {
    body.push_back(rt->m_BODY.m_BODY_IN.m_BODY_CMD_Joint_Pos[i] * kDeg2Rad);
  }
  return true;
}

bool MarvinRobot::ReadCmdPos_lift(std::vector<double> & lift)
{
  const ROBOT_RT * rt = FX_L1_Fbk_GetRT();
  if (rt == nullptr) {
    return false;
  }
  lift.clear();
  for (int i = 0; i < 2; ++i) {
    lift.push_back(rt->m_LIFT.m_LIFT_IN.m_LIFT_CMD_Joint_Pos[i] * 0.001);
  }
  return true;
}

bool MarvinRobot::ReadCmdPos_head(std::vector<double> & head)
{
  const ROBOT_RT * rt = FX_L1_Fbk_GetRT();
  if (rt == nullptr) {
    return false;
  }
  const float * cmd = rt->m_HEAD.m_HEAD_IN.m_HEAD_CMD_Joint_Pos;
  head = {cmd[1] * kDeg2Rad, cmd[0] * kDeg2Rad, cmd[2] * kDeg2Rad};
  return true;
}

bool MarvinRobot::ReadJointTemperatures(JointTemperatureData & data)
{
  const ROBOT_SG * sg = FX_L1_Fbk_GetSG();
  if (sg == nullptr) {
    return false;
  }
  for (int i = 0; i < 7; ++i) {
    data.values[i] = sg->m_ARMS[0].m_ARM_GET.m_ARM_FBK_Joint_Temp[i];
    data.values[7 + i] = sg->m_ARMS[1].m_ARM_GET.m_ARM_FBK_Joint_Temp[i];
  }
  for (int i = 0; i < 6; ++i) {
    data.values[14 + i] = sg->m_BODY.m_BODY_GET.m_BODY_FBK_Joint_Temp[i];
  }
  const FX_INT8 * head = sg->m_HEAD.m_HEAD_GET.m_HEAD_FBK_Joint_Temp;
  data.values[20] = head[1];
  data.values[21] = head[0];
  data.values[22] = head[2];
  return true;
}

bool MarvinRobot::ReadBaseImu(BaseImuData & data)
{
  const ROBOT_RT * rt = FX_L1_Fbk_GetRT();
  if (rt == nullptr) {
    return false;
  }
  // IMU layout: ACC xyz, OMG xyz (deg/s), ANG xyz.
  const float * imu = rt->m_DEVICE.m_DEVICE_FBK_Robot_IMU;
  data.angular_velocity[0] = imu[3] * kDeg2Rad;
  data.angular_velocity[1] = imu[4] * kDeg2Rad;
  data.angular_velocity[2] = imu[5] * kDeg2Rad;
  data.linear_acceleration[0] = imu[0];
  data.linear_acceleration[1] = imu[1];
  data.linear_acceleration[2] = imu[2];
  return true;
}

bool MarvinRobot::GetFaults(
  std::vector<RobotFaultInfo> & faults, std::string & system_msg, int & error_code)
{
  faults.clear();
  system_msg.clear();
  error_code = 0;

  const ROBOT_RT * rt = FX_L1_Fbk_GetRT();
  if (rt == nullptr) {
    error_code = -1;
    return false;
  }

  auto add = [&](const char * name, FXObjType obj, const StateCtr & state, size_t joints) {
      RobotFaultInfo info;
      info.component = name;
      info.state = state;
      unsigned int codes[7] = {};
      const int ret = FX_L1_State_GetServoErrorCode(obj, codes);
      if (ret != 0 && error_code == 0) {
        error_code = ret;
      }
      info.servo_error_codes.assign(codes, codes + joints);
      faults.push_back(std::move(info));
    };

  if (arm_active_) {
    add("left_arm", FX_OBJ_ARM0, rt->m_ARMS[0].m_ARM_State, 7);
    add("right_arm", FX_OBJ_ARM1, rt->m_ARMS[1].m_ARM_State, 7);
  }
  if (head_active_) {
    add("head", FX_OBJ_HEAD, rt->m_HEAD.m_HEAD_State, 3);
  }
  if (body_active_) {
    add("body", FX_OBJ_BODY, rt->m_BODY.m_BODY_State, 6);
  }
  if (lift_active_) {
    add("lift", FX_OBJ_LIFT, rt->m_LIFT.m_LIFT_State, 2);
  }

  char msg[1024] = {};
  if (FX_L1_Fbk_GetSystemMsg(msg, sizeof(msg)) > 0) {
    system_msg = msg;
  }
  return error_code == 0;
}

void MarvinRobot::GetState(int (&current)[6]) const
{
  current[0] = arm_active_ ? cur_state_[0] : 0;
  current[1] = arm_active_ ? cur_state_[1] : 0;
  current[2] = body_active_ ? cur_state_[3] : 0;
  current[3] = head_active_ ? cur_state_[2] : 0;
  current[4] = lift_active_ ? cur_state_[4] : 0;
  current[5] = 0;
}

void MarvinRobot::GetState(int (&current)[6], int (&commanded)[6], int (&errors)[6]) const
{
  const bool active[5] = {arm_active_, arm_active_, head_active_, body_active_, lift_active_};
  for (int i = 0; i < 5; ++i) {
    current[i] = active[i] ? cur_state_[i] : 0;
    commanded[i] = active[i] ? cmd_state_[i] : 0;
    errors[i] = active[i] ? err_code_[i] : 0;
  }
  current[5] = 0;
  commanded[5] = 0;
  errors[5] = 0;
}

void MarvinRobot::GetJointHome_A(double * out) const
{
  std::copy(joint_home_a_, joint_home_a_ + 7, out);
}

void MarvinRobot::GetJointHome_B(double * out) const
{
  std::copy(joint_home_b_, joint_home_b_ + 7, out);
}
