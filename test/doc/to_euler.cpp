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
  using kyosu::X_;
  using kyosu::Y_;
  using kyosu::Z_;
  double const pi = eve::pi(eve::as<double>());

  // Yaw, pitch, and roll, each rotation moving the axes of the next ones
  auto q = kyosu::from_euler(pi / 3, pi / 4, pi / 6, Z_, Y_, X_);
  auto [yaw, pitch, roll] = kyosu::to_euler(q, Z_, Y_, X_);
  std::cout << "q                = " << q << "\n";
  std::cout << "to_euler(q)      = " << yaw << ", " << pitch << ", " << roll << "\n";

  // The same angles in multiples of pi
  auto [y, p, r] = kyosu::to_euler[kyosu::radpi](q, Z_, Y_, X_);
  std::cout << "to_euler[radpi]  = " << y << ", " << p << ", " << r << "\n";
}
//! [snippet]
