import Mathlib
import EvalTools.Markers

namespace LeanEval.Topology.KervaireInvariantOne

/-!
# The Kervaire class in the 126-stem

Lin, Wang and Xu proved that `h₆²` survives the mod 2 Adams spectral sequence of the sphere. By
Browder's theorem this is equivalent to the existence of a closed smooth framed manifold of
dimension 126 with Kervaire invariant one, the last open case of the Kervaire invariant problem.

Mathlib has neither the Adams spectral sequence nor the Kervaire invariant. We state the survival
of `h₆²` through the Adams filtration. A map has Adams filtration at least `s` if it is, up to
homotopy, a composite of `s` maps each of which induces zero on mod 2 homology. By Adams'
computation of the first two lines of the `E₂`-page, the only nonzero class in stem 126 and
filtration at most 2 is `h₆²`. So `h₆²` survives if and only if some element of the stable stem
126 has Adams filtration less than 3.

We use maps of spheres and spaces in place of spectra. For `m ≥ 256` the group `π_{m+126}(𝕊ᵐ)` is
stable. A stable factorization can be taken through finite complexes whose cells have dimension
between `m` and `m + 128`, where maps of spaces and maps of spectra agree up to homotopy. In the
other direction, a factorization through arbitrary spaces gives one through reduced suspension
spectra, after restricting each space to the path component that the sphere lands in and
replacing it by a CW approximation.

The statement that `π_{m+126}(𝕊ᵐ)` is not zero would be weaker: that group also contains
3-torsion.
-/

open CategoryTheory AlgebraicTopology

/-- The map `f` induces zero on `Hₖ(-; 𝔽₂)` for every `k ≥ 1`. Degree 0 plays no role below: a
map out of a sphere of positive dimension lands in a single path component. -/
def IsModTwoTrivial {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] (f : C(X, Y)) : Prop :=
  ∀ k : ℕ, 1 ≤ k →
    ((singularHomologyFunctor (ModuleCat.{0} (ZMod 2)) k).obj
      (ModuleCat.of (ZMod 2) (ZMod 2))).map (TopCat.ofHom f) = 0

/-- The map `f` has Adams filtration at least `s`: up to homotopy it is a composite of `s` maps
that are zero on mod 2 homology (after an arbitrary first map, which changes nothing for
`s ≥ 1`). -/
def AdamsFiltrationAtLeast : (s : ℕ) → {X Y : Type} → [TopologicalSpace X] →
    [TopologicalSpace Y] → C(X, Y) → Prop
  | 0, _, _, _, _, _ => True
  | s + 1, X, Y, _, _, f => ∃ (Z : Type) (_ : TopologicalSpace Z) (g : C(X, Z)) (h : C(Z, Y)),
      AdamsFiltrationAtLeast s g ∧ IsModTwoTrivial h ∧ f.Homotopic (h.comp g)

/-- **The Kervaire class `θ₆` exists** (Lin–Wang–Xu). In the stable range there is a map
`𝕊ᵐ⁺¹²⁶ → 𝕊ᵐ` which is not homotopic to a composite of three maps that are zero on mod 2
homology. Equivalently, `h₆²` survives the Adams spectral sequence. -/
@[eval_problem]
theorem exists_kervaire_class_stem_126 (m : ℕ) (hm : 256 ≤ m) :
    ∃ f : C(Metric.sphere (0 : EuclideanSpace ℝ (Fin (m + 126 + 1))) 1,
        Metric.sphere (0 : EuclideanSpace ℝ (Fin (m + 1))) 1),
      ¬ AdamsFiltrationAtLeast 3 f := by
  sorry

end LeanEval.Topology.KervaireInvariantOne
