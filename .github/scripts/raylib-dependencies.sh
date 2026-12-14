#!/usr/bin/env bash
##======================================================================================================================
##  Kyosu - Complex Without Complexes
##  Copyright : KYOSU Project Contributors
##  SPDX-License-Identifier: BSL-1.0
##======================================================================================================================
## Sourced by the rows of demos.yml: raylib builds against the X11 and OpenGL headers, which the compilers image lacks.
apt-get update
apt-get install -y --no-install-recommends \
        libgl-dev libx11-dev libxcursor-dev libxi-dev libxinerama-dev libxrandr-dev
