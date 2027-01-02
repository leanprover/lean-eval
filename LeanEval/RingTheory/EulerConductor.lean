import Mathlib
import EvalTools.Markers

/-!
# The Hassanzadeh–Nasrollah Nejad–Simis conjecture on Euler conductors

Let `k` be a field of characteristic zero and `f ∈ (x₁, …, xₙ)² ⊆ k[[x₁, …, xₙ]]` an isolated
hypersurface singularity, so that the Jacobian ideal `J_f` is primary to the maximal ideal. The
Euler conductor is `J_f : f` and the Tjurina ideal is `(J_f, f)`. Hassanzadeh, Nasrollah Nejad,
and Simis conjectured that the Euler conductor is not contained in the Tjurina ideal. Yizhi Zhang
and Huaiqing Zuo proved a more general algebraic statement that implies the conjecture.

## Exact theorem quote

> **Theorem 1.2.** Let `k` be a field of characteristic zero, let `R` be a commutative `k`-algebra,
> and let `I ⊊ R` be an ideal such that `A = R/I` is Noetherian. If `a = [f] ∈ A` is nilpotent and
> `d_{A/k} a = 0`, then `I : f ⊈ (I, f)`.

## Reference
* Yizhi Zhang and Huaiqing Zuo, *The Hassanzadeh–Nasrollah Nejad–Simis Conjecture on Euler
  Conductors*, arXiv:2610.09833v1 (7 October 2026), Theorem 1.2.
-/

namespace EulerConductor

/-- **Zhang–Zuo (2026), Theorem 1.2**: Let `k` be a field of characteristic zero, let `R` be a
commutative `k`-algebra, and let `I ⊊ R` be an ideal such that `A = R/I` is Noetherian. If
`a = [f] ∈ A` is nilpotent and `d_{A/k} a = 0`, then `I : f ⊈ (I, f)`. -/
@[eval_problem]
theorem euler_conductor_colon_not_le
    {k R : Type*} [Field k] [CharZero k] [CommRing R] [Algebra k R]
    (I : Ideal R) (hI : I ≠ ⊤) [IsNoetherianRing (R ⧸ I)] (f : R)
    (hnil : IsNilpotent (Ideal.Quotient.mk I f))
    (hd : KaehlerDifferential.D k (R ⧸ I) (Ideal.Quotient.mk I f) = 0) :
    ¬ ((I : Submodule R R).colon ({f} : Set R) ≤ I ⊔ Ideal.span ({f} : Set R)) := by
  sorry

end EulerConductor
