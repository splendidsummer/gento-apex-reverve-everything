#ifndef MARVIN_TELEOP__RTUDP_RECEIVER_HPP_
#define MARVIN_TELEOP__RTUDP_RECEIVER_HPP

#include <array>
#include <cstddef>
#include <cstdint>
#include <functional>
#include <string>

class RtudpReceiver
{
public:
  using ButtonCallback = std::function<void(const std::array<bool, 4> &)>;

  explicit RtudpReceiver(ButtonCallback on_buttons);
  ~RtudpReceiver();

  RtudpReceiver(const RtudpReceiver &) = delete;
  RtudpReceiver & operator=(const RtudpReceiver &) = delete;

  // Bind the RTUDP data socket. The fixed protocol ports are 9870 (local) and
  // 9871 (PICO control/data endpoint), so no runtime parameter is required.
  bool start(const std::string & bind_ip = "0.0.0.0");
  void stop();

  // The controller_udp discovery/TCP layer supplies the current headset IP.
  // RTUDP remains independent of TCP after the peer has been learned.
  void set_peer_ip(const std::string & peer_ip);

  // Called from the controller_udp polling/timer callbacks.
  void poll();
  void maintain_link();

private:
  static constexpr int kLocalPort = 9870;
  static constexpr int kControlPort = 9871;
  static constexpr std::size_t kFrameLength = 745U;
  static constexpr std::size_t kButtonsOffset = 701U;
  static constexpr std::size_t kCrcOffset = 743U;
  static constexpr int kFrameTimeoutMs = 500;

  static uint16_t read_little_u16(const uint8_t * bytes);
  static uint16_t crc16_modbus(const uint8_t * data, std::size_t size);
  static bool valid_frame(const uint8_t * data, std::size_t size);

  bool send_control(const char * command, const std::string & peer_ip);
  void publish_released();
  void check_timeout();

  ButtonCallback on_buttons_;
  int socket_{-1};
  std::string peer_ip_;
  std::string linked_peer_ip_;
  int64_t last_frame_time_ms_{0};
  bool stream_active_{false};
  bool started_{false};
};

#endif  // MARVIN_TELEOP__RTUDP_RECEIVER_HPP_
