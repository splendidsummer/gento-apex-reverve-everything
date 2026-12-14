#include <gtest/gtest.h>

#include <array>
#include <cmath>
#include <limits>

#include "dm_gripper_py/dm_protocol.hpp"

TEST(DmProtocol, EncodesZeroCommand)
{
  std::array<uint8_t, 8> out{};
  ASSERT_TRUE(dm::encode_mit(0.0F, 0.0F, 0.0F, 0.0F, 0.0F, out));
  // p=0 -> 32767, v=0 -> 2047, kp=0, kd=0, t=0 -> 2047
  const std::array<uint8_t, 8> expected{0x7F, 0xFF, 0x7F, 0xF0, 0x00, 0x00, 0x07, 0xFF};
  EXPECT_EQ(out, expected);
}

TEST(DmProtocol, EncodesDefaultGains)
{
  std::array<uint8_t, 8> out{};
  ASSERT_TRUE(dm::encode_mit(1.6F, 0.0F, 3.0F, 0.12F, 0.0F, out));
  const uint32_t p = (static_cast<uint32_t>(out[0]) << 8) | out[1];
  const uint32_t kp = (static_cast<uint32_t>(out[3] & 0xF) << 8) | out[4];
  const uint32_t kd = (static_cast<uint32_t>(out[5]) << 4) | (out[6] >> 4);
  EXPECT_EQ(p, static_cast<uint32_t>((1.6F + 12.5F) / 25.0F * 65535.0F));
  EXPECT_EQ(kp, static_cast<uint32_t>(3.0F / 500.0F * 4095.0F));
  EXPECT_EQ(kd, static_cast<uint32_t>(0.12F / 5.0F * 4095.0F));
}

TEST(DmProtocol, RejectsNonFinite)
{
  std::array<uint8_t, 8> out{};
  out.fill(0xAA);
  const float nan = std::numeric_limits<float>::quiet_NaN();
  const float inf = std::numeric_limits<float>::infinity();
  EXPECT_FALSE(dm::encode_mit(nan, 0, 3, 0.12F, 0, out));
  EXPECT_FALSE(dm::encode_mit(0, inf, 3, 0.12F, 0, out));
  EXPECT_FALSE(dm::encode_mit(0, 0, nan, 0.12F, 0, out));
  EXPECT_FALSE(dm::encode_mit(0, 0, 3, -inf, 0, out));
  EXPECT_FALSE(dm::encode_mit(0, 0, 3, 0.12F, nan, out));
  for (auto b : out) {
    EXPECT_EQ(b, 0xAA);
  }
}

TEST(DmProtocol, ClampsOutOfRange)
{
  std::array<uint8_t, 8> out{};
  ASSERT_TRUE(dm::encode_mit(100.0F, -100.0F, 1000.0F, 10.0F, 50.0F, out));
  EXPECT_EQ(out[0], 0xFF);
  EXPECT_EQ(out[1], 0xFF);
  EXPECT_EQ(out[2], 0x00);
}

TEST(DmProtocol, DecodesFeedbackRoundTrip)
{
  // id=master, err=1, pos=32767, vel=2047, tau=2047, t_mos=40, t_rotor=45
  const uint8_t data[8] = {0x11, 0x7F, 0xFF, 0x7F, 0xF7, 0xFF, 40, 45};
  dm::Feedback fb;
  ASSERT_TRUE(dm::decode_feedback(0x11, data, 0x01, 0x11, fb));
  EXPECT_NEAR(fb.position, 0.0F, 1e-3F);
  EXPECT_NEAR(fb.velocity, 0.0F, 2e-2F);
  EXPECT_NEAR(fb.torque, 0.0F, 3e-3F);
  EXPECT_EQ(fb.error, 1);
  EXPECT_EQ(fb.t_mos, 40);
  EXPECT_EQ(fb.t_rotor, 45);
}

TEST(DmProtocol, FiltersForeignIds)
{
  const uint8_t data[8] = {0x02, 0, 0, 0, 0, 0, 0, 0};
  dm::Feedback fb;
  EXPECT_FALSE(dm::decode_feedback(0x05, data, 0x01, 0x11, fb));
  EXPECT_FALSE(dm::decode_feedback(0x00, data, 0x01, 0x11, fb));
  const uint8_t mine[8] = {0x01, 0, 0, 0, 0, 0, 0, 0};
  EXPECT_TRUE(dm::decode_feedback(0x00, mine, 0x01, 0x11, fb));
}
