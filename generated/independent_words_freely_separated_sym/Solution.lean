import ChallengeDeps
import Submission

open IndependentWordsFreelySeparated

theorem independent_words_freely_separated_sym {r : ℕ} (hr : 1 ≤ r)
    (w₁ w₂ : FreeGroup (Fin r)) :
    ∃ N : ℕ, ∃ hN : 1 ≤ N, ∀ (n : ℕ) (hn : N ≤ n),
      let pt : Fin n := ⟨0, by omega⟩
      let total : ℕ := Fintype.card (Fin r → Equiv.Perm (Fin n))
      let fix12 : ℕ := Finset.card (Finset.univ.filter fun α : Fin r → Equiv.Perm (Fin n) =>
        FreeGroup.lift α w₁ pt = pt ∧ FreeGroup.lift α w₂ pt = pt)
      let fix1 : ℕ := Finset.card (Finset.univ.filter fun α : Fin r → Equiv.Perm (Fin n) =>
        FreeGroup.lift α w₁ pt = pt)
      let fix2 : ℕ := Finset.card (Finset.univ.filter fun α : Fin r → Equiv.Perm (Fin n) =>
        FreeGroup.lift α w₂ pt = pt)
      fix1 * fix2 ≤ fix12 * total ∧
      (fix12 * total = fix1 * fix2 ↔ FreelySeparated w₁ w₂) := by
  exact Submission.independent_words_freely_separated_sym hr w₁ w₂
