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
  auto zc = kyosu::complex_t<wide_ft>(ref1, imf1);
  std::cout << "---- simd" << std::endl
            << "<- zc          = " << zc << std::endl
            << "<- ref1        = " << ref1 << std::endl
            << "-> zeta(zc)    = " << kyosu::zeta(zc) << std::endl
            << "-> zeta(ref1)  = " << kyosu::zeta(ref1) << std::endl
            << "-> ζ(ref1)       " << kyosu::ζ(ref1) << std::endl;
  return 0;
}
//! [snippet]
