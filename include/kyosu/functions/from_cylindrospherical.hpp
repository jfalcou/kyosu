//======================================================================================================================
/*
  SPDX-FileCopyrightText: KYOSU Project Contributors
  SPDX-License-Identifier: BSL-1.0
*/
//======================================================================================================================
#pragma once

#include <kyosu/functions/to_quaternion.hpp>

namespace kyosu
{
  template<typename Options>
  struct from_cylindrospherical_t
    : eve::callable<from_cylindrospherical_t, Options, raw_option, pedantic_option, radpi_option>
  {
    template<concepts::real U, concepts::real V, concepts::real W, concepts::real T>
    KYOSU_ABI constexpr quaternion_t<eve::common_value_t<V, U, W, T>> operator()(V const& t,
                                                                                 U const& radius,
                                                                                 W const& longitude,
                                                                                 T const& latitude) const noexcept
    {
      auto [slat, clat] = eve::sincos[this->options()](latitude);
      auto [slon, clon] = eve::sincos[this->options()](longitude);
      auto f = radius * clat;
      return kyosu::quaternion(t, f * clon, f * slon, radius * slat);
    }

    KYOSU_CALLABLE_OBJECT(from_cylindrospherical_t, from_cylindrospherical_);
  };

  //================================================================================================
  //! @defgroup kyosu_from_cylindrospherical from_cylindrospherical
  //! @ingroup kyosu_quaternion
  //! @brief Callable object computing a quaternion from its cylindrospherical representation.
  //! @{
  //! @var from_cylindrospherical
  //!
  //!
  //!  cylindrospherical is specific to quaternions. It is often interesting to consider
  //!  \f$\mathbb{H}\f$ as the cartesian product of \f$\mathbb{R}\f$ by \f$\mathbb{R}^3\f$
  //!  (the quaternionic multiplication has then a special form, as given here).
  //!  This function therefore builds a quaternion from this representation, with the \f$\mathbb{R}^3\f$ component given
  //!  in usual \f$\mathbb{R}^3\f$ spherical coordinates.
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
  //!     auto from_cylindrospherical(auto t, auto radius, auto longitude, auto latitude) const        noexcept;
  //!     auto from_cylindrospherical[radpi](auto t, auto radius, auto longitude, auto latitude) const noexcept;
  //!   }
  //!   @endcode
  //!
  //! **Parameters**
  //!
  //!  * `t`, `radius`:  the moduli
  //!  * `longitude`, `latitude`: angles. If `radpi` is present
  //!     they are assumed expressed in \f$\pi\f$ multiples else in radian.
  //!
  //! **Return value**
  //!
  //! the quaternion value
  //!
  //! ---
  //!
  //! #### Example
  //!
  //! @godbolt{doc/from_cylindrospherical.cpp,snippet}
  //================================================================================================
  inline constexpr auto from_cylindrospherical = eve::functor<from_cylindrospherical_t>;
  //======================================================================================================================
  //! @}
  //======================================================================================================================
}
