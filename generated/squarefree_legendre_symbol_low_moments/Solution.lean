import Mathlib
import Submission

open Classical

theorem squarefree_legendre_symbol_low_moments :
    ∀ K : ℝ, 0 < K →
    ∃ (C : ℝ) (R₀ : ℕ), 3 ≤ R₀ ∧ 0 < C ∧
    ∀ (R : ℕ), R₀ ≤ R →
    ∀ (x : ℕ), 3 ≤ x → (x : ℝ) ≤ K * (R : ℝ) ^ (49 / 100 : ℝ) →
    ∀ (q : ℝ), 0 ≤ q → q ≤ 1 →
    (Real.log R / R) * ∑ r ∈ (Finset.Icc R (2 * R)).filter Nat.Prime,
      |(∑ n ∈ (Finset.Icc 1 x).filter Squarefree, (jacobiSym (n : ℤ) r : ℝ))| ^ (2 * q) ≤
    C * ((x : ℝ) / (1 + (1 - q) * Real.sqrt (Real.log (Real.log x)))) ^ q := by
  exact Submission.squarefree_legendre_symbol_low_moments
