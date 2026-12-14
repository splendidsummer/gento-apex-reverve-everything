#pragma once

#include <cstdint>
#include <string>

namespace wujihand_driver {

// A newly connected subscriber must establish a baseline before following Home.
class HomeEvents {
 public:
  enum class Action { Ignore, Start, Cancel };

  Action observe(const std::string& state, uint64_t id) {
    if (!initialized_) {
      initialized_ = true;
      last_id_ = id;
      return Action::Ignore;
    }
    if (state == "canceled" || state == "failed" || state == "timeout") {
      if (active_ && id == last_id_) {
        active_ = false;
        return Action::Cancel;
      }
      last_id_ = id;
      return Action::Ignore;
    }
    if (state == "idle") {
      // Planner restart: next new motion can start with id=1 again.
      last_id_ = id;
      const bool was_active = active_;
      active_ = false;
      return was_active ? Action::Cancel : Action::Ignore;
    }
    if (state != "running" || id == last_id_) {
      return Action::Ignore;
    }
    last_id_ = id;
    active_ = true;
    return Action::Start;
  }

 private:
  bool initialized_{false};
  bool active_{false};
  uint64_t last_id_{0};
};
}  // namespace wujihand_driver
