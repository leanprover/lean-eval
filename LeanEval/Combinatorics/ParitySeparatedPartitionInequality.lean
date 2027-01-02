import Mathlib
import EvalTools.Markers

namespace ParitySeparatedPartitionInequality

/-- A partition `p` of `n` has odd parts separated above even parts if every even part is
strictly smaller than every odd part. -/
def IsOddAboveEven {n : ℕ} (p : Nat.Partition n) : Prop :=
  ∀ a ∈ p.parts, ∀ b ∈ p.parts, Odd a → Even b → b < a

/-- Every odd part of `p` occurs with multiplicity at most `1`. -/
def HasDistinctOddParts {n : ℕ} (p : Nat.Partition n) : Prop :=
  ∀ a ∈ p.parts, Odd a → p.parts.count a ≤ 1

/-- Every even part of `p` occurs with multiplicity at most `1`. -/
def HasDistinctEvenParts {n : ℕ} (p : Nat.Partition n) : Prop :=
  ∀ b ∈ p.parts, Even b → p.parts.count b ≤ 1

/-- Every part of `p` is odd. -/
def IsOddPartition {n : ℕ} (p : Nat.Partition n) : Prop :=
  ∀ a ∈ p.parts, Odd a

/-- `p_{eu}^{od}(n)`: the number of partitions of `n` with every odd part greater than every even
part and with distinct odd parts (even parts unrestricted). -/
noncomputable def pEuOd (n : ℕ) : ℕ :=
  Nat.card {p : Nat.Partition n // IsOddAboveEven p ∧ HasDistinctOddParts p}

/-- `p_{ed}^{ou}(n)`: the number of partitions of `n` with every odd part greater than every even
part and with distinct even parts (odd parts unrestricted). -/
noncomputable def pEdOu (n : ℕ) : ℕ :=
  Nat.card {p : Nat.Partition n // IsOddAboveEven p ∧ HasDistinctEvenParts p}

/-- `o(n)`: the number of partitions of `n` into odd parts. -/
noncomputable def oddPartitionsCount (n : ℕ) : ℕ :=
  Nat.card {p : Nat.Partition n // IsOddPartition p}

/--
**Parity-separated partition inequality and odd-part comparison**
(Haijun Li and Wenxia Qu, *A bijective proof of an inequality for partitions with parts separated
by parity*, arXiv:2612.50656v1, 2026, Theorem 1.1 and Corollary 5.1).

For every positive integer `n`:
1. `p_{eu}^{od}(n) ≤ p_{ed}^{ou}(n)`, with equality if and only if `n = 1` or `n = 4`.
2. `p_{eu}^{od}(n) ≤ o(n) + 2`, with equality if and only if `n ∈ {16, 20, 24}`.
-/
@[eval_problem]
theorem parity_separated_partition_inequality :
    (∀ n : ℕ, 1 ≤ n →
      pEuOd n ≤ pEdOu n ∧ (pEuOd n = pEdOu n ↔ n = 1 ∨ n = 4)) ∧
    (∀ n : ℕ, 1 ≤ n →
      pEuOd n ≤ oddPartitionsCount n + 2 ∧
        (pEuOd n = oddPartitionsCount n + 2 ↔ n = 16 ∨ n = 20 ∨ n = 24)) := by
  sorry

end ParitySeparatedPartitionInequality
