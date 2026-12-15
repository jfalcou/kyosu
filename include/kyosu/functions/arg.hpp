//======================================================================================================================
/*
  Kyosu - Complex Without Complexes
  Copyright: KYOSU Contributors & Maintainers
  SPDX-License-Identifier: BSL-1.0
*/
//======================================================================================================================
#pragma once

#include <kyosu/details/callable.hpp>
#include <kyosu/functions/pure.hpp>

namespace kyosu
{
  template<typename Options> struct arg_t : eve::elementwise_callable<arg_t, Options, radpi_option>
  {
    template<concepts::cayley_dickson_like Z> KYOSU_ABI constexpr as_real_type_t<Z> operator()(Z v) const noexcept
    {
      return KYOSU_CALL(v);
    }

    KYOSU_CALLABLE_OBJECT(arg_t, arg_);
  };

  //======================================================================================================================
  //! @defgroup kyosu_arg kyosu::arg
  //! @ingroup kyosu_agnostic
  //! @brief argument.
  //! @{
  //!   @var arg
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
  //!     // Regular Call
  //!     template<kyosu::concepts::cayley_dickson_like T> constexpr as_real_type_t<T> arg(T z)       noexcept;
  //!
  //!     // Semantic Modifiers
  //!     template<kyosu::concepts::cayley_dickson_like T> constexpr as_real_type_t<T> arg[radpi](T z) noexcept;
  //!     template<kyosu::concepts::cayley_dickson_like T> constexpr as_real_type_t<T> arg[rad](T z)   noexcept;
  //!   }
  //!   @endcode
  //!
  //!   **Parameters**
  //!
  //!     * `z`: Value to process.
  //!
  //!   **Return value**
  //!
  //!     - For floating  value input, returns \f$0\f$ for \f$+0\f$ and a positive `z`, and \f$\pi\f$ for \f$-0\f$ and
  //!       a negative `z`.
  //!     - For complex  value input, returns elementwise the argument of the complex number i.e.
  //!      `eve::atan2[pedantic](imag(z),real(z))`.
  //!     - For general cayley_dickson,  returns \f$\mathrm{atan2}(s|\underline{z}|, z_0)\f$ where
  //!       \f$z_0\f$ is the real part of \f$z\f$, \f$\underline{z}\f$ the `pure` part of \f$z\f$, and \f$s\f$ the
  //!       sign of the `ipart` of \f$z\f$, its component on \f$i\f$, \f$+1\f$ for \f$+0\f$ and \f$-1\f$ for \f$-0\f$.
  //!      - The radpi option provides a result in \f$\pi\f$ multiples.
  //!
  //!  @groupheader{External references}
  //!   *  [Wolfram MathWorld: Argument](https://functions.wolfram.com/ComplexComponents/Arg/02/)
  //!   *  [Wikipedia: Argument](https://en.wikipedia.org/wiki/Argument_(complex_analysis))
  //!
  //!  @groupheader{Example}
  //!
  //!  @godbolt{doc/arg.cpp}
  //======================================================================================================================
  inline constexpr auto arg = eve::functor<arg_t>;
  //======================================================================================================================
  //! @}
  //======================================================================================================================
}

namespace kyosu
{
  namespace _
  {
    template<typename Z, eve::callable_options O> constexpr auto arg_(KYOSU_DELAY(), O const& o, Z v) noexcept
    {
      if constexpr (concepts::real<Z>)
      {
        return eve::arg[o](v);
      }
      else
      {
        if constexpr (concepts::complex<Z>) return eve::atan2[o][eve::pedantic](imag(v), real(v));
        else return eve::atan2[o][eve::pedantic](eve::signnz(imag(v)) * abs(pure(v)), real(v));
      }
    }
  }

  inline constexpr auto argpi = arg[radpi];

}
