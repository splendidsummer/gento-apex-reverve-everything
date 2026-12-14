#include <arpa/inet.h>
#include <netinet/in.h>
#include <netinet/tcp.h>
#include <poll.h>
#include <sys/socket.h>
#include <unistd.h>

#include <algorithm>
#include <array>
#include <atomic>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstring>
#include <map>
#include <memory>
#include <mutex>
#include <optional>
#include <string>
#include <thread>
#include <vector>

#include <Eigen/Geometry>
#include <nlohmann/json.hpp>
#include <rclcpp/rclcpp.hpp>
#include <geometry_msgs/msg/pose_stamped.hpp>
#include <sensor_msgs/msg/joy.hpp>
#include <std_msgs/msg/bool.hpp>
#include <std_msgs/msg/float32.hpp>
#include <std_msgs/msg/int32.hpp>
#include <visualization_msgs/msg/marker_array.hpp>

#include "marvin_msgs/msg/vr_body.hpp"
#include "marvin_teleop/rtudp_receiver.hpp"
#include "move/msg/state.hpp"

using namespace std::chrono_literals;
using json = nlohmann::json;

namespace
{

constexpr uint8_t kRecvHead = 0x3F;
constexpr uint8_t kSendHead = 0xCF;
constexpr uint8_t kPacketEnd = 0xA5;
constexpr uint8_t kCmdConnect = 0x19;
constexpr uint8_t kCmdHeartbeat = 0x23;
constexpr uint8_t kCmdVersion = 0x6c;
constexpr uint32_t kMaxTcpBody = 1U << 20;

// Thresholds of the arm target sanity check; the values are not recoverable
// from the binary (they live in member fields initialised at runtime).
constexpr double kZeroPositionEps = 1e-6;
constexpr double kTargetMinX = -1.5;
constexpr double kTargetMaxY = 1.5;
constexpr double kTargetMinZ = -0.5;
constexpr double kTargetMaxZ = 2.5;

const std::vector<std::string> kScaleKeys = {
  "head", "pelvis", "left_hip", "right_hip", "left_knee", "right_knee", "left_foot",
  "right_foot", "left_shoulder", "right_shoulder", "left_elbow", "right_elbow", "left_hand",
  "right_hand"};

// child -> parent of the per_segment retarget chain, root first.
const std::vector<std::pair<std::string, std::string>> kSegmentChain = {
  {"torso", "pelvis"}, {"head", "torso"},
  {"left_shoulder", "torso"}, {"right_shoulder", "torso"},
  {"left_elbow", "left_shoulder"}, {"right_elbow", "right_shoulder"},
  {"left_hand", "left_elbow"}, {"right_hand", "right_elbow"},
  {"left_hip", "pelvis"}, {"right_hip", "pelvis"},
  {"left_knee", "left_hip"}, {"right_knee", "right_hip"},
  {"left_foot", "left_knee"}, {"right_foot", "right_knee"}};

double json_number(const json & j, const char * key, double fallback)
{
  const auto it = j.find(key);
  if (it == j.end()) {
    return fallback;
  }
  if (it->is_number()) {
    return it->get<double>();
  }
  if (it->is_boolean()) {
    return it->get<bool>() ? 1.0 : 0.0;
  }
  return fallback;
}

bool json_bool(const json & j, const char * key)
{
  const auto it = j.find(key);
  if (it == j.end()) {
    return false;
  }
  if (it->is_boolean()) {
    return it->get<bool>();
  }
  if (it->is_number()) {
    return it->get<double>() > 0.5;
  }
  return false;
}

struct KeyPose
{
  Eigen::Vector3d p{Eigen::Vector3d::Zero()};
  Eigen::Quaterniond q{Eigen::Quaterniond::Identity()};
};

KeyPose parse_key_pose(const json & j)
{
  KeyPose k;
  k.p << json_number(j, "px", 0.0), json_number(j, "py", 0.0), json_number(j, "pz", 0.0);
  Eigen::Quaterniond q(json_number(j, "qw", 1.0), json_number(j, "qx", 0.0),
    json_number(j, "qy", 0.0), json_number(j, "qz", 0.0));
  k.q = q.norm() > 1e-9 ? q.normalized() : Eigen::Quaterniond::Identity();
  return k;
}

geometry_msgs::msg::Pose to_pose(const Eigen::Vector3d & p, const Eigen::Quaterniond & q)
{
  geometry_msgs::msg::Pose out;
  out.position.x = p.x();
  out.position.y = p.y();
  out.position.z = p.z();
  out.orientation.w = q.w();
  out.orientation.x = q.x();
  out.orientation.y = q.y();
  out.orientation.z = q.z();
  return out;
}

int64_t wall_ms()
{
  return std::chrono::duration_cast<std::chrono::milliseconds>(
    std::chrono::system_clock::now().time_since_epoch()).count();
}

int make_udp_socket(int port, bool broadcast = false)
{
  const int fd = ::socket(AF_INET, SOCK_DGRAM, 0);
  if (fd < 0) {
    return -1;
  }
  int one = 1;
  ::setsockopt(fd, SOL_SOCKET, SO_REUSEADDR, &one, sizeof(one));
  if (broadcast) {
    ::setsockopt(fd, SOL_SOCKET, SO_BROADCAST, &one, sizeof(one));
  }
  sockaddr_in addr{};
  addr.sin_family = AF_INET;
  addr.sin_port = htons(static_cast<uint16_t>(port));
  addr.sin_addr.s_addr = htonl(INADDR_ANY);
  if (::bind(fd, reinterpret_cast<sockaddr *>(&addr), sizeof(addr)) < 0) {
    ::close(fd);
    return -1;
  }
  return fd;
}

bool wait_readable(int fd, int timeout_ms)
{
  pollfd p{fd, POLLIN, 0};
  return ::poll(&p, 1, timeout_ms) > 0 && (p.revents & POLLIN);
}

}  // namespace

