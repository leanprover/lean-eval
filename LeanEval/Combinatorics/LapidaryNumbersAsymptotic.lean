import Mathlib
import EvalTools.Markers

namespace LapidaryNumbersAsymptotic

/-- The largest part of an integer partition represented as a multiset of positive integers
(returning `0` for the empty multiset). -/
def maxPart (μ : Multiset ℕ) : ℕ :=
  μ.fold max 0

/-- The conjugate (transpose) partition `μ*` of an integer partition `μ`, whose parts are
`|{x ∈ μ : x ≥ i}|` for `1 ≤ i ≤ maxPart μ`. -/
def partitionConjugate (μ : Multiset ℕ) : Multiset ℕ :=
  (Finset.Icc 1 (maxPart μ)).val.map fun i => (μ.filter fun x => i ≤ x).card

/-- Nomoto's iterative partition sequence `λ^{(k)}`:
`λ^{(1)} = (1)` and `λ^{(k + 1)} = λ^{(k)} + (λ^{(k)})*` (multiset union of a partition and
its conjugate) for `k ≥ 1`. -/
def lapidaryPartition : ℕ → Multiset ℕ
  | 0 => 0
  | 1 => {1}
  | k + 1 =>
    let prev := lapidaryPartition k
    prev + partitionConjugate prev

/-- The Durfee square side length of a partition `μ`, i.e., the largest `m ∈ ℕ` such that
`μ` has at least `m` parts of size at least `m`. -/
def durfeeSide (μ : Multiset ℕ) : ℕ :=
  ((Finset.range (μ.card + 1)).filter fun m => m ≤ (μ.filter fun x => m ≤ x).card).max.getD 0

/-- The `k`-th lapidary number `L(k)`, defined as the Durfee side length of `λ^{(k)}`. -/
def lapidaryNumber (k : ℕ) : ℕ :=
  durfeeSide (lapidaryPartition k)

/--
**Sharp asymptotic and all-t explicit bounds for the lapidary numbers**
(Chao Chen, *Lapidary numbers, a Gaussian limit shape, and optimal search for hysteresis
thresholds*, arXiv:2612.51101v1, 2026, Theorem 1.1 Eq. (4) & Theorem 1.2 Eq. (6)).

Starting from `λ^{(1)} = (1)` and iterating `λ^{(k + 1)} = λ^{(k)} + (λ^{(k)})*`, let
`L(k)` be the Durfee side length of `λ^{(k)}`. Then:
1. As `k → ∞`, `L(k) / (2^{k / 2} k^{-1 / 4}) → (2 π (ln 2)^2)^{-1 / 4}`.
2. For every integer `t ≥ 1`, `(1 / 32) 2^{t / 2} t^{-1 / 4} ≤ L(t + 1) ≤ 4 · 2^{t / 2} t^{-1 / 4}`.
-/
@[eval_problem]
theorem lapidary_numbers_asymptotic :
    Filter.Tendsto
      (fun k : ℕ =>
        (lapidaryNumber k : ℝ) / ((2 : ℝ) ^ ((k : ℝ) / 2) * (k : ℝ) ^ (-(1 / 4 : ℝ))))
      Filter.atTop
      (nhds ((2 * Real.pi * (Real.log 2) ^ 2) ^ (-(1 / 4 : ℝ)))) ∧
    ∀ t : ℕ, 1 ≤ t →
      (1 / 32 : ℝ) * (2 : ℝ) ^ ((t : ℝ) / 2) * (t : ℝ) ^ (-(1 / 4 : ℝ)) ≤
        (lapidaryNumber (t + 1) : ℝ) ∧
      (lapidaryNumber (t + 1) : ℝ) ≤
        4 * (2 : ℝ) ^ ((t : ℝ) / 2) * (t : ℝ) ^ (-(1 / 4 : ℝ)) := by
  sorry

end LapidaryNumbersAsymptotic
