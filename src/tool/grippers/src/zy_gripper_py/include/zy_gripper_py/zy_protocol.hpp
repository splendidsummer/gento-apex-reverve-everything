// ZY (OmniPicker) CAN frames, as used by the original zy_gripper_node
// (zy_encode_command @0x4dca0, zy_decode_feedback @0x4ddb0).
#pragma once

#include <array>
#include <cmath>
#include <cstdint>

namespace zy
{

struct Feedback
{
  float position{0.0F};  // 0 = closed, 1 = open
  float velocity{0.0F};
  float force{0.0F};
  uint8_t state{0};
  uint8_t fault{0};
};

inline uint8_t unit_to_byte(float x)
{
  if (x < 0.0F) {
    x = 0.0F;
  }
  if (x > 1.0F) {
    x = 1.0F;
  }
  return static_cast<uint8_t>(x * 255.0F);
}

// All inputs are in [0,1]; position uses the command scale (0 = closed).
// Returns false if any input is not finite; the original encoded NaN as 0
// (closed).
inline bool encode_command(
  float position, float velocity, float force, float acc, float dec, std::array<uint8_t, 8> & out)
{
  if (!std::isfinite(position) || !std::isfinite(velocity) || !std::isfinite(force) ||
    !std::isfinite(acc) || !std::isfinite(dec))
  {
    return false;
  }
  out = {0x00, unit_to_byte(position), unit_to_byte(velocity), unit_to_byte(force),
    unit_to_byte(acc), unit_to_byte(dec), 0x00, 0x00};
  return true;
}

inline bool decode_feedback(
  uint32_t can_id, const uint8_t * data, uint8_t len, uint32_t motor_id, Feedback & out)
{
  if (len < 5 || (can_id & 0x7FFU) != motor_id) {
    return false;
  }
  out.fault = data[0];
  out.state = data[1];
  out.position = static_cast<float>(data[2]) / 255.0F;
  out.velocity = static_cast<float>(data[3]) / 255.0F;
  out.force = static_cast<float>(data[4]) / 255.0F;
  return true;
}

}  // namespace zy
