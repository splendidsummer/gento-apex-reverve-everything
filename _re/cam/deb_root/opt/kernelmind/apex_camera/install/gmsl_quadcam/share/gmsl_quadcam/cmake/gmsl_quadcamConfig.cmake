# generated from ament/cmake/core/templates/nameConfig.cmake.in

# prevent multiple inclusion
if(_gmsl_quadcam_CONFIG_INCLUDED)
  # ensure to keep the found flag the same
  if(NOT DEFINED gmsl_quadcam_FOUND)
    # explicitly set it to FALSE, otherwise CMake will set it to TRUE
    set(gmsl_quadcam_FOUND FALSE)
  elseif(NOT gmsl_quadcam_FOUND)
    # use separate condition to avoid uninitialized variable warning
    set(gmsl_quadcam_FOUND FALSE)
  endif()
  return()
endif()
set(_gmsl_quadcam_CONFIG_INCLUDED TRUE)

# output package information
if(NOT gmsl_quadcam_FIND_QUIETLY)
  message(STATUS "Found gmsl_quadcam: 1.3.3 (${gmsl_quadcam_DIR})")
endif()

# warn when using a deprecated package
if(NOT "" STREQUAL "")
  set(_msg "Package 'gmsl_quadcam' is deprecated")
  # append custom deprecation text if available
  if(NOT "" STREQUAL "TRUE")
    set(_msg "${_msg} ()")
  endif()
  # optionally quiet the deprecation message
  if(NOT ${gmsl_quadcam_DEPRECATED_QUIET})
    message(DEPRECATION "${_msg}")
  endif()
endif()

# flag package as ament-based to distinguish it after being find_package()-ed
set(gmsl_quadcam_FOUND_AMENT_PACKAGE TRUE)

# include all config extra files
set(_extras "")
foreach(_extra ${_extras})
  include("${gmsl_quadcam_DIR}/${_extra}")
endforeach()
