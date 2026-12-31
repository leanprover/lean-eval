import Mathlib
import EvalTools.Markers

/-!
# Strong bounds for sets without 3-term arithmetic progressions (Kelley–Meka)

Roth (1953) proved that any subset of `{1, ..., N}` avoiding nontrivial 3-term
arithmetic progressions has density `o(1)`, and successive improvements by
Heath-Brown, Szemerédi, Bourgain, Sanders, and Bloom–Sisask reached
`N / (log N)^(1 + c)`.

Kelley and Meka achieved a quasi-polynomial Behrend-type upper bound: there
exist absolute constants `β > 0` and `c > 0` (the paper proves `β = 1/12`)
such that for all sufficiently large `N`, every subset `A ⊆ {1, ..., N}`
containing no nontrivial 3-term arithmetic progression `a, a + d, a + 2d`
(`d > 0`) satisfies `|A| ≤ N * exp (-c * (log N) ^ β)`.

Reference: Zander Kelley and Raghu Meka, *Strong bounds for 3-progressions*,
FOCS 2023 / arXiv:2302.05537 (2023), Theorem 1.1.
https://arxiv.org/abs/2302.05537
-/

set_option autoImplicit false

namespace LeanEval.Combinatorics.KelleyMekaThreeAP

/-- **Kelley–Meka theorem on 3-term arithmetic progressions** (Theorem 1.1):
there exist constants `β > 0` and `c > 0` such that for all sufficiently large
`N`, every subset `A ⊆ {1, ..., N}` with no nontrivial 3-term arithmetic
progression satisfies `|A| ≤ N * exp (-c * (log N) ^ β)`. -/
@[eval_problem]
theorem kelley_meka_three_ap_bound :
    ∃ β c : ℝ, 0 < β ∧ 0 < c ∧ ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N →
      ∀ A : Finset ℕ, A ⊆ Finset.Icc 1 N →
        (∀ a d : ℕ, 0 < d → a ∈ A → a + d ∈ A → a + 2 * d ∉ A) →
        (A.card : ℝ) ≤ (N : ℝ) * Real.exp (-c * (Real.log (N : ℝ)) ^ β) := by
  sorry

end LeanEval.Combinatorics.KelleyMekaThreeAP
