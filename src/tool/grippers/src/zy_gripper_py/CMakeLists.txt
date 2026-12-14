cmake_minimum_required(VERSION 3.8)
project(zy_gripper_py)

if(NOT CMAKE_CXX_STANDARD)
  set(CMAKE_CXX_STANDARD 17)
endif()
if(CMAKE_COMPILER_IS_GNUCXX OR CMAKE_CXX_COMPILER_ID MATCHES "Clang")
  add_compile_options(-Wall -Wextra -Wpedantic)
endif()

find_package(ament_cmake REQUIRED)
find_package(rclcpp REQUIRED)
find_package(std_msgs REQUIRED)
find_package(std_srvs REQUIRED)

add_executable(zy_gripper_node src/zy_gripper_node.cpp)
target_include_directories(zy_gripper_node PRIVATE include)
ament_target_dependencies(zy_gripper_node rclcpp std_msgs std_srvs)

install(TARGETS zy_gripper_node DESTINATION lib/${PROJECT_NAME})

if(BUILD_TESTING)
  find_package(ament_cmake_gtest REQUIRED)
  ament_add_gtest(test_zy_protocol test/test_zy_protocol.cpp)
  target_include_directories(test_zy_protocol PRIVATE include)
endif()

ament_package()
