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
  using kyosu::complex_t;
  using kyosu::quaternion_t;
  using kyosu::real;

  std::cout << "Real:        ";
  float f = 72.9f;
  std::cout << f << " -> " << real(f) << " => ";
  real(f) = -9.f;
  std::cout << f << "\n";

  std::cout << "Complex:     ";
  auto z = kyosu::complex_t<float>(3.5f, -2.9f);
  std::cout << z << " -> " << real(z) << " => ";
  real(z) = 11.23f;
  std::cout << z << "\n";

  std::cout << "Quaternion:  ";
  auto q = kyosu::quaternion_t<double>(1., 2., 3., 4.);
  std::cout << q << " -> " << real(q) << " => ";
  real(q) = 42.7;
  std::cout << q << "\n";

  std::cout << "SIMD:        ";
  eve::wide<kyosu::complex_t<double>, 2> wz(kyosu::complex_t<double>(1.3, -3.7));
  std::cout << wz << " -> " << real(wz) << " => ";
  real(wz) = eve::wide<double, 2>{13.37, 63.24};
  std::cout << wz << "\n";

  return 0;
}
//! [snippet]
