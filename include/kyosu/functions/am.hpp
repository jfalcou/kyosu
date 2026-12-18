//======================================================================================================================
/*
  Kyosu - Complex Without Complexes
  Copyright: KYOSU Contributors & Maintainers
  SPDX-License-Identifier: BSL-1.0
*/
//======================================================================================================================
#pragma once
#include <kyosu/details/callable.hpp>
#include <kyosu/functions/jacobi_elliptic.hpp>
#include <eve/module/elliptic/ellint_1.hpp>
#include <eve/module/elliptic/am.hpp>
#include <kyosu/functions/sqr.hpp>

namespace kyosu
{

  template<typename Options>
  struct am_t : eve::strict_elementwise_callable<am_t,
                                                 Options,
                                                 raw_option,
                                                 pedantic_option,
                                                 eve::modular_option,
                                                 eve::eccentric_option,
                                                 eve::threshold_option>
  {
    template<concepts::complex_like T0, concepts::real T1>
    KYOSU_ABI constexpr auto operator()(T0 a, T1 b) const noexcept -> complexify_t<decltype(a + b)>
    {
      if constexpr (concepts::real<T0>) return (*this)(kyosu::complex(a), b);
      else return KYOSU_CALL(a, b);
    }

    KYOSU_CALLABLE_OBJECT(am_t, am_);
  };

  //======================================================================================================================
  //! @defgroup kyosu_am kyosu::am
  //! @ingroup kyosu_complex
  //! @brief Computes Jacobi's Amplitude function.
  //! @{
  //!   @var  am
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
  //!     constexpr auto am(Z z, U modulus) noexcept;                              // 1
  //!     template<kyosu::concepts::complex_like Z, kyosu::concepts::real U>
  //!     constexpr auto am[eccentric](Z z, U m) noexcept;                         // 2
  //!     template<kyosu::concepts::complex_like Z, kyosu::concepts::real U>
  //!     constexpr auto am[modular](Z z, U alpha) noexcept;                       // 3
  //!     constexpr auto am[threshold = tol](/*any of the above overloads*/) noexcept; // 4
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
  //!     1. The Jacobi amplitude \f$\mathrm{am}(z, k) = \int_0^z \mathrm{dn}(t, k)\,\mathrm{d}t\f$, integrated along the
  //!        segment from 0 to \f$z\f$, as a complex value. For a real \f$z\f$ between \f$-K(k)\f$ and \f$K(k)\f$, it is
  //!        the \f$\phi\f$ such that \f$F(\phi, k) = z\f$.
  //!     2. The same amplitude for \f$k = \sqrt{m}\f$.
  //!     3. The same amplitude for \f$k = \sin\alpha\f$.
  //!     4. The amplitude computed to the tolerance `tol`.
  //!
  //!  @note
  //!    * The modulus, the parameter, and the modular angle are taken in absolute value.
  //!    * For \f$|k| > 1\f$, the result is NaN.
  //!    * The plain call takes the modulus, as [eve::am](@ref eve::am) does.
  //!
  //!  @groupheader{External references}
  //!   *  [DLMF: Jacobi Amplitude](https://dlmf.nist.gov/22.16)
  //!   *  [Wolfram MathWorld: Jacobi Amplitude](https://mathworld.wolfram.com/JacobiAmplitude.html)
  //!   *  [Wikipedia: Jacobi elliptic functions](https://en.wikipedia.org/wiki/Jacobi_elliptic_functions)
  //!
  //!  @groupheader{Example}
  //!  @godbolt{doc/am.cpp}
  //======================================================================================================================
  inline constexpr auto am = eve::functor<am_t>;
  //======================================================================================================================
  //! @}
  //======================================================================================================================
}

namespace kyosu::_
{
  template<typename Z, typename M, eve::callable_options O>
  constexpr auto am_(KYOSU_DELAY(), O const& o, Z u, M m) noexcept
  {
    auto tol = [&]() {
      if constexpr (O::contains(eve::threshold)) return o[eve::threshold].value(m);
      else return eve::epsilon(eve::maximum(eve::abs(m)));
    }();
    m = eve::abs(m);
    if (O::contains(eve::modular)) m = eve::sin(m);
    else if (O::contains(eve::eccentric)) m = eve::sqrt(m);
    if (eve::all(is_real(u))) return kyosu::complex(eve::am(kyosu::real(u), m));

    auto [phi, psi] = u;
    auto [s, c, d] = eve::jacobi_elliptic[eve::threshold = tol](phi, m);
    auto mc = eve::sqrt(eve::oneminus(eve::sqr(m)));
    auto [s1, c1, d1] = eve::jacobi_elliptic[eve::threshold = tol](psi, mc);
    auto x0 = s * d1;
    auto x1 = c * c1;
    auto y = s1 * d;
    auto km = eve::ellint_1(m);
    auto nx = eve::floor((phi + 2 * km) / (4 * km));
    return kyosu::complex(eve::atan2[eve::pedantic](x0, x1), eve::atanh(y)) + eve::two_pi(as(phi)) * nx;
  }
}
