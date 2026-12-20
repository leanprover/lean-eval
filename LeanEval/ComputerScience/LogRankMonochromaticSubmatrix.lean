import Mathlib
import EvalTools.Markers

/-!
# Sudakov–Tomon Monochromatic Submatrix Bound for Low-Rank Binary Matrices

Benny Sudakov and István Tomon (2025) proved that there exists an absolute constant
`c > 0` such that every `m × n` binary (`{0, 1}`-valued) matrix `M` of real rank at
most `r` contains a monochromatic (all-`0` or all-`1`) submatrix `M[X × Y]` with
`|X| ≥ m / 2 ^ (c * √r)` and `|Y| ≥ n / 2 ^ (c * √r)`.

This removes the logarithmic factor from Lovett's (2016) `O(√r log r)` bound and yields
the best known `O(√r)` upper bound on the Lovász–Saks log-rank conjecture in
deterministic communication complexity.

Reference: B. Sudakov and I. Tomon, *Matrix discrepancy and the log-rank conjecture*,
Math. Program. 212 (2025), 567–579 (doi:10.1007/s10107-024-02117-9, arXiv:2311.18524),
Theorem 1.1.
-/

set_option autoImplicit false

namespace LeanEval.ComputerScience.LogRankMonochromaticSubmatrix

/-- **Sudakov–Tomon monochromatic submatrix theorem** (Theorem 1.1):
there exists a universal constant `c > 0` such that every `m × n` binary matrix `M`
over `ℝ` with `M.rank ≤ r` admits subsets `X : Finset (Fin m)` and `Y : Finset (Fin n)`
with `|X| ≥ m / 2 ^ (c * √r)` and `|Y| ≥ n / 2 ^ (c * √r)` on which `M` is constant. -/
@[eval_problem]
theorem sudakov_tomon_log_rank_submatrix :
    ∃ c : ℝ, 0 < c ∧
      ∀ (m n r : ℕ) (M : Matrix (Fin m) (Fin n) ℝ),
        (∀ i j, M i j = 0 ∨ M i j = 1) →
        M.rank ≤ r →
        ∃ (X : Finset (Fin m)) (Y : Finset (Fin n)) (b : ℝ),
          (m : ℝ) / (2 : ℝ) ^ (c * Real.sqrt (r : ℝ)) ≤ (X.card : ℝ) ∧
          (n : ℝ) / (2 : ℝ) ^ (c * Real.sqrt (r : ℝ)) ≤ (Y.card : ℝ) ∧
          ∀ i ∈ X, ∀ j ∈ Y, M i j = b := by
  sorry

end LeanEval.ComputerScience.LogRankMonochromaticSubmatrix
