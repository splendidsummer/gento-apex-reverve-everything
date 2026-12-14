#include <chrono>
#include <cstdint>
#include <memory>
#include <mutex>
#include <optional>
#include <string>
#include <vector>

#include <nlohmann/json.hpp>
#include <rclcpp/rclcpp.hpp>
#include <std_msgs/msg/int32.hpp>
#include <std_msgs/msg/string.hpp>

#include "marvin_msgs/msg/ik_request.hpp"
#include "marvin_msgs/srv/int.hpp"
#include "marvin_msgs/srv/json_command.hpp"
#include "marvin_qp_controller/service_request_trace.hpp"

using namespace std::chrono_literals;
using marvin_msgs::msg::IKRequest;

class IkRequestMuxNode : public rclcpp::Node
{
public:
  IkRequestMuxNode()
  : Node("ik_request_mux")
  {
    source_names_ = declare_parameter<std::vector<std::string>>(
      "source_names", {"idle", "teleop", "vla", "replay"});
    source_topics_ = declare_parameter<std::vector<std::string>>(
      "source_topics",
      {"", "control/ik_request/vr", "control/ik_request/vla", "control/ik_request/replay"});
    const auto output_topic = declare_parameter<std::string>("output_topic", "control/ik_request");
    switch_service_ =
      declare_parameter<std::string>("switch_service", "control/ik_request_mux/select");
    const auto set_input_service =
      declare_parameter<std::string>("set_ik_input_service", "control/set_ik_input");
    int active = static_cast<int>(declare_parameter<int64_t>("active_source", 1));
    publish_disable_on_switch_ = declare_parameter<bool>("publish_disable_on_switch", true);
    publish_cached_on_switch_ = declare_parameter<bool>("publish_cached_on_switch", false);
    clear_target_cache_on_switch_ =
      declare_parameter<bool>("clear_target_cache_on_switch", true);

    if (source_topics_.size() < source_names_.size()) {
      source_topics_.resize(source_names_.size());
    }
    if (source_names_.size() < source_topics_.size()) {
      for (std::size_t i = source_names_.size(); i < source_topics_.size(); ++i) {
        source_names_.push_back("source_" + std::to_string(i));
      }
    }
    cache_.resize(source_names_.size());

    if (active < 0 || active >= static_cast<int>(source_names_.size())) {
      RCLCPP_WARN(get_logger(), "Invalid initial active_source %d, falling back to 1 (teleop)", active);
      active = source_names_.size() > 1 ? 1 : 0;
    }
    active_source_ = static_cast<std::size_t>(active);

    output_pub_ = create_publisher<IKRequest>(output_topic, 10);
    const auto latched = rclcpp::QoS(1).reliable().transient_local();
    active_pub_ = create_publisher<std_msgs::msg::Int32>("info/ik_request_mux/active_source", latched);
    selection_pub_ = create_publisher<std_msgs::msg::String>("info/ik_request_mux/selection", latched);

    for (std::size_t i = 0; i < source_topics_.size(); ++i) {
      if (source_topics_[i].empty()) {
        continue;
      }
      subs_.push_back(create_subscription<IKRequest>(
          source_topics_[i], 10,
          [this, i](IKRequest::ConstSharedPtr msg) {on_request(i, *msg);}));
    }

    auto switch_cb = [this](
      const std::shared_ptr<rmw_request_id_t> header,
      const std::shared_ptr<marvin_msgs::srv::Int::Request> req,
      std::shared_ptr<marvin_msgs::srv::Int::Response> res) {
        switch_source_callback(header, req, res, switch_service_);
      };
    switch_srv_ = create_service<marvin_msgs::srv::Int>(switch_service_, switch_cb);
    if (!set_input_service.empty() && set_input_service != switch_service_) {
      auto compat_cb = [this, set_input_service](
        const std::shared_ptr<rmw_request_id_t> header,
        const std::shared_ptr<marvin_msgs::srv::Int::Request> req,
        std::shared_ptr<marvin_msgs::srv::Int::Response> res) {
          switch_source_callback(header, req, res, set_input_service);
        };
      compat_srv_ = create_service<marvin_msgs::srv::Int>(set_input_service, compat_cb);
    }
    session_srv_ = create_service<marvin_msgs::srv::JsonCommand>(
      switch_service_.substr(0, switch_service_.rfind('/')) + "/session",
      [this](
        const std::shared_ptr<marvin_msgs::srv::JsonCommand::Request> req,
        std::shared_ptr<marvin_msgs::srv::JsonCommand::Response> res) {handle_session(req, res);});

    status_timer_ = create_wall_timer(200ms, [this]() {publish_active_source();});
    publish_active_source();

    std::string sources;
    for (std::size_t i = 0; i < source_names_.size(); ++i) {
      sources += (i ? ", " : "") + std::to_string(i) + "=" + source_names_[i] +
        (source_topics_[i].empty() ? "" : "(" + source_topics_[i] + ")");
    }
    RCLCPP_INFO(get_logger(), "ik_request_mux sources [%s], active %zu (%s), output '%s'",
      sources.c_str(), active_source_, source_names_[active_source_].c_str(), output_topic.c_str());
  }

private:
  void on_request(std::size_t index, const IKRequest & msg)
  {
    std::lock_guard<std::mutex> lock(mutex_);
    cache_[index] = msg;
    if (index == active_source_) {
      output_pub_->publish(msg);
    }
  }

