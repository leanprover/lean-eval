# `primes_of_form_p_sq_plus_n_q_sq`

Primes of the form p^2 + n q^2

- Problem ID: `primes_of_form_p_sq_plus_n_q_sq`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: AIandLabor
- Notes: Infinitude consequence of Theorem 1.1 of Green and Sawhney. For every positive integer n with n ≡ 0 or n ≡ 4 (mod 6), there are infinitely many primes r of the form p^2 + n q^2 where both p and q are prime. The congruence condition n ≡ 0, 4 (mod 6) is the local condition for the expected count: if n is odd then p^2 + n q^2 is even whenever p and q are odd, and if n ≡ 2 (mod 3) then 3 divides p^2 + n q^2 whenever 3 ∤ pq, so for other n only pairs with p or q in {2, 3} remain. Infinitude for those n is then a one-variable problem such as primes of the form 4 + n q^2, which is open; it is not known to fail. For n = 4 the asymptotic verifies the Gaussian primes conjecture of Friedlander and Iwaniec, which is itself an asymptotic; the infinitude statement here is weaker. The benchmark asks for the infinitude statement rather than the full weighted asymptotic with smooth cutoff W.

- Source: B. Green and M. Sawhney, Primes of the form p^2 + nq^2, arXiv:2410.04189v3 (6 June 2026), Theorem 1.1, https://arxiv.org/abs/2410.04189v3.
- Informal solution: Green and Sawhney prove an asymptotic for ∑_{x,y} Λ(x) Λ(y) Λ(x^2 + n y^2) W(x/N, y/N), with main term κ_n N^2 ∫W, using a Type I/II sieve over the ideals of the ring of integers of ℚ(√(-n)) in the style of Duke, Friedlander and Iwaniec. The Type II sums are handled by approximating Λ by a Cramér model and showing that the difference has small Gowers norms, using quantitative concatenation theorems (Kuca; Kravitz, Kuca and Leng) and the quasipolynomial inverse theorem of Leng, Sah and Sawhney; the main term is computed from the Cramér model with the prime ideal theorem. Their proof first obtains the same main term for the sum restricted to prime x, y and prime x^2 + n y^2 (equations (4.8) and (4.9) in §4.1). For n ≡ 0, 4 (mod 6) every local factor of κ_n is positive (the factor at 3 vanishes only when n ≡ 2 (mod 3)), so κ_n > 0. Taking W a nonnegative smooth bump supported in (1, 2)^2 with ∫W > 0, for every large N there are primes p, q in (N, 2N) with p^2 + n q^2 prime, and that prime exceeds N^2; so the prime values are unbounded.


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
