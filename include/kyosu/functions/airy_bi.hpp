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
  struct airy_bi_t : eve::elementwise_callable<airy_bi_t, Options, raw_option, pedantic_option>
  {
    template<concepts::cayley_dickson_like Z> KYOSU_ABI constexpr Z operator()(Z const& z) const noexcept
    {
      return KYOSU_CALL(z);
    }

    KYOSU_CALLABLE_OBJECT(airy_bi_t, airy_bi_);
  };

  //======================================================================================================================
  //! @defgroup kyosu_airy_bi kyosu::airy_bi
  //! @ingroup kyosu_agnostic
  //! @brief Airy function \f$Bi\f$.
  //! @{
  //!   @var airy_bi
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
  //!      template<kyosu::concepts::cayley_dickson_like T> constexpr T airy_bi(T z) noexcept;
  //!   }
  //!   @endcode
  //!
  //!   **Parameters**
  //!
  //!     * `z`: value to process.
  //!
  //!   **Return value**
  //!
  //!     - For a real `z`, \f$Bi(z)\f$, computed by [eve::airy_bi](@ref eve::airy_bi).
  //!     - For a complex `z`, \f$Bi(z)\f$.
  //!     - For an element of dimension 4 or more, the [extension](@ref math_background) of the complex function.
  //!
  //!  @groupheader{External references}
  //!   *  [Wolfram MathWorld: Airy Functions](https://mathworld.wolfram.com/AiryFunctions.html)
  //!   *  [Wikipedia: Airy function](https://en.wikipedia.org/wiki/Airy_function)
  //!   *  [DLMF: Airy and Related Functions](https://dlmf.nist.gov/9.2)
  //!
  //!  @groupheader{Example}
  //!  @godbolt{doc/airy_bi.cpp}
  //======================================================================================================================
  inline constexpr auto airy_bi = eve::functor<airy_bi_t>;
  //======================================================================================================================
  //! @}
  //======================================================================================================================
}

namespace kyosu::_
{
  template<typename Z, eve::callable_options O> constexpr auto airy_bi_(KYOSU_DELAY(), O const&, Z z) noexcept
  {
    if constexpr (concepts::real<Z>) return eve::airy_bi(z);
    else if constexpr (kyosu::concepts::complex<Z>) return _::bi(z);
    else return _::cayley_extend(kyosu::airy_bi, z);
  }
}
