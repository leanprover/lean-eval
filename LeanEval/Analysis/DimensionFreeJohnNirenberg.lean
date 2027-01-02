import Mathlib
import EvalTools.Markers

/-!
# The dimension-free John–Nirenberg inequality

This module formalizes Theorem 2 from:
Xinyuan Xie, *The John–Nirenberg inequality is dimension-free*,
arXiv:2612.49131v2 (31 December 2026).

Theorem 2:
"There exists an absolute constant c > 0 such that for any positive integer n, any cube Q ⊂ ℝ^n,
any f ∈ BMO(Q) with ‖f‖_{BMO(Q)} > 0, and any t > 0, we have
  |{x ∈ Q : |f(x) - f_Q| > t}| / |Q| ≤ 2 * exp(-c * t / ‖f‖_{BMO(Q)}),
where we can take c = 2^{-759} / (43 e)."
-/

namespace DimensionFreeJohnNirenberg

open MeasureTheory

/-- The closed axis-aligned cube in `ℝⁿ` with lower corner `x₀` and side length `r`. -/
def axisCube {n : ℕ} (x₀ : Fin n → ℝ) (r : ℝ) : Set (Fin n → ℝ) :=
  Set.pi Set.univ (fun i => Set.Icc (x₀ i) (x₀ i + r))

/-- The average value `f_R = |R|⁻¹ ∫_R f` of `f` over `R` with respect to Lebesgue measure. -/
noncomputable def cubeMean {n : ℕ} (f : (Fin n → ℝ) → ℝ) (R : Set (Fin n → ℝ)) : ℝ :=
  (volume.real R)⁻¹ * ∫ x in R, f x

/-- The mean oscillation `|R|⁻¹ ∫_R |f - f_R|` of `f` over `R`. -/
noncomputable def meanOsc {n : ℕ} (f : (Fin n → ℝ) → ℝ) (R : Set (Fin n → ℝ)) : ℝ :=
  (volume.real R)⁻¹ * ∫ x in R, |f x - cubeMean f R|

/-- The set of mean oscillations of `f` over all positive-side-length subcubes `R ⊆ Q`
with sides parallel to those of `Q`. -/
def subcubeOscs {n : ℕ} (f : (Fin n → ℝ) → ℝ) (Q : Set (Fin n → ℝ)) : Set ℝ :=
  {osc | ∃ (y : Fin n → ℝ) (s : ℝ), 0 < s ∧ axisCube y s ⊆ Q ∧ osc = meanOsc f (axisCube y s)}

/-- The BMO seminorm `‖f‖_{BMO(Q)} = sup_{R ⊆ Q} |R|⁻¹ ∫_R |f - f_R|`. -/
noncomputable def bmoNorm {n : ℕ} (f : (Fin n → ℝ) → ℝ) (Q : Set (Fin n → ℝ)) : ℝ :=
  sSup (subcubeOscs f Q)

/-- Predicate stating that `f ∈ BMO(Q)`: `f` is integrable on `Q` and its mean oscillations
over subcubes of `Q` are uniformly bounded above. -/
def InBMO {n : ℕ} (f : (Fin n → ℝ) → ℝ) (Q : Set (Fin n → ℝ)) : Prop :=
  IntegrableOn f Q volume ∧ BddAbove (subcubeOscs f Q)

/--
The dimension-free John–Nirenberg inequality (Xie 2026, Theorem 2):
There exists an absolute constant `c > 0` independent of the dimension `n` such that for every
positive integer `n`, every cube `Q ⊂ ℝⁿ`, every `f ∈ BMO(Q)` with `‖f‖_{BMO(Q)} > 0`,
and every `t > 0`,
`|{x ∈ Q : |f(x) - f_Q| > t}| / |Q| ≤ 2 * exp(-c * t / ‖f‖_{BMO(Q)})`.
-/
@[eval_problem]
theorem dimension_free_john_nirenberg :
    ∃ c : ℝ, 0 < c ∧ ∀ (n : ℕ) (_hn : 0 < n) (x₀ : Fin n → ℝ) (r : ℝ) (_hr : 0 < r)
      (f : (Fin n → ℝ) → ℝ),
      InBMO f (axisCube x₀ r) →
      0 < bmoNorm f (axisCube x₀ r) →
      ∀ t : ℝ, 0 < t →
        volume.real {x ∈ axisCube x₀ r | t < |f x - cubeMean f (axisCube x₀ r)|} /
            volume.real (axisCube x₀ r) ≤
          2 * Real.exp (-c * t / bmoNorm f (axisCube x₀ r)) := by
  sorry

end DimensionFreeJohnNirenberg
