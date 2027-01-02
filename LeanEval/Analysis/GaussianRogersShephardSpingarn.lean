import Mathlib
import EvalTools.Markers

/-!
# The Gaussian Rogers–Shephard–Spingarn inequality

This module formalizes Theorem 1.1 (equation (5), σ = -1) from:
Omar Al-Ghattas and David Gamarnik, *The Gaussian Rogers–Shephard–Spingarn inequality*,
arXiv:2612.45918v1 (29 December 2026).

Theorem 1.1:
"Let γ_n be the standard Gaussian probability measure on ℝ^n. For any two closed convex sets
K, S ⊆ ℝ^n of positive Gaussian measure that are centered (i.e. ∫ x in K, x ∂γ_n = 0 and
∫ x in S, x ∂γ_n = 0), γ_n(K) * γ_n(S) ≤ γ_n(K ∩ S) * γ_n(closure (K - S)),
where K - S = { x - y | x ∈ K, y ∈ S } is the Minkowski difference."
-/

namespace GaussianRogersShephardSpingarn

open MeasureTheory ProbabilityTheory
open scoped Pointwise

/-- The standard Gaussian probability measure on ℝⁿ. -/
noncomputable def stdGaussian (n : ℕ) : Measure (Fin n → ℝ) :=
  Measure.pi (fun _ : Fin n => gaussianReal 0 1)

/-- Predicate for a set being centered with respect to the standard Gaussian measure. -/
def IsGaussianCentered {n : ℕ} (A : Set (Fin n → ℝ)) : Prop :=
  0 < stdGaussian n A ∧ ∫ x in A, x ∂(stdGaussian n) = 0

/--
The Gaussian Rogers–Shephard–Spingarn inequality:
For centered closed convex sets K and S in ℝⁿ, the product of their Gaussian measures
is bounded by the product of the Gaussian measure of their intersection and the
Gaussian measure of the closure of their Minkowski difference.
-/
@[eval_problem]
theorem gaussian_rogers_shephard_spingarn (n : ℕ) (K S : Set (Fin n → ℝ))
    (hK_closed : IsClosed K) (hS_closed : IsClosed S)
    (hK_conv : Convex ℝ K) (hS_conv : Convex ℝ S)
    (hK_cent : IsGaussianCentered K) (hS_cent : IsGaussianCentered S) :
    stdGaussian n K * stdGaussian n S ≤
      stdGaussian n (K ∩ S) * stdGaussian n (closure (K - S)) := by
  sorry

end GaussianRogersShephardSpingarn
