import TauCeti.RepresentationTheory.CharacterTable.Glauberman.CompositionSeries
import EvalTools.Markers

/-!
# Glauberman degree-divisibility

We formalise the degree-divisibility theorem completed in M. Geck, *Green functions and Glauberman
degree-divisibility*, Ann. of Math. 192 (1) (2020), 229–249,
https://doi.org/10.4007/annals.2020.192.1.4 (arXiv:1904.04586), §1.

Let `Γ` and `S` be finite groups of coprime order such that `S` is solvable and acts by
automorphisms on `Γ`. The Glauberman correspondence is a canonical bijection
`Irr_S(Γ) ↔ Irr(C_Γ(S))`, `θ ↔ θ*`, between the `S`-invariant irreducible characters of `Γ` and the
irreducible characters of the subgroup of `Γ` fixed by `S`.

**Glauberman degree-divisibility.** If `θ ∈ Irr_S(Γ)` and `θ* ∈ Irr(C_Γ(S))` correspond to each
other, then `θ*(1)` divides `θ(1)`.

Hartley and Turull (J. reine angew. Math. 451 (1994), Theorem A) reduced this, using the
classification of finite simple groups, to a congruence condition on the Green functions of finite
groups of Lie type. The paper completes the proof of that condition, which is not part of the
statement below.

## Conventions

* Characters are complex-valued functions. `TauCeti.irreducibleCharacters ℂ G` is `Irr(G)`,
  `TauCeti.invariantIrreducibleCharacters ℂ S Γ` is `Irr_S(Γ)`, and `FixedPoints.subgroup S Γ` is
  `C_Γ(S)`.
* The correspondence is Glauberman's construction in the direction `θ* ↦ θ`, Tau Ceti's
  `TauCeti.GroupCompositionSeries.glaubermanLift`. It goes down a composition series of `S`, whose
  factors are cyclic of prime order, and applies the inverse of the correspondence for a cyclic
  group at each step. Glauberman (1968) shows that the lift does not depend on the series and maps
  `Irr(C_Γ(S))` onto `Irr_S(Γ)`; the theorem is stated for every series.
* The degrees `θ(1)` and `θ*(1)` are complex numbers that are positive integers, so divisibility is
  stated with a natural number as quotient.
-/

open TauCeti

namespace HartleyTurullGeck

/-- **Hartley–Turull, Geck: Glauberman degree-divisibility.** Let a finite solvable group `S` act by
automorphisms on a finite group `Γ` of order coprime to `|S|`. If the `S`-invariant irreducible
character `θ` of `Γ` and the irreducible character `θ'` of `C_Γ(S)` correspond to each other under
the Glauberman correspondence, then `θ'(1)` divides `θ(1)`. -/
@[eval_problem]
theorem glauberman_degree_divisibility (Γ S : Type) [Group Γ] [Finite Γ] [Group S] [Finite S]
    [Group.IsSolvable S] [MulDistribMulAction S Γ] (hcop : (Nat.card Γ).Coprime (Nat.card S))
    (s : GroupCompositionSeries S)
    (θ : Γ → ℂ) (hθ : θ ∈ invariantIrreducibleCharacters ℂ S Γ)
    (θ' : FixedPoints.subgroup S Γ → ℂ)
    (hθ' : θ' ∈ irreducibleCharacters ℂ (FixedPoints.subgroup S Γ))
    (hcorr : s.glaubermanLift θ' = θ) :
    ∃ q : ℕ, θ 1 = q * θ' 1 := by
  sorry

end HartleyTurullGeck
