Complex numbers {#tutorial-complex}
===============

A complex number is a number \f$a + bi\f$ with two real components, on the basis \f$1, i\f$
with \f$i^2 = -1\f$. In the @ref math_background "Cayley-Dickson construction" it is a pair of
reals. **KYOSU** represents it by `kyosu::complex_t<T>`, where `T` is `float` or `double`.

# Construction and printing

A complex number is built from its real and imaginary parts:

@godbolt{doc/tut_complex_basics.cpp,snippet}

These functions behave like their namesakes on `std::complex`:

- kyosu::real and kyosu::imag return the two components,
- kyosu::conj returns the conjugate,
- kyosu::abs returns the modulus,
- kyosu::arg returns the argument, in radians.

# Elementary and special functions

The arithmetic and the elementary functions apply to complex numbers, in namespace `kyosu`,
under the names of their real counterparts. About two hundred
@ref kyosu_functions "functions" range from arithmetic and transcendental functions to special functions:

- the Riemann zeta function, kyosu::zeta,
- the Legendre polynomials, kyosu::legendre,
- the elliptic integrals in Legendre's form, kyosu::ellint_fe,
- the elliptic integrals in Carlson's form:
  - kyosu::ellint_rc and kyosu::ellint_rd,
  - kyosu::ellint_rf and kyosu::ellint_rg,
  - kyosu::ellint_rj.

@godbolt{doc/tut_complex_functions.cpp,snippet}

# Real arguments

A function that has complex values on some real arguments returns a `kyosu::complex_t<double>` on
every `double`, `kyosu::sqrt(4.0)` included. `kyosu::sqrt(-1.0)` returns \f$i\f$, while
`std::sqrt(-1.0)` returns NaN. The
@ref tutorial-options "option" `kyosu::real_only` selects the real function, which returns
NaN outside the real domain:

@godbolt{doc/tut_complex_real_only.cpp,snippet}

# Comparison

Complex numbers are compared for equality and tested by the componentwise predicates. No
total order of the plane is compatible with both addition and multiplication, so the
complex numbers are not an [ordered field](https://en.wikipedia.org/wiki/Ordered_field), and
no `<` is defined.

@godbolt{doc/tut_complex_predicates.cpp,snippet}

<div class="section_buttons">

| Previous                   |                               Next |
|:---------------------------|-----------------------------------:|
| [Installation](@ref setup) | [SIMD support](@ref tutorial-simd) |

</div>
