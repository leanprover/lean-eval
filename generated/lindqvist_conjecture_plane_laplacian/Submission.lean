import ChallengeDeps
import Submission.Helpers

open LindqvistConjecturePlane
open Set MeasureTheory Metric

namespace Submission

theorem lindqvist_conjecture_plane_laplacian (Ω B : Set Plane)
    (hΩ_nonempty : Ω.Nonempty)
    (hΩ_open : IsOpen Ω)
    (hΩ_bdd : Bornology.IsBounded Ω)
    (hΩ_conv : Convex ℝ Ω)
    (hB_disk : IsDisk B)
    (uΩ uB : Plane → ℝ)
    (huΩ : IsFirstDirichletEigenfunction Ω uΩ)
    (huB : IsFirstDirichletEigenfunction B uB) :
    concavityExponent Ω uΩ ≤ concavityExponent B uB ∧
    (concavityExponent Ω uΩ = concavityExponent B uB ↔ IsDisk Ω) := by
  sorry

end Submission
