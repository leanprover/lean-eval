import ChallengeDeps
import Submission.Helpers

open ReducedFibonacciAbelianGroups

namespace Submission

theorem reduced_fibonacci_noncyclic_abelian_groups (G : Type*) [AddCommGroup G] [Fintype G] (hnc : ¬ IsAddCyclic G) :
    (∃ g : ℕ → G, IsReducedFibonacciSeq g) ↔
      Nonempty (G ≃+ ZMod 2 × ZMod 2) ∨ Nonempty (G ≃+ ZMod 3 × ZMod 3) := by
  sorry

end Submission
