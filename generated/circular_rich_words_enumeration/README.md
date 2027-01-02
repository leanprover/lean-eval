# `circular_rich_words_enumeration`

Shuo Li: exact enumeration of circular rich words

- Problem ID: `circular_rich_words_enumeration`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: AIandLabor
- Notes: All definitions are computable on Fin n → Fin q, representing each circular word [w] directly as its Finset of cyclic rotations conjugacyClass w so that circularRichClassCount q n counts distinct conjugacy classes without quotient-lift boilerplate. For n ≥ 17 and q ≥ 2, binaryCircularRichFormula covers all residues mod 6: 0 and 3 (2 * φ(n/3)), 2 and 5 (4), 4 (8), and 1 (12). The maximum maxCircularPalindromes q n is taken over Fin q; for q ≥ 2 and n ≥ 11 it equals the paper's alphabet-free M(n) = floor(5n/3) - 2, since Li and Song give binary words attaining it. The cutoff n ≥ 17 is sharp: the paper computes E_2(16) = 107.
- Source: Shuo Li, Enumerating the Circular Rich Words, arXiv:2612.51097v1 (31 December 2026), Corollary 2. Gives an exact closed formula E_q(n) = C(q, 2) * E_2(n) for the number of circularly rich conjugacy classes of length n ≥ 17 over a q-letter alphabet (q ≥ 2).
- Informal solution: Shuo Li (arXiv:2612.51097v1) writes Pal([w]) for the number of distinct nonempty palindromes among the factors of the conjugates of w and M(n) = max_{|w|=n} Pal([w]). Li and Song (arXiv:2612.19871) proved M(n) = floor(5n/3) - 2 = n + floor(2n/3) - 2 for n ≥ 11, with binary witnesses, and for n ≥ 17 every maximizer W is primitive with W ≠ W^R (Lemma 4). Two letters (Section 2): for a letter a, code the gaps between consecutive occurrences of a as single letters to get a circular word G_a of length |W|_a. If W ≠ W^R and every gap is a palindrome, the nonempty palindromes of W beginning with a correspond bijectively to pal(G_a) together with the empty word, and inflating gaps by long blocks and applying the Li-Song bound gives 3(P_a(W) + 1) ≤ 5|W|_a (Lemma 6). For a maximizer, edge counting in the reflective Rauzy graphs K_i(W) shows that deleting loops leaves a tree for i < floor(2n/3) - 1 (Lemma 7), which forces every gap to be a palindrome (Lemma 8). Summing Lemma 6 over the k letters used gives 3(Pal(W) + k) ≤ 5n, so k = 2 (Lemma 9), and E_q(n) = C(q, 2) E_2(n). Binary classification (Sections 3 and 4.1): for binary W ≠ W^R put D(W) = 5|W| - 3(Pal(W) + 2) = d_0 + d_1 with d_i ≥ 0, so W is a maximizer iff D(W) ≤ 2. If W lacks jj, then W = L_i V for a unique V, where L_i is the standard Sturmian morphism i ↦ i, j ↦ ij, and (d_i, d_j)(L_i V) = (d_i(V) + d_j(V), d_j(V)); hence D never decreases under L_i, and every maximizer is L_α T for a unique terminal T (containing 00 and 11) with D(T) ≤ 2 and a unique sequence α. A gap-word analysis (Lemmas 12 to 15) shows that these T form six orbits under reversal and letter exchange, represented by 001011, 0001011, 00010011, 0000100011, 0001100111 and 0010101101. The last two have (d_0, d_1) = (1, 1), so any morphism raises D to 3 and they contribute nothing beyond length 10; tracking (d_i, d_j) along α for the others gives the sets A(T) of Theorem 1 and a bijection (T, α) ↦ L_α T onto the circularly rich classes of each length n ≥ 17. Counting (Corollary 2): the two classes in O(001011) have (N_0, N_1) = 3(u, v), and L_0, L_1 act as (u, v) ↦ (u + v, v) and (u, u + v), which reach every coprime pair from (1, 1) exactly once, giving 2φ(m) classes at n = 3m and none at other lengths. The orbits of 0001011 and 0000100011 (α = i^k) and of 00010011 (α = i^k or i^k j) have four classes each and give four classes at each length 7 + 3k, 10 + 3k, 8 + 3k and 13 + 6k respectively. For n ≥ 17 the number of contributing families for n ≡ 1, 2, 4, 5 (mod 6) is 3, 1, 2, 1, so E_2(n) = 12, 4, 8, 4.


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
