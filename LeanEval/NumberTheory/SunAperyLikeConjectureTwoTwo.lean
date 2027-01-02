import Mathlib
import EvalTools.Markers

namespace SunAperyLikeConjectureTwoTwo

/-- The Apéry-like sequence `S_n = ∑_{k=0}^{n} C(n, k) * C(2k, k) * C(2n - 2k, n - k)`. -/
def aperyLikeS (n : ℕ) : ℕ :=
  ∑ k ∈ Finset.range (n + 1),
    n.choose k * (2 * k).choose k * (2 * (n - k)).choose (n - k)

/--
**Li–Sun, Theorem 1.1 (Sun's Conjecture 2.2)**
(Yu-Tian Li and Zhi-Hong Sun, *Proofs of two conjectures on Apéry-like numbers `S_n`*,
arXiv:2612.50681v1, 2026, Theorem 1.1, p. 1, proved in Sections 4 and 5).

Let `p` be a prime with `p ≡ 1, 3 (mod 8)`. Write `p = x^2 + 2y^2` with `x, y ∈ ℤ`. Then
`S_{(p-1)/2} ≡ (5 · 2^{p-1} - 1) x^2 - 2p (mod p^2)`,
and
`S_{(p^2-1)/2} ≡ 4(5 · 2^{p-1} - 1) x^4 - 16 x^2 p (mod p^2)`.
-/
@[eval_problem]
theorem sun_apery_like_conjecture_2_2
    (p : ℕ) (hp : p.Prime) (hmod : p % 8 = 1 ∨ p % 8 = 3) :
    ∃ x y : ℤ, (p : ℤ) = x ^ 2 + 2 * y ^ 2 ∧
      (aperyLikeS ((p - 1) / 2) : ℤ) ≡
        (5 * (2 : ℤ) ^ (p - 1) - 1) * x ^ 2 - 2 * (p : ℤ) [ZMOD (p : ℤ) ^ 2] ∧
      (aperyLikeS ((p ^ 2 - 1) / 2) : ℤ) ≡
        4 * (5 * (2 : ℤ) ^ (p - 1) - 1) * x ^ 4 - 16 * x ^ 2 * (p : ℤ) [ZMOD (p : ℤ) ^ 2] := by
  sorry

end SunAperyLikeConjectureTwoTwo
