# `partite_hypergraph_matching_stability`

Cao–Lu–Zhang: matching stability in balanced partite hypergraphs

- Problem ID: `partite_hypergraph_matching_stability`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: AIandLabor
- Notes: Edges of a balanced r-partite r-uniform hypergraph with n vertices per part are modeled directly as vectors e : Fin r → Fin n, and vertex covers as Finset (Fin r × Fin n). Since s ≥ 1, r ≥ 3, and n ≥ 3, s * n^(r - 1) > (n - 1)^(r - 1) so Nat subtraction in target never truncates. The maximum m₀(s, n; r) = target is expressed directly as an upper bound over all admissible families together with attainment by an admissible family.
- Source: Mengyu Cao, Mei Lu, and Haixiang Zhang, Matching Stability in Balanced Partite Hypergraphs, arXiv:2612.50945v1 (31 December 2026), Theorem 1.2. Determines m₀(s, n; r) = max{|F| : F ⊆ [n]^r, ν(F) ≤ s < τ(F)} for all r ≥ 3, 1 ≤ s < n, and n ≥ n₀ (for an absolute constant n₀ independent of r and s), confirming the formula conjectured by Lu and Ma (for r ≥ 4) when 1 ≤ s ≤ n - 2 and showing that at s = n - 1 the maximum is larger by n - 2.
- Informal solution: Cao, Lu, and Zhang (arXiv:2612.50945v1, Theorem 1.2). Lower bounds (Section 1.3). For s ≤ n - 2, fix a set T of s - 1 vertices of the first part X_1, a vertex u ∈ X_1 outside T and z ∈ [n]^{r-1}; the Lu–Ma family E_s consists of the full stars at T, the edges through u meeting z, and the edges containing z. A cover of size s must contain T and a matching uses at most one edge avoiding T, so ν(E_s) = s < τ(E_s), and |E_s| = s n^{r-1} - (n - 1)^{r-1} + n - s. For s = n - 1, fix a ∈ X_1, b ∈ X_2 and z ∈ [n]^{r-2}; D_1 consists of all edges avoiding a and b, the edges through a but not b whose last r - 2 coordinates equal z, and the edges through b but not a whose last r - 2 coordinates meet z. The last two classes come from the cross-intersecting pair A = {z}, B = {x : x meets z}, so no matching covers both a and b and ν(D_1) = n - 1; the only covers of size n - 1 of the first class, X_1 minus a and X_2 minus b, miss edges of the other classes, so τ(D_1) = n; and |D_1| = (n - 1) n^{r-1} - (n - 1)^{r-1} + n - 1. Upper bound. A uniformly random perfect matching of [n]^r contains each edge with probability 1/n^{r-1}, so |F| ≤ ν(F) n^{r-1}. The core is Proposition 2.1: for n large, if ν(F) ≤ s < τ(F) and |F| > s n^{r-1} - (n - 1)^{r-1}, then either (i) F - T is intersecting for some set T of s - 1 vertices, or (ii) s = n - 1 and some two vertices in different parts are never covered together by a matching of F. Section 2.1 turns this into the exact bound using Borg's theorems for vectors in [n]^d (Theorem 2.2): nonempty cross-intersecting A, B have |A| + |B| ≤ n^d - (n - 1)^d + 1, and an intersecting family with no common vertex has at most n^{d-1} - (n - 1)^{d-1} + n - 1 members. In case (i), T lies in one part, since two stars centered in different parts share n^{r-2} edges; the links in G = F - T of the other vertices of that part are pairwise cross-intersecting, and either Theorem 2.2(i) (if the links are disjoint) or Theorem 2.2(ii) (applied to G plus one edge through each vertex of T) gives |F| ≤ (s - 1) n^{r-1} + |G| ≤ s n^{r-1} - (n - 1)^{r-1} + n - s. In case (ii), projecting the edges through the two vertices onto the other r - 2 parts gives a cross-intersecting pair A, B with F ⊆ D(A, B), and Theorem 2.2(i) gives |F| ≤ (n - 1) n^{r-1} - (n - 1)^{r-1} + n - 1. Since case (i) gives less than |D_1| when s = n - 1, the two cases give the stated maximum. Proposition 2.1 is deduced in Section 2.2 from two lemmas. Lemma 2.3 (Section 5) shows that either (i) holds or there is a set S of s vertices with |F - S| small: it picks centers by link density, using the switching bound ε(F) ≤ 6Δ/n of Lemma 3.1, where ε(F) is the squared distance of the indicator of F from sums of one-coordinate functions and Δ = s - |F|/n^{r-1}, and it extends edges to matchings with the perfect-matching result Lemma 4.1 for nearly complete partite hypergraphs. Lemma 2.4 (part (ii) by switching in Section 3, part (i) from Section 4) says that a family of about m^{r-1} edges meeting every perfect matching of [m]^r nearly contains a full star. For an edge y avoiding S, every perfect matching of the product with y's vertices deleted meets the missing edges at S (else y extends to a matching of size s + 1), so Lemma 2.4 forces a full star of missing edges there. Comparing these stars for different y shows that S lies in one part and that the edges avoiding S agree outside one part, which gives (i) or (ii).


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
