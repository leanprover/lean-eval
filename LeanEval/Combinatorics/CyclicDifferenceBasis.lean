import Mathlib
import EvalTools.Markers

/-!
# Asymptotically Optimal Difference Bases in Cyclic Groups (Li–Li–Luo)

A subset `A ⊆ ℤ / nℤ` is a *`g`-difference basis* of the cyclic group `C_n = ℤ / nℤ` if every
element `z ∈ ℤ / nℤ` has at least `g` ordered representations `z = x - y` with `x, y ∈ A`.
By counting ordered pairs in `A × A`, every `g`-difference basis satisfies `|A| ≥ √(g n)`.

Kilian, Kipnis, and Leiserson (1989) conjectured that for `g = 1`, the minimum size of a
difference basis in `C_n` is asymptotic to `√n`. Shitao Li, Yang Li, and Gaojun Luo proved
this conjecture with a quantitative error term uniformly for all `1 ≤ g ≤ n`: for every
`0 < c < (1 / 2) * √((19 / 99) * log 2)`,
`η_g(C_n) = √(g n) * (1 + O_c(exp(-c √(log n))))`.

## Reference
* Shitao Li, Yang Li, and Gaojun Luo, *Asymptotically Optimal Difference Bases in Finite Abelian
  Groups*, arXiv:2612.50646v1 (31 December 2026), Theorem 1.1.
-/

namespace CyclicDifferenceBasis

/-- A subset `A : Finset (ZMod n)` is a *`g`-difference basis* of `ZMod n` if every
`z : ZMod n` has at least `g` ordered representations `z = x - y` with `x, y ∈ A`. -/
def IsGDifferenceBasis (n g : ℕ) (A : Finset (ZMod n)) : Prop :=
  ∀ z : ZMod n, g ≤ ((A ×ˢ A).filter (fun p => p.1 - p.2 = z)).card

/-- **Li–Li–Luo (2026), Theorem 1.1** (settling the 1989 Kilian–Kipnis–Leiserson conjecture):
For every `0 < c < (1 / 2) * √((19 / 99) * log 2)`, there exist `K > 0` and `N₀ ≥ 2` such
that for all `n ≥ N₀` and all `1 ≤ g ≤ n`, `ZMod n` admits a `g`-difference basis `A`
of size at most `√(g n) * (1 + K * exp(-c √(log n)))`. (The matching lower bound
`√(g n) ≤ |A|` holds automatically by counting ordered pairs in `A × A`.) -/
@[eval_problem]
theorem cyclic_difference_basis_asymptotic
    (c : ℝ) (hc0 : 0 < c) (hc1 : c < (1 / 2 : ℝ) * Real.sqrt ((19 / 99 : ℝ) * Real.log 2)) :
    ∃ (K : ℝ) (N₀ : ℕ), 0 < K ∧ 2 ≤ N₀ ∧
    ∀ (n g : ℕ), N₀ ≤ n → 1 ≤ g → g ≤ n →
      ∃ A : Finset (ZMod n), IsGDifferenceBasis n g A ∧
        (A.card : ℝ) ≤
          Real.sqrt ((g : ℝ) * (n : ℝ)) * (1 + K * Real.exp (-c * Real.sqrt (Real.log (n : ℝ)))) := by
  sorry

end CyclicDifferenceBasis
