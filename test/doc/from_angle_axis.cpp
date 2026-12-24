//======================================================================================================================
/*
  SPDX-FileCopyrightText: KYOSU Project Contributors
  SPDX-License-Identifier: BSL-1.0
*/
//======================================================================================================================
//! [snippet]
#include <array>
#include <eve/wide.hpp>
#include <iostream>
#include <kyosu/kyosu.hpp>

int main()
{
  using kyosu::complex_t;
  using kyosu::from_angle_axis;
  using kyosu::quaternion_t;

  auto theta = eve::pio_3(eve::as<double>());
  std::array<double, 3> ax{1., 2., 3.};

  std::cout << " <- theta = " << theta << std::endl;
  std::cout << " <- axis  = (" << ax[0] << ", " << ax[1] << ", " << ax[2] << ")"
            << std::endl;
  auto q = kyosu::from_angle_axis(theta, std::span(ax));
  std::cout << " -> " << kyosu::from_angle_axis(theta, std::span(ax)) << "\n";
  auto [aa, axx] = kyosu::to_angle_axis(q);
  std::cout << " ->theta = " << aa << std::endl;
  std::cout << " -> axis  = (" << axx[0] << ", " << axx[1] << ", " << axx[2] << ")"
            << std::endl;

  std::array<double, 3> azz{0., 0., 0.};
  std::cout << kyosu::from_angle_axis(theta, std::span(azz)) << std::endl;
  return 0;
}
//! [snippet]
