import Mathlib
import EvalTools.Markers

/-!
# Herrero's Conjecture and Distance from Hyponormal Operators to Nilpotents (Yang)

In *Approximation of Hilbert Space Operators, Vol. I* (2nd ed., 1989, Conjecture 2.29), Domingo
A. Herrero conjectured that there is a constant `C > 0`, independent of `d`, such that every
normal `d × d` complex matrix of norm one has operator-norm distance at least `C / √d` from the
set of nilpotent `d × d` matrices.

Shanshan Yang proved the inequality
`‖A‖² ≤ m * ‖A - T‖² + (m - 1) * η(A)` for all `A, T ∈ ℬ(H)` with `T ^ m = 0`, where
`η(A) = ‖(A A^* - A^* A)_+‖` (the coefficients `m` and `m - 1` are individually optimal when
`2 ≤ m ≤ dim H`). For every hyponormal operator `A` (i.e., `η(A) = 0`, equivalently
`‖A^* x‖ ≤ ‖A x‖` for all `x ∈ H`), this yields `‖A - T‖ ≥ ‖A‖ / √m`. Taking `H = ℂ^d`, `m = d`
and `A` normal proves Herrero's Conjecture 2.29 with `C = 1`, which is optimal by the `d = 2`
equality case (Yang, Corollary 2.2).

## Reference
* Shanshan Yang, *Herrero's conjecture and the distance from self-adjoint matrices to nilpotents*,
  arXiv:2612.45082v1 (28 December 2026), Theorem 1.1.
-/

namespace HerreroNilpotentDistance

/-- A bounded linear operator `A : H →L[ℂ] H` on a complex Hilbert space is *hyponormal* if
`‖A^* x‖ ≤ ‖A x‖` for all `x : H` (equivalently, `A^* A - A A^* ≥ 0`). -/
def IsHyponormal {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    (A : H →L[ℂ] H) : Prop :=
  ∀ x : H, ‖ContinuousLinearMap.adjoint A x‖ ≤ ‖A x‖

/-- **Yang (2026), Theorem 1.1 (hyponormal case; implies Herrero's Conjecture 2.29)**: For every complex
Hilbert space `H`, positive integer `m ≥ 1`, hyponormal bounded linear operator
`A : H →L[ℂ] H`, and nilpotent bounded linear operator `T : H →L[ℂ] H` satisfying `T ^ m = 0`,
we have `‖A‖ / √m ≤ ‖A - T‖`. -/
@[eval_problem]
theorem herrero_hyponormal_nilpotent_distance
    {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    (m : ℕ) (hm : 1 ≤ m) (A T : H →L[ℂ] H)
    (hA : IsHyponormal A) (hT : T ^ m = 0) :
    ‖A‖ / Real.sqrt (m : ℝ) ≤ ‖A - T‖ := by
  sorry

end HerreroNilpotentDistance