class ControllerUdpNode : public rclcpp::Node
{
public:
  ControllerUdpNode()
  : Node("VR_reader")
  {
    glove_mode_ = declare_parameter<bool>("glove_mode", false);
    robot_ip_ = declare_parameter<std::string>("robot_ip", "192.168.1.100");
    tcp_port_ = static_cast<int>(declare_parameter<int64_t>("tcp_port", 9010));
    tcp_heartbeat_timeout_ = declare_parameter<double>("tcp_heartbeat_timeout", 3.0);
    enable_tcp_ = declare_parameter<bool>("enable_tcp", true);
    udp_port_left_ = static_cast<int>(declare_parameter<int64_t>("udp_port_left", 9000));
    udp_port_right_ = static_cast<int>(declare_parameter<int64_t>("udp_port_right", 9001));
    udp_feedback_port_left_ =
      static_cast<int>(declare_parameter<int64_t>("udp_feedback_port_left", 9002));
    udp_feedback_port_right_ =
      static_cast<int>(declare_parameter<int64_t>("udp_feedback_port_right", 9003));
    const double eef_rate = declare_parameter<double>("eef_feedback_rate_hz", 30.0);
    const auto eef_topic_left = declare_parameter<std::string>("eef_feedback_topic_left", "info/eef_left");
    const auto eef_topic_right =
      declare_parameter<std::string>("eef_feedback_topic_right", "info/eef_right");
    visual_debug_rate_hz_ = declare_parameter<double>("visual_debug_rate_hz", 10.0);
    udp_port_body_ = static_cast<int>(declare_parameter<int64_t>("udp_port_body", 9004));
    discovery_port_ = static_cast<int>(declare_parameter<int64_t>("discovery_port", 8888));
    robot_height_ = declare_parameter<double>("robot_height", 1.7);
    body_retarget_mode_ = declare_parameter<std::string>("body_retarget_mode", "per_segment");
    teleop_mux_source_ = static_cast<int>(declare_parameter<int64_t>("teleop_mux_source", 1));
    for (const auto & key : kScaleKeys) {
      human_scale_[key] = declare_parameter<double>("human_scale_table." + key, 1.0);
    }

    pose_pub_[0] = create_publisher<geometry_msgs::msg::PoseStamped>("control/target_poseL", 10);
    pose_pub_[1] = create_publisher<geometry_msgs::msg::PoseStamped>("control/target_poseR", 10);
    enable_pub_[0] = create_publisher<std_msgs::msg::Bool>("control/enableL", 10);
    enable_pub_[1] = create_publisher<std_msgs::msg::Bool>("control/enableR", 10);
    gripper_pub_[0] = create_publisher<std_msgs::msg::Float32>("control/gripperValueL", 10);
    gripper_pub_[1] = create_publisher<std_msgs::msg::Float32>("control/gripperValueR", 10);
    joy_pub_[0] = create_publisher<sensor_msgs::msg::Joy>("control/vr_joy_L", 10);
    joy_pub_[1] = create_publisher<sensor_msgs::msg::Joy>("control/vr_joy_R", 10);
    const char * button_topics[4] = {
      "control/buttonX", "control/buttonY", "control/buttonA", "control/buttonB"};
    for (int i = 0; i < 4; ++i) {
      button_pub_[i] = create_publisher<std_msgs::msg::Bool>(button_topics[i], 10);
    }
    elbow_pub_[0] = create_publisher<geometry_msgs::msg::PoseStamped>("control/Elbow_left", 10);
    elbow_pub_[1] = create_publisher<geometry_msgs::msg::PoseStamped>("control/Elbow_right", 10);
    body_pub_ = create_publisher<marvin_msgs::msg::VrBody>("control/vr_body", 10);
    markers_pub_ = create_publisher<visualization_msgs::msg::MarkerArray>("control/vr_body_markers", 10);
    vr_connected_pub_ = create_publisher<std_msgs::msg::Bool>(
      "info/vr_connected", rclcpp::QoS(1).reliable().transient_local());

    base_state_sub_ = create_subscription<move::msg::State>("info/base_local_state", 10,
        [this](move::msg::State::ConstSharedPtr m) {
          const auto & q = m->odometry.orientation;
          std::lock_guard<std::mutex> lock(mutex_);
          base_x_ = m->odometry.position.x;
          base_y_ = m->odometry.position.y;
          base_yaw_ = std::atan2(2.0 * (q.w * q.z + q.x * q.y), 1.0 - 2.0 * (q.y * q.y + q.z * q.z));
        });
    mux_sub_ = create_subscription<std_msgs::msg::Int32>("info/ik_request_mux/active_source",
        rclcpp::QoS(1).reliable().transient_local(),
        [this](std_msgs::msg::Int32::ConstSharedPtr m) {mux_active_source_ = m->data;});
    footkey_sub_ = create_subscription<std_msgs::msg::Bool>("control/footkey",
        rclcpp::QoS(1).reliable(),
        [this](std_msgs::msg::Bool::ConstSharedPtr m) {footkey_enable_ = m->data;});
    eef_sub_[0] = create_subscription<geometry_msgs::msg::PoseStamped>(eef_topic_left, 10,
        [this](geometry_msgs::msg::PoseStamped::ConstSharedPtr m) {store_eef(0, *m);});
    eef_sub_[1] = create_subscription<geometry_msgs::msg::PoseStamped>(eef_topic_right, 10,
        [this](geometry_msgs::msg::PoseStamped::ConstSharedPtr m) {store_eef(1, *m);});

    rtudp_ = std::make_unique<RtudpReceiver>([this](const std::array<bool, 4> & b) {
          for (int i = 0; i < 4; ++i) {
            std_msgs::msg::Bool msg;
            msg.data = b[i];
            button_pub_[i]->publish(msg);
          }
        });
    if (rtudp_->start("0.0.0.0")) {
      RCLCPP_INFO(get_logger(), "RTUDP XYAB receiver listening on %s:9870 (PICO control port 9871)",
        "0.0.0.0");
    } else {
      RCLCPP_ERROR(get_logger(), "RTUDP XYAB receiver failed to bind port 9870");
    }

    feedback_socket_ = ::socket(AF_INET, SOCK_DGRAM, 0);
    arm_socket_[0] = make_udp_socket(udp_port_left_);
    arm_socket_[1] = make_udp_socket(udp_port_right_);
    body_socket_ = make_udp_socket(udp_port_body_);
    discovery_socket_ = make_udp_socket(discovery_port_, true);
    if (arm_socket_[0] < 0 || arm_socket_[1] < 0 || body_socket_ < 0) {
      throw std::runtime_error("failed to bind teleop UDP ports");
    }
    RCLCPP_INFO(get_logger(), "Listening UDP on %s:%d, %d, %d", robot_ip_.c_str(), udp_port_left_,
      udp_port_right_, udp_port_body_);
    RCLCPP_INFO(get_logger(), "EEF feedback %.1f Hz; visual debug %.1f Hz", eef_rate,
      visual_debug_rate_hz_);

    threads_.emplace_back([this]() {listen_udp_arm(arm_socket_[0], true);});
    threads_.emplace_back([this]() {listen_udp_arm(arm_socket_[1], false);});
    threads_.emplace_back([this]() {listen_udp_body();});
    if (discovery_socket_ >= 0) {
      threads_.emplace_back([this]() {listen_discovery();});
    }
    if (enable_tcp_) {
      threads_.emplace_back([this]() {tcp_session_loop();});
    }

    poll_timer_ = create_wall_timer(10ms, [this]() {rtudp_->poll();});
    link_timer_ = create_wall_timer(1s, [this]() {
          maintain_rtudp_link();
          send_broadcast();
          refresh_discovery_table();
        });
    eef_timer_ = create_wall_timer(
      std::chrono::nanoseconds(static_cast<int64_t>(1e9 / std::max(eef_rate, 1.0))),
      [this]() {send_eef_feedback();});
    vr_timer_ = create_wall_timer(100ms, [this]() {publish_vr_connected();});
  }

