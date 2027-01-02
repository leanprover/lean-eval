import Mathlib
import EvalTools.Markers

/-!
# Polynomial Hyponormality and Subnormality (Jabłoński–Pietrzycki–Stochel, contested)

A bounded operator `S` on a complex Hilbert space is *hyponormal* if `S^* S ≥ S S^*`, and
*polynomially hyponormal* if `p(S)` is hyponormal for every polynomial `p ∈ ℂ[z]`. It is
*subnormal* if it admits a bounded normal extension to a larger Hilbert space. Every subnormal
operator is polynomially hyponormal. Halmos asked whether the converse holds.

Curto and Putinar (J. Funct. Anal. 115 (1993)) published a negative answer. Z. J. Jabłoński,
P. Pietrzycki and J. Stochel state an affirmative answer, which they note is incompatible with
that result; the conflict is unresolved. For every `R > 0` they exhibit a countable family `𝒫_R`
of polynomials with no critical points in the disk `|z| ≤ R`, and claim that subnormality,
polynomial hyponormality, hyponormality of `p(S)` for `p ∈ 𝒫_R`, and the inequalities
`p(S)^* p(S) ≥ Re(p(S)^2)` for `p ∈ 𝒫_R` are equivalent.

## Reference
* Z. J. Jabłoński, P. Pietrzycki and J. Stochel, *Every polynomially hyponormal operator is
  subnormal*, arXiv:2612.33734v1 (20 December 2026), Theorem 1.1 (the Halmos problem, as
  recorded in R. E. Curto, Banach Center Publ. 38 (1997), Problem 1.1).
* R. E. Curto and M. Putinar, *Nearly subnormal operators and moment problems*,
  J. Funct. Anal. 115 (1993), Theorem 2.1 and Corollary 2.8 (the contradicted result).
-/

namespace HalmosPolynomiallyHyponormal

universe u

/-- A bounded operator `T` is hyponormal if `‖T^* x‖ ≤ ‖T x‖` for every `x`
(equivalently `T^* T ≥ T T^*`). -/
def IsHyponormal {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    (T : H →L[ℂ] H) : Prop :=
  ∀ x : H, ‖ContinuousLinearMap.adjoint T x‖ ≤ ‖T x‖

/-- A bounded operator `S` is polynomially hyponormal if `p(S)` is hyponormal for every
polynomial `p ∈ ℂ[z]`. -/
def IsPolynomiallyHyponormal {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    [CompleteSpace H] (S : H →L[ℂ] H) : Prop :=
  ∀ p : Polynomial ℂ, IsHyponormal (Polynomial.aeval S p)

/-- A bounded operator `S` on `H` is subnormal if it admits a bounded normal extension: there
exist a complex Hilbert space `K` (in the same universe as `H`), a linear isometry
`V : H → K`, and a normal operator `N` on `K` with `N ∘ V = V ∘ S`. -/
def IsSubnormal {H : Type u} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    (S : H →L[ℂ] H) : Prop :=
  ∃ (K : Type u) (_ : NormedAddCommGroup K) (_ : InnerProductSpace ℂ K) (_ : CompleteSpace K)
    (N : K →L[ℂ] K) (V : H →ₗᵢ[ℂ] K),
    IsStarNormal N ∧ ∀ x : H, N (V x) = V (S x)

/-- The truncated polynomial
`∑_{j=0}^κ (-1)^j (n (z - a))^(2j+1) / (j! (2j+1))` from (1.2). -/
noncomputable def halmosTruncation (n κ : ℕ) (a z : ℂ) : ℂ :=
  ∑ j ∈ Finset.range (κ + 1),
    ((-1 : ℂ) ^ j * ((n : ℂ) * (z - a)) ^ (2 * j + 1)) /
      ((j.factorial : ℂ) * (2 * j + 1 : ℂ))

/-- The family `𝒫_R`: polynomials with no critical point in `|z| ≤ R` that coincide with a
truncation (1.2) for some `n ≥ 1`, `κ ≥ 0` and Gaussian-rational centre `a ∈ ℚ + iℚ`. -/
def InHalmosFamily (R : ℝ) (p : Polynomial ℂ) : Prop :=
  (∀ z : ℂ, ‖z‖ ≤ R → Polynomial.eval z p.derivative ≠ 0) ∧
    ∃ (n κ : ℕ) (q r : ℚ),
      1 ≤ n ∧ ∀ z : ℂ, Polynomial.eval z p = halmosTruncation n κ (q + r * Complex.I) z

/-- The real part `Re V = (V + V^*) / 2`. -/
noncomputable def opRealPart {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    [CompleteSpace H] (T : H →L[ℂ] H) : H →L[ℂ] H :=
  (2 : ℂ)⁻¹ • (T + ContinuousLinearMap.adjoint T)

/-- **Jabłoński–Pietrzycki–Stochel (2026), Theorem 1.1** (Halmos's problem): For every `R > 0`
and every bounded operator `S` on a complex Hilbert space, the following are equivalent:
(i) `S` is subnormal; (ii) `S` is polynomially hyponormal; (iii) `p(S)` is hyponormal for every
`p ∈ 𝒫_R`; (iv) `p(S)^* p(S) ≥ Re(p(S)^2)` for every `p ∈ 𝒫_R`. -/
@[eval_problem]
theorem halmos_polynomially_hyponormal_subnormal
    {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    (R : ℝ) (hR : 0 < R) (S : H →L[ℂ] H) :
    (IsSubnormal S ↔ IsPolynomiallyHyponormal S) ∧
      (IsPolynomiallyHyponormal S ↔
        ∀ p : Polynomial ℂ, InHalmosFamily R p → IsHyponormal (Polynomial.aeval S p)) ∧
      ((∀ p : Polynomial ℂ, InHalmosFamily R p → IsHyponormal (Polynomial.aeval S p)) ↔
        ∀ p : Polynomial ℂ, InHalmosFamily R p →
          opRealPart ((Polynomial.aeval S p) ^ 2) ≤
            ContinuousLinearMap.adjoint (Polynomial.aeval S p) * Polynomial.aeval S p) := by
  sorry

end HalmosPolynomiallyHyponormal
