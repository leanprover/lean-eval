import ChallengeDeps
import Submission

open KtttFreeIndependentSet

set_option autoImplicit false

theorem kttt_free_independent_set (ε : ℝ) (hε : 0 < ε) (t : ℕ) (ht : 1 ≤ t) :
    ∃ d₀ : ℕ, ∀ (n : ℕ) (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] (d : ℝ),
      (d₀ : ℝ) ≤ d →
      (∑ v : Fin n, (G.degree v : ℝ)) = d * (n : ℝ) →
      ¬ HasKttt t G →
      ∃ I : Finset (Fin n),
        G.IsIndepSet (I : Set (Fin n)) ∧
        (1 - ε) * ((n : ℝ) * Real.log d / d) ≤ (I.card : ℝ) := by
  exact Submission.kttt_free_independent_set ε hε t ht