  ~ControllerUdpNode() override
  {
    running_ = false;
    for (auto & t : threads_) {
      if (t.joinable()) {
        t.join();
      }
    }
    for (int fd : {arm_socket_[0], arm_socket_[1], body_socket_, discovery_socket_, feedback_socket_}) {
      if (fd >= 0) {
        ::close(fd);
      }
    }
    if (rtudp_) {
      rtudp_->stop();
    }
  }

private:
  // ------------------------------------------------------------ connection

  bool pose_stream_allowed() const {return !enable_tcp_ || tcp_connected_;}

  bool teleop_selected() const {return mux_active_source_ == teleop_mux_source_;}

  void update_vr_ip(const std::string & ip, const char * reason)
  {
    std::lock_guard<std::mutex> lock(mutex_);
    if (ip.empty() || ip == vr_ip_) {
      return;
    }
    vr_ip_ = ip;
    rtudp_->set_peer_ip(ip);
    RCLCPP_INFO(get_logger(), "VR headset IP set to %s (%s)", ip.c_str(), reason);
  }

  void maintain_rtudp_link() {rtudp_->maintain_link();}

  void publish_vr_connected()
  {
    bool connected;
    if (enable_tcp_) {
      connected = tcp_connected_;
    } else {
      connected = wall_ms() - last_arm_packet_ms_.load() < 1000;
    }
    std_msgs::msg::Bool msg;
    msg.data = connected;
    vr_connected_pub_->publish(msg);
  }

