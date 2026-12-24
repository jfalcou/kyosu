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
  struct rot_angle_t : eve::elementwise_callable<rot_angle_t, Options, raw_option, pedantic_option, radpi_option>
  {

    template<concepts::cayley_dickson Z>
    requires(dimension_v<Z> <= 4)
    KYOSU_ABI constexpr auto operator()(Z const& q) const noexcept
    {
      return 2 * eve::atan2[this->options()][eve::pedantic](kyosu::abs(kyosu::pure(q)), kyosu::real(q));
    }

    KYOSU_CALLABLE_OBJECT(rot_angle_t, rot_angle_);
  };

  //================================================================================================
  //! @defgroup kyosu_rot_angle rot_angle
  //! @ingroup kyosu_quaternion
  //! @brief Callable object computing the normalized angle of rotation defined by a quaternion.
  //! @{
  //! @var rot_angle
  //!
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
  //!     auto rot_angle(auto q) const        noexcept;
  //!     auto rot_angle[radpi](auto q) const noexcept;
  //!   }
  //!   @endcode
  //!
  //! **Parameters**
  //!
  //!  `q`: quaternion, complex or floating
  //!
  //! **Return value**
  //!
  //!  the rotation angle. This is two times the `arg` of the quaternion.
  //!  If the `radpi` option is used  the angles are returned in
  //!  \f$\pi\f$ multiples else in radian.
  //!
  //!
  //! #### Example
  //!
  //! @godbolt{doc/rot_angle.cpp,snippet}
  //================================================================================================
  inline constexpr auto rot_angle = eve::functor<rot_angle_t>;
  //================================================================================================
  //!  @}
  //================================================================================================
}
