import Mathlib
import EvalTools.Markers

/-!
# Rapid mixing of the Glauber dynamics on (Δ+2)-colorings

This module formalizes Theorem 1.2 from:
Clayton Mizgerd, *The Glauber dynamics mixes rapidly on (Δ+2)-colorings*,
arXiv:2612.51126v1 (31 December 2026).

Theorem 1.2:
"There is an absolute constant C > 0 such that for every finite simple graph G
on n ≥ 1 vertices of maximum degree at most Δ > 0, every integer q ≥ Δ + 2,
and every 0 < η < 1/2,
  T_rel ≤ C n Δ^C,    T_mix(η) ≤ C n Δ^C (n + log(1/η))."

The single-site heat-bath Glauber dynamics chooses a vertex uniformly and
recolours it uniformly among the colours not used by its neighbours.
T_rel is the reciprocal of the absolute spectral gap, and T_mix(η) is the first time at
which the total-variation distance to the uniform distribution on proper
q-colourings is at most η, from every proper starting colouring.
-/

namespace GlauberDynamicsColoringMixing

open Finset
open scoped BigOperators

/-- A (not necessarily proper) q-colouring of the vertices `Fin n`. -/
abbrev Coloring (n q : ℕ) := Fin n → Fin q

/-- `σ` is a proper q-colouring of `G`. -/
def IsProper {n q : ℕ} (G : SimpleGraph (Fin n)) (σ : Coloring n q) : Prop :=
  ∀ u v, G.Adj u v → σ u ≠ σ v

/-- The finite set of proper q-colourings of `G`. -/
noncomputable def properColorings {n q : ℕ} (G : SimpleGraph (Fin n)) : Finset (Coloring n q) := by
  classical
  exact Finset.univ.filter (IsProper (q := q) G)

/-- Colour `c` is available at vertex `v` in colouring `σ` when no neighbour of `v` has
colour `c`. -/
def ColorAvailable {n q : ℕ} (G : SimpleGraph (Fin n)) (σ : Coloring n q) (v : Fin n)
    (c : Fin q) : Prop :=
  ∀ u, G.Adj v u → σ u ≠ c

/-- The number of colours available at `v`. -/
noncomputable def availableCount {n q : ℕ} (G : SimpleGraph (Fin n)) (σ : Coloring n q)
    (v : Fin n) : ℕ := by
  classical
  exact (Finset.univ.filter (fun c : Fin q => ColorAvailable G σ v c)).card

/-- `τ` is obtained from `σ` by recolouring only the vertex `v`. -/
def RecolorOnly {n q : ℕ} (σ τ : Coloring n q) (v : Fin n) : Prop :=
  ∀ u, u ≠ v → τ u = σ u

/-- One step of the single-site heat-bath Glauber dynamics.
The probability of moving from `σ` to `τ` is the average, over vertices `v`,
of the probability of producing `τ` by recolouring `v` uniformly among its available colours. -/
noncomputable def glauberStep {n q : ℕ} (G : SimpleGraph (Fin n)) (σ τ : Coloring n q) : ℝ := by
  classical
  exact (n : ℝ)⁻¹ * ∑ v : Fin n,
    if RecolorOnly σ τ v ∧ ColorAvailable G σ v (τ v) then
      (availableCount G σ v : ℝ)⁻¹
    else 0

/-- The distribution after `t` steps, started from `σ`. -/
noncomputable def glauberIter {n q : ℕ} (G : SimpleGraph (Fin n)) :
    ℕ → Coloring n q → Coloring n q → ℝ
  | 0, σ, τ => if σ = τ then 1 else 0
  | t + 1, σ, τ => ∑ ρ ∈ properColorings (q := q) G, glauberIter G t σ ρ * glauberStep G ρ τ

/-- The uniform distribution on the proper q-colourings of `G`. -/
noncomputable def uniformProper {n q : ℕ} (G : SimpleGraph (Fin n)) (τ : Coloring n q) : ℝ := by
  classical
  exact if τ ∈ properColorings (q := q) G then ((properColorings (q := q) G).card : ℝ)⁻¹ else 0

/-- Total variation distance between two real-valued distributions on colourings,
restricted to the proper colourings. -/
noncomputable def totalVariation {n q : ℕ} (G : SimpleGraph (Fin n))
    (μ ν : Coloring n q → ℝ) : ℝ :=
  (1 / 2) * ∑ τ ∈ properColorings (q := q) G, |μ τ - ν τ|

