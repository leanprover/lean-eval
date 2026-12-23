# `exists_kervaire_class_stem_126`

Lin–Wang–Xu: the Kervaire class in the 126-stem exists

- Problem ID: `exists_kervaire_class_stem_126`
- Group: `formalization-evaluation`
- Status: `draft`
- Visible: yes
- Statement Revision: 1
- Tags: none
- Submitter: Konrad Völkel
- Notes: Pure Mathlib. The statement is the survival of h_6^2, not the framed manifold: Mathlib has no Kervaire invariant. Adams filtration is defined by factorizations into maps that are zero on mod 2 singular homology, through spaces instead of spectra; m >= 256 puts the source in the stable range with room for the factorizations. In stem 126 the lines 0 and 1 of the Adams E_2-page vanish and line 2 is spanned by h_6^2, because 2^i + 2^j = 128 forces i = j = 6; so 'filtration less than 3' means 'detected by h_6^2'. That pi_{m+126}(S^m) is nonzero would be a weaker statement: the group has 3-torsion (beta_{9/4}).

- Source: W. Lin, G. Wang, Z. Xu, On the Last Kervaire Invariant Problem, arXiv:2412.10879, Theorem 1.4 (h_6^2 survives) and Theorem 1.1 (framed manifolds of dimension 126); W. Browder, The Kervaire invariant of framed manifolds and its generalization, Ann. of Math. 90 (1969), 157–186, Theorem 7.1. Atlas of Spheres: https://spheres.konradvoelkel.com/classical-stable/e/classical_stable_pi_126_theta6/
- Informal solution: By Adams' computation of Ext^1 and Ext^2 over the mod 2 Steenrod algebra, it is enough to show that h_6^2 is a permanent cycle; a homotopy class it detects has Adams filtration exactly 2. Lin, Wang and Xu use the synthetic form (Burklund–Xu) of the inductive method of Barratt–Jones–Mahowald, which reduces the survival of h_6^2 to a statement about theta_5^2. Machine computations of Adams E_2-pages and d_2-differentials for many finite spectra, a generalized Leibniz rule and a generalized Mahowald trick exclude all possible differentials on h_6^2 except one, d_12(h_6^2) = h_1 h_4 x_{109,12}, and an analysis of extensions near stem 125 excludes that one.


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
