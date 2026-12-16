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
  //! @defgroup kyosu_complex_t kyosu::complex_t
  //! @ingroup kyosu_types
  //! @brief Type alias for complex numbers.
  //! @{
  //!   @typedef complex_t
  //!
  //! [Complex numbers](@ref tutorial-complex) are implemented as Cayley-Dickson numbers of dimension 2.
  //====================================================================================================================
  template<eve::floating_value T> using complex_t = as_cayley_dickson_n_t<2, T>;

  //====================================================================================================================
  //! @}
  //====================================================================================================================
}
