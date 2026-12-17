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
#include <eve/module/elliptic/ellint_2.hpp>

namespace kyosu
{

  template<typename Options>
  struct ellint_fe_t : eve::strict_elementwise_callable<ellint_fe_t,
                                                        Options,
                                                        eve::modular_option,
                                                        eve::eccentric_option,
                                                        eve::threshold_option>
  {
    template<eve::floating_value T0, eve::floating_value T1>
    KYOSU_ABI constexpr auto operator()(T0 a, T1 b) const noexcept
    {
      auto modulus = eve::abs(b);
      if constexpr (Options::contains(eve::modular)) modulus = eve::sin(modulus);
      else if constexpr (Options::contains(eve::eccentric)) modulus = eve::sqrt(modulus);
      return eve::zip(eve::ellint_1(a, modulus), eve::ellint_2(a, modulus));
    }

    template<concepts::complex T0, concepts::real T1>
    KYOSU_ABI constexpr auto operator()(T0 a, T1 b) const noexcept -> decltype(eve::zip(T0(), T0()))
    {
      return KYOSU_CALL(a, b);
    }

    KYOSU_CALLABLE_OBJECT(ellint_fe_t, ellint_fe_);
  };

  //======================================================================================================================
  //! @defgroup kyosu_ellint_fe kyosu::ellint_fe
  //! @ingroup kyosu_complex
  //! @brief Computes the incomplete elliptic integrals of the first and of the second kind.
  //! @{
  //!   @var  ellint_fe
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
  //!     constexpr auto ellint_fe(Z z, U modulus) noexcept;                // 1
  //!     template<kyosu::concepts::complex_like Z, kyosu::concepts::real U>
  //!     constexpr auto ellint_fe[eccentric](Z z, U m) noexcept;           // 2
  //!     template<kyosu::concepts::complex_like Z, kyosu::concepts::real U>
  //!     constexpr auto ellint_fe[modular](Z z, U alpha) noexcept;         // 3
  //!   }
  //!   @endcode
  //!
  //!   **Parameters**
  //!
  //!     * `z`: amplitude \f$\phi\f$, real or complex.
  //!     * `modulus`: elliptic modulus \f$k\f$, with \f$|k| \le 1\f$.
  //!     * `m`: parameter \f$m = k^2\f$.
  //!     * `alpha`: modular angle \f$\alpha\f$ in radians, with \f$k = \sin\alpha\f$.
  //!
  //!   **Return value**
  //!
  //!     1. The kumi::tuple of \f$F(\phi, k) = \int_0^{\phi} \frac{\mathrm{d}t}{\sqrt{1-k^2\sin^2 t}}\f$ and
  //!        \f$E(\phi, k) = \int_0^{\phi} \sqrt{1-k^2\sin^2 t}\,\mathrm{d}t\f$, real for a real `z` and complex
  //!        otherwise.
  //!     2. The same pair for \f$k = \sqrt{m}\f$.
  //!     3. The same pair for \f$k = \sin\alpha\f$.
  //!
  //!  @note
  //!    * The modulus, the parameter, and the modular angle are taken in absolute value.
  //!    * For a complex \f$\phi\f$, \f$F\f$ and \f$E\f$ are the analytic continuations of the integrals, with
  //!      \f$F(\phi + n\pi, k) = F(\phi, k) + 2nK(k)\f$ and \f$E(\phi + n\pi, k) = E(\phi, k) + 2nE(k)\f$.
  //!    * For \f$|k| > 1\f$, the result has NaN parts.
  //!    * The plain call takes the modulus, as [eve::ellint_1](@ref eve::ellint_1) does.
  //!
  //!  @groupheader{External references}
  //!   *  [DLMF: Legendre Integrals](https://dlmf.nist.gov/19.2#ii)
  //!   *  [Wolfram Functions: EllipticF](https://functions.wolfram.com/EllipticIntegrals/EllipticF/)
  //!   *  [Wolfram Functions: EllipticE](https://functions.wolfram.com/EllipticIntegrals/EllipticE/)
  //!   *  [Wikipedia: Elliptic integral](https://en.wikipedia.org/wiki/Elliptic_integral)
  //!
  //!  @groupheader{Example}
  //!  @godbolt{doc/ellint_fe.cpp}
  //======================================================================================================================
  inline constexpr auto ellint_fe = eve::functor<ellint_fe_t>;
  //======================================================================================================================
  //! @}
  //======================================================================================================================
}

