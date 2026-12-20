import ChallengeDeps
import Submission

open LeanEval.Dynamics
open MeasureTheory Set
open scoped ContDiff Manifold

theorem ratner_measure_classification {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    {H : Type} [TopologicalSpace H] {I : ModelWithCorners ℝ E H} [I.Boundaryless]
    {G : Type} [TopologicalSpace G] [T2Space G] [SecondCountableTopology G]
    [ChartedSpace H G] [Group G] [LieGroup I ∞ G] [ConnectedSpace G]
    (Γ : Subgroup G) [DiscreteTopology Γ]
    [MeasurableSpace (G ⧸ Γ)] [BorelSpace (G ⧸ Γ)]
    (U : Subgroup G) (hU : RatnerMeasureClassification.IsAdUnipotentOneParamGenerated I U)
    (ν : Measure (G ⧸ Γ)) [IsProbabilityMeasure ν] [ErgodicSMul U (G ⧸ Γ) ν] :
    ∃ (L : Subgroup G) (x : G ⧸ Γ),
      U ≤ L ∧ IsClosed (L : Set G) ∧ IsConnected (L : Set G) ∧
      IsClosed (MulAction.orbit L x) ∧
      SMulInvariantMeasure L (G ⧸ Γ) ν ∧
      ν (MulAction.orbit L x)ᶜ = 0 ∧
      ν.support = MulAction.orbit L x := by
  exact Submission.ratner_measure_classification Γ U hU ν
