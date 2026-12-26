import TauCeti.RepresentationTheory.CharacterTable.Glauberman.CompositionSeries
import Submission

open TauCeti

theorem glauberman_degree_divisibility (Γ S : Type) [Group Γ] [Finite Γ] [Group S] [Finite S]
    [Group.IsSolvable S] [MulDistribMulAction S Γ] (hcop : (Nat.card Γ).Coprime (Nat.card S))
    (s : GroupCompositionSeries S)
    (θ : Γ → ℂ) (hθ : θ ∈ invariantIrreducibleCharacters ℂ S Γ)
    (θ' : FixedPoints.subgroup S Γ → ℂ)
    (hθ' : θ' ∈ irreducibleCharacters ℂ (FixedPoints.subgroup S Γ))
    (hcorr : s.glaubermanLift θ' = θ) :
    ∃ q : ℕ, θ 1 = q * θ' 1 := by
  exact Submission.glauberman_degree_divisibility Γ S hcop s θ hθ θ' hθ' hcorr
