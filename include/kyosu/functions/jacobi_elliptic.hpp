//======================================================================================================================
/*
  Kyosu - Complex Without Complexes
  Copyright: KYOSU Contributors & Maintainers
  SPDX-License-Identifier: BSL-1.0
*/
//======================================================================================================================
#pragma once
#include <kyosu/details/callable.hpp>
#include <eve/module/elliptic/jacobi_elliptic.hpp>

namespace kyosu
{

  template<typename Options>
  struct jacobi_elliptic_t : eve::strict_elementwise_callable<jacobi_elliptic_t,
                                                              Options,
                                                              eve::modular_option,
                                                              eve::eccentric_option,
                                                              eve::threshold_option>
  {
    template<concepts::complex_like T0, concepts::real T1>
    KYOSU_ABI constexpr auto operator()(T0 a, T1 b) const noexcept
      -> decltype(eve::zip(complexify_t<T0>(), complexify_t<T0>(), complexify_t<T0>()))
    {
      if constexpr (concepts::real<T0>) return (*this)(kyosu::complex(a), b);
      else return KYOSU_CALL(a, b);
    }

    KYOSU_CALLABLE_OBJECT(jacobi_elliptic_t, jacobi_elliptic_);
  };

  //======================================================================================================================
  //! @defgroup kyosu_jacobi_elliptic kyosu::jacobi_elliptic
  //! @ingroup kyosu_complex
  //! @brief Computes the Jacobi elliptic functions sn, cn, and dn.
  //! @{
  //!   @var  jacobi_elliptic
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
  //!     template<kyosu::concepts::complex_like Z, kyosu::concepts::real U>
  //!     constexpr auto jacobi_elliptic(Z z, U modulus) noexcept;                              // 1
  //!     template<kyosu::concepts::complex_like Z, kyosu::concepts::real U>
  //!     constexpr auto jacobi_elliptic[eccentric](Z z, U m) noexcept;                         // 2
  //!     template<kyosu::concepts::complex_like Z, kyosu::concepts::real U>
  //!     constexpr auto jacobi_elliptic[modular](Z z, U alpha) noexcept;                       // 3
  //!     constexpr auto jacobi_elliptic[threshold = tol](/*any of the above overloads*/) noexcept; // 4
  //!   }
  //!   @endcode
  //!
  //!   **Parameters**
  //!
  //!     * `z`: argument, real or complex.
  //!     * `modulus`: elliptic modulus \f$k\f$, with \f$|k| \le 1\f$.
  //!     * `m`: parameter \f$m = k^2\f$.
  //!     * `alpha`: modular angle \f$\alpha\f$ in radians, with \f$k = \sin\alpha\f$.
  //!     * `tol`: absolute tolerance of the arithmetic-geometric mean iteration, by default the
  //!       [epsilon](@ref eve::epsilon) of the largest second argument.
  //!
  //!   **Return value**
  //!
  //!     1. The kumi::tuple of \f$\mathrm{sn}(z, k)\f$, \f$\mathrm{cn}(z, k)\f$, and \f$\mathrm{dn}(z, k)\f$, as
  //!        complex values.
  //!     2. The same functions for \f$k = \sqrt{m}\f$.
  //!     3. The same functions for \f$k = \sin\alpha\f$.
  //!     4. The functions computed to the tolerance `tol`.
  //!
  //!  @note
  //!    * The modulus, the parameter, and the modular angle are taken in absolute value.
  //!    * For \f$|k| > 1\f$, the result is NaN.
  //!    * The plain call takes the modulus, as [eve::jacobi_elliptic](@ref eve::jacobi_elliptic) does.
  //!
  //!  @groupheader{External references}
  //!   *  [DLMF: Jacobian Elliptic Functions](https://dlmf.nist.gov/22.2)
  //!   *  [Wolfram MathWorld: Jacobi Elliptic Functions](https://mathworld.wolfram.com/JacobiEllipticFunctions.html)
  //!   *  [Wikipedia: Jacobi elliptic functions](https://en.wikipedia.org/wiki/Jacobi_elliptic_functions)
  //!
  //!  @groupheader{Example}
  //!  @godbolt{doc/jacobi_elliptic.cpp}
  //======================================================================================================================
  inline constexpr auto jacobi_elliptic = eve::functor<jacobi_elliptic_t>;
  //======================================================================================================================
  //! @}
  //======================================================================================================================
}

namespace kyosu::_
{
  template<typename Z, typename M, eve::callable_options O>
  constexpr auto jacobi_elliptic_(KYOSU_DELAY(), O const& o, Z u, M m) noexcept
  {
    auto tol = [&]() {
      if constexpr (O::contains(eve::threshold)) return o[eve::threshold].value(m);
      else return eve::epsilon(eve::maximum(eve::abs(m)));
    }();
    m = eve::abs(m);
    if (O::contains(eve::modular)) m = eve::sin(m);
    else if (O::contains(eve::eccentric)) m = eve::sqrt(m);
    auto [phi, psi] = u;
    auto [s, c, d] = eve::jacobi_elliptic[eve::threshold = tol](phi, m);
    if (eve::all(is_real(u))) return eve::zip(kyosu::complex(s), kyosu::complex(c), kyosu::complex(d));
    auto m2 = eve::sqr(m);
    auto mc = eve::sqrt(eve::oneminus(m2));
    auto [s1, c1, d1] = eve::jacobi_elliptic[eve::threshold = tol](psi, mc);
    auto idelta = kyosu::rec(eve::fam(eve::sqr(c1), m2, eve::sqr(s * s1)));
    auto ds1 = d * s1;
    auto sn = complex(s * d1, c * ds1 * c1) * idelta;
    auto cn = complex(c * c1, -s * ds1 * d1) * idelta;
    auto dn = complex(d * c1 * d1, -m2 * s * c * s1) * idelta;
    return eve::zip(sn, cn, dn);
  }
}
