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
  using kyosu::nthroot;

  using wi_t = eve::wide<unsigned int, 4>;
  using wf_t = eve::wide<float, 4>;
  wi_t wn = eve::iota(eve::as<wi_t>()) + 1;
  wf_t wf{5.0f, 2.3f, 1.2f, 0.0f};

  std::cout << "wn                          " << wn << std::endl;
  std::cout << "wf                          " << wf << std::endl;
  std::cout << "kyosu::nthroot(16.0, wn)    " << kyosu::nthroot(16.0, wn)
            << std::endl;
  std::cout << "kyosu::nthroot(16.0, 4, wn) " << kyosu::nthroot(16.0, 4, wn)
            << std::endl;
  std::cout << "kyosu::nthroot(16.0, -2)    " << kyosu::nthroot(16.0, -2)
            << std::endl;
  std::cout << "kyosu::nthroot(wf, wn)      " << kyosu::nthroot(wf, wn) << std::endl;
  std::cout << "kyosu::nthroot(wf, wn, 3)   " << kyosu::nthroot(wf, wn, 3)
            << std::endl;

  return 0;
}
//! [snippet]
