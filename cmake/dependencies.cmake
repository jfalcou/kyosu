##======================================================================================================================
##  SPDX-FileCopyrightText: KYOSU Project Contributors
##  SPDX-License-Identifier: BSL-1.0
##======================================================================================================================

##======================================================================================================================
## Take the dependencies from the environment, without CPM
##======================================================================================================================
option(KYOSU_EXTERNAL_DEPENDENCIES "Take dependencies from the environment instead of fetching them" OFF)

##======================================================================================================================
## Retrieve a package declared below, from the environment or by CPM
##======================================================================================================================
macro(kyosu_get_package name)
  if(KYOSU_EXTERNAL_DEPENDENCIES)
    find_package(${name} CONFIG REQUIRED)
  else()
    CPMGetPackage(${name})
  endif()
endmacro()

if(KYOSU_EXTERNAL_DEPENDENCIES)
  if(NOT COPACABANA_SOURCE_DIR)
    message(FATAL_ERROR "[${PROJECT_NAME}] - dependencies from the environment need COPACABANA_SOURCE_DIR")
  endif()
  kyosu_get_package(EVE)
  return()
endif()

include(${CMAKE_CURRENT_LIST_DIR}/CPM.cmake)

##======================================================================================================================
## Retrieve dependencies
##======================================================================================================================
CPMAddPackage(
  NAME COPACABANA
  GITHUB_REPOSITORY jfalcou/copacabana
  VERSION 10.1.0
  GIT_TAG 9acb05ea633c36b39b88de72060347bbd5126dbc)

CPMDeclarePackage(
  TTS
  NAME TTS
  GITHUB_REPOSITORY jfalcou/tts
  GIT_TAG 645752df6fd28004b91e47bd621a307571155498
  SYSTEM YES
  OPTIONS "TTS_BUILD_TEST OFF" "TTS_BUILD_DOCUMENTATION OFF" "TTS_QUIET ON")

CPMDeclarePackage(
  EVE
  NAME EVE
  GITHUB_REPOSITORY jfalcou/eve
  GIT_TAG b92d37a752c3358d7671deb00d0309b8d0d82dee
  SYSTEM YES
  OPTIONS "EVE_BUILD_TEST OFF" "EVE_BUILD_BENCHMARKS OFF" "EVE_BUILD_DOCUMENTATION OFF")

kyosu_get_package(EVE)
