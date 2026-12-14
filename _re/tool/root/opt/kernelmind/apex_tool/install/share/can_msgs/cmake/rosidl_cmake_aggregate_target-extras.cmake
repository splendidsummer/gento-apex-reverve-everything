# generated from rosidl_cmake/cmake/rosidl_cmake_aggregate_target-extras.cmake.in

# Create a convenience aggregate target can_msgs::can_msgs
# that links all generated interface targets, so downstream packages can use
# a single modern CMake target name instead of ${can_msgs_TARGETS}.
if(can_msgs_TARGETS AND NOT TARGET can_msgs::can_msgs)
  add_library(can_msgs::can_msgs INTERFACE IMPORTED)
  set_target_properties(can_msgs::can_msgs PROPERTIES
    INTERFACE_LINK_LIBRARIES "${can_msgs_TARGETS}")
endif()
