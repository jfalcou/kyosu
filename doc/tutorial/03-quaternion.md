Quaternions {#tutorial-quaternion}
===========

A quaternion is a number with four real components, and the quaternion product extends the complex
product. A quaternion is written \f$a + bi + cj + dk\f$ in the basis \f$1, i, j, k\f$, with
\f$i^2 = j^2 = k^2 = ijk = -1\f$. In the @ref math_background "Cayley-Dickson construction" it
is a pair of complex numbers. **KYOSU** represents it by `kyosu::quaternion_t<T>`.

# Construction and functions

A quaternion is built from its four components:

@godbolt{doc/tut_quat_basics.cpp,snippet}

kyosu::rec returns the inverse, the conjugate divided by the squared modulus. Arithmetic,
equality, and the componentwise predicates also apply to quaternions. Most functions on complex
numbers also accept a quaternion, under the same name.

# Constants

A constant is called with the type of its value, wrapped as `as<T>()`:
`kyosu::i(kyosu::as<q_t>())` is \f$i\f$ as a `q_t`, and `eve::pi(eve::as<double>())` is
\f$\pi\f$ as a `double`. `eve::as(0.0)` deduces the same type from a value.

# Noncommutativity

The product depends on the
[order of its operands](https://en.wikipedia.org/wiki/Quaternion#Multiplication_of_basis_elements):
\f$ij = k\f$ while \f$ji = -k\f$.

@godbolt{doc/tut_quat_noncommutative.cpp,snippet}

The products \f$ab\f$ and \f$ba\f$ have the same real part, while their pure parts differ in
general.

# Divisions

Since the product does not commute, \f$ab^{-1}\f$ and \f$b^{-1}a\f$ differ in general, and both divisions
exist:

- `a / b` is \f$ab^{-1}\f$, the solution of \f$xb = a\f$,
- `kyosu::ldiv(b, a)` is \f$b^{-1}a\f$, the solution of \f$bx = a\f$.

@godbolt{doc/tut_quat_division.cpp,snippet}

The two quotients differ. The product `(a / b) * b` gives back \f$a\f$, which is also the value of
`b * kyosu::ldiv(b, a)`.

# Mixed operands

A complex number is a quaternion whose last two components are zero, while a real is a quaternion
whose three imaginary parts are zero. The result of an operation on operands of
different dimensions has the largest dimension. The components that the smaller operand lacks are
taken as zero:

@godbolt{doc/tut_quat_mixing.cpp,snippet}

The sum and the product of a complex number and a quaternion are quaternions, and so is the
product of a real and a quaternion.

<div class="section_buttons">

| Previous                           |                                                  Next |
|:-----------------------------------|------------------------------------------------------:|
| [SIMD support](@ref tutorial-simd) | [Octonions and higher algebras](@ref tutorial-beyond) |

</div>
