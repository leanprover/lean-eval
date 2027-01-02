import Mathlib
import EvalTools.Markers

/-!
# Small Doubling in Nilpotent Groups of Bounded Exponent

This module formalizes Theorem 1.2 from Kanav Agrawal, "Small doubling in nilpotent
groups of bounded exponent", arXiv:2612.50746v1 (31 December 2026).

Theorem 1.2: Let G have nilpotency class at most s ≥ 1 and exponent dividing m ≥ 2.
Suppose that A ⊆ G is finite and nonempty and |A²| ≤ K |A|. Then there is a finite
subgroup H ≤ G such that |H| ≤ |A| and max {N_L(A, H), N_R(A, H)} ≤ (2K)^d,
where d = C m³ s 2^(s - 1) for an absolute constant C > 0.
-/

namespace SmallDoublingNilpotent

open scoped Pointwise

universe u

/-- Theorem 1.2 of Kanav Agrawal (arXiv:2612.50746v1): in any nilpotent group of class
at most s ≥ 1 and exponent dividing m ≥ 2, a finite nonempty subset A with |A²| ≤ K|A|
can be covered on both the left and the right by at most (2K)^(C m³ s 2^(s-1)) cosets of
a single finite subgroup H ≤ G of order at most |A|, for an absolute constant C > 0. -/
@[eval_problem]
theorem small_doubling_nilpotent_bounded_exponent :
    ∃ C : ℝ, 0 < C ∧
      ∀ (s m : ℕ), 1 ≤ s → 2 ≤ m →
      ∀ (G : Type u) [Group G] [DecidableEq G] [Group.IsNilpotent G],
      Group.nilpotencyClass G ≤ s →
      (∀ g : G, g ^ m = 1) →
      ∀ (A : Finset G) (K : ℝ),
      A.Nonempty →
      ((A * A).card : ℝ) ≤ K * (A.card : ℝ) →
      ∃ (H : Subgroup G) (hH : (H : Set G).Finite),
        hH.toFinset.card ≤ A.card ∧
        (∃ X : Finset G,
          (X.card : ℝ) ≤ (2 * K) ^ (C * (m : ℝ) ^ 3 * (s : ℝ) * (2 : ℝ) ^ (s - 1)) ∧
          ∀ a ∈ A, ∃ x ∈ X, ∃ h ∈ H, a = x * h) ∧
        (∃ Y : Finset G,
          (Y.card : ℝ) ≤ (2 * K) ^ (C * (m : ℝ) ^ 3 * (s : ℝ) * (2 : ℝ) ^ (s - 1)) ∧
          ∀ a ∈ A, ∃ y ∈ Y, ∃ h ∈ H, a = h * y) := by
  sorry

end SmallDoublingNilpotent
