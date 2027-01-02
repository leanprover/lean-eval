import ChallengeDeps
import Submission

open QuadraticSymmetricModulusTriangle
open Matrix
open scoped ComplexOrder

theorem quadratic_symmetric_modulus_triangle {d m : ℕ} (A : Fin m → Matrix (Fin d) (Fin d) ℂ)
    (N : Matrix (Fin d) (Fin d) ℂ → ℝ) (hN : IsSymmetricNorm N) :
    N (qsym (∑ k : Fin m, A k)) ≤ (2 : ℝ) ^ ((1 : ℝ) / 4) * N (∑ k : Fin m, qsym (A k)) := by
  exact Submission.quadratic_symmetric_modulus_triangle A N hN
