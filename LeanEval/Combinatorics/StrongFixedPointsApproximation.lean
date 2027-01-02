import Mathlib
import EvalTools.Markers

namespace StrongFixedPointsApproximation

/-- An index `i : Fin n` is a strong fixed point (splitter) of a permutation
`π : Equiv.Perm (Fin n)` if `π j < π i` for all `j < i` and `π j > π i` for all `j > i`. -/
def IsStrongFixedPoint {n : ℕ} (π : Equiv.Perm (Fin n)) (i : Fin n) : Prop :=
  (∀ j : Fin n, j < i → π j < π i) ∧ (∀ j : Fin n, i < j → π i < π j)

instance {n : ℕ} (π : Equiv.Perm (Fin n)) (i : Fin n) :
    Decidable (IsStrongFixedPoint π i) := by
  unfold IsStrongFixedPoint
  infer_instance

/-- The number `I_n(π) = |SFix(π)|` of strong fixed points of a permutation `π` of `Fin n`. -/
def strongFixedPointCount {n : ℕ} (π : Equiv.Perm (Fin n)) : ℕ :=
  (Finset.univ.filter fun i : Fin n => IsStrongFixedPoint π i).card

/-- The probability generating polynomial `P_n(u) = (1 / n!) ∑_{π ∈ S_n} u^{|SFix(π)|}`
of the number of strong fixed points of a uniform random permutation of `Fin n`. -/
noncomputable def strongFixedPointPGF (n : ℕ) : Polynomial ℚ :=
  Polynomial.C ((n.factorial : ℚ)⁻¹) *
    ∑ π : Equiv.Perm (Fin n), Polynomial.X ^ strongFixedPointCount π

/-- The formal power series `1 + (1 - u) z F(z) ∈ ℚ[u][[z]]`, where `F(z) = ∑_{k ≥ 0} k! z^k`. -/
noncomputable def denomFactor : PowerSeries (Polynomial ℚ) :=
  PowerSeries.mk fun k =>
    if k = 0 then (1 : Polynomial ℚ)
    else (1 - Polynomial.X) * Polynomial.C ((k - 1).factorial : ℚ)

/-- The polynomial `Φ_j(u) = [z^j] (1 + (1 - u) z F(z))^{-2} ∈ ℚ[u]` in the reciprocal falling
factorial expansion of `P_n(u)`. -/
noncomputable def phiPoly (j : ℕ) : Polynomial ℚ :=
  PowerSeries.coeff j (Ring.inverse (denomFactor * denomFactor))

/-- The `J`-th partial sum `S_{n, J}(u) = ∑_{j = 0}^J Φ_j(u) / (n)_j ∈ ℚ[u]`,
where `(n)_j = n (n - 1) ⋯ (n - j + 1)` is the falling factorial. -/
noncomputable def partialSumPoly (n J : ℕ) : Polynomial ℚ :=
  ∑ j ∈ Finset.range (J + 1),
    Polynomial.C (((Nat.descFactorial n j : ℕ) : ℚ)⁻¹) * phiPoly j

/-- The coefficient `ℓ¹` norm `‖p‖ = ∑_k |[u^k] p(u)|` of a polynomial `p ∈ ℚ[u]`. -/
def coeffL1Norm (p : Polynomial ℚ) : ℚ :=
  p.support.sum fun k => |p.coeff k|

/--
**Least term and optimal truncation for strong fixed points of random permutations**
(Charles Burnette, *Strong fixed points of random permutations*,
arXiv:2612.51193v1, 2026, Theorem 4.1).

Let `P_n(u)` be the probability generating polynomial of the number `I_n` of strong fixed points
of a uniform random permutation of `[n]`, let `∑_{j ≥ 0} Φ_j(u) z^j = (1 + (1 - u) z F(z))^{-2}`
where `F(z) = ∑_{k ≥ 0} k! z^k`, and let `S_{n, J}(u) = ∑_{j = 0}^J Φ_j(u) / (n)_j`.
Then the following minima over `0 ≤ j ≤ n` (resp. `0 ≤ J ≤ n`) are attained uniquely at the
indicated indices:
1. For `n ≥ 11`, `‖Φ_j‖ / (n)_j` is uniquely minimized at `j = ⌈n / 2⌉ = (n + 1) / 2`.
2. For `n ≥ 8`, `‖P_n - S_{n, J}‖` (twice the total variation distance when `J < n`) is uniquely
   minimized at `J = ⌊n / 2⌋ = n / 2`.
3. For `n ≥ 9`, `|P_n(0) - S_{n, J}(0)|` (the absolute error in `ℙ(I_n = 0)`) is uniquely
   minimized at `J = ⌊n / 2⌋ = n / 2`.
Moreover, none of the three lower bounds `11`, `8`, `9` on `n` can be decreased.
-/
@[eval_problem]
theorem strong_fixed_points_optimal_truncation :
    (∀ n : ℕ, 11 ≤ n → ∀ j : ℕ, j ≤ n → j ≠ (n + 1) / 2 →
      coeffL1Norm (phiPoly ((n + 1) / 2)) / (Nat.descFactorial n ((n + 1) / 2) : ℚ) <
        coeffL1Norm (phiPoly j) / (Nat.descFactorial n j : ℚ)) ∧
    (∀ n : ℕ, 8 ≤ n → ∀ J : ℕ, J ≤ n → J ≠ n / 2 →
      coeffL1Norm (strongFixedPointPGF n - partialSumPoly n (n / 2)) <
        coeffL1Norm (strongFixedPointPGF n - partialSumPoly n J)) ∧
    (∀ n : ℕ, 9 ≤ n → ∀ J : ℕ, J ≤ n → J ≠ n / 2 →
      |(strongFixedPointPGF n - partialSumPoly n (n / 2)).eval 0| <
        |(strongFixedPointPGF n - partialSumPoly n J).eval 0|) ∧
    (∃ j : ℕ, j ≤ 10 ∧ j ≠ 5 ∧
      coeffL1Norm (phiPoly j) / (Nat.descFactorial 10 j : ℚ) ≤
        coeffL1Norm (phiPoly 5) / (Nat.descFactorial 10 5 : ℚ)) ∧
    (∃ J : ℕ, J ≤ 7 ∧ J ≠ 3 ∧
      coeffL1Norm (strongFixedPointPGF 7 - partialSumPoly 7 J) ≤
        coeffL1Norm (strongFixedPointPGF 7 - partialSumPoly 7 3)) ∧
    (∃ J : ℕ, J ≤ 8 ∧ J ≠ 4 ∧
      |(strongFixedPointPGF 8 - partialSumPoly 8 J).eval 0| ≤
        |(strongFixedPointPGF 8 - partialSumPoly 8 4).eval 0|) := by
  sorry

end StrongFixedPointsApproximation
