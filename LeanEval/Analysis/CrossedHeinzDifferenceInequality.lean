import Mathlib
import EvalTools.Markers

/-!
# Crossed Heinz Difference Inequality

This module formalizes Theorem 3.1 from:
Mohammad Sababheh and Jean-Christophe Bourin, "A noncommutative trapezoid inequality with
applications to Heinz differences", arXiv:2612.45833v3 (31 December 2026).

Theorem 3.1 (eq. 3.1, p. 7):
Let A, B be positive definite complex n x n matrices, and let p, r > 0 with p ≠ r.
Then for every unitarily invariant norm ‖·‖ on M_n(ℂ),
((p + r) / |p - r|) * ‖A^(p - r) - B^(p - r)‖ ≤ ‖Re(A^p B^(-r) - B^p A^(-r))‖
  ≤ ‖A^p B^(-r) - B^p A^(-r)‖,
and the first inequality is strict if A ≠ B, where Re(T) = (T + T^*)/2.
The sharpness of the constant and the signed form for positive and negative parts,
also stated in Theorem 3.1, are not formalized.
-/

namespace CrossedHeinzDifferenceInequality

open Matrix
open scoped ComplexOrder

/-- The real power `A ^ t`, defined by the continuous functional calculus. For positive
definite `A` the spectrum lies in `(0, ∞)`, so this is the usual matrix power. -/
noncomputable def matRpow {n : ℕ} (A : Matrix (Fin n) (Fin n) ℂ) (t : ℝ) :
    Matrix (Fin n) (Fin n) ℂ :=
  cfc (fun x : ℝ => x ^ t) A

/-- Computes the real part of a matrix, defined as Re(T) = (T + Tᴴ) / 2. -/
noncomputable def rePart {n : ℕ} (T : Matrix (Fin n) (Fin n) ℂ) : Matrix (Fin n) (Fin n) ℂ :=
  ((1 / 2 : ℝ) : ℂ) • (T + Tᴴ)

/-- Predicate for a unitarily invariant norm on M_n(ℂ). -/
def IsUnitarilyInvariantNorm {n : ℕ} (N : Matrix (Fin n) (Fin n) ℂ → ℝ) : Prop :=
  (∀ X, 0 ≤ N X) ∧
  (∀ X, N X = 0 ↔ X = 0) ∧
  (∀ (c : ℂ) (X : Matrix (Fin n) (Fin n) ℂ), N (c • X) = ‖c‖ * N X) ∧
  (∀ X Y, N (X + Y) ≤ N X + N Y) ∧
  (∀ (U V : Matrix.unitaryGroup (Fin n) ℂ) (X : Matrix (Fin n) (Fin n) ℂ), N (U.1 * X * V.1) = N X)

/--
Formalization of Theorem 3.1:
Let A, B be positive definite complex n x n matrices, and let p, r > 0 with p ≠ r.
For every unitarily invariant norm N, with D = A^p B^(-r) - B^p A^(-r),
((p + r) / |p - r|) * N(A^(p - r) - B^(p - r)) ≤ N(Re D) ≤ N(D),
with strict inequality on the left if A ≠ B.
-/
@[eval_problem]
theorem crossed_heinz_difference_inequality {n : ℕ} (A B : Matrix (Fin n) (Fin n) ℂ)
    (hA : A.PosDef) (hB : B.PosDef) (p r : ℝ) (hp : 0 < p) (hr : 0 < r) (hpr : p ≠ r)
    (N : Matrix (Fin n) (Fin n) ℂ → ℝ) (hN : IsUnitarilyInvariantNorm N) :
    let D := matRpow A p * matRpow B (-r) - matRpow B p * matRpow A (-r)
    ((p + r) / |p - r|) * N (matRpow A (p - r) - matRpow B (p - r)) ≤ N (rePart D) ∧
    N (rePart D) ≤ N D ∧
    (A ≠ B → ((p + r) / |p - r|) * N (matRpow A (p - r) - matRpow B (p - r)) < N (rePart D)) := by
  sorry

end CrossedHeinzDifferenceInequality
