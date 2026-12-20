import ChallengeDeps
import Submission

open LeanEval.Dynamics
open Filter MeasureTheory Set
open scoped BigOperators ComplexConjugate ContDiff ENNReal Manifold Topology

theorem host_kra_ziegler_structure {X : Type} [mX : MeasurableSpace X] [StandardBorelSpace X]
    {μ : Measure X} [IsProbabilityMeasure μ]
    (T : X ≃ᵐ X) (hT : Ergodic T μ) {s : ℕ} (hs : 1 ≤ s) :
    ∃ (Z : Type) (_ : TopologicalSpace Z) (mZ : MeasurableSpace Z)
      (ν : Measure Z) (S : Z → Z) (π : X → Z),
      HostKraZieglerStructure.IsPronilsystem s ν S ∧
      Ergodic S ν ∧
      Measurable π ∧
      Measure.map π μ = ν ∧
      (∀ᵐ x ∂μ, π (T x) = S (π x)) ∧
      ∀ f : X → ℂ, MemLp f ⊤ μ →
        (HostKraZieglerStructure.hostKraBoxFunctional μ T (s + 1) f = 0 ↔
          μ[f | mZ.comap π] =ᵐ[μ] 0) := by
  exact Submission.host_kra_ziegler_structure T hT hs
