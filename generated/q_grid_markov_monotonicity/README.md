# `q_grid_markov_monotonicity`

Oğuz–Sagan: coefficientwise monotonicity of q-grid Markov numbers

- Problem ID: `q_grid_markov_monotonicity`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: AIandLabor
- Notes: The generalized Christoffel word c_{x, y} steps i = 0, ..., x - 1 with one East step followed by floor((i+1)y/x) - floor(iy/x) North steps (or y North steps when x = 0), and gm_q(x, y) is the (0, 1)-entry (1-indexed (1, 2)-entry) of the product of A(q) and B(q) along c_{x, y}. Verified directly against all 9 entries of Figure 2 in the paper for 0 ≤ x, y ≤ 2.
- Source: Ezgi Kantarcı Oğuz and Bruce E. Sagan, A q-analogue of the grid Markov numbers and monotonicity results, arXiv:2612.50545v1 (31 December 2026), Theorem 1.4. Proves coefficientwise polynomial monotonicity in ℤ[q] for q-grid Markov numbers gm_q(x, y) in the fixed-denominator (y to y + 1), fixed-numerator (x to x + 1), and fixed-sum directions. At q = 1 these are the grid versions, due to Lagisquet, Pelantová, Tavenas and Vuillon (2021), of Aigner's three monotonicity conjectures (Aigner 2013, Conjecture 10.11; fixed numerator first proved by Rabideau and Schiffler); Lee, Li, Rabideau and Schiffler gave an equivalent cluster-algebra construction of grid Markov numbers. The paper's Theorem 5.1 proves part (a) without the hypothesis x > y.
- Informal solution: Oğuz and Sagan (arXiv:2612.50545v1) write f ≤ g when g - f has nonnegative coefficients and gm_q(w) = (M(q)^w)_{1,2} for any word w. Step 1, minimality (Theorem 4.15): gm_q(w) ≥ gm_q(x, y) for every NE path w to (x, y), a q-analogue of the minimality of Christoffel paths due to Lagisquet, Pelantová, Tavenas and Vuillon. With U(q) = [[0, -1], [q, 0]], Lemma 3.1 gives A(q)B(q) - B(q)A(q) = (1 + q^3)U(q), A(q)U(q)A(q) = B(q)U(q)B(q) = q^2 U(q), A(q)U(q)B(q) ≥ 0 and B(q)U(q)A(q) ≤ 0 entrywise. So replacing a factor ab by ba in w1 ab w2 changes gm_q by q^{2|u|}(1 + q^3) times the (1, 2) entry of a product of nonnegative matrices, with the sign fixed by the letters after the longest common prefix u of the reversal of w1 and of w2 (Lemma 3.2). If w has a point strictly above the segment to (x, y), swapping ba to ab at its rightmost highest point strictly lowers gm_q (Proposition 3.3). If w stays weakly below the segment, one swaps an a v b factor with its reversal instead (Lemmas 4.11 and 4.13, proved by writing M(q)^w as ideal generating functions of fence posets, Corollary 4.7), and induction on the common prefix with c_{x,y} gives Proposition 4.14. Step 2, Suffix Matrix Method (Section 5): to show gm_q(x, y) < gm_q(s, t), write c_{s,t} = uv and pick a path w' = uv' to (x, y) such that the second column (β, δ) of M(q)^v dominates that of M(q)^{v'} entrywise, with one entry strictly larger. Then gm_q(s, t) = β M(q)^u_{1,1} + δ M(q)^u_{1,2} > gm_q(w') ≥ gm_q(x, y) by Step 1. (a) c_{x,y+1} ends in b by Proposition 2.1; take v = b and v' empty, with second columns (1, 1) and (0, 1). This works for every (x, y) (Theorem 5.1). (b) For x ≥ y, c_{x+1,y} has all b-runs of length 1 and ends in ab. If y = 0 compare powers of A(q); otherwise use (v, v') = (aab, ab) or (bab, bb) and compare the second columns of A(q)^2 B(q) and A(q)B(q), or of B(q)A(q)B(q) and B(q)^2 (Theorem 5.2). (c) For x ≥ y ≥ 1 let w = c_{x+1,y-1}. If y = 1 use (aa, ab). If the last a-run has length at least 3 use (aaab, aabb). Otherwise the a-run structure of Proposition 2.1 and x ≥ y force w = u ba (ab)^n with n ≥ 1, and v' = b (ab)^n b. Here Lemma 5.3 writes (A(q)B(q))^n in terms of the q-Pell numbers P_0 = 0, P_1 = q, P_{2n} = (1 + q)P_{2n-1} + q^4 P_{2n-2}, P_{2n+1} = q(1 + q)P_{2n} + P_{2n-1} (which also appear in Morier-Genoud and Ovsienko). The second-column differences reduce to nonnegative combinations of Pell numbers, e.g. δ - δ' = (q^2 - q)P_{2n} + qP_{2n-1} = q^3 P_{2n-1} + (q^6 - q^5)P_{2n-2}, which is nonzero with nonnegative coefficients by the recurrences (Theorem 5.4). Sections 5.1 and 5.2 also give fence-poset proofs of (a) and (b) via injective, non-surjective, size-preserving maps between ideal sets. No fence proof of (c) is known (Question 6.10).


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
