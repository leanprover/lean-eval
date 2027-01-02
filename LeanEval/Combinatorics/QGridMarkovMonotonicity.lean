import Mathlib
import EvalTools.Markers

/-!
# Monotonicity of `q`-Grid Markov Numbers (Oğuz–Sagan)

For nonnegative integers `x, y : ℕ`, the generalized Christoffel path `c_{x, y}` is the
North-East lattice path from `(0, 0)` to `(x, y)` whose highest point on the vertical line through
`(i, 0)` is `(i, ⌊iy/x⌋)` for `0 ≤ i ≤ x` when `x > 0`, and which is `b^y` when `x = 0` (coded as
a word in `{a, b}`, where `a` is an East step and `b` is a North step). It stays weakly below
the segment from `(0, 0)` to `(x, y)` and passes through every lattice point on it. Replacing
each `a` by
`A(q) = [[q², q], [q², 1 + q]]` and each `b` by `B(q) = [[q + q², 1], [q, 1]]` in
`Matrix (Fin 2) (Fin 2) ℤ[q]`, the `q`-grid Markov number `gm_q(x, y)` is the `(1, 2)`-entry
of the resulting matrix product `M(q)^{c_{x, y}}`. At `q = 1`, `gm_1(x, y)` recovers the grid
Markov numbers of Lagisquet–Pelantová–Tavenas–Vuillon (and the classical Markov numbers `m_{y/x}`
when `y ≤ x` and `gcd(x, y) = 1`).

Ordering polynomials in `ℤ[q]` coefficientwise (`f < g` iff every coefficient of `g - f` is
nonnegative and `f ≠ g`), Ezgi Kantarcı Oğuz and Bruce E. Sagan proved `q`-analogues of all
three of Aigner's monotonicity conjectures for grid Markov numbers: fixed numerator, fixed
denominator, and fixed sum.

## Reference
* Ezgi Kantarcı Oğuz and Bruce E. Sagan, *A `q`-analogue of the grid Markov numbers and
  monotonicity results*, arXiv:2612.50545v1, Theorem 1.4.
-/

open Polynomial

namespace QGridMarkovMonotonicity

/-- The `q`-Markov matrix `A(q) = [[q², q], [q², 1 + q]]` associated with an East step. -/
noncomputable def matA : Matrix (Fin 2) (Fin 2) ℤ[X] :=
  !![X ^ 2, X; X ^ 2, 1 + X]

/-- The `q`-Markov matrix `B(q) = [[q + q², 1], [q, 1]]` associated with a North step. -/
noncomputable def matB : Matrix (Fin 2) (Fin 2) ℤ[X] :=
  !![X + X ^ 2, 1; X, 1]

/-- The generalized Christoffel word `c_{x, y}` from `(0, 0)` to `(x, y)`, where `true`
encodes an East step (`a`) and `false` encodes a North step (`b`). -/
def christoffelWord (x y : ℕ) : List Bool :=
  if x = 0 then List.replicate y false
  else (List.range x).flatMap fun i =>
    true :: List.replicate (((i + 1) * y) / x - (i * y) / x) false

/-- The matrix product `M(q)^w` obtained by mapping East steps to `A(q)` and North steps to
`B(q)`. -/
noncomputable def wordMatrix (w : List Bool) : Matrix (Fin 2) (Fin 2) ℤ[X] :=
  w.foldl (fun M step => M * if step then matA else matB) 1

/-- The `q`-grid Markov number `gm_q(x, y) = (M(q)^{c_{x, y}})_{1, 2}`. -/
noncomputable def qGridMarkov (x y : ℕ) : ℤ[X] :=
  wordMatrix (christoffelWord x y) 0 1

/-- Strict coefficientwise inequality on `ℤ[X]`: `g - f` has nonnegative coefficients and
`f ≠ g`. -/
def PolyCoeffLt (f g : ℤ[X]) : Prop :=
  (∀ k : ℕ, f.coeff k ≤ g.coeff k) ∧ f ≠ g

/-- **Oğuz–Sagan, Theorem 1.4**: For all `(x, y) ∈ ℕ²`:
1. (Fixed denominator) If `x > y`, then `gm_q(x, y) < gm_q(x, y + 1)`.
2. (Fixed numerator) If `x ≥ y`, then `gm_q(x, y) < gm_q(x + 1, y)`.
3. (Fixed sum) If `x ≥ y ≥ 1`, then `gm_q(x, y) < gm_q(x + 1, y - 1)`.

Here `gm_q(x, y)` refines `m_{y/x}`, so varying `y` fixes the denominator and varying `x` fixes
the numerator, as in the headings of Sections 5.1 and 5.2 of the paper. The statement of
Theorem 1.4 there swaps the first two labels. -/
@[eval_problem]
theorem q_grid_markov_monotonicity (x y : ℕ) :
    (y < x → PolyCoeffLt (qGridMarkov x y) (qGridMarkov x (y + 1))) ∧
    (y ≤ x → PolyCoeffLt (qGridMarkov x y) (qGridMarkov (x + 1) y)) ∧
    (1 ≤ y → y ≤ x → PolyCoeffLt (qGridMarkov x y) (qGridMarkov (x + 1) (y - 1))) := by
  sorry

end QGridMarkovMonotonicity