  // ------------------------------------------------------------------ arms

  void listen_udp_arm(int fd, bool left)
  {
    const int side = left ? 0 : 1;
    const char * label = left ? "left" : "right";
    char buffer[4096];
    while (running_) {
      if (!wait_readable(fd, 100)) {
        continue;
      }
      sockaddr_in from{};
      socklen_t from_len = sizeof(from);
      const auto n = ::recvfrom(fd, buffer, sizeof(buffer) - 1, 0,
          reinterpret_cast<sockaddr *>(&from), &from_len);
      if (n <= 0) {
        continue;
      }
      buffer[n] = '\0';
      char ip[INET_ADDRSTRLEN] = {0};
      ::inet_ntop(AF_INET, &from.sin_addr, ip, sizeof(ip));
      if (!enable_tcp_) {
        update_vr_ip(ip, "arm UDP source");
      }
      if (!pose_stream_allowed()) {
        continue;
      }
      json j;
      try {
        j = json::parse(buffer, buffer + n);
      } catch (const std::exception &) {
        continue;
      }
      last_arm_packet_ms_ = wall_ms();
      handle_arm_message(j, side, label);
    }
  }

  void handle_arm_message(const json & j, int side, const char * label)
  {
    double px = json_number(j, "px", 0.0);
    double py = json_number(j, "py", 0.0);
    double pz = json_number(j, "pz", 0.0);
    const bool nonzero = std::abs(px) > kZeroPositionEps || std::abs(py) > kZeroPositionEps ||
      std::abs(pz) > kZeroPositionEps;
    const bool teleop = teleop_selected();
    if (!nonzero) {
      if (!zero_target_[side]) {
        RCLCPP_WARN(get_logger(), "%s target_pose position is all zero; disabling teleop enable",
          label);
      }
      zero_target_[side] = true;
      if (teleop) {
        std_msgs::msg::Bool off;
        off.data = false;
        enable_pub_[side]->publish(off);
      }
      return;
    }
    if (zero_target_[side]) {
      RCLCPP_INFO(get_logger(), "%s target_pose position recovered", label);
      zero_target_[side] = false;
    }
    px = std::max(px, kTargetMinX);
    py = std::min(py, kTargetMaxY);
    pz = std::clamp(pz, kTargetMinZ, kTargetMaxZ);

    const std::string hand = side == 0 ? "left_hand" : "right_hand";
    Eigen::Vector3d p(px, py, pz);
    {
      std::lock_guard<std::mutex> lock(mutex_);
      const double scale = human_scale_.count(hand) ? human_scale_.at(hand) : 1.0;
      const auto ref = hand_reference(hand);
      if (ref) {
        p = robot_points_.at(*ref) + (p - human_points_.at(*ref)) * scale;
      } else {
        p *= scale;
      }
    }
    Eigen::Quaterniond q(json_number(j, "qw", 1.0), json_number(j, "qx", 0.0),
      json_number(j, "qy", 0.0), json_number(j, "qz", 0.0));
    q = q.norm() > 1e-9 ? q.normalized() : Eigen::Quaterniond::Identity();

    geometry_msgs::msg::PoseStamped pose;
    pose.header.stamp = now();
    pose.header.frame_id = "tracking_base_link";
    pose.pose = to_pose(p, q);
    pose_pub_[side]->publish(pose);

    sensor_msgs::msg::Joy joy;
    joy.header.stamp = pose.header.stamp;
    joy.header.frame_id = side == 0 ? "vr_controller_left" : "vr_controller_right";
    joy.axes = {static_cast<float>(json_number(j, "joystickX", 0.0)),
      static_cast<float>(json_number(j, "joystickY", 0.0)),
      static_cast<float>(json_number(j, "triggerValue", 0.0))};
    joy.buttons = {json_bool(j, "joystickClick"), json_bool(j, "buttonX"), json_bool(j, "buttonY"),
      json_bool(j, "grip")};
    joy_pub_[side]->publish(joy);

    if (teleop) {
      std_msgs::msg::Bool enable;
      enable.data = glove_mode_ ? footkey_enable_.load() : json_bool(j, "grip");
      enable_pub_[side]->publish(enable);
      std_msgs::msg::Float32 gripper;
      gripper.data = static_cast<float>(json_number(j, "triggerValue", 0.0));
      gripper_pub_[side]->publish(gripper);
    }
  }

  // Caller must hold mutex_.
  std::optional<std::string> hand_reference(const std::string & hand) const
  {
    if (body_retarget_mode_ != "per_segment" || wall_ms() - last_body_packet_ms_ > 500) {
      return std::nullopt;
    }
    if (!robot_points_.count(hand) || !human_points_.count(hand)) {
      return std::nullopt;
    }
    return hand;
  }

  // ------------------------------------------------------------------ body

