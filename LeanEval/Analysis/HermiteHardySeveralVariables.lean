import Mathlib
import EvalTools.Markers

/-!
# Hermite expansions and Hardy's theorem in several variables

This module formalizes Theorem 1.1 from:
Manish Chaurasia, Mansi Mishra and M. K. Vemuri,
*Hermite expansions and Hardy's theorem II: several variables*,
arXiv:2612.50017v1 (31 December 2026).

Theorem 1.1:
"If a ∈ (0,1) and f ∈ E(a) then
‖P_k(f)‖_2 = O( (log k)^{1/2} k^{(2n-3)/4} ((1-a)/(1+a))^{k/4} )."

Here the Fourier transform is hat f(y) = (2π)^{-n/2} ∫ f(x) e^{-i y·x} dx,
g_a(x) = exp(-a |x|^2 / 2), and
E(a) = { f ∈ L^1(ℝ^n) : |f| ≤ C g_a and |hat f| ≤ C g_a for some C }.
P_k(f) is the orthogonal projection onto the span of the Hermite functions
Φ_α with |α| = k.
-/

namespace HermiteHardySeveralVariables

open MeasureTheory Polynomial
open scoped BigOperators

/-- The normalized Hermite function `φ_k` on `ℝ`.
`Polynomial.hermite` is the probabilists' Hermite polynomial `He_k`, and the
physicists' polynomial is `H_k(x) = 2^{k/2} He_k(√2 x)`, so this is
`(2^k k! √π)^{-1/2} exp(-x²/2) H_k(x)`. -/
noncomputable def hermiteFunction (k : ℕ) (x : ℝ) : ℝ :=
  ((k.factorial : ℝ) * Real.sqrt Real.pi) ^ (-(1 : ℝ) / 2) *
    Real.exp (-x ^ 2 / 2) * ((hermite k).map (Int.castRingHom ℝ)).eval (Real.sqrt 2 * x)

/-- The tensor product Hermite function `Φ_α(x) = ∏_j φ_{α_j}(x_j)`. -/
noncomputable def hermiteFunctionMv {n : ℕ} (α : Fin n → ℕ) (x : EuclideanSpace ℝ (Fin n)) : ℝ :=
  ∏ j, hermiteFunction (α j) (x j)

/-- The Fourier transform `hat f(y) = (2π)^{-n/2} ∫ f(x) e^{-i y·x} dx`. -/
noncomputable def fourierTransform {n : ℕ} (f : EuclideanSpace ℝ (Fin n) → ℂ)
    (y : EuclideanSpace ℝ (Fin n)) : ℂ :=
  ((2 * Real.pi : ℝ) : ℂ) ^ (-(n : ℂ) / 2) *
    ∫ x, f x * Complex.exp (-Complex.I * ((∑ j, y j * x j : ℝ) : ℂ))

/-- `g_a(x) = exp(-a |x|^2 / 2)`. -/
noncomputable def gaussianWeight {n : ℕ} (a : ℝ) (x : EuclideanSpace ℝ (Fin n)) : ℝ :=
  Real.exp (-a * ‖x‖ ^ 2 / 2)

/-- Membership in `E(a)`: `f` is integrable and both `f` and its Fourier transform
are dominated by a constant multiple of `g_a`. -/
def InHardyClass {n : ℕ} (a : ℝ) (f : EuclideanSpace ℝ (Fin n) → ℂ) : Prop :=
  Integrable f volume ∧
    ∃ C : ℝ, 0 < C ∧
      (∀ x, ‖f x‖ ≤ C * gaussianWeight a x) ∧
      (∀ y, ‖fourierTransform f y‖ ≤ C * gaussianWeight a y)

/-- Multiindices `α` with `|α| = k`. -/
noncomputable def degreeMultiindices (n k : ℕ) : Finset (Fin n → ℕ) :=
  ((Fintype.piFinset fun _ : Fin n => Finset.range (k + 1)).filter fun α => ∑ j, α j = k)

/-- The orthogonal projection `P_k(f)` onto the span of `{Φ_α : |α| = k}`. -/
noncomputable def hermiteProjection {n : ℕ} (k : ℕ) (f : EuclideanSpace ℝ (Fin n) → ℂ)
    (x : EuclideanSpace ℝ (Fin n)) : ℂ :=
  ∑ α ∈ degreeMultiindices n k,
    (∫ y, f y * (hermiteFunctionMv α y : ℂ)) * (hermiteFunctionMv α x : ℂ)

/-- The `L²` norm of a complex-valued function on `ℝⁿ`. -/
noncomputable def l2Norm {n : ℕ} (u : EuclideanSpace ℝ (Fin n) → ℂ) : ℝ :=
  Real.sqrt (∫ x, ‖u x‖ ^ 2)

/--
Theorem 1.1 (Chaurasia–Mishra–Vemuri 2026):
If `a ∈ (0,1)` and `f ∈ E(a)`, then
`‖P_k(f)‖_2 = O((log k)^{1/2} k^{(2n-3)/4} ((1-a)/(1+a))^{k/4})`.
-/
@[eval_problem]
theorem hermite_hardy_several_variables {n : ℕ} (a : ℝ) (f : EuclideanSpace ℝ (Fin n) → ℂ)
    (ha0 : 0 < a) (ha1 : a < 1) (hf : InHardyClass a f) :
    ∃ C : ℝ, 0 < C ∧ ∃ K : ℕ, ∀ k : ℕ, K ≤ k →
      l2Norm (hermiteProjection k f) ≤
        C * Real.sqrt (Real.log k) * (k : ℝ) ^ (((2 : ℝ) * n - 3) / 4) *
          ((1 - a) / (1 + a)) ^ ((k : ℝ) / 4) := by
  sorry

end HermiteHardySeveralVariables
