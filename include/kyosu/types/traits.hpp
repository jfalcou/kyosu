//======================================================================================================================
/*
  Kyosu - Complex Without Complexes
  Copyright : KYOSU Contributors & Maintainers
  SPDX-License-Identifier: BSL-1.0
*/
//======================================================================================================================
#pragma once

#include <eve/deps/kumi.hpp>
#include <kyosu/types/helpers.hpp>
#include <kyosu/details/decorators.hpp>
#include <eve/as.hpp>
#include <bit>

namespace kyosu
{
  template<eve::floating_scalar_value Type, unsigned int N>
  requires(N > 1 && std::has_single_bit(N))
  struct cayley_dickson;
}

namespace kyosu::_
{
  // Force a type to be looked at as a wide so we can apply wide-like type preserving semantic in type computations
  template<typename T> struct sema
  {
    using type = T;
  };
  template<typename T> struct sema<eve::logical<T>> : sema<T>
  {
  };
  template<typename T, eve::width_type N> struct sema<eve::wide<T, N>>
  {
    using type = eve::wide<eve::underlying_type_t<T>>;
  };
  template<concepts::cayley_dickson T> struct sema<T>
  {
    using type = eve::wide<eve::underlying_type_t<T>>;
  };

  template<typename T> using sema_t = typename sema<T>::type;

  // Convert a Base type to a potential wide if any appear in T...
  template<typename Base, typename... T>
  using widen = std::conditional_t<(eve::simd_value<T> || ...),
                                   eve::as_wide_t<Base, std::max({eve::width_v<T>...})>,
                                   eve::element_type_t<Base>>;
}

namespace kyosu
{
  //====================================================================================================================
  //! @defgroup kyosu_traits Cayley-Dickson traits
  //! @brief Type traits reporting on the algebra a type belongs to.
  //====================================================================================================================

  //====================================================================================================================
  //! @addtogroup kyosu_traits
  //! @{
  //====================================================================================================================

  //====================================================================================================================
  //! @defgroup kyosu_dimension_v kyosu::dimension_v
  //! @ingroup kyosu_traits
  //! @brief Number of dimensions of the algebra containing a given type.
  //! @{
  //!   @var dimension_v
  //!
  //! If `T` satisfies kyosu::concepts::cayley_dickson, evaluates to the number of dimension of the smallest
  //! Cayley-Dickson algebra in which any instance of `T` can be represented.
  //!
  //! If `T` models a value of \f$\mathbb{R}\f$, evaluates to 1.
  //!
  //! @tparam T Type to analyze.
  //====================================================================================================================
  template<typename T>
#if !defined(KYOSU_DOXYGEN_INVOKED)
  inline constexpr unsigned int dimension_v = 1;
#else
  inline constexpr unsigned int dimension_v = *implementation - defined*;
#endif

  template<concepts::cayley_dickson T>
  inline constexpr auto dimension_v<T> = eve::element_type_t<std::remove_cvref_t<T>>::static_dimension;
  //====================================================================================================================
  //! @}
  //====================================================================================================================

  template<typename T> struct as_real_type
  {
    using type = T;
  };
  template<typename T, unsigned int Dim> struct as_real_type<cayley_dickson<T, Dim>>
  {
    using type = T;
  };
  template<typename T, eve::width_type N> struct as_real_type<eve::wide<T, N>>
  {
    using type = eve::wide<typename as_real_type<T>::type, N>;
  };

  //====================================================================================================================
  //! @defgroup kyosu_as_real_type_t kyosu::as_real_type_t
  //! @ingroup kyosu_traits
  //! @brief Real type associated to a Cayley-Dickson-like type.
  //! @{
  //!   @typedef as_real_type_t
  //!
  //! If `T` is a Cayley-Dickson type, `as_real_type_t<T>` is its underlying type.
  //!
  //! If `T` is a register of Cayley-Dickson values, `as_real_type_t<T>` is the register of their underlying type, with
  //! as many lanes.
  //!
  //! Otherwise, `as_real_type_t<T>` is `T`.
  //!
  //! @tparam T Type to convert to a real type.
  //====================================================================================================================
  template<typename T> using as_real_type_t = typename as_real_type<T>::type;
  //====================================================================================================================
  //! @}
  //====================================================================================================================

  template<unsigned int Dim, typename... Ts> struct as_cayley_dickson_n;

  template<unsigned int Dim, typename... Ts>
  requires(Dim > 1 && requires(Ts... ts) { eve::add(std::declval<_::sema_t<Ts>>()...); })
  struct as_cayley_dickson_n<Dim, Ts...>
#if !defined(KYOSU_DOXYGEN_INVOKED)
    : as_cayley_dickson_n<Dim, _::widen<decltype(eve::add(std::declval<_::sema_t<Ts>>()...)), Ts...>>
#endif
  {
  };

#if !defined(KYOSU_DOXYGEN_INVOKED)
  template<unsigned int Dim, typename... Ts>
  requires(Dim > 1 && !requires(Ts... ts) { eve::add(std::declval<_::sema_t<Ts>>()...); })
  struct as_cayley_dickson_n<Dim, Ts...>
  {
  };

  template<unsigned int Dim, typename T>
  requires(Dim > 1)
  struct as_cayley_dickson_n<Dim, T>
  {
    static constexpr auto card = eve::width_v<T>;
    using cd_t = cayley_dickson<eve::as_floating_point_t<eve::underlying_type_t<T>>, Dim>;
    using type = std::conditional_t<eve::simd_value<T>, eve::wide<cd_t, card>, cd_t>;
  };

  template<typename... Ts> struct as_cayley_dickson_n<1, Ts...>
  {
  };