  void listen_udp_body()
  {
    char buffer[16384];
    while (running_) {
      if (!wait_readable(body_socket_, 100)) {
        continue;
      }
      const auto n = ::recv(body_socket_, buffer, sizeof(buffer) - 1, 0);
      if (n <= 0 || !pose_stream_allowed()) {
        continue;
      }
      json j;
      try {
        j = json::parse(buffer, buffer + n);
      } catch (const std::exception &) {
        continue;
      }
      handle_body_message(j);
    }
  }

  void retarget_per_segment(
    const std::map<std::string, KeyPose> & human, std::map<std::string, Eigen::Vector3d> & robot)
  {
    robot.clear();
    if (!human.count("pelvis")) {
      return;
    }
    robot["pelvis"] = human.at("pelvis").p * human_scale_["pelvis"];
    for (const auto & [child, parent] : kSegmentChain) {
      if (!human.count(child) || !human.count(parent) || !robot.count(parent)) {
        continue;
      }
      const double scale = human_scale_.count(child) ? human_scale_.at(child) : 1.0;
      robot[child] = robot.at(parent) + (human.at(child).p - human.at(parent).p) * scale;
    }
  }

  void handle_body_message(const json & j)
  {
    std::map<std::string, KeyPose> human;
    for (const auto & [key, value] : j.items()) {
      if (value.is_object()) {
        human[key] = parse_key_pose(value);
      }
    }
    std::map<std::string, Eigen::Vector3d> robot;
    {
      std::lock_guard<std::mutex> lock(mutex_);
      if (body_retarget_mode_ == "per_segment") {
        retarget_per_segment(human, robot);
      } else {
        const double user_height = json_number(j, "user_height", robot_height_);
        const double s = user_height > 0.1 ? robot_height_ / user_height : 1.0;
        for (const auto & [k, v] : human) {
          robot[k] = v.p * s;
        }
      }
      human_points_.clear();
      for (const auto & [k, v] : human) {
        human_points_[k] = v.p;
      }
      robot_points_ = robot;
      last_body_packet_ms_ = wall_ms();
    }

    marvin_msgs::msg::VrBody msg;
    msg.header.stamp = now();
    msg.header.frame_id = "tracking_base_link";
    const std::array<std::pair<const char *, geometry_msgs::msg::Pose *>, 9> slots{{
      {"left_elbow", &msg.left_elbow_pose}, {"right_elbow", &msg.right_elbow_pose},
      {"torso", &msg.torso_pose}, {"head", &msg.head_pose}, {"pelvis", &msg.pelvis_pose},
      {"left_foot", &msg.left_foot_pose}, {"right_foot", &msg.right_foot_pose},
      {"left_knee", &msg.left_knee_pose}, {"right_knee", &msg.right_knee_pose}}};
    for (std::size_t i = 0; i < slots.size(); ++i) {
      const std::string key = slots[i].first;
      if (!human.count(key)) {
        continue;
      }
      const Eigen::Vector3d p = robot.count(key) ? robot.at(key) : human.at(key).p;
      *slots[i].second = to_pose(p, human.at(key).q);
      msg.available[i] = true;
    }
    body_pub_->publish(msg);
    for (int side = 0; side < 2; ++side) {
      if (msg.available[side]) {
        geometry_msgs::msg::PoseStamped elbow;
        elbow.header = msg.header;
        elbow.pose = side == 0 ? msg.left_elbow_pose : msg.right_elbow_pose;
        elbow_pub_[side]->publish(elbow);
      }
    }
    publish_body_markers(robot, msg.header);
  }

  void publish_body_markers(
    const std::map<std::string, Eigen::Vector3d> & robot, const std_msgs::msg::Header & header)
  {
    if (visual_debug_rate_hz_ <= 0.0) {
      return;
    }
    const int64_t t = wall_ms();
    if (t - last_marker_ms_ < static_cast<int64_t>(1000.0 / visual_debug_rate_hz_)) {
      return;
    }
    last_marker_ms_ = t;
    visualization_msgs::msg::MarkerArray arr;
    visualization_msgs::msg::Marker points;
    points.header = header;
    points.ns = "vr_body";
    points.id = 0;
    points.type = visualization_msgs::msg::Marker::SPHERE_LIST;
    points.scale.x = points.scale.y = points.scale.z = 0.04;
    points.color.a = 1.0;
    points.color.r = 1.0;
    points.pose.orientation.w = 1.0;
    visualization_msgs::msg::Marker lines = points;
    lines.id = 1;
    lines.type = visualization_msgs::msg::Marker::LINE_LIST;
    lines.scale.x = 0.01;
    lines.color.r = 0.2;
    lines.color.g = 0.8;
    const auto to_point = [](const Eigen::Vector3d & v) {
        geometry_msgs::msg::Point p;
        p.x = v.x();
        p.y = v.y();
        p.z = v.z();
        return p;
      };
    for (const auto & [k, v] : robot) {
      points.points.push_back(to_point(v));
    }
    for (const auto & [child, parent] : kSegmentChain) {
      if (robot.count(child) && robot.count(parent)) {
        lines.points.push_back(to_point(robot.at(parent)));
        lines.points.push_back(to_point(robot.at(child)));
      }
    }
    arr.markers = {points, lines};
    markers_pub_->publish(arr);
  }

