import Mathlib
import EvalTools.Markers

/-!
# Herrero's Conjecture and Distance from Hyponormal Operators to Nilpotents (Yang)

In his 1982 monograph *Approximation of Hilbert Space Operators* (Conjecture 2.29), Domingo A.
Herrero conjectured a quantitative lower bound on the operator-norm distance from a normal (or
more generally hyponormal) operator `A` on a complex Hilbert space `H` to the set of nilpotent
operators of order at most `m`.

Shanshan Yang proved the sharp inequality
`‖A‖² ≤ m * ‖A - T‖² + (m - 1) * η(A)` for all `A, T ∈ ℬ(H)` with `T ^ m = 0`, where
`η(A) = ‖(A A^* - A^* A)_+‖`. For every hyponormal operator `A` (i.e., `η(A) = 0`,
equivalently `‖A^* x‖ ≤ ‖A x‖` for all `x ∈ H`), this yields
`‖A - T‖ ≥ ‖A‖ / √m`, resolving Herrero's Conjecture 2.29 with the optimal constant `C = 1`.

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

/-- **Yang (2026), Theorem 1.1 (hyponormal case / Herrero's Conjecture 2.29)**: For every complex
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
