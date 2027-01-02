import Mathlib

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



end SharpHansonWright
