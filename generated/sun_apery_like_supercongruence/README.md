# `sun_apery_like_supercongruence`

Li–Sun: Sun's Conjecture 2.3 on supercongruences for Apéry-like numbers S_n

- Problem ID: `sun_apery_like_supercongruence`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: AIandLabor
- Notes: S_n is defined directly as the integer sum ∑_{k=0}^{n} C(n, k) C(2k, k) C(2(n-k), n-k). Since p ≡ 5 or 7 (mod 8), p is odd, so p^2 - 1 and p^r - 1 are even and natural-number division by 2 is exact. Note that for r = 2, S_{(p^2-1)/2} ≡ p^2 (mod p^3) is strictly stronger than p^2 ∣ S_{(p^2-1)/2}; the latter was already proved by Ji and Sun (J. Integer Seq. 19 (2016), Article 16.3.4, Theorem 8), who also showed S_{(p^2-1)/2} ≡ f_{(p^2-1)/2} (mod p^3) for the Franel numbers f_n. The divisibility p^r ∣ S_{(p^r-1)/2} for all r ≥ 1 follows from Delaygue's digit-divisibility theorem (2018) together with the Jarvis-Verrill congruence p ∣ S_{(p-1)/2} (2010); the new ingredient in Li-Sun is the mod p^3 evaluation.
- Source: Yu-Tian Li and Zhi-Hong Sun, Proofs of two conjectures on Apéry-like numbers S_n, arXiv:2612.50681v1 (31 December 2026), Theorem 1.2. Resolves Conjecture 2.3 of Z.-H. Sun, International Journal of Number Theory 13 (2017), 835–851.
- Informal solution: Li and Sun (arXiv:2612.50681v1, Theorem 1.2). Let T_d(z) = ∑_{k=0}^{d} (-d)_k (d+1+z)_k (1/2)_k / (k!)^3. The duplication formula for rising factorials gives S_n = 4^n ∑_k (-n/2)_k ((1-n)/2)_k (1/2)_k / (k!)^3 (eq. (1.8)), so with d = (p^2 - 1)/4 (even, since p ≡ 5, 7 mod 8) one has S_{(p^2-1)/2} = 4^{(p^2-1)/2} T_d(-p^2/2). A terminating Watson summation and its derivative at z = 0 give T_d(0) = 4^{-d} C(d, d/2)^2 and T_d'(0) = T_d(0)((3/2)H_d - H_{d/2}) (Lemma 2.1). A base-p factorial computation with Wilson's theorem and Euler's criterion gives C(d, d/2)/p ≡ -1 (mod p) (Lemma 6.2), so T_d(0) ≡ p^2 (mod p^3), and the linear coefficient p T_d'(0) of T_d(px) lies in p^2 ℤ_p. Grouping the terms of T_d(px) into blocks of length p and using T_{⌊p/4⌋}(0) = 0 (⌊p/4⌋ odd) shows that every coefficient of T_d(px) is divisible by p (Lemma 6.1). Evaluating at x = -p/2, all nonconstant terms vanish mod p^3, giving S_{(p^2-1)/2} ≡ p^2 (mod p^3). For general r ≥ 1: since the Catalan-Larcombe-French numbers are 2^n S_n, Jarvis and Verrill (Ramanujan J. 22 (2010), Corollary 2.3) give p ∣ S_{(p-1)/2}. Delaygue's digit-divisibility theorem (Compositio Math. 154 (2018), Theorem 2), applicable here because S_n is the constant term of (4 + (X + X^{-1})(Y + Y^{-1}))^n and its differential operator is of type I, gives v_p(S_n) ≥ #{base-p digits n_j of n with p ∣ S_{n_j}}. The base-p expansion of (p^r - 1)/2 consists of r copies of the digit (p - 1)/2, so p^r ∣ S_{(p^r-1)/2}.


Do not modify `Challenge.lean` or `Solution.lean`. Those files are part of the
trusted benchmark and fixed by the repository.

Write your solution in `Submission.lean` and any additional local modules under
`Submission/`.

Participants may use declarations from the existing Mathlib imports. Broadening
the import header (especially to `import Mathlib`) can change elaboration of the
fixed statement; any added import must leave `lake build Solution` green. Helper
code not available through compatible imports must be inlined into the workspace.

Multi-file submissions are allowed through `Submission.lean` and additional local
modules under `Submission/`.

`lake test` runs comparator for this problem. The command expects a comparator
binary in `PATH`, or in the `COMPARATOR_BIN` environment variable.
