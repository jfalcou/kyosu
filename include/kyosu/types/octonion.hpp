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
  //! @defgroup kyosu_octonion_t kyosu::octonion_t
  //! @ingroup kyosu_types
  //! @brief Type alias for octonion numbers.
  //! @{
  //!   @typedef octonion_t
  //!
  //! [Octonion numbers](@ref tutorial-beyond) are implemented as Cayley-Dickson numbers of dimension 8.
  //====================================================================================================================
  template<eve::floating_value T> using octonion_t = as_cayley_dickson_n_t<8, T>;

  //====================================================================================================================
  //! @}
  //====================================================================================================================
}
