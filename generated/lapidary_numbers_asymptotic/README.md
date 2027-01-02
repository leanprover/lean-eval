# `lapidary_numbers_asymptotic`

Chen: sharp asymptotic and explicit bounds for the lapidary numbers

- Problem ID: `lapidary_numbers_asymptotic`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: AIandLabor
- Notes: Partitions are represented concretely as Multiset ℕ, with computable conjugate partitionConjugate, recursive sequence lapidaryPartition and Durfee side durfeeSide. The definitions give L(1), ..., L(18) = 1, 1, 1, 2, 2, 3, 4, 6, 8, 12, 16, 23, 31, 45, 61, 87, 119, 171, agreeing with OEIS A332755 for k ≥ 1 (Figure 1 of the paper shows the first four). lapidaryPartition 0 is the empty multiset, so lapidaryNumber 0 = 0, whereas OEIS A332755 has 1 at index 0. This never matters: at k = 0 the denominator 2^0 · 0^(-1/4) is 0 in Lean, so that single term of the limit is 0, and the explicit bounds only use L(t + 1) with t ≥ 1. The problem is the conjunction of equation (4) of Theorem 1.1 (the k-form of the asymptotic) and equation (6) of Theorem 1.2; the hysteresis bound (7) of Theorem 1.2 is not included. The limit alone leaves finitely many exceptions to the explicit bounds uncontrolled, and the bounds alone do not identify the limiting constant. For 1 ≤ t ≤ 35 the ratio L(t + 1)/(2^{t/2} t^{-1/4}) lies between 0.59 and 1.00, and its limit is (2/(π(ln 2)²))^{1/4} ≈ 1.0729.

