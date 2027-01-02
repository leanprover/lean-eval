import ChallengeDeps
import Submission.Helpers

open ParitySeparatedPartitionInequality

namespace Submission

theorem parity_separated_partition_inequality :
    (∀ n : ℕ, 1 ≤ n →
      pEuOd n ≤ pEdOu n ∧ (pEuOd n = pEdOu n ↔ n = 1 ∨ n = 4)) ∧
    (∀ n : ℕ, 1 ≤ n →
      pEuOd n ≤ oddPartitionsCount n + 2 ∧
        (pEuOd n = oddPartitionsCount n + 2 ↔ n = 16 ∨ n = 20 ∨ n = 24)) := by
  sorry

end Submission