  // -------------------------------------------------------- eef feedback

  void store_eef(int side, const geometry_msgs::msg::PoseStamped & msg)
  {
    std::lock_guard<std::mutex> lock(mutex_);
    eef_[side] = msg;
    eef_time_ms_[side] = wall_ms();
  }

  void send_eef_feedback()
  {
    std::string ip;
    std::array<std::optional<geometry_msgs::msg::PoseStamped>, 2> eef;
    double bx, by, byaw;
    {
      std::lock_guard<std::mutex> lock(mutex_);
      ip = vr_ip_;
      for (int s = 0; s < 2; ++s) {
        if (eef_[s] && wall_ms() - eef_time_ms_[s] < 500) {
          eef[s] = eef_[s];
        }
      }
      bx = base_x_;
      by = base_y_;
      byaw = base_yaw_;
    }
    if (ip.empty() || !pose_stream_allowed() || feedback_socket_ < 0) {
      return;
    }
    for (int s = 0; s < 2; ++s) {
      if (!eef[s]) {
        continue;
      }
      const auto & p = eef[s]->pose;
      const json j = {
        {"px", p.position.x}, {"py", p.position.y}, {"pz", p.position.z},
        {"qx", p.orientation.x}, {"qy", p.orientation.y}, {"qz", p.orientation.z},
        {"qw", p.orientation.w}, {"vibration", 0}, {"base_x", bx}, {"base_y", by},
        {"base_yaw", byaw}};
      const std::string payload = j.dump();
      sockaddr_in addr{};
      addr.sin_family = AF_INET;
      addr.sin_port = htons(static_cast<uint16_t>(s == 0 ? udp_feedback_port_left_ :
        udp_feedback_port_right_));
      if (::inet_pton(AF_INET, ip.c_str(), &addr.sin_addr) == 1) {
        ::sendto(feedback_socket_, payload.data(), payload.size(), 0,
          reinterpret_cast<sockaddr *>(&addr), sizeof(addr));
      }
    }
  }

  // ------------------------------------------------------------- discovery

  void send_broadcast()
  {
    if (discovery_socket_ < 0) {
      return;
    }
    const auto dot = robot_ip_.rfind('.');
    if (dot == std::string::npos) {
      return;
    }
    const std::string target = robot_ip_.substr(0, dot) + ".255";
    const std::string payload = json{
      {"name", "ApexHost"}, {"model", "Orin_agx"}, {"app_version", "251223"}}.dump();
    sockaddr_in addr{};
    addr.sin_family = AF_INET;
    addr.sin_port = htons(static_cast<uint16_t>(discovery_port_));
    if (::inet_pton(AF_INET, target.c_str(), &addr.sin_addr) == 1) {
      ::sendto(discovery_socket_, payload.data(), payload.size(), 0,
        reinterpret_cast<sockaddr *>(&addr), sizeof(addr));
    }
  }

  void listen_discovery()
  {
    char buffer[4096];
    while (running_) {
      if (!wait_readable(discovery_socket_, 200)) {
        continue;
      }
      sockaddr_in from{};
      socklen_t from_len = sizeof(from);
      const auto n = ::recvfrom(discovery_socket_, buffer, sizeof(buffer) - 1, 0,
          reinterpret_cast<sockaddr *>(&from), &from_len);
      if (n <= 0) {
        continue;
      }
      json j;
      try {
        j = json::parse(buffer, buffer + n);
      } catch (const std::exception &) {
        continue;
      }
      auto lower = [](std::string s) {
          std::transform(s.begin(), s.end(), s.begin(), ::tolower);
          return s;
        };
      const std::string name = lower(j.value("name", std::string()));
      const std::string model = lower(j.value("model", std::string()));
      if (!(name.find("headset") != std::string::npos || model.find("headset") != std::string::npos ||
        name == "apexheadset"))
      {
        continue;
      }
      char ip[INET_ADDRSTRLEN] = {0};
      ::inet_ntop(AF_INET, &from.sin_addr, ip, sizeof(ip));
      bool is_new;
      {
        std::lock_guard<std::mutex> lock(mutex_);
        is_new = !discovery_table_.count(ip);
        discovery_table_[ip] = wall_ms();
      }
      if (is_new) {
        RCLCPP_INFO(get_logger(), "[Discovery] Found VR headsets: %s (%s)", ip, name.c_str());
      }
      if (!tcp_connected_) {
        update_vr_ip(ip, "discovery");
      }
    }
  }

  void refresh_discovery_table()
  {
    std::lock_guard<std::mutex> lock(mutex_);
    const int64_t t = wall_ms();
    for (auto it = discovery_table_.begin(); it != discovery_table_.end();) {
      it = t - it->second > 10000 ? discovery_table_.erase(it) : std::next(it);
    }
  }

  // ------------------------------------------------------------------- TCP

