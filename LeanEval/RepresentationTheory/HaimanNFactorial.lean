import Mathlib.Algebra.MvPolynomial.PDeriv
import Mathlib.Algebra.MvPolynomial.Rename
import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.RepresentationTheory.Intertwining
import Mathlib.RepresentationTheory.Subrepresentation
import EvalTools.Markers

namespace LeanEval
namespace RepresentationTheory

/-!
# Haiman's $n!$ Theorem for Garsia–Haiman Modules

Let $\mu$ be a Young diagram with $n = |\mu|$ cells $(p_1, q_1), \dots, (p_n, q_n) \in \mathbb{N}^2$,
and let $\Delta_\mu(x, y) = \det(x_i^{p_j} y_i^{q_j})_{1 \le i, j \le n} \in
\mathbb{Q}[x_1, \dots, x_n, y_1, \dots, y_n]$ be the associated bi-alternant. The
**Garsia–Haiman module** $H_\mu$ is the $\mathbb{Q}$-linear subspace of
$\mathbb{Q}[x_1, \dots, x_n, y_1, \dots, y_n]$ spanned by all iterated formal partial
derivatives of $\Delta_\mu$.

The symmetric group $S_n$ acts diagonally on $\mathbb{Q}[x_1, \dots, x_n, y_1, \dots, y_n]$
by permuting $x_i \mapsto x_{\sigma(i)}$ and $y_i \mapsto y_{\sigma(i)}$. Since $\Delta_\mu$
is $S_n$-alternating and variable permutation intertwines formal partial derivatives,
$H_\mu$ is an $S_n$-subrepresentation.

Garsia and Haiman (1993, *A graded representation model for Macdonald's polynomials*,
*Proc. Natl. Acad. Sci. USA* 90, no. 8, 3607–3610) conjectured that $\dim_{\mathbb{Q}} H_\mu = n!$
and that $H_\mu$ affords the regular representation of $S_n$ (as a consequence of their
graded character conjecture for Kostka–Macdonald polynomials). Mark Haiman (2001,
*Hilbert schemes, polygraphs and the Macdonald positivity conjecture*, *J. Amer. Math. Soc.*
14, no. 4, 941–1006, Theorem 3.2, via Proposition 3.7.3 and Theorem 3.1; Theorems 1–2 in
arXiv:math/0010246) proved both conjectures by showing that the isospectral Hilbert scheme
$X_n$ is normal, Cohen–Macaulay, and Gorenstein.
-/

namespace HaimanNFactorial

open MvPolynomial

/-- The bi-alternant $\Delta_\mu(x, y) = \det(x_i^{p_j} y_i^{q_j}) \in
\mathbb{Q}[x_1, \dots, x_n, y_1, \dots, y_n]$ associated to a Young diagram `μ` of size
`n = μ.card` and an enumeration `e : Fin μ.card ≃ μ` of its cells. Variables `Sum.inl i`
represent $x_i$ and `Sum.inr i` represent $y_i$. -/
noncomputable def biAlternant (μ : YoungDiagram) (e : Fin μ.card ≃ μ) :
    MvPolynomial (Fin μ.card ⊕ Fin μ.card) ℚ :=
  Matrix.det fun i j : Fin μ.card =>
    X (Sum.inl i) ^ (e j).1.1 * X (Sum.inr i) ^ (e j).1.2

/-- Iterated formal partial derivative along a list of variables. -/
noncomputable def iterPDeriv {σ R : Type*} [CommSemiring R] :
    List σ → MvPolynomial σ R →ₗ[R] MvPolynomial σ R
  | [] => LinearMap.id
  | v :: vs => (pderiv v).toLinearMap.comp (iterPDeriv vs)

/-- The Garsia–Haiman submodule $H_\mu \subseteq \mathbb{Q}[x_1, \dots, x_n, y_1, \dots, y_n]$,
defined as the $\mathbb{Q}$-linear span of all iterated formal partial derivatives of
$\Delta_\mu$. -/
noncomputable def garsiaHaimanSubmodule (μ : YoungDiagram) (e : Fin μ.card ≃ μ) :
    Submodule ℚ (MvPolynomial (Fin μ.card ⊕ Fin μ.card) ℚ) :=
  Submodule.span ℚ (Set.range fun l : List (Fin μ.card ⊕ Fin μ.card) =>
    iterPDeriv l (biAlternant μ e))

/-- The diagonal action of $S_n$ on $\mathbb{Q}[x_1, \dots, x_n, y_1, \dots, y_n]$
permuting $x_i \mapsto x_{\sigma(i)}$ and $y_i \mapsto y_{\sigma(i)}$. -/
noncomputable def diagPermRep (n : ℕ) :
    Representation ℚ (Equiv.Perm (Fin n)) (MvPolynomial (Fin n ⊕ Fin n) ℚ) where
  toFun σ := (rename (Sum.map σ σ)).toLinearMap
  map_one' := LinearMap.ext fun p => by
    change rename (Sum.map (⇑(1 : Equiv.Perm (Fin n))) (⇑(1 : Equiv.Perm (Fin n)))) p = p
    simp [Sum.map_id_id]
  map_mul' σ τ := LinearMap.ext fun p => by
    change rename (Sum.map (⇑(σ * τ)) (⇑(σ * τ))) p =
      rename (Sum.map (⇑σ) (⇑σ)) (rename (Sum.map (⇑τ) (⇑τ)) p)
    rw [rename_rename, Sum.map_comp_map]
    rfl

