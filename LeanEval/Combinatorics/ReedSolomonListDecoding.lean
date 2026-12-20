import Mathlib
import EvalTools.Markers

/-!
# Reed–Solomon Codes Achieve List-Decoding Capacity over Linear-Sized Fields

Omar Alrabiah, Zeyu Guo, Venkatesan Guruswami, Ray Li, and Zihan Zhang (2025)
proved that randomly punctured Reed–Solomon codes achieve the generalized Singleton
list-decoding capacity over linear-sized finite fields: for any `ε ∈ (0, 1)`,
`L ≥ 2`, `1 ≤ k ≤ n`, and any finite field `K` with
`|K| ≥ n + k * 2 ^ (10 * L / ε)`, with probability at least `1 - 2 ^ (-L * n)` (and
in particular, for at least one injective evaluation map `α : Fin n ↪ K`), the
Reed–Solomon code of dimension `k` and block length `n` is
`((L / (L + 1)) * (1 - k / n - ε), L)` average-radius list-decodable.

Equivalently (multiplying both sides of the average-radius inequality by `(L + 1) * n`),
for every received word `y : Fin n → K` and every set `S` of `L + 1` distinct
polynomials over `K` of degree `< k`, the sum of Hamming distances from the
evaluations `f ∘ α` (`f ∈ S`) to `y` is at least `L * (n - k - ε * n)`.

Reference: O. Alrabiah, Z. Guo, V. Guruswami, R. Li, and Z. Zhang, *Random
Reed–Solomon Codes Achieve List-Decoding Capacity With Linear-Sized Alphabets*,
Advances in Combinatorics 2025:8, 39 pp. (doi:10.19086/aic.2025.8,
arXiv:2304.09445; preliminary versions FOCS 2023 and STOC 2024), Theorem 1.1
(existential corollary).
-/

set_option autoImplicit false

namespace LeanEval.Combinatorics.ReedSolomonListDecoding

/-- **Alrabiah–Guo–Guruswami–Li–Zhang theorem** (Theorem 1.1, existential corollary):
for every `ε ∈ (0, 1)`, `L ≥ 2`, `1 ≤ k ≤ n`, and every finite field `K` of cardinality
at least `n + k * 2 ^ (10 * L / ε)`, there exist `n` distinct evaluation points
`α : Fin n ↪ K` such that the resulting Reed–Solomon code of dimension `k` is
`((L / (L + 1)) * (1 - k / n - ε), L)` average-radius list-decodable. -/
@[eval_problem]
theorem reed_solomon_list_decoding_capacity
    {K : Type*} [Field K] [Fintype K] [DecidableEq K]
    (n k L : ℕ) (hk : 1 ≤ k) (hkn : k ≤ n) (hL : 2 ≤ L)
    (ε : ℝ) (hε0 : 0 < ε) (hε1 : ε < 1)
    (hq : (n : ℝ) + (k : ℝ) * (2 : ℝ) ^ (10 * (L : ℝ) / ε) ≤ (Fintype.card K : ℝ)) :
    ∃ α : Fin n ↪ K,
      ∀ (y : Fin n → K) (S : Finset (Polynomial K)),
        S.card = L + 1 →
        (∀ f ∈ S, f.degree < (k : WithBot ℕ)) →
        (L : ℝ) * ((n : ℝ) - (k : ℝ) - ε * (n : ℝ)) ≤
          ∑ f ∈ S, (hammingDist (fun i => f.eval (α i)) y : ℝ) := by
  sorry

end LeanEval.Combinatorics.ReedSolomonListDecoding
