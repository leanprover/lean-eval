import Mathlib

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



end ParitySeparatedPartitionInequality
