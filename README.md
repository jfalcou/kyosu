<img src="doc/logo.svg" alt="KYOSU logo: the Fano plane, three of its lines drawn dark to form a K" width="8%" align="left"/>

# KYOSU - Complex Without Complexes

[![Integration](https://github.com/jfalcou/kyosu/actions/workflows/integration.yml/badge.svg)](https://github.com/jfalcou/kyosu/actions/workflows/integration.yml)
[![Coverage](https://img.shields.io/endpoint?url=https://jfalcou.github.io/kyosu/coverage/badge.json&style=plastic&cacheSeconds=1800)](https://jfalcou.github.io/kyosu/coverage/)
[![CI](https://github.com/jfalcou/kyosu/actions/workflows/ci.yml/badge.svg?event=schedule)](https://github.com/jfalcou/kyosu/actions/workflows/ci.yml?query=event%3Aschedule)

[![Release](https://img.shields.io/github/v/release/jfalcou/kyosu?style=plastic&label=release)](https://github.com/jfalcou/kyosu/releases/latest)
[![License](https://img.shields.io/badge/license-BSL-green?style=plastic)](./LICENSE.md)
[![Discord](https://img.shields.io/discord/692734675726237696?style=plastic)](https://discord.gg/8A4Q4HkhcW)

<br clear="left"/>

**KYOSU** is a C++20 library for complex numbers, quaternions, octonions, and the real Cayley-Dickson algebras of
any dimension. It extends the real functions to all of them, the transcendentals as well as the Legendre polynomials
and the elliptic integrals, and every function accepts a scalar and a SIMD register alike. The complex numbers are the
two-dimensional case, with the same vectorization as the other algebras.

## Features

- **Algebras**: [complex numbers](https://en.wikipedia.org/wiki/Complex_number),
  [quaternions](https://en.wikipedia.org/wiki/Quaternion), [octonions](https://en.wikipedia.org/wiki/Octonion), and the
  [algebras of any dimension](https://en.wikipedia.org/wiki/Cayley%E2%80%93Dickson_construction) 2ⁿ, with components in
  IEEE `float` or `double`.
- **Functions**: each of about two hundred functions takes a real or a hypercomplex argument under the same
  name.
- **SIMD registers**: a function takes one value or a register of values, an `eve::wide` of
  [EVE](https://jfalcou.github.io/eve/).
- **Mixed dimensions**: an operation on operands of different dimensions returns a value of the largest dimension, and
  the missing components are zero.
- **Two divisions**: from the quaternions on, the product does not commute, so `/` is the right division and
  `kyosu::ldiv` the left one.
- **Units**: the constants `kyosu::i`, `kyosu::mi`, `kyosu::j`, and `kyosu::k`. The function `kyosu::muli`
  multiplies by i, and `kyosu::mulmi` by -i.
- **Parametrizations**: `kyosu::from_euler` builds a value from its Euler angles, and `kyosu::from_angle_axis` from an
  angle and an axis. Functions such as `kyosu::from_polar`, `kyosu::from_spherical`, and `kyosu::from_cylindrical` take
  its coordinates.
- **Options**: an [option](https://jfalcou.github.io/kyosu/tutorial-options.html) selects another behavior of a
  function:
  - `kyosu::raw`: faster and less accurate formulas, without the checks for infinities and NaNs.
  - `kyosu::radpi`: angles in multiples of π instead of radians.
  - `kyosu::real_only`: the real function, which returns NaN outside its domain in place of a complex result.
- **Single include**: the header `<kyosu/kyosu.hpp>` declares the whole library, and the CMake target `kyosu::kyosu`
  sets the include path, the C++20 standard, and the EVE dependency.
- **Version**: `kyosu::version` gives the major and minor version numbers, and `kyosu::codename` the release name.

## Example

The function `kyosu::sqr` squares a complex number, a quaternion, and an octonion under one name:

```cpp
#include <iostream>
#include <kyosu/kyosu.hpp>

int main()
{
  using kyosu::sqr;

  // The same name for every dimension of the argument.
  std::cout << "complex:    " << sqr(kyosu::complex_t<double>(1., 2.))            << "\n";
  std::cout << "quaternion: " << sqr(kyosu::quaternion_t<double>(1., 2., 3., 4.)) << "\n";
  std::cout << "octonion:   " << sqr(kyosu::octonion_t<double>(1., 2., 3., 4., 5., 6., 7., 8.)) << "\n";
}
```

## Installation

With [CPM.cmake](https://github.com/cpm-cmake/CPM.cmake):

```cmake
CPMAddPackage(NAME kyosu GIT_REPOSITORY "https://github.com/jfalcou/kyosu.git" GIT_TAG main)
add_executable(my_app main.cpp)
target_link_libraries(my_app PRIVATE kyosu::kyosu)
```

**KYOSU** can also be fetched by [FetchContent](https://jfalcou.github.io/kyosu/setup.html#setup-fetchcontent) or
[cloned with Git](https://jfalcou.github.io/kyosu/setup.html#setup-git-clone).

## Supported Compilers

**KYOSU** compiles as C++20 with one of these compilers:

| Compiler | Minimum version |
|---|---|
| GCC | 13 |
| Clang | 16 |
| Apple Clang | macOS 15 default |

## Documentation

The **KYOSU** documentation is online at [https://jfalcou.github.io/kyosu](https://jfalcou.github.io/kyosu).

## Building and Testing

```bash
cmake --preset gcc
cmake --build --preset gcc
ctest --preset gcc
```

`cmake --list-presets` lists the presets in `CMakePresets.json`, one per compiler and configuration.

| Option | Default | Effect |
|---|---|---|
| `KYOSU_BUILD_TEST` | `ON` in the top-level project, `OFF` in a subproject | adds the tests and the benchmarks |
| `KYOSU_USE_PCH` | `ON` | builds the tests with a precompiled header |
| `KYOSU_BUILD_DOCUMENTATION` | `OFF` | adds the target `kyosu-doxygen` |
| `KYOSU_ENABLE_SANITIZERS` | `OFF` | builds the tests with ASan and UBSan |
| `KYOSU_ENABLE_COVERAGE` | `OFF` | adds the target `kyosu-coverage-report` |
| `KYOSU_COMPILE_COST` | `OFF` | measures the peak memory and the CPU time that each test takes to compile |
| `KYOSU_BUILD_DEMOS` | `OFF` | adds the target `kyosu-demos` |
| `KYOSU_EXTERNAL_DEPENDENCIES` | `OFF` | uses the installed dependencies, and **COPACABANA** from `COPACABANA_SOURCE_DIR`, without fetching them |

## Contributing

Bug reports and feature requests are filed as [issues](https://github.com/jfalcou/kyosu/issues), and changes are
submitted as pull requests. A pull request follows the [contribution guide](CONTRIBUTING.md).

The project's [pre-commit](https://pre-commit.com/) hooks format the code before each commit, once
`cmake --build build/gcc --target kyosu-setup-hooks` installs them.

Every participant follows the [code of conduct](CODE_OF_CONDUCT.md).

## License

**KYOSU** is distributed under the [Boost Software License, Version 1.0](https://opensource.org/licenses/BSL-1.0):

```text
Boost Software License - Version 1.0 - August 17th, 2003

Copyright : KYOSU Project Contributors

Permission is hereby granted, free of charge, to any person or organization obtaining a copy of the
software and accompanying documentation covered by this license (the "Software") to use, reproduce,
display, distribute, execute, and transmit the Software, and to prepare derivative works of the
Software, and to permit third-parties to whom the Software is furnished to do so, all subject to the
following:

The copyright notices in the Software and this entire statement, including the above license grant,
this restriction and the following disclaimer, must be included in all copies of the Software, in
whole or in part, and all derivative works of the Software, unless such copies or derivative works
are solely in the form of machine-executable object code generated by a source language processor.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT
NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE, TITLE AND
NON-INFRINGEMENT. IN NO EVENT SHALL THE COPYRIGHT HOLDERS OR ANYONE DISTRIBUTING THE SOFTWARE
BE LIABLE FOR ANY DAMAGES OR OTHER LIABILITY, WHETHER IN CONTRACT, TORT OR OTHERWISE, ARISING
FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
```
