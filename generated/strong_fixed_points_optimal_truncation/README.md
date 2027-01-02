# `strong_fixed_points_optimal_truncation`

Burnette: least term and optimal truncation for strong fixed points of random permutations

- Problem ID: `strong_fixed_points_optimal_truncation`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: AIandLabor
- Notes: Models the probability generating polynomial P_n(u), the formal power series expansion Φ_j(u) = [z^j](1 + (1 - u)z F(z))^{-2}, and the partial sums S_{n,J}(u) = ∑_{j=0}^J Φ_j(u)/(n)_j over Polynomial ℚ using Mathlib's PowerSeries, Ring.inverse, and Nat.descFactorial. Since denomFactor = 1 + (1 - u)z F(z) has constant coefficient 1, denomFactor * denomFactor is a unit in PowerSeries (Polynomial ℚ) so Ring.inverse gives its exact multiplicative inverse.
- Source: Charles Burnette, Strong fixed points of random permutations, arXiv:2612.51193v1 (31 December 2026), Theorem 4.1. Establishes the exact optimal truncation index J = ⌊n/2⌋ for the coefficient ℓ¹ error ‖P_n - S_{n,J}‖, twice the total variation distance when J < n (n ≥ 8) and P(I_n = 0) error (n ≥ 9), and the least-term index j = ⌈n/2⌉ in the reciprocal falling factorial expansion (n ≥ 11), with all three thresholds sharp.
- Informal solution: Burnette (arXiv:2612.51193v1, Section 4.3) proves Theorem 4.1 as follows. Let A(z) = F(z)/(1 + zF(z)) = ∑ a_k z^k be the OGF of permutations with no strong fixed points and v = u - 1. By (3.6), ∑_j Φ_j(u) z^j = (1 - zA)^2/(1 - uzA)^2, so [u^p]Φ_j = (p + 1)[z^{j-p}]D_p with D_p = A^p(1 - zA)^2.
1. Least term. Using a_1 = 0, the recurrences (2.3) and (2.4) and a_k ≥ k!/2 for k ≥ 2, the only negative coefficient of D_p for p ≥ 2 is that of z, and D_1 = 1 - 2z + 2z^2 - z^3 + ... has no negative coefficient of degree at least 4. Hence for j ≥ 5 the only negative coefficients of Φ_j are the constant term -c_{j-1} and the coefficient -2j of u^{j-1}, where c_k = [z^k](2A - zA^2). Since Φ_j(1) = 0 this gives ‖Φ_j‖ = 2(c_{j-1} + 2j) (4.5), and bounds on c_{k+1} - (k + 1)c_k give j < ‖Φ_{j+1}‖/‖Φ_j‖ < j + 1 for j ≥ 6 (4.6). The ratio of consecutive terms is ‖Φ_{j+1}‖/((n - j)‖Φ_j‖). By (4.6) and the values ‖Φ_0‖, ..., ‖Φ_6‖ = 1, 4, 8, 16, 28, 64, 274, for n ≥ 11 it is below 1 when 2j + 1 ≤ n and above 1 when 2j ≥ n, so the unique least term has index ⌈n/2⌉.
2. Best partial sums for n ≥ 65. Put n + 1 = 2q + δ with δ ∈ {0, 1}, J_0 = ⌊n/2⌋, h = q - 1 and Δ_J = n!(P_n - S_{n,J})/(h!)^2. Marking strong fixed points with weight v and adding one to each gap length turns marked permutations into compositions of n + 1, and Theorem A shows that n!S_{n,J_0} is exactly the contribution of the compositions with a part greater than (n + 1)/2. So (h!)^2 Δ_{J_0} is the weight of the marked permutations all of whose gaps have length at most h. Splitting at the two marks nearest the middle gives Δ_{J_0} = vU(u) + v^2 V(u) (4.7a), and estimates for sums of products of factorials give ‖Δ_{J_0}‖ < min{14, (2 - 8/(h - 1))q^δ} (4.7). Since Δ_J(1) = 0 for every J, ‖Δ_J‖ ≥ 2|Δ_J(0)|, so both claims follow from |Δ_J(0) - Δ_{J_0}(0)| > ‖Δ_{J_0}‖ for J ≠ J_0 (4.8). This holds because the increments (h!)^2(Δ_j(0) - Δ_{j-1}(0)) = (n - j)! c_{j-1} are positive for j ≥ 3 and, by the bounds (4.1) on c_j, the increment next to J_0 already exceeds the bound (4.7); J = 0 and J = 1 are handled directly using c_0 = 2 and c_1 = -1.
3. The cases n ≤ 64 and sharpness. With m_n = n!P_n and primes denoting d/du, the identities Φ_n = (v^2 m_{n-1})' and m_n + v m_n' = n m_{n-1} + Φ_n (4.9) compute m_n and Φ_n exactly. Subtracting (n - j)!Φ_j from m_n for j = 0, ..., n and comparing the three quantities in exact integer arithmetic shows that the largest n ≤ 64 at which the proposed index is not the strict minimum is 10 for the term norm, 7 for the error norm and 8 for the error at zero. This proves the remaining cases and the three sharpness claims.
Theorem B (Section 3.3), applied with G(t) = t/(1 + t), explains why ⌊n/2⌋ is eventually best for P_n(0), but it gives no explicit threshold and is not used in the proof.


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
