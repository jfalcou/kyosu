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

  using wide_t = eve::wide<double, 4>;
  wide_t ref1 = {3.0, 2.0, 1.0, 0.5};
  wide_t imf1 = {2.0, -1.0, -5.0, 0.0};
  wide_t ref2 = {0.0, 1.0, 2.0, 3.0};
  auto zc = kyosu::complex_t<wide_t>(ref1, imf1);

  std::cout << "---- simd" << std::endl
            << "<- zc                          = " << zc << std::endl
            << "-> tgamma(zc)                  = " << kyosu::tgamma(zc) << std::endl
            << "-> tgamma(ref2)                = " << kyosu::tgamma(ref2)
            << std::endl
            << "-> Γ(ref2)                 = " << kyosu::Γ(ref2) << std::endl;
}
//! [snippet]
