import Mathlib
import EvalTools.Markers

/-!
# Sharp Lower Bound for Weighted Bernoulli Sums at Their Means (Liu)

Let `N ≥ 1`, let `w₁, …, w_N > 0` be positive real weights, and let `B₁, …, B_N` be
independent `Bernoulli(p)` random variables. Milojević and Sudakov (Conjecture 1) conjectured
that for every `0 ≤ p ≤ 1 / 3`,
`ℙ(∑ i, wᵢ Bᵢ ≥ p * ∑ i, wᵢ) ≥ p`,
matching the single-weight case `N = 1`.

Shiao Liu proved this conjecture (together with the strict-exceedance bound for `0 < p < 1 / 3`
and the exact characterization of equality cases). The threshold `p = 1 / 3` is sharp: for
`1 / 3 < p < 1 / 2`, three equal weights give `ℙ(S ≥ 𝔼 S) = 3 p² - 2 p³ < p` (Corollary 1.2).

## Reference
* Shiao Liu, *A sharp bound for weighted Bernoulli sums at their means*,
  arXiv:2612.17934v1 (11 December 2026), Theorem 1.1.
-/

namespace WeightedBernoulliSumMeanBound

open Classical

/-- The product probability `∏ i, (if x i then p else 1 - p)` of a binary outcome
`x : Fin N → Bool` under `N` independent `Bernoulli(p)` trials. -/
def bernoulliProb (p : ℝ) {N : ℕ} (x : Fin N → Bool) : ℝ :=
  ∏ i : Fin N, if x i then p else 1 - p

/-- The weighted sum `∑ i, (if x i then w i else 0)` corresponding to outcome
`x : Fin N → Bool`. -/
def weightedSum {N : ℕ} (w : Fin N → ℝ) (x : Fin N → Bool) : ℝ :=
  ∑ i : Fin N, if x i then w i else 0

/-- **Liu (2026), Theorem 1.1(1)** (Milojević–Sudakov Conjecture 1): For all `N ≥ 1`, positive
real weights `w : Fin N → ℝ`, and `0 ≤ p ≤ 1 / 3`, the probability that a weighted sum of
independent `Bernoulli(p)` random variables is at least its expectation `p * ∑ i, w i` is at
least `p`. -/
@[eval_problem]
theorem weighted_bernoulli_sum_mean_bound
    (N : ℕ) (hN : 1 ≤ N) (w : Fin N → ℝ) (hw : ∀ i, 0 < w i)
    (p : ℝ) (hp0 : 0 ≤ p) (hp3 : p ≤ 1 / 3) :
    p ≤ ∑ x : Fin N → Bool,
      if p * (∑ i, w i) ≤ weightedSum w x then bernoulliProb p x else 0 := by
  sorry

end WeightedBernoulliSumMeanBound
