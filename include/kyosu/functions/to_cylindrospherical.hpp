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
  struct to_cylindrospherical_t
    : eve::callable<to_cylindrospherical_t, Options, raw_option, pedantic_option, radpi_option>
  {
    template<concepts::real V> KYOSU_ABI constexpr kumi::tuple<V, V, V, V> operator()(V const& v) const noexcept
    {
      auto z = eve::zero(eve::as(v));
      return kumi::tuple{v, z, z, z};
    }

    template<concepts::cayley_dickson Q>
    requires(dimension_v<Q> <= 4)
    KYOSU_ABI constexpr kumi::tuple<as_real_type_t<Q>, as_real_type_t<Q>, as_real_type_t<Q>, as_real_type_t<Q>>
    operator()(Q const& q) const noexcept
    {
      auto q0 = real(q);
      if constexpr (kyosu::concepts::complex<Q>)
      {
        auto z = eve::zero(eve::as(q0));
        return kumi::tuple{q0, ipart(q), z, z};
      }
      else
      {
        auto o = this->options();
        auto lon = eve::atan2[o][eve::pedantic](jpart(q), ipart(q));
        auto lat = eve::atan2[o][eve::pedantic](kpart(q) * eve::sin[o](lon), jpart(q));
        return kumi::tuple{q0, abs(pure(q)), lon, lat};
      }
    }

    KYOSU_CALLABLE_OBJECT(to_cylindrospherical_t, to_cylindrospherical_);
  };

  //================================================================================================
  //! @defgroup kyosu_to_cylindrospherical to_cylindrospherical
  //! @ingroup kyosu_quaternion
  //! @brief Callable object computing the cylindrospherical coordinates from a quaternion.
  //! @{
  //! @var to_cylindrospherical
  //!
  //!
  //!  This function is the reciprocal of `from_cylindrospherical`.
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
  //!     auto to_cylindrospherical(auto q) const noexcept;
  //!   }
  //!   @endcode
  //!
  //! **Parameters**
  //!
  //!  `q`: quaternion
  //!
  //! **Return value**
  //!
  //!   a tuple containing in this order `t`, `radius`, `longitude`, `latitude`:  the components
  //!   of the cylindrospherical parametrization of \f$\mathbb{R}^4\f$ coordinates. If `radpi` is present
  //!  `longitude` and `latitude`are expressed in \f$\pi\f$ multiples else in radian.
  //!
  //! #### Example
  //!
  //! @godbolt{doc/to_cylindrospherical.cpp,snippet}
  //================================================================================================
  inline constexpr auto to_cylindrospherical = eve::functor<to_cylindrospherical_t>;
  //================================================================================================
  //!  @}
  //================================================================================================
}
