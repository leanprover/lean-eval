import Mathlib
import EvalTools.Markers

/-!
# Proof of Singh and Barman's Conjecture on Hook Length Biases (Lin–Zang)

For integers `t ≥ 2` and `n ≥ 0`, a partition of `n` is *`t`-regular* if none of its parts is
divisible by `t`. Let `b_{t, 2}(n)` denote the total number of cells of hook length `2` across
all `t`-regular partitions of `n`.

Singh and Barman proved `b_{3, 2}(n) ≥ b_{2, 2}(n)` for all `n > 3` and conjectured that
`b_{t+1, 2}(n) ≥ b_{t, 2}(n)` holds for all `t ≥ 3` and `n ≥ 0`. After Barman, Mahanta, and
Singh settled `t = 3` and Kim proved the inequality for sufficiently large `n`, Hongshu Lin and
Wenston J. T. Zang proved the conjecture in full.

Here partitions of `n` are represented by Mathlib's `YoungDiagram` (a finite lower set of
`0`-indexed cells `(r, c) : ℕ × ℕ`, with `d.card : ℕ`, row length `d.rowLen r : ℕ`, and
column length `d.colLen c : ℕ`, so `(r, c) ∈ d ↔ c < d.rowLen r ↔ r < d.colLen c`).

## Reference
* Hongshu Lin and Wenston J. T. Zang, *Proof of Singh and Barman's conjecture on hook length biases*,
  arXiv:2510.19185v2 (19 November 2025), Theorem 1.5.
-/

namespace SinghBarmanHookBias

/-- A Mathlib `YoungDiagram` `d` is *`t`-regular* if none of its nonzero row lengths (parts)
is divisible by `t`. -/
def IsTRegular (t : ℕ) (d : YoungDiagram) : Prop :=
  ∀ r : ℕ, d.rowLen r ≠ 0 → ¬ (t ∣ d.rowLen r)

/-- The hook length of a cell `p = (r, c) ∈ d` in a Mathlib `YoungDiagram` `d`. Since
`(r, c) ∈ d` implies `c < d.rowLen r` and `r < d.colLen c`, the arm length is
`d.rowLen r - c - 1`, the leg length is `d.colLen c - r - 1`, and the hook length is
`arm + leg + 1`. -/
def hookLength (d : YoungDiagram) (p : ℕ × ℕ) : ℕ :=
  (d.rowLen p.1 - p.2 - 1) + (d.colLen p.2 - p.1 - 1) + 1

/-- The total number `b_{t, 2}(n)` of `2`-hooks across all `t`-regular partitions of `n`,
counted via `Nat.card` over the finite subtype of pairs `(d, p)` where `d : YoungDiagram` is
`t`-regular with `d.card = n` and `p ∈ d` satisfies `hookLength d p = 2`. -/
noncomputable def twoHookCount (t n : ℕ) : ℕ :=
  Nat.card { x : YoungDiagram × (ℕ × ℕ) //
    x.1.card = n ∧ IsTRegular t x.1 ∧ x.2 ∈ x.1 ∧ hookLength x.1 x.2 = 2 }

/-- **Lin–Zang (2025), Theorem 1.5** (Singh–Barman conjecture): For all integers `t ≥ 3` and
`n ≥ 0`, `b_{t+1, 2}(n) ≥ b_{t, 2}(n)`. -/
@[eval_problem]
theorem singh_barman_hook_length_bias (t n : ℕ) (ht : 3 ≤ t) :
    twoHookCount t n ≤ twoHookCount (t + 1) n := by
  sorry

end SinghBarmanHookBias