/-- The mixing time `T_mix(η)`: the least `t` such that, from every proper starting
colouring, the total variation distance to uniform is at most `η`. -/
noncomputable def mixingTime {n q : ℕ} (G : SimpleGraph (Fin n)) (η : ℝ) : ℕ :=
  sInf {t : ℕ | ∀ σ ∈ properColorings (q := q) G,
    totalVariation G (glauberIter G t σ) (uniformProper (q := q) G) ≤ η}

/-- The Dirichlet form of the Glauber chain. -/
noncomputable def dirichletForm {n q : ℕ} (G : SimpleGraph (Fin n))
    (f : Coloring n q → ℝ) : ℝ :=
  (1 / 2) * ∑ σ ∈ properColorings (q := q) G, ∑ τ ∈ properColorings (q := q) G,
    uniformProper (q := q) G σ * glauberStep G σ τ * (f σ - f τ) ^ 2

/-- The variance of `f` under the uniform distribution on proper colourings. -/
noncomputable def coloringVariance {n q : ℕ} (G : SimpleGraph (Fin n))
    (f : Coloring n q → ℝ) : ℝ :=
  ∑ σ ∈ properColorings (q := q) G,
    uniformProper (q := q) G σ *
      (f σ - ∑ τ ∈ properColorings (q := q) G, uniformProper (q := q) G τ * f τ) ^ 2

/-- Apply the Glauber transition kernel to a function. -/
noncomputable def applyGlauber {n q : ℕ} (G : SimpleGraph (Fin n))
    (f : Coloring n q → ℝ) (σ : Coloring n q) : ℝ :=
  ∑ τ ∈ properColorings (q := q) G, glauberStep G σ τ * f τ

/-- Squared `L²` norm of `f` under the uniform distribution on proper colourings. -/
noncomputable def l2NormSq {n q : ℕ} (G : SimpleGraph (Fin n)) (f : Coloring n q → ℝ) : ℝ :=
  ∑ σ ∈ properColorings (q := q) G, uniformProper (q := q) G σ * (f σ) ^ 2

/-- `f` has mean zero under the uniform distribution on proper colourings. -/
noncomputable def meanZero {n q : ℕ} (G : SimpleGraph (Fin n)) (f : Coloring n q → ℝ) : Prop :=
  ∑ σ ∈ properColorings (q := q) G, uniformProper (q := q) G σ * f σ = 0

/-- The operator norm of the Glauber transition operator on mean-zero functions. -/
noncomputable def meanZeroOperatorNorm {n q : ℕ} (G : SimpleGraph (Fin n)) : ℝ :=
  sInf {b : ℝ | 0 ≤ b ∧ ∀ f : Coloring n q → ℝ, meanZero (q := q) G f →
    Real.sqrt (l2NormSq (q := q) G (applyGlauber (q := q) G f)) ≤
      b * Real.sqrt (l2NormSq (q := q) G f)}

/-- The absolute spectral gap `1 - ‖P‖` on mean-zero functions. -/
noncomputable def absoluteSpectralGap {n q : ℕ} (G : SimpleGraph (Fin n)) : ℝ :=
  1 - meanZeroOperatorNorm (q := q) G

/-- The relaxation time `T_rel`, the reciprocal of the spectral gap. -/
noncomputable def relaxationTime {n q : ℕ} (G : SimpleGraph (Fin n)) : ℝ :=
  (absoluteSpectralGap (q := q) G)⁻¹

/--
Theorem 1.2 (Mizgerd 2026): there is an absolute constant `C > 0` such that for every
finite simple graph `G` on `n ≥ 1` vertices of maximum degree at most `Δ > 0`,
every integer `q ≥ Δ + 2`, and every `0 < η < 1/2`,
`T_rel ≤ C n Δ^C` and `T_mix(η) ≤ C n Δ^C (n + log(1/η))`.
-/
@[eval_problem]
theorem glauber_dynamics_coloring_mixing :
    ∃ C : ℝ, 0 < C ∧
      ∀ (n : ℕ) (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] (Δ q : ℕ) (η : ℝ),
        1 ≤ n → 0 < Δ → G.maxDegree ≤ Δ → Δ + 2 ≤ q → 0 < η → η < 1 / 2 →
          relaxationTime (q := q) G ≤ C * (n : ℝ) * (Δ : ℝ) ^ C ∧
          (mixingTime (q := q) G η : ℝ) ≤
            C * (n : ℝ) * (Δ : ℝ) ^ C * ((n : ℝ) + Real.log (1 / η)) := by
  sorry

end GlauberDynamicsColoringMixing
