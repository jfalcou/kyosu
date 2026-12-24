Installation {#setup}
============

# Prerequisites

- C++ standard: C++20.
- Compilers, in these versions or later:
  - GCC 13
  - Clang 16
  - Apple Clang, on macOS 15
- CMake 3.24 or later.
- Ninja, which `-G Ninja` selects as the CMake generator.
- [EVE](https://jfalcou.github.io/eve/), for the SIMD types and the real functions.

The **KYOSU** headers include the EVE headers. When it is configured, the **KYOSU** CMake project fetches EVE and the
[**COPACABANA**](https://github.com/jfalcou/copacabana) CMake functions. With the option
[`KYOSU_EXTERNAL_DEPENDENCIES`](@ref testing-options), it takes them from the environment instead.

# Installation

The CMake target to link is `kyosu::kyosu`, which sets the include path, enables C++20, and links `eve::eve`. The
library is header-only, so a project that uses it has no build step for it.

## CPM {#setup-cpm}

With [CPM.cmake](https://github.com/cpm-cmake/CPM.cmake) included in the project:

```cmake
CPMAddPackage(NAME kyosu GIT_REPOSITORY "https://github.com/jfalcou/kyosu.git" GIT_TAG main)
add_executable(my_app main.cpp)
target_link_libraries(my_app PRIVATE kyosu::kyosu)
```

## FetchContent {#setup-fetchcontent}

FetchContent declares the library and makes its target available:

```cmake
include(FetchContent)
FetchContent_Declare(kyosu GIT_REPOSITORY "https://github.com/jfalcou/kyosu.git" GIT_TAG main)
FetchContent_MakeAvailable(kyosu)
add_executable(my_app main.cpp)
target_link_libraries(my_app PRIVATE kyosu::kyosu)
```

## Git clone {#setup-git-clone}

The library installs under a prefix the user chooses:

```bash
git clone https://github.com/jfalcou/kyosu.git
cmake -S kyosu -B kyosu/build -G Ninja -DKYOSU_BUILD_TEST=OFF
cmake --install kyosu/build --prefix <prefix>
```

The command installs EVE under the same prefix. A project configured with `-DCMAKE_PREFIX_PATH=<prefix>` finds both
libraries with:

```cmake
find_package(kyosu CONFIG REQUIRED)
add_executable(my_app main.cpp)
target_link_libraries(my_app PRIVATE kyosu::kyosu)
```

Without CMake, `<prefix>/include` goes on the compiler's include path.

# First program {#setup-first}

The header `<kyosu/kyosu.hpp>` declares every type and every function of the library. The program prints the modulus,
the logarithm, and the square root of a few values:

@godbolt{doc/quick_start.cpp,snippet}

<div class="section_buttons">

|                                           Next |
|-----------------------------------------------:|
| [Complex numbers](@ref tutorial-complex)       |

</div>
