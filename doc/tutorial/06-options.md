Options {#tutorial-options}
=======

Some functions have several behaviors:

- `kyosu::sqrt` may return \f$i\f$ or NaN on \f$-1\f$,
- `kyosu::to_euler` may return its angles in radians or in multiples of \f$\pi\f$,
- `kyosu::log` may evaluate with full accuracy, or by a faster and less precise formula,
- `kyosu::rotate_vec` normalizes its quaternion by default, and the normalization is redundant for a
  unit quaternion.

A separate function for each behavior would multiply the API names, so **KYOSU** reuses the EVE
[option](https://jfalcou.github.io/eve/design_rationale.html#rationale-decorator) mechanism:

@godbolt{doc/tut_opt_call.cpp,snippet}

An option modifies the semantics of a function, and is passed in square brackets after the function
name. `kyosu::sqrt[kyosu::real_only]` is a new
[callable](https://en.cppreference.com/w/cpp/named_req/Callable), which is then applied to the
arguments. Options compose, as in `kyosu::to_euler[kyosu::extrinsic][kyosu::radpi]`.

# raw

By default a function is accurate over its whole domain and handles the edges of that domain.
`kyosu::raw` selects the fastest formula instead, with two effects:

- less accuracy on ordinary input,
- no handling of the edges.

Below, `kyosu::log` and `kyosu::log[kyosu::raw]` are applied to an ordinary value and to the
origin:

@godbolt{doc/tut_opt_raw.cpp,snippet}

With the option, the imaginary part loses accuracy on \f$3 + 4i\f$, and turns into a NaN at the
origin.

# radpi

By default, angles are in radians. A right angle is then \f$\pi/2\f$, which is
[irrational](https://en.wikipedia.org/wiki/Proof_that_%CF%80_is_irrational). No floating-point
number represents it exactly, so `pi/2` already has a rounding error. With
`kyosu::radpi`, a function takes and returns angles as multiples of \f$\pi\f$, with two effects:

- `0.5` stands for \f$\pi/2\f$ exactly,
- the result has no rounding error of \f$\pi\f$.

Below, `kyosu::sin` is applied to a half turn and to a million half turns, in radians and with
the option:

@godbolt{doc/tut_opt_radpi.cpp,snippet}

The sine of both angles is zero. In radians, the result is the rounding error of the angle
propagated through the sine, and it grows with the angle.

# real_only

By default, a real argument outside the real domain of a function gives a complex result.
`kyosu::real_only` selects the real function instead, with two effects:

- the result is a real,
- an argument outside the real domain gives NaN.

Below, `kyosu::acosh` and `kyosu::asin` are applied to arguments outside their real domains,
with and without the option:

@godbolt{doc/tut_opt_real_only.cpp,snippet}

# assume_unitary

By default, `kyosu::from_angle_axis` and `kyosu::rotate_vec` normalize their argument, since a
unit quaternion represents a rotation. `kyosu::assume_unitary` skips that normalization on an argument
known to be of unit length, with two effects:

- `kyosu::from_angle_axis` uses its axis as given,
- `kyosu::rotate_vec` does not divide by the squared modulus of its quaternion.

On a unit quaternion, `kyosu::rotate_vec` returns the same vector with and without the option:

@godbolt{doc/tut_opt_assume_unitary.cpp,snippet}

@warning The unit length of the argument is not checked: on an argument of another length, the
result is wrong.

<div class="section_buttons">

| Previous                            |
|:------------------------------------|
| [Rotations](@ref tutorial-rotation) |

</div>
