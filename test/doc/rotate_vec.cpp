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
  using kyosu::rotate_vec;

  auto theta = eve::pio_3(eve::as<double>());
  std::array<double, 3> ax{1., 2., 3.};
  std::array<double, 3> v{1.5, 2.0, -3.0};
  auto q = kyosu::from_angle_axis(theta, std::span(ax));
  std::cout << " v                " << v[0] << ", " << v[1] << ",  " << v[2]
            << ")\n";
  std::cout << " q                " << q << std::endl;
  auto rv = kyosu::rotate_vec(q, std::span<double, 3>(v));
  std::cout << " rotate_vec(q, v) " << " -> (" << rv[0] << ", " << rv[1] << ",  "
            << rv[2] << ")\n";

  return 0;
}
//! [snippet]
