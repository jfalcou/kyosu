//======================================================================================================================
/*
  SPDX-FileCopyrightText: KYOSU Project Contributors
  SPDX-License-Identifier: BSL-1.0
*/
//======================================================================================================================
#pragma once

#include <kyosu/functions/to_quaternion.hpp>

namespace kyosu
{
  template<typename Options>
  struct from_rotation_matrix_t : eve::callable<from_rotation_matrix_t, Options, raw_option, pedantic_option>
  {
    template<typename T>
    KYOSU_ABI constexpr quaternion_t<T> operator()(std::array<std::array<T, 3>, 3> const& r) const noexcept
    {
      auto r11pr22 = r[1][1] + r[2][2];
      auto qq0m1 = r[0][0] + r11pr22;
      auto qq1m1 = r[0][0] - r11pr22;
      auto r11mr22 = r[1][1] - r[2][2];
      auto qq2m1 = -r[0][0] + r11mr22;
      auto qq3m1 = -r[0][0] - r11mr22;

      auto r21mr12 = r[2][1] - r[1][2];
      auto r02mr20 = r[0][2] - r[2][0];
      auto r10mr01 = r[1][0] - r[0][1];
      auto r01pr10 = r[1][0] + r[0][1];
      auto r20pr02 = r[2][0] + r[0][2];
      auto r12pr21 = r[1][2] + r[2][1];

      auto h = eve::half(eve::as(r11pr22));
      auto q0 = eve::sqrt(eve::if_else(eve::is_gtz(qq0m1), eve::inc(qq0m1),
                                       (eve::sqr(r21mr12) + sqr(r02mr20) + eve::sqr(r10mr01)) / (3 - qq0m1))) *
                h;
      auto q1 = eve::sqrt(eve::if_else(eve::is_gtz(qq1m1), eve::inc(qq1m1),
                                       (eve::sqr(r21mr12) + sqr(r01pr10) + eve::sqr(r20pr02)) / (3 - qq1m1))) *
                h;
      auto q2 = eve::sqrt(eve::if_else(eve::is_gtz(qq2m1), eve::inc(qq2m1),
                                       (eve::sqr(r02mr20) + sqr(r01pr10) + eve::sqr(r12pr21)) / (3 - qq2m1))) *
                h;
      auto q3 = eve::sqrt(eve::if_else(eve::is_gtz(qq3m1), eve::inc(qq3m1),
                                       (eve::sqr(r10mr01) + sqr(r20pr02) + eve::sqr(r12pr21)) / (3 - qq3m1))) *
                h;

      // The diagonal of r gives the magnitudes of the components, and its off-diagonal terms give their products:
      // r21 - r12 = 4 q0 q1, r02 - r20 = 4 q0 q2, r10 - r01 = 4 q0 q3, r01 + r10 = 4 q1 q2, r20 + r02 = 4 q1 q3,
      // and r12 + r21 = 4 q2 q3. The largest component, at least 1/2, is taken as positive, and each other component
      // takes the sign of its product with it, the least sensitive to rounding. Since q and -q are the same rotation,
      // the result is then the one with a nonnegative real part.
      auto const largest = eve::max(q0, q1, q2, q3);
      auto const one = eve::one(eve::as(q0));
      auto signed_by = [&q0, &q1, &q2, &largest](auto part, auto s0, auto s1, auto s2, auto s3) {
        auto s = eve::if_else(q2 == largest, s2, s3);
        s = eve::if_else(q1 == largest, s1, s);
        return eve::copysign(part, eve::if_else(q0 == largest, s0, s));
      };

      auto const q =
        quaternion(signed_by(q0, one, r21mr12, r02mr20, r10mr01), signed_by(q1, r21mr12, one, r01pr10, r20pr02),
                   signed_by(q2, r02mr20, r01pr10, one, r12pr21), signed_by(q3, r10mr01, r20pr02, r12pr21, one));
      return q * eve::signnz(real(q));
    }

    KYOSU_CALLABLE_OBJECT(from_rotation_matrix_t, from_rotation_matrix_);
  };

  //================================================================================================
  //! @defgroup kyosu_from_rotation_matrix from_rotation_matrix
  //! @ingroup kyosu_quaternion
  //! @brief Callable object computing a quaternion from its rotation_matrix representation.
  //! @{
  //! @var from_rotation_matrix
  //!
  //!
  //!  This function returns a quaternion associated to the input rotation matrix m.
  //!  If m is not a proper 3x3 rotation matrix (i.e an orthogonal matrix with determinant 1)
  //!  the result is undefined.
  //!
  //! @groupheader{Header file}
  //!
  //!   @code
  //!   #include <kyosu/functions.hpp>
  //!   @endcode
  //!
  //!   @groupheader{Callable Signatures}
  //!
  //!   @code
  //!   namespace kyosu
  //!   {
  //!      template < typename M >
  //!      auto from_rotation_matrix(auto m) const noexcept
  //!   }
  //!   @endcode
  //!
  //! **Parameters**
  //!
  //!  * `m` the rotation matrix. The actual implementation assumes that m[i][j] will return
  //!        the ith line and jth column element of the matrix (indices starting from 0).
  //!
  //!
  //!   The computation method is inspired from the article: "Accurate Computation of
  //!   Quaternions from Rotation Matrices",  by   Soheil Sarabandi and Federico Thomas
  //!   Institut de Robotica i Informatica Industrial (CSIC-UPC)
  //!   Llorens Artigas 4-6, 08028 Barcelona, Spain.
  //!
  //! **Return value**
  //!
  //!    A unit quaternion representing the rotation, with a nonnegative real part.
  //!
  //!  @groupheader{Example}
  //!
  //! @godbolt{doc/from_rotation_matrix.cpp,snippet}
  //======================================================================================================================
  inline constexpr auto from_rotation_matrix = eve::functor<from_rotation_matrix_t>;
  //======================================================================================================================
  //! @}
  //======================================================================================================================
}
