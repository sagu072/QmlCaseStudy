# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "Debug")
  file(REMOVE_RECURSE
  "CMakeFiles\\appWorkshop_autogen.dir\\AutogenUsed.txt"
  "CMakeFiles\\appWorkshop_autogen.dir\\ParseCache.txt"
  "appWorkshop_autogen"
  )
endif()
