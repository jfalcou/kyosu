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
  using kyosu::airy;
  using kyosu::airy_ai;
  using kyosu::airy_bi;
  using kyosu::complex_t;
  using kyosu::quaternion_t;

  std::cout << "Real:       \n";
  std::cout << 72.9f << " -> " << airy(72.9f) << "\n";
  std::cout << 1.3 << " -> " << airy(1.3) << "\n";

  std::cout << "Complex:     \n";
  std::cout << kyosu::complex_t<float>(3.5f, -2.9f) << " -> "
            << airy(kyosu::complex_t<float>(3.5f, -2.9f)) << "\n";
  std::cout << kyosu::complex_t<float>(3.5f, -2.9f) << " -> "
            << airy_ai(kyosu::complex_t<float>(3.5f, -2.9f)) << "\n";
  std::cout << kyosu::complex_t<float>(3.5f, -2.9f) << " -> "
            << airy_bi(kyosu::complex_t<float>(3.5f, -2.9f)) << "\n";
  std::cout << kyosu::complex_t<double>(0.5, 0.3) << " -> "
            << airy(kyosu::complex_t<double>(0.5, 0.3)) << "\n";
  std::cout << kyosu::complex_t<double>(0.5, 0.3) << " -> "
            << airy_ai(kyosu::complex_t<double>(0.5, 0.3)) << "\n";
  std::cout << kyosu::complex_t<double>(0.5, 0.3) << " -> "
            << airy_bi(kyosu::complex_t<double>(0.5, 0.3)) << "\n";

  std::cout << "Quaternion: \n ";
  std::cout << kyosu::quaternion_t<double>(1., 2., 3., 4.) << " -> "
            << airy(kyosu::quaternion_t<double>(1., 2., 3., 4.)) << "\n";

  std::cout << "SIMD:       \n ";
  using wc_t = eve::wide<kyosu::complex_t<double>, 2>;
  std::cout << wc_t(kyosu::complex_t<double>(1.3, -3.7)) << " -> "
            << airy(wc_t(kyosu::complex_t<double>(1.3, -3.7))) << "\n";

  return 0;
}
//! [snippet]
