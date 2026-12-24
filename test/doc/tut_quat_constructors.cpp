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

  // A rotation of pi/3 around the axis (1,2,3).
  std::array<double, 3> axis{1., 2., 3.};
  std::cout << "from_angle_axis  = "
            << kyosu::from_angle_axis(pi / 3, std::span(axis)) << "\n";

  // A rotation given by three Euler angles and their three axes.
  std::cout << "from_euler       = "
            << kyosu::from_euler(pi / 2, pi / 3, pi / 4, kyosu::Z_, kyosu::X_,
                                 kyosu::Z_)
            << "\n";

  // Modulus, argument, and the unit pure quaternion of the direction.
  auto u = kyosu::quaternion_t<double>(0., 1., 2., 2.) / 3.;
  std::cout << "from_polar       = " << kyosu::from_polar(2., pi / 6, u) << "\n";

  // Four-dimensional spherical and cylindrical parametrizations.
  std::cout << "from_spherical   = "
            << kyosu::from_spherical(1., pi / 4, pi / 3, pi / 6) << "\n";
  std::cout << "from_cylindrical = " << kyosu::from_cylindrical(1., pi / 4, 2., 3.)
            << "\n";
}
//! [snippet]
