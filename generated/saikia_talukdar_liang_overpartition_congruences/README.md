# `saikia_talukdar_liang_overpartition_congruences`

Saikia–Talukdar: Liang's overpartition congruences modulo 2^(m+6) for 2 ≤ m ≤ 14

- Problem ID: `saikia_talukdar_liang_overpartition_congruences`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: AIandLabor
- Notes: Comparing coefficients of q^{3n}, q^{3n+1}, and q^{3n+2} in Equation (1.4) yields the three stated congruences modulo 2^{m+6} for 24n + 5, 24n + 13, and 24n + 21 respectively. The bound m ≤ 14 comes from the modulus 2^{20} in the recurrence (3.10). The paper's Theorem 1.4 extends the first two clauses (Liang's conjecture) to 2 ≤ m ≤ 246 by an exact computer-algebra verification, but not the 24n + 21 companion. By Corollary 1.3 the modulus 2^{m+6} is best possible for 2 ≤ m ≤ 13. Uses Nat.Partition n from Mathlib to define overpartitionCount.
- Source: Manjil P. Saikia and Prabal Talukdar, On a conjecture of Liang on congruences for overpartitions modulo powers of 2, arXiv:2612.50577v1 (31 December 2026), Theorem 1.2 (Equation 1.4). Proves Liang's conjecture for 2 ≤ m ≤ 14 by elementary q-series methods and determines the companion congruence on the residue class 24n + 21.
- Informal solution: Saikia and Talukdar (arXiv:2612.50577v1, Section 3) write f_k = (q^k; q^k)_∞, so ∑ p̄(n) q^n = f_2/f_1^2, and use the identity ∑ p̄(8n + 7) q^n = 64 f_2^{22}/f_1^{23} of Fortin–Jacob–Mathieu and Hirschhorn–Sellers (1.2). With x = φ(-q), y = φ(-q^3), h = x^4/y^4 and U the operator that keeps the exponents divisible by 3 and replaces q^3 by q, the 3-dissection of φ(-q) gives U(x^a y^b) = x^b y^a F_a(h) for explicit Laurent polynomials F_a (Lemma 2.4). Combined with the Alaca–Alaca–Williams parametrization (Lemma 2.3), this yields the exact relation 27 p̄(27n) - 28 p̄(3n) + p̄(n/3) = 4096 c(3n) for all n ≥ 0 (3.4), where p̄(n/3) = 0 if 3 ∤ n and ∑ c(n) q^n = q f_2^{25}/f_1^{26}. A 4-dissection in terms of a = φ(q^4) and b = qψ(q^8) shows c(8n + 7) ≡ 0 (mod 2^8) (Lemma 3.1). Put Φ_j(q) = ∑_n p̄(3^{2j+1}(8n + 5)) q^n for j ≥ -1. Then Φ_{-1}(q) = q^2 ∑ p̄(8n + 7) q^{3n} and Φ_0(q) = ∑ p̄(24n + 15) q^n, and all their coefficients are divisible by 2^6 by (1.2). Since 3^{2j+1}(8n + 5) ≡ 7 (mod 8), substituting 3^{2j}(8n + 5) for n in (3.4) gives 27 Φ_{j+1} ≡ 28 Φ_j - Φ_{j-1} (mod 2^{20}) for j ≥ 0. Telescoping the differences Φ_j - Φ_{j-1} gives 27^j Φ_j ≡ S_j Φ_0 - S_{j-1} Φ_{-1} (mod 2^{20}), where S_j = (27^{j+1} - 1)/26. Take J = 2^{m-1}(α + 1) - 1, so that 2J + 1 = e = 2^m α + 2^m - 1, and let s = v_2(J + 1) ≥ m - 1. Factoring 27^{2^s u} - 1 with u odd gives v_2(S_J) = s + 1 ≥ m, so S_J ≡ 0 and S_{J-1} ≡ -27^J (mod 2^m). Multiplying by the factor 2^6 in Φ_0 and Φ_{-1} and using m + 6 ≤ 20 (this is where m ≤ 14 is needed) gives 27^J Φ_J ≡ 27^J Φ_{-1} (mod 2^{m+6}). Cancelling the odd factor 27^J yields (1.4): ∑ p̄(3^e (8n + 5)) q^n ≡ q^2 ∑ p̄(8n + 7) q^{3n} (mod 2^{m+6}). Comparing the coefficients of q^{3n}, q^{3n+1} and q^{3n+2}, and using 8(3n) + 5 = 24n + 5, 8(3n + 1) + 5 = 24n + 13 and 8(3n + 2) + 5 = 24n + 21, gives 2^{m+6} | p̄(3^e(24n + 5)), 2^{m+6} | p̄(3^e(24n + 13)) and p̄(3^e(24n + 21)) ≡ p̄(8n + 7) (mod 2^{m+6}).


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
