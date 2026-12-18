//======================================================================================================================
/*
  Kyosu - Complex Without Complexes
  Copyright: KYOSU Contributors & Maintainers
  SPDX-License-Identifier: BSL-1.0
*/
//======================================================================================================================
#pragma once
#include <kyosu/details/callable.hpp>
#include <kyosu/details/bessel.hpp>

namespace kyosu
{

  template<typename Options>
  struct bessel_j_t : eve::strict_elementwise_callable<bessel_j_t,
                                                       Options,
                                                       raw_option,
                                                       pedantic_option,
                                                       real_only_option,
                                                       eve::spherical_option,
                                                       eve::cylindrical_option>
  {
    template<eve::scalar_value N, concepts::cayley_dickson_like Z>
    KYOSU_ABI constexpr complexify_if_t<Options, as_cayley_dickson_like_t<_::bessel_order_t<N, Z>, Z>> operator()(
      N const& n, Z const& z) const noexcept
    {
      return KYOSU_CALL(n, z);
    }

    template<eve::scalar_value N, concepts::complex_like Z, std::size_t S>
    KYOSU_ABI constexpr as_cayley_dickson_like_t<N, Z> operator()(N const& n,
                                                                  Z const& z,
                                                                  std::span<Z, S> js) const noexcept
    {
      return KYOSU_CALL(n, z, js);
    }

    KYOSU_CALLABLE_OBJECT(bessel_j_t, bessel_j_);
  };

  //======================================================================================================================
  //! @defgroup kyosu_bessel_j kyosu::bessel_j
  //! @ingroup kyosu_agnostic
  //! @brief Cylindrical and spherical Bessel functions of the first kind.
  //! @{
  //!   @var bessel_j
  //!
  //!   @groupheader{Header file}
  //!
  //!   @code
  //!   #include <kyosu/functions.hpp>
  //!   @endcode
  //!
  //!   @groupheader{Callable Signatures}
  //!
  //!   @code
  //!   namespace kyosu
  //!   {
  //!     template<eve::scalar_value N, kyosu::concepts::cayley_dickson_like T>
  //!     constexpr auto bessel_j(N n, T z) noexcept;                                    // 1
  //!     template<eve::scalar_value N, kyosu::concepts::complex_like T, std::size_t S>
  //!     constexpr auto bessel_j(N n, T z, std::span<T, S> js) noexcept;                // 2
  //!     template<eve::scalar_value N, kyosu::concepts::cayley_dickson_like T>
  //!     constexpr auto bessel_j[spherical](N n, T z) noexcept;                         // 3
  //!     template<eve::scalar_value N, kyosu::concepts::complex_like T, std::size_t S>
  //!     constexpr auto bessel_j[spherical](N n, T z, std::span<T, S> js) noexcept;     // 4
  //!     template<eve::scalar_value N, kyosu::concepts::real T>
  //!     constexpr auto bessel_j[real_only](N n, T z) noexcept;                         // 5
  //!   }
  //!   @endcode
  //!
  //!   **Parameters**
  //!
  //!     * `n`: scalar order, integral or floating.
  //!     * `z`: value to process.
  //!     * `js`: span of `T` that receives the values at the orders between 0 and `n` that differ from `n` by an
  //!       integer.
  //!
  //!   **Return value**
  //!
  //!     1. \f$J_n(z)\f$.
  //!     2. \f$J_n(z)\f$, and the values of \f$J\f$ in `js`.
  //!     3. \f$j_n(z) = \sqrt{\pi/(2z)}\,J_{n+1/2}(z)\f$, the spherical Bessel function of the first kind.
  //!     4. \f$j_n(z)\f$, and the values of \f$j\f$ in `js`.
  //!     5. \f$J_n(z)\f$ as `eve::bessel_j` computes it, NaN where the value is complex, and
  //!        \f$j_n(z)\f$ with `spherical`.
  //!
  //!  @note
  //!    * The orders of the span are \f$s\,f, s\,(f+1), \dots, s\,(f+m) = n\f$, with \f$m = \lfloor |n| \rfloor\f$,
  //!      \f$f = |n| - m\f$, and \f$s\f$ the sign of \f$n\f$. Element \f$p\f$ of the span receives the order
  //!      \f$s\,(f+p)\f$ for \f$p\f$ up to the lesser of \f$m\f$ and the size of the span minus one, and the other
  //!      elements are left unchanged. A span of \f$m + 1\f$ elements receives every order.
  //!    * The `cylindrical` option gives the result of the call without option.
  //!    * A real `z` is computed as the complex \f$z + 0i\f$, and the result is complex.
  //!    * For an element of dimension 4 or more, the result is the [extension](@ref math_background) of the complex
  //!      function.
  //!
  //!  @groupheader{External references}
  //!   *  [Wolfram MathWorld: Bessel Function of the First Kind](https://mathworld.wolfram.com/BesselFunctionoftheFirstKind.html)
  //!   *  [Wolfram MathWorld: Spherical Bessel Function of the First Kind](https://mathworld.wolfram.com/SphericalBesselFunctionoftheFirstKind.html)
  //!   *  [Wikipedia: Bessel function](https://en.wikipedia.org/wiki/Bessel_function)
  //!   *  [DLMF: Bessel functions](https://dlmf.nist.gov/10.2)
  //!
  //!  @groupheader{Example}
  //!  @godbolt{doc/bessel_j.cpp}
  //======================================================================================================================
  inline constexpr auto bessel_j = eve::functor<bessel_j_t>;
  //======================================================================================================================
  //! @}
  //======================================================================================================================
}

namespace kyosu::_
{
  template<typename N, typename Z, eve::callable_options O>
  constexpr auto bessel_j_(KYOSU_DELAY(), O const& o, N n, Z z) noexcept
  {
    if constexpr (concepts::real<Z>)
    {
      if constexpr (!O::contains(real_only)) return kyosu::bessel_j[o](n, complex(z));
      else if constexpr (O::contains(eve::spherical)) return eve::bessel_j[eve::spherical](Z(n), z);
      else return eve::bessel_j(Z(n), z);
    }
    else if constexpr (concepts::complex<Z>)
    {
      if constexpr (eve::integral_scalar_value<N>)
      {
        if constexpr (O::contains(eve::spherical))
        {
          if (eve::is_ltz(n))
          {
            using u_t = eve::underlying_type_t<Z>;
            return _::sb_jr(u_t(n), z);
          }
          else return _::sb_jn(n, z);
        }
        else return _::cb_jn(n, z);
      }
      else if constexpr (eve::floating_scalar_value<N>)
      {
        if constexpr (O::contains(eve::spherical)) return _::sb_jr(n, z);
        else return _::cb_jr(n, z);
      }
    }
    else return _::cayley_extend_rev(kyosu::bessel_j[o], n, z);
  }

  template<typename N, typename Z, typename JS, eve::callable_options O>
  constexpr auto bessel_j_(KYOSU_DELAY(), O const&, N n, Z z, JS& js) noexcept
  {
    if constexpr (eve::integral_scalar_value<N>)
    {
      if constexpr (O::contains(eve::spherical))
      {
        if (eve::is_ltz(n))
        {
          using u_t = eve::underlying_type_t<Z>;
          return _::sb_jr(u_t(n), z, js);
        }
        else return _::sb_jn(n, z, js);
      }
      else return _::cb_jn(n, z, js);
    }
    else
    {
      if constexpr (O::contains(eve::spherical)) return _::sb_jr(n, z, js);
      else return _::cb_jr(n, z, js);
    }
  }
}
