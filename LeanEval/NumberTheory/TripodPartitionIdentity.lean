import Mathlib
import EvalTools.Markers

namespace TripodPartitionIdentity

/-- The largest part of an integer partition (defined as `0` when the partition is empty). -/
def maxPart (parts : Multiset ℕ) : ℕ :=
  parts.fold max 0

/-- The number `τ(N)` of ordinary tripods of weight `N` (Andrews–El Bachraoui, Definition 1.1):
triples of integer partitions `(α, β, γ)` with `|α| + |β| + |γ| = N` such that every part of
`γ` is strictly greater than `maxPart α + maxPart β`. -/
def tripodCount (N : ℕ) : ℕ :=
  ∑ a ∈ Finset.range (N + 1),
    ∑ b ∈ Finset.range (N + 1 - a),
      ∑ α : Nat.Partition a,
        ∑ β : Nat.Partition b,
          ((Finset.univ : Finset (Nat.Partition (N - a - b))).filter fun γ =>
            ∀ x ∈ γ.parts, maxPart α.parts + maxPart β.parts < x).card

/-- The ordinary partition number `p(N)`. -/
def partitionCount (N : ℕ) : ℕ :=
  Fintype.card (Nat.Partition N)

/-- The two-colored partition number `p_2(N) = ∑_{k = 0}^N p(k) p(N - k)`. -/
def twoColorPartitionCount (N : ℕ) : ℕ :=
  ∑ k ∈ Finset.range (N + 1), partitionCount k * partitionCount (N - k)

/--
**Ordinary tripod partition identity**
(George E. Andrews and Mohamed El Bachraoui, *Tripods, Overpartitions, and Parity-Restricted
Companions*, arXiv:2612.50658v1, 2026, Corollary 1.3).

For every nonnegative integer `N`, the number `τ(N)` of ordinary tripods of weight `N`
satisfies `τ(N) + p(N + 1) = p_2(N + 1)` (equivalently `τ(N) = p_2(N + 1) - p(N + 1)`),
where `p(n)` and `p_2(n)` count ordinary and two-colored partitions of `n`, respectively.
-/
@[eval_problem]
theorem tripod_partition_identity (N : ℕ) :
    tripodCount N + partitionCount (N + 1) = twoColorPartitionCount (N + 1) := by
  sorry

end TripodPartitionIdentity
