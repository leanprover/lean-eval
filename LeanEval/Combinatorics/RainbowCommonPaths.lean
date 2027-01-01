import Mathlib
import EvalTools.Markers

/-!
# Rainbow Commonness and Uncommonness of Paths (Dionigi–Zucal)

Let `P_{m+1}` denote the path graph on `ℓ = m + 1` vertices (with `m ≥ 1` edges). Given a
symmetric `q`-edge-colouring `c` of the complete graph `K_n` (with `q ≥ m`), an injective copy
`f : Fin (m + 1) → Fin n` of `P_{m+1}` is *rainbow* if its `m` edge colours
`i ↦ c (f i.castSucc) (f i.succ)` are pairwise distinct.

In a uniform independent `q`-edge-colouring of `K_n`, the expected fraction of injective copies
of `P_{m+1}` that are rainbow is the benchmark `U_{P_{m+1}, q} = (q)_m / q^m`, where
`(q)_m = q(q - 1)⋯(q - m + 1)` is the falling factorial. By averaging, for every `n ≥ m + 1`
there exists a `q`-edge-colouring achieving rainbow density at least `U_{P_{m+1}, q}`. Thus
`P_{m+1}` is *`q`-rainbow common* if the asymptotic maximum rainbow density over all symmetric
`q`-edge-colourings of `K_n` as `n → ∞` equals `U_{P_{m+1}, q}` (equivalently, is at most
`U_{P_{m+1}, q} + ε` for every `ε > 0` and all sufficiently large `n`), and *rainbow common* if
it is `q`-rainbow common for every admissible `q ≥ m`.

Pierfrancesco Dionigi and Giulio Zucal proved that a path `P_ℓ` (`ℓ = m + 1 ≥ 2`) is rainbow
common if and only if `ℓ ≤ 4` (`m ≤ 3`), and that every longer path `P_ℓ` (`ℓ ≥ 5`, `m ≥ 4`)
is `(ℓ - 1)`-rainbow uncommon. This proves the conjecture of De Silva et al. that `P_4` is `3`-rainbow common and disproves
the conjecture of Bates et al. that every forest is rainbow common. (Uncommonness at `q = m`
does not propagate to larger `q`: Dionigi and Zucal also show in Theorem B that `P_5` is
`4`-rainbow uncommon yet `q`-rainbow common for every `q ≥ 5`.)

## Reference
* Pierfrancesco Dionigi and Giulio Zucal, *Rainbow Commonness and Uncommonness of Paths*,
  arXiv:2612.51107v1, Theorem A.
-/

namespace RainbowCommonPaths

/-- The rainbow density of the `m`-edge path `P_{m+1}` in a `q`-edge-colouring `c` of `K_n`:
the fraction of injective maps `f : Fin (m + 1) → Fin n` whose `m` consecutive edge colours are
pairwise distinct. -/
noncomputable def rainbowPathDensity (m n q : ℕ) (c : Fin n → Fin n → Fin q) : ℝ :=
  open Classical in
  (((Finset.univ : Finset (Fin (m + 1) → Fin n)).filter (fun f =>
      Function.Injective f ∧
      Function.Injective (fun i : Fin m => c (f i.castSucc) (f i.succ)))).card : ℝ) /
  (((Finset.univ : Finset (Fin (m + 1) → Fin n)).filter Function.Injective).card : ℝ)

/-- The uniform independent `q`-edge-colouring rainbow benchmark `(q)_m / q^m`. -/
noncomputable def uniformRainbowBenchmark (m q : ℕ) : ℝ :=
  ((Nat.descFactorial q m : ℕ) : ℝ) / (q : ℝ) ^ m

/-- The `m`-edge path `P_{m+1}` is *`q`-rainbow common* if for every `ε > 0`, for all
sufficiently large `n`, every symmetric `q`-edge-colouring of `K_n` has `P_{m+1}`-rainbow
density at most `(q)_m / q^m + ε`. -/
def IsQRainbowCommonPath (m q : ℕ) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ N₀ : ℕ, ∀ n ≥ max N₀ (m + 1),
    ∀ c : Fin n → Fin n → Fin q, (∀ u v, c u v = c v u) →
      rainbowPathDensity m n q c ≤ uniformRainbowBenchmark m q + ε

/-- The `m`-edge path `P_{m+1}` is *rainbow common* if it is `q`-rainbow common for every
admissible palette size `q ≥ m`. -/
def IsRainbowCommonPath (m : ℕ) : Prop :=
  ∀ q ≥ m, IsQRainbowCommonPath m q

/-- **Dionigi–Zucal, Theorem A**: For every `m ≥ 1` (so `P_{m+1}` has `ℓ = m + 1 ≥ 2` vertices
and `m` edges), `P_{m+1}` is rainbow common (i.e. `q`-rainbow common for all `q ≥ m`) if and
only if `m ≤ 3` (`ℓ ≤ 4`). Moreover, for every `m ≥ 4` (`ℓ ≥ 5`), `P_{m+1}` is `m`-rainbow
uncommon. -/
@[eval_problem]
theorem rainbow_common_paths_classification (m : ℕ) (hm : 1 ≤ m) :
    (IsRainbowCommonPath m ↔ m ≤ 3) ∧
    (4 ≤ m → ¬ IsQRainbowCommonPath m m) := by
  sorry

end RainbowCommonPaths
