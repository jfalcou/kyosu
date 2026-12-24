//======================================================================================================================
/*
  SPDX-FileCopyrightText: KYOSU Project Contributors
  SPDX-License-Identifier: BSL-1.0
*/
//======================================================================================================================
//! [snippet]
#include <eve/wide.hpp>
#include <iostream>
#include <kyosu/kyosu.hpp>

int main()
{

  using wide_ft = eve::wide<float, 4>;
  wide_ft ref1 = {3.0f, 2.0f, 1.0f, 0.5f};
  wide_ft imf1 = {2.0f, -1.0, -5.0, 0.0};
  wide_ft ref2 = {0.0, 1.0, 2.0, 3.0};
  auto zc = kyosu::complex_t<wide_ft>(ref1, imf1);

  std::cout << "---- simd" << std::endl
            << "<- zc                     = " << zc << std::endl
            << "<- ref2                   = " << ref2 << std::endl
            << "-> atanh(zc)              = " << kyosu::atanh(zc) << std::endl
            << "-> atanh(ref2)            = " << kyosu::atanh(ref2) << std::endl
            << "-> atanh[real_only](ref2) = " << kyosu::atanh[kyosu::real_only](ref2)
            << std::endl;

  return 0;
}
//! [snippet]
