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
  struct bessel_i_t : eve::strict_elementwise_callable<bessel_i_t,
                                                       Options,
                                                       raw_option,
                                                       pedantic_option,
                                                       real_only_option,
                                                       eve::spherical_option,
                                                       eve::cylindrical_option,
                                                       kind_1_option,
                                                       kind_2_option>
  {
    template<eve::scalar_value N, concepts::cayley_dickson_like Z>
    KYOSU_ABI constexpr complexify_if_t<Options, as_cayley_dickson_like_t<_::bessel_order_t<N, Z>, Z>> operator()(
      N const& n, Z const& z) const noexcept
    requires(!(Options::contains(real_only) && Options::contains(kind_2)))
    {
      return KYOSU_CALL(n, z);
    }

    template<eve::scalar_value N, concepts::complex_like Z, std::size_t S>
    KYOSU_ABI constexpr as_cayley_dickson_like_t<N, Z> operator()(N const& n,
                                                                  Z const& z,
                                                                  std::span<Z, S> is) const noexcept
    {
      return KYOSU_CALL(n, z, is);
    }

    KYOSU_CALLABLE_OBJECT(bessel_i_t, bessel_i_);
  };

  //======================================================================================================================
  //! @defgroup kyosu_bessel_i kyosu::bessel_i
  //! @ingroup kyosu_agnostic
  //! @brief Cylindrical and spherical modified Bessel functions of the first kind.
  //! @{
  //!   @var bessel_i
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
  //!     constexpr auto bessel_i(N n, T z) noexcept;                                    // 1
  //!     template<eve::scalar_value N, kyosu::concepts::complex_like T, std::size_t S>
  //!     constexpr auto bessel_i(N n, T z, std::span<T, S> is) noexcept;                // 2
  //!     template<eve::scalar_value N, kyosu::concepts::cayley_dickson_like T>
  //!     constexpr auto bessel_i[spherical](N n, T z) noexcept;                         // 3
  //!     template<eve::scalar_value N, kyosu::concepts::complex_like T, std::size_t S>
  //!     constexpr auto bessel_i[spherical](N n, T z, std::span<T, S> is) noexcept;     // 4
  //!     constexpr auto bessel_i[kind_2](/*any of the above overloads*/) noexcept;      // 5
  //!     template<eve::scalar_value N, kyosu::concepts::real T>
  //!     constexpr auto bessel_i[real_only](N n, T z) noexcept;                         // 6
  //!   }
  //!   @endcode
  //!
  //!   **Parameters**
  //!
  //!     * `n`: scalar order, integral or floating.
  //!     * `z`: value to process.
  //!     * `is`: span of `T` that receives the values at the orders between 0 and `n` that differ from `n` by an
  //!       integer.
  //!
  //!   **Return value**
  //!
  //!     1. \f$I_n(z)\f$.
  //!     2. \f$I_n(z)\f$, and the values of \f$I\f$ in `is`.
  //!     3. \f$i^{(1)}_n(z) = \sqrt{\pi/(2z)}\,I_{n+1/2}(z)\f$, a modified spherical Bessel function.
  //!     4. \f$i^{(1)}_n(z)\f$, and the values of \f$i^{(1)}\f$ in `is`.
  //!     5. With `spherical`, the modified spherical Bessel function
  //!        \f$i^{(2)}_n(z) = \sqrt{\pi/(2z)}\,I_{-n-1/2}(z)\f$ in place of \f$i^{(1)}_n(z)\f$.
  //!     6. \f$I_n(z)\f$ as `eve::bessel_i` computes it, NaN where the value is complex, and
  //!        \f$i^{(1)}_n(z)\f$ with `spherical`. A call with `kind_2` does not compile.
  //!
  //!  @note
  //!    * The orders of the span are \f$s\,f, s\,(f+1), \dots, s\,(f+m) = n\f$, with \f$m = \lfloor |n| \rfloor\f$,
  //!      \f$f = |n| - m\f$, and \f$s\f$ the sign of \f$n\f$. Element \f$p\f$ of the span receives the order
  //!      \f$s\,(f+p)\f$ for \f$p\f$ up to the lesser of \f$m\f$ and the size of the span minus one, and the other
  //!      elements are left unchanged. A span of \f$m + 1\f$ elements receives every order.
  //!    * The `cylindrical` and `kind_1` options give the result of the call without option, and `kind_2`
  //!      changes the spherical functions alone.
  //!    * A real `z` is computed as the complex \f$z + 0i\f$, and the result is complex.
  //!    * For an element of dimension 4 or more, the result is the [extension](@ref math_background) of the complex
  //!      function.
  //!
  //!  @groupheader{External references}
  //!   *  [Wolfram MathWorld: Modified Bessel Function of the First Kind](https://mathworld.wolfram.com/ModifiedBesselFunctionoftheFirstKind.html)
  //!   *  [Wolfram MathWorld: Modified Spherical Bessel Function of the First Kind](https://mathworld.wolfram.com/ModifiedSphericalBesselFunctionoftheFirstKind.html)
  //!   *  [Wikipedia: Bessel function](https://en.wikipedia.org/wiki/Bessel_function)
  //!   *  [DLMF: Modified Bessel functions](https://dlmf.nist.gov/10.25)
  //!   *  [DLMF: Spherical Bessel functions](https://dlmf.nist.gov/10.47)
  //!
  //!  @groupheader{Example}
  //!  @godbolt{doc/bessel_i.cpp}
  //======================================================================================================================
  inline constexpr auto bessel_i = eve::functor<bessel_i_t>;
  //======================================================================================================================
  //! @}
  //======================================================================================================================
}

namespace kyosu::_
{
  template<typename N, typename Z, eve::callable_options O>
  constexpr auto bessel_i_(KYOSU_DELAY(), O const& o, N n, Z z) noexcept
  {
    constexpr auto Kind = O::contains(kind_2) ? 2 : 1;
    if constexpr (concepts::real<Z>)
    {
      if constexpr (!O::contains(real_only)) return kyosu::bessel_i[o](n, complex(z));
      else if constexpr (O::contains(eve::spherical)) return eve::bessel_i[eve::spherical](Z(n), z);
      else return eve::bessel_i(Z(n), z);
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
            return _::sb_ir<Kind>(u_t(n), z);
          }
          else return _::sb_in<Kind>(n, z);
        }
        else return _::cb_in(n, z);
      }
      else if constexpr (eve::floating_scalar_value<N>)
      {
        if constexpr (O::contains(eve::spherical)) return _::sb_ir<Kind>(n, z);
        else return _::cb_ir(n, z);
      }
    }
    else return _::cayley_extend_rev(kyosu::bessel_i[o], n, z);
  }

  template<typename N, typename Z, typename IS, eve::callable_options O>
  constexpr auto bessel_i_(KYOSU_DELAY(), O const&, N n, Z z, IS& is) noexcept
  {
    constexpr auto Kind = O::contains(kind_2) ? 2 : 1;
    if constexpr (eve::integral_scalar_value<N>)
    {
      if constexpr (O::contains(eve::spherical))
      {
        if (eve::is_ltz(n))
        {
          using u_t = eve::underlying_type_t<Z>;
          return _::sb_ir<Kind>(u_t(n), z, is);
        }
        else return _::sb_in<Kind>(n, z, is);
      }
      else return _::cb_in(n, z, is);
    }
    else
    {
      if constexpr (O::contains(eve::spherical)) return _::sb_ir<Kind>(n, z, is);
      else return _::cb_ir(n, z, is);
    }
  }
}
