import ChallengeDeps
import Submission

open NoExcessOneDigraphs

set_option autoImplicit false

theorem no_excess_one_digraphs (d k : ℕ) (hd : 2 ≤ d) (hk : 2 ≤ k) :
    ¬ ∃ (adj : Fin (directedMooreBound d k + 1) → Fin (directedMooreBound d k + 1) → Prop),
      IsLoopless adj ∧
      IsKGeodetic adj k ∧
      ∀ u, d ≤ Nat.card { v // adj u v } := by
  exact Submission.no_excess_one_digraphs d k hd hk
