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
  using eve::as;
  using kyosu::complex_t;
  using kyosu::is_not_flint;
  using kyosu::quaternion_t;
  using e_t = float;
  using c_t = kyosu::complex_t<float>;
  using q_t = kyosu::quaternion_t<float>;
  using we_t = eve::wide<e_t, 4>;
  using wc_t = eve::wide<c_t, 4>;
  using wq_t = eve::wide<q_t, 4>;

  std::cout << "Real:        \n";
  e_t e(2.9f);
  e_t nan = eve::nan(as(e));
  e_t inf = eve::inf(as(e));
  e_t zer = eve::zero(as(e));
  we_t we = we_t(e, zer, nan, inf);
  std::cout << e << " -> " << is_not_flint(e) << "\n";
  std::cout << we << " -> " << is_not_flint(we) << "\n";
  std::cout << is_not_flint(c_t(e)) << "\n";
  std::cout << is_not_flint(q_t(e)) << "\n";
  std::cout << is_not_flint(kyosu::complex(we)) << "\n";
  std::cout << is_not_flint(kyosu::quaternion(we)) << "\n";

  std::cout << "Complex:     \n";
  c_t c(3.0f, -0.0f);
  c_t d(5.0f, 2.0f);
  wc_t wc = wc_t(c, zer, nan, d);
  std::cout << c << " -> " << is_not_flint(c) << "\n";
  std::cout << wc << " -> " << is_not_flint(wc) << "\n";
  std::cout << is_not_flint(kyosu::complex(wc)) << "\n";
  ;
  std::cout << is_not_flint(kyosu::quaternion(wc)) << "\n";

  std::cout << "Quaternion:  \n";
  q_t q(3.5f, -2.9f, 2.0f, 3.2f);
  q_t r(3.5f, nan, inf, zer);
  wq_t wq = wq_t(q, zer, nan, r);
  std::cout << q << " -> " << is_not_flint(q) << "\n";
  std::cout << wq << " -> " << is_not_flint(wq) << "\n";

  return 0;
}
//! [snippet]
