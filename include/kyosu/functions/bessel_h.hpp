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
  struct bessel_h_t : eve::strict_elementwise_callable<bessel_h_t,
                                                       Options,
                                                       raw_option,
                                                       pedantic_option,
                                                       eve::spherical_option,
                                                       eve::cylindrical_option,
                                                       kind_1_option,
                                                       kind_2_option>
  {
    template<eve::scalar_value N, concepts::cayley_dickson_like Z>
    KYOSU_ABI constexpr complexify_t<as_cayley_dickson_like_t<_::bessel_order_t<N, Z>, Z>> operator()(
      N const& n, Z const& z) const noexcept
    {
      return KYOSU_CALL(n, z);
    }

    template<eve::scalar_value N, concepts::complex_like Z, std::size_t S>
    KYOSU_ABI constexpr as_cayley_dickson_like_t<N, Z> operator()(N const& n,
                                                                  Z const& z,
                                                                  std::span<Z, S> hs) const noexcept
    {
      return KYOSU_CALL(n, z, hs);
    }

    KYOSU_CALLABLE_OBJECT(bessel_h_t, bessel_h_);
  };

  //======================================================================================================================
  //! @defgroup kyosu_bessel_h kyosu::bessel_h
  //! @ingroup kyosu_agnostic
  //! @brief Cylindrical and spherical Hankel functions.
  //! @{
  //!   @var bessel_h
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
  //!     constexpr auto bessel_h(N n, T z) noexcept;                                    // 1
  //!     template<eve::scalar_value N, kyosu::concepts::complex_like T, std::size_t S>
  //!     constexpr auto bessel_h(N n, T z, std::span<T, S> hs) noexcept;                // 2
  //!     template<eve::scalar_value N, kyosu::concepts::cayley_dickson_like T>
  //!     constexpr auto bessel_h[spherical](N n, T z) noexcept;                         // 3
  //!     template<eve::scalar_value N, kyosu::concepts::complex_like T, std::size_t S>
  //!     constexpr auto bessel_h[spherical](N n, T z, std::span<T, S> hs) noexcept;     // 4
  //!     constexpr auto bessel_h[kind_2](/*any of the above overloads*/) noexcept;      // 5
  //!   }
  //!   @endcode
  //!
  //!   **Parameters**
  //!
  //!     * `n`: scalar order, integral or floating.
  //!     * `z`: value to process.
  //!     * `hs`: span of `T` that receives the values at the orders between 0 and `n` that differ from `n` by an
  //!       integer.
  //!
  //!   **Return value**
  //!
  //!     1. \f$H^{(1)}_n(z) = J_n(z) + iY_n(z)\f$, the Hankel function of the first kind.
  //!     2. \f$H^{(1)}_n(z)\f$, and the values of \f$H^{(1)}\f$ in `hs`.
  //!     3. \f$h^{(1)}_n(z) = j_n(z) + iy_n(z)\f$, the spherical Hankel function of the first kind.
  //!     4. \f$h^{(1)}_n(z)\f$, and the values of \f$h^{(1)}\f$ in `hs`.
  //!     5. \f$H^{(2)}_n(z) = J_n(z) - iY_n(z)\f$, the Hankel function of the second kind, or
  //!        \f$h^{(2)}_n(z) = j_n(z) - iy_n(z)\f$ with `spherical`.
  //!
  //!  @note
  //!    * The orders of the span are \f$s\,f, s\,(f+1), \dots, s\,(f+m) = n\f$, with \f$m = \lfloor |n| \rfloor\f$,
  //!      \f$f = |n| - m\f$, and \f$s\f$ the sign of \f$n\f$. Element \f$p\f$ of the span receives the order
  //!      \f$s\,(f+p)\f$ for \f$p\f$ up to the lesser of \f$m\f$ and the size of the span minus one, and the other
  //!      elements are left unchanged. A span of \f$m + 1\f$ elements receives every order.
  //!    * The `cylindrical` and `kind_1` options give the result of the call without option.
  //!    * A real `z` is computed as the complex \f$z + 0i\f$, and the result is complex.
  //!    * For an element of dimension 4 or more, \f$J\f$ and \f$Y\f$ are the [extensions](@ref math_background) of
  //!      the complex functions, and \f$i\f$ is the unit `kyosu::i`, applied on the left.
  //!
  //!  @groupheader{External references}
  //!   *  [Wolfram MathWorld: Hankel Function](https://mathworld.wolfram.com/HankelFunction.html)
  //!   *  [Wolfram MathWorld: Spherical Hankel Function of the First Kind](https://mathworld.wolfram.com/SphericalHankelFunctionoftheFirstKind.html)
  //!   *  [Wikipedia: Bessel function](https://en.wikipedia.org/wiki/Bessel_function)
  //!   *  [DLMF: Bessel functions](https://dlmf.nist.gov/10.2)
  //!
  //!  @groupheader{Example}
  //!  @godbolt{doc/bessel_h.cpp}
  //======================================================================================================================
  inline constexpr auto bessel_h = eve::functor<bessel_h_t>;
  //======================================================================================================================
  //! @}
  //======================================================================================================================
}

namespace kyosu::_
{
  template<typename N, typename Z, eve::callable_options O>
  constexpr auto bessel_h_(KYOSU_DELAY(), O const& o, N n, Z z) noexcept
  {
    constexpr int Kind = O::contains(kind_2) ? 2 : 1;
    if constexpr (concepts::real<Z>) return kyosu::bessel_h[o](n, complex(z));
    else if constexpr (concepts::complex<Z>)
    {
      if constexpr (eve::integral_scalar_value<N>)
      {
        if constexpr (O::contains(eve::spherical))
        {
          if (eve::is_ltz(n))
          {
            using u_t = eve::underlying_type_t<Z>;
            return _::sb_hr<Kind>(u_t(n), z);
          }
          else return _::sb_hn<Kind>(n, z);
        }
        else return _::cb_hn<Kind>(n, z);
      }
      else if constexpr (eve::floating_scalar_value<N>)
      {
        if constexpr (O::contains(eve::spherical)) return _::sb_hr<Kind>(n, z);
        else return _::cb_hr<Kind>(n, z);
      }
    }
    else
    {
      auto oj = o.drop(kind_1, kind_2);
      auto jz = kyosu::bessel_j[oj](n, z);
      auto iy = kyosu::muli(kyosu::bessel_y[oj](n, z));
      if constexpr (O::contains(kind_2)) return jz - iy;
      else return jz + iy;
    }
  }

  template<typename N, typename Z, typename HS, eve::callable_options O>
  constexpr auto bessel_h_(KYOSU_DELAY(), O const&, N n, Z z, HS& hs) noexcept
  {
    constexpr int Kind = O::contains(kind_2) ? 2 : 1;
    if constexpr (eve::integral_scalar_value<N>)
    {
      if constexpr (O::contains(eve::spherical))
      {
        if (eve::is_ltz(n))
        {
          using u_t = eve::underlying_type_t<Z>;
          return _::sb_hr(u_t(n), z, hs);
        }
        else return _::sb_hn<Kind>(n, z, hs);
      }
      else return _::cb_hn<Kind>(n, z, hs);
    }
    else
    {
      if constexpr (O::contains(eve::spherical)) return _::sb_hr<Kind>(n, z, hs);
      else return _::cb_hr<Kind>(n, z, hs);
    }
  }
}
