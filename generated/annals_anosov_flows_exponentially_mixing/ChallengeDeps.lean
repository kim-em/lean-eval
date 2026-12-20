import Mathlib.Geometry.Manifold.Riemannian.Basic
import Mathlib.Topology.MetricSpace.HolderNorm
import TauCeti.Dynamics.Entropy.Pressure.Flow.Equilibrium
import TauCeti.Dynamics.Flow.TopologicalMixing
import TauCeti.Dynamics.HyperbolicSet.Flow.Basic

/-!
# Smooth mixing Anosov flows in dimension three are exponentially mixing

We formalise the main theorem of M. Tsujii and Z. Zhang, *Smooth mixing Anosov flows in
dimension three are exponentially mixing*, Ann. of Math. 197 (1) (2023), 65–158,
https://doi.org/10.4007/annals.2023.197.1.2 (arXiv:2006.04293), Theorem 1.1, implication
(1) ⇒ (2). (The paper states an equivalence for transitive Anosov flows; the converse is
immediate, and topological mixing implies transitivity.)

**Theorem 1.1, (1) ⇒ (2).** Let `g` be a `C^∞` Anosov flow on a three-dimensional compact
Riemannian manifold `M`. If `g` is topologically mixing, then `g` is exponentially mixing with
respect to the equilibrium measure of any Hölder potential and all Hölder test functions.

## Conventions

* `M` is a compact smooth manifold without boundary modelled on `EuclideanSpace ℝ (Fin 3)`,
  with a smooth Riemannian metric whose path-length distance is the extended distance of `M`
  (`IsRiemannianManifold`). The `σ`-algebra is the Borel one.
* The flow `g : Flow ℝ M` is jointly `C^∞` in time and space, and Anosov in the sense of Tau
  Ceti's `TauCeti.IsAnosovFlow`, for the norms of the Riemannian metric.
* Hölder functions are Hölder for the Riemannian distance (Mathlib's `MemHolder`). It suffices
  to take exponents in `(0, 1]`, since `C^β ⊆ C^{β'}` for `β' ≤ β`.
* An equilibrium measure of a continuous potential `F` is Tau Ceti's
  `Flow.IsFlowEquilibriumState`: a flow-invariant probability whose time-one entropy plus mean
  of `F` equals the topological pressure of `F`.
* Topological mixing is Tau Ceti's `Flow.IsTopologicallyMixing`: for nonempty open `U`, `V`, the
  image `g^t U` meets `V` for all sufficiently large `t`.
* Exponential mixing is defined inline, following §1.1 of the paper.
-/

open Bundle MeasureTheory Set TauCeti
open scoped Manifold ContDiff NNReal

namespace TsujiiZhang

/-- The model space of a three-dimensional manifold. -/
abbrev Model := EuclideanSpace ℝ (Fin 3)

/-- A flow `g` is exponentially mixing with respect to the probability `ν` for all Hölder test
functions, as in §1.1 of the paper: for every Hölder exponent `β` there is a rate `κ > 0` such
that for any `β`-Hölder functions `A`, `B` there is a constant `C` with
`|∫ (A ∘ g^t) B dν - ∫ A dν ∫ B dν| < C e^{-κ t}` for all `t > 0`. The measure `ν` is fixed, so
the rate `κ` may depend on it (and hence on the potential); the paper writes `κ(g, β)` inside a
definition for a fixed potential. -/
def IsExponentiallyMixingHolder {X : Type*} [PseudoEMetricSpace X] [MeasurableSpace X]
    (g : Flow ℝ X) (ν : ProbabilityMeasure X) : Prop :=
  ∀ β : ℝ≥0, 0 < β → β ≤ 1 → ∃ κ : ℝ, 0 < κ ∧
    ∀ A B : X → ℝ, MemHolder β A → MemHolder β B → ∃ C : ℝ, ∀ t : ℝ, 0 < t →
      |∫ x, A (g t x) * B x ∂(ν : Measure X) -
          (∫ x, A x ∂(ν : Measure X)) * ∫ x, B x ∂(ν : Measure X)| <
        C * Real.exp (-(κ * t))



end TsujiiZhang
