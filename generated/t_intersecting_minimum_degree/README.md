# `t_intersecting_minimum_degree`

Linz: minimum degree version of the t-intersecting Hilton–Milner theorem

- Problem ID: `t_intersecting_minimum_degree`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: AIandLabor
- Notes: Ground set [n] is modeled as Fin n with 0-indexed initial segments initSeg n m = {x : Fin n | x.val < m} corresponding to [m]. Since t ≥ 1, k ≥ t + 1 ≥ 2, and n ≥ 10 t² k⁴ ≥ 160, Fin n is nonempty so minDegree F equals the exact minimum of degree F over Fin n, and all indices in H(n, k, t) and A(n, k, t) lie strictly inside Fin n.
- Source: William Linz, A minimum degree theorem for nontrivial d-wise t-intersecting families, arXiv:2612.50866v1 (31 December 2026), Theorem 4. Proves, for n ≥ 10 t² k⁴, the minimum degree analogue of the t-intersecting Hilton–Milner theorem (the size bound of Frankl 1978 for large n, extended by Ahlswede and Khachatrian 1996 to n ≥ (t + 1)(k - t + 1)), together with a necessary condition for equality. For t = 1 it is, in a weaker range of n, the degree version of the Hilton–Milner theorem due to Frankl, Han, Huang and Zhao and to Kupavskii, which followed the degree version of the Erdős–Ko–Rado theorem of Huang and Zhao. The case of t-covering number at least t + 2 uses size bounds of Yao, Liu and Wang and of Frankl (Critically intersecting hypergraphs). Through Theorem 5 the result answers a question of O'Neill and Verstraëte on nontrivial d-wise t-intersecting families.
- Informal solution: Linz (arXiv:2612.50866v1, Section 2) uses the t-covering number τ_t(F), the least size of a set meeting every member of F in at least t elements; every nontrivial t-intersecting family has τ_t(F) ≥ t + 1. If k = t + 1, the members of a nontrivial t-intersecting family are (t + 1)-subsets of a single (t + 2)-set, so F lies in a copy of A(n, t + 1, t), and δ(F) = 0 = δ(H(n, t + 1, t)) = δ(A(n, t + 1, t)). Now let k ≥ t + 2. In every remaining case the proof shows δ(F) < δ(H(n, k, t)) = C(n - t - 1, k - t - 1) - C(n - k - 2, k - t - 1) unless F lies in a copy of H(n, k, t) or of A(n, k, t). This gives both the bound and the equality clause.
Case 1, τ_t(F) = t + 1 (Section 2.1). Fix a t-cover T with |T| = t + 1 and add every k-set containing T. This keeps F t-intersecting and nontrivial with τ_t(F) = t + 1 and does not lower δ(F). Every member misses at most one point of T, so F consists of the sets T ∪ R and the sets (T ∖ {i}) ∪ B with B in the residual family B_i ⊆ ([n] ∖ T choose k - t), i ∈ T. Nontriviality makes at least two B_i nonempty, and B_i, B_j are cross-intersecting for i ≠ j. Fixing B_a ∈ B_a and B_b ∈ B_b with a ≠ b, every residual set meets S = B_a ∪ B_b, and |S| ≤ 2(k - t). Call y a heavy singleton center of B_i if B_i contains a (k - t + 1)-sunflower with core {y}, and let H_i be the set of these. Lemma 7: if y ∈ H_i, then every member of every B_j with j ≠ i contains y; hence H_i ⊆ S. Lemma 8: if H_i and H_j are nonempty for some i ≠ j, then every nonempty H_l equals the same singleton {y}, every residual set contains y, and F lies in a copy of A(n, k, t) with T ∪ {y} in the role of [t + 2]. If exactly one H_i is nonempty and |H_i| = k - t, then F lies in a copy of H(n, k, t) with T ∖ {i} in the role of [t] and H_i ∪ {i} in the role of [t + 1, k + 1]. Otherwise the sum of |H_i| over i ∈ T is at most k - t - 1. Lemma 9: the members of B_i disjoint from H_i number at most (2(k - t)^3 - (k - t)) C(n - t - 3, k - t - 2). The proof counts the sets meeting S in at least two points directly, and for the sets meeting S in a single point y ∉ H_i it uses that their traces outside T ∪ S have matching number at most k - t. By d_F(x) = C(n - t - 2, k - t - 2) + Σ_i d_{B_i}(x) and averaging over x ∉ T ∪ S, some such x has d_F(x) ≤ C(n - t - 2, k - t - 2) + (k - t - 1/2) C(n - t - 3, k - t - 2) when n ≥ 10t²k⁴, while δ(H(n, k, t)) > C(n - t - 2, k - t - 2) + (k - t - 1/4) C(n - t - 3, k - t - 2) (Proposition 10).
Case 2, τ_t(F) ≥ t + 2 (Section 2.2). Here the averaging inequality δ(F) ≤ k|F|/n suffices. For k - t ≥ 3, the theorem of Yao, Liu and Wang on t-intersecting families with τ_t ≥ t + 2 gives |F| ≤ (k + 3)^2 C(n - t - 2, k - t - 2) (Lemma 12, which needs n ≥ C(t + 3, 2)(k - t + 1)^4, and this is at most 6t²k⁴). So δ(F) < C(n - t - 2, k - t - 2) ≤ δ(H(n, k, t)) (Proposition 13). For k = t + 2 we have τ_t(F) = k, and Frankl's bound |F| ≤ C(k + 2, 2) for (k - 2)-intersecting k-uniform families with τ_{k-2} = k gives δ(F) ≤ k(k + 1)(k + 2)/(2n) < 1. So δ(F) = 0 < 3 = δ(H(n, t + 2, t)) (Proposition 15).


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
