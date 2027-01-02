# `squarefree_legendre_symbol_low_moments`

Nosal: low moments of squarefree sums of the Legendre symbol

- Problem ID: `squarefree_legendre_symbol_low_moments`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: AIandLabor
- Notes: Since R ≥ R₀ ≥ 3, every prime r ∈ [R, 2R] is odd, so Mathlib's jacobiSym (n : ℤ) r coincides with the Legendre symbol (n / r) (legendreSym.to_jacobiSym) without requiring a [Fact r.Prime] instance inside the sum. The paper's R and x are real; here both are natural numbers, which changes the statement only by absolute constant factors (the inner sum depends only on ⌊x⌋, and the primes in [R, 2R] lie in [⌈R⌉, 2⌈R⌉]). The paper allows 1 ≤ x, where the printed bound is undefined at x = 1; here 3 ≤ x, so Real.log (Real.log x) > 0, and the paper treats bounded x as trivial. The paper's range x = O(R^{0.49}) is encoded by quantifying over K > 0 before C and R₀. When q = 0, every summand and the right-hand power equal 1 (including a vanishing inner sum, since Real.rpow 0 0 = 1), so the statement reduces to (log R / R) · #{primes r ∈ [R, 2R]} ≤ C, which is Chebyshev's bound.
- Source: Paweł Nosal, On the expected size of squarefree sums of the Legendre symbol, arXiv:2612.46707v1 (29 December 2026), Theorem 1. Adapts A. J. Harper's method for low moments of Dirichlet character sums to Legendre symbols averaged over primes, using Harper's low-moment bounds for Rademacher random multiplicative functions.
- Informal solution: Nosal (arXiv:2612.46707v1, Theorem 1) follows Harper's proof of low-moment bounds for character sums modulo a large prime. Here the average over all characters modulo r is replaced by the average of the Legendre symbols (· / r) over primes r ∈ [R, 2R], and Steinhaus random multiplicative functions are replaced by Rademacher ones. Hölder's inequality reduces to 2/3 ≤ q ≤ 1. The contribution of n with largest prime factor at most x^{1/log log x} is negligible by a second-moment bound and smooth-number estimates. For the rest, Nosal conditions on the values of short prime sums ∑_{p ≤ P} (p/r) p^{-1/2-it} on a net of t, with log P ≍ (log x)^{1/17}, and applies Hölder to reach conditioned second moments. The key new step (Proposition 1) passes from these deterministic averages to random ones. Prime averages of Legendre symbols are not exactly orthogonal, so the average over primes r is bounded by an average over odd r weighted by an upper-bound sieve built from a beta sieve and a Selberg sieve. This is compared with the corresponding expectation for the extended Rademacher random multiplicative function, with Pólya–Vinogradov controlling error terms; this step is what requires x ≪ R^{0.49}. Harper's multiplicative chaos bound E(∫_{-1/2}^{1/2} |F_P(1/2+it)|^2 dt)^q ≪ (log P / (1 + (1 - q)√(log log P)))^q for the random Euler product F_P then gives the saving.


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
