import Mathlib
import EvalTools.Markers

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

/-- **Lupu, Theorem 1.1 (Midpoint identity)**: For all integers `p ≥ 2` and `q ≥ 1`, letting
`w = p + q`, `M_{p, q}` (defined as `D_{p, q}` when `q` is odd and `t(p, q)` when `q` is
even) satisfies the explicit midpoint identity
`M_{p, q} = -(C(w - 2, q - 1) / 2^{w - 1}) t(w)`
`  + ∑_{j = 2}^p (C(w - j - 1, q - 1) / 2^{w - j}) t(j, w - j)`
`  + ∑_{j = 2}^q (C(w - j - 1, p - 1) / 2^{w - j}) (t(w - j, j) + (-1)^j t(j) t(w - j))`. -/
@[eval_problem]
theorem alternating_double_t_value_midpoint_identity
    (p q : ℕ) (hp : 2 ≤ p) (hq : 1 ≤ q) :
    let w := p + q
    (if Odd q then altDoubleT p q else doubleT p q) =
      -((Nat.choose (w - 2) (q - 1) : ℝ) / (2 : ℝ) ^ (w - 1)) * singleT w
      + ∑ j ∈ Finset.Icc 2 p,
          ((Nat.choose (w - j - 1) (q - 1) : ℝ) / (2 : ℝ) ^ (w - j)) * doubleT j (w - j)
      + ∑ j ∈ Finset.Icc 2 q,
          ((Nat.choose (w - j - 1) (p - 1) : ℝ) / (2 : ℝ) ^ (w - j)) *
            (doubleT (w - j) j + (-1 : ℝ) ^ j * singleT j * singleT (w - j)) := by
  sorry

end AlternatingDoubleTValues
