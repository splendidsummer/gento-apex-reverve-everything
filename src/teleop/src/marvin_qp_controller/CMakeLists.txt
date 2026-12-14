cmake_minimum_required(VERSION 3.16)
project(marvin_qp_controller LANGUAGES C CXX)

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
find_package(ament_index_cpp REQUIRED)
find_package(rclcpp REQUIRED)
find_package(std_msgs REQUIRED)
find_package(std_srvs REQUIRED)
find_package(sensor_msgs REQUIRED)
find_package(geometry_msgs REQUIRED)
find_package(nav_msgs REQUIRED)
find_package(visualization_msgs REQUIRED)
find_package(marvin_msgs REQUIRED)
find_package(pinocchio REQUIRED)
find_package(Eigen3 REQUIRED)
find_package(yaml-cpp REQUIRED)
find_package(nlohmann_json REQUIRED)

add_subdirectory(third_party/daqp/src)
add_library(daqp_static STATIC ${daqp_src})
target_include_directories(daqp_static PUBLIC third_party/daqp/include)
set_target_properties(daqp_static PROPERTIES POSITION_INDEPENDENT_CODE ON C_STANDARD 99)
target_compile_options(daqp_static PRIVATE -w)
target_link_libraries(daqp_static PUBLIC m)

add_library(qp_controller_core STATIC
  src/qp_controller_core.cpp
  src/ik_request_base_offset.cpp
  src/wrapper_kinematics_view.cpp
)
target_include_directories(qp_controller_core PUBLIC
  $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
  $<INSTALL_INTERFACE:include>
)
target_link_libraries(qp_controller_core PUBLIC
  pinocchio::pinocchio
  Eigen3::Eigen
  yaml-cpp
  nlohmann_json::nlohmann_json
  daqp_static
)
ament_target_dependencies(qp_controller_core PUBLIC ament_index_cpp marvin_msgs)

add_executable(qp_controller
  src/qp_controller_main.cpp
  src/qp_controller_ros2_wrapper.cpp
)
target_link_libraries(qp_controller qp_controller_core)
ament_target_dependencies(qp_controller
  rclcpp std_msgs std_srvs sensor_msgs geometry_msgs nav_msgs visualization_msgs marvin_msgs)

add_executable(ik_request_mux src/ik_request_mux_node.cpp)
target_include_directories(ik_request_mux PRIVATE include)
target_link_libraries(ik_request_mux nlohmann_json::nlohmann_json)
ament_target_dependencies(ik_request_mux rclcpp std_msgs marvin_msgs)

add_executable(joint_cmd_mux src/joint_cmd_mux_node.cpp)
target_include_directories(joint_cmd_mux PRIVATE include)
ament_target_dependencies(joint_cmd_mux rclcpp std_msgs sensor_msgs marvin_msgs)

add_executable(qp_core_benchmark src/qp_core_benchmark.cpp)
target_link_libraries(qp_core_benchmark qp_controller_core)

install(TARGETS qp_controller ik_request_mux joint_cmd_mux qp_core_benchmark
  DESTINATION lib/${PROJECT_NAME})
install(TARGETS qp_controller_core daqp_static ARCHIVE DESTINATION lib/${PROJECT_NAME})
install(DIRECTORY include/ DESTINATION include)
install(DIRECTORY config DESTINATION share/${PROJECT_NAME})
install(PROGRAMS scripts/rviz_ik_tester.py DESTINATION lib/${PROJECT_NAME})

ament_package()
