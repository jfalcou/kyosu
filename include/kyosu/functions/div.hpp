//======================================================================================================================
/*
  Kyosu - Complex Without Complexes
  Copyright: KYOSU Contributors & Maintainers
  SPDX-License-Identifier: BSL-1.0
*/
//======================================================================================================================
#pragma once
#include <kyosu/details/callable.hpp>
#include <kyosu/functions/convert.hpp>
#include <kyosu/functions/mul.hpp>

namespace kyosu
{
  template<typename Options>
  struct div_t : kyosu::strict_tuple_callable<div_t, Options, raw_option, pedantic_option, eve::kahan_option>
  {
    template<typename... Ts> struct result : as_cayley_dickson<Ts...>
    {
    };
    template<concepts::real... Ts> struct result<Ts...> : eve::common_value<Ts...>
    {
    };

    template<concepts::cayley_dickson_like... Ts>
    requires(eve::same_lanes_or_scalar<Ts...>)
    KYOSU_ABI typename result<Ts...>::type constexpr operator()(Ts... ts) const noexcept
    {
      return KYOSU_CALL(ts...);
    }

    template<eve::non_empty_product_type Tup>
    requires(eve::same_lanes_or_scalar_tuple<Tup> && !concepts::cayley_dickson_like<Tup>)
    KYOSU_ABI constexpr kumi::apply_traits_t<result, Tup> operator()(Tup const& t) const noexcept
    requires(kumi::size_v<Tup> >= 1)
    {
      return KYOSU_CALL(t);
    }

    KYOSU_CALLABLE_OBJECT(div_t, div_);
  };

  //======================================================================================================================
  //! @defgroup kyosu_div kyosu::div
  //! @ingroup kyosu_agnostic
  //! @brief `tuple_callable` computing the division of its first argument with the product of the others.
  //! @{
  //!   @var div
  //!
  //!   @groupheader{Header file}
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
  //!      // Regular Calls
  //!      constexpr auto div(auto ... xs)                                              noexcept; // 1
  //!      constexpr auto div(eve::non_empty_product_type auto const& tup)             noexcept; // 2
  //!      constexpr auto div[kahan](/*any of the above overloads*/)                    noexcept; // 3
  //!
  //!      // Lanes masking
  //!      constexpr auto div[conditional_expr auto c](/*any of the above overloads*/)  noexcept; // 4
  //!      constexpr auto div[logical_value auto m](/*any of the above overloads*/)     noexcept; // 4
  //!
  //!   }
  //!   @endcode
  //!
  //!   **Parameters**
  //!
  //!     * `xs` :  real or cayley-dickson arguments.
  //!     * `tup` : kumi tuple of arguments.
  //!
  //!   **Return value**
  //!
  //!    1. The value of the division of its first argument with the product of the others.
  //!    2. same as 1. on the tuple elements.
  //!    3. kahan algorithm is used to enhance accuracy.
  //!    4. [The operation is performed conditionnaly](@ref conditional)
  //!
  //! @note
  //!   * If all elements are real typed the result will be real typed, using a call to `eve::div`
  //!   * The first argument is multiplied by the inverse of the divisor, its conjugate divided by its squared modulus,
  //!     without scaling. If the divisor is infinite or its squared modulus overflows, the result is 0. If the squared
  //!     modulus underflows, the result loses accuracy, then has infinite or NaN parts. Neither happens if the modulus
  //!     of the divisor is between `1e-153` and `1e154` in double precision, or between `1e-18` and `1e19` in single
  //!     precision.
  //!   * If the divisor is zero, each component of the first argument is divided by zero, as by the operator `/`.
  //!
  //!  @groupheader{Example}
  //!  @godbolt{doc/div.cpp}
  //======================================================================================================================
  inline constexpr auto div = eve::functor<div_t>;
  //======================================================================================================================
  //! @}
  //======================================================================================================================
}

namespace kyosu::_
{
  template<eve::callable_options O, concepts::cayley_dickson_like T0>
  constexpr auto div_(KYOSU_DELAY(), O const&, T0 const& v0) noexcept
  {
    return v0;
  }

  template<eve::callable_options O, concepts::cayley_dickson_like T0, concepts::cayley_dickson_like... Ts>
  constexpr auto div_(KYOSU_DELAY(), O const& o, T0 const& t0, Ts const&... ts) noexcept
  {
    using r_t = as_cayley_dickson_t<T0, Ts...>;
    if constexpr (concepts::real<r_t>) return eve::div(t0, ts...);
    else if constexpr (sizeof...(Ts) == 0) return t0;
    else
    {
      auto p = kyosu::mul[o](ts...);
      auto r = kyosu::mul[o](t0, if_else(is_infinite(p), eve::zero, conj(p)) / sqr_abs(p));
      auto z = is_eqz(p);
      if (eve::none(z)) return r;
      else return if_else(z, r_t{kyosu::convert(t0, eve::as<eve::element_type_t<r_t>>())} / real(p), r);
    }
  }

  template<eve::conditional_expr C, eve::callable_options O, typename T0, typename... Ts>
  constexpr auto div_(KYOSU_DELAY(), C const& cond, O const&, T0 const& v0, Ts const&... vs) noexcept
  {
    expected_result_t<eve::div, T0, Ts...> that(v0);
    ((that = div(that, vs)), ...);
    return eve::_::mask_op(cond, eve::_::return_2nd, v0, that);
  }
}
