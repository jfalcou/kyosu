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
  struct to_cylindrical_t : eve::callable<to_cylindrical_t, Options, raw_option, pedantic_option, radpi_option>
  {
    template<concepts::real V> KYOSU_ABI constexpr kumi::tuple<V, V, V, V> operator()(V const& v) const noexcept
    {
      auto z = eve::zero(eve::as(v));
      return kumi::tuple{eve::abs(v), eve::arg(v), z, z};
    }

    template<concepts::cayley_dickson Q>
    requires(dimension_v<Q> <= 4)
    KYOSU_ABI constexpr kumi::tuple<as_real_type_t<Q>, as_real_type_t<Q>, as_real_type_t<Q>, as_real_type_t<Q>>
    operator()(Q const& q) const noexcept
    {
      auto c0 = complex(real(q), imag(q));
      if constexpr (kyosu::concepts::complex<Q>)
      {
        auto z = eve::zero(eve::as(abs(c0)));
        return kumi::tuple{abs(c0), arg(c0), z, z};
      }
      else
      {
        return kumi::tuple{abs(c0), arg[this->options()](c0), jpart(q), kpart(q)};
      }
    }

    KYOSU_CALLABLE_OBJECT(to_cylindrical_t, to_cylindrical_);
  };

  //================================================================================================
  //! @defgroup kyosu_to_cylindrical to_cylindrical
  //! @ingroup kyosu_quaternion
  //! @brief Callable object computing the cylindrical coordinates to a quaternion.
  //! @{
  //! @var to_cylindrical
  //!
  //!
  //!  This function is the reciprocal of `from_cylindrical`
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
  //!     auto to_cylindrical(auto q) const        noexcept;
  //!     auto to_cylindrical[radpi](auto q) const noexcept;
  //!   }
  //!   @endcode
  //!
  //! **Parameters**
  //!
  //!  `q`: quaternion
  //!
  //! **Return value**
  //!
  //!   a tuple containing in this order `rho1`, `theta1`, `h1`, `h2`:  the components
  //!   of the cylindrical parametrization of \f$\mathbb{R}^4\f$ coordinates. If `radpi` is present
  //!   `theta1` is expressed in \f$\pi\f$ multiples else in radian.
  //!
  //!  @groupheader{Example}
  //!
  //! @godbolt{doc/to_cylindrical.cpp,snippet}
  //================================================================================================
  inline constexpr auto to_cylindrical = eve::functor<to_cylindrical_t>;
  //================================================================================================
  //!  @}
  //================================================================================================
}
