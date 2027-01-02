import Mathlib
import EvalTools.Markers

/-!
# Upper Semicontinuous Abstract Pietsch Domination (Albuquerque–Raposo–Santos)

N. G. Albuquerque, A. Raposo Jr, and J. Santos showed that the continuity assumption in the
abstract Pietsch domination theorem can be weakened to upper semicontinuity in the compact
variable without changing the optimal summing constant.

> **Theorem 2.2.** Assume that, for every `x ∈ E` and `b ∈ G`, the function
> `R_{x,b} : K → [0, ∞)`, `R_{x,b}(φ) = R(φ, x, b)`, is upper semicontinuous. Let `0 < p < ∞`
> and `f ∈ H`. Then the following assertions are equivalent:
> (i) `f` is `R`–`S` abstract `p`-summing.
> (ii) There exist a constant `C ≥ 0` and a regular Borel probability measure `μ` on `K` such
> that `S(f, x, b) ≤ C * (∫_K R(φ, x, b)^p dμ(φ))^(1/p)` for every `x ∈ E` and `b ∈ G`.
> Moreover, the least possible constant in (ii) is `π_{R,S,p}(f)`.

## Reference
* N. G. Albuquerque, A. Raposo Jr, and J. Santos, *A level-set approach to Pietsch domination*,
  arXiv:2612.50716v1 (31 December 2026), Theorem 2.2.
-/

namespace UpperSemicontinuousPietschDomination

open MeasureTheory

/-- Condition (2.1) with constant `C ≥ 0`: for every finite sequence `(x_j, b_j)` in `E × G`,
`(∑ j, S f (x j) (b j) ^ p) ^ (1 / p) ≤ C * ⨆ φ : K, (∑ j, R φ (x j) (b j) ^ p) ^ (1 / p)`. -/
def IsAbstractPSummingWithConst {K E G H : Type*}
    (R : K → E → G → ℝ) (S : H → E → G → ℝ) (p : ℝ) (f : H) (C : ℝ) : Prop :=
  0 ≤ C ∧ ∀ (m : ℕ) (x : Fin m → E) (b : Fin m → G),
    (∑ j : Fin m, (S f (x j) (b j)) ^ p) ^ (1 / p) ≤
      C * ⨆ φ : K, (∑ j : Fin m, (R φ (x j) (b j)) ^ p) ^ (1 / p)

/-- An element `f : H` is `R`–`S` abstract `p`-summing if there exists `C ≥ 0` satisfying
`IsAbstractPSummingWithConst R S p f C`. -/
def IsAbstractPSumming {K E G H : Type*}
    (R : K → E → G → ℝ) (S : H → E → G → ℝ) (p : ℝ) (f : H) : Prop :=
  ∃ C : ℝ, IsAbstractPSummingWithConst R S p f C

/-- Condition (2.4) with constant `C ≥ 0`: there exists a regular Borel probability measure `μ`
on `K` such that `S f x b ≤ C * (∫ φ, R φ x b ^ p ∂μ) ^ (1 / p)` for all `x : E`, `b : G`. -/
def HasPietschDominationWithConst {K E G H : Type*} [TopologicalSpace K] [MeasurableSpace K]
    (R : K → E → G → ℝ) (S : H → E → G → ℝ) (p : ℝ) (f : H) (C : ℝ) : Prop :=
  0 ≤ C ∧ ∃ (μ : Measure K), IsProbabilityMeasure μ ∧ μ.Regular ∧
    ∀ (x : E) (b : G), S f x b ≤ C * (∫ φ : K, (R φ x b) ^ p ∂μ) ^ (1 / p)

/-- The optimal `R`–`S` abstract `p`-summing constant `π_{R,S,p}(f)`. -/
noncomputable def piConst {K E G H : Type*}
    (R : K → E → G → ℝ) (S : H → E → G → ℝ) (p : ℝ) (f : H) : ℝ :=
  sInf {C : ℝ | IsAbstractPSummingWithConst R S p f C}

/-- Existence of a regular Borel probability measure dominating `f` with some constant `C ≥ 0`. -/
def HasPietschDomination {K E G H : Type*} [TopologicalSpace K] [MeasurableSpace K]
    (R : K → E → G → ℝ) (S : H → E → G → ℝ) (p : ℝ) (f : H) : Prop :=
  ∃ C : ℝ, HasPietschDominationWithConst R S p f C

/-- **Albuquerque–Raposo–Santos (2026), Theorem 2.2**: Under upper semicontinuity of
`φ ↦ R φ x b` on a nonempty compact Hausdorff space `K`, `f` is `R`–`S` abstract `p`-summing
if and only if it admits a regular Borel probability measure domination, with the exact same
admissible constants (hence the same optimal constant `π_{R,S,p}(f)`, attained in (ii)). -/
@[eval_problem]
theorem upper_semicontinuous_pietsch_domination
    {K E G H : Type*} [Nonempty K] [Nonempty E] [Nonempty G]
    [TopologicalSpace K] [CompactSpace K] [T2Space K] [MeasurableSpace K] [BorelSpace K]
    (R : K → E → G → ℝ) (S : H → E → G → ℝ)
    (hR_nonneg : ∀ φ x b, 0 ≤ R φ x b) (hS_nonneg : ∀ h x b, 0 ≤ S h x b)
    (hR_usc : ∀ x b, UpperSemicontinuous (fun φ => R φ x b))
    (p : ℝ) (hp : 0 < p) (f : H) :
    (IsAbstractPSumming R S p f ↔ HasPietschDomination R S p f) ∧
    (piConst R S p f =
      sInf {C : ℝ | HasPietschDominationWithConst R S p f C}) ∧
    (∀ C : ℝ, IsAbstractPSummingWithConst R S p f C ↔ HasPietschDominationWithConst R S p f C) := by
  sorry

end UpperSemicontinuousPietschDomination
