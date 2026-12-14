#pragma once

#include <memory>

#include <rclcpp/node.hpp>
#include <rclcpp/node_options.hpp>

namespace marvin_qp_controller
{

std::shared_ptr<rclcpp::Node> make_qp_controller_node(const rclcpp::NodeOptions & options);

}  // namespace marvin_qp_controller
