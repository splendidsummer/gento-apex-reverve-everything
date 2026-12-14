cmake_minimum_required(VERSION 3.8)
project(dm_gripper_py)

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

add_executable(dm_motor_test src/dm_gripper_node.cpp)
target_include_directories(dm_motor_test PRIVATE include)
ament_target_dependencies(dm_motor_test rclcpp std_msgs std_srvs)

install(TARGETS dm_motor_test DESTINATION lib/${PROJECT_NAME})

if(BUILD_TESTING)
  find_package(ament_cmake_gtest REQUIRED)
  ament_add_gtest(test_dm_protocol test/test_dm_protocol.cpp)
  target_include_directories(test_dm_protocol PRIVATE include)
endif()

ament_package()
