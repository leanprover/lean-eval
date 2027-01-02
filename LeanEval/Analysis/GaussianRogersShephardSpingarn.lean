import Mathlib
import EvalTools.Markers

/-!
# The Gaussian Rogers–Shephard–Spingarn inequality

This module formalizes equation (5) of Theorem 1.1, in the case σ = -1, from:
Omar Al-Ghattas and David Gamarnik, *The Gaussian Rogers–Shephard–Spingarn inequality*,
arXiv:2612.45918v1 (29 December 2026).

Write γ_n for the standard Gaussian probability measure on ℝ^n. Theorem 1.1 (p. 2) is stated
for closed convex sets K, S with 0 in their interiors, in terms of the tilted functional
M(A) = inf over θ of ∫ x in A, exp ⟪θ, x⟫ ∂γ_n. Equation (5) is its special case for centered
K and S, meaning ∫ x in K, x ∂γ_n = 0 and ∫ x in S, x ∂γ_n = 0. It states
γ_n(K) * γ_n(S) ≤ γ_n(K ∩ S) * γ_n(closure (K - S)), where K - S = { x - y | x ∈ K, y ∈ S }
is the Minkowski difference. Closed convex centered sets of positive Gaussian measure have 0 in
their interiors, so these are the hypotheses below. The paper's characterization of the equality
case is not formalized here.
-/

namespace GaussianRogersShephardSpingarn

open MeasureTheory ProbabilityTheory
open scoped Pointwise

/-- The standard Gaussian probability measure on ℝⁿ. -/
noncomputable def stdGaussian (n : ℕ) : Measure (Fin n → ℝ) :=
  Measure.pi (fun _ : Fin n => gaussianReal 0 1)

/-- A set of positive standard Gaussian measure whose Gaussian barycenter is the origin. -/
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
