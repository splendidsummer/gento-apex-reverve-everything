#include "marvin_teleop/rtudp_receiver.hpp"

#include <arpa/inet.h>
#include <fcntl.h>
#include <netinet/in.h>
#include <sys/socket.h>
#include <unistd.h>

#include <chrono>
#include <cstring>

namespace
{

int64_t steady_ms()
{
  return std::chrono::duration_cast<std::chrono::milliseconds>(
    std::chrono::steady_clock::now().time_since_epoch()).count();
}

}  // namespace

RtudpReceiver::RtudpReceiver(ButtonCallback on_buttons)
: on_buttons_(std::move(on_buttons))
{
}

RtudpReceiver::~RtudpReceiver()
{
  stop();
}

bool RtudpReceiver::start(const std::string & bind_ip)
{
  if (started_) {
    return true;
  }
  socket_ = ::socket(AF_INET, SOCK_DGRAM, 0);
  if (socket_ < 0) {
    return false;
  }
  int reuse = 1;
  ::setsockopt(socket_, SOL_SOCKET, SO_REUSEADDR, &reuse, sizeof(reuse));
  sockaddr_in addr{};
  addr.sin_family = AF_INET;
  addr.sin_port = htons(kLocalPort);
  if (::inet_pton(AF_INET, bind_ip.c_str(), &addr.sin_addr) != 1) {
    addr.sin_addr.s_addr = htonl(INADDR_ANY);
  }
  if (::bind(socket_, reinterpret_cast<sockaddr *>(&addr), sizeof(addr)) < 0) {
    ::close(socket_);
    socket_ = -1;
    return false;
  }
  ::fcntl(socket_, F_SETFL, ::fcntl(socket_, F_GETFL, 0) | O_NONBLOCK);
  started_ = true;
  return true;
}

void RtudpReceiver::stop()
{
  if (!started_) {
    return;
  }
  if (!linked_peer_ip_.empty()) {
    send_control("RELEASELINK", linked_peer_ip_);
    linked_peer_ip_.clear();
  }
  if (stream_active_) {
    publish_released();
  }
  ::close(socket_);
  socket_ = -1;
  started_ = false;
}

void RtudpReceiver::set_peer_ip(const std::string & peer_ip)
{
  peer_ip_ = peer_ip;
}

uint16_t RtudpReceiver::read_little_u16(const uint8_t * bytes)
{
  return static_cast<uint16_t>(bytes[0] | (bytes[1] << 8));
}

uint16_t RtudpReceiver::crc16_modbus(const uint8_t * data, std::size_t size)
{
  uint16_t crc = 0xFFFF;
  for (std::size_t i = 0; i < size; ++i) {
    crc ^= data[i];
    for (int bit = 0; bit < 8; ++bit) {
      crc = (crc & 1U) ? static_cast<uint16_t>((crc >> 1) ^ 0xA001U) : static_cast<uint16_t>(crc >> 1);
    }
  }
  return crc;
}

bool RtudpReceiver::valid_frame(const uint8_t * data, std::size_t size)
{
  if (size != kFrameLength) {
    return false;
  }
  if (std::memcmp(data, "PICO", 4) != 0 || data[4] != '9') {
    return false;
  }
  return crc16_modbus(data, kCrcOffset) == read_little_u16(data + kCrcOffset);
}

bool RtudpReceiver::send_control(const char * command, const std::string & peer_ip)
{
  if (socket_ < 0 || peer_ip.empty()) {
    return false;
  }
  sockaddr_in addr{};
  addr.sin_family = AF_INET;
  addr.sin_port = htons(kControlPort);
  if (::inet_pton(AF_INET, peer_ip.c_str(), &addr.sin_addr) != 1) {
    return false;
  }
  const auto n = ::sendto(socket_, command, std::strlen(command), 0,
      reinterpret_cast<sockaddr *>(&addr), sizeof(addr));
  return n == static_cast<ssize_t>(std::strlen(command));
}

void RtudpReceiver::publish_released()
{
  stream_active_ = false;
  if (on_buttons_) {
    on_buttons_({false, false, false, false});
  }
}

void RtudpReceiver::check_timeout()
{
  if (stream_active_ && steady_ms() - last_frame_time_ms_ > kFrameTimeoutMs) {
    publish_released();
  }
}

void RtudpReceiver::poll()
{
  if (socket_ < 0) {
    return;
  }
  uint8_t buffer[2048];
  uint8_t latest[kFrameLength];
  bool have_frame = false;
  while (true) {
    sockaddr_in from{};
    socklen_t from_len = sizeof(from);
    const auto n = ::recvfrom(socket_, buffer, sizeof(buffer), 0,
        reinterpret_cast<sockaddr *>(&from), &from_len);
    if (n < 0) {
      break;
    }
    char ip[INET_ADDRSTRLEN] = {0};
    ::inet_ntop(AF_INET, &from.sin_addr, ip, sizeof(ip));
    if (peer_ip_.empty() || peer_ip_ != ip) {
      continue;
    }
    if (valid_frame(buffer, static_cast<std::size_t>(n))) {
      std::memcpy(latest, buffer, kFrameLength);
      have_frame = true;
    }
  }
  if (have_frame) {
    last_frame_time_ms_ = steady_ms();
    stream_active_ = true;
    std::array<bool, 4> buttons{};
    for (std::size_t i = 0; i < buttons.size(); ++i) {
      buttons[i] = latest[kButtonsOffset + i] != 0;
    }
    if (on_buttons_) {
      on_buttons_(buttons);
    }
  }
  check_timeout();
}

void RtudpReceiver::maintain_link()
{
  if (socket_ < 0) {
    return;
  }
  if (linked_peer_ip_ != peer_ip_) {
    if (!linked_peer_ip_.empty()) {
      send_control("RELEASELINK", linked_peer_ip_);
    }
    linked_peer_ip_.clear();
  }
  if (!peer_ip_.empty() && (!stream_active_ || linked_peer_ip_.empty())) {
    if (send_control("APLYLINK", peer_ip_)) {
      linked_peer_ip_ = peer_ip_;
    }
  }
}
