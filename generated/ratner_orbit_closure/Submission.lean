import ChallengeDeps
import Submission.Helpers

open LeanEval.Dynamics
open MeasureTheory Set
open scoped ContDiff Manifold

namespace Submission

theorem ratner_orbit_closure {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    {H : Type} [TopologicalSpace H] {I : ModelWithCorners ℝ E H} [I.Boundaryless]
    {G : Type} [TopologicalSpace G] [T2Space G] [SecondCountableTopology G]
    [ChartedSpace H G] [Group G] [LieGroup I ∞ G] [ConnectedSpace G]
    (Γ : Subgroup G) [DiscreteTopology Γ]
    [MeasurableSpace (G ⧸ Γ)] [BorelSpace (G ⧸ Γ)]
    (hΓ : ∃ m : Measure (G ⧸ Γ), IsProbabilityMeasure m ∧ SMulInvariantMeasure G (G ⧸ Γ) m)
    (U : Subgroup G) (hU : RatnerOrbitClosure.IsAdUnipotentOneParamGenerated I U)
    (x : G ⧸ Γ) :
    ∃ (L : Subgroup G) (ν : Measure (G ⧸ Γ)),
      U ≤ L ∧ IsClosed (L : Set G) ∧ IsConnected (L : Set G) ∧
      closure (MulAction.orbit U x) = MulAction.orbit L x ∧
      IsProbabilityMeasure ν ∧ SMulInvariantMeasure L (G ⧸ Γ) ν ∧
      ν (MulAction.orbit L x)ᶜ = 0 ∧ ν.support = MulAction.orbit L x := by
  sorry

end Submission
