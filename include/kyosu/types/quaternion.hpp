//======================================================================================================================
/*
  Kyosu - Complex Without Complexes
  Copyright : KYOSU Contributors & Maintainers
  SPDX-License-Identifier: BSL-1.0
*/
//======================================================================================================================
#pragma once

#include <kyosu/types/cayley_dickson.hpp>
#include <kyosu/types/traits.hpp>

namespace kyosu
{
  //====================================================================================================================
  //! @defgroup kyosu_quaternion_t kyosu::quaternion_t
  //! @ingroup kyosu_types
  //! @brief Type alias for quaternion numbers.
  //! @{
  //!   @typedef quaternion_t
  //!
  //! [Quaternion numbers](@ref tutorial-quaternion) are implemented as Cayley-Dickson numbers of dimension 4.
  //====================================================================================================================
  template<eve::floating_value T> using quaternion_t = as_cayley_dickson_n_t<4, T>;

  //====================================================================================================================
  //! @}
  //====================================================================================================================
}
