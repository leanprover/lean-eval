import Mathlib
import EvalTools.Markers

/-!
# Bhatia–Kittaneh Conjecture for Fractional Powers via Weak Majorization (Lazarević)

In 1997, Rajendra Bhatia and Fuad Kittaneh proved that for positive operators `A, B`, a
contraction `X` and a nonnegative operator-monotone function `f`,
`‖f(A) X - X f(B)‖_Φ ≤ (5/4) ‖f(|A X - X B|)‖_Φ` in every unitarily invariant norm, and asked
whether `5/4` can be replaced by `1`. For `f(t) = t^r`, `0 < r < 1`, normalizing `X` shows this
is equivalent to
`‖A^r X - X B^r‖_Φ ≤ ‖X‖^(1 - r) * ‖|A X - X B|^r‖_Φ`.
By the Ky Fan dominance principle, this follows for all unitarily invariant norms once the
approximation numbers `s_j(T) = inf { ‖T - F‖ : rank(F) < j }` satisfy the weak-majorization
inequality
`∑_{j=1}^m s_j(A^r X - X B^r) ≤ ‖X‖^(1 - r) * ∑_{j=1}^m s_j(A X - X B)^r`
for every integer `m ≥ 1`.

Milan Lazarević proved this weak-majorization inequality (as well as a sharper version for
`A, B ≥ a I`, `a ≥ 0`) on any separable complex Hilbert space without any compactness
assumption on `A X - X B`.

## Reference
* Milan Lazarević, *Weak majorization and sharp commutator inequalities for powers of positive
  operators*, arXiv:2612.47149v1 (29 December 2026), Theorem 1.1, eq. (1.5) (proving the
  conjecture of R. Bhatia and F. Kittaneh, *SIAM J. Matrix Anal. Appl.* 18 (1997), 258–263).
-/

namespace BhatiaKittanehCommutator

/-- The `j`-th approximation number `s_j(T) = inf { ‖T - F‖ : rank(F) < j }` of a bounded
linear operator `T : H →L[ℂ] H`. Uses `Module.rank ℂ` in `Cardinal` so infinite-rank operators
are automatically excluded. -/
noncomputable def approxNum {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    [CompleteSpace H] (T : H →L[ℂ] H) (j : ℕ) : ℝ :=
  sInf ((fun F : H →L[ℂ] H => ‖T - F‖) ''
    { F : H →L[ℂ] H | Module.rank ℂ (LinearMap.range F.toLinearMap) < (j : Cardinal) })

/-- **Lazarević (2026), Theorem 1.1, eq. (1.5)** (Bhatia–Kittaneh 1997 conjecture for fractional
powers): For every separable complex Hilbert space `H`, positive bounded operators
`A, B : H →L[ℂ] H` (`0 ≤ A`, `0 ≤ B`), bounded operator `X : H →L[ℂ] H`, exponent
`0 < r < 1`, and integer `m ≥ 1`,
`∑_{j=1}^m s_j(A^r X - X B^r) ≤ ‖X‖^(1 - r) * ∑_{j=1}^m s_j(A X - X B)^r`,
where `A^r = cfc (fun t : ℝ => t ^ r) A`. -/
@[eval_problem]
theorem bhatia_kittaneh_fractional_commutator
    {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    [TopologicalSpace.SeparableSpace H]
    (A B X : H →L[ℂ] H) (hA : 0 ≤ A) (hB : 0 ≤ B)
    (r : ℝ) (hr0 : 0 < r) (hr1 : r < 1)
    (m : ℕ) (hm : 1 ≤ m) :
    ∑ j ∈ Finset.Icc 1 m,
      approxNum (cfc (fun t : ℝ => t ^ r) A * X - X * cfc (fun t : ℝ => t ^ r) B) j ≤
    ‖X‖ ^ (1 - r) * ∑ j ∈ Finset.Icc 1 m, (approxNum (A * X - X * B) j) ^ r := by
  sorry

end BhatiaKittanehCommutator
