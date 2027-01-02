import Mathlib

/-!
# Midpoint Identity for Alternating Double `t`-Values (Lupu)

Let `O = {1, 3, 5, …}` be the set of positive odd integers and `χ(a) = (-1)^{(a - 1) / 2}` for
`a ∈ O`. For integers `p ≥ 2` and `q ≥ 1`, the single `t`-value, ordinary double `t`-value,
and doubly barred alternating double `t`-value are defined by the absolutely convergent series
* `t(r) = ∑_{a ∈ O} 1 / a^r` (`r ≥ 2`),
* `t(p, q) = ∑_{a > b, a, b ∈ O} 1 / (a^p b^q)`,
* `D_{p, q} = ∑_{a > b, a, b ∈ O} χ(a) χ(b) / (a^p b^q)`.

Cezar Lupu proved an explicit binomial midpoint identity expressing `D_{p, q}` (for odd `q`)
and `t(p, q)` (for even `q`) in terms of ordinary single and double `t`-values of the same
weight `w = p + q` and depth at most two. For odd `q` this answers a question of Charlton.

## Reference
* Cezar Lupu, *A midpoint identity and a converse for alternating double `t`-values*,
  arXiv:2612.50910v1, Theorem 1.1.
-/

namespace AlternatingDoubleTValues

/-- The single Hoffman `t`-value `t(r) = ∑_{k ≥ 0} 1 / (2k + 1)^r`. -/
noncomputable def singleT (r : ℕ) : ℝ :=
  ∑' k : ℕ, (1 : ℝ) / ((2 * k + 1 : ℝ) ^ r)

/-- The ordinary double `t`-value `t(p, q) = ∑_{a > b, a, b odd} 1 / (a^p b^q)`,
parameterized by `b = 2n + 1` and `a = 2(m + n + 1) + 1`. -/
noncomputable def doubleT (p q : ℕ) : ℝ :=
  ∑' m : ℕ, ∑' n : ℕ,
    (1 : ℝ) / (((2 * (m + n + 1) + 1 : ℝ) ^ p) * ((2 * n + 1 : ℝ) ^ q))

/-- The doubly barred alternating double `t`-value
`D_{p, q} = ∑_{a > b, a, b odd} χ(a) χ(b) / (a^p b^q)`, where `χ(2k + 1) = (-1)^k`. -/
noncomputable def altDoubleT (p q : ℕ) : ℝ :=
  ∑' m : ℕ, ∑' n : ℕ,
    ((-1 : ℝ) ^ (m + n + 1) * (-1 : ℝ) ^ n) /
      (((2 * (m + n + 1) + 1 : ℝ) ^ p) * ((2 * n + 1 : ℝ) ^ q))



end AlternatingDoubleTValues
