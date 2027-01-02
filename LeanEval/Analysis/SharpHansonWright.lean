import Mathlib
import EvalTools.Markers

/-!
# A Sharp Hanson–Wright Inequality by Diagonal Tilting (Skórski)

Maciej Skórski proved a sharp two-sided Laplace transform bound for quadratic forms in
independent unit-variance random variables with sub-Gaussian variance proxy one, achieving the
optimal variance proxy `2 * ‖A‖_F²` and scale parameter `2 * ‖A‖_op` (both attained by Gaussian
inputs) for every real symmetric matrix `A`, not only positive semidefinite ones.

> **Theorem.** Let `X_i` be independent with `𝔼[X_i²] = 1` and `𝔼[e^{u X_i}] ≤ e^{u²/2}` for
> all real `u`. For every real symmetric `A` and `2 |t| ‖A‖_op < 1`,
> `log 𝔼[e^{t (Xᵀ A X - tr A)}] ≤ t² ‖A‖_F² / (1 - 2 |t| ‖A‖_op).`
> Here `‖·‖_F` and `‖·‖_op` denote the Frobenius and operator norms.

## Reference
* Maciej Skórski, *A sharp Hanson–Wright inequality by diagonal tilting*,
  arXiv:2612.51047v1 (31 December 2026), Theorem.
-/

namespace SharpHansonWright

open MeasureTheory ProbabilityTheory Matrix

/-- The squared Frobenius norm `‖A‖_F² = ∑ i, ∑ j, (A i j)²` of a real `n × n` matrix `A`. -/
def frobeniusNormSq {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : ℝ :=
  ∑ i : Fin n, ∑ j : Fin n, (A i j) ^ 2

/-- The Euclidean `ℓ² → ℓ²` operator norm `‖A‖_op` of a real `n × n` matrix `A`. -/
noncomputable def opNorm {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : ℝ :=
  ‖(Matrix.toEuclideanLin A).toContinuousLinearMap‖

/-- The quadratic form `xᵀ A x = ∑ i, ∑ j, x i * A i j * x j`. -/
def quadForm {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (x : Fin n → ℝ) : ℝ :=
  ∑ i : Fin n, ∑ j : Fin n, x i * A i j * x j

/-- **Skórski (2026), Theorem**: Let `X₁, …, X_n` be independent real-valued random variables
on a probability space `(Ω, μ)` satisfying `𝔼[X_i²] = 1` and `𝔼[e^{u X_i}] ≤ e^{u²/2}` for all
`u : ℝ` (the second condition forces `𝔼[X_i] = 0`, so no centering hypothesis is needed).
Then for every real symmetric `n × n` matrix `A` and every `t : ℝ` with
`2 * |t| * ‖A‖_op < 1`, the exponential moment of `t * (Xᵀ A X - tr A)` satisfies
`𝔼[exp (t * (Xᵀ A X - tr A))] ≤ exp (t² * ‖A‖_F² / (1 - 2 * |t| * ‖A‖_op))` (equivalently,
`log 𝔼[exp (t * (Xᵀ A X - tr A))] ≤ t² * ‖A‖_F² / (1 - 2 * |t| * ‖A‖_op)`), formulated via
Lebesgue integrals `∫⁻` so finiteness of the moment generating functions is enforced. -/
@[eval_problem]
theorem sharp_hanson_wright_inequality
    {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ]
    (n : ℕ) (X : Fin n → Ω → ℝ) (hX_meas : ∀ i, Measurable (X i))
    (hX_indep : iIndepFun X μ)
    (hX_sq : ∀ i, ∫ ω, (X i ω) ^ 2 ∂μ = 1)
    (hX_mgf : ∀ i (u : ℝ),
      ∫⁻ ω, ENNReal.ofReal (Real.exp (u * X i ω)) ∂μ ≤ ENNReal.ofReal (Real.exp (u ^ 2 / 2)))
    (A : Matrix (Fin n) (Fin n) ℝ) (hA : A.IsSymm)
    (t : ℝ) (ht : 2 * |t| * opNorm A < 1) :
    ∫⁻ ω, ENNReal.ofReal (Real.exp (t * (quadForm A (fun i => X i ω) - A.trace))) ∂μ ≤
      ENNReal.ofReal (Real.exp (t ^ 2 * frobeniusNormSq A / (1 - 2 * |t| * opNorm A))) := by
  sorry

end SharpHansonWright
