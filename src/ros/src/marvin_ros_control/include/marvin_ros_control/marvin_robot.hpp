// Reconstruction of marvin_ros2_control/src/marvin_robot.cpp (Apex 1.1.7.4, Gento SDK 4.7.1).
// See ros/README.md for evidence, binary addresses and confidence levels.
#pragma once

#include <linux/can.h>

#include <array>
#include <atomic>
#include <cstdint>
#include <string>
#include <thread>
#include <vector>

#include "L1Robot.h"

struct JointTemperatureData
{
  // [0..6] left arm, [7..13] right arm, [14..19] body, [20..22] head (ROS head order).
  int8_t values[23];
};

struct BaseImuData
{
  double angular_velocity[3];     // rad/s
  double linear_acceleration[3];  // SDK raw unit
};

struct RobotFaultInfo
{
  std::string component;
  StateCtr state;
  std::vector<uint32_t> servo_error_codes;
};

class MarvinRobot
{
public:
  static constexpr int kRequiredSdkVersion = 0x040701;

  MarvinRobot();
  ~MarvinRobot();

  bool init(const std::string & robot_ip, int pd_cmd_cycle_time_ms);
  void disconnect();
  bool is_connected() const;

  int GetSDKVersion() const;
  int GetControllerVersion() const;

  void SetActiveComponents(bool arm, bool head, bool body, bool lift);
  bool SetModeTargets(int mode, const std::vector<long> & targets);
  bool SetMode(int mode, int & error_code);
  bool SetMode(int mode);
  bool servo_off();
  bool ClearFault();

  bool SetKDA(std::vector<double> & k, std::vector<double> & d);
  bool SetKDB(std::vector<double> & k, std::vector<double> & d);
  bool SetKDL(std::vector<double> & k, std::vector<double> & d);
  bool set_speed_arm(int vel_ratio, int acc_ratio);
  bool set_speed_body(int vel_ratio, int acc_ratio);
  bool set_speed_head(int vel_ratio, int acc_ratio);
  bool init_tool_dyna(double * left_dyna, double * right_dyna);

  bool PosCmd(
    const std::array<double, 7> & arm_a, const std::array<double, 7> & arm_b,
    const std::array<double, 3> & head, const std::vector<double> & body,
    const std::vector<double> & lift);
  bool emptyCmd();

  bool ReadState_arm(std::vector<float> & pos, std::vector<float> & vel, std::vector<float> & eff);
  bool ReadState_body(std::vector<float> & pos, std::vector<float> & vel, std::vector<float> & eff);
  bool ReadState_head(std::vector<float> & pos);
  bool ReadState_lift(std::vector<float> & pos, std::vector<float> & vel, std::vector<float> & eff);

  bool ReadCmdPos_arm(std::vector<double> & arm_a, std::vector<double> & arm_b);
  bool ReadControllerCmdPos_arm(std::vector<double> & arm_a, std::vector<double> & arm_b);
  bool ReadCmdPos_body(std::vector<double> & body);
  bool ReadCmdPos_lift(std::vector<double> & lift);
  bool ReadCmdPos_head(std::vector<double> & head);

  bool ReadJointTemperatures(JointTemperatureData & data);
  bool ReadBaseImu(BaseImuData & data);
  bool GetFaults(std::vector<RobotFaultInfo> & faults, std::string & system_msg, int & error_code);

  // Order: [left_arm, right_arm, body, head, lift, 0].
  void GetState(int (&current)[6]) const;
  // Order: [left_arm, right_arm, head, body, lift, 0] for all three arrays.
  void GetState(int (&current)[6], int (&commanded)[6], int (&errors)[6]) const;

  void GetJointHome_A(double * out) const;
  void GetJointHome_B(double * out) const;

private:
  std::vector<int> parse_ip(const std::string & ip) const;
  bool init_can(const std::string & if_a, const std::string & if_b);
  int open_can_socket(const std::string & ifname);
  void forward_to_sdk();
  void forward_to_sockets();
  bool sdk_read_canA(can_frame & frame);
  bool sdk_read_canB(can_frame & frame);
  bool sdk_write_canA(const can_frame & frame);
  bool sdk_write_canB(const can_frame & frame);

  bool debug_can_print_ = false;

  // Last feedback cache in rad (arms/body/head), filled by ReadState_*.
  double arm_a_pos_[7] = {}, arm_a_vel_[7] = {}, arm_a_eff_[7] = {};
  double arm_b_pos_[7] = {}, arm_b_vel_[7] = {}, arm_b_eff_[7] = {};
  double head_pos_[3] = {};
  double body_pos_[6] = {}, body_vel_[6] = {}, body_eff_[6] = {};

  std::string robot_ip_;
  bool connected_ = false;
  int can_fd_a_ = -1;
  int can_fd_b_ = -1;
  std::atomic<bool> stop_can_{false};
  std::thread sdk_forward_thread_;
  std::thread socket_forward_thread_;

  double joint_home_a_[7] = {73.599, -63.546, -21.671, -48.365, 0.024, 0.005, 0.008};
  double joint_home_b_[7] = {-73.599, -63.546, 21.671, -48.365, 0.024, 0.005, 0.008};

  double arm_a_k_[7] = {5.0, 3.0, 2.0, 3.0, 2.0, 1.0, 1.0};
  double arm_a_d_[7] = {0.4, 0.3, 0.2, 0.3, 0.2, 0.1, 0.1};
  double arm_b_k_[7] = {5.0, 3.0, 2.0, 3.0, 2.0, 1.0, 1.0};
  double arm_b_d_[7] = {0.4, 0.3, 0.2, 0.3, 0.2, 0.1, 0.1};
  double body_k_[6] = {12.0, 12.0, 12.0, 8.0, 6.0, 4.0};
  double body_d_[6] = {4.0, 4.0, 4.0, 3.0, 2.0, 1.0};

  // Index: 0 arm, 1 head, 2 body, 3 lift. Values: 0 idle, 1 position, 2 PD, 3 collaborative release.
  int mode1_targets_[4] = {1, 1, 1, 1};
  int mode3_targets_[4] = {3, 1, 1, 1};

  bool arm_active_ = true;
  bool head_active_ = true;
  bool body_active_ = true;
  bool lift_active_ = true;

  // RT StateCtr snapshot, order: left_arm, right_arm, head, body, lift.
  int err_code_[5] = {};
  int cur_state_[5] = {};
  int cmd_state_[5] = {};
  int arm_low_speed_flag_[2] = {};
};
