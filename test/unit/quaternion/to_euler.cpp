//======================================================================================================================
/*
  Kyosu - Complex Without Complexes
  Copyright : KYOSU Contributors & Maintainers
  SPDX-License-Identifier: BSL-1.0
*/
//======================================================================================================================
#include <test.hpp>
#include <kyosu/kyosu.hpp>

TTS_CASE_WITH("Check behavior of rotate_vec on wide",
              kyosu::real_types,
              tts::randoms(0.25, +0.75),
              tts::randoms(0.25, +0.75),
              tts::randoms(0.25, +0.75))
<typename T>(T const& a0, T const& a1, T const& a2)
{
  using kyosu::radpi;
  {
    auto z = kyosu::from_euler(a0, a1, a2, kyosu::Z_, kyosu::X_, kyosu::Z_);
    auto [t1, t2, t3] = kyosu::to_euler(z, kyosu::Z_, kyosu::X_, kyosu::Z_);
    TTS_RELATIVE_EQUAL(t1, a0, 1.0e-6);
    TTS_RELATIVE_EQUAL(t2, a1, 1.0e-6);
    TTS_RELATIVE_EQUAL(t3, a2, 1.0e-6);
  }
  {
    auto z = kyosu::from_euler[radpi](a0, a1, a2, kyosu::Z_, kyosu::X_, kyosu::Z_);
    auto [t1, t2, t3] = kyosu::to_euler[radpi](z, kyosu::Z_, kyosu::X_, kyosu::Z_);
    TTS_RELATIVE_EQUAL(t1, a0, 1.0e-6);
    TTS_RELATIVE_EQUAL(t2, a1, 1.0e-6);
    TTS_RELATIVE_EQUAL(t3, a2, 1.0e-6);
  }
  {
    auto z = kyosu::from_euler[kyosu::intrinsic](a0, a1, a2, kyosu::Z_, kyosu::X_, kyosu::Z_);
    auto [t1, t2, t3] = kyosu::to_euler[kyosu::intrinsic](z, kyosu::Z_, kyosu::X_, kyosu::Z_);
    TTS_RELATIVE_EQUAL(t1, a0, 1.0e-6);
    TTS_RELATIVE_EQUAL(t2, a1, 1.0e-6);
    TTS_RELATIVE_EQUAL(t3, a2, 1.0e-6);
  }
  {
    auto z = kyosu::from_euler[kyosu::intrinsic][radpi](a0, a1, a2, kyosu::Z_, kyosu::X_, kyosu::Z_);
    auto [t1, t2, t3] = kyosu::to_euler[kyosu::intrinsic][radpi](z, kyosu::Z_, kyosu::X_, kyosu::Z_);
    TTS_RELATIVE_EQUAL(t1, a0, 1.0e-6);
    TTS_RELATIVE_EQUAL(t2, a1, 1.0e-6);
    TTS_RELATIVE_EQUAL(t3, a2, 1.0e-6);
  }
};

TTS_CASE_WITH("Check the extrinsic Euler angles on three distinct axes",
              kyosu::real_types,
              tts::randoms(0.25, +0.75),
              tts::randoms(0.25, +0.75),
              tts::randoms(0.25, +0.75))
<typename T>(T const& a, T const& b, T const& c)
{
  using kyosu::extrinsic;
  auto check = [&a, &b, &c](auto u, auto v, auto w, auto qu, auto qv, auto qw) {
    auto q = kyosu::from_euler[extrinsic](a, b, c, u, v, w);
    TTS_RELATIVE_EQUAL(q, qw * qv * qu, tts::prec<T>());
    auto [x, y, z] = kyosu::to_euler[extrinsic](q, u, v, w);
    TTS_RELATIVE_EQUAL(x, a, tts::prec<T>(1.0e-5, 1.0e-8));
    TTS_RELATIVE_EQUAL(y, b, tts::prec<T>(1.0e-5, 1.0e-8));
    TTS_RELATIVE_EQUAL(z, c, tts::prec<T>(1.0e-5, 1.0e-8));
  };

  auto turn = [](auto angle, auto x, auto y, auto z) {
    auto [s, co] = eve::sincos(angle / 2);
    return kyosu::quaternion(co, s * x, s * y, s * z);
  };
  auto on_x = [&turn](auto angle) { return turn(angle, 1, 0, 0); };
  auto on_y = [&turn](auto angle) { return turn(angle, 0, 1, 0); };
  auto on_z = [&turn](auto angle) { return turn(angle, 0, 0, 1); };

  check(kyosu::X_, kyosu::Y_, kyosu::Z_, on_x(a), on_y(b), on_z(c));
  check(kyosu::X_, kyosu::Z_, kyosu::Y_, on_x(a), on_z(b), on_y(c));
  check(kyosu::Y_, kyosu::X_, kyosu::Z_, on_y(a), on_x(b), on_z(c));
  check(kyosu::Y_, kyosu::Z_, kyosu::X_, on_y(a), on_z(b), on_x(c));
  check(kyosu::Z_, kyosu::X_, kyosu::Y_, on_z(a), on_x(b), on_y(c));
  check(kyosu::Z_, kyosu::Y_, kyosu::X_, on_z(a), on_y(b), on_x(c));
};

//======================================================================================================================
//== These return another type than their argument, so a conditional has nothing to return
//======================================================================================================================
TTS_CASE("Check that kyosu::to_euler and kyosu::from_euler reject a conditional")
{
  [[maybe_unused]] kyosu::quaternion_t<double> const q{1., 2., 3., 4.};
  [[maybe_unused]] double const r{1.};
  [[maybe_unused]] bool const m{false};

  TTS_EXPECT_NOT_COMPILES(q, m, { kyosu::to_euler[m](q, kyosu::Z_, kyosu::X_, kyosu::Z_); });
  TTS_EXPECT_NOT_COMPILES(r, m, { kyosu::from_euler[m](r, r, r, kyosu::Z_, kyosu::X_, kyosu::Z_); });
};
