//======================================================================================================================
/*
  SPDX-FileCopyrightText: KYOSU Project Contributors
  SPDX-License-Identifier: BSL-1.0
*/
//======================================================================================================================
#pragma once

#include <kyosu/functions/to_quaternion.hpp>
#include <kyosu/functions/abs.hpp>
#include <kyosu/functions/arg.hpp>

namespace kyosu
{
  template<typename Options>
  struct to_spherical_t : eve::callable<to_spherical_t, Options, raw_option, pedantic_option, radpi_option>
  {
    template<concepts::real V> KYOSU_ABI constexpr auto operator()(V const& v) const noexcept
    {
      auto z = eve::zero(eve::as(v));
      return kumi::tuple{eve::abs(v), eve::arg[this->options()](v), z, z};
    }

    template<concepts::cayley_dickson Q>
    requires(dimension_v<Q> <= 4)
    KYOSU_ABI constexpr auto operator()(Q q) const noexcept
    {
      if constexpr (kyosu::concepts::complex<Q>)
      {
        auto c0 = complex(real(q), imag(q));
        auto z = eve::zero(eve::as(abs(c0)));
        return kumi::tuple{abs(c0), arg[this->options()](c0), z, z};
      }
      else
      {
        auto rho = kyosu::abs(q);
        auto phi2 = eve::asin[this->options()](kpart(q) / rho);
        kpart(q) = 0;
        auto rho1 = kyosu::abs(q);
        auto phi1 = eve::asin[this->options()](jpart(q) / rho1);
        jpart(q) = 0;
        auto rho2 = kyosu::abs(q);
        auto theta = eve::asin[this->options()](ipart(q) / rho2);
        return kumi::tuple{rho, theta, phi1, phi2};
      }
    }

    KYOSU_CALLABLE_OBJECT(to_spherical_t, to_spherical_);
  };

  //================================================================================================
  //! @defgroup kyosu_to_spherical to_spherical
  //! @ingroup kyosu_quaternion
  //! @brief Callable object computing the spherical coordinates from a quaternion.
  //! @{
  //! @var to_spherical
  //!
  //!
  //!  This function is the reciprocal of from_spherical
  //!
  //! @groupheader{Header file}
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
  //!     auto to_spherical(auto q) const noexcept;
  //!   }
  //!   @endcode
  //!
  //! **Parameters**
  //!
  //!  `q`: quaternion
  //!
  //! **Return value**
  //!
  //!  a tuple containing in this order `rho`, `theta`, `ph1` `ph2`:  the components
  //!  of the spherical parametrization of \f$\mathbb{R}^4\f$ coordinates
  //!  If the `radpi` is used  `theta1`, `phi1` and  `phi2`
  //!   are expressed in \f$\pi\f$ multiples else in radian.
  //!
  //! ---
  //!
  //! #### Example
  //!
  //! @godbolt{doc/to_spherical.cpp,snippet}
  //================================================================================================
  inline constexpr auto to_spherical = eve::functor<to_spherical_t>;
  //================================================================================================
  //!  @}
  //================================================================================================
}
