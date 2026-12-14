// Damiao (DM) motor MIT protocol, as used by the original dm_motor_test
// (dm_encode_mit @0x4f4b0, dm_decode_feedback @0x4f684).
#pragma once

#include <array>
#include <cmath>
#include <cstdint>

namespace dm
{

constexpr float kPMax = 12.5F;
constexpr float kVMax = 30.0F;
constexpr float kKpMax = 500.0F;
constexpr float kKdMax = 5.0F;
constexpr float kTMax = 10.0F;

constexpr uint8_t kCmdEnable = 0xFC;
constexpr uint8_t kCmdDisable = 0xFD;
constexpr uint32_t kMasterIdOffset = 0x10;

struct Feedback
{
  float position{0.0F};
  float velocity{0.0F};
  float torque{0.0F};
  uint8_t error{0};
  uint8_t t_mos{0};
  uint8_t t_rotor{0};
};

// Truncates toward zero like the original (fcvtzu).
inline uint32_t float_to_uint(float x, float lo, float hi, int bits)
{
  if (x < lo) {
    x = lo;
  }
  if (x > hi) {
    x = hi;
  }
  const float scale = static_cast<float>((1U << bits) - 1U);
  return static_cast<uint32_t>((x - lo) / (hi - lo) * scale);
}

inline float uint_to_float(uint32_t x, float lo, float hi, int bits)
{
  const float scale = static_cast<float>((1U << bits) - 1U);
  return static_cast<float>(x) / scale * (hi - lo) + lo;
}

// Returns false (and leaves `out` untouched) if any input is not finite;
// the original encoded NaN as the lower bound (position -12.5 rad).
inline bool encode_mit(float p, float v, float kp, float kd, float t, std::array<uint8_t, 8> & out)
{
  if (!std::isfinite(p) || !std::isfinite(v) || !std::isfinite(kp) || !std::isfinite(kd) ||
    !std::isfinite(t))
  {
    return false;
  }
  const uint32_t pi = float_to_uint(p, -kPMax, kPMax, 16);
  const uint32_t vi = float_to_uint(v, -kVMax, kVMax, 12);
  const uint32_t kpi = float_to_uint(kp, 0.0F, kKpMax, 12);
  const uint32_t kdi = float_to_uint(kd, 0.0F, kKdMax, 12);
  const uint32_t ti = float_to_uint(t, -kTMax, kTMax, 12);
  out[0] = static_cast<uint8_t>(pi >> 8);
  out[1] = static_cast<uint8_t>(pi);
  out[2] = static_cast<uint8_t>(vi >> 4);
  out[3] = static_cast<uint8_t>(((vi & 0xFU) << 4) | (kpi >> 8));
  out[4] = static_cast<uint8_t>(kpi);
  out[5] = static_cast<uint8_t>(kdi >> 4);
  out[6] = static_cast<uint8_t>(((kdi & 0xFU) << 4) | (ti >> 8));
  out[7] = static_cast<uint8_t>(ti);
  return true;
}

inline std::array<uint8_t, 8> encode_command(uint8_t cmd)
{
  return {0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, cmd};
}

// Accepts frames from cmd_id or master_id, and ID 0 frames whose data[0] low
// nibble names either ID.
inline bool decode_feedback(
  uint32_t can_id, const uint8_t * data, uint32_t cmd_id, uint32_t master_id, Feedback & out)
{
  const uint32_t id = can_id & 0x7FFU;
  if (id != cmd_id && id != master_id) {
    if (id != 0) {
      return false;
    }
    const uint32_t nibble = data[0] & 0x0FU;
    if (nibble != cmd_id && nibble != master_id) {
      return false;
    }
  }
  const uint32_t pi = (static_cast<uint32_t>(data[1]) << 8) | data[2];
  const uint32_t vi = (static_cast<uint32_t>(data[3]) << 4) | (data[4] >> 4);
  const uint32_t ti = (static_cast<uint32_t>(data[4] & 0xFU) << 8) | data[5];
  out.position = uint_to_float(pi, -kPMax, kPMax, 16);
  out.velocity = uint_to_float(vi, -kVMax, kVMax, 12);
  out.torque = uint_to_float(ti, -kTMax, kTMax, 12);
  out.error = static_cast<uint8_t>(data[0] >> 4);
  out.t_mos = data[6];
  out.t_rotor = data[7];
  return true;
}

}  // namespace dm
