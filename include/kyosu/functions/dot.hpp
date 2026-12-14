//======================================================================================================================
/*
  Kyosu - Complex Without Complexes
  Copyright: KYOSU Contributors & Maintainers
  SPDX-License-Identifier: BSL-1.0
*/
//======================================================================================================================
#pragma once
#include <kyosu/details/callable.hpp>
#include <kyosu/types/tuple.hpp>
#include <kyosu/functions/mul.hpp>

namespace kyosu
{
  template<typename Options>
  struct dot_t : kyosu::strict_tuple_callable<dot_t, Options, raw_option, pedantic_option, eve::kahan_option>
  {
    template<typename... Ts> struct result;
    template<concepts::cayley_dickson_like... Ts>
    requires(!(concepts::real<Ts> && ...))
    struct result<Ts...> : as_cayley_dickson<Ts...>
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
    requires(kumi::size_v<Tup> >= 2)
    {
      return KYOSU_CALL(t);
    }

    template<eve::non_empty_product_type Tup1, eve::non_empty_product_type Tup2>
    requires(eve::same_lanes_or_scalar_tuple<Tup1> && eve::same_lanes_or_scalar_tuple<Tup2> &&
             !concepts::cayley_dickson_like<Tup1> && !concepts::cayley_dickson_like<Tup2>)
    KYOSU_ABI constexpr kumi::apply_traits_t<as_cayley_dickson_like, kumi::result::cat_t<Tup1, Tup2>> operator()(
      Tup1 const& t1, Tup2 const& t2) const noexcept
    {
      return EVE_DISPATCH_CALL(t1, t2);
    }

    KYOSU_CALLABLE_OBJECT(dot_t, dot_);
  };

  //======================================================================================================================
  //! @defgroup kyosu_dot kyosu::dot
  //! @ingroup kyosu_agnostic
  //! @brief Computes the elementwise dot product of two sequences of arguments, with the second sequence conjugated.
  //! @{
  //!   @var dot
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
  //!      constexpr auto dot(auto... zs)                                noexcept; // 1
  //!      constexpr auto dot(eve::non_empty_product_type auto zs)       noexcept; // 2
  //!      constexpr auto dot(eve::non_empty_product_type auto xs,
  //!                         eve::non_empty_product_type auto ys)       noexcept; // 3
  //!      constexpr auto dot[kahan](/*any of the above overloads*/)     noexcept; // 4
  //!   }
  //!   @endcode
  //!
  //!   **Parameters**
  //!
  //!     * `zs`: the values `xs`, followed by as many values `ys`.
  //!     * `xs`, `ys`: tuples of values.
  //!
  //!   **Return value**
  //!
  //!    1. The sum \f$\sum_s x_s\bar{y}_s\f$.
  //!    2. Same as 1. with the elements of a tuple.
  //!    3. Same as 1. with the elements of two tuples.
  //!    4. kahan algorithms are used to improve accuracy.
  //!
  //! @note `ys` is conjugated, while `cdotc` in BLAS conjugates `xs`. If the values are complex numbers, `dot(ys, xs)`
  //!       returns the same result as `cdotc`.
  //!
  //!  @groupheader{External references}
  //!   *  [Wikipedia: Dot product](https://en.wikipedia.org/wiki/Dot_product)
  //!   *  [LAPACK: cdotc](https://www.netlib.org/lapack/explore-html/d1/dcc/group__dot.html)
  //!
  //!  @groupheader{Example}
  //!
  //!  @godbolt{doc/dot.cpp}
  //======================================================================================================================
  inline constexpr auto dot = eve::functor<dot_t>;
  //======================================================================================================================
  //! @}
  //======================================================================================================================
}

namespace kyosu::_
{
  template<concepts::cayley_dickson_like T0, concepts::cayley_dickson_like T1, eve::callable_options O>
  constexpr auto dot_(KYOSU_DELAY(), O const&, T0 z0, T1 z1) noexcept
  {
    return z0 * conj(z1);
  }

  template<typename... Ts, eve::callable_options O>
  constexpr auto dot_(KYOSU_DELAY(), O const& o, Ts... args) noexcept
  requires(sizeof...(Ts) > 3 && sizeof...(Ts) % 2 == 0)
  {
    using r_t = as_cayley_dickson_like_t<Ts...>;
    auto coeffs = eve::zip(r_t(args)...);
    auto [f, s] = kumi::split(coeffs, kumi::index<sizeof...(Ts) / 2>);
    auto tup = kumi::map([o](auto a, auto b) { return kyosu::mul[o](a, conj(b)); }, f, s);
    return add[o](tup);
  }

  template<eve::non_empty_product_type Tup1, eve::non_empty_product_type Tup2, eve::callable_options O>
  constexpr auto dot_(KYOSU_DELAY(), O const& o, Tup1 z0, Tup2 z1) noexcept
  requires(!concepts::cayley_dickson_like<Tup1> && !concepts::cayley_dickson_like<Tup2>)
  {
    auto tup = kumi::map([o](auto a, auto b) { return kyosu::mul[o](a, conj(b)); }, z0, z1);
    return add[o](tup);
  }
}
