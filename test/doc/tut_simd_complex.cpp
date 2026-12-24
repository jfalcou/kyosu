//======================================================================================================================
/*
  SPDX-FileCopyrightText: KYOSU Project Contributors
  SPDX-License-Identifier: BSL-1.0
*/
//======================================================================================================================
//! [snippet]
#include <iostream>
#include <kyosu/kyosu.hpp>

int main()
{
  eve::wide<double> re = [](auto i, auto) { return 1.0 + i; };
  eve::wide<double> im = [](auto i, auto) { return 0.5 * i; };

  eve::wide<kyosu::complex_t<double>> z = kyosu::complex(re, im);

  std::cout << "z      = " << z << "\n";
  std::cout << "abs(z) = " << kyosu::abs(z) << "\n";
  std::cout << "exp(z) = " << kyosu::exp(z) << "\n";
}
//! [snippet]
