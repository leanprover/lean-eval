import Mathlib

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



end LapidaryNumbersAsymptotic
