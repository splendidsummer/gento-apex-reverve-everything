#include <gtest/gtest.h>

#include <array>
#include <limits>

#include "zy_gripper_py/zy_protocol.hpp"

TEST(ZyProtocol, EncodesCommand)
{
  std::array<uint8_t, 8> out{};
  ASSERT_TRUE(zy::encode_command(1.0F, 1.0F, 0.2F, 0.3F, 0.0F, out));
  const std::array<uint8_t, 8> expected{0x00, 255, 255, 51, 76, 0, 0, 0};
  EXPECT_EQ(out, expected);
}

TEST(ZyProtocol, ClampsOutOfRange)
{
  std::array<uint8_t, 8> out{};
  ASSERT_TRUE(zy::encode_command(-1.0F, 2.0F, 0.0F, 0.0F, 0.0F, out));
  EXPECT_EQ(out[1], 0);
  EXPECT_EQ(out[2], 255);
}

TEST(ZyProtocol, RejectsNonFinite)
{
  std::array<uint8_t, 8> out{};
  out.fill(0xAA);
  const float nan = std::numeric_limits<float>::quiet_NaN();
  const float inf = std::numeric_limits<float>::infinity();
  EXPECT_FALSE(zy::encode_command(nan, 1, 1, 1, 1, out));
  EXPECT_FALSE(zy::encode_command(1, inf, 1, 1, 1, out));
  EXPECT_FALSE(zy::encode_command(1, 1, nan, 1, 1, out));
  EXPECT_FALSE(zy::encode_command(1, 1, 1, -inf, 1, out));
  EXPECT_FALSE(zy::encode_command(1, 1, 1, 1, nan, out));
  for (auto b : out) {
    EXPECT_EQ(b, 0xAA);
  }
}

TEST(ZyProtocol, DecodesFeedback)
{
  const uint8_t data[5] = {3, 1, 255, 0, 51};
  zy::Feedback fb;
  ASSERT_TRUE(zy::decode_feedback(8, data, 5, 8, fb));
  EXPECT_EQ(fb.fault, 3);
  EXPECT_EQ(fb.state, 1);
  EXPECT_FLOAT_EQ(fb.position, 1.0F);
  EXPECT_FLOAT_EQ(fb.velocity, 0.0F);
  EXPECT_FLOAT_EQ(fb.force, 0.2F);
}

TEST(ZyProtocol, RejectsShortOrForeign)
{
  const uint8_t data[5] = {0, 0, 0, 0, 0};
  zy::Feedback fb;
  EXPECT_FALSE(zy::decode_feedback(8, data, 4, 8, fb));
  EXPECT_FALSE(zy::decode_feedback(9, data, 5, 8, fb));
}
