import Mathlib
import EvalTools.Markers

/-!
# Low Moments of Squarefree Sums of the Legendre Symbol (Nosal)

Building on Harper's work on low moments of random multiplicative functions and Dirichlet
character sums showing "better than squareroot cancellation", Paweł Nosal proved upper bounds for
the low moments (0 ≤ q ≤ 1) of partial sums of the Legendre symbol `(n / r)` over squarefree
integers `1 ≤ n ≤ x`, averaged over primes `r ∈ [R, 2R]` for large `R` and `x = O(R^0.49)`.

In particular, taking `q = 1 / 2` shows that as `x → ∞` with `x = O(R^0.49)`,
`(log R / R) * ∑_{R ≤ r ≤ 2R, r prime} |∑_{n ≤ x, n squarefree} (n / r)| = o(√x)`.

## Reference
* Paweł Nosal, *On the expected size of squarefree sums of the Legendre symbol*,
  arXiv:2612.46707v1 (29 December 2026), Theorem 1.
-/

namespace SquarefreeLegendreMoments

open Classical

/-- **Nosal (2026), Theorem 1**: For every `K > 0` there exist constants `C > 0` and `R₀ ≥ 3`
(depending only on `K`) such that uniformly for all `R ≥ R₀`, all integers `x` with
`3 ≤ x ≤ K * R^(49/100)`, and all
`0 ≤ q ≤ 1`,
`(log R / R) * ∑_{r ∈ [R, 2R] prime} |∑_{1 ≤ n ≤ x, Squarefree n} (n / r)|^(2q)
  ≤ C * (x / (1 + (1 - q) * √(log (log x))))^q`.
Since `R ≥ 3`, every prime `r ∈ [R, 2R]` is odd, so `jacobiSym (n : ℤ) r` equals the
Legendre symbol `(n / r)`, and `3 ≤ x` ensures `Real.log (Real.log x) > 0`. -/
@[eval_problem]
theorem squarefree_legendre_symbol_low_moments :
    ∀ K : ℝ, 0 < K →
    ∃ (C : ℝ) (R₀ : ℕ), 3 ≤ R₀ ∧ 0 < C ∧
    ∀ (R : ℕ), R₀ ≤ R →
    ∀ (x : ℕ), 3 ≤ x → (x : ℝ) ≤ K * (R : ℝ) ^ (49 / 100 : ℝ) →
    ∀ (q : ℝ), 0 ≤ q → q ≤ 1 →
    (Real.log R / R) * ∑ r ∈ (Finset.Icc R (2 * R)).filter Nat.Prime,
      |(∑ n ∈ (Finset.Icc 1 x).filter Squarefree, (jacobiSym (n : ℤ) r : ℝ))| ^ (2 * q) ≤
    C * ((x : ℝ) / (1 + (1 - q) * Real.sqrt (Real.log (Real.log x)))) ^ q := by
  sorry

end SquarefreeLegendreMoments
