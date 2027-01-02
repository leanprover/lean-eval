import Mathlib

/-!
# Triangle Inequality for the Quadratic Symmetric Modulus (Aouichaoui–Bourin)

Mohamed Amine Aouichaoui and Jean-Christophe Bourin proved a dimension-free triangle
inequality for the quadratic symmetric modulus `|A|_qsym = √((A^* A + A A^*) / 2)` in
every symmetric (unitarily invariant) matrix norm, answering Problem 6.14 of Bourin–Zhang.
The constant `2^(1/4)` is attained for the operator norm whenever `d ≥ 4` and `m ≥ 2`
(Proposition 4.3).

> **Theorem 4.2.** Let `{A_k}_{k=1}^m` be in `M_d(ℂ)`. Then, for every symmetric norm `‖·‖`
> on `M_d(ℂ)`,
> `‖ |∑_{k=1}^m A_k|_qsym ‖ ≤ 2^(1/4) ‖ ∑_{k=1}^m |A_k|_qsym ‖.`

## Reference
* Mohamed Amine Aouichaoui and Jean-Christophe Bourin, *Inequalities for the quadratic
  symmetric modulus and positive linear maps*, arXiv:2612.47883v1 (30 December 2026),
  Theorem 4.2.
-/

namespace QuadraticSymmetricModulusTriangle

open Matrix
open scoped ComplexOrder

/-- The positive semidefinite matrix `(Xᴴ * X + X * Xᴴ) / 2`, written as `Yᴴ * Y + Y * Yᴴ`
for `Y = (√2)⁻¹ • X`. -/
noncomputable def qsymInner {d : ℕ} (X : Matrix (Fin d) (Fin d) ℂ) :
    Matrix (Fin d) (Fin d) ℂ :=
  let Y := (((Real.sqrt 2)⁻¹ : ℝ) : ℂ) • X
  Yᴴ * Y + Y * Yᴴ



/-- The quadratic symmetric modulus `|X|_qsym = √((Xᴴ * X + X * Xᴴ) / 2)`. -/
noncomputable def qsym {d : ℕ} (X : Matrix (Fin d) (Fin d) ℂ) : Matrix (Fin d) (Fin d) ℂ :=
  cfc Real.sqrt (qsymInner X)

/-- Predicate for a symmetric (unitarily invariant) norm on `M_d(ℂ)`. -/
def IsSymmetricNorm {d : ℕ} (N : Matrix (Fin d) (Fin d) ℂ → ℝ) : Prop :=
  (∀ X, 0 ≤ N X) ∧
  (∀ X, N X = 0 ↔ X = 0) ∧
  (∀ (c : ℂ) (X : Matrix (Fin d) (Fin d) ℂ), N (c • X) = ‖c‖ * N X) ∧
  (∀ X Y, N (X + Y) ≤ N X + N Y) ∧
  (∀ (U V : Matrix.unitaryGroup (Fin d) ℂ) (X : Matrix (Fin d) (Fin d) ℂ),
    N (U.1 * X * V.1) = N X)



end QuadraticSymmetricModulusTriangle