  template<typename... Ts>
  requires(requires { typename eve::common_value_t<_::sema_t<Ts>...>; })
  struct as_cayley_dickson_n<1, Ts...>
  {
    using type = _::widen<eve::common_value_t<_::sema_t<Ts>...>, Ts...>;
  };
#endif

  //====================================================================================================================
  //! @defgroup kyosu_as_cayley_dickson_n_t kyosu::as_cayley_dickson_n_t
  //! @ingroup kyosu_traits
  //! @brief Cayley-Dickson type of a given dimension.
  //! @{
  //!   @typedef as_cayley_dickson_n_t
  //!
  //! @tparam Dim Dimension of the Cayley-Dickson algebra to use.
  //! @tparam Ts  Types used to compute the Cayley-Dickson underlying type.
  //====================================================================================================================
  template<unsigned int Dim, typename... Ts>
  using as_cayley_dickson_n_t = typename as_cayley_dickson_n<Dim, Ts...>::type;
  //====================================================================================================================
  //! @}
  //====================================================================================================================

  template<typename... Ts>
  requires(requires(Ts... ts) { typename as_cayley_dickson_n<std::max({dimension_v<Ts>...}), Ts...>::type; })
  struct as_cayley_dickson : as_cayley_dickson_n<std::max({dimension_v<Ts>...}), Ts...>
  {
  };
}

namespace kyosu
{
  namespace _
  {
    template<typename T> using common_real = eve::as_floating_point_t<as_real_type_t<T>>;
  }

  //====================================================================================================================
  //! @defgroup kyosu_as_cayley_dickson_t kyosu::as_cayley_dickson_t
  //! @ingroup kyosu_traits
  //! @brief Cayley-Dickson type of the largest dimension among a series of types.
  //! @{
  //!   @typedef as_cayley_dickson_t
  //!
  //! If the largest kyosu::dimension_v of `Ts` is greater than 1, `as_cayley_dickson_t<Ts...>` is the Cayley-Dickson
  //! type of that dimension whose underlying type is the type of a sum of the underlying types of `Ts`.
  //!
  //! Otherwise, `as_cayley_dickson_t<Ts...>` is the common real type of `Ts`.
  //!
  //! In both cases, if one of `Ts` is a register, the result is a register with the largest number of lanes among
  //! `Ts`.
  //!
  //! @tparam Ts  Types used to compute the Cayley-Dickson underlying type.
  //====================================================================================================================
  template<typename... Ts> using as_cayley_dickson_t = typename as_cayley_dickson<Ts...>::type;
  //====================================================================================================================
  //! @}
  //====================================================================================================================

  template<auto Callable, typename... Ts>
  using expected_result_t =
    as_cayley_dickson_n_t<std::max({dimension_v<Ts>...}), decltype(Callable(std::declval<as_real_type_t<Ts>>()...))>;

  using eve::as;

  //====================================================================================================================
  //! @struct as_real
  //! @brief Lightweight type-wrapper of real value type
  //!
  //! Wraps the real type associated to `T` into a constexpr, trivially constructible empty class to optimize passing
  //! type parameters via object instead of via template parameters.
  //!
  //! @tparam T Type to wrap
  //====================================================================================================================
  template<typename T> struct as_real : as<as_real_type_t<T>>
  {
    constexpr as_real() noexcept {}
    explicit constexpr as_real(T const&) noexcept {}
  };
  //====================================================================================================================
  //!  @}
  //====================================================================================================================

  //====================================================================================================================
  //! @struct complexify
  //! @brief compute the cayley dickson type associated to a floating type or any other type.
  //!
  //! if the type is an eve::floating_value return the complex type associated else let the type as is.
  //!
  //! @tparam T Type to wrap
  //====================================================================================================================
  template<typename T> struct complexify
  {
    using type = T;
  };

  template<eve::floating_value T> struct complexify<T>
  {
    using type = kyosu::as_cayley_dickson_n_t<2, T>;
  };

  template<typename T> using complexify_t = typename complexify<T>::type;

  //====================================================================================================================
  //! @struct complexify_if
  //! @brief compute the cayley dickson type associated to a floating type or any other type.
  //!
  //! if the type is an eve::floating_value and the Option real_only is not present return the complex type associated else let the type as is.
  //!
  //! @tparam T Type to wrap
  //====================================================================================================================
  template<typename O, typename T> struct complexify_if;

  template<typename O, typename T>
  requires(requires { typename complexify<T>::type; })
  struct complexify_if<O, T>
  {
    using base = std::conditional_t<!O::contains(kyosu::real_only), complexify<T>, eve::_::always<T>>;
    using type = typename base::type;
  };

  template<typename O, typename T> using complexify_if_t = complexify_if<O, T>::type;

  //====================================================================================================================
  //! @brief Compute the cayley_dickson_like type associated to a Cayley-Dickson-like family of types
  //!
  //! @tparam Ts Types used to compute the Cayley-Dickson_like common type.
  //====================================================================================================================

  template<typename... Ts> struct as_cayley_dickson_like : as_cayley_dickson<Ts...>
  {
  };

  template<typename T, typename Ts>
  struct as_cayley_dickson_like<T, coefficients<Ts>>
    : as_cayley_dickson_like<T, kumi::apply_traits_t<as_cayley_dickson_like, Ts>>
  {
  };

  template<typename T, typename Ts>
  struct as_cayley_dickson_like<T, nodes<Ts>>
    : as_cayley_dickson_like<T, kumi::apply_traits_t<as_cayley_dickson_like, Ts>>
  {
  };

  template<concepts::real... Ts> struct as_cayley_dickson_like<Ts...> : eve::common_value<Ts...>
  {
  };
  template<typename... Ts> using as_cayley_dickson_like_t = typename as_cayley_dickson_like<Ts...>::type;

}
