# `binary_shuffle_squares`

He–Post: asymptotically half of binary words are shuffle squares

- Problem ID: `binary_shuffle_squares`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: AIandLabor
- Notes: A binary word w : Fin (2 * n) → Bool is a shuffle square if its indices partition into two disjoint size-n subsets whose restrictions in increasing order are identical, expressed via disjoint-range order embeddings f, g : Fin n ↪o Fin (2 * n). Every shuffle square of length 2n (n ≥ 1) has even Hamming weight, so |𝒮₂(n)| / 2^{2n} ≤ 1/2; Theorem 1.2 establishes |𝒮₂(n)| = (1/2 - o(n^{-1/15})) 2^{2n}, equivalently n^{1/15} * (1/2 - |𝒮₂(n)| / 2^{2n}) → 0 as n → ∞.
- Source: Xiaoyu He and Logan Post, Asymptotically half of binary words are shuffle squares, arXiv:2512.12077v1 (12 December 2025), Theorem 1.2. Conjecture posed in X. He, E. Huang, I. Nam, and R. Thaper, Shuffle squares and reverse shuffle squares, Eur. J. Combin. 116 (2024), 103883; shuffle squares introduced by D. Henshall, N. Rampersad, and J. Shallit (2012).
- Informal solution: He and Post (arXiv:2512.12077v1, Theorem 1.2) prove that a uniformly random binary word s ∈ {0, 1}^{2n} with even Hamming weight is a shuffle square with probability 1 - o(n^{-1/15}). For a prefix s[1, t], a word w is a buffer if [t] partitions into (A₁, A₂) with s(A₁) = s(A₂) ∘ w, so s is a shuffle square iff the empty word ε lies in the final buffer set B_{2n}(s). The buffer set evolves via B_t = {w ∘ s(t) : w ∈ B_{t-1}} ∪ {tail(w) : w ∈ B_{t-1}, w(1) = s(t)}. A locally boosted greedy algorithm (Section 4) bounds the averaged moments of the shortest buffer (Lemma 3.1). The buffer-set analysis of Section 3 then gives an odd split point t* such that, conditional on even weight, both the prefix s[1, t*] and the reversed suffix rev(s[t* + 1, 2n]) have a one-letter buffer with probability 1 - o(n^{-1/15}); parity forces the two letters to agree, and the two partitions combine into a partition of the word into two identical subwords.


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
