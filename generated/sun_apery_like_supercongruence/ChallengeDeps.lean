import Mathlib

/-!
# Supercongruences for Apéry-Like Numbers `S_n` (Li–Sun)

The Apéry-like numbers `S_n` are defined by
`S_n = ∑_{k=0}^{n} C(n, k) * C(2k, k) * C(2n - 2k, n - k)`,
and satisfy the recurrence `S_0 = 1`, `S_1 = 4`,
`(n + 1)² S_{n+1} = 4 (3n(n + 1) + 1) S_n - 32 n² S_{n-1}` for `n ≥ 1`.

In 2017, Zhi-Hong Sun conjectured (Conjecture 2.3) that for every prime `p ≡ 5, 7 (mod 8)`,
`S_{(p² - 1)/2} ≡ p² (mod p³)` and `p^r ∣ S_{(p^r - 1)/2}` for every integer `r ≥ 1`.
Yu-Tian Li and Zhi-Hong Sun proved this conjecture (along with Sun's Conjecture 2.2 for
`p ≡ 1, 3 (mod 8)`).

## Reference
* Yu-Tian Li and Zhi-Hong Sun, *Proofs of two conjectures on Apéry-like numbers `S_n`*,
  arXiv:2612.50681v1 (31 December 2026), Theorem 1.2 (proving Z.-H. Sun, *Int. J. Number Theory*
  13 (2017), 835–851, Conjecture 2.3).
-/

namespace SunAperyLikeSupercongruence

/-- The Apéry-like sequence `S_n = ∑_{k=0}^{n} C(n, k) * C(2k, k) * C(2n - 2k, n - k)`. -/
def aperyLikeS (n : ℕ) : ℕ :=
  ∑ k ∈ Finset.range (n + 1),
    n.choose k * (2 * k).choose k * (2 * (n - k)).choose (n - k)



end SunAperyLikeSupercongruence
