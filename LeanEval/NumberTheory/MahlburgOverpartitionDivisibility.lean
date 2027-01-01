import Mathlib
import EvalTools.Markers

/-!
# Mahlburg's Conjecture on 2-Adic Divisibility of Overpartitions (Kim)

An *overpartition* of a nonnegative integer `n` is a partition of `n` in which the first
occurrence of each distinct part may be overlined. Writing `d(λ)` for the number of distinct
parts of a partition `λ` of `n`, the overpartition function `p̄(n)` satisfies
`p̄(n) = ∑_{λ ⊢ n} 2^{d(λ)}`, with generating function
`∑_{n ≥ 0} p̄(n) q^n = ∏_{m ≥ 1} (1 + q^m) / (1 - q^m) = 1 + 2q + 4q^2 + 8q^3 + 14q^4 + ⋯`.

Mahlburg (2004) proved that `64 ∣ p̄(n)` for almost all `n` and conjectured that for every
positive integer `ℓ`, `2^ℓ ∣ p̄(n)` for almost all `n` (in natural density). Byungchan Kim
(2008) proved this for `2^7 = 128` and X. Xiong (2017) for `2^8 = 256`. Kim (2026) proved
the conjecture in full, as a consequence of a uniform 2-adic divisibility theorem for
holomorphic modular forms of half-integral weight on `Γ₀(N)`, `4 ∣ N`, with even real character
and integral Fourier coefficients.

## Reference
* Byungchan Kim, *2-adic divisibility of half-integral weight modular forms and Mahlburg's
  conjecture*, arXiv:2612.38939v1, Corollary 1.2.
-/

namespace MahlburgOverpartitionDivisibility

/-- The overpartition function `p̄(n)`, equal to `∑_{λ ⊢ n} 2^{d(λ)}`, where `d(λ)` is the
number of distinct parts of the partition `λ` of `n`. -/
noncomputable def overpartitionCount (n : ℕ) : ℕ :=
  ∑ p : Nat.Partition n, 2 ^ p.parts.toFinset.card

/-- **Kim, Corollary 1.2 (Mahlburg's conjecture)**: For every positive integer `ℓ`, the natural
density of positive integers `n` such that `2 ^ ℓ ∣ overpartitionCount n` is `1`. -/
@[eval_problem]
theorem mahlburg_overpartition_two_adic_divisibility (ℓ : ℕ) (hℓ : 0 < ℓ) :
    Filter.Tendsto
      (fun X : ℕ =>
        (((Finset.Icc 1 X).filter (fun n => 2 ^ ℓ ∣ overpartitionCount n)).card : ℝ) / (X : ℝ))
      Filter.atTop (nhds 1) := by
  sorry

end MahlburgOverpartitionDivisibility
