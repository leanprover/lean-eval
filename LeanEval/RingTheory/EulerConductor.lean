import Mathlib
import EvalTools.Markers

/-!
# Noncontainment of the colon ideal `I : f` in `(I, f)`

Yizhi Zhang and Huaiqing Zuo, *The Hassanzadeh–Nasrollah Nejad–Simis Conjecture on
Euler Conductors*, arXiv:2610.09833v1 (7 October 2026), Theorem 1.2, proved as
Theorem 5.1.

> **Theorem 1.2.** Let `k` be a field of characteristic zero, let `R` be a commutative
> `k`-algebra, and let `I ⊊ R` be an ideal such that `A = R/I` is Noetherian. If
> `a = [f] ∈ A` is nilpotent and `d_{A/k} a = 0`, then `I : f ⊈ (I, f)`.

The isolated hypersurface case of the Hassanzadeh–Nasrollah Nejad–Simis conjecture is
the specialization `R = k[[x₁, …, xₙ]]` and `I = J_f`, obtained later as Corollary 6.2.
-/

namespace EulerConductor

universe u v

/-- Theorem 1.2 of Zhang–Zuo (arXiv:2610.09833v1): let `k` be a field of characteristic
zero, let `R` be a commutative `k`-algebra, and let `I ⊊ R` be an ideal such that
`A = R/I` is Noetherian. If `a = [f] ∈ A` is nilpotent and `d_{A/k} a = 0`, then
`I : f ⊈ (I, f)`. -/
@[eval_problem]
theorem euler_conductor_colon_not_le
    {k : Type u} {R : Type v} [Field k] [CharZero k] [CommRing R] [Algebra k R]
    (I : Ideal R) (hI : I ≠ ⊤) [IsNoetherianRing (R ⧸ I)] (f : R)
    (hnil : IsNilpotent (Ideal.Quotient.mk I f))
    (hd : KaehlerDifferential.D k (R ⧸ I) (Ideal.Quotient.mk I f) = 0) :
    ¬ ((I : Submodule R R).colon ({f} : Set R) ≤ I ⊔ Ideal.span ({f} : Set R)) := by
  sorry

end EulerConductor
