//======================================================================================================================
/*
  Kyosu - Complex Without Complexes
  Copyright: KYOSU Contributors & Maintainers
  SPDX-License-Identifier: BSL-1.0
*/
//======================================================================================================================
#pragma once
#include <kyosu/details/callable.hpp>
#include <kyosu/constants/wrapped.hpp>
//#include <kyosu/details/bessel/besselr/cb_ikr.hpp>
#include <kyosu/functions/airy_ai.hpp>
#include <kyosu/functions/airy_bi.hpp>

namespace kyosu
{
  template<typename Options> struct airy_t : eve::elementwise_callable<airy_t, Options, raw_option, pedantic_option>
  {
    template<concepts::cayley_dickson_like Z>
    KYOSU_ABI constexpr kumi::tuple<Z, Z> operator()(Z const& z) const noexcept
    {
      return KYOSU_CALL(z);
    }

    KYOSU_CALLABLE_OBJECT(airy_t, airy_);
  };

  //======================================================================================================================
  //! @defgroup kyosu_airy kyosu::airy
  //! @ingroup kyosu_agnostic
  //! @brief Airy functions \f$Ai\f$ and \f$Bi\f$, computed together.
  //! @{
  //!   @var airy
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
  //!      template<kyosu::concepts::cayley_dickson_like T> constexpr kumi::tuple<T, T> airy(T z) noexcept;
  //!   }
  //!   @endcode
  //!
  //!   **Parameters**
  //!
  //!     * `z`: value to process.
  //!
  //!   **Return value**
  //!
  //!     - For a real `z`, the pair \f$(Ai(z), Bi(z))\f$ as a kumi::tuple, computed by [eve::airy](@ref eve::airy).
  //!     - For a complex `z`, the pair \f$(Ai(z), Bi(z))\f$ as a kumi::tuple.
  //!     - For an element of dimension 4 or more, the [extension](@ref math_background) of the complex function.
  //!
  //!  @groupheader{External references}
  //!   *  [Wolfram MathWorld: Airy Functions](https://mathworld.wolfram.com/AiryFunctions.html)
  //!   *  [Wikipedia: Airy function](https://en.wikipedia.org/wiki/Airy_function)
  //!   *  [DLMF: Airy and Related Functions](https://dlmf.nist.gov/9.2)
  //!
  //!  @groupheader{Example}
  //!  @godbolt{doc/airy.cpp}
  //======================================================================================================================
  inline constexpr auto airy = eve::functor<airy_t>;
  //======================================================================================================================
  //! @}
  //======================================================================================================================
}

namespace kyosu::_
{
  template<typename Z, eve::callable_options O> constexpr auto airy_(KYOSU_DELAY(), O const&, Z z) noexcept
  {
    if constexpr (concepts::real<Z>) return eve::airy(z);
    else if constexpr (concepts::complex<Z>)
    {
      //       using u_t = eve::underlying_type_t<Z>;
      //       auto zeta = (pow(z, u_t(1.5)) * 2) / 3;
      //       auto sqzo3 = sqrt(z) / kyosu::sqrt_3(as<u_t>());
      //       auto ip = _::cb_ir(eve::third(as<u_t>()), zeta);
      //       auto im = _::cb_ir(-eve::third(as<u_t>()), zeta);
      //       return kumi::tuple{inv_pi(as<u_t>()) * sqzo3 * (im - ip), sqzo3 * (ip + im)};
      return kumi::tuple{airy_ai(z), airy_bi(z)};
    }
    else
    {
      return _::cayley_extend2(kyosu::airy, z);
    }
  }
}
