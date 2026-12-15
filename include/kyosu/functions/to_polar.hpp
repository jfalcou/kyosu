//======================================================================================================================
/*
  Kyosu - Complex Without Complexes
  Copyright: KYOSU Contributors & Maintainers
  SPDX-License-Identifier: BSL-1.0
*/
//======================================================================================================================
#pragma once
#include <kyosu/details/callable.hpp>
#include <kyosu/functions/abs.hpp>
#include <kyosu/functions/parts.hpp>
#include <kyosu/functions/pure.hpp>
#include <kyosu/functions/signnz.hpp>
#include <kyosu/functions/arg.hpp>

namespace kyosu
{
  template<typename Options>
  struct to_polar_t : eve::callable<to_polar_t, Options, raw_option, pedantic_option, radpi_option>
  {
    template<concepts::cayley_dickson Z>
    KYOSU_ABI constexpr kumi::tuple<as_real_type_t<Z>, as_real_type_t<Z>, Z> operator()(Z const& z) const noexcept
    requires(dimension_v<Z> > 2)
    {
      return KYOSU_CALL(z);
    }

    template<concepts::complex Z>
    KYOSU_ABI constexpr kumi::tuple<as_real_type_t<Z>, as_real_type_t<Z>> operator()(Z const& z) const noexcept
    {
      return KYOSU_CALL(z);
    }

    template<concepts::real V> KYOSU_ABI constexpr kumi::tuple<V, V> operator()(V v) const noexcept
    {
      return (*this)(complex(v));
    }

    template<concepts::real V, concepts::real W>
    KYOSU_ABI constexpr kumi::tuple<eve::common_value_t<V, W>, eve::common_value_t<V, W>> operator()(V v,
                                                                                                     W w) const noexcept
    {
      using t_t = eve::common_value_t<V, W>;
      return (*this)(complex(t_t(v), t_t(w)));
    }

    KYOSU_CALLABLE_OBJECT(to_polar_t, to_polar_);
  };

  //======================================================================================================================
  //! @defgroup kyosu_to_polar kyosu::to_polar
  //! @ingroup kyosu_agnostic
  //! @brief returns modulus and argument of the input.
  //! @{
  //!   @var to_polar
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
  //!      // Regular Calls
  //!      template<kyosu::concepts::cayley_dickson T>                             constexpr auto to_polar(T z)      noexcept; //1
  //!      template<kyosu::concepts::real T>                                       constexpr auto to_polar(T z)      noexcept; //2
  //!      template<kyosu::concepts::real T, kyosu::concepts::real U>              constexpr auto to_polar(T t, U u) noexcept; //3
  //!
  //!      // Semantic Modifier
  //!      template<typename T>                       constexpr auto to_polar[radpi](/*any previous overload*/)      noexcept; //4
  //!   }
  //!   @endcode
  //!
  //!   **Parameters**
  //!
  //!     * `z`: Value to put in polar coordinates.
  //!
  //!   **Return value**
  //!
  //!     1. Returns  The kumi tuple `{rho, theta}`. for real and complex and `{rho, theta, I}` for other cayley-dickson
  //!        where `rho` is the modulus of `z` and `theta` its argument, computed by kyosu::abs and kyosu::arg.
  //!        `I` is a pure unit, whose square is -1: the unit vector of the pure part of `z`, times the sign of the
  //!        `ipart` of `z`, its component on `i`. A positive zero counts as 1 and a negative zero as -1. If the pure
  //!        part of `z` is zero, `I` is `i` times that sign.
  //!     2. The result of `to_polar(complex(z))`.
  //!     3. The result of `to_polar(complex(t, u))`.
  //!     4. If the `radpi` option is used the `theta` is given in \f$\pi\f$ multiples (rather than radians).
  //!
  //!  @groupheader{Example}
  //!
  //!  @godbolt{doc/to_polar.cpp}
  //======================================================================================================================
  inline constexpr auto to_polar = eve::functor<to_polar_t>;
  //======================================================================================================================
  //! @}
  //======================================================================================================================
}

namespace kyosu
{
  namespace _
  {
    template<typename C, eve::callable_options O> constexpr auto to_polar_(KYOSU_DELAY(), O const& o, C c) noexcept
    {
      if constexpr (kyosu::concepts::complex<C>) return kumi::tuple{kyosu::abs(c), kyosu::arg[o](c)};
      else return kumi::tuple{kyosu::abs(c), kyosu::arg[o](c), eve::signnz(ipart(c)) * kyosu::signnz(pure(c))};
    }
  }
  inline constexpr auto to_polarpi = to_polar[radpi];
}
