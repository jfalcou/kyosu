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
  //! @addtogroup kyosu_types
  //! @{
  //! @typedef octonion_t
  //! @brief Type alias for octonion numbers
  //!
  //! Octonion numbers are implemented as Cayley-dickson numbers of dimension 8.
  //====================================================================================================================
  template<eve::floating_value T> using octonion_t = as_cayley_dickson_n_t<8, T>;

  //====================================================================================================================
  //! @}
  //====================================================================================================================
}
