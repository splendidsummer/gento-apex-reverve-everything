#pragma once

#include <array>
#include <chrono>
#include <cstdint>
#include <deque>
#include <optional>
#include <string>
#include <termios.h>

namespace zy_rs485
{
using Frame = std::array<uint8_t, 12>;
using Clock = std::chrono::steady_clock;

struct Feedback
{
  uint8_t error, state, position, velocity, force;
};

Frame command(uint8_t id, uint8_t position, uint8_t speed_force, uint8_t acc, uint8_t dec);
std::optional<Feedback> decode(const Frame & frame, uint8_t id);

class Parser
{
public:
  void append(const uint8_t * data, size_t size);
  std::optional<Frame> next();
private:
  std::deque<uint8_t> bytes_;
};

// One in-flight request per physical port. No automatic retry or reconnect.
class Channel
{
public:
  Channel(const std::string & port, uint8_t id, std::chrono::milliseconds timeout);
  ~Channel();
  Channel(const Channel &) = delete;
  Channel & operator=(const Channel &) = delete;
  bool pending() const {return pending_;}
  void send(const Frame & frame, Clock::time_point now);
  std::optional<Feedback> poll(Clock::time_point now);
private:
  int fd_{-1};
  uint8_t id_;
  termios saved_{};
  std::chrono::milliseconds timeout_;
  Parser parser_;
  Frame last_tx_{};
  bool pending_{false};
  Clock::time_point sent_{};
};
}  // namespace zy_rs485
