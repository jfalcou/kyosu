//======================================================================================================================
/*
  SPDX-FileCopyrightText: KYOSU Project Contributors
  SPDX-License-Identifier: BSL-1.0
*/
//======================================================================================================================
//! @mainpage Introduction
//!
//! **KYOSU** is a C++20 library for complex numbers, quaternions, octonions, and the Cayley-Dickson algebras over
//! \f$\mathbb{R}\f$ of any dimension. It extends the real functions to all of them, the transcendentals as well as the
//! Legendre polynomials and the elliptic integrals, and every function accepts a scalar and a SIMD register alike. The
//! complex numbers are the two-dimensional case, with the same vectorization as the other algebras.
//!
//! # Features
//!
//! - **Algebras**: [complex numbers](https://en.wikipedia.org/wiki/Complex_number),
//!   [quaternions](https://en.wikipedia.org/wiki/Quaternion), [octonions](https://en.wikipedia.org/wiki/Octonion), and
//!   the [algebras of any dimension](https://en.wikipedia.org/wiki/Cayley%E2%80%93Dickson_construction) \f$2^n\f$, with
//!   components in IEEE `float` or `double`.
//! - **Functions**: each of about two hundred functions takes a real or a hypercomplex argument under the same name.
//! - **SIMD registers**: a function takes one value or a register of values, an `eve::wide` of
//!   [EVE](https://jfalcou.github.io/eve/).
//! - **Mixed dimensions**: an operation on operands of different dimensions returns a value of the largest dimension,
//!   and the missing components are zero.
//! - **Two divisions**: from the quaternions on, the product does not commute, so `/` is the right division and
//!   kyosu::ldiv the left one.
//! - **Units**: the constants kyosu::i, kyosu::mi, kyosu::j, and kyosu::k. The function kyosu::muli multiplies
//!   by \f$i\f$, and kyosu::mulmi by \f$-i\f$.
//! - **Parametrizations**: kyosu::from_euler builds a value from its Euler angles, and kyosu::from_angle_axis from an
//!   angle and an axis. Functions such as kyosu::from_polar, kyosu::from_spherical, and kyosu::from_cylindrical take
//!   its coordinates.
//! - **Options**: an [option](@ref tutorial-options) selects another behavior of a function:
//!   - kyosu::raw: faster and less accurate formulas, without the checks for infinities and NaNs.
//!   - kyosu::radpi: angles in multiples of \f$\pi\f$ instead of radians.
//!   - kyosu::real_only: the real function, which returns NaN outside its domain in place of a complex result.
//! - **Single include**: the header `<kyosu/kyosu.hpp>` declares the whole library, and the CMake target `kyosu::kyosu`
//!   sets the include path, the C++20 standard, and the EVE dependency.
//! - **Version**: kyosu::version gives the major and minor version numbers, and kyosu::codename the release
//!   name.
//!
//! # Example
//!
//! The function `kyosu::sqr` squares a complex number, a quaternion, and an octonion under one name:
//!
//! @godbolt{doc/one_call.cpp,snippet}
//!
//! # Installation
//!
//! With [CPM.cmake](https://github.com/cpm-cmake/CPM.cmake):
//!
//! @code{.cmake}
//! CPMAddPackage(NAME kyosu GIT_REPOSITORY "https://github.com/jfalcou/kyosu.git" GIT_TAG main)
//! add_executable(my_app main.cpp)
//! target_link_libraries(my_app PRIVATE kyosu::kyosu)
//! @endcode
//!
//! **KYOSU** can also be fetched by @ref setup-fetchcontent "FetchContent" or @ref setup-git-clone "cloned with Git".
//!
//! # Supported Compilers
//!
//! **KYOSU** compiles as C++20 with one of these compilers:
//!
//! | Compiler | Minimum version |
//! |---|---|
//! | GCC | 13 |
//! | Clang | 16 |
//! | Apple Clang | macOS 15 default |
//!
//! # Documentation
//!
//! Every **KYOSU** entity is in the namespace @ref kyosu.
//!
//! # Building and Testing
//!
//! @code{.sh}
//! cmake --preset gcc
//! cmake --build --preset gcc
//! ctest --preset gcc
//! @endcode
//!
//! The build takes @ref testing-options "CMake options", such as `KYOSU_ENABLE_SANITIZERS`.
//!
//! # Contributing
//!
//! Bug reports and feature requests are filed as [issues](https://github.com/jfalcou/kyosu/issues).
//! Changes are submitted as pull requests, under the rules of the [contribution guide](@ref contributing).
//!
//! # License
//!
//! **KYOSU** is distributed under the [Boost Software License,
//! Version 1.0](https://opensource.org/licenses/BSL-1.0):
//!
//! ```text
//! Boost Software License - Version 1.0 - August 17th, 2003
//!
//! Copyright : KYOSU Project Contributors
//!
//! Permission is hereby granted, free of charge, to any person or organization obtaining a copy of
//! the software and accompanying documentation covered by this license (the "Software") to use,
//! reproduce, display, distribute, execute, and transmit the Software, and to prepare derivative
//! works of the Software, and to permit third-parties to whom the Software is furnished to do so,
//! all subject to the following:
//!
//! The copyright notices in the Software and this entire statement, including the above license
//! grant, this restriction and the following disclaimer, must be included in all copies of the
//! Software, in whole or in part, and all derivative works of the Software, unless such copies or
//! derivative works are solely in the form of machine-executable object code generated by a source
//! language processor.
//!
//! THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING
//! BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE, TITLE
//! AND NON-INFRINGEMENT. IN NO EVENT SHALL THE COPYRIGHT HOLDERS OR ANYONE DISTRIBUTING THE
//! SOFTWARE BE LIABLE FOR ANY DAMAGES OR OTHER LIABILITY, WHETHER IN CONTRACT, TORT OR OTHERWISE,
//! ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
//! SOFTWARE.
//! ```
