//======================================================================================================================
/*
  SPDX-FileCopyrightText: KYOSU Project Contributors
  SPDX-License-Identifier: BSL-1.0
*/
//======================================================================================================================
#include <iostream>
#include <kyosu/kyosu.hpp>

int main()
{
  std::cout << kyosu::complex(3.4f, 6.7f) << "\n";
  std::cout << kyosu::quaternion(2.0, 5.0, 8.0, 0.1) << "\n";
}
