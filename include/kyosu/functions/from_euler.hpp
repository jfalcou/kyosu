//==================================================================================================
/*
  KYOSU - Complex Without Complexes
  Copyright: KYOSU Project Contributors & Maintainers
  SPDX-License-Identifier: BSL-1.0
*/
//==================================================================================================
#pragma once

#include <kyosu/functions/to_quaternion.hpp>
#include <kyosu/details/axis.hpp>

namespace kyosu
{
  template<typename Options>
  struct from_euler_t
    : eve::
        callable<from_euler_t, Options, raw_option, pedantic_option, extrinsic_option, intrinsic_option, radpi_option>
  {
    template<concepts::real U, concepts::real V, concepts::real W, int I, int J, int K>
    KYOSU_ABI constexpr quaternion_t<eve::common_value_t<U, V, W>> operator()(
      U const& v1, V const& v2, W const& v3, _::axis<I>, _::axis<J>, _::axis<K>) const noexcept
    requires(I != J && J != K)
    {
      auto oo = this->options();
      auto o = oo.drop(intrinsic).drop(extrinsic);
      using e_t = decltype(v1 + v2 + v3);
      using q_t = decltype(quaternion(e_t{}));
      auto h = eve::half(eve::as<e_t>());
      std::array<q_t, 3> qs;
      auto [sa, ca] = eve::sincos[o](v3 * h);
      auto [sb, cb] = eve::sincos[o](v2 * h);
      auto [sc, cc] = eve::sincos[o](v1 * h);
      get<0>(qs[0]) = ca;
      get<0>(qs[1]) = cb;
      get<J>(qs[1]) = sb;
      get<0>(qs[2]) = cc;
      if constexpr (!Options::contains(extrinsic))
      {
        get<K>(qs[0]) = sa;
        get<I>(qs[2]) = sc;
        q_t q = qs[2] * qs[1] * qs[0];
        return q;
      }
      else
      {
        get<I>(qs[0]) = sa;
        get<K>(qs[2]) = sc;
        q_t q = qs[0] * qs[1] * qs[2];
        return q;
      }
    }

    KYOSU_CALLABLE_OBJECT(from_euler_t, from_euler_);
  };

  //================================================================================================
  //! @defgroup kyosu_from_euler kyosu::from_euler
  //! @ingroup kyosu_quaternion
  //! @brief Callable object computing a quaternion from its euler representation.
  //! @{
  //! @var from_euler
  //!
  //!
  //!  This function builds a quaternion from 3 euler angles in radian
  //!  (or in multiples of \f$\pi\f$ if the option `radpi` is used).
  //!  Template parameters I, J, K of type int
  //!  are used to choose the euler axis order.
  //!
  //!  for instance I = 3, J = 2, K = 3 choose the ZYZ sequence.
  //!  the values of I, J, and K must be in {1, 2, 3} ans satisfy I != J && J != K.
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
  //!      template < int I, int J, int K > auto from_euler(auto a, auto b, auto c
  //!                                                      , axis<I> a1, axis<J> a2, axis<K> a3
  //!                                                      ) noexcept
  //!      requires(I != J && J != K);                                                          //1
  //!
  //!      template < int I, int J, int K > auto from_euler[intrinsic](auto a, auto b, auto c
  //!                                                      , axis<I> a1, axis<J> a2, axis<K> a3
  //!                                                      ) noexcept
  //!      requires(I != J && J != K);                                                          //1
  //!
  //!      template < int I, int J, int K > auto from_euler[extrinsic](auto a, auto b, auto c
  //!                                                      , axis<I> a1, axis<J> a2, axis<K> a3
  //!                                                      ) noexcept
  //!      requires(I != J && J != K);                                                          //2
  //!
  //!      template < int I, int J, int K >
  //!      auto from_euler[radpi][/*all previous options*/](/*all previous overloads*/) noexcept
  //!      requires(I != J && J != K);                                                          //3
  //!   }
  //!   @endcode
  //!
  //! **Parameters**
  //!
  //!  * `a`, `b`, `c`: the angles in radian
  //!  * `a1`, `a2`, `a3` the axis parameters to be chosen between X_,  Y_, Z_ (two consecutive axis cannot be the same)
  //!
  //!  **Template parameters**
  //!
  //!     * I, J, K: are on call deduced from the axis parameters
  //!
  //! **Return value**
  //!
  //!   1. The unit quaternion of three successive rotations, of angles `a`, `b`, and `c` and of axes `a1`, `a2`, and
  //!      `a3`. Each rotation moves the axes of the next ones, the
  //!      [intrinsic](https://en.wikipedia.org/wiki/Euler_angles#Definition_by_intrinsic_rotations) convention.
  //!      The result is the product of the quaternions of the rotations of axes `a1`, `a2`, and `a3`, in this order.
  //!   2. The same rotations with axes that stay fixed, the
  //!      [extrinsic](https://en.wikipedia.org/wiki/Euler_angles#Definition_by_extrinsic_rotations) convention.
  //!      The result is the product of the same quaternions in the reverse order.
  //!   3. The same with the angles in multiples of \f$\pi\f$.
  //!
  //!  @groupheader{Example}
  //!
  //! @godbolt{doc/from_euler.cpp}
  //======================================================================================================================
  inline constexpr auto from_euler = eve::functor<from_euler_t>;
  //======================================================================================================================
  //! @}
  //======================================================================================================================
}
