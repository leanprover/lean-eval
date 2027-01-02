import Mathlib
import EvalTools.Markers

/-!
# Lindqvist’s conjecture for the first eigenfunction in the plane

This module formalizes the case p = 2 of Theorem 1.1 of Marco Gallo and Riccardo Moraschi,
*Lindqvist’s conjecture for the first eigenfunction in the plane*, arXiv:2612.50898v1
(31 December 2026). The paper proves it for the p-Laplacian for every p > 1, answering in the
plane a question of Lindqvist (1994).

Specialised to p = 2 (paraphrase): let Ω ⊂ ℝ² be a bounded convex domain and B ⊂ ℝ² an open
disk, and let u_Ω and u_B be positive first Dirichlet eigenfunctions of -Δ on Ω and on B. Set
α₂(Ω) := sup { α > 0 : u_Ω^α is concave in Ω }, with sup ∅ = 0 (the paper's (1.2)). Then
α₂(Ω) ≤ α₂(B), with equality if and only if Ω is a disk.
-/

namespace LindqvistConjecturePlane

open Set MeasureTheory Metric

/-- The Euclidean plane represented as ℝ². -/
abbrev Plane := EuclideanSpace ℝ (Fin 2)

/-- Predicate for a set being an open disk in the plane. -/
def IsDisk (B : Set Plane) : Prop := ∃ (c : Plane) (r : ℝ), 0 < r ∧ B = Metric.ball c r

/-- The Laplacian operator for a function on the plane. -/
noncomputable def laplacian (u : Plane → ℝ) (x : Plane) : ℝ :=
  iteratedFDeriv ℝ 2 u x ![EuclideanSpace.single 0 1, EuclideanSpace.single 0 1] +
  iteratedFDeriv ℝ 2 u x ![EuclideanSpace.single 1 1, EuclideanSpace.single 1 1]

/-- Predicate for a function being a first Dirichlet eigenfunction on a domain Ω. -/
def IsFirstDirichletEigenfunction (Ω : Set Plane) (u : Plane → ℝ) : Prop :=
  ContDiffOn ℝ 2 u Ω ∧
  ContinuousOn u (closure Ω) ∧
  (∀ x ∈ Ω, 0 < u x) ∧
  (∀ x ∈ frontier Ω, u x = 0) ∧
  ∃ lam : ℝ, 0 < lam ∧ ∀ x ∈ Ω, -laplacian u x = lam * u x

/-- The concavity exponent α₂(Ω) of the first Dirichlet eigenfunction. -/
noncomputable def concavityExponent (Ω : Set Plane) (u : Plane → ℝ) : ℝ :=
  sSup {α : ℝ | 0 < α ∧ ConcaveOn ℝ Ω (fun x => (u x) ^ α)}

/--
Theorem 1.1 (p = 2): For a bounded convex domain Ω and an open disk B, the concavity exponent
of the first Dirichlet eigenfunction of Ω is at most that of B, with equality
if and only if Ω is a disk.
-/
@[eval_problem]
theorem lindqvist_conjecture_plane_laplacian
    (Ω B : Set Plane)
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

end LindqvistConjecturePlane
