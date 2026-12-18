import Mathlib.Algebra.Polynomial.Degree.Defs
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.RingTheory.Coprime.Basic
import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Topology.UniformSpace.Equicontinuity
import Mathlib.Topology.UniformSpace.OfCompactT2
import Mathlib.Analysis.Complex.Basic
import EvalTools.Markers

open Polynomial OnePoint

namespace LeanEval
namespace Dynamics

/-!
# Sullivan's No-Wandering-Domains Theorem

Dennis Sullivan (1985, *Quasiconformal homeomorphisms and dynamics I. Solution
of the Fatou–Julia problem on wandering domains*, *Ann. of Math.* (2) 122,
401–418, Theorem 1) proved that a rational map $f$ of degree $d \ge 2$ on the
Riemann sphere $\hat{\mathbb{C}}$ has no wandering Fatou components: every
connected component $U$ of the Fatou set is eventually periodic, i.e.
$f^{m + p}(U) = f^m(U)$ for some $m \ge 0$ and $p \ge 1$.

The Riemann sphere is `OnePoint ℂ`. Being compact Hausdorff it carries a unique
compatible uniform structure (`uniformSpaceOfCompactR1`), which induces the same
equicontinuity notion as the spherical metric. The Fatou set is the set of points
having a neighbourhood on which the iterates $\{f^n\}$ are equicontinuous.
-/

namespace SullivanNoWanderingDomains

/-- The rational map $z \mapsto P(z) / Q(z)$ on the Riemann sphere, extended
continuously to poles and to $\infty$ (for coprime $P$, $Q$ with $Q \ne 0$). -/
noncomputable def ratMap (P Q : ℂ[X]) : OnePoint ℂ → OnePoint ℂ
  | ∞ =>
    if Q.natDegree < P.natDegree then ∞
    else if P.natDegree = Q.natDegree then ((P.leadingCoeff / Q.leadingCoeff : ℂ) : OnePoint ℂ)
    else ((0 : ℂ) : OnePoint ℂ)
  | (z : ℂ) => if Q.eval z = 0 then ∞ else ((P.eval z / Q.eval z : ℂ) : OnePoint ℂ)

/-- The Fatou set of `f : OnePoint ℂ → OnePoint ℂ`: points with an open
neighbourhood on which the family of iterates is equicontinuous. -/
def fatouSet (f : OnePoint ℂ → OnePoint ℂ) : Set (OnePoint ℂ) :=
  letI : UniformSpace (OnePoint ℂ) := uniformSpaceOfCompactR1
  {x | ∃ U : Set (OnePoint ℂ), IsOpen U ∧ x ∈ U ∧
    EquicontinuousOn (fun n : ℕ ↦ f^[n]) U}

end SullivanNoWanderingDomains

/-- **Sullivan's no-wandering-domains theorem.** Let $f = P / Q$ be a rational
map of degree $\max(\deg P, \deg Q) \ge 2$ with $P$, $Q$ coprime. Every Fatou
component of $f$ is eventually periodic: for every $x$ in the Fatou set there
are $m \ge 0$ and $p \ge 1$ such that $f^{m+p}(x)$ and $f^m(x)$ lie in the same
Fatou component. -/
@[eval_problem]
theorem sullivan_no_wandering_domains (P Q : ℂ[X]) (hPQ : IsCoprime P Q) (hQ : Q ≠ 0)
    (hdeg : 2 ≤ max P.natDegree Q.natDegree) (x : OnePoint ℂ)
    (hx : x ∈ SullivanNoWanderingDomains.fatouSet (SullivanNoWanderingDomains.ratMap P Q)) :
    ∃ m p : ℕ, 0 < p ∧
      connectedComponentIn (SullivanNoWanderingDomains.fatouSet
          (SullivanNoWanderingDomains.ratMap P Q))
          ((SullivanNoWanderingDomains.ratMap P Q)^[m + p] x) =
        connectedComponentIn (SullivanNoWanderingDomains.fatouSet
          (SullivanNoWanderingDomains.ratMap P Q))
          ((SullivanNoWanderingDomains.ratMap P Q)^[m] x) := by
  sorry

end Dynamics
end LeanEval
