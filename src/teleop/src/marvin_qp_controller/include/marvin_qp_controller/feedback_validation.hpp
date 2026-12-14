#pragma once

#include <algorithm>
#include <array>
#include <cmath>
#include <cstdint>
#include <optional>

#include <marvin_msgs/msg/jointfeedback.hpp>

namespace marvin_qp_controller
{

// Numerical checks supplement message-age checks; a new ROS timestamp does not
// prove that the SDK refreshed its payload. This is not an SDK frame validator.
class FeedbackValidation
{
public:
  bool accept(const marvin_msgs::msg::Jointfeedback & msg, int64_t steady_ns)
  {
    const auto finite = [](const auto & values) {
        return std::all_of(values.begin(), values.end(), [](double v) {return std::isfinite(v);});
      };
    if (!finite(msg.arm_positions) || !finite(msg.arm_velocities) || !finite(msg.arm_efforts) ||
      !finite(msg.body_positions) || !finite(msg.body_velocities) || !finite(msg.body_efforts) ||
      !finite(msg.head_positions) || !finite(msg.head_velocities) || !finite(msg.head_efforts))
    {
      reason_ = "non-finite robot feedback";
      return false;
    }

    if (last_valid_) {
      // Reject the observed position/velocity/effort reset together, retaining
      // the last good reference until the affected joint reports valid data.
      // A smooth arrival at a real zero position remains legal.
      const auto reset = [](const auto & before, const auto & pos,
          const auto & vel, const auto & effort) {
          for (size_t i = 0; i < pos.size(); ++i) {
            if (std::abs(before[i]) > 0.1 && pos[i] == 0.0 &&
              vel[i] == 0.0 && effort[i] == 0.0)
            {
              return true;
            }
          }
          return false;
        };
      if (reset(last_valid_->arm_positions, msg.arm_positions, msg.arm_velocities, msg.arm_efforts) ||
        reset(last_valid_->body_positions, msg.body_positions, msg.body_velocities, msg.body_efforts) ||
        reset(last_valid_->head_positions, msg.head_positions, msg.head_velocities, msg.head_efforts))
      {
        reason_ = "robot joint feedback reset to zero";
        return false;
      }
    }

    std::array<double, 42> arm{};
    std::copy(msg.arm_positions.begin(), msg.arm_positions.end(), arm.begin());
    std::copy(msg.arm_velocities.begin(), msg.arm_velocities.end(), arm.begin() + 14);
    std::copy(msg.arm_efforts.begin(), msg.arm_efforts.end(), arm.begin() + 28);
    if (!last_arm_ || arm != *last_arm_) {
      last_arm_ = arm;
      last_arm_change_ns_ = steady_ns;
    }
    const bool claims_motion = std::any_of(
      msg.arm_velocities.begin(), msg.arm_velocities.end(),
      [](double velocity) {return std::abs(velocity) > 0.05;});
    if (claims_motion && steady_ns - last_arm_change_ns_ >= 200000000LL) {
      reason_ = "robot arm feedback frozen while reporting motion";
      return false;
    }
    last_valid_ = msg;
    reason_ = "valid";
    return true;
  }

  const char * reason() const {return reason_;}

private:
  std::optional<marvin_msgs::msg::Jointfeedback> last_valid_;
  std::optional<std::array<double, 42>> last_arm_;
  int64_t last_arm_change_ns_{0};
  const char * reason_{"no feedback"};
};

}  // namespace marvin_qp_controller
