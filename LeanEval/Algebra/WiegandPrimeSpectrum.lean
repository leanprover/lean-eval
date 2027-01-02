import Mathlib
import EvalTools.Markers

/-!
# Wiegand's Conjecture on Prime Spectra

This module formalizes Theorem 2.9 (resolving R. Wiegand's 1986 conjecture) from
Hwankoo Kim, "Wiegand's conjecture on prime spectra of two-dimensional domains of
finite type over ℤ", arXiv:2612.50498v1 (31 December 2026).

Theorem 2.9: Let A be a two-dimensional domain of finite type over ℤ. Then Spec A is
order-isomorphic and homeomorphic to Spec ℤ[X].
-/

namespace WiegandPrimeSpectrum

/-- Wiegand's conjecture (Hwankoo Kim, arXiv:2612.50498v1, Theorem 2.9):
the prime spectrum of every two-dimensional integral domain of finite type over ℤ
is order-isomorphic and homeomorphic to the prime spectrum of ℤ[X]. -/
@[eval_problem]
theorem wiegand_conjecture_prime_spectrum (A : Type*) [CommRing A] [IsDomain A]
    [Algebra.FiniteType ℤ A] (hdim : ringKrullDim A = 2) :
    ∃ e : PrimeSpectrum A ≃ₜ PrimeSpectrum (Polynomial ℤ),
      ∀ p q : PrimeSpectrum A, p ≤ q ↔ e p ≤ e q := by
  sorry

end WiegandPrimeSpectrum