  void publish_active_source()
  {
    std_msgs::msg::Int32 active;
    std_msgs::msg::String selection;
    {
      std::lock_guard<std::mutex> lock(mutex_);
      active.data = static_cast<int32_t>(active_source_);
      selection.data = nlohmann::json{
        {"source", active_source_}, {"epoch", epoch_}, {"revision", revision_}}.dump();
    }
    active_pub_->publish(active);
    selection_pub_->publish(selection);
  }

  std::string valid_range_text() const
  {
    std::string out;
    for (std::size_t i = 0; i < source_names_.size(); ++i) {
      out += (i ? ", " : "") + std::to_string(i) + "=" + source_names_[i];
    }
    return out;
  }

  // Caller must hold mutex_.
  bool switch_to_locked(std::size_t source, std::string & message)
  {
    if (source == active_source_) {
      message = "Active IK request source set to " + std::to_string(source) + " (" +
        source_names_[source] + ")";
      return true;
    }
    if (publish_disable_on_switch_) {
      IKRequest disable;
      disable.header.stamp = now();
      if (cache_[active_source_]) {
        disable.header.frame_id = cache_[active_source_]->header.frame_id;
      }
      output_pub_->publish(disable);
    }
    if (clear_target_cache_on_switch_) {
      for (auto & c : cache_) {
        c.reset();
      }
    }
    active_source_ = source;
    ++revision_;
    if (publish_cached_on_switch_ && cache_[source]) {
      output_pub_->publish(*cache_[source]);
    }
    message = "Active IK request source set to " + std::to_string(source) + " (" +
      source_names_[source] + ")";
    return true;
  }

  void switch_source_callback(
    const std::shared_ptr<rmw_request_id_t> & header,
    const std::shared_ptr<marvin_msgs::srv::Int::Request> & req,
    const std::shared_ptr<marvin_msgs::srv::Int::Response> & res,
    const std::string & service)
  {
    std::size_t old_source;
    bool ok = false;
    {
      std::lock_guard<std::mutex> lock(mutex_);
      old_source = active_source_;
      const int64_t data = req->data;
      const int normalized = (data >= 0 && data < static_cast<int64_t>(source_names_.size())) ?
        static_cast<int>(data) : -1;
      RCLCPP_INFO(get_logger(),
        "[control_trace] event=ik_switch_request service=%s %s data=%lld normalized_source=%d "
        "old_source=%zu(%s)",
        service.c_str(), marvin_qp_controller::service_request_identity(header).c_str(),
        static_cast<long long>(data), normalized, old_source, source_names_[old_source].c_str());
      if (normalized < 0) {
        res->success = false;
        res->error_code = 1;
        res->message = "Invalid source. Valid range is 0.." +
          std::to_string(source_names_.size() - 1) + " (" + valid_range_text() +
          "). Active source remains " + std::to_string(active_source_) + " (" +
          source_names_[active_source_] + ")";
      } else {
        ok = switch_to_locked(static_cast<std::size_t>(normalized), res->message);
        res->success = ok;
        res->error_code = ok ? 0 : 1;
      }
    }
    publish_active_source();
    if (ok) {
      RCLCPP_INFO(get_logger(), "%s", res->message.c_str());
    } else {
      RCLCPP_WARN(get_logger(), "%s", res->message.c_str());
    }
  }