- Source: Chao Chen, Lapidary numbers, a Gaussian limit shape, and optimal search for hysteresis thresholds, arXiv:2612.51101v1 (31 December 2026), Theorem 1.1 Eq. (4) and Theorem 1.2 Eq. (6). Proves the sharp asymptotic L(k) ~ (2 π (ln 2)^2)^{-1/4} 2^{k/2} k^{-1/4} and computer-free all-t explicit bounds (1/32) 2^{t/2} t^{-1/4} <= L(t + 1) <= 4 * 2^{t/2} t^{-1/4} for the Durfee sides L(k) of Nomoto's partition sequence lambda^(k+1) = lambda^(k) + (lambda^(k))*.
- Informal solution: Chao Chen (arXiv:2612.51101v1, Sections 3 to 6). Write d_t = L(t + 1), a = (1/2) ln 2, and let F_t(x) = M_t(⌈x⌉) for x > 0, where M_t(b) = (λ^{(t+1)})*_b is the number of parts of λ^{(t+1)} that are at least b. By Proposition 2.3, F_{t+1} = F_t + F_t^⊤ and d_t = max{b ≥ 1 : M_t(b) ≥ b}. Step 1 (Section 3): the normalised profile ϕ_t(x) = 2^{-(t+1)/2} F_t(2^{(t-1)/2} x) has area 1, and the recurrence becomes ϕ_{t+1} = Tϕ_t with (Tϕ)(x) = (1/2)[e^a ϕ(e^a x) + e^{-a} ϕ^⊤(e^{-a} x)], where ϕ^⊤ is the transpose. T is monotone, commutes with isotropic scaling S_c ϕ(x) = cϕ(x/c), preserves area and is an L¹ contraction (Lemma 3.1). In polar-log coordinates (x, y) = (e^{u+r}, e^{-u+r}) the boundary of the hypograph of ϕ_t is r = H_t(u)/2, f_t = e^{H_t} is a probability density on ℝ, and reading the Durfee corner off the ray x/y = 2 gives d_t = 2^{t/2} √(f_t(a)) (Theorem 3.2). Step 2, upper bound in Theorem 1.2 (Section 6.1): with S_t = sup f_t and E_t = ∫ f_t², E_t is non-increasing, and comparing f_t with its two reflections through the recurrence gives E_{t-1} - E_{t+1} ≥ κ S_t³ with κ > 0.0206. Strong induction (summing over ⌈t/3⌉ < k ≤ t) gives S_t ≤ 16/√t, hence d_t ≤ 2^{t/2} √(S_t) ≤ 4 · 2^{t/2} t^{-1/4}. Step 3, lower bound in Theorem 1.2 (Section 6.2): an explicit inner barrier h⁻_t, a Legendre-type profile built from g(p) = a²p²/(2(1 + |p|)) with log-height -(1/2) ln t + 56/√t, satisfies h⁻_{t+1} ≤ T h⁻_t for t ≥ N = 16384. A threshold-query strategy that reads constant-weight binary words bit by bit shows M_{m+n}(binom(n, k - 1)) ≥ binom(m, k) for m + n = t, 1 ≤ k ≤ m and k - 1 ≤ n (equation (50)), and this places S_{1/32} h⁻_N below ϕ_N. Monotonicity and homogeneity of T propagate the inequality to all t ≥ N, and evaluating at u = a gives d_t ≥ (1/32) 2^{t/2} t^{-1/4}. For 1 ≤ t < N the same words with m = n give d_t ≥ 2^{t/2}/(2√t) for even t, odd t ≥ 3 lose at most a factor √2 via d_t ≥ d_{t-1}, d_1 = 1 is checked directly, and 2√2 N^{1/4} = 32 finishes. Step 4, Theorem 1.1 (Sections 4 and 5): inner and outer barriers h^±_t are sub- and supersolutions of T for large t (Proposition 4.5), which gives c₋ b⁻_t ≤ f_t ≤ c₊ b⁺_t for explicit barrier densities b^±_t and the uniform tail bound √t f_t(u) ≤ B exp(-c min(u²/t, |u|)). The log-abscissa density W_t(X) = e^X ϕ_t(e^X) satisfies W_{t+1}(X) = (1/2)W_t(X + a) + (1/2)W_t^⊤(X - a), where W_t^⊤ belongs to the transposed diagram. Lemma 5.1 bounds the 1-Wasserstein distance between f_{t+1} and one step of the symmetric random walk with steps ±a applied to f_t by half the entropy increment δ_t = h_{t+1} - h_t ≥ 0 of f_t. Since h_t = (1/2) ln t + O(1), these errors sum to O(ln t), which gives Θ_t/√t ⇒ N(0, a²) for Θ_t with density f_t, together with second-moment asymptotics (Lemma 5.2). From the entropy identity and these moments, a Fisher-type residual D°_t is summable (Lemma 5.3), so for every large N there is a good time n ≤ N with n/N → 1 and n(D°_{n-1} + D°_n) → 0. Along good times the rescaled densities are compact in position and in the ln 2-periodic lattice phase, and a staircase change of variables shows that the limit does not depend on the phase (Lemma 5.5), so √n f_n(√n z) → G*(z) = (a√(2π))^{-1} e^{-z²/(2a²)} uniformly on compact sets. This gives A₋ b⁻_{s₋} ≤ f_n ≤ A₊ b⁺_{s₊} with s± ≈ (1 ± η)n and A± → G*(0) as η → 0. Rewritten as inequalities between scaled barrier profiles and ϕ_n, these are carried to time N by T^{N-n}, using monotonicity, homogeneity and Proposition 4.5. Letting η → 0 and using the tail bound gives sup_z |√N f_N(√N z) - G*(z)| → 0 along all N. At z = a/√t this gives √t f_t(a) → G*(0), so d_t/(2^{t/2} t^{-1/4}) → (2/(π(ln 2)²))^{1/4}. Since L(k) = d_{k-1} and 2^{(k-1)/2}(k - 1)^{-1/4} ~ 2^{-1/2} 2^{k/2} k^{-1/4}, L(k)/(2^{k/2} k^{-1/4}) → 2^{-1/2}(2/(π(ln 2)²))^{1/4} = (2π(ln 2)²)^{-1/4}.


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
