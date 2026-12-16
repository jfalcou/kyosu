//======================================================================================================================
/*
  Kyosu - Complex Without Complexes
  Copyright: KYOSU Contributors & Maintainers
  SPDX-License-Identifier: BSL-1.0
*/
//======================================================================================================================
#pragma once
#include <kyosu/details/callable.hpp>

namespace kyosu
{
  template<typename Options>
  struct airy_ai_t : eve::elementwise_callable<airy_ai_t, Options, raw_option, pedantic_option>
  {
    template<concepts::cayley_dickson_like Z> KYOSU_ABI constexpr Z operator()(Z const& z) const noexcept
    {
      return KYOSU_CALL(z);
    }

    KYOSU_CALLABLE_OBJECT(airy_ai_t, airy_ai_);
  };

  //======================================================================================================================
  //! @defgroup kyosu_airy_ai kyosu::airy_ai
  //! @ingroup kyosu_agnostic
  //! @brief Airy function \f$Ai\f$.
  //! @{
  //!   @var airy_ai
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
  //!      template<kyosu::concepts::cayley_dickson_like T> constexpr T airy_ai(T z) noexcept;
  //!   }
  //!   @endcode
  //!
  //!   **Parameters**
  //!
  //!     * `z`: value to process.
  //!
  //!   **Return value**
  //!
  //!     - For a real `z`, \f$Ai(z)\f$, computed by [eve::airy_ai](@ref eve::airy_ai).
  //!     - For a complex `z`, \f$Ai(z)\f$.
  //!     - For an element of dimension 4 or more, the [extension](@ref math_background) of the complex function.
  //!
  //!  @groupheader{External references}
  //!   *  [Wolfram MathWorld: Airy Functions](https://mathworld.wolfram.com/AiryFunctions.html)
  //!   *  [Wikipedia: Airy function](https://en.wikipedia.org/wiki/Airy_function)
  //!   *  [DLMF: Airy and Related Functions](https://dlmf.nist.gov/9.2)
  //!
  //!  @groupheader{Example}
  //!  @godbolt{doc/airy_ai.cpp}
  //======================================================================================================================
  inline constexpr auto airy_ai = eve::functor<airy_ai_t>;
  //======================================================================================================================
  //! @}
  //======================================================================================================================
}

namespace kyosu::_
{
  template<typename Z, eve::callable_options O> constexpr auto airy_ai_(KYOSU_DELAY(), O const&, Z z) noexcept
  {
    if constexpr (concepts::real<Z>) return eve::airy_ai(z);
    else if constexpr (kyosu::concepts::complex<Z>)
    {
      return _::ai(z);
    }
    else return _::cayley_extend(kyosu::airy_ai, z);
  }
}
