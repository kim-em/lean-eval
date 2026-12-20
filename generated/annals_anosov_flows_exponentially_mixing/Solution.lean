import ChallengeDeps
import Submission

open TsujiiZhang
open Bundle MeasureTheory Set TauCeti
open scoped Manifold ContDiff NNReal

theorem exponentially_mixing {M : Type*} [EMetricSpace M] [CompactSpace M]
    [MeasurableSpace M] [BorelSpace M] [ChartedSpace Model M] [IsManifold 𝓘(ℝ, Model) ∞ M]
    [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, Model) x)]
    [IsContMDiffRiemannianBundle 𝓘(ℝ, Model) ∞ Model (fun x : M ↦ TangentSpace 𝓘(ℝ, Model) x)]
    [IsContinuousRiemannianBundle Model (fun x : M ↦ TangentSpace 𝓘(ℝ, Model) x)]
    [IsRiemannianManifold 𝓘(ℝ, Model) M]
    (g : Flow ℝ M) (hsmooth : ContMDiff (𝓘(ℝ).prod 𝓘(ℝ, Model)) 𝓘(ℝ, Model) ∞
      (Function.uncurry g.toFun))
    (hAnosov : IsAnosovFlow 𝓘(ℝ, Model) g) (hmix : g.IsTopologicallyMixing)
    (θ : ℝ≥0) (hθ : 0 < θ) (F : C(M, ℝ)) (hF : MemHolder θ F)
    (ν : ProbabilityMeasure M) (hν : Flow.IsFlowEquilibriumState g F ν) :
    IsExponentiallyMixingHolder g ν := by
  exact Submission.exponentially_mixing g hsmooth hAnosov hmix θ hθ F hF ν hν
