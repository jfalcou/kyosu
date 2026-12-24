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
  using w_t = eve::wide<double, 2>;
  auto z = kyosu::complex(w_t(2.0, 1.0), w_t(0.0, 1.0));
  auto modulus = w_t(0.5, 0.7);
  auto [sn, cn, dn] = kyosu::jacobi_elliptic(z, modulus);
  std::cout << " z               " << z << std::endl;
  std::cout << " k               " << modulus << std::endl;
  std::cout << "sn(z, k)         " << sn << std::endl;
  std::cout << "cn(z, k)         " << cn << std::endl;
  std::cout << "dn(z, k)         " << dn << std::endl;
}
//! [snippet]
