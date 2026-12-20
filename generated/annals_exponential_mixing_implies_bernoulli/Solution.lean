import ChallengeDeps
import Submission

open DolgopyatKanigowskiRodriguezHertz
open Function MeasureTheory TauCeti
open scoped ContDiff Manifold NNReal

universe u

variable {d : ℕ} {M : Type u} [TopologicalSpace M] [ChartedSpace (Model d) M]

theorem bernoulli_of_exponentiallyMixing [T2Space M] [CompactSpace M]
    [IsManifold 𝓘(ℝ, Model d) ∞ M] [MeasurableSpace M] [BorelSpace M]
    {α : ℝ≥0} (hα : 0 < α) (hα₁ : α ≤ 1)
    (f : HolderDiffeomorph 𝓘(ℝ, Model d) 𝓘(ℝ, Model d) M M 1 α)
    (μ : Measure M) [IsProbabilityMeasure μ] (hμ : IsSmoothMeasure (d := d) μ)
    (hf : MeasurePreserving f μ μ) (hmix : IsExponentiallyMixing (d := d) f μ) :
    IsBernoulli f μ := by
  exact Submission.bernoulli_of_exponentiallyMixing hα hα₁ f μ hμ hf hmix
