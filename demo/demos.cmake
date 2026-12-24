##======================================================================================================================
##  SPDX-FileCopyrightText: KYOSU Project Contributors
##  SPDX-License-Identifier: BSL-1.0
##======================================================================================================================

CPMAddPackage(
  NAME raylib
  GITHUB_REPOSITORY raysan5/raylib
  GIT_TAG 5.5
  OPTIONS "BUILD_EXAMPLES OFF" "BUILD_SHARED_LIBS OFF")

add_custom_target("kyosu-demos" COMMENT "[kyosu] - Building the demos")

##======================================================================================================================
## Compiler options for demos
##======================================================================================================================
add_library(kyosu_demo INTERFACE)

target_compile_features(kyosu_demo INTERFACE cxx_std_20)
target_include_directories(kyosu_demo INTERFACE ${PROJECT_SOURCE_DIR}/include)
target_link_libraries(kyosu_demo INTERFACE eve::eve raylib)

option(KYOSU_DEMO_NATIVE "Build the demos for the host architecture" ON)

if(MSVC)
  target_compile_options(kyosu_demo INTERFACE /O2)
  if(KYOSU_DEMO_NATIVE)
    target_compile_options(kyosu_demo INTERFACE /arch:AVX2)
  endif()
else()
  target_compile_options(kyosu_demo INTERFACE -O3)
  if(KYOSU_DEMO_NATIVE)
    target_compile_options(kyosu_demo INTERFACE -march=native)
  endif()
endif()

##======================================================================================================================
## Demos setup
##======================================================================================================================
copa_glob_unit(
  PATTERN "demo/*.cpp"
  RELATIVE ${PROJECT_SOURCE_DIR}
  DESTINATION demo
  INTERFACE kyosu_demo
  TARGET kyosu-demos)
