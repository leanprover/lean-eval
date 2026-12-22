import ChallengeDeps
import Submission

open LawrenceSawin
open CategoryTheory Limits MonoidalCategory AlgebraicGeometry IsDedekindDomain
open TauCeti.AlgebraicGeometry
open scoped NumberField

theorem finite_hypersurfaces {K : Type} [Field K] [NumberField K]
    (S : Set (HeightOneSpectrum (𝓞 K))) (hS : S.Finite)
    (A : AbelianVariety K) (hA : 4 ≤ A.dim)
    (𝒜 : AbelianScheme (Spec (.of (S.integer K))))
    (e : (Over.pullback (Spec.map (CommRingCat.ofHom (algebraMap (S.integer K) K)))).obj
      𝒜.toOver ≅ A.toOver)
    (L : LineBundleClass A.toScheme) (hL : L.IsAmple) :
    ∃ T : Set A.toScheme.IdealSheafData, T.Finite ∧
      ∀ (H : A.toScheme.IdealSheafData) (hH : H.IsEffectiveCartier),
        Smooth (H.subschemeι ≫ A.toOver.hom) →
        hypersurfaceClass hH = TauCeti.GroupScheme.MumfordQuotient.mk L →
        H.HasGoodReduction 𝒜.toOver.hom (e.inv.left ≫ pullback.fst _ _) →
        ∃ H₀ ∈ T, ∃ x : 𝟙_ (Over (Spec (.of K))) ⟶ A.toOver,
          H = H₀.comap (TauCeti.leftTranslation x).hom.left := by
  exact Submission.finite_hypersurfaces S hS A hA 𝒜 e L hL
