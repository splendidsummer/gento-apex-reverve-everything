// Minimal non-blocking SocketCAN wrapper (classic writes, optional FD reads).
#pragma once

#include <linux/can.h>
#include <linux/can/raw.h>
#include <net/if.h>
#include <sys/ioctl.h>
#include <sys/socket.h>
#include <unistd.h>

#include <cerrno>
#include <cstdint>
#include <cstring>
#include <string>
#include <vector>

namespace apex_can
{

struct RxFrame
{
  uint32_t can_id{0};
  uint8_t len{0};
  uint8_t data[64]{};
};

class CanSocket
{
public:
  CanSocket() = default;
  CanSocket(const CanSocket &) = delete;
  CanSocket & operator=(const CanSocket &) = delete;
  ~CanSocket() {close();}

  // Returns 0 or an errno value.
  int open(const std::string & ifname, bool fd_frames, const std::vector<can_filter> & filters)
  {
    close();
    if (ifname.empty() || ifname.size() >= IFNAMSIZ) {
      return EINVAL;
    }
    fd_ = ::socket(PF_CAN, SOCK_RAW | SOCK_NONBLOCK | SOCK_CLOEXEC, CAN_RAW);
    if (fd_ < 0) {
      return fail();
    }
    if (fd_frames) {
      const int on = 1;
      if (::setsockopt(fd_, SOL_CAN_RAW, CAN_RAW_FD_FRAMES, &on, sizeof(on)) < 0) {
        return fail();
      }
    }
    fd_frames_ = fd_frames;
    if (!filters.empty() &&
      ::setsockopt(
        fd_, SOL_CAN_RAW, CAN_RAW_FILTER, filters.data(),
        static_cast<socklen_t>(filters.size() * sizeof(can_filter))) < 0)
    {
      return fail();
    }
    ifreq ifr{};
    std::strncpy(ifr.ifr_name, ifname.c_str(), IFNAMSIZ - 1);
    if (::ioctl(fd_, SIOCGIFINDEX, &ifr) < 0) {
      return fail();
    }
    sockaddr_can addr{};
    addr.can_family = AF_CAN;
    addr.can_ifindex = ifr.ifr_ifindex;
    if (::bind(fd_, reinterpret_cast<sockaddr *>(&addr), sizeof(addr)) < 0) {
      return fail();
    }
    return 0;
  }

  void close()
  {
    if (fd_ >= 0) {
      ::close(fd_);
      fd_ = -1;
    }
  }

  bool is_open() const {return fd_ >= 0;}

  // Classic 11-bit data frame. Returns 0 or an errno value.
  int send(uint32_t id, const uint8_t * data, uint8_t len) const
  {
    if (fd_ < 0) {
      return EBADF;
    }
    can_frame frame{};
    frame.can_id = id & CAN_SFF_MASK;
    frame.can_dlc = len > CAN_MAX_DLEN ? CAN_MAX_DLEN : len;
    std::memcpy(frame.data, data, frame.can_dlc);
    const ssize_t n = ::write(fd_, &frame, sizeof(frame));
    if (n == static_cast<ssize_t>(sizeof(frame))) {
      return 0;
    }
    return n < 0 ? errno : EIO;
  }

  // Returns 1 if a frame was read, 0 if none is pending, -errno on error.
  int receive(RxFrame & out) const
  {
    if (fd_ < 0) {
      return -EBADF;
    }
    canfd_frame frame{};
    const ssize_t n = ::read(fd_, &frame, fd_frames_ ? sizeof(canfd_frame) : sizeof(can_frame));
    if (n < 0) {
      return (errno == EAGAIN || errno == EWOULDBLOCK) ? 0 : -errno;
    }
    if (n != static_cast<ssize_t>(CAN_MTU) && n != static_cast<ssize_t>(CANFD_MTU)) {
      return -EIO;
    }
    out.can_id = frame.can_id;
    out.len = frame.len;
    std::memcpy(out.data, frame.data, frame.len > 64 ? 64 : frame.len);
    return 1;
  }

private:
  int fail()
  {
    const int err = errno;
    close();
    return err;
  }

  int fd_{-1};
  bool fd_frames_{false};
};

}  // namespace apex_can
