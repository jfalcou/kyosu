Octonions and higher algebras {#tutorial-beyond}
=============================

An [octonion](https://en.wikipedia.org/wiki/Octonion) is a number with eight real components,
whose product extends the quaternion product and is no longer associative. A
[sedenion](https://en.wikipedia.org/wiki/Sedenion) has sixteen components, and the sedenion
algebra has [zero divisors](https://en.wikipedia.org/wiki/Sedenion#Zero_divisors). The
@ref math_background "Cayley-Dickson construction" gives an infinite sequence of algebras, where a
value is a pair of values of the previous algebra. **KYOSU** represents the octonions by
`kyosu::octonion_t<T>`, and the algebra of dimension `N` by
`kyosu::as_cayley_dickson_n_t<N, T>`, where `N` is a power of two.

# Octonions

The type `kyosu::octonion_t<T>` has eight components in the basis
\f$1, i, j, k, l, il, jl, kl\f$, and a value is built from them. The conjugate negates only
the seven imaginary components:

@godbolt{doc/tut_beyond_types.cpp,snippet}

# Higher algebras

The @ref kyosu_agnostic "algebra-agnostic functions", such as `kyosu::exp`, apply to values of every
dimension. The type of a value of dimension `N` is `kyosu::as_cayley_dickson_n_t<N, T>`, and `kyosu::get<I>`
reads and writes its component of index `I`. Only the algebras of dimension 8 or less have
letters for their basis elements, while a value of a larger dimension is printed with the labels \f$z_0\f$ to
\f$z_{N-1}\f$:

@godbolt{doc/tut_beyond_higher.cpp,snippet}

# Associativity

From dimension 8, \f$(ab)c\f$ and \f$a(bc)\f$ differ for some triples. On the basis elements
\f$i\f$, \f$j\f$, and \f$l\f$, the two products are opposite, \f$(ij)l = -i(jl)\f$.
`kyosu::associator` computes the [associator](https://en.wikipedia.org/wiki/Associator)
\f$(ab)c - a(bc)\f$. It is zero on the associative algebras, up to the quaternions. The
octonions are an
[alternative algebra](https://en.wikipedia.org/wiki/Alternative_algebra#The_associator), whose
associator is zero when two operands coincide or when the three lie in a quaternion
subalgebra:

@godbolt{doc/tut_beyond_associativity.cpp,snippet}

@warning An expression is evaluated with its parentheses as written and never re-associated:
moving a parenthesis can change the result.

# Elementary functions

In every dimension, an element \f$c\f$ with a nonzero pure part generates with \f$1\f$ a
subalgebra @ref math_background "isomorphic" to \f$\mathbb{C}\f$. The powers, the exponential, and
the logarithm are therefore defined on every algebra, and so are the functions built on them:

@godbolt{doc/tut_beyond_functions.cpp,snippet}

<div class="section_buttons">

| Previous                                |                                Next |
|:----------------------------------------|------------------------------------:|
| [Quaternions](@ref tutorial-quaternion) | [Rotations](@ref tutorial-rotation) |

</div>