lemma rename_pderiv {σ R : Type*} [CommSemiring R] (π : Equiv.Perm σ) (v : σ)
    (p : MvPolynomial σ R) :
    rename π (pderiv v p) = pderiv (π v) (rename π p) := by
  induction p using MvPolynomial.induction_on with
  | C a =>
    simp
  | add p q hp hq =>
    simp [map_add, hp, hq]
  | mul_X p j hp =>
    classical
    simp only [Derivation.leibniz, map_add, map_mul, rename_X, smul_eq_mul, pderiv_X, hp]
    congr 1
    by_cases h : j = v
    · subst h; simp
    · have h' : π j ≠ π v := fun heq => h (π.injective heq)
      simp [Pi.single_eq_of_ne h, Pi.single_eq_of_ne h']

lemma rename_iterPDeriv {σ R : Type*} [CommSemiring R] (π : Equiv.Perm σ)
    (l : List σ) (p : MvPolynomial σ R) :
    rename π (iterPDeriv l p) = iterPDeriv (l.map π) (rename π p) := by
  induction l with
  | nil => rfl
  | cons v vs ih =>
    simp only [iterPDeriv, List.map_cons, LinearMap.comp_apply, Derivation.coeFn_coe]
    rw [rename_pderiv, ih]

lemma diagPermRep_biAlternant (μ : YoungDiagram) (e : Fin μ.card ≃ μ)
    (σ : Equiv.Perm (Fin μ.card)) :
    diagPermRep μ.card σ (biAlternant μ e) =
      ((Equiv.Perm.sign σ : ℤ) : ℚ) • biAlternant μ e := by
  let M : Matrix (Fin μ.card) (Fin μ.card) (MvPolynomial (Fin μ.card ⊕ Fin μ.card) ℚ) :=
    fun i j => X (Sum.inl i) ^ (e j).1.1 * X (Sum.inr i) ^ (e j).1.2
  change rename (Sum.map σ σ) M.det = ((Equiv.Perm.sign σ : ℤ) : ℚ) • M.det
  rw [AlgHom.map_det]
  have hmap : (rename (R := ℚ) (Sum.map σ σ)).mapMatrix M = M.submatrix σ id :=
    Matrix.ext fun i j => by
      change rename (Sum.map σ σ) (M i j) = M (σ i) j
      simp [M]
  rw [hmap, Matrix.det_permute, Algebra.smul_def]
  simp

/-- The Garsia–Haiman module $H_\mu$ as an $S_n$-subrepresentation of
`diagPermRep μ.card`. -/
noncomputable def garsiaHaimanSubrep (μ : YoungDiagram) (e : Fin μ.card ≃ μ) :
    Subrepresentation (diagPermRep μ.card) where
  toSubmodule := garsiaHaimanSubmodule μ e
  apply_mem_toSubmodule σ := by
    intro p hp
    refine Submodule.span_induction ?_ ?_ ?_ ?_ hp
    · rintro _ ⟨l, rfl⟩
      change rename (Sum.map σ σ) (iterPDeriv l (biAlternant μ e)) ∈ garsiaHaimanSubmodule μ e
      have hren :
          rename (R := ℚ) (Sum.map σ σ) (iterPDeriv l (biAlternant μ e)) =
            iterPDeriv (l.map (Equiv.sumCongr σ σ))
              (rename (R := ℚ) (Sum.map σ σ) (biAlternant μ e)) :=
        rename_iterPDeriv (Equiv.sumCongr σ σ) l (biAlternant μ e)
      rw [hren]
      change iterPDeriv (l.map (Equiv.sumCongr σ σ))
          (diagPermRep μ.card σ (biAlternant μ e)) ∈ garsiaHaimanSubmodule μ e
      rw [diagPermRep_biAlternant, map_smul]
      exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨l.map (Equiv.sumCongr σ σ), rfl⟩)
    · simp
    · intro x y _ _ hx hy
      rw [map_add]
      exact Submodule.add_mem _ hx hy
    · intro c x _ hx
      rw [map_smul]
      exact Submodule.smul_mem _ c hx

/-- The diagonal $S_n$-representation on the Garsia–Haiman module $H_\mu$. -/
noncomputable def garsiaHaimanRep (μ : YoungDiagram) (e : Fin μ.card ≃ μ) :
    Representation ℚ (Equiv.Perm (Fin μ.card)) (garsiaHaimanSubmodule μ e) :=
  (garsiaHaimanSubrep μ e).toRepresentation

end HaimanNFactorial

/-- **Haiman's $n!$ theorem for Garsia–Haiman modules.** For every Young diagram
$\mu$ of size $n = |\mu|$ and every enumeration $e$ of its cells, the Garsia–Haiman
module $H_\mu$ with the diagonal $S_n$-action is isomorphic as a $\mathbb{Q}[S_n]$-representation
to the left regular representation of $S_n$ (in particular, $\dim_{\mathbb{Q}} H_\mu = n!$). -/
@[eval_problem]
theorem haiman_n_factorial (μ : YoungDiagram) (e : Fin μ.card ≃ μ) :
    Nonempty ((HaimanNFactorial.garsiaHaimanRep μ e).Equiv
      (Representation.leftRegular ℚ (Equiv.Perm (Fin μ.card)))) := by
  sorry

end RepresentationTheory
end LeanEval
