import ChallengeDeps
import Submission

open SinghBarmanHookBias

theorem singh_barman_hook_length_bias (t n : ℕ) (ht : 3 ≤ t) :
    twoHookCount t n ≤ twoHookCount (t + 1) n := by
  exact Submission.singh_barman_hook_length_bias t n ht
