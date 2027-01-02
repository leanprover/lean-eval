import Mathlib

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



end StrongFixedPointsApproximation
