cmake_minimum_required(VERSION 3.16)
project(marvin_teleop LANGUAGES CXX)

if(NOT CMAKE_CXX_STANDARD)
  set(CMAKE_CXX_STANDARD 17)
endif()
if(NOT CMAKE_BUILD_TYPE)
  set(CMAKE_BUILD_TYPE Release)
endif()
if(CMAKE_CXX_COMPILER_ID MATCHES "GNU|Clang")
  add_compile_options(-Wall -Wextra -Wno-unused-parameter)
endif()

find_package(ament_cmake REQUIRED)
find_package(ament_cmake_python REQUIRED)
find_package(ament_index_cpp REQUIRED)
find_package(rclcpp REQUIRED)
find_package(std_msgs REQUIRED)
find_package(geometry_msgs REQUIRED)
find_package(sensor_msgs REQUIRED)
find_package(visualization_msgs REQUIRED)
find_package(marvin_msgs REQUIRED)
find_package(move REQUIRED)
find_package(pinocchio REQUIRED)
find_package(Eigen3 REQUIRED)
find_package(nlohmann_json REQUIRED)
find_package(Threads REQUIRED)

add_executable(controller_udp
  src/controller_udp_node.cpp
  src/rtudp_receiver.cpp
)
target_include_directories(controller_udp PRIVATE include)
target_link_libraries(controller_udp Eigen3::Eigen nlohmann_json::nlohmann_json Threads::Threads)
ament_target_dependencies(controller_udp
  rclcpp std_msgs geometry_msgs sensor_msgs visualization_msgs marvin_msgs move)

add_executable(teleop_manager_v2 src/IK_node.cpp)
target_include_directories(teleop_manager_v2 PRIVATE include)
target_link_libraries(teleop_manager_v2 pinocchio::pinocchio Eigen3::Eigen)
ament_target_dependencies(teleop_manager_v2
  rclcpp ament_index_cpp std_msgs geometry_msgs visualization_msgs marvin_msgs)

install(TARGETS controller_udp teleop_manager_v2 DESTINATION lib/${PROJECT_NAME})
install(DIRECTORY include/ DESTINATION include)
install(DIRECTORY launch config DESTINATION share/${PROJECT_NAME})
install(PROGRAMS
  scripts/6dof_maker.py
  scripts/footpad_reader.py
  scripts/hardware_sim.py
  scripts/IK_viewer.py
  scripts/set_human_scale_user.py
  scripts/teleop_udp_mock.py
  DESTINATION lib/${PROJECT_NAME})
ament_python_install_package(${PROJECT_NAME})

ament_package()
