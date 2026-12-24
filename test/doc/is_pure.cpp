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
  wide_ft re = {3.0f, 0.0f, -0.0f, 0.5f};
  wide_ft im = {2.0f, -1.0f, 0.0f, 0.0f};
  auto zc = kyosu::complex(re, im);
  auto q = kyosu::quaternion_t<float>(0.0f, 1.0f, 2.0f, 3.0f);

  std::cout << "<- zc          = " << zc << std::endl
            << "-> is_pure(zc) = " << kyosu::is_pure(zc) << std::endl
            << "<- re          = " << re << std::endl
            << "-> is_pure(re) = " << kyosu::is_pure(re) << std::endl
            << "<- q           = " << q << std::endl
            << "-> is_pure(q)  = " << kyosu::is_pure(q) << std::endl;
}
//! [snippet]