  void handle_session(
    const std::shared_ptr<marvin_msgs::srv::JsonCommand::Request> & req,
    const std::shared_ptr<marvin_msgs::srv::JsonCommand::Response> & res)
  {
    nlohmann::json cmd;
    try {
      cmd = nlohmann::json::parse(req->command_json);
    } catch (const std::exception &) {
      res->success = false;
      res->message = "Invalid session owner or source";
      return;
    }
    const std::string op = cmd.value("op", std::string());
    const std::string owner = cmd.value("owner", std::string());
    const int64_t source = cmd.value("source", int64_t{-1});
    if (owner.empty() || source < 0 || source >= static_cast<int64_t>(source_names_.size())) {
      res->success = false;
      res->message = "Invalid session owner or source";
      return;
    }
    {
      std::lock_guard<std::mutex> lock(mutex_);
      if (op == "acquire") {
        const int64_t deadline_ns = cmd.value("deadline_ns", int64_t{0});
        const int64_t now_ns = std::chrono::duration_cast<std::chrono::nanoseconds>(
          std::chrono::system_clock::now().time_since_epoch()).count();
        if (deadline_ns <= now_ns || (!session_owner_.empty() && session_owner_ != owner)) {
          res->success = false;
          res->message = "Expired request or input source session already owned";
          return;
        }
        cache_[static_cast<std::size_t>(source)].reset();
        std::string message;
        if (!switch_to_locked(static_cast<std::size_t>(source), message)) {
          res->success = false;
          res->message = message;
          return;
        }
        session_owner_ = owner;
        ++epoch_;
        res->success = true;
        res->message = message;
      } else if (op == "release") {
        if (session_owner_ != owner) {
          res->success = false;
          res->message = "Session superseded; current selection preserved";
          return;
        }
        session_owner_.clear();
        res->success = true;
        res->message = "Session released";
      } else {
        res->success = false;
        res->message = "Unknown session operation";
        return;
      }
      res->result_json = nlohmann::json{
        {"epoch", epoch_}, {"revision", revision_}, {"source", active_source_}}.dump();
    }
    publish_active_source();
  }

  std::vector<std::string> source_names_;
  std::vector<std::string> source_topics_;
  std::string switch_service_;
  bool publish_disable_on_switch_{true};
  bool publish_cached_on_switch_{false};
  bool clear_target_cache_on_switch_{true};

  std::mutex mutex_;
  std::size_t active_source_{1};
  std::vector<std::optional<IKRequest>> cache_;
  std::string session_owner_;
  uint64_t epoch_{0};
  uint64_t revision_{0};

  rclcpp::Publisher<IKRequest>::SharedPtr output_pub_;
  rclcpp::Publisher<std_msgs::msg::Int32>::SharedPtr active_pub_;
  rclcpp::Publisher<std_msgs::msg::String>::SharedPtr selection_pub_;
  std::vector<rclcpp::Subscription<IKRequest>::SharedPtr> subs_;
  rclcpp::Service<marvin_msgs::srv::Int>::SharedPtr switch_srv_;
  rclcpp::Service<marvin_msgs::srv::Int>::SharedPtr compat_srv_;
  rclcpp::Service<marvin_msgs::srv::JsonCommand>::SharedPtr session_srv_;
  rclcpp::TimerBase::SharedPtr status_timer_;
};

int main(int argc, char ** argv)
{
  rclcpp::init(argc, argv);
  rclcpp::spin(std::make_shared<IkRequestMuxNode>());
  rclcpp::shutdown();
  return 0;
}
