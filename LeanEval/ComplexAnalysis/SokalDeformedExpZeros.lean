import Mathlib
import EvalTools.Markers

/-!
# Zeros of the Deformed Exponential and Conjectures of Sokal (Xie–Zhang)

For `z ∈ ℂ` and `q ∈ ℂ` with `|q| ≤ 1`, the *deformed exponential function* is the entire
function
`F(z, q) = ∑_{j ≥ 0} q^(j(j - 1) / 2) * z^j / j!`,
which satisfies the pantograph equation `F_z(z, q) = F(q z, q)` with `F(0, q) = 1`.

Alan Sokal conjectured that for `|q| < 1` all zeros of `F(·, q)` are simple and have distinct
moduli, which (by the Schwarz lemma) implies separation by a factor of `|q|`
(`|x_k(q)| < |q| * |x_{k+1}(q)|`); he suggested both also hold for `|q| = 1`. Eremenko and
Ostrovskii asked whether the deformed exponential can have a multiple zero on `|q| = 1`.
Guiyu Xie and Cheng Zhang proved Sokal's conjectures on simplicity and modulus separation for
all `0 < |q| ≤ 1`, `q ≠ 1`, answering Eremenko and Ostrovskii's question as well.

## Reference
* Guiyu Xie and Cheng Zhang, *Zeros of the Deformed Exponential and Conjectures of Sokal*,
  arXiv:2612.50806v1 (31 December 2026), Theorem 1.1.
-/

namespace SokalDeformedExpZeros

/-- The deformed exponential function `F(z, q) = ∑_{j ≥ 0} q^(j(j - 1) / 2) * z^j / j!`. -/
noncomputable def deformedExp (z q : ℂ) : ℂ :=
  ∑' j : ℕ, q ^ (j * (j - 1) / 2) * z ^ j / (j.factorial : ℂ)

/-- **Xie–Zhang (2026), Theorem 1.1** (Sokal's simplicity and modulus-separation conjectures):
For every `q ∈ ℂ` with `0 < |q| ≤ 1` and `q ≠ 1`, all zeros of `z ↦ F(z, q)` are simple,
and there is a sequence `x : ℕ → ℂ` exhausting all zeros of `z ↦ F(z, q)` such that
`|x k| < |q| * |x (k + 1)|` for every `k : ℕ`. -/
@[eval_problem]
theorem sokal_deformed_exponential_zeros
    (q : ℂ) (hq_pos : 0 < ‖q‖) (hq_le : ‖q‖ ≤ 1) (hq_ne : q ≠ 1) :
    (∀ z : ℂ, deformedExp z q = 0 → deriv (fun w => deformedExp w q) z ≠ 0) ∧
    (∃ x : ℕ → ℂ,
      (∀ z : ℂ, deformedExp z q = 0 ↔ ∃ k : ℕ, z = x k) ∧
      ∀ k : ℕ, ‖x k‖ < ‖q‖ * ‖x (k + 1)‖) := by
  sorry

end SokalDeformedExpZeros
