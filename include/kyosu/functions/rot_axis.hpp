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
  template<typename Options> struct rot_axis_t : eve::callable<rot_axis_t, Options, raw_option, pedantic_option>
  {

    template<concepts::cayley_dickson Z>
    requires(dimension_v<Z> <= 4)
    KYOSU_ABI constexpr auto operator()(Z const& q) const noexcept
    {
      using e_t = as_real_type_t<Z>;
      auto invn = eve::rec(kyosu::abs(kyosu::pure(q)));
      invn = eve::if_else(eve::is_nan(invn), eve::zero, invn);
      std::array<e_t, 3> v{kyosu::ipart(q) * invn, kyosu::jpart(q) * invn, kyosu::kpart(q) * invn};
      return v;
    }

    KYOSU_CALLABLE_OBJECT(rot_axis_t, rot_axis_);
  };

  //================================================================================================
  //! @defgroup kyosu_rot_axis rot_axis
  //! @ingroup kyosu_quaternion
  //! @brief Callable object computing the normalized axis of rotation defined by a quaternion.
  //! @{
  //! @var rot_axis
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
  //!     auto rot_axis(auto q) const noexcept;
  //!   }
  //!   @endcode
  //!
  //! **Parameters**
  //!
  //!  `q`: quaternion, complex or floating.
  //!
  //! **Return value**
  //!
  //!  a span containing the three coordinates of the axis
  //!  if the quaternion is zero {1, 0, 0} is returned
  //!
  //! ---
  //!
  //! #### Example
  //!
  //! @godbolt{doc/rot_axis.cpp,snippet}
  //================================================================================================
  inline constexpr auto rot_axis = eve::functor<rot_axis_t>;
  //================================================================================================
  //!  @}
  //================================================================================================
}
