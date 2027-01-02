# `independent_words_freely_separated_sym`

Shomroni–Ta Shma: vanishing fixed-point covariance in large symmetric groups characterizes freely separated words

- Problem ID: `independent_words_freely_separated_sym`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: AIandLabor
- Notes: Models F as FreeGroup (Fin r) and Hom(F, S_n) as Fin r → Equiv.Perm (Fin n) via the bijection FreeGroup.lift, so the uniform measure is normalized counting measure. The paper's point 1 is pt = 0 : Fin n, which needs N >= 1. The inequality and its equality case are multiplied by |Hom(F_r, S_n)|^2 > 0. FreelySeparated is Definition 1.1 for two words: every basis of F_r is the image of the standard basis under an automorphism, and disjoint subsets Y_1, Y_2 of a basis can be enlarged to a subset and its complement. The composition convention in Equiv.Perm is immaterial, since pointwise inversion of alpha swaps the two conventions and preserves fixed points. The hypothesis 1 <= r only excludes the trivial group, where the statement holds. Since free separation does not depend on n, the conclusion says: the covariance vanishes for all n >= N if the words are freely separated and is strictly positive for all n >= N otherwise. Large n is needed: for w_1 = x^2, w_2 = x^3 the covariance is (n - 4)/n^2 for n >= 3, negative at n = 3 and zero at n = 4, although the words are not freely separated. Brute force over small n (n <= 5, or n <= 4 in rank 3) reproduces all five rows of Table 1 of the paper.

- Source: Yotam Shomroni and Noam Ta Shma, Independent Words are Freely Separated, arXiv:2612.51134v1 (31 December 2026), Definition 1.1 and Theorem 1.2 (p. 2, proved on p. 16 from Theorem 1.10 and Corollary 2.6). Proves that for two words w1, w2 in a finitely generated free group F and a uniformly random homomorphism alpha : F -> S_n, for all sufficiently large n, Pr(alpha(w1).1 = alpha(w2).1 = 1) >= Pr(alpha(w1).1 = 1) * Pr(alpha(w2).1 = 1), with equality iff w1 and w2 are freely separated.
- Informal solution: Yotam Shomroni and Noam Ta Shma (arXiv:2612.51134v1, Section 4, proof of Theorem 1.2 via Theorem 1.10). Write H_i = <w_i>, H = <w_1, w_2>, and for finitely generated K <= J let Phi_{K->J}(n) be the expected number of common fixed points of alpha(K) for alpha uniform in Hom(J, S_n). By conjugation invariance, Pr(alpha(K) fixes the point 1) = Phi_{K->J}(n)/n for alpha uniform in Hom(J, S_n); take J = F. Then and alpha(w_i) fixes 1 iff alpha(H_i) does, while both fix 1 iff alpha(H) does.
Step 1 (easy direction). If w_1, w_2 are freely separated, then F = J_1 * J_2 with w_i in J_i. The restrictions of a uniform alpha to J_1 and J_2 are independent and uniform, so the two events are independent and equality holds for every n.
Step 2 (expansion). A subgroup N is an algebraic extension of K (K <=alg N) if K lies in no proper free factor of N. A finitely generated K has finitely many algebraic extensions, all finitely generated (Takahasi; Kapovich and Myasnikov). Puder and Parzanchevski's right Mobius inversion gives functions R_{K->N} with Phi_{K->J}(n) = sum of R_{K->N}(n) over K <=alg N <= J, and R_{K->N}(n) = n^{1 - rk N} + O(n^{-rk N}). Hence n Cov(n) = sum over subgroups N <= F with H <=alg N of R_{H->N}(n) minus n^{-1} times the sum over pairs (M_1, M_2) of subgroups of F with H_i <=alg M_i of R_{H_1->M_1}(n) R_{H_2->M_2}(n) (equation (4.1)).
Step 3 (cancellation). Each pair maps to <M_1, M_2>, an algebraic extension of H (Miasnikov, Ventura and Weil). Call a pair independent if <M_1, M_2> = M_1 * M_2. Using algebraic closures, an independent pair is the only pair with its image (Lemma 4.3), and for it R_{H->M_1*M_2}(n) = n^{-1} R_{H_1->M_1}(n) R_{H_2->M_2}(n) (Proposition 4.5, by induction, since restrictions to free factors are independent), so these terms cancel. The surviving N are exactly the algebraic extensions of H in which w_1, w_2 are not freely separated (Lemmas 4.7 and 4.8), each contributing n^{1 - rk N}(1 + O(1/n)) > 0. A surviving dependent pair has rk <M_1, M_2> < rk M_1 + rk M_2 because finite-rank free groups are Hopfian, so its term is O(n^{-rk <M_1, M_2>}) and is dominated by the term of <M_1, M_2>.
Step 4 (conclusion). If w_1, w_2 are not freely separated, then F itself is a subgroup containing them in which they are not separated, so the separation rank sep(w_1, w_2) (least rank of such a subgroup) is at most r. Every critical subgroup (a subgroup of rank sep containing w_1, w_2 in which they are not freely separated) is an algebraic extension of H (Lemma 4.9), so the leading terms come from the surviving subgroups of minimum rank, which are exactly the critical ones, and Cov(n) = |Crit_sep(w_1, w_2)| n^{-sep(w_1, w_2)} (1 + O(1/n)) with |Crit_sep| >= 1. So Cov(n) > 0 for all large n. With Step 1, for large n the inequality holds, with equality iff the words are freely separated.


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
