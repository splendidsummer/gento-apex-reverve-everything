# generated from rosidl_cmake/cmake/rosidl_cmake_aggregate_target-extras.cmake.in

# Create a convenience aggregate target wujihand_msgs::wujihand_msgs
# that links all generated interface targets, so downstream packages can use
# a single modern CMake target name instead of ${wujihand_msgs_TARGETS}.
if(wujihand_msgs_TARGETS AND NOT TARGET wujihand_msgs::wujihand_msgs)
  add_library(wujihand_msgs::wujihand_msgs INTERFACE IMPORTED)
  set_target_properties(wujihand_msgs::wujihand_msgs PROPERTIES
    INTERFACE_LINK_LIBRARIES "${wujihand_msgs_TARGETS}")
endif()