  bool send_tcp_packet(int fd, uint8_t cmd, const std::string & body)
  {
    std::vector<uint8_t> frame;
    frame.reserve(body.size() + 15);
    frame.push_back(kSendHead);
    frame.push_back(cmd);
    const uint32_t len = static_cast<uint32_t>(body.size());
    for (int i = 0; i < 4; ++i) {
      frame.push_back(static_cast<uint8_t>((len >> (8 * i)) & 0xFF));
    }
    frame.insert(frame.end(), body.begin(), body.end());
    const uint64_t ts = static_cast<uint64_t>(wall_ms());
    for (int i = 0; i < 8; ++i) {
      frame.push_back(static_cast<uint8_t>((ts >> (8 * i)) & 0xFF));
    }
    frame.push_back(kPacketEnd);
    std::size_t sent = 0;
    while (sent < frame.size()) {
      const auto n = ::send(fd, frame.data() + sent, frame.size() - sent, MSG_NOSIGNAL);
      if (n <= 0) {
        return false;
      }
      sent += static_cast<std::size_t>(n);
    }
    return true;
  }

  bool handle_tcp_packet(int fd, uint8_t cmd, const std::string & body)
  {
    switch (cmd) {
      case kCmdConnect:
        RCLCPP_INFO(get_logger(), "[TCP] Headset connect: %s", body.c_str());
        return send_tcp_packet(fd, kCmdConnect, body);
      case kCmdHeartbeat: {
          if (body.size() == 8) {
            uint64_t bits = 0;
            for (int i = 0; i < 8; ++i) {
              bits = (bits << 8) | static_cast<uint8_t>(body[i]);
            }
            double sent_ts;
            std::memcpy(&sent_ts, &bits, sizeof(sent_ts));
            const double rtt_ms = static_cast<double>(wall_ms()) - sent_ts;
            RCLCPP_DEBUG(get_logger(), "[TCP] heartbeat rtt %.1f ms", rtt_ms);
          }
          const double now_ms = static_cast<double>(wall_ms());
          uint64_t bits;
          std::memcpy(&bits, &now_ms, sizeof(bits));
          std::string reply(8, '\0');
          for (int i = 0; i < 8; ++i) {
            reply[i] = static_cast<char>((bits >> (8 * (7 - i))) & 0xFF);
          }
          return send_tcp_packet(fd, kCmdHeartbeat, reply);
        }
      case kCmdVersion:
        RCLCPP_INFO(get_logger(), "[TCP] Headset version: %s", body.c_str());
        return true;
      default:
        return true;
    }
  }

  // Returns false when the session must be closed.
  bool consume_tcp_buffer(int fd, std::vector<uint8_t> & buf)
  {
    while (true) {
      const auto head = std::find(buf.begin(), buf.end(), kRecvHead);
      buf.erase(buf.begin(), head);
      if (buf.size() < 7) {
        return true;
      }
      const uint32_t len = buf[2] | (buf[3] << 8) | (buf[4] << 16) | (static_cast<uint32_t>(buf[5]) << 24);
      if (len > kMaxTcpBody) {
        buf.erase(buf.begin());
        continue;
      }
      const std::size_t short_end = 6 + len;
      const std::size_t long_end = 14 + len;
      std::size_t end = 0;
      if (buf.size() > long_end && buf[long_end] == kPacketEnd) {
        end = long_end;
      } else if (buf.size() > short_end && buf[short_end] == kPacketEnd) {
        end = short_end;
      } else if (buf.size() > long_end) {
        buf.erase(buf.begin());
        continue;
      } else {
        return true;
      }
      const uint8_t cmd = buf[1];
      const std::string body(buf.begin() + 6, buf.begin() + 6 + len);
      buf.erase(buf.begin(), buf.begin() + end + 1);
      if (!handle_tcp_packet(fd, cmd, body)) {
        return false;
      }
    }
  }

