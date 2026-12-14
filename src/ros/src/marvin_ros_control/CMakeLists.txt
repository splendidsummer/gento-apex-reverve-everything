cmake_minimum_required(VERSION 3.8)
project(marvin_ros_control)

if(NOT CMAKE_CXX_STANDARD)
  set(CMAKE_CXX_STANDARD 17)
endif()
if(CMAKE_COMPILER_IS_GNUCXX OR CMAKE_CXX_COMPILER_ID MATCHES "Clang")
  add_compile_options(-Wall -Wextra)
endif()

find_package(ament_cmake REQUIRED)
find_package(rclcpp REQUIRED)
find_package(std_msgs REQUIRED)
find_package(std_srvs REQUIRED)
find_package(sensor_msgs REQUIRED)
find_package(marvin_msgs REQUIRED)

# Gento SDK 4.7.1 (gento-sdk_4.7.1_*.deb installs into /usr/local).
set(GENTO_SDK_ROOT "/usr/local" CACHE PATH "Gento SDK install prefix")
set(GENTO_SDK_INCLUDE_ROOT "${GENTO_SDK_ROOT}/include/gentosdk")
find_library(GENTO_SDK_LIBRARY NAMES GentoSDK PATHS "${GENTO_SDK_ROOT}/lib" NO_DEFAULT_PATH)
if(NOT GENTO_SDK_LIBRARY OR NOT EXISTS "${GENTO_SDK_INCLUDE_ROOT}/L1Robot/L1Robot.h")
  message(FATAL_ERROR "Gento SDK not found under GENTO_SDK_ROOT=${GENTO_SDK_ROOT}")
endif()
# L1Robot.h includes sibling headers by bare name, so every SDK subdirectory must be on the path.
file(GLOB_RECURSE _gento_headers "${GENTO_SDK_INCLUDE_ROOT}/*.h")
set(GENTO_SDK_INCLUDE_DIRS "${GENTO_SDK_INCLUDE_ROOT}")
foreach(_h ${_gento_headers})
  get_filename_component(_d "${_h}" DIRECTORY)
  list(APPEND GENTO_SDK_INCLUDE_DIRS "${_d}")
endforeach()
list(REMOVE_DUPLICATES GENTO_SDK_INCLUDE_DIRS)

add_executable(marvin_robot_node
  src/marvin_robot.cpp
  src/marvin_robot_node.cpp
)
target_include_directories(marvin_robot_node PRIVATE
  include
  ${GENTO_SDK_INCLUDE_DIRS}
)
target_compile_definitions(marvin_robot_node PRIVATE CMPL_LIN)
target_link_libraries(marvin_robot_node ${GENTO_SDK_LIBRARY})
ament_target_dependencies(marvin_robot_node
  rclcpp
  std_msgs
  std_srvs
  sensor_msgs
  marvin_msgs
)
set_target_properties(marvin_robot_node PROPERTIES
  INSTALL_RPATH "${GENTO_SDK_ROOT}/lib"
)

install(TARGETS marvin_robot_node DESTINATION lib/${PROJECT_NAME})
install(PROGRAMS scripts/robot_jog_gui.py DESTINATION lib/${PROJECT_NAME})
install(DIRECTORY config launch DESTINATION share/${PROJECT_NAME})

ament_package()
