# `andrews_gordon_m_polynomial_identity`

Berkovich–Dhar: polynomial identity underlying the M-versions of the Andrews–Gordon identities

- Problem ID: `andrews_gordon_m_polynomial_identity`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: AIandLabor
- Notes: Both sides are finite sums of Laurent polynomials in q evaluated at any nonzero q ∈ ℂ, which determines equality in ℤ[q, q⁻¹]. Coordinates j : Fin ν are 0-indexed (representing 1, ..., ν) and s : Fin (ν + 1) represents 1, ..., ν + 1, so α_{j, s-1} = max(0, (j + 1) - (s + 1) + 1) = max 0 (j.val + 1 - s.val). The summation box indexBox ν (∑ i, l i) contains all nonzero summands since the j = 0 q-binomial factor vanishes whenever 2 N_1 > S_1(l) = ∑ i, l i.
- Source: Alexander Berkovich and Aritram Dhar, Proof of the polynomial identity underlying the M-versions of the Andrews-Gordon identities, arXiv:2612.49327v1 (30 December 2026), Theorem 2.5, proving Conjecture 3.2 of Berkovich and Dhar, arXiv:2609.07490 (where the case ν = 2 was proved). Establishes Λ(u, b; q) = ∑_{s=1}^{ν+1} G_s(u, q) G_s(b, 1/q) for all ν ≥ 1 and u, b ∈ ℤ_{≥ 0}^ν. Here G_s is the Schilling-Warnaar fermionic sum (Ramanujan J. 2, 1998), which at l = K e_1 is the Foda-Quano polynomial (Int. J. Mod. Phys. A 10, 1995; see also Warnaar, Comm. Math. Phys. 184, 1997). The scalar case u = K e_1, b = K' e_1 is the Berkovich-Paule identity (Ramanujan J. 5, 2001). The limit l_ν → ∞ gives the M-versions, conjectured by Berkovich and Paule, of the Andrews-Gordon identities (Gordon 1961, Andrews 1974).
- Informal solution: Berkovich and Dhar (arXiv:2612.49327v1, Section 2) prove Theorem 2.5 by a recurrence–degree–symmetry reduction to the scalar Berkovich–Paule identity. Let D(u, b; q) = Λ(u, b; q) - P(u, b; q), where P(u, b; q) = ∑_{s=1}^{ν+1} G_s(u, q) G_s(b, 1/q).
1. Recurrence (Lemma 2.1): With e_0 = 0, applying the q-Pascal rule [n + m, n]_q = [n + m - 1, n]_q + q^m [n + m - 1, n - 1]_q to the A-th q-binomial factor (1 ≤ A ≤ ν - 1, u_A ≥ 2) shows that G_s(u, q) and Λ(u, b; q), and hence D(u, b; q), satisfy F(u) = F(u - 2 e_A + e_{A-1} + e_{A+1}) + q^{S_A(u) - A} F(u - 2 e_A) in u with b fixed. The rule fails only at n = m = 0, and a second-difference computation shows this case cannot occur in a nonzero summand when u_A ≥ 2.
2. Degree bound (Lemma 2.2): Summation by parts on the summand exponent shows deg_q G_s(u, q) ≤ Q(u) := (1/4) ∑_j L_j(u)^2 and deg_q Λ(u, b; q) ≤ Q(u); since G_s(b, q) is a polynomial in q, deg_q G_s(b, 1/q) ≤ 0, so deg_q D(u, b; q) ≤ Q(u).
3. Uniqueness (Lemma 2.3): Any family of Laurent polynomials D(u) satisfying the recurrence with deg D(u) ≤ Q(u) + C and vanishing on the boundary u = K e_1 (K ≥ 0) vanishes identically. Inducting on the last nonzero coordinate r + 1 and its value c, Step 1 handles r = 1 or u_{r-1} ≥ 1 directly via the recurrence; Step 2 handles r ≥ 2, u_{r-1} = 0 by iterating the recurrence at B = r - 1, which increases deg D - Q by 1/2 per step and contradicts the uniform bound C unless D(u) = 0.
4. Inversion symmetry (Lemma 2.4): Using [n + m, n]_{1/q} = q^{-nm} [n + m, n]_q and summation by parts, Λ(u, b; 1/q) = Λ(b, u; q): the linear coefficients of the exponent become L_j(u), and the binomial tops depend only on l = u + b. The identity P(u, b; 1/q) = P(b, u; q) is immediate from the definition of P. Hence D(u, b; 1/q) = D(b, u; q).
5. Scalar base case and conclusion (Theorem 2.5): For u = K e_1, b = K' e_1, S_j(l) = K + K' for every j, and the Schilling–Warnaar sums reduce to the Foda–Quano polynomials, G_s(K e_1, q) = F̃_s^ν(K, q) (equation (1.2), the Foda–Quano theorem). So D(K e_1, K' e_1; q) = 0 is exactly the Berkovich–Paule identity (1.3) with L = K + K' and M = K'. The paper cites (1.2) and (1.3) and does not reprove them. For ν = 1 they are the whole theorem. Applying Lemma 2.3 first to H_K(b; q) = D(K e_1, b; q) = D(b, K e_1; 1/q) in b (with parameter 1/q) yields D(K e_1, b; q) = 0 for all K, b; a second application of Lemma 2.3 in u then yields D(u, b; q) = 0 for all u, b.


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
