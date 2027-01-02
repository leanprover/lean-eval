# `no_locally_finite_malnormally_covered_group`

Al-Raisi: no locally finite group is malnormally covered

- Problem ID: `no_locally_finite_malnormally_covered_group`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: AIandLabor
- Notes: Defines IsMalnormal M (M ∩ x⁻¹ M x = {1} for all x ∉ M), IsMalnormallyCovered G (every element lies in a proper malnormal subgroup), and IsLocallyFinite G (every finitely generated subgroup is finite). Note that the trivial group has no proper subgroup, so IsMalnormallyCovered fails trivially there as well. Every finite group is locally finite, so the statement includes the paper's Theorem 2.1 (no finite group is an MC-group). For example, a finite Frobenius group has proper malnormal subgroups (its complements), but the nonidentity elements of its Frobenius kernel lie in none of them.
- Source: O. Al-Raisi, Malnormally Covered Groups, arXiv:2612.49299v1 (30 December 2026), Theorem 2.2. Proves that no locally finite group is malnormally covered (an MC-group, a group in which every element lies in a proper malnormal subgroup). The proof uses Frobenius' theorem, Thompson's theorem that Frobenius kernels are nilpotent, and the fact that no Frobenius complement contains a solvable Frobenius group (Isaacs, Finite Group Theory, Theorem 6.9).
- Informal solution: O. Al-Raisi (arXiv:2612.49299v1, Theorem 2.2) argues by contradiction. Write M^x = x^{-1} M x. Two facts are used repeatedly: if M is malnormal in G and F <= G, then F ∩ M is malnormal in F; and (Frobenius' theorem, proved with character theory) if a finite group F has a nontrivial proper malnormal subgroup H, then F is a Frobenius group with complement H and kernel K = {1} ∪ (F minus the union of the conjugates of H), a normal subgroup with F = K ⋊ H. Suppose G is a locally finite MC-group. Then G != 1, since the trivial group has no proper subgroup. Pick g != 1 in G, a proper malnormal subgroup M < G containing g, and x in G minus M. Then F = <g, x> is finite, and H = F ∩ M is malnormal in F, contains g and misses x, so F is a Frobenius group with nontrivial kernel K and complement H. By Thompson's theorem (1959) K is nilpotent. Choose h != 1 in H. If h commuted with some k' != 1 in K, then h = h^{k'} would lie in H ∩ H^{k'} with k' not in H, contradicting malnormality. So h acts fixed-point-freely on K, and X = K ⋊ <h> is a Frobenius group with kernel K and complement <h>, and X is solvable (nilpotent by cyclic). Pick k != 1 in Z(K) (nonempty since K is a nontrivial nilpotent group), a proper malnormal subgroup M_k < G containing k, and set L = M_k ∩ X, which is malnormal in X and contains k. If L != X, then either K <= L, and for y in X minus L normality gives K = K^y <= L ∩ L^y = {1}, impossible; or K is not contained in L, and for y in K minus L centrality gives k = k^y in L ∩ L^y = {1}, impossible. Hence X <= M_k. Pick x' in G minus M_k. Then F' = <X, x'> is finitely generated, hence finite, and M_k ∩ F' is a proper (it misses x') nontrivial (it contains X) malnormal subgroup of F', so F' is a Frobenius group whose complement M_k ∩ F' contains the solvable Frobenius group X. This contradicts the fact that no Frobenius complement contains a solvable Frobenius group (Isaacs, Finite Group Theory, Theorem 6.9). Finite groups are locally finite, so this also proves the paper's Theorem 2.1 that no finite group is an MC-group.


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
