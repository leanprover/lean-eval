# `no_excess_one_digraphs`

Filipovski–Messegué–Miret–Tuite: there are no excess-one digraphs

- Problem ID: `no_excess_one_digraphs`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: AIandLabor
- Notes: A simple loopless digraph on Fin (M(d, k) + 1) is represented by an irreflexive adjacency relation adj. Directed walks of length ≤ k are nonempty lists L of length ≤ k + 1 satisfying List.IsChain adj; k-geodecity asserts uniqueness of L for each ordered pair (u, v) (which in particular forbids directed cycles of length ≤ k, since [u] is already a walk of length 0 from u to u). Minimum out-degree ≥ d is stated via Nat.card { v // adj u v }. Both d ≥ 2 and k ≥ 2 are necessary: directed (k + 2)-cycles exist for d = 1, and order d + 2 = M(d, 1) + 1 digraphs exist for k = 1.
- Source: Slobodan Filipovski, Arnau Messegué, Josep M. Miret, and James Tuite, There are no excess one digraphs, arXiv:2512.02827v1 (2 December 2025), Theorem 3.4. Proves the conjecture of J. Tuite (Extremal directed and mixed graphs, PhD thesis, Open University, 2022) that no (d, k; +1)-digraphs exist for d, k ≥ 2.
- Informal solution: Filipovski, Messegué, Miret, and Tuite build on earlier results: an excess-one digraph is diregular, and sending each vertex to its unique outlier (the vertex at distance greater than k) is a fixed-point-free automorphism (Miller, Miret and Sillasen 2018); non-existence was already known for d = 2 (Sillasen 2014) and for k ≤ 4. The proof works with the quotient pseudodigraph on the orbits of the outlier automorphism and uses the irreducibility of 2 + x + ... + x^k over Q; trace bounds reduce the problem to 14 exceptional pairs (d, k), and a case analysis of the outlier structure of a minimal counterexample (outlier-regular, Type A and Type B) rules these out.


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
