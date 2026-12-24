//======================================================================================================================
/*
  SPDX-FileCopyrightText: KYOSU Project Contributors
  SPDX-License-Identifier: BSL-1.0
*/
//======================================================================================================================
//! [snippet]
#include <eve/wide.hpp>
#include <iomanip>
#include <iostream>
#include <kyosu/kyosu.hpp>
#include <span>
#include <vector>

int main()
{
  std::cout << std::setprecision(16) << std::endl;
  using w_t = eve::wide<double, 2>;
  auto z = kyosu::complex(w_t(20.0, 1.5), w_t(0.0, 1.5));
  auto v = -(2 + 1 / 3.0);
  int nb = int(eve::abs(v) + 1);
  std::cout << "z                            = " << z << std::endl;
  std::vector<decltype(z)> hs(nb);
  kyosu::bessel_h(v, z, std::span(hs));
  auto step = eve::sign(v);
  auto v0 = v - eve::trunc(v);
  for (int n = 0; n < nb; ++n)
  {
    std::cout << "hs[" << n << "]                        = " << hs[n] << std::endl;
    std::cout << "bessel_h[cylindrical](v0, z) = "
              << kyosu::bessel_h[kyosu::cylindrical](v0, z) << std::endl;
    v0 += step;
  }
}
//! [snippet]
