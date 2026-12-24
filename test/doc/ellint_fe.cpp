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

int main()
{
  std::cout << std::setprecision(16) << std::endl;
  using w_t = eve::wide<double, 4>;
  auto z = kyosu::complex(w_t(2.0, 1.0, 1.0, 0.0), w_t(1.0, 1.0, 0.0, 1.0));
  auto modulus = w_t(0.5);
  auto [f, e] = kyosu::ellint_fe(z, modulus);
  // [eccentric] takes the parameter, the square of the modulus
  auto [fm, em] = kyosu::ellint_fe[kyosu::eccentric](z, modulus * modulus);
  std::cout << " z               " << z << std::endl;
  std::cout << " k               " << modulus << std::endl;
  std::cout << "f                " << f << std::endl;
  std::cout << "e                " << e << std::endl;
  std::cout << "f[eccentric]     " << fm << std::endl;
  std::cout << "e[eccentric]     " << em << std::endl;
}
//! [snippet]
