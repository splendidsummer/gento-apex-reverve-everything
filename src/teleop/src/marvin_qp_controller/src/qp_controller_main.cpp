#include <exception>

#include <rclcpp/rclcpp.hpp>

#include "marvin_qp_controller/qp_controller_ros2_wrapper.hpp"

int main(int argc, char ** argv)
{
  rclcpp::init(argc, argv);
  int code = 0;
  try {
    rclcpp::spin(marvin_qp_controller::make_qp_controller_node(rclcpp::NodeOptions()));
  } catch (const std::exception & e) {
    RCLCPP_FATAL(rclcpp::get_logger("qp_controller"), "%s", e.what());
    code = 1;
  }
  rclcpp::shutdown();
  return code;
}
