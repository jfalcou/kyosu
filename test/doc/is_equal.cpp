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
  using e_t = float;
  using c_t = kyosu::complex_t<float>;
  using q_t = kyosu::quaternion_t<float>;
  using we_t = eve::wide<float, 2>;
  using wc_t = eve::wide<kyosu::complex_t<float>, 2>;
  using wq_t = eve::wide<kyosu::quaternion_t<float>, 2>;

  std::cout << "Real:        " << "\n";
  e_t e0(1);
  e_t e1(2);
  std::cout << e0 << ", " << e1 << " -> " << std::boolalpha
            << kyosu::is_equal(e0, e1) << "\n";
  std::cout << e0 << ", " << e0 << " -> " << std::boolalpha
            << kyosu::is_equal(e0, e0) << "\n";
  std::cout << e0 << ", " << e0 << " -> " << std::boolalpha
            << kyosu::is_equal[eve::numeric](e0, e0) << "\n";
  we_t we0(e0);
  we_t we1(e1);
  std::cout << we0 << ", " << we1 << " -> " << kyosu::is_equal(we0, we1) << "\n";

  std::cout << "Complex:     " << "\n";
  c_t c0(1, 5);
  c_t c1(5, 9);
  std::cout << c0 << ", " << c1 << " -> " << std::boolalpha
            << kyosu::is_equal(c0, c1) << "\n";
  std::cout << c0 << ", " << c0 << " -> " << std::boolalpha
            << kyosu::is_equal(c0, c0) << "\n";
  std::cout << c0 << ", " << c0 << " -> " << std::boolalpha
            << kyosu::is_equal[eve::numeric](c0, c0) << "\n";
  wc_t wc0(c0, c1);
  wc_t wc1(c1, c1);
  std::cout << wc0 << ", " << wc1 << " -> " << kyosu::is_equal(wc0, wc1) << "\n";

  std::cout << "Quaternion:  " << "\n";
  q_t q0(1, 5, 2, 3);
  q_t q1(5, 9, 6, 7);
  std::cout << q0 << ", " << q1 << " -> " << std::boolalpha
            << kyosu::is_equal(q0, q1) << "\n";
  std::cout << q0 << ", " << q0 << " -> " << std::boolalpha
            << kyosu::is_equal(q0, q0) << "\n";
  wq_t wq0(q0, q1);
  wq_t wq1(q1, q1);
  std::cout << wq0 << ", " << wq1 << " -> " << kyosu::is_equal(wq0, wq1) << "\n";

  return 0;
}
//! [snippet]
