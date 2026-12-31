import ChallengeDeps
import Submission.Helpers

open NoExcessOneDigraphs

set_option autoImplicit false

namespace Submission

theorem no_excess_one_digraphs (d k : ℕ) (hd : 2 ≤ d) (hk : 2 ≤ k) :
    ¬ ∃ (adj : Fin (directedMooreBound d k + 1) → Fin (directedMooreBound d k + 1) → Prop),
      IsLoopless adj ∧
      IsKGeodetic adj k ∧
      ∀ u, d ≤ Nat.card { v // adj u v } := by
  sorry

end Submission
