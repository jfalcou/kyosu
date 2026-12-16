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

namespace kyosu
{
  template<typename Options>
  struct mul_t : kyosu::strict_tuple_callable<mul_t, Options, raw_option, pedantic_option, eve::kahan_option>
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

    KYOSU_CALLABLE_OBJECT(mul_t, mul_);
  };

  //======================================================================================================================
  //! @defgroup kyosu_mul kyosu::mul
  //! @ingroup kyosu_agnostic
  //! @brief `tuple_callable` computing the product of its arguments.
  //! @{
  //!   @var mul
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
  //!      constexpr auto mul(auto ... xs)                                              noexcept; // 1
  //!      constexpr auto mul(eve::non_empty_product_type auto const& tup)             noexcept; // 2
  //!      constexpr auto mul[kahan](/*any of the above overloads*/)                    noexcept; // 3
  //!
  //!      // Lanes masking
  //!      constexpr auto mul[conditional_expr auto c](/*any of the above overloads*/)  noexcept; // 4
  //!      constexpr auto mul[logical_value auto m](/*any of the above overloads*/)     noexcept; // 4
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
  //!    1. The value of the product of the arguments is returned.
  //!    2. The value of the product of the tuple elements is returned.
  //!    3. kahan algorithm is used to enhance accuracy.
  //!    4. [The operation is performed conditionnaly](@ref conditional)
  //!
  //! @note
  //!   * If all elements are real typed the result will be real typed, using a call to `eve::mul`
  //!   * The arguments are multiplied from left to right: `mul(a, b, c)` is `(a * b) * c`. The
  //!     [product of octonions](@ref math_background) is not associative, so `a * (b * c)` can differ from it.
  //!   * The product of two complex numbers is the formula \f$(a + ib)(c + id) = (ac - bd) + i(ad + bc)\f$ for every
  //!     value, without the special case that Annex G of the C standard adds for infinite operands. Both parts of the
  //!     result can be NaN where Annex G gives an infinite result.
  //!
  //!  @groupheader{Example}
  //!  @godbolt{doc/mul.cpp}
  //======================================================================================================================
  inline constexpr auto mul = eve::functor<mul_t>;
  //======================================================================================================================
  //! @}
  //======================================================================================================================
}
namespace kyosu::_
{
  struct mul_kahan_t
  {
    static auto k(auto a, auto b, auto c, auto d)
    {
      auto w = c * d;
      auto e = eve::fms(c, d, w);
      auto f = eve::fma(a, b, w);
      return f + e;
    };

    static auto call(auto v0, auto v1)
    {
      auto [aa, bb] = v0;
      auto [cc, dd] = v1;
      auto r = k(aa, cc, -bb, dd);
      auto i = k(aa, dd, bb, cc);
      return complex(r, i);
    };
  };

  template<eve::callable_options O, concepts::cayley_dickson_like T0>
  constexpr auto mul_(KYOSU_DELAY(), O const&, T0 const& v0) noexcept
  {
    return v0;
  }

  template<eve::callable_options O, concepts::cayley_dickson_like T0, concepts::cayley_dickson_like... Ts>
  constexpr auto mul_(KYOSU_DELAY(), O const& o, T0 const& t0, Ts const&... ts) noexcept
  {
    using r_t = as_cayley_dickson_t<T0, Ts...>;
    if constexpr (concepts::real<r_t>) return eve::mul(t0, ts...);
    else if constexpr (sizeof...(Ts) == 0) return t0;
    else if constexpr (sizeof...(Ts) == 1)
    {
      if constexpr (O::contains(eve::kahan) && concepts::complex<r_t>)
      {
        return mul_kahan_t::call(t0, ts...);
      }
      else return t0 * (ts * ...);
    }
    else
    {
      r_t that(t0);
      ((that = mul[o](that, ts)), ...);
      return that;
    }
  }

  template<eve::conditional_expr C, eve::callable_options O, typename T0, typename... Ts>
  constexpr auto mul_(KYOSU_DELAY(), C const& cond, O const&, T0 const& v0, Ts const&... vs) noexcept
  {
    expected_result_t<kyosu::mul, T0, Ts...> that(v0);
    ((that = mul(that, vs)), ...);
    return eve::_::mask_op(cond, eve::_::return_2nd, v0, that);
  }
}
