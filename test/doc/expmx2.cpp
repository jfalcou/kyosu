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
  using kyosu::expmx2;
  using kyosu::quaternion_t;
  using e_t = float;
  using c_t = kyosu::complex_t<float>;
  using q_t = kyosu::quaternion_t<float>;
  using we_t = eve::wide<e_t, 2>;
  using wc_t = eve::wide<c_t, 2>;
  using wq_t = eve::wide<q_t, 2>;

  std::cout << "Real:        \n";
  e_t e(2.9f);
  we_t we = we_t(e);
  std::cout << e << " -> " << expmx2(e) << "\n";
  std::cout << we << " -> " << expmx2(we) << "\n";
  std::cout << expmx2(c_t(e)) << "\n";
  std::cout << expmx2(q_t(e)) << "\n";
  std::cout << expmx2(wc_t(e)) << "\n";
  std::cout << expmx2(wq_t(e)) << "\n";

  std::cout << "Complex:     \n";
  c_t c(3.5f, -2.9f);
  wc_t wc = wc_t(c);
  std::cout << c << " -> " << expmx2(c) << "\n";
  std::cout << wc << " -> " << expmx2(wc) << "\n";
  std::cout << expmx2(q_t(c)) << "\n";
  std::cout << expmx2(wq_t(c)) << "\n";

  std::cout << "Quaternion:  \n";
  q_t q(3.5f, -2.9f, 2.1f, 3.2f);
  wq_t wq = wq_t(q);
  std::cout << q << " -> " << expmx2(q) << "\n";
  std::cout << wq << " -> " << expmx2(wq) << "\n";
}
//! [snippet]
