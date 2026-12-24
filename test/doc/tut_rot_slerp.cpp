//======================================================================================================================
/*
  SPDX-FileCopyrightText: KYOSU Project Contributors
  SPDX-License-Identifier: BSL-1.0
*/
//======================================================================================================================
//! [snippet]
#include <array>
#include <iostream>
#include <kyosu/kyosu.hpp>
#include <span>

int main()
{
  auto pi = eve::pi(eve::as<double>());
  std::array<double, 3> z{0., 0., 1.};

  auto q0 = kyosu::from_angle_axis(0., std::span(z));     // no rotation
  auto q1 = kyosu::from_angle_axis(pi / 2, std::span(z)); // a quarter turn

  std::array<double, 3> v{1., 0., 0.};

  for (int step = 0; step <= 4; ++step)
  {
    double t = 0.25 * step;
    auto rv = kyosu::rotate_vec(kyosu::slerp(q0, q1, t), std::span(v));
    std::cout << "t = " << t << "  ->  (" << rv[0] << ", " << rv[1] << ", " << rv[2]
              << ")\n";
  }
}
//! [snippet]
