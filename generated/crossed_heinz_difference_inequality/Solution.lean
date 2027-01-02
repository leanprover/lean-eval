import ChallengeDeps
import Submission

open CrossedHeinzDifferenceInequality
open Matrix
open scoped ComplexOrder

theorem crossed_heinz_difference_inequality {n : ℕ} (A B : Matrix (Fin n) (Fin n) ℂ)
    (hA : A.PosDef) (hB : B.PosDef) (p r : ℝ) (hp : 0 < p) (hr : 0 < r) (hpr : p ≠ r)
    (N : Matrix (Fin n) (Fin n) ℂ → ℝ) (hN : IsUnitarilyInvariantNorm N) :
    let D := matRpow A p * matRpow B (-r) - matRpow B p * matRpow A (-r)
    ((p + r) / |p - r|) * N (matRpow A (p - r) - matRpow B (p - r)) ≤ N (rePart D) ∧
    N (rePart D) ≤ N D ∧
    (A ≠ B → ((p + r) / |p - r|) * N (matRpow A (p - r) - matRpow B (p - r)) < N (rePart D)) := by
  exact Submission.crossed_heinz_difference_inequality A B hA hB p r hp hr hpr N hN
