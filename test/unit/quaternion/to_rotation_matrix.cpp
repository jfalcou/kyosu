//======================================================================================================================
/*
  Kyosu - Complex Without Complexes
  Copyright : KYOSU Contributors & Maintainers
  SPDX-License-Identifier: BSL-1.0
*/
//======================================================================================================================
#include <test.hpp>
#include <kyosu/kyosu.hpp>

template<typename T> auto prod(auto m, std::array<T, 3> const& v)
{
  std::array<T, 3> r;
  for (size_t i = 0; i < v.size(); ++i)
  {
    r[i] = m[i][0] * v[0] + m[i][1] * v[1] + m[i][2] * v[2];
  }
  return r;
}

TTS_CASE_WITH("Check behavior of to_rotation_matrix on wide",
              kyosu::simd_real_types,
              tts::randoms(0.5, +1.0),
              tts::randoms(0.5, +1.0),
              tts::randoms(0.5, +1.0),
              tts::randoms(0.5, +1.0))
<typename T>(T const& a0, T const& a1, T const& a2, T const& a3)
{
  using e_t = eve::element_type_t<T>;
  using wq_t = eve::wide<kyosu::quaternion_t<e_t>, eve::width_v<T>>;
  std::array<T, 3> v{T(1), T(2), T(3)};
  auto q = kyosu::sign(wq_t(a0, a1, a2, a3));
  wq_t qv(0, v[0], v[1], v[2]);
  auto m = kyosu::to_rotation_matrix[kyosu::assume_unitary](q);
  auto refq = q * qv * kyosu::conj(q);
  auto res = prod(m, v);
  std::array<T, 3> ref{kyosu::ipart(refq), kyosu::jpart(refq), kyosu::kpart(refq)};
  for (int j = 0; j < 3; ++j)
  {
    TTS_RELATIVE_EQUAL(res[j], ref[j], 0.000002);
  }
  auto q1 = wq_t(a0, a1, a2, a3);
  auto m1 = kyosu::to_rotation_matrix(q1);
  auto res1 = prod(m1, v);
  for (int j = 0; j < 3; ++j)
  {
    TTS_RELATIVE_EQUAL(res1[j], ref[j], 0.000002);
  }
};

TTS_CASE_WITH("Check that from_rotation_matrix inverts to_rotation_matrix",
              kyosu::real_types,
              tts::randoms(0.1, +1.0),
              tts::randoms(-1.0, +1.0),
              tts::randoms(-1.0, +1.0),
              tts::randoms(-1.0, +1.0))
<typename T>(T const& a0, T const& a1, T const& a2, T const& a3)
{
  auto q = kyosu::sign(kyosu::quaternion(a0, a1, a2, a3));
  auto r = kyosu::from_rotation_matrix(kyosu::to_rotation_matrix(q));
  TTS_RELATIVE_EQUAL(r, q, tts::prec<T>());
};

TTS_CASE_TPL("Check from_rotation_matrix on the half turns", kyosu::scalar_real_types)
<typename T>(tts::type<T>)
{
  auto check = [](T x, T y, T z) {
    auto q = kyosu::sign(kyosu::quaternion(T(0), x, y, z));
    auto m = kyosu::to_rotation_matrix(q);
    auto back = kyosu::to_rotation_matrix(kyosu::from_rotation_matrix(m));
    for (int row = 0; row < 3; ++row)
      for (int col = 0; col < 3; ++col) TTS_ABSOLUTE_EQUAL(back[row][col], m[row][col], tts::prec<T>(1.0e-5, 1.0e-8));
  };

  check(1, 0, 0);
  check(0, 1, 0);
  check(0, 0, 1);
  check(1, -1, 0);
  check(-1, 0, 1);
  check(0, 1, -1);
  check(3, -2, 1);
  check(1, 2, -3);
};

//======================================================================================================================
//== These return another type than their argument, so a conditional has nothing to return
//======================================================================================================================
TTS_CASE("Check that kyosu::to_rotation_matrix and kyosu::from_rotation_matrix reject a conditional")
{
  [[maybe_unused]] kyosu::quaternion_t<double> const q{1., 2., 3., 4.};
  [[maybe_unused]] std::array<std::array<double, 3>, 3> mx{};
  [[maybe_unused]] bool const m{false};

  TTS_EXPECT_NOT_COMPILES(q, m, { kyosu::to_rotation_matrix[m](q); });
  TTS_EXPECT_NOT_COMPILES(mx, m, { kyosu::from_rotation_matrix[m](mx); });
};