  void tcp_session_loop()
  {
    const int server = ::socket(AF_INET, SOCK_STREAM, 0);
    int one = 1;
    ::setsockopt(server, SOL_SOCKET, SO_REUSEADDR, &one, sizeof(one));
    sockaddr_in addr{};
    addr.sin_family = AF_INET;
    addr.sin_port = htons(static_cast<uint16_t>(tcp_port_));
    addr.sin_addr.s_addr = htonl(INADDR_ANY);
    if (::bind(server, reinterpret_cast<sockaddr *>(&addr), sizeof(addr)) < 0 ||
      ::listen(server, 1) < 0)
    {
      RCLCPP_ERROR(get_logger(), "TCP session manager failed to listen on port %d", tcp_port_);
      ::close(server);
      return;
    }
    RCLCPP_INFO(get_logger(), "TCP session manager listening on port %d", tcp_port_);
    while (running_) {
      if (!wait_readable(server, 200)) {
        continue;
      }
      sockaddr_in peer{};
      socklen_t peer_len = sizeof(peer);
      const int fd = ::accept(server, reinterpret_cast<sockaddr *>(&peer), &peer_len);
      if (fd < 0) {
        continue;
      }
      ::setsockopt(fd, IPPROTO_TCP, TCP_NODELAY, &one, sizeof(one));
      char ip[INET_ADDRSTRLEN] = {0};
      ::inet_ntop(AF_INET, &peer.sin_addr, ip, sizeof(ip));
      update_vr_ip(ip, "TCP session");
      tcp_connected_ = true;
      RCLCPP_INFO(get_logger(), "[TCP] Headset connected from %s", ip);

      std::vector<uint8_t> buf;
      auto last_rx = std::chrono::steady_clock::now();
      uint8_t chunk[4096];
      while (running_) {
        if (wait_readable(fd, 100)) {
          const auto n = ::recv(fd, chunk, sizeof(chunk), 0);
          if (n <= 0) {
            break;
          }
          buf.insert(buf.end(), chunk, chunk + n);
          last_rx = std::chrono::steady_clock::now();
          if (!consume_tcp_buffer(fd, buf)) {
            break;
          }
        }
        const double idle = std::chrono::duration<double>(std::chrono::steady_clock::now() - last_rx)
          .count();
        if (idle > tcp_heartbeat_timeout_) {
          RCLCPP_WARN(get_logger(), "[TCP] Heartbeat timeout (%.1fs)", tcp_heartbeat_timeout_);
          break;
        }
      }
      ::close(fd);
      tcp_connected_ = false;
      for (int side = 0; side < 2; ++side) {
        std_msgs::msg::Bool off;
        off.data = false;
        enable_pub_[side]->publish(off);
      }
      RCLCPP_WARN(get_logger(),
        "[TCP] Headset disconnected - JSON pose UDP suspended; RTUDP XYAB remains active");
    }
    ::close(server);
  }

  // ---------------------------------------------------------------- state

  bool glove_mode_{false};
  std::string robot_ip_;
  int tcp_port_{9010};
  double tcp_heartbeat_timeout_{3.0};
  bool enable_tcp_{true};
  int udp_port_left_{9000}, udp_port_right_{9001};
  int udp_feedback_port_left_{9002}, udp_feedback_port_right_{9003};
  int udp_port_body_{9004}, discovery_port_{8888};
  double visual_debug_rate_hz_{10.0};
  double robot_height_{1.7};
  std::string body_retarget_mode_;
  int teleop_mux_source_{1};
  std::map<std::string, double> human_scale_;

  std::mutex mutex_;
  std::string vr_ip_;
  std::map<std::string, Eigen::Vector3d> human_points_, robot_points_;
  int64_t last_body_packet_ms_{0};
  int64_t last_marker_ms_{0};
  std::array<std::optional<geometry_msgs::msg::PoseStamped>, 2> eef_;
  std::array<int64_t, 2> eef_time_ms_{0, 0};
  double base_x_{0.0}, base_y_{0.0}, base_yaw_{0.0};
  std::map<std::string, int64_t> discovery_table_;
  std::array<bool, 2> zero_target_{false, false};

  std::atomic<bool> running_{true};
  std::atomic<bool> tcp_connected_{false};
  std::atomic<bool> footkey_enable_{false};
  std::atomic<int> mux_active_source_{-1};
  std::atomic<int64_t> last_arm_packet_ms_{0};

  int arm_socket_[2]{-1, -1};
  int body_socket_{-1}, discovery_socket_{-1}, feedback_socket_{-1};
  std::unique_ptr<RtudpReceiver> rtudp_;
  std::vector<std::thread> threads_;

  rclcpp::Publisher<geometry_msgs::msg::PoseStamped>::SharedPtr pose_pub_[2], elbow_pub_[2];
  rclcpp::Publisher<std_msgs::msg::Bool>::SharedPtr enable_pub_[2], button_pub_[4], vr_connected_pub_;
  rclcpp::Publisher<std_msgs::msg::Float32>::SharedPtr gripper_pub_[2];
  rclcpp::Publisher<sensor_msgs::msg::Joy>::SharedPtr joy_pub_[2];
  rclcpp::Publisher<marvin_msgs::msg::VrBody>::SharedPtr body_pub_;
  rclcpp::Publisher<visualization_msgs::msg::MarkerArray>::SharedPtr markers_pub_;
  rclcpp::Subscription<move::msg::State>::SharedPtr base_state_sub_;
  rclcpp::Subscription<std_msgs::msg::Int32>::SharedPtr mux_sub_;
  rclcpp::Subscription<std_msgs::msg::Bool>::SharedPtr footkey_sub_;
  rclcpp::Subscription<geometry_msgs::msg::PoseStamped>::SharedPtr eef_sub_[2];
  rclcpp::TimerBase::SharedPtr poll_timer_, link_timer_, eef_timer_, vr_timer_;
};

int main(int argc, char ** argv)
{
  rclcpp::init(argc, argv);
  int code = 0;
  try {
    rclcpp::spin(std::make_shared<ControllerUdpNode>());
  } catch (const std::exception & e) {
    RCLCPP_FATAL(rclcpp::get_logger("VR_reader"), "%s", e.what());
    code = 1;
  }
  rclcpp::shutdown();
  return code;
}
