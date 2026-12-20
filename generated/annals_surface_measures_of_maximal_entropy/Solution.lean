import ChallengeDeps
import Submission

open BuzziCrovisierSarig
open Dynamics Function MeasureTheory Set TauCeti
open scoped ContDiff Manifold

universe u

theorem measures_of_maximal_entropy {X : Type u} [MetricSpace X] [CompactSpace X]
    [MeasurableSpace X] [BorelSpace X] [ChartedSpace SurfaceModel X]
    [IsManifold 𝓘(ℝ, SurfaceModel) ∞ X]
    (f : X ≃ₘ^∞⟮𝓘(ℝ, SurfaceModel), 𝓘(ℝ, SurfaceModel)⟯ X)
    (hpos : 0 < coverEntropy (f : X → X) univ) :
    {μ : ProbabilityMeasure X | Ergodic (f : X → X) (μ : Measure X) ∧
      IsMeasureOfMaximalEntropy (f : X → X) μ}.Finite ∧
    ((∃ x : X, DenseRange (fun n : ℕ ↦ (f : X → X)^[n] x) ∧
      DenseRange (fun n : ℕ ↦ (f.symm : X → X)^[n] x)) →
        ∃! μ : ProbabilityMeasure X, IsMeasureOfMaximalEntropy (f : X → X) μ) ∧
    (IsTopologicallyMixing (f : X → X) →
      ∃ μ : ProbabilityMeasure X, IsMeasureOfMaximalEntropy (f : X → X) μ ∧
        (∀ ν : ProbabilityMeasure X, IsMeasureOfMaximalEntropy (f : X → X) ν → ν = μ) ∧
        IsBernoulli (f : X → X) (μ : Measure X)) := by
  exact Submission.measures_of_maximal_entropy f hpos
