cmake_minimum_required(VERSION 3.8)
project(gento_sdk_stub CXX)

# Real SDK headers, e.g. extracted with:
#   dpkg-deb -x gento-sdk_4.7.1_arm64_ubuntu22.04.deb /tmp/gento && \
#   cmake -DGENTO_SDK_HEADERS=/tmp/gento/usr/local/include/gentosdk ...
set(GENTO_SDK_HEADERS "" CACHE PATH "Path to the real include/gentosdk directory")
if(NOT EXISTS "${GENTO_SDK_HEADERS}/L1Robot/L1Robot.h")
  message(FATAL_ERROR "Set GENTO_SDK_HEADERS to the gentosdk include directory")
endif()

file(GLOB_RECURSE _headers "${GENTO_SDK_HEADERS}/*.h")
set(_dirs "${GENTO_SDK_HEADERS}")
foreach(_h ${_headers})
  get_filename_component(_d "${_h}" DIRECTORY)
  list(APPEND _dirs "${_d}")
endforeach()
list(REMOVE_DUPLICATES _dirs)

add_library(GentoSDK SHARED gento_sdk_stub.cpp)
set_target_properties(GentoSDK PROPERTIES CXX_STANDARD 17)
target_include_directories(GentoSDK PRIVATE ${_dirs})
target_compile_definitions(GentoSDK PRIVATE CMPL_LIN)

install(TARGETS GentoSDK LIBRARY DESTINATION lib)
install(DIRECTORY "${GENTO_SDK_HEADERS}/" DESTINATION include/gentosdk)
