//======================================================================================================================
/*
  SPDX-FileCopyrightText: KYOSU Project Contributors
  SPDX-License-Identifier: BSL-1.0
*/
//======================================================================================================================
//! [snippet]
#include <kyosu/kyosu.hpp>
#include <iostream>
#include <kyosu/kyosu.hpp>

using wide_t = eve::wide<double, 4>;
using r_t = double;
wide_t re1 = {3.0, 2.0, 1.0, 0.5};
wide_t im1 = {2.0, -1.0, -5.0, 0.0};
wide_t re2 = {0.0, 1.0, 4.0, 3.0};
wide_t im2 = {1.0, -4.0, 0.0, 0.0};
wide_t re3 = {0.1, -1.0, 2.0, 4.0};
wide_t im3 = {2.0, -4.0, -3.0, 0.0};
auto p = kyosu::complex_t<wide_t>(re1, im1);
auto q = kyosu::complex_t<wide_t>(re2, im2);
auto r = kyosu::complex_t<wide_t>(re3, im3);

int main()
{
  std::cout << "<- p = " << p << "\n";
  std::cout << "<- q = " << q << "\n";
  std::cout << "<- r = " << r << "\n";

  std::cout << "-> ellint_rg(p, q, r)                = " << kyosu::ellint_rg(p, q, r)
            << "\n";
  std::cout << "-> ellint_rg[ignore_last(2)](p, q, r)= "
            << kyosu::ellint_rg[eve::ignore_last(2)](p, q, r) << "\n";
  std::cout << "-> ellint_rg[q != 4.0](p, q, r)      = "
            << kyosu::ellint_rg[q != 4.0](p, q, r) << "\n";
}
//! [snippet]