namespace kyosu::_
{
  template<typename Z, typename M, eve::callable_options O>
  constexpr auto ellint_fe_(KYOSU_DELAY(), O const& o, Z u, M m) noexcept -> decltype(eve::zip(Z(), Z()))
  {
    if constexpr (!std::same_as<eve::underlying_type_t<Z>, eve::underlying_type_t<M>>)
      return ellint_fe[o](u, eve::convert(m, as<eve::underlying_type_t<Z>>()));
    else
    {
      m = eve::abs(m);
      if (O::contains(eve::modular)) m = eve::sin(m);
      else if (O::contains(eve::eccentric)) m = eve::sqrt(m);
      auto [phi, psi] = u;

      if (eve::all(is_real(u)))
        return eve::zip(kyosu::complex(eve::ellint_1(phi, m)), kyosu::complex(eve::ellint_2(phi, m)));
      auto m2 = eve::sqr(m);
      auto thresh = eve::eps(eve::as(phi));
      phi = if_else(eve::abs(phi) < thresh, thresh, phi); //avoiding singularity at 0

      auto b =
        -(eve::sqr(eve::cot(phi)) + m2 * eve::sqr(eve::sinh(psi) * eve::csc(phi)) - 1 + m2); //*eve::half(eve::as(phi));
      auto c = -(1 - m2) * eve::sqr(eve::cot(phi));
      auto X1 = -b / 2 + eve::sqrt(eve::sqr(b) / 4 - c);
      auto lambda = eve::acot(eve::sqrt(X1));
      auto mu = eve::atan(rec(m) * eve::sqrt(eve::dec(eve::sqr(tan(phi) * eve::cot(lambda)))));

      //  change of variables taking into account periodicity ceil to the right
      lambda = eve::sign_alternate(eve::floor(2 * phi * eve::inv_pi(eve::as(phi)))) * lambda +
               eve::pi(eve::as(phi)) *
                 eve::ceil(phi / eve::pi(eve::as(phi)) - eve::half(eve::as(phi)) + eve::eps(eve::as(phi)));
      mu = eve::sign(psi) * mu;
      auto mc = eve::sqrt(eve::oneminus(m2));
      lambda = if_else(is_real(u), phi, lambda);
      auto f1 = eve::ellint_1(lambda, m);
      auto e1 = eve::ellint_2(lambda, m);
      auto f2 = eve::ellint_1(mu, mc);
      auto e2 = eve::ellint_2(mu, mc);
      f1 = if_else(is_imag(u), zero, f1);
      e2 = if_else(is_eqz(mu), zero, e2);

      auto f = kyosu::complex(f1, f2);

      auto [sin_lam, cos_lam] = eve::sincos(lambda);
      auto [sin_mu, cos_mu] = eve::sincos(mu);
      auto sin_mu2 = eve::sqr(sin_mu);
      auto sin_lam2 = eve::sqr(sin_lam);
      auto b1 = m2 * sin_lam * cos_lam * sin_mu2 * eve::sqrt(eve::oneminus(m2 * sin_lam2));
      auto b2 = sin_mu * cos_mu * (1 - m2 * sin_lam2) * eve::sqrt(1 - oneminus(m2) * sin_mu2);
      auto b3 = eve::sqr(cos_mu) + m2 * sin_lam2 * sin_mu2;
      auto e = kyosu::complex(b1, b2) / b3;
      e += kyosu::complex(e1, if_else(is_real(u), zero, f2 - e2));
      kyosu::real(e) = if_else(is_imag(u), zero, real(e));

      auto test = eve::maxabs(phi, psi) < eve::eps(eve::as(kyosu::real(u)));
      if (eve::any(test))
      {
        f = if_else(test, u, f);
        e = if_else(test, u, e);
      }
      return eve::zip(f, e);
    }
  }
}
