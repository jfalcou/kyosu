SIMD support {#tutorial-simd}
============

**KYOSU** is built on [EVE](https://github.com/jfalcou/eve), and every function accepts an
`eve::wide` where it accepts a scalar. An `eve::wide<T>` is a SIMD register of `T`, whose
operators apply to every lane as they apply to a scalar. `kyosu/kyosu.hpp` also includes EVE, so
`eve::wide` and the EVE constants need no header of their own.

@note SIMD registers, masks, algorithms, and architectures are described in the
[EVE documentation](https://jfalcou.github.io/eve/) and in its
[tutorials](https://jfalcou.github.io/eve/intro-01.html).

# Registers of reals

`eve::wide<double>` contains as many `double` values as a register of the target machine:

- two on x86-64 with SSE2,
- four with AVX,
- eight with AVX-512.

This default width is selected at compile time for the target. A second argument names another
width: `eve::wide<double, 4>` is a register of four `double` values.

A register is built from a function, called once per lane with the lane index and the width. Below, a
[lambda](https://en.cppreference.com/w/cpp/language/lambda) returns \f$-1 + k\f$ for lane \f$k\f$ and ignores the width:

@godbolt{doc/tut_simd_wide.cpp,snippet}

`eve::wide<double>::size()` is the number of lanes in the register.

The square root of a
register of reals is a register of complex numbers, since a lane may be negative. With
`kyosu::real_only`, the result is a register of reals.

# Registers of complex numbers

`eve::wide<kyosu::complex_t<double>>` is a register of complex numbers. `kyosu::complex` builds it from two registers of
reals, and the functions are applied to all its lanes. The scalar source and the SIMD source differ only in the
component type. The preferred form is `auto z = kyosu::complex(re, im);`, which deduces the register type from the
components. Below, the type of `z` is written out:

@godbolt{doc/tut_simd_complex.cpp,snippet}

# Generic code

A [function template](https://en.cppreference.com/w/cpp/language/function_template) accepts
scalars and registers with the same body:

@godbolt{doc/tut_simd_generic.cpp,snippet}

`energy` returns a `double` when given a complex number, and an `eve::wide<double>` when given
a register of complex numbers. The template is instantiated once for each argument type, and no
code is written per width.

<div class="section_buttons">

| Previous                                 |                                    Next |
|:-----------------------------------------|----------------------------------------:|
| [Complex numbers](@ref tutorial-complex) | [Quaternions](@ref tutorial-quaternion) |

</div>
